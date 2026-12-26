// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String percentComplete(int percent) {
    return '$percent% завершено';
  }

  @override
  String folderLabel(String name) {
    return 'Папка: $name';
  }

  @override
  String pageOf(int page, int total) {
    return 'Стр. $page из $total';
  }

  @override
  String pageRangeHint(int total) {
    return '1 – $total';
  }

  @override
  String couldNotOpenPdf(String error) {
    return 'Не удалось открыть этот PDF.\n$error';
  }

  @override
  String chapterBookmark(int number) {
    return 'Закладка в главе $number';
  }

  @override
  String chapterN(int number) {
    return 'Глава $number';
  }

  @override
  String bookmarkAtPercent(int percent) {
    return 'Закладка на $percent%';
  }

  @override
  String couldNotOpenBookFile(String error) {
    return 'Не удалось открыть файл книги.\n$error';
  }

  @override
  String percentRead(int percent) {
    return 'Прочитано $percent%';
  }

  @override
  String importedBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Импортировано $count книг',
      many: 'Импортировано $count книг',
      few: 'Импортировано $count книги',
      one: 'Импортирована 1 книга',
    );
    return '$_temp0';
  }

  @override
  String filePickerError(String error) {
    return 'Не удалось открыть выбор файлов: $error';
  }

  @override
  String addedBook(String title) {
    return 'Добавлено: «$title»';
  }

  @override
  String addedBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Добавлено $count книг',
      many: 'Добавлено $count книг',
      few: 'Добавлено $count книги',
      one: 'Добавлена 1 книга',
    );
    return '$_temp0';
  }

  @override
  String addedWithFailures(int added, int failed, String firstError) {
    return 'Добавлено: $added, ошибок: $failed: $firstError';
  }

  @override
  String noBooksInFolder(String formats) {
    return 'В этой папке не найдено книг ($formats)';
  }

  @override
  String addedFromFolder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Добавлено $count книг из папки',
      many: 'Добавлено $count книг из папки',
      few: 'Добавлено $count книги из папки',
      one: 'Добавлена 1 книга из папки',
    );
    return '$_temp0';
  }

  @override
  String folderScanError(String error) {
    return 'Не удалось просканировать папку: $error';
  }

  @override
  String searchResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count результатов в этой книге',
      many: '$count результатов в этой книге',
      few: '$count результата в этой книге',
      one: '1 результат в этой книге',
    );
    return '$_temp0';
  }

  @override
  String noResultsFor(String query) {
    return 'По запросу «$query» ничего не найдено';
  }

  @override
  String noteN(int number) {
    return 'Заметка $number';
  }

  @override
  String chapterLabel(String number) {
    return 'Глава $number';
  }

  @override
  String sectionLabel(String number) {
    return 'Раздел $number';
  }

  @override
  String get your => 'Ваши ';

  @override
  String get alwaysWithYou => '\nвсегда с вами.';

  @override
  String get openYourBooksReadOfflineAnd =>
      'Открывайте книги, читайте офлайн и наслаждайтесь\nкаждой страницей без отвлечений.';

  @override
  String get importYour => 'Импортируйте ';

  @override
  String get fourpageSupportsEpubBooks => 'Fourpage поддерживает книги EPUB.';

  @override
  String get books => 'Книги';

  @override
  String get skip => 'Пропустить →';

  @override
  String get getStarted => 'Начать';

  @override
  String get selectFolders => 'Выбрать папки';

  @override
  String get addBooks => 'Добавить книги';

  @override
  String get addBooksPlus => '+ Добавить книги';

  @override
  String get importFolder => 'Импорт папки';

  @override
  String get unknownAuthor => 'Неизвестный автор';

  @override
  String get recentReading => 'Продолжить';

  @override
  String get pickUpWhereYouLeftOff =>
      'Продолжите с того места, где остановились';

  @override
  String get viewAllYourBooks => 'Посмотреть все книги';

  @override
  String get noBooksInYourLibrary => 'В библиотеке пока нет книг';

  @override
  String get importEpubBooksToStartYour =>
      'Импортируйте книги EPUB, чтобы начать чтение.';

  @override
  String get importBooks => 'Импорт книг';

  @override
  String get sortBy => 'Сортировка';

  @override
  String get allBooks => 'Все книги';

  @override
  String get shelves => 'Полки';

  @override
  String get folders => 'Папки';

  @override
  String get noBooksFoundInThisFolder => 'В этой папке книг не найдено.';

  @override
  String get showAllBooks => 'Показать все книги';

  @override
  String get noBooksAvailableImportBooksTo =>
      'Нет доступных книг.\nИмпортируйте книги, чтобы собрать библиотеку!';

  @override
  String get clear => 'Сбросить';

  @override
  String get noShelvesYetImportBooksTo =>
      'Полок пока нет.\nИмпортируйте книги, чтобы начать их заполнять.';

  @override
  String get unshelved => 'Без полки';

  @override
  String get noFoldersYetImportAFolder =>
      'Папок пока нет.\nИмпортируйте папку с EPUB, чтобы увидеть её здесь.';

  @override
  String get other => 'Другое';

  @override
  String get fourpageImported => 'Fourpage/Импорт';

  @override
  String get home => 'Главная';

  @override
  String get library => 'Библиотека';

  @override
  String get saved => 'Сохранённое';

  @override
  String get settings => 'Настройки';

  @override
  String get goToPage => 'Перейти к странице';

  @override
  String get cancel => 'Отмена';

  @override
  String get go => 'Перейти';

  @override
  String get goBack => 'Назад';

  @override
  String get bookmarkedCurrentLocation => 'Текущее место добавлено в закладки!';

  @override
  String get theme => 'Тема';

  @override
  String get fontStyle => 'Шрифт';

  @override
  String get textSize => 'Размер текста';

  @override
  String get alignment => 'Выравнивание';

  @override
  String get addBookmark => 'Добавить закладку';

  @override
  String get removeBookmark => 'Удалить закладку';

  @override
  String get vertical => 'Вертикально';

  @override
  String get horizontal => 'Горизонтально';

  @override
  String get feedback => 'Обратная связь';

  @override
  String get feedbackIsnTAvailableYetCheck =>
      'Обратная связь пока недоступна — загляните позже!';

  @override
  String get customization => 'Оформление';

  @override
  String get bookmarkThisPage => 'Добавить страницу в закладки';

  @override
  String get searchInBook => 'Поиск по книге';

  @override
  String get copiedToClipboard => 'Скопировано в буфер обмена';

  @override
  String get addNote => 'Добавить заметку';

  @override
  String get writeANote => 'Напишите заметку…';

  @override
  String get save => 'Сохранить';

  @override
  String get highlightRemoved => 'Выделение удалено';

  @override
  String get undo => 'Отменить';

  @override
  String get lastChapter => 'Последняя глава';

  @override
  String get firstChapter => 'Первая глава';

  @override
  String get releaseToOpen => 'Отпустите, чтобы открыть';

  @override
  String get nextChapter => 'Следующая глава';

  @override
  String get previousChapter => 'Предыдущая глава';

  @override
  String get stillOpeningThisBook => 'Открываем книгу…';

  @override
  String get reload => 'Обновить';

  @override
  String get chapters => 'Главы';

  @override
  String get copy => 'Копировать';

  @override
  String get search => 'Поиск';

  @override
  String get share => 'Поделиться';

  @override
  String get bookmark => 'Закладка';

  @override
  String get quotes => 'Цитаты';

  @override
  String get notes => 'Заметки';

  @override
  String get noSavedQuotesYetHighlightText =>
      'Сохранённых цитат пока нет.\nВыделяйте текст во время чтения, чтобы сохранять цитаты!';

  @override
  String get noBookmarksSavedTapBookmarkWhile =>
      'Закладок пока нет.\nНажмите на значок закладки во время чтения, чтобы сохранить страницу!';

  @override
  String get noNotesCreatedYet => 'Заметок пока нет.';

  @override
  String get note => 'Заметка';

  @override
  String get searchBooks => 'Поиск книг';

  @override
  String get noMatchingBooksFound => 'Подходящих книг не найдено';

  @override
  String get paper => 'Бумага';

  @override
  String get sepia => 'Сепия';

  @override
  String get night => 'Ночь';

  @override
  String get forest => 'Лес';

  @override
  String get black => 'Чёрная';

  @override
  String get applyToAllBooks => 'Применить ко всем книгам?';

  @override
  String get everyBookInYourLibraryWill =>
      'Эти настройки чтения будут применены ко всем книгам в библиотеке. Вы всегда сможете изменить их для отдельной книги в меню чтения.';

  @override
  String get apply => 'Применить';

  @override
  String get readingSettingsAppliedToAllBooks =>
      'Настройки чтения применены ко всем книгам';

  @override
  String get noEpubBooksFoundInThis => 'В этой папке не найдено книг EPUB';

  @override
  String get appearance => 'Внешний вид';

  @override
  String get appTheme => 'Тема приложения';

  @override
  String get system => 'Системная';

  @override
  String get light => 'Светлая';

  @override
  String get dark => 'Тёмная';

  @override
  String get reading => 'Чтение';

  @override
  String get defaultsForBooksYouHavenT =>
      'По умолчанию для книг без индивидуальных настроек';

  @override
  String get bookTheme => 'Тема книги';

  @override
  String get textSize2 => 'Размер текста';

  @override
  String get lineSpacing => 'Межстрочный интервал';

  @override
  String get paragraphSpacing => 'Отступ между абзацами';

  @override
  String get justified => 'По ширине';

  @override
  String get centered => 'По центру';

  @override
  String get left => 'По левому краю';

  @override
  String get readingMode => 'Режим чтения';

  @override
  String get scrollChapter => 'Прокрутка главы';

  @override
  String get pages => 'Страницы';

  @override
  String get hapticsOnChapterSwipe => 'Вибрация при смене главы';

  @override
  String get dynamicBookBackground => 'Динамический фон книги';

  @override
  String get removeHighlight => 'Удалить выделение';

  @override
  String get originalLayout => 'Исходная вёрстка';

  @override
  String get fastLayout => 'Быстрая вёрстка';

  @override
  String get openedInOriginalLayout =>
      'Эта книга открыта в исходной вёрстке (сложное форматирование)';

  @override
  String get dynamicBookBackgroundCaption =>
      'Страницы цвета сепии в светлой теме и тёмные в тёмной — вслед за темой приложения';

  @override
  String get applyToAllBooks2 => 'Применить ко всем книгам';

  @override
  String get libraryStorage => 'Библиотека и хранилище';

  @override
  String get defaultSort => 'Сортировка по умолчанию';

  @override
  String get folderAccess => 'Доступ к папкам';

  @override
  String get neededToFindBooksInsideFolders =>
      'Нужен для поиска книг внутри сканируемых папок';

  @override
  String get allowed => 'Разрешён';

  @override
  String get allow => 'Разрешить';

  @override
  String get scannedFolders => 'Сканируемые папки';

  @override
  String get noneYetAddOneFromThe =>
      'Пока нет — добавьте через кнопку + в Библиотеке';

  @override
  String get scanAgain => 'Сканировать снова';

  @override
  String get stopTrackingFolder => 'Перестать отслеживать';

  @override
  String get about => 'О приложении';

  @override
  String get privateByDesign => 'Приватность по умолчанию';

  @override
  String get booksNotesAndProgressAreStored =>
      'Книги, заметки и прогресс хранятся только на этом устройстве. Без аккаунта и отслеживания.';

  @override
  String get formats => 'Форматы';

  @override
  String get epub2AndEpub3 => 'EPUB 2 и EPUB 3';

  @override
  String get wordDocx => 'Word (.docx)';

  @override
  String get text => 'Текст';

  @override
  String get markdown => 'Markdown';

  @override
  String get nothingImported => 'Ничего не импортировано';

  @override
  String get thisFolderCanTBeRead =>
      'Не удалось прочитать эту папку. Разрешите доступ к папкам в Настройках или выберите книги вручную.';

  @override
  String get recentlyAdded => 'Недавно добавленные';

  @override
  String get titleAZ => 'Название (А–Я)';

  @override
  String get authorAZ => 'Автор (А–Я)';

  @override
  String get readingProgress => 'Прогресс чтения';

  @override
  String get allowAccessToYourBooks => 'Разрешите доступ к вашим книгам';

  @override
  String get notNow => 'Не сейчас';

  @override
  String get openSettings => 'Открыть настройки';

  @override
  String get importBooks2 => 'Импорт книг';

  @override
  String get importing => 'Импорт…';

  @override
  String get chooseFiles => 'Выбрать книги';

  @override
  String get scanAFolder => 'Сканировать папку';

  @override
  String get themingCustomization => 'Темы и оформление';

  @override
  String get screenMode => 'Режим экрана';

  @override
  String get typeAWordOrSentenceTo =>
      'Введите слово или фразу для поиска по книге';

  @override
  String get loadingChapters => 'Загрузка глав…';

  @override
  String get noNotesSavedInThisBook => 'В этой книге нет сохранённых заметок.';

  @override
  String get tapPlayToStartListening =>
      'Нажмите «Воспроизвести», чтобы начать прослушивание.';

  @override
  String get paginated => 'Постранично';

  @override
  String get scrolled => 'Прокрутка';

  @override
  String get brightness => 'Яркость';

  @override
  String get untitled => 'Без названия';

  @override
  String get noNotesYetSelectTextWhile =>
      'Заметок пока нет.\nВыделите текст во время чтения, чтобы добавить заметку.';

  @override
  String get allFilesAccessExplanation =>
      'Android по умолчанию скрывает файлы EPUB в папках от приложений. Чтобы находить книги внутри папок, Fourpage нужен доступ ко всем файлам.\n\nВключите его для Fourpage на следующем экране и вернитесь.';

  @override
  String get importErrorLegacyDoc =>
      'Старые файлы Word (.doc) не поддерживаются — сохраните как .docx или PDF.';

  @override
  String get importErrorUnknownType => 'Этот тип файла не поддерживается.';

  @override
  String get importErrorDamaged => 'Этот файл повреждён.';

  @override
  String get importErrorNotWord => 'Это не документ Word.';

  @override
  String get importErrorLegacyPpt =>
      'Старые файлы PowerPoint (.ppt) не поддерживаются — сохраните как .pptx или PDF.';

  @override
  String get importErrorNotPresentation => 'Это не презентация PowerPoint.';

  @override
  String get importErrorEmpty => 'Файл пуст.';

  @override
  String get importErrorPdfUnsupported =>
      'PDF пока не поддерживается на этом устройстве.';

  @override
  String get reminderContinueTitle => 'Время почитать';

  @override
  String reminderContinueBody(String title, int percent) {
    return 'Продолжить «$title» — прочитано $percent%';
  }

  @override
  String get breakReminderTitle => 'Время сделать перерыв';

  @override
  String breakReminderBody(int minutes) {
    return 'Вы читаете уже $minutes мин. Дайте глазам немного отдохнуть.';
  }

  @override
  String get keepReading => 'Читать дальше';

  @override
  String get takeABreak => 'Сделать перерыв';

  @override
  String get language => 'Язык';

  @override
  String get moreLanguagesSoon => 'Скоро появятся новые языки';

  @override
  String get remindersAndNotifications => 'Напоминания и уведомления';

  @override
  String get breakReminder => 'Напоминание о перерыве';

  @override
  String get breakReminderCaption =>
      'Предлагать паузу после непрерывного чтения в течение этого времени';

  @override
  String get off => 'Выкл.';

  @override
  String durationMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours ч $minutes мин';
  }

  @override
  String get durationUnderAMinute => '< 1 мин';

  @override
  String get dailyReadingReminder => 'Ежедневное напоминание о чтении';

  @override
  String get dailyReadingReminderCaption =>
      'Уведомление, чтобы продолжить текущую книгу';

  @override
  String get notificationSound => 'Звук уведомления';

  @override
  String get soundDefault => 'По умолчанию';

  @override
  String get soundSilent => 'Без звука';

  @override
  String get soundCustom => 'Свой звук';

  @override
  String get soundChoose => 'Выбрать…';

  @override
  String get sendTestNotification => 'Отправить тестовое уведомление';

  @override
  String get testNotificationBody => 'Так будут выглядеть напоминания.';

  @override
  String get notificationsBlocked =>
      'Уведомления для Fourpage отключены. Разрешите их в системных настройках.';

  @override
  String get haptics => 'Тактильный отклик';

  @override
  String get vibrationFeedback => 'Виброотклик';

  @override
  String get vibrationStrength => 'Сила';

  @override
  String get strengthLight => 'Слабая';

  @override
  String get strengthMedium => 'Средняя';

  @override
  String get strengthHeavy => 'Сильная';

  @override
  String get resetLibrary => 'Сбросить библиотеку';

  @override
  String get resetLibraryTitle => 'Сбросить библиотеку?';

  @override
  String get resetLibraryBody =>
      'Это удалит с устройства все книги, выделения, заметки, закладки, прогресс и статистику чтения. Настройки сохранятся. Действие необратимо.';

  @override
  String get resetLibraryConfirm => 'Сбросить';

  @override
  String get libraryResetDone => 'Библиотека сброшена';

  @override
  String get readingStats => 'Статистика чтения';

  @override
  String get rateFourpage => 'Оценить Fourpage';

  @override
  String get shareFourpage => 'Поделиться Fourpage';

  @override
  String get supportTheProject => 'Поддержать проект';

  @override
  String get supportTheProjectCaption =>
      'Fourpage бесплатен, работает офлайн и без рекламы. Оценка или рекомендация друзьям помогает развивать приложение.';

  @override
  String get storeUnavailable => 'Не удалось открыть магазин приложений.';

  @override
  String shareMessage(String url) {
    return 'Читаю в Fourpage — бесплатной офлайн-читалке книг: $url';
  }

  @override
  String get statToday => 'Сегодня';

  @override
  String get statThisWeek => 'За неделю';

  @override
  String get statTotalReading => 'Всего чтения';

  @override
  String get statStreak => 'Серия';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дней',
      many: '$count дней',
      few: '$count дня',
      one: '1 день',
    );
    return '$_temp0';
  }

  @override
  String get statSpeed => 'Скорость чтения';

  @override
  String wordsPerMinute(int wpm) {
    return '$wpm слов/мин';
  }

  @override
  String get statBooks => 'Книги';

  @override
  String booksStartedFinished(int started, int finished) {
    return 'Начато: $started · Завершено: $finished';
  }

  @override
  String get statScreenTimeToday => 'Экранное время сегодня';

  @override
  String get statScreenTimeTotal => 'Общее экранное время';

  @override
  String get suggestions => 'Советы';

  @override
  String get timePerBook => 'Время по книгам';

  @override
  String get noReadingYet => 'Записей о чтении пока нет.';

  @override
  String get removedBook => 'Книга удалена';

  @override
  String sessionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сессий',
      many: '$count сессий',
      few: '$count сессии',
      one: '1 сессия',
    );
    return '$_temp0';
  }

  @override
  String get insightStartReading =>
      'Откройте книгу, чтобы начать отслеживать чтение.';

  @override
  String insightContinueBook(String title, int percent) {
    return 'Продолжите «$title» — прочитано $percent%.';
  }

  @override
  String insightTimeLeft(String title, String time) {
    return 'Осталось примерно $time в книге «$title» при вашей скорости чтения.';
  }

  @override
  String insightStreak(int days) {
    return 'Серия чтения $days дн. — так держать!';
  }

  @override
  String insightBelowAverage(int minutes) {
    return 'Обычно вы читаете около $minutes мин в день. Короткая сессия сегодня поддержит привычку.';
  }

  @override
  String insightFinishOne(int count) {
    return 'У вас начато книг: $count — возможно, приятно будет дочитать одну из них.';
  }

  @override
  String get widgetEmpty => 'Откройте книгу в Fourpage';

  @override
  String get define => 'Определение';

  @override
  String get dictionaryOffline =>
      'Не удалось подключиться к словарю. Проверьте интернет и попробуйте снова.';

  @override
  String get noDefinitionFound => 'Определение для этого слова не найдено.';

  @override
  String get tryAgain => 'Повторить';

  @override
  String get synonyms => 'Синонимы';

  @override
  String pagesLeftInBook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count страниц в книге',
      many: 'Осталось $count страниц в книге',
      few: 'Осталось $count страницы в книге',
      one: 'Осталась 1 страница в книге',
    );
    return '$_temp0';
  }

  @override
  String get contentPadding => 'Поля страницы';

  @override
  String get contentPaddingCaption => 'Отступы слева и справа от текста книги';

  @override
  String get newShelf => 'Новая полка';

  @override
  String get shelfName => 'Название полки';

  @override
  String get create => 'Создать';

  @override
  String get rename => 'Переименовать';

  @override
  String get renameShelf => 'Переименовать полку';

  @override
  String get deleteShelf => 'Удалить полку';

  @override
  String get delete => 'Удалить';

  @override
  String get done => 'Готово';

  @override
  String deleteShelfBody(String name) {
    return 'Полка «$name» будет удалена. Книги останутся в библиотеке без полки.';
  }

  @override
  String get shelfNameTaken => 'Полка с таким названием уже существует';

  @override
  String get shelfOptions => 'Параметры полки';

  @override
  String addBooksToShelf(String name) {
    return 'Добавить книги на полку «$name»';
  }

  @override
  String get noBooksToAdd => 'Все книги уже находятся на этой полке.';

  @override
  String get moveToShelf => 'Переместить на полку';

  @override
  String get removeFromShelf => 'Убрать с полки';

  @override
  String get dropToRemoveFromShelf => 'Перетащите, чтобы убрать с полки';

  @override
  String get dropToCreateShelf => 'Перетащите для новой полки';

  @override
  String get emptyShelfHint =>
      'Пусто. Удерживайте обложку книги и перетащите её сюда.';

  @override
  String get shelvesDragHint =>
      'Удерживайте обложку и перетащите её на другую полку для перемещения.';

  @override
  String movedToShelf(String name) {
    return 'Перемещено на полку «$name»';
  }

  @override
  String removedFromShelf(String name) {
    return 'Убрано с полки «$name»';
  }

  @override
  String shelfCreated(String name) {
    return 'Создана полка «$name»';
  }

  @override
  String shelfBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count книг',
      many: '$count книг',
      few: '$count книги',
      one: '1 книга',
    );
    return '$_temp0';
  }

  @override
  String get openBook => 'Открыть';

  @override
  String get noShelvesCreateOne =>
      'Полок пока нет. Нажмите «Новая полка», чтобы создать первую.';

  @override
  String get manageShelvesCaption =>
      'Создавайте, переименовывайте, меняйте порядок и удаляйте полки здесь. Перемещать книги между полками можно в разделе Библиотека › Полки.';

  @override
  String get appGuide => 'Руководство по приложению';

  @override
  String get appGuideIntro =>
      'Всё, что можно делать в приложении, и как этим пользоваться.';

  @override
  String get guideAddingBooks => 'Добавление книг';

  @override
  String get guideImportFiles =>
      'Нажмите + вверху на Главной или в Библиотеке и выберите «Выбрать книги». EPUB и PDF открываются как есть; TXT, Markdown, HTML, DOCX и PPTX преобразуются в книги.';

  @override
  String get guideScanFolder =>
      'Нажмите +, затем «Сканировать папку», чтобы импортировать все книги из неё. В Настройки › Библиотека показаны сканируемые папки: их можно пересканировать или отключить.';

  @override
  String get guideFolderAccess =>
      'На Android разрешите «Доступ к папкам» в Настройках, чтобы сканировать папки.';

  @override
  String get guideHomeTitle => 'Главная и поиск';

  @override
  String get guideRecent =>
      'В разделе «Продолжить» показаны недавно открытые книги. Нажмите на любую, чтобы продолжить чтение.';

  @override
  String get guideSearchBooks =>
      'Нажмите на строку поиска, чтобы найти книгу по названию или автору.';

  @override
  String get guideLibraryTitle => 'Библиотека';

  @override
  String get guideLibraryTabs =>
      '«Все книги» — полный список, «Полки» — группировка по полкам, «Папки» — по исходным папкам.';

  @override
  String get guideSort =>
      'Нажмите на уже выбранную вкладку, чтобы изменить сортировку (недавние, название, автор, прогресс). По умолчанию задаётся в Настройках.';

  @override
  String get guideFolders =>
      'Нажмите на папку, чтобы видеть только её книги во «Всех книгах». Нажмите «Сбросить», чтобы вернуть всё.';

  @override
  String get guideShelvesTitle => 'Полки';

  @override
  String get guideNewShelf =>
      'Перейдите в Библиотека › Полки › Новая полка или Настройки › Полки, чтобы создать полку.';

  @override
  String get guideDragBook =>
      'Удерживайте обложку книги и перетащите на другую полку. Перетащите на «Убрать с полки», чтобы снять с полки, или на «Новая полка», чтобы создать с ней новую.';

  @override
  String get guideShelfMenu =>
      'Нажмите ⋮ на полке, чтобы добавить книги, переименовать или удалить её. При удалении полки книги сохраняются.';

  @override
  String get guideShelfOpen =>
      'Нажмите на название полки, чтобы увидеть все её книги. Удерживайте книгу, чтобы переместить или убрать её с полки.';

  @override
  String get guideLongPressList =>
      'Во «Всех книгах» удерживайте книгу, чтобы поместить её на полку.';

  @override
  String get guideReorderShelves =>
      'Меняйте порядок полок в Настройки › Полки перетаскиванием за маркер.';

  @override
  String get guideReaderTitle => 'Чтение';

  @override
  String get guideTapControls =>
      'Нажмите на страницу, чтобы показать или скрыть верхнюю и нижнюю панели.';

  @override
  String get guideTurnPages =>
      'Листайте влево или вправо для перелистывания. С клавиатуры: стрелки, Пробел, Page Up/Down.';

  @override
  String get guideScrolledMode =>
      'В режиме прокрутки листайте вверх и вниз; потяните с краю главы вбок, пока кольцо не заполнится, чтобы перейти к следующей или предыдущей главе.';

  @override
  String get guideZoomStrip =>
      'Пока панели открыты, страницы уменьшаются в ленту: пролистывайте её для обзора, нажмите на страницу для перехода.';

  @override
  String get guideScrubber =>
      'Перетащите или нажмите на полосу внизу для быстрого перехода по книге. Нажмите на остальную часть нижней панели для «Глав и заметок».';

  @override
  String get guideCustomize =>
      'Кнопка Aa на верхней панели меняет тему, шрифт, размер текста, интервалы, выравнивание и режим чтения для этой книги.';

  @override
  String get guideBookmark =>
      'Нажмите на значок закладки, чтобы сохранить страницу (клавиатура: B).';

  @override
  String get guideSearchInBook =>
      'Используйте значок поиска на верхней панели для поиска по тексту книги.';

  @override
  String get guideSelectionTitle => 'Выделения и заметки';

  @override
  String get guideSelectText =>
      'Удерживайте слово для выделения, затем потяните маркеры, чтобы выделить больше.';

  @override
  String get guideSelectionMenu =>
      'В меню выберите цвет выделения или «Добавить заметку», «Копировать», «Поиск», «Поделиться» и «Определение» (словарь).';

  @override
  String get guideTapHighlight =>
      'Нажмите на выделение, чтобы изменить цвет или удалить его.';

  @override
  String get guideSavedTab =>
      'Во вкладке «Сохранённое» собраны ваши закладки, цитаты (выделения) и заметки из всех книг. Нажмите на любую, чтобы открыть книгу на этом месте.';

  @override
  String get guidePdfTitle => 'PDF';

  @override
  String get guidePdf =>
      'Сведите/разведите пальцы для масштаба, перетаскивайте для перемещения, дважды нажмите для приближения/отдаления. Используйте «Перейти к странице».';

  @override
  String get guideSettingsTitle => 'Настройки';

  @override
  String get guideAppearance =>
      'Внешний вид: тема приложения (системная, светлая, тёмная) и язык.';

  @override
  String get guideReadingDefaults =>
      'Чтение: тема, размер текста, интервалы, выравнивание, режим и поля страницы для книг без индивидуальных настроек. «Применить ко всем книгам» перезаписывает настройки всех книг.';

  @override
  String get guideDynamicBackground =>
      'Динамический фон книги подстраивает страницы под тему приложения: сепия в светлой теме, тёмная в тёмной.';

  @override
  String get guideReminders =>
      'Напоминания: перерывы во время чтения, ежедневное напоминание и его звук.';

  @override
  String get guideHaptics =>
      'Тактильный отклик: вкл/выкл вибрации, сила и отклик при смене глав.';

  @override
  String get guideLibrarySettings =>
      'Библиотека и хранилище: число книг, сортировка по умолчанию, доступ к папкам, сканируемые папки, статистика чтения и «Сбросить библиотеку».';

  @override
  String get checkForUpdates => 'Проверить обновления';

  @override
  String get updateAvailableTitle => 'Доступно обновление';

  @override
  String updateAvailableBody(String version) {
    return 'Версия $version готова к установке.';
  }

  @override
  String get updateNow => 'Обновить';

  @override
  String get later => 'Позже';

  @override
  String get skipThisVersion => 'Пропустить эту версию';

  @override
  String downloadingUpdate(int percent) {
    return 'Загрузка… $percent%';
  }

  @override
  String get installUpdate => 'Установить';

  @override
  String get allowInstallsHint =>
      'Разрешите Fourpage установку приложений, затем снова нажмите «Установить».';

  @override
  String get upToDate => 'У вас установлена последняя версия';

  @override
  String get updateCheckFailed =>
      'Не удалось проверить обновления. Проверьте подключение.';

  @override
  String get updateDownloadFailed => 'Ошибка загрузки. Попробуйте снова.';

  @override
  String get whatsNew => 'Что нового';

  @override
  String versionLabel(String version) {
    return 'Версия $version';
  }

  @override
  String get buildGithub => 'Сборка GitHub · обновления из GitHub Releases';

  @override
  String get buildPlaystore =>
      'Сборка Play Store · обновления через Google Play';

  @override
  String get supportOnKofi => 'Поддержать на Ko-fi';

  @override
  String get supportOnKofiCaption =>
      'Fourpage бесплатен, работает офлайн и без рекламы. Чашка кофе помогает развитию.';

  @override
  String get starOnGithub => 'Звезда на GitHub';

  @override
  String get starOnGithubCaption =>
      'Звёзды помогают другим читателям найти приложение. Переводы и исправления там тоже приветствуются.';

  @override
  String get linkUnavailable => 'Не удалось открыть ссылку';

  @override
  String get guideUpdatesTitle => 'Обновления и поддержка';

  @override
  String get guideUpdates =>
      'Приложение проверяет обновления раз в день. В Настройки › О приложении › Проверить обновления можно проверить прямо сейчас.';

  @override
  String get guideSupport =>
      'Настройки › О приложении: поддержите на Ko-fi, поставьте звезду на GitHub, оцените или поделитесь.';

  @override
  String get continueReading => 'Продолжить чтение';

  @override
  String get noBookSelected => 'Выберите книгу, чтобы увидеть подробности';

  @override
  String get contents => 'Содержание';

  @override
  String get readingSettings => 'Настройки чтения';

  @override
  String get showContents => 'Показать содержание';

  @override
  String get hideContents => 'Скрыть содержание';

  @override
  String get showSettingsPane => 'Показать настройки';

  @override
  String get hideSettingsPane => 'Скрыть настройки';

  @override
  String get notOnAShelf => 'Не на полке';

  @override
  String get aboutThisBook => 'О книге';

  @override
  String get shareBookFile => 'Поделиться файлом книги';

  @override
  String get couldNotShareBook => 'Не удалось поделиться этой книгой';

  @override
  String get removeFromLibrary => 'Удалить из библиотеки';

  @override
  String removeFromLibraryBody(String title) {
    return 'Книга «$title» будет удалена вместе с прогрессом чтения, выделениями и закладками.';
  }

  @override
  String get removeFromLibraryKeepsFile =>
      'Исходный файл на устройстве не удаляется.';

  @override
  String get deleteOriginalFile => 'Также удалить исходный файл';

  @override
  String deleteOriginalFileHint(String path) {
    return 'Файл $path будет удалён с устройства. Это нельзя отменить.';
  }

  @override
  String get remove => 'Удалить';

  @override
  String removedFromLibrary(String title) {
    return 'Удалено: «$title»';
  }

  @override
  String removedAndDeletedFile(String title) {
    return 'Удалено: «$title», исходный файл также удалён';
  }

  @override
  String removedButFileKept(String title) {
    return 'Удалено: «$title», но исходный файл удалить не удалось';
  }

  @override
  String get removeFromContinue => 'Убрать из «Продолжить»';

  @override
  String get removedFromContinue => 'Убрано из «Продолжить»';

  @override
  String get bookInfoPublisher => 'Издатель';

  @override
  String get bookInfoPublished => 'Дата издания';

  @override
  String get bookInfoLanguage => 'Язык';

  @override
  String get bookInfoFormat => 'Формат';

  @override
  String get bookInfoFileSize => 'Размер файла';

  @override
  String get bookInfoShelf => 'Полка';

  @override
  String get bookInfoSubjects => 'Тематика';

  @override
  String get bookInfoDescription => 'Описание';

  @override
  String seekToPercent(int percent) {
    return 'Отпустите, чтобы перейти к $percent%';
  }

  @override
  String get highlightAdded => 'Выделено';

  @override
  String get noteAdded => 'Заметка добавлена';

  @override
  String get noteRemoved => 'Заметка удалена';

  @override
  String get bookmarkAdded => 'Страница добавлена в закладки';

  @override
  String get bookmarkRemoved => 'Закладка удалена';

  @override
  String get removeNote => 'Удалить заметку';

  @override
  String get pageBookmarked => 'Эта страница в закладках';

  @override
  String get bookmarksSection => 'Закладки';

  @override
  String get highlightsSection => 'Выделения и заметки';

  @override
  String alreadyInLibrary(String title) {
    return '«$title» уже есть в вашей библиотеке';
  }

  @override
  String alreadyInLibraryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count книг уже есть в вашей библиотеке',
      many: '$count книг уже есть в вашей библиотеке',
      few: '$count книги уже есть в вашей библиотеке',
      one: '1 книга уже есть в вашей библиотеке',
    );
    return '$_temp0';
  }

  @override
  String get noNewBooksInFolder => 'В этой папке нет новых книг';

  @override
  String resultsCount(String count) {
    return 'Результатов: $count';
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
  String get fontSampleGlyph => 'Аа';

  @override
  String doneWithCount(int count) {
    return 'Готово ($count)';
  }

  @override
  String fileSizeBytes(String size) {
    return '$size Б';
  }

  @override
  String fileSizeKb(String size) {
    return '$size КБ';
  }

  @override
  String fileSizeMb(String size) {
    return '$size МБ';
  }

  @override
  String fileSizeGb(String size) {
    return '$size ГБ';
  }

  @override
  String get untitledBookFileName => 'book';

  @override
  String updateNotificationBody(String version) {
    return 'Доступна версия $version. Нажмите, чтобы обновить.';
  }

  @override
  String get updateNotificationChannel => 'Обновления приложения';

  @override
  String get tapCardToChangeStyles =>
      'Нажмите на карточку, чтобы сменить стиль';

  @override
  String get editQuoteCard => 'Редактировать карточку';

  @override
  String get quoteText => 'Цитата';

  @override
  String get showBookTitle => 'Показывать название книги';

  @override
  String get showAuthor => 'Показывать автора';

  @override
  String get alignText => 'Выравнивание текста';

  @override
  String get quoteImageSaved => 'Изображение сохранено';

  @override
  String get quoteImageFailed => 'Не удалось создать изображение';

  @override
  String get systemDefault => 'Как в системе';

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
