// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Snarf';

  @override
  String get download => 'Descargar';

  @override
  String get library => 'Biblioteca';

  @override
  String get settings => 'Ajustes';

  @override
  String get queueActions => 'Acciones de la cola';

  @override
  String get pauseAll => 'Pausar todo';

  @override
  String get resumeAll => 'Reanudar todo';

  @override
  String get clearCompleted => 'Borrar completadas';

  @override
  String get pageNotFound => 'Página no encontrada';

  @override
  String unmatchedPath(String path) {
    return 'Ninguna página coincide con $path.';
  }

  @override
  String get backToDownloads => 'Volver a descargas';

  @override
  String get downloadStarted => 'Descarga iniciada.';

  @override
  String downloadsQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count descargas en cola',
      one: '1 descarga en cola',
    );
    return '$_temp0';
  }

  @override
  String get downloadAVideo => 'Descargar un vídeo';

  @override
  String get pasteDirectLinkAndroid =>
      'Pega una URL de sitio web o un enlace directo .mp4, .webm o .m4a.';

  @override
  String get pasteSiteLinkDesktop =>
      'Pega un enlace de YouTube u otro sitio compatible.';

  @override
  String get video => 'Vídeo';

  @override
  String get playlist => 'Lista de reproducción';

  @override
  String get videoUrl => 'URL del vídeo';

  @override
  String get playlistUrl => 'URL de la lista';

  @override
  String get urlHint => 'https://…';

  @override
  String get pasteFromClipboard => 'Pegar desde el portapapeles';

  @override
  String get inspect => 'Inspeccionar';

  @override
  String get checking => 'Comprobando…';

  @override
  String get activity => 'Actividad';

  @override
  String get noActiveDownloads => 'No hay descargas activas';

  @override
  String get quality => 'Calidad';

  @override
  String qualityValue(String label, String extension) {
    return '$label · $extension';
  }

  @override
  String get change => 'Cambiar';

  @override
  String videosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vídeos',
      one: '1 vídeo',
    );
    return '$_temp0';
  }

  @override
  String get qualityForAllVideos => 'Calidad para todos los vídeos';

  @override
  String selectVideos(int count) {
    return 'Seleccionar vídeos ($count)';
  }

  @override
  String get unknownChannel => 'Canal desconocido';

  @override
  String get dismiss => 'Descartar';

  @override
  String get formatBest => 'Mejor';

  @override
  String get formatAudio => 'Audio';

  @override
  String get formatBestQuality => 'Mejor calidad';

  @override
  String get formatAudioOnly => 'Solo audio';

  @override
  String formatPlusAudio(String label, String audio) {
    return '$label + $audio';
  }

  @override
  String get resumeDownload => 'Reanudar descarga';

  @override
  String get pauseDownload => 'Pausar descarga';

  @override
  String get retryDownload => 'Reintentar descarga';

  @override
  String get cancelDownload => 'Cancelar descarga';

  @override
  String get moreActions => 'Más acciones';

  @override
  String get moveUp => 'Subir';

  @override
  String get moveDown => 'Bajar';

  @override
  String get reorderDownload => 'Arrastra para reordenar la descarga';

  @override
  String secondsLeft(int seconds) {
    return 'Quedan $seconds s';
  }

  @override
  String queuedRetry(int attempt, String error) {
    return 'Reintento $attempt · $error';
  }

  @override
  String get queued => 'En cola';

  @override
  String pausedStatus(int percent) {
    return 'En pausa · $percent %';
  }

  @override
  String get failed => 'Fallida';

  @override
  String get canceled => 'Cancelada';

  @override
  String get completed => 'Completada';

  @override
  String speedKB(int value) {
    return '$value KB/s';
  }

  @override
  String speedMB(String value) {
    return '$value MB/s';
  }

  @override
  String shortDuration(int minutes, String seconds) {
    return '$minutes min $seconds s';
  }

  @override
  String bytesKB(int value) {
    return '$value KB';
  }

  @override
  String bytesMB(String value) {
    return '$value MB';
  }

  @override
  String fpsUnit(int count) {
    return '$count fps';
  }

  @override
  String bitrateUnit(int count) {
    return '$count kbps';
  }

  @override
  String get chooseQuality => 'Elegir calidad';

  @override
  String get recommended => 'Recomendados';

  @override
  String get allFormats => 'Todos los formatos';

  @override
  String get mergeWithAudio => 'Combinar con audio';

  @override
  String get cancel => 'Cancelar';

  @override
  String get useFormat => 'Usar formato';

  @override
  String get downloadPlaylist => 'Descargar lista';

  @override
  String get selectAll => 'Seleccionar todo';

  @override
  String get deselectAll => 'Deseleccionar todo';

  @override
  String addToQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Añadir $count a la cola',
      one: 'Añadir 1 a la cola',
    );
    return '$_temp0';
  }

  @override
  String get sortDownloads => 'Ordenar descargas';

  @override
  String get sortBy => 'Ordenar por';

  @override
  String get sortDate => 'Fecha';

  @override
  String get sortName => 'Nombre';

  @override
  String get sortSize => 'Tamaño';

  @override
  String get sortAscending => 'Ascendente';

  @override
  String get sortDescending => 'Descendente';

  @override
  String get newestFirst => 'Más recientes primero';

  @override
  String get oldestFirst => 'Más antiguos primero';

  @override
  String get name => 'Nombre';

  @override
  String get largestFirst => 'Más grandes primero';

  @override
  String get searchDownloads => 'Buscar descargas';

  @override
  String get nothingDownloadedYet => 'Aún no hay descargas';

  @override
  String get noMatchingDownloads => 'No hay descargas coincidentes';

  @override
  String get finishedDownloadsAppearHere =>
      'Las descargas terminadas aparecerán aquí.';

  @override
  String get tryDifferentSearch => 'Prueba con otro término de búsqueda.';

  @override
  String get selectDownloadForDetails =>
      'Selecciona una descarga para ver sus detalles.';

  @override
  String get downloadNotFound => 'Esta descarga ya no existe.';

  @override
  String get deleteDownloadTitle => '¿Eliminar descarga?';

  @override
  String deleteDownloadBody(String title) {
    return '“$title” se eliminará de tu dispositivo. Esta acción no se puede deshacer.';
  }

  @override
  String get delete => 'Eliminar';

  @override
  String get downloadDeleted => 'Descarga eliminada.';

  @override
  String get undo => 'Deshacer';

  @override
  String get renameDownload => 'Renombrar descarga';

  @override
  String get save => 'Guardar';

  @override
  String get couldNotRename => 'No se pudo renombrar el archivo en el disco.';

  @override
  String get open => 'Abrir';

  @override
  String get share => 'Compartir';

  @override
  String get rename => 'Renombrar';

  @override
  String partOf(int index, String playlist) {
    return 'Parte $index de $playlist';
  }

  @override
  String get engine => 'Motor';

  @override
  String get androidEngineNote =>
      'Android incluye yt-dlp, ffmpeg y aria2c como bibliotecas nativas, por lo que los enlaces de sitios web y la mezcla de audio también funcionan aquí.';

  @override
  String get ytDlpPath => 'Ruta de yt-dlp';

  @override
  String get ffmpegPath => 'Ruta de ffmpeg';

  @override
  String get aria2cPath => 'Ruta de aria2c';

  @override
  String get useAria2c => 'Usar el descargador aria2c';

  @override
  String get useAria2cSubtitle =>
      'Descargas multiconexión para URLs directas; los formatos fragmentados siguen usando el descargador nativo.';

  @override
  String toolAvailable(String tool, String path) {
    return '$tool: $path';
  }

  @override
  String toolMissing(String tool) {
    return 'No se encontró $tool.';
  }

  @override
  String get componentUpdates => 'Actualizaciones de componentes';

  @override
  String get componentUpdatesSubtitle =>
      'Versiones de todos los componentes de descarga incluidos.';

  @override
  String get manageUpdates => 'Gestionar actualizaciones';

  @override
  String get updateComponent => 'Buscar actualizaciones';

  @override
  String get recheckComponent => 'Volver a comprobar';

  @override
  String get bundledWithApp => 'Incluido en la app: actualiza reinstalando';

  @override
  String get bundledWithRelease =>
      'Incluido en la versión: reinstala para reemplazarlo';

  @override
  String componentVersion(String version) {
    return 'Versión $version';
  }

  @override
  String get autoDetect => 'Detectar automáticamente';

  @override
  String get check => 'Comprobar';

  @override
  String get updateYtDlp => 'Actualizar yt-dlp';

  @override
  String get ytDlpNotFound => 'No se encontró yt-dlp.';

  @override
  String get ytDlpNotFoundSettings =>
      'No se encontró yt-dlp. Indica su ruta en Ajustes o ejecuta tool/setup_binaries.sh.';

  @override
  String get ytDlpUpToDate => 'yt-dlp está actualizado.';

  @override
  String updateFailed(String error) {
    return 'Error al actualizar: $error';
  }

  @override
  String get downloadsSettings => 'Descargas';

  @override
  String get outputFolder => 'Carpeta de salida';

  @override
  String get filenameTemplate => 'Plantilla de nombre de archivo';

  @override
  String get filenameTemplateHint => '%(title)s.%(ext)s';

  @override
  String get queueSettings => 'Cola';

  @override
  String get concurrentDownloads => 'Descargas simultáneas';

  @override
  String get retriesOff => 'Desactivado';

  @override
  String get automaticRetries => 'Reintentos automáticos';

  @override
  String get retryOnFailure => 'Reintentar si falla';

  @override
  String get completionNotifications => 'Notificaciones de finalización';

  @override
  String get appearance => 'Apariencia';

  @override
  String get theme => 'Tema';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Oscuro';

  @override
  String get dynamicColor => 'Color dinámico';

  @override
  String get dynamicColorSubtitle => 'Usar los colores de tu fondo de pantalla';

  @override
  String get language => 'Idioma';

  @override
  String get extraArgs => 'Argumentos extra';

  @override
  String get extraArgsHint => 'ej. --rate-limit 1M';

  @override
  String get extraArgsInvalid =>
      'Los argumentos extra deben estar vacíos o empezar con --';

  @override
  String get quickDownloadMode => 'Modo descarga rápida';

  @override
  String get quickDownloadModeSubtitle =>
      'Iniciar descargas inmediatamente sin inspeccionar';

  @override
  String get incognitoMode => 'Modo incógnito';

  @override
  String get incognitoModeSubtitle =>
      'No guardar historial de descargas ni registros';

  @override
  String get navOrder => 'Orden de navegación';

  @override
  String get navOrderSubtitle =>
      'Arrastra para reordenar, desactiva para ocultar destinos';

  @override
  String get libraryLayout => 'Diseño de la biblioteca';

  @override
  String get libraryLayoutList => 'Lista';

  @override
  String get libraryLayoutGrid => 'Cuadrícula';

  @override
  String get libraryLayoutCompact => 'Compacto';

  @override
  String get coreTab => 'Núcleo';

  @override
  String get packagesTab => 'Paquetes';

  @override
  String get notAvailableOnAndroid => 'No disponible en Android';

  @override
  String get notInstalled => 'No instalado';

  @override
  String get includePrerelease => 'Incluir paquetes preliminares';

  @override
  String get appCache => 'Caché de la app';

  @override
  String get leftoverParts => 'Archivos .part sobrantes';

  @override
  String get noFilesToClean => 'No hay archivos para limpiar';

  @override
  String get clear => 'Limpiar';

  @override
  String get backupRestore => 'Copia de seguridad y restauración';

  @override
  String get createBackup => 'Crear copia de seguridad';

  @override
  String get restoreBackup => 'Restaurar copia de seguridad';

  @override
  String get autoBackup => 'Copias de seguridad automáticas';

  @override
  String get autoBackupSubtitle => 'Crear una copia de seguridad semanalmente';

  @override
  String backupCreated(Object path) {
    return 'Copia creada: $path';
  }

  @override
  String get restoreBackupBody =>
      'Esto sobrescribirá tu configuración actual. ¿Continuar?';

  @override
  String get noBackups => 'No hay copias de seguridad';

  @override
  String get packageUpdateExternal =>
      'Los paquetes deben actualizarse con el gestor de paquetes del sistema.';

  @override
  String get restoreSuccess => 'Copia restaurada correctamente';

  @override
  String restoreFailed(Object error) {
    return 'Error al restaurar la copia: $error';
  }

  @override
  String get filesManager => 'Gestor de archivos';

  @override
  String get clearAllCaches => 'Borrar todas las cachés';

  @override
  String cacheSize(Object size) {
    return '$size';
  }

  @override
  String get poTokenProvider => 'Usar proveedor PO token integrado';

  @override
  String get poTokenProviderSubtitle =>
      'Alojar un servidor PO token local para YouTube';

  @override
  String poTokenActive(Object port) {
    return 'Servidor activo en el puerto $port';
  }

  @override
  String get poTokenRequiresDeno => 'Instalar el paquete Deno para habilitar';

  @override
  String get filterAll => 'Todo';

  @override
  String get filterVideo => 'Vídeo';

  @override
  String get filterAudio => 'Audio';

  @override
  String get commandTemplates => 'Plantillas de comandos';

  @override
  String get commandTemplatesSubtitle =>
      'Guardar y reutilizar plantillas de argumentos de yt-dlp';

  @override
  String get recommendationsTitle => 'Inicio rápido';

  @override
  String get recommendationQuickHint =>
      'Activa la descarga rápida en Ajustes para descargas con un toque';

  @override
  String get recommendationPlaylistHint =>
      'Cambia a Lista de reproducción arriba para descargar varios vídeos';

  @override
  String get noActiveDownloadsHint =>
      'Pega una URL arriba para iniciar tu primera descarga';

  @override
  String get scheduleInPast => 'La hora programada debe ser futura.';

  @override
  String get noTemplates => 'No hay plantillas guardadas';

  @override
  String get editTemplate => 'Editar plantilla';

  @override
  String get deleteTemplate => 'Eliminar plantilla';

  @override
  String get newTemplate => 'Nueva plantilla';

  @override
  String get templateLabel => 'Etiqueta de la plantilla';

  @override
  String get templateArgs => 'Argumentos de yt-dlp';

  @override
  String get templateArgsHint => 'ej. --sponsorblock-mark all --write-subs';

  @override
  String get scheduleDownload => 'Programar descarga';

  @override
  String get scheduleDownloadSubtitle => 'Elegir fecha y hora';

  @override
  String scheduledFor(Object date, Object time) {
    return 'Programado para $date a las $time';
  }

  @override
  String get scheduledStatus => 'Programado';

  @override
  String get duplicateDownloadTitle => 'La descarga ya existe';

  @override
  String duplicateDownloadBody(Object location) {
    return 'Esta URL ya está en tu $location.';
  }

  @override
  String get duplicateDownloadQueue => 'cola';

  @override
  String get duplicateDownloadLibrary => 'biblioteca';

  @override
  String get resumeExisting => 'Reanudar existente';

  @override
  String get downloadAnyway => 'Descargar de todos modos';

  @override
  String get searchHistory => 'Historial de búsqueda';

  @override
  String get clearHistory => 'Borrar historial';

  @override
  String failedFetches(Object count) {
    return 'Fallaron al obtener ($count)';
  }

  @override
  String get retryAll => 'Reintentar todo';

  @override
  String get downloadFetched => 'Obtenido para descargar';

  @override
  String get shareCardAudio => 'Audio';

  @override
  String get shareCardVideo => 'Vídeo';

  @override
  String get quickDownload => 'Descarga rápida';

  @override
  String get quickDownloadTooltip => 'Descarga rápida con la mejor calidad';

  @override
  String get searchHistoryHint => 'Selecciona una URL usada anteriormente';

  @override
  String get customize => 'Personalizar';

  @override
  String get clipboardQuickButton => 'Procesar enlace del portapapeles';

  @override
  String get swipeRetry => 'Desliza a la izquierda para reintentar';

  @override
  String get swipeDelete => 'Desliza a la derecha para eliminar';

  @override
  String get enterVideoUrl => 'Introduce la URL de un vídeo.';

  @override
  String get urlHasLineBreaks => 'La URL no debe contener saltos de línea.';

  @override
  String get urlStartsWithDash => 'Las URL no pueden empezar por «-».';

  @override
  String get urlMustBeHttp => 'Usa una URL http:// o https://.';

  @override
  String get urlMissingHost => 'Falta el host en la URL.';

  @override
  String get invalidJsonResponse => 'yt-dlp no devolvió un objeto JSON.';

  @override
  String get untitledVideo => 'Vídeo sin título';

  @override
  String get untitledItem => 'Elemento sin título';

  @override
  String get untitledPlaylist => 'Lista sin título';

  @override
  String get interruptedDownload => 'La descarga se interrumpió.';

  @override
  String retryStatus(int attempt, int max, String message) {
    return 'Reintento $attempt/$max: $message';
  }

  @override
  String get downloadCompleteNotification => 'Descarga completada';

  @override
  String get downloadFailedNotification => 'Descarga fallida';

  @override
  String get androidUnsupportedLink =>
      'Este enlace necesita yt-dlp, que no puede ejecutarse en Android. Usa una URL directa .mp4/.webm/.m4a o descárgalo en escritorio.';

  @override
  String dateLabel(int day, String month, int year) {
    return '$day $month $year';
  }

  @override
  String get monthJanuary => 'ene';

  @override
  String get monthFebruary => 'feb';

  @override
  String get monthMarch => 'mar';

  @override
  String get monthApril => 'abr';

  @override
  String get monthMay => 'may';

  @override
  String get monthJune => 'jun';

  @override
  String get monthJuly => 'jul';

  @override
  String get monthAugust => 'ago';

  @override
  String get monthSeptember => 'sep';

  @override
  String get monthOctober => 'oct';

  @override
  String get monthNovember => 'nov';

  @override
  String get monthDecember => 'dic';

  @override
  String savedTo(String fileName) {
    return 'Guardado en $fileName';
  }

  @override
  String get typeAudio => 'Audio';

  @override
  String get typeVideo => 'Vídeo';

  @override
  String get typeCommand => 'Comando';

  @override
  String get downloadTitleField => 'Título';

  @override
  String get downloadAuthorField => 'Autor';

  @override
  String get downloadContainer => 'Contenedor';

  @override
  String get templatesSection => 'Plantillas de comando';

  @override
  String get embedMetadataOption => 'Incrustar metadatos';

  @override
  String get embedSubsOption => 'Incrustar subtítulos';

  @override
  String get writeSubsOption => 'Guardar subtítulos';

  @override
  String get addChaptersOption => 'Añadir capítulos';

  @override
  String get embedThumbnailOption => 'Incrustar miniatura';

  @override
  String get sponsorBlockOption => 'SponsorBlock';

  @override
  String get networkOptions => 'Opciones de red';

  @override
  String get cookieProfile => 'Ruta del archivo de cookies';

  @override
  String get proxyUrl => 'URL del proxy';

  @override
  String get limitRate => 'Limitar velocidad (p. ej. 1M)';

  @override
  String get saveForLater => 'Guardar para después';

  @override
  String get selectAllResults => 'Seleccionar todo';

  @override
  String get invertSelection => 'Invertir selección';

  @override
  String get clearResults => 'Borrar resultados';

  @override
  String resultsCount(int count) {
    return '$count resultados';
  }

  @override
  String downloadSelected(int count) {
    return 'Descargar $count';
  }

  @override
  String failedSearches(String items) {
    return 'Error al obtener: $items';
  }

  @override
  String get allOptions => 'Todas las opciones';

  @override
  String get alsoAudioSetting => 'Descargar también como audio';

  @override
  String get archivePath => 'Archivo de historial de descargas';

  @override
  String get audioBitrateSetting => 'Bitrate de audio (kbps)';

  @override
  String get audioFormatSetting => 'Formato de audio';

  @override
  String get autoUpdate => 'Actualizar yt-dlp al iniciar';

  @override
  String get bufferSize => 'Tamaño del búfer';

  @override
  String get channelMaster => 'Master';

  @override
  String get channelNightly => 'Nightly';

  @override
  String get channelStable => 'Estable';

  @override
  String get checkClipboardSetting =>
      'Comprobar portapapeles en busca de enlaces';

  @override
  String get checkNow => 'Comprobar ahora';

  @override
  String get cleanupCadence => 'Limpiar descargas incompletas';

  @override
  String get concurrentFragmentsSetting => 'Fragmentos simultáneos';

  @override
  String get cookieName => 'Nombre';

  @override
  String get cookieSaved => 'Cookies guardadas';

  @override
  String get cookiesSubtitle =>
      'Importa cookies para contenido privado o con restricción de edad';

  @override
  String get cookiesTextHint => 'Pega el contenido de cookies.txt de Netscape';

  @override
  String get cookiesTitle => 'Cookies';

  @override
  String get customHeaders =>
      'Cabeceras personalizadas (Nombre: valor, una por línea)';

  @override
  String get delayMax => 'Retardo máximo entre descargas (segundos)';

  @override
  String get delayMin => 'Retardo mínimo entre descargas (segundos)';

  @override
  String get deleteCookie => 'Eliminar';

  @override
  String get downloadCardSections => 'Secciones de la tarjeta de descarga';

  @override
  String get downloadCardSectionsHint =>
      'Elige qué secciones aparecen en la tarjeta';

  @override
  String get downloadSettings => 'Descargas';

  @override
  String get duplicateArchive => 'Archivo de descargas';

  @override
  String get duplicateFullConfig => 'Configuración completa';

  @override
  String get duplicateModeSetting => 'Evitar descargas duplicadas';

  @override
  String get duplicateOff => 'Desactivado';

  @override
  String get duplicateUrlType => 'URL y tipo';

  @override
  String get exportCookies => 'Copiar cookies';

  @override
  String get forceIpv4Setting => 'Forzar IPv4';

  @override
  String get formatFilter => 'Filtro de formatos';

  @override
  String get formatFilterSmallest => 'Más pequeño por resolución';

  @override
  String get formatFilterSuggested => 'Sugeridos';

  @override
  String get formatOrder => 'Orden de formatos';

  @override
  String get formatSettings => 'Formato';

  @override
  String get geoBypassSetting => 'Evitar restricción geográfica';

  @override
  String get hideThumbnails => 'Ocultar miniaturas';

  @override
  String get importCookiesClipboard => 'Importar cookies del portapapeles';

  @override
  String get logDownloadsSetting => 'Registrar todas las descargas';

  @override
  String get logsCleared => 'Registros borrados';

  @override
  String get logsTitle => 'Registros de descargas';

  @override
  String get logWrap => 'Ajustar texto';

  @override
  String get matchFiltersSetting => 'Filtro de coincidencia (yt-dlp)';

  @override
  String get maxDownloadsSetting => 'Descargas máximas';

  @override
  String get maxSleepIntervalSetting => 'Intervalo máximo de espera (segundos)';

  @override
  String get meteredGuard => 'Esperar a Wi-Fi en redes limitadas';

  @override
  String get mtimeSetting => 'Usar Last-Modified como fecha del archivo';

  @override
  String get networkSettings => 'Red';

  @override
  String get newCookie => 'Nueva cookie';

  @override
  String get newSource => 'Nueva fuente';

  @override
  String get noCookies => 'No hay cookies importadas';

  @override
  String get noLogs => 'Aún no hay registros';

  @override
  String get noSources => 'No hay fuentes observadas';

  @override
  String get pauseSource => 'Pausar';

  @override
  String get playlistItemsSetting => 'Elementos de la lista (p. ej. 1-5)';

  @override
  String get preferredSearchEngine => 'Buscador preferido';

  @override
  String get preferredType => 'Tipo de descarga preferido';

  @override
  String get processingSettings => 'Procesamiento';

  @override
  String get rememberType => 'Recordar el último tipo de descarga';

  @override
  String get remuxOnlySetting => 'Remux en lugar de recodificar';

  @override
  String get rescanSource => 'Volver a escanear';

  @override
  String get resetSection => 'Restablecer';

  @override
  String get resumeSource => 'Reanudar';

  @override
  String get scheduleWindowSetting =>
      'Descargar solo en un intervalo de tiempo';

  @override
  String get searchCount => 'Resultados por búsqueda';

  @override
  String get setPermissions => 'establecer permisos';

  @override
  String get showDownloadCardSetting => 'Mostrar tarjeta de descarga';

  @override
  String get skipBacklog => 'Omitir elementos actuales';

  @override
  String get sleepIntervalSetting => 'Intervalo de espera (segundos)';

  @override
  String get socketTimeoutSetting => 'Tiempo de espera (segundos)';

  @override
  String get sourceConfig => 'Configuración de la fuente';

  @override
  String get sourceEveryDays => 'Cada N días';

  @override
  String get sourceEveryHours => 'Cada N horas';

  @override
  String get sourceEveryWeeks => 'Cada N semanas';

  @override
  String get sourceGetNewOnly => 'Obtener solo nuevas subidas';

  @override
  String sourceNextRun(String value) {
    return 'Siguiente: $value';
  }

  @override
  String get sourcePaused => 'Pausado';

  @override
  String sourceProcessed(int count) {
    return '$count procesados';
  }

  @override
  String get sourceRetryMissing => 'Reintentar descargas faltantes';

  @override
  String sourceRuns(int count) {
    return '$count ejecuciones';
  }

  @override
  String get sourcesTitle => 'Observar fuentes';

  @override
  String get sourceSync => 'Sincronizar con la fuente';

  @override
  String get sourceUrl => 'URL de la fuente';

  @override
  String get sponsorBlockApi => 'URL de la API de SponsorBlock';

  @override
  String get sponsorBlockCategories => 'Categorías de SponsorBlock';

  @override
  String get subLanguages => 'Idiomas de subtítulos';

  @override
  String get subtitleFormat => 'Formato de subtítulos';

  @override
  String get thumbnailFormatSetting => 'Formato de miniatura';

  @override
  String updateAvailable(String version) {
    return 'Nueva: $version';
  }

  @override
  String get updateChannel => 'Canal de actualización de yt-dlp';

  @override
  String get updateFormatsOnOpen => 'Actualizar formatos al abrir la tarjeta';

  @override
  String get updateWhileDownloading => 'Actualizar yt-dlp al descargar';

  @override
  String get updatingSettings => 'Actualizaciones';

  @override
  String get useCookiesSetting => 'Usar cookies';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get videoFormatSetting => 'Formato de vídeo';

  @override
  String get windowEnd => 'Fin del intervalo (HH:mm)';

  @override
  String get windowStart => 'Inicio del intervalo (HH:mm)';

  @override
  String get writeAutoSubsSetting => 'Guardar subtítulos automáticos';

  @override
  String get writeDescriptionSetting => 'Guardar descripción';

  @override
  String get writeThumbnailSetting => 'Guardar miniatura';

  @override
  String get savedDownloads => 'Descargas guardadas';

  @override
  String get selectBetween => 'Seleccionar entre';

  @override
  String get reverseList => 'Invertir orden';

  @override
  String get exportTemplates => 'Exportar plantillas';

  @override
  String get importTemplates => 'Importar plantillas';

  @override
  String get templatesExported => 'Plantillas copiadas al portapapeles';

  @override
  String get templatesImported => 'Plantillas importadas';

  @override
  String get templatesImportInvalid =>
      'El portapapeles no contiene plantillas válidas';

  @override
  String get writeInfoJsonSetting => 'Escribir JSON de información';

  @override
  String get splitChaptersSetting => 'Dividir por capítulos';

  @override
  String get cookiesFromBrowser => 'Cookies del navegador (p. ej. firefox)';

  @override
  String get usernameSetting => 'Usuario';

  @override
  String get passwordSetting => 'Contraseña';

  @override
  String get videoPasswordSetting => 'Contraseña del vídeo';

  @override
  String get extractorArgsSetting =>
      'Argumentos del extractor (p. ej. youtube:player_client=web)';

  @override
  String get youtubePlayerClient => 'Cliente de YouTube';

  @override
  String get abortOnErrorSetting => 'Abortar si hay error';

  @override
  String get overwritesSetting => 'Sobrescribir archivos existentes';

  @override
  String get terminalTitle => 'Terminal';

  @override
  String get terminalUrl => 'URL (opcional)';

  @override
  String get terminalArgsHint => 'Argumentos de yt-dlp';

  @override
  String get terminalRun => 'Ejecutar comando';

  @override
  String get terminalOutput => 'Salida';

  @override
  String get terminalInsertTemplate => 'Insertar plantilla';

  @override
  String get terminalEmpty => 'Aún no hay salida';

  @override
  String get downloadSections => 'Secciones (p. ej. *10:15-inf, una por línea)';

  @override
  String get forceKeyframesSetting => 'Forzar fotogramas clave en cortes';

  @override
  String get cropSetting => 'Recortar (ancho:alto:x:y)';

  @override
  String get liveFromStartSetting => 'Directo desde el inicio';

  @override
  String get waitForVideoSetting => 'Esperar emisión programada';

  @override
  String get waitForVideoMin => 'Espera mínima (minutos)';

  @override
  String get waitForVideoMax => 'Espera máxima (minutos)';

  @override
  String get customChannels => 'Canales de actualización personalizados';

  @override
  String get customChannelHint =>
      'Usa un fork o repositorio espejo (propietario/repositorio)';

  @override
  String get addChannel => 'Añadir canal';

  @override
  String get channelName => 'Nombre del canal';

  @override
  String get channelRepo => 'Repositorio de GitHub';

  @override
  String get deleteChannel => 'Eliminar canal';

  @override
  String get exportBackupClipboard => 'Copiar copia';

  @override
  String get importBackupClipboard => 'Pegar copia';

  @override
  String get backupCopied => 'Copia copiada al portapapeles';

  @override
  String get backupImportInvalid =>
      'El portapapeles no contiene una copia válida';

  @override
  String get paneResizeHandle => 'Redimensionar panel secundario';

  @override
  String paneWidth(int width) {
    return 'Ancho del panel: $width píxeles';
  }

  @override
  String get collapsePane => 'Contraer panel secundario';

  @override
  String get expandPane => 'Expandir panel secundario';

  @override
  String get railModeSetting => 'Barra de navegación';

  @override
  String get railModeAuto => 'Automática';

  @override
  String get railModeCollapsed => 'Siempre contraída';

  @override
  String get railModeExpanded => 'Siempre expandida';

  @override
  String get sideSheetPickerSetting =>
      'Selector de formato lateral en ventanas anchas';

  @override
  String get toggleNavigationRail =>
      'Mostrar u ocultar etiquetas de navegación';

  @override
  String get resetPaneWidth => 'Restablecer ancho del panel';

  @override
  String get searching => 'Buscando…';

  @override
  String get sourceInterval => 'Repetir cada (N)';

  @override
  String get sourceWeekdays => 'Días de la semana';

  @override
  String get sourceDayOfMonth => 'Día del mes (0 = cualquiera)';

  @override
  String get sourceMaxRuns => 'Ejecuciones máximas (0 = ilimitado)';

  @override
  String get deleteSource => 'Eliminar fuente';

  @override
  String get weekdayMon => 'Lun';

  @override
  String get weekdayTue => 'Mar';

  @override
  String get weekdayWed => 'Mié';

  @override
  String get weekdayThu => 'Jue';

  @override
  String get weekdayFri => 'Vie';

  @override
  String get weekdaySat => 'Sáb';

  @override
  String get weekdaySun => 'Dom';

  @override
  String get cardSectionAudio => 'Opciones de audio';

  @override
  String get cardSectionVideo => 'Opciones de vídeo';

  @override
  String get cookiesEmpty => 'Pega primero el contenido de las cookies';

  @override
  String get updateCheckFailed =>
      'No se pudieron comprobar las actualizaciones';

  @override
  String filesClearFailed(int count) {
    return 'No se pudieron eliminar $count archivo(s)';
  }

  @override
  String get shareInspectFailed =>
      'No se pudieron cargar los detalles de este enlace';

  @override
  String get copy => 'Copiar';

  @override
  String get increaseFontSize => 'Aumentar tamaño del texto';

  @override
  String get decreaseFontSize => 'Reducir tamaño del texto';

  @override
  String get clearSchedule => 'Quitar programación';

  @override
  String get clearLogs => 'Borrar registros';

  @override
  String get clearLogsBody =>
      'Se eliminarán todos los registros de descarga. Esto no se puede deshacer.';

  @override
  String get noFormats => 'No hay formatos disponibles';

  @override
  String get noPlaylistEntries =>
      'No hay elementos reproducibles en esta lista';

  @override
  String get loadFailed => 'No se pudo cargar';

  @override
  String get confirmDelete => '¿Eliminar este elemento?';

  @override
  String get recentCompletions => 'Completados recientemente';

  @override
  String get contrastLevel => 'Contraste';

  @override
  String get contrastStandard => 'Estándar';

  @override
  String get contrastMedium => 'Medio';

  @override
  String get contrastHigh => 'Alto';

  @override
  String get clearSearch => 'Borrar búsqueda';

  @override
  String get filtersLabel => 'Filtrar';
}
