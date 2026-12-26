// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String percentComplete(int percent) {
    return '$percent% abgeschlossen';
  }

  @override
  String folderLabel(String name) {
    return 'Ordner: $name';
  }

  @override
  String pageOf(int page, int total) {
    return 'Seite $page von $total';
  }

  @override
  String pageRangeHint(int total) {
    return '1 – $total';
  }

  @override
  String couldNotOpenPdf(String error) {
    return 'Dieses PDF konnte nicht geöffnet werden.\n$error';
  }

  @override
  String chapterBookmark(int number) {
    return 'Lesezeichen Kapitel $number';
  }

  @override
  String chapterN(int number) {
    return 'Kapitel $number';
  }

  @override
  String bookmarkAtPercent(int percent) {
    return 'Lesezeichen bei $percent%';
  }

  @override
  String couldNotOpenBookFile(String error) {
    return 'Die Datei dieses Buches konnte nicht geöffnet werden.\n$error';
  }

  @override
  String percentRead(int percent) {
    return '$percent% gelesen';
  }

  @override
  String importedBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bücher importiert',
      one: '1 Buch importiert',
    );
    return '$_temp0';
  }

  @override
  String filePickerError(String error) {
    return 'Dateiauswahl konnte nicht geöffnet werden: $error';
  }

  @override
  String addedBook(String title) {
    return '„$title“ hinzugefügt';
  }

  @override
  String addedBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bücher hinzugefügt',
      one: '1 Buch hinzugefügt',
    );
    return '$_temp0';
  }

  @override
  String addedWithFailures(int added, int failed, String firstError) {
    return '$added hinzugefügt, $failed fehlgeschlagen: $firstError';
  }

  @override
  String noBooksInFolder(String formats) {
    return 'Keine Bücher in diesem Ordner gefunden ($formats)';
  }

  @override
  String addedFromFolder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bücher aus dem Ordner hinzugefügt',
      one: '1 Buch aus dem Ordner hinzugefügt',
    );
    return '$_temp0';
  }

  @override
  String folderScanError(String error) {
    return 'Ordner konnte nicht durchsucht werden: $error';
  }

  @override
  String searchResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ergebnisse in diesem Buch',
      one: '1 Ergebnis in diesem Buch',
    );
    return '$_temp0';
  }

  @override
  String noResultsFor(String query) {
    return 'Keine Ergebnisse für „$query“';
  }

  @override
  String noteN(int number) {
    return 'Notiz $number';
  }

  @override
  String chapterLabel(String number) {
    return 'Kapitel $number';
  }

  @override
  String sectionLabel(String number) {
    return 'Abschnitt $number';
  }

  @override
  String get your => 'Deine ';

  @override
  String get alwaysWithYou => '\nimmer dabei.';

  @override
  String get openYourBooksReadOfflineAnd =>
      'Öffne deine Bücher, lies offline und genieße\njede Seite ohne Ablenkung.';

  @override
  String get importYour => 'Importiere deine ';

  @override
  String get fourpageSupportsEpubBooks => 'Fourpage unterstützt EPUB-Bücher.';

  @override
  String get books => 'Bücher';

  @override
  String get skip => 'Überspringen →';

  @override
  String get getStarted => 'Loslegen';

  @override
  String get selectFolders => 'Ordner wählen';

  @override
  String get addBooks => 'Bücher hinzufügen';

  @override
  String get addBooksPlus => '+ Bücher hinzufügen';

  @override
  String get importFolder => 'Ordner importieren';

  @override
  String get unknownAuthor => 'Unbekannter Autor';

  @override
  String get recentReading => 'Weiterlesen';

  @override
  String get pickUpWhereYouLeftOff => 'Lies dort weiter, wo du aufgehört hast';

  @override
  String get viewAllYourBooks => 'Alle Bücher anzeigen';

  @override
  String get noBooksInYourLibrary => 'Keine Bücher in deiner Bibliothek';

  @override
  String get importEpubBooksToStartYour =>
      'Importiere EPUB-Bücher, um mit dem Lesen zu beginnen.';

  @override
  String get importBooks => 'Bücher importieren';

  @override
  String get sortBy => 'Sortieren nach';

  @override
  String get allBooks => 'Alle Bücher';

  @override
  String get shelves => 'Regale';

  @override
  String get folders => 'Ordner';

  @override
  String get noBooksFoundInThisFolder =>
      'Keine Bücher in diesem Ordner gefunden.';

  @override
  String get showAllBooks => 'Alle Bücher zeigen';

  @override
  String get noBooksAvailableImportBooksTo =>
      'Keine Bücher verfügbar.\nImportiere Bücher, um deine Bibliothek zu füllen!';

  @override
  String get clear => 'Zurücksetzen';

  @override
  String get noShelvesYetImportBooksTo =>
      'Noch keine Regale.\nImportiere Bücher, um sie zu füllen.';

  @override
  String get unshelved => 'Ohne Regal';

  @override
  String get noFoldersYetImportAFolder =>
      'Noch keine Ordner.\nImportiere einen Ordner mit EPUBs, um ihn hier zu sehen.';

  @override
  String get other => 'Sonstige';

  @override
  String get fourpageImported => 'Fourpage/Importiert';

  @override
  String get home => 'Start';

  @override
  String get library => 'Bibliothek';

  @override
  String get saved => 'Gespeichert';

  @override
  String get settings => 'Einstellungen';

  @override
  String get goToPage => 'Zur Seite';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get go => 'Los';

  @override
  String get goBack => 'Zurück';

  @override
  String get bookmarkedCurrentLocation =>
      'Aktuelle Stelle als Lesezeichen gesetzt!';

  @override
  String get theme => 'Design';

  @override
  String get fontStyle => 'Schriftart';

  @override
  String get textSize => 'Textgröße';

  @override
  String get alignment => 'Ausrichtung';

  @override
  String get addBookmark => 'Lesezeichen setzen';

  @override
  String get removeBookmark => 'Lesezeichen entfernen';

  @override
  String get vertical => 'Vertikal';

  @override
  String get horizontal => 'Horizontal';

  @override
  String get feedback => 'Feedback';

  @override
  String get feedbackIsnTAvailableYetCheck =>
      'Feedback ist noch nicht verfügbar — schau bald wieder vorbei!';

  @override
  String get customization => 'Anpassung';

  @override
  String get bookmarkThisPage => 'Diese Seite merken';

  @override
  String get searchInBook => 'Im Buch suchen';

  @override
  String get copiedToClipboard => 'In die Zwischenablage kopiert';

  @override
  String get addNote => 'Notiz hinzufügen';

  @override
  String get writeANote => 'Notiz schreiben…';

  @override
  String get save => 'Speichern';

  @override
  String get highlightRemoved => 'Markierung entfernt';

  @override
  String get undo => 'Rückgängig';

  @override
  String get lastChapter => 'Letztes Kapitel';

  @override
  String get firstChapter => 'Erstes Kapitel';

  @override
  String get releaseToOpen => 'Loslassen zum Öffnen';

  @override
  String get nextChapter => 'Nächstes Kapitel';

  @override
  String get previousChapter => 'Vorheriges Kapitel';

  @override
  String get stillOpeningThisBook => 'Buch wird noch geöffnet…';

  @override
  String get reload => 'Neu laden';

  @override
  String get chapters => 'Kapitel';

  @override
  String get copy => 'Kopieren';

  @override
  String get search => 'Suchen';

  @override
  String get share => 'Teilen';

  @override
  String get bookmark => 'Lesezeichen';

  @override
  String get quotes => 'Zitate';

  @override
  String get notes => 'Notizen';

  @override
  String get noSavedQuotesYetHighlightText =>
      'Noch keine Zitate gespeichert.\nMarkiere Text beim Lesen, um Zitate zu speichern!';

  @override
  String get noBookmarksSavedTapBookmarkWhile =>
      'Noch keine Lesezeichen gespeichert.\nTippe beim Lesen auf Lesezeichen, um Seiten zu merken!';

  @override
  String get noNotesCreatedYet => 'Noch keine Notizen erstellt.';

  @override
  String get note => 'Notiz';

  @override
  String get searchBooks => 'Bücher suchen';

  @override
  String get noMatchingBooksFound => 'Keine passenden Bücher gefunden';

  @override
  String get paper => 'Papier';

  @override
  String get sepia => 'Sepia';

  @override
  String get night => 'Nacht';

  @override
  String get forest => 'Wald';

  @override
  String get black => 'Schwarz';

  @override
  String get applyToAllBooks => 'Auf alle Bücher anwenden?';

  @override
  String get everyBookInYourLibraryWill =>
      'Jedes Buch in deiner Bibliothek verwendet diese Leseeinstellungen. Einzelne Bücher kannst du im Lesemenü weiterhin ändern.';

  @override
  String get apply => 'Anwenden';

  @override
  String get readingSettingsAppliedToAllBooks =>
      'Leseeinstellungen auf alle Bücher angewendet';

  @override
  String get noEpubBooksFoundInThis =>
      'Keine EPUB-Bücher in diesem Ordner gefunden';

  @override
  String get appearance => 'Erscheinungsbild';

  @override
  String get appTheme => 'App-Design';

  @override
  String get system => 'System';

  @override
  String get light => 'Hell';

  @override
  String get dark => 'Dunkel';

  @override
  String get reading => 'Lesen';

  @override
  String get defaultsForBooksYouHavenT =>
      'Standardwerte für noch nicht angepasste Bücher';

  @override
  String get bookTheme => 'Buch-Design';

  @override
  String get textSize2 => 'Textgröße';

  @override
  String get lineSpacing => 'Zeilenabstand';

  @override
  String get paragraphSpacing => 'Absatzabstand';

  @override
  String get justified => 'Blocksatz';

  @override
  String get centered => 'Zentriert';

  @override
  String get left => 'Linksbündig';

  @override
  String get readingMode => 'Lesemodus';

  @override
  String get scrollChapter => 'Kapitel scrollen';

  @override
  String get pages => 'Seiten';

  @override
  String get hapticsOnChapterSwipe => 'Haptik beim Kapitelwechsel';

  @override
  String get dynamicBookBackground => 'Dynamischer Buchhintergrund';

  @override
  String get removeHighlight => 'Markierung entfernen';

  @override
  String get originalLayout => 'Originallayout';

  @override
  String get fastLayout => 'Schnelles Layout';

  @override
  String get openedInOriginalLayout =>
      'Dieses Buch wird im Originallayout geöffnet (komplexe Formatierung)';

  @override
  String get dynamicBookBackgroundCaption =>
      'Sepia-Seiten im hellen Modus, dunkle Seiten im dunklen Modus — passend zum App-Design';

  @override
  String get applyToAllBooks2 => 'Auf alle Bücher anwenden';

  @override
  String get libraryStorage => 'Bibliothek & Speicher';

  @override
  String get defaultSort => 'Standardsortierung';

  @override
  String get folderAccess => 'Ordnerzugriff';

  @override
  String get neededToFindBooksInsideFolders =>
      'Wird benötigt, um Bücher in durchsuchten Ordnern zu finden';

  @override
  String get allowed => 'Erlaubt';

  @override
  String get allow => 'Erlauben';

  @override
  String get scannedFolders => 'Durchsuchte Ordner';

  @override
  String get noneYetAddOneFromThe =>
      'Noch keine — füge einen über + in der Bibliothek hinzu';

  @override
  String get scanAgain => 'Erneut durchsuchen';

  @override
  String get stopTrackingFolder => 'Ordner nicht mehr überwachen';

  @override
  String get about => 'Über';

  @override
  String get privateByDesign => 'Datenschutz ab Werk';

  @override
  String get booksNotesAndProgressAreStored =>
      'Bücher, Notizen und Lesefortschritt bleiben nur auf diesem Gerät. Kein Konto, kein Tracking.';

  @override
  String get formats => 'Formate';

  @override
  String get epub2AndEpub3 => 'EPUB 2 und EPUB 3';

  @override
  String get wordDocx => 'Word (.docx)';

  @override
  String get text => 'Text';

  @override
  String get markdown => 'Markdown';

  @override
  String get nothingImported => 'Nichts importiert';

  @override
  String get thisFolderCanTBeRead =>
      'Dieser Ordner kann nicht gelesen werden. Erlaube den Ordnerzugriff in den Einstellungen oder wähle Bücher einzeln aus.';

  @override
  String get recentlyAdded => 'Zuletzt hinzugefügt';

  @override
  String get titleAZ => 'Titel (A–Z)';

  @override
  String get authorAZ => 'Autor (A–Z)';

  @override
  String get readingProgress => 'Lesefortschritt';

  @override
  String get allowAccessToYourBooks => 'Zugriff auf deine Bücher erlauben';

  @override
  String get notNow => 'Nicht jetzt';

  @override
  String get openSettings => 'Einstellungen öffnen';

  @override
  String get importBooks2 => 'Bücher importieren';

  @override
  String get importing => 'Importiere…';

  @override
  String get chooseFiles => 'Bücher wählen';

  @override
  String get scanAFolder => 'Ordner durchsuchen';

  @override
  String get themingCustomization => 'Designs & Anpassung';

  @override
  String get screenMode => 'Bildschirmmodus';

  @override
  String get typeAWordOrSentenceTo => 'Wort oder Satz für die Suche eingeben';

  @override
  String get loadingChapters => 'Kapitel werden geladen…';

  @override
  String get noNotesSavedInThisBook =>
      'Keine Notizen in diesem Buch gespeichert.';

  @override
  String get tapPlayToStartListening => 'Tippe auf Wiedergabe zum Anhören.';

  @override
  String get paginated => 'Seitenweise';

  @override
  String get scrolled => 'Scrollen';

  @override
  String get brightness => 'Helligkeit';

  @override
  String get untitled => 'Ohne Titel';

  @override
  String get noNotesYetSelectTextWhile =>
      'Noch keine Notizen.\nMarkiere Text beim Lesen, um eine hinzuzufügen.';

  @override
  String get allFilesAccessExplanation =>
      'Android blendet EPUB-Dateien in Ordnern standardmäßig aus. Um Bücher in einem Ordner zu finden, benötigt Fourpage den Zugriff auf alle Dateien.\n\nAktiviere ihn für Fourpage auf dem nächsten Bildschirm und kehre zurück.';

  @override
  String get importErrorLegacyDoc =>
      'Alte Word-Dateien (.doc) werden nicht unterstützt — speichere sie als .docx oder PDF.';

  @override
  String get importErrorUnknownType =>
      'Dieser Dateityp wird nicht unterstützt.';

  @override
  String get importErrorDamaged => 'Diese Datei ist beschädigt.';

  @override
  String get importErrorNotWord => 'Kein Word-Dokument.';

  @override
  String get importErrorLegacyPpt =>
      'Alte PowerPoint-Dateien (.ppt) werden nicht unterstützt — speichere sie als .pptx oder PDF.';

  @override
  String get importErrorNotPresentation => 'Keine PowerPoint-Präsentation.';

  @override
  String get importErrorEmpty => 'Die Datei ist leer.';

  @override
  String get importErrorPdfUnsupported =>
      'PDF wird auf diesem Gerät noch nicht unterstützt.';

  @override
  String get reminderContinueTitle => 'Zeit zum Lesen';

  @override
  String reminderContinueBody(String title, int percent) {
    return 'Lies „$title“ weiter — $percent% geschafft';
  }

  @override
  String get breakReminderTitle => 'Zeit für eine Pause';

  @override
  String breakReminderBody(int minutes) {
    return 'Du liest seit $minutes Minuten. Gönne deinen Augen einen Moment Ruhe.';
  }

  @override
  String get keepReading => 'Weiterlesen';

  @override
  String get takeABreak => 'Pause machen';

  @override
  String get language => 'Sprache';

  @override
  String get moreLanguagesSoon => 'Weitere Sprachen folgen bald';

  @override
  String get remindersAndNotifications => 'Erinnerungen & Benachrichtigungen';

  @override
  String get breakReminder => 'Pausenerinnerung';

  @override
  String get breakReminderCaption =>
      'Schlägt nach dieser Lesezeit ohne Pause eine Unterbrechung vor';

  @override
  String get off => 'Aus';

  @override
  String durationMinutes(int minutes) {
    return '$minutes Min.';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours Std. $minutes Min.';
  }

  @override
  String get durationUnderAMinute => '< 1 Min.';

  @override
  String get dailyReadingReminder => 'Tägliche Leseerinnerung';

  @override
  String get dailyReadingReminderCaption =>
      'Eine Benachrichtigung, um dein aktuelles Buch weiterzulesen';

  @override
  String get notificationSound => 'Benachrichtigungston';

  @override
  String get soundDefault => 'Standard';

  @override
  String get soundSilent => 'Lautlos';

  @override
  String get soundCustom => 'Eigener Ton';

  @override
  String get soundChoose => 'Auswählen…';

  @override
  String get sendTestNotification => 'Testbenachrichtigung senden';

  @override
  String get testNotificationBody => 'So sehen Erinnerungen aus.';

  @override
  String get notificationsBlocked =>
      'Benachrichtigungen sind für Fourpage deaktiviert. Erlaube sie in den Systemeinstellungen.';

  @override
  String get haptics => 'Haptik';

  @override
  String get vibrationFeedback => 'Vibrationsfeedback';

  @override
  String get vibrationStrength => 'Stärke';

  @override
  String get strengthLight => 'Leicht';

  @override
  String get strengthMedium => 'Mittel';

  @override
  String get strengthHeavy => 'Stark';

  @override
  String get resetLibrary => 'Bibliothek zurücksetzen';

  @override
  String get resetLibraryTitle => 'Bibliothek zurücksetzen?';

  @override
  String get resetLibraryBody =>
      'Dadurch werden alle Bücher, Markierungen, Notizen, Lesezeichen, Lesefortschritte und Statistiken von diesem Gerät entfernt. Deine Einstellungen bleiben erhalten. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get resetLibraryConfirm => 'Zurücksetzen';

  @override
  String get libraryResetDone => 'Bibliothek zurückgesetzt';

  @override
  String get readingStats => 'Lesestatistiken';

  @override
  String get rateFourpage => 'Fourpage bewerten';

  @override
  String get shareFourpage => 'Fourpage teilen';

  @override
  String get supportTheProject => 'Projekt unterstützen';

  @override
  String get supportTheProjectCaption =>
      'Fourpage ist kostenlos, offline und werbefrei. Eine Bewertung oder Empfehlung hält es am Laufen.';

  @override
  String get storeUnavailable => 'App-Store konnte nicht geöffnet werden.';

  @override
  String shareMessage(String url) {
    return 'Ich lese mit Fourpage, einem kostenlosen Offline-E-Book-Reader: $url';
  }

  @override
  String get statToday => 'Heute';

  @override
  String get statThisWeek => 'Diese Woche';

  @override
  String get statTotalReading => 'Gesamte Lesezeit';

  @override
  String get statStreak => 'Serie';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get statSpeed => 'Lesegeschwindigkeit';

  @override
  String wordsPerMinute(int wpm) {
    return '$wpm Wörter/Min.';
  }

  @override
  String get statBooks => 'Bücher';

  @override
  String booksStartedFinished(int started, int finished) {
    return '$started begonnen · $finished beendet';
  }

  @override
  String get statScreenTimeToday => 'Bildschirmzeit heute';

  @override
  String get statScreenTimeTotal => 'Gesamte Bildschirmzeit';

  @override
  String get suggestions => 'Empfehlungen';

  @override
  String get timePerBook => 'Zeit pro Buch';

  @override
  String get noReadingYet => 'Noch keine Lesezeit erfasst.';

  @override
  String get removedBook => 'Buch entfernt';

  @override
  String sessionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sitzungen',
      one: '1 Sitzung',
    );
    return '$_temp0';
  }

  @override
  String get insightStartReading =>
      'Öffne ein Buch, um deine Lesezeit zu erfassen.';

  @override
  String insightContinueBook(String title, int percent) {
    return 'Lies „$title“ weiter — du hast $percent% geschafft.';
  }

  @override
  String insightTimeLeft(String title, String time) {
    return 'Etwa $time übrig in „$title“ bei deinem Lesetempo.';
  }

  @override
  String insightStreak(int days) {
    return '$days-Tage-Leseserie — weiter so!';
  }

  @override
  String insightBelowAverage(int minutes) {
    return 'Du liest normalerweise etwa $minutes Min. pro Tag. Eine kurze Sitzung hält die Gewohnheit wach.';
  }

  @override
  String insightFinishOne(int count) {
    return 'Du hast $count angefangene Bücher — eines davon zu beenden, tut sicher gut.';
  }

  @override
  String get widgetEmpty => 'Öffne ein Buch in Fourpage';

  @override
  String get define => 'Definieren';

  @override
  String get dictionaryOffline =>
      'Wörterbuch nicht erreichbar. Prüfe deine Internetverbindung und versuche es erneut.';

  @override
  String get noDefinitionFound => 'Keine Definition für dieses Wort gefunden.';

  @override
  String get tryAgain => 'Erneut versuchen';

  @override
  String get synonyms => 'Synonyme';

  @override
  String pagesLeftInBook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Seiten im Buch',
      one: 'Noch 1 Seite im Buch',
    );
    return '$_temp0';
  }

  @override
  String get contentPadding => 'Seitenränder';

  @override
  String get contentPaddingCaption => 'Abstand links und rechts vom Buchtext';

  @override
  String get newShelf => 'Neues Regal';

  @override
  String get shelfName => 'Regalname';

  @override
  String get create => 'Erstellen';

  @override
  String get rename => 'Umbenennen';

  @override
  String get renameShelf => 'Regal umbenennen';

  @override
  String get deleteShelf => 'Regal löschen';

  @override
  String get delete => 'Löschen';

  @override
  String get done => 'Fertig';

  @override
  String deleteShelfBody(String name) {
    return '„$name“ wird gelöscht. Die Bücher bleiben ohne Regal in deiner Bibliothek.';
  }

  @override
  String get shelfNameTaken => 'Du hast bereits ein Regal mit diesem Namen';

  @override
  String get shelfOptions => 'Regaloptionen';

  @override
  String addBooksToShelf(String name) {
    return 'Bücher zu „$name“ hinzufügen';
  }

  @override
  String get noBooksToAdd =>
      'Alle Bücher befinden sich bereits in diesem Regal.';

  @override
  String get moveToShelf => 'In Regal verschieben';

  @override
  String get removeFromShelf => 'Aus Regal entfernen';

  @override
  String get dropToRemoveFromShelf => 'Ablegen zum Entfernen';

  @override
  String get dropToCreateShelf => 'Ablegen für neues Regal';

  @override
  String get emptyShelfHint =>
      'Leer. Halte ein Buch gedrückt und ziehe es hierher.';

  @override
  String get shelvesDragHint =>
      'Halte ein Cover gedrückt und ziehe es in ein anderes Regal, um es zu verschieben.';

  @override
  String movedToShelf(String name) {
    return 'In „$name“ verschoben';
  }

  @override
  String removedFromShelf(String name) {
    return 'Aus „$name“ entfernt';
  }

  @override
  String shelfCreated(String name) {
    return 'Regal „$name“ erstellt';
  }

  @override
  String shelfBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bücher',
      one: '1 Buch',
    );
    return '$_temp0';
  }

  @override
  String get openBook => 'Öffnen';

  @override
  String get noShelvesCreateOne =>
      'Noch keine Regale. Tippe auf Neues Regal, um das erste zu erstellen.';

  @override
  String get manageShelvesCaption =>
      'Erstelle, benenne um, ordne und lösche Regale hier. Verschiebe Bücher unter Bibliothek › Regale.';

  @override
  String get appGuide => 'App-Anleitung';

  @override
  String get appGuideIntro =>
      'Alles, was du in der App tun kannst, und wie es funktioniert.';

  @override
  String get guideAddingBooks => 'Bücher hinzufügen';

  @override
  String get guideImportFiles =>
      'Tippe oben auf Start oder Bibliothek auf + und dann auf Bücher wählen. EPUB und PDF öffnen sich direkt; TXT, Markdown, HTML und DOCX werden in Bücher umgewandelt.';

  @override
  String get guideScanFolder =>
      'Tippe auf + und dann auf Ordner durchsuchen, um alle Bücher darin zu importieren. Einstellungen › Bibliothek zeigt durchsuchte Ordner zum erneuten Scannen oder Entfernen.';

  @override
  String get guideFolderAccess =>
      'Erlaube unter Android den Ordnerzugriff in den Einstellungen, damit Ordner durchsucht werden können.';

  @override
  String get guideHomeTitle => 'Start & Suche';

  @override
  String get guideRecent =>
      'Weiterlesen zeigt deine zuletzt geöffneten Bücher. Tippe eines an, um dort weiterzulesen.';

  @override
  String get guideSearchBooks =>
      'Tippe auf die Suchleiste, um ein Buch nach Titel oder Autor zu finden.';

  @override
  String get guideLibraryTitle => 'Bibliothek';

  @override
  String get guideLibraryTabs =>
      'Alle Bücher listet jedes Buch, Regale gruppiert sie, Ordner zeigt ihre Herkunft.';

  @override
  String get guideSort =>
      'Tippe auf den bereits gewählten Tab, um die Sortierung zu ändern (zuletzt, Titel, Autor, Fortschritt). Den Standard stellst du in den Einstellungen ein.';

  @override
  String get guideFolders =>
      'Tippe auf einen Ordner, um nur dessen Bücher unter Alle Bücher zu sehen. Tippe auf Zurücksetzen für alle.';

  @override
  String get guideShelvesTitle => 'Regale';

  @override
  String get guideNewShelf =>
      'Bibliothek › Regale › Neues Regal oder Einstellungen › Regale, um ein Regal zu erstellen.';

  @override
  String get guideDragBook =>
      'Halte ein Buchcover gedrückt und ziehe es in ein anderes Regal. Lege es auf Ablegen zum Entfernen ab, um es herauszunehmen, oder auf Ablegen für neues Regal.';

  @override
  String get guideShelfMenu =>
      'Tippe auf ⋮ an einem Regal, um Bücher hinzuzufügen, es umzubenennen oder zu löschen. Die Bücher bleiben erhalten.';

  @override
  String get guideShelfOpen =>
      'Tippe auf den Regalnamen, um alle Bücher zu sehen. Halte ein Buch gedrückt, um es zu verschieben oder zu entfernen.';

  @override
  String get guideLongPressList =>
      'Halte in Alle Bücher ein Buch gedrückt, um es in ein Regal zu legen.';

  @override
  String get guideReorderShelves =>
      'Sortiere Regale in Einstellungen › Regale per Ziehen am Griff neu.';

  @override
  String get guideReaderTitle => 'Lesen';

  @override
  String get guideTapControls =>
      'Tippe auf die Seite, um die obere und untere Leiste ein- oder auszublenden.';

  @override
  String get guideTurnPages =>
      'Wische nach links oder rechts zum Umblättern. Tastatur: Pfeiltasten, Leertaste, Bild auf/ab.';

  @override
  String get guideScrolledMode =>
      'Scrolle im Scroll-Modus nach oben/unten; ziehe am Kapitelende seitlich, bis sich der Ring füllt, um das Kapitel zu wechseln.';

  @override
  String get guideZoomStrip =>
      'Sind die Leisten sichtbar, verkleinern sich die Seiten zu einem Streifen: wische zum Stöbern, tippe zum Springen.';

  @override
  String get guideScrubber =>
      'Ziehe oder tippe auf die Leiste unten, um im Buch zu springen. Tippe auf den Rest der Leiste für Kapitel & Notizen.';

  @override
  String get guideCustomize =>
      'Aa oben ändert Design, Schriftart, Textgröße, Zeilenabstand, Ausrichtung und Lesemodus für dieses Buch.';

  @override
  String get guideBookmark =>
      'Tippe auf das Lesezeichen-Symbol, um die Seite zu merken (Tastatur: B).';

  @override
  String get guideSearchInBook =>
      'Nutze die Lupe in der oberen Leiste für die Suche im Buch.';

  @override
  String get guideSelectionTitle => 'Markierungen & Notizen';

  @override
  String get guideSelectText =>
      'Halte ein Wort gedrückt, um es zu markieren, und ziehe die Anfasser für mehr Text.';

  @override
  String get guideSelectionMenu =>
      'Wähle eine Farbe zum Markieren oder Notiz hinzufügen, Kopieren, Suchen, Teilen und Definieren (Wörterbuch).';

  @override
  String get guideTapHighlight =>
      'Tippe auf eine Markierung, um die Farbe zu ändern oder sie zu entfernen.';

  @override
  String get guideSavedTab =>
      'Der Tab Gespeichert sammelt Lesezeichen, Zitate (Markierungen) und Notizen aus allen Büchern. Tippe eines an, um dort zu öffnen.';

  @override
  String get guidePdfTitle => 'PDF';

  @override
  String get guidePdf =>
      'Ziehen mit zwei Fingern zum Zoomen, Wischen zum Verschieben, Doppeltippen zum Ein-/Auszoomen. Nutze Zur Seite.';

  @override
  String get guideSettingsTitle => 'Einstellungen';

  @override
  String get guideAppearance =>
      'Erscheinungsbild: App-Design (System, Hell, Dunkel) und Sprache.';

  @override
  String get guideReadingDefaults =>
      'Lesen: Standard für Design, Textgröße, Abstände, Ausrichtung, Modus und Seitenränder. Auf alle Bücher anwenden überschreibt jedes Buch.';

  @override
  String get guideDynamicBackground =>
      'Dynamischer Buchhintergrund passt Bücher ans App-Design an: Sepia im hellen, dunkel im dunklen Modus.';

  @override
  String get guideReminders =>
      'Erinnerungen: Pausen beim Lesen, tägliche Leseerinnerung und ihr Ton.';

  @override
  String get guideHaptics =>
      'Haptik: Vibration ein/aus, Stärke und kurzes Feedback beim Kapitelwechsel.';

  @override
  String get guideLibrarySettings =>
      'Bibliothek & Speicher: Buchanzahl, Standardsortierung, Ordnerzugriff, durchsuchte Ordner, Lesestatistiken und Bibliothek zurücksetzen.';

  @override
  String get checkForUpdates => 'Nach Updates suchen';

  @override
  String get updateAvailableTitle => 'Update verfügbar';

  @override
  String updateAvailableBody(String version) {
    return 'Version $version ist bereit zur Installation.';
  }

  @override
  String get updateNow => 'Aktualisieren';

  @override
  String get later => 'Später';

  @override
  String get skipThisVersion => 'Diese Version überspringen';

  @override
  String downloadingUpdate(int percent) {
    return 'Wird heruntergeladen… $percent%';
  }

  @override
  String get installUpdate => 'Installieren';

  @override
  String get allowInstallsHint =>
      'Erlaube Fourpage die Installation von Apps und tippe dann erneut auf Installieren.';

  @override
  String get upToDate => 'Du nutzt die neueste Version';

  @override
  String get updateCheckFailed =>
      'Updates konnten nicht geprüft werden. Prüfe deine Verbindung.';

  @override
  String get updateDownloadFailed =>
      'Download fehlgeschlagen. Versuche es erneut.';

  @override
  String get whatsNew => 'Neuigkeiten';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }

  @override
  String get buildGithub => 'GitHub-Build · Updates über GitHub Releases';

  @override
  String get buildPlaystore => 'Play-Store-Build · Updates über Google Play';

  @override
  String get supportOnKofi => 'Auf Ko-fi unterstützen';

  @override
  String get supportOnKofiCaption =>
      'Fourpage ist kostenlos, offline und werbefrei. Ein Kaffee hält es am Laufen.';

  @override
  String get starOnGithub => 'Stern auf GitHub';

  @override
  String get starOnGithubCaption =>
      'Sterne helfen anderen Lesern, die App zu finden. Übersetzungen und Fixes sind dort ebenfalls willkommen.';

  @override
  String get linkUnavailable => 'Link konnte nicht geöffnet werden';

  @override
  String get guideUpdatesTitle => 'Updates & Unterstützung';

  @override
  String get guideUpdates =>
      'Die App sucht einmal täglich nach einer neuen Version. Einstellungen › Über › Nach Updates suchen prüft sofort.';

  @override
  String get guideSupport =>
      'Einstellungen › Über: unterstütze die App auf Ko-fi, gib einen Stern auf GitHub, bewerte oder teile sie.';

  @override
  String get continueReading => 'Weiterlesen';

  @override
  String get noBookSelected => 'Wähle ein Buch aus, um Details zu sehen';

  @override
  String get contents => 'Inhalt';

  @override
  String get readingSettings => 'Leseeinstellungen';

  @override
  String get showContents => 'Inhalt anzeigen';

  @override
  String get hideContents => 'Inhalt ausblenden';

  @override
  String get showSettingsPane => 'Einstellungen anzeigen';

  @override
  String get hideSettingsPane => 'Einstellungen ausblenden';

  @override
  String get notOnAShelf => 'In keinem Regal';

  @override
  String get aboutThisBook => 'Über dieses Buch';

  @override
  String get shareBookFile => 'Buchdatei teilen';

  @override
  String get couldNotShareBook => 'Dieses Buch konnte nicht geteilt werden';

  @override
  String get removeFromLibrary => 'Aus Bibliothek entfernen';

  @override
  String removeFromLibraryBody(String title) {
    return '„$title“ wird samt Lesefortschritt, Markierungen und Lesezeichen entfernt.';
  }

  @override
  String get removeFromLibraryKeepsFile =>
      'Die Originaldatei auf deinem Gerät wird nicht gelöscht.';

  @override
  String get deleteOriginalFile => 'Originaldatei ebenfalls löschen';

  @override
  String deleteOriginalFileHint(String path) {
    return 'Löscht $path von deinem Gerät. Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String get remove => 'Entfernen';

  @override
  String removedFromLibrary(String title) {
    return '„$title“ entfernt';
  }

  @override
  String removedAndDeletedFile(String title) {
    return '„$title“ entfernt und Originaldatei gelöscht';
  }

  @override
  String removedButFileKept(String title) {
    return '„$title“ entfernt, aber die Originaldatei konnte nicht gelöscht werden';
  }

  @override
  String get removeFromContinue => 'Aus Weiterlesen entfernen';

  @override
  String get removedFromContinue => 'Aus Weiterlesen entfernt';

  @override
  String get bookInfoPublisher => 'Verlag';

  @override
  String get bookInfoPublished => 'Veröffentlicht';

  @override
  String get bookInfoLanguage => 'Sprache';

  @override
  String get bookInfoFormat => 'Format';

  @override
  String get bookInfoFileSize => 'Dateigröße';

  @override
  String get bookInfoShelf => 'Regal';

  @override
  String get bookInfoSubjects => 'Themen';

  @override
  String get bookInfoDescription => 'Beschreibung';

  @override
  String seekToPercent(int percent) {
    return 'Loslassen für $percent%';
  }

  @override
  String get highlightAdded => 'Markiert';

  @override
  String get noteAdded => 'Notiz hinzugefügt';

  @override
  String get noteRemoved => 'Notiz entfernt';

  @override
  String get bookmarkAdded => 'Seite gemerkt';

  @override
  String get bookmarkRemoved => 'Lesezeichen entfernt';

  @override
  String get removeNote => 'Notiz entfernen';

  @override
  String get pageBookmarked => 'Diese Seite ist gemerkt';

  @override
  String get bookmarksSection => 'Lesezeichen';

  @override
  String get highlightsSection => 'Markierungen & Notizen';

  @override
  String alreadyInLibrary(String title) {
    return '„$title“ ist bereits in deiner Bibliothek';
  }

  @override
  String alreadyInLibraryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bücher sind bereits in deiner Bibliothek',
      one: '1 Buch ist bereits in deiner Bibliothek',
    );
    return '$_temp0';
  }

  @override
  String get noNewBooksInFolder => 'Keine neuen Bücher in diesem Ordner';

  @override
  String resultsCount(String count) {
    return '$count Ergebnisse';
  }

  @override
  String percentValue(int percent) {
    return '$percent%';
  }

  @override
  String pageOfTotal(int current, int total) {
    return '$current / $total';
  }

  @override
  String get titleSeparator => ' / ';

  @override
  String get fontSampleGlyph => 'Aa';

  @override
  String doneWithCount(int count) {
    return 'Fertig ($count)';
  }

  @override
  String fileSizeBytes(String size) {
    return '$size B';
  }

  @override
  String fileSizeKb(String size) {
    return '$size KB';
  }

  @override
  String fileSizeMb(String size) {
    return '$size MB';
  }

  @override
  String fileSizeGb(String size) {
    return '$size GB';
  }

  @override
  String get untitledBookFileName => 'book';

  @override
  String updateNotificationBody(String version) {
    return 'Version $version ist bereit. Tippe zum Aktualisieren.';
  }

  @override
  String get updateNotificationChannel => 'App-Updates';

  @override
  String get tapCardToChangeStyles =>
      'Tippe auf die Karte, um den Stil zu ändern';

  @override
  String get editQuoteCard => 'Karte bearbeiten';

  @override
  String get quoteText => 'Zitat';

  @override
  String get showBookTitle => 'Buchtitel anzeigen';

  @override
  String get showAuthor => 'Autor anzeigen';

  @override
  String get alignText => 'Text ausrichten';

  @override
  String get quoteImageSaved => 'Bild gespeichert';

  @override
  String get quoteImageFailed => 'Bild konnte nicht erstellt werden';

  @override
  String get systemDefault => 'Systemstandard';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageRussian => 'Русский';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languagePortuguese => 'Português';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageGerman => 'Deutsch';

  @override
  String get languageHindi => 'हिन्दी';
}
