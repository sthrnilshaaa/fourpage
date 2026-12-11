import 'dart:convert';

import 'package:archive/archive.dart';
import 'package:aread/aread.dart';
import 'package:aread/src/data/importers/document_converter.dart';
import 'package:flutter_test/flutter_test.dart';

Future<Publication> parse(ConvertedDocument doc) => EpubPublicationParser().parsePublication(doc.bytes);

List<int> docx({required String title, required List<(String style, String text)> paragraphs}) {
  final body = paragraphs
      .map((p) => '<w:p><w:pPr><w:pStyle w:val="${p.$1}"/></w:pPr><w:r><w:t>${p.$2}</w:t></w:r></w:p>')
      .join();
  final archive = Archive();
  void add(String path, String text) {
    final data = utf8.encode(text);
    archive.addFile(ArchiveFile(path, data.length, data));
  }

  add('word/document.xml',
      '<?xml version="1.0"?><w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"><w:body>$body</w:body></w:document>');
  add('docProps/core.xml',
      '<?xml version="1.0"?><cp:coreProperties xmlns:cp="http://schemas.openxmlformats.org/package/2006/metadata/core-properties" '
      'xmlns:dc="http://purl.org/dc/elements/1.1/"><dc:title>$title</dc:title><dc:creator>Ann Author</dc:creator></cp:coreProperties>');
  return ZipEncoder().encode(archive)!;
}

List<int> pptx({required String title, required List<(String? heading, String body, String? notes)> slides}) {
  final archive = Archive();
  void add(String path, String text) {
    final data = utf8.encode(text);
    archive.addFile(ArchiveFile(path, data.length, data));
  }

  final sldIds = StringBuffer();
  final rels = StringBuffer();
  for (var i = 0; i < slides.length; i++) {
    final idx = i + 1;
    sldIds.write('<p:sldId id="${256 + i}" r:id="rId$idx"/>');
    rels.write('<Relationship Id="rId$idx" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/slide" Target="slides/slide$idx.xml"/>');

    final (heading, body, notes) = slides[i];
    final titleShape = heading == null
        ? ''
        : '<p:sp><p:nvSpPr><p:nvPr><p:ph type="title"/></p:nvPr></p:nvSpPr>'
            '<p:txBody><a:p><a:r><a:t>$heading</a:t></a:r></a:p></p:txBody></p:sp>';
    final bodyShape =
        '<p:sp><p:nvSpPr><p:nvPr/></p:nvSpPr>'
        '<p:txBody><a:p><a:r><a:rPr b="1"/><a:t>$body</a:t></a:r></a:p></p:txBody></p:sp>';
    add('ppt/slides/slide$idx.xml',
        '<?xml version="1.0"?><p:sld xmlns:p="http://schemas.openxmlformats.org/presentationml/2006/main" '
        'xmlns:a="http://schemas.openxmlformats.org/drawingml/2006/main"><p:cSld><p:spTree>$titleShape$bodyShape</p:spTree></p:cSld></p:sld>');

    if (notes != null) {
      add('ppt/slides/_rels/slide$idx.xml.rels',
          '<?xml version="1.0"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
          '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/notesSlide" Target="../notesSlides/notesSlide$idx.xml"/>'
          '</Relationships>');
      add('ppt/notesSlides/notesSlide$idx.xml',
          '<?xml version="1.0"?><p:notes xmlns:p="http://schemas.openxmlformats.org/presentationml/2006/main" '
          'xmlns:a="http://schemas.openxmlformats.org/drawingml/2006/main"><p:cSld><p:spTree><p:sp><p:txBody>'
          '<a:p><a:r><a:t>$notes</a:t></a:r></a:p></p:txBody></p:sp></p:spTree></p:cSld></p:notes>');
    }
  }

  add('ppt/presentation.xml',
      '<?xml version="1.0"?><p:presentation xmlns:p="http://schemas.openxmlformats.org/presentationml/2006/main" '
      'xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships"><p:sldIdLst>$sldIds</p:sldIdLst></p:presentation>');
  add('ppt/_rels/presentation.xml.rels',
      '<?xml version="1.0"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">$rels</Relationships>');
  add('docProps/core.xml',
      '<?xml version="1.0"?><cp:coreProperties xmlns:cp="http://schemas.openxmlformats.org/package/2006/metadata/core-properties" '
      'xmlns:dc="http://purl.org/dc/elements/1.1/"><dc:title>$title</dc:title><dc:creator>Pat Presenter</dc:creator></cp:coreProperties>');
  return ZipEncoder().encode(archive)!;
}

