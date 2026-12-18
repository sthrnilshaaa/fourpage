import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:aread/src/presentation/state/library_controller.dart';
import 'package:aread/src/presentation/utils/sample_epub_builder.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  group('Deleting the original book file', () {
    late Directory tempDir;
    final controller = LibraryController.instance;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('aread_delete_source_test_');
    });

    tearDown(() async {
      try {
        if (await tempDir.exists()) await tempDir.delete(recursive: true);
      } catch (_) {}
    });

    Future<File> writeBook(String name, String title) async {
      final zip = SampleEpubBuilder.buildEpubZip(
        title: title,
        author: 'Test Author',
        chapterTexts: ['Chapter one content'],
      );
      final file = File('${tempDir.path}/$name');
      await file.writeAsBytes(zip);
      return file;
    }

    test('a scan records the source and the flag deletes it', () async {
      final source = await writeBook('deletable.epub', 'Deletable Scanned Book');
      await controller.scanAndImportFolder(tempDir.path);

      final book = controller.books.firstWhere((b) => b.folderPath == tempDir.path);
      expect(controller.sourceFileFor(book.publication.id), source.path);
      expect(await controller.canDeleteSource(book.publication.id), isTrue);

      final result = await controller.deleteBook(book.publication.id, deleteSource: true);

      expect(result, SourceDeleteResult.deleted);
      expect(await source.exists(), isFalse);
      expect(controller.bookById(book.publication.id), isNull);
    });

    test('deleting without the flag keeps the source file', () async {
      final source = await writeBook('kept.epub', 'Kept Scanned Book');
      await controller.scanAndImportFolder(tempDir.path);

      final book = controller.books.firstWhere((b) => b.folderPath == tempDir.path);
      final result = await controller.deleteBook(book.publication.id);

      expect(result, SourceDeleteResult.notRequested);
      expect(await source.exists(), isTrue);
    });

    test('a book with no recorded source reports no original file', () async {
      final zip = SampleEpubBuilder.buildEpubZip(
        title: 'No Source Book',
        author: 'Test Author',
        chapterTexts: ['Chapter one content'],
      );
      final book = await controller.addBookFromBytes(
        title: 'No Source Book',
        author: 'Test Author',
        zipBytes: zip,
      );
      expect(controller.sourceFileFor(book.publication.id), isNull);
      expect(await controller.canDeleteSource(book.publication.id), isFalse);

      final result = await controller.deleteBook(book.publication.id, deleteSource: true);

      expect(result, SourceDeleteResult.missing);
    });
  });
}
