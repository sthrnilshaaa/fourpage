// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String percentComplete(int percent) {
    return '$percent% concluído';
  }

  @override
  String folderLabel(String name) {
    return 'Pasta: $name';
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
    return 'Não foi possível abrir este PDF.\n$error';
  }

  @override
  String chapterBookmark(int number) {
    return 'Marcador do capítulo $number';
  }

  @override
  String chapterN(int number) {
    return 'Capítulo $number';
  }

  @override
  String bookmarkAtPercent(int percent) {
    return 'Marcador em $percent%';
  }

  @override
  String couldNotOpenBookFile(String error) {
    return 'Não foi possível abrir o arquivo do livro.\n$error';
  }

  @override
  String percentRead(int percent) {
    return '$percent% lido';
  }

  @override
  String importedBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livros importados',
      many: '$count livros importados',
      one: '$count livro importado',
    );
    return '$_temp0';
  }

  @override
  String filePickerError(String error) {
    return 'Não foi possível abrir o seletor de arquivos: $error';
  }

  @override
  String addedBook(String title) {
    return '“$title” adicionado';
  }

  @override
  String addedBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livros adicionados',
      many: '$count livros adicionados',
      one: '$count livro adicionado',
    );
    return '$_temp0';
  }

  @override
  String addedWithFailures(int added, int failed, String firstError) {
    return 'Livros adicionados: $added. Falhas: $failed. $firstError';
  }

  @override
  String noBooksInFolder(String formats) {
    return 'Nenhum livro encontrado nessa pasta ($formats)';
  }

  @override
  String addedFromFolder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livros da pasta adicionados',
      many: '$count livros da pasta adicionados',
      one: '$count livro da pasta adicionado',
    );
    return '$_temp0';
  }

  @override
  String folderScanError(String error) {
    return 'Não foi possível verificar a pasta: $error';
  }

  @override
  String searchResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resultados neste livro',
      many: '$count resultados neste livro',
      one: '$count resultado neste livro',
    );
    return '$_temp0';
  }

  @override
  String noResultsFor(String query) {
    return 'Nenhum resultado para “$query”';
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
    return 'Seção $number';
  }

  @override
  String get your => 'Seus ';

  @override
  String get alwaysWithYou => '\nsempre com você.';

  @override
  String get openYourBooksReadOfflineAnd =>
      'Abra seus livros, leia offline e aproveite cada página\nsem distrações.';

  @override
  String get importYour => 'Importe seus ';

  @override
  String get fourpageSupportsEpubBooks => 'O Fourpage aceita livros em EPUB.';

  @override
  String get books => 'Livros';

  @override
  String get skip => 'Pular →';

  @override
  String get getStarted => 'Começar';

  @override
  String get selectFolders => 'Selecionar pastas';

  @override
  String get addBooks => 'Adicionar livros';

  @override
  String get addBooksPlus => '+ Adicionar livros';

  @override
  String get importFolder => 'Importar pasta';

  @override
  String get unknownAuthor => 'Autor desconhecido';

  @override
  String get recentReading => 'Continuar';

  @override
  String get pickUpWhereYouLeftOff => 'Retome a leitura de onde parou';

  @override
  String get viewAllYourBooks => 'Ver todos os seus livros';

  @override
  String get noBooksInYourLibrary => 'Sua biblioteca está vazia';

  @override
  String get importEpubBooksToStartYour =>
      'Importe livros em EPUB para começar a ler.';

  @override
  String get importBooks => 'Importar livros';

  @override
  String get sortBy => 'Ordenar por';

  @override
  String get allBooks => 'Todos os livros';

  @override
  String get shelves => 'Estantes';

  @override
  String get folders => 'Pastas';

  @override
  String get noBooksFoundInThisFolder => 'Nenhum livro encontrado nesta pasta.';

  @override
  String get showAllBooks => 'Mostrar todos os livros';

  @override
  String get noBooksAvailableImportBooksTo =>
      'Nenhum livro disponível.\nImporte livros para montar sua biblioteca!';

  @override
  String get clear => 'Limpar';

  @override
  String get noShelvesYetImportBooksTo =>
      'Ainda não há estantes.\nImporte livros para começar a preenchê-las.';

  @override
  String get unshelved => 'Sem estante';

  @override
  String get noFoldersYetImportAFolder =>
      'Ainda não há pastas.\nImporte uma pasta com arquivos EPUB para vê-la aqui.';

  @override
  String get other => 'Outros';

  @override
  String get fourpageImported => 'Fourpage/Importados';

  @override
  String get home => 'Início';

  @override
  String get library => 'Biblioteca';

  @override
  String get saved => 'Salvos';

  @override
  String get settings => 'Configurações';

  @override
  String get goToPage => 'Ir para a página';

  @override
  String get cancel => 'Cancelar';

  @override
  String get go => 'Ir';

  @override
  String get goBack => 'Voltar';

  @override
  String get bookmarkedCurrentLocation => 'Posição atual marcada!';

  @override
  String get theme => 'Tema';

  @override
  String get fontStyle => 'Tipo de fonte';

  @override
  String get textSize => 'Tamanho do texto';

  @override
  String get alignment => 'Alinhamento';

  @override
  String get addBookmark => 'Adicionar marcador';

  @override
  String get removeBookmark => 'Remover marcador';

  @override
  String get vertical => 'Vertical';

  @override
  String get horizontal => 'Horizontal';

  @override
  String get feedback => 'Comentários';

  @override
  String get feedbackIsnTAvailableYetCheck =>
      'Ainda não é possível enviar comentários. Tente de novo em breve!';

  @override
  String get customization => 'Personalização';

  @override
  String get bookmarkThisPage => 'Marcar esta página';

  @override
  String get searchInBook => 'Buscar no livro';

  @override
  String get copiedToClipboard => 'Copiado para a área de transferência';

  @override
  String get addNote => 'Adicionar nota';

  @override
  String get writeANote => 'Escreva uma nota…';

  @override
  String get save => 'Salvar';

  @override
  String get highlightRemoved => 'Destaque removido';

  @override
  String get undo => 'Desfazer';

  @override
  String get lastChapter => 'Último capítulo';

  @override
  String get firstChapter => 'Primeiro capítulo';

  @override
  String get releaseToOpen => 'Solte para abrir';

  @override
  String get nextChapter => 'Próximo capítulo';

  @override
  String get previousChapter => 'Capítulo anterior';

  @override
  String get stillOpeningThisBook => 'Ainda estamos abrindo o livro…';

  @override
  String get reload => 'Recarregar';

  @override
  String get chapters => 'Capítulos';

  @override
  String get copy => 'Copiar';

  @override
  String get search => 'Buscar';

  @override
  String get share => 'Compartilhar';

  @override
  String get bookmark => 'Marcador';

  @override
  String get quotes => 'Citações';

  @override
  String get notes => 'Notas';

  @override
  String get noSavedQuotesYetHighlightText =>
      'Ainda não há citações salvas.\nDestaque trechos durante a leitura para salvar citações.';

  @override
  String get noBookmarksSavedTapBookmarkWhile =>
      'Nenhum marcador salvo.\nToque no marcador durante a leitura para marcar páginas.';

  @override
  String get noNotesCreatedYet => 'Você ainda não criou notas.';

  @override
  String get note => 'Nota';

  @override
  String get searchBooks => 'Buscar livros';

  @override
  String get noMatchingBooksFound => 'Nenhum livro corresponde à busca';

  @override
  String get paper => 'Papel';

  @override
  String get sepia => 'Sépia';

  @override
  String get night => 'Noite';

  @override
  String get forest => 'Floresta';

  @override
  String get black => 'Preto';

  @override
  String get applyToAllBooks => 'Aplicar a todos os livros?';

  @override
  String get everyBookInYourLibraryWill =>
      'Todos os livros da biblioteca usarão estas configurações de leitura. Você ainda poderá ajustá-las para cada livro no menu de leitura.';

  @override
  String get apply => 'Aplicar';

  @override
  String get readingSettingsAppliedToAllBooks =>
      'Configurações de leitura aplicadas a todos os livros';

  @override
  String get noEpubBooksFoundInThis =>
      'Nenhum livro EPUB encontrado nesta pasta';

  @override
  String get appearance => 'Aparência';

  @override
  String get appTheme => 'Tema do app';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Escuro';

  @override
  String get reading => 'Leitura';

  @override
  String get defaultsForBooksYouHavenT =>
      'Padrões para os livros que você ainda não personalizou';

  @override
  String get bookTheme => 'Tema do livro';

  @override
  String get textSize2 => 'Tamanho do texto';

  @override
  String get lineSpacing => 'Espaçamento entre linhas';

  @override
  String get paragraphSpacing => 'Espaçamento entre parágrafos';

  @override
  String get justified => 'Justificado';

  @override
  String get centered => 'Centralizado';

  @override
  String get left => 'À esquerda';

  @override
  String get readingMode => 'Modo de leitura';

  @override
  String get scrollChapter => 'Rolagem';

  @override
  String get pages => 'Páginas';

  @override
  String get hapticsOnChapterSwipe =>
      'Vibrar ao deslizar para mudar de capítulo';

  @override
  String get dynamicBookBackground => 'Fundo dinâmico do livro';

  @override
  String get removeHighlight => 'Remover destaque';

  @override
  String get originalLayout => 'Layout original';

  @override
  String get fastLayout => 'Layout rápido';

  @override
  String get openedInOriginalLayout =>
      'Este livro abre com o layout original devido à formatação complexa';

  @override
  String get dynamicBookBackgroundCaption =>
      'As páginas seguem o tema do app: sépia no modo claro e escuras no modo escuro';

  @override
  String get applyToAllBooks2 => 'Aplicar a todos os livros';

  @override
  String get libraryStorage => 'Biblioteca e armazenamento';

  @override
  String get defaultSort => 'Ordem padrão';

  @override
  String get folderAccess => 'Acesso a pastas';

  @override
  String get neededToFindBooksInsideFolders =>
      'Necessário para encontrar livros nas pastas que você verificar';

  @override
  String get allowed => 'Permitido';

  @override
  String get allow => 'Permitir';

  @override
  String get scannedFolders => 'Pastas verificadas';

  @override
  String get noneYetAddOneFromThe =>
      'Ainda não há pastas. Adicione uma com o botão + na Biblioteca';

  @override
  String get scanAgain => 'Verificar novamente';

  @override
  String get stopTrackingFolder => 'Parar de monitorar a pasta';

  @override
  String get about => 'Sobre';

  @override
  String get privateByDesign => 'Privacidade desde o início';

  @override
  String get booksNotesAndProgressAreStored =>
      'Livros, notas e progresso ficam salvos apenas neste dispositivo. Sem conta nem rastreamento.';

  @override
  String get formats => 'Formatos';

  @override
  String get epub2AndEpub3 => 'EPUB 2 e EPUB 3';

  @override
  String get wordDocx => 'Word (.docx)';

  @override
  String get text => 'Texto';

  @override
  String get markdown => 'Markdown';

  @override
  String get nothingImported => 'Nada importado';

  @override
  String get thisFolderCanTBeRead =>
      'Não foi possível ler esta pasta. Permita o acesso a pastas em Configurações ou selecione livros avulsos.';

  @override
  String get recentlyAdded => 'Adicionados recentemente';

  @override
  String get titleAZ => 'Título (A–Z)';

  @override
  String get authorAZ => 'Autor (A–Z)';

  @override
  String get readingProgress => 'Progresso de leitura';

  @override
  String get allowAccessToYourBooks => 'Permita o acesso aos seus livros';

  @override
  String get notNow => 'Agora não';

  @override
  String get openSettings => 'Abrir configurações';

  @override
  String get importBooks2 => 'Importar livros';

  @override
  String get importing => 'Importando…';

  @override
  String get chooseFiles => 'Selecionar livros';

  @override
  String get scanAFolder => 'Verificar uma pasta';

  @override
  String get themingCustomization => 'Tema e personalização';

  @override
  String get screenMode => 'Modo de tela';

  @override
  String get typeAWordOrSentenceTo =>
      'Digite uma palavra ou frase para buscar no livro';

  @override
  String get loadingChapters => 'Carregando capítulos…';

  @override
  String get noNotesSavedInThisBook => 'Nenhuma nota salva neste livro.';

  @override
  String get tapPlayToStartListening =>
      'Toque em reproduzir para começar a ouvir.';

  @override
  String get paginated => 'Por páginas';

  @override
  String get scrolled => 'Com rolagem';

  @override
  String get brightness => 'Brilho';

  @override
  String get untitled => 'Sem título';

  @override
  String get noNotesYetSelectTextWhile =>
      'Ainda não há notas.\nSelecione um trecho durante a leitura para adicionar uma.';

  @override
  String get allFilesAccessExplanation =>
      'Por padrão, o Android oculta dos apps os arquivos EPUB nas pastas. Para encontrar os livros de uma pasta, o Fourpage precisa da permissão “Acesso a todos os arquivos”.\n\nAtive essa permissão para o Fourpage na próxima tela e volte aqui.';

  @override
  String get importErrorLegacyDoc =>
      'Arquivos antigos do Word (.doc) não são compatíveis. Salve o arquivo como .docx ou PDF.';

  @override
  String get importErrorUnknownType => 'Este tipo de arquivo não é compatível.';

  @override
  String get importErrorDamaged => 'O arquivo está corrompido.';

  @override
  String get importErrorNotWord => 'Não é um documento do Word.';

  @override
  String get importErrorLegacyPpt =>
      'Arquivos antigos do PowerPoint (.ppt) não são compatíveis. Salve o arquivo como .pptx ou PDF.';

  @override
  String get importErrorNotPresentation =>
      'Não é uma apresentação do PowerPoint.';

  @override
  String get importErrorEmpty => 'O arquivo está vazio.';

  @override
  String get importErrorPdfUnsupported =>
      'Este dispositivo ainda não oferece suporte a PDF.';

  @override
  String get reminderContinueTitle => 'Hora de ler';

  @override
  String reminderContinueBody(String title, int percent) {
    return 'Continue lendo $title. Você já leu $percent%';
  }

  @override
  String get breakReminderTitle => 'Hora de fazer uma pausa';

  @override
  String breakReminderBody(int minutes) {
    return 'Você está lendo há $minutes minutos. Descanse os olhos um pouco.';
  }

  @override
  String get keepReading => 'Continuar lendo';

  @override
  String get takeABreak => 'Fazer uma pausa';

  @override
  String get language => 'Idioma';

  @override
  String get moreLanguagesSoon => 'Mais idiomas em breve';

  @override
  String get remindersAndNotifications => 'Lembretes e notificações';

  @override
  String get breakReminder => 'Lembrete de pausa';

  @override
  String get breakReminderCaption =>
      'Sugerir uma pausa após este tempo de leitura contínua';

  @override
  String get off => 'Desativado';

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
  String get dailyReadingReminder => 'Lembrete diário de leitura';

  @override
  String get dailyReadingReminderCaption =>
      'Uma notificação para retomar o livro atual';

  @override
  String get notificationSound => 'Som de notificação';

  @override
  String get soundDefault => 'Padrão';

  @override
  String get soundSilent => 'Silencioso';

  @override
  String get soundCustom => 'Som personalizado';

  @override
  String get soundChoose => 'Escolher…';

  @override
  String get sendTestNotification => 'Enviar notificação de teste';

  @override
  String get testNotificationBody => 'Seus lembretes aparecerão assim.';

  @override
  String get notificationsBlocked =>
      'As notificações do Fourpage estão desativadas. Permita o envio nas configurações do sistema.';

  @override
  String get haptics => 'Resposta tátil';

  @override
  String get vibrationFeedback => 'Vibração ao tocar';

  @override
  String get vibrationStrength => 'Intensidade';

  @override
  String get strengthLight => 'Leve';

  @override
  String get strengthMedium => 'Média';

  @override
  String get strengthHeavy => 'Forte';

  @override
  String get resetLibrary => 'Redefinir biblioteca';

  @override
  String get resetLibraryTitle => 'Redefinir a biblioteca?';

  @override
  String get resetLibraryBody =>
      'Todos os livros, destaques, notas, marcadores, dados de progresso e estatísticas de leitura serão apagados deste dispositivo. Suas configurações serão mantidas. Não é possível desfazer esta ação.';

  @override
  String get resetLibraryConfirm => 'Redefinir';

  @override
  String get libraryResetDone => 'Biblioteca redefinida';

  @override
  String get readingStats => 'Estatísticas de leitura';

  @override
  String get rateFourpage => 'Avaliar o Fourpage';

  @override
  String get shareFourpage => 'Compartilhar o Fourpage';

  @override
  String get supportTheProject => 'Apoiar o projeto';

  @override
  String get supportTheProjectCaption =>
      'O Fourpage é grátis, funciona offline e não tem anúncios. Avaliar o app ou compartilhá-lo com um amigo ajuda a manter o projeto.';

  @override
  String get storeUnavailable => 'Não foi possível abrir a loja de apps.';

  @override
  String shareMessage(String url) {
    return 'Estou lendo com o Fourpage, um leitor de livros gratuito que funciona offline: $url';
  }

  @override
  String get statToday => 'Hoje';

  @override
  String get statThisWeek => 'Esta semana';

  @override
  String get statTotalReading => 'Tempo total de leitura';

  @override
  String get statStreak => 'Sequência';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      many: '$count dias',
      one: '$count dia',
    );
    return '$_temp0';
  }

  @override
  String get statSpeed => 'Velocidade de leitura';

  @override
  String wordsPerMinute(int wpm) {
    return '$wpm palavras/min';
  }

  @override
  String get statBooks => 'Livros';

  @override
  String booksStartedFinished(int started, int finished) {
    return '$started iniciados · $finished concluídos';
  }

  @override
  String get statScreenTimeToday => 'Tempo de tela hoje';

  @override
  String get statScreenTimeTotal => 'Tempo total de tela';

  @override
  String get suggestions => 'Sugestões';

  @override
  String get timePerBook => 'Tempo por livro';

  @override
  String get noReadingYet => 'Nenhuma leitura registrada ainda.';

  @override
  String get removedBook => 'Livro removido';

  @override
  String sessionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessões',
      many: '$count sessões',
      one: '$count sessão',
    );
    return '$_temp0';
  }

  @override
  String get insightStartReading =>
      'Abra um livro para começar a registrar sua leitura.';

  @override
  String insightContinueBook(String title, int percent) {
    return 'Retome $title. Você já leu $percent%.';
  }

  @override
  String insightTimeLeft(String title, String time) {
    return 'No seu ritmo de leitura, faltam cerca de $time para terminar $title.';
  }

  @override
  String insightStreak(int days) {
    return 'Você já leu por $days dias seguidos. Continue assim!';
  }

  @override
  String insightBelowAverage(int minutes) {
    return 'Você costuma ler cerca de $minutes min por dia. Ler um pouco hoje ajuda a manter o hábito.';
  }

  @override
  String insightFinishOne(int count) {
    return 'Você tem $count livros em andamento. Que tal terminar um?';
  }

  @override
  String get widgetEmpty => 'Abrir um livro no Fourpage';

  @override
  String get define => 'Definir';

  @override
  String get dictionaryOffline =>
      'Não foi possível acessar o dicionário. Verifique sua conexão com a internet e tente novamente.';

  @override
  String get noDefinitionFound =>
      'Nenhuma definição encontrada para esta palavra.';

  @override
  String get tryAgain => 'Tentar novamente';

  @override
  String get synonyms => 'Sinônimos';

  @override
  String pagesLeftInBook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltam $count páginas no livro',
      many: 'Faltam $count páginas no livro',
      one: 'Falta $count página no livro',
    );
    return '$_temp0';
  }

  @override
  String get contentPadding => 'Margens da página';

  @override
  String get contentPaddingCaption => 'Espaço à esquerda e à direita do texto';

  @override
  String get newShelf => 'Nova estante';

  @override
  String get shelfName => 'Nome da estante';

  @override
  String get create => 'Criar';

  @override
  String get rename => 'Renomear';

  @override
  String get renameShelf => 'Renomear estante';

  @override
  String get deleteShelf => 'Excluir estante';

  @override
  String get delete => 'Excluir';

  @override
  String get done => 'Pronto';

  @override
  String deleteShelfBody(String name) {
    return 'A estante “$name” será excluída. Os livros continuarão na biblioteca, sem estante.';
  }

  @override
  String get shelfNameTaken => 'Você já tem uma estante com esse nome';

  @override
  String get shelfOptions => 'Opções da estante';

  @override
  String addBooksToShelf(String name) {
    return 'Adicionar livros a $name';
  }

  @override
  String get noBooksToAdd => 'Todos os livros já estão nesta estante.';

  @override
  String get moveToShelf => 'Mover para estante';

  @override
  String get removeFromShelf => 'Retirar da estante';

  @override
  String get dropToRemoveFromShelf => 'Solte para retirar da estante';

  @override
  String get dropToCreateShelf => 'Solte para criar uma estante';

  @override
  String get emptyShelfHint =>
      'Estante vazia. Toque e segure um livro e arraste-o para cá.';

  @override
  String get shelvesDragHint =>
      'Toque e segure uma capa e arraste-a para outra estante para mover o livro.';

  @override
  String movedToShelf(String name) {
    return 'Movido para $name';
  }

  @override
  String removedFromShelf(String name) {
    return 'Retirado de $name';
  }

  @override
  String shelfCreated(String name) {
    return 'Estante “$name” criada';
  }

  @override
  String shelfBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livros',
      many: '$count livros',
      one: '$count livro',
    );
    return '$_temp0';
  }

  @override
  String get openBook => 'Abrir';

  @override
  String get noShelvesCreateOne =>
      'Ainda não há estantes. Toque em Nova estante para criar a primeira.';

  @override
  String get manageShelvesCaption =>
      'Crie, renomeie, reordene e exclua estantes aqui. Para mover livros entre estantes, acesse Biblioteca › Estantes.';

  @override
  String get appGuide => 'Guia do app';

  @override
  String get appGuideIntro => 'Tudo o que você pode fazer no app e como fazer.';

  @override
  String get guideAddingBooks => 'Como adicionar livros';

  @override
  String get guideImportFiles =>
      'Toque em + no alto de Início ou Biblioteca e depois em Selecionar livros. Arquivos EPUB e PDF abrem no formato original. Arquivos TXT, Markdown, HTML e DOCX são convertidos em livros.';

  @override
  String get guideScanFolder =>
      'Toque em + e depois em Verificar uma pasta para importar todos os livros dela. Em Configurações › Biblioteca, veja as pastas verificadas, verifique-as de novo ou pare de monitorá-las.';

  @override
  String get guideFolderAccess =>
      'No Android, ative Acesso a pastas em Configurações para poder verificá-las.';

  @override
  String get guideHomeTitle => 'Início e busca';

  @override
  String get guideRecent =>
      'Em Continuar, você encontra os últimos livros que abriu. Toque em um deles para retomar a leitura de onde parou.';

  @override
  String get guideSearchBooks =>
      'Toque na barra de busca para encontrar um livro pelo título ou autor.';

  @override
  String get guideLibraryTitle => 'Biblioteca';

  @override
  String get guideLibraryTabs =>
      'Todos os livros mostra a lista completa, Estantes agrupa os livros e Pastas mostra de onde vieram.';

  @override
  String get guideSort =>
      'Toque na aba selecionada para mudar a ordem (adicionados recentemente, título, autor ou progresso). Defina a ordem padrão em Configurações.';

  @override
  String get guideFolders =>
      'Toque em uma pasta para ver apenas os livros dela em Todos os livros. Toque em Limpar para ver tudo de novo.';

  @override
  String get guideShelvesTitle => 'Estantes';

  @override
  String get guideNewShelf =>
      'Para criar uma estante, acesse Biblioteca › Estantes › Nova estante ou Configurações › Estantes.';

  @override
  String get guideDragBook =>
      'Toque e segure a capa e arraste-a para outra estante para mover o livro. Solte em “Solte para retirar da estante” para retirá-lo ou em “Solte para criar uma estante” para criar uma com esse livro.';

  @override
  String get guideShelfMenu =>
      'Toque em ⋮ na estante para adicionar livros, renomeá-la ou excluí-la. Excluir a estante mantém os livros.';

  @override
  String get guideShelfOpen =>
      'Toque no nome da estante para ver todos os livros dela. Toque e segure um livro para movê-lo ou retirá-lo da estante.';

  @override
  String get guideLongPressList =>
      'Em Todos os livros, toque e segure um livro para colocá-lo em uma estante.';

  @override
  String get guideReorderShelves =>
      'Em Configurações › Estantes, arraste a alça de cada estante para mudar a ordem.';

  @override
  String get guideReaderTitle => 'Leitura';

  @override
  String get guideTapControls =>
      'Toque na página para mostrar ou ocultar as barras superior e inferior.';

  @override
  String get guideTurnPages =>
      'Deslize para a esquerda ou direita para virar a página. No teclado, use as setas, a barra de espaço ou Page Up e Page Down.';

  @override
  String get guideScrolledMode =>
      'No modo com rolagem, role para cima e para baixo. No início ou no fim do capítulo, arraste para o lado até preencher o círculo para ir ao capítulo anterior ou seguinte.';

  @override
  String get guideZoomStrip =>
      'Quando as barras aparecem, as páginas ficam em uma faixa de miniaturas. Deslize a faixa para explorar e toque em uma página para abri-la.';

  @override
  String get guideScrubber =>
      'Toque na barra inferior ou arraste o indicador para navegar pelo livro. Toque no restante do painel inferior para ver os capítulos e as notas.';

  @override
  String get guideCustomize =>
      'Toque em Aa na barra superior para mudar o tema, a fonte, o tamanho do texto, o espaçamento entre linhas, o alinhamento e o modo de leitura deste livro.';

  @override
  String get guideBookmark =>
      'Toque no ícone de marcador para marcar a página (tecla B).';

  @override
  String get guideSearchInBook =>
      'Use o ícone de busca na barra superior para buscar no livro.';

  @override
  String get guideSelectionTitle => 'Destaques e notas';

  @override
  String get guideSelectText =>
      'Toque e segure uma palavra para selecioná-la e arraste as alças para ampliar a seleção.';

  @override
  String get guideSelectionMenu =>
      'No menu, escolha uma cor para destacar o trecho ou toque em Adicionar nota, Copiar, Buscar, Compartilhar ou Definir (dicionário).';

  @override
  String get guideTapHighlight =>
      'Toque em um destaque para mudar a cor ou removê-lo.';

  @override
  String get guideSavedTab =>
      'A aba Salvos reúne marcadores, citações (trechos destacados) e notas de todos os livros. Toque em um item para abrir o livro nesse ponto.';

  @override
  String get guidePdfTitle => 'PDF';

  @override
  String get guidePdf =>
      'Use dois dedos para ajustar o zoom, arraste para navegar e toque duas vezes para ampliar ou reduzir. Use Ir para a página para ir direto a outra página.';

  @override
  String get guideSettingsTitle => 'Configurações';

  @override
  String get guideAppearance =>
      'Aparência: tema do app (sistema, claro ou escuro) e idioma.';

  @override
  String get guideReadingDefaults =>
      'Leitura: tema, tamanho do texto, espaçamento, alinhamento, modo e margens dos livros que você ainda não personalizou. Aplicar a todos os livros substitui as configurações de cada livro.';

  @override
  String get guideDynamicBackground =>
      'Com Fundo dinâmico do livro, as páginas seguem o tema do app: sépia no modo claro e escuras no modo escuro.';

  @override
  String get guideReminders =>
      'Lembretes: pausas durante a leitura, lembrete diário de leitura e som da notificação.';

  @override
  String get guideHaptics =>
      'Resposta tátil: ative ou desative a vibração, ajuste a intensidade e escolha se o dispositivo deve vibrar ao deslizar para mudar de capítulo.';

  @override
  String get guideLibrarySettings =>
      'Biblioteca e armazenamento: número de livros, ordem padrão, acesso a pastas, pastas verificadas, estatísticas de leitura e Redefinir biblioteca (apaga todos os livros).';

  @override
  String get checkForUpdates => 'Verificar atualizações';

  @override
  String get updateAvailableTitle => 'Atualização disponível';

  @override
  String updateAvailableBody(String version) {
    return 'A versão $version está pronta para instalar.';
  }

  @override
  String get updateNow => 'Atualizar';

  @override
  String get later => 'Mais tarde';

  @override
  String get skipThisVersion => 'Pular esta versão';

  @override
  String downloadingUpdate(int percent) {
    return 'Baixando… $percent%';
  }

  @override
  String get installUpdate => 'Instalar';

  @override
  String get allowInstallsHint =>
      'Permita que o Fourpage instale apps e toque em Instalar novamente.';

  @override
  String get upToDate => 'Você já tem a versão mais recente';

  @override
  String get updateCheckFailed =>
      'Não foi possível verificar se há atualizações. Verifique sua conexão.';

  @override
  String get updateDownloadFailed => 'Falha no download. Tente novamente.';

  @override
  String get whatsNew => 'Novidades';

  @override
  String versionLabel(String version) {
    return 'Versão $version';
  }

  @override
  String get buildGithub =>
      'Versão do GitHub · atualizações pelo GitHub Releases';

  @override
  String get buildPlaystore =>
      'Versão da Play Store · atualizações pelo Google Play';

  @override
  String get supportOnKofi => 'Apoiar no Ko-fi';

  @override
  String get supportOnKofiCaption =>
      'O Fourpage é grátis, funciona offline e não tem anúncios. Um café ajuda a manter o projeto.';

  @override
  String get starOnGithub => 'Dar uma estrela no GitHub';

  @override
  String get starOnGithubCaption =>
      'As estrelas ajudam outros leitores a encontrar o app. Traduções e correções também são bem-vindas no GitHub.';

  @override
  String get linkUnavailable => 'Não foi possível abrir o link';

  @override
  String get guideUpdatesTitle => 'Atualizações e apoio';

  @override
  String get guideUpdates =>
      'O app procura uma nova versão uma vez por dia. Para verificar agora, acesse Configurações › Sobre › Verificar atualizações.';

  @override
  String get guideSupport =>
      'Em Configurações › Sobre, você pode apoiar o app no Ko-fi, dar uma estrela no GitHub, avaliar ou compartilhar o app.';

  @override
  String get continueReading => 'Continuar lendo';

  @override
  String get noBookSelected => 'Selecione um livro para ver os detalhes';

  @override
  String get contents => 'Sumário';

  @override
  String get readingSettings => 'Configurações de leitura';

  @override
  String get showContents => 'Mostrar sumário';

  @override
  String get hideContents => 'Ocultar sumário';

  @override
  String get showSettingsPane => 'Mostrar configurações';

  @override
  String get hideSettingsPane => 'Ocultar configurações';

  @override
  String get notOnAShelf => 'Sem estante';

  @override
  String get aboutThisBook => 'Sobre este livro';

  @override
  String get shareBookFile => 'Compartilhar arquivo do livro';

  @override
  String get couldNotShareBook => 'Não foi possível compartilhar o livro';

  @override
  String get removeFromLibrary => 'Remover da biblioteca';

  @override
  String removeFromLibraryBody(String title) {
    return '“$title” será removido com o progresso de leitura, os destaques e os marcadores.';
  }

  @override
  String get removeFromLibraryKeepsFile =>
      'O arquivo original será mantido no dispositivo.';

  @override
  String get deleteOriginalFile => 'Excluir também o arquivo original';

  @override
  String deleteOriginalFileHint(String path) {
    return 'O arquivo $path será excluído do dispositivo. Não é possível desfazer esta ação.';
  }

  @override
  String get remove => 'Remover';

  @override
  String removedFromLibrary(String title) {
    return '“$title” removido';
  }

  @override
  String removedAndDeletedFile(String title) {
    return '“$title” removido e arquivo original excluído';
  }

  @override
  String removedButFileKept(String title) {
    return '“$title” removido, mas não foi possível excluir o arquivo original';
  }

  @override
  String get removeFromContinue => 'Remover de Continuar';

  @override
  String get removedFromContinue => 'Removido de Continuar';

  @override
  String get bookInfoPublisher => 'Editora';

  @override
  String get bookInfoPublished => 'Publicação';

  @override
  String get bookInfoLanguage => 'Idioma';

  @override
  String get bookInfoFormat => 'Formato';

  @override
  String get bookInfoFileSize => 'Tamanho do arquivo';

  @override
  String get bookInfoShelf => 'Estante';

  @override
  String get bookInfoSubjects => 'Assuntos';

  @override
  String get bookInfoDescription => 'Descrição';

  @override
  String seekToPercent(int percent) {
    return 'Solte para ir para $percent%';
  }

  @override
  String get highlightAdded => 'Trecho destacado';

  @override
  String get noteAdded => 'Nota adicionada';

  @override
  String get noteRemoved => 'Nota removida';

  @override
  String get bookmarkAdded => 'Página marcada';

  @override
  String get bookmarkRemoved => 'Marcador removido';

  @override
  String get removeNote => 'Remover nota';

  @override
  String get pageBookmarked => 'Esta página está marcada';

  @override
  String get bookmarksSection => 'Marcadores';

  @override
  String get highlightsSection => 'Destaques e notas';

  @override
  String alreadyInLibrary(String title) {
    return '“$title” já está na sua biblioteca';
  }

  @override
  String alreadyInLibraryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livros já estão na sua biblioteca',
      many: '$count livros já estão na sua biblioteca',
      one: '$count livro já está na sua biblioteca',
    );
    return '$_temp0';
  }

  @override
  String get noNewBooksInFolder => 'Nenhum livro novo nesta pasta';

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
    return 'Pronto ($count)';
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
  String get untitledBookFileName => 'livro';

  @override
  String updateNotificationBody(String version) {
    return 'A versão $version está pronta. Toque para atualizar.';
  }

  @override
  String get updateNotificationChannel => 'Atualizações do app';

  @override
  String get tapCardToChangeStyles => 'Toque no cartão para mudar o estilo';

  @override
  String get editQuoteCard => 'Editar cartão';

  @override
  String get quoteText => 'Citação';

  @override
  String get showBookTitle => 'Mostrar título do livro';

  @override
  String get showAuthor => 'Mostrar autor';

  @override
  String get alignText => 'Alinhar texto';

  @override
  String get quoteImageSaved => 'Imagem salva';

  @override
  String get quoteImageFailed => 'Não foi possível criar a imagem';

  @override
  String get systemDefault => 'Padrão do sistema';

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