void main() {
  test('EPUB and PDF pass through unchanged', () {
    final bytes = [1, 2, 3];
    expect(DocumentConverter.convert('a.epub', bytes).kind, DocumentKind.epub);
    expect(DocumentConverter.convert('a.PDF', bytes).kind, DocumentKind.pdf);
    expect(DocumentConverter.convert('a.pdf', bytes).bytes, bytes);
  });

  test('TXT becomes an EPUB with chapters from "Chapter N" lines', () async {
    const text = 'Opening line.\n\nChapter 1\n\nIt was a dark night.\nStill dark.\n\nChapter 2\n\nMorning came — café open.';
    final pub = await parse(DocumentConverter.convert('My_Story.txt', utf8.encode(text)));
    expect(pub.metadata.title, 'My Story');
    expect(pub.tableOfContents.items.map((i) => i.title), ['Start', 'Chapter 1', 'Chapter 2']);
    expect(pub.spine, hasLength(3));
  });

  test('Markdown headings split chapters; non-ASCII survives', () async {
    const md = '# Première partie\n\nSome *emphasis* and **bold**.\n\n- one\n- two\n\n## Deuxième\n\nText.';
    final pub = await parse(DocumentConverter.convert('notes.md', utf8.encode(md)));
    expect(pub.tableOfContents.items.map((i) => i.title), ['Première partie', 'Deuxième']);
  });

  test('HTML keeps its <title> and text, drops scripts', () async {
    const html = '<html><head><title>Web &amp; Page</title><script>alert(1)</script></head>'
        '<body><h1>Hello</h1><p>First para</p><script>x()</script><p>Second</p></body></html>';
    final doc = DocumentConverter.convert('page.html', utf8.encode(html));
    final pub = await parse(doc);
    expect(pub.metadata.title, 'Web & Page');
    final chapter = OcfContainer.fromBytes(doc.bytes).readText(pub.spine.first.href);
    expect(chapter, contains('First para'));
    expect(chapter, isNot(contains('alert')));
  });

  test('DOCX uses Title/Heading1 for chapters and core.xml metadata', () async {
    final bytes = docx(title: 'Quarterly Report', paragraphs: [
      ('Title', 'Quarterly Report'),
      ('Normal', 'Intro text'),
      ('Heading1', 'Results'),
      ('Normal', 'Numbers went up'),
    ]);
    final pub = await parse(DocumentConverter.convert('report.docx', bytes));
    expect(pub.metadata.title, 'Quarterly Report');
    expect(pub.metadata.authors, ['Ann Author']);
    expect(pub.tableOfContents.items.map((i) => i.title), ['Quarterly Report', 'Results']);
  });

  test('two different files with the same name are different books', () async {
    final a = await parse(DocumentConverter.convert('same.txt', utf8.encode('one')));
    final b = await parse(DocumentConverter.convert('same.txt', utf8.encode('two')));
    expect(a.id, isNot(b.id));
  });

  test('legacy .doc, .ppt and unknown types are rejected with a reason', () {
    expect(() => DocumentConverter.convert('old.doc', [0]), throwsA(isA<UnsupportedDocumentException>()));
    expect(() => DocumentConverter.convert('old.ppt', [0]), throwsA(isA<UnsupportedDocumentException>()));
    expect(() => DocumentConverter.convert('x.xyz', [0]), throwsA(isA<UnsupportedDocumentException>()));
  });

  test('PPTX converts slides, speaker notes and core.xml metadata into an EPUB', () async {
    final bytes = pptx(title: 'Q4 Deck', slides: [
      ('Welcome', 'Agenda items', 'Say hello'),
      (null, 'Second slide body', null),
    ]);
    final doc = DocumentConverter.convert('deck.pptx', bytes);
    final pub = await parse(doc);
    expect(pub.metadata.title, 'Q4 Deck');
    expect(pub.metadata.authors, ['Pat Presenter']);
    expect(pub.tableOfContents.items.map((i) => i.title), ['Welcome', 'Slide 2']);
    final slide1 = OcfContainer.fromBytes(doc.bytes).readText(pub.spine.first.href);
    expect(slide1, contains('<strong>Agenda items</strong>'));
    expect(slide1, contains('Say hello'));
  });
}
