// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String percentComplete(int percent) {
    return '$percent % terminé';
  }

  @override
  String folderLabel(String name) {
    return 'Dossier : $name';
  }

  @override
  String pageOf(int page, int total) {
    return 'Page $page sur $total';
  }

  @override
  String pageRangeHint(int total) {
    return '1 – $total';
  }

  @override
  String couldNotOpenPdf(String error) {
    return 'Impossible d\'ouvrir ce PDF.\n$error';
  }

  @override
  String chapterBookmark(int number) {
    return 'Marque-page chapitre $number';
  }

  @override
  String chapterN(int number) {
    return 'Chapitre $number';
  }

  @override
  String bookmarkAtPercent(int percent) {
    return 'Marque-page à $percent %';
  }

  @override
  String couldNotOpenBookFile(String error) {
    return 'Impossible d\'ouvrir le fichier de ce livre.\n$error';
  }

  @override
  String percentRead(int percent) {
    return '$percent % lu';
  }

  @override
  String importedBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livres importés',
      one: '1 livre importé',
    );
    return '$_temp0';
  }

  @override
  String filePickerError(String error) {
    return 'Impossible d\'ouvrir le sélecteur de fichiers : $error';
  }

  @override
  String addedBook(String title) {
    return '« $title » ajouté';
  }

  @override
  String addedBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livres ajoutés',
      one: '1 livre ajouté',
    );
    return '$_temp0';
  }

  @override
  String addedWithFailures(int added, int failed, String firstError) {
    return '$added ajouté(s), $failed échec(s) : $firstError';
  }

  @override
  String noBooksInFolder(String formats) {
    return 'Aucun livre trouvé dans ce dossier ($formats)';
  }

  @override
  String addedFromFolder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livres ajoutés depuis le dossier',
      one: '1 livre ajouté depuis le dossier',
    );
    return '$_temp0';
  }

  @override
  String folderScanError(String error) {
    return 'Impossible d\'analyser le dossier : $error';
  }

  @override
  String searchResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count résultats dans ce livre',
      one: '1 résultat dans ce livre',
    );
    return '$_temp0';
  }

  @override
  String noResultsFor(String query) {
    return 'Aucun résultat pour « $query »';
  }

  @override
  String noteN(int number) {
    return 'Note $number';
  }

  @override
  String chapterLabel(String number) {
    return 'Chapitre $number';
  }

  @override
  String sectionLabel(String number) {
    return 'Section $number';
  }

  @override
  String get your => 'Vos ';

  @override
  String get alwaysWithYou => '\ntoujours avec vous.';

  @override
  String get openYourBooksReadOfflineAnd =>
      'Ouvrez vos livres, lisez hors ligne et profitez\nde chaque page sans distraction.';

  @override
  String get importYour => 'Importez vos ';

  @override
  String get fourpageSupportsEpubBooks =>
      'Fourpage prend en charge les livres EPUB.';

  @override
  String get books => 'Livres';

  @override
  String get skip => 'Passer →';

  @override
  String get getStarted => 'Commencer';

  @override
  String get selectFolders => 'Sélectionner des dossiers';

  @override
  String get addBooks => 'Ajouter des livres';

  @override
  String get addBooksPlus => '+ Ajouter des livres';

  @override
  String get importFolder => 'Importer un dossier';

  @override
  String get unknownAuthor => 'Auteur inconnu';

  @override
  String get recentReading => 'Reprendre';

  @override
  String get pickUpWhereYouLeftOff => 'Reprenez là où vous vous êtes arrêté';

  @override
  String get viewAllYourBooks => 'Voir tous vos livres';

  @override
  String get noBooksInYourLibrary => 'Aucun livre dans votre bibliothèque';

  @override
  String get importEpubBooksToStartYour =>
      'Importez des livres EPUB pour commencer à lire.';

  @override
  String get importBooks => 'Importer des livres';

  @override
  String get sortBy => 'Trier par';

  @override
  String get allBooks => 'Tous les livres';

  @override
  String get shelves => 'Étagères';

  @override
  String get folders => 'Dossiers';

  @override
  String get noBooksFoundInThisFolder => 'Aucun livre trouvé dans ce dossier.';

  @override
  String get showAllBooks => 'Afficher tous les livres';

  @override
  String get noBooksAvailableImportBooksTo =>
      'Aucun livre disponible.\nImportez des livres pour remplir votre bibliothèque !';

  @override
  String get clear => 'Effacer';

  @override
  String get noShelvesYetImportBooksTo =>
      'Aucune étagère pour l\'instant.\nImportez des livres pour commencer à les remplir.';

  @override
  String get unshelved => 'Sans étagère';

  @override
  String get noFoldersYetImportAFolder =>
      'Aucun dossier pour l\'instant.\nImportez un dossier d\'EPUB pour le voir ici.';

  @override
  String get other => 'Autre';

  @override
  String get fourpageImported => 'Fourpage/Importés';

  @override
  String get home => 'Accueil';

  @override
  String get library => 'Bibliothèque';

  @override
  String get saved => 'Enregistrés';

  @override
  String get settings => 'Paramètres';

  @override
  String get goToPage => 'Aller à la page';

  @override
  String get cancel => 'Annuler';

  @override
  String get go => 'Aller';

  @override
  String get goBack => 'Retour';

  @override
  String get bookmarkedCurrentLocation =>
      'Position actuelle ajoutée aux marque-pages !';

  @override
  String get theme => 'Thème';

  @override
  String get fontStyle => 'Police';

  @override
  String get textSize => 'Taille du texte';

  @override
  String get alignment => 'Alignement';

  @override
  String get addBookmark => 'Ajouter un marque-page';

  @override
  String get removeBookmark => 'Retirer le marque-page';

  @override
  String get vertical => 'Vertical';

  @override
  String get horizontal => 'Horizontal';

  @override
  String get feedback => 'Commentaires';

  @override
  String get feedbackIsnTAvailableYetCheck =>
      'Les commentaires ne sont pas encore disponibles — revenez bientôt !';

  @override
  String get customization => 'Personnalisation';

  @override
  String get bookmarkThisPage => 'Marquer cette page';

  @override
  String get searchInBook => 'Rechercher dans le livre';

  @override
  String get copiedToClipboard => 'Copié dans le presse-papiers';

  @override
  String get addNote => 'Ajouter une note';

  @override
  String get writeANote => 'Écrire une note…';

  @override
  String get save => 'Enregistrer';

  @override
  String get highlightRemoved => 'Surlignage retiré';

  @override
  String get undo => 'Annuler';

  @override
  String get lastChapter => 'Dernier chapitre';

  @override
  String get firstChapter => 'Premier chapitre';

  @override
  String get releaseToOpen => 'Relâcher pour ouvrir';

  @override
  String get nextChapter => 'Chapitre suivant';

  @override
  String get previousChapter => 'Chapitre précédent';

  @override
  String get stillOpeningThisBook => 'Ouverture du livre en cours…';

  @override
  String get reload => 'Recharger';

  @override
  String get chapters => 'Chapitres';

  @override
  String get copy => 'Copier';

  @override
  String get search => 'Rechercher';

  @override
  String get share => 'Partager';

  @override
  String get bookmark => 'Marque-page';

  @override
  String get quotes => 'Citations';

  @override
  String get notes => 'Notes';

  @override
  String get noSavedQuotesYetHighlightText =>
      'Aucune citation enregistrée.\nSurlignez du texte pendant la lecture pour en enregistrer !';

  @override
  String get noBookmarksSavedTapBookmarkWhile =>
      'Aucun marque-page enregistré.\nAppuyez sur le marque-page pendant la lecture pour enregistrer des pages !';

  @override
  String get noNotesCreatedYet => 'Aucune note créée pour l\'instant.';

  @override
  String get note => 'Note';

  @override
  String get searchBooks => 'Rechercher des livres';

  @override
  String get noMatchingBooksFound => 'Aucun livre correspondant trouvé';

  @override
  String get paper => 'Papier';

  @override
  String get sepia => 'Sépia';

  @override
  String get night => 'Nuit';

  @override
  String get forest => 'Forêt';

  @override
  String get black => 'Noir';

  @override
  String get applyToAllBooks => 'Appliquer à tous les livres ?';

  @override
  String get everyBookInYourLibraryWill =>
      'Tous les livres de votre bibliothèque utiliseront ces réglages de lecture. Vous pourrez toujours modifier un livre depuis son menu.';

  @override
  String get apply => 'Appliquer';

  @override
  String get readingSettingsAppliedToAllBooks =>
      'Réglages de lecture appliqués à tous les livres';

  @override
  String get noEpubBooksFoundInThis =>
      'Aucun livre EPUB trouvé dans ce dossier';

  @override
  String get appearance => 'Apparence';

  @override
  String get appTheme => 'Thème de l\'application';

  @override
  String get system => 'Système';

  @override
  String get light => 'Clair';

  @override
  String get dark => 'Sombre';

  @override
  String get reading => 'Lecture';

  @override
  String get defaultsForBooksYouHavenT =>
      'Valeurs par défaut pour les livres non personnalisés';

  @override
  String get bookTheme => 'Thème du livre';

  @override
  String get textSize2 => 'Taille du texte';

  @override
  String get lineSpacing => 'Interligne';

  @override
  String get paragraphSpacing => 'Espacement des paragraphes';

  @override
  String get justified => 'Justifié';

  @override
  String get centered => 'Centré';

  @override
  String get left => 'À gauche';

  @override
  String get readingMode => 'Mode de lecture';

  @override
  String get scrollChapter => 'Défiler le chapitre';

  @override
  String get pages => 'Pages';

  @override
  String get hapticsOnChapterSwipe => 'Vibration au changement de chapitre';

  @override
  String get dynamicBookBackground => 'Fond de livre dynamique';

  @override
  String get removeHighlight => 'Retirer le surlignage';

  @override
  String get originalLayout => 'Mise en page d\'origine';

  @override
  String get fastLayout => 'Mise en page rapide';

  @override
  String get openedInOriginalLayout =>
      'Ce livre s\'ouvre dans sa mise en page d\'origine (formatage complexe)';

  @override
  String get dynamicBookBackgroundCaption =>
      'Pages sépia en mode clair, pages sombres en mode sombre, selon le thème de l\'application';

  @override
  String get applyToAllBooks2 => 'Appliquer à tous les livres';

  @override
  String get libraryStorage => 'Bibliothèque et stockage';

  @override
  String get defaultSort => 'Tri par défaut';

  @override
  String get folderAccess => 'Accès aux dossiers';

  @override
  String get neededToFindBooksInsideFolders =>
      'Nécessaire pour trouver les livres dans les dossiers analysés';

  @override
  String get allowed => 'Autorisé';

  @override
  String get allow => 'Autoriser';

  @override
  String get scannedFolders => 'Dossiers analysés';

  @override
  String get noneYetAddOneFromThe =>
      'Aucun — ajoutez-en un avec le bouton + dans la Bibliothèque';

  @override
  String get scanAgain => 'Analyser à nouveau';

  @override
  String get stopTrackingFolder => 'Arrêter le suivi';

  @override
  String get about => 'À propos';

  @override
  String get privateByDesign => 'Privé par conception';

  @override
  String get booksNotesAndProgressAreStored =>
      'Vos livres, notes et progressions restent uniquement sur cet appareil. Sans compte ni suivi.';

  @override
  String get formats => 'Formats';

  @override
  String get epub2AndEpub3 => 'EPUB 2 et EPUB 3';

  @override
  String get wordDocx => 'Word (.docx)';

  @override
  String get text => 'Texte';

  @override
  String get markdown => 'Markdown';

  @override
  String get nothingImported => 'Rien n\'a été importé';

  @override
  String get thisFolderCanTBeRead =>
      'Ce dossier ne peut pas être lu. Autorisez l\'accès aux dossiers dans les Paramètres ou choisissez des livres manuellement.';

  @override
  String get recentlyAdded => 'Ajoutés récemment';

  @override
  String get titleAZ => 'Titre (A–Z)';

  @override
  String get authorAZ => 'Auteur (A–Z)';

  @override
  String get readingProgress => 'Progression';

  @override
  String get allowAccessToYourBooks => 'Autoriser l\'accès à vos livres';

  @override
  String get notNow => 'Plus tard';

  @override
  String get openSettings => 'Ouvrir les paramètres';

  @override
  String get importBooks2 => 'Importer des livres';

  @override
  String get importing => 'Importation…';

  @override
  String get chooseFiles => 'Choisir des livres';

  @override
  String get scanAFolder => 'Analyser un dossier';

  @override
  String get themingCustomization => 'Thèmes et personnalisation';

  @override
  String get screenMode => 'Mode d\'écran';

  @override
  String get typeAWordOrSentenceTo => 'Tapez un mot ou une phrase à rechercher';

  @override
  String get loadingChapters => 'Chargement des chapitres…';

  @override
  String get noNotesSavedInThisBook => 'Aucune note enregistrée dans ce livre.';

  @override
  String get tapPlayToStartListening => 'Appuyez sur Lecture pour écouter.';

  @override
  String get paginated => 'Paginé';

  @override
  String get scrolled => 'Défilement';

  @override
  String get brightness => 'Luminosité';

  @override
  String get untitled => 'Sans titre';

  @override
  String get noNotesYetSelectTextWhile =>
      'Aucune note pour l\'instant.\nSélectionnez du texte en lisant pour en ajouter une.';

  @override
  String get allFilesAccessExplanation =>
      'Android masque par défaut les fichiers EPUB dans les dossiers. Pour trouver les livres d\'un dossier, Fourpage a besoin de l\'accès à tous les fichiers.\n\nActivez-le pour Fourpage sur l\'écran suivant, puis revenez.';

  @override
  String get importErrorLegacyDoc =>
      'Les anciens fichiers Word (.doc) ne sont pas pris en charge — enregistrez-le en .docx ou PDF.';

  @override
  String get importErrorUnknownType =>
      'Ce type de fichier n\'est pas pris en charge.';

  @override
  String get importErrorDamaged => 'Ce fichier est endommagé.';

  @override
  String get importErrorNotWord => 'Ce n\'est pas un document Word.';

  @override
  String get importErrorLegacyPpt =>
      'Les anciens fichiers PowerPoint (.ppt) ne sont pas pris en charge — enregistrez-le en .pptx ou PDF.';

  @override
  String get importErrorNotPresentation =>
      'Ce n\'est pas une présentation PowerPoint.';

  @override
  String get importErrorEmpty => 'Le fichier est vide.';

  @override
  String get importErrorPdfUnsupported =>
      'Le format PDF n\'est pas encore pris en charge sur cet appareil.';

  @override
  String get reminderContinueTitle => 'C\'est l\'heure de lire';

  @override
  String reminderContinueBody(String title, int percent) {
    return 'Reprendre $title — $percent % terminé';
  }

  @override
  String get breakReminderTitle => 'C\'est l\'heure d\'une pause';

  @override
  String breakReminderBody(int minutes) {
    return 'Vous lisez depuis $minutes min. Reposez vos yeux un instant.';
  }

  @override
  String get keepReading => 'Continuer à lire';

  @override
  String get takeABreak => 'Faire une pause';

  @override
  String get language => 'Langue';

  @override
  String get moreLanguagesSoon => 'D\'autres langues arrivent bientôt';

  @override
  String get remindersAndNotifications => 'Rappels et notifications';

  @override
  String get breakReminder => 'Rappel de pause';

  @override
  String get breakReminderCaption =>
      'Suggérer une pause après ce temps de lecture continu';

  @override
  String get off => 'Désactivé';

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
  String get dailyReadingReminder => 'Rappel de lecture quotidien';

  @override
  String get dailyReadingReminderCaption =>
      'Une notification pour reprendre votre livre en cours';

  @override
  String get notificationSound => 'Son de notification';

  @override
  String get soundDefault => 'Par défaut';

  @override
  String get soundSilent => 'Silencieux';

  @override
  String get soundCustom => 'Son personnalisé';

  @override
  String get soundChoose => 'Choisir…';

  @override
  String get sendTestNotification => 'Envoyer une notification de test';

  @override
  String get testNotificationBody => 'Les rappels ressembleront à ceci.';

  @override
  String get notificationsBlocked =>
      'Les notifications sont désactivées pour Fourpage. Autorisez-les dans les paramètres système.';

  @override
  String get haptics => 'Retour haptique';

  @override
  String get vibrationFeedback => 'Vibration';

  @override
  String get vibrationStrength => 'Intensité';

  @override
  String get strengthLight => 'Légère';

  @override
  String get strengthMedium => 'Moyenne';

  @override
  String get strengthHeavy => 'Forte';

  @override
  String get resetLibrary => 'Réinitialiser la bibliothèque';

  @override
  String get resetLibraryTitle => 'Réinitialiser la bibliothèque ?';

  @override
  String get resetLibraryBody =>
      'Cela supprime tous les livres, surlignages, notes, marque-pages, progressions et statistiques de cet appareil. Vos paramètres sont conservés. Action irréversible.';

  @override
  String get resetLibraryConfirm => 'Réinitialiser';

  @override
  String get libraryResetDone => 'Bibliothèque réinitialisée';

  @override
  String get readingStats => 'Statistiques de lecture';

  @override
  String get rateFourpage => 'Noter Fourpage';

  @override
  String get shareFourpage => 'Partager Fourpage';

  @override
  String get supportTheProject => 'Soutenir le projet';

  @override
  String get supportTheProjectCaption =>
      'Fourpage est gratuit, hors ligne et sans publicité. Une note ou un partage aide à le faire vivre.';

  @override
  String get storeUnavailable =>
      'Impossible d\'ouvrir le magasin d\'applications.';

  @override
  String shareMessage(String url) {
    return 'Je lis avec Fourpage, un lecteur de livres hors ligne gratuit : $url';
  }

  @override
  String get statToday => 'Aujourd\'hui';

  @override
  String get statThisWeek => 'Cette semaine';

  @override
  String get statTotalReading => 'Lecture totale';

  @override
  String get statStreak => 'Série';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String get statSpeed => 'Vitesse de lecture';

  @override
  String wordsPerMinute(int wpm) {
    return '$wpm mots/min';
  }

  @override
  String get statBooks => 'Livres';

  @override
  String booksStartedFinished(int started, int finished) {
    return '$started commencé(s) · $finished terminé(s)';
  }

  @override
  String get statScreenTimeToday => 'Temps d\'écran aujourd\'hui';

  @override
  String get statScreenTimeTotal => 'Temps d\'écran total';

  @override
  String get suggestions => 'Suggestions';

  @override
  String get timePerBook => 'Temps par livre';

  @override
  String get noReadingYet => 'Aucune lecture enregistrée pour l\'instant.';

  @override
  String get removedBook => 'Livre retiré';

  @override
  String sessionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions',
      one: '1 session',
    );
    return '$_temp0';
  }

  @override
  String get insightStartReading =>
      'Ouvrez un livre pour commencer à suivre votre lecture.';

  @override
  String insightContinueBook(String title, int percent) {
    return 'Reprenez $title — vous en êtes à $percent %.';
  }

  @override
  String insightTimeLeft(String title, String time) {
    return 'Environ $time restantes dans $title à votre rythme.';
  }

  @override
  String insightStreak(int days) {
    return 'Série de $days jours de lecture — continuez !';
  }

  @override
  String insightBelowAverage(int minutes) {
    return 'Vous lisez habituellement environ $minutes min par jour. Une courte session entretient l\'habitude.';
  }

  @override
  String insightFinishOne(int count) {
    return 'Vous avez $count livres en cours — en terminer un ferait plaisir.';
  }

  @override
  String get widgetEmpty => 'Ouvrez un livre dans Fourpage';

  @override
  String get define => 'Définir';

  @override
  String get dictionaryOffline =>
      'Impossible de joindre le dictionnaire. Vérifiez votre connexion et réessayez.';

  @override
  String get noDefinitionFound => 'Aucune définition trouvée pour ce mot.';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get synonyms => 'Synonymes';

  @override
  String pagesLeftInBook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages restantes dans le livre',
      one: '1 page restante dans le livre',
    );
    return '$_temp0';
  }

  @override
  String get contentPadding => 'Marges de page';

  @override
  String get contentPaddingCaption => 'Espace à gauche et à droite du texte';

  @override
  String get newShelf => 'Nouvelle étagère';

  @override
  String get shelfName => 'Nom de l\'étagère';

  @override
  String get create => 'Créer';

  @override
  String get rename => 'Renommer';

  @override
  String get renameShelf => 'Renommer l\'étagère';

  @override
  String get deleteShelf => 'Supprimer l\'étagère';

  @override
  String get delete => 'Supprimer';

  @override
  String get done => 'Terminé';

  @override
  String deleteShelfBody(String name) {
    return '« $name » sera supprimée. Ses livres resteront dans votre bibliothèque sans étagère.';
  }

  @override
  String get shelfNameTaken => 'Une étagère porte déjà ce nom';

  @override
  String get shelfOptions => 'Options de l\'étagère';

  @override
  String addBooksToShelf(String name) {
    return 'Ajouter des livres à $name';
  }

  @override
  String get noBooksToAdd => 'Tous les livres sont déjà sur cette étagère.';

  @override
  String get moveToShelf => 'Déplacer vers une étagère';

  @override
  String get removeFromShelf => 'Retirer de l\'étagère';

  @override
  String get dropToRemoveFromShelf => 'Déposer pour retirer';

  @override
  String get dropToCreateShelf => 'Déposer pour créer une étagère';

  @override
  String get emptyShelfHint =>
      'Vide. Maintenez un livre appuyé et glissez-le ici.';

  @override
  String get shelvesDragHint =>
      'Maintenez une couverture appuyée et glissez-la sur une autre étagère pour la déplacer.';

  @override
  String movedToShelf(String name) {
    return 'Déplacé vers $name';
  }

  @override
  String removedFromShelf(String name) {
    return 'Retiré de $name';
  }

  @override
  String shelfCreated(String name) {
    return 'Étagère « $name » créée';
  }

  @override
  String shelfBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livres',
      one: '1 livre',
    );
    return '$_temp0';
  }

  @override
  String get openBook => 'Ouvrir';

  @override
  String get noShelvesCreateOne =>
      'Aucune étagère. Appuyez sur Nouvelle étagère pour créer la première.';

  @override
  String get manageShelvesCaption =>
      'Créez, renommez, réorganisez et supprimez vos étagères ici. Déplacez les livres dans Bibliothèque › Étagères.';

  @override
  String get appGuide => 'Guide de l\'application';

  @override
  String get appGuideIntro =>
      'Tout ce que vous pouvez faire dans l\'application, et comment le faire.';

  @override
  String get guideAddingBooks => 'Ajouter des livres';

  @override
  String get guideImportFiles =>
      'Appuyez sur + en haut de l\'Accueil ou de la Bibliothèque, puis sur Choisir des livres. EPUB et PDF s\'ouvrent tels quels ; TXT, Markdown, HTML et DOCX sont convertis en livres.';

  @override
  String get guideScanFolder =>
      'Appuyez sur + puis Analyser un dossier pour importer tous ses livres. Paramètres › Bibliothèque liste les dossiers analysés : vous pouvez les réanalyser ou arrêter le suivi.';

  @override
  String get guideFolderAccess =>
      'Sur Android, autorisez l\'Accès aux dossiers dans les Paramètres pour pouvoir analyser les dossiers.';

  @override
  String get guideHomeTitle => 'Accueil et recherche';

  @override
  String get guideRecent =>
      'Reprendre affiche vos derniers livres ouverts. Appuyez sur l\'un d\'eux pour continuer votre lecture.';

  @override
  String get guideSearchBooks =>
      'Appuyez sur la barre de recherche pour trouver un livre par titre ou auteur.';

  @override
  String get guideLibraryTitle => 'Bibliothèque';

  @override
  String get guideLibraryTabs =>
      'Tous les livres liste chaque livre, Étagères les regroupe, Dossiers montre leur provenance.';

  @override
  String get guideSort =>
      'Appuyez sur l\'onglet déjà sélectionné pour changer le tri (récents, titre, auteur, progression). Définissez le tri par défaut dans les Paramètres.';

  @override
  String get guideFolders =>
      'Appuyez sur un dossier pour voir uniquement ses livres dans Tous les livres. Appuyez sur Effacer pour tout revoir.';

  @override
  String get guideShelvesTitle => 'Étagères';

  @override
  String get guideNewShelf =>
      'Bibliothèque › Étagères › Nouvelle étagère, ou Paramètres › Étagères, pour créer une étagère.';

  @override
  String get guideDragBook =>
      'Maintenez une couverture et glissez-la sur une autre étagère. Déposez-la sur Déposer pour retirer afin de l\'enlever, ou sur Déposer pour créer une étagère pour en créer une nouvelle.';

  @override
  String get guideShelfMenu =>
      'Appuyez sur ⋮ sur une étagère pour ajouter des livres, la renommer ou la supprimer. Les livres sont conservés.';

  @override
  String get guideShelfOpen =>
      'Appuyez sur le nom d\'une étagère pour voir tous ses livres. Maintenez un livre pour le déplacer ou le retirer.';

  @override
  String get guideLongPressList =>
      'Dans Tous les livres, maintenez un livre appuyé pour le placer sur une étagère.';

  @override
  String get guideReorderShelves =>
      'Réorganisez les étagères dans Paramètres › Étagères en faisant glisser la poignée.';

  @override
  String get guideReaderTitle => 'Lecture';

  @override
  String get guideTapControls =>
      'Appuyez sur la page pour afficher ou masquer les barres supérieure et inférieure.';

  @override
  String get guideTurnPages =>
      'Balayez vers la gauche ou la droite pour tourner la page. Clavier : flèches, Espace, Page préc./suiv.';

  @override
  String get guideScrolledMode =>
      'En mode Défilement, faites défiler verticalement ; tirez latéralement au-delà de la fin d\'un chapitre jusqu\'à remplir l\'anneau pour passer au suivant ou au précédent.';

  @override
  String get guideZoomStrip =>
      'Quand les barres sont visibles, les pages se réduisent en bandeau : balayez-le pour parcourir, appuyez sur une page pour y aller.';

  @override
  String get guideScrubber =>
      'Faites glisser ou appuyez sur la barre du bas pour parcourir le livre. Appuyez sur le reste de la pilule pour Chapitres et notes.';

  @override
  String get guideCustomize =>
      'Aa dans la barre supérieure change le thème, la police, la taille, l\'interligne, l\'alignement et le mode de lecture.';

  @override
  String get guideBookmark =>
      'Appuyez sur le marque-page pour marquer la page (clavier : B).';

  @override
  String get guideSearchInBook =>
      'Utilisez la loupe dans la barre supérieure pour rechercher dans le livre.';

  @override
  String get guideSelectionTitle => 'Surlignages et notes';

  @override
  String get guideSelectText =>
      'Maintenez un mot appuyé pour le sélectionner, puis faites glisser les poignées.';

  @override
  String get guideSelectionMenu =>
      'Choisissez une couleur pour surligner, ou Ajouter une note, Copier, Rechercher, Partager et Définir (dictionnaire).';

  @override
  String get guideTapHighlight =>
      'Appuyez sur un surlignage pour changer sa couleur ou le retirer.';

  @override
  String get guideSavedTab =>
      'L\'onglet Enregistrés rassemble vos marque-pages, citations (surlignages) et notes de tous les livres. Appuyez dessus pour y ouvrir le livre.';

  @override
  String get guidePdfTitle => 'PDF';

  @override
  String get guidePdf =>
      'Pincez pour zoomer, glissez pour déplacer, appuyez deux fois pour zoomer/dézoomer. Utilisez Aller à la page.';

  @override
  String get guideSettingsTitle => 'Paramètres';

  @override
  String get guideAppearance =>
      'Apparence : thème de l\'application (système, clair, sombre) et langue.';

  @override
  String get guideReadingDefaults =>
      'Lecture : thème, taille, espacement, alignement, mode et marges par défaut. Appliquer à tous les livres écrase les réglages de chaque livre.';

  @override
  String get guideDynamicBackground =>
      'Le fond de livre dynamique adapte les pages au thème de l\'application : sépia en clair, sombre en sombre.';

  @override
  String get guideReminders =>
      'Rappels : pauses pendant la lecture, rappel quotidien et son de notification.';

  @override
  String get guideHaptics =>
      'Retour haptique : vibration activée/désactivée, intensité et retour au changement de chapitre.';

  @override
  String get guideLibrarySettings =>
      'Bibliothèque et stockage : nombre de livres, tri par défaut, accès aux dossiers, dossiers analysés, statistiques et Réinitialiser la bibliothèque.';

  @override
  String get checkForUpdates => 'Rechercher des mises à jour';

  @override
  String get updateAvailableTitle => 'Mise à jour disponible';

  @override
  String updateAvailableBody(String version) {
    return 'La version $version est prête à être installée.';
  }

  @override
  String get updateNow => 'Mettre à jour';

  @override
  String get later => 'Plus tard';

  @override
  String get skipThisVersion => 'Ignorer cette version';

  @override
  String downloadingUpdate(int percent) {
    return 'Téléchargement… $percent %';
  }

  @override
  String get installUpdate => 'Installer';

  @override
  String get allowInstallsHint =>
      'Autorisez Fourpage à installer des applications, puis appuyez à nouveau sur Installer.';

  @override
  String get upToDate => 'Vous utilisez la dernière version';

  @override
  String get updateCheckFailed =>
      'Impossible de vérifier les mises à jour. Vérifiez votre connexion.';

  @override
  String get updateDownloadFailed => 'Échec du téléchargement. Réessayez.';

  @override
  String get whatsNew => 'Nouveautés';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }

  @override
  String get buildGithub => 'Version GitHub · mises à jour via GitHub Releases';

  @override
  String get buildPlaystore =>
      'Version Play Store · mises à jour via Google Play';

  @override
  String get supportOnKofi => 'Soutenir sur Ko-fi';

  @override
  String get supportOnKofiCaption =>
      'Fourpage est gratuit, hors ligne et sans publicité. Un café aide à le faire vivre.';

  @override
  String get starOnGithub => 'Étoile sur GitHub';

  @override
  String get starOnGithubCaption =>
      'Les étoiles aident d\'autres lecteurs à découvrir l\'app. Traductions et correctifs sont les bienvenus.';

  @override
  String get linkUnavailable => 'Impossible d\'ouvrir le lien';

  @override
  String get guideUpdatesTitle => 'Mises à jour et soutien';

  @override
  String get guideUpdates =>
      'L\'application vérifie les mises à jour une fois par jour. Paramètres › À propos › Rechercher des mises à jour vérifie immédiatement.';

  @override
  String get guideSupport =>
      'Paramètres › À propos : soutenez l\'app sur Ko-fi, mettez une étoile sur GitHub, notez-la ou partagez-la.';

  @override
  String get continueReading => 'Continuer la lecture';

  @override
  String get noBookSelected => 'Sélectionnez un livre pour voir ses détails';

  @override
  String get contents => 'Sommaire';

  @override
  String get readingSettings => 'Réglages de lecture';

  @override
  String get showContents => 'Afficher le sommaire';

  @override
  String get hideContents => 'Masquer le sommaire';

  @override
  String get showSettingsPane => 'Afficher les réglages';

  @override
  String get hideSettingsPane => 'Masquer les réglages';

  @override
  String get notOnAShelf => 'Sur aucune étagère';

  @override
  String get aboutThisBook => 'À propos de ce livre';

  @override
  String get shareBookFile => 'Partager le fichier du livre';

  @override
  String get couldNotShareBook => 'Impossible de partager ce livre';

  @override
  String get removeFromLibrary => 'Retirer de la bibliothèque';

  @override
  String removeFromLibraryBody(String title) {
    return '« $title » sera retiré avec sa progression, ses surlignages et ses marque-pages.';
  }

  @override
  String get removeFromLibraryKeepsFile =>
      'Le fichier d\'origine sur votre appareil n\'est pas supprimé.';

  @override
  String get deleteOriginalFile => 'Supprimer aussi le fichier d\'origine';

  @override
  String deleteOriginalFileHint(String path) {
    return 'Supprime $path de votre appareil. Action irréversible.';
  }

  @override
  String get remove => 'Retirer';

  @override
  String removedFromLibrary(String title) {
    return '« $title » retiré';
  }

  @override
  String removedAndDeletedFile(String title) {
    return '« $title » retiré et fichier d\'origine supprimé';
  }

  @override
  String removedButFileKept(String title) {
    return '« $title » retiré, mais le fichier d\'origine n\'a pas pu être supprimé';
  }

  @override
  String get removeFromContinue => 'Retirer de Reprendre';

  @override
  String get removedFromContinue => 'Retiré de Reprendre';

  @override
  String get bookInfoPublisher => 'Éditeur';

  @override
  String get bookInfoPublished => 'Publié';

  @override
  String get bookInfoLanguage => 'Langue';

  @override
  String get bookInfoFormat => 'Format';

  @override
  String get bookInfoFileSize => 'Taille du fichier';

  @override
  String get bookInfoShelf => 'Étagère';

  @override
  String get bookInfoSubjects => 'Sujets';

  @override
  String get bookInfoDescription => 'Description';

  @override
  String seekToPercent(int percent) {
    return 'Relâcher pour aller à $percent %';
  }

  @override
  String get highlightAdded => 'Surligné';

  @override
  String get noteAdded => 'Note ajoutée';

  @override
  String get noteRemoved => 'Note retirée';

  @override
  String get bookmarkAdded => 'Page marquée';

  @override
  String get bookmarkRemoved => 'Marque-page retiré';

  @override
  String get removeNote => 'Retirer la note';

  @override
  String get pageBookmarked => 'Cette page est marquée';

  @override
  String get bookmarksSection => 'Marque-pages';

  @override
  String get highlightsSection => 'Surlignages et notes';

  @override
  String alreadyInLibrary(String title) {
    return '« $title » est déjà dans votre bibliothèque';
  }

  @override
  String alreadyInLibraryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livres sont déjà dans votre bibliothèque',
      one: '1 livre est déjà dans votre bibliothèque',
    );
    return '$_temp0';
  }

  @override
  String get noNewBooksInFolder => 'Aucun nouveau livre dans ce dossier';

  @override
  String resultsCount(String count) {
    return '$count résultats';
  }

  @override
  String percentValue(int percent) {
    return '$percent %';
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
    return 'Terminé ($count)';
  }

  @override
  String fileSizeBytes(String size) {
    return '$size o';
  }

  @override
  String fileSizeKb(String size) {
    return '$size Ko';
  }

  @override
  String fileSizeMb(String size) {
    return '$size Mo';
  }

  @override
  String fileSizeGb(String size) {
    return '$size Go';
  }

  @override
  String get untitledBookFileName => 'book';

  @override
  String updateNotificationBody(String version) {
    return 'La version $version est disponible. Appuyez pour mettre à jour.';
  }

  @override
  String get updateNotificationChannel => 'Mises à jour de l\'application';

  @override
  String get tapCardToChangeStyles =>
      'Appuyez sur la carte pour changer le style';

  @override
  String get editQuoteCard => 'Modifier la carte';

  @override
  String get quoteText => 'Citation';

  @override
  String get showBookTitle => 'Afficher le titre du livre';

  @override
  String get showAuthor => 'Afficher l\'auteur';

  @override
  String get alignText => 'Aligner le texte';

  @override
  String get quoteImageSaved => 'Image enregistrée';

  @override
  String get quoteImageFailed => 'Impossible de créer l\'image';

  @override
  String get systemDefault => 'Système par défaut';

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
