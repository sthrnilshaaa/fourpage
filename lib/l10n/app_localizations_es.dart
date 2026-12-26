// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String percentComplete(int percent) {
    return '$percent% completado';
  }

  @override
  String folderLabel(String name) {
    return 'Carpeta: $name';
  }

  @override
  String pageOf(int page, int total) {
    return 'Página $page de $total';
  }

  @override
  String pageRangeHint(int total) {
    return '1 – $total';
  }

  @override
  String couldNotOpenPdf(String error) {
    return 'No se pudo abrir este PDF.\n$error';
  }

  @override
  String chapterBookmark(int number) {
    return 'Marcador del capítulo $number';
  }

  @override
  String chapterN(int number) {
    return 'Capítulo $number';
  }

  @override
  String bookmarkAtPercent(int percent) {
    return 'Marcador al $percent%';
  }

  @override
  String couldNotOpenBookFile(String error) {
    return 'No se pudo abrir el archivo del libro.\n$error';
  }

  @override
  String percentRead(int percent) {
    return '$percent% leído';
  }

  @override
  String importedBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se importaron $count libros',
      many: 'Se importaron $count libros',
      one: 'Se importó $count libro',
    );
    return '$_temp0';
  }

  @override
  String filePickerError(String error) {
    return 'No se pudo abrir el selector de archivos: $error';
  }

  @override
  String addedBook(String title) {
    return 'Se añadió «$title»';
  }

  @override
  String addedBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se añadieron $count libros',
      many: 'Se añadieron $count libros',
      one: 'Se añadió $count libro',
    );
    return '$_temp0';
  }

  @override
  String addedWithFailures(int added, int failed, String firstError) {
    return 'Libros añadidos: $added. Errores: $failed. $firstError';
  }

  @override
  String noBooksInFolder(String formats) {
    return 'No se encontraron libros en esa carpeta ($formats)';
  }

  @override
  String addedFromFolder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se añadieron $count libros de la carpeta',
      many: 'Se añadieron $count libros de la carpeta',
      one: 'Se añadió $count libro de la carpeta',
    );
    return '$_temp0';
  }

  @override
  String folderScanError(String error) {
    return 'No se pudo explorar la carpeta: $error';
  }

  @override
  String searchResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resultados en este libro',
      many: '$count resultados en este libro',
      one: '$count resultado en este libro',
    );
    return '$_temp0';
  }

  @override
  String noResultsFor(String query) {
    return 'Sin resultados para «$query»';
  }

  @override
  String noteN(int number) {
    return 'Nota $number';
  }

  @override
  String chapterLabel(String number) {
    return 'Capítulo $number';
  }

  @override
  String sectionLabel(String number) {
    return 'Sección $number';
  }

  @override
  String get your => 'Tus ';

  @override
  String get alwaysWithYou => '\nsiempre contigo.';

  @override
  String get openYourBooksReadOfflineAnd =>
      'Abre tus libros, lee sin conexión y disfruta de cada página\nsin distracciones.';

  @override
  String get importYour => 'Importa tus ';

  @override
  String get fourpageSupportsEpubBooks => 'Fourpage admite libros en EPUB.';

  @override
  String get books => 'Libros';

  @override
  String get skip => 'Omitir →';

  @override
  String get getStarted => 'Empezar';

  @override
  String get selectFolders => 'Elegir carpetas';

  @override
  String get addBooks => 'Añadir libros';

  @override
  String get addBooksPlus => '+ Añadir libros';

  @override
  String get importFolder => 'Importar carpeta';

  @override
  String get unknownAuthor => 'Autor desconocido';

  @override
  String get recentReading => 'Continuar';

  @override
  String get pickUpWhereYouLeftOff => 'Retoma la lectura donde la dejaste';

  @override
  String get viewAllYourBooks => 'Ver todos tus libros';

  @override
  String get noBooksInYourLibrary => 'Tu biblioteca está vacía';

  @override
  String get importEpubBooksToStartYour =>
      'Importa libros en EPUB para empezar a leer.';

  @override
  String get importBooks => 'Importar libros';

  @override
  String get sortBy => 'Ordenar por';

  @override
  String get allBooks => 'Todos los libros';

  @override
  String get shelves => 'Estantes';

  @override
  String get folders => 'Carpetas';

  @override
  String get noBooksFoundInThisFolder =>
      'No se encontraron libros en esta carpeta.';

  @override
  String get showAllBooks => 'Mostrar todos los libros';

  @override
  String get noBooksAvailableImportBooksTo =>
      'No hay libros.\n¡Importa libros para crear tu biblioteca!';

  @override
  String get clear => 'Limpiar';

  @override
  String get noShelvesYetImportBooksTo =>
      'Aún no hay estantes.\nImporta libros para empezar a llenarlos.';

  @override
  String get unshelved => 'Sin estante';

  @override
  String get noFoldersYetImportAFolder =>
      'Aún no hay carpetas.\nImporta una carpeta con archivos EPUB para verla aquí.';

  @override
  String get other => 'Otros';

  @override
  String get fourpageImported => 'Fourpage/Importados';

  @override
  String get home => 'Inicio';

  @override
  String get library => 'Biblioteca';

  @override
  String get saved => 'Guardados';

  @override
  String get settings => 'Ajustes';

  @override
  String get goToPage => 'Ir a la página';

  @override
  String get cancel => 'Cancelar';

  @override
  String get go => 'Ir';

  @override
  String get goBack => 'Volver';

  @override
  String get bookmarkedCurrentLocation => '¡Se marcó la posición actual!';

  @override
  String get theme => 'Tema';

  @override
  String get fontStyle => 'Tipo de letra';

  @override
  String get textSize => 'Tamaño del texto';

  @override
  String get alignment => 'Alineación';

  @override
  String get addBookmark => 'Añadir marcador';

  @override
  String get removeBookmark => 'Quitar marcador';

  @override
  String get vertical => 'Vertical';

  @override
  String get horizontal => 'Horizontal';

  @override
  String get feedback => 'Comentarios';

  @override
  String get feedbackIsnTAvailableYetCheck =>
      'Aún no puedes enviar comentarios. ¡Vuelve pronto!';

  @override
  String get customization => 'Personalización';

  @override
  String get bookmarkThisPage => 'Marcar esta página';

  @override
  String get searchInBook => 'Buscar en el libro';

  @override
  String get copiedToClipboard => 'Copiado al portapapeles';

  @override
  String get addNote => 'Añadir nota';

  @override
  String get writeANote => 'Escribe una nota…';

  @override
  String get save => 'Guardar';

  @override
  String get highlightRemoved => 'Resaltado eliminado';

  @override
  String get undo => 'Deshacer';

  @override
  String get lastChapter => 'Último capítulo';

  @override
  String get firstChapter => 'Primer capítulo';

  @override
  String get releaseToOpen => 'Suelta para abrir';

  @override
  String get nextChapter => 'Capítulo siguiente';

  @override
  String get previousChapter => 'Capítulo anterior';

  @override
  String get stillOpeningThisBook => 'El libro aún se está abriendo…';

  @override
  String get reload => 'Volver a cargar';

  @override
  String get chapters => 'Capítulos';

  @override
  String get copy => 'Copiar';

  @override
  String get search => 'Buscar';

  @override
  String get share => 'Compartir';

  @override
  String get bookmark => 'Marcador';

  @override
  String get quotes => 'Citas';

  @override
  String get notes => 'Notas';

  @override
  String get noSavedQuotesYetHighlightText =>
      'Aún no hay citas guardadas.\nResalta texto mientras lees para guardar citas.';

  @override
  String get noBookmarksSavedTapBookmarkWhile =>
      'No hay marcadores guardados.\nToca el marcador mientras lees para guardar páginas.';

  @override
  String get noNotesCreatedYet => 'Aún no has creado notas.';

  @override
  String get note => 'Nota';

  @override
  String get searchBooks => 'Buscar libros';

  @override
  String get noMatchingBooksFound => 'No se encontraron libros que coincidan';

  @override
  String get paper => 'Papel';

  @override
  String get sepia => 'Sepia';

  @override
  String get night => 'Noche';

  @override
  String get forest => 'Bosque';

  @override
  String get black => 'Negro';

  @override
  String get applyToAllBooks => '¿Aplicar a todos los libros?';

  @override
  String get everyBookInYourLibraryWill =>
      'Todos los libros de tu biblioteca usarán estos ajustes de lectura. Podrás cambiarlos para cada libro desde el menú de lectura.';

  @override
  String get apply => 'Aplicar';

  @override
  String get readingSettingsAppliedToAllBooks =>
      'Se aplicaron los ajustes de lectura a todos los libros';

  @override
  String get noEpubBooksFoundInThis =>
      'No se encontraron libros EPUB en esta carpeta';

  @override
  String get appearance => 'Apariencia';

  @override
  String get appTheme => 'Tema de la aplicación';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Oscuro';

  @override
  String get reading => 'Lectura';

  @override
  String get defaultsForBooksYouHavenT =>
      'Ajustes para los libros que aún no has personalizado';

  @override
  String get bookTheme => 'Tema del libro';

  @override
  String get textSize2 => 'Tamaño del texto';

  @override
  String get lineSpacing => 'Interlineado';

  @override
  String get paragraphSpacing => 'Espacio entre párrafos';

  @override
  String get justified => 'Justificado';

  @override
  String get centered => 'Centrado';

  @override
  String get left => 'Izquierda';

  @override
  String get readingMode => 'Modo de lectura';

  @override
  String get scrollChapter => 'Desplazamiento';

  @override
  String get pages => 'Páginas';

  @override
  String get hapticsOnChapterSwipe =>
      'Vibrar al deslizar para cambiar de capítulo';

  @override
  String get dynamicBookBackground => 'Fondo dinámico del libro';

  @override
  String get removeHighlight => 'Quitar resaltado';

  @override
  String get originalLayout => 'Diseño original';

  @override
  String get fastLayout => 'Diseño rápido';

  @override
  String get openedInOriginalLayout =>
      'Este libro se abre con su diseño original por la complejidad del formato';

  @override
  String get dynamicBookBackgroundCaption =>
      'Las páginas siguen el tema de la aplicación: sepia en modo claro y oscuras en modo oscuro';

  @override
  String get applyToAllBooks2 => 'Aplicar a todos los libros';

  @override
  String get libraryStorage => 'Biblioteca y almacenamiento';

  @override
  String get defaultSort => 'Orden predeterminado';

  @override
  String get folderAccess => 'Acceso a carpetas';

  @override
  String get neededToFindBooksInsideFolders =>
      'Necesario para encontrar libros en las carpetas que explores';

  @override
  String get allowed => 'Permitido';

  @override
  String get allow => 'Permitir';

  @override
  String get scannedFolders => 'Carpetas exploradas';

  @override
  String get noneYetAddOneFromThe =>
      'Aún no hay carpetas. Añade una con el botón + de Biblioteca';

  @override
  String get scanAgain => 'Volver a explorar';

  @override
  String get stopTrackingFolder => 'Dejar de supervisar la carpeta';

  @override
  String get about => 'Acerca de';

  @override
  String get privateByDesign => 'Privacidad desde el diseño';

  @override
  String get booksNotesAndProgressAreStored =>
      'Los libros, las notas y el progreso se guardan solo en este dispositivo. Sin cuenta ni rastreo.';

  @override
  String get formats => 'Formatos';

  @override
  String get epub2AndEpub3 => 'EPUB 2 y EPUB 3';

  @override
  String get wordDocx => 'Word (.docx)';

  @override
  String get text => 'Texto';

  @override
  String get markdown => 'Markdown';

  @override
  String get nothingImported => 'No se importó nada';

  @override
  String get thisFolderCanTBeRead =>
      'No se puede leer esta carpeta. Permite el acceso a carpetas en Ajustes o elige libros sueltos.';

  @override
  String get recentlyAdded => 'Añadidos recientemente';

  @override
  String get titleAZ => 'Título (A–Z)';

  @override
  String get authorAZ => 'Autor (A–Z)';

  @override
  String get readingProgress => 'Progreso de lectura';

  @override
  String get allowAccessToYourBooks => 'Permite el acceso a tus libros';

  @override
  String get notNow => 'Ahora no';

  @override
  String get openSettings => 'Abrir ajustes';

  @override
  String get importBooks2 => 'Importar libros';

  @override
  String get importing => 'Importando…';

  @override
  String get chooseFiles => 'Elegir libros';

  @override
  String get scanAFolder => 'Explorar una carpeta';

  @override
  String get themingCustomization => 'Tema y personalización';

  @override
  String get screenMode => 'Modo de pantalla';

  @override
  String get typeAWordOrSentenceTo =>
      'Escribe una palabra o frase para buscarla en el libro';

  @override
  String get loadingChapters => 'Cargando capítulos…';

  @override
  String get noNotesSavedInThisBook => 'No hay notas guardadas en este libro.';

  @override
  String get tapPlayToStartListening =>
      'Toca reproducir para empezar a escuchar.';

  @override
  String get paginated => 'Por páginas';

  @override
  String get scrolled => 'Con desplazamiento';

  @override
  String get brightness => 'Brillo';

  @override
  String get untitled => 'Sin título';

  @override
  String get noNotesYetSelectTextWhile =>
      'Aún no hay notas.\nSelecciona texto mientras lees para añadir una.';

  @override
  String get allFilesAccessExplanation =>
      'Por defecto, Android oculta a las aplicaciones los archivos EPUB de las carpetas. Para encontrar los libros de una carpeta, Fourpage necesita el permiso «Acceso a todos los archivos».\n\nActívalo para Fourpage en la siguiente pantalla y vuelve aquí.';

  @override
  String get importErrorLegacyDoc =>
      'Los archivos antiguos de Word (.doc) no son compatibles. Guarda el archivo como .docx o PDF.';

  @override
  String get importErrorUnknownType => 'Este tipo de archivo no es compatible.';

  @override
  String get importErrorDamaged => 'El archivo está dañado.';

  @override
  String get importErrorNotWord => 'No es un documento de Word.';

  @override
  String get importErrorLegacyPpt =>
      'Los archivos antiguos de PowerPoint (.ppt) no son compatibles. Guarda el archivo como .pptx o PDF.';

  @override
  String get importErrorNotPresentation =>
      'No es una presentación de PowerPoint.';

  @override
  String get importErrorEmpty => 'El archivo está vacío.';

  @override
  String get importErrorPdfUnsupported => 'Este dispositivo aún no admite PDF.';

  @override
  String get reminderContinueTitle => 'Hora de leer';

  @override
  String reminderContinueBody(String title, int percent) {
    return 'Sigue leyendo $title. Ya has leído el $percent%';
  }

  @override
  String get breakReminderTitle => 'Hora de descansar';

  @override
  String breakReminderBody(int minutes) {
    return 'Llevas $minutes minutos leyendo. Descansa la vista un momento.';
  }

  @override
  String get keepReading => 'Seguir leyendo';

  @override
  String get takeABreak => 'Descansar';

  @override
  String get language => 'Idioma';

  @override
  String get moreLanguagesSoon => 'Pronto habrá más idiomas';

  @override
  String get remindersAndNotifications => 'Recordatorios y notificaciones';

  @override
  String get breakReminder => 'Recordatorio de descanso';

  @override
  String get breakReminderCaption =>
      'Sugerir un descanso tras este tiempo de lectura continua';

  @override
  String get off => 'Desactivado';

  @override
  String durationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get durationUnderAMinute => '< 1 min';

  @override
  String get dailyReadingReminder => 'Recordatorio diario de lectura';

  @override
  String get dailyReadingReminderCaption =>
      'Una notificación para retomar tu libro actual';

  @override
  String get notificationSound => 'Sonido de notificación';

  @override
  String get soundDefault => 'Predeterminado';

  @override
  String get soundSilent => 'Silencio';

  @override
  String get soundCustom => 'Sonido personalizado';

  @override
  String get soundChoose => 'Elegir…';

  @override
  String get sendTestNotification => 'Enviar notificación de prueba';

  @override
  String get testNotificationBody => 'Así se verán los recordatorios.';

  @override
  String get notificationsBlocked =>
      'Las notificaciones de Fourpage están desactivadas. Permítelas en los ajustes del sistema.';

  @override
  String get haptics => 'Respuesta háptica';

  @override
  String get vibrationFeedback => 'Vibración al tocar';

  @override
  String get vibrationStrength => 'Intensidad';

  @override
  String get strengthLight => 'Suave';

  @override
  String get strengthMedium => 'Media';

  @override
  String get strengthHeavy => 'Fuerte';

  @override
  String get resetLibrary => 'Restablecer biblioteca';

  @override
  String get resetLibraryTitle => '¿Restablecer la biblioteca?';

  @override
  String get resetLibraryBody =>
      'Se eliminarán de este dispositivo todos los libros, resaltados, notas, marcadores, avances y estadísticas de lectura. Se conservarán tus ajustes. Esta acción no se puede deshacer.';

  @override
  String get resetLibraryConfirm => 'Restablecer';

  @override
  String get libraryResetDone => 'Biblioteca restablecida';

  @override
  String get readingStats => 'Estadísticas de lectura';

  @override
  String get rateFourpage => 'Valorar Fourpage';

  @override
  String get shareFourpage => 'Compartir Fourpage';

  @override
  String get supportTheProject => 'Apoyar el proyecto';

  @override
  String get supportTheProjectCaption =>
      'Fourpage es gratis, funciona sin conexión y no tiene anuncios. Valorar la aplicación o compartirla con un amigo ayuda a mantener el proyecto.';

  @override
  String get storeUnavailable => 'No se pudo abrir la tienda de aplicaciones.';

  @override
  String shareMessage(String url) {
    return 'Leo con Fourpage, un lector de libros gratuito que funciona sin conexión: $url';
  }

  @override
  String get statToday => 'Hoy';

  @override
  String get statThisWeek => 'Esta semana';

  @override
  String get statTotalReading => 'Tiempo total de lectura';

  @override
  String get statStreak => 'Racha';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      many: '$count días',
      one: '$count día',
    );
    return '$_temp0';
  }

  @override
  String get statSpeed => 'Velocidad de lectura';

  @override
  String wordsPerMinute(int wpm) {
    return '$wpm palabras/min';
  }

  @override
  String get statBooks => 'Libros';

  @override
  String booksStartedFinished(int started, int finished) {
    return '$started empezados · $finished terminados';
  }

  @override
  String get statScreenTimeToday => 'Tiempo de pantalla hoy';

  @override
  String get statScreenTimeTotal => 'Tiempo de pantalla total';

  @override
  String get suggestions => 'Sugerencias';

  @override
  String get timePerBook => 'Tiempo por libro';

  @override
  String get noReadingYet => 'Aún no se ha registrado ninguna lectura.';

  @override
  String get removedBook => 'Libro eliminado';

  @override
  String sessionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesiones',
      many: '$count sesiones',
      one: '$count sesión',
    );
    return '$_temp0';
  }

  @override
  String get insightStartReading =>
      'Abre un libro para empezar a registrar tu lectura.';

  @override
  String insightContinueBook(String title, int percent) {
    return 'Retoma $title. Ya has leído el $percent%.';
  }

  @override
  String insightTimeLeft(String title, String time) {
    return 'A tu ritmo de lectura, te quedan unos $time para terminar $title.';
  }

  @override
  String insightStreak(int days) {
    return 'Llevas $days días seguidos leyendo. ¡Sigue así!';
  }

  @override
  String insightBelowAverage(int minutes) {
    return 'Sueles leer unos $minutes min al día. Leer un rato hoy te ayudará a mantener el hábito.';
  }

  @override
  String insightFinishOne(int count) {
    return 'Tienes $count libros en curso. ¿Qué tal si terminas uno?';
  }

  @override
  String get widgetEmpty => 'Abrir un libro en Fourpage';

  @override
  String get define => 'Definir';

  @override
  String get dictionaryOffline =>
      'No se pudo acceder al diccionario. Comprueba tu conexión a internet e inténtalo de nuevo.';

  @override
  String get noDefinitionFound =>
      'No se encontró una definición para esta palabra.';

  @override
  String get tryAgain => 'Reintentar';

  @override
  String get synonyms => 'Sinónimos';

  @override
  String pagesLeftInBook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count páginas del libro',
      many: 'Quedan $count páginas del libro',
      one: 'Queda $count página del libro',
    );
    return '$_temp0';
  }

  @override
  String get contentPadding => 'Márgenes de página';

  @override
  String get contentPaddingCaption =>
      'Espacio a la izquierda y a la derecha del texto';

  @override
  String get newShelf => 'Nuevo estante';

  @override
  String get shelfName => 'Nombre del estante';

  @override
  String get create => 'Crear';

  @override
  String get rename => 'Cambiar nombre';

  @override
  String get renameShelf => 'Cambiar nombre del estante';

  @override
  String get deleteShelf => 'Eliminar estante';

  @override
  String get delete => 'Eliminar';

  @override
  String get done => 'Listo';

  @override
  String deleteShelfBody(String name) {
    return 'Se eliminará «$name». Sus libros seguirán en la biblioteca, sin estante.';
  }

  @override
  String get shelfNameTaken => 'Ya tienes un estante con ese nombre';

  @override
  String get shelfOptions => 'Opciones del estante';

  @override
  String addBooksToShelf(String name) {
    return 'Añadir libros a $name';
  }

  @override
  String get noBooksToAdd => 'Todos los libros ya están en este estante.';

  @override
  String get moveToShelf => 'Mover a un estante';

  @override
  String get removeFromShelf => 'Quitar del estante';

  @override
  String get dropToRemoveFromShelf => 'Suelta para quitar del estante';

  @override
  String get dropToCreateShelf => 'Suelta para crear un estante';

  @override
  String get emptyShelfHint =>
      'Estante vacío. Mantén pulsado un libro y arrástralo aquí.';

  @override
  String get shelvesDragHint =>
      'Mantén pulsada una portada y arrástrala a otro estante para mover el libro.';

  @override
  String movedToShelf(String name) {
    return 'Se movió a $name';
  }

  @override
  String removedFromShelf(String name) {
    return 'Se quitó de $name';
  }

  @override
  String shelfCreated(String name) {
    return 'Se creó el estante «$name»';
  }

  @override
  String shelfBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libros',
      many: '$count libros',
      one: '$count libro',
    );
    return '$_temp0';
  }

  @override
  String get openBook => 'Abrir';

  @override
  String get noShelvesCreateOne =>
      'Aún no hay estantes. Toca Nuevo estante para crear el primero.';

  @override
  String get manageShelvesCaption =>
      'Aquí puedes crear, renombrar, reordenar y eliminar estantes. Para mover libros entre estantes, ve a Biblioteca › Estantes.';

  @override
  String get appGuide => 'Guía de la aplicación';

  @override
  String get appGuideIntro =>
      'Todo lo que puedes hacer en la aplicación y cómo hacerlo.';

  @override
  String get guideAddingBooks => 'Añadir libros';

  @override
  String get guideImportFiles =>
      'Toca + en la parte superior de Inicio o Biblioteca y luego Elegir libros. Los archivos EPUB y PDF se abren tal cual. Los archivos TXT, Markdown, HTML y DOCX se convierten en libros.';

  @override
  String get guideScanFolder =>
      'Toca + y luego Explorar una carpeta para importar todos sus libros. En Ajustes › Biblioteca verás las carpetas exploradas. Desde ahí puedes volver a explorarlas o dejar de supervisarlas.';

  @override
  String get guideFolderAccess =>
      'En Android, activa Acceso a carpetas en Ajustes para poder explorarlas.';

  @override
  String get guideHomeTitle => 'Inicio y búsqueda';

  @override
  String get guideRecent =>
      'En Continuar verás los últimos libros que abriste. Toca uno para retomar la lectura donde la dejaste.';

  @override
  String get guideSearchBooks =>
      'Toca la barra de búsqueda para buscar un libro por título o autor.';

  @override
  String get guideLibraryTitle => 'Biblioteca';

  @override
  String get guideLibraryTabs =>
      'Todos los libros muestra la lista completa, Estantes los agrupa y Carpetas muestra de dónde vienen.';

  @override
  String get guideSort =>
      'Toca la pestaña activa para cambiar el orden (añadidos recientemente, título, autor o progreso). Elige el orden predeterminado en Ajustes.';

  @override
  String get guideFolders =>
      'Toca una carpeta para ver solo sus libros en Todos los libros. Toca Limpiar para volver a verlos todos.';

  @override
  String get guideShelvesTitle => 'Estantes';

  @override
  String get guideNewShelf =>
      'Para crear un estante, ve a Biblioteca › Estantes › Nuevo estante o a Ajustes › Estantes.';

  @override
  String get guideDragBook =>
      'Mantén pulsada la portada y arrástrala a otro estante para mover el libro. Suéltala en «Suelta para quitar del estante» para retirarlo o en «Suelta para crear un estante» para crear uno con ese libro.';

  @override
  String get guideShelfMenu =>
      'Toca ⋮ en un estante para añadir libros, cambiarle el nombre o eliminarlo. Si eliminas el estante, conservarás los libros.';

  @override
  String get guideShelfOpen =>
      'Toca el nombre de un estante para ver todos sus libros. Mantén pulsado un libro para moverlo o quitarlo del estante.';

  @override
  String get guideLongPressList =>
      'En Todos los libros, mantén pulsado un libro para colocarlo en un estante.';

  @override
  String get guideReorderShelves =>
      'En Ajustes › Estantes, arrastra el control de cada estante para cambiar el orden.';

  @override
  String get guideReaderTitle => 'Lectura';

  @override
  String get guideTapControls =>
      'Toca la página para mostrar u ocultar las barras superior e inferior.';

  @override
  String get guideTurnPages =>
      'Desliza a izquierda o derecha para pasar de página. Con el teclado, usa las flechas, la barra espaciadora o Re Pág y Av Pág.';

  @override
  String get guideScrolledMode =>
      'En el modo con desplazamiento, desliza hacia arriba o abajo. Al llegar a un extremo del capítulo, arrastra hacia un lado hasta llenar el círculo para pasar al capítulo siguiente o anterior.';

  @override
  String get guideZoomStrip =>
      'Cuando se muestran las barras, las páginas se reducen a una tira. Desliza la tira para explorar las páginas y toca una para abrirla.';

  @override
  String get guideScrubber =>
      'Toca la barra inferior o arrastra el indicador para moverte por el libro. Toca el resto del panel inferior para ver los capítulos y las notas.';

  @override
  String get guideCustomize =>
      'Toca Aa en la barra superior para cambiar el tema, la fuente, el tamaño del texto, el interlineado, la alineación y el modo de lectura de este libro.';

  @override
  String get guideBookmark =>
      'Toca el icono de marcador para marcar la página (tecla B).';

  @override
  String get guideSearchInBook =>
      'Usa el icono de búsqueda de la barra superior para buscar en el libro.';

  @override
  String get guideSelectionTitle => 'Resaltados y notas';

  @override
  String get guideSelectText =>
      'Mantén pulsada una palabra para seleccionarla y arrastra los controles para ampliar la selección.';

  @override
  String get guideSelectionMenu =>
      'En el menú, elige un color para resaltar el texto o toca Añadir nota, Copiar, Buscar, Compartir o Definir (diccionario).';

  @override
  String get guideTapHighlight =>
      'Toca un resaltado para cambiar su color o quitarlo.';

  @override
  String get guideSavedTab =>
      'La pestaña Guardados reúne los marcadores, las citas (textos resaltados) y las notas de todos tus libros. Toca un elemento para abrir el libro en ese punto.';

  @override
  String get guidePdfTitle => 'PDF';

  @override
  String get guidePdf =>
      'Separa o junta dos dedos para ajustar el zoom, arrastra para desplazarte y toca dos veces para acercar o alejar. Usa Ir a la página para saltar a otra página.';

  @override
  String get guideSettingsTitle => 'Ajustes';

  @override
  String get guideAppearance =>
      'Apariencia: tema de la aplicación (sistema, claro u oscuro) e idioma.';

  @override
  String get guideReadingDefaults =>
      'Lectura: tema, tamaño del texto, espaciado, alineación, modo y márgenes de los libros que aún no has personalizado. Aplicar a todos los libros reemplaza los ajustes de cada libro.';

  @override
  String get guideDynamicBackground =>
      'Con Fondo dinámico del libro, las páginas siguen el tema de la aplicación: sepia en modo claro y oscuras en modo oscuro.';

  @override
  String get guideReminders =>
      'Recordatorios: pausas durante la lectura, recordatorio diario de lectura y sonido de la notificación.';

  @override
  String get guideHaptics =>
      'Respuesta háptica: activa o desactiva la vibración, ajusta su intensidad y elige si quieres que vibre al deslizar para cambiar de capítulo.';

  @override
  String get guideLibrarySettings =>
      'Biblioteca y almacenamiento: número de libros, orden predeterminado, acceso a carpetas, carpetas exploradas, estadísticas de lectura y Restablecer biblioteca (elimina todos los libros).';

  @override
  String get checkForUpdates => 'Buscar actualizaciones';

  @override
  String get updateAvailableTitle => 'Actualización disponible';

  @override
  String updateAvailableBody(String version) {
    return 'La versión $version está lista para instalarse.';
  }

  @override
  String get updateNow => 'Actualizar';

  @override
  String get later => 'Más tarde';

  @override
  String get skipThisVersion => 'Omitir esta versión';

  @override
  String downloadingUpdate(int percent) {
    return 'Descargando… $percent%';
  }

  @override
  String get installUpdate => 'Instalar';

  @override
  String get allowInstallsHint =>
      'Permite que Fourpage instale aplicaciones y vuelve a tocar Instalar.';

  @override
  String get upToDate => 'Ya tienes la última versión';

  @override
  String get updateCheckFailed =>
      'No se pudieron buscar actualizaciones. Comprueba tu conexión.';

  @override
  String get updateDownloadFailed => 'Error de descarga. Inténtalo de nuevo.';

  @override
  String get whatsNew => 'Novedades';

  @override
  String versionLabel(String version) {
    return 'Versión $version';
  }

  @override
  String get buildGithub =>
      'Versión de GitHub · actualizaciones desde GitHub Releases';

  @override
  String get buildPlaystore =>
      'Versión de Play Store · actualizaciones desde Google Play';

  @override
  String get supportOnKofi => 'Apoyar en Ko-fi';

  @override
  String get supportOnKofiCaption =>
      'Fourpage es gratis, funciona sin conexión y no tiene anuncios. Un café ayuda a mantener el proyecto.';

  @override
  String get starOnGithub => 'Dar una estrella en GitHub';

  @override
  String get starOnGithubCaption =>
      'Las estrellas ayudan a otros lectores a encontrar la aplicación. También puedes aportar traducciones y correcciones en GitHub.';

  @override
  String get linkUnavailable => 'No se pudo abrir el enlace';

  @override
  String get guideUpdatesTitle => 'Actualizaciones y apoyo';

  @override
  String get guideUpdates =>
      'La aplicación busca una versión nueva una vez al día. Para comprobarlo ahora, ve a Ajustes › Acerca de › Buscar actualizaciones.';

  @override
  String get guideSupport =>
      'En Ajustes › Acerca de puedes apoyar la aplicación en Ko-fi, darle una estrella en GitHub, valorarla o compartirla.';

  @override
  String get continueReading => 'Seguir leyendo';

  @override
  String get noBookSelected => 'Selecciona un libro para ver sus detalles';

  @override
  String get contents => 'Índice';

  @override
  String get readingSettings => 'Ajustes de lectura';

  @override
  String get showContents => 'Mostrar índice';

  @override
  String get hideContents => 'Ocultar índice';

  @override
  String get showSettingsPane => 'Mostrar ajustes';

  @override
  String get hideSettingsPane => 'Ocultar ajustes';

  @override
  String get notOnAShelf => 'Sin estante';

  @override
  String get aboutThisBook => 'Acerca de este libro';

  @override
  String get shareBookFile => 'Compartir archivo del libro';

  @override
  String get couldNotShareBook => 'No se pudo compartir el libro';

  @override
  String get removeFromLibrary => 'Quitar de la biblioteca';

  @override
  String removeFromLibraryBody(String title) {
    return 'Se quitará «$title» junto con su progreso de lectura, resaltados y marcadores.';
  }

  @override
  String get removeFromLibraryKeepsFile =>
      'Se conservará el archivo original en el dispositivo.';

  @override
  String get deleteOriginalFile => 'Eliminar también el archivo original';

  @override
  String deleteOriginalFileHint(String path) {
    return 'Se eliminará $path del dispositivo. Esta acción no se puede deshacer.';
  }

  @override
  String get remove => 'Quitar';

  @override
  String removedFromLibrary(String title) {
    return 'Se quitó «$title»';
  }

  @override
  String removedAndDeletedFile(String title) {
    return 'Se quitó «$title» y se eliminó el archivo original';
  }

  @override
  String removedButFileKept(String title) {
    return 'Se quitó «$title», pero no se pudo eliminar el archivo original';
  }

  @override
  String get removeFromContinue => 'Quitar de Continuar';

  @override
  String get removedFromContinue => 'Se quitó de Continuar';

  @override
  String get bookInfoPublisher => 'Editorial';

  @override
  String get bookInfoPublished => 'Publicación';

  @override
  String get bookInfoLanguage => 'Idioma';

  @override
  String get bookInfoFormat => 'Formato';

  @override
  String get bookInfoFileSize => 'Tamaño del archivo';

  @override
  String get bookInfoShelf => 'Estante';

  @override
  String get bookInfoSubjects => 'Temas';

  @override
  String get bookInfoDescription => 'Descripción';

  @override
  String seekToPercent(int percent) {
    return 'Suelta para ir al $percent%';
  }

  @override
  String get highlightAdded => 'Texto resaltado';

  @override
  String get noteAdded => 'Nota añadida';

  @override
  String get noteRemoved => 'Nota eliminada';

  @override
  String get bookmarkAdded => 'Página marcada';

  @override
  String get bookmarkRemoved => 'Marcador eliminado';

  @override
  String get removeNote => 'Eliminar nota';

  @override
  String get pageBookmarked => 'Esta página está marcada';

  @override
  String get bookmarksSection => 'Marcadores';

  @override
  String get highlightsSection => 'Resaltados y notas';

  @override
  String alreadyInLibrary(String title) {
    return '«$title» ya está en tu biblioteca';
  }

  @override
  String alreadyInLibraryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libros ya están en tu biblioteca',
      many: '$count libros ya están en tu biblioteca',
      one: '$count libro ya está en tu biblioteca',
    );
    return '$_temp0';
  }

  @override
  String get noNewBooksInFolder => 'No hay libros nuevos en esta carpeta';

  @override
  String resultsCount(String count) {
    return 'Resultados: $count';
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
    return 'Listo ($count)';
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
  String get untitledBookFileName => 'libro';

  @override
  String updateNotificationBody(String version) {
    return 'La versión $version está lista. Toca para actualizar.';
  }

  @override
  String get updateNotificationChannel => 'Actualizaciones de la aplicación';

  @override
  String get tapCardToChangeStyles => 'Toca la tarjeta para cambiar el estilo';

  @override
  String get editQuoteCard => 'Editar tarjeta';

  @override
  String get quoteText => 'Cita';

  @override
  String get showBookTitle => 'Mostrar título del libro';

  @override
  String get showAuthor => 'Mostrar autor';

  @override
  String get alignText => 'Alinear texto';

  @override
  String get quoteImageSaved => 'Imagen guardada';

  @override
  String get quoteImageFailed => 'No se pudo crear la imagen';

  @override
  String get systemDefault => 'Predeterminado del sistema';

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
