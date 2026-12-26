// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String percentComplete(int percent) {
    return '$percent% पूरा';
  }

  @override
  String folderLabel(String name) {
    return 'फ़ोल्डर: $name';
  }

  @override
  String pageOf(int page, int total) {
    return 'पृष्ठ $page / $total';
  }

  @override
  String pageRangeHint(int total) {
    return '1 – $total';
  }

  @override
  String couldNotOpenPdf(String error) {
    return 'यह PDF नहीं खोला जा सका।\n$error';
  }

  @override
  String chapterBookmark(int number) {
    return 'अध्याय $number बुकमार्क';
  }

  @override
  String chapterN(int number) {
    return 'अध्याय $number';
  }

  @override
  String bookmarkAtPercent(int percent) {
    return '$percent% पर बुकमार्क';
  }

  @override
  String couldNotOpenBookFile(String error) {
    return 'इस किताब की फ़ाइल नहीं खोली जा सकी।\n$error';
  }

  @override
  String percentRead(int percent) {
    return '$percent% पढ़ा गया';
  }

  @override
  String importedBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count किताबें आयात की गईं',
      one: '1 किताब आयात की गई',
    );
    return '$_temp0';
  }

  @override
  String filePickerError(String error) {
    return 'फ़ाइल पिकर नहीं खोला जा सका: $error';
  }

  @override
  String addedBook(String title) {
    return '\"$title\" जोड़ी गई';
  }

  @override
  String addedBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count किताबें जोड़ी गईं',
      one: '1 किताब जोड़ी गई',
    );
    return '$_temp0';
  }

  @override
  String addedWithFailures(int added, int failed, String firstError) {
    return '$added जोड़ी गईं, $failed विफल रहीं: $firstError';
  }

  @override
  String noBooksInFolder(String formats) {
    return 'उस फ़ोल्डर में कोई किताब नहीं मिली ($formats)';
  }

  @override
  String addedFromFolder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'फ़ोल्डर से $count किताबें जोड़ी गईं',
      one: 'फ़ोल्डर से 1 किताब जोड़ी गई',
    );
    return '$_temp0';
  }

  @override
  String folderScanError(String error) {
    return 'फ़ोल्डर स्कैन नहीं किया जा सका: $error';
  }

  @override
  String searchResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'इस किताब में $count परिणाम',
      one: 'इस किताब में 1 परिणाम',
    );
    return '$_temp0';
  }

  @override
  String noResultsFor(String query) {
    return '\"$query\" के लिए कोई परिणाम नहीं मिला';
  }

  @override
  String noteN(int number) {
    return 'नोट $number';
  }

  @override
  String chapterLabel(String number) {
    return 'अध्याय $number';
  }

  @override
  String sectionLabel(String number) {
    return 'अनुभाग $number';
  }

  @override
  String get your => 'आपकी ';

  @override
  String get alwaysWithYou => '\nहमेशा आपके साथ।';

  @override
  String get openYourBooksReadOfflineAnd =>
      'अपनी किताबें खोलें, ऑफ़लाइन पढ़ें और बिना किसी\nध्यान भटकाव के हर पन्ने का आनंद लें।';

  @override
  String get importYour => 'आयात करें अपनी ';

  @override
  String get fourpageSupportsEpubBooks =>
      'Fourpage, EPUB किताबों का समर्थन करता है।';

  @override
  String get books => 'किताबें';

  @override
  String get skip => 'छोड़ें →';

  @override
  String get getStarted => 'शुरू करें';

  @override
  String get selectFolders => 'फ़ोल्डर चुनें';

  @override
  String get addBooks => 'किताबें जोड़ें';

  @override
  String get addBooksPlus => '+ किताबें जोड़ें';

  @override
  String get importFolder => 'फ़ोल्डर आयात करें';

  @override
  String get unknownAuthor => 'अज्ञात लेखक';

  @override
  String get recentReading => 'जारी रखें';

  @override
  String get pickUpWhereYouLeftOff => 'जहाँ आपने छोड़ा था वहीं से शुरू करें';

  @override
  String get viewAllYourBooks => 'अपनी सभी किताबें देखें';

  @override
  String get noBooksInYourLibrary => 'आपकी लाइब्रेरी में कोई किताब नहीं है';

  @override
  String get importEpubBooksToStartYour =>
      'पढ़ने की शुरुआत करने के लिए EPUB किताबें आयात करें।';

  @override
  String get importBooks => 'किताबें आयात करें';

  @override
  String get sortBy => 'क्रमबद्ध करें';

  @override
  String get allBooks => 'सभी किताबें';

  @override
  String get shelves => 'शेल्फ़';

  @override
  String get folders => 'फ़ोल्डर';

  @override
  String get noBooksFoundInThisFolder => 'इस फ़ोल्डर में कोई किताब नहीं मिली।';

  @override
  String get showAllBooks => 'सभी किताबें दिखाएँ';

  @override
  String get noBooksAvailableImportBooksTo =>
      'कोई किताब उपलब्ध नहीं है।\nअपनी लाइब्रेरी बनाने के लिए किताबें आयात करें!';

  @override
  String get clear => 'साफ़ करें';

  @override
  String get noShelvesYetImportBooksTo =>
      'अभी कोई शेल्फ़ नहीं है।\nउन्हें भरने के लिए किताबें आयात करें।';

  @override
  String get unshelved => 'बिना शेल्फ़';

  @override
  String get noFoldersYetImportAFolder =>
      'अभी कोई फ़ोल्डर नहीं है।\nयहाँ देखने के लिए EPUB का फ़ोल्डर आयात करें।';

  @override
  String get other => 'अन्य';

  @override
  String get fourpageImported => 'Fourpage/आयातित';

  @override
  String get home => 'होम';

  @override
  String get library => 'लाइब्रेरी';

  @override
  String get saved => 'सहेजा गया';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get goToPage => 'पृष्ठ पर जाएँ';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get go => 'जाएँ';

  @override
  String get goBack => 'वापस जाएँ';

  @override
  String get bookmarkedCurrentLocation => 'वर्तमान स्थान बुकमार्क किया गया!';

  @override
  String get theme => 'थीम';

  @override
  String get fontStyle => 'फ़ॉन्ट शैली';

  @override
  String get textSize => 'टेक्स्ट आकार';

  @override
  String get alignment => 'संरेखण';

  @override
  String get addBookmark => 'बुकमार्क जोड़ें';

  @override
  String get removeBookmark => 'बुकमार्क हटाएँ';

  @override
  String get vertical => 'लंबवत';

  @override
  String get horizontal => 'क्षैतिज';

  @override
  String get feedback => 'प्रतिक्रिया';

  @override
  String get feedbackIsnTAvailableYetCheck =>
      'प्रतिक्रिया अभी उपलब्ध नहीं है — जल्द ही फिर देखें!';

  @override
  String get customization => 'अनुकूलन';

  @override
  String get bookmarkThisPage => 'यह पृष्ठ बुकमार्क करें';

  @override
  String get searchInBook => 'किताब में खोजें';

  @override
  String get copiedToClipboard => 'क्लिपबोर्ड पर कॉपी किया गया';

  @override
  String get addNote => 'नोट जोड़ें';

  @override
  String get writeANote => 'नोट लिखें…';

  @override
  String get save => 'सहेजें';

  @override
  String get highlightRemoved => 'हाइलाइट हटाया गया';

  @override
  String get undo => 'पूर्ववत करें';

  @override
  String get lastChapter => 'अंतिम अध्याय';

  @override
  String get firstChapter => 'पहला अध्याय';

  @override
  String get releaseToOpen => 'खोलने के लिए छोड़ें';

  @override
  String get nextChapter => 'अगला अध्याय';

  @override
  String get previousChapter => 'पिछला अध्याय';

  @override
  String get stillOpeningThisBook => 'यह किताब अभी खुल रही है…';

  @override
  String get reload => 'पुनः लोड करें';

  @override
  String get chapters => 'अध्याय';

  @override
  String get copy => 'कॉपी करें';

  @override
  String get search => 'खोजें';

  @override
  String get share => 'साझा करें';

  @override
  String get bookmark => 'बुकमार्क';

  @override
  String get quotes => 'उद्धरण';

  @override
  String get notes => 'नोट्स';

  @override
  String get noSavedQuotesYetHighlightText =>
      'अभी कोई उद्धरण सहेजा नहीं गया है।\nउद्धरण सहेजने के लिए पढ़ते समय टेक्स्ट हाइलाइट करें!';

  @override
  String get noBookmarksSavedTapBookmarkWhile =>
      'कोई बुकमार्क सहेजा नहीं गया है।\nपृष्ठ सहेजने के लिए पढ़ते समय बुकमार्क पर टैप करें!';

  @override
  String get noNotesCreatedYet => 'अभी कोई नोट नहीं बनाया गया है।';

  @override
  String get note => 'नोट';

  @override
  String get searchBooks => 'किताबें खोजें';

  @override
  String get noMatchingBooksFound => 'कोई मिलती-जुलती किताब नहीं मिली';

  @override
  String get paper => 'कागज़';

  @override
  String get sepia => 'सेपिया';

  @override
  String get night => 'रात';

  @override
  String get forest => 'जंगल';

  @override
  String get black => 'काला';

  @override
  String get applyToAllBooks => 'सभी किताबों पर लागू करें?';

  @override
  String get everyBookInYourLibraryWill =>
      'आपकी लाइब्रेरी की हर किताब इन पठन सेटिंग्स का उपयोग करेगी। आप किसी एक किताब को उसके रीडर मेनू से फिर भी बदल सकते हैं।';

  @override
  String get apply => 'लागू करें';

  @override
  String get readingSettingsAppliedToAllBooks =>
      'पठन सेटिंग्स सभी किताबों पर लागू की गईं';

  @override
  String get noEpubBooksFoundInThis =>
      'इस फ़ोल्डर में कोई EPUB किताब नहीं मिली';

  @override
  String get appearance => 'स्वरूप';

  @override
  String get appTheme => 'ऐप थीम';

  @override
  String get system => 'सिस्टम';

  @override
  String get light => 'लाइट';

  @override
  String get dark => 'डार्क';

  @override
  String get reading => 'पठन';

  @override
  String get defaultsForBooksYouHavenT =>
      'उन किताबों के लिए डिफ़ॉल्ट जिन्हें आपने अभी बदला नहीं है';

  @override
  String get bookTheme => 'किताब थीम';

  @override
  String get textSize2 => 'टेक्स्ट आकार';

  @override
  String get lineSpacing => 'पंक्ति अंतराल';

  @override
  String get paragraphSpacing => 'पैराग्राफ़ अंतराल';

  @override
  String get justified => 'जस्टिफ़ाइड';

  @override
  String get centered => 'केंद्र में';

  @override
  String get left => 'बाएँ';

  @override
  String get readingMode => 'पठन मोड';

  @override
  String get scrollChapter => 'अध्याय स्क्रॉल करें';

  @override
  String get pages => 'पृष्ठ';

  @override
  String get hapticsOnChapterSwipe => 'अध्याय बदलने पर कंपन';

  @override
  String get dynamicBookBackground => 'डायनामिक किताब पृष्ठभूमि';

  @override
  String get removeHighlight => 'हाइलाइट हटाएँ';

  @override
  String get originalLayout => 'मूल लेआउट';

  @override
  String get fastLayout => 'तेज़ लेआउट';

  @override
  String get openedInOriginalLayout =>
      'यह किताब अपने मूल लेआउट में खुलती है (जटिल फ़ॉर्मेटिंग)';

  @override
  String get dynamicBookBackgroundCaption =>
      'लाइट मोड में सेपिया पृष्ठ और डार्क मोड में गहरे पृष्ठ, ऐप थीम के अनुसार';

  @override
  String get applyToAllBooks2 => 'सभी किताबों पर लागू करें';

  @override
  String get libraryStorage => 'लाइब्रेरी और स्टोरेज';

  @override
  String get defaultSort => 'डिफ़ॉल्ट क्रम';

  @override
  String get folderAccess => 'फ़ोल्डर अनुमति';

  @override
  String get neededToFindBooksInsideFolders =>
      'आपके द्वारा स्कैन किए गए फ़ोल्डरों में किताबें खोजने के लिए आवश्यक';

  @override
  String get allowed => 'अनुमत';

  @override
  String get allow => 'अनुमति दें';

  @override
  String get scannedFolders => 'स्कैन किए गए फ़ोल्डर';

  @override
  String get noneYetAddOneFromThe =>
      'अभी कोई नहीं — लाइब्रेरी में + बटन से जोड़ें';

  @override
  String get scanAgain => 'फिर से स्कैन करें';

  @override
  String get stopTrackingFolder => 'फ़ोल्डर ट्रैक करना बंद करें';

  @override
  String get about => 'परिचय';

  @override
  String get privateByDesign => 'मूल रूप से निजी';

  @override
  String get booksNotesAndProgressAreStored =>
      'किताबें, नोट्स और प्रगति केवल इस डिवाइस पर सहेजे जाते हैं। कोई खाता नहीं, कोई ट्रैकिंग नहीं।';

  @override
  String get formats => 'फ़ॉर्मेट';

  @override
  String get epub2AndEpub3 => 'EPUB 2 और EPUB 3';

  @override
  String get wordDocx => 'Word (.docx)';

  @override
  String get text => 'टेक्स्ट';

  @override
  String get markdown => 'Markdown';

  @override
  String get nothingImported => 'कुछ भी आयात नहीं हुआ';

  @override
  String get thisFolderCanTBeRead =>
      'यह फ़ोल्डर पढ़ा नहीं जा सकता। सेटिंग्स में फ़ोल्डर अनुमति दें, या किताबें चुनें।';

  @override
  String get recentlyAdded => 'हाल ही में जोड़ी गईं';

  @override
  String get titleAZ => 'शीर्षक (A–Z)';

  @override
  String get authorAZ => 'लेखक (A–Z)';

  @override
  String get readingProgress => 'पठन प्रगति';

  @override
  String get allowAccessToYourBooks => 'अपनी किताबों तक पहुँच की अनुमति दें';

  @override
  String get notNow => 'अभी नहीं';

  @override
  String get openSettings => 'सेटिंग्स खोलें';

  @override
  String get importBooks2 => 'किताबें आयात करें';

  @override
  String get importing => 'आयात हो रहा है…';

  @override
  String get chooseFiles => 'किताबें चुनें';

  @override
  String get scanAFolder => 'फ़ोल्डर स्कैन करें';

  @override
  String get themingCustomization => 'थीम और अनुकूलन';

  @override
  String get screenMode => 'स्क्रीन मोड';

  @override
  String get typeAWordOrSentenceTo =>
      'किताब में खोजने के लिए शब्द या वाक्य लिखें';

  @override
  String get loadingChapters => 'अध्याय लोड हो रहे हैं…';

  @override
  String get noNotesSavedInThisBook =>
      'इस किताब में कोई नोट सहेजा नहीं गया है।';

  @override
  String get tapPlayToStartListening =>
      'सुनना शुरू करने के लिए प्ले पर टैप करें।';

  @override
  String get paginated => 'पृष्ठानुसार';

  @override
  String get scrolled => 'स्क्रॉल';

  @override
  String get brightness => 'चमक';

  @override
  String get untitled => 'बिना शीर्षक';

  @override
  String get noNotesYetSelectTextWhile =>
      'अभी कोई नोट नहीं।\nजोड़ने के लिए पढ़ते समय टेक्स्ट चुनें।';

  @override
  String get allFilesAccessExplanation =>
      'Android डिफ़ॉल्ट रूप से फ़ोल्डरों में EPUB फ़ाइलों को ऐप्स से छुपाता है। फ़ोल्डर के अंदर किताबें खोजने के लिए Fourpage को \"सभी फ़ाइलों की पहुँच\" चाहिए।\n\nअगली स्क्रीन पर Fourpage के लिए इसे चालू करें, फिर वापस आएँ।';

  @override
  String get importErrorLegacyDoc =>
      'पुरानी Word (.doc) फ़ाइलें समर्थित नहीं हैं — इसे .docx या PDF के रूप में सहेजें।';

  @override
  String get importErrorUnknownType => 'यह फ़ाइल प्रकार समर्थित नहीं है।';

  @override
  String get importErrorDamaged => 'यह फ़ाइल क्षतिग्रस्त है।';

  @override
  String get importErrorNotWord => 'यह Word दस्तावेज़ नहीं है।';

  @override
  String get importErrorLegacyPpt =>
      'पुरानी PowerPoint (.ppt) फ़ाइलें समर्थित नहीं हैं — इसे .pptx या PDF के रूप में सहेजें।';

  @override
  String get importErrorNotPresentation => 'यह PowerPoint प्रस्तुति नहीं है।';

  @override
  String get importErrorEmpty => 'फ़ाइल खाली है।';

  @override
  String get importErrorPdfUnsupported =>
      'इस डिवाइस पर PDF अभी समर्थित नहीं है।';

  @override
  String get reminderContinueTitle => 'पढ़ने का समय';

  @override
  String reminderContinueBody(String title, int percent) {
    return '$title जारी रखें — $percent% पूरा';
  }

  @override
  String get breakReminderTitle => 'विराम का समय';

  @override
  String breakReminderBody(int minutes) {
    return 'आप $minutes मिनट से पढ़ रहे हैं। अपनी आँखों को थोड़ा आराम दें।';
  }

  @override
  String get keepReading => 'पढ़ते रहें';

  @override
  String get takeABreak => 'विराम लें';

  @override
  String get language => 'भाषा';

  @override
  String get moreLanguagesSoon => 'जल्द ही और भाषाएँ आएँगी';

  @override
  String get remindersAndNotifications => 'रिमाइंडर और सूचनाएँ';

  @override
  String get breakReminder => 'विराम रिमाइंडर';

  @override
  String get breakReminderCaption =>
      'बिना रुके इतनी देर पढ़ने के बाद विराम का सुझाव दें';

  @override
  String get off => 'बंद';

  @override
  String durationMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours घंटे $minutes मिनट';
  }

  @override
  String get durationUnderAMinute => '< 1 मिनट';

  @override
  String get dailyReadingReminder => 'दैनिक पठन रिमाइंडर';

  @override
  String get dailyReadingReminderCaption =>
      'अपनी वर्तमान किताब जारी रखने की सूचना';

  @override
  String get notificationSound => 'सूचना ध्वनि';

  @override
  String get soundDefault => 'डिफ़ॉल्ट';

  @override
  String get soundSilent => 'मौन';

  @override
  String get soundCustom => 'कस्टम ध्वनि';

  @override
  String get soundChoose => 'चुनें…';

  @override
  String get sendTestNotification => 'परीक्षण सूचना भेजें';

  @override
  String get testNotificationBody => 'रिमाइंडर ऐसे दिखेंगे।';

  @override
  String get notificationsBlocked =>
      'Fourpage के लिए सूचनाएँ बंद हैं। सिस्टम सेटिंग्स में अनुमति दें।';

  @override
  String get haptics => 'हैप्टिक्स';

  @override
  String get vibrationFeedback => 'कंपन फ़ीडबैक';

  @override
  String get vibrationStrength => 'तीव्रता';

  @override
  String get strengthLight => 'हल्का';

  @override
  String get strengthMedium => 'मध्यम';

  @override
  String get strengthHeavy => 'तेज़';

  @override
  String get resetLibrary => 'लाइब्रेरी रीसेट करें';

  @override
  String get resetLibraryTitle => 'लाइब्रेरी रीसेट करें?';

  @override
  String get resetLibraryBody =>
      'इससे इस डिवाइस से हर किताब, हाइलाइट, नोट, बुकमार्क, पठन प्रगति और आँकड़े हट जाएँगे। आपकी सेटिंग्स बनी रहेंगी। यह क्रिया वापस नहीं की जा सकती।';

  @override
  String get resetLibraryConfirm => 'रीसेट करें';

  @override
  String get libraryResetDone => 'लाइब्रेरी रीसेट हो गई';

  @override
  String get readingStats => 'पठन आँकड़े';

  @override
  String get rateFourpage => 'Fourpage को रेट करें';

  @override
  String get shareFourpage => 'Fourpage साझा करें';

  @override
  String get supportTheProject => 'परियोजना का समर्थन करें';

  @override
  String get supportTheProjectCaption =>
      'Fourpage मुफ़्त, ऑफ़लाइन और विज्ञापन-रहित है। रेटिंग या दोस्तों के साथ साझा करना इसे आगे बढ़ाता है।';

  @override
  String get storeUnavailable => 'ऐप स्टोर नहीं खोला जा सका।';

  @override
  String shareMessage(String url) {
    return 'मैं Fourpage के साथ पढ़ रहा हूँ, जो एक मुफ़्त ऑफ़लाइन बुक रीडर है: $url';
  }

  @override
  String get statToday => 'आज';

  @override
  String get statThisWeek => 'इस सप्ताह';

  @override
  String get statTotalReading => 'कुल पठन';

  @override
  String get statStreak => 'श्रृंखला';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन',
      one: '1 दिन',
    );
    return '$_temp0';
  }

  @override
  String get statSpeed => 'पठन गति';

  @override
  String wordsPerMinute(int wpm) {
    return '$wpm शब्द/मिनट';
  }

  @override
  String get statBooks => 'किताबें';

  @override
  String booksStartedFinished(int started, int finished) {
    return '$started शुरू · $finished समाप्त';
  }

  @override
  String get statScreenTimeToday => 'आज का स्क्रीन समय';

  @override
  String get statScreenTimeTotal => 'कुल स्क्रीन समय';

  @override
  String get suggestions => 'सुझाव';

  @override
  String get timePerBook => 'प्रति किताब समय';

  @override
  String get noReadingYet => 'अभी कोई पठन दर्ज नहीं हुआ है।';

  @override
  String get removedBook => 'किताब हटाई गई';

  @override
  String sessionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सत्र',
      one: '1 सत्र',
    );
    return '$_temp0';
  }

  @override
  String get insightStartReading =>
      'अपनी पढ़ाई ट्रैक करने के लिए कोई किताब खोलें।';

  @override
  String insightContinueBook(String title, int percent) {
    return '$title जारी रखें — आपने $percent% पढ़ लिया है।';
  }

  @override
  String insightTimeLeft(String title, String time) {
    return 'आपकी गति से $title में लगभग $time बाकी है।';
  }

  @override
  String insightStreak(int days) {
    return '$days-दिन की पठन श्रृंखला — इसे जारी रखें!';
  }

  @override
  String insightBelowAverage(int minutes) {
    return 'आप आमतौर पर दिन में लगभग $minutes मिनट पढ़ते हैं। आज का एक छोटा सत्र आदत बनाए रखेगा।';
  }

  @override
  String insightFinishOne(int count) {
    return 'आपकी $count किताबें जारी हैं — एक पूरी करना अच्छा लगेगा।';
  }

  @override
  String get widgetEmpty => 'Fourpage में कोई किताब खोलें';

  @override
  String get define => 'परिभाषा';

  @override
  String get dictionaryOffline =>
      'शब्दकोश तक नहीं पहुँचा जा सका। इंटरनेट कनेक्शन जाँचें और फिर प्रयास करें।';

  @override
  String get noDefinitionFound => 'इस शब्द की कोई परिभाषा नहीं मिली।';

  @override
  String get tryAgain => 'फिर प्रयास करें';

  @override
  String get synonyms => 'पर्यायवाची';

  @override
  String pagesLeftInBook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'किताब में $count पृष्ठ बाकी',
      one: 'किताब में 1 पृष्ठ बाकी',
    );
    return '$_temp0';
  }

  @override
  String get contentPadding => 'पृष्ठ मार्जिन';

  @override
  String get contentPaddingCaption => 'किताब के टेक्स्ट के बाएँ और दाएँ स्थान';

  @override
  String get newShelf => 'नई शेल्फ़';

  @override
  String get shelfName => 'शेल्फ़ का नाम';

  @override
  String get create => 'बनाएँ';

  @override
  String get rename => 'नाम बदलें';

  @override
  String get renameShelf => 'शेल्फ़ का नाम बदलें';

  @override
  String get deleteShelf => 'शेल्फ़ हटाएँ';

  @override
  String get delete => 'हटाएँ';

  @override
  String get done => 'पूर्ण';

  @override
  String deleteShelfBody(String name) {
    return '\"$name\" हटा दी जाएगी। इसकी किताबें बिना शेल्फ़ के आपकी लाइब्रेरी में रहेंगी।';
  }

  @override
  String get shelfNameTaken => 'इस नाम की शेल्फ़ पहले से है';

  @override
  String get shelfOptions => 'शेल्फ़ विकल्प';

  @override
  String addBooksToShelf(String name) {
    return '$name में किताबें जोड़ें';
  }

  @override
  String get noBooksToAdd => 'हर किताब पहले से ही इस शेल्फ़ पर है।';

  @override
  String get moveToShelf => 'शेल्फ़ में ले जाएँ';

  @override
  String get removeFromShelf => 'शेल्फ़ से हटाएँ';

  @override
  String get dropToRemoveFromShelf => 'शेल्फ़ से हटाने के लिए छोड़ें';

  @override
  String get dropToCreateShelf => 'नई शेल्फ़ के लिए छोड़ें';

  @override
  String get emptyShelfHint => 'खाली। किसी किताब को दबाकर रखें और यहाँ खींचें।';

  @override
  String get shelvesDragHint =>
      'कवर को दबाकर रखें और उसे दूसरी शेल्फ़ पर ले जाने के लिए खींचें।';

  @override
  String movedToShelf(String name) {
    return '$name में ले जाया गया';
  }

  @override
  String removedFromShelf(String name) {
    return '$name से हटाया गया';
  }

  @override
  String shelfCreated(String name) {
    return 'शेल्फ़ \"$name\" बनाई गई';
  }

  @override
  String shelfBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count किताबें',
      one: '1 किताब',
    );
    return '$_temp0';
  }

  @override
  String get openBook => 'खोलें';

  @override
  String get noShelvesCreateOne =>
      'अभी कोई शेल्फ़ नहीं। पहली बनाने के लिए नई शेल्फ़ पर टैप करें।';

  @override
  String get manageShelvesCaption =>
      'यहाँ शेल्फ़ बनाएँ, नाम बदलें, क्रम बदलें और हटाएँ। किताबों को लाइब्रेरी › शेल्फ़ में ले जाएँ।';

  @override
  String get appGuide => 'ऐप गाइड';

  @override
  String get appGuideIntro => 'आप ऐप में क्या-क्या कर सकते हैं और कैसे करें।';

  @override
  String get guideAddingBooks => 'किताबें जोड़ना';

  @override
  String get guideImportFiles =>
      'होम या लाइब्रेरी के ऊपर + पर टैप करें, फिर किताबें चुनें। EPUB और PDF वैसे ही खुलते हैं; TXT, Markdown, HTML और DOCX किताबों में बदल दिए जाते हैं।';

  @override
  String get guideScanFolder =>
      '+ पर टैप करें और फिर फ़ोल्डर स्कैन करें चुनकर उसकी सभी किताबें आयात करें। सेटिंग्स › लाइब्रेरी में स्कैन किए गए फ़ोल्डर दिखते हैं: फिर से स्कैन करें या ट्रैक करना बंद करें।';

  @override
  String get guideFolderAccess =>
      'Android पर फ़ोल्डर स्कैन करने के लिए सेटिंग्स में फ़ोल्डर अनुमति दें।';

  @override
  String get guideHomeTitle => 'होम और खोज';

  @override
  String get guideRecent =>
      'जारी रखें में आखिरी खोली गई किताबें दिखती हैं। जहाँ छोड़ा था वहाँ से पढ़ने के लिए किसी एक पर टैप करें।';

  @override
  String get guideSearchBooks =>
      'शीर्षक या लेखक से किताब खोजने के लिए खोज बार पर टैप करें।';

  @override
  String get guideLibraryTitle => 'लाइब्रेरी';

  @override
  String get guideLibraryTabs =>
      'सभी किताबें हर किताब दिखाती है, शेल्फ़ उन्हें समूहित करती हैं, फ़ोल्डर दिखाते हैं कि वे कहाँ से आई हैं।';

  @override
  String get guideSort =>
      'क्रम बदलने के लिए पहले से चुने गए टैब पर टैप करें (हाल ही में जोड़ी गईं, शीर्षक, लेखक, प्रगति)। डिफ़ॉल्ट क्रम सेटिंग्स में चुनें।';

  @override
  String get guideFolders =>
      'केवल उसकी किताबें देखने के लिए किसी फ़ोल्डर पर टैप करें। सब कुछ फिर से देखने के लिए साफ़ करें पर टैप करें।';

  @override
  String get guideShelvesTitle => 'शेल्फ़';

  @override
  String get guideNewShelf =>
      'शेल्फ़ बनाने के लिए लाइब्रेरी › शेल्फ़ › नई शेल्फ़ या सेटिंग्स › शेल्फ़ पर जाएँ।';

  @override
  String get guideDragBook =>
      'किताब का कवर दबाकर रखें और दूसरी शेल्फ़ पर खींचें। हटाने के लिए शेल्फ़ से हटाने के लिए छोड़ें पर, या नई शेल्फ़ के लिए छोड़ें पर रखें।';

  @override
  String get guideShelfMenu =>
      'किताबें जोड़ने, नाम बदलने या हटाने के लिए शेल्फ़ पर ⋮ पर टैप करें। शेल्फ़ हटाने से किताबें सुरक्षित रहती हैं।';

  @override
  String get guideShelfOpen =>
      'सभी किताबें देखने के लिए शेल्फ़ के नाम पर टैप करें। किताब को ले जाने या हटाने के लिए उसे दबाकर रखें।';

  @override
  String get guideLongPressList =>
      'सभी किताबें में किसी किताब को शेल्फ़ पर रखने के लिए उसे दबाकर रखें।';

  @override
  String get guideReorderShelves =>
      'सेटिंग्स › शेल्फ़ में हैंडल खींचकर शेल्फ़ का क्रम बदलें।';

  @override
  String get guideReaderTitle => 'पठन';

  @override
  String get guideTapControls =>
      'ऊपर और नीचे की पट्टियाँ दिखाने या छिपाने के लिए पृष्ठ पर टैप करें।';

  @override
  String get guideTurnPages =>
      'पृष्ठ पलटने के लिए बाएँ या दाएँ स्वाइप करें। कीबोर्ड: तीर कुंजियाँ, स्पेस, पेज अप/डाउन।';

  @override
  String get guideScrolledMode =>
      'स्क्रॉल मोड में ऊपर-नीचे स्क्रॉल करें; अगले या पिछले अध्याय पर जाने के लिए अध्याय के अंत में किनारे तक खींचें जब तक घेरा भर न जाए।';

  @override
  String get guideZoomStrip =>
      'पट्टियाँ दिखते समय पृष्ठ एक पट्टी में छोटे हो जाते हैं: देखने के लिए स्वाइप करें, जाने के लिए किसी पृष्ठ पर टैप करें।';

  @override
  String get guideScrubber =>
      'किताब में तेज़ी से आगे-पीछे जाने के लिए नीचे की पट्टी खींचें या टैप करें। अध्याय और नोट्स के लिए बाकी हिस्से पर टैप करें।';

  @override
  String get guideCustomize =>
      'ऊपरी बार में Aa इस किताब की थीम, फ़ॉन्ट, टेक्स्ट आकार, पंक्ति अंतराल, संरेखण और पठन मोड बदलता है।';

  @override
  String get guideBookmark =>
      'पृष्ठ बुकमार्क करने के लिए बुकमार्क आइकन पर टैप करें (कीबोर्ड: B)।';

  @override
  String get guideSearchInBook =>
      'किताब के अंदर खोजने के लिए ऊपरी बार में खोज आइकन का उपयोग करें।';

  @override
  String get guideSelectionTitle => 'हाइलाइट और नोट्स';

  @override
  String get guideSelectText =>
      'किसी शब्द को चुनने के लिए उसे दबाकर रखें, फिर अधिक चुनने के लिए हैंडल खींचें।';

  @override
  String get guideSelectionMenu =>
      'मेनू से हाइलाइट रंग चुनें, या नोट जोड़ें, कॉपी करें, खोजें, साझा करें और परिभाषा (शब्दकोश) चुनें।';

  @override
  String get guideTapHighlight =>
      'रंग बदलने या हटाने के लिए हाइलाइट पर टैप करें।';

  @override
  String get guideSavedTab =>
      'सहेजा गया टैब हर किताब के आपके बुकमार्क, उद्धरण (हाइलाइट) और नोट्स इकट्ठा करता है। वहाँ किताब खोलने के लिए किसी एक पर टैप करें।';

  @override
  String get guidePdfTitle => 'PDF';

  @override
  String get guidePdf =>
      'ज़ूम के लिए पिंच करें, घुमाने के लिए खींचें, ज़ूम इन/आउट के लिए डबल-टैप करें। पृष्ठ पर जाएँ का उपयोग करें।';

  @override
  String get guideSettingsTitle => 'सेटिंग्स';

  @override
  String get guideAppearance => 'स्वरूप: ऐप थीम (सिस्टम, लाइट, डार्क) और भाषा।';

  @override
  String get guideReadingDefaults =>
      'पठन: उन किताबों के लिए थीम, टेक्स्ट आकार, अंतराल, संरेखण, मोड और पृष्ठ मार्जिन जिन्हें आपने नहीं बदला है। सभी किताबों पर लागू करें हर किताब को ओवरराइट करता है।';

  @override
  String get guideDynamicBackground =>
      'डायनामिक किताब पृष्ठभूमि किताबों को ऐप थीम के अनुसार बनाती है: लाइट में सेपिया, डार्क में डार्क।';

  @override
  String get guideReminders =>
      'रिमाइंडर: पढ़ते समय विराम रिमाइंडर, दैनिक पठन रिमाइंडर और उसकी ध्वनि।';

  @override
  String get guideHaptics =>
      'हैप्टिक्स: कंपन चालू/बंद, तीव्रता, और अध्याय स्वाइप करने पर हल्का कंपन।';

  @override
  String get guideLibrarySettings =>
      'लाइब्रेरी और स्टोरेज: किताबों की संख्या, डिफ़ॉल्ट क्रम, फ़ोल्डर अनुमति, स्कैन किए गए फ़ोल्डर, पठन आँकड़े और लाइब्रेरी रीसेट करें।';

  @override
  String get checkForUpdates => 'अपडेट जाँचें';

  @override
  String get updateAvailableTitle => 'अपडेट उपलब्ध है';

  @override
  String updateAvailableBody(String version) {
    return 'संस्करण $version इंस्टॉल के लिए तैयार है।';
  }

  @override
  String get updateNow => 'अपडेट करें';

  @override
  String get later => 'बाद में';

  @override
  String get skipThisVersion => 'यह संस्करण छोड़ें';

  @override
  String downloadingUpdate(int percent) {
    return 'डाउनलोड हो रहा है… $percent%';
  }

  @override
  String get installUpdate => 'इंस्टॉल करें';

  @override
  String get allowInstallsHint =>
      'Fourpage को ऐप इंस्टॉल करने की अनुमति दें, फिर दोबारा इंस्टॉल करें पर टैप करें।';

  @override
  String get upToDate => 'आपके पास नवीनतम संस्करण है';

  @override
  String get updateCheckFailed =>
      'अपडेट की जाँच नहीं हो सकी। अपना कनेक्शन जाँचें।';

  @override
  String get updateDownloadFailed => 'डाउनलोड विफल। फिर से प्रयास करें।';

  @override
  String get whatsNew => 'नया क्या है';

  @override
  String versionLabel(String version) {
    return 'संस्करण $version';
  }

  @override
  String get buildGithub => 'GitHub बिल्ड · GitHub Releases से अपडेट';

  @override
  String get buildPlaystore =>
      'Play Store बिल्ड · Google Play के माध्यम से अपडेट';

  @override
  String get supportOnKofi => 'Ko-fi पर समर्थन करें';

  @override
  String get supportOnKofiCaption =>
      'Fourpage मुफ़्त, ऑफ़लाइन और विज्ञापन-रहित है। एक कॉफ़ी इसे चलाए रखती है।';

  @override
  String get starOnGithub => 'GitHub पर स्टार दें';

  @override
  String get starOnGithubCaption =>
      'स्टार अन्य पाठकों को ऐप खोजने में मदद करते हैं। अनुवाद और सुधार भी वहाँ स्वागत योग्य हैं।';

  @override
  String get linkUnavailable => 'लिंक नहीं खोला जा सका';

  @override
  String get guideUpdatesTitle => 'अपडेट और समर्थन';

  @override
  String get guideUpdates =>
      'ऐप दिन में एक बार नए संस्करण की जाँच करता है। सेटिंग्स › परिचय › अपडेट जाँचें अभी जाँचता है।';

  @override
  String get guideSupport =>
      'सेटिंग्स › परिचय: Ko-fi पर समर्थन करें, GitHub पर स्टार दें, रेट करें या साझा करें।';

  @override
  String get continueReading => 'पढ़ना जारी रखें';

  @override
  String get noBookSelected => 'विवरण देखने के लिए कोई किताब चुनें';

  @override
  String get contents => 'विषय-सूची';

  @override
  String get readingSettings => 'पठन सेटिंग्स';

  @override
  String get showContents => 'विषय-सूची दिखाएँ';

  @override
  String get hideContents => 'विषय-सूची छिपाएँ';

  @override
  String get showSettingsPane => 'सेटिंग्स दिखाएँ';

  @override
  String get hideSettingsPane => 'सेटिंग्स छिपाएँ';

  @override
  String get notOnAShelf => 'किसी शेल्फ़ पर नहीं';

  @override
  String get aboutThisBook => 'इस किताब के बारे में';

  @override
  String get shareBookFile => 'किताब की फ़ाइल साझा करें';

  @override
  String get couldNotShareBook => 'यह किताब साझा नहीं की जा सकी';

  @override
  String get removeFromLibrary => 'लाइब्रेरी से हटाएँ';

  @override
  String removeFromLibraryBody(String title) {
    return '\"$title\" अपनी पठन प्रगति, हाइलाइट और बुकमार्क के साथ हटा दी जाएगी।';
  }

  @override
  String get removeFromLibraryKeepsFile =>
      'आपके डिवाइस की मूल फ़ाइल नहीं हटाई जाएगी।';

  @override
  String get deleteOriginalFile => 'मूल फ़ाइल भी हटाएँ';

  @override
  String deleteOriginalFileHint(String path) {
    return 'आपके डिवाइस से $path हटा देता है। यह वापस नहीं किया जा सकता।';
  }

  @override
  String get remove => 'हटाएँ';

  @override
  String removedFromLibrary(String title) {
    return '\"$title\" हटाई गई';
  }

  @override
  String removedAndDeletedFile(String title) {
    return '\"$title\" हटाई गई और मूल फ़ाइल भी हटा दी गई';
  }

  @override
  String removedButFileKept(String title) {
    return '\"$title\" हटाई गई, लेकिन मूल फ़ाइल नहीं हटाई जा सकी';
  }

  @override
  String get removeFromContinue => 'जारी रखें से हटाएँ';

  @override
  String get removedFromContinue => 'जारी रखें से हटाया गया';

  @override
  String get bookInfoPublisher => 'प्रकाशक';

  @override
  String get bookInfoPublished => 'प्रकाशित';

  @override
  String get bookInfoLanguage => 'भाषा';

  @override
  String get bookInfoFormat => 'फ़ॉर्मेट';

  @override
  String get bookInfoFileSize => 'फ़ाइल आकार';

  @override
  String get bookInfoShelf => 'शेल्फ़';

  @override
  String get bookInfoSubjects => 'विषय';

  @override
  String get bookInfoDescription => 'विवरण';

  @override
  String seekToPercent(int percent) {
    return '$percent% पर जाने के लिए छोड़ें';
  }

  @override
  String get highlightAdded => 'हाइलाइट किया गया';

  @override
  String get noteAdded => 'नोट जोड़ा गया';

  @override
  String get noteRemoved => 'नोट हटाया गया';

  @override
  String get bookmarkAdded => 'पृष्ठ बुकमार्क किया गया';

  @override
  String get bookmarkRemoved => 'बुकमार्क हटाया गया';

  @override
  String get removeNote => 'नोट हटाएँ';

  @override
  String get pageBookmarked => 'यह पृष्ठ बुकमार्क है';

  @override
  String get bookmarksSection => 'बुकमार्क';

  @override
  String get highlightsSection => 'हाइलाइट और नोट्स';

  @override
  String alreadyInLibrary(String title) {
    return '\"$title\" पहले से आपकी लाइब्रेरी में है';
  }

  @override
  String alreadyInLibraryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count किताबें पहले से आपकी लाइब्रेरी में हैं',
      one: '1 किताब पहले से आपकी लाइब्रेरी में है',
    );
    return '$_temp0';
  }

  @override
  String get noNewBooksInFolder => 'इस फ़ोल्डर में कोई नई किताब नहीं है';

  @override
  String resultsCount(String count) {
    return '$count परिणाम';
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
  String get fontSampleGlyph => 'अआ';

  @override
  String doneWithCount(int count) {
    return 'पूर्ण ($count)';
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
    return 'संस्करण $version तैयार है। अपडेट करने के लिए टैप करें।';
  }

  @override
  String get updateNotificationChannel => 'ऐप अपडेट';

  @override
  String get tapCardToChangeStyles => 'शैली बदलने के लिए कार्ड पर टैप करें';

  @override
  String get editQuoteCard => 'कार्ड संपादित करें';

  @override
  String get quoteText => 'उद्धरण';

  @override
  String get showBookTitle => 'किताब का शीर्षक दिखाएँ';

  @override
  String get showAuthor => 'लेखक दिखाएँ';

  @override
  String get alignText => 'टेक्स्ट संरेखित करें';

  @override
  String get quoteImageSaved => 'छवि सहेजी गई';

  @override
  String get quoteImageFailed => 'छवि नहीं बनाई जा सकी';

  @override
  String get systemDefault => 'सिस्टम डिफ़ॉल्ट';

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
