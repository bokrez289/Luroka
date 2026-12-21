///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsEs extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsEs({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.es,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <es>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	late final TranslationsEs _root = this; // ignore: unused_field

	@override 
	TranslationsEs $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEs(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$tonight$es tonight = _Translations$tonight$es._(_root);
	@override late final _Translations$mobileLibrary$es mobileLibrary = _Translations$mobileLibrary$es._(_root);
	@override late final _Translations$profileStartup$es profileStartup = _Translations$profileStartup$es._(_root);
	@override late final _Translations$subtitleUpload$es subtitleUpload = _Translations$subtitleUpload$es._(_root);
	@override late final _Translations$personSpotlight$es personSpotlight = _Translations$personSpotlight$es._(_root);
	@override late final _Translations$detailExtras$es detailExtras = _Translations$detailExtras$es._(_root);
	@override late final _Translations$favoriteAvailability$es favoriteAvailability = _Translations$favoriteAvailability$es._(_root);
	@override late final _Translations$mobileUi$es mobileUi = _Translations$mobileUi$es._(_root);
	@override late final _Translations$family$es family = _Translations$family$es._(_root);
	@override late final _Translations$posterDetails$es posterDetails = _Translations$posterDetails$es._(_root);
	@override late final _Translations$libraryPolish$es libraryPolish = _Translations$libraryPolish$es._(_root);
	@override late final _Translations$showSchedule$es showSchedule = _Translations$showSchedule$es._(_root);
	@override late final _Translations$awardsCatalog$es awardsCatalog = _Translations$awardsCatalog$es._(_root);
	@override late final _Translations$searchDiscovery$es searchDiscovery = _Translations$searchDiscovery$es._(_root);
	@override late final _Translations$lurokaPlayerDesign$es lurokaPlayerDesign = _Translations$lurokaPlayerDesign$es._(_root);
	@override late final _Translations$lurokaWorkspace$es lurokaWorkspace = _Translations$lurokaWorkspace$es._(_root);
	@override late final _Translations$mobileFixes$es mobileFixes = _Translations$mobileFixes$es._(_root);
	@override late final _Translations$downloadsRedesign$es downloadsRedesign = _Translations$downloadsRedesign$es._(_root);
	@override late final _Translations$kidsShelf$es kidsShelf = _Translations$kidsShelf$es._(_root);
	@override late final _Translations$kidsHome$es kidsHome = _Translations$kidsHome$es._(_root);
	@override late final _Translations$tvSettingsV2$es tvSettingsV2 = _Translations$tvSettingsV2$es._(_root);
	@override late final _Translations$settingsRedesign$es settingsRedesign = _Translations$settingsRedesign$es._(_root);
	@override late final _Translations$onboarding$es onboarding = _Translations$onboarding$es._(_root);
	@override late final _Translations$household$es household = _Translations$household$es._(_root);
	@override late final _Translations$detailComposition$es detailComposition = _Translations$detailComposition$es._(_root);
	@override late final _Translations$kids$es kids = _Translations$kids$es._(_root);
	@override late final _Translations$lurokaDiscovery$es lurokaDiscovery = _Translations$lurokaDiscovery$es._(_root);
	@override late final _Translations$app$es app = _Translations$app$es._(_root);
	@override late final _Translations$appIcon$es appIcon = _Translations$appIcon$es._(_root);
	@override late final _Translations$auth$es auth = _Translations$auth$es._(_root);
	@override late final _Translations$common$es common = _Translations$common$es._(_root);
	@override late final _Translations$tvHints$es tvHints = _Translations$tvHints$es._(_root);
	@override late final _Translations$screens$es screens = _Translations$screens$es._(_root);
	@override late final _Translations$mediaExtras$es mediaExtras = _Translations$mediaExtras$es._(_root);
	@override late final _Translations$update$es update = _Translations$update$es._(_root);
	@override late final _Translations$supporter$es supporter = _Translations$supporter$es._(_root);
	@override late final _Translations$settings$es settings = _Translations$settings$es._(_root);
	@override late final _Translations$themeEditor$es themeEditor = _Translations$themeEditor$es._(_root);
	@override late final _Translations$seriesBrowser$es seriesBrowser = _Translations$seriesBrowser$es._(_root);
	@override late final _Translations$titlePage$es titlePage = _Translations$titlePage$es._(_root);
	@override late final _Translations$tvMenus$es tvMenus = _Translations$tvMenus$es._(_root);
	@override late final _Translations$lurokaPlayer$es lurokaPlayer = _Translations$lurokaPlayer$es._(_root);
	@override late final _Translations$lurokaSettings$es lurokaSettings = _Translations$lurokaSettings$es._(_root);
	@override late final _Translations$playerChrome$es playerChrome = _Translations$playerChrome$es._(_root);
	@override late final _Translations$tvLayout$es tvLayout = _Translations$tvLayout$es._(_root);
	@override late final _Translations$studios$es studios = _Translations$studios$es._(_root);
	@override late final _Translations$dashboard$es dashboard = _Translations$dashboard$es._(_root);
	@override late final _Translations$lurokaCatalog$es lurokaCatalog = _Translations$lurokaCatalog$es._(_root);
	@override late final _Translations$referenceDetails$es referenceDetails = _Translations$referenceDetails$es._(_root);
	@override late final _Translations$lurokaThemes$es lurokaThemes = _Translations$lurokaThemes$es._(_root);
	@override late final _Translations$customPerformance$es customPerformance = _Translations$customPerformance$es._(_root);
	@override late final _Translations$homeLayout$es homeLayout = _Translations$homeLayout$es._(_root);
	@override late final _Translations$screenTime$es screenTime = _Translations$screenTime$es._(_root);
	@override late final _Translations$activityStats$es activityStats = _Translations$activityStats$es._(_root);
	@override late final _Translations$search$es search = _Translations$search$es._(_root);
	@override late final _Translations$hotkeys$es hotkeys = _Translations$hotkeys$es._(_root);
	@override late final _Translations$fileInfo$es fileInfo = _Translations$fileInfo$es._(_root);
	@override late final _Translations$mediaMenu$es mediaMenu = _Translations$mediaMenu$es._(_root);
	@override late final _Translations$rateSheet$es rateSheet = _Translations$rateSheet$es._(_root);
	@override late final _Translations$accessibility$es accessibility = _Translations$accessibility$es._(_root);
	@override late final _Translations$tooltips$es tooltips = _Translations$tooltips$es._(_root);
	@override late final _Translations$audioTracks$es audioTracks = _Translations$audioTracks$es._(_root);
	@override late final _Translations$videoControls$es videoControls = _Translations$videoControls$es._(_root);
	@override late final _Translations$messages$es messages = _Translations$messages$es._(_root);
	@override late final _Translations$sourceLibraries$es sourceLibraries = _Translations$sourceLibraries$es._(_root);
	@override late final _Translations$subtitlingStyling$es subtitlingStyling = _Translations$subtitlingStyling$es._(_root);
	@override late final _Translations$mpvConfig$es mpvConfig = _Translations$mpvConfig$es._(_root);
	@override late final _Translations$dialog$es dialog = _Translations$dialog$es._(_root);
	@override late final _Translations$profiles$es profiles = _Translations$profiles$es._(_root);
	@override late final _Translations$connections$es connections = _Translations$connections$es._(_root);
	@override late final _Translations$serversAccounts$es serversAccounts = _Translations$serversAccounts$es._(_root);
	@override late final _Translations$accountPreferences$es accountPreferences = _Translations$accountPreferences$es._(_root);
	@override late final _Translations$discover$es discover = _Translations$discover$es._(_root);
	@override late final _Translations$errors$es errors = _Translations$errors$es._(_root);
	@override late final _Translations$libraries$es libraries = _Translations$libraries$es._(_root);
	@override late final _Translations$about$es about = _Translations$about$es._(_root);
	@override late final _Translations$serverSelection$es serverSelection = _Translations$serverSelection$es._(_root);
	@override late final _Translations$hubDetail$es hubDetail = _Translations$hubDetail$es._(_root);
	@override late final _Translations$logs$es logs = _Translations$logs$es._(_root);
	@override late final _Translations$startup$es startup = _Translations$startup$es._(_root);
	@override late final _Translations$licenses$es licenses = _Translations$licenses$es._(_root);
	@override late final _Translations$navigation$es navigation = _Translations$navigation$es._(_root);
	@override late final _Translations$explore$es explore = _Translations$explore$es._(_root);
	@override late final _Translations$liveTv$es liveTv = _Translations$liveTv$es._(_root);
	@override late final _Translations$collections$es collections = _Translations$collections$es._(_root);
	@override late final _Translations$playlists$es playlists = _Translations$playlists$es._(_root);
	@override late final _Translations$music$es music = _Translations$music$es._(_root);
	@override late final _Translations$watchTogether$es watchTogether = _Translations$watchTogether$es._(_root);
	@override late final _Translations$downloads$es downloads = _Translations$downloads$es._(_root);
	@override late final _Translations$shaders$es shaders = _Translations$shaders$es._(_root);
	@override late final _Translations$companionRemote$es companionRemote = _Translations$companionRemote$es._(_root);
	@override late final _Translations$videoSettings$es videoSettings = _Translations$videoSettings$es._(_root);
	@override late final _Translations$performanceOverlay$es performanceOverlay = _Translations$performanceOverlay$es._(_root);
	@override late final _Translations$externalPlayer$es externalPlayer = _Translations$externalPlayer$es._(_root);
	@override late final _Translations$metadataEdit$es metadataEdit = _Translations$metadataEdit$es._(_root);
	@override late final _Translations$matchScreen$es matchScreen = _Translations$matchScreen$es._(_root);
	@override late final _Translations$serverTasks$es serverTasks = _Translations$serverTasks$es._(_root);
	@override late final _Translations$trakt$es trakt = _Translations$trakt$es._(_root);
	@override late final _Translations$mdblistShelves$es mdblistShelves = _Translations$mdblistShelves$es._(_root);
	@override late final _Translations$seerr$es seerr = _Translations$seerr$es._(_root);
	@override late final _Translations$services$es services = _Translations$services$es._(_root);
	@override late final _Translations$offlineRecovery$es offlineRecovery = _Translations$offlineRecovery$es._(_root);
	@override late final _Translations$releaseUpdates$es releaseUpdates = _Translations$releaseUpdates$es._(_root);
	@override late final _Translations$profileIntegrations$es profileIntegrations = _Translations$profileIntegrations$es._(_root);
	@override late final _Translations$profileSetupGuide$es profileSetupGuide = _Translations$profileSetupGuide$es._(_root);
	@override late final _Translations$animeFavorites$es animeFavorites = _Translations$animeFavorites$es._(_root);
	@override late final _Translations$addServer$es addServer = _Translations$addServer$es._(_root);
	@override late final _Translations$episodeDetails$es episodeDetails = _Translations$episodeDetails$es._(_root);
	@override late final _Translations$tvEdgeMenu$es tvEdgeMenu = _Translations$tvEdgeMenu$es._(_root);
	@override late final _Translations$showDetailLayout$es showDetailLayout = _Translations$showDetailLayout$es._(_root);
	@override late final _Translations$iconStyles$es iconStyles = _Translations$iconStyles$es._(_root);
	@override late final _Translations$kidsUi$es kidsUi = _Translations$kidsUi$es._(_root);
}

// Path: tonight
class _Translations$tonight$es extends Translations$tonight$en {
	_Translations$tonight$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => '¿Qué vemos esta noche?';
	@override String get shortcut => 'Hasta tres películas sin ver de tus bibliotecas.';
	@override String get length => 'Tiempo disponible';
	@override String get anyLength => 'Cualquier duración';
	@override String minutes({required Object value}) => '${value} min';
	@override String upTo({required Object value}) => 'Hasta ${value}';
	@override String get genres => 'Géneros';
	@override String get anyGenre => 'Cualquier género';
	@override String get matchAnyGenre => 'Basta con que la película coincida con uno de los géneros seleccionados.';
	@override String get noGenres => 'No hay géneros en las bibliotecas seleccionadas.';
	@override String get genreFailed => 'No se pudieron cargar los géneros. Cierra el menú e inténtalo de nuevo.';
	@override String get animation => 'Animación';
	@override String get includeAnimation => 'Incluir animación';
	@override String get noAnimation => 'Sin animación';
	@override String get animationOnly => 'Solo animación';
	@override String get shortlist => 'Selección de esta noche';
	@override String get more => 'Mostrar tres más';
	@override String get newSample => 'Buscar más';
	@override String get noMore => 'No hay más resultados';
	@override String get noMatches => 'No hay películas sin ver que coincidan. Cambia los géneros o selecciona más tiempo.';
	@override String get noSampleMatches => 'No hay coincidencias en esta muestra. Cambia los filtros o busca más.';
	@override String get unavailable => 'Estas sugerencias ya no están disponibles para este perfil.';
	@override String timeToSpare({required Object duration}) => 'Sobran ${duration}';
	@override String get details => 'Detalles';
	@override String get swap => 'Cambiar esta opción';
}

// Path: mobileLibrary
class _Translations$mobileLibrary$es extends Translations$mobileLibrary$en {
	_Translations$mobileLibrary$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get pickerSubtitle => 'Elige una colección para explorar';
	@override String get searchLibraries => 'Buscar bibliotecas';
	@override String get noLibraries => 'Sin bibliotecas coincidentes';
	@override String get ascending => 'Ascendente';
	@override String get descending => 'Descendente';
	@override String get sort => 'Ordenar';
	@override String unwatchedCount({required Object count}) => '${count} episodios sin ver';
	@override String get latestEpisode => 'Último episodio';
}

// Path: profileStartup
class _Translations$profileStartup$es extends Translations$profileStartup$en {
	_Translations$profileStartup$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get autoLogin => 'Abrir el último perfil utilizado';
	@override String get autoLoginHint => 'Abre automáticamente el último perfil cuando no requiere un PIN.';
	@override String get allowKidsExit => 'Permitir salir del perfil infantil sin el PIN parental';
	@override String get allowKidsExitHint => 'Permite que el niño cambie a otro perfil sin el PIN parental. Los PIN de perfil siguen vigentes.';
	@override String get chooseKidsConnection => 'Elija una cuenta o servidor diferente';
	@override String get chooseKidsConnectionHint => 'Después de guardar, conecte una cuenta separada o elija una conexión de otro perfil.';
}

// Path: subtitleUpload
class _Translations$subtitleUpload$es extends Translations$subtitleUpload$en {
	_Translations$subtitleUpload$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get fromPhone => 'Enviar SRT desde el teléfono (QR)';
	@override String get deviceHint => 'En Emby, los subtítulos se guardan solo en este dispositivo.';
	@override String get deviceSaved => 'Subtítulos guardados en este dispositivo. Vuelve a abrir el vídeo y selecciónalos en Subtítulos.';
	@override String get phoneFile => 'Elige un archivo SRT (máximo 5 MB).';
	@override String get phoneReceived => 'El televisor ha recibido el archivo. Consulta el resultado en el televisor.';
	@override String get phoneFailed => 'No se pudo enviar. Comprueba el archivo, la conexión wifi y el código QR del televisor.';
	@override String get chooseFile => 'Subir archivo de subtítulos';
	@override String language({required Object name}) => 'Language: ${name}';
	@override String get localFile => 'Choose file';
	@override String get qrInstructions => 'Scan with your phone’s camera. Keep both devices on the same local network and choose an .srt file up to 5 MB.';
	@override String get qrExpired => 'This QR code has expired. Get a new code to try again.';
	@override String get qrNetworkError => 'Couldn’t open a transfer on this network. Check your TV’s connection and try again.';
	@override String get newQrCode => 'Get a new code';
	@override String get applied => 'Subtitle uploaded and selected.';
	@override String get notApplied => 'Subtitle uploaded, but couldn’t activate it yet. Check Subtitles after the server refreshes.';
	@override String get hint => 'Desde este dispositivo: SRT, ASS, SSA o VTT, hasta 5 MB.';
	@override String get success => 'Subtítulo subido al servidor. Aparecerá cuando el servidor actualice el elemento.';
	@override String get failed => 'No se pudo subir el subtítulo. Verifique los permisos de archivos y servidores.';
}

// Path: personSpotlight
class _Translations$personSpotlight$es extends Translations$personSpotlight$en {
	_Translations$personSpotlight$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get inYourLibraries => 'en tus bibliotecas';
	@override String libraryTitles({required Object n}) => 'En tus bibliotecas · ${n} títulos';
	@override String get readBiography => 'Leer biografía';
	@override String get newestFirst => 'Más recientes primero';
	@override String get oldestFirst => 'Más antiguos primero';
	@override String get titleAscending => 'Título A–Z';
	@override String get sortTitles => 'Ordenar filmografía';
	@override String unwatchedEpisodes({required Object n}) => '${n} episodios sin ver';
	@override String copies({required Object n}) => '${n} copias en bibliotecas';
	@override String versions({required Object n}) => '${n} versiones del archivo';
	@override String get retryTitles => 'No se pudieron cargar todos los títulos. Reintentar';
}

// Path: detailExtras
class _Translations$detailExtras$es extends Translations$detailExtras$en {
	_Translations$detailExtras$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get onlineVideos => 'Tráilers y extras';
	@override String get reviews => 'Críticas';
	@override String get readReview => 'Leer la crítica completa';
	@override String directedBy({required Object name}) => 'Más dirigido por ${name}';
	@override String get startingPlayback => 'Iniciando reproducción…';
	@override String get switchingPlayer => 'Cambiando de reproductor…';
	@override String get exitTrailer => '¿Seguro que quieres salir del tráiler?';
	@override String get tryingAlternate => 'Probando otro vídeo…';
	@override String get previewUnavailable => 'No se pudo reproducir esta vista previa. Puedes abrirla en su app original.';
	@override String get openExternally => 'Abrir vídeo original';
}

// Path: favoriteAvailability
class _Translations$favoriteAvailability$es extends Translations$favoriteAvailability$en {
	_Translations$favoriteAvailability$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String availableCount({required Object count}) => 'Ya hay ${count} favoritos disponibles';
	@override String get viewFavorites => 'Ver favoritos';
	@override String get available => 'Este favorito ya está disponible en tus bibliotecas seleccionadas.';
	@override String newEpisodes({required Object count}) => 'Nuevos episodios disponibles: ${count}';
}

// Path: mobileUi
class _Translations$mobileUi$es extends Translations$mobileUi$en {
	_Translations$mobileUi$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get readMore => 'Leer más';
	@override String get readLess => 'Mostrar menos';
	@override String get playbackTools => 'Opciones de reproducción';
	@override String get streamingQuality => 'Calidad de streaming';
	@override String get fileVersions => 'Versiones del archivo';
	@override String get qualityAndVersions => 'Calidad de streaming y versiones';
	@override String get hidePlaybackTools => 'Ocultar herramientas de reproducción';
	@override String remaining({required Object time}) => 'Quedan ${time}';
	@override String endsAt({required Object time}) => 'Termina a las ${time}';
	@override String get collection => 'Tu colección';
	@override String get nowPlaying => 'REPRODUCIENDO';
	@override String get popularLibrary => 'Popular en tu biblioteca';
	@override String get weeklyLibrary => 'Tendencia esta semana en tu biblioteca';
}

// Path: family
class _Translations$family$es extends Translations$family$en {
	_Translations$family$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Perfiles y familia';
	@override String get yourPeople => 'Tu gente';
	@override String get manageHint => 'Gestiona personas, la seguridad infantil y la actividad de visionado en este dispositivo.';
	@override String get people => 'Personas';
	@override String peopleCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n,
		one: '${n} persona',
		other: '${n} personas',
	);
	@override String kidsCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n,
		one: '${n} niño',
		other: '${n} niños',
	);
	@override String get you => 'Tú';
	@override String get adult => 'Adulto';
	@override String get child => 'Niño';
	@override String get adultTeen => 'Adulto o adolescente';
	@override String get adultHint => 'Su propio perfil, PIN de perfil opcional y sus propias conexiones de servidor.';
	@override String get childHint => 'Límites de edad, bibliotecas seguras y un aspecto infantil. El PIN parental protege estos controles.';
	@override String upToAge({required Object age}) => 'Hasta ${age} años';
	@override String get allAges => 'Todas las edades';
	@override String get switchProfile => 'Cambiar de perfil';
	@override String get switchHint => 'Elige quién está viendo. Gestionar a una persona no cambia de perfil.';
	@override String get addPerson => 'Añadir persona';
	@override String get addChild => 'Añadir niño';
	@override String get addHint => 'Crea un perfil de adulto, adolescente o niño en este dispositivo.';
	@override String get emptyPeople => 'Haz sitio para todos los que ven contigo.';
	@override String get emptyKids => 'Aún no hay perfiles infantiles. Añade un niño para elegir límites de edad y bibliotecas seguras.';
	@override String get safety => 'Niños y seguridad';
	@override String get safetyHint => 'PIN parental, perfiles infantiles y límites de edad.';
	@override String get protection => 'Protección';
	@override String get kidsProfiles => 'Perfiles infantiles';
	@override String get backupHistory => 'Copia e historial';
	@override String get parentPinOn => 'PIN parental activado';
	@override String get profilePin => 'PIN de perfil';
	@override String get confirmParentPin => 'Confirmar PIN parental';
	@override String get parentPinOff => 'PIN parental no configurado';
	@override String get missingPin => 'Añade un PIN parental para proteger estos controles.';
	@override String get hideScope => 'Oculta la actividad infantil de Continuar viendo en este perfil de Luroka. Esto no cambia el historial compartido del servidor.';
	@override String get localScope => 'Los perfiles infantiles y las restricciones se guardan en este dispositivo. Los perfiles con la misma cuenta del servidor comparten el progreso de visionado.';
	@override String get clearHistoryConfirm => '¿Permitir que los títulos vistos por niños vuelvan a aparecer en Continuar viendo? Los perfiles infantiles, las restricciones, las estadísticas de tiempo de visionado y el historial del servidor se mantienen.';
	@override String get editRestrictions => 'Editar restricciones infantiles';
	@override String get activity => 'Actividad de visionado';
	@override String namedActivity({required Object name}) => 'Actividad de visionado de ${name}';
	@override String get thisProfile => 'Este perfil';
	@override String get activityScope => 'Tiempo de reproducción registrado por Luroka en este dispositivo para el perfil activo. Son estadísticas, no límites de visionado ni el historial completo del servidor.';
	@override String get activityUnavailable => 'La actividad de visionado aún no está disponible para este perfil.';
	@override String get finished => 'Hecho';
}

// Path: posterDetails
class _Translations$posterDetails$es extends Translations$posterDetails$en {
	_Translations$posterDetails$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get showThemeMusic => 'Reproducir música principal';
	@override String get showThemeMusicDescription => 'Reproduce la melodía de una película o serie mientras su página de detalles está abierta, si el servidor la ofrece.';
	@override String get catalogEpisodeInfo => 'Mostrar número de episodios y duración en las tarjetas del catálogo';
	@override String get catalogEpisodeInfoDescription => 'Muestra el número de episodios y la duración media en los pósteres de Descubrir.';
	@override String get title => 'Detalles del póster';
	@override String get description => 'Muestra título, año y valoración de IMDb bajo los pósteres en Estudio, Búsqueda, Descubrir y Bibliotecas. Las valoraciones de IMDb que falten permanecen ocultas. Desactívalo para pósteres solo con arte.';
}

// Path: libraryPolish
class _Translations$libraryPolish$es extends Translations$libraryPolish$en {
	_Translations$libraryPolish$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get compactTvNavigation => 'Navegación de biblioteca compacta';
	@override String get compactTvNavigationDescription => 'Muestre las secciones de la biblioteca y explore las opciones en un menú deslizable, dejando más espacio para los carteles.';
	@override String get openLibraryMenu => 'Abrir menú de biblioteca';
	@override String get posterDetails => 'Detalles del póster';
	@override String get showPosterDetails => 'Mostrar detalles del póster · nombre, año e IMDb';
	@override String get hidePosterDetails => 'Ocultar detalles del póster';
	@override String get overview => 'Sinopsis';
	@override String get refreshing => 'Actualizando biblioteca…';
	@override String get serverCollections => 'Todas las colecciones de este servidor';
	@override String get serverPlaylists => 'Todas las listas de vídeo de este servidor';
	@override String get libraryCollections => 'Colecciones de esta biblioteca';
	@override String get searchCollections => 'Buscar colecciones';
	@override String get searchPlaylists => 'Buscar listas';
	@override String get searchHint => 'Buscar por nombre';
	@override String get titleAscending => 'Título A–Z';
	@override String get titleDescending => 'Título Z–A';
	@override String get clearFilters => 'Borrar filtros';
	@override String get playlistEmptyTitle => 'Tus noches de cine, en tu orden';
	@override String get playlistEmptyHint => 'Abre el menú Más de un título y elige Añadir a lista para crear tu primera lista.';
	@override String get noMatches => 'Sin nombres coincidentes';
	@override String get indexing => 'Buscando en todo el catálogo…';
}

// Path: showSchedule
class _Translations$showSchedule$es extends Translations$showSchedule$en {
	_Translations$showSchedule$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get today => 'Hoy';
	@override String get tomorrow => 'Mañana';
	@override String get latestUpcoming => 'Más recientes y próximos';
	@override String get latestEpisode => 'Último episodio';
	@override String get upcoming => 'Próximos';
	@override String get inLibrary => 'En tu biblioteca';
	@override String get notInLibrary => 'No en tu biblioteca';
	@override String get notYetAired => 'Aún no emitido';
	@override String episode({required Object number}) => 'Episodio ${number}';
	@override String get caughtUp => 'Estás al día';
	@override String get finished => 'Has terminado esta serie';
	@override String nextAirs({required Object date}) => 'El próximo episodio se emite ${date}';
	@override String get watchBeginning => 'Ver desde el principio';
	@override String get replay => 'Volver a reproducir';
	@override String get playNext => 'Reproducir siguiente';
}

// Path: awardsCatalog
class _Translations$awardsCatalog$es extends Translations$awardsCatalog$en {
	_Translations$awardsCatalog$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get awards => 'Premios';
	@override String get customize => 'Personalizar';
	@override String get chooseShelves => 'Personalizar Descubrir';
	@override String get shelvesDescription => 'Elige las filas que quieres en Descubrir. Las filas de premios muestran ganadores de tus bibliotecas. Tu elección se guarda para este perfil.';
	@override String get restoreShelves => 'Restaurar valores predeterminados';
	@override String get charts => 'Listas de IMDb';
	@override String get generalShelves => 'Popular y tendencia';
	@override String get saveShelvesFailed => 'No se pudo guardar tu elección de Descubrir. Inténtalo de nuevo.';
	@override String get comedyActress => 'Actriz principal · Comedia';
	@override String get leadDramaActor => 'Actor principal · Drama';
	@override String get leadDramaActress => 'Actriz principal · Drama';
	@override String get comedySupportingActor => 'Actor de reparto · Comedia';
	@override String get comedySupportingActress => 'Actriz de reparto · Comedia';
	@override String get leadingPerformance => 'Oso de Plata · Mejor interpretación principal';
	@override String get globesComedySeries => 'Mejor serie de televisión · Musical o comedia';
	@override String get limitedSupportingActor => 'Actor de reparto · Miniserie o telefilme';
	@override String get limitedSupportingActress => 'Actriz de reparto · Miniserie o telefilme';
	@override String get berlinDocumentary => 'Premio Documental Berlinal';
	@override String get title => 'Premios y festivales';
	@override String get chooseCategory => 'Elige una categoría de premios';
	@override String get winners => 'Ganadores';
	@override String get nominees => 'Nominados';
	@override String get releaseDecade => 'Década de estreno';
	@override String get allYears => 'Todos los años';
	@override String get loading => 'Cargando títulos premiados…';
	@override String get matching => 'Buscando estos títulos en tus bibliotecas…';
	@override String get unavailable => 'Los datos de premios no están disponibles ahora. Inténtalo de nuevo.';
	@override String get empty => 'No hay títulos coincidentes en tus bibliotecas visibles para esta categoría.';
	@override String get coverage => 'La pertenencia proviene de Wikidata y puede estar incompleta. Las categorías de actores y directores muestran las películas o series por las que fueron premiados. Los años se refieren al estreno del título, no a la ceremonia.';
	@override String get picture => 'Mejor película';
	@override String get film => 'Mejor película';
	@override String get international => 'Mejor película internacional';
	@override String get internationalFilm => 'Mejor película internacional';
	@override String get nonEnglishFilm => 'Mejor película en idioma no inglés';
	@override String get animated => 'Mejor película de animación';
	@override String get animatedFilm => 'Mejor película de animación';
	@override String get documentary => 'Mejor documental';
	@override String get director => 'Mejor dirección';
	@override String get actor => 'Mejor actor';
	@override String get actress => 'Mejor actriz';
	@override String get supportingActor => 'Mejor actor de reparto';
	@override String get supportingActress => 'Mejor actriz de reparto';
	@override String get originalScreenplay => 'Mejor guion original';
	@override String get adaptedScreenplay => 'Mejor guion adaptado';
	@override String get screenplay => 'Mejor guion';
	@override String get cinematography => 'Mejor fotografía';
	@override String get editing => 'Mejor montaje';
	@override String get score => 'Mejor banda sonora original';
	@override String get song => 'Mejor canción original';
	@override String get sound => 'Mejor sonido';
	@override String get effects => 'Mejores efectos visuales';
	@override String get productionDesign => 'Mejor diseño de producción';
	@override String get costume => 'Mejor diseño de vestuario';
	@override String get makeup => 'Mejor maquillaje y peluquería';
	@override String get dramaSeries => 'Excelente serie dramática';
	@override String get comedySeries => 'Excelente serie de comedia';
	@override String get limitedSeries => 'Excelente miniserie';
	@override String get animatedProgram => 'Excelente programa de animación';
	@override String get comedyActor => 'Actor principal · Comedia';
	@override String get limitedActor => 'Actor principal · Miniserie o telefilme';
	@override String get limitedActress => 'Actriz principal · Miniserie o telefilme';
	@override String get limitedDirecting => 'Dirección · Miniserie o telefilme';
	@override String get britishFilm => 'Mejor película británica';
	@override String get goldenBear => 'Oso de Oro';
	@override String get grandJury => 'Gran Premio del Jurado';
	@override String get jury => 'Premio del Jurado';
	@override String get teddy => 'Premio Teddy';
	@override String get goldenLion => 'León de Oro';
	@override String get volpiActor => 'Copa Volpi · Mejor actor';
	@override String get volpiActress => 'Copa Volpi · Mejor actriz';
	@override String get queerLion => 'Queer Lion';
	@override String get dramaFilm => 'Mejor película · Drama';
	@override String get comedyFilm => 'Mejor película · Musical o comedia';
	@override String get dramaActor => 'Mejor actor · Drama';
	@override String get dramaActress => 'Mejor actriz · Drama';
	@override String get usDramatic => 'Gran Premio del Jurado · Dramática estadounidense';
	@override String get documentaryJury => 'Gran Premio del Jurado · Documental';
	@override String get worldCinema => 'Gran Premio del Jurado · Cine mundial';
	@override String get dramaticAudience => 'Premio del Público · Dramática estadounidense';
	@override String get usDirecting => 'Premio de Dirección · Dramática estadounidense';
	@override String get peopleChoice => 'Premio del Público';
	@override String get canadianFilm => 'Mejor película canadiense';
	@override String get firstFeature => 'Mejor ópera prima';
	@override String get cassavetes => 'Premio John Cassavetes';
	@override String get scienceFiction => 'Mejor película de ciencia ficción';
	@override String get fantasy => 'Mejor película de fantasía';
	@override String get horror => 'Mejor película de terror';
	@override String get action => 'Mejor película de acción o aventura';
	@override String get thriller => 'Mejor película de suspense';
}

// Path: searchDiscovery
class _Translations$searchDiscovery$es extends Translations$searchDiscovery$en {
	_Translations$searchDiscovery$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get suggestions => 'Algo para ver';
	@override String get collections => 'Premios y colecciones';
	@override String get collectionsHint => 'Ganadores de premios y listas curadas de tus bibliotecas';
	@override String get all => 'Todo Descubrir';
	@override String get awards => 'Premios y listas';
}

// Path: lurokaPlayerDesign
class _Translations$lurokaPlayerDesign$es extends Translations$lurokaPlayerDesign$en {
	_Translations$lurokaPlayerDesign$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get seeking => 'Vista previa de salto';
	@override String get keepWatching => 'Seguir viendo';
	@override String get upNext => 'A continuación';
	@override String playingIn({required Object seconds}) => 'Reproduciendo en ${seconds} s';
}

// Path: lurokaWorkspace
class _Translations$lurokaWorkspace$es extends Translations$lurokaWorkspace$en {
	_Translations$lurokaWorkspace$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get everyday => 'Día a día';
	@override String get homeDiscovery => 'Inicio y Descubrir';
	@override String get librariesAccounts => 'Bibliotecas y cuentas';
	@override String get profilesFamily => 'Perfiles y familia';
	@override String get thisDevice => 'Este dispositivo';
	@override String get thisProfile => 'Este perfil';
	@override String get searchSettings => 'Buscar ajustes';
	@override String get savedAutomatically => 'Los cambios se guardan automáticamente. Día a día y Avanzado solo cambian qué controles se muestran.';
	@override String get audioSubtitles => 'Audio y subtítulos';
	@override String get audioDescription => 'Salida de sonido, volumen y aspecto de los subtítulos. Los idiomas preferidos se configuran por cuenta del servidor usando Preferencias de cuenta cuando estás conectado.';
	@override String get pictureSound => 'Imagen y sonido';
	@override String get pictureDescription => 'Coincidencia de frecuencia, resolución y ajuste de HDR y Dolby Vision para este dispositivo.';
	@override String get engineDescription => 'Motor del reproductor, decodificación, configuración personalizada y reglas avanzadas de reproducción.';
	@override String get networkStreaming => 'Red y streaming';
	@override String get networkDescription => 'Calidad de streaming, preferencias de códec de reproducción directa y opciones de ancho de banda.';
	@override String get homeOptions => 'Opciones de inicio';
	@override String get refreshHome => 'Actualizar Inicio y Popular ahora';
	@override String get customizeHome => 'Personalizar inicio';
	@override String get spotlight => 'Foco de inicio';
	@override String get rotateSpotlight => 'Rotar títulos destacados automáticamente';
	@override String get rotateDescription => 'Rota mientras el inicio está inactivo. La interacción pausa la rotación; navegar por estanterías, abrir una página o salir de la app la pausa por completo.';
	@override String get rotationInterval => 'Tiempo entre títulos destacados';
}

// Path: mobileFixes
class _Translations$mobileFixes$es extends Translations$mobileFixes$en {
	_Translations$mobileFixes$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get connectionRecoveryHint => '¿Servidor no disponible? Gestiona tus cuentas o conecta otro servidor.';
}

// Path: downloadsRedesign
class _Translations$downloadsRedesign$es extends Translations$downloadsRedesign$en {
	_Translations$downloadsRedesign$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get shelfSize => 'Elementos por estantería';
	@override String get shelfSizeHint => 'Muestra 16, 32 o 48 elementos en Continuar viendo y estanterías de recomendaciones. Los servidores pueden devolver menos títulos disponibles.';
	@override String get subtitle => 'Tus favoritos, listos para el viaje.';
	@override String get transfers => 'Transferencias';
	@override String get ready => 'Listo sin conexión';
	@override String get active => 'Descargando';
	@override String get waiting => 'En espera';
	@override String get downloaded => 'Descargado';
	@override String get speed => 'Velocidad de descarga';
	@override String get notificationProgress => '{progress} · {networkSpeed} · {timeRemaining} restantes';
}

// Path: kidsShelf
class _Translations$kidsShelf$es extends Translations$kidsShelf$en {
	_Translations$kidsShelf$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get quietScenery => 'Paisaje nocturno tranquilo';
	@override String get movieShelf => 'Hora de cine';
	@override String get showShelf => 'Series de TV';
	@override String get aurora => 'Aurora';
	@override String get marquee => 'Marquee';
	@override String get electric => 'Electric';
	@override String get midnight => 'Midnight';
	@override String get yourShelf => 'Tu estantería de películas';
	@override String get all => 'Todo';
	@override String get pickSomething => '¿Qué quieres ver?';
	@override String get atmosphere => 'Ambiente de Inicio';
	@override String get atmosphereHint => 'Elige los colores del Inicio infantil. La casa del árbol seguirá siendo la misma.';
	@override String get sunshine => 'Sol';
	@override String get berry => 'Frutos rojos';
	@override String get mint => 'Menta';
	@override String get sky => 'Cielo';
	@override String get atmospherePreview => 'Vista previa de Inicio';
}

// Path: kidsHome
class _Translations$kidsHome$es extends Translations$kidsHome$en {
	_Translations$kidsHome$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get everything => 'Para ti';
	@override String get keepWatching => 'Seguir viendo';
	@override String get emptyFilter => 'Aquí no hay nada todavía. Prueba Para ti o pide a un adulto que añada algo que te encante.';
}

// Path: tvSettingsV2
class _Translations$tvSettingsV2$es extends Translations$tvSettingsV2$en {
	_Translations$tvSettingsV2$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get watchingAppearance => 'Reproducción y apariencia';
	@override String get accountsSystem => 'Cuentas y sistema';
	@override String get audioHint => 'Idioma de audio preferido, salida y volumen';
	@override String get backupHint => 'Crea o restaura una copia de seguridad cifrada';
	@override String get downloadsHint => 'Almacenamiento y preferencias de descarga';
	@override String get moreThemes => 'Más temas y colores personalizados';
	@override String get moreThemesHint => 'Abra todos los ajustes preestablecidos disponibles y las opciones de temas personalizados.';
	@override String get previewLive => 'Vista previa en vivo';
	@override String get previewIllustration => 'Ejemplo de vista previa';
	@override String previewShelfCount({required Object count}) => 'Hasta artículos ${count} por estante';
	@override String get simple => 'Sencillo';
	@override String get homeNavigation => 'Inicio y navegación';
	@override String get libraryCards => 'Biblioteca y tarjetas';
	@override String get accountsLibraries => 'Cuentas y bibliotecas';
	@override String get profilesFamily => 'Perfiles y familia';
	@override String get aboutSupport => 'Acerca de y soporte';
	@override String get playback => 'Reproducción';
	@override String get homeHint => 'Elige lo que aparece en Inicio y en navegación.';
	@override String get libraryHint => 'Ajuste los tamaños de los carteles, las etiquetas y los indicadores observados.';
	@override String get advancedPlayback => 'Motor de reproductor y transmisión';
	@override String get advancedPlaybackHint => 'Opciones de reproductor, salida de vídeo, streaming y reproducción avanzada.';
	@override String get advancedTools => 'Diagnóstico y copias de seguridad';
	@override String get advancedToolsHint => 'Registros, solución de problemas, copia de seguridad y restablecimiento de configuraciones.';
	@override String get themePreview => 'Vista previa del tema';
	@override String get libraryPreview => 'Vista previa de la biblioteca';
	@override String get homePreview => 'Vista previa de inicio';
	@override String get homePreviewStyle => 'Estilo de vista previa en Inicio';
	@override String get subtitlePreview => 'Vista previa de subtítulos';
	@override String get subtitleSample => 'Tus subtítulos se verán así.';
	@override String get previewPlaceholder => 'Tu obra de arte aparece aquí.';
	@override String get posterSize => 'Tamaño del cartel';
	@override String get serverRecommendations => 'Recomendaciones de inicio de tu servidor';
	@override String get tvLayout => 'Usar diseño de TV';
	@override String get hardwareDecode => 'Utilice decodificación de vídeo por hardware';
	@override String get serverNames => 'Mostrar nombres de servidores en las filas de inicio';
	@override String get settingsSaved => 'Los cambios se guardan automáticamente.';
	@override String get morePlayback => 'Reproducción avanzada';
	@override String get screenDisplay => 'Imagen y sonido';
	@override String get engine => 'Motor del jugador';
	@override String get network => 'Transmisión y red';
	@override String get performance => 'Rendimiento';
	@override String get simpleAudio => 'Idiomas y apariencia de los subtítulos';
}

// Path: settingsRedesign
class _Translations$settingsRedesign$es extends Translations$settingsRedesign$en {
	_Translations$settingsRedesign$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get themeEffects => 'Tema y efectos';
	@override String get libraryLayout => 'Diseño de la biblioteca';
	@override String get posterInformation => 'Información del cartel';
	@override String get libraryBehavior => 'Comportamiento de la biblioteca';
	@override String get appearanceHint => 'Personaliza el aspecto, la disposición y el comportamiento de Luroka.';
	@override String get livePreview => 'Vista previa en vivo';
	@override String get previewHint => 'Mira cómo se verá tu biblioteca con los ajustes actuales.';
	@override String get showLiveTv => 'Mostrar Live TV';
	@override String get showLiveTvHint => 'Muestra Live TV en la navegación cuando un servidor conectado lo admita. Esto no cambia tu servidor.';
	@override String get aboutTagline => 'Tus medios. Tu espacio.';
	@override String get aboutDescription => 'Luroka une tus bibliotecas de Plex, Jellyfin y Emby en un reproductor cinematográfico para móviles, televisores y ordenadores.';
	@override String get aboutFeatures => 'Explora tus bibliotecas, retoma películas y series, personaliza perfiles, disfruta de las descargas y mira juntos. Live TV está disponible con un servidor compatible.';
	@override String get services => 'Conecta tu mundo';
	@override String get updateSource => 'Fuente de actualizaciones';
	@override String get updateSourceHint => 'Dirección HTTPS del feed de versiones de Luroka. Tu distribuidor puede preconfigurarla en la app.';
	@override String get updateNotConfigured => 'Las actualizaciones automáticas no están configuradas para esta compilación.';
	@override String get downloadInstall => 'Descargar e instalar';
	@override String get installUpdate => 'Instalar actualización';
	@override String get downloading => 'Descargando actualización…';
	@override String get downloadFailed => 'No se pudo descargar o verificar la actualización. Inténtalo de nuevo.';
	@override String get installPermission => 'Permite que Luroka instale actualizaciones en los ajustes de Android y vuelve para seleccionar Instalar actualización.';
	@override String get updateReady => 'Descarga verificada. Lista para instalar.';
	@override String get releaseNotes => 'Notas de la versión';
	@override String get invalidFeed => 'Introduce una dirección HTTPS válida del feed de actualizaciones.';
}

// Path: onboarding
class _Translations$onboarding$es extends Translations$onboarding$en {
	_Translations$onboarding$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get privateQr => 'Código QR privado de Luroka';
	@override String get serverType => 'Tipo de servidor';
	@override String get signInAndSend => 'Iniciar sesión y enviar';
	@override String get connectionSent => 'Conexión enviada. Termina la configuración en el televisor.';
	@override String get usePhoneServer => 'Usar un servidor de este móvil';
	@override String get tvSession => 'Introduce tu contraseña para crear una sesión independiente en el televisor.';
	@override String get chooseLibraries => 'Elegir bibliotecas';
	@override String get deferAll => 'Si eliges más tarde, se mostrarán las bibliotecas accesibles que no estén ocultas.';
	@override String get deferSelection => 'Si eliges más tarde, las bibliotecas nuevas no se añadirán automáticamente a tu selección guardada.';
	@override String get scanHint => 'Escanea un código QR con Luroka en tu móvil.';
	@override String nearbyHint({required Object product}) => 'Busca servidores ${product} en tu red.';
	@override String get manualHint => 'Introduce una URL o dirección IP.';
	@override String get displaySound => 'Pantalla y sonido';
	@override String get sideMenu => 'Mostrar menú lateral';
	@override String progress({required Object step, required Object total}) => 'Paso ${step} de ${total}';
	@override String get restoreBackup => 'Restaurar copia de seguridad';
	@override String get method => '¿Cómo quieres conectarte?';
	@override String get nearby => 'Buscar un servidor local';
	@override String get noNearby => 'No se encontraron servidores cercanos.';
	@override String get removeServer => 'Quitar servidor';
	@override String get removeTitle => '¿Quitar servidor?';
	@override String removeMessage({required Object server, required Object profile}) => '¿Quitar ${server} del perfil ${profile}? También podrían eliminarse las descargas de este perfil desde ese servidor. Los demás perfiles conservarán el acceso.';
	@override String get newServer => 'Recién conectado';
	@override String get connectStep => '01 · Conectar';
	@override String get connectTitle => 'Bienvenido a Luroka';
	@override String get connectHint => 'Elige un servidor multimedia para empezar.';
	@override String get serverAddressHint => 'Introduce la dirección de tu servidor o elige un servidor detectado en tu red.';
	@override String get serverSignInHint => 'Usa el usuario y la contraseña de tu servidor para conectar tus bibliotecas.';
	@override String get serverAddressTitle => 'Dirección del servidor';
	@override String get serverAccountTitle => 'Tu cuenta del servidor';
	@override String get plexHomeTitle => 'Elige tu usuario de Plex Home';
	@override String get plexHomeHint => 'Selecciona el usuario de Plex cuyas bibliotecas quieres usar. Después configurarás tu perfil de Luroka.';
	@override String get chooseService => 'Elige tu servicio';
	@override String get profileStep => '02 · Tu perfil';
	@override String get profileTitle => 'Crea tu perfil';
	@override String get profileHint => 'Elige un nombre y un avatar para tu perfil de Luroka. Tu cuenta conectada sigue siendo la misma.';
	@override String get readyStep => '03 · Listo para ver';
	@override String get readyTitle => 'Un poco más de ti.';
	@override String get readyHint => 'Reúne tus servicios o deja espacio para otra persona. Siempre puedes hacerlo más tarde.';
	@override String get addService => 'Conectar otro servicio';
	@override String get editProfile => 'Edita tu nombre y avatar';
	@override String get connected => 'Conectado y listo';
	@override String get backToProfile => 'Volver a tu perfil';
	@override String get showOtherPlexHome => 'Mostrar otros miembros de Plex Home';
	@override String get showOtherPlexHomeHint => 'Desactivado por defecto. Tus perfiles de Luroka y los miembros de Plex Home que hayas usado siguen visibles. Actívalo para elegir a otra persona.';
}

// Path: household
class _Translations$household$es extends Translations$household$en {
	_Translations$household$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tu hogar de Luroka';
	@override String get welcome => 'Haz de Luroka lo tuyo';
	@override String get welcomeHint => 'Tu primera cuenta está conectada. Personaliza tu perfil o añade a otra persona antes de empezar a ver.';
	@override String get profiles => 'Perfiles y hogar';
	@override String get manageHint => 'Añade personas, cambia imágenes y gestiona las conexiones de cada perfil.';
	@override String get addProfile => 'Añadir perfil de Luroka';
	@override String get addHint => 'Cada persona puede conectar su propio inicio de sesión de Plex, Emby o Jellyfin. Solo las conexiones añadidas a su perfil aparecen para ella.';
	@override String get sharedHint => 'Reutilizar la conexión de otro perfil comparte el estado de visto y el progreso de ese usuario del servidor. Elige un inicio de sesión separado para un historial de visionado independiente.';
	@override String get personalise => 'Personalizar perfil';
	@override String get changePicture => 'Cambiar imagen de perfil';
	@override String get pictureHint => 'Elige un avatar de Luroka o una foto. Esto cambia la imagen solo en este dispositivo; tu cuenta del servidor no se toca.';
	@override String get serverPicture => 'Usar imagen del servidor / iniciales';
	@override String get choosePhoto => 'Elegir una foto';
	@override String get photoHint => 'JPEG, PNG u otra imagen compatible, hasta 10 MB. Las fotos se redimensionan y se guardan en este dispositivo.';
	@override String get pictureSaved => 'Imagen de perfil actualizada';
	@override String get pictureFailed => 'No se pudo actualizar la imagen de perfil. Prueba una imagen compatible de hasta 10 MB.';
	@override String get saveFailed => 'No se pudieron guardar los ajustes del perfil. Inténtalo de nuevo.';
	@override String get startWatching => 'Empezar a ver';
	@override String get manageProfiles => 'Gestionar o cambiar perfiles';
	@override String get addLater => 'Puedes añadir más personas más adelante en Ajustes → Perfiles y hogar.';
	@override String get connectionRequired => 'Añade una conexión de servidor para terminar de configurar este perfil.';
	@override String get mountain => 'Montaña';
	@override String get orbit => 'Explorador';
	@override String get waves => 'Océano';
	@override String get blossom => 'Flor';
	@override String get lightning => 'Rayo';
	@override String get moon => 'Luna';
	@override String get avatarGallery => 'Elige un avatar';
	@override String get avatarIllustrationHint => 'Retratos ilustrados originales, niños y amigos animales';
	@override String get avatarPortraitSunrise => 'Retrato del amanecer';
	@override String get avatarPortraitMeadow => 'Retrato de pradera';
	@override String get avatarPortraitBerry => 'Retrato de bayas';
	@override String get avatarPortraitGolden => 'retrato dorado';
	@override String get avatarPortraitIndigo => 'Retrato índigo';
	@override String get avatarPortraitOcean => 'Retrato del océano';
	@override String get avatarKidArtist => 'Pequeño artista';
	@override String get avatarKidSkater => 'Pequeño skater';
	@override String get avatarCat => 'Gato curioso';
	@override String get avatarDog => 'Perro feliz';
	@override String get avatarPanda => 'Panda';
	@override String get avatarOwl => 'Búho';
	@override String get avatarFox => 'Zorro';
	@override String get avatarDinosaur => 'Dinosaurio';
	@override String get avatarRobot => 'Robot';
}

// Path: detailComposition
class _Translations$detailComposition$es extends Translations$detailComposition$en {
	_Translations$detailComposition$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get startOver => 'Empezar de nuevo';
	@override String get seriesCast => 'Reparto de la serie';
	@override String get streamingQuality => 'Calidad de streaming…';
	@override String get trailer => 'Tráiler';
	@override String get manageMedia => 'Gestionar medios…';
	@override String get playbackOptions => 'Opciones de reproducción…';
	@override String get moreActions => 'Más acciones';
	@override String get watched => 'Visto';
	@override String get unwatched => 'Sin ver';
	@override String endsAt({required Object time}) => 'Termina a las ${time}';
	@override String get automatic => 'Automático';
	@override String get usePreferences => 'Usar tus preferencias de reproducción';
	@override String get mediaInformation => 'Información de medios';
	@override String get fullFileInformation => 'Información completa del archivo';
	@override String get castAndCrew => 'Reparto y equipo';
}

// Path: kids
class _Translations$kids$es extends Translations$kids$en {
	_Translations$kids$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get serverAccount => 'Servidor y cuenta';
	@override String get serverAccountHint => 'Elige de dónde obtiene este perfil sus películas y series.';
	@override String get useCurrentAccount => 'Usar mi cuenta actual';
	@override String get currentAccountHint => 'El progreso de reproducción puede compartirse con tu perfil.';
	@override String get differentAccountHint => 'Inicia sesión o elige una conexión guardada en el siguiente paso.';
	@override String get continueToConnection => 'Continuar a la conexión';
	@override String get createProfile => 'Crear perfil';
	@override String get manageConnections => 'Gestionar conexiones';
	@override String get approvedOnly => 'Solo títulos aprobados';
	@override String get approvedOnlyHint => 'Abre una película o serie y elige Más → Aprobar para niños. Se mantienen los límites de edad y biblioteca. Los nuevos títulos de las listas no se aprueban automáticamente.';
	@override String get approvedTitles => 'Títulos aprobados';
	@override String get approveForKids => 'Aprobar para niños';
	@override String get watchAgain => 'Volver a ver';
	@override String get myFavorites => 'Mis favoritos';
	@override String get newEpisodesOfMyShows => 'Nuevos episodios de mis series';
	@override String get parentList => 'Lista de MDBList elegida por los padres';
	@override String get parentListHint => 'Elige una lista para el inicio infantil. Solo se mostrarán los títulos permitidos en este perfil.';
	@override String get allLibrariesHint => 'También se incluirán las nuevas bibliotecas de películas y series. Desactiva esta opción para elegir bibliotecas específicas.';
	@override String get appearanceSection => 'Apariencia';
	@override String get disableParentPin => 'Desactivar el PIN parental';
	@override String get disableParentPinConfirm => '¿Desactivar el PIN parental para todos los perfiles infantiles? Los niños podrán cambiar a perfiles desprotegidos y evitar los límites de tiempo de pantalla. Los PIN de perfil seguirán aplicándose.';
	@override String get discardAction => 'Descartar cambios';
	@override String get discardMessage => 'Tus cambios no se han guardado.';
	@override String get discardTitle => '¿Descartar cambios?';
	@override String get editorTitle => 'Ajustes del perfil infantil';
	@override String libraryCount({required Object count}) => 'Bibliotecas seleccionadas: ${count}';
	@override String get moreSection => 'Más';
	@override String get pinChoice => 'Usar un PIN parental';
	@override String get pinChoiceHint => 'Recomendado. Sin un PIN parental, los niños pueden cambiar a perfiles desprotegidos y modificar los ajustes infantiles. Pueden evitar los límites de tiempo de pantalla cambiando de perfil.';
	@override String get pinDifference => 'Un PIN parental protege los ajustes infantiles. Un PIN de perfil protege un perfil individual. La necesidad del PIN parental para salir del perfil infantil se configura por separado.';
	@override String get pinDisabledWarning => 'Sin un PIN parental, los niños pueden salir del perfil infantil y acceder a perfiles desprotegidos. Pueden evitar los límites de tiempo de pantalla cambiando de perfil. Los PIN de perfil individuales siguen aplicándose.';
	@override String get profileSection => 'Perfil';
	@override String get timeLimitNoPinHint => 'Cambia de perfil para gestionar el tiempo de pantalla. Sin un PIN parental, cualquiera puede cambiar a un perfil desprotegido.';
	@override String get watchSection => 'Qué pueden ver';
	@override String get timeLimits => 'Límites de tiempo de pantalla';
	@override String get dailyWatchLimit => 'Tiempo de visualización diario';
	@override String get dailyWatchLimitHint => 'Limita la reproducción de video en este dispositivo todos los días.';
	@override String get noTimeLimit => 'Sin límite';
	@override String minutesLimit({required Object minutes}) => '${minutes} minutos';
	@override String get bedtime => 'Hora de dormir';
	@override String get bedtimeHint => 'Se necesita el PIN parental para usar este perfil durante estas horas.';
	@override String get bedtimeStart => 'Comienza la hora de dormir';
	@override String get bedtimeEnd => 'La hora de dormir termina';
	@override String get timeLimitReached => 'El tiempo de visualización ha terminado por hoy.';
	@override String get bedtimeReached => 'es hora de dormir';
	@override String get timeLimitParentHint => 'Pídale a uno de los padres que ingrese su PIN para continuar con esta sesión.';
	@override String get parentUnlock => 'Desbloqueo parental';
	@override String get backupProfile => 'Copiar el perfil infantil';
	@override String get backupExplain => 'Copia el nombre, personaje, restricciones, aspecto y exclusiones de visionado guardados de este perfil. Los PIN de padres, inicios de sesión del servidor, descargas y progreso en el servidor no se incluyen.';
	@override String get saveBackupFile => 'Guardar archivo de copia';
	@override String get copyBackup => 'Copiar texto de la copia';
	@override String backupSaved({required Object path}) => 'Copia del perfil infantil guardada en ${path}';
	@override String get backupCopied => 'Copia del perfil infantil copiada';
	@override String get backupFailed => 'No se pudo guardar la copia del perfil infantil. Inténtalo de nuevo.';
	@override String get restoreProfile => 'Restaurar perfil infantil';
	@override String get chooseBackupFile => 'Elegir archivo de copia';
	@override String get pasteBackup => 'Pegar texto de la copia';
	@override String get backupText => 'JSON de la copia del perfil infantil';
	@override String get pasteFromClipboard => 'Pegar del portapapeles';
	@override String get restoreReview => 'Revisa estos ajustes restaurados y pulsa Guardar para crear un nuevo perfil infantil con tus conexiones actuales. No se sobrescriben perfiles existentes. Las bibliotecas y exclusiones de visionado solo coinciden con los mismos IDs de servidor/biblioteca.';
	@override String get restoreInvalid => 'Esta copia no es de un perfil infantil compatible. Elige un JSON de perfil infantil de Luroka.';
	@override String get deleteProfile => 'Eliminar perfil infantil';
	@override String deleteExplain({required Object name}) => '¿Eliminar a ${name} de Luroka? Sus ajustes locales, descargas y exclusiones de visionado se eliminarán. Tu cuenta del servidor y el historial del servidor se mantienen. Crea una copia antes si quieres restaurar el perfil más adelante.';
	@override String get profileDeleted => 'Perfil infantil eliminado';
	@override String get allowedLibraries => 'Bibliotecas permitidas';
	@override String get unavailableLibrary => 'Biblioteca elegida antes (no disponible ahora)';
	@override String get allLibraries => 'Permitir todas las bibliotecas de cine y TV conectadas';
	@override String get librariesExplain => 'Desactívalo para elegir bibliotecas concretas. Las reglas de edad y animación siguen aplicándose dentro de las bibliotecas elegidas. Las bibliotecas nuevas no se añaden automáticamente al usar una selección.';
	@override String get librariesUnavailable => 'No hay bibliotecas de cine o TV cargadas. Conéctate al servidor y abre Bibliotecas, y vuelve aquí para elegir.';
	@override String get noLibrariesSelected => 'Sin bibliotecas seleccionadas: este niño no verá ningún título.';
	@override String get animationOnly => 'Solo animación';
	@override String get animationExplain => 'Muestra solo títulos marcados con el género Animación en tu servidor. Esto no sustituye al límite de edad: la animación también puede ser para adultos. Los metadatos de género que falten se ocultan.';
	@override String get allowUnrated => 'Permitir títulos sin clasificación de edad';
	@override String get unratedExplain => 'Desactivado por defecto. Al activarlo, pueden aparecer clasificaciones ausentes o sin clasificar si las reglas de biblioteca y animación lo permiten. No se puede comprobar su idoneidad por edad. Las clasificaciones conocidas por encima del límite y las no reconocidas siguen ocultas.';
	@override String get whoIsWatching => '¿Quién está viendo?';
	@override String get chooseAdventure => 'Un pequeño mundo de grandes aventuras.';
	@override String get chooseProfile => 'Elige tu espacio. Hazlo una noche de cine.';
	@override String welcome({required Object name}) => '¡Hola, ${name}!';
	@override String welcomeOlder({required Object name}) => 'Tu próxima gran historia, ${name}.';
	@override String get homeSubtitle => 'Grandes aventuras. Pequeños descubrimientos. Todo para ti.';
	@override String get homeSubtitleOlder => 'Encuentra un nuevo favorito. Continúa donde lo dejaste.';
	@override String get featured => 'La gran aventura de hoy';
	@override String get featuredOlder => 'Bajo el foco';
	@override String get moreInfo => 'Más información';
	@override String get movies => 'Películas';
	@override String get shows => 'Series de TV';
	@override String get profiles => 'Perfiles';
	@override String get adultBadge => 'Adultos';
	@override String get avatar => 'Elige tu personaje';
	@override String get avatarExplorer => 'Explorador espacial';
	@override String get avatarFox => 'Zorro';
	@override String get avatarDinosaur => 'Dinosaurio';
	@override String get avatarRobot => 'Robot';
	@override String get avatarChildArtist => 'Pequeño artista';
	@override String get avatarChildSkater => 'Pequeño skater';
	@override String get avatarSunrisePerson => 'Retrato del amanecer';
	@override String get avatarOceanPerson => 'Retrato del océano';
	@override String get avatarCat => 'Gato curioso';
	@override String get avatarDog => 'Perro feliz';
	@override String get avatarPanda => 'Panda';
	@override String get avatarOwl => 'Búho';
	@override String get avatarBear => 'Oso';
	@override String get continueAdventure => 'Seguir la aventura';
	@override String get freshStories => 'Nuevas historias que descubrir';
	@override String get yourMovies => 'Favoritos de la noche de cine';
	@override String get yourShows => 'Un episodio más';
	@override String get emptyHint => 'Las nuevas aventuras aparecerán aquí cuando tu servidor tenga títulos con clasificación de edad permitida.';
	@override String get title => 'Luroka Infantil';
	@override String get addProfile => 'Añadir perfil infantil';
	@override String get parentalControls => 'Control parental';
	@override String get parentPin => 'PIN parental';
	@override String get setParentPin => 'Establecer PIN parental';
	@override String get changeParentPin => 'Cambiar PIN parental';
	@override String get pinExplain => 'Este PIN protege los perfiles de adultos y el control parental en este dispositivo.';
	@override String get name => 'Nombre del niño';
	@override String get ageGroup => 'Clasificación de edad permitida';
	@override String get allAges => 'Todas las edades · G, TV-Y, TV-G, U';
	@override String get age7 => 'Hasta 7 · también PG, TV-PG, TV-Y7';
	@override String get age12 => 'Hasta 12 · también 12 y 12A';
	@override String get age16 => 'Hasta 16 · también PG-13, TV-14, 15 y 16';
	@override String get ratingExplain => 'Los títulos por encima del límite de edad y las clasificaciones no reconocidas se ocultan. Los títulos sin clasificación se ocultan salvo que los permitas abajo. Los episodios sin clasificar pueden heredar la clasificación aprobada de la serie. Las clasificaciones dependen de los metadatos de tu servidor.';
	@override String get theme => 'Apecto infantil';
	@override String get themeExplain => 'Usa un tema colorido cuando este perfil esté activo.';
	@override String get sharedLogin => 'Usa tu inicio de sesión del servidor actual. El progreso y el estado de visto de Plex/Emby siguen compartidos. Las restricciones y los perfiles infantiles se guardan en este dispositivo.';
	@override String get hideWatched => 'Ocultar la visión infantil de mi Continuar viendo';
	@override String get hideExplain => 'Oculta películas y series enteras reproducidas por perfiles infantiles en este dispositivo. Esto no las quita de tu biblioteca ni cambia el historial del servidor.';
	@override String get clearHistory => 'Restablecer exclusiones de visión infantil';
	@override String get historyReset => 'Exclusiones de visión infantil restablecidas';
	@override String get blocked => 'Este título no está disponible en este perfil infantil.';
	@override String get switchProfile => 'Cambiar de perfil';
	@override String get manageFromAdult => 'Cambia a un perfil de adulto para gestionar ajustes.';
	@override String get noConnections => 'Conecta un servidor a tu perfil de adulto antes de añadir un perfil infantil.';
	@override String get created => 'Perfil infantil creado';
	@override String get updated => 'Perfil infantil actualizado';
	@override String get saveFailed => 'No se pudo guardar el control parental. Inténtalo de nuevo.';
	@override String get kidsBadge => 'Niños';
}

// Path: lurokaDiscovery
class _Translations$lurokaDiscovery$es extends Translations$lurokaDiscovery$en {
	_Translations$lurokaDiscovery$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get setupIntro => 'Descubrir funciona sin cuenta. Conecta TMDb para ver las tendencias semanales.';
	@override String get enterKeyManually => 'Introducir clave manualmente';
	@override String get keyHelp => 'Usa una clave de API o un token de acceso de lectura de themoviedb.org/settings/api. Se guarda en este dispositivo.';
	@override String get title => 'Descubrir';
	@override String get chooseLibraryHint => 'Elige una biblioteca para explorar';
	@override String get chooseCopyHint => 'Disponible en varias bibliotecas. Elige tu copia preferida.';
	@override String get weeklyMovies => 'Películas en tendencia esta semana · TMDb';
	@override String get weeklyShows => 'Series en tendencia esta semana · TMDb';
	@override String get weeklyLibrary => 'Tendencia esta semana · En tu biblioteca';
	@override String get popularLibrary => 'Popular ahora · En tu biblioteca · Cinemeta';
	@override String get publicFeedError => 'El descubrimiento de Cinemeta no está disponible. Inténtalo de nuevo.';
	@override String get oscars => 'Oscars · Ganadores de Mejor Película';
	@override String get imdb100 => 'Top 100 películas de IMDb · Septiembre 2026';
	@override String get imdbTv100 => 'Top 100 series de IMDb · Septiembre 2026';
	@override String get emmyComedy => 'Emmys · Ganadores de comedia · 1971–2026';
	@override String get emmys => 'Emmys · Ganadores de drama · 1966–2026';
	@override String get bafta => 'BAFTA · Ganadores de Mejor Película';
	@override String get cannes => 'Cannes · Ganadores de la Palma de Oro';
	@override String get awardsNote => 'Las colecciones de premios incluyen la historia de Oscar a Mejor Película, ganadores de drama/comedia de los Emmy y selecciones ampliadas de BAFTA/Cannes. Los títulos ganadores repetidos aparecen una vez. La pertenencia usa historias de categorías de premios y datos de Wikidata. Las listas Top 100 de películas/series de IMDb conservan instantáneas de septiembre de 2026 de mmdju/imdb-top250-api. Solo aparecen coincidencias en tus bibliotecas visibles y en línea; el tamaño de la colección depende de la disponibilidad de las bibliotecas.';
	@override String get attribution => 'Las listas públicas de popularidad, los metadatos y las valoraciones de IMDb son proporcionados por Cinemeta; sus listas Popular no son gráficos de visionado semanales. Este producto usa la API de TMDB pero no está respaldado ni certificado por TMDB. Las tendencias semanales opcionales de TMDb reflejan interés en TMDb, no cifras de visionado. Las valoraciones conservan sus etiquetas de origen.';
	@override String get tmdbSettings => 'Fuentes de descubrimiento';
	@override String get setupDescription => 'El descubrimiento de Cinemeta funciona de inmediato sin cuenta: películas y series populares, valoraciones de IMDb y ganadores de premios. Opcionalmente, conecta TMDb para tendencias semanales usando una API key o API Read Access Token de themoviedb.org/settings/api. Tus credenciales se guardan en este dispositivo.';
	@override String get apiKey => 'API key / Read Access Token de TMDb';
	@override String get connect => 'Conectar TMDb';
	@override String get connecting => 'Conectando…';
	@override String get connected => 'TMDb conectado · Tendencias semanales y premios activados';
	@override String get builtInKeyNote => 'Funcionando con la clave TMDb compartida integrada de Luroka. Añade tu propia clave gratuita abajo para límites de velocidad dedicados y control total.';
	@override String get disconnect => 'Desconectar TMDb';
	@override String get invalidKey => 'No se pudo validar TMDb. Comprueba tus credenciales y conexión a internet.';
	@override String get feedError => 'El descubrimiento de TMDb no está disponible. Inténtalo de nuevo.';
	@override String get allTitles => 'Todos los títulos';
	@override String get available => 'En tu biblioteca';
	@override String get checking => 'Comprobando tus bibliotecas…';
	@override String get availabilityUnknown => 'Algunas bibliotecas no se pudieron comprobar. Prueba a actualizar.';
	@override String get noAvailable => 'No se encontraron títulos coincidentes en las bibliotecas comprobadas.';
	@override String get sourceInfo => 'Tendencias semanales y ganadores de premios seleccionados · TMDb';
	@override String get configure => 'Ajustes de descubrimiento';
	@override String get filterOwned => 'En mis bibliotecas';
	@override String get statusRetry => 'No se ha podido comprobar Seerr · Volver a intentar';
}

// Path: app
class _Translations$app$es extends Translations$app$en {
	_Translations$app$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Luroka';
}

// Path: appIcon
class _Translations$appIcon$es extends Translations$appIcon$en {
	_Translations$appIcon$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Icono de la app';
	@override String get defaultIcon => 'Predeterminado';
	@override String get current => 'Icono actual';
	@override String get locked => 'Ventaja Supporter';
	@override String get lockedHint => 'Los iconos alternativos son una ventaja Supporter.';
	@override String get changeFailed => 'No se pudo cambiar el icono de la app';
	@override String get launcherHint => 'El nuevo icono aparecerá en tu pantalla de inicio al salir de Luroka.';
	@override String get tvLauncherHint => 'El nuevo banner aparecerá al salir de Luroka. Android TV puede seguir mostrando el antiguo hasta reiniciar el TV.';
	@override late final _Translations$appIcon$names$es names = _Translations$appIcon$names$es._(_root);
}

// Path: auth
class _Translations$auth$es extends Translations$auth$en {
	_Translations$auth$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get plexQrSignIn => 'Iniciar sesión en Plex con un código QR';
	@override String get setUpWithPhone => 'Configurar con el teléfono';
	@override String get loadingRestoredData => 'Cargando tus perfiles y conexiones restaurados…';
	@override String get loadingRestoredDataFailed => 'No se pudieron cargar los datos restaurados. Inténtalo de nuevo o vuelve a abrir Luroka.';
	@override String get connectTv => 'Conectar un televisor';
	@override String get restoreEncryptedBackup => 'Restaurar copia cifrada';
	@override String get restoreCloudBackup => 'Restaurar copia en la nube';
	@override String get saveEncryptedBackup => 'Guardar copia cifrada';
	@override String get backupSaved => 'Copia guardada';
	@override String get createEncryptedBackup => 'Crear copia cifrada';
	@override String get confirmBackupPassword => 'Confirmar contraseña';
	@override String get enterBackupPassword => 'Introduce una contraseña.';
	@override String get confirmBackupPasswordError => 'Introduce una contraseña y confírmala.';
	@override String get restoreBackupAction => 'Restaurar';
	@override String get backupCreateInstructions => 'Incluye perfiles, credenciales de servidores y datos de visualización locales. Guarda la contraseña en un lugar seguro; la necesitarás para restaurar la copia.';
	@override String get backupRestoreInstructions => 'Introduce la contraseña o el código de recuperación de la nube que se usó para crear esta copia. Para restaurarla, la base de datos de perfiles debe estar vacía.';
	@override String get backupCreateFailed => 'No se pudo crear la copia cifrada.';
	@override String get backupRestoreFailed => 'No se pudo restaurar la copia. Comprueba la contraseña y utiliza una instalación vacía.';
	@override String get recoveryCodeStep => 'Paso 2 de 3: Guarda tu código de recuperación';
	@override String get backupNotUploaded => 'Aún no se ha subido. Completa el paso 3 y espera a que se confirme la creación de la copia en la nube antes de restaurarla.';
	@override String get recoveryCodeSavedContinue => 'He guardado mi código — continuar';
	@override String get recoveryCodeSaveFile => 'Guardar código en un archivo';
	@override String get recoveryCodeShowQr => 'Mostrar código QR';
	@override String get recoveryCodeHideQr => 'Ocultar código QR';
	@override String get recoveryCopied => 'Código de recuperación copiado. Guárdalo en un lugar privado.';
	@override String get recoveryCopyFailed => 'No se pudo copiar el código de recuperación.';
	@override String get recoverySaveDialog => 'Guardar el código de recuperación de forma privada';
	@override String get recoverySaved => 'Código de recuperación guardado. Mantén el archivo en privado.';
	@override String get recoverySaveFailed => 'No se pudo guardar el código de recuperación. Intenta copiarlo.';
	@override String get cloudRestoreApplyFailed => 'La copia se descargó, pero no se pudo restaurar en este dispositivo. Inténtalo de nuevo o contacta con soporte.';
	@override String get cloudBackupNotFound => 'No se encontró ninguna copia en la nube para este código. En el dispositivo original, completa el paso 3 y espera la confirmación de que se creó la copia. Comprueba que usas el código guardado para esa copia; también podría haber caducado o haberse eliminado.';
	@override String get cloudBackupConnectionFailed => 'No se pudo conectar con el servicio de copias. Comprueba tu conexión a Internet e inténtalo de nuevo.';
	@override String get cloudBackupInvalidFormat => 'No se pudo leer el código de recuperación o el formato de la copia. Comprueba el código completo e inténtalo de nuevo.';
	@override String get cloudClockError => 'La caducidad no coincide con el reloj del dispositivo. Comprueba la fecha y hora automáticas e inténtalo de nuevo.';
	@override String get cloudServiceResponseError => 'El servicio de copias devolvió una respuesta incorrecta. Inténtalo más tarde.';
	@override String get cloudCodeInvalid => 'El código de recuperación es incompleto o incorrecto. Introduce el código completo, incluido lrb1-.';
	@override String get cloudContentsInvalid => 'Se encontró la copia, pero esta versión de Luroka no puede leerla.';
	@override String get recoveryQrPhoto => 'Elegir una foto del QR de la copia';
	@override String get recoverySent => 'Código enviado. Revisa la copia en el televisor.';
	@override String get recoveryUseBrowser => 'Restaurar en este navegador';
	@override String get cloudReview => 'Revisar copia de seguridad';
	@override String get cloudIncludesConnections => 'Incluye conexiones guardadas.';
	@override String get cloudEmptyTitle => 'Restaurar en una instalación vacía';
	@override String get cloudEmptyBody => 'Las copias en la nube no se pueden combinar con perfiles o conexiones existentes. En una instalación vacía, selecciona «Restaurar copia en la nube» en la pantalla de bienvenida e introduce tu código de recuperación.';
	@override String get cloudServiceBusy => 'El servicio de copias está ocupado. Espera un momento e inténtalo de nuevo.';
	@override String get cloudStepChoose => 'Paso 1 de 3: Elegir perfiles';
	@override String get cloudStepUpload => 'Paso 3 de 3: Subir copia de seguridad';
	@override String get cloudUploadUncertainTitle => 'Estado de subida desconocido';
	@override String get cloudUploadUncertain => 'No se pudo confirmar la subida. Puede haberse completado. Conserva el código de recuperación y vuelve a intentarlo desde esta pantalla para comprobar la misma copia.';
	@override String get cloudUploadFailedTitle => 'Copia no subida';
	@override String get cloudUploadFailed => 'La copia no se ha subido. Comprueba la selección e inténtalo de nuevo.';
	@override String get cloudBackupOpenFailed => 'No se pudo abrir la copia. Comprueba tu código de recuperación e inténtalo de nuevo.';
	@override String get cloudBackupSelectProfiles => 'Selecciona los perfiles que quieres incluir. La copia se cifra antes de subirse y está disponible durante 90 días.';
	@override String get cloudBackupIncludeLogins => 'Incluir credenciales guardadas de servidores e integraciones';
	@override String get cloudBackupLoginsWarning => 'Incluye cuentas de Plex vinculadas y otras credenciales guardadas para facilitar la reconexión. Cualquiera que tenga el código de recuperación podría usarlas.';
	@override String get cloudBackupNoLogins => 'Sin credenciales guardadas, tendrás que volver a conectar los servidores después de la restauración.';
	@override String get pairingHttpPhoneTitle => '¿Usar HTTP para este servidor?';
	@override String get pairingHttpPhoneWarning => 'Tu inicio de sesión en el servidor y el tráfico multimedia no estarán cifrados. Las personas de la red podrían leerlos. Se recomienda HTTPS. La transferencia de Luroka seguirá cifrada.';
	@override String get pairingHttpTvTitle => '¿Usar un servidor sin cifrar?';
	@override String get pairingHttpTvWarning => 'Tu teléfono ha seleccionado HTTP. Las personas de esta red podrían leer el token de acceso del televisor y el tráfico multimedia. Usa solo una red de confianza. Se recomienda HTTPS.';
	@override String get pairingUseHttp => 'Usar HTTP';
	@override String get pairingTvTitle => 'Conecta Jellyfin o Emby con tu teléfono';
	@override String pairingIntegrationTitle({required Object name}) => 'Configura ${name} con tu móvil';
	@override String pairingScanIntegration({required Object section, required Object scan}) => 'En tu móvil, abre Ajustes de Luroka → ${section} → ${scan}. El código caduca en cinco minutos.';
	@override String get pairingPhoneIntro => 'Configura un servidor multimedia o una integración sin escribir con el mando. Escanea el código del televisor y compara los números.';
	@override String get pairingIntegrationHint => 'Estos ajustes están cifrados para tu televisor. Revísalos y termina la configuración allí.';
	@override String get pairingFinishOnTv => 'Conexión enviada. Termina la configuración en el televisor.';
	@override String get pairingUsernameOrEmail => 'Usuario o correo electrónico';
	@override String get pairingSeerrOptional => 'Deja en blanco ambos campos de acceso para enviar solo la URL.';
	@override String get pairingIntegrationInvalid => 'Revisa los campos e inténtalo de nuevo.';
	@override String get pairingSeerrHttpWarning => 'Tu televisor enviará la contraseña de Seerr por una conexión sin cifrar. Continúa solo en una red de confianza.';
	@override String get pairingScanInvitation => 'Escanea con tu teléfono. La invitación caduca en cinco minutos.';
	@override String get pairingWaitForPhone => 'Esperando a que se conecte tu teléfono…';
	@override String get pairingComparePhone => 'Compara este código con el de tu teléfono:';
	@override String get pairingConfirmOnPhone => 'Si los códigos coinciden, confirma en tu teléfono.';
	@override String get pairingAdultOnly => 'El emparejamiento solo está disponible desde un perfil de adulto.';
	@override String get pairingProfileChanged => 'El acceso al perfil ha cambiado. Se canceló el emparejamiento.';
	@override String get pairingServiceUnavailable => 'El servicio de emparejamiento no está disponible. Inténtalo de nuevo o introduce el servidor manualmente.';
	@override String get pairingExpired => 'El emparejamiento caducó o se interrumpió. Empieza de nuevo.';
	@override String get pairingVerifyFailed => 'No se pudieron verificar el servidor y la cuenta. Inicia el emparejamiento de nuevo.';
	@override String get pairingScanOrPaste => 'Escanea el código del televisor o pega la invitación.';
	@override String get pairingScanTv => 'Escanear código del televisor';
	@override String get pairingTvInvitation => 'Invitación del televisor';
	@override String pairingCheckTvCode({required Object code}) => 'Comprueba que tu televisor muestra el mismo código: ${code}';
	@override String get pairingCodesMatch => 'Los códigos coinciden';
	@override String get recoveryCodeLabel => 'Código de recuperación';
	@override String get recoveryCodeScan => 'Escanear código de recuperación';
	@override String get pairingRecoveryInstructions => 'Escanea o pega tu código de recuperación guardado. Se cifrará para tu televisor.';
	@override String get pairingSendTv => 'Enviar al televisor';
	@override String get pairingServerLoginHint => 'Inicia sesión en tu servidor. Tu contraseña se envía a ese servidor, no a Luroka.';
	@override String get recoveryCodeWarning => 'Necesitas este código para restaurar o eliminar tu copia. Cualquiera que lo tenga puede acceder a ella. Si lo pierdes, Luroka no puede recuperarlo.';
	@override String get recoveryCodePrivateFile => 'Copia o guarda el código solo en un lugar privado. El archivo guardado con el código no está cifrado.';
	@override String get recoveryCodePhoneInstructions => 'Guarda una copia privada de este código. Para restaurar en tu teléfono, abre la opción de restaurar copia en la nube de Luroka y elige escanear el código de recuperación.';
	@override String get signInWithPlex => 'Inicia sesión con Plex';
	@override String get showQRCode => 'Mostrar código QR';
	@override String get authenticate => 'Autenticar';
	@override String get authenticationTimeout => 'Se agotó el tiempo de autenticación. Inténtalo de nuevo.';
	@override String get scanQRToSignIn => 'Escanea este código QR para iniciar sesión';
	@override String get waitingForAuth => 'Esperando autenticación...\nInicia sesión desde tu navegador.';
	@override String get useBrowser => 'Usar navegador';
	@override String get or => 'o';
	@override String connectToMediaBrowser({required Object product}) => 'Conectar a ${product}';
	@override String get quickConnect => 'Quick Connect';
	@override String get useQuickConnect => 'Usar Quick Connect';
	@override String get quickConnectInstructions => 'Abre Quick Connect en Jellyfin e introduce este código.';
	@override String get quickConnectWaiting => 'Esperando aprobación…';
	@override String get quickConnectCancel => 'Cancelar';
	@override String get quickConnectExpired => 'Quick Connect caducó. Inténtalo de nuevo.';
	@override String get localDataRecoveryRequired => 'Luroka no pudo recuperar de forma segura los datos locales de inicio de sesión ni la reproducción pendiente. Vuelve a iniciar sesión.';
	@override String get pinCheckRejected => 'La comprobación del PIN de Plex fue rechazada';
}

// Path: common
class _Translations$common$es extends Translations$common$en {
	_Translations$common$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Cancelar';
	@override String get save => 'Guardar';
	@override String get close => 'Cerrar';
	@override String get clear => 'Borrar';
	@override String get reset => 'Restablecer';
	@override String get later => 'Más tarde';
	@override String get submit => 'Enviar';
	@override String get confirm => 'Confirmar';
	@override String get retry => 'Reintentar';
	@override String get logout => 'Cerrar sesión';
	@override String get unknown => 'Desconocido';
	@override String get refresh => 'Actualizar';
	@override String get yes => 'Sí';
	@override String get no => 'No';
	@override String get delete => 'Eliminar';
	@override String get edit => 'Editar';
	@override String get shuffle => 'Reproducción aleatoria';
	@override String get addTo => 'Añadir a...';
	@override String get createNew => 'Crear nuevo';
	@override String get connect => 'Conectar';
	@override String get disconnect => 'Desconectar';
	@override String get play => 'Reproducir';
	@override String get pause => 'Pausar';
	@override String get resume => 'Reanudar';
	@override String get error => 'Error';
	@override String get search => 'Buscar';
	@override String get home => 'Inicio';
	@override String get back => 'Atrás';
	@override String get settings => 'Ajustes';
	@override String get mute => 'Silenciar';
	@override String get ok => 'OK';
	@override String get off => 'Desactivado';
	@override String get options => 'Opciones';
	@override String seasonNumber({required Object number}) => 'Temporada ${number}';
	@override String episodeNumberTitle({required Object number, required Object title}) => 'Episodio ${number} - ${title}';
	@override String chapterNumber({required Object number}) => 'Capítulo ${number}';
	@override String get reconnect => 'Reconectar';
	@override String get viewAll => 'Ver todo';
	@override String get serversUnreachable => 'Servidores no disponibles';
	@override String get loading => 'Cargando...';
	@override String get fullscreen => 'Pantalla completa';
	@override String get exitFullscreen => 'Salir de pantalla completa';
	@override late final _Translations$common$ratingSource$es ratingSource = _Translations$common$ratingSource$es._(_root);
	@override String get notAvailable => 'N/D';
	@override String get url => 'URL';
	@override String get letterKeys => 'ABC';
	@override late final _Translations$common$mediaKind$es mediaKind = _Translations$common$mediaKind$es._(_root);
	@override String get stay => 'Quedarse';
	@override String get exitApp => 'Salir';
	@override String get exitAppBody => '¿Seguro que quieres salir de Luroka?';
}

// Path: tvHints
class _Translations$tvHints$es extends Translations$tvHints$en {
	_Translations$tvHints$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get select => 'Seleccionar';
	@override String get browse => 'Explorar';
	@override String get back => 'Atrás';
}

// Path: screens
class _Translations$screens$es extends Translations$screens$en {
	_Translations$screens$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get licenses => 'Licencias';
	@override String get switchProfile => 'Cambiar perfil';
	@override String get subtitleStyling => 'Estilo de subtítulos';
	@override String get mpvConfig => 'mpv.conf';
	@override String get logs => 'Registros';
}

// Path: mediaExtras
class _Translations$mediaExtras$es extends Translations$mediaExtras$en {
	_Translations$mediaExtras$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get trailers => 'Tráilers';
	@override String get featurettes => 'Featurettes';
	@override String get interviews => 'Entrevistas';
	@override String get deletedScenes => 'Escenas eliminadas';
	@override String get behindTheScenes => 'Entre bastidores';
	@override String get scenesAndClips => 'Escenas y clips';
	@override String get other => 'Otros extras';
}

// Path: update
class _Translations$update$es extends Translations$update$en {
	_Translations$update$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get available => 'Actualización disponible';
	@override String versionAvailable({required Object version}) => 'Versión ${version} disponible';
	@override String currentVersion({required Object version}) => 'Actual: ${version}';
	@override String get skipVersion => 'Saltar esta versión';
	@override String get viewRelease => 'Ver versión';
	@override String get latestVersion => 'Ya estás en la última versión';
	@override String get checkFailed => 'Error al buscar actualizaciones';
}

// Path: supporter
class _Translations$supporter$es extends Translations$supporter$en {
	_Translations$supporter$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Supporter de Luroka';
	@override String get intro => 'Una compra única que apoya el desarrollo de Luroka y desbloquea extras cosméticos:';
	@override String get presetThemes => 'Temas predefinidos';
	@override String get presetThemesDescription => 'Ember, Glacier, Forest, Plum y Paper';
	@override String get customTheme => 'Tema personalizado';
	@override String get customThemeDescription => 'Elige cada color tú mismo';
	@override String get appIcons => 'Iconos de la app';
	@override String get appIconsDescription => 'Elige un icono alternativo de Luroka';
	@override String buy({required Object price}) => 'Comprar por ${price}';
	@override String get loadingPrice => 'Cargando precio…';
	@override String get restore => 'Restaurar compras';
	@override String get pending => 'Tu compra espera el pago o la aprobación. Los extras se desbloquean en cuanto la tienda la complete.';
	@override String get thankYouTitle => 'Gracias por apoyar a Luroka';
	@override String get thankYouBody => 'Tus extras Supporter están desbloqueados.';
	@override String get tileSubtitle => 'Desbloquea temas e iconos con una compra única';
	@override String get tileSubtitleThemesOnly => 'Desbloquea temas con una compra única';
	@override String get tileUnlocked => 'Gracias por tu apoyo';
	@override late final _Translations$supporter$errors$es errors = _Translations$supporter$errors$es._(_root);
}

// Path: settings
class _Translations$settings$es extends Translations$settings$en {
	_Translations$settings$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Configuración';
	@override String get supportDeveloper => 'Apoya Luroka';
	@override String get supportDeveloperDescription => 'Dona vía Liberapay para financiar el desarrollo';
	@override String get language => 'Idioma';
	@override String get theme => 'Tema';
	@override String get appearance => 'Apariencia';
	@override String get videoPlayback => 'Reproducción de video';
	@override String get videoPlaybackDescription => 'Configurar el comportamiento de reproducción';
	@override String get advanced => 'Avanzado';
	@override String get episodePosterMode => 'Estilo del póster de episodio';
	@override String get seriesPoster => 'Póster de la serie';
	@override String get seasonPoster => 'Póster de la temporada';
	@override String get episodeThumbnail => 'Miniatura';
	@override String get homeHeroSize => 'Tamaño del carrusel';
	@override String get homeHeroSizeSmall => 'Pequeño';
	@override String get homeHeroSizeMedium => 'Mediano';
	@override String get homeHeroSizeLarge => 'Grande';
	@override String get secondsLabel => 'Segundos';
	@override String get minutesLabel => 'Minutos';
	@override String get secondsShort => 's';
	@override String get minutesShort => 'm';
	@override String durationHint({required Object min, required Object max}) => 'Introduce la duración (${min}-${max})';
	@override String get systemTheme => 'Sistema';
	@override String get lightTheme => 'Escarcha';
	@override String get darkTheme => 'Grafito';
	@override String get oledTheme => 'OLED';
	@override String get libraryDensity => 'Densidad de la biblioteca';
	@override String get desktopTextSize => 'Text size';
	@override String get displayScale => 'Escala de visualización';
	@override String get compact => 'Compacto';
	@override String get comfortable => 'Cómodo';
	@override String get gridSpacing => 'Espaciado de la cuadrícula';
	@override String get gridSpacingTight => 'Ajustado';
	@override String get gridSpacingNormal => 'Normal';
	@override String get gridSpacingSpacious => 'Espacioso';
	@override String get tvCornerSpotlightBackdrop => 'Imagen destacada en la esquina';
	@override String get tvCornerSpotlightBackdropDescription => 'Mostrar la imagen destacada en la esquina superior derecha en lugar de ocupar toda la pantalla';
	@override String get viewMode => 'Modo de vista';
	@override String get gridView => 'Cuadrícula';
	@override String get listView => 'Lista';
	@override String get continueWatchingAction => 'Acción de «Seguir viendo»';
	@override String get continueWatchingPlay => 'Reproducir';
	@override String get continueWatchingDetails => 'Abrir detalles';
	@override String get episodeAction => 'Acción de episodio';
	@override String get episodePlay => 'Reproducir';
	@override String get episodeDetails => 'Abrir detalles';
	@override String get useGlobalHubs => 'Usar secciones de inicio';
	@override String get useGlobalHubsDescription => 'Mostrar secciones de inicio unificadas. De lo contrario, usar las recomendaciones de cada biblioteca.';
	@override String get showServerNameOnHubs => 'Mostrar el nombre del servidor en las secciones';
	@override String get showServerNameOnHubsDescription => 'Mostrar siempre el nombre del servidor en los títulos de las secciones.';
	@override String get groupLibrariesByServer => 'Agrupar bibliotecas por servidor';
	@override String get groupLibrariesByServerDescription => 'Agrupar bibliotecas de la barra lateral por servidor multimedia.';
	@override String get alwaysKeepSidebarOpen => 'Mantener siempre la barra lateral abierta';
	@override String get alwaysKeepSidebarOpenDescription => 'La barra lateral permanece expandida y el área de contenido se ajusta para adaptarse';
	@override String get showUnwatchedCount => 'Mostrar el número de elementos no vistos';
	@override String get showUnwatchedCountDescription => 'Mostrar el número de episodios no vistos en series y temporadas';
	@override String get showWatchedIndicators => 'Mostrar indicadores de visto';
	@override String get showWatchedIndicatorsDescription => 'Mostrar una marca de verificación en películas, series y episodios vistos';
	@override String get showEpisodeNumberOnCards => 'Mostrar número de episodio en las tarjetas';
	@override String get showEpisodeNumberOnCardsDescription => 'Mostrar temporada y episodio en tarjetas de episodio';
	@override String get showSeasonPostersOnTabs => 'Mostrar pósters de temporada en las pestañas';
	@override String get showSeasonPostersOnTabsDescription => 'Mostrar el póster de cada temporada sobre su pestaña';
	@override String get tvFullCardLayout => 'Tarjetas TV completas';
	@override String get tvFullCardLayoutDescription => 'Usar tarjetas TV solo con imagen y nombres de actores superpuestos';
	@override String get focusGlow => 'Resplandor de selección';
	@override String get focusGlowDescription => 'Mostrar un resplandor suave alrededor de la tarjeta seleccionada';
	@override String get visualEffects => 'Efectos visuales';
	@override String get visualEffectsAuto => 'Automático';
	@override String get visualEffectsAutoDescription => 'Reduce automáticamente los efectos en dispositivos de bajo consumo';
	@override String get visualEffectsFull => 'Completos';
	@override String get visualEffectsReduced => 'Reducidos';
	@override String get visualEffectsReducedDescription => 'Menos animaciones e ilustraciones de menor resolución';
	@override String get hideSpoilers => 'Ocultar spoilers de episodios no vistos';
	@override String get hideSpoilersDescription => 'Desenfocar miniaturas y descripciones de episodios no vistos';
	@override String get playerBackend => 'Motor de reproducción';
	@override String get playerBackendDescription => 'mpv reproduce más formatos y ofrece más funciones — recomendado. ExoPlayer ayuda si la reproducción falla o se entrecorta en este dispositivo.';
	@override String get exoPlayer => 'ExoPlayer';
	@override String get mpv => 'mpv';
	@override String get hardwareDecoding => 'Decodificación por hardware';
	@override String get hardwareDecodingDescription => 'Usar aceleración por hardware cuando esté disponible';
	@override String get playbackBuffer => 'Búfer de reproducción';
	@override String get playbackBufferAuto => 'Automático (recomendado)';
	@override String get playbackBufferLarge => 'Grande';
	@override String get playbackBufferExtraLarge => 'Extra grande';
	@override String get playbackBufferDescription => 'Almacena más en búfer para conexiones inestables. También limitado por el tamaño del búfer.';
	@override String get defaultQualityTitle => 'Calidad predeterminada';
	@override String get streamingQualityOriginalHint => 'Reproduce el archivo tal como está guardado — la mejor calidad, usa más ancho de banda';
	@override String get cellularQualityTitle => 'Calidad predeterminada en datos móviles';
	@override String get cellularQualitySameAsDefault => 'Igual que la calidad predeterminada';
	@override String get directPlayCoveredQuality => 'Reproducir videos más pequeños en calidad original';
	@override String get directPlayCoveredQualityDescription => 'Reproducir directamente los videos que ya están dentro del límite de calidad en lugar de transcodificarlos';
	@override String get videoCodecs => 'Códecs de video';
	@override String get videoCodecsDescription => 'El servidor transcodifica los códecs no marcados';
	@override String get videoCodecsAlwaysAccepted => 'Siempre aceptado';
	@override String get musicQualityTitle => 'Calidad de música';
	@override String get subtitleStyling => 'Estilo de subtítulos';
	@override String get subtitleStylingDescription => 'Personalizar la apariencia de los subtítulos';
	@override String get smallSkipDuration => 'Salto pequeño';
	@override String get largeSkipDuration => 'Salto grande';
	@override String get rewindOnResume => 'Rebobinar al reanudar';
	@override String secondsUnit({required Object seconds}) => '${seconds} segundos';
	@override String get defaultSleepTimer => 'Temporizador de apagado';
	@override String get automaticPauseScreen => 'Pantalla de pausa automática';
	@override String get pauseAdaptive => 'Adaptativa';
	@override String get pauseMinimal => 'Minimalista';
	@override String get cinematicPauseScreen => 'Pantalla de pausa cinematográfica';
	@override String get cinematicPauseScreenDescription => 'Mostrar detalles del título al pausar en el televisor';
	@override String minutesUnit({required Object minutes}) => '${minutes} minutos';
	@override String get rememberTrackSelections => 'Recordar selección de pistas por serie/película';
	@override String get rememberTrackSelectionsDescription => 'Recordar opciones de audio y subtítulos por título';
	@override String get rememberTrackSelectionsBackendRule => 'Plex guarda cada elección en el servidor por archivo; Jellyfin también activa «Recordar selecciones» de la cuenta; Emby no es compatible';
	@override String get followServerTrackSelections => 'Usar la selección de pistas del servidor por episodio';
	@override String get followServerTrackSelectionsDescription => 'Al cambiar de episodio, aplicar el audio y los subtítulos seleccionados en el servidor en lugar de mantener la elección actual';
	@override String get resumeMusicOnLaunch => 'Recordar la sesión de música';
	@override String get resumeMusicOnLaunchDescription => 'Al iniciar la aplicación, reabrir la última canción en pausa donde se quedó';
	@override String get showChapterMarkersOnTimeline => 'Mostrar marcadores de capítulos en la barra de progreso';
	@override String get showChapterMarkersOnTimelineDescription => 'Dividir la barra de progreso en los límites de capítulos';
	@override String get specialsOrdering => 'Especiales en orden de episodios';
	@override String get specialsOrderingDescription => 'Dónde se reproducen los especiales en el orden de visualización de una serie';
	@override String get specialsOrderingServer => 'Seguir orden del servidor';
	@override String get specialsOrderingAirDate => 'Intercalar por fecha de emisión';
	@override String get specialsOrderingLast => 'Después de las temporadas normales';
	@override String get clickVideoTogglesPlayback => 'Clic en el video para reproducir/pausar';
	@override String get clickVideoTogglesPlaybackDescription => 'Haz clic en el video para reproducir/pausar en vez de mostrar controles.';
	@override String get videoPlayerControls => 'Controles del reproductor de video';
	@override String get keyboardShortcuts => 'Atajos de teclado';
	@override String get keyboardShortcutsDescription => 'Personalizar los atajos de teclado';
	@override String get videoPlayerNavigation => 'Navegación del reproductor de video';
	@override String get videoPlayerNavigationDescription => 'Usar las teclas de flecha para navegar por los controles del reproductor';
	@override String get watchTogetherRelay => 'Servidor de retransmisión de Ver juntos';
	@override String get watchTogetherRelayDescription => 'Relés públicos de Open Watch Party salvo que uses los tuyos';
	@override String get watchTogetherRelayHint => 'https://mi-relay.ejemplo.com';
	@override String get watchTogetherRelayInvalid => 'Introduce una URL base HTTP o HTTPS válida para el servidor de retransmisión.';
	@override String get crashReporting => 'Informes de errores';
	@override String get crashReportingDescription => 'Enviar informes de errores para mejorar la aplicación';
	@override String get debugLogging => 'Registro de depuración';
	@override String get debugLoggingDescription => 'Habilitar registros detallados para solucionar problemas';
	@override String get viewLogs => 'Ver registros';
	@override String get viewLogsDescription => 'Ver los registros de la aplicación';
	@override String get clearImageCache => 'Vaciar caché de imágenes';
	@override String get clearImageCacheDescription => 'Borra las carátulas y miniaturas guardadas en caché. Las imágenes pueden tardar más en cargar hasta que se descarguen de nuevo.';
	@override String get clearImageCacheSuccess => 'Caché de imágenes vaciada correctamente';
	@override String get resetSettings => 'Restablecer configuración';
	@override String get resetSettingsDescription => 'Restaurar ajustes predeterminados. No se puede deshacer.';
	@override String get resetSettingsSuccess => 'Configuración restablecida con éxito';
	@override String get backup => 'Copia de seguridad';
	@override String get exportSettings => 'Exportar configuración';
	@override String get exportSettingsDescription => 'Guardar tus preferencias en un archivo';
	@override String get exportSettingsSuccess => 'Configuración exportada';
	@override String get importSettings => 'Importar configuración';
	@override String get importSettingsDescription => 'Restaurar preferencias desde un archivo';
	@override String get importSettingsConfirm => 'Esto reemplazará tu configuración actual. ¿Continuar?';
	@override String get importSettingsSuccess => 'Configuración importada';
	@override String get importSettingsInvalidFile => 'Este archivo no es una exportación válida de Luroka';
	@override String get importSettingsNoUser => 'Inicia sesión antes de importar la configuración';
	@override String get shortcutsReset => 'Atajos restablecidos a los valores predeterminados';
	@override String get resetShortcutsConfirm => 'Esto reemplazará tus atajos personalizados por los predeterminados. ¿Continuar?';
	@override String get about => 'Acerca de';
	@override String get aboutDescription => 'Información de la aplicación y licencias';
	@override String get updates => 'Actualizaciones';
	@override String get updateAvailable => 'Actualización disponible';
	@override String get checkForUpdates => 'Buscar actualizaciones';
	@override String get autoCheckUpdatesOnStartup => 'Buscar actualizaciones automáticamente al iniciar';
	@override String get autoCheckUpdatesOnStartupDescription => 'Avisar al iniciar si hay una actualización disponible';
	@override String get validationErrorEnterNumber => 'Introduce un número válido';
	@override String validationErrorDuration({required Object min, required Object max, required Object unit}) => 'La duración debe estar entre ${min} y ${max} ${unit}';
	@override String shortcutAlreadyAssigned({required Object action}) => 'El atajo ya está asignado a ${action}';
	@override String shortcutUpdated({required Object action}) => 'Atajo actualizado para ${action}';
	@override String get saveFailed => 'No se pudieron guardar los cambios. Inténtalo de nuevo.';
	@override String get autoPlayAndSkip => 'Reproducción automática y saltos';
	@override String get autoPlayNextEpisode => 'Reproducción automática del siguiente episodio';
	@override String get autoPlayNextEpisodeDescription => 'Iniciar automáticamente el siguiente episodio cuando termine el actual';
	@override String get shuffleStartsFromBeginning => 'La reproducción aleatoria empieza desde el principio';
	@override String get shuffleStartsFromBeginningDescription => 'Empezar cada episodio desde el principio en reproducción aleatoria en lugar de reanudarlo';
	@override String get playNextCountdown => 'Cuenta atrás para el siguiente episodio';
	@override String get playNextCountdownImmediate => 'Reproducir de inmediato';
	@override String get skipIntroMode => 'Saltar intro';
	@override String get skipIntroModeOffDescription => 'Reproducir las intros normalmente sin botón de salto';
	@override String get skipIntroModeButtonDescription => 'Mostrar un botón de salto cuando empiece una intro';
	@override String get skipIntroModeAutoDescription => 'Saltar las intros automáticamente tras el retraso indicado abajo';
	@override String get skipCreditsMode => 'Saltar créditos';
	@override String get skipCreditsModeOffDescription => 'Reproducir los créditos normalmente sin botón de salto';
	@override String get skipCreditsModeButtonDescription => 'Mostrar un botón de salto cuando empiecen los créditos';
	@override String get skipCreditsModeAutoDescription => 'Saltar los créditos automáticamente y reproducir el siguiente episodio';
	@override String get skipMarkerModeOff => 'Desactivado';
	@override String get skipMarkerModeButton => 'Mostrar botón';
	@override String get skipMarkerModeAuto => 'Automático';
	@override String get forceSkipMarkerFallback => 'Forzar marcadores alternativos';
	@override String get forceSkipMarkerFallbackDescription => 'Usar patrones de títulos de capítulos aunque Plex tenga marcadores';
	@override String get autoSkipDelay => 'Retraso del salto automático';
	@override String autoSkipDelayDescription({required Object seconds}) => 'Esperar ${seconds} segundos antes de saltar automáticamente';
	@override String get introPattern => 'Patrón de marcador de introducción';
	@override String get introPatternDescription => 'Expresión regular para reconocer marcadores de introducción en los títulos de los capítulos';
	@override String get creditsPattern => 'Patrón de marcador de créditos';
	@override String get creditsPatternDescription => 'Expresión regular para reconocer marcadores de créditos en los títulos de los capítulos';
	@override String get invalidRegex => 'Expresión regular no válida';
	@override String get regex => 'Expresión regular';
	@override String get downloads => 'Descargas';
	@override String get downloadLocationDescription => 'Elegir dónde almacenar el contenido descargado';
	@override String get downloadLocationDefault => 'Predeterminado (almacenamiento de la aplicación)';
	@override String get downloadLocationCustom => 'Ubicación personalizada';
	@override String get selectFolder => 'Seleccionar carpeta';
	@override String get resetToDefault => 'Restablecer al predeterminado';
	@override String currentPath({required Object path}) => 'Actual: ${path}';
	@override String get downloadLocationChanged => 'Ubicación de descarga cambiada';
	@override String get downloadLocationReset => 'Ubicación de descarga restablecida al predeterminado';
	@override String get downloadLocationInvalid => 'La carpeta seleccionada no tiene permisos de escritura';
	@override String get downloadLocationPickerUnavailable => 'La selección de carpetas no está disponible en este dispositivo';
	@override String get downloadOnWifiOnly => 'Descargar solo con WiFi';
	@override String get downloadOnWifiOnlyDescription => 'Evitar descargas cuando se usan datos móviles';
	@override String get downloadWifiScope => 'Se aplica a todos los perfiles y descargas en este dispositivo.';
	@override String get autoRemoveWatchedDownloads => 'Eliminar descargas vistas automáticamente';
	@override String get autoRemoveWatchedDownloadsDescription => 'Eliminar automáticamente descargas vistas';
	@override String get cellularDownloadBlocked => 'Las descargas están bloqueadas en red móvil. Usa WiFi o cambia el ajuste.';
	@override String get maxVolume => 'Volumen máximo';
	@override String get maxVolumeDescription => 'Permitir aumento de volumen por encima del 100% para medios con sonido bajo';
	@override String maxVolumePercent({required Object percent}) => '${percent}%';
	@override String get discordRichPresence => 'Presencia de Discord';
	@override String get discordRichPresenceDescription => 'Mostrar lo que estás viendo en Discord';
	@override String get services => 'Servicios';
	@override String get servicesDescription => 'Conecta Trakt, MyAnimeList, Seerr y más';
	@override String get manageLibrariesDescription => 'Reordena y oculta bibliotecas';
	@override String get companionRemoteServer => 'Servidor de control remoto';
	@override String get companionRemoteServerDescription => 'Permitir que dispositivos móviles en tu red controlen esta aplicación';
	@override String get companionRemoteServerStartFailed => 'No se pudo iniciar el servidor de control remoto';
	@override String get companionRemoteServerStopFailed => 'No se pudo detener el servidor de control remoto';
	@override String get autoPip => 'Imagen en imagen automática';
	@override String get autoPipDescription => 'Activar automáticamente el modo de imagen en imagen al salir de la aplicación durante la reproducción';
	@override String get matchContentFrameRate => 'Ajustar frecuencia de actualización';
	@override String get matchContentFrameRateDescription => 'Ajustar la frecuencia de pantalla al contenido de video';
	@override String get matchContentResolution => 'Ajustar a la resolución del contenido';
	@override String get matchContentResolutionDescription => 'Cambia la pantalla a la resolución nativa del vídeo para que tu televisor se encargue del escalado. Los menús y los subtítulos también se escalan durante la reproducción';
	@override String get matchRefreshRate => 'Ajustar frecuencia de refresco';
	@override String get matchRefreshRateDescription => 'Ajustar la frecuencia de pantalla en pantalla completa';
	@override String get matchDynamicRange => 'Ajustar rango dinámico';
	@override String get matchDynamicRangeDescription => 'Activar HDR para contenido HDR y luego volver a SDR';
	@override String get displaySwitchDelay => 'Retraso de cambio de pantalla';
	@override String get tunneledPlayback => 'Reproducción tunelizada';
	@override String get tunneledPlaybackDescription => 'Usar tunelización de video. Desactívala si HDR muestra video negro o el movimiento se entrecorta.';
	@override String get audioPassthrough => 'Transferencia directa de audio';
	@override String get audioPassthroughDescription => 'Envía el audio Dolby/DTS a tu receptor o TV sin recodificar, conservando el sonido envolvente. Desactívala si no tienes sonido.';
	@override String get audioPassthroughDescriptionApple => 'Usa el decodificador Dolby nativo de Apple para Dolby Digital Plus, incluido Atmos. DTS y TrueHD se siguen reproduciendo como PCM multicanal. Desactívalo si no tienes sonido.';
	@override String get audioPassthroughDescriptionAppleSpatial => 'Usa el decodificador Dolby nativo de Apple para Dolby Digital Plus, incluido Atmos. En iOS, iPadOS y tvOS 26 o posterior, TrueHD Atmos y DTS:X se reproducen como audio espacial. Otras pistas DTS y TrueHD se reproducen como PCM multicanal. Desactívalo si no tienes sonido.';
	@override String get audioPassthroughOverriddenByNormalization => 'Desactivada mientras la normalización de volumen esté activada';
	@override String get audioChannelLimit => 'Canales de audio';
	@override String get audioChannelLimitDescription => 'Mezcla el audio decodificado para altavoces, auriculares o configuraciones HDMI que no pueden reproducir todos los canales';
	@override String get audioChannelLimitOriginal => 'Original';
	@override String get audioChannelLimitOriginalDescription => 'Reproducir todos los canales de la pista';
	@override String get audioChannelLimitSurround51 => 'Hasta 5.1';
	@override String get audioChannelLimitSurround51Description => 'Convierte 7.1 a 5.1 para TVs y receptores que solo aceptan PCM 5.1. El passthrough no se ve afectado.';
	@override String get audioChannelLimitStereo => 'Estéreo';
	@override String get audioChannelLimitStereoDescription => 'Mezcla a dos canales para altavoces estéreo o auriculares. Desactiva el passthrough.';
	@override String get downmixCenterBoost => 'Realce del canal central';
	@override String downmixCenterBoostValue({required Object db}) => '${db} dB';
	@override String get downmixCenterBoostLabel => 'Realce (dB)';
	@override String get downmixCenterBoostShort => 'dB';
	@override String get audioDownmixNormalize => 'Normalizar volumen al mezclar';
	@override String get audioDownmixNormalizeDescription => 'Reduce la mezcla para evitar saturación. Desactívalo para mantener el volumen original (puede distorsionar escenas fuertes).';
	@override String get dvConversionMode => 'Conversión de Dolby Vision';
	@override String get dvConversionModeDescription => 'Elige cómo se gestionan los archivos Dolby Vision de perfil 7.';
	@override String get dvConversionAuto => 'Automático';
	@override String get dvConversionNative => 'Nativo / desactivado';
	@override String get dvConversionDv81 => 'P7 → P8.1';
	@override String get dvConversionHevcStrip => 'P7 → HEVC';
	@override String get dvConversionAutoDescription => 'Usar la detección de capacidades del dispositivo y el comportamiento alternativo normal';
	@override String get dvConversionNativeDescription => 'Forzar DV7 nativo y suprimir el reintento de conversión DV';
	@override String get dvConversionDv81Description => 'Forzar la conversión de RPU en línea al perfil 8.1 de Dolby Vision';
	@override String get dvConversionHevcStripDescription => 'Eliminar las capas RPU/EL de Dolby Vision y presentar HEVC convencional';
	@override String get disableDolbyVision => 'Desactivar Dolby Vision';
	@override String get disableDolbyVisionDescription => 'Reproducir la capa HDR10 o HLG del archivo en lugar de Dolby Vision, si la tiene';
	@override String get hdrSdrConversion => 'Conversión de HDR a SDR';
	@override String get hdrSdrConversionDescription => 'Elige qué convierte el vídeo HDR cuando la pantalla no puede mostrar HDR.';
	@override String get hdrSdrConversionAuto => 'Automático';
	@override String get hdrSdrConversionAutoDescription => 'Dispositivo en Android 9 y posteriores, reproductor en versiones anteriores';
	@override String get hdrSdrConversionDevice => 'Dispositivo';
	@override String get hdrSdrConversionDeviceDescription => 'El hardware de vídeo del dispositivo realiza la conversión. Lo más rápido, pero los colores dependen del dispositivo';
	@override String get hdrSdrConversionPlayer => 'Reproductor';
	@override String get hdrSdrConversionPlayerDescription => 'El reproductor realiza la conversión. Colores uniformes, pero el 4K puede ir a tirones en TV boxes de gama baja';
	@override String get deinterlace => 'Desentrelazado';
	@override String get deinterlaceDescription => 'Elimina los artefactos de peine del video entrelazado (solo reproductor mpv)';
	@override String get deinterlaceOff => 'Desactivado';
	@override String get deinterlaceOffDescription => 'Muestra el vídeo entrelazado tal como se decodifica';
	@override String get deinterlaceVideo => 'Vídeo';
	@override String get deinterlaceVideoDescription => 'Convierte cada campo en un fotograma completo. Para vídeo grabado para TV, como deportes, noticias y conciertos';
	@override String get deinterlaceFilm => 'Cine';
	@override String get deinterlaceFilmDescription => 'Restaura los fotogramas originales de cine y animación telecinados a 29,97 fps, común en DVDs NTSC. El vídeo grabado para TV titila. Live TV usa Vídeo';
	@override String get requireProfileSelectionOnOpen => 'Pedir perfil al abrir la aplicación';
	@override String get requireProfileSelectionOnOpenDescription => 'Mostrar selección de perfil cada vez que se abre la aplicación';
	@override String get forceTvMode => 'Forzar modo TV';
	@override String get forceTvModeKeepTitle => '¿Conservar el diseño TV?';
	@override String forceTvModeKeepBody({required Object seconds}) => 'El diseño TV está pensado para mandos a distancia. Revirtiendo al diseño normal en ${seconds} s.';
	@override String get forceTvModeKeepConfirm => 'Conservar diseño TV';
	@override String get forceTvModeReverted => 'Diseño TV revertido';
	@override String get forceTvModeDescription => 'Forzar diseño TV. Para dispositivos que no lo detectan. Requiere reinicio.';
	@override String get classicDesktopLayout => 'Diseño de escritorio clásico';
	@override String get classicDesktopLayoutDescription => 'Usar el diseño de escritorio con navegación lateral en lugar del diseño de TV';
	@override String get startInFullscreen => 'Iniciar en pantalla completa';
	@override String get startInFullscreenDescription => 'Abrir Luroka en modo pantalla completa al iniciar';
	@override String get exitFullscreenOnPlayerClose => 'Salir de pantalla completa al cerrar el reproductor';
	@override String get exitFullscreenOnPlayerCloseDescription => 'Salir automáticamente del modo de pantalla completa al cerrar el reproductor de video';
	@override String get autoHidePerformanceOverlay => 'Ocultar superposición de rendimiento automáticamente';
	@override String get autoHidePerformanceOverlayDescription => 'Desvanecer la superposición de rendimiento con los controles de reproducción';
	@override String get showNavBarLabels => 'Mostrar etiquetas de la barra de navegación';
	@override String get showNavBarLabelsDescription => 'Mostrar etiquetas de texto bajo los iconos de la barra de navegación';
	@override String get startupSection => 'Sección de inicio';
	@override String get showExploreTab => 'Mostrar pestaña Explorar';
	@override String get showExploreTabDescription => 'Muestra la pestaña Explorar con contenido de Plex Discover y servicios de seguimiento conectados';
	@override String get liveTvDefaultFavorites => 'Canales favoritos por defecto';
	@override String get liveTvDefaultFavoritesDescription => 'Mostrar solo canales favoritos al abrir TV en vivo';
	@override String get general => 'General';
	@override String get generalDescription => 'Idioma, inicio y comportamiento de la ventana';
	@override String get languageAndRegion => 'Idioma y región';
	@override String get startup => 'Inicio';
	@override String get display => 'Pantalla';
	@override String get libraryAndCards => 'Biblioteca y tarjetas';
	@override String get homeScreen => 'Pantalla de inicio';
	@override String get navigation => 'Navegación';
	@override String get window => 'Ventana';
	@override String get liveTv => 'TV en vivo';
	@override String get player => 'Reproductor';
	@override String get videoAndDisplay => 'Video y pantalla';
	@override String get audio => 'Audio';
	@override String get quality => 'Calidad';
	@override String get subtitles => 'Subtítulos';
	@override String get seekAndTiming => 'Desplazamiento y tiempos';
	@override String get behavior => 'Comportamiento';
	@override String get gestures => 'Gestos';
	@override String get gestureBrightnessSwipe => 'Gesto de brillo';
	@override String get gestureBrightnessSwipeDescription => 'Desliza hacia arriba o abajo en el borde izquierdo para ajustar el brillo';
	@override String get gestureVolumeSwipe => 'Gesto de volumen';
	@override String get gestureVolumeSwipeDescription => 'Desliza hacia arriba o abajo en el borde derecho para ajustar el volumen';
	@override String get gesturePinchToZoom => 'Pellizcar para hacer zoom';
	@override String get gesturePinchToZoomDescription => 'Pellizca el video para acercar o alejar';
	@override String get rememberBrightnessLevel => 'Recordar nivel de brillo';
	@override String get rememberBrightnessLevelDescription => 'Iniciar la reproducción con el brillo establecido por el último deslizamiento';
	@override String get controls => 'Controles';
	@override String get rememberPlayerChanges => 'Recordar cambios del reproductor';
	@override String get rememberPlayerChangesDescription => 'Dónde se guarda y se vuelve a aplicar un cambio realizado durante la reproducción';
	@override String get scopePlaybackSpeed => 'Velocidad de reproducción';
	@override String get scopeShaderPreset => 'Preajuste de sombreado';
	@override String get scopeAspectRatio => 'Relación de aspecto';
	@override String get scopeSyncOffsets => 'Sincronización de audio y subtítulos';
	@override String get playerScopeOff => 'No guardar';
	@override String get playerScopeGlobal => 'En todas partes';
	@override String get playerScopeLibrary => 'Por biblioteca';
	@override String get playerScopeTitle => 'Por serie o película';
	@override String get exportDialogTitle => 'Exportar ajustes de Luroka';
	@override String get velvetHourTheme => 'Velvet Hour';
	@override String get backdropBrightness => 'Brillo del fondo';
	@override String get backdropBrightnessDescription => 'Ajusta el sombreado sobre la pantalla de inicio y la imagen del título. El valor predeterminado es 100 %.';
	@override String get showEarlyNextEpisode => 'Mostrar «A continuación» antes de que termine un episodio';
	@override String get showEarlyNextEpisodeDescription => 'Mostrar el siguiente episodio durante los créditos o en los últimos 30 segundos.';
}

// Path: themeEditor
class _Translations$themeEditor$es extends Translations$themeEditor$en {
	_Translations$themeEditor$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get builtIn => 'Integrados';
	@override String get presets => 'Preajustes';
	@override String get custom => 'Personalizado';
	@override String get customEmpty => 'Aún sin crear';
	@override String get editCustom => 'Editar tema personalizado';
	@override String get editCustomDescription => 'Elige cada color tú mismo';
	@override String get locked => 'Desbloquear con Supporter';
	@override String get savedLocked => 'Guardado — se desbloquea con Supporter';
	@override String get title => 'Tema personalizado';
	@override String get startFrom => 'Empezar desde';
	@override String get startFromDescription => 'Copiar todos los colores de otro tema';
	@override String get colors => 'Colores';
	@override String get preview => 'Vista previa';
	@override late final _Translations$themeEditor$slots$es slots = _Translations$themeEditor$slots$es._(_root);
	@override String get opacity => 'Opacidad';
	@override String get hexHint => '#RRGGBB o #AARRGGBB';
	@override String get fromOtherThemes => 'De otros temas';
	@override String swatchLabel({required Object theme, required Object color}) => '${theme} ${color}';
	@override late final _Translations$themeEditor$contrast$es contrast = _Translations$themeEditor$contrast$es._(_root);
	@override String lowContrast({required Object pair, required Object ratio, required Object minimum}) => '${pair}: ${ratio}:1, por debajo del recomendado ${minimum}:1';
	@override String get discardTitle => '¿Descartar cambios?';
	@override String get discardMessage => 'Se perderán tus cambios de color sin guardar.';
	@override String get discard => 'Descartar';
	@override String previewCardTitle({required Object number}) => 'Episodio ${number}';
	@override String previewCardSubtitle({required Object minutes}) => 'Quedan ${minutes} min';
	@override String get previewSwitch => 'Reproducción automática';
	@override String get previewMutedText => 'El texto secundario se ve así';
}

// Path: seriesBrowser
class _Translations$seriesBrowser$es extends Translations$seriesBrowser$en {
	_Translations$seriesBrowser$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get oneEpisode => '1 episodio';
	@override String watchedCount({required Object count}) => '${count} vistos';
	@override String episodeCount({required Object count}) => '${count} episodios';
	@override String episodesFor({required Object season}) => '${season} · Episodios';
	@override String get enterHint => 'Seleccionar: abrir temporada · ↓: episodios';
}

// Path: titlePage
class _Translations$titlePage$es extends Translations$titlePage$en {
	_Translations$titlePage$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get genre => 'Género';
	@override String remaining({required Object time}) => 'Quedan ${time}';
	@override String continueEpisode({required Object season, required Object episode}) => 'Continuar T${season} E${episode}';
	@override String get watchlist => 'Lista';
	@override String get more => 'Más';
}

// Path: tvMenus
class _Translations$tvMenus$es extends Translations$tvMenus$en {
	_Translations$tvMenus$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get appearanceDescription => 'Tema, márgenes de pantalla y pósteres';
}

// Path: lurokaPlayer
class _Translations$lurokaPlayer$es extends Translations$lurokaPlayer$en {
	_Translations$lurokaPlayer$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ajustes del reproductor';
	@override String get watch => 'Ver';
	@override String get watchDescription => 'Marca el ritmo, relájate y decide qué se reproduce después.';
	@override String get picture => 'Ajustes de imagen';
	@override String get pictureDescription => 'Zoom, HDR y procesamiento de vídeo';
	@override String get sound => 'Audio y subtítulos';
	@override String get audioSettings => 'Ajustes de audio';
	@override String get soundDescription => 'Sincronización, volumen y salida de audio';
	@override String get chooseTracks => 'Elige idiomas y pistas de subtítulos';
	@override String get tools => 'Avanzado';
	@override String get toolsDescription => 'Información y diagnóstico de reproducción';
	@override String get preferences => 'Preferencias de reproducción';
	@override String get preferencesDescription => 'Tu cine, tus valores predeterminados. Empieza con sonido y subtítulos, luego ajusta el streaming y tu pantalla.';
	@override String get streamPreferences => 'Calidad de streaming';
	@override String get displayPreferences => 'Pantalla';
	@override String get enginePreferences => 'Opciones avanzadas del reproductor';
	@override String get seekPreferences => 'Salto';
	@override String get watchPreferences => 'Reproducción automática y salto';
	@override String get rememberPreferences => 'Recordar preferencias';
}

// Path: lurokaSettings
class _Translations$lurokaSettings$es extends Translations$lurokaSettings$en {
	_Translations$lurokaSettings$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get quickSetup => 'Configuración rápida';
	@override String get quickSetupDescription => 'Empieza con lo esencial: navegación TV más fluida, un ajuste cómodo de pantalla, tu diseño de inicio y preferencias de reproducción.';
	@override String get experience => 'Tu experiencia';
	@override String get experienceDescription => 'Haz que Luroka se sienta bien: aspecto, idiomas, reproducción, bibliotecas y tiempo de pantalla.';
	@override String get remoteHint => '↑ ↓ Explorar categorías  ·  → / Seleccionar Abrir opciones  ·  ← Volver a categorías';
}

// Path: playerChrome
class _Translations$playerChrome$es extends Translations$playerChrome$en {
	_Translations$playerChrome$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get browse => 'Capítulos y cola';
	@override String get backToPlayback => 'Volver a la reproducción';
	@override String get nowPlaying => 'REPRODUCIENDO';
	@override String get options => 'OPCIONES DEL REPRODUCTOR';
}

// Path: tvLayout
class _Translations$tvLayout$es extends Translations$tvLayout$en {
	_Translations$tvLayout$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get screenMargins => 'Márgenes de pantalla TV';
	@override String get screenMarginsDescription => 'Reduce los bordes de la app si tu TV corta parte de la imagen';
	@override String get screenMarginsDefault => '0 % (predeterminado)';
}

// Path: studios
class _Translations$studios$es extends Translations$studios$en {
	_Translations$studios$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String exploreStudio({required Object name}) => 'Explorar ${name}';
	@override String get browseStudio => 'Explorar estudio';
	@override String get checkingCopies => 'Consultando otras bibliotecas... Elija una copia conocida en cualquier momento.';
	@override String get incompleteCopies => 'Algunas bibliotecas no se pudieron verificar. Elija una copia conocida o cancele y vuelva a intentarlo.';
	@override String get partialFavorites => 'Algunos favoritos no se pudieron cargar. Seleccione Actualizar para volver a intentarlo.';
	@override String get copyLookupFailedTitle => 'No se pudieron verificar todas las copias';
	@override String get copyLookupFailedMessage => 'Algunas bibliotecas no respondieron. Puedes abrir una de las copias ya encontradas o cancelar y volver a intentarlo.';
	@override String get openKnownCopies => 'Mostrar copias conocidas';
	@override String get browseAll => 'Explorar todo';
	@override String titleCount({required Object count}) => '${count} títulos';
	@override String get topRated => 'Mejor valorados';
	@override String get mostWatched => 'Lo más visto en tu biblioteca';
	@override String get collection => 'COLECCIÓN DEL ESTUDIO';
	@override String loadedTitles({required Object count}) => '${count} títulos cargados';
	@override String get sort => 'Ordenar títulos';
	@override String get sortTitleAscending => 'Título A–Z';
	@override String get sortTitleDescending => 'Título Z–A';
	@override String get sortNewest => 'Estreno más reciente';
	@override String get sortOldest => 'Estreno más antiguo';
	@override String get sortAdded => 'Añadido recientemente';
	@override String get sortEpisodeAdded => 'Episodio añadido recientemente';
	@override String get sortRating => 'Mejor valorados';
	@override String get title => 'Explorar por estudio';
	@override String get all => 'Todos';
	@override String get movies => 'Películas';
	@override String get shows => 'Series';
	@override String get loadMore => 'Cargar más títulos';
	@override String get empty => 'No hay títulos coincidentes en tus bibliotecas visibles actualmente.';
	@override String get retry => 'No se pudieron cargar más títulos — selecciona para reintentar';
	@override String get description => 'Explora películas y series de este estudio en tus bibliotecas.';
}

// Path: dashboard
class _Translations$dashboard$es extends Translations$dashboard$en {
	_Translations$dashboard$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get previousFeature => 'Título destacado anterior';
	@override String get nextFeature => 'Título destacado siguiente';
	@override String get cinemaHome => 'INICIO';
	@override String get episodeFallback => 'Episodio de TV';
	@override String timeLeft({required Object minutes}) => 'Quedan ${minutes} min';
	@override String timeLeftHours({required Object hours, required Object minutes}) => 'Quedan ${hours} h ${minutes} min';
	@override String get spoilerHidden => 'Detalles del episodio ocultos por tu preferencia de spoilers.';
	@override String get synopsisUnavailable => 'Abre Detalles para saber más sobre este título.';
	@override String get yourSpace => 'TU ESPACIO';
	@override String get title => 'Tu cine.';
	@override String get subtitle => 'Retoma una historia o encuentra la siguiente.';
	@override String get featured => 'SELECCIÓN DE LUROKA';
	@override String get jumpBackIn => 'Seguir viendo';
	@override String episodeLabel({required Object season, required Object episode}) => 'T${season} · E${episode}';
	@override String get anotherPick => 'Otra elección';
	@override String get exploreSeries => 'Explorar serie';
	@override String get showFeatured => 'Inicio Destacado';
	@override String get showFeaturedDescription => 'Muestra películas y programas destacados en la parte superior de Inicio.';
}

// Path: lurokaCatalog
class _Translations$lurokaCatalog$es extends Translations$lurokaCatalog$en {
	_Translations$lurokaCatalog$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get aboutPerson => 'BAJO EL FOCO';
	@override String get biographyUnavailable => 'Una biografía no está disponible en este servidor.';
	@override String get filmography => 'Películas y series en tus bibliotecas';
	@override String get recommended => 'Recomendados';
	@override String get browse => 'Todos los títulos';
	@override String get collections => 'Colecciones';
	@override String get browseHint => 'Explora tu catálogo. Da forma a la selección con filtros y ordenación.';
	@override String get recommendedHint => 'Encuentra tu próxima historia';
	@override String get details => 'Detrás de la historia';
}

// Path: referenceDetails
class _Translations$referenceDetails$es extends Translations$referenceDetails$en {
	_Translations$referenceDetails$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get oneEpisodeLeft => 'Queda 1 episodio';
	@override String get playAll => 'Reproducir todo';
	@override String get present => 'Presente';
	@override String get continuing => 'En emisión';
	@override String get upNext => 'A continuación';
	@override String episodesLeft({required Object count}) => 'Quedan ${count} episodios';
}

// Path: lurokaThemes
class _Translations$lurokaThemes$es extends Translations$lurokaThemes$en {
	_Translations$lurokaThemes$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get patina => 'Pátina';
	@override String get afterimage => 'Posimagen';
	@override String get letterpress => 'Imprenta';
	@override String get title => 'Paletas de cine de Luroka';
	@override String get coral => 'Coral';
	@override String get ocean => 'Ocean';
	@override String get jade => 'Jade';
	@override String get amethyst => 'Amethyst';
	@override String get silverScreen => 'Pantalla de plata';
	@override String get blackCherry => 'Cereza negra';
	@override String get darkThemes => 'Al anochecer';
	@override String get lightThemes => 'Luz del día';
	@override String get moreThemes => 'Más temas';
	@override String get moreThemesDescription => 'Explora paletas adicionales y colores personalizados';
	@override String get obsidian => 'Obsidian';
	@override String get nocturne => 'Nocturno';
	@override String get burgundy => 'Burgundy';
	@override String get slate => 'Slate';
	@override String get espresso => 'Espresso';
	@override String get pearl => 'Pearl';
	@override String get linen => 'Linen';
	@override String get sunrise => 'Amanecer';
	@override String get coastal => 'Costero';
	@override String get latte => 'Latte';
	@override String get sage => 'Sage';
	@override String get lavender => 'Lavender';
}

// Path: customPerformance
class _Translations$customPerformance$es extends Translations$customPerformance$en {
	_Translations$customPerformance$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Rendimiento y efectos';
	@override String get fireStickMode => 'Modo de dispositivo de bajo consumo';
	@override String get description => 'Usa efectos reducidos, fondos estáticos, arte limitado a 720p y una caché de imágenes de 40 MiB. Mientras está activado, anula Efectos visuales; al desactivarlo se restaura tu preferencia de Efectos visuales.';
	@override String get detailsTitle => 'Detalles de rendimiento';
	@override String get details => 'Efectos activos, límite de caché de imágenes y mediciones de rendimiento al navegar';
	@override String get effectsTier => 'Nivel de efectos activo';
	@override String get imageCache => 'Límite de caché de imágenes';
	@override String get measurement => 'Medición de navegación';
	@override String get measureInstructions => 'Inicia una muestra de 20 segundos, vuelve a Inicio y navega con el mando. Regresa aquí para ver los resultados. Repite las mismas acciones con el modo activado y desactivado para comparar. Esto mide el trabajo de la interfaz Flutter, no el rendimiento del decodificador de vídeo.';
	@override String get startSample => 'Iniciar muestra de 20 segundos';
	@override String get stopSample => 'Terminar muestra ahora';
	@override String get sampling => 'Muestreando — vuelve a Inicio y navega. Los resultados se guardan aquí.';
	@override String get frames => 'Frames muestreados';
	@override String get slowFrames => 'Frames sobre el presupuesto';
	@override String get buildP95 => 'Tiempo de construcción de UI (percentil 95)';
	@override String get rasterP95 => 'Tiempo de rasterización (percentil 95)';
	@override String get frameBudget => 'Presupuesto por frame';
	@override String get processMemory => 'Memoria del proceso al terminar la muestra';
	@override String get noFrames => 'No se capturaron frames renderizados. Inicia otra muestra y navega por la app.';
}

// Path: homeLayout
class _Translations$homeLayout$es extends Translations$homeLayout$en {
	_Translations$homeLayout$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get upcomingRestoreHint => 'Puedes recuperar la serie más tarde en Personalizar inicio.';
	@override String get hideUpcoming => 'Ocultar de próximos episodios';
	@override String get hiddenUpcoming => 'Series ocultas de próximos episodios';
	@override String get noHiddenUpcoming => 'No hay series ocultas';
	@override String get manageStudios => 'Elige y pide estudios';
	@override String get manageStudiosDescription => 'Elija qué estudios aparecen para este perfil y organice su orden.';
	@override String get studioUnavailable => 'Solo los estudios que se encuentran en las bibliotecas seleccionadas aparecen en Inicio.';
	@override String get showAllStudios => 'Mostrar todos los estudios';
	@override String get hideAllStudios => 'Ocultar todos los estudios';
	@override String get reorderStudio => 'Cambiar orden de estudio';
	@override String get tvSpotlightStyle => 'Estilo de destacados';
	@override String get immersiveCinema => 'Cine inmersivo';
	@override String get livingSpotlight => 'Destacados dinámicos';
	@override String get landscapeCards => 'Horizontal';
	@override String get posterCards => 'Pósteres';
	@override String get episodeThumbnails => 'Imágenes del episodio en Continuar viendo';
	@override String get episodeThumbnailsDescription => 'Muestre imágenes de episodios en lugar de carteles de series o temporadas en Continuar viendo y Siguiente.';
	@override String get spotlightSource => 'Origen del contenido destacado';
	@override String get spotlightSourceDescription => 'For You utiliza la actividad de visualización de este perfil en este dispositivo, junto con los favoritos y los títulos de la biblioteca.';
	@override String get spotlightForYou => 'Para ti';
	@override String get spotlightForYouDescription => 'Una combinación de lo que estás viendo, favoritos, nuevas incorporaciones y tendencias, utilizando la actividad de visualización de este perfil en este dispositivo.';
	@override String get spotlightTrending => 'Tendencia';
	@override String get spotlightTrendingDescription => 'Películas y programas populares en tus bibliotecas.';
	@override String get spotlightContinue => 'Continuar viendo';
	@override String get spotlightContinueDescription => 'Títulos que has comenzado y episodios que puedes continuar.';
	@override String get spotlightFavorites => 'De tus favoritos';
	@override String get spotlightInspired => 'Inspirado por tu visualización';
	@override String get spotlightNextUp => 'Siguiente';
	@override String get title => 'Personalizar inicio';
	@override String get description => 'Elige el orden y la visibilidad de las filas para este perfil. Selecciona una fila para moverla u ocultarla.';
	@override String get rows => 'Filas de inicio';
	@override String get progressLayout => 'Continuar mirando y siguiente';
	@override String get progressCombined => 'Combinado en una fila';
	@override String get progressSeparate => 'Filas separadas';
	@override String get progressDescription => 'Separe Next Up cuando lo admita el servidor. Otros servidores permanecen combinados.';
	@override String get visible => 'Visible';
	@override String get hidden => 'Oculto';
	@override String get showRow => 'Mostrar fila';
	@override String get hideRow => 'Ocultar fila';
	@override String get moveUp => 'Subir';
	@override String get moveRow => 'Mover fila';
	@override String get moveToTop => 'Mover al principio';
	@override String get moveToBottom => 'Mover al final';
	@override String get undo => 'Deshacer';
	@override String get serverArt => 'Preferir imágenes del servidor';
	@override String get minimal => 'Minimalista';
	@override String get addRow => 'Añadir fila';
	@override String get cardStyle => 'Estilo de tarjeta';
	@override String get rowSearch => 'Buscar una fila';
	@override String get progressHelp => 'Seguir viendo permite retomar películas y episodios sin terminar. A continuación muestra el siguiente episodio de una serie. Puedes verlos juntos o en dos filas.';
	@override String windowDays({required Object count}) => '${count} días';
	@override String get moveDown => 'Bajar';
	@override String get pinnedCollections => 'Colecciones fijadas';
	@override String get pinInstructions => 'Abre el menú de una colección y elige Fijar en inicio. Selecciona aquí una colección fijada para quitar su acceso directo.';
	@override String get pinCollection => 'Fijar en inicio';
	@override String get unpinCollection => 'Quitar de inicio';
	@override String get reset => 'Restaurar filas predeterminadas';
	@override String get resetDescription => '¿Restaurar el orden original de filas y mostrar todas para este perfil? Tus colecciones fijadas se conservan.';
	@override String get saveFailed => 'No se pudo guardar tu diseño de inicio. Inténtalo de nuevo.';
	@override String get emptyHint => 'Puede que haya filas ocultas. Abre Personalizar inicio para mostrarlas de nuevo.';
	@override String get upcomingEpisodes => 'Próximos episodios';
	@override String get upcomingOff => 'Desactivado';
	@override String get upcomingFavorites => 'Favoritos';
	@override String get upcomingWatched => 'Vistos anteriormente';
	@override String get upcomingAll => 'Todos los programas';
	@override String get upcomingBoth => 'Favoritos y vistos anteriormente';
	@override String get upcomingWatchedFavorites => 'Favoritos con progreso de reproducción';
	@override String get upcomingHint => 'Las próximas fechas de emisión se comprueban en segundo plano solo mientras esta fila está habilitada. Los resultados son limitados y es posible que aún no estén disponibles en tu servidor.';
	@override String airDate({required Object date}) => 'Fecha de emisión: ${date}';
}

// Path: screenTime
class _Translations$screenTime$es extends Translations$screenTime$en {
	_Translations$screenTime$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tiempo de pantalla';
	@override String get description => 'Ver el tiempo dedicado a ver vídeo en este perfil';
	@override String get today => 'Hoy';
	@override String get thisWeek => 'Esta semana';
	@override String get thisMonth => 'Este mes';
	@override String get lessThanMinute => '< 1 min';
	@override String minutes({required Object count}) => '${count} min';
	@override String hours({required Object count}) => '${count} h';
	@override String hoursMinutes({required Object hours, required Object minutes}) => '${hours} h ${minutes} min';
}

// Path: activityStats
class _Translations$activityStats$es extends Translations$activityStats$en {
	_Translations$activityStats$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Estadísticas de visionado';
	@override String get period => 'Período';
	@override String get last7Days => '7 días';
	@override String get last30Days => '30 días';
	@override String get last90Days => '90 días';
	@override String get thisYear => 'Año';
	@override String get allTime => 'Todo';
	@override String get heroAllTime => 'Total';
	@override String get heroDailyAverage => 'Media diaria';
	@override String get consistency => 'Constancia';
	@override String get currentStreak => 'Racha actual';
	@override String dayCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n,
		one: '${n} día',
		other: '${n} días',
	);
	@override String get longestStreak => 'Racha más larga';
	@override String get bestDay => 'Mejor día';
	@override String get bestWeek => 'Mejor semana';
	@override String get trendTitle => 'Tiempo de visionado';
	@override String get trendToday => 'Hoy';
	@override String gapDetail({required Object stat, required Object range}) => '${stat} el ${range}';
	@override String get patternsTitle => 'Tus patrones';
	@override String mostlyKind({required Object kind}) => 'Principalmente ${kind}';
	@override String get weekdayTitle => 'Por día de la semana';
	@override String get hoursTitle => 'Por hora del día';
	@override String get amLabel => 'AM';
	@override String get pmLabel => 'PM';
	@override String get kindsTitle => 'Por categoría';
	@override String get kindMovie => 'Películas';
	@override String get kindTv => 'TV';
	@override String get kindLiveTv => 'TV en directo';
	@override String get kindMusic => 'Música';
	@override String get kindOther => 'Otros';
	@override String get topTitlesTitle => 'Más vistos';
	@override String get sessionsTitle => 'Sesiones recientes';
	@override String get recentViewingTitle => 'Visualización reciente';
	@override String get recentViewingHint => 'Tiempo total visto en el periodo seleccionado. Las fechas muestran la última visualización.';
	@override String get showMore => 'Mostrar más';
	@override String get sessionNoTitle => 'Reproducción sin identificar';
	@override String get emptyTitle => 'Aún nada por aquí';
	@override String get emptyBody => 'Ve algo y tus estadísticas se irán construyendo aquí.';
	@override String get noDataInPeriod => 'No se registró reproducción en este período.';
	@override String get overview => 'Descripción general';
	@override String get history => 'Historial';
	@override String get patternsTab => 'Patrones';
	@override String get gettingStarted => 'La actividad acaba de empezar. Los patrones de visualización aparecerán después de unos días de actividad.';
	@override String get monthlyRecap => 'Resumen mensual';
	@override String get measurementHint => 'El tiempo refleja la reproducción registrada, no los títulos completados.';
	@override String get ledgerScope => 'La actividad procede del registro de reproducciones local de Luroka de este perfil. No se incluyen el historial de visualizaciones del servidor ni las reproducciones en otras aplicaciones.';
	@override String get watchedPeriod => 'Visto en este periodo';
	@override String get activeDays => 'Días activos';
	@override String get dailyAverage => 'Media diaria';
	@override String get previousPeriod => 'Periodo anterior';
	@override String get insufficientHistory => 'No hay suficiente historial';
	@override String get drillDown => 'Ver la actividad de estas fechas';
	@override String get searchHistory => 'Buscar en el historial de visualizaciones';
	@override String get allKinds => 'Todo';
	@override String get moviesFilter => 'Películas';
	@override String get episodesFilter => 'Episodios';
	@override String get datesFilter => 'Fechas';
	@override String get clearDates => 'Borrar fechas';
	@override String get noMatches => 'Ninguna visualización coincide con estos filtros.';
	@override String get allHistory => 'Ver todo el historial';
	@override String get historyError => 'No se ha podido cargar el historial. Inténtalo de nuevo.';
	@override String titlesPlayed({required Object count}) => '${count} títulos reproducidos · episodios contabilizados por separado';
	@override String monthWatched({required Object duration}) => '${duration} visto este mes';
	@override String lifetimeSummary({required Object total, required Object average}) => 'Desde siempre: ${total} · Media diaria: ${average}';
	@override String chartScale({required Object duration}) => 'Escala: 0 – ${duration}';
	@override String get titlesPlayedLabel => 'Títulos reproducidos';
	@override String get playedHint => 'Los episodios cuentan por separado. El tiempo de reproducción no indica la finalización.';
}

// Path: search
class _Translations$search$es extends Translations$search$en {
	_Translations$search$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get bestMatch => 'Mejor coincidencia';
	@override String get voice => 'Búsqueda por voz';
	@override String get hint => 'Buscar películas, series, música...';
	@override String get tryDifferentTerm => 'Prueba con un término de búsqueda diferente';
	@override String get searchYourMedia => 'Busca en tu contenido';
	@override String get enterTitleActorOrKeyword => 'Introduce un título, actor o palabra clave';
	@override String get people => 'Personas';
	@override String get recentSearches => 'Búsquedas recientes';
	@override String get clearHistory => 'Borrar historial';
}

// Path: hotkeys
class _Translations$hotkeys$es extends Translations$hotkeys$en {
	_Translations$hotkeys$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String setShortcutFor({required Object actionName}) => 'Establecer atajo para ${actionName}';
	@override String get clearShortcut => 'Borrar atajo';
	@override String get noShortcutSet => 'Sin atajo asignado';
	@override String get currentShortcut => 'Atajo actual:';
	@override String get pressToRecord => 'Seleccionar para grabar un atajo';
	@override String get recordingShortcut => 'Pulsa el atajo ahora';
	@override late final _Translations$hotkeys$actions$es actions = _Translations$hotkeys$actions$es._(_root);
}

// Path: fileInfo
class _Translations$fileInfo$es extends Translations$fileInfo$en {
	_Translations$fileInfo$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Información del archivo';
	@override String get overview => 'Resumen';
	@override String get video => 'Video';
	@override String get audio => 'Audio';
	@override String get subtitles => 'Subtítulos';
	@override String get images => 'Imágenes incrustadas';
	@override String get dataStreams => 'Flujos de datos';
	@override String get lyrics => 'Letras';
	@override String get file => 'Archivo';
	@override String get attachments => 'Archivos adjuntos';
	@override String get delivery => 'Entrega';
	@override String versionCounter({required Object index, required Object count}) => 'Versión ${index} de ${count}';
	@override String fileCounter({required Object index, required Object count}) => 'Archivo ${index} de ${count}';
	@override String get noStreams => 'El servidor no informó de ningún flujo para este archivo.';
	@override String get copyPath => 'Copiar ruta';
	@override String get pathCopied => 'Ruta del archivo copiada';
	@override String get codec => 'Códec';
	@override String get codecTag => 'Etiqueta de códec';
	@override String get resolution => 'Resolución';
	@override String get codedResolution => 'Resolución codificada';
	@override String get bitrate => 'Tasa de bits';
	@override String get frameRate => 'Frecuencia de fotogramas';
	@override String get rotation => 'Rotación';
	@override String get comment => 'Comentario';
	@override String get audioDescription => 'Audiodescripción';
	@override String get headerCompression => 'Compresión de cabecera';
	@override String get sidecarFile => 'Archivo auxiliar';
	@override String get transportTimestamp => 'Marca de tiempo de transporte';
	@override String get displayOffset => 'Desplazamiento de visualización';
	@override String get previewFailureCode => 'Código de error de vista previa';
	@override String get previewRetries => 'Reintentos de vista previa';
	@override String get aspectRatio => 'Relación de aspecto';
	@override String get pixelAspectRatio => 'Relación de aspecto de píxel';
	@override String get profile => 'Perfil';
	@override String get level => 'Nivel';
	@override String get bitDepth => 'Profundidad de bits';
	@override String get pixelFormat => 'Formato de píxel';
	@override String get colorSpace => 'Espacio de color';
	@override String get colorRange => 'Rango de color';
	@override String get colorPrimaries => 'Primarias de color';
	@override String get colorTransfer => 'Transferencia de color';
	@override String get chromaSubsampling => 'Submuestreo de croma';
	@override String get chromaLocation => 'Ubicación de crominancia';
	@override String get scanType => 'Tipo de escaneo';
	@override String get interlaced => 'Entrelazado';
	@override String get anamorphic => 'Anamórfico';
	@override String get referenceFrames => 'Fotogramas de referencia';
	@override String get dynamicRange => 'Rango dinámico';
	@override String get dolbyVision => 'Dolby Vision';
	@override String get dolbyVisionLevel => 'Nivel de Dolby Vision';
	@override String get dolbyVisionVersion => 'Versión de Dolby Vision';
	@override String get dolbyVisionLayers => 'Capas de Dolby Vision';
	@override String get baseLayerCompatibility => 'Compatibilidad de capa base';
	@override String get avcBitstream => 'Flujo de bits AVC';
	@override String get nalLengthSize => 'Tamaño de longitud NAL';
	@override String get scalingMatrix => 'Matriz de escalado personalizada';
	@override String get streamIdentifier => 'Identificador de flujo';
	@override String get streamIndex => 'Índice de flujo';
	@override String get streamId => 'ID de flujo';
	@override String get language => 'Idioma';
	@override String get languageCode => 'Código de idioma';
	@override String get streamTitle => 'Título de la pista';
	@override String get channels => 'Canales';
	@override String get sampleRate => 'Frecuencia de muestreo';
	@override String get spatialAudio => 'Audio espacial';
	@override String get textBased => 'Basado en texto';
	@override String get subtitleFormat => 'Formato de archivo auxiliar';
	@override String get provider => 'Proveedor';
	@override String get matchScore => 'Puntuación de coincidencia';
	@override String get externalDelivery => 'Puede servirse por separado';
	@override String get sidecarPath => 'Ruta del archivo auxiliar';
	@override String get sourceStream => 'Copiado de';
	@override String get temporary => 'Temporal';
	@override String get timeBase => 'Base de tiempo';
	@override String get overallBitrate => 'Tasa de bits total';
	@override String get path => 'Ruta';
	@override String get fileName => 'Nombre de archivo';
	@override String get size => 'Tamaño';
	@override String get totalSize => 'Tamaño total';
	@override String get container => 'Contenedor';
	@override String get duration => 'Duración';
	@override String get previewThumbnails => 'Miniaturas de vista previa';
	@override String get previewIndex => 'Índice de vista previa';
	@override String get packetLength => 'Longitud del paquete';
	@override String get filePresent => 'Archivo presente';
	@override String get fileReadable => 'Legible por el servidor';
	@override String get streamPath => 'Ruta del flujo';
	@override String get optimizedForStreaming => 'Optimizado para transmisión';
	@override String get has64bitOffsets => 'Desplazamientos de 64 bits';
	@override String get protocol => 'Protocolo';
	@override String get mediaType => 'Tipo de medio';
	@override String get sourceKind => 'Tipo de origen';
	@override String get optimizedVersion => 'Versión optimizada';
	@override String get optimizationTarget => 'Destino de optimización';
	@override String get deletedAt => 'Eliminado';
	@override String get remoteSource => 'Origen remoto';
	@override String get infiniteStream => 'Flujo infinito';
	@override String get directPlay => 'Reproducción directa';
	@override String get directStream => 'Flujo directo';
	@override String get transcoding => 'Transcodificación';
	@override String get etag => 'ETag';
	@override String get versionId => 'ID de versión';
	@override String get fileId => 'ID de archivo';
	@override String get defaultAudioTrack => 'Pista de audio predeterminada';
	@override String get defaultSubtitleTrack => 'Pista de subtítulos predeterminada';
	@override String get subtitlesOff => 'Desactivados';
	@override String get flagDefault => 'Predeterminada';
	@override String get flagForced => 'Forzada';
	@override String get flagSelected => 'Seleccionada';
	@override String get flagExternal => 'Externa';
	@override String get flagHearingImpaired => 'Para personas con discapacidad auditiva';
	@override String get flagDub => 'Doblaje';
	@override String get flagOriginal => 'Original';
	@override String get channelsMono => 'Mono';
	@override String dolbyVisionProfile({required Object profile}) => 'Perfil ${profile}';
}

// Path: mediaMenu
class _Translations$mediaMenu$es extends Translations$mediaMenu$en {
	_Translations$mediaMenu$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get markAsWatched => 'Marcar como visto';
	@override String get markAsUnwatched => 'Marcar como no visto';
	@override String get clearProgress => 'Borrar progreso';
	@override String get removeFromContinueWatching => 'Eliminar de Seguir viendo';
	@override String get viewDetails => 'Ver detalles';
	@override String get goToSeries => 'Ir a la serie';
	@override String get shufflePlay => 'Reproducción aleatoria';
	@override String get shuffleNotAvailableOffline => 'La reproducción aleatoria no está disponible sin conexión';
	@override String get fileInfo => 'Información del archivo';
	@override String get deleteEpisodeFromServer => 'Eliminar el episodio del servidor';
	@override String get deleteSeasonFromServer => 'Eliminar la temporada del servidor';
	@override String get deleteShowFromServer => 'Eliminar la serie del servidor';
	@override String get deleteMovieFromServer => 'Eliminar la película del servidor';
	@override String get deleteEpisodeTitle => '¿Eliminar este episodio?';
	@override String get deleteSeasonTitle => '¿Eliminar esta temporada?';
	@override String get deleteShowTitle => '¿Eliminar esta serie?';
	@override String get deleteMovieTitle => '¿Eliminar esta película?';
	@override String get deleteEpisodeConfirm => 'Eliminar episodio';
	@override String get deleteSeasonConfirm => 'Eliminar temporada';
	@override String get deleteShowConfirm => 'Eliminar serie';
	@override String get deleteMovieConfirm => 'Eliminar película';
	@override String get deleteAnyway => 'Eliminar de todos modos';
	@override String confirmDeleteTarget({required Object title}) => '¿Eliminar definitivamente ${title} de tu servidor?';
	@override String get deleteMultipleWarning => 'Esto incluye todos los episodios y sus archivos.';
	@override String deleteEpisodeCountWarning({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n,
		one: 'Se eliminará ${n} episodio de este elemento junto con su archivo.',
		other: 'Esto elimina los ${n} episodios que contiene y sus archivos.',
	);
	@override String deleteMultiPartWarning({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n,
		one: 'Este elemento se almacena en ${n} archivo, que se eliminará.',
		other: 'Este elemento se almacena en ${n} archivos, y todos se eliminarán.',
	);
	@override String deleteSharedFileHeading({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n,
		one: '${n} episodio más se almacena en el mismo archivo y también se eliminará:',
		other: '${n} episodios más se almacenan en el mismo archivo y también se eliminarán:',
	);
	@override String get deleteScopeUnverifiedProbeFailed => 'Luroka no pudo comprobar qué archivos se eliminarán, por lo que podría borrar más de lo indicado arriba. Cancela y vuelve a intentarlo, o elimina de todos modos.';
	@override String get deleteScopeUnverifiedNoFileInfo => 'Tu servidor no proporcionó los detalles del archivo de este elemento, por lo que Luroka no puede comprobar qué archivos se eliminarán. Podría borrar más de lo indicado arriba.';
	@override String get mediaDeletedSuccessfully => 'Elemento multimedia eliminado con éxito';
	@override String get mediaFailedToDelete => 'Error al eliminar el elemento multimedia';
	@override String get rate => 'Calificar';
	@override String get playFromBeginning => 'Reproducir desde el inicio';
	@override String get playVersion => 'Reproducir versión...';
	@override String get removeFromNextUp => 'Eliminar de «Siguiente»';
}

// Path: rateSheet
class _Translations$rateSheet$es extends Translations$rateSheet$en {
	_Translations$rateSheet$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Calificar';
	@override String get server => 'Servidor';
	@override String get favorite => 'Favorito';
	@override String get favorited => 'Marcado como favorito';
	@override String get saved => 'Guardado';
	@override String get notAvailable => 'No se encontró coincidencia';
	@override String get noConnectedServices => 'Conecta un servicio en Configuración para valorar el contenido en él.';
	@override String get addFavorite => 'Añadir a favoritos';
	@override String get removeFavorite => 'Eliminar de favoritos';
}

// Path: accessibility
class _Translations$accessibility$es extends Translations$accessibility$en {
	_Translations$accessibility$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String mediaCardMovie({required Object title}) => '${title}, película';
	@override String mediaCardShow({required Object title}) => '${title}, serie de TV';
	@override String mediaCardEpisode({required Object title, required Object episodeInfo}) => '${title}, ${episodeInfo}';
	@override String mediaCardSeason({required Object title, required Object seasonInfo}) => '${title}, ${seasonInfo}';
	@override String get mediaCardWatched => 'visto';
	@override String mediaCardPartiallyWatched({required Object percent}) => '${percent} por ciento visto';
	@override String get mediaCardUnwatched => 'no visto';
	@override String get tapToPlay => 'Toca para reproducir';
	@override String get decrease => 'Disminuir';
	@override String get increase => 'Aumentar';
	@override String decreaseValue({required Object label}) => 'Disminuir ${label}';
	@override String increaseValue({required Object label}) => 'Aumentar ${label}';
	@override String get hue => 'Tono';
	@override String get saturation => 'Saturación';
	@override String get brightness => 'Brillo';
	@override String get hexColor => 'Color hexadecimal';
	@override String get expandText => 'Expandir texto';
	@override String get collapseText => 'Contraer texto';
	@override String get alphabetNavigation => 'Navegación alfabética';
	@override String get alphabetScrollHint => 'Desliza hacia arriba o abajo para avanzar por letra';
	@override String rowColumnPosition({required Object row, required Object rowCount, required Object column, required Object columnCount}) => 'Fila ${row} de ${rowCount}, columna ${column} de ${columnCount}';
	@override String rowPosition({required Object row, required Object rowCount}) => 'Fila ${row} de ${rowCount}';
	@override String get autoScrollPlay => 'Iniciar desplazamiento automático';
	@override String get autoScrollPause => 'Pausar desplazamiento automático';
	@override String get hueShort => 'H';
	@override String get saturationShort => 'S';
	@override String get valueShort => 'V';
}

// Path: tooltips
class _Translations$tooltips$es extends Translations$tooltips$en {
	_Translations$tooltips$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get shufflePlay => 'Reproducción aleatoria';
	@override String get playTrailer => 'Reproducir tráiler';
	@override String get markAsWatched => 'Marcar como visto';
	@override String get markAsUnwatched => 'Marcar como no visto';
}

// Path: audioTracks
class _Translations$audioTracks$es extends Translations$audioTracks$en {
	_Translations$audioTracks$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String track({required Object n}) => 'Pista de audio ${n}';
}

// Path: videoControls
class _Translations$videoControls$es extends Translations$videoControls$en {
	_Translations$videoControls$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get audioLabel => 'Audio';
	@override String get subtitlesLabel => 'Subtítulos';
	@override String addTime({required Object amount, required Object unit}) => '+${amount}${unit}';
	@override String get letterbox => 'Con bandas negras';
	@override String get fillScreen => 'Llenar pantalla';
	@override String get stretch => 'Estirar';
	@override String get lockRotation => 'Bloquear rotación';
	@override String get unlockRotation => 'Desbloquear rotación';
	@override String get timerActive => 'Temporizador activo';
	@override String playbackWillPauseIn({required Object duration}) => 'La reproducción se pausará en ${duration}';
	@override String get sleepTimerEndOfVideo => 'Fin del video actual';
	@override String get sleepTimerStopAtHeader => 'Detener en';
	@override String get sleepTimerDurationHeader => 'Temporizador';
	@override String get playbackWillPauseAtEnd => 'La reproducción se pausará al final de este video';
	@override String get stillWatching => '¿Sigues viendo?';
	@override String pausingIn({required Object seconds}) => 'Se pausará en ${seconds}s';
	@override String get continueWatching => 'Continuar';
	@override String get autoPlayNext => 'Reproducir siguiente automáticamente';
	@override String get playNext => 'Reproducir siguiente';
	@override String get playButton => 'Reproducir';
	@override String get pauseButton => 'Pausar';
	@override String get playbackPaused => 'En pausa';
	@override String get playbackResumed => 'Reproduciendo';
	@override String get loadingVideo => 'Cargando el vídeo';
	@override String get showPlaybackControls => 'Mostrar controles de reproducción';
	@override String get hidePlaybackControls => 'Ocultar controles de reproducción';
	@override String seekBackwardButton({required Object seconds}) => 'Retroceder ${seconds} segundos';
	@override String seekForwardButton({required Object seconds}) => 'Avanzar ${seconds} segundos';
	@override String get previousButton => 'Episodio anterior';
	@override String get nextButton => 'Episodio siguiente';
	@override String get previousChapterButton => 'Capítulo anterior';
	@override String get nextChapterButton => 'Capítulo siguiente';
	@override String get muteButton => 'Silenciar';
	@override String get unmuteButton => 'Activar sonido';
	@override String get settingsButton => 'Ajustes de reproducción';
	@override String get infoButton => 'Info';
	@override String get tracksButton => 'Audio y subtítulos';
	@override String get chaptersButton => 'Capítulos';
	@override String get versionQualityButton => 'Versión y calidad';
	@override String get versionColumnHeader => 'Versión';
	@override String get qualityColumnHeader => 'Calidad';
	@override String get qualityOriginal => 'Original';
	@override String qualityPresetLabel({required Object resolution, required Object bitrate}) => '${resolution}p ${bitrate} Mbps';
	@override String qualityBitrateLabel({required Object bitrate}) => '${bitrate} Mbps';
	@override String get subtitleOptions => 'Opciones de subtítulos';
	@override String get transcodeUnavailableFallback => 'Transcodificación no disponible — reproduciendo calidad original';
	@override String get subtitleUnavailableFallback => 'No se pudieron cargar los subtítulos seleccionados — continuando sin subtítulos';
	@override String get pipButton => 'Modo de imagen en imagen';
	@override String get aspectRatioButton => 'Relación de aspecto';
	@override String get ambientLighting => 'Iluminación ambiental';
	@override String get fullscreenButton => 'Entrar en pantalla completa';
	@override String get exitFullscreenButton => 'Salir de pantalla completa';
	@override String get alwaysOnTopButton => 'Siempre visible';
	@override String get rotationLockButton => 'Bloqueo de rotación';
	@override String get lockScreen => 'Bloquear pantalla';
	@override String get screenLockButton => 'Bloqueo de pantalla';
	@override String get longPressToUnlock => 'Mantén pulsado para desbloquear';
	@override String get timelineSlider => 'Línea de tiempo del video';
	@override String get volumeSlider => 'Nivel de volumen';
	@override String endsAt({required Object time}) => 'Termina a las ${time}';
	@override String get pipActive => 'Reproduciendo en modo de imagen en imagen';
	@override String get pipFailed => 'No se pudo iniciar el modo de imagen en imagen';
	@override String get screenshotSaved => 'Captura de pantalla guardada';
	@override String get screenshotFailed => 'No se pudo hacer una captura de pantalla';
	@override String zoomPercent({required Object percent}) => 'Zoom ${percent}%';
	@override String volumePercent({required Object percent}) => 'Volumen ${percent}%';
	@override late final _Translations$videoControls$pipErrors$es pipErrors = _Translations$videoControls$pipErrors$es._(_root);
	@override String get chapters => 'Capítulos';
	@override String get noChaptersAvailable => 'No hay capítulos disponibles';
	@override String get queue => 'Cola';
	@override String get noQueueItems => 'No hay elementos en la cola';
	@override String get noAudioDevicesAvailable => 'No hay dispositivos de audio disponibles';
	@override String get searchSubtitles => 'Buscar subtítulos';
	@override String get language => 'Idioma';
	@override String get noSubtitlesFound => 'No se encontraron subtítulos';
	@override String get subtitleDownloaded => 'Subtítulo descargado';
	@override String get subtitleDownloadedNotApplied => 'El subtítulo se descargó, pero no se pudo seleccionar';
	@override String get subtitleDownloadFailed => 'Error al descargar subtítulo';
	@override String get searchLanguages => 'Buscar idiomas...';
	@override String get skipIntro => 'Saltar intro';
	@override String get skipCredits => 'Saltar créditos';
	@override String get nextEpisode => 'Episodio siguiente';
	@override String subtitleTrack({required Object n}) => 'Pista ${n}';
	@override String subtitleFile({required Object name}) => 'Subtítulo ${name}';
	@override String forcedTrack({required Object label}) => '${label} (Forzada)';
	@override String get osdSubtitlesOff => 'Subtítulos: desactivados';
	@override String osdSubtitles({required Object track}) => 'Subtítulos: ${track}';
	@override String osdAudio({required Object track}) => 'Audio: ${track}';
}

// Path: messages
class _Translations$messages$es extends Translations$messages$en {
	_Translations$messages$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get markedAsWatched => 'Marcado como visto';
	@override String get markedAsUnwatched => 'Marcado como no visto';
	@override String get markedAsWatchedOffline => 'Marcado como visto (se sincronizará al estar en línea)';
	@override String get markedAsUnwatchedOffline => 'Marcado como no visto (se sincronizará al estar en línea)';
	@override String autoRemovedWatchedDownload({required Object title}) => 'Eliminado automáticamente: ${title}';
	@override String autoRemovedWatchedDownloads({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n,
		one: 'Se eliminó automáticamente ${n} descarga vista',
		other: 'Se eliminaron automáticamente ${n} descargas vistas',
	);
	@override String get removedFromContinueWatching => 'Eliminado de Seguir Viendo';
	@override String errorLoading({required Object error}) => 'Error: ${error}';
	@override String get searchPartialResults => 'Algunos servidores de medios no se pudieron buscar. Se muestran los resultados disponibles.';
	@override String get streamInterrupted => 'La reproducción se interrumpió. Pulsa reproducir o avanza para volver a intentarlo.';
	@override String get liveStreamInterrupted => 'La transmisión en vivo se interrumpió. Pulsa reproducir para volver a intentarlo.';
	@override String get fileInfoNotAvailable => 'Información de archivo no disponible';
	@override String get playbackAuthenticationRequired => 'Vuelve a iniciar sesión en el servidor multimedia para reproducir este elemento.';
	@override String get playbackServerUnavailable => 'El servidor multimedia no está disponible. Inténtalo de nuevo más tarde.';
	@override String get playbackDataInvalid => 'El servidor devolvió información de reproducción no válida.';
	@override String get playbackCancelled => 'Se canceló la reproducción.';
	@override String get playbackFailed => 'No se pudo iniciar la reproducción.';
	@override String playbackFailedDetail({required Object error}) => 'No se pudo iniciar la reproducción: ${error}';
	@override String get audioOutputFailed => 'La salida de audio dejó de responder. Comprueba la conexión de audio del televisor o receptor; si otras aplicaciones tampoco tienen sonido, reinicia el dispositivo.';
	@override String get mediaUnavailable => 'Este contenido ya no está disponible.';
	@override String errorLoadingFileInfo({required Object error}) => 'Error al cargar la información del archivo: ${error}';
	@override String get errorLoadingSeries => 'Error al cargar la serie';
	@override String get musicNotSupported => 'La reproducción de música aún no es compatible';
	@override String get noDescriptionAvailable => 'No hay descripción disponible';
	@override String get noProfilesAvailable => 'No hay perfiles disponibles';
	@override String get contactAdminForProfiles => 'Contacta a tu administrador del servidor para añadir perfiles';
	@override String get unableToDetermineLibrarySection => 'No se puede determinar la sección de biblioteca para este elemento';
	@override String get logsCleared => 'Registros borrados';
	@override String get logsCopied => 'Registros copiados al portapapeles';
	@override String get noLogsAvailable => 'No hay registros disponibles';
	@override String libraryScanning({required Object title}) => 'Escaneando "${title}"...';
	@override String libraryScanStarted({required Object title}) => 'Escaneo de biblioteca iniciado para "${title}"';
	@override String libraryScanFailed({required Object error}) => 'Error al escanear biblioteca: ${error}';
	@override String metadataRefreshing({required Object title}) => 'Actualizando metadatos de "${title}"...';
	@override String metadataRefreshStarted({required Object title}) => 'Actualización de metadatos iniciada para "${title}"';
	@override String metadataRefreshFailed({required Object error}) => 'Error al actualizar metadatos: ${error}';
	@override String get logoutConfirm => '¿Estás seguro de que quieres cerrar sesión?';
	@override String get logoutDeviceConfirm => '¿Cerrar sesión en Luroka en este dispositivo? Todos los perfiles, incluidos los perfiles de niños, las cuentas de servidor y los medios descargados, se eliminarán de este dispositivo. Puedes volver a iniciar sesión más tarde.';
	@override String get noSeasonsFound => 'No se encontraron temporadas';
	@override String get seasonsLoadFailed => 'No se pudieron cargar las temporadas';
	@override String get noEpisodesFound => 'No se encontraron episodios en la primera temporada';
	@override String get noEpisodesFoundGeneral => 'No se encontraron episodios';
	@override String get episodesLoadFailed => 'No se pudieron cargar los episodios';
	@override String get noResultsFound => 'No se encontraron resultados';
	@override String sleepTimerSet({required Object label}) => 'Temporizador establecido en ${label}';
	@override String get noItemsAvailable => 'No hay elementos disponibles';
	@override String get failedToCreatePlayQueueNoItems => 'No se pudo crear la cola de reproducción: no hay elementos';
	@override String failedPlayback({required Object action, required Object error}) => 'Error al ${action}: ${error}';
	@override String get switchingToCompatiblePlayer => 'Cambiando a reproductor compatible...';
	@override String get serverLimitTitle => 'Error de reproducción';
	@override String get serverLimitBody => 'Error del servidor (HTTP 500). Un límite de ancho de banda/transcodificación probablemente rechazó esta sesión. Pide al propietario que lo ajuste.';
	@override String get mediaUnreadableTitle => 'Archivo no disponible';
	@override String get mediaUnreadableBody => 'El servidor encontró este elemento pero no pudo leer su archivo (HTTP 404). Es probable que el archivo se haya movido o eliminado, o que su almacenamiento esté sin conexión. Pide al propietario del servidor que revise el archivo y vuelva a escanear la biblioteca.';
	@override String get serverBusyTitle => 'Reproducción no disponible';
	@override String get serverBusyBody => 'El servidor siguió rechazando la reproducción de este archivo (HTTP 503). Puede que se esté reiniciando, esté ocupado o que el almacenamiento del archivo no esté disponible. Inténtalo de nuevo dentro de un momento; si sigue ocurriendo, pide al propietario del servidor que revise el servidor y el almacenamiento del archivo.';
	@override String get playbackNotAllowedTitle => 'Reproducción no permitida';
	@override String get playbackNotAllowedBody => 'El servidor se negó a transmitir este elemento (HTTP 403). Es posible que tu cuenta no tenga permiso para reproducirlo o que el servidor solo permita la reproducción en su red local.';
	@override String get logsUploaded => 'Registros subidos';
	@override String get logsUploadFailed => 'Error al subir registros';
	@override String get logId => 'ID de registro';
	@override String get burnedSubtitlesUseMenu => 'Los subtítulos están incrustados en esta transmisión. Cámbialos desde el menú de subtítulos.';
	@override String get noVideoUrl => 'No hay ninguna URL de vídeo disponible';
	@override String get playbackNoMediaSources => 'El servidor no devolvió ninguna fuente multimedia reproducible';
	@override String get playbackDataNotPrepared => 'La reproducción se inició antes de que sus datos estuvieran listos';
	@override String get streamSelectionUnavailable => 'La selección de flujos no está disponible para esta fuente';
	@override String get streamSelectionFailed => 'No se pudieron aplicar los flujos seleccionados';
	@override String get trackSelectionNotRemembered => 'Esta selección de pista solo se aplica a la reproducción actual.';
	@override String get serverUnavailableForProfile => 'No hay ningún servidor disponible para el perfil activo';
	@override String get logSupportReference => 'Referencia de asistencia';
	@override String get copyFullLogId => 'Copiar el ID completo del registro';
}

// Path: sourceLibraries
class _Translations$sourceLibraries$es extends Translations$sourceLibraries$en {
	_Translations$sourceLibraries$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tus servidores y bibliotecas';
	@override String get description => 'Elige las bibliotecas que Luroka usa para Inicio, búsqueda, disponibilidad en Descubrir y Estudios. El orden de las filas de Inicio se personaliza aparte.';
	@override String get partial => 'Algunos servidores no se pudieron comprobar. Tus elecciones guardadas para esas bibliotecas se conservan. Actualiza para intentarlo de nuevo.';
	@override String get loadFailed => 'No se pudieron cargar tus bibliotecas. Comprueba la conexión e inténtalo de nuevo.';
	@override String get notSelected => 'No disponible en tus bibliotecas seleccionadas.';
	@override String get checkOthers => 'Comprobar otras fuentes conectadas';
	@override String get otherSources => 'Disponible en otras fuentes conectadas';
	@override String get playOnce => 'Reproducir una vez';
	@override String get includeLibrary => 'Incluir esta biblioteca';
	@override String get noOthers => 'No se encontraron copias en otras fuentes conectadas.';
	@override String get chooseOne => 'Elige al menos una biblioteca para continuar.';
}

// Path: subtitlingStyling
class _Translations$subtitlingStyling$es extends Translations$subtitlingStyling$en {
	_Translations$subtitlingStyling$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get text => 'Texto';
	@override String get border => 'Borde';
	@override String get background => 'Fondo';
	@override String get fontSize => 'Tamaño de fuente';
	@override String get textColor => 'Color del texto';
	@override String get borderSize => 'Tamaño del borde';
	@override String get borderColor => 'Color del borde';
	@override String get backgroundOpacity => 'Opacidad del fondo';
	@override String get backgroundColor => 'Color del fondo';
	@override String get position => 'Posición';
	@override String get assOverride => 'Sobreescritura ASS';
	@override String get overrideScale => 'Escala';
	@override String get overrideForce => 'Forzar';
	@override String get overrideStrip => 'Quitar estilos';
	@override String get positionTop => 'Arriba';
	@override String get positionBottom => 'Abajo';
	@override String get useMargins => 'Usar márgenes';
	@override String get useMarginsDescription => 'Permitir subtítulos de texto en el espacio fuera del video. Los subtítulos con estilo pueden mantener su posición original.';
	@override String get anchorToScreen => 'Anclar a la pantalla';
	@override String get anchorToScreenDescription => 'Muestra los subtítulos de texto en las barras negras situadas debajo del vídeo panorámico';
	@override String get bold => 'Negrita';
	@override String get italic => 'Cursiva';
	@override String get renderResolution => 'Resolución de renderizado';
	@override String get renderResolutionScreen => 'Resolución de pantalla';
	@override String get renderResolutionVideo => 'Resolución del video';
}

// Path: mpvConfig
class _Translations$mpvConfig$es extends Translations$mpvConfig$en {
	_Translations$mpvConfig$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Configuración de mpv';
	@override String get description => 'Ajustes avanzados del reproductor de video';
	@override String get presets => 'Preajustes';
	@override String get noPresets => 'No hay preajustes guardados';
	@override String get saveAsPreset => 'Guardar como preajuste...';
	@override String get presetName => 'Nombre del preajuste';
	@override String get presetNameHint => 'Introduce un nombre para este preajuste';
	@override String get loadPreset => 'Cargar';
	@override String get deletePreset => 'Eliminar';
	@override String get presetSaved => 'Preajuste guardado';
	@override String get presetLoaded => 'Preajuste cargado';
	@override String get presetDeleted => 'Preajuste eliminado';
	@override String get confirmDeletePreset => '¿Estás seguro de que quieres eliminar este preajuste?';
	@override String get configPlaceholder => 'gpu-api=vulkan\nhwdec=auto\n# comment';
	@override String get lineHint => 'option=value';
	@override String get addLine => 'Añadir línea';
	@override String get removeLine => 'Eliminar línea';
	@override String get embeddedVoHint => 'vo, gpu-context y gpu-api se ignoran en Linux: el vídeo integrado siempre se renderiza mediante vo=libmpv en el plano de vídeo, y gpu-next (que los shaders de cómputo como ArtCNN necesitan) no puede ejecutarse integrado.';
}

// Path: dialog
class _Translations$dialog$es extends Translations$dialog$en {
	_Translations$dialog$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get confirmAction => 'Confirmar acción';
}

// Path: profiles
class _Translations$profiles$es extends Translations$profiles$en {
	_Translations$profiles$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get manageProfiles => 'Administrar perfiles';
	@override String get quickAccess => 'Acceso rápido';
	@override String get signOutDevice => 'Cerrar sesión en este dispositivo';
	@override String get addLurokaProfile => 'Añadir perfil de Luroka';
	@override String get switchingProfile => 'Cambiando de perfil…';
	@override String get deleteThisProfileTitle => '¿Eliminar este perfil?';
	@override String deleteThisProfileMessage({required Object displayName}) => 'Eliminar ${displayName}. Las conexiones no se verán afectadas.';
	@override String get active => 'Activo';
	@override String get manage => 'Administrar';
	@override String get delete => 'Eliminar';
	@override String get signOut => 'Cerrar sesión';
	@override String get signOutPlexTitle => '¿Cerrar sesión de Plex?';
	@override String signOutPlexMessage({required Object displayName}) => '¿Eliminar ${displayName} y todos los usuarios de Plex Home? Puedes iniciar sesión de nuevo cuando quieras.';
	@override String get signOutPlexDeleteDownloads => 'También eliminar descargas';
	@override String get signOutPlexDeleteDownloadsDescription => 'De lo contrario se quedan en este dispositivo y vuelven cuando inicias sesión de nuevo en esta cuenta.';
	@override String get signedOutPlex => 'Sesión de Plex cerrada.';
	@override String get signOutFailed => 'Error al cerrar sesión.';
	@override String get sectionTitle => 'Perfiles';
	@override String get summarySingle => 'Añade perfiles para mezclar usuarios gestionados e identidades locales';
	@override String summaryMultipleWithActive({required Object count, required Object activeName}) => '${count} perfiles · activo: ${activeName}';
	@override String summaryMultiple({required Object count}) => '${count} perfiles';
	@override String get removeConnectionTitle => '¿Eliminar conexión?';
	@override String removeConnectionMessage({required Object displayName, required Object connectionLabel}) => 'Eliminar el acceso de ${displayName} a ${connectionLabel}. Los demás perfiles lo conservan.';
	@override String get deleteProfileTitle => '¿Eliminar perfil?';
	@override String deleteProfileMessage({required Object displayName}) => 'Eliminar ${displayName} y sus conexiones. Los servidores seguirán disponibles.';
	@override String get profileNameLabel => 'Nombre del perfil';
	@override String get pinProtectionLabel => 'Protección con PIN';
	@override String get pinManagedByPlex => 'PIN gestionado por Plex. Edita en plex.tv.';
	@override String get noPinSetEditOnPlex => 'Sin PIN establecido. Para requerir uno, edita el usuario Inicio en plex.tv.';
	@override String get setPin => 'Establecer PIN';
	@override String get setPinTitle => 'Establecer PIN';
	@override String get confirmPinTitle => 'Confirmar PIN';
	@override String get pinSet => 'PIN establecido';
	@override String get changePin => 'Cambiar';
	@override String get removePin => 'Eliminar';
	@override String get connectionsLabel => 'Conexiones';
	@override String get add => 'Añadir';
	@override String get deleteProfileButton => 'Eliminar perfil';
	@override String get noConnectionsHint => 'Sin conexiones — añade una para usar este perfil.';
	@override String get noConnections => 'Sin conexiones';
	@override String get plexHomeAccount => 'Cuenta Plex Home';
	@override String plexAccountChip({required Object account}) => 'Cuenta Plex: ${account}';
	@override String plexAccountUserChip({required Object user, required Object account}) => '${user} a través de ${account}';
	@override String get connectionDefault => 'Predeterminada';
	@override String connectionAs({required Object displayName}) => 'como ${displayName}';
	@override String get makeDefault => 'Establecer como predeterminada';
	@override String get removeConnection => 'Eliminar';
	@override String get profileRenamed => 'Se cambió el nombre del perfil.';
	@override String borrowAddTo({required Object displayName}) => 'Añadir a ${displayName}';
	@override String get borrowExplain => 'Toma prestada la conexión de otro perfil. Los perfiles protegidos con PIN requieren un PIN.';
	@override String get borrowEmpty => 'Todavía no hay ninguna conexión que tomar prestada.';
	@override String get borrowEmptySubtitle => 'Conecta primero Plex, Jellyfin o Emby a otro perfil.';
	@override String get borrowLoadFailed => 'No se pudieron cargar las conexiones disponibles. Inténtalo de nuevo.';
	@override String borrowFromProfile({required Object displayName}) => 'De ${displayName}';
	@override String get borrowConnectionBorrowed => 'Conexión tomada prestada.';
	@override String get borrowFailed => 'No se pudo tomar prestada la conexión.';
	@override String get incorrectPin => 'PIN incorrecto.';
	@override String get incorrectPinTryAgain => 'PIN incorrecto. Inténtalo de nuevo.';
	@override String get sourceProfileMissingParentAccount => 'Al perfil de origen le falta su cuenta principal.';
	@override String get failedToLoadHomeUsers => 'No se pudieron cargar tus usuarios de Plex Home. Comprueba tu conexión e inténtalo de nuevo.';
	@override String get failedToVerifyPin => 'No se pudo verificar el PIN.';
	@override String get newProfile => 'Nuevo perfil';
	@override String get profileNameHint => 'p. ej., Invitados, Niños, Sala familiar';
	@override String get pinProtectionOptional => 'Protección con PIN (opcional)';
	@override String get pinExplain => 'Se requiere PIN de 4 dígitos para cambiar de perfil.';
	@override String get continueButton => 'Continuar';
	@override String get pinsDontMatch => 'Los PIN no coinciden';
	@override String get tokenIdentityMismatch => 'El token del perfil de Plex correspondía a un servidor inesperado';
}

// Path: connections
class _Translations$connections$es extends Translations$connections$en {
	_Translations$connections$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get sectionTitle => 'Conexiones';
	@override String get addConnection => 'Añadir conexión';
	@override String get addConnectionSubtitleNoProfile => 'Inicia sesión con Plex o conecta un servidor de Jellyfin o Emby';
	@override String addConnectionSubtitleScoped({required Object displayName}) => 'Añadir a ${displayName}: Plex, Jellyfin, Emby u otra conexión de perfil';
	@override String sessionExpiredOne({required Object name}) => 'Sesión caducada para ${name}';
	@override String sessionExpiredMany({required Object count}) => 'Sesión caducada para ${count} servidores';
	@override String accessDeniedOne({required Object name}) => '${name} denegó el acceso a esta cuenta';
	@override String accessDeniedMany({required Object count}) => '${count} servidores denegaron el acceso a esta cuenta';
	@override String get signInAgain => 'Iniciar sesión de nuevo';
	@override String editMediaBrowserTitle({required Object product}) => 'Editar conexión de ${product}';
	@override String editMediaBrowserIntro({required Object serverName}) => 'Añade o elimina URL para ${serverName}. Luroka usará la URL accesible con menor latencia.';
}

// Path: serversAccounts
class _Translations$serversAccounts$es extends Translations$serversAccounts$en {
	_Translations$serversAccounts$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Servidores y cuentas';
	@override String get subtitle => 'Estado de sesión de tus servidores Plex, Jellyfin y Emby';
	@override String get online => 'En línea';
	@override String get offline => 'Sin conexión';
	@override String get unknown => 'Sin sesión aquí';
	@override String get usedByNone => 'No lo usa ningún perfil';
	@override String usedByOne({required Object name}) => 'Lo usa ${name}';
	@override String usedByMany({required Object name, required Object count}) => 'Lo usan ${name} y ${count} más';
	@override String serversOnline({required Object online, required Object total}) => '${online} de ${total} servidores en línea';
	@override String get noServers => 'Nada conectado todavía. Añade tu cuenta de Plex o un servidor Jellyfin o Emby.';
	@override String get editUrls => 'Editar URLs del servidor';
}

// Path: accountPreferences
class _Translations$accountPreferences$es extends Translations$accountPreferences$en {
	_Translations$accountPreferences$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get sectionTitle => 'Preferencias de cuenta';
	@override String hubSubtitleSingle({required Object account}) => 'Opciones de audio, subtítulos y biblioteca guardadas en ${account}';
	@override String hubSubtitleMultiple({required Object count}) => 'Opciones de audio, subtítulos y biblioteca guardadas en ${count} cuentas';
	@override String get pickAccount => 'Cada cuenta guarda sus propias preferencias. Elige la que quieras editar.';
	@override String get storedOnAccount => 'Estas opciones se guardan en la cuenta del servidor y se comparten con todos los perfiles y aplicaciones Luroka que utilizan esa cuenta, incluso en otros dispositivos.';
	@override String get noAccounts => 'No hay cuentas que configurar';
	@override String get noAccountsHint => 'Inicia sesión con Plex o conecta un servidor de Jellyfin o Emby y las preferencias guardadas en esa cuenta aparecerán aquí.';
	@override String get unavailable => 'No se puede acceder a esta cuenta';
	@override String get loadFailed => 'No se pudieron cargar estas preferencias';
	@override String get noPreference => 'Sin preferencia';
	@override String get notSet => 'No establecido';
	@override late final _Translations$accountPreferences$groups$es groups = _Translations$accountPreferences$groups$es._(_root);
	@override String get preferredAudioLanguage => 'Idioma de audio preferido';
	@override String get autoSelectAudio => 'Elegir audio por idioma';
	@override String get autoSelectAudioDescription => 'Desactivado mantiene la pista de audio que el archivo marca como predeterminada.';
	@override String get preferredSubtitleLanguage => 'Idioma de subtítulos preferido';
	@override String get subtitleMode => 'Activar subtítulos';
	@override late final _Translations$accountPreferences$subtitleModes$es subtitleModes = _Translations$accountPreferences$subtitleModes$es._(_root);
	@override String get subtitleAccessibility => 'Subtítulos SDH';
	@override late final _Translations$accountPreferences$subtitleAccessibilityOptions$es subtitleAccessibilityOptions = _Translations$accountPreferences$subtitleAccessibilityOptions$es._(_root);
	@override String get forcedSubtitles => 'Subtítulos forzados';
	@override late final _Translations$accountPreferences$forcedSubtitleOptions$es forcedSubtitleOptions = _Translations$accountPreferences$forcedSubtitleOptions$es._(_root);
	@override String get displayMissingEpisodes => 'Mostrar episodios faltantes';
	@override String get displayMissingEpisodesDescription => 'Enumera los episodios que el servidor conoce pero para los que no tiene ningún archivo.';
	@override String get hidePlayedInLatest => 'Ocultar elementos vistos en Recientes';
	@override String get hidePlayedInLatestDescription => 'Deja fuera de las filas de Recientes del servidor los elementos que ya has visto.';
	@override String get displayCollectionsView => 'Mostrar la vista de colecciones';
	@override String get displayCollectionsViewDescription => 'Ofrecer la vista de colecciones del servidor junto a tus bibliotecas.';
	@override String get rewatchingInNextUp => 'Mantener las series revistas en A continuación';
	@override String get rewatchingInNextUpDescription => 'Cuando termines una serie y la vuelvas a empezar, A continuación seguirá tu revisión en lugar de descartarla.';
	@override String get watchedIndicator => 'Indicadores de visto';
	@override late final _Translations$accountPreferences$watchedIndicatorOptions$es watchedIndicatorOptions = _Translations$accountPreferences$watchedIndicatorOptions$es._(_root);
	@override String get mediaReviewsVisibility => 'Valoraciones y reseñas';
	@override late final _Translations$accountPreferences$mediaReviewsOptions$es mediaReviewsOptions = _Translations$accountPreferences$mediaReviewsOptions$es._(_root);
}

// Path: discover
class _Translations$discover$es extends Translations$discover$en {
	_Translations$discover$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Descubrir';
	@override String get noContentAvailable => 'No hay contenido disponible';
	@override String get addMediaToLibraries => 'Añade contenido a tus bibliotecas';
	@override String get continueWatching => 'Seguir viendo';
	@override String continueWatchingIn({required Object library}) => 'Seguir viendo en ${library}';
	@override String get nextUp => 'A continuación';
	@override String nextUpIn({required Object library}) => 'A continuación en ${library}';
	@override String get recentlyAdded => 'Añadido recientemente';
	@override String recentlyAddedIn({required Object library}) => 'Añadido recientemente en ${library}';
	@override String latestAlbumsIn({required Object library}) => 'Últimos álbumes en ${library}';
	@override String recentlyPlayedIn({required Object library}) => 'Reproducido recientemente en ${library}';
	@override String mostPlayedIn({required Object library}) => 'Más reproducido en ${library}';
	@override String playEpisode({required Object season, required Object episode}) => 'T${season}E${episode}';
	@override String get overview => 'Resumen';
	@override String get cast => 'Reparto';
	@override String get extras => 'Tráilers y extras';
	@override String get studio => 'Estudio';
	@override String get rating => 'Valoración';
	@override String get director => 'Director';
	@override String get directors => 'Directores';
	@override String get movie => 'Película';
	@override String get tvShow => 'Serie de TV';
	@override String minutesLeft({required Object minutes}) => 'quedan ${minutes} min';
	@override String get moreLikeThis => 'Más contenido similar';
	@override String titleCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n,
		one: '${n} título',
		other: '${n} títulos',
	);
	@override late final _Translations$discover$person$es person = _Translations$discover$person$es._(_root);
}

// Path: errors
class _Translations$errors$es extends Translations$errors$en {
	_Translations$errors$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String searchFailed({required Object error}) => 'Error en la búsqueda: ${error}';
	@override String get searchUnavailable => 'La búsqueda no pudo alcanzar ningún servidor de medios.';
	@override String connectionTimeout({required Object context}) => 'Tiempo de conexión agotado al cargar ${context}';
	@override String get connectionFailed => 'No se puede conectar al servidor multimedia';
	@override String unableToLoad({required Object context}) => 'No se pudo cargar ${context}. Inténtalo de nuevo.';
	@override String get noClientAvailable => 'No hay cliente disponible';
	@override String get pleaseEnterToken => 'Introduce un token';
	@override String get invalidToken => 'Token no válido';
	@override String failedToVerifyToken({required Object error}) => 'Error al verificar el token: ${error}';
	@override String failedToSwitchProfile({required Object displayName}) => 'Error al cambiar al perfil ${displayName}';
	@override String failedToDeleteProfile({required Object displayName}) => 'Error al eliminar ${displayName}';
	@override String get failedToRate => 'No se pudo actualizar la valoración';
	@override String get reasonTimedOut => 'se agotó el tiempo de conexión';
	@override String get reasonUnreachable => 'no se pudo contactar con el servidor';
	@override String get reasonRefused => 'el servidor rechazó la solicitud';
	@override String get reasonNotFound => 'el elemento ya no está en el servidor';
	@override String get reasonServerError => 'el servidor informó de un error';
	@override String get reasonCancelled => 'se canceló la solicitud';
	@override String get reasonUnexpected => 'se produjo un error inesperado';
}

// Path: libraries
class _Translations$libraries$es extends Translations$libraries$en {
	_Translations$libraries$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get tvLayoutTitle => 'Selector de bibliotecas en TV';
	@override String get tvQuickMenu => 'Menú rápido';
	@override String get tvCinemaShelf => 'Estante de cine';
	@override String get tvPosterGallery => 'Galería de pósteres';
	@override String get tvOpenLibrary => 'Abrir biblioteca';
	@override String tvLibraryPosition({required Object index, required Object total}) => '${index} de ${total}';
	@override String get title => 'Bibliotecas';
	@override String get fallbackTitle => 'Biblioteca';
	@override String get scanLibraryFiles => 'Escanear archivos de la biblioteca';
	@override String get scanLibrary => 'Escanear biblioteca';
	@override String get analyze => 'Analizar';
	@override String get analyzeLibrary => 'Analizar biblioteca';
	@override String get refreshMetadata => 'Actualizar metadatos';
	@override String get emptyTrash => 'Vaciar papelera';
	@override String emptyingTrash({required Object title}) => 'Vaciando papelera de "${title}"...';
	@override String trashEmptied({required Object title}) => 'Papelera vaciada para "${title}"';
	@override String failedToEmptyTrash({required Object error}) => 'Error al vaciar papelera: ${error}';
	@override String analyzing({required Object title}) => 'Analizando "${title}"...';
	@override String analysisStarted({required Object title}) => 'Análisis iniciado para "${title}"';
	@override String failedToAnalyze({required Object error}) => 'Error al analizar la biblioteca: ${error}';
	@override String get noLibrariesFound => 'No se encontraron bibliotecas';
	@override String get allLibrariesHidden => 'Todas las bibliotecas están ocultas';
	@override String hiddenLibrariesCount({required Object count}) => 'Bibliotecas ocultas (${count})';
	@override String get thisLibraryIsEmpty => 'Esta biblioteca está vacía';
	@override String get noItemsMatchFilters => 'Ningún elemento coincide con los filtros activos';
	@override String get resetFilters => 'Restablecer filtros';
	@override String get all => 'Todos';
	@override String get clearAll => 'Borrar todo';
	@override String scanLibraryConfirm({required Object title}) => '¿Estás seguro de que quieres escanear "${title}"?';
	@override String analyzeLibraryConfirm({required Object title}) => '¿Estás seguro de que quieres analizar "${title}"?';
	@override String refreshMetadataConfirm({required Object title}) => '¿Estás seguro de que quieres actualizar los metadatos de "${title}"?';
	@override String emptyTrashConfirm({required Object title}) => '¿Estás seguro de que quieres vaciar la papelera de "${title}"?';
	@override String get manageLibraries => 'Gestionar bibliotecas';
	@override String get sort => 'Ordenar';
	@override String get sortBy => 'Ordenar por';
	@override String get filters => 'Filtros';
	@override String get confirmActionMessage => '¿Estás seguro de que quieres realizar esta acción?';
	@override String get showLibrary => 'Mostrar biblioteca';
	@override String get hideLibrary => 'Ocultar biblioteca';
	@override String get libraryOptions => 'Opciones de biblioteca';
	@override String get content => 'contenido de la biblioteca';
	@override String get selectLibrary => 'Seleccionar biblioteca';
	@override String filtersWithCount({required Object count}) => 'Filtros (${count})';
	@override String get noRecommendations => 'No hay recomendaciones disponibles';
	@override String get noCollections => 'No hay colecciones en esta biblioteca';
	@override String get noFoldersFound => 'No se encontraron carpetas';
	@override String get folders => 'carpetas';
	@override late final _Translations$libraries$tabs$es tabs = _Translations$libraries$tabs$es._(_root);
	@override late final _Translations$libraries$groupings$es groupings = _Translations$libraries$groupings$es._(_root);
	@override late final _Translations$libraries$filterCategories$es filterCategories = _Translations$libraries$filterCategories$es._(_root);
	@override late final _Translations$libraries$sortLabels$es sortLabels = _Translations$libraries$sortLabels$es._(_root);
	@override late final _Translations$libraries$advancedFilters$es advancedFilters = _Translations$libraries$advancedFilters$es._(_root);
}

// Path: about
class _Translations$about$es extends Translations$about$en {
	_Translations$about$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Acerca de';
	@override String get openSourceLicenses => 'Licencias de código abierto';
	@override String versionLabel({required Object version}) => 'Versión ${version}';
	@override String get appDescription => 'Un cliente de Plex, Jellyfin y Emby para Flutter';
	@override String get customSource => 'Código fuente';
	@override String get basedOnLuroka => 'Basado en Plezy';
	@override String get viewLicensesDescription => 'Ver las licencias de bibliotecas de terceros';
	@override String get appSection => 'App';
	@override String get communitySection => 'Comunidad';
	@override String get creditsSection => 'Créditos';
	@override String get legalSection => 'Legal';
	@override String versionMeta({required Object version, required Object build, required Object platform}) => 'v${version} (${build}) · ${platform}';
	@override String versionMetaNoBuild({required Object version, required Object platform}) => 'v${version} · ${platform}';
	@override String get versionUnavailable => 'Versión no disponible';
	@override String get versionDetails => 'Detalles de la versión';
	@override String versionDetailsTitle({required Object version, required Object build}) => 'Luroka ${version} (${build})';
	@override String platformLine({required Object platform}) => 'Plataforma: ${platform}';
	@override String deviceLine({required Object model}) => 'Dispositivo: ${model}';
	@override String packageLine({required Object package}) => 'Paquete: ${package}';
	@override String localeLine({required Object locale}) => 'Idioma: ${locale}';
	@override String get copyDetails => 'Copiar detalles';
	@override String get detailsCopied => 'Detalles de la app copiados';
	@override String get detailsCopyFailed => 'No se pudieron copiar los detalles de la app';
	@override String get checkForUpdatesDescription => 'Buscar en GitHub una versión más nueva';
	@override String get checkingForUpdates => 'Buscando actualizaciones…';
	@override String get whatsNew => 'Novedades';
	@override String get releaseNotesUnavailable => 'No hay notas de la versión disponibles.';
	@override String get sourceCodeDescription => 'Luroka en GitHub';
	@override String get reportIssue => 'Informar de un problema';
	@override String get reportIssueDescription => 'Cuéntanos qué salió mal';
	@override String get documentation => 'Documentación';
	@override String get documentationDescription => 'Configuración, funciones y notas de compilación';
	@override String get upstreamProjectDescription => 'Proyecto de código abierto de edde746 y colaboradores';
	@override String get upstreamWebsite => 'Sitio web de Luroka';
	@override String get attribution => 'Datos y atribuciones';
	@override String get attributionDescription => 'Metadatos, valoraciones y marcas registradas';
	@override String get attributionBody => 'Este producto usa la API de TMDB pero no está respaldado ni certificado por TMDB. Las listas de popularidad, los metadatos y las valoraciones de IMDb son proporcionados por Cinemeta. Las valoraciones conservan sus etiquetas de origen.';
	@override String get trademarkNotices => 'Plex, Jellyfin, Emby, Trakt, Simkl, MyAnimeList, AniList, TMDB y las marcas relacionadas son marcas registradas de sus respectivos propietarios. Luroka no está afiliado ni respaldado por ellos.';
	@override String get privacyPolicy => 'Política de privacidad';
	@override String get privacyPolicyDescription => 'Cómo se tratan tus datos';
	@override String get gplLicense => 'Licencia GNU GPL-3.0';
	@override String get gplLicenseDescription => 'Luroka es software libre';
	@override String get linkOpenFailed => 'No se pudo abrir este enlace';
	@override String get opensInBrowser => 'Se abre en tu navegador';
	@override String get footer => 'Luroka es software libre bajo GPL-3.0, construido sobre el proyecto de código abierto Luroka.';
	@override String copyright({required Object year}) => '© ${year} Colaboradores de Luroka';
}

// Path: serverSelection
class _Translations$serverSelection$es extends Translations$serverSelection$en {
	_Translations$serverSelection$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String noServersFoundForAccount({required Object username, required Object email}) => 'No se encontraron servidores para ${username} (${email})';
	@override String failedToLoadServers({required Object error}) => 'Error al cargar servidores: ${error}';
	@override String get noValidServers => 'No se encontraron servidores utilizables en esta cuenta';
}

// Path: hubDetail
class _Translations$hubDetail$es extends Translations$hubDetail$en {
	_Translations$hubDetail$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Título';
	@override String get releaseYear => 'Año de lanzamiento';
	@override String get dateAdded => 'Añadido el';
	@override String get rating => 'Valoración';
	@override String get noItemsFound => 'No se encontraron elementos';
}

// Path: logs
class _Translations$logs$es extends Translations$logs$en {
	_Translations$logs$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get previousSession => 'Sesión anterior';
	@override String get currentSession => 'Sesión actual';
	@override String get clearLogs => 'Borrar registros';
	@override String get copyLogs => 'Copiar registros';
	@override String get uploadLogs => 'Subir registros';
}

// Path: startup
class _Translations$startup$es extends Translations$startup$en {
	_Translations$startup$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get failedTitle => 'Luroka no pudo iniciarse';
	@override String get failedBody => 'Algo salió mal durante el inicio. Los detalles de abajo indican qué ha fallado.';
	@override String get failedBodyRepairable => 'El archivo de ajustes guardados de Luroka está dañado y debe reconstruirse antes de que Luroka pueda iniciarse. Reintentar no servirá: elige Reparar almacenamiento.';
	@override String get phaseLabel => 'Paso';
	@override String get showDetails => 'Mostrar detalles';
	@override String get hideDetails => 'Ocultar detalles';
	@override String get copyDetails => 'Copiar detalles';
	@override String get detailsCopied => 'Detalles copiados al portapapeles';
	@override String get uploadDetails => 'Subir detalles';
	@override String get repairStorage => 'Reparar almacenamiento';
	@override String get repairTitle => '¿Reparar los datos guardados?';
	@override String get repairBodyCommon => 'El archivo de ajustes de Luroka está dañado y no puede leerse. La reparación restablece todos los ajustes a sus valores predeterminados.';
	@override String get repairBodyOneCredential => 'Un inicio de sesión guardado está dañado y no puede leerse. La reparación elimina solo ese; el resto de tus ajustes se mantienen intactos.';
	@override String get repairBodySignInsKept => 'Tus servidores y perfiles deberían permanecer con la sesión iniciada.';
	@override String get repairBodySignInsLost => 'La clave que protege tus inicios de sesión guardados no se puede recuperar de este archivo, por lo que tendrás que iniciar sesión de nuevo en cada servidor y perfil. Nada en tu servidor de medios se ve afectado.';
	@override String get repairBodySessionsUncertain => 'Los rastreadores (MAL, AniList, Simkl, Trakt) y Seerr se guardan por separado y pueden sobrevivir o no. Luroka te dirá exactamente qué ha conservado.';
	@override String get repairConfirm => 'Reparar';
	@override String get repairSucceeded => 'Almacenamiento reparado';
	@override String get repairNeedsRestart => 'Almacenamiento reparado: es necesario reiniciar';
	@override String get restartRequiredBody => 'Tus datos se repararon, pero Luroka debe iniciarse de nuevo antes de poder usarlos. Cierra Luroka y ábrelo otra vez.';
	@override String get quitLuroka => 'Salir de Luroka';
	@override String get repairFailed => 'Error en la reparación';
	@override String get repairKeptSignIns => 'Tus servidores y perfiles siguen con la sesión iniciada.';
	@override String get repairLostSignIns => 'La clave que protege tus inicios de sesión guardados no se pudo recuperar. Tendrás que iniciar sesión de nuevo en cada servidor y perfil.';
	@override String get repairLostSessions => 'Se perdió al menos una conexión de rastreador o de Seerr y hay que volver a conectarla.';
	@override String get backupTitle => 'Se ha guardado una copia del archivo dañado';
	@override String get backupWarning => 'Contiene tus credenciales de inicio de sesión. No la subas ni la compartas.';
	@override String get deleteBackup => 'Eliminar copia';
	@override String get backupDeleted => 'Copia eliminada.';
	@override String get previousFailureTitle => 'Luroka no se inició la última vez';
}

// Path: licenses
class _Translations$licenses$es extends Translations$licenses$en {
	_Translations$licenses$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get relatedPackages => 'Paquetes relacionados';
	@override String get license => 'Licencia';
	@override String licenseNumber({required Object number}) => 'Licencia ${number}';
	@override String licensesCount({required Object count}) => '${count} licencias';
	@override String get searchHint => 'Buscar paquetes';
	@override String noResults({required Object query}) => 'Ningún paquete coincide con "${query}"';
	@override String get clearSearch => 'Borrar búsqueda';
}

// Path: navigation
class _Translations$navigation$es extends Translations$navigation$en {
	_Translations$navigation$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get libraries => 'Bibliotecas';
	@override String get downloads => 'Descargas';
	@override String get liveTv => 'TV en vivo';
	@override String get explore => 'Explorar';
}

// Path: explore
class _Translations$explore$es extends Translations$explore$en {
	_Translations$explore$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Explorar';
	@override String get selectSource => 'Seleccionar fuente';
	@override late final _Translations$explore$rows$es rows = _Translations$explore$rows$es._(_root);
	@override late final _Translations$explore$status$es status = _Translations$explore$status$es._(_root);
	@override String episodeCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n,
		one: '${n} episodio',
		other: '${n} episodios',
	);
	@override String get cast => 'Reparto';
	@override String get characters => 'Personajes';
	@override String get addToWatchlist => 'Añadir a la lista de seguimiento';
	@override String get removeFromWatchlist => 'Quitar de la lista de seguimiento';
	@override String get addedToWatchlist => 'Añadido a la lista de seguimiento';
	@override String get removedFromWatchlist => 'Eliminado de la lista de seguimiento';
	@override String get watchlistUpdateFailed => 'No se pudo actualizar la lista de seguimiento';
	@override String get watchlistNoMatch => 'No se pudo asociar este elemento con una lista de seguimiento';
	@override String get notInLibrary => 'No está en tu biblioteca';
	@override String get inTheseLibraries => 'En estas bibliotecas';
	@override String get checkingLibrary => 'Comprobando tu biblioteca...';
	@override String libraryCheckFailed({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n,
		one: 'No se pudo comprobar ${n} servidor',
		other: 'No se pudo comprobar ${n} servidores',
	);
	@override String get emptyTitle => 'Aquí no hay nada todavía';
	@override String emptyMessage({required Object source}) => 'Las filas de ${source} aparecerán aquí cuando tengan contenido.';
	@override String searchHint({required Object source}) => 'Buscar en ${source}';
	@override String searchEmpty({required Object query}) => 'Sin resultados para "${query}"';
	@override String searchPrompt({required Object source}) => 'Busca películas y series en ${source}.';
	@override String get searchFailed => 'La búsqueda falló. Comprueba tu conexión e inténtalo de nuevo.';
	@override late final _Translations$explore$badge$es badge = _Translations$explore$badge$es._(_root);
	@override late final _Translations$explore$stats$es stats = _Translations$explore$stats$es._(_root);
	@override late final _Translations$explore$season$es season = _Translations$explore$season$es._(_root);
	@override late final _Translations$explore$format$es format = _Translations$explore$format$es._(_root);
	@override late final _Translations$explore$sourceMaterial$es sourceMaterial = _Translations$explore$sourceMaterial$es._(_root);
	@override late final _Translations$explore$creditRole$es creditRole = _Translations$explore$creditRole$es._(_root);
	@override late final _Translations$explore$relation$es relation = _Translations$explore$relation$es._(_root);
	@override String broadcast({required Object day, required Object time}) => 'Se emite los ${day} a las ${time}';
	@override String broadcastWithZone({required Object day, required Object time, required Object timezone}) => 'Se emite los ${day} a las ${time} ${timezone}';
	@override late final _Translations$explore$detail$es detail = _Translations$explore$detail$es._(_root);
	@override String totalResults({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n,
		one: '${n} resultado',
		other: '${n} resultados',
	);
}

// Path: liveTv
class _Translations$liveTv$es extends Translations$liveTv$en {
	_Translations$liveTv$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'TV en vivo';
	@override String get guide => 'Guía';
	@override String get noChannels => 'No hay canales disponibles';
	@override String get noDvr => 'No hay DVR configurado en ningún servidor';
	@override String get serverUnavailable => 'El servidor de TV en vivo no está disponible.';
	@override String get serverNotConnected => 'El servidor de TV en vivo no está conectado.';
	@override String get noPrograms => 'No hay datos de programación disponibles';
	@override String get liveStreamFailed => 'Falló la transmisión en vivo';
	@override String get unknownProgram => 'Programa desconocido';
	@override String get unknownHub => 'Desconocido';
	@override String get unknownError => 'Error desconocido';
	@override String channelNumber({required Object number}) => 'Canal ${number}';
	@override String get unknownChannel => 'Canal desconocido';
	@override String get live => 'EN VIVO';
	@override String get reloadGuide => 'Recargar guía';
	@override String get searchGuide => 'Buscar en la guía';
	@override String get searchHint => 'Buscar canales y programas';
	@override String searchNoResults({required Object query}) => 'Sin coincidencias para "${query}"';
	@override String get channelsSection => 'Canales';
	@override String get programsSection => 'Programas';
	@override String get now => 'Ahora';
	@override String get today => 'Hoy';
	@override String get tomorrow => 'Mañana';
	@override String get midnight => 'Medianoche';
	@override String get overnight => 'Madrugada';
	@override String get morning => 'Mañana';
	@override String get daytime => 'Día';
	@override String get evening => 'Noche';
	@override String get lateNight => 'Trasnoche';
	@override String get whatsOn => 'En emisión';
	@override String get watchChannel => 'Ver canal';
	@override String get favorites => 'Favoritos';
	@override String get reorderFavorites => 'Reordenar favoritos';
	@override String get noFavoriteChannels => 'No hay canales favoritos';
	@override String get noFavoriteChannelsHint => 'Muestra todos los canales y mantén pulsado uno para añadirlo a tus favoritos.';
	@override String get showAllChannels => 'Mostrar todos los canales';
	@override String get favoritesLoadFailed => 'No se pudieron cargar los favoritos. Comprueba tu conexión e inténtalo de nuevo.';
	@override String get favoritesUpdateFailed => 'No se pudieron actualizar los favoritos. Comprueba tu conexión e inténtalo de nuevo.';
	@override String get joinSession => 'Unirse a sesión en curso';
	@override String watchFromStart({required Object minutes}) => 'Ver desde el inicio (hace ${minutes} min)';
	@override String get watchLive => 'Ver en vivo';
	@override String get goToLive => 'Ir a la emisión en vivo';
	@override String get record => 'Grabar';
	@override String get recordEpisode => 'Grabar episodio';
	@override String get recordSeries => 'Grabar serie';
	@override String get recordOptions => 'Opciones de grabación';
	@override String get saveTo => 'Guardar en';
	@override String get recordings => 'Grabaciones';
	@override String get scheduledRecordings => 'Programadas';
	@override String get recordingRules => 'Reglas de grabación';
	@override String get noScheduledRecordings => 'No hay grabaciones programadas';
	@override String get manageRecording => 'Gestionar grabación';
	@override String get cancelRecording => 'Cancelar grabación';
	@override String get cancelRecordingTitle => '¿Cancelar esta grabación?';
	@override String cancelRecordingMessage({required Object title}) => '${title} ya no se grabará.';
	@override String get deleteRule => 'Eliminar regla';
	@override String get deleteRuleTitle => '¿Eliminar regla de grabación?';
	@override String deleteRuleMessage({required Object title}) => 'Los próximos episodios de ${title} no se grabarán.';
	@override String get recordingScheduled => 'Grabación programada';
	@override String get alreadyScheduled => 'Este programa ya está programado';
	@override String get dvrAdminRequired => 'La configuración DVR requiere una cuenta de administrador';
	@override String get recordingFailed => 'No se pudo programar la grabación';
	@override String get recordingTargetMissing => 'No se pudo determinar la biblioteca de grabación';
	@override String get recordNotAvailable => 'Grabación no disponible para este programa';
	@override String get recordingCancelled => 'Grabación cancelada';
	@override String get recordingRuleDeleted => 'Regla de grabación eliminada';
	@override String get processRecordingRules => 'Reevaluar reglas';
	@override String get recordingInProgress => 'Grabando ahora';
	@override String recordingsCount({required Object count}) => '${count} programadas';
	@override String get editRule => 'Editar regla';
	@override String get editRuleAction => 'Editar';
	@override String get recordingRuleUpdated => 'Regla de grabación actualizada';
	@override String get guideReloadRequested => 'Solicitada actualización de la guía';
	@override String get guideReloadFailed => 'No se pudo actualizar la guía';
	@override String get rulesProcessRequested => 'Solicitada reevaluación de reglas';
	@override String get rulesProcessFailed => 'No se pudieron reevaluar las reglas de grabación';
	@override String get recordShow => 'Grabar programa';
	@override late final _Translations$liveTv$recordSettings$es recordSettings = _Translations$liveTv$recordSettings$es._(_root);
	@override String startingInMinutes({required Object minutes}) => 'Empieza en ${minutes} min';
	@override String dayAtTime({required Object day, required Object time}) => '${day} a las ${time}';
	@override String invalidPlaybackData({required Object product}) => '${product} devolvió datos de reproducción de TV en vivo no válidos';
	@override String get failedToStartChannel => 'No se pudo iniciar el canal en vivo';
	@override String get failedToBuildStreamUrl => 'No se pudo generar la URL de transmisión';
	@override String playbackStartFailed({required Object reason}) => 'No se pudo iniciar el canal: ${reason}';
	@override String channelSwitchFailed({required Object reason}) => 'No se pudo cambiar de canal: ${reason}';
}

// Path: collections
class _Translations$collections$es extends Translations$collections$en {
	_Translations$collections$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Colecciones';
	@override String get collection => 'Colección';
	@override String get empty => 'La colección está vacía';
	@override String get deleteCollection => 'Eliminar colección';
	@override String deleteConfirm({required Object title}) => '¿Eliminar "${title}"? No se puede deshacer.';
	@override String get deleted => 'Colección eliminada';
	@override String get deleteFailed => 'Error al eliminar la colección';
	@override String deleteFailedWithError({required Object error}) => 'Error al eliminar la colección: ${error}';
	@override String get selectCollection => 'Seleccionar colección';
	@override String get collectionName => 'Nombre de la colección';
	@override String get enterCollectionName => 'Introduce el nombre de la colección';
	@override String get addedToCollection => 'Añadido a la colección';
	@override String get errorAddingToCollection => 'Error al añadir a la colección';
	@override String get created => 'Colección creada';
	@override String get removeFromCollection => 'Eliminar de la colección';
	@override String removeFromCollectionConfirm({required Object title}) => '¿Eliminar "${title}" de esta colección?';
	@override String get removedFromCollection => 'Eliminado de la colección';
	@override String get removeFromCollectionFailed => 'Error al eliminar de la colección';
	@override String removeFromCollectionError({required Object error}) => 'Error al eliminar de la colección: ${error}';
	@override String get searchCollections => 'Buscar colecciones...';
}

// Path: playlists
class _Translations$playlists$es extends Translations$playlists$en {
	_Translations$playlists$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Listas de reproducción';
	@override String get playlist => 'Lista de reproducción';
	@override String get noPlaylists => 'No se encontraron listas de reproducción';
	@override String get create => 'Crear lista de reproducción';
	@override String get playlistName => 'Nombre de la lista de reproducción';
	@override String get enterPlaylistName => 'Introduce el nombre de la lista de reproducción';
	@override String get delete => 'Eliminar lista de reproducción';
	@override String get removeItem => 'Eliminar de la lista de reproducción';
	@override String get smartPlaylist => 'Lista de reproducción inteligente';
	@override String itemCount({required Object count}) => '${count} elementos';
	@override String get oneItem => '1 elemento';
	@override String get emptyPlaylist => 'Esta lista de reproducción está vacía';
	@override String get deleteConfirm => '¿Eliminar lista de reproducción?';
	@override String deleteMessage({required Object name}) => '¿Estás seguro de que quieres eliminar "${name}"?';
	@override String get created => 'Lista de reproducción creada';
	@override String get deleted => 'Lista de reproducción eliminada';
	@override String get itemAdded => 'Añadido a la lista de reproducción';
	@override String get itemRemoved => 'Eliminado de la lista de reproducción';
	@override String get selectPlaylist => 'Seleccionar lista de reproducción';
	@override String get searchPlaylists => 'Buscar listas de reproducción...';
	@override String get errorCreating => 'Error al crear la lista de reproducción';
	@override String get errorDeleting => 'Error al eliminar la lista de reproducción';
	@override String get errorLoading => 'Error al cargar las listas de reproducción';
	@override String get errorAdding => 'Error al añadir a la lista de reproducción';
	@override String get errorReordering => 'Error al reordenar el elemento de la lista de reproducción';
	@override String get errorRemoving => 'Error al eliminar de la lista de reproducción';
}

// Path: music
class _Translations$music$es extends Translations$music$en {
	_Translations$music$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get classicView => 'Clásico';
	@override String get vinylView => 'Vinilo';
	@override String get goToAlbum => 'Ir al álbum';
	@override String get goToArtist => 'Ir al artista';
	@override String get instantMix => 'Mezcla instantánea';
	@override String get playNext => 'Reproducir a continuación';
	@override String get addToQueue => 'Añadir a la cola';
	@override String discNumber({required Object n}) => 'Disco ${n}';
	@override String trackCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n,
		one: '${n} canción',
		other: '${n} canciones',
	);
	@override String get nowPlaying => 'Reproduciendo ahora';
	@override String playingFrom({required Object title}) => 'Reproduciendo desde ${title}';
	@override String get queue => 'Cola';
	@override String get clearQueue => 'Vaciar la cola';
	@override String get lyrics => 'Letra';
	@override String get noLyrics => 'No hay letra disponible';
	@override String get sleepTimer => 'Temporizador de apagado';
	@override String get sleepTimerEndOfTrack => 'Fin de la canción';
	@override String sleepTimerMinutes({required Object n}) => '${n} minutos';
	@override String get stopPlayback => 'Detener reproducción';
	@override String get previousTrack => 'Canción anterior';
	@override String get nextTrack => 'Canción siguiente';
	@override String get repeat => 'Repetir';
	@override String get repeatAll => 'Repetir todo';
	@override String get repeatOne => 'Repetir una';
	@override String get instantMixNoServer => 'No hay ningún servidor disponible para una mezcla instantánea';
	@override String get instantMixFailed => 'Error al cargar la mezcla instantánea';
	@override String get instantMixEmpty => 'La mezcla instantánea no devolvió ninguna canción';
	@override String noAudioUrl({required Object track}) => 'No hay ninguna URL de audio disponible para ${track}';
	@override late final _Translations$music$discography$es discography = _Translations$music$discography$es._(_root);
}

// Path: watchTogether
class _Translations$watchTogether$es extends Translations$watchTogether$en {
	_Translations$watchTogether$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ver juntos';
	@override String get description => 'Mira contenido sincronizado con amigos y familiares';
	@override String get createRoom => 'Crear sala';
	@override String get creatingRoom => 'Creando sala…';
	@override String get joinRoom => 'Unirse a la sala';
	@override String get joiningRoom => 'Uniéndose a la sala…';
	@override String get connecting => 'Conectando…';
	@override String get relayPublic => 'Las salas usan los relés públicos de Open Watch Party.';
	@override String relayCustom({required Object url}) => 'Las salas usan tu relé en ${url}.';
	@override String get recentRooms => 'Salas recientes';
	@override String get roomActions => 'Acciones de la sala';
	@override String get renameRoom => 'Renombrar sala';
	@override String get removeRoom => 'Eliminar';
	@override String get enterRoomCode => 'Introduce el código de 6 caracteres del anfitrión.';
	@override String get roomCode => 'Código de la sala';
	@override String get paste => 'Pegar';
	@override String get noCodeInClipboard => 'El portapapeles no contiene un código de sala';
	@override String get copyCode => 'Copiar código';
	@override String get codeCopied => 'Código de sala copiado';
	@override String get shareInvite => 'Compartir invitación';
	@override String get qrShare => 'Compartir código QR';
	@override String get qrHint => 'Escanea con la app de Luroka para unirte a esta sala.';
	@override String get phasePlaying => 'Reproduciendo';
	@override String get phasePaused => 'En pausa';
	@override String get phaseWaiting => 'Esperando a todos';
	@override String get inviteCopied => 'Invitación copiada. Pégala en un mensaje.';
	@override String inviteMessage({required Object code}) => 'Únete a mi sala de Watch Together en Luroka: luroka://watch?code=${code} — o abre Watch Together e introduce ${code}.';
	@override String get openSessionControls => 'Abrir los controles de la sesión de Ver juntos';
	@override String get reconnecting => 'Reconectando…';
	@override String get reconnectingDescription => 'Se perdió la conexión. Vuelves a entrar en la sala automáticamente.';
	@override String get connected => 'Conectado';
	@override String get disconnected => 'Desconectado';
	@override String get youAreHost => 'Eres el anfitrión';
	@override String hostedBy({required Object name}) => 'Presentado por ${name}';
	@override String get hostControlsPlayback => 'El anfitrión controla la reproducción';
	@override String get anyoneCanControl => 'Cualquiera puede controlar la reproducción';
	@override String get roomLocked => 'Sala bloqueada';
	@override String get nowPlaying => 'Reproduciendo ahora';
	@override String get nothingPlaying => 'Nada en reproducción';
	@override String get nothingPlayingHost => 'Reproduce algo de cualquier biblioteca para compartirlo con la sala.';
	@override String get nothingPlayingGuest => 'Cuando el anfitrión reproduzca algo, se abrirá aquí.';
	@override String get notShareable => 'Este vídeo no tiene coincidencia en el catálogo, así que solo pueden verlo quienes tengan acceso al mismo servidor.';
	@override String get searching => 'Buscando este vídeo en tus bibliotecas…';
	@override String get yourCopy => 'Tu copia';
	@override String get sharingYourCopy => 'Estás compartiendo tu copia';
	@override String playingOtherLength({required Object difference}) => 'Reproduciendo tu copia, ${difference}';
	@override String get mismatchTitle => 'Tu copia tiene otra duración';
	@override String mismatchDescription({required Object difference}) => 'Tu copia más cercana es ${difference} que el vídeo de la sala. Puede ser otro montaje o versión.';
	@override String get playAnyway => 'Reproducir igual';
	@override String get chooseAnotherCopy => 'Elegir otra copia';
	@override String get dontPlay => 'No reproducir';
	@override String get unavailableTitle => 'No tienes este vídeo';
	@override String get unavailableDescription => 'Luroka no lo encontró en tus bibliotecas. Elige una copia o busca de nuevo.';
	@override String get chooseCopy => 'Elegir una copia';
	@override String get searchAgain => 'Buscar de nuevo';
	@override String get noCandidates => 'No se encontraron copias en tus bibliotecas.';
	@override String get choiceFailed => 'No se pudo reproducir esta copia para la sala';
	@override String lengthLonger({required Object duration}) => '${duration} más largo';
	@override String lengthShorter({required Object duration}) => '${duration} más corto';
	@override String get lengthSame => 'Misma duración';
	@override String get lengthUnknown => 'Duración desconocida';
	@override String get joinCurrentPlayback => 'Unirse a la reproducción actual';
	@override String get joinCurrentPlaybackDescription => 'Vuelve a lo que el anfitrión está viendo ahora mismo';
	@override String get stopMedia => 'Detener el vídeo para todos';
	@override String get syncOffset => 'Desfase de sincronización';
	@override String get syncOffsetDescription => 'Desplaza tu vídeo si va por delante o por detrás de la sala.';
	@override String offsetHint({required Object difference}) => 'Tu copia es ${difference} que el vídeo de la sala.';
	@override String applyDifference({required Object offset}) => 'Usar ${offset}';
	@override String get offsetMinusSecond => '-1 s';
	@override String get offsetMinusTenth => '-100 ms';
	@override String get offsetPlusTenth => '+100 ms';
	@override String get offsetPlusSecond => '+1 s';
	@override String get participants => 'Participantes';
	@override String participantCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n,
		one: '${n} participante',
		other: '${n} participantes',
	);
	@override String get hostBadge => 'ANFITRIÓN';
	@override String nameYou({required Object name}) => '${name} (Tú)';
	@override String get playerIdle => 'Inactivo';
	@override String get playerLoading => 'Cargando';
	@override String get playerReady => 'Listo';
	@override String get playerBuffering => 'Almacenando';
	@override String get matchSearching => 'Buscando';
	@override String get matchMatched => 'Tiene el vídeo';
	@override String get matchMismatched => 'Duración distinta';
	@override String get matchUnavailable => 'No tiene el vídeo';
	@override String participantOffset({required Object offset}) => 'Desfase ${offset}';
	@override String get makeHost => 'Hacer anfitrión';
	@override String get makeHostQuestion => '¿Transferir el rol de anfitrión?';
	@override String makeHostConfirm({required Object name}) => '${name} controlará la reproducción y dirigirá la sesión para todos.';
	@override String get transfer => 'Transferir';
	@override String get removeParticipant => 'Quitar de la sala';
	@override String removeParticipantQuestion({required Object name}) => '¿Quitar a ${name}?';
	@override String removeParticipantConfirm({required Object name}) => '${name} sale de la sala. Puede volver a unirse con el código salvo que bloquees la sala.';
	@override String get remove => 'Quitar';
	@override String get roomSettings => 'Ajustes de la sala';
	@override String get letEveryoneControl => 'Permitir que todos controlen la reproducción';
	@override String get lockRoom => 'Bloquear sala';
	@override String get lockRoomDescription => 'Nadie nuevo puede unirse';
	@override String get leaveRoom => 'Salir de la sala';
	@override String get leaveRoomQuestion => '¿Salir de la sala?';
	@override String get leaveRoomConfirm => 'Puedes volver a unirte con el código de la sala.';
	@override String get leave => 'Salir';
	@override String get endRoom => 'Cerrar sala';
	@override String get endRoomQuestion => '¿Cerrar la sala?';
	@override String get endRoomConfirm => 'Esto cierra la sala para todos.';
	@override String get end => 'Finalizar';
	@override String get playBlockedTitle => 'La reproducción no comenzó';
	@override String get playBlockedDescription => 'Pulsa reproducir para ver con la sala.';
	@override late final _Translations$watchTogether$notices$es notices = _Translations$watchTogether$notices$es._(_root);
	@override late final _Translations$watchTogether$ended$es ended = _Translations$watchTogether$ended$es._(_root);
	@override late final _Translations$watchTogether$errors$es errors = _Translations$watchTogether$errors$es._(_root);
	@override String untitledEpisode({required Object number}) => 'Episodio ${number}';
}

// Path: downloads
class _Translations$downloads$es extends Translations$downloads$en {
	_Translations$downloads$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Descargas';
	@override String get manage => 'Gestionar';
	@override String get tvShows => 'Series de TV';
	@override String get movies => 'Películas';
	@override String get music => 'Música';
	@override String tracksQueued({required Object count}) => '${count} canciones en cola para descargar';
	@override String get noDownloads => 'No hay descargas aún';
	@override String get noDownloadsDescription => 'El contenido descargado aparecerá aquí para verlo sin conexión';
	@override String get downloadNow => 'Descargar';
	@override String get deleteDownload => 'Eliminar descarga';
	@override String get retryDownload => 'Reintentar descarga';
	@override String get downloadQueued => 'Descarga en cola';
	@override String get downloadResumed => 'Descarga reanudada';
	@override String get serverErrorBitrate => 'Error del servidor: el archivo puede superar el límite remoto de tasa de bits';
	@override String get storageFull => 'Las descargas se detuvieron para proteger el espacio disponible. Libera espacio o elige otra ubicación de descarga e inténtalo de nuevo.';
	@override String get storageUnavailable => 'Las descargas se detuvieron porque no se pudo comprobar el almacenamiento disponible. Comprueba la ubicación de descarga y vuelve a intentarlo.';
	@override String episodesQueued({required Object count}) => '${count} episodios en cola para descargar';
	@override String get downloadDeleted => 'Descarga eliminada';
	@override String deleteConfirm({required Object title}) => '¿Eliminar "${title}" de este dispositivo?';
	@override String get deleteCollectionDownloads => 'Eliminar descargas';
	@override String deleteCollectionDownloadsConfirm({required Object title}) => '¿Eliminar todas las descargas de "${title}" de este dispositivo?';
	@override String get collectionDownloadsDeleted => 'Descargas eliminadas';
	@override String get cancelledDownloadTitle => 'Descarga cancelada';
	@override String get cancelledDownloadMessage => 'Esta descarga se canceló. ¿Qué quieres hacer?';
	@override String get allEpisodesAlreadyDownloaded => 'Todos los episodios ya están descargados';
	@override String get resumeDownload => 'Reanudar descarga';
	@override String get cancelledDownload => 'Descarga cancelada';
	@override String syncingFile({required Object file, required Object status}) => '${file} (sincronizando ${status})';
	@override String downloadedFileClickToComplete({required Object file}) => '${file} descargado — haz clic para completar';
	@override String get partialDownloadClickToComplete => 'Descarga parcial — haz clic para completar';
	@override String get deleting => 'Eliminando...';
	@override String deletingWithProgress({required Object title, required Object current, required Object total}) => 'Eliminando ${title}... (${current} de ${total})';
	@override String get queuedTooltip => 'En cola';
	@override String queuedFilesTooltip({required Object files}) => 'En cola: ${files}';
	@override String get downloadingTooltip => 'Descargando...';
	@override String downloadingFilesTooltip({required Object files}) => 'Descargando ${files}';
	@override String get noDownloadsTree => 'Sin descargas';
	@override String get pauseAll => 'Pausar todo';
	@override String get resumeAll => 'Reanudar todo';
	@override String get retryAll => 'Reintentar todo';
	@override String get retryFailed => 'Reintentar descargas fallidas';
	@override String get deleteAll => 'Eliminar todo';
	@override String get selectVersion => 'Seleccionar versión';
	@override String get allEpisodes => 'Todos los episodios';
	@override String get unwatchedOnly => 'Solo no vistos';
	@override String nextNUnwatched({required Object count}) => 'Próximos ${count} no vistos';
	@override String get customAmount => 'Cantidad personalizada...';
	@override String get includeSpecials => 'Incluir especiales';
	@override String get howManyEpisodes => '¿Cuántos episodios?';
	@override String get invalidEpisodeCount => 'Introduce un número de episodios válido.';
	@override String get keepSynced => 'Mantener sincronizado';
	@override String get downloadOnce => 'Descargar una vez';
	@override String keepNUnwatched({required Object count}) => 'Mantener ${count} no vistos';
	@override String get editSyncRule => 'Editar regla de sincronización';
	@override String get removeSyncRule => 'Eliminar regla de sincronización';
	@override String removeSyncRuleConfirm({required Object title}) => '¿Dejar de sincronizar "${title}"? Los episodios descargados se conservarán.';
	@override String removeListSyncRuleConfirm({required Object title}) => '¿Dejar de sincronizar "${title}"?';
	@override String get deleteSyncRuleDownloads => 'Eliminar también las descargas asociadas';
	@override String get deleteSyncRuleDownloadsDescription => 'Se conservarán las descargas usadas por otra regla de sincronización o perfil.';
	@override String syncRuleCreated({required Object count}) => 'Regla de sincronización creada — se conservarán ${count} episodios no vistos';
	@override String get syncRuleUpdated => 'Regla de sincronización actualizada';
	@override String get syncRuleRemoved => 'Regla de sincronización eliminada';
	@override String get syncRuleAndDownloadsRemoved => 'Regla de sincronización y descargas asociadas eliminadas';
	@override String get syncRuleCleanupBusy => 'Las reglas de sincronización se están actualizando. Inténtalo de nuevo en un momento.';
	@override String get syncRuleCleanupUnavailable => 'No se pudieron identificar las descargas asociadas de forma segura. Vuelve a conectar el servidor e inténtalo de nuevo, o elimina la regla sin borrar las descargas.';
	@override String syncedNewEpisodes({required Object count, required Object title}) => '${count} nuevos episodios sincronizados para ${title}';
	@override String get activeSyncRules => 'Reglas de sincronización';
	@override String get noSyncRules => 'Sin reglas de sincronización';
	@override String get manageSyncRule => 'Gestionar sincronización';
	@override String get editEpisodeCount => 'Número de episodios';
	@override String get editSyncFilter => 'Filtro de sincronización';
	@override String get syncAllItems => 'Sincronizando todos los elementos';
	@override String get syncUnwatchedItems => 'Sincronizando elementos no vistos';
	@override String syncRuleServerContext({required Object server, required Object status}) => 'Servidor: ${server} • ${status}';
	@override String get syncRuleAvailable => 'Disponible';
	@override String get syncRuleOffline => 'Sin conexión';
	@override String get syncRuleSignInRequired => 'Se requiere iniciar sesión';
	@override String get syncRuleAccessDenied => 'Acceso denegado';
	@override String get syncRuleNotAvailableForProfile => 'No disponible para el perfil actual';
	@override String get syncRuleUnknownServer => 'Servidor desconocido';
	@override String get syncRuleListCreated => 'Regla de sincronización creada';
	@override late final _Translations$downloads$backgroundWarning$es backgroundWarning = _Translations$downloads$backgroundWarning$es._(_root);
	@override String get options => 'Opciones de descargas';
	@override late final _Translations$downloads$groupings$es groupings = _Translations$downloads$groupings$es._(_root);
	@override String get unknownLibrary => 'Biblioteca desconocida';
	@override String get unknownShow => 'Serie desconocida';
	@override String get unknownSeason => 'Temporada desconocida';
	@override String get unknownAlbum => 'Álbum desconocido';
	@override String completedOfTotal({required Object completed, required Object total}) => '${completed}/${total} completadas';
	@override String get errorFileNotFound => 'Archivo no encontrado (404)';
	@override String get errorDownloadNotAllowed => 'El servidor no permite la descarga (403)';
	@override String get errorDownloadFailed => 'Error en la descarga';
	@override String errorDownloadFailedWithReason({required Object reason}) => 'Error en la descarga: ${reason}';
	@override String errorHttpStatus({required Object status}) => 'Error en la descarga (HTTP ${status})';
	@override String errorPostProcessing({required Object reason}) => 'Error en el posprocesamiento: ${reason}';
	@override String get reasonFileNotSaved => 'no se pudo guardar el archivo en este dispositivo';
	@override String get reasonCannotResume => 'no se pudo reanudar la descarga parcial';
	@override String get reasonDeviceStorageFull => 'este dispositivo no tiene espacio de almacenamiento';
	@override String get notificationDownloading => 'Descargando...';
	@override String get notificationComplete => 'Descarga completada';
	@override String get notificationPaused => 'Descarga pausada';
}

// Path: shaders
class _Translations$shaders$es extends Translations$shaders$en {
	_Translations$shaders$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Shaders';
	@override String get noShaderDescription => 'Sin mejora de video';
	@override String get nvscalerDescription => 'Escalado de imagen NVIDIA para un video más nítido';
	@override String get artcnnVariantNeutral => 'Neutral';
	@override String get artcnnVariantDenoise => 'Reducción de ruido';
	@override String get artcnnVariantDenoiseSharpen => 'Reducción de ruido + enfoque';
	@override String get qualityFast => 'Rápido';
	@override String get qualityHQ => 'Alta calidad';
	@override String get mode => 'Modo';
	@override String get importShader => 'Importar shader';
	@override String get customShaderDescription => 'Shader GLSL personalizado';
	@override String get shaderImported => 'Shader importado';
	@override String get shaderImportFailed => 'Error al importar shader';
	@override String get deleteShader => 'Eliminar shader';
	@override String deleteShaderConfirm({required Object name}) => '¿Eliminar "${name}"?';
}

// Path: companionRemote
class _Translations$companionRemote$es extends Translations$companionRemote$en {
	_Translations$companionRemote$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Control remoto';
	@override String connectedTo({required Object name}) => 'Conectado a ${name}';
	@override String get unknownDevice => 'Dispositivo desconocido';
	@override late final _Translations$companionRemote$session$es session = _Translations$companionRemote$session$es._(_root);
	@override late final _Translations$companionRemote$pairing$es pairing = _Translations$companionRemote$pairing$es._(_root);
	@override late final _Translations$companionRemote$remote$es remote = _Translations$companionRemote$remote$es._(_root);
	@override late final _Translations$companionRemote$errors$es errors = _Translations$companionRemote$errors$es._(_root);
	@override String get closedBeforeAuth => 'La conexión se cerró antes de la autenticación';
}

// Path: videoSettings
class _Translations$videoSettings$es extends Translations$videoSettings$en {
	_Translations$videoSettings$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get playbackSpeed => 'Velocidad de reproducción';
	@override String get normalSpeed => 'Normal';
	@override String sleepTimerActive({required Object duration}) => 'Activo (${duration})';
	@override String get zoom => 'Zoom';
	@override String get sleepTimer => 'Temporizador de apagado';
	@override String get audioSync => 'Sincronización de audio';
	@override String get resyncPlayback => 'Resincronizar reproducción';
	@override String get resyncPlaybackDescription => 'Actualizar audio y vídeo en la posición actual';
	@override String get resyncPlaybackDone => 'Resincronización solicitada';
	@override String get resyncPlaybackFailed => 'No se pudo resincronizar la reproducción';
	@override String get subtitleSync => 'Sincronización de subtítulos';
	@override String get hdr => 'HDR';
	@override String get hdrUnsupported => 'HDR no está disponible aquí: este compositor de escritorio o esta salida de vídeo no pueden transmitirlo.';
	@override String get hdrToneMapping => 'Mapeo de tonos HDR';
	@override String get hdrToneMappingCompositor => 'Compositor';
	@override String get hdrToneMappingCompositorDescription => 'Transmite los metadatos HDR de la fuente y deja que el compositor de escritorio haga el mapeo.';
	@override String get hdrToneMappingPlayer => 'Reproductor';
	@override String get hdrToneMappingPlayerDescription => 'Realiza en el reproductor el mapeo al brillo máximo de la pantalla y luego comunica el resultado al compositor.';
	@override String get hdrToneMappingFailed => 'No se pudo cambiar el mapeo de tonos HDR; el modo anterior sigue activo.';
	@override String get audioOutput => 'Salida de audio';
	@override String get performanceOverlay => 'Indicador de rendimiento';
	@override String get audioOutputDolbyAtmos => 'Dolby Atmos';
	@override String get audioOutputDolbyAudio => 'Dolby Audio';
	@override String get audioOutputSurround => 'Envolvente';
	@override String get audioOutputSpatial => 'Audio espacial';
	@override String get audioOutputStereo => 'Estéreo';
	@override String get audioNormalization => 'Normalizar volumen';
	@override String get audioNormalizationDisablesPassthrough => 'Decodifica el audio a PCM; la transferencia directa está desactivada mientras esta opción esté activa';
}

// Path: performanceOverlay
class _Translations$performanceOverlay$es extends Translations$performanceOverlay$en {
	_Translations$performanceOverlay$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get color => 'Color';
	@override String get performance => 'Rendimiento';
	@override String get buffer => 'Búfer';
	@override String get app => 'App';
	@override String get decoder => 'Decodificador';
	@override String get rawDecoder => 'Decodificador sin procesar';
	@override String get tunneling => 'Túnel';
	@override String get passthrough => 'Transferencia directa';
	@override String get aspect => 'Aspecto';
	@override String get rotation => 'Rotación';
	@override String get dvSource => 'Origen DV';
	@override String get dvPath => 'Ruta DV';
	@override String get dvRouteDecoder => 'Decodificador Dolby Vision';
	@override String get dvRouteDecoderP81 => 'Decodificador Dolby Vision (P7→8.1)';
	@override String get dvRouteBaseLayer => 'Capa base';
	@override String get dvRouteBaseLayerHdr10 => 'Capa base HDR10';
	@override String get dvRouteBaseLayerHlg => 'Capa base HLG';
	@override String get dvRouteBaseLayerSdr => 'Capa base SDR';
	@override String get dvRouteReshaped => 'RPU reformada (gpu-next)';
	@override String get p7Conversion => 'Conv. P7';
	@override String get sampleRate => 'Frecuencia de muestreo';
	@override String get pixelFormat => 'Formato de píxel';
	@override String get hwFormat => 'Formato HW';
	@override String get matrix => 'Matriz';
	@override String get primaries => 'Primarios';
	@override String get transfer => 'Transferencia';
	@override String get renderFps => 'FPS render';
	@override String get displayFps => 'FPS pantalla';
	@override String get avSync => 'Sincronía A/V';
	@override String get dropped => 'Descartados';
	@override String get dvRpus => 'DV RPUs';
	@override String get dvRpuAverage => 'Prom. DV RPU';
	@override String get dvSampleAverage => 'Prom. muestra DV';
	@override String get maxLuma => 'Luma máx.';
	@override String get minLuma => 'Luma mín.';
	@override String get maxCll => 'MaxCLL';
	@override String get maxFall => 'MaxFALL';
	@override String get cacheUsed => 'Caché usada';
	@override String get cacheLimit => 'Límite de caché';
	@override String get speed => 'Velocidad';
	@override String get player => 'Reproductor';
	@override String get memory => 'Memoria';
	@override String get uiFps => 'FPS UI';
	@override String get fps => 'FPS';
	@override String get decoderAndroidHw => 'HW de Android';
	@override String get decoderNvidiaHw => 'HW de NVIDIA';
	@override String get decoderQualcommHw => 'HW de Qualcomm';
	@override String get decoderMediatekHw => 'HW de MediaTek';
	@override String get decoderExynosHw => 'HW de Exynos';
	@override String get decoderSoftware => 'Software';
	@override String get decoderHardware => 'Hardware';
	@override String get tunnelingActive => 'Activo';
	@override String dvRpuFailed({required Object converted, required Object failures}) => '${converted} (${failures} con error)';
}

// Path: externalPlayer
class _Translations$externalPlayer$es extends Translations$externalPlayer$en {
	_Translations$externalPlayer$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Reproductor externo';
	@override String get useExternalPlayer => 'Usar reproductor externo';
	@override String get useExternalPlayerDescription => 'Abrir videos en otra aplicación';
	@override String get selectPlayer => 'Seleccionar reproductor';
	@override String get customPlayers => 'Reproductores personalizados';
	@override String get systemDefault => 'Predeterminado del sistema';
	@override String get addCustomPlayer => 'Añadir reproductor personalizado';
	@override String get playerName => 'Nombre del reproductor';
	@override String get playerNameHint => 'Mi reproductor';
	@override String get playerCommand => 'Comando';
	@override String get playerPackage => 'Nombre del paquete';
	@override String get playerUrlScheme => 'Esquema URL';
	@override String get off => 'Desactivado';
	@override String get launchFailed => 'No se pudo abrir el reproductor externo';
	@override String appNotInstalled({required Object name}) => '${name} no está instalado';
	@override String get playInExternalPlayer => 'Reproducir en reproductor externo';
}

// Path: metadataEdit
class _Translations$metadataEdit$es extends Translations$metadataEdit$en {
	_Translations$metadataEdit$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get editMetadata => 'Editar...';
	@override String get screenTitle => 'Editar metadatos';
	@override String get basicInfo => 'Información básica';
	@override String get artwork => 'Imágenes';
	@override String get advancedSettings => 'Ajustes avanzados';
	@override String get title => 'Título';
	@override String get sortTitle => 'Título de ordenación';
	@override String get originalTitle => 'Título original';
	@override String get releaseDate => 'Fecha de estreno';
	@override String get contentRating => 'Clasificación de contenido';
	@override String get studio => 'Estudio';
	@override String get tagline => 'Eslogan';
	@override String get summary => 'Resumen';
	@override String get poster => 'Póster';
	@override String get background => 'Fondo';
	@override String get logo => 'Logo';
	@override String get squareArt => 'Imagen cuadrada';
	@override String get selectPoster => 'Seleccionar póster';
	@override String get selectBackground => 'Seleccionar fondo';
	@override String get selectLogo => 'Seleccionar logo';
	@override String get selectSquareArt => 'Seleccionar imagen cuadrada';
	@override String get fromUrl => 'Desde URL';
	@override String get uploadFile => 'Subir archivo';
	@override String get enterImageUrl => 'Introducir URL de imagen';
	@override String get imageUrl => 'URL de imagen';
	@override String get metadataUpdated => 'Metadatos actualizados';
	@override String get metadataUpdateFailed => 'Error al actualizar los metadatos';
	@override String get artworkUpdated => 'Imágenes actualizadas';
	@override String get artworkUpdateFailed => 'Error al actualizar las imágenes';
	@override String get noArtworkAvailable => 'No hay imágenes disponibles';
	@override String artworkOption({required Object index}) => 'Opción de imagen ${index}';
	@override String selectedArtworkOption({required Object index}) => 'Opción de imagen ${index}, seleccionada';
	@override String get notSet => 'No establecido';
	@override String get libraryDefault => 'Predeterminado de biblioteca';
	@override String get accountDefault => 'Predeterminado de cuenta';
	@override String get seriesDefault => 'Predeterminado de serie';
	@override String get episodeSorting => 'Orden de episodios';
	@override String get oldestFirst => 'Más antiguos primero';
	@override String get newestFirst => 'Más recientes primero';
	@override String get keep => 'Conservar';
	@override String get allEpisodes => 'Todos los episodios';
	@override String latestEpisodes({required Object count}) => '${count} episodios más recientes';
	@override String get latestEpisode => 'Episodio más reciente';
	@override String episodesAddedPastDays({required Object count}) => 'Episodios añadidos en los últimos ${count} días';
	@override String get deleteAfterPlaying => 'Eliminar episodios después de reproducir';
	@override String get never => 'Nunca';
	@override String get afterADay => 'Después de un día';
	@override String get afterAWeek => 'Después de una semana';
	@override String get afterAMonth => 'Después de un mes';
	@override String get onNextRefresh => 'En la próxima actualización';
	@override String get seasons => 'Temporadas';
	@override String get show => 'Mostrar';
	@override String get hide => 'Ocultar';
	@override String get episodeOrdering => 'Orden de episodios';
	@override String get tmdbAiring => 'The Movie Database (Emisión)';
	@override String get tvdbAiring => 'TheTVDB (Emisión)';
	@override String get tvdbAbsolute => 'TheTVDB (Absoluto)';
	@override String get metadataLanguage => 'Idioma de metadatos';
	@override String get useOriginalTitle => 'Usar título original';
	@override String get preferredAudioLanguage => 'Idioma de audio preferido';
	@override String get preferredSubtitleLanguage => 'Idioma de subtítulos preferido';
	@override String get subtitleMode => 'Selección automática de subtítulos';
	@override String get manuallySelected => 'Seleccionado manualmente';
	@override String get shownWithForeignAudio => 'Mostrar con audio extranjero';
	@override String get alwaysEnabled => 'Siempre activado';
	@override String get tags => 'Etiquetas';
	@override String get addTag => 'Añadir etiqueta';
	@override String get genre => 'Género';
	@override String get director => 'Director';
	@override String get writer => 'Guionista';
	@override String get producer => 'Productor';
	@override String get country => 'País';
	@override String get collection => 'Colección';
	@override String get label => 'Etiqueta';
	@override String get quickTag => 'Etiqueta rápida...';
}

// Path: matchScreen
class _Translations$matchScreen$es extends Translations$matchScreen$en {
	_Translations$matchScreen$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get match => 'Asociar...';
	@override String get fixMatch => 'Corregir asociación...';
	@override String get unmatch => 'Desasociar';
	@override String get unmatchConfirm => '¿Borrar esta asociación? Plex tratará el elemento como no asociado hasta que vuelvas a asociarlo.';
	@override String get unmatchSuccess => 'Elemento desasociado';
	@override String get unmatchFailed => 'No se pudo desasociar el elemento';
	@override String get matchApplied => 'Asociación aplicada';
	@override String get matchFailed => 'No se pudo aplicar la asociación';
	@override String get titleHint => 'Título';
	@override String get yearHint => 'Año';
	@override String get search => 'Buscar';
	@override String get noMatchesFound => 'No se encontraron coincidencias';
}

// Path: serverTasks
class _Translations$serverTasks$es extends Translations$serverTasks$en {
	_Translations$serverTasks$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tareas del servidor';
	@override String get failedToLoad => 'Error al cargar tareas';
	@override String get noTasks => 'No hay tareas en ejecución';
}

// Path: trakt
class _Translations$trakt$es extends Translations$trakt$en {
	_Translations$trakt$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Trakt';
	@override String get connected => 'Conectado';
	@override String connectedAs({required Object username}) => 'Conectado como @${username}';
	@override String get disconnectConfirm => '¿Desconectar cuenta de Trakt?';
	@override String get disconnectConfirmBody => 'Luroka dejará de enviar eventos a Trakt. Puedes reconectar cuando quieras.';
	@override String get scrobble => 'Scrobbling en tiempo real';
	@override String get scrobbleDescription => 'Enviar eventos de reproducción, pausa y parada a Trakt durante la reproducción.';
	@override String get watchedSync => 'Sincronizar el estado de visualización';
	@override String get watchedSyncDescription => 'Cuando marques contenido como visto en Luroka, también se marcará como visto en Trakt.';
}

// Path: mdblistShelves
class _Translations$mdblistShelves$es extends Translations$mdblistShelves$en {
	_Translations$mdblistShelves$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get pasteFromPhone => 'Pegar desde el móvil';
	@override String get pasteOnPhone => 'Pega el enlace de MDBList en el mando a distancia de tu móvil.';
	@override String get connectFromPhone => 'Abre el mando a distancia en tu móvil y selecciona este televisor. Usa la misma red Wi-Fi.';
	@override String get scanFromPhone => 'Abre el mando a distancia en tu móvil y escanea este código. Usa la misma red Wi-Fi.';
	@override String get scanTvCode => 'Escanear código del televisor';
	@override String get invalidTvCode => 'Este no es un código del mando a distancia. Escanea el código que aparece en el televisor.';
	@override String get cameraUnavailable => 'La cámara no está disponible. Permite el acceso a la cámara en los ajustes del móvil.';
	@override String get title => 'Filas de MDBList';
	@override String get addLink => 'Añadir enlace de MDBList';
	@override String get invalidLink => 'Introduce el enlace de una lista de mdblist.com.';
	@override String get loadFailed => 'No se pudo cargar la lista de MDBList.';
	@override String get imdb => 'Usar una lista de IMDb';
	@override String get imdbHelp => 'Para mantener privada tu lista de seguimiento de IMDb, expórtala como CSV e impórtala en las preferencias de MDBList, en Importaciones de terceros. Para actualizarla periódicamente, añade una lista pública de IMDb en Mis listas → Listas externas. Después, vuelve aquí y actualiza.';
	@override String get importCsv => 'Guía de importación CSV';
	@override String get external => 'Listas externas';
}

// Path: seerr
class _Translations$seerr$es extends Translations$seerr$en {
	_Translations$seerr$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get yourRequest => 'Tu solicitud';
	@override String get statusApproved => 'Aprobada';
	@override String get editSeasons => 'Editar temporadas';
	@override String get cancelRequest => 'Cancelar solicitud';
	@override String get cancelRequestConfirm => '¿Cancelar esta solicitud en Seerr?';
	@override String get retryRequest => 'Reintentar solicitud';
	@override String get openInSeerr => 'Abrir en Seerr';
	@override String get copySeerrLink => 'Copiar enlace';
	@override String get checkLibrariesAgain => 'Volver a comprobar mis bibliotecas';
	@override String get cantReachSeerr => 'No se puede conectar con Seerr';
	@override String get requestDeclined => 'Rechazada';
	@override String get requestFailedStatus => 'La solicitud falló';
	@override String get requestChanged => 'Esta solicitud cambió en Seerr. Comprueba su estado e inténtalo de nuevo.';
	@override String get requestChangeFailed => 'No se pudo actualizar la solicitud';
	@override String get myRequests => 'Mis solicitudes';
	@override String get readyToWatch => 'Listo para ver';
	@override String newReadyRequests({required Object count}) => '${count} nuevos';
	@override String get clearReady => 'Limpiar la lista de títulos listos para ver';
	@override String get showCleared => 'Mostrar los retirados';
	@override String get restoreCleared => 'Restaurar los retirados';
	@override String get showArchived => 'Mostrar archivados';
	@override String get archiveRequest => 'Archivar';
	@override String get archiveCompleted => 'Archivar solicitudes finalizadas';
	@override String get archiveCompletedConfirm => '¿Mover al archivo las solicitudes listas para ver, rechazadas y fallidas? Puedes restaurarlas en cualquier momento.';
	@override String get restoreRequest => 'Restaurar';
	@override String get awaitingApproval => 'Pendiente de aprobación';
	@override String get needsAttention => 'Requiere atención';
	@override String get searchAndRequest => 'Buscar y solicitar en Seerr';
	@override String get availableInSeerr => 'Disponible según Seerr';
	@override String get notInYourLibraries => 'Seerr indica que está disponible, pero no se encontró en tus bibliotecas. El estado puede estar desactualizado.';
	@override String get requestHistoryFailed => 'No se pudieron cargar tus solicitudes';
	@override String get noMyRequests => 'No hay solicitudes para mostrar';
	@override String get readyNotifications => 'Avisos de títulos listos para ver';
	@override String get readyNotificationsDenied => 'Permite las notificaciones de Luroka en los ajustes de tu teléfono.';
	@override String get watchNow => 'Ver ahora';
	@override String requestIsReady({required Object title}) => 'Tu solicitud está lista: ${title}';
	@override String get title => 'Seerr';
	@override String get connectTitle => 'Conectar Seerr';
	@override String get serverUrl => 'URL del servidor';
	@override String get serverUrlHelper => 'La dirección de tu instancia de Seerr';
	@override String get checkServer => 'Continuar';
	@override String get signInWithJellyfin => 'Iniciar sesión con Jellyfin';
	@override String get signInWithEmby => 'Iniciar sesión con Emby';
	@override String get signInWithLocal => 'Usar una cuenta local';
	@override String get email => 'Correo electrónico';
	@override String get noSignInMethods => 'Esta instancia de Seerr no ofrece ningún método de inicio de sesión compatible con Luroka.';
	@override String get instance => 'Instancia';
	@override String get disconnectConfirm => '¿Desconectar Seerr?';
	@override String get disconnectConfirmBody => 'Luroka olvidará esta instancia de Seerr. Reconecta cuando quieras.';
	@override String get request => 'Solicitar';
	@override String get request4k => 'Solicitar en 4K';
	@override String get seasons => 'Temporadas';
	@override String get allSeasons => 'Todas las temporadas';
	@override String get chooseEpisodes => 'Elegir episodios';
	@override String get nextEpisode => 'Siguiente episodio que falta';
	@override String get nextFiveEpisodes => 'Siguientes 5 episodios que faltan';
	@override String episodeSelectionCount({required Object episodes}) => 'Selección: ${episodes}';
	@override String episodeSelectionEstimate({required Object episodes}) => 'Selección: unos ${episodes}';
	@override String largeEpisodeRequest({required Object limit}) => 'Esta solicitud incluye más de ${limit} episodios. Puedes continuar o seleccionar menos.';
	@override String episodesSelected({required Object episodes}) => 'Episodios seleccionados: ${episodes}';
	@override String get requestEpisodes => 'Solicitar episodios';
	@override String get episodeListFailed => 'No se pudieron cargar los episodios de esta temporada.';
	@override String get episodeRequestsUnavailable => 'Este servidor no permite solicitar episodios individuales.';
	@override String get episodeTitleNotMatched => 'Esta serie no tiene ID de TMDB. Intenta encontrarla con la búsqueda de Seerr.';
	@override String seasonEpisode({required Object season, required Object episode}) => 'Temporada ${season}, episodio ${episode}';
	@override String get advancedOptions => 'Avanzado';
	@override String get destinationServer => 'Servidor de destino';
	@override String get qualityProfile => 'Perfil de calidad';
	@override String get rootFolder => 'Carpeta raíz';
	@override String get languageProfile => 'Perfil de idioma';
	@override String get tags => 'Etiquetas';
	@override String get noTags => 'Sin etiquetas';
	@override String defaultOption({required Object name}) => '${name} (predeterminado)';
	@override String get animeNote => 'Esta serie es un anime.';
	@override String get requestSubmitted => 'Solicitud enviada';
	@override String requestFailed({required Object error}) => 'La solicitud falló: ${error}';
	@override String get requestsLoadFailed => 'No se pudieron cargar las opciones de solicitud';
	@override String get nothingToRequest => 'Todo ya está disponible o solicitado.';
	@override String get statusAvailable => 'Disponible';
	@override String get statusPartiallyAvailable => 'Parcialmente disponible';
	@override String get notifyMe => 'Avisarme cuando esté disponible';
	@override String get notificationsOn => 'Avisos activados';
	@override String get alreadyRequested => 'Ya se ha solicitado';
	@override String get monitoring => 'Se está siguiendo este título. Te avisaremos en Luroka cuando aparezca en tu biblioteca.';
	@override String get watchingAvailability => 'En espera de disponibilidad';
	@override String get stopWatching => 'Desactivar avisos';
	@override String get requestMissing => 'Solicitar temporadas que faltan';
	@override String get requestAgain => 'Volver a solicitar';
	@override String get watchFailed => 'No se pudieron actualizar los avisos.';
	@override String get statusRequested => 'Solicitado';
	@override String get statusProcessing => 'Procesando';
	@override String get statusBlocklisted => 'En la lista de bloqueo';
	@override String couldNotReach({required Object url, required Object error}) => 'No se pudo conectar con ${url}: ${error}';
	@override String noInstanceAtUrl({required Object url, required Object status}) => 'No hay ninguna instancia de Seerr en ${url} (HTTP ${status})';
	@override String get behindAuthProxy => 'Un proxy inverso con autenticación (SSO o autenticación HTTP) respondió en lugar de Seerr. Luroka no puede iniciar sesión a través de él: permite que la ruta /api/v1 de Seerr omita el proxy para esta aplicación, o usa una dirección que llegue a Seerr directamente.';
	@override String get invalidUrl => 'Introduce una dirección de servidor como https://seerr.example.com';
	@override String get quickConnectUnsupported => 'Esta instancia de Seerr no admite Quick Connect. Necesita Seerr 3.4 o más reciente.';
	@override String get notInitialized => 'Esta instancia de Seerr no ha completado la configuración inicial';
	@override String get noPlexTokenForReauth => 'No hay ningún token de Plex disponible para volver a iniciar sesión';
	@override String get noStoredCredentials => 'No hay credenciales guardadas disponibles para volver a iniciar sesión';
	@override String get signInRejected => 'Se rechazó el inicio de sesión';
	@override String get noSessionCookie => 'Seerr no proporcionó una cookie de sesión';
	@override String get freshCookieRejected => 'Seerr rechazó la nueva cookie de sesión';
	@override String get noUserInformation => 'Seerr no devolvió información del usuario';
	@override String get sessionRejectedAfterReauth => 'La sesión fue rechazada después de volver a iniciar sesión';
	@override String get permissionDenied => 'Seerr denegó esta acción: tu cuenta ya no tiene el permiso necesario';
	@override String get permissionRevoked => 'Ya no tienes permiso para solicitar esto';
}

// Path: services
class _Translations$services$es extends Translations$services$en {
	_Translations$services$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Servicios';
	@override String get hubSubtitle => 'Sincroniza tu progreso de visualización y solicita nuevos títulos.';
	@override String get discoverySection => 'Descubrimiento y solicitudes';
	@override String get trackingSection => 'Seguimiento y listas';
	@override String get seerrDescription => 'Busca películas y series y envía solicitudes desde tu servidor Seerr.';
	@override String get tmdbDescription => 'Descubre películas y series, carteles, valoraciones y detalles.';
	@override String get traktDescription => 'Haz seguimiento de películas y series, sincroniza el estado de visionado y gestiona tu lista.';
	@override String get malDescription => 'Mantén sincronizados tu lista de anime y tu progreso de visionado.';
	@override String get anilistDescription => 'Sigue anime y sincroniza tu progreso con AniList.';
	@override String get simklDescription => 'Haz seguimiento de películas, series y anime con Simkl.';
	@override String get mdblistDescription => 'Conecta tus listas y valoraciones de películas de MDBList.';
	@override String connectionIntro({required Object service}) => 'Conecta ${service} a tu perfil actual de Luroka. Puedes gestionar esta conexión y sus opciones aquí cuando quieras.';
	@override String connectService({required Object service}) => 'Conectar ${service}';
	@override String get seerrConnectDescription => 'Conecta tu servidor Seerr para descubrir y solicitar películas y series desde Luroka.';
	@override String get seerrServerStep => 'Empieza con la dirección que usas para abrir Seerr. Comprobaremos qué métodos de inicio de sesión admite tu servidor.';
	@override String get seerrSignInStep => 'Elige un método de inicio de sesión compatible con tu servidor.';
	@override String get integrations => 'Integraciones';
	@override String get notConnected => 'No conectado';
	@override String connectedAs({required Object username}) => 'Conectado como @${username}';
	@override String get scrobble => 'Registrar progreso automáticamente';
	@override String get scrobbleDescription => 'Actualiza tu lista cuando termines un episodio o película.';
	@override String disconnectConfirm({required Object service}) => '¿Desconectar ${service}?';
	@override String disconnectConfirmBody({required Object service}) => 'Luroka dejará de actualizar ${service}. Reconecta cuando quieras.';
	@override String connectFailed({required Object service}) => 'No se pudo conectar a ${service}. Inténtalo de nuevo.';
	@override late final _Translations$services$names$es names = _Translations$services$names$es._(_root);
	@override late final _Translations$services$simklReconnect$es simklReconnect = _Translations$services$simklReconnect$es._(_root);
	@override late final _Translations$services$deviceCode$es deviceCode = _Translations$services$deviceCode$es._(_root);
	@override late final _Translations$services$oauthProxy$es oauthProxy = _Translations$services$oauthProxy$es._(_root);
	@override late final _Translations$services$pendingAuth$es pendingAuth = _Translations$services$pendingAuth$es._(_root);
	@override late final _Translations$services$libraryFilter$es libraryFilter = _Translations$services$libraryFilter$es._(_root);
}

// Path: offlineRecovery
class _Translations$offlineRecovery$es extends Translations$offlineRecovery$en {
	_Translations$offlineRecovery$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tus servidores están fuera de línea';
	@override String get description => 'Tus descargas aún están disponibles. Intente volver a conectarse cuando su servidor vuelva a funcionar o agregue otro servidor.';
	@override String get appleTvDescription => 'Luroka no pudo comunicarse con sus servidores de medios. Intente volver a conectarse cuando estén disponibles o agregue otro servidor para continuar viendo.';
	@override String get kidsDescription => 'No pudimos comunicarnos con su servidor multimedia. Intente volver a conectarse o pida ayuda a sus padres.';
	@override String get retrying => 'Conectando…';
	@override String get addServer => 'Agregar un servidor';
}

// Path: releaseUpdates
class _Translations$releaseUpdates$es extends Translations$releaseUpdates$en {
	_Translations$releaseUpdates$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get manualInstructions => 'Descargue el archivo de versión de GitHub, extraiga APK e instálelo en su dispositivo Android.';
	@override String get tvInstructions => 'Abra esta dirección en su teléfono o computadora, o escanee el código QR para descargar la versión.';
	@override String get pressBackAgain => 'Presione Atrás nuevamente para salir de la reproducción.';
}

// Path: profileIntegrations
class _Translations$profileIntegrations$es extends Translations$profileIntegrations$en {
	_Translations$profileIntegrations$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Haz tuyo Luroka';
	@override String get description => 'Conecte sus servicios favoritos para realizar un seguimiento de lo que mira y solicitar nuevas películas y programas. Cada perfil Luroka tiene sus propias conexiones.';
	@override String get step => 'Integraciones opcionales';
	@override String get examples => 'Trakt · Simkl · AniList · MyAnimeList · Seerr';
	@override String get connect => 'Explorar integraciones';
	@override String get later => 'Configurar más tarde';
	@override String get manage => 'Gestionar integraciones';
	@override String forProfile({required Object name}) => 'Conexiones para ${name}';
}

// Path: profileSetupGuide
class _Translations$profileSetupGuide$es extends Translations$profileSetupGuide$en {
	_Translations$profileSetupGuide$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get useDefaults => 'Usar valores predeterminados';
	@override String get tabletSpotlightStyle => 'Estilo destacado en tableta';
	@override String get spotlightClassic => 'Clásico';
	@override String get spotlightMarquee => 'Marquesina';
	@override String get spotlightTonight => 'Selecciones de esta noche';
	@override String get phoneSpotlight => 'Destacado cinematográfico en el teléfono';
	@override String get phoneSpotlightCinematic => 'Imagen horizontal con el título superpuesto';
	@override String get phoneSpotlightClassic => 'Tarjeta de póster clásica';
	@override String get title => 'Configuración del perfil';
	@override String get description => 'Elija cómo se ve y se siente Luroka para este perfil en este dispositivo. Puedes cambiar todo más tarde en Configuración.';
	@override String get appearanceStep => 'Apariencia';
	@override String get homeStep => 'Tu pantalla de inicio';
	@override String get preview => 'Vista previa';
	@override String get previewTitle => 'Tu hogar';
	@override String get previewPoster => 'Póster';
	@override String get posterArtwork => 'Sólo ilustraciones';
	@override String get posterWithDetails => 'Mostrar detalles del cartel';
	@override String get musicDescription => 'Reproduzca el tema de una película o programa mientras su página de detalles esté abierta, cuando esté disponible.';
	@override String get moreThemes => 'Más temas';
	@override String get fewerThemes => 'Menos temas';
	@override String get spotlightHeading => '¿Qué debería aparecer en Spotlight?';
	@override String get progressHeading => 'Continuar mirando y siguiente';
	@override String get skip => 'Usa los valores predeterminados y comienza a mirar';
	@override String get finish => 'empezar a mirar';
	@override String get back => 'Atrás';
	@override String get kContinue => 'Continuar';
	@override String get chooseLater => 'Elija bibliotecas más tarde';
	@override String get libraryScope => 'Esto cambia lo que aparece en Luroka para este perfil; no cambia los permisos del servidor.';
	@override String get createdTitle => 'Perfil creado';
	@override String get createdDescription => 'Tu nuevo perfil está listo. Su propietario podrá personalizarlo la primera vez que lo abra.';
	@override String get switchProfile => 'Cambiar a este perfil';
	@override String get stayHere => 'Permanecer en el perfil actual';
}

// Path: animeFavorites
class _Translations$animeFavorites$es extends Translations$animeFavorites$en {
	_Translations$animeFavorites$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get filter => 'animado';
	@override String get manage => 'Administrar anime';
	@override String get description => 'La detección automática utiliza nombres de bibliotecas de anime y etiquetas o ID de anime disponibles. Elija bibliotecas y corrija favoritos individuales. Las opciones se guardan en este dispositivo para su perfil.';
	@override String get libraries => 'Bibliotecas de anime';
	@override String get libraryHint => 'Las bibliotecas denominadas Anime se reconocen automáticamente. Seleccione una biblioteca para cambiar su clasificación.';
	@override String get titles => 'Títulos favoritos';
	@override String get titleHint => 'Selecciona un título para marcarlo como anime o corregir una coincidencia automática.';
	@override String get automatic => 'Automático';
	@override String get include => 'animado';
	@override String get exclude => 'no animado';
	@override String get automaticIncluded => 'Automático · Anime';
	@override String get automaticExcluded => 'Automático · No anime';
	@override String get noLibraries => 'No hay bibliotecas conectadas disponibles.';
	@override String get noTitles => 'No hay películas o programas favoritos disponibles.';
	@override String get empty => 'No se encontraron favoritos de anime. Consulta tus bibliotecas de anime o marca un título como anime.';
	@override String get saveFailed => 'No se pudo guardar la configuración del anime. Por favor inténtalo de nuevo.';
}

// Path: addServer
class _Translations$addServer$es extends Translations$addServer$en {
	_Translations$addServer$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String addMediaBrowserTitle({required Object product}) => 'Añadir servidor ${product}';
	@override String get serverUrls => 'Direcciones URL del servidor';
	@override String get serverUrlsHelper => 'Se permiten varias URL, separadas por comas.';
	@override String get findServer => 'Buscar servidor';
	@override String searchingLocalMediaBrowserServers({required Object product}) => 'Buscando servidores ${product} locales...';
	@override String localMediaBrowserServers({required Object product}) => 'Servidores ${product} guardados y cercanos';
	@override String get username => 'Usuario';
	@override String get password => 'Contraseña';
	@override String get signIn => 'Iniciar sesión';
	@override String get change => 'Cambiar';
	@override String get required => 'Obligatorio';
	@override String couldNotReachServer({required Object error}) => 'No se pudo conectar con el servidor: ${error}';
	@override String signInFailed({required Object error}) => 'Error al iniciar sesión: ${error}';
	@override String quickConnectFailed({required Object error}) => 'Quick Connect ha fallado: ${error}';
	@override String get addPlexTitle => 'Iniciar sesión con Plex';
	@override String get pinExpired => 'El PIN caducó antes de iniciar sesión. Inténtalo de nuevo.';
	@override String failedToRegisterAccount({required Object error}) => 'No se pudo registrar la cuenta: ${error}';
	@override String enterMediaBrowserUrlError({required Object product}) => 'Introduce la URL de tu servidor ${product}';
	@override String get addConnectionTitle => 'Añadir conexión';
	@override String addConnectionTitleScoped({required Object name}) => 'Añadir a ${name}';
	@override String get signInWithPlexCard => 'Iniciar sesión con Plex';
	@override String get signInWithPlexCardSubtitle => 'Autoriza este dispositivo. Se añaden servidores compartidos.';
	@override String get signInWithPlexCardSubtitleScoped => 'Autoriza una cuenta Plex. Los usuarios de Inicio se convierten en perfiles.';
	@override String connectToMediaBrowserCard({required Object product}) => 'Conectar a ${product}';
	@override String get connectToMediaBrowserCardSubtitle => 'Introduce la URL de tu servidor, el nombre de usuario y la contraseña.';
	@override String connectToMediaBrowserCardSubtitleScoped({required Object product, required Object name}) => 'Inicia sesión en tu servidor ${product}. Se vincula a ${name}.';
	@override String get borrowFromAnotherProfile => 'Tomar prestado de otro perfil';
	@override String get borrowFromAnotherProfileSubtitle => 'Reutiliza la conexión de otro perfil. Los perfiles protegidos con PIN requieren un PIN.';
	@override String get invalidCredentials => 'Usuario o contraseña no válidos';
	@override String get authResponseNotJson => 'La respuesta de autenticación no era un JSON válido';
	@override String get authResponseIncomplete => 'La respuesta de inicio de sesión del servidor estaba incompleta';
	@override String get quickConnectRejected => 'Quick Connect fue rechazado por el servidor';
	@override String get quickConnectNotJson => 'La respuesta de Quick Connect no era un JSON válido';
	@override String get quickConnectMissingFields => 'La respuesta de Quick Connect no incluye el código o el secreto';
	@override String get quickConnectPollRejected => 'El servidor rechazó el sondeo de Quick Connect';
	@override String get serverTimedOut => 'El servidor no respondió a tiempo';
	@override String get responseNotJson => 'La respuesta del servidor no era un JSON válido';
	@override String responseMissingIdentity({required Object product}) => 'A la respuesta le falta un ID o el nombre del servidor. ¿Es este un servidor ${product}?';
	@override String probeFailed({required Object error}) => 'No se pudo conectar con el servidor: ${error}';
	@override String enterAtLeastOneUrl({required Object product}) => 'Introduce al menos una URL de servidor ${product}';
	@override String noReachableServer({required Object product}) => 'No se encontró ningún servidor ${product} accesible';
	@override String urlsPointToDifferentServers({required Object product}) => 'Estas URL apuntan a servidores ${product} distintos';
	@override String urlDoesNotMatchServer({required Object product}) => 'Esta URL no corresponde al servidor ${product}';
	@override String get redirectUnsupported => 'El servidor redirigió a una URL no compatible';
	@override String redirectDifferentHost({required Object product}) => 'El servidor redirigió a un host diferente. Introduce directamente la URL final de ${product}.';
	@override String get redirectInsecure => 'El servidor redirigió de HTTPS a una URL no segura';
	@override String redirectUnsupportedEnterFinal({required Object product}) => 'El servidor redirigió a una URL no compatible. Introduce directamente la URL final de ${product}.';
}

// Path: episodeDetails
class _Translations$episodeDetails$es extends Translations$episodeDetails$en {
	_Translations$episodeDetails$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get previous => 'Episodio anterior';
	@override String get next => 'Siguiente episodio';
}

// Path: tvEdgeMenu
class _Translations$tvEdgeMenu$es extends Translations$tvEdgeMenu$en {
	_Translations$tvEdgeMenu$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Navegación en la TV';
	@override String get top => 'Barra superior';
	@override String get both => 'Barra superior + menú lateral';
	@override String get hint => 'Pulsa Izquierda desde el primer elemento de una fila para abrir el menú lateral. Pulsa Derecha o Atrás para volver.';
	@override String get browse => 'Explorar';
	@override String get more => 'Más';
	@override String get closeHint => 'Derecha o Atrás para cerrar';
	@override String get tryMenu => 'Probar la navegación';
	@override String get allLibraries => 'Todas las bibliotecas';
}

// Path: showDetailLayout
class _Translations$showDetailLayout$es extends Translations$showDetailLayout$en {
	_Translations$showDetailLayout$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mostrar diseño de detalles';
	@override String get description => 'Elige cómo se presentan las series y los episodios en la televisión.';
	@override String get cinematic => 'Cinematográfico';
	@override String get compact => 'Lista de episodios compacta';
	@override String get seasons => 'Elegir una temporada';
	@override String get episodes => 'Episodios';
	@override String get details => 'Detalles';
	@override String get cast => 'Reparto';
	@override String get related => 'Más como esto';
}

// Path: iconStyles
class _Translations$iconStyles$es extends Translations$iconStyles$en {
	_Translations$iconStyles$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Estilo de iconos';
	@override String get description => 'Elige el aspecto de los controles de la aplicación. Los cambios se aplican a este perfil.';
	@override String get current => 'Luroka Bold';
	@override String get outline => 'Contorno Material';
	@override String get lucide => 'Lucide';
	@override String get lucideDescription => 'Iconos de líneas limpias con alternativas de Material para los símbolos no disponibles.';
}

// Path: kidsUi
class _Translations$kidsUi$es extends Translations$kidsUi$en {
	_Translations$kidsUi$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get labelMoonlight => 'Luz de la luna';
	@override String get labelGalaxy => 'Galaxia';
	@override String get labelRedCarpet => 'Alfombra roja';
	@override String get labelTreehouse => 'Casa del árbol';
	@override String get labelBeach => 'Playa';
	@override String get labelCastle => 'Castillo';
	@override String get labelCamping => 'Acampar';
	@override String get labelWinter => 'Invierno';
	@override String get labelUnderwater => 'Bajo el agua';
	@override String get labelTapYourFavourite => 'Toca tu favorito';
	@override String get labelDecideLater => 'Decidir más tarde';
	@override String get labelGettingYourMovieReady => 'Preparando tu película...';
	@override String get labelSkipIntro => 'Saltar introducción';
	@override String get labelWatchLater => 'Ver más tarde';
	@override String get labelSavedToWatchLater => 'Guardado para verlo más tarde';
	@override String get labelRemovedFromWatchLater => 'Eliminado de Ver más tarde';
	@override String get labelCarousel => 'Carrusel';
	@override String get labelBeforeBed => 'Antes de acostarse';
	@override String get labelNewForYou => 'Nuevo para ti';
	@override String get labelLittleKids => 'Niños pequeños';
	@override String get labelWorlds => 'Mundos';
	@override String get labelExploreWorlds => 'Explora mundos';
	@override String get labelCharacters => 'Personajes';
	@override String get labelDinosaurs => 'Dinosaurios';
	@override String get labelDinos => 'Dinosaurios';
	@override String get labelLibraryListUnavailableCheckYourServerConnection => 'Lista de bibliotecas no disponible. Verifique la conexión de su servidor.';
	@override String get labelServerLibraryListIncompleteCheckServerAvailability => 'Lista de bibliotecas del servidor incompleta. Consultar disponibilidad del servidor.';
	@override String get labelNoLibrariesReturnedByTheConnectedServers => 'No hay bibliotecas devueltas por los servidores conectados.';
	@override String get labelTravel => 'Viajar';
	@override String get labelWatchAgain => 'Volver a ver';
	@override String get labelChooseATitle => 'Elige un título';
	@override String get labelAllTitles => 'Todos los títulos';
	@override String get labelQuickWatch => 'Para ver en un rato';
	@override String get labelAddedToMyFavourites => 'Agregado a Mis favoritos';
	@override String get labelRemovedFromMyFavourites => 'Eliminado de Mis favoritos';
	@override String get labelPickAStory => 'Elige una historia';
	@override String get labelNotTonight => 'Esta noche no';
	@override String get labelIdWatchIt => 'Yo la vería';
	@override String get labelLoveIt => '¡Me encanta!';
	@override String get labelAnything => 'Cualquier cosa';
	@override String get labelViewer => 'Visor';
	@override String get labelNewToUs => 'Nuevo para nosotros';
	@override String get labelFavourites => 'Favoritos';
	@override String get labelNoTakersThisTimeTryShufflingTheMovies => 'Esta vez no hay interesados. Intente mezclar las películas.';
	@override String get labelThisMovieIsNoLongerAvailableForEveryone => 'Esta película ya no está disponible para todos.';
	@override String get labelOff => 'Desactivado';
	@override String get labelShuffle => 'Barajar';
	@override String get labelGuest => 'Invitado';
	@override String get labelAddSomeone => 'Agregar a alguien';
	@override String get labelMum => 'Mamá';
	@override String get labelDad => 'Papá';
	@override String get labelFriend => 'Amigo';
	@override String get labelEnterAName => 'Introduce un nombre';
	@override String get labelChooseADifferentName => 'Elija un nombre diferente.';
	@override String get labelCancel => 'Cancelar';
	@override String get labelAdd => 'Añadir';
	@override String get labelFamilyNight => 'Noche en familia';
	@override String get labelJustMe => 'Solo yo';
	@override String get labelWatchTogether => 'Ver juntos';
	@override String get labelPastNights => 'Noches anteriores';
	@override String get labelEveryoneVotesGuestsFollowTheChildrensViewingLimits => 'Todos votan. Los invitados siguen los límites de visualización de los niños.';
	@override String get labelContinue => 'Continuar';
	@override String get labelFunny => 'Divertido';
	@override String get labelMagic => 'Magia';
	@override String get labelAdventure => 'Aventura';
	@override String get labelAnimals => 'Animales';
	@override String get labelSleepy => 'Sueño';
	@override String get labelAnyLength => 'Cualquier longitud';
	@override String get labelUpTo30Min => 'Hasta 30 minutos';
	@override String get labelUpTo1Hour => 'Hasta 1 hora';
	@override String get labelFullMovie => 'Película completa';
	@override String get labelSkipAndSurpriseUs => 'Salta y sorpréndenos';
	@override String get labelFindMovies => 'Encontrar películas';
	@override String get labelPickForUs => 'Elige por nosotros';
	@override String get labelAllMatchingMoviesAreAlreadyHere => 'Todas las películas coincidentes ya están aquí.';
	@override String get labelChooseAnotherMovie => 'Elige otra película';
	@override String get labelNoMatchesYetTryAnotherMoodOrLength => 'Aún no hay coincidencias. Pruebe con otro estado de ánimo o duración.';
	@override String get labelStartVoting => 'Empezar a votar';
	@override String get labelPickForMe => 'Elige por mi';
	@override String get labelBrowseAll => 'Explorar todo';
	@override String get labelReplaceLast => 'Reemplazar último';
	@override String get labelAddMovie => 'Agregar película';
	@override String get labelChooseYourMovie => 'Elige tu película';
	@override String get label01Or2Points => '0, 1 o 2 puntos';
	@override String get labelStillTiedARandomDrawPickedThisMovie => '¡Todavía empatado! Un sorteo aleatorio eligió esta película.';
	@override String get labelStartMovie => 'Iniciar película';
	@override String get labelHideResults => 'Ocultar resultados';
	@override String get labelSeeResults => 'Ver resultados';
	@override String get labelVoteAgain => 'Votar de nuevo';
	@override String get labelMoviesYouStartHereWillAppearOnThis => 'Las películas que comiences aquí aparecerán en este estante.';
	@override String get labelCouldNotSaveYourCinema => 'No se pudo guardar tu cine.';
	@override String get labelDidYouEnjoyIt => '¿Lo disfrutaste?';
	@override String get labelLovedIt => 'Me encantó';
	@override String get labelItWasGood => 'Fue bueno';
	@override String get labelNotForMe => 'No para mi';
	@override String get labelCouldNotSaveYourRating => 'No se pudo guardar tu calificación.';
	@override String get labelMovieNight => 'Noche de cine';
	@override String get labelWhosWatching => '¿Quién está mirando?';
	@override String get labelWhatsTheMood => '¿Cuál es el estado de ánimo?';
	@override String get labelChooseAMoodAndALength => 'Elija un estado de ánimo y una duración.';
	@override String get labelTonightsNominees => 'Los nominados de esta noche';
	@override String get labelChooseAMovieOrBrowseAll => 'Elija una película o explore todas.';
	@override String get labelChooseAPosterToReplaceIt => 'Elija un cartel para reemplazarlo.';
	@override String get labelYourVotesArePrivate => 'Tus votos son privados.';
	@override String get labelReady => 'Listo';
	@override String get labelItsATie => '¡Es un empate!';
	@override String get labelRateTheFinalistsAgainAnotherTieGoesTo => 'Vuelve a valorar a los finalistas. Otro empate pasa a un sorteo aleatorio.';
	@override String get labelFinalVote => 'Votación final';
	@override String get labelStillTied => '¡Todavía empatado!';
	@override String get labelLetTheWheelDecide => 'Deja que la rueda decida.';
	@override String get labelTonightsMovie => 'La película de esta noche';
	@override String get labelTonightsWinner => '¡El ganador de esta noche!';
	@override String get labelChosenByDraw => 'Elegido por sorteo';
	@override String get labelChooseAMovieToRateIt => 'Elija una película para calificarla.';
	@override String get labelYourCinema => 'Tu cine';
	@override String get labelRememberedForYourNextMovieNight => 'Recordado para tu próxima noche de cine.';
	@override String get labelNoIntro => 'Sin introducción';
	@override String get labelOriginal => 'Originales';
	@override String get labelLagoon => 'Laguna';
	@override String get labelPeach => 'Durazno';
	@override String get labelLilac => 'Lila';
	@override String get labelSailor => 'Marinero';
	@override String get labelExplorer => 'Explorador';
	@override String get labelBest => 'Mejor';
	@override String get labelMovies => 'Películas';
	@override String get labelLibraryUnavailable => 'Biblioteca no disponible';
	@override String get labelNoMorePermittedEpisodesAvailable => 'No hay más episodios permitidos disponibles';
	@override String get labelWholeSeason => 'Toda la temporada';
	@override String get labelSaveSelection => 'Guardar selección';
	@override String get labelCouldNotLoadEpisodesTryAgain => 'No se pudieron cargar episodios. Intentar otra vez.';
	@override String get labelNoMoviesFitThisTripTryMoreTime => 'No hay películas que se ajusten a este viaje. Prueba con más tiempo o espacio libre.';
	@override String get labelSelected => 'Seleccionado';
	@override String get labelDownloaded => 'Descargado';
	@override String get labelSmallest => 'Más pequeño';
	@override String get labelPackForMyTrip => 'Empacar para mi viaje';
	@override String get labelPickYourTripLengthAndFilePreferencePack => 'Elija la duración de su viaje y su preferencia de archivo. Pack para mi viaje reemplaza la selección con películas que encajan. La calidad depende de las versiones disponibles.';
	@override String get labelSearchTitles => 'Buscar títulos';
	@override String get labelJumpToLetter => 'Saltar a la letra';
	@override String get labelAll => 'Todos';
	@override String get labelShows => 'Series de TV';
	@override String get labelNoTitlesHereYet => 'Aún no hay títulos aquí';
	@override String get labelCouldNotCancelDownload => 'No se pudo cancelar la descarga';
	@override String get labelShow => 'Serie de TV';
	@override String get labelContinueWatching => 'Seguir viendo';
	@override String get labelShortAdventures => 'Aventuras cortas';
	@override String get labelMiniMovies => 'Minipelículas';
	@override String get labelSomethingNew => 'Algo nuevo';
	@override String get labelFindMoreShows => 'Encuentra más programas';
	@override String get labelResume => 'Reanudar';
	@override String get labelPlay => 'Reproducir';
	@override String get labelStartWatching => 'Empezar a mirar';
	@override String get labelPreviousTitle => 'Título anterior';
	@override String get labelNextTitle => 'Siguiente título';
	@override String get labelDetails => 'Detalles';
	@override String get labelRemoveFavourite => 'Eliminar favorito';
	@override String get labelAddFavourite => 'Agregar favorito';
	@override String get labelRemoveFromWatchLater => 'Quitar de Ver más tarde';
	@override String get labelAddToWatchLater => 'Añadir para ver más tarde';
	@override String get labelPlayAgain => 'Jugar de nuevo';
	@override String get labelMoreEpisodes => 'Más episodios';
	@override String get labelJustOneEpisode => 'Solo un episodio';
	@override String get labelFinishAMovieOrEpisodeAndItWill => 'Termina una película o episodio y aparecerá aquí.';
	@override String get labelYourFinishedStoriesArentAvailableRightNow => 'Tus historias terminadas no están disponibles en este momento.';
	@override String get labelChooseYourFirstStoryForThisCollection => 'Elige tu primera historia para esta colección.';
	@override String get labelNoStoriesFitThisTimeTryALonger => 'Esta vez no caben historias. Pruebe una opción más larga.';
	@override String get labelPickAnotherStory => 'Elige otra historia';
	@override String get labelAddTitles => 'Agregar títulos';
	@override String get labelKidsRadio => 'Radio para niños';
	@override String get labelMyFavourites => 'Mis favoritos';
	@override String get labelSomeStoriesAreUnavailable => 'Algunas historias no están disponibles';
	@override String get labelSeeAll => 'Ver todo';
	@override String get labelMyCollections => 'Mis colecciones';
	@override String get labelEditCollections => 'Editar colecciones';
	@override String get labelPrepareForTravelParentPin => 'Prepárese para viajar · PIN de padres';
	@override String get labelWaitingForAnAvailableCopy => 'Esperando una copia disponible';
	@override String get labelWaitingForTheHostToPickAMovie => 'Esperando que el anfitrión elija una película';
	@override String get labelThemeColour => 'Color del tema';
	@override String get labelDefault => 'Predeterminado';
	@override String get labelSaved => 'Guardado';
	@override String get labelCouldNotPlayThisTrack => 'No se pudo reproducir esta pista.';
	@override String get labelNoApprovedTracksAvailableRightNow => 'No hay pistas aprobadas disponibles en este momento.';
	@override String get labelSleepTimer => 'Temporizador de sueño';
	@override String get labelMusicAndStoriesPickedByAParent => 'Música e historias elegidas por uno de los padres.';
	@override String get labelTravelMyDownloads => 'Viajes • Mis descargas';
	@override String get labelWaitingForAParent => 'Esperando a un padre';
	@override String get labelAskAParent => 'Pregúntale a un padre';
	@override String get labelHomeStyle => 'Estilo hogareño';
	@override String get labelAuto => 'Automático';
	@override String get labelKids => 'Niños';
	@override String get labelOlderKids => 'Niños mayores';
	@override String get labelMyCompanion => 'Mi compañero';
	@override String get labelReadFocusedTitlesAloud => 'Leer títulos enfocados en voz alta';
	@override String get labelHomeAvatarAccessory => 'Accesorio de avatar para el hogar';
	@override String get labelOutfit => 'Traje';
	@override String get labelColour => 'Color';
	@override String get labelFamilyIntelligence => 'Inteligencia familiar';
	@override String get labelCheckAgeRatingsReviewTitlesAndSetContent => 'Verifique las clasificaciones por edades, revise los títulos y establezca límites de contenido';
	@override String get labelSensitiveContent => 'Contenido sensible';
	@override String get labelHidesMatchesInEnglishDescriptionsGenresAndAdvisories => 'Oculta coincidencias en descripciones, géneros y avisos en inglés. Las etiquetas faltantes o incompletas pueden perder escenas.';
	@override String get labelTravelDownloadAllowance => 'Subsidio de descarga de viaje';
	@override String get labelUsesReportedMediaSizesExistingDownloadsAreKept => 'Utiliza tamaños de medios informados. Las descargas existentes se mantienen.';
	@override String get labelNoLimit => 'Sin límite';
	@override String get labelPlayTheNextEpisodeAutomatically => 'Reproduce el siguiente episodio automáticamente';
	@override String get labelAlwaysOffInTheLast30MinutesBefore => 'Siempre apagado en los últimos 30 minutos antes de acostarse.';
	@override String get labelOnlyStartMoviesThatFitBeforeBedtime => 'Empiece solo películas que encajen antes de acostarse';
	@override String get labelUsesTheFullRuntimeMoviesWithoutARuntime => 'Utiliza el tiempo de ejecución completo. Las películas sin tiempo de ejecución necesitan que esto esté desactivado.';
	@override String get labelSaturdayAndSunday => 'Sabado y domingo';
	@override String get labelUseDailyLimit => 'Usar límite diario';
	@override String get labelLearningHours => 'Horas de aprendizaje';
	@override String get labelOnlyTitlesMarkedByAParentInKids => 'Solo los títulos marcados por uno de los padres en los perfiles de Niños pueden reproducirse durante este horario. Sin ningún título marcado, la reproducción se bloquea.';
	@override String get labelLearningStarts => 'El aprendizaje comienza';
	@override String get labelLearningEnds => 'El aprendizaje termina';
	@override String get labelLearning => 'Aprendizaje';
	@override String get labelReviewOnThisDevice => 'Revisar en este dispositivo';
	@override String get labelAllowOnePlaybackStart => 'Permitir un inicio de reproducción';
	@override String get labelApproveThisEpisode => 'Aprobar este episodio';
	@override String get labelAlwaysApproveAgeAndLibraryRulesStillApply => 'Aprobar siempre. Se siguen aplicando las reglas de edad y biblioteca.';
	@override String get labelDeny => 'Negar';
	@override String get labelNoLibraryTitlesOnHomeOpenAMovie => 'No hay títulos de biblioteca en Inicio. Abra una película o programa y elija Perfiles infantiles.';
	@override String get labelAParentRatingCanFillAMissingRating => 'Una calificación de los padres puede completar una calificación faltante. Aún se aplican reglas de biblioteca y edad más estrictas.';
	@override String get labelParentMinimumAge => 'Edad mínima de los padres';
	@override String get labelNotSet => 'No establecido';
	@override String get labelNotAssessed => 'No evaluado';
	@override String get labelBlockThisTitle => 'Bloquear este título';
	@override String get labelConflictingTitleIdsCheckYourServerMatch => 'ID de título en conflicto · verifique la coincidencia de su servidor';
	@override String get labelBlocked => 'Bloqueado';
	@override String get labelFamilyGuide => 'Guía familiar';
	@override String get labelMovieNightCinemaIntro => 'Introducción al cine de la noche de cine';
	@override String get labelShowTheTheatreWhileTheMovieLoads => 'Muestra el cine mientras se carga la película.';
	@override String get labelWorldsLibraryCheck => 'Consulta de la biblioteca del mundo';
	@override String get labelAllAvailableLibrariesLoaded => 'Todas las bibliotecas disponibles cargadas.';
	@override String get labelCheckUsUkAndGermanCertificationsThroughTmdb => 'Consulte las certificaciones de EE. UU., Reino Unido y Alemania a través de TMDB y busque pistas de contenido en las descripciones de Cinemeta. Los cheques comparten ID de título, no detalles del niño. Las reseñas se guardan en este dispositivo.';
	@override String get labelCheckMoviesAndShowsOnHome => 'Ver películas y programas en Inicio';
	@override String get labelCheckThisTitle => 'Mira este título';
	@override String get labelOnlyVerifiedTitles => 'Sólo títulos verificados';
	@override String get labelHideUncheckedTitlesAndConflictingRatingsUntilReviewed => 'Oculte títulos no marcados y calificaciones contradictorias hasta que se revisen. Se requiere una edad conocida.';
	@override String get labelContentLimits => 'Límites de contenido';
	@override String get labelMaximumIntensityAllowed => 'Intensidad máxima permitida';
	@override String get labelUsesYourAssessmentsAndEnglishMetadataCluesUnlabelled => 'Utiliza sus evaluaciones y pistas de metadatos en inglés. Es posible que se pierdan las escenas sin etiquetar.';
	@override String get labelNeedsReview => 'Necesita revisión';
	@override String get labelCheckedTitles => 'Títulos comprobados';
	@override String get labelPyjamas => 'Pijamas';
	@override String get labelGoodnight => 'Buenas noches';
	@override String get labelFinishThisEpisode => 'Termina este episodio';
	@override String get labelRemoveFromKidsRadio => 'Quitar de la radio infantil';
	@override String get labelAddToKidsRadioRatingAndLibraryRules => 'Agregar a Kids Radio • se aplican reglas de clasificación y biblioteca';
	@override String get labelRemoveFromAskAParent => 'Quitar de Preguntar a un padre';
	@override String get labelShowTitleInAskAParent => 'Mostrar título en Pregúntale a un padre';
	@override String get labelRemoveFromLearningHours => 'Eliminar de las horas de aprendizaje';
	@override String get labelAllowDuringLearningHours => 'Permitir durante las horas de aprendizaje';
	@override String get labelRemoveFromParentPicks => 'Quitar de las selecciones de los padres';
	@override String get labelSendToParentPicks => 'Enviar a selecciones de padres';
	@override String get labelUnhide => 'Mostrar';
	@override String get labelHide => 'Ocultar';
	@override String get labelRemoveApproval => 'Quitar aprobación';
	@override String get labelApprove => 'Aprobar';
	@override String get labelApproveForAllLinkedKids => 'Aprobar para todos los niños vinculados';
	@override String get labelParentPicks => 'Selecciones de padres';
	@override String get labelSpace => 'Espacio';
	@override String get labelBecauseYouLove => 'Porque te gusta…';
	@override String get labelNewAdventures => 'Nuevas aventuras';
	@override String get labelCosyStories => 'Historias acogedoras';
	@override String get labelMadeForYou => 'Hecho para ti';
	@override String get labelFastFun => 'Rápido y divertido';
	@override String get labelHeroes => 'Héroes';
	@override String get labelFairyTales => 'Cuentos de hadas';
	@override String get labelSingAlong => 'Cantar';
	@override String get labelRobots => 'Robots';
	@override String get labelDragons => 'Dragones';
	@override String get labelMysteries => 'Misterios';
	@override String get labelSports => 'Deportes';
	@override String get labelPirates => 'Piratas';
	@override String get labelBedtime => 'Hora de dormir';
	@override String get labelTogether => 'Juntos';
	@override String get labelCrown => 'Corona';
	@override String get labelFlower => 'Flor';
	@override String get labelStar => 'Estrella';
	@override String get labelHeadphones => 'Auriculares';
	@override String get labelNone => 'Ninguno';
	@override String get labelFox => 'Zorro';
	@override String get labelBear => 'Oso';
	@override String get labelOwl => 'Búho';
	@override String get labelPanda => 'Panda';
	@override String get labelCat => 'Gato';
	@override String get labelDog => 'Perro';
	@override String get labelScaryScenes => 'Escenas de miedo';
	@override String get labelViolence => 'Violencia';
	@override String get labelStrongLanguage => 'Lenguaje fuerte';
	@override String get labelMatureThemes => 'Temas maduros';
	@override String get labelFlashingLights => 'Luces intermitentes';
	@override String get labelIntenseScenes => 'Escenas intensas';
	@override String get labelSexualContent => 'Contenido sexual';
	@override String get labelAlcoholAndDrugs => 'Alcohol y drogas';
	@override String get labelMild => 'Leve';
	@override String get labelModerate => 'Moderado';
	@override String get labelStrong => 'Fuerte';
	@override String get labelWatchRequest => 'Solicitud para ver un título';
	@override String get labelIncludingShortEpisodes => 'Incluyendo episodios cortos';
	@override String get labelSpaceUnknown => 'Espacio desconocido';
	@override String get labelUnrated => 'Sin clasificar';
	@override String get labelConnectTmdbInDiscoverForCertifications => 'Conecte TMDB en Discover para obtener certificaciones.';
	@override String get labelMovie => 'Película';
	@override String welcomeName({required Object name}) => 'Bienvenido, ${name}';
	@override String turnName({required Object name}) => 'El turno de ${name}';
	@override String passName({required Object name}) => 'Pase a ${name}';
	@override String chooseDevice({required Object name}) => 'Deja que ${name} elija';
	@override String voteDevice({required Object name}) => 'Vota por ${name}';
	@override String seatCount({required Object count}) => '${count} de 8 asientos ocupados';
	@override String voterCount({required Object number, required Object total}) => 'Votante ${number} de ${total}';
	@override String movieCount({required Object number, required Object total}) => '${number} de ${total}';
	@override String pointTotal({required Object score}) => '${score} puntos';
	@override String availableTime({required Object count}) => '${count} minutos disponibles';
	@override String minutesShort({required Object count}) => '${count} minutos';
	@override String minutesLeft({required Object count}) => 'Quedan ${count} minutos';
	@override String hoursShort({required Object count}) => '${count} horas';
	@override String cinemaName({required Object name}) => 'Cine: ${name}';
	@override String becauseTitle({required Object name}) => 'Porque viste ${name}';
	@override String addCollection({required Object name}) => 'Añadir a ${name}';
	@override String removeCollection({required Object name}) => 'Quitar de ${name}';
	@override String travelTitle({required Object count}) => 'Descargar seleccionados (${count})';
	@override String travelQueue({required Object count}) => '${count} en cola';
	@override String travelMissing({required Object count}) => '${count} no en cola. Verifique la configuración de conexión, almacenamiento y descarga.';
	@override String spaceFree({required Object size}) => '${size} disponible';
	@override String spaceSelected({required Object size}) => '${size} seleccionado';
	@override String checkingTitles({required Object number, required Object total}) => 'Comprobando ${number} de ${total}';
	@override String checkedTitles({required Object count}) => '${count} comprobado';
	@override String failedTitles({required Object count}) => '${count} no disponible';
	@override String cannotOpen({required Object name}) => 'No se pudo abrir ${name}.';
	@override String serverRating({required Object name}) => 'Servidor: ${name}';
	@override String parentRating({required Object name}) => 'Padre: ${name}';
	@override String contentClues({required Object name}) => 'Pistas de cine: ${name}';
	@override String titlesLoaded({required Object count}) => '${count} títulos cargados';
	@override String continueShow({required Object season, required Object episode}) => 'Continuar S${season} E${episode}';
	@override String episodeNumber({required Object episode}) => 'E${episode}';
	@override String seasonEpisode({required Object season, required Object episode}) => 'S${season} E${episode}';
	@override String get labelEmotionalDistress => 'Angustia emocional';
	@override String get labelRooftops => 'Tejados';
	@override String get labelMoonrise => 'Salida de la luna';
	@override String get labelSunlitCoast => 'Costa soleada';
	@override String get labelAfterglow => 'Resplandor';
}

// Path: appIcon.names
class _Translations$appIcon$names$es extends Translations$appIcon$names$en {
	_Translations$appIcon$names$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get midnight => 'Medianoche';
	@override String get ember => 'Brasa';
	@override String get paper => 'Papel';
	@override String get oled => 'OLED';
	@override String get line => 'Línea';
	@override String get ocean => 'Océano';
	@override String get ultraviolet => 'Ultravioleta';
	@override String get matcha => 'Matcha';
	@override String get sunset => 'Atardecer';
	@override String get gold => 'Oro';
	@override String get titanium => 'Titanio';
	@override String get glass => 'Cristal';
	@override String get crt => 'CRT';
	@override String get vhs => 'VHS';
	@override String get synthwave => 'Synthwave';
	@override String get pixel => 'Píxel';
	@override String get neon => 'Neón';
	@override String get sticker => 'Sticker';
	@override String get ticket => 'Ticket';
	@override String get pop => 'Pop';
	@override String get strata => 'Estratos';
	@override String get facet => 'Faceta';
	@override String get tilde => 'Tilde';
}

// Path: common.ratingSource
class _Translations$common$ratingSource$es extends Translations$common$ratingSource$en {
	_Translations$common$ratingSource$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get critic => 'Críticos';
	@override String get audience => 'Público';
	@override String get imdb => 'IMDb';
	@override String get tmdb => 'TMDB';
	@override String get rottenTomatoes => 'Rotten Tomatoes';
	@override String get simkl => 'Simkl';
	@override String get mal => 'MyAnimeList';
	@override String get anilist => 'AniList';
	@override String get trakt => 'Trakt';
	@override String get rottenTomatoesCritic => 'Críticos de Rotten Tomatoes';
	@override String get rottenTomatoesAudience => 'Público de Rotten Tomatoes';
	@override String get metacritic => 'Metacritic';
	@override String get letterboxd => 'Letterboxd';
}

// Path: common.mediaKind
class _Translations$common$mediaKind$es extends Translations$common$mediaKind$en {
	_Translations$common$mediaKind$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get movie => 'Película';
	@override String get show => 'Serie';
	@override String get season => 'Temporada';
	@override String get episode => 'Episodio';
	@override String get artist => 'Artista';
	@override String get album => 'Álbum';
	@override String get track => 'Pista';
	@override String get collection => 'Colección';
	@override String get playlist => 'Lista de reproducción';
	@override String get clip => 'Clip';
	@override String get photo => 'Foto';
	@override String get folder => 'Carpeta';
}

// Path: supporter.errors
class _Translations$supporter$errors$es extends Translations$supporter$errors$en {
	_Translations$supporter$errors$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get storeUnavailable => 'Las compras no están disponibles. Comprueba que hayas iniciado sesión en la tienda y que las compras estén permitidas en este dispositivo.';
	@override String get productNotFound => 'La compra Supporter no está disponible en tu tienda ahora mismo.';
	@override String get productQueryFailed => 'No se pudo cargar el precio. Comprueba tu conexión e inténtalo de nuevo.';
	@override String get purchaseFailed => 'La compra no se completó. Inténtalo de nuevo.';
	@override String get restoreFailed => 'No se pudo alcanzar la tienda para restaurar tu compra. Inténtalo de nuevo.';
	@override String get nothingToRestore => 'No se encontró ninguna compra Supporter para esta cuenta de la tienda.';
}

// Path: themeEditor.slots
class _Translations$themeEditor$slots$es extends Translations$themeEditor$slots$en {
	_Translations$themeEditor$slots$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get bg => 'Fondo';
	@override String get surface => 'Superficie';
	@override String get outline => 'Contorno';
	@override String get text => 'Texto';
	@override String get textMuted => 'Texto secundario';
	@override String get accent => 'Acento';
}

// Path: themeEditor.contrast
class _Translations$themeEditor$contrast$es extends Translations$themeEditor$contrast$en {
	_Translations$themeEditor$contrast$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get textOnBg => 'Texto sobre fondo';
	@override String get textOnSurface => 'Texto sobre superficie';
	@override String get textMutedOnBg => 'Texto secundario sobre fondo';
	@override String get textMutedOnSurface => 'Texto secundario sobre superficie';
	@override String get accentOnBg => 'Acento sobre fondo';
	@override String get accentOnSurface => 'Acento sobre superficie';
	@override String get labelOnAccent => 'Etiqueta del botón sobre acento';
}

// Path: hotkeys.actions
class _Translations$hotkeys$actions$es extends Translations$hotkeys$actions$en {
	_Translations$hotkeys$actions$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get playPause => 'Reproducir/pausar';
	@override String get volumeUp => 'Subir volumen';
	@override String get volumeDown => 'Bajar volumen';
	@override String seekForward({required Object seconds}) => 'Avanzar (${seconds}s)';
	@override String seekBackward({required Object seconds}) => 'Retroceder (${seconds}s)';
	@override String get fullscreenToggle => 'Alternar pantalla completa';
	@override String get muteToggle => 'Activar/desactivar silencio';
	@override String get subtitleToggle => 'Activar/desactivar subtítulos';
	@override String get audioTrackNext => 'Pista de audio siguiente';
	@override String get subtitleTrackNext => 'Pista de subtítulos siguiente';
	@override String get chapterNext => 'Capítulo siguiente';
	@override String get chapterPrevious => 'Capítulo anterior';
	@override String get episodeNext => 'Episodio siguiente';
	@override String get episodePrevious => 'Episodio anterior';
	@override String get speedIncrease => 'Aumentar velocidad';
	@override String get speedDecrease => 'Disminuir velocidad';
	@override String get speedReset => 'Restablecer velocidad';
	@override String get zoomIn => 'Acercar';
	@override String get zoomOut => 'Alejar';
	@override String get zoomReset => 'Restablecer zoom';
	@override String get subSeekNext => 'Ir al subtítulo siguiente';
	@override String get subSeekPrev => 'Ir al subtítulo anterior';
	@override String get shaderToggle => 'Activar/desactivar shaders';
	@override String get skipMarker => 'Saltar introducción/créditos';
	@override String get screenshot => 'Tomar captura de pantalla';
}

// Path: videoControls.pipErrors
class _Translations$videoControls$pipErrors$es extends Translations$videoControls$pipErrors$en {
	_Translations$videoControls$pipErrors$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get androidVersion => 'Requiere Android 8.0 o más reciente';
	@override String get iosVersion => 'Requiere iOS 15.0 o más reciente';
	@override String get permissionDisabled => 'El modo de imagen en imagen está desactivado. Actívalo en los ajustes del sistema.';
	@override String get notSupported => 'El dispositivo no admite el modo de imagen en imagen';
	@override String get voSwitchFailed => 'No se pudo cambiar la salida de video para el modo de imagen en imagen';
	@override String get failed => 'No se pudo iniciar el modo de imagen en imagen';
	@override String get prepareFailed => 'No se pudo preparar el modo de imagen en imagen';
	@override String unknown({required Object error}) => 'Ocurrió un error: ${error}';
}

// Path: accountPreferences.groups
class _Translations$accountPreferences$groups$es extends Translations$accountPreferences$groups$en {
	_Translations$accountPreferences$groups$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get audioAndSubtitles => 'Audio y subtítulos';
	@override String get libraryDisplay => 'Biblioteca';
	@override String get personalMedia => 'Medios personales';
}

// Path: accountPreferences.subtitleModes
class _Translations$accountPreferences$subtitleModes$es extends Translations$accountPreferences$subtitleModes$en {
	_Translations$accountPreferences$subtitleModes$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get none => 'Seleccionado manualmente';
	@override String get noneDescription => 'No activar los subtítulos por sí solo.';
	@override String get defaultMode => 'Seguir las marcas de la pista';
	@override String get defaultModeDescription => 'Usar las marcas de predeterminada y forzada guardadas en cada pista de subtítulos.';
	@override String get always => 'Siempre activado';
	@override String get alwaysDescription => 'Activar una pista de subtítulos en el idioma preferido siempre que exista.';
	@override String get onlyForced => 'Solo subtítulos forzados';
	@override String get onlyForcedDescription => 'Cargar solo las pistas marcadas como forzadas.';
	@override String get smart => 'Mostrar con audio extranjero';
	@override String get smartDescription => 'Activar los subtítulos solo cuando el audio está en otro idioma.';
}

// Path: accountPreferences.subtitleAccessibilityOptions
class _Translations$accountPreferences$subtitleAccessibilityOptions$es extends Translations$accountPreferences$subtitleAccessibilityOptions$en {
	_Translations$accountPreferences$subtitleAccessibilityOptions$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get preferNonSdh => 'Preferir subtítulos no SDH';
	@override String get preferSdh => 'Preferir subtítulos SDH';
	@override String get onlySdh => 'Solo subtítulos SDH';
	@override String get onlyNonSdh => 'Solo subtítulos no SDH';
}

// Path: accountPreferences.forcedSubtitleOptions
class _Translations$accountPreferences$forcedSubtitleOptions$es extends Translations$accountPreferences$forcedSubtitleOptions$en {
	_Translations$accountPreferences$forcedSubtitleOptions$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get preferNonForced => 'Preferir subtítulos no forzados';
	@override String get preferForced => 'Preferir subtítulos forzados';
	@override String get onlyForced => 'Solo subtítulos forzados';
	@override String get onlyNonForced => 'Solo subtítulos no forzados';
}

// Path: accountPreferences.watchedIndicatorOptions
class _Translations$accountPreferences$watchedIndicatorOptions$es extends Translations$accountPreferences$watchedIndicatorOptions$en {
	_Translations$accountPreferences$watchedIndicatorOptions$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get none => 'Nunca';
	@override String get moviesAndShows => 'Películas y series de TV';
	@override String get movies => 'Solo películas';
	@override String get shows => 'Solo series de TV';
}

// Path: accountPreferences.mediaReviewsOptions
class _Translations$accountPreferences$mediaReviewsOptions$es extends Translations$accountPreferences$mediaReviewsOptions$en {
	_Translations$accountPreferences$mediaReviewsOptions$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get usersAndCritics => 'Usuarios y críticos';
	@override String get usersOnly => 'Solo usuarios';
	@override String get criticsOnly => 'Solo críticos';
	@override String get nobody => 'Ocultos';
}

// Path: discover.person
class _Translations$discover$person$es extends Translations$discover$person$en {
	_Translations$discover$person$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get born => 'Nacimiento';
	@override String get died => 'Fallecimiento';
	@override String get birthplace => 'Lugar de nacimiento';
	@override String dateWithAge({required Object date, required Object age}) => '${date} (${age} años)';
	@override String dateWithAgeAtDeath({required Object date, required Object age}) => '${date} (fallecido a los ${age})';
}

// Path: libraries.tabs
class _Translations$libraries$tabs$es extends Translations$libraries$tabs$en {
	_Translations$libraries$tabs$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get recommended => 'Recomendado';
	@override String get browse => 'Explorar';
	@override String get collections => 'Colecciones';
	@override String get playlists => 'Listas de reproducción';
}

// Path: libraries.groupings
class _Translations$libraries$groupings$es extends Translations$libraries$groupings$en {
	_Translations$libraries$groupings$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Agrupación';
	@override String get all => 'Todo';
	@override String get movies => 'Películas';
	@override String get shows => 'Series';
	@override String get seasons => 'Temporadas';
	@override String get episodes => 'Episodios';
	@override String get artists => 'Artistas';
	@override String get albums => 'Álbumes';
	@override String get tracks => 'Canciones';
	@override String get folders => 'Carpetas';
}

// Path: libraries.filterCategories
class _Translations$libraries$filterCategories$es extends Translations$libraries$filterCategories$en {
	_Translations$libraries$filterCategories$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get genre => 'Género';
	@override String get year => 'Año';
	@override String get contentRating => 'Clasificación por edad';
	@override String get tag => 'Etiqueta';
	@override String get unwatched => 'No vistos';
	@override String get unplayed => 'No reproducidos';
	@override String get favorites => 'Favoritos';
	@override String get filePath => 'Ruta del archivo';
}

// Path: libraries.sortLabels
class _Translations$libraries$sortLabels$es extends Translations$libraries$sortLabels$en {
	_Translations$libraries$sortLabels$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Título';
	@override String get dateAdded => 'Fecha de adición';
	@override String get releaseDate => 'Fecha de estreno';
	@override String get rating => 'Valoración';
	@override String get communityRating => 'Valoración de la comunidad';
	@override String get criticRating => 'Valoración de la crítica';
	@override String get userRating => 'Valoración del usuario';
	@override String get datePlayed => 'Fecha de reproducción';
	@override String get playCount => 'Reproducciones';
	@override String get productionYear => 'Año de producción';
	@override String get runtime => 'Duración';
	@override String get officialRating => 'Clasificación oficial';
	@override String get premiereDate => 'Fecha de estreno';
	@override String get startDate => 'Fecha de inicio';
	@override String get airTime => 'Hora de emisión';
	@override String get studio => 'Estudio';
	@override String get random => 'Aleatorio';
	@override String get dateShared => 'Fecha en que se compartió';
	@override String get latestEpisodeAirDate => 'Fecha de emisión del episodio más reciente';
	@override String get lastEpisodeDateAdded => 'Fecha en que se añadió el último episodio';
	@override String get dateDownloaded => 'Fecha de descarga';
	@override String get size => 'Tamaño';
	@override String get library => 'Biblioteca';
}

// Path: libraries.advancedFilters
class _Translations$libraries$advancedFilters$es extends Translations$libraries$advancedFilters$en {
	_Translations$libraries$advancedFilters$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get include => 'Incluir';
	@override String get exclude => 'Excluir';
	@override String get any => 'Cualquiera';
	@override String get yes => 'Sí';
	@override String get no => 'No';
	@override String not({required Object value}) => 'No ${value}';
	@override String valueCount({required Object count}) => '${count} seleccionados';
	@override String valueCountExcluded({required Object count}) => '${count} excluidos';
	@override String get searchValues => 'Buscar valores';
	@override String get noValues => 'Sin valores';
	@override String get matchContains => 'Contiene';
	@override String get matchNotContains => 'No contiene';
	@override String get matchIs => 'Es';
	@override String get matchIsNot => 'No es';
	@override String get matchBeginsWith => 'Comienza por';
	@override String get matchEndsWith => 'Termina en';
	@override String get textHint => 'Escribe para filtrar';
	@override String get from => 'Desde';
	@override String get to => 'Hasta';
	@override String range({required Object from, required Object to}) => '${from} a ${to}';
	@override String atLeast({required Object value}) => '${value} y más';
	@override String atMost({required Object value}) => 'Hasta ${value}';
	@override String dateLastDays({required Object count}) => 'Últimos ${count} días';
	@override String get dateLastYear => 'Último año';
	@override String dateOlderThanDays({required Object count}) => 'Más de ${count} días';
	@override String get dateOlderThanYear => 'De hace más de un año';
}

// Path: explore.rows
class _Translations$explore$rows$es extends Translations$explore$rows$en {
	_Translations$explore$rows$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get watchlist => 'Lista de seguimiento';
	@override String get recommendedMovies => 'Películas recomendadas';
	@override String get recommendedShows => 'Series recomendadas';
	@override String get trendingMovies => 'Películas en tendencia';
	@override String get trendingShows => 'Series en tendencia';
	@override String get popularMovies => 'Películas populares';
	@override String get popularShows => 'Series populares';
	@override String get trendingAnime => 'Anime en tendencia';
	@override String get suggestedAnime => 'Anime sugerido';
	@override String get airingAnime => 'Mejor anime en emisión';
	@override String get popularAnime => 'Anime más popular';
	@override String get trending => 'Tendencias';
	@override String get comingSoon => 'Próximamente';
	@override String get upcomingMovies => 'Próximas películas';
	@override String get upcomingShows => 'Próximas series';
}

// Path: explore.status
class _Translations$explore$status$es extends Translations$explore$status$en {
	_Translations$explore$status$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get airing => 'En emisión';
	@override String get ended => 'Finalizada';
	@override String get canceled => 'Cancelada';
	@override String get upcoming => 'Próximamente';
}

// Path: explore.badge
class _Translations$explore$badge$es extends Translations$explore$badge$en {
	_Translations$explore$badge$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String rankPopular({required Object n}) => '#${n} más popular';
	@override String rankAiring({required Object n}) => '#${n} en emisión';
	@override String rankRated({required Object n}) => '#${n} puntuado';
	@override String rankTrending({required Object n}) => '#${n} en tendencia';
	@override String rankSeasonal({required Object n, required Object season}) => '#${n} en ${season}';
	@override String watchingNow({required Object n}) => '${n} viendo';
	@override String get available => 'Disponible';
	@override String get partiallyAvailable => 'Parcialmente disponible';
	@override String get availableIn4k => 'Disponible en 4K';
	@override String get requested => 'Solicitado';
	@override String get pendingApproval => 'Pendiente de aprobación';
	@override String get processing => 'Procesando';
	@override String get declined => 'Rechazado';
	@override String get requestFailed => 'La solicitud falló';
	@override String get requested4k => 'Solicitado en 4K';
	@override String seasonsAvailable({required Object available, required Object total}) => '${available}/${total} temporadas';
	@override String nextEpisodeIn({required Object episode, required Object duration}) => 'Ep. ${episode} en ${duration}';
	@override String nextAiringIn({required Object duration}) => 'Siguiente en ${duration}';
	@override String episodesShort({required Object n}) => '${n} eps';
	@override String minutesPerEpisode({required Object n}) => '${n} min/ep';
	@override String get adult => '18+';
}

// Path: explore.stats
class _Translations$explore$stats$es extends Translations$explore$stats$en {
	_Translations$explore$stats$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String listed({required Object n}) => '${n} registrados';
	@override String viewersDay({required Object n}) => '${n} vistos hoy';
	@override String viewersWeek({required Object n}) => '${n} vistos esta semana';
	@override String viewersMonth({required Object n}) => '${n} vistos este mes';
	@override String viewersYear({required Object n}) => '${n} vistos este año';
	@override String viewersAllTime({required Object n}) => '${n} espectadores';
	@override String planning({required Object n}) => '${n} tienen previsto verlo';
	@override String favorited({required Object n}) => '${n} favoritos';
	@override String dropRate({required Object percent}) => '${percent} lo abandonaron';
	@override String comments({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n,
		one: '${n} comentario',
		other: '${n} comentarios',
	);
	@override String votes({required Object n}) => '${n} votos';
	@override String watching({required Object n}) => '${n} lo están viendo';
	@override String completed({required Object n}) => '${n} lo completaron';
	@override String onHold({required Object n}) => '${n} en pausa';
	@override String dropped({required Object n}) => '${n} lo abandonaron';
}

// Path: explore.season
class _Translations$explore$season$es extends Translations$explore$season$en {
	_Translations$explore$season$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get winter => 'Invierno';
	@override String get spring => 'Primavera';
	@override String get summer => 'Verano';
	@override String get fall => 'Otoño';
	@override String withYear({required Object season, required Object year}) => '${season} ${year}';
}

// Path: explore.format
class _Translations$explore$format$es extends Translations$explore$format$en {
	_Translations$explore$format$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get tv => 'TV';
	@override String get tvShort => 'Corto de TV';
	@override String get movie => 'Película';
	@override String get special => 'Especial';
	@override String get ova => 'OVA';
	@override String get ona => 'ONA';
	@override String get music => 'Música';
	@override String get other => 'Otro';
}

// Path: explore.sourceMaterial
class _Translations$explore$sourceMaterial$es extends Translations$explore$sourceMaterial$en {
	_Translations$explore$sourceMaterial$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get original => 'Original';
	@override String get manga => 'Manga';
	@override String get lightNovel => 'Novela ligera';
	@override String get novel => 'Novela';
	@override String get visualNovel => 'Novela visual';
	@override String get game => 'Juego';
	@override String get webComic => 'Cómic web';
	@override String get musicRelease => 'Música';
	@override String get otherMedia => 'Otro';
}

// Path: explore.creditRole
class _Translations$explore$creditRole$es extends Translations$explore$creditRole$en {
	_Translations$explore$creditRole$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get actor => 'Actor';
	@override String get director => 'Director';
	@override String get writer => 'Guionista';
	@override String get producer => 'Productor';
	@override String get creator => 'Creador';
	@override String get composer => 'Compositor';
}

// Path: explore.relation
class _Translations$explore$relation$es extends Translations$explore$relation$en {
	_Translations$explore$relation$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get prequel => 'Precuela';
	@override String get sequel => 'Secuela';
	@override String get sideStory => 'Historia paralela';
	@override String get spinOff => 'Spin-off';
	@override String get alternativeVersion => 'Versión alternativa';
	@override String get summary => 'Resumen';
	@override String get parentStory => 'Historia principal';
	@override String get adaptation => 'Adaptación';
	@override String get other => 'Relacionado';
}

// Path: explore.detail
class _Translations$explore$detail$es extends Translations$explore$detail$en {
	_Translations$explore$detail$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get originalTitle => 'Título original';
	@override String get alsoKnownAs => 'También conocido como';
	@override String get studios => 'Estudios';
	@override String get country => 'País';
	@override String get language => 'Idioma';
	@override String get released => 'Estrenada';
	@override String get physicalRelease => 'En disco';
	@override String get ended => 'Finalizada';
	@override String addedOn({required Object date}) => 'Añadida el ${date}';
	@override String get yourRating => 'Tu valoración';
	@override String get budget => 'Presupuesto';
	@override String get revenue => 'Taquilla';
	@override String get contentAdvisory => 'Orientación por edades';
	@override String get tags => 'Etiquetas';
	@override String get revealSpoilerTags => 'Mostrar etiquetas de spoilers';
	@override String get links => 'Enlaces';
	@override String get watchOn => 'Ver en';
	@override String get watchTrailer => 'Ver tráiler';
	@override String openOn({required Object site}) => 'Abrir en ${site}';
	@override String get crew => 'Equipo';
	@override String get ratings => 'Valoraciones';
	@override String get schedule => 'Programación';
	@override String recommendedByUsers({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n,
		one: 'Recomendada por ${n} usuario',
		other: 'Recomendada por ${n} usuarios',
	);
	@override String recommendedBy({required Object who}) => 'Recomendada por ${who}';
	@override String favoritedBy({required Object who}) => 'Marcada como favorita por ${who}';
	@override String unairedEpisodes({required Object n}) => '${n} sin estrenar';
	@override String recommendedByPercent({required Object percent}) => 'Recomendada por el ${percent} de los espectadores';
	@override String get relatedTitles => 'Títulos relacionados';
	@override String get background => 'Antecedentes';
}

// Path: liveTv.recordSettings
class _Translations$liveTv$recordSettings$es extends Translations$liveTv$recordSettings$en {
	_Translations$liveTv$recordSettings$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get startEarly => 'Empezar antes (segundos)';
	@override String get endLate => 'Terminar después (segundos)';
	@override String get newOnly => 'Solo episodios nuevos';
	@override String get anyChannel => 'Grabar en cualquier canal';
	@override String get anyTime => 'Grabar a cualquier hora';
	@override String get skipInLibrary => 'Omitir episodios que ya están en la biblioteca';
	@override String get keepUpTo => 'Episodios que conservar';
	@override String get keepUpToHint => '0 conserva todos los episodios';
}

// Path: music.discography
class _Translations$music$discography$es extends Translations$music$discography$en {
	_Translations$music$discography$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get singlesAndEps => 'Sencillos y EP';
	@override String get live => 'En directo';
	@override String get compilations => 'Recopilaciones';
}

// Path: watchTogether.notices
class _Translations$watchTogether$notices$es extends Translations$watchTogether$notices$en {
	_Translations$watchTogether$notices$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String pressedPlay({required Object name}) => '${name} pulsó reproducir';
	@override String get playbackStarted => 'Reproducción iniciada';
	@override String paused({required Object name}) => '${name} pausó';
	@override String get playbackPaused => 'Reproducción en pausa';
	@override String jumpedTo({required Object name, required Object position}) => '${name} saltó a ${position}';
	@override String roomJumpedTo({required Object position}) => 'Salto a ${position}';
	@override String changedSpeed({required Object name, required Object speed}) => '${name} estableció la velocidad en ${speed}';
	@override String speedChanged({required Object speed}) => 'Velocidad cambiada a ${speed}';
	@override String startedMedia({required Object name, required Object title}) => '${name} inició ${title}';
	@override String mediaStarted({required Object title}) => 'Reproduciendo ${title}';
	@override String stoppedMedia({required Object name}) => '${name} detuvo el vídeo';
	@override String get mediaStopped => 'El vídeo se detuvo';
	@override String waitingFor({required Object name}) => 'Esperando a ${name}...';
	@override String get waitingForSomeone => 'Esperando a que alguien ponga al día…';
	@override String get finished => 'Terminado';
	@override String hostChangedTo({required Object name}) => '${name} ahora es el anfitrión';
	@override String get youAreNowHost => 'Ahora eres el anfitrión';
	@override String joined({required Object name}) => '${name} se unió';
	@override String left({required Object name}) => '${name} se fue';
	@override String get controlRefused => 'Solo el anfitrión puede controlar la reproducción';
	@override String get searchFailed => 'Algunos servidores no pudieron buscar el vídeo de la sala';
	@override String get playBlocked => 'Pulsa reproducir para empezar';
	@override String get shareFailed => 'No se pudo compartir este vídeo con la sala';
	@override String get notShared => 'Los vídeos descargados no se comparten con la sala';
	@override String get openFailed => 'No se pudo abrir el vídeo de la sala';
}

// Path: watchTogether.ended
class _Translations$watchTogether$ended$es extends Translations$watchTogether$ended$en {
	_Translations$watchTogether$ended$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get ended => 'El anfitrión cerró la sala';
	@override String get kicked => 'Te quitaron de la sala';
	@override String get expired => 'La sala expiró';
	@override String get replaced => 'Te uniste a esta sala en otro dispositivo';
	@override String get lost => 'Se perdió la conexión con la sala';
}

// Path: watchTogether.errors
class _Translations$watchTogether$errors$es extends Translations$watchTogether$errors$en {
	_Translations$watchTogether$errors$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get invalidCode => 'Ese no es un código de sala. Los códigos tienen 6 letras y dígitos, sin 0, 1, I, L ni O.';
	@override String get roomNotFound => 'Ninguna sala tiene ese código. Puede que se haya cerrado.';
	@override String get roomFull => 'Esa sala está llena.';
	@override String get roomLocked => 'El anfitrión bloqueó esa sala.';
	@override String get relayFull => 'Watch Together está ocupado ahora mismo. Prueba más tarde.';
	@override String get unreachable => 'No se pudo alcanzar el relé de Watch Together. Comprueba tu conexión.';
	@override String get rateLimited => 'Demasiados intentos. Espera un momento e inténtalo de nuevo.';
	@override String get clientBlocked => 'Esta versión de Luroka no puede usar el relé. Actualiza la app.';
	@override String get forbidden => 'Solo el anfitrión puede hacer eso.';
	@override String get notInRoom => 'No estás en una sala.';
	@override String get alreadyInRoom => 'Ya estás en una sala.';
	@override String get resumeFailed => 'No se pudo volver a entrar en la sala.';
	@override String get unsupported => 'El relé no admite esto.';
	@override String get generic => 'Algo salió mal. Inténtalo de nuevo.';
}

// Path: downloads.backgroundWarning
class _Translations$downloads$backgroundWarning$es extends Translations$downloads$backgroundWarning$en {
	_Translations$downloads$backgroundWarning$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get bannerBlocked => 'Las descargas se detendrán al salir de la app';
	@override String get bannerDegraded => 'Las descargas en segundo plano pueden estar limitadas';
	@override String get bannerAction => 'Detalles';
	@override String get sheetTitle => 'Las descargas en segundo plano están bloqueadas';
	@override String get sheetTitleDegraded => 'Las descargas en segundo plano pueden estar limitadas';
	@override String get sheetIntro => 'Android impide que Luroka descargue de forma fiable en segundo plano.';
	@override String get sheetIntroDegraded => 'Tu dispositivo limita cuándo puede descargar Luroka en segundo plano.';
	@override String get reasonBackgroundRestricted => 'El uso en segundo plano de Luroka está restringido. Configura el uso de batería o en segundo plano como "Sin restricciones".';
	@override String get reasonStandbyRestricted => 'Android ha puesto a Luroka en un estado de espera restringido. Configura el uso de batería como "Sin restricciones".';
	@override String get reasonDownloadChannelBlocked => 'Las notificaciones de descargas están desactivadas, por lo que el progreso y los controles podrían no estar disponibles.';
	@override String get reasonNotificationsDisabled => 'Las notificaciones están desactivadas. En Android 13 o versiones posteriores, son necesarias para las descargas largas en segundo plano.';
	@override String get reasonDataSaver => 'El Ahorro de datos está activado y bloquea las descargas en segundo plano con datos móviles. Las descargas deberían seguir funcionando con Wi-Fi.';
	@override String get reasonOemUnknown => 'Las descargas se detuvieron repetidamente mientras Luroka estaba en segundo plano. Revisa la configuración de batería o de uso en segundo plano de Luroka.';
	@override String get openSettings => 'Abrir configuración';
	@override String get stillNotWorking => 'Ayuda específica para tu dispositivo';
	@override String get stillNotWorkingDescription => 'Consulta los pasos para tu dispositivo o envía un registro desde Configuración › Ver registros si el problema continúa.';
	@override String get dialogTitle => 'Es posible que las descargas no finalicen';
	@override String get dialogDownloadAnyway => 'Descargar de todos modos';
	@override String get dialogFixFirst => 'Solucionarlo primero';
	@override String get statusTile => 'Descargas en segundo plano';
	@override String get statusOk => 'Permitidas en segundo plano';
	@override String get statusBlocked => 'Bloqueadas por la configuración del sistema';
	@override String get statusDegraded => 'Limitadas por la configuración del sistema';
	@override String get statusUnknown => 'Aún no se ha comprobado';
	@override String get settingsUnavailable => 'No se pudo abrir la configuración del sistema en este dispositivo';
	@override String get linkUnavailable => 'No se pudo abrir dontkillmyapp.com en este dispositivo';
}

// Path: downloads.groupings
class _Translations$downloads$groupings$es extends Translations$downloads$groupings$en {
	_Translations$downloads$groupings$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get library => 'Biblioteca';
	@override String get collections => 'Colecciones';
}

// Path: companionRemote.session
class _Translations$companionRemote$session$es extends Translations$companionRemote$session$en {
	_Translations$companionRemote$session$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get startingServer => 'Iniciando servidor remoto...';
	@override String get hostAddress => 'Dirección del host';
	@override String get connected => 'Conectado';
	@override String get serverRunning => 'Servidor remoto activo';
	@override String get serverStopped => 'Servidor remoto detenido';
	@override String get serverRunningDescription => 'Los dispositivos móviles de tu red pueden conectarse a esta aplicación';
	@override String get serverStoppedDescription => 'Inicia el servidor para permitir que los dispositivos móviles se conecten';
	@override String get usePhoneToControl => 'Usa tu dispositivo móvil para controlar esta aplicación';
	@override String get startServer => 'Iniciar servidor';
	@override String get stopServer => 'Detener servidor';
	@override String get minimize => 'Minimizar';
	@override String get manualAddressHint => 'Dirección de conexión manual:';
}

// Path: companionRemote.pairing
class _Translations$companionRemote$pairing$es extends Translations$companionRemote$pairing$en {
	_Translations$companionRemote$pairing$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get discoveryDescription => 'Los dispositivos Luroka con la misma cuenta Plex aparecen aquí';
	@override String get hostAddressHint => '192.168.1.100:48632';
	@override String get connecting => 'Conectando...';
	@override String get searchingForDevices => 'Buscando dispositivos...';
	@override String get noDevicesFound => 'No se encontraron dispositivos en tu red';
	@override String get noDevicesHint => 'Abre Luroka en tu equipo y usa la misma red WiFi';
	@override String get availableDevices => 'Dispositivos disponibles';
	@override String get manualConnection => 'Conexión manual';
	@override String get cryptoInitFailed => 'No se pudo iniciar la conexión segura. Inicia sesión en Plex primero.';
	@override String get validationHostRequired => 'Introduce la dirección del host';
	@override String get validationHostFormat => 'El formato debe ser IP:puerto (p. ej., 192.168.1.100:48632)';
	@override String get connectionTimedOut => 'Tiempo de conexión agotado. Usa la misma red en ambos dispositivos.';
	@override String get sessionNotFound => 'Dispositivo no encontrado. Asegúrate de que Luroka esté en ejecución en el host.';
	@override String get authFailed => 'Autenticación fallida. Ambos dispositivos necesitan la misma cuenta Plex.';
	@override String failedToConnect({required Object error}) => 'Error al conectar: ${error}';
}

// Path: companionRemote.remote
class _Translations$companionRemote$remote$es extends Translations$companionRemote$remote$en {
	_Translations$companionRemote$remote$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get disconnectConfirm => '¿Quieres desconectarte de la sesión remota?';
	@override String get reconnecting => 'Reconectando...';
	@override String attemptOf({required Object current}) => 'Intento ${current} de 5';
	@override String get retryNow => 'Reintentar ahora';
	@override String get tabRemote => 'Remoto';
	@override String get tabPlay => 'Reproducir';
	@override String get tabMore => 'Más';
	@override String get menu => 'Menú';
	@override String get tabNavigation => 'Navegación por pestañas';
	@override String get tabDiscover => 'Descubrir';
	@override String get tabLibraries => 'Bibliotecas';
	@override String get tabSearch => 'Buscar';
	@override String get tabDownloads => 'Descargas';
	@override String get tabSettings => 'Configuración';
	@override String get previous => 'Anterior';
	@override String get playPause => 'Reproducir/Pausar';
	@override String get next => 'Siguiente';
	@override String get seekBack => 'Retroceder';
	@override String get stop => 'Detener';
	@override String get seekForward => 'Avanzar';
	@override String get volume => 'Volumen';
	@override String get volumeDown => 'Bajar';
	@override String get volumeUp => 'Subir';
	@override String get fullscreen => 'Pantalla completa';
	@override String get subtitles => 'Subtítulos';
	@override String get audio => 'Audio';
	@override String get searchHint => 'Buscar en escritorio...';
}

// Path: companionRemote.errors
class _Translations$companionRemote$errors$es extends Translations$companionRemote$errors$en {
	_Translations$companionRemote$errors$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get noNetworkInterface => 'No se encontró ninguna interfaz de red';
	@override String get authenticationFailed => 'Autenticación fallida';
	@override String serverStartFailed({required Object error}) => 'No se pudo iniciar el servidor remoto: ${error}';
	@override String commandFailed({required Object error}) => 'No se pudo enviar el comando remoto: ${error}';
	@override String get joinTimedOut => 'Se agotó el tiempo al unirse a la sesión';
	@override String get failedToConnectAnyAddress => 'No se pudo conectar a ninguna dirección';
	@override String connectionLostAfterAttempts({required Object attempts}) => 'Conexión perdida tras ${attempts} intentos';
	@override String get connectionLost => 'Conexión perdida';
}

// Path: services.names
class _Translations$services$names$es extends Translations$services$names$en {
	_Translations$services$names$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get mal => 'MyAnimeList';
	@override String get anilist => 'AniList';
	@override String get simkl => 'Simkl';
	@override String get seerr => 'Seerr';
	@override String get mdblist => 'MDBList';
}

// Path: services.simklReconnect
class _Translations$services$simklReconnect$es extends Translations$services$simklReconnect$en {
	_Translations$services$simklReconnect$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Reconectar Simkl';
	@override String get subtitle => 'Simkl está retirando el método de inicio de sesión que usa esta conexión. Reconectar abre simkl.com para aprobar Luroka — Luroka nunca ve tu contraseña. Tu historial de visionado se queda en Simkl.';
}

// Path: services.deviceCode
class _Translations$services$deviceCode$es extends Translations$services$deviceCode$en {
	_Translations$services$deviceCode$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String title({required Object service}) => 'Activar Luroka en ${service}';
	@override String get instructions => 'Escanea el código QR o visita la dirección que aparece a continuación e introduce este código:';
	@override String openToActivate({required Object service}) => 'Abrir ${service} para activar';
	@override String get copyCode => 'Copiar código de activación';
	@override String get waitingForAuthorization => 'Esperando autorización…';
	@override String get codeCopied => 'Código copiado';
}

// Path: services.oauthProxy
class _Translations$services$oauthProxy$es extends Translations$services$oauthProxy$en {
	_Translations$services$oauthProxy$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String title({required Object service}) => 'Inicia sesión en ${service}';
	@override String get body => 'Escanea este código QR o abre la URL en cualquier dispositivo.';
	@override String openToSignIn({required Object service}) => 'Abrir ${service} para iniciar sesión';
}

// Path: services.pendingAuth
class _Translations$services$pendingAuth$es extends Translations$services$pendingAuth$en {
	_Translations$services$pendingAuth$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get copyUrl => 'Copiar URL de inicio de sesión';
	@override String get urlCopied => 'URL copiada';
}

// Path: services.libraryFilter
class _Translations$services$libraryFilter$es extends Translations$services$libraryFilter$en {
	_Translations$services$libraryFilter$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Filtro de bibliotecas';
	@override String get subtitleAllSyncing => 'Sincronizando todas las bibliotecas';
	@override String get subtitleNoneSyncing => 'No se sincroniza ninguna biblioteca';
	@override String subtitleBlocked({required Object count}) => '${count} bloqueadas';
	@override String subtitleAllowed({required Object count}) => '${count} permitidas';
	@override String get mode => 'Modo de filtro';
	@override String get modeBlacklist => 'Lista de exclusión';
	@override String get modeWhitelist => 'Lista de inclusión';
	@override String get modeHintBlacklist => 'Sincronizar todas las bibliotecas excepto las seleccionadas abajo.';
	@override String get modeHintWhitelist => 'Sincronizar solo las bibliotecas seleccionadas abajo.';
	@override String get libraries => 'Bibliotecas';
	@override String get noLibraries => 'No hay bibliotecas disponibles';
}

/// The flat map containing all translations for locale <es>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsEs {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'tonight.title' => '¿Qué vemos esta noche?',
			'tonight.shortcut' => 'Hasta tres películas sin ver de tus bibliotecas.',
			'tonight.length' => 'Tiempo disponible',
			'tonight.anyLength' => 'Cualquier duración',
			'tonight.minutes' => ({required Object value}) => '${value} min',
			'tonight.upTo' => ({required Object value}) => 'Hasta ${value}',
			'tonight.genres' => 'Géneros',
			'tonight.anyGenre' => 'Cualquier género',
			'tonight.matchAnyGenre' => 'Basta con que la película coincida con uno de los géneros seleccionados.',
			'tonight.noGenres' => 'No hay géneros en las bibliotecas seleccionadas.',
			'tonight.genreFailed' => 'No se pudieron cargar los géneros. Cierra el menú e inténtalo de nuevo.',
			'tonight.animation' => 'Animación',
			'tonight.includeAnimation' => 'Incluir animación',
			'tonight.noAnimation' => 'Sin animación',
			'tonight.animationOnly' => 'Solo animación',
			'tonight.shortlist' => 'Selección de esta noche',
			'tonight.more' => 'Mostrar tres más',
			'tonight.newSample' => 'Buscar más',
			'tonight.noMore' => 'No hay más resultados',
			'tonight.noMatches' => 'No hay películas sin ver que coincidan. Cambia los géneros o selecciona más tiempo.',
			'tonight.noSampleMatches' => 'No hay coincidencias en esta muestra. Cambia los filtros o busca más.',
			'tonight.unavailable' => 'Estas sugerencias ya no están disponibles para este perfil.',
			'tonight.timeToSpare' => ({required Object duration}) => 'Sobran ${duration}',
			'tonight.details' => 'Detalles',
			'tonight.swap' => 'Cambiar esta opción',
			'mobileLibrary.pickerSubtitle' => 'Elige una colección para explorar',
			'mobileLibrary.searchLibraries' => 'Buscar bibliotecas',
			'mobileLibrary.noLibraries' => 'Sin bibliotecas coincidentes',
			'mobileLibrary.ascending' => 'Ascendente',
			'mobileLibrary.descending' => 'Descendente',
			'mobileLibrary.sort' => 'Ordenar',
			'mobileLibrary.unwatchedCount' => ({required Object count}) => '${count} episodios sin ver',
			'mobileLibrary.latestEpisode' => 'Último episodio',
			'profileStartup.autoLogin' => 'Abrir el último perfil utilizado',
			'profileStartup.autoLoginHint' => 'Abre automáticamente el último perfil cuando no requiere un PIN.',
			'profileStartup.allowKidsExit' => 'Permitir salir del perfil infantil sin el PIN parental',
			'profileStartup.allowKidsExitHint' => 'Permite que el niño cambie a otro perfil sin el PIN parental. Los PIN de perfil siguen vigentes.',
			'profileStartup.chooseKidsConnection' => 'Elija una cuenta o servidor diferente',
			'profileStartup.chooseKidsConnectionHint' => 'Después de guardar, conecte una cuenta separada o elija una conexión de otro perfil.',
			'subtitleUpload.fromPhone' => 'Enviar SRT desde el teléfono (QR)',
			'subtitleUpload.deviceHint' => 'En Emby, los subtítulos se guardan solo en este dispositivo.',
			'subtitleUpload.deviceSaved' => 'Subtítulos guardados en este dispositivo. Vuelve a abrir el vídeo y selecciónalos en Subtítulos.',
			'subtitleUpload.phoneFile' => 'Elige un archivo SRT (máximo 5 MB).',
			'subtitleUpload.phoneReceived' => 'El televisor ha recibido el archivo. Consulta el resultado en el televisor.',
			'subtitleUpload.phoneFailed' => 'No se pudo enviar. Comprueba el archivo, la conexión wifi y el código QR del televisor.',
			'subtitleUpload.chooseFile' => 'Subir archivo de subtítulos',
			'subtitleUpload.language' => ({required Object name}) => 'Language: ${name}',
			'subtitleUpload.localFile' => 'Choose file',
			'subtitleUpload.qrInstructions' => 'Scan with your phone’s camera. Keep both devices on the same local network and choose an .srt file up to 5 MB.',
			'subtitleUpload.qrExpired' => 'This QR code has expired. Get a new code to try again.',
			'subtitleUpload.qrNetworkError' => 'Couldn’t open a transfer on this network. Check your TV’s connection and try again.',
			'subtitleUpload.newQrCode' => 'Get a new code',
			'subtitleUpload.applied' => 'Subtitle uploaded and selected.',
			'subtitleUpload.notApplied' => 'Subtitle uploaded, but couldn’t activate it yet. Check Subtitles after the server refreshes.',
			'subtitleUpload.hint' => 'Desde este dispositivo: SRT, ASS, SSA o VTT, hasta 5 MB.',
			'subtitleUpload.success' => 'Subtítulo subido al servidor. Aparecerá cuando el servidor actualice el elemento.',
			'subtitleUpload.failed' => 'No se pudo subir el subtítulo. Verifique los permisos de archivos y servidores.',
			'personSpotlight.inYourLibraries' => 'en tus bibliotecas',
			'personSpotlight.libraryTitles' => ({required Object n}) => 'En tus bibliotecas · ${n} títulos',
			'personSpotlight.readBiography' => 'Leer biografía',
			'personSpotlight.newestFirst' => 'Más recientes primero',
			'personSpotlight.oldestFirst' => 'Más antiguos primero',
			'personSpotlight.titleAscending' => 'Título A–Z',
			'personSpotlight.sortTitles' => 'Ordenar filmografía',
			'personSpotlight.unwatchedEpisodes' => ({required Object n}) => '${n} episodios sin ver',
			'personSpotlight.copies' => ({required Object n}) => '${n} copias en bibliotecas',
			'personSpotlight.versions' => ({required Object n}) => '${n} versiones del archivo',
			'personSpotlight.retryTitles' => 'No se pudieron cargar todos los títulos. Reintentar',
			'detailExtras.onlineVideos' => 'Tráilers y extras',
			'detailExtras.reviews' => 'Críticas',
			'detailExtras.readReview' => 'Leer la crítica completa',
			'detailExtras.directedBy' => ({required Object name}) => 'Más dirigido por ${name}',
			'detailExtras.startingPlayback' => 'Iniciando reproducción…',
			'detailExtras.switchingPlayer' => 'Cambiando de reproductor…',
			'detailExtras.exitTrailer' => '¿Seguro que quieres salir del tráiler?',
			'detailExtras.tryingAlternate' => 'Probando otro vídeo…',
			'detailExtras.previewUnavailable' => 'No se pudo reproducir esta vista previa. Puedes abrirla en su app original.',
			'detailExtras.openExternally' => 'Abrir vídeo original',
			'favoriteAvailability.availableCount' => ({required Object count}) => 'Ya hay ${count} favoritos disponibles',
			'favoriteAvailability.viewFavorites' => 'Ver favoritos',
			'favoriteAvailability.available' => 'Este favorito ya está disponible en tus bibliotecas seleccionadas.',
			'favoriteAvailability.newEpisodes' => ({required Object count}) => 'Nuevos episodios disponibles: ${count}',
			'mobileUi.readMore' => 'Leer más',
			'mobileUi.readLess' => 'Mostrar menos',
			'mobileUi.playbackTools' => 'Opciones de reproducción',
			'mobileUi.streamingQuality' => 'Calidad de streaming',
			'mobileUi.fileVersions' => 'Versiones del archivo',
			'mobileUi.qualityAndVersions' => 'Calidad de streaming y versiones',
			'mobileUi.hidePlaybackTools' => 'Ocultar herramientas de reproducción',
			'mobileUi.remaining' => ({required Object time}) => 'Quedan ${time}',
			'mobileUi.endsAt' => ({required Object time}) => 'Termina a las ${time}',
			'mobileUi.collection' => 'Tu colección',
			'mobileUi.nowPlaying' => 'REPRODUCIENDO',
			'mobileUi.popularLibrary' => 'Popular en tu biblioteca',
			'mobileUi.weeklyLibrary' => 'Tendencia esta semana en tu biblioteca',
			'family.title' => 'Perfiles y familia',
			'family.yourPeople' => 'Tu gente',
			'family.manageHint' => 'Gestiona personas, la seguridad infantil y la actividad de visionado en este dispositivo.',
			'family.people' => 'Personas',
			'family.peopleCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n, one: '${n} persona', other: '${n} personas', ), 
			'family.kidsCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n, one: '${n} niño', other: '${n} niños', ), 
			'family.you' => 'Tú',
			'family.adult' => 'Adulto',
			'family.child' => 'Niño',
			'family.adultTeen' => 'Adulto o adolescente',
			'family.adultHint' => 'Su propio perfil, PIN de perfil opcional y sus propias conexiones de servidor.',
			'family.childHint' => 'Límites de edad, bibliotecas seguras y un aspecto infantil. El PIN parental protege estos controles.',
			'family.upToAge' => ({required Object age}) => 'Hasta ${age} años',
			'family.allAges' => 'Todas las edades',
			'family.switchProfile' => 'Cambiar de perfil',
			'family.switchHint' => 'Elige quién está viendo. Gestionar a una persona no cambia de perfil.',
			'family.addPerson' => 'Añadir persona',
			'family.addChild' => 'Añadir niño',
			'family.addHint' => 'Crea un perfil de adulto, adolescente o niño en este dispositivo.',
			'family.emptyPeople' => 'Haz sitio para todos los que ven contigo.',
			'family.emptyKids' => 'Aún no hay perfiles infantiles. Añade un niño para elegir límites de edad y bibliotecas seguras.',
			'family.safety' => 'Niños y seguridad',
			'family.safetyHint' => 'PIN parental, perfiles infantiles y límites de edad.',
			'family.protection' => 'Protección',
			'family.kidsProfiles' => 'Perfiles infantiles',
			'family.backupHistory' => 'Copia e historial',
			'family.parentPinOn' => 'PIN parental activado',
			'family.profilePin' => 'PIN de perfil',
			'family.confirmParentPin' => 'Confirmar PIN parental',
			'family.parentPinOff' => 'PIN parental no configurado',
			'family.missingPin' => 'Añade un PIN parental para proteger estos controles.',
			'family.hideScope' => 'Oculta la actividad infantil de Continuar viendo en este perfil de Luroka. Esto no cambia el historial compartido del servidor.',
			'family.localScope' => 'Los perfiles infantiles y las restricciones se guardan en este dispositivo. Los perfiles con la misma cuenta del servidor comparten el progreso de visionado.',
			'family.clearHistoryConfirm' => '¿Permitir que los títulos vistos por niños vuelvan a aparecer en Continuar viendo? Los perfiles infantiles, las restricciones, las estadísticas de tiempo de visionado y el historial del servidor se mantienen.',
			'family.editRestrictions' => 'Editar restricciones infantiles',
			'family.activity' => 'Actividad de visionado',
			'family.namedActivity' => ({required Object name}) => 'Actividad de visionado de ${name}',
			'family.thisProfile' => 'Este perfil',
			'family.activityScope' => 'Tiempo de reproducción registrado por Luroka en este dispositivo para el perfil activo. Son estadísticas, no límites de visionado ni el historial completo del servidor.',
			'family.activityUnavailable' => 'La actividad de visionado aún no está disponible para este perfil.',
			'family.finished' => 'Hecho',
			'posterDetails.showThemeMusic' => 'Reproducir música principal',
			'posterDetails.showThemeMusicDescription' => 'Reproduce la melodía de una película o serie mientras su página de detalles está abierta, si el servidor la ofrece.',
			'posterDetails.catalogEpisodeInfo' => 'Mostrar número de episodios y duración en las tarjetas del catálogo',
			'posterDetails.catalogEpisodeInfoDescription' => 'Muestra el número de episodios y la duración media en los pósteres de Descubrir.',
			'posterDetails.title' => 'Detalles del póster',
			'posterDetails.description' => 'Muestra título, año y valoración de IMDb bajo los pósteres en Estudio, Búsqueda, Descubrir y Bibliotecas. Las valoraciones de IMDb que falten permanecen ocultas. Desactívalo para pósteres solo con arte.',
			'libraryPolish.compactTvNavigation' => 'Navegación de biblioteca compacta',
			'libraryPolish.compactTvNavigationDescription' => 'Muestre las secciones de la biblioteca y explore las opciones en un menú deslizable, dejando más espacio para los carteles.',
			'libraryPolish.openLibraryMenu' => 'Abrir menú de biblioteca',
			'libraryPolish.posterDetails' => 'Detalles del póster',
			'libraryPolish.showPosterDetails' => 'Mostrar detalles del póster · nombre, año e IMDb',
			'libraryPolish.hidePosterDetails' => 'Ocultar detalles del póster',
			'libraryPolish.overview' => 'Sinopsis',
			'libraryPolish.refreshing' => 'Actualizando biblioteca…',
			'libraryPolish.serverCollections' => 'Todas las colecciones de este servidor',
			'libraryPolish.serverPlaylists' => 'Todas las listas de vídeo de este servidor',
			'libraryPolish.libraryCollections' => 'Colecciones de esta biblioteca',
			'libraryPolish.searchCollections' => 'Buscar colecciones',
			'libraryPolish.searchPlaylists' => 'Buscar listas',
			'libraryPolish.searchHint' => 'Buscar por nombre',
			'libraryPolish.titleAscending' => 'Título A–Z',
			'libraryPolish.titleDescending' => 'Título Z–A',
			'libraryPolish.clearFilters' => 'Borrar filtros',
			'libraryPolish.playlistEmptyTitle' => 'Tus noches de cine, en tu orden',
			'libraryPolish.playlistEmptyHint' => 'Abre el menú Más de un título y elige Añadir a lista para crear tu primera lista.',
			'libraryPolish.noMatches' => 'Sin nombres coincidentes',
			'libraryPolish.indexing' => 'Buscando en todo el catálogo…',
			'showSchedule.today' => 'Hoy',
			'showSchedule.tomorrow' => 'Mañana',
			'showSchedule.latestUpcoming' => 'Más recientes y próximos',
			'showSchedule.latestEpisode' => 'Último episodio',
			'showSchedule.upcoming' => 'Próximos',
			'showSchedule.inLibrary' => 'En tu biblioteca',
			'showSchedule.notInLibrary' => 'No en tu biblioteca',
			'showSchedule.notYetAired' => 'Aún no emitido',
			'showSchedule.episode' => ({required Object number}) => 'Episodio ${number}',
			'showSchedule.caughtUp' => 'Estás al día',
			'showSchedule.finished' => 'Has terminado esta serie',
			'showSchedule.nextAirs' => ({required Object date}) => 'El próximo episodio se emite ${date}',
			'showSchedule.watchBeginning' => 'Ver desde el principio',
			'showSchedule.replay' => 'Volver a reproducir',
			'showSchedule.playNext' => 'Reproducir siguiente',
			'awardsCatalog.awards' => 'Premios',
			'awardsCatalog.customize' => 'Personalizar',
			'awardsCatalog.chooseShelves' => 'Personalizar Descubrir',
			'awardsCatalog.shelvesDescription' => 'Elige las filas que quieres en Descubrir. Las filas de premios muestran ganadores de tus bibliotecas. Tu elección se guarda para este perfil.',
			'awardsCatalog.restoreShelves' => 'Restaurar valores predeterminados',
			'awardsCatalog.charts' => 'Listas de IMDb',
			'awardsCatalog.generalShelves' => 'Popular y tendencia',
			'awardsCatalog.saveShelvesFailed' => 'No se pudo guardar tu elección de Descubrir. Inténtalo de nuevo.',
			'awardsCatalog.comedyActress' => 'Actriz principal · Comedia',
			'awardsCatalog.leadDramaActor' => 'Actor principal · Drama',
			'awardsCatalog.leadDramaActress' => 'Actriz principal · Drama',
			'awardsCatalog.comedySupportingActor' => 'Actor de reparto · Comedia',
			'awardsCatalog.comedySupportingActress' => 'Actriz de reparto · Comedia',
			'awardsCatalog.leadingPerformance' => 'Oso de Plata · Mejor interpretación principal',
			'awardsCatalog.globesComedySeries' => 'Mejor serie de televisión · Musical o comedia',
			'awardsCatalog.limitedSupportingActor' => 'Actor de reparto · Miniserie o telefilme',
			'awardsCatalog.limitedSupportingActress' => 'Actriz de reparto · Miniserie o telefilme',
			'awardsCatalog.berlinDocumentary' => 'Premio Documental Berlinal',
			'awardsCatalog.title' => 'Premios y festivales',
			'awardsCatalog.chooseCategory' => 'Elige una categoría de premios',
			'awardsCatalog.winners' => 'Ganadores',
			'awardsCatalog.nominees' => 'Nominados',
			'awardsCatalog.releaseDecade' => 'Década de estreno',
			'awardsCatalog.allYears' => 'Todos los años',
			'awardsCatalog.loading' => 'Cargando títulos premiados…',
			'awardsCatalog.matching' => 'Buscando estos títulos en tus bibliotecas…',
			'awardsCatalog.unavailable' => 'Los datos de premios no están disponibles ahora. Inténtalo de nuevo.',
			'awardsCatalog.empty' => 'No hay títulos coincidentes en tus bibliotecas visibles para esta categoría.',
			'awardsCatalog.coverage' => 'La pertenencia proviene de Wikidata y puede estar incompleta. Las categorías de actores y directores muestran las películas o series por las que fueron premiados. Los años se refieren al estreno del título, no a la ceremonia.',
			'awardsCatalog.picture' => 'Mejor película',
			'awardsCatalog.film' => 'Mejor película',
			'awardsCatalog.international' => 'Mejor película internacional',
			'awardsCatalog.internationalFilm' => 'Mejor película internacional',
			'awardsCatalog.nonEnglishFilm' => 'Mejor película en idioma no inglés',
			'awardsCatalog.animated' => 'Mejor película de animación',
			'awardsCatalog.animatedFilm' => 'Mejor película de animación',
			'awardsCatalog.documentary' => 'Mejor documental',
			'awardsCatalog.director' => 'Mejor dirección',
			'awardsCatalog.actor' => 'Mejor actor',
			'awardsCatalog.actress' => 'Mejor actriz',
			'awardsCatalog.supportingActor' => 'Mejor actor de reparto',
			'awardsCatalog.supportingActress' => 'Mejor actriz de reparto',
			'awardsCatalog.originalScreenplay' => 'Mejor guion original',
			'awardsCatalog.adaptedScreenplay' => 'Mejor guion adaptado',
			'awardsCatalog.screenplay' => 'Mejor guion',
			'awardsCatalog.cinematography' => 'Mejor fotografía',
			'awardsCatalog.editing' => 'Mejor montaje',
			'awardsCatalog.score' => 'Mejor banda sonora original',
			'awardsCatalog.song' => 'Mejor canción original',
			'awardsCatalog.sound' => 'Mejor sonido',
			'awardsCatalog.effects' => 'Mejores efectos visuales',
			'awardsCatalog.productionDesign' => 'Mejor diseño de producción',
			'awardsCatalog.costume' => 'Mejor diseño de vestuario',
			'awardsCatalog.makeup' => 'Mejor maquillaje y peluquería',
			'awardsCatalog.dramaSeries' => 'Excelente serie dramática',
			'awardsCatalog.comedySeries' => 'Excelente serie de comedia',
			'awardsCatalog.limitedSeries' => 'Excelente miniserie',
			'awardsCatalog.animatedProgram' => 'Excelente programa de animación',
			'awardsCatalog.comedyActor' => 'Actor principal · Comedia',
			'awardsCatalog.limitedActor' => 'Actor principal · Miniserie o telefilme',
			'awardsCatalog.limitedActress' => 'Actriz principal · Miniserie o telefilme',
			'awardsCatalog.limitedDirecting' => 'Dirección · Miniserie o telefilme',
			'awardsCatalog.britishFilm' => 'Mejor película británica',
			'awardsCatalog.goldenBear' => 'Oso de Oro',
			'awardsCatalog.grandJury' => 'Gran Premio del Jurado',
			'awardsCatalog.jury' => 'Premio del Jurado',
			'awardsCatalog.teddy' => 'Premio Teddy',
			'awardsCatalog.goldenLion' => 'León de Oro',
			'awardsCatalog.volpiActor' => 'Copa Volpi · Mejor actor',
			'awardsCatalog.volpiActress' => 'Copa Volpi · Mejor actriz',
			'awardsCatalog.queerLion' => 'Queer Lion',
			'awardsCatalog.dramaFilm' => 'Mejor película · Drama',
			'awardsCatalog.comedyFilm' => 'Mejor película · Musical o comedia',
			'awardsCatalog.dramaActor' => 'Mejor actor · Drama',
			'awardsCatalog.dramaActress' => 'Mejor actriz · Drama',
			'awardsCatalog.usDramatic' => 'Gran Premio del Jurado · Dramática estadounidense',
			'awardsCatalog.documentaryJury' => 'Gran Premio del Jurado · Documental',
			'awardsCatalog.worldCinema' => 'Gran Premio del Jurado · Cine mundial',
			'awardsCatalog.dramaticAudience' => 'Premio del Público · Dramática estadounidense',
			'awardsCatalog.usDirecting' => 'Premio de Dirección · Dramática estadounidense',
			'awardsCatalog.peopleChoice' => 'Premio del Público',
			'awardsCatalog.canadianFilm' => 'Mejor película canadiense',
			'awardsCatalog.firstFeature' => 'Mejor ópera prima',
			'awardsCatalog.cassavetes' => 'Premio John Cassavetes',
			'awardsCatalog.scienceFiction' => 'Mejor película de ciencia ficción',
			'awardsCatalog.fantasy' => 'Mejor película de fantasía',
			'awardsCatalog.horror' => 'Mejor película de terror',
			'awardsCatalog.action' => 'Mejor película de acción o aventura',
			'awardsCatalog.thriller' => 'Mejor película de suspense',
			'searchDiscovery.suggestions' => 'Algo para ver',
			'searchDiscovery.collections' => 'Premios y colecciones',
			'searchDiscovery.collectionsHint' => 'Ganadores de premios y listas curadas de tus bibliotecas',
			'searchDiscovery.all' => 'Todo Descubrir',
			'searchDiscovery.awards' => 'Premios y listas',
			'lurokaPlayerDesign.seeking' => 'Vista previa de salto',
			'lurokaPlayerDesign.keepWatching' => 'Seguir viendo',
			'lurokaPlayerDesign.upNext' => 'A continuación',
			'lurokaPlayerDesign.playingIn' => ({required Object seconds}) => 'Reproduciendo en ${seconds} s',
			'lurokaWorkspace.everyday' => 'Día a día',
			'lurokaWorkspace.homeDiscovery' => 'Inicio y Descubrir',
			'lurokaWorkspace.librariesAccounts' => 'Bibliotecas y cuentas',
			'lurokaWorkspace.profilesFamily' => 'Perfiles y familia',
			'lurokaWorkspace.thisDevice' => 'Este dispositivo',
			'lurokaWorkspace.thisProfile' => 'Este perfil',
			'lurokaWorkspace.searchSettings' => 'Buscar ajustes',
			'lurokaWorkspace.savedAutomatically' => 'Los cambios se guardan automáticamente. Día a día y Avanzado solo cambian qué controles se muestran.',
			'lurokaWorkspace.audioSubtitles' => 'Audio y subtítulos',
			'lurokaWorkspace.audioDescription' => 'Salida de sonido, volumen y aspecto de los subtítulos. Los idiomas preferidos se configuran por cuenta del servidor usando Preferencias de cuenta cuando estás conectado.',
			'lurokaWorkspace.pictureSound' => 'Imagen y sonido',
			'lurokaWorkspace.pictureDescription' => 'Coincidencia de frecuencia, resolución y ajuste de HDR y Dolby Vision para este dispositivo.',
			'lurokaWorkspace.engineDescription' => 'Motor del reproductor, decodificación, configuración personalizada y reglas avanzadas de reproducción.',
			'lurokaWorkspace.networkStreaming' => 'Red y streaming',
			'lurokaWorkspace.networkDescription' => 'Calidad de streaming, preferencias de códec de reproducción directa y opciones de ancho de banda.',
			'lurokaWorkspace.homeOptions' => 'Opciones de inicio',
			'lurokaWorkspace.refreshHome' => 'Actualizar Inicio y Popular ahora',
			'lurokaWorkspace.customizeHome' => 'Personalizar inicio',
			'lurokaWorkspace.spotlight' => 'Foco de inicio',
			'lurokaWorkspace.rotateSpotlight' => 'Rotar títulos destacados automáticamente',
			'lurokaWorkspace.rotateDescription' => 'Rota mientras el inicio está inactivo. La interacción pausa la rotación; navegar por estanterías, abrir una página o salir de la app la pausa por completo.',
			'lurokaWorkspace.rotationInterval' => 'Tiempo entre títulos destacados',
			'mobileFixes.connectionRecoveryHint' => '¿Servidor no disponible? Gestiona tus cuentas o conecta otro servidor.',
			'downloadsRedesign.shelfSize' => 'Elementos por estantería',
			'downloadsRedesign.shelfSizeHint' => 'Muestra 16, 32 o 48 elementos en Continuar viendo y estanterías de recomendaciones. Los servidores pueden devolver menos títulos disponibles.',
			'downloadsRedesign.subtitle' => 'Tus favoritos, listos para el viaje.',
			'downloadsRedesign.transfers' => 'Transferencias',
			'downloadsRedesign.ready' => 'Listo sin conexión',
			'downloadsRedesign.active' => 'Descargando',
			'downloadsRedesign.waiting' => 'En espera',
			'downloadsRedesign.downloaded' => 'Descargado',
			'downloadsRedesign.speed' => 'Velocidad de descarga',
			'downloadsRedesign.notificationProgress' => '{progress} · {networkSpeed} · {timeRemaining} restantes',
			'kidsShelf.quietScenery' => 'Paisaje nocturno tranquilo',
			'kidsShelf.movieShelf' => 'Hora de cine',
			'kidsShelf.showShelf' => 'Series de TV',
			'kidsShelf.aurora' => 'Aurora',
			'kidsShelf.marquee' => 'Marquee',
			'kidsShelf.electric' => 'Electric',
			'kidsShelf.midnight' => 'Midnight',
			'kidsShelf.yourShelf' => 'Tu estantería de películas',
			'kidsShelf.all' => 'Todo',
			'kidsShelf.pickSomething' => '¿Qué quieres ver?',
			'kidsShelf.atmosphere' => 'Ambiente de Inicio',
			'kidsShelf.atmosphereHint' => 'Elige los colores del Inicio infantil. La casa del árbol seguirá siendo la misma.',
			'kidsShelf.sunshine' => 'Sol',
			'kidsShelf.berry' => 'Frutos rojos',
			'kidsShelf.mint' => 'Menta',
			'kidsShelf.sky' => 'Cielo',
			'kidsShelf.atmospherePreview' => 'Vista previa de Inicio',
			'kidsHome.everything' => 'Para ti',
			'kidsHome.keepWatching' => 'Seguir viendo',
			'kidsHome.emptyFilter' => 'Aquí no hay nada todavía. Prueba Para ti o pide a un adulto que añada algo que te encante.',
			'tvSettingsV2.watchingAppearance' => 'Reproducción y apariencia',
			'tvSettingsV2.accountsSystem' => 'Cuentas y sistema',
			'tvSettingsV2.audioHint' => 'Idioma de audio preferido, salida y volumen',
			'tvSettingsV2.backupHint' => 'Crea o restaura una copia de seguridad cifrada',
			'tvSettingsV2.downloadsHint' => 'Almacenamiento y preferencias de descarga',
			'tvSettingsV2.moreThemes' => 'Más temas y colores personalizados',
			'tvSettingsV2.moreThemesHint' => 'Abra todos los ajustes preestablecidos disponibles y las opciones de temas personalizados.',
			'tvSettingsV2.previewLive' => 'Vista previa en vivo',
			'tvSettingsV2.previewIllustration' => 'Ejemplo de vista previa',
			'tvSettingsV2.previewShelfCount' => ({required Object count}) => 'Hasta artículos ${count} por estante',
			'tvSettingsV2.simple' => 'Sencillo',
			'tvSettingsV2.homeNavigation' => 'Inicio y navegación',
			'tvSettingsV2.libraryCards' => 'Biblioteca y tarjetas',
			'tvSettingsV2.accountsLibraries' => 'Cuentas y bibliotecas',
			'tvSettingsV2.profilesFamily' => 'Perfiles y familia',
			'tvSettingsV2.aboutSupport' => 'Acerca de y soporte',
			'tvSettingsV2.playback' => 'Reproducción',
			'tvSettingsV2.homeHint' => 'Elige lo que aparece en Inicio y en navegación.',
			'tvSettingsV2.libraryHint' => 'Ajuste los tamaños de los carteles, las etiquetas y los indicadores observados.',
			'tvSettingsV2.advancedPlayback' => 'Motor de reproductor y transmisión',
			'tvSettingsV2.advancedPlaybackHint' => 'Opciones de reproductor, salida de vídeo, streaming y reproducción avanzada.',
			'tvSettingsV2.advancedTools' => 'Diagnóstico y copias de seguridad',
			'tvSettingsV2.advancedToolsHint' => 'Registros, solución de problemas, copia de seguridad y restablecimiento de configuraciones.',
			'tvSettingsV2.themePreview' => 'Vista previa del tema',
			'tvSettingsV2.libraryPreview' => 'Vista previa de la biblioteca',
			'tvSettingsV2.homePreview' => 'Vista previa de inicio',
			'tvSettingsV2.homePreviewStyle' => 'Estilo de vista previa en Inicio',
			'tvSettingsV2.subtitlePreview' => 'Vista previa de subtítulos',
			'tvSettingsV2.subtitleSample' => 'Tus subtítulos se verán así.',
			'tvSettingsV2.previewPlaceholder' => 'Tu obra de arte aparece aquí.',
			'tvSettingsV2.posterSize' => 'Tamaño del cartel',
			'tvSettingsV2.serverRecommendations' => 'Recomendaciones de inicio de tu servidor',
			'tvSettingsV2.tvLayout' => 'Usar diseño de TV',
			'tvSettingsV2.hardwareDecode' => 'Utilice decodificación de vídeo por hardware',
			'tvSettingsV2.serverNames' => 'Mostrar nombres de servidores en las filas de inicio',
			'tvSettingsV2.settingsSaved' => 'Los cambios se guardan automáticamente.',
			'tvSettingsV2.morePlayback' => 'Reproducción avanzada',
			'tvSettingsV2.screenDisplay' => 'Imagen y sonido',
			'tvSettingsV2.engine' => 'Motor del jugador',
			'tvSettingsV2.network' => 'Transmisión y red',
			'tvSettingsV2.performance' => 'Rendimiento',
			'tvSettingsV2.simpleAudio' => 'Idiomas y apariencia de los subtítulos',
			'settingsRedesign.themeEffects' => 'Tema y efectos',
			'settingsRedesign.libraryLayout' => 'Diseño de la biblioteca',
			'settingsRedesign.posterInformation' => 'Información del cartel',
			'settingsRedesign.libraryBehavior' => 'Comportamiento de la biblioteca',
			'settingsRedesign.appearanceHint' => 'Personaliza el aspecto, la disposición y el comportamiento de Luroka.',
			'settingsRedesign.livePreview' => 'Vista previa en vivo',
			'settingsRedesign.previewHint' => 'Mira cómo se verá tu biblioteca con los ajustes actuales.',
			'settingsRedesign.showLiveTv' => 'Mostrar Live TV',
			'settingsRedesign.showLiveTvHint' => 'Muestra Live TV en la navegación cuando un servidor conectado lo admita. Esto no cambia tu servidor.',
			'settingsRedesign.aboutTagline' => 'Tus medios. Tu espacio.',
			'settingsRedesign.aboutDescription' => 'Luroka une tus bibliotecas de Plex, Jellyfin y Emby en un reproductor cinematográfico para móviles, televisores y ordenadores.',
			'settingsRedesign.aboutFeatures' => 'Explora tus bibliotecas, retoma películas y series, personaliza perfiles, disfruta de las descargas y mira juntos. Live TV está disponible con un servidor compatible.',
			'settingsRedesign.services' => 'Conecta tu mundo',
			'settingsRedesign.updateSource' => 'Fuente de actualizaciones',
			'settingsRedesign.updateSourceHint' => 'Dirección HTTPS del feed de versiones de Luroka. Tu distribuidor puede preconfigurarla en la app.',
			'settingsRedesign.updateNotConfigured' => 'Las actualizaciones automáticas no están configuradas para esta compilación.',
			'settingsRedesign.downloadInstall' => 'Descargar e instalar',
			'settingsRedesign.installUpdate' => 'Instalar actualización',
			'settingsRedesign.downloading' => 'Descargando actualización…',
			'settingsRedesign.downloadFailed' => 'No se pudo descargar o verificar la actualización. Inténtalo de nuevo.',
			'settingsRedesign.installPermission' => 'Permite que Luroka instale actualizaciones en los ajustes de Android y vuelve para seleccionar Instalar actualización.',
			'settingsRedesign.updateReady' => 'Descarga verificada. Lista para instalar.',
			'settingsRedesign.releaseNotes' => 'Notas de la versión',
			'settingsRedesign.invalidFeed' => 'Introduce una dirección HTTPS válida del feed de actualizaciones.',
			'onboarding.privateQr' => 'Código QR privado de Luroka',
			'onboarding.serverType' => 'Tipo de servidor',
			'onboarding.signInAndSend' => 'Iniciar sesión y enviar',
			'onboarding.connectionSent' => 'Conexión enviada. Termina la configuración en el televisor.',
			'onboarding.usePhoneServer' => 'Usar un servidor de este móvil',
			'onboarding.tvSession' => 'Introduce tu contraseña para crear una sesión independiente en el televisor.',
			'onboarding.chooseLibraries' => 'Elegir bibliotecas',
			'onboarding.deferAll' => 'Si eliges más tarde, se mostrarán las bibliotecas accesibles que no estén ocultas.',
			'onboarding.deferSelection' => 'Si eliges más tarde, las bibliotecas nuevas no se añadirán automáticamente a tu selección guardada.',
			'onboarding.scanHint' => 'Escanea un código QR con Luroka en tu móvil.',
			'onboarding.nearbyHint' => ({required Object product}) => 'Busca servidores ${product} en tu red.',
			'onboarding.manualHint' => 'Introduce una URL o dirección IP.',
			'onboarding.displaySound' => 'Pantalla y sonido',
			'onboarding.sideMenu' => 'Mostrar menú lateral',
			'onboarding.progress' => ({required Object step, required Object total}) => 'Paso ${step} de ${total}',
			'onboarding.restoreBackup' => 'Restaurar copia de seguridad',
			'onboarding.method' => '¿Cómo quieres conectarte?',
			'onboarding.nearby' => 'Buscar un servidor local',
			'onboarding.noNearby' => 'No se encontraron servidores cercanos.',
			'onboarding.removeServer' => 'Quitar servidor',
			'onboarding.removeTitle' => '¿Quitar servidor?',
			'onboarding.removeMessage' => ({required Object server, required Object profile}) => '¿Quitar ${server} del perfil ${profile}? También podrían eliminarse las descargas de este perfil desde ese servidor. Los demás perfiles conservarán el acceso.',
			'onboarding.newServer' => 'Recién conectado',
			'onboarding.connectStep' => '01 · Conectar',
			'onboarding.connectTitle' => 'Bienvenido a Luroka',
			'onboarding.connectHint' => 'Elige un servidor multimedia para empezar.',
			'onboarding.serverAddressHint' => 'Introduce la dirección de tu servidor o elige un servidor detectado en tu red.',
			'onboarding.serverSignInHint' => 'Usa el usuario y la contraseña de tu servidor para conectar tus bibliotecas.',
			'onboarding.serverAddressTitle' => 'Dirección del servidor',
			'onboarding.serverAccountTitle' => 'Tu cuenta del servidor',
			'onboarding.plexHomeTitle' => 'Elige tu usuario de Plex Home',
			'onboarding.plexHomeHint' => 'Selecciona el usuario de Plex cuyas bibliotecas quieres usar. Después configurarás tu perfil de Luroka.',
			'onboarding.chooseService' => 'Elige tu servicio',
			'onboarding.profileStep' => '02 · Tu perfil',
			'onboarding.profileTitle' => 'Crea tu perfil',
			'onboarding.profileHint' => 'Elige un nombre y un avatar para tu perfil de Luroka. Tu cuenta conectada sigue siendo la misma.',
			'onboarding.readyStep' => '03 · Listo para ver',
			'onboarding.readyTitle' => 'Un poco más de ti.',
			'onboarding.readyHint' => 'Reúne tus servicios o deja espacio para otra persona. Siempre puedes hacerlo más tarde.',
			'onboarding.addService' => 'Conectar otro servicio',
			'onboarding.editProfile' => 'Edita tu nombre y avatar',
			'onboarding.connected' => 'Conectado y listo',
			'onboarding.backToProfile' => 'Volver a tu perfil',
			'onboarding.showOtherPlexHome' => 'Mostrar otros miembros de Plex Home',
			'onboarding.showOtherPlexHomeHint' => 'Desactivado por defecto. Tus perfiles de Luroka y los miembros de Plex Home que hayas usado siguen visibles. Actívalo para elegir a otra persona.',
			'household.title' => 'Tu hogar de Luroka',
			'household.welcome' => 'Haz de Luroka lo tuyo',
			'household.welcomeHint' => 'Tu primera cuenta está conectada. Personaliza tu perfil o añade a otra persona antes de empezar a ver.',
			'household.profiles' => 'Perfiles y hogar',
			'household.manageHint' => 'Añade personas, cambia imágenes y gestiona las conexiones de cada perfil.',
			'household.addProfile' => 'Añadir perfil de Luroka',
			'household.addHint' => 'Cada persona puede conectar su propio inicio de sesión de Plex, Emby o Jellyfin. Solo las conexiones añadidas a su perfil aparecen para ella.',
			'household.sharedHint' => 'Reutilizar la conexión de otro perfil comparte el estado de visto y el progreso de ese usuario del servidor. Elige un inicio de sesión separado para un historial de visionado independiente.',
			'household.personalise' => 'Personalizar perfil',
			'household.changePicture' => 'Cambiar imagen de perfil',
			'household.pictureHint' => 'Elige un avatar de Luroka o una foto. Esto cambia la imagen solo en este dispositivo; tu cuenta del servidor no se toca.',
			'household.serverPicture' => 'Usar imagen del servidor / iniciales',
			'household.choosePhoto' => 'Elegir una foto',
			'household.photoHint' => 'JPEG, PNG u otra imagen compatible, hasta 10 MB. Las fotos se redimensionan y se guardan en este dispositivo.',
			'household.pictureSaved' => 'Imagen de perfil actualizada',
			'household.pictureFailed' => 'No se pudo actualizar la imagen de perfil. Prueba una imagen compatible de hasta 10 MB.',
			'household.saveFailed' => 'No se pudieron guardar los ajustes del perfil. Inténtalo de nuevo.',
			'household.startWatching' => 'Empezar a ver',
			'household.manageProfiles' => 'Gestionar o cambiar perfiles',
			'household.addLater' => 'Puedes añadir más personas más adelante en Ajustes → Perfiles y hogar.',
			'household.connectionRequired' => 'Añade una conexión de servidor para terminar de configurar este perfil.',
			'household.mountain' => 'Montaña',
			'household.orbit' => 'Explorador',
			'household.waves' => 'Océano',
			'household.blossom' => 'Flor',
			'household.lightning' => 'Rayo',
			'household.moon' => 'Luna',
			'household.avatarGallery' => 'Elige un avatar',
			'household.avatarIllustrationHint' => 'Retratos ilustrados originales, niños y amigos animales',
			'household.avatarPortraitSunrise' => 'Retrato del amanecer',
			'household.avatarPortraitMeadow' => 'Retrato de pradera',
			'household.avatarPortraitBerry' => 'Retrato de bayas',
			'household.avatarPortraitGolden' => 'retrato dorado',
			'household.avatarPortraitIndigo' => 'Retrato índigo',
			'household.avatarPortraitOcean' => 'Retrato del océano',
			'household.avatarKidArtist' => 'Pequeño artista',
			'household.avatarKidSkater' => 'Pequeño skater',
			'household.avatarCat' => 'Gato curioso',
			'household.avatarDog' => 'Perro feliz',
			'household.avatarPanda' => 'Panda',
			'household.avatarOwl' => 'Búho',
			'household.avatarFox' => 'Zorro',
			'household.avatarDinosaur' => 'Dinosaurio',
			'household.avatarRobot' => 'Robot',
			'detailComposition.startOver' => 'Empezar de nuevo',
			'detailComposition.seriesCast' => 'Reparto de la serie',
			'detailComposition.streamingQuality' => 'Calidad de streaming…',
			'detailComposition.trailer' => 'Tráiler',
			'detailComposition.manageMedia' => 'Gestionar medios…',
			'detailComposition.playbackOptions' => 'Opciones de reproducción…',
			'detailComposition.moreActions' => 'Más acciones',
			'detailComposition.watched' => 'Visto',
			'detailComposition.unwatched' => 'Sin ver',
			'detailComposition.endsAt' => ({required Object time}) => 'Termina a las ${time}',
			'detailComposition.automatic' => 'Automático',
			'detailComposition.usePreferences' => 'Usar tus preferencias de reproducción',
			'detailComposition.mediaInformation' => 'Información de medios',
			'detailComposition.fullFileInformation' => 'Información completa del archivo',
			'detailComposition.castAndCrew' => 'Reparto y equipo',
			'kids.serverAccount' => 'Servidor y cuenta',
			'kids.serverAccountHint' => 'Elige de dónde obtiene este perfil sus películas y series.',
			'kids.useCurrentAccount' => 'Usar mi cuenta actual',
			'kids.currentAccountHint' => 'El progreso de reproducción puede compartirse con tu perfil.',
			'kids.differentAccountHint' => 'Inicia sesión o elige una conexión guardada en el siguiente paso.',
			'kids.continueToConnection' => 'Continuar a la conexión',
			'kids.createProfile' => 'Crear perfil',
			'kids.manageConnections' => 'Gestionar conexiones',
			'kids.approvedOnly' => 'Solo títulos aprobados',
			'kids.approvedOnlyHint' => 'Abre una película o serie y elige Más → Aprobar para niños. Se mantienen los límites de edad y biblioteca. Los nuevos títulos de las listas no se aprueban automáticamente.',
			'kids.approvedTitles' => 'Títulos aprobados',
			'kids.approveForKids' => 'Aprobar para niños',
			'kids.watchAgain' => 'Volver a ver',
			_ => null,
		} ?? switch (path) {
			'kids.myFavorites' => 'Mis favoritos',
			'kids.newEpisodesOfMyShows' => 'Nuevos episodios de mis series',
			'kids.parentList' => 'Lista de MDBList elegida por los padres',
			'kids.parentListHint' => 'Elige una lista para el inicio infantil. Solo se mostrarán los títulos permitidos en este perfil.',
			'kids.allLibrariesHint' => 'También se incluirán las nuevas bibliotecas de películas y series. Desactiva esta opción para elegir bibliotecas específicas.',
			'kids.appearanceSection' => 'Apariencia',
			'kids.disableParentPin' => 'Desactivar el PIN parental',
			'kids.disableParentPinConfirm' => '¿Desactivar el PIN parental para todos los perfiles infantiles? Los niños podrán cambiar a perfiles desprotegidos y evitar los límites de tiempo de pantalla. Los PIN de perfil seguirán aplicándose.',
			'kids.discardAction' => 'Descartar cambios',
			'kids.discardMessage' => 'Tus cambios no se han guardado.',
			'kids.discardTitle' => '¿Descartar cambios?',
			'kids.editorTitle' => 'Ajustes del perfil infantil',
			'kids.libraryCount' => ({required Object count}) => 'Bibliotecas seleccionadas: ${count}',
			'kids.moreSection' => 'Más',
			'kids.pinChoice' => 'Usar un PIN parental',
			'kids.pinChoiceHint' => 'Recomendado. Sin un PIN parental, los niños pueden cambiar a perfiles desprotegidos y modificar los ajustes infantiles. Pueden evitar los límites de tiempo de pantalla cambiando de perfil.',
			'kids.pinDifference' => 'Un PIN parental protege los ajustes infantiles. Un PIN de perfil protege un perfil individual. La necesidad del PIN parental para salir del perfil infantil se configura por separado.',
			'kids.pinDisabledWarning' => 'Sin un PIN parental, los niños pueden salir del perfil infantil y acceder a perfiles desprotegidos. Pueden evitar los límites de tiempo de pantalla cambiando de perfil. Los PIN de perfil individuales siguen aplicándose.',
			'kids.profileSection' => 'Perfil',
			'kids.timeLimitNoPinHint' => 'Cambia de perfil para gestionar el tiempo de pantalla. Sin un PIN parental, cualquiera puede cambiar a un perfil desprotegido.',
			'kids.watchSection' => 'Qué pueden ver',
			'kids.timeLimits' => 'Límites de tiempo de pantalla',
			'kids.dailyWatchLimit' => 'Tiempo de visualización diario',
			'kids.dailyWatchLimitHint' => 'Limita la reproducción de video en este dispositivo todos los días.',
			'kids.noTimeLimit' => 'Sin límite',
			'kids.minutesLimit' => ({required Object minutes}) => '${minutes} minutos',
			'kids.bedtime' => 'Hora de dormir',
			'kids.bedtimeHint' => 'Se necesita el PIN parental para usar este perfil durante estas horas.',
			'kids.bedtimeStart' => 'Comienza la hora de dormir',
			'kids.bedtimeEnd' => 'La hora de dormir termina',
			'kids.timeLimitReached' => 'El tiempo de visualización ha terminado por hoy.',
			'kids.bedtimeReached' => 'es hora de dormir',
			'kids.timeLimitParentHint' => 'Pídale a uno de los padres que ingrese su PIN para continuar con esta sesión.',
			'kids.parentUnlock' => 'Desbloqueo parental',
			'kids.backupProfile' => 'Copiar el perfil infantil',
			'kids.backupExplain' => 'Copia el nombre, personaje, restricciones, aspecto y exclusiones de visionado guardados de este perfil. Los PIN de padres, inicios de sesión del servidor, descargas y progreso en el servidor no se incluyen.',
			'kids.saveBackupFile' => 'Guardar archivo de copia',
			'kids.copyBackup' => 'Copiar texto de la copia',
			'kids.backupSaved' => ({required Object path}) => 'Copia del perfil infantil guardada en ${path}',
			'kids.backupCopied' => 'Copia del perfil infantil copiada',
			'kids.backupFailed' => 'No se pudo guardar la copia del perfil infantil. Inténtalo de nuevo.',
			'kids.restoreProfile' => 'Restaurar perfil infantil',
			'kids.chooseBackupFile' => 'Elegir archivo de copia',
			'kids.pasteBackup' => 'Pegar texto de la copia',
			'kids.backupText' => 'JSON de la copia del perfil infantil',
			'kids.pasteFromClipboard' => 'Pegar del portapapeles',
			'kids.restoreReview' => 'Revisa estos ajustes restaurados y pulsa Guardar para crear un nuevo perfil infantil con tus conexiones actuales. No se sobrescriben perfiles existentes. Las bibliotecas y exclusiones de visionado solo coinciden con los mismos IDs de servidor/biblioteca.',
			'kids.restoreInvalid' => 'Esta copia no es de un perfil infantil compatible. Elige un JSON de perfil infantil de Luroka.',
			'kids.deleteProfile' => 'Eliminar perfil infantil',
			'kids.deleteExplain' => ({required Object name}) => '¿Eliminar a ${name} de Luroka? Sus ajustes locales, descargas y exclusiones de visionado se eliminarán. Tu cuenta del servidor y el historial del servidor se mantienen. Crea una copia antes si quieres restaurar el perfil más adelante.',
			'kids.profileDeleted' => 'Perfil infantil eliminado',
			'kids.allowedLibraries' => 'Bibliotecas permitidas',
			'kids.unavailableLibrary' => 'Biblioteca elegida antes (no disponible ahora)',
			'kids.allLibraries' => 'Permitir todas las bibliotecas de cine y TV conectadas',
			'kids.librariesExplain' => 'Desactívalo para elegir bibliotecas concretas. Las reglas de edad y animación siguen aplicándose dentro de las bibliotecas elegidas. Las bibliotecas nuevas no se añaden automáticamente al usar una selección.',
			'kids.librariesUnavailable' => 'No hay bibliotecas de cine o TV cargadas. Conéctate al servidor y abre Bibliotecas, y vuelve aquí para elegir.',
			'kids.noLibrariesSelected' => 'Sin bibliotecas seleccionadas: este niño no verá ningún título.',
			'kids.animationOnly' => 'Solo animación',
			'kids.animationExplain' => 'Muestra solo títulos marcados con el género Animación en tu servidor. Esto no sustituye al límite de edad: la animación también puede ser para adultos. Los metadatos de género que falten se ocultan.',
			'kids.allowUnrated' => 'Permitir títulos sin clasificación de edad',
			'kids.unratedExplain' => 'Desactivado por defecto. Al activarlo, pueden aparecer clasificaciones ausentes o sin clasificar si las reglas de biblioteca y animación lo permiten. No se puede comprobar su idoneidad por edad. Las clasificaciones conocidas por encima del límite y las no reconocidas siguen ocultas.',
			'kids.whoIsWatching' => '¿Quién está viendo?',
			'kids.chooseAdventure' => 'Un pequeño mundo de grandes aventuras.',
			'kids.chooseProfile' => 'Elige tu espacio. Hazlo una noche de cine.',
			'kids.welcome' => ({required Object name}) => '¡Hola, ${name}!',
			'kids.welcomeOlder' => ({required Object name}) => 'Tu próxima gran historia, ${name}.',
			'kids.homeSubtitle' => 'Grandes aventuras. Pequeños descubrimientos. Todo para ti.',
			'kids.homeSubtitleOlder' => 'Encuentra un nuevo favorito. Continúa donde lo dejaste.',
			'kids.featured' => 'La gran aventura de hoy',
			'kids.featuredOlder' => 'Bajo el foco',
			'kids.moreInfo' => 'Más información',
			'kids.movies' => 'Películas',
			'kids.shows' => 'Series de TV',
			'kids.profiles' => 'Perfiles',
			'kids.adultBadge' => 'Adultos',
			'kids.avatar' => 'Elige tu personaje',
			'kids.avatarExplorer' => 'Explorador espacial',
			'kids.avatarFox' => 'Zorro',
			'kids.avatarDinosaur' => 'Dinosaurio',
			'kids.avatarRobot' => 'Robot',
			'kids.avatarChildArtist' => 'Pequeño artista',
			'kids.avatarChildSkater' => 'Pequeño skater',
			'kids.avatarSunrisePerson' => 'Retrato del amanecer',
			'kids.avatarOceanPerson' => 'Retrato del océano',
			'kids.avatarCat' => 'Gato curioso',
			'kids.avatarDog' => 'Perro feliz',
			'kids.avatarPanda' => 'Panda',
			'kids.avatarOwl' => 'Búho',
			'kids.avatarBear' => 'Oso',
			'kids.continueAdventure' => 'Seguir la aventura',
			'kids.freshStories' => 'Nuevas historias que descubrir',
			'kids.yourMovies' => 'Favoritos de la noche de cine',
			'kids.yourShows' => 'Un episodio más',
			'kids.emptyHint' => 'Las nuevas aventuras aparecerán aquí cuando tu servidor tenga títulos con clasificación de edad permitida.',
			'kids.title' => 'Luroka Infantil',
			'kids.addProfile' => 'Añadir perfil infantil',
			'kids.parentalControls' => 'Control parental',
			'kids.parentPin' => 'PIN parental',
			'kids.setParentPin' => 'Establecer PIN parental',
			'kids.changeParentPin' => 'Cambiar PIN parental',
			'kids.pinExplain' => 'Este PIN protege los perfiles de adultos y el control parental en este dispositivo.',
			'kids.name' => 'Nombre del niño',
			'kids.ageGroup' => 'Clasificación de edad permitida',
			'kids.allAges' => 'Todas las edades · G, TV-Y, TV-G, U',
			'kids.age7' => 'Hasta 7 · también PG, TV-PG, TV-Y7',
			'kids.age12' => 'Hasta 12 · también 12 y 12A',
			'kids.age16' => 'Hasta 16 · también PG-13, TV-14, 15 y 16',
			'kids.ratingExplain' => 'Los títulos por encima del límite de edad y las clasificaciones no reconocidas se ocultan. Los títulos sin clasificación se ocultan salvo que los permitas abajo. Los episodios sin clasificar pueden heredar la clasificación aprobada de la serie. Las clasificaciones dependen de los metadatos de tu servidor.',
			'kids.theme' => 'Apecto infantil',
			'kids.themeExplain' => 'Usa un tema colorido cuando este perfil esté activo.',
			'kids.sharedLogin' => 'Usa tu inicio de sesión del servidor actual. El progreso y el estado de visto de Plex/Emby siguen compartidos. Las restricciones y los perfiles infantiles se guardan en este dispositivo.',
			'kids.hideWatched' => 'Ocultar la visión infantil de mi Continuar viendo',
			'kids.hideExplain' => 'Oculta películas y series enteras reproducidas por perfiles infantiles en este dispositivo. Esto no las quita de tu biblioteca ni cambia el historial del servidor.',
			'kids.clearHistory' => 'Restablecer exclusiones de visión infantil',
			'kids.historyReset' => 'Exclusiones de visión infantil restablecidas',
			'kids.blocked' => 'Este título no está disponible en este perfil infantil.',
			'kids.switchProfile' => 'Cambiar de perfil',
			'kids.manageFromAdult' => 'Cambia a un perfil de adulto para gestionar ajustes.',
			'kids.noConnections' => 'Conecta un servidor a tu perfil de adulto antes de añadir un perfil infantil.',
			'kids.created' => 'Perfil infantil creado',
			'kids.updated' => 'Perfil infantil actualizado',
			'kids.saveFailed' => 'No se pudo guardar el control parental. Inténtalo de nuevo.',
			'kids.kidsBadge' => 'Niños',
			'lurokaDiscovery.setupIntro' => 'Descubrir funciona sin cuenta. Conecta TMDb para ver las tendencias semanales.',
			'lurokaDiscovery.enterKeyManually' => 'Introducir clave manualmente',
			'lurokaDiscovery.keyHelp' => 'Usa una clave de API o un token de acceso de lectura de themoviedb.org/settings/api. Se guarda en este dispositivo.',
			'lurokaDiscovery.title' => 'Descubrir',
			'lurokaDiscovery.chooseLibraryHint' => 'Elige una biblioteca para explorar',
			'lurokaDiscovery.chooseCopyHint' => 'Disponible en varias bibliotecas. Elige tu copia preferida.',
			'lurokaDiscovery.weeklyMovies' => 'Películas en tendencia esta semana · TMDb',
			'lurokaDiscovery.weeklyShows' => 'Series en tendencia esta semana · TMDb',
			'lurokaDiscovery.weeklyLibrary' => 'Tendencia esta semana · En tu biblioteca',
			'lurokaDiscovery.popularLibrary' => 'Popular ahora · En tu biblioteca · Cinemeta',
			'lurokaDiscovery.publicFeedError' => 'El descubrimiento de Cinemeta no está disponible. Inténtalo de nuevo.',
			'lurokaDiscovery.oscars' => 'Oscars · Ganadores de Mejor Película',
			'lurokaDiscovery.imdb100' => 'Top 100 películas de IMDb · Septiembre 2026',
			'lurokaDiscovery.imdbTv100' => 'Top 100 series de IMDb · Septiembre 2026',
			'lurokaDiscovery.emmyComedy' => 'Emmys · Ganadores de comedia · 1971–2026',
			'lurokaDiscovery.emmys' => 'Emmys · Ganadores de drama · 1966–2026',
			'lurokaDiscovery.bafta' => 'BAFTA · Ganadores de Mejor Película',
			'lurokaDiscovery.cannes' => 'Cannes · Ganadores de la Palma de Oro',
			'lurokaDiscovery.awardsNote' => 'Las colecciones de premios incluyen la historia de Oscar a Mejor Película, ganadores de drama/comedia de los Emmy y selecciones ampliadas de BAFTA/Cannes. Los títulos ganadores repetidos aparecen una vez. La pertenencia usa historias de categorías de premios y datos de Wikidata. Las listas Top 100 de películas/series de IMDb conservan instantáneas de septiembre de 2026 de mmdju/imdb-top250-api. Solo aparecen coincidencias en tus bibliotecas visibles y en línea; el tamaño de la colección depende de la disponibilidad de las bibliotecas.',
			'lurokaDiscovery.attribution' => 'Las listas públicas de popularidad, los metadatos y las valoraciones de IMDb son proporcionados por Cinemeta; sus listas Popular no son gráficos de visionado semanales. Este producto usa la API de TMDB pero no está respaldado ni certificado por TMDB. Las tendencias semanales opcionales de TMDb reflejan interés en TMDb, no cifras de visionado. Las valoraciones conservan sus etiquetas de origen.',
			'lurokaDiscovery.tmdbSettings' => 'Fuentes de descubrimiento',
			'lurokaDiscovery.setupDescription' => 'El descubrimiento de Cinemeta funciona de inmediato sin cuenta: películas y series populares, valoraciones de IMDb y ganadores de premios. Opcionalmente, conecta TMDb para tendencias semanales usando una API key o API Read Access Token de themoviedb.org/settings/api. Tus credenciales se guardan en este dispositivo.',
			'lurokaDiscovery.apiKey' => 'API key / Read Access Token de TMDb',
			'lurokaDiscovery.connect' => 'Conectar TMDb',
			'lurokaDiscovery.connecting' => 'Conectando…',
			'lurokaDiscovery.connected' => 'TMDb conectado · Tendencias semanales y premios activados',
			'lurokaDiscovery.builtInKeyNote' => 'Funcionando con la clave TMDb compartida integrada de Luroka. Añade tu propia clave gratuita abajo para límites de velocidad dedicados y control total.',
			'lurokaDiscovery.disconnect' => 'Desconectar TMDb',
			'lurokaDiscovery.invalidKey' => 'No se pudo validar TMDb. Comprueba tus credenciales y conexión a internet.',
			'lurokaDiscovery.feedError' => 'El descubrimiento de TMDb no está disponible. Inténtalo de nuevo.',
			'lurokaDiscovery.allTitles' => 'Todos los títulos',
			'lurokaDiscovery.available' => 'En tu biblioteca',
			'lurokaDiscovery.checking' => 'Comprobando tus bibliotecas…',
			'lurokaDiscovery.availabilityUnknown' => 'Algunas bibliotecas no se pudieron comprobar. Prueba a actualizar.',
			'lurokaDiscovery.noAvailable' => 'No se encontraron títulos coincidentes en las bibliotecas comprobadas.',
			'lurokaDiscovery.sourceInfo' => 'Tendencias semanales y ganadores de premios seleccionados · TMDb',
			'lurokaDiscovery.configure' => 'Ajustes de descubrimiento',
			'lurokaDiscovery.filterOwned' => 'En mis bibliotecas',
			'lurokaDiscovery.statusRetry' => 'No se ha podido comprobar Seerr · Volver a intentar',
			'app.title' => 'Luroka',
			'appIcon.title' => 'Icono de la app',
			'appIcon.defaultIcon' => 'Predeterminado',
			'appIcon.current' => 'Icono actual',
			'appIcon.locked' => 'Ventaja Supporter',
			'appIcon.lockedHint' => 'Los iconos alternativos son una ventaja Supporter.',
			'appIcon.changeFailed' => 'No se pudo cambiar el icono de la app',
			'appIcon.launcherHint' => 'El nuevo icono aparecerá en tu pantalla de inicio al salir de Luroka.',
			'appIcon.tvLauncherHint' => 'El nuevo banner aparecerá al salir de Luroka. Android TV puede seguir mostrando el antiguo hasta reiniciar el TV.',
			'appIcon.names.midnight' => 'Medianoche',
			'appIcon.names.ember' => 'Brasa',
			'appIcon.names.paper' => 'Papel',
			'appIcon.names.oled' => 'OLED',
			'appIcon.names.line' => 'Línea',
			'appIcon.names.ocean' => 'Océano',
			'appIcon.names.ultraviolet' => 'Ultravioleta',
			'appIcon.names.matcha' => 'Matcha',
			'appIcon.names.sunset' => 'Atardecer',
			'appIcon.names.gold' => 'Oro',
			'appIcon.names.titanium' => 'Titanio',
			'appIcon.names.glass' => 'Cristal',
			'appIcon.names.crt' => 'CRT',
			'appIcon.names.vhs' => 'VHS',
			'appIcon.names.synthwave' => 'Synthwave',
			'appIcon.names.pixel' => 'Píxel',
			'appIcon.names.neon' => 'Neón',
			'appIcon.names.sticker' => 'Sticker',
			'appIcon.names.ticket' => 'Ticket',
			'appIcon.names.pop' => 'Pop',
			'appIcon.names.strata' => 'Estratos',
			'appIcon.names.facet' => 'Faceta',
			'appIcon.names.tilde' => 'Tilde',
			'auth.plexQrSignIn' => 'Iniciar sesión en Plex con un código QR',
			'auth.setUpWithPhone' => 'Configurar con el teléfono',
			'auth.loadingRestoredData' => 'Cargando tus perfiles y conexiones restaurados…',
			'auth.loadingRestoredDataFailed' => 'No se pudieron cargar los datos restaurados. Inténtalo de nuevo o vuelve a abrir Luroka.',
			'auth.connectTv' => 'Conectar un televisor',
			'auth.restoreEncryptedBackup' => 'Restaurar copia cifrada',
			'auth.restoreCloudBackup' => 'Restaurar copia en la nube',
			'auth.saveEncryptedBackup' => 'Guardar copia cifrada',
			'auth.backupSaved' => 'Copia guardada',
			'auth.createEncryptedBackup' => 'Crear copia cifrada',
			'auth.confirmBackupPassword' => 'Confirmar contraseña',
			'auth.enterBackupPassword' => 'Introduce una contraseña.',
			'auth.confirmBackupPasswordError' => 'Introduce una contraseña y confírmala.',
			'auth.restoreBackupAction' => 'Restaurar',
			'auth.backupCreateInstructions' => 'Incluye perfiles, credenciales de servidores y datos de visualización locales. Guarda la contraseña en un lugar seguro; la necesitarás para restaurar la copia.',
			'auth.backupRestoreInstructions' => 'Introduce la contraseña o el código de recuperación de la nube que se usó para crear esta copia. Para restaurarla, la base de datos de perfiles debe estar vacía.',
			'auth.backupCreateFailed' => 'No se pudo crear la copia cifrada.',
			'auth.backupRestoreFailed' => 'No se pudo restaurar la copia. Comprueba la contraseña y utiliza una instalación vacía.',
			'auth.recoveryCodeStep' => 'Paso 2 de 3: Guarda tu código de recuperación',
			'auth.backupNotUploaded' => 'Aún no se ha subido. Completa el paso 3 y espera a que se confirme la creación de la copia en la nube antes de restaurarla.',
			'auth.recoveryCodeSavedContinue' => 'He guardado mi código — continuar',
			'auth.recoveryCodeSaveFile' => 'Guardar código en un archivo',
			'auth.recoveryCodeShowQr' => 'Mostrar código QR',
			'auth.recoveryCodeHideQr' => 'Ocultar código QR',
			'auth.recoveryCopied' => 'Código de recuperación copiado. Guárdalo en un lugar privado.',
			'auth.recoveryCopyFailed' => 'No se pudo copiar el código de recuperación.',
			'auth.recoverySaveDialog' => 'Guardar el código de recuperación de forma privada',
			'auth.recoverySaved' => 'Código de recuperación guardado. Mantén el archivo en privado.',
			'auth.recoverySaveFailed' => 'No se pudo guardar el código de recuperación. Intenta copiarlo.',
			'auth.cloudRestoreApplyFailed' => 'La copia se descargó, pero no se pudo restaurar en este dispositivo. Inténtalo de nuevo o contacta con soporte.',
			'auth.cloudBackupNotFound' => 'No se encontró ninguna copia en la nube para este código. En el dispositivo original, completa el paso 3 y espera la confirmación de que se creó la copia. Comprueba que usas el código guardado para esa copia; también podría haber caducado o haberse eliminado.',
			'auth.cloudBackupConnectionFailed' => 'No se pudo conectar con el servicio de copias. Comprueba tu conexión a Internet e inténtalo de nuevo.',
			'auth.cloudBackupInvalidFormat' => 'No se pudo leer el código de recuperación o el formato de la copia. Comprueba el código completo e inténtalo de nuevo.',
			'auth.cloudClockError' => 'La caducidad no coincide con el reloj del dispositivo. Comprueba la fecha y hora automáticas e inténtalo de nuevo.',
			'auth.cloudServiceResponseError' => 'El servicio de copias devolvió una respuesta incorrecta. Inténtalo más tarde.',
			'auth.cloudCodeInvalid' => 'El código de recuperación es incompleto o incorrecto. Introduce el código completo, incluido lrb1-.',
			'auth.cloudContentsInvalid' => 'Se encontró la copia, pero esta versión de Luroka no puede leerla.',
			'auth.recoveryQrPhoto' => 'Elegir una foto del QR de la copia',
			'auth.recoverySent' => 'Código enviado. Revisa la copia en el televisor.',
			'auth.recoveryUseBrowser' => 'Restaurar en este navegador',
			'auth.cloudReview' => 'Revisar copia de seguridad',
			'auth.cloudIncludesConnections' => 'Incluye conexiones guardadas.',
			'auth.cloudEmptyTitle' => 'Restaurar en una instalación vacía',
			'auth.cloudEmptyBody' => 'Las copias en la nube no se pueden combinar con perfiles o conexiones existentes. En una instalación vacía, selecciona «Restaurar copia en la nube» en la pantalla de bienvenida e introduce tu código de recuperación.',
			'auth.cloudServiceBusy' => 'El servicio de copias está ocupado. Espera un momento e inténtalo de nuevo.',
			'auth.cloudStepChoose' => 'Paso 1 de 3: Elegir perfiles',
			'auth.cloudStepUpload' => 'Paso 3 de 3: Subir copia de seguridad',
			'auth.cloudUploadUncertainTitle' => 'Estado de subida desconocido',
			'auth.cloudUploadUncertain' => 'No se pudo confirmar la subida. Puede haberse completado. Conserva el código de recuperación y vuelve a intentarlo desde esta pantalla para comprobar la misma copia.',
			'auth.cloudUploadFailedTitle' => 'Copia no subida',
			'auth.cloudUploadFailed' => 'La copia no se ha subido. Comprueba la selección e inténtalo de nuevo.',
			'auth.cloudBackupOpenFailed' => 'No se pudo abrir la copia. Comprueba tu código de recuperación e inténtalo de nuevo.',
			'auth.cloudBackupSelectProfiles' => 'Selecciona los perfiles que quieres incluir. La copia se cifra antes de subirse y está disponible durante 90 días.',
			'auth.cloudBackupIncludeLogins' => 'Incluir credenciales guardadas de servidores e integraciones',
			'auth.cloudBackupLoginsWarning' => 'Incluye cuentas de Plex vinculadas y otras credenciales guardadas para facilitar la reconexión. Cualquiera que tenga el código de recuperación podría usarlas.',
			'auth.cloudBackupNoLogins' => 'Sin credenciales guardadas, tendrás que volver a conectar los servidores después de la restauración.',
			'auth.pairingHttpPhoneTitle' => '¿Usar HTTP para este servidor?',
			'auth.pairingHttpPhoneWarning' => 'Tu inicio de sesión en el servidor y el tráfico multimedia no estarán cifrados. Las personas de la red podrían leerlos. Se recomienda HTTPS. La transferencia de Luroka seguirá cifrada.',
			'auth.pairingHttpTvTitle' => '¿Usar un servidor sin cifrar?',
			'auth.pairingHttpTvWarning' => 'Tu teléfono ha seleccionado HTTP. Las personas de esta red podrían leer el token de acceso del televisor y el tráfico multimedia. Usa solo una red de confianza. Se recomienda HTTPS.',
			'auth.pairingUseHttp' => 'Usar HTTP',
			'auth.pairingTvTitle' => 'Conecta Jellyfin o Emby con tu teléfono',
			'auth.pairingIntegrationTitle' => ({required Object name}) => 'Configura ${name} con tu móvil',
			'auth.pairingScanIntegration' => ({required Object section, required Object scan}) => 'En tu móvil, abre Ajustes de Luroka → ${section} → ${scan}. El código caduca en cinco minutos.',
			'auth.pairingPhoneIntro' => 'Configura un servidor multimedia o una integración sin escribir con el mando. Escanea el código del televisor y compara los números.',
			'auth.pairingIntegrationHint' => 'Estos ajustes están cifrados para tu televisor. Revísalos y termina la configuración allí.',
			'auth.pairingFinishOnTv' => 'Conexión enviada. Termina la configuración en el televisor.',
			'auth.pairingUsernameOrEmail' => 'Usuario o correo electrónico',
			'auth.pairingSeerrOptional' => 'Deja en blanco ambos campos de acceso para enviar solo la URL.',
			'auth.pairingIntegrationInvalid' => 'Revisa los campos e inténtalo de nuevo.',
			'auth.pairingSeerrHttpWarning' => 'Tu televisor enviará la contraseña de Seerr por una conexión sin cifrar. Continúa solo en una red de confianza.',
			'auth.pairingScanInvitation' => 'Escanea con tu teléfono. La invitación caduca en cinco minutos.',
			'auth.pairingWaitForPhone' => 'Esperando a que se conecte tu teléfono…',
			'auth.pairingComparePhone' => 'Compara este código con el de tu teléfono:',
			'auth.pairingConfirmOnPhone' => 'Si los códigos coinciden, confirma en tu teléfono.',
			'auth.pairingAdultOnly' => 'El emparejamiento solo está disponible desde un perfil de adulto.',
			'auth.pairingProfileChanged' => 'El acceso al perfil ha cambiado. Se canceló el emparejamiento.',
			'auth.pairingServiceUnavailable' => 'El servicio de emparejamiento no está disponible. Inténtalo de nuevo o introduce el servidor manualmente.',
			'auth.pairingExpired' => 'El emparejamiento caducó o se interrumpió. Empieza de nuevo.',
			'auth.pairingVerifyFailed' => 'No se pudieron verificar el servidor y la cuenta. Inicia el emparejamiento de nuevo.',
			'auth.pairingScanOrPaste' => 'Escanea el código del televisor o pega la invitación.',
			'auth.pairingScanTv' => 'Escanear código del televisor',
			'auth.pairingTvInvitation' => 'Invitación del televisor',
			'auth.pairingCheckTvCode' => ({required Object code}) => 'Comprueba que tu televisor muestra el mismo código: ${code}',
			'auth.pairingCodesMatch' => 'Los códigos coinciden',
			'auth.recoveryCodeLabel' => 'Código de recuperación',
			'auth.recoveryCodeScan' => 'Escanear código de recuperación',
			'auth.pairingRecoveryInstructions' => 'Escanea o pega tu código de recuperación guardado. Se cifrará para tu televisor.',
			'auth.pairingSendTv' => 'Enviar al televisor',
			'auth.pairingServerLoginHint' => 'Inicia sesión en tu servidor. Tu contraseña se envía a ese servidor, no a Luroka.',
			'auth.recoveryCodeWarning' => 'Necesitas este código para restaurar o eliminar tu copia. Cualquiera que lo tenga puede acceder a ella. Si lo pierdes, Luroka no puede recuperarlo.',
			'auth.recoveryCodePrivateFile' => 'Copia o guarda el código solo en un lugar privado. El archivo guardado con el código no está cifrado.',
			'auth.recoveryCodePhoneInstructions' => 'Guarda una copia privada de este código. Para restaurar en tu teléfono, abre la opción de restaurar copia en la nube de Luroka y elige escanear el código de recuperación.',
			'auth.signInWithPlex' => 'Inicia sesión con Plex',
			'auth.showQRCode' => 'Mostrar código QR',
			'auth.authenticate' => 'Autenticar',
			'auth.authenticationTimeout' => 'Se agotó el tiempo de autenticación. Inténtalo de nuevo.',
			'auth.scanQRToSignIn' => 'Escanea este código QR para iniciar sesión',
			'auth.waitingForAuth' => 'Esperando autenticación...\nInicia sesión desde tu navegador.',
			'auth.useBrowser' => 'Usar navegador',
			'auth.or' => 'o',
			'auth.connectToMediaBrowser' => ({required Object product}) => 'Conectar a ${product}',
			'auth.quickConnect' => 'Quick Connect',
			'auth.useQuickConnect' => 'Usar Quick Connect',
			'auth.quickConnectInstructions' => 'Abre Quick Connect en Jellyfin e introduce este código.',
			'auth.quickConnectWaiting' => 'Esperando aprobación…',
			'auth.quickConnectCancel' => 'Cancelar',
			'auth.quickConnectExpired' => 'Quick Connect caducó. Inténtalo de nuevo.',
			'auth.localDataRecoveryRequired' => 'Luroka no pudo recuperar de forma segura los datos locales de inicio de sesión ni la reproducción pendiente. Vuelve a iniciar sesión.',
			'auth.pinCheckRejected' => 'La comprobación del PIN de Plex fue rechazada',
			'common.cancel' => 'Cancelar',
			'common.save' => 'Guardar',
			'common.close' => 'Cerrar',
			'common.clear' => 'Borrar',
			'common.reset' => 'Restablecer',
			'common.later' => 'Más tarde',
			'common.submit' => 'Enviar',
			'common.confirm' => 'Confirmar',
			'common.retry' => 'Reintentar',
			'common.logout' => 'Cerrar sesión',
			'common.unknown' => 'Desconocido',
			'common.refresh' => 'Actualizar',
			'common.yes' => 'Sí',
			'common.no' => 'No',
			'common.delete' => 'Eliminar',
			'common.edit' => 'Editar',
			'common.shuffle' => 'Reproducción aleatoria',
			'common.addTo' => 'Añadir a...',
			'common.createNew' => 'Crear nuevo',
			'common.connect' => 'Conectar',
			'common.disconnect' => 'Desconectar',
			'common.play' => 'Reproducir',
			'common.pause' => 'Pausar',
			'common.resume' => 'Reanudar',
			'common.error' => 'Error',
			'common.search' => 'Buscar',
			'common.home' => 'Inicio',
			'common.back' => 'Atrás',
			'common.settings' => 'Ajustes',
			'common.mute' => 'Silenciar',
			'common.ok' => 'OK',
			'common.off' => 'Desactivado',
			'common.options' => 'Opciones',
			'common.seasonNumber' => ({required Object number}) => 'Temporada ${number}',
			'common.episodeNumberTitle' => ({required Object number, required Object title}) => 'Episodio ${number} - ${title}',
			'common.chapterNumber' => ({required Object number}) => 'Capítulo ${number}',
			'common.reconnect' => 'Reconectar',
			'common.viewAll' => 'Ver todo',
			'common.serversUnreachable' => 'Servidores no disponibles',
			'common.loading' => 'Cargando...',
			'common.fullscreen' => 'Pantalla completa',
			'common.exitFullscreen' => 'Salir de pantalla completa',
			'common.ratingSource.critic' => 'Críticos',
			'common.ratingSource.audience' => 'Público',
			'common.ratingSource.imdb' => 'IMDb',
			'common.ratingSource.tmdb' => 'TMDB',
			'common.ratingSource.rottenTomatoes' => 'Rotten Tomatoes',
			'common.ratingSource.simkl' => 'Simkl',
			'common.ratingSource.mal' => 'MyAnimeList',
			'common.ratingSource.anilist' => 'AniList',
			'common.ratingSource.trakt' => 'Trakt',
			'common.ratingSource.rottenTomatoesCritic' => 'Críticos de Rotten Tomatoes',
			'common.ratingSource.rottenTomatoesAudience' => 'Público de Rotten Tomatoes',
			'common.ratingSource.metacritic' => 'Metacritic',
			'common.ratingSource.letterboxd' => 'Letterboxd',
			'common.notAvailable' => 'N/D',
			'common.url' => 'URL',
			'common.letterKeys' => 'ABC',
			'common.mediaKind.movie' => 'Película',
			'common.mediaKind.show' => 'Serie',
			'common.mediaKind.season' => 'Temporada',
			'common.mediaKind.episode' => 'Episodio',
			'common.mediaKind.artist' => 'Artista',
			'common.mediaKind.album' => 'Álbum',
			'common.mediaKind.track' => 'Pista',
			'common.mediaKind.collection' => 'Colección',
			'common.mediaKind.playlist' => 'Lista de reproducción',
			'common.mediaKind.clip' => 'Clip',
			'common.mediaKind.photo' => 'Foto',
			'common.mediaKind.folder' => 'Carpeta',
			'common.stay' => 'Quedarse',
			'common.exitApp' => 'Salir',
			'common.exitAppBody' => '¿Seguro que quieres salir de Luroka?',
			'tvHints.select' => 'Seleccionar',
			'tvHints.browse' => 'Explorar',
			'tvHints.back' => 'Atrás',
			'screens.licenses' => 'Licencias',
			'screens.switchProfile' => 'Cambiar perfil',
			'screens.subtitleStyling' => 'Estilo de subtítulos',
			'screens.mpvConfig' => 'mpv.conf',
			'screens.logs' => 'Registros',
			'mediaExtras.trailers' => 'Tráilers',
			'mediaExtras.featurettes' => 'Featurettes',
			'mediaExtras.interviews' => 'Entrevistas',
			'mediaExtras.deletedScenes' => 'Escenas eliminadas',
			'mediaExtras.behindTheScenes' => 'Entre bastidores',
			'mediaExtras.scenesAndClips' => 'Escenas y clips',
			'mediaExtras.other' => 'Otros extras',
			'update.available' => 'Actualización disponible',
			'update.versionAvailable' => ({required Object version}) => 'Versión ${version} disponible',
			'update.currentVersion' => ({required Object version}) => 'Actual: ${version}',
			'update.skipVersion' => 'Saltar esta versión',
			'update.viewRelease' => 'Ver versión',
			'update.latestVersion' => 'Ya estás en la última versión',
			'update.checkFailed' => 'Error al buscar actualizaciones',
			'supporter.title' => 'Supporter de Luroka',
			'supporter.intro' => 'Una compra única que apoya el desarrollo de Luroka y desbloquea extras cosméticos:',
			'supporter.presetThemes' => 'Temas predefinidos',
			'supporter.presetThemesDescription' => 'Ember, Glacier, Forest, Plum y Paper',
			'supporter.customTheme' => 'Tema personalizado',
			'supporter.customThemeDescription' => 'Elige cada color tú mismo',
			'supporter.appIcons' => 'Iconos de la app',
			'supporter.appIconsDescription' => 'Elige un icono alternativo de Luroka',
			'supporter.buy' => ({required Object price}) => 'Comprar por ${price}',
			'supporter.loadingPrice' => 'Cargando precio…',
			'supporter.restore' => 'Restaurar compras',
			'supporter.pending' => 'Tu compra espera el pago o la aprobación. Los extras se desbloquean en cuanto la tienda la complete.',
			'supporter.thankYouTitle' => 'Gracias por apoyar a Luroka',
			'supporter.thankYouBody' => 'Tus extras Supporter están desbloqueados.',
			'supporter.tileSubtitle' => 'Desbloquea temas e iconos con una compra única',
			'supporter.tileSubtitleThemesOnly' => 'Desbloquea temas con una compra única',
			'supporter.tileUnlocked' => 'Gracias por tu apoyo',
			'supporter.errors.storeUnavailable' => 'Las compras no están disponibles. Comprueba que hayas iniciado sesión en la tienda y que las compras estén permitidas en este dispositivo.',
			'supporter.errors.productNotFound' => 'La compra Supporter no está disponible en tu tienda ahora mismo.',
			'supporter.errors.productQueryFailed' => 'No se pudo cargar el precio. Comprueba tu conexión e inténtalo de nuevo.',
			'supporter.errors.purchaseFailed' => 'La compra no se completó. Inténtalo de nuevo.',
			'supporter.errors.restoreFailed' => 'No se pudo alcanzar la tienda para restaurar tu compra. Inténtalo de nuevo.',
			'supporter.errors.nothingToRestore' => 'No se encontró ninguna compra Supporter para esta cuenta de la tienda.',
			'settings.title' => 'Configuración',
			'settings.supportDeveloper' => 'Apoya Luroka',
			'settings.supportDeveloperDescription' => 'Dona vía Liberapay para financiar el desarrollo',
			'settings.language' => 'Idioma',
			'settings.theme' => 'Tema',
			'settings.appearance' => 'Apariencia',
			'settings.videoPlayback' => 'Reproducción de video',
			'settings.videoPlaybackDescription' => 'Configurar el comportamiento de reproducción',
			'settings.advanced' => 'Avanzado',
			'settings.episodePosterMode' => 'Estilo del póster de episodio',
			'settings.seriesPoster' => 'Póster de la serie',
			'settings.seasonPoster' => 'Póster de la temporada',
			'settings.episodeThumbnail' => 'Miniatura',
			'settings.homeHeroSize' => 'Tamaño del carrusel',
			'settings.homeHeroSizeSmall' => 'Pequeño',
			'settings.homeHeroSizeMedium' => 'Mediano',
			'settings.homeHeroSizeLarge' => 'Grande',
			'settings.secondsLabel' => 'Segundos',
			'settings.minutesLabel' => 'Minutos',
			'settings.secondsShort' => 's',
			'settings.minutesShort' => 'm',
			'settings.durationHint' => ({required Object min, required Object max}) => 'Introduce la duración (${min}-${max})',
			'settings.systemTheme' => 'Sistema',
			'settings.lightTheme' => 'Escarcha',
			'settings.darkTheme' => 'Grafito',
			'settings.oledTheme' => 'OLED',
			'settings.libraryDensity' => 'Densidad de la biblioteca',
			'settings.desktopTextSize' => 'Text size',
			'settings.displayScale' => 'Escala de visualización',
			'settings.compact' => 'Compacto',
			'settings.comfortable' => 'Cómodo',
			'settings.gridSpacing' => 'Espaciado de la cuadrícula',
			'settings.gridSpacingTight' => 'Ajustado',
			'settings.gridSpacingNormal' => 'Normal',
			'settings.gridSpacingSpacious' => 'Espacioso',
			'settings.tvCornerSpotlightBackdrop' => 'Imagen destacada en la esquina',
			'settings.tvCornerSpotlightBackdropDescription' => 'Mostrar la imagen destacada en la esquina superior derecha en lugar de ocupar toda la pantalla',
			'settings.viewMode' => 'Modo de vista',
			'settings.gridView' => 'Cuadrícula',
			'settings.listView' => 'Lista',
			'settings.continueWatchingAction' => 'Acción de «Seguir viendo»',
			'settings.continueWatchingPlay' => 'Reproducir',
			'settings.continueWatchingDetails' => 'Abrir detalles',
			'settings.episodeAction' => 'Acción de episodio',
			'settings.episodePlay' => 'Reproducir',
			'settings.episodeDetails' => 'Abrir detalles',
			'settings.useGlobalHubs' => 'Usar secciones de inicio',
			'settings.useGlobalHubsDescription' => 'Mostrar secciones de inicio unificadas. De lo contrario, usar las recomendaciones de cada biblioteca.',
			'settings.showServerNameOnHubs' => 'Mostrar el nombre del servidor en las secciones',
			'settings.showServerNameOnHubsDescription' => 'Mostrar siempre el nombre del servidor en los títulos de las secciones.',
			'settings.groupLibrariesByServer' => 'Agrupar bibliotecas por servidor',
			'settings.groupLibrariesByServerDescription' => 'Agrupar bibliotecas de la barra lateral por servidor multimedia.',
			'settings.alwaysKeepSidebarOpen' => 'Mantener siempre la barra lateral abierta',
			'settings.alwaysKeepSidebarOpenDescription' => 'La barra lateral permanece expandida y el área de contenido se ajusta para adaptarse',
			'settings.showUnwatchedCount' => 'Mostrar el número de elementos no vistos',
			'settings.showUnwatchedCountDescription' => 'Mostrar el número de episodios no vistos en series y temporadas',
			'settings.showWatchedIndicators' => 'Mostrar indicadores de visto',
			'settings.showWatchedIndicatorsDescription' => 'Mostrar una marca de verificación en películas, series y episodios vistos',
			'settings.showEpisodeNumberOnCards' => 'Mostrar número de episodio en las tarjetas',
			'settings.showEpisodeNumberOnCardsDescription' => 'Mostrar temporada y episodio en tarjetas de episodio',
			'settings.showSeasonPostersOnTabs' => 'Mostrar pósters de temporada en las pestañas',
			'settings.showSeasonPostersOnTabsDescription' => 'Mostrar el póster de cada temporada sobre su pestaña',
			'settings.tvFullCardLayout' => 'Tarjetas TV completas',
			'settings.tvFullCardLayoutDescription' => 'Usar tarjetas TV solo con imagen y nombres de actores superpuestos',
			'settings.focusGlow' => 'Resplandor de selección',
			'settings.focusGlowDescription' => 'Mostrar un resplandor suave alrededor de la tarjeta seleccionada',
			'settings.visualEffects' => 'Efectos visuales',
			'settings.visualEffectsAuto' => 'Automático',
			'settings.visualEffectsAutoDescription' => 'Reduce automáticamente los efectos en dispositivos de bajo consumo',
			'settings.visualEffectsFull' => 'Completos',
			'settings.visualEffectsReduced' => 'Reducidos',
			'settings.visualEffectsReducedDescription' => 'Menos animaciones e ilustraciones de menor resolución',
			'settings.hideSpoilers' => 'Ocultar spoilers de episodios no vistos',
			'settings.hideSpoilersDescription' => 'Desenfocar miniaturas y descripciones de episodios no vistos',
			'settings.playerBackend' => 'Motor de reproducción',
			'settings.playerBackendDescription' => 'mpv reproduce más formatos y ofrece más funciones — recomendado. ExoPlayer ayuda si la reproducción falla o se entrecorta en este dispositivo.',
			'settings.exoPlayer' => 'ExoPlayer',
			'settings.mpv' => 'mpv',
			'settings.hardwareDecoding' => 'Decodificación por hardware',
			'settings.hardwareDecodingDescription' => 'Usar aceleración por hardware cuando esté disponible',
			'settings.playbackBuffer' => 'Búfer de reproducción',
			'settings.playbackBufferAuto' => 'Automático (recomendado)',
			'settings.playbackBufferLarge' => 'Grande',
			'settings.playbackBufferExtraLarge' => 'Extra grande',
			'settings.playbackBufferDescription' => 'Almacena más en búfer para conexiones inestables. También limitado por el tamaño del búfer.',
			'settings.defaultQualityTitle' => 'Calidad predeterminada',
			'settings.streamingQualityOriginalHint' => 'Reproduce el archivo tal como está guardado — la mejor calidad, usa más ancho de banda',
			'settings.cellularQualityTitle' => 'Calidad predeterminada en datos móviles',
			'settings.cellularQualitySameAsDefault' => 'Igual que la calidad predeterminada',
			'settings.directPlayCoveredQuality' => 'Reproducir videos más pequeños en calidad original',
			_ => null,
		} ?? switch (path) {
			'settings.directPlayCoveredQualityDescription' => 'Reproducir directamente los videos que ya están dentro del límite de calidad en lugar de transcodificarlos',
			'settings.videoCodecs' => 'Códecs de video',
			'settings.videoCodecsDescription' => 'El servidor transcodifica los códecs no marcados',
			'settings.videoCodecsAlwaysAccepted' => 'Siempre aceptado',
			'settings.musicQualityTitle' => 'Calidad de música',
			'settings.subtitleStyling' => 'Estilo de subtítulos',
			'settings.subtitleStylingDescription' => 'Personalizar la apariencia de los subtítulos',
			'settings.smallSkipDuration' => 'Salto pequeño',
			'settings.largeSkipDuration' => 'Salto grande',
			'settings.rewindOnResume' => 'Rebobinar al reanudar',
			'settings.secondsUnit' => ({required Object seconds}) => '${seconds} segundos',
			'settings.defaultSleepTimer' => 'Temporizador de apagado',
			'settings.automaticPauseScreen' => 'Pantalla de pausa automática',
			'settings.pauseAdaptive' => 'Adaptativa',
			'settings.pauseMinimal' => 'Minimalista',
			'settings.cinematicPauseScreen' => 'Pantalla de pausa cinematográfica',
			'settings.cinematicPauseScreenDescription' => 'Mostrar detalles del título al pausar en el televisor',
			'settings.minutesUnit' => ({required Object minutes}) => '${minutes} minutos',
			'settings.rememberTrackSelections' => 'Recordar selección de pistas por serie/película',
			'settings.rememberTrackSelectionsDescription' => 'Recordar opciones de audio y subtítulos por título',
			'settings.rememberTrackSelectionsBackendRule' => 'Plex guarda cada elección en el servidor por archivo; Jellyfin también activa «Recordar selecciones» de la cuenta; Emby no es compatible',
			'settings.followServerTrackSelections' => 'Usar la selección de pistas del servidor por episodio',
			'settings.followServerTrackSelectionsDescription' => 'Al cambiar de episodio, aplicar el audio y los subtítulos seleccionados en el servidor en lugar de mantener la elección actual',
			'settings.resumeMusicOnLaunch' => 'Recordar la sesión de música',
			'settings.resumeMusicOnLaunchDescription' => 'Al iniciar la aplicación, reabrir la última canción en pausa donde se quedó',
			'settings.showChapterMarkersOnTimeline' => 'Mostrar marcadores de capítulos en la barra de progreso',
			'settings.showChapterMarkersOnTimelineDescription' => 'Dividir la barra de progreso en los límites de capítulos',
			'settings.specialsOrdering' => 'Especiales en orden de episodios',
			'settings.specialsOrderingDescription' => 'Dónde se reproducen los especiales en el orden de visualización de una serie',
			'settings.specialsOrderingServer' => 'Seguir orden del servidor',
			'settings.specialsOrderingAirDate' => 'Intercalar por fecha de emisión',
			'settings.specialsOrderingLast' => 'Después de las temporadas normales',
			'settings.clickVideoTogglesPlayback' => 'Clic en el video para reproducir/pausar',
			'settings.clickVideoTogglesPlaybackDescription' => 'Haz clic en el video para reproducir/pausar en vez de mostrar controles.',
			'settings.videoPlayerControls' => 'Controles del reproductor de video',
			'settings.keyboardShortcuts' => 'Atajos de teclado',
			'settings.keyboardShortcutsDescription' => 'Personalizar los atajos de teclado',
			'settings.videoPlayerNavigation' => 'Navegación del reproductor de video',
			'settings.videoPlayerNavigationDescription' => 'Usar las teclas de flecha para navegar por los controles del reproductor',
			'settings.watchTogetherRelay' => 'Servidor de retransmisión de Ver juntos',
			'settings.watchTogetherRelayDescription' => 'Relés públicos de Open Watch Party salvo que uses los tuyos',
			'settings.watchTogetherRelayHint' => 'https://mi-relay.ejemplo.com',
			'settings.watchTogetherRelayInvalid' => 'Introduce una URL base HTTP o HTTPS válida para el servidor de retransmisión.',
			'settings.crashReporting' => 'Informes de errores',
			'settings.crashReportingDescription' => 'Enviar informes de errores para mejorar la aplicación',
			'settings.debugLogging' => 'Registro de depuración',
			'settings.debugLoggingDescription' => 'Habilitar registros detallados para solucionar problemas',
			'settings.viewLogs' => 'Ver registros',
			'settings.viewLogsDescription' => 'Ver los registros de la aplicación',
			'settings.clearImageCache' => 'Vaciar caché de imágenes',
			'settings.clearImageCacheDescription' => 'Borra las carátulas y miniaturas guardadas en caché. Las imágenes pueden tardar más en cargar hasta que se descarguen de nuevo.',
			'settings.clearImageCacheSuccess' => 'Caché de imágenes vaciada correctamente',
			'settings.resetSettings' => 'Restablecer configuración',
			'settings.resetSettingsDescription' => 'Restaurar ajustes predeterminados. No se puede deshacer.',
			'settings.resetSettingsSuccess' => 'Configuración restablecida con éxito',
			'settings.backup' => 'Copia de seguridad',
			'settings.exportSettings' => 'Exportar configuración',
			'settings.exportSettingsDescription' => 'Guardar tus preferencias en un archivo',
			'settings.exportSettingsSuccess' => 'Configuración exportada',
			'settings.importSettings' => 'Importar configuración',
			'settings.importSettingsDescription' => 'Restaurar preferencias desde un archivo',
			'settings.importSettingsConfirm' => 'Esto reemplazará tu configuración actual. ¿Continuar?',
			'settings.importSettingsSuccess' => 'Configuración importada',
			'settings.importSettingsInvalidFile' => 'Este archivo no es una exportación válida de Luroka',
			'settings.importSettingsNoUser' => 'Inicia sesión antes de importar la configuración',
			'settings.shortcutsReset' => 'Atajos restablecidos a los valores predeterminados',
			'settings.resetShortcutsConfirm' => 'Esto reemplazará tus atajos personalizados por los predeterminados. ¿Continuar?',
			'settings.about' => 'Acerca de',
			'settings.aboutDescription' => 'Información de la aplicación y licencias',
			'settings.updates' => 'Actualizaciones',
			'settings.updateAvailable' => 'Actualización disponible',
			'settings.checkForUpdates' => 'Buscar actualizaciones',
			'settings.autoCheckUpdatesOnStartup' => 'Buscar actualizaciones automáticamente al iniciar',
			'settings.autoCheckUpdatesOnStartupDescription' => 'Avisar al iniciar si hay una actualización disponible',
			'settings.validationErrorEnterNumber' => 'Introduce un número válido',
			'settings.validationErrorDuration' => ({required Object min, required Object max, required Object unit}) => 'La duración debe estar entre ${min} y ${max} ${unit}',
			'settings.shortcutAlreadyAssigned' => ({required Object action}) => 'El atajo ya está asignado a ${action}',
			'settings.shortcutUpdated' => ({required Object action}) => 'Atajo actualizado para ${action}',
			'settings.saveFailed' => 'No se pudieron guardar los cambios. Inténtalo de nuevo.',
			'settings.autoPlayAndSkip' => 'Reproducción automática y saltos',
			'settings.autoPlayNextEpisode' => 'Reproducción automática del siguiente episodio',
			'settings.autoPlayNextEpisodeDescription' => 'Iniciar automáticamente el siguiente episodio cuando termine el actual',
			'settings.shuffleStartsFromBeginning' => 'La reproducción aleatoria empieza desde el principio',
			'settings.shuffleStartsFromBeginningDescription' => 'Empezar cada episodio desde el principio en reproducción aleatoria en lugar de reanudarlo',
			'settings.playNextCountdown' => 'Cuenta atrás para el siguiente episodio',
			'settings.playNextCountdownImmediate' => 'Reproducir de inmediato',
			'settings.skipIntroMode' => 'Saltar intro',
			'settings.skipIntroModeOffDescription' => 'Reproducir las intros normalmente sin botón de salto',
			'settings.skipIntroModeButtonDescription' => 'Mostrar un botón de salto cuando empiece una intro',
			'settings.skipIntroModeAutoDescription' => 'Saltar las intros automáticamente tras el retraso indicado abajo',
			'settings.skipCreditsMode' => 'Saltar créditos',
			'settings.skipCreditsModeOffDescription' => 'Reproducir los créditos normalmente sin botón de salto',
			'settings.skipCreditsModeButtonDescription' => 'Mostrar un botón de salto cuando empiecen los créditos',
			'settings.skipCreditsModeAutoDescription' => 'Saltar los créditos automáticamente y reproducir el siguiente episodio',
			'settings.skipMarkerModeOff' => 'Desactivado',
			'settings.skipMarkerModeButton' => 'Mostrar botón',
			'settings.skipMarkerModeAuto' => 'Automático',
			'settings.forceSkipMarkerFallback' => 'Forzar marcadores alternativos',
			'settings.forceSkipMarkerFallbackDescription' => 'Usar patrones de títulos de capítulos aunque Plex tenga marcadores',
			'settings.autoSkipDelay' => 'Retraso del salto automático',
			'settings.autoSkipDelayDescription' => ({required Object seconds}) => 'Esperar ${seconds} segundos antes de saltar automáticamente',
			'settings.introPattern' => 'Patrón de marcador de introducción',
			'settings.introPatternDescription' => 'Expresión regular para reconocer marcadores de introducción en los títulos de los capítulos',
			'settings.creditsPattern' => 'Patrón de marcador de créditos',
			'settings.creditsPatternDescription' => 'Expresión regular para reconocer marcadores de créditos en los títulos de los capítulos',
			'settings.invalidRegex' => 'Expresión regular no válida',
			'settings.regex' => 'Expresión regular',
			'settings.downloads' => 'Descargas',
			'settings.downloadLocationDescription' => 'Elegir dónde almacenar el contenido descargado',
			'settings.downloadLocationDefault' => 'Predeterminado (almacenamiento de la aplicación)',
			'settings.downloadLocationCustom' => 'Ubicación personalizada',
			'settings.selectFolder' => 'Seleccionar carpeta',
			'settings.resetToDefault' => 'Restablecer al predeterminado',
			'settings.currentPath' => ({required Object path}) => 'Actual: ${path}',
			'settings.downloadLocationChanged' => 'Ubicación de descarga cambiada',
			'settings.downloadLocationReset' => 'Ubicación de descarga restablecida al predeterminado',
			'settings.downloadLocationInvalid' => 'La carpeta seleccionada no tiene permisos de escritura',
			'settings.downloadLocationPickerUnavailable' => 'La selección de carpetas no está disponible en este dispositivo',
			'settings.downloadOnWifiOnly' => 'Descargar solo con WiFi',
			'settings.downloadOnWifiOnlyDescription' => 'Evitar descargas cuando se usan datos móviles',
			'settings.downloadWifiScope' => 'Se aplica a todos los perfiles y descargas en este dispositivo.',
			'settings.autoRemoveWatchedDownloads' => 'Eliminar descargas vistas automáticamente',
			'settings.autoRemoveWatchedDownloadsDescription' => 'Eliminar automáticamente descargas vistas',
			'settings.cellularDownloadBlocked' => 'Las descargas están bloqueadas en red móvil. Usa WiFi o cambia el ajuste.',
			'settings.maxVolume' => 'Volumen máximo',
			'settings.maxVolumeDescription' => 'Permitir aumento de volumen por encima del 100% para medios con sonido bajo',
			'settings.maxVolumePercent' => ({required Object percent}) => '${percent}%',
			'settings.discordRichPresence' => 'Presencia de Discord',
			'settings.discordRichPresenceDescription' => 'Mostrar lo que estás viendo en Discord',
			'settings.services' => 'Servicios',
			'settings.servicesDescription' => 'Conecta Trakt, MyAnimeList, Seerr y más',
			'settings.manageLibrariesDescription' => 'Reordena y oculta bibliotecas',
			'settings.companionRemoteServer' => 'Servidor de control remoto',
			'settings.companionRemoteServerDescription' => 'Permitir que dispositivos móviles en tu red controlen esta aplicación',
			'settings.companionRemoteServerStartFailed' => 'No se pudo iniciar el servidor de control remoto',
			'settings.companionRemoteServerStopFailed' => 'No se pudo detener el servidor de control remoto',
			'settings.autoPip' => 'Imagen en imagen automática',
			'settings.autoPipDescription' => 'Activar automáticamente el modo de imagen en imagen al salir de la aplicación durante la reproducción',
			'settings.matchContentFrameRate' => 'Ajustar frecuencia de actualización',
			'settings.matchContentFrameRateDescription' => 'Ajustar la frecuencia de pantalla al contenido de video',
			'settings.matchContentResolution' => 'Ajustar a la resolución del contenido',
			'settings.matchContentResolutionDescription' => 'Cambia la pantalla a la resolución nativa del vídeo para que tu televisor se encargue del escalado. Los menús y los subtítulos también se escalan durante la reproducción',
			'settings.matchRefreshRate' => 'Ajustar frecuencia de refresco',
			'settings.matchRefreshRateDescription' => 'Ajustar la frecuencia de pantalla en pantalla completa',
			'settings.matchDynamicRange' => 'Ajustar rango dinámico',
			'settings.matchDynamicRangeDescription' => 'Activar HDR para contenido HDR y luego volver a SDR',
			'settings.displaySwitchDelay' => 'Retraso de cambio de pantalla',
			'settings.tunneledPlayback' => 'Reproducción tunelizada',
			'settings.tunneledPlaybackDescription' => 'Usar tunelización de video. Desactívala si HDR muestra video negro o el movimiento se entrecorta.',
			'settings.audioPassthrough' => 'Transferencia directa de audio',
			'settings.audioPassthroughDescription' => 'Envía el audio Dolby/DTS a tu receptor o TV sin recodificar, conservando el sonido envolvente. Desactívala si no tienes sonido.',
			'settings.audioPassthroughDescriptionApple' => 'Usa el decodificador Dolby nativo de Apple para Dolby Digital Plus, incluido Atmos. DTS y TrueHD se siguen reproduciendo como PCM multicanal. Desactívalo si no tienes sonido.',
			'settings.audioPassthroughDescriptionAppleSpatial' => 'Usa el decodificador Dolby nativo de Apple para Dolby Digital Plus, incluido Atmos. En iOS, iPadOS y tvOS 26 o posterior, TrueHD Atmos y DTS:X se reproducen como audio espacial. Otras pistas DTS y TrueHD se reproducen como PCM multicanal. Desactívalo si no tienes sonido.',
			'settings.audioPassthroughOverriddenByNormalization' => 'Desactivada mientras la normalización de volumen esté activada',
			'settings.audioChannelLimit' => 'Canales de audio',
			'settings.audioChannelLimitDescription' => 'Mezcla el audio decodificado para altavoces, auriculares o configuraciones HDMI que no pueden reproducir todos los canales',
			'settings.audioChannelLimitOriginal' => 'Original',
			'settings.audioChannelLimitOriginalDescription' => 'Reproducir todos los canales de la pista',
			'settings.audioChannelLimitSurround51' => 'Hasta 5.1',
			'settings.audioChannelLimitSurround51Description' => 'Convierte 7.1 a 5.1 para TVs y receptores que solo aceptan PCM 5.1. El passthrough no se ve afectado.',
			'settings.audioChannelLimitStereo' => 'Estéreo',
			'settings.audioChannelLimitStereoDescription' => 'Mezcla a dos canales para altavoces estéreo o auriculares. Desactiva el passthrough.',
			'settings.downmixCenterBoost' => 'Realce del canal central',
			'settings.downmixCenterBoostValue' => ({required Object db}) => '${db} dB',
			'settings.downmixCenterBoostLabel' => 'Realce (dB)',
			'settings.downmixCenterBoostShort' => 'dB',
			'settings.audioDownmixNormalize' => 'Normalizar volumen al mezclar',
			'settings.audioDownmixNormalizeDescription' => 'Reduce la mezcla para evitar saturación. Desactívalo para mantener el volumen original (puede distorsionar escenas fuertes).',
			'settings.dvConversionMode' => 'Conversión de Dolby Vision',
			'settings.dvConversionModeDescription' => 'Elige cómo se gestionan los archivos Dolby Vision de perfil 7.',
			'settings.dvConversionAuto' => 'Automático',
			'settings.dvConversionNative' => 'Nativo / desactivado',
			'settings.dvConversionDv81' => 'P7 → P8.1',
			'settings.dvConversionHevcStrip' => 'P7 → HEVC',
			'settings.dvConversionAutoDescription' => 'Usar la detección de capacidades del dispositivo y el comportamiento alternativo normal',
			'settings.dvConversionNativeDescription' => 'Forzar DV7 nativo y suprimir el reintento de conversión DV',
			'settings.dvConversionDv81Description' => 'Forzar la conversión de RPU en línea al perfil 8.1 de Dolby Vision',
			'settings.dvConversionHevcStripDescription' => 'Eliminar las capas RPU/EL de Dolby Vision y presentar HEVC convencional',
			'settings.disableDolbyVision' => 'Desactivar Dolby Vision',
			'settings.disableDolbyVisionDescription' => 'Reproducir la capa HDR10 o HLG del archivo en lugar de Dolby Vision, si la tiene',
			'settings.hdrSdrConversion' => 'Conversión de HDR a SDR',
			'settings.hdrSdrConversionDescription' => 'Elige qué convierte el vídeo HDR cuando la pantalla no puede mostrar HDR.',
			'settings.hdrSdrConversionAuto' => 'Automático',
			'settings.hdrSdrConversionAutoDescription' => 'Dispositivo en Android 9 y posteriores, reproductor en versiones anteriores',
			'settings.hdrSdrConversionDevice' => 'Dispositivo',
			'settings.hdrSdrConversionDeviceDescription' => 'El hardware de vídeo del dispositivo realiza la conversión. Lo más rápido, pero los colores dependen del dispositivo',
			'settings.hdrSdrConversionPlayer' => 'Reproductor',
			'settings.hdrSdrConversionPlayerDescription' => 'El reproductor realiza la conversión. Colores uniformes, pero el 4K puede ir a tirones en TV boxes de gama baja',
			'settings.deinterlace' => 'Desentrelazado',
			'settings.deinterlaceDescription' => 'Elimina los artefactos de peine del video entrelazado (solo reproductor mpv)',
			'settings.deinterlaceOff' => 'Desactivado',
			'settings.deinterlaceOffDescription' => 'Muestra el vídeo entrelazado tal como se decodifica',
			'settings.deinterlaceVideo' => 'Vídeo',
			'settings.deinterlaceVideoDescription' => 'Convierte cada campo en un fotograma completo. Para vídeo grabado para TV, como deportes, noticias y conciertos',
			'settings.deinterlaceFilm' => 'Cine',
			'settings.deinterlaceFilmDescription' => 'Restaura los fotogramas originales de cine y animación telecinados a 29,97 fps, común en DVDs NTSC. El vídeo grabado para TV titila. Live TV usa Vídeo',
			'settings.requireProfileSelectionOnOpen' => 'Pedir perfil al abrir la aplicación',
			'settings.requireProfileSelectionOnOpenDescription' => 'Mostrar selección de perfil cada vez que se abre la aplicación',
			'settings.forceTvMode' => 'Forzar modo TV',
			'settings.forceTvModeKeepTitle' => '¿Conservar el diseño TV?',
			'settings.forceTvModeKeepBody' => ({required Object seconds}) => 'El diseño TV está pensado para mandos a distancia. Revirtiendo al diseño normal en ${seconds} s.',
			'settings.forceTvModeKeepConfirm' => 'Conservar diseño TV',
			'settings.forceTvModeReverted' => 'Diseño TV revertido',
			'settings.forceTvModeDescription' => 'Forzar diseño TV. Para dispositivos que no lo detectan. Requiere reinicio.',
			'settings.classicDesktopLayout' => 'Diseño de escritorio clásico',
			'settings.classicDesktopLayoutDescription' => 'Usar el diseño de escritorio con navegación lateral en lugar del diseño de TV',
			'settings.startInFullscreen' => 'Iniciar en pantalla completa',
			'settings.startInFullscreenDescription' => 'Abrir Luroka en modo pantalla completa al iniciar',
			'settings.exitFullscreenOnPlayerClose' => 'Salir de pantalla completa al cerrar el reproductor',
			'settings.exitFullscreenOnPlayerCloseDescription' => 'Salir automáticamente del modo de pantalla completa al cerrar el reproductor de video',
			'settings.autoHidePerformanceOverlay' => 'Ocultar superposición de rendimiento automáticamente',
			'settings.autoHidePerformanceOverlayDescription' => 'Desvanecer la superposición de rendimiento con los controles de reproducción',
			'settings.showNavBarLabels' => 'Mostrar etiquetas de la barra de navegación',
			'settings.showNavBarLabelsDescription' => 'Mostrar etiquetas de texto bajo los iconos de la barra de navegación',
			'settings.startupSection' => 'Sección de inicio',
			'settings.showExploreTab' => 'Mostrar pestaña Explorar',
			'settings.showExploreTabDescription' => 'Muestra la pestaña Explorar con contenido de Plex Discover y servicios de seguimiento conectados',
			'settings.liveTvDefaultFavorites' => 'Canales favoritos por defecto',
			'settings.liveTvDefaultFavoritesDescription' => 'Mostrar solo canales favoritos al abrir TV en vivo',
			'settings.general' => 'General',
			'settings.generalDescription' => 'Idioma, inicio y comportamiento de la ventana',
			'settings.languageAndRegion' => 'Idioma y región',
			'settings.startup' => 'Inicio',
			'settings.display' => 'Pantalla',
			'settings.libraryAndCards' => 'Biblioteca y tarjetas',
			'settings.homeScreen' => 'Pantalla de inicio',
			'settings.navigation' => 'Navegación',
			'settings.window' => 'Ventana',
			'settings.liveTv' => 'TV en vivo',
			'settings.player' => 'Reproductor',
			'settings.videoAndDisplay' => 'Video y pantalla',
			'settings.audio' => 'Audio',
			'settings.quality' => 'Calidad',
			'settings.subtitles' => 'Subtítulos',
			'settings.seekAndTiming' => 'Desplazamiento y tiempos',
			'settings.behavior' => 'Comportamiento',
			'settings.gestures' => 'Gestos',
			'settings.gestureBrightnessSwipe' => 'Gesto de brillo',
			'settings.gestureBrightnessSwipeDescription' => 'Desliza hacia arriba o abajo en el borde izquierdo para ajustar el brillo',
			'settings.gestureVolumeSwipe' => 'Gesto de volumen',
			'settings.gestureVolumeSwipeDescription' => 'Desliza hacia arriba o abajo en el borde derecho para ajustar el volumen',
			'settings.gesturePinchToZoom' => 'Pellizcar para hacer zoom',
			'settings.gesturePinchToZoomDescription' => 'Pellizca el video para acercar o alejar',
			'settings.rememberBrightnessLevel' => 'Recordar nivel de brillo',
			'settings.rememberBrightnessLevelDescription' => 'Iniciar la reproducción con el brillo establecido por el último deslizamiento',
			'settings.controls' => 'Controles',
			'settings.rememberPlayerChanges' => 'Recordar cambios del reproductor',
			'settings.rememberPlayerChangesDescription' => 'Dónde se guarda y se vuelve a aplicar un cambio realizado durante la reproducción',
			'settings.scopePlaybackSpeed' => 'Velocidad de reproducción',
			'settings.scopeShaderPreset' => 'Preajuste de sombreado',
			'settings.scopeAspectRatio' => 'Relación de aspecto',
			'settings.scopeSyncOffsets' => 'Sincronización de audio y subtítulos',
			'settings.playerScopeOff' => 'No guardar',
			'settings.playerScopeGlobal' => 'En todas partes',
			'settings.playerScopeLibrary' => 'Por biblioteca',
			'settings.playerScopeTitle' => 'Por serie o película',
			'settings.exportDialogTitle' => 'Exportar ajustes de Luroka',
			'settings.velvetHourTheme' => 'Velvet Hour',
			'settings.backdropBrightness' => 'Brillo del fondo',
			'settings.backdropBrightnessDescription' => 'Ajusta el sombreado sobre la pantalla de inicio y la imagen del título. El valor predeterminado es 100 %.',
			'settings.showEarlyNextEpisode' => 'Mostrar «A continuación» antes de que termine un episodio',
			'settings.showEarlyNextEpisodeDescription' => 'Mostrar el siguiente episodio durante los créditos o en los últimos 30 segundos.',
			'themeEditor.builtIn' => 'Integrados',
			'themeEditor.presets' => 'Preajustes',
			'themeEditor.custom' => 'Personalizado',
			'themeEditor.customEmpty' => 'Aún sin crear',
			'themeEditor.editCustom' => 'Editar tema personalizado',
			'themeEditor.editCustomDescription' => 'Elige cada color tú mismo',
			'themeEditor.locked' => 'Desbloquear con Supporter',
			'themeEditor.savedLocked' => 'Guardado — se desbloquea con Supporter',
			'themeEditor.title' => 'Tema personalizado',
			'themeEditor.startFrom' => 'Empezar desde',
			'themeEditor.startFromDescription' => 'Copiar todos los colores de otro tema',
			'themeEditor.colors' => 'Colores',
			'themeEditor.preview' => 'Vista previa',
			'themeEditor.slots.bg' => 'Fondo',
			'themeEditor.slots.surface' => 'Superficie',
			'themeEditor.slots.outline' => 'Contorno',
			'themeEditor.slots.text' => 'Texto',
			'themeEditor.slots.textMuted' => 'Texto secundario',
			'themeEditor.slots.accent' => 'Acento',
			'themeEditor.opacity' => 'Opacidad',
			'themeEditor.hexHint' => '#RRGGBB o #AARRGGBB',
			'themeEditor.fromOtherThemes' => 'De otros temas',
			'themeEditor.swatchLabel' => ({required Object theme, required Object color}) => '${theme} ${color}',
			'themeEditor.contrast.textOnBg' => 'Texto sobre fondo',
			'themeEditor.contrast.textOnSurface' => 'Texto sobre superficie',
			'themeEditor.contrast.textMutedOnBg' => 'Texto secundario sobre fondo',
			'themeEditor.contrast.textMutedOnSurface' => 'Texto secundario sobre superficie',
			'themeEditor.contrast.accentOnBg' => 'Acento sobre fondo',
			'themeEditor.contrast.accentOnSurface' => 'Acento sobre superficie',
			'themeEditor.contrast.labelOnAccent' => 'Etiqueta del botón sobre acento',
			'themeEditor.lowContrast' => ({required Object pair, required Object ratio, required Object minimum}) => '${pair}: ${ratio}:1, por debajo del recomendado ${minimum}:1',
			'themeEditor.discardTitle' => '¿Descartar cambios?',
			'themeEditor.discardMessage' => 'Se perderán tus cambios de color sin guardar.',
			'themeEditor.discard' => 'Descartar',
			'themeEditor.previewCardTitle' => ({required Object number}) => 'Episodio ${number}',
			'themeEditor.previewCardSubtitle' => ({required Object minutes}) => 'Quedan ${minutes} min',
			'themeEditor.previewSwitch' => 'Reproducción automática',
			'themeEditor.previewMutedText' => 'El texto secundario se ve así',
			'seriesBrowser.oneEpisode' => '1 episodio',
			'seriesBrowser.watchedCount' => ({required Object count}) => '${count} vistos',
			'seriesBrowser.episodeCount' => ({required Object count}) => '${count} episodios',
			'seriesBrowser.episodesFor' => ({required Object season}) => '${season} · Episodios',
			'seriesBrowser.enterHint' => 'Seleccionar: abrir temporada · ↓: episodios',
			'titlePage.genre' => 'Género',
			'titlePage.remaining' => ({required Object time}) => 'Quedan ${time}',
			'titlePage.continueEpisode' => ({required Object season, required Object episode}) => 'Continuar T${season} E${episode}',
			'titlePage.watchlist' => 'Lista',
			'titlePage.more' => 'Más',
			'tvMenus.appearanceDescription' => 'Tema, márgenes de pantalla y pósteres',
			'lurokaPlayer.title' => 'Ajustes del reproductor',
			'lurokaPlayer.watch' => 'Ver',
			'lurokaPlayer.watchDescription' => 'Marca el ritmo, relájate y decide qué se reproduce después.',
			'lurokaPlayer.picture' => 'Ajustes de imagen',
			'lurokaPlayer.pictureDescription' => 'Zoom, HDR y procesamiento de vídeo',
			'lurokaPlayer.sound' => 'Audio y subtítulos',
			'lurokaPlayer.audioSettings' => 'Ajustes de audio',
			'lurokaPlayer.soundDescription' => 'Sincronización, volumen y salida de audio',
			'lurokaPlayer.chooseTracks' => 'Elige idiomas y pistas de subtítulos',
			'lurokaPlayer.tools' => 'Avanzado',
			'lurokaPlayer.toolsDescription' => 'Información y diagnóstico de reproducción',
			'lurokaPlayer.preferences' => 'Preferencias de reproducción',
			'lurokaPlayer.preferencesDescription' => 'Tu cine, tus valores predeterminados. Empieza con sonido y subtítulos, luego ajusta el streaming y tu pantalla.',
			'lurokaPlayer.streamPreferences' => 'Calidad de streaming',
			'lurokaPlayer.displayPreferences' => 'Pantalla',
			'lurokaPlayer.enginePreferences' => 'Opciones avanzadas del reproductor',
			'lurokaPlayer.seekPreferences' => 'Salto',
			'lurokaPlayer.watchPreferences' => 'Reproducción automática y salto',
			'lurokaPlayer.rememberPreferences' => 'Recordar preferencias',
			'lurokaSettings.quickSetup' => 'Configuración rápida',
			'lurokaSettings.quickSetupDescription' => 'Empieza con lo esencial: navegación TV más fluida, un ajuste cómodo de pantalla, tu diseño de inicio y preferencias de reproducción.',
			'lurokaSettings.experience' => 'Tu experiencia',
			'lurokaSettings.experienceDescription' => 'Haz que Luroka se sienta bien: aspecto, idiomas, reproducción, bibliotecas y tiempo de pantalla.',
			'lurokaSettings.remoteHint' => '↑ ↓ Explorar categorías  ·  → / Seleccionar Abrir opciones  ·  ← Volver a categorías',
			'playerChrome.browse' => 'Capítulos y cola',
			'playerChrome.backToPlayback' => 'Volver a la reproducción',
			'playerChrome.nowPlaying' => 'REPRODUCIENDO',
			'playerChrome.options' => 'OPCIONES DEL REPRODUCTOR',
			'tvLayout.screenMargins' => 'Márgenes de pantalla TV',
			'tvLayout.screenMarginsDescription' => 'Reduce los bordes de la app si tu TV corta parte de la imagen',
			'tvLayout.screenMarginsDefault' => '0 % (predeterminado)',
			'studios.exploreStudio' => ({required Object name}) => 'Explorar ${name}',
			'studios.browseStudio' => 'Explorar estudio',
			'studios.checkingCopies' => 'Consultando otras bibliotecas... Elija una copia conocida en cualquier momento.',
			'studios.incompleteCopies' => 'Algunas bibliotecas no se pudieron verificar. Elija una copia conocida o cancele y vuelva a intentarlo.',
			'studios.partialFavorites' => 'Algunos favoritos no se pudieron cargar. Seleccione Actualizar para volver a intentarlo.',
			'studios.copyLookupFailedTitle' => 'No se pudieron verificar todas las copias',
			'studios.copyLookupFailedMessage' => 'Algunas bibliotecas no respondieron. Puedes abrir una de las copias ya encontradas o cancelar y volver a intentarlo.',
			'studios.openKnownCopies' => 'Mostrar copias conocidas',
			'studios.browseAll' => 'Explorar todo',
			'studios.titleCount' => ({required Object count}) => '${count} títulos',
			'studios.topRated' => 'Mejor valorados',
			'studios.mostWatched' => 'Lo más visto en tu biblioteca',
			'studios.collection' => 'COLECCIÓN DEL ESTUDIO',
			'studios.loadedTitles' => ({required Object count}) => '${count} títulos cargados',
			'studios.sort' => 'Ordenar títulos',
			'studios.sortTitleAscending' => 'Título A–Z',
			'studios.sortTitleDescending' => 'Título Z–A',
			'studios.sortNewest' => 'Estreno más reciente',
			'studios.sortOldest' => 'Estreno más antiguo',
			'studios.sortAdded' => 'Añadido recientemente',
			'studios.sortEpisodeAdded' => 'Episodio añadido recientemente',
			'studios.sortRating' => 'Mejor valorados',
			'studios.title' => 'Explorar por estudio',
			'studios.all' => 'Todos',
			'studios.movies' => 'Películas',
			'studios.shows' => 'Series',
			'studios.loadMore' => 'Cargar más títulos',
			'studios.empty' => 'No hay títulos coincidentes en tus bibliotecas visibles actualmente.',
			'studios.retry' => 'No se pudieron cargar más títulos — selecciona para reintentar',
			'studios.description' => 'Explora películas y series de este estudio en tus bibliotecas.',
			'dashboard.previousFeature' => 'Título destacado anterior',
			'dashboard.nextFeature' => 'Título destacado siguiente',
			'dashboard.cinemaHome' => 'INICIO',
			'dashboard.episodeFallback' => 'Episodio de TV',
			'dashboard.timeLeft' => ({required Object minutes}) => 'Quedan ${minutes} min',
			'dashboard.timeLeftHours' => ({required Object hours, required Object minutes}) => 'Quedan ${hours} h ${minutes} min',
			'dashboard.spoilerHidden' => 'Detalles del episodio ocultos por tu preferencia de spoilers.',
			'dashboard.synopsisUnavailable' => 'Abre Detalles para saber más sobre este título.',
			'dashboard.yourSpace' => 'TU ESPACIO',
			'dashboard.title' => 'Tu cine.',
			'dashboard.subtitle' => 'Retoma una historia o encuentra la siguiente.',
			'dashboard.featured' => 'SELECCIÓN DE LUROKA',
			'dashboard.jumpBackIn' => 'Seguir viendo',
			'dashboard.episodeLabel' => ({required Object season, required Object episode}) => 'T${season} · E${episode}',
			'dashboard.anotherPick' => 'Otra elección',
			'dashboard.exploreSeries' => 'Explorar serie',
			'dashboard.showFeatured' => 'Inicio Destacado',
			'dashboard.showFeaturedDescription' => 'Muestra películas y programas destacados en la parte superior de Inicio.',
			'lurokaCatalog.aboutPerson' => 'BAJO EL FOCO',
			'lurokaCatalog.biographyUnavailable' => 'Una biografía no está disponible en este servidor.',
			'lurokaCatalog.filmography' => 'Películas y series en tus bibliotecas',
			'lurokaCatalog.recommended' => 'Recomendados',
			'lurokaCatalog.browse' => 'Todos los títulos',
			'lurokaCatalog.collections' => 'Colecciones',
			'lurokaCatalog.browseHint' => 'Explora tu catálogo. Da forma a la selección con filtros y ordenación.',
			'lurokaCatalog.recommendedHint' => 'Encuentra tu próxima historia',
			'lurokaCatalog.details' => 'Detrás de la historia',
			'referenceDetails.oneEpisodeLeft' => 'Queda 1 episodio',
			'referenceDetails.playAll' => 'Reproducir todo',
			'referenceDetails.present' => 'Presente',
			'referenceDetails.continuing' => 'En emisión',
			'referenceDetails.upNext' => 'A continuación',
			'referenceDetails.episodesLeft' => ({required Object count}) => 'Quedan ${count} episodios',
			'lurokaThemes.patina' => 'Pátina',
			'lurokaThemes.afterimage' => 'Posimagen',
			'lurokaThemes.letterpress' => 'Imprenta',
			'lurokaThemes.title' => 'Paletas de cine de Luroka',
			'lurokaThemes.coral' => 'Coral',
			'lurokaThemes.ocean' => 'Ocean',
			'lurokaThemes.jade' => 'Jade',
			'lurokaThemes.amethyst' => 'Amethyst',
			'lurokaThemes.silverScreen' => 'Pantalla de plata',
			'lurokaThemes.blackCherry' => 'Cereza negra',
			'lurokaThemes.darkThemes' => 'Al anochecer',
			'lurokaThemes.lightThemes' => 'Luz del día',
			'lurokaThemes.moreThemes' => 'Más temas',
			'lurokaThemes.moreThemesDescription' => 'Explora paletas adicionales y colores personalizados',
			'lurokaThemes.obsidian' => 'Obsidian',
			'lurokaThemes.nocturne' => 'Nocturno',
			'lurokaThemes.burgundy' => 'Burgundy',
			'lurokaThemes.slate' => 'Slate',
			'lurokaThemes.espresso' => 'Espresso',
			'lurokaThemes.pearl' => 'Pearl',
			'lurokaThemes.linen' => 'Linen',
			'lurokaThemes.sunrise' => 'Amanecer',
			'lurokaThemes.coastal' => 'Costero',
			'lurokaThemes.latte' => 'Latte',
			'lurokaThemes.sage' => 'Sage',
			'lurokaThemes.lavender' => 'Lavender',
			'customPerformance.title' => 'Rendimiento y efectos',
			'customPerformance.fireStickMode' => 'Modo de dispositivo de bajo consumo',
			'customPerformance.description' => 'Usa efectos reducidos, fondos estáticos, arte limitado a 720p y una caché de imágenes de 40 MiB. Mientras está activado, anula Efectos visuales; al desactivarlo se restaura tu preferencia de Efectos visuales.',
			'customPerformance.detailsTitle' => 'Detalles de rendimiento',
			'customPerformance.details' => 'Efectos activos, límite de caché de imágenes y mediciones de rendimiento al navegar',
			'customPerformance.effectsTier' => 'Nivel de efectos activo',
			'customPerformance.imageCache' => 'Límite de caché de imágenes',
			'customPerformance.measurement' => 'Medición de navegación',
			'customPerformance.measureInstructions' => 'Inicia una muestra de 20 segundos, vuelve a Inicio y navega con el mando. Regresa aquí para ver los resultados. Repite las mismas acciones con el modo activado y desactivado para comparar. Esto mide el trabajo de la interfaz Flutter, no el rendimiento del decodificador de vídeo.',
			'customPerformance.startSample' => 'Iniciar muestra de 20 segundos',
			'customPerformance.stopSample' => 'Terminar muestra ahora',
			'customPerformance.sampling' => 'Muestreando — vuelve a Inicio y navega. Los resultados se guardan aquí.',
			'customPerformance.frames' => 'Frames muestreados',
			'customPerformance.slowFrames' => 'Frames sobre el presupuesto',
			'customPerformance.buildP95' => 'Tiempo de construcción de UI (percentil 95)',
			'customPerformance.rasterP95' => 'Tiempo de rasterización (percentil 95)',
			'customPerformance.frameBudget' => 'Presupuesto por frame',
			'customPerformance.processMemory' => 'Memoria del proceso al terminar la muestra',
			'customPerformance.noFrames' => 'No se capturaron frames renderizados. Inicia otra muestra y navega por la app.',
			'homeLayout.upcomingRestoreHint' => 'Puedes recuperar la serie más tarde en Personalizar inicio.',
			'homeLayout.hideUpcoming' => 'Ocultar de próximos episodios',
			'homeLayout.hiddenUpcoming' => 'Series ocultas de próximos episodios',
			'homeLayout.noHiddenUpcoming' => 'No hay series ocultas',
			'homeLayout.manageStudios' => 'Elige y pide estudios',
			'homeLayout.manageStudiosDescription' => 'Elija qué estudios aparecen para este perfil y organice su orden.',
			'homeLayout.studioUnavailable' => 'Solo los estudios que se encuentran en las bibliotecas seleccionadas aparecen en Inicio.',
			'homeLayout.showAllStudios' => 'Mostrar todos los estudios',
			'homeLayout.hideAllStudios' => 'Ocultar todos los estudios',
			'homeLayout.reorderStudio' => 'Cambiar orden de estudio',
			'homeLayout.tvSpotlightStyle' => 'Estilo de destacados',
			'homeLayout.immersiveCinema' => 'Cine inmersivo',
			'homeLayout.livingSpotlight' => 'Destacados dinámicos',
			'homeLayout.landscapeCards' => 'Horizontal',
			'homeLayout.posterCards' => 'Pósteres',
			'homeLayout.episodeThumbnails' => 'Imágenes del episodio en Continuar viendo',
			'homeLayout.episodeThumbnailsDescription' => 'Muestre imágenes de episodios en lugar de carteles de series o temporadas en Continuar viendo y Siguiente.',
			'homeLayout.spotlightSource' => 'Origen del contenido destacado',
			'homeLayout.spotlightSourceDescription' => 'For You utiliza la actividad de visualización de este perfil en este dispositivo, junto con los favoritos y los títulos de la biblioteca.',
			'homeLayout.spotlightForYou' => 'Para ti',
			'homeLayout.spotlightForYouDescription' => 'Una combinación de lo que estás viendo, favoritos, nuevas incorporaciones y tendencias, utilizando la actividad de visualización de este perfil en este dispositivo.',
			'homeLayout.spotlightTrending' => 'Tendencia',
			'homeLayout.spotlightTrendingDescription' => 'Películas y programas populares en tus bibliotecas.',
			'homeLayout.spotlightContinue' => 'Continuar viendo',
			'homeLayout.spotlightContinueDescription' => 'Títulos que has comenzado y episodios que puedes continuar.',
			'homeLayout.spotlightFavorites' => 'De tus favoritos',
			'homeLayout.spotlightInspired' => 'Inspirado por tu visualización',
			'homeLayout.spotlightNextUp' => 'Siguiente',
			'homeLayout.title' => 'Personalizar inicio',
			'homeLayout.description' => 'Elige el orden y la visibilidad de las filas para este perfil. Selecciona una fila para moverla u ocultarla.',
			'homeLayout.rows' => 'Filas de inicio',
			'homeLayout.progressLayout' => 'Continuar mirando y siguiente',
			'homeLayout.progressCombined' => 'Combinado en una fila',
			'homeLayout.progressSeparate' => 'Filas separadas',
			'homeLayout.progressDescription' => 'Separe Next Up cuando lo admita el servidor. Otros servidores permanecen combinados.',
			'homeLayout.visible' => 'Visible',
			'homeLayout.hidden' => 'Oculto',
			'homeLayout.showRow' => 'Mostrar fila',
			'homeLayout.hideRow' => 'Ocultar fila',
			'homeLayout.moveUp' => 'Subir',
			'homeLayout.moveRow' => 'Mover fila',
			'homeLayout.moveToTop' => 'Mover al principio',
			'homeLayout.moveToBottom' => 'Mover al final',
			'homeLayout.undo' => 'Deshacer',
			'homeLayout.serverArt' => 'Preferir imágenes del servidor',
			'homeLayout.minimal' => 'Minimalista',
			'homeLayout.addRow' => 'Añadir fila',
			'homeLayout.cardStyle' => 'Estilo de tarjeta',
			'homeLayout.rowSearch' => 'Buscar una fila',
			'homeLayout.progressHelp' => 'Seguir viendo permite retomar películas y episodios sin terminar. A continuación muestra el siguiente episodio de una serie. Puedes verlos juntos o en dos filas.',
			'homeLayout.windowDays' => ({required Object count}) => '${count} días',
			'homeLayout.moveDown' => 'Bajar',
			'homeLayout.pinnedCollections' => 'Colecciones fijadas',
			'homeLayout.pinInstructions' => 'Abre el menú de una colección y elige Fijar en inicio. Selecciona aquí una colección fijada para quitar su acceso directo.',
			'homeLayout.pinCollection' => 'Fijar en inicio',
			'homeLayout.unpinCollection' => 'Quitar de inicio',
			'homeLayout.reset' => 'Restaurar filas predeterminadas',
			'homeLayout.resetDescription' => '¿Restaurar el orden original de filas y mostrar todas para este perfil? Tus colecciones fijadas se conservan.',
			'homeLayout.saveFailed' => 'No se pudo guardar tu diseño de inicio. Inténtalo de nuevo.',
			'homeLayout.emptyHint' => 'Puede que haya filas ocultas. Abre Personalizar inicio para mostrarlas de nuevo.',
			'homeLayout.upcomingEpisodes' => 'Próximos episodios',
			'homeLayout.upcomingOff' => 'Desactivado',
			_ => null,
		} ?? switch (path) {
			'homeLayout.upcomingFavorites' => 'Favoritos',
			'homeLayout.upcomingWatched' => 'Vistos anteriormente',
			'homeLayout.upcomingAll' => 'Todos los programas',
			'homeLayout.upcomingBoth' => 'Favoritos y vistos anteriormente',
			'homeLayout.upcomingWatchedFavorites' => 'Favoritos con progreso de reproducción',
			'homeLayout.upcomingHint' => 'Las próximas fechas de emisión se comprueban en segundo plano solo mientras esta fila está habilitada. Los resultados son limitados y es posible que aún no estén disponibles en tu servidor.',
			'homeLayout.airDate' => ({required Object date}) => 'Fecha de emisión: ${date}',
			'screenTime.title' => 'Tiempo de pantalla',
			'screenTime.description' => 'Ver el tiempo dedicado a ver vídeo en este perfil',
			'screenTime.today' => 'Hoy',
			'screenTime.thisWeek' => 'Esta semana',
			'screenTime.thisMonth' => 'Este mes',
			'screenTime.lessThanMinute' => '< 1 min',
			'screenTime.minutes' => ({required Object count}) => '${count} min',
			'screenTime.hours' => ({required Object count}) => '${count} h',
			'screenTime.hoursMinutes' => ({required Object hours, required Object minutes}) => '${hours} h ${minutes} min',
			'activityStats.title' => 'Estadísticas de visionado',
			'activityStats.period' => 'Período',
			'activityStats.last7Days' => '7 días',
			'activityStats.last30Days' => '30 días',
			'activityStats.last90Days' => '90 días',
			'activityStats.thisYear' => 'Año',
			'activityStats.allTime' => 'Todo',
			'activityStats.heroAllTime' => 'Total',
			'activityStats.heroDailyAverage' => 'Media diaria',
			'activityStats.consistency' => 'Constancia',
			'activityStats.currentStreak' => 'Racha actual',
			'activityStats.dayCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n, one: '${n} día', other: '${n} días', ), 
			'activityStats.longestStreak' => 'Racha más larga',
			'activityStats.bestDay' => 'Mejor día',
			'activityStats.bestWeek' => 'Mejor semana',
			'activityStats.trendTitle' => 'Tiempo de visionado',
			'activityStats.trendToday' => 'Hoy',
			'activityStats.gapDetail' => ({required Object stat, required Object range}) => '${stat} el ${range}',
			'activityStats.patternsTitle' => 'Tus patrones',
			'activityStats.mostlyKind' => ({required Object kind}) => 'Principalmente ${kind}',
			'activityStats.weekdayTitle' => 'Por día de la semana',
			'activityStats.hoursTitle' => 'Por hora del día',
			'activityStats.amLabel' => 'AM',
			'activityStats.pmLabel' => 'PM',
			'activityStats.kindsTitle' => 'Por categoría',
			'activityStats.kindMovie' => 'Películas',
			'activityStats.kindTv' => 'TV',
			'activityStats.kindLiveTv' => 'TV en directo',
			'activityStats.kindMusic' => 'Música',
			'activityStats.kindOther' => 'Otros',
			'activityStats.topTitlesTitle' => 'Más vistos',
			'activityStats.sessionsTitle' => 'Sesiones recientes',
			'activityStats.recentViewingTitle' => 'Visualización reciente',
			'activityStats.recentViewingHint' => 'Tiempo total visto en el periodo seleccionado. Las fechas muestran la última visualización.',
			'activityStats.showMore' => 'Mostrar más',
			'activityStats.sessionNoTitle' => 'Reproducción sin identificar',
			'activityStats.emptyTitle' => 'Aún nada por aquí',
			'activityStats.emptyBody' => 'Ve algo y tus estadísticas se irán construyendo aquí.',
			'activityStats.noDataInPeriod' => 'No se registró reproducción en este período.',
			'activityStats.overview' => 'Descripción general',
			'activityStats.history' => 'Historial',
			'activityStats.patternsTab' => 'Patrones',
			'activityStats.gettingStarted' => 'La actividad acaba de empezar. Los patrones de visualización aparecerán después de unos días de actividad.',
			'activityStats.monthlyRecap' => 'Resumen mensual',
			'activityStats.measurementHint' => 'El tiempo refleja la reproducción registrada, no los títulos completados.',
			'activityStats.ledgerScope' => 'La actividad procede del registro de reproducciones local de Luroka de este perfil. No se incluyen el historial de visualizaciones del servidor ni las reproducciones en otras aplicaciones.',
			'activityStats.watchedPeriod' => 'Visto en este periodo',
			'activityStats.activeDays' => 'Días activos',
			'activityStats.dailyAverage' => 'Media diaria',
			'activityStats.previousPeriod' => 'Periodo anterior',
			'activityStats.insufficientHistory' => 'No hay suficiente historial',
			'activityStats.drillDown' => 'Ver la actividad de estas fechas',
			'activityStats.searchHistory' => 'Buscar en el historial de visualizaciones',
			'activityStats.allKinds' => 'Todo',
			'activityStats.moviesFilter' => 'Películas',
			'activityStats.episodesFilter' => 'Episodios',
			'activityStats.datesFilter' => 'Fechas',
			'activityStats.clearDates' => 'Borrar fechas',
			'activityStats.noMatches' => 'Ninguna visualización coincide con estos filtros.',
			'activityStats.allHistory' => 'Ver todo el historial',
			'activityStats.historyError' => 'No se ha podido cargar el historial. Inténtalo de nuevo.',
			'activityStats.titlesPlayed' => ({required Object count}) => '${count} títulos reproducidos · episodios contabilizados por separado',
			'activityStats.monthWatched' => ({required Object duration}) => '${duration} visto este mes',
			'activityStats.lifetimeSummary' => ({required Object total, required Object average}) => 'Desde siempre: ${total} · Media diaria: ${average}',
			'activityStats.chartScale' => ({required Object duration}) => 'Escala: 0 – ${duration}',
			'activityStats.titlesPlayedLabel' => 'Títulos reproducidos',
			'activityStats.playedHint' => 'Los episodios cuentan por separado. El tiempo de reproducción no indica la finalización.',
			'search.bestMatch' => 'Mejor coincidencia',
			'search.voice' => 'Búsqueda por voz',
			'search.hint' => 'Buscar películas, series, música...',
			'search.tryDifferentTerm' => 'Prueba con un término de búsqueda diferente',
			'search.searchYourMedia' => 'Busca en tu contenido',
			'search.enterTitleActorOrKeyword' => 'Introduce un título, actor o palabra clave',
			'search.people' => 'Personas',
			'search.recentSearches' => 'Búsquedas recientes',
			'search.clearHistory' => 'Borrar historial',
			'hotkeys.setShortcutFor' => ({required Object actionName}) => 'Establecer atajo para ${actionName}',
			'hotkeys.clearShortcut' => 'Borrar atajo',
			'hotkeys.noShortcutSet' => 'Sin atajo asignado',
			'hotkeys.currentShortcut' => 'Atajo actual:',
			'hotkeys.pressToRecord' => 'Seleccionar para grabar un atajo',
			'hotkeys.recordingShortcut' => 'Pulsa el atajo ahora',
			'hotkeys.actions.playPause' => 'Reproducir/pausar',
			'hotkeys.actions.volumeUp' => 'Subir volumen',
			'hotkeys.actions.volumeDown' => 'Bajar volumen',
			'hotkeys.actions.seekForward' => ({required Object seconds}) => 'Avanzar (${seconds}s)',
			'hotkeys.actions.seekBackward' => ({required Object seconds}) => 'Retroceder (${seconds}s)',
			'hotkeys.actions.fullscreenToggle' => 'Alternar pantalla completa',
			'hotkeys.actions.muteToggle' => 'Activar/desactivar silencio',
			'hotkeys.actions.subtitleToggle' => 'Activar/desactivar subtítulos',
			'hotkeys.actions.audioTrackNext' => 'Pista de audio siguiente',
			'hotkeys.actions.subtitleTrackNext' => 'Pista de subtítulos siguiente',
			'hotkeys.actions.chapterNext' => 'Capítulo siguiente',
			'hotkeys.actions.chapterPrevious' => 'Capítulo anterior',
			'hotkeys.actions.episodeNext' => 'Episodio siguiente',
			'hotkeys.actions.episodePrevious' => 'Episodio anterior',
			'hotkeys.actions.speedIncrease' => 'Aumentar velocidad',
			'hotkeys.actions.speedDecrease' => 'Disminuir velocidad',
			'hotkeys.actions.speedReset' => 'Restablecer velocidad',
			'hotkeys.actions.zoomIn' => 'Acercar',
			'hotkeys.actions.zoomOut' => 'Alejar',
			'hotkeys.actions.zoomReset' => 'Restablecer zoom',
			'hotkeys.actions.subSeekNext' => 'Ir al subtítulo siguiente',
			'hotkeys.actions.subSeekPrev' => 'Ir al subtítulo anterior',
			'hotkeys.actions.shaderToggle' => 'Activar/desactivar shaders',
			'hotkeys.actions.skipMarker' => 'Saltar introducción/créditos',
			'hotkeys.actions.screenshot' => 'Tomar captura de pantalla',
			'fileInfo.title' => 'Información del archivo',
			'fileInfo.overview' => 'Resumen',
			'fileInfo.video' => 'Video',
			'fileInfo.audio' => 'Audio',
			'fileInfo.subtitles' => 'Subtítulos',
			'fileInfo.images' => 'Imágenes incrustadas',
			'fileInfo.dataStreams' => 'Flujos de datos',
			'fileInfo.lyrics' => 'Letras',
			'fileInfo.file' => 'Archivo',
			'fileInfo.attachments' => 'Archivos adjuntos',
			'fileInfo.delivery' => 'Entrega',
			'fileInfo.versionCounter' => ({required Object index, required Object count}) => 'Versión ${index} de ${count}',
			'fileInfo.fileCounter' => ({required Object index, required Object count}) => 'Archivo ${index} de ${count}',
			'fileInfo.noStreams' => 'El servidor no informó de ningún flujo para este archivo.',
			'fileInfo.copyPath' => 'Copiar ruta',
			'fileInfo.pathCopied' => 'Ruta del archivo copiada',
			'fileInfo.codec' => 'Códec',
			'fileInfo.codecTag' => 'Etiqueta de códec',
			'fileInfo.resolution' => 'Resolución',
			'fileInfo.codedResolution' => 'Resolución codificada',
			'fileInfo.bitrate' => 'Tasa de bits',
			'fileInfo.frameRate' => 'Frecuencia de fotogramas',
			'fileInfo.rotation' => 'Rotación',
			'fileInfo.comment' => 'Comentario',
			'fileInfo.audioDescription' => 'Audiodescripción',
			'fileInfo.headerCompression' => 'Compresión de cabecera',
			'fileInfo.sidecarFile' => 'Archivo auxiliar',
			'fileInfo.transportTimestamp' => 'Marca de tiempo de transporte',
			'fileInfo.displayOffset' => 'Desplazamiento de visualización',
			'fileInfo.previewFailureCode' => 'Código de error de vista previa',
			'fileInfo.previewRetries' => 'Reintentos de vista previa',
			'fileInfo.aspectRatio' => 'Relación de aspecto',
			'fileInfo.pixelAspectRatio' => 'Relación de aspecto de píxel',
			'fileInfo.profile' => 'Perfil',
			'fileInfo.level' => 'Nivel',
			'fileInfo.bitDepth' => 'Profundidad de bits',
			'fileInfo.pixelFormat' => 'Formato de píxel',
			'fileInfo.colorSpace' => 'Espacio de color',
			'fileInfo.colorRange' => 'Rango de color',
			'fileInfo.colorPrimaries' => 'Primarias de color',
			'fileInfo.colorTransfer' => 'Transferencia de color',
			'fileInfo.chromaSubsampling' => 'Submuestreo de croma',
			'fileInfo.chromaLocation' => 'Ubicación de crominancia',
			'fileInfo.scanType' => 'Tipo de escaneo',
			'fileInfo.interlaced' => 'Entrelazado',
			'fileInfo.anamorphic' => 'Anamórfico',
			'fileInfo.referenceFrames' => 'Fotogramas de referencia',
			'fileInfo.dynamicRange' => 'Rango dinámico',
			'fileInfo.dolbyVision' => 'Dolby Vision',
			'fileInfo.dolbyVisionLevel' => 'Nivel de Dolby Vision',
			'fileInfo.dolbyVisionVersion' => 'Versión de Dolby Vision',
			'fileInfo.dolbyVisionLayers' => 'Capas de Dolby Vision',
			'fileInfo.baseLayerCompatibility' => 'Compatibilidad de capa base',
			'fileInfo.avcBitstream' => 'Flujo de bits AVC',
			'fileInfo.nalLengthSize' => 'Tamaño de longitud NAL',
			'fileInfo.scalingMatrix' => 'Matriz de escalado personalizada',
			'fileInfo.streamIdentifier' => 'Identificador de flujo',
			'fileInfo.streamIndex' => 'Índice de flujo',
			'fileInfo.streamId' => 'ID de flujo',
			'fileInfo.language' => 'Idioma',
			'fileInfo.languageCode' => 'Código de idioma',
			'fileInfo.streamTitle' => 'Título de la pista',
			'fileInfo.channels' => 'Canales',
			'fileInfo.sampleRate' => 'Frecuencia de muestreo',
			'fileInfo.spatialAudio' => 'Audio espacial',
			'fileInfo.textBased' => 'Basado en texto',
			'fileInfo.subtitleFormat' => 'Formato de archivo auxiliar',
			'fileInfo.provider' => 'Proveedor',
			'fileInfo.matchScore' => 'Puntuación de coincidencia',
			'fileInfo.externalDelivery' => 'Puede servirse por separado',
			'fileInfo.sidecarPath' => 'Ruta del archivo auxiliar',
			'fileInfo.sourceStream' => 'Copiado de',
			'fileInfo.temporary' => 'Temporal',
			'fileInfo.timeBase' => 'Base de tiempo',
			'fileInfo.overallBitrate' => 'Tasa de bits total',
			'fileInfo.path' => 'Ruta',
			'fileInfo.fileName' => 'Nombre de archivo',
			'fileInfo.size' => 'Tamaño',
			'fileInfo.totalSize' => 'Tamaño total',
			'fileInfo.container' => 'Contenedor',
			'fileInfo.duration' => 'Duración',
			'fileInfo.previewThumbnails' => 'Miniaturas de vista previa',
			'fileInfo.previewIndex' => 'Índice de vista previa',
			'fileInfo.packetLength' => 'Longitud del paquete',
			'fileInfo.filePresent' => 'Archivo presente',
			'fileInfo.fileReadable' => 'Legible por el servidor',
			'fileInfo.streamPath' => 'Ruta del flujo',
			'fileInfo.optimizedForStreaming' => 'Optimizado para transmisión',
			'fileInfo.has64bitOffsets' => 'Desplazamientos de 64 bits',
			'fileInfo.protocol' => 'Protocolo',
			'fileInfo.mediaType' => 'Tipo de medio',
			'fileInfo.sourceKind' => 'Tipo de origen',
			'fileInfo.optimizedVersion' => 'Versión optimizada',
			'fileInfo.optimizationTarget' => 'Destino de optimización',
			'fileInfo.deletedAt' => 'Eliminado',
			'fileInfo.remoteSource' => 'Origen remoto',
			'fileInfo.infiniteStream' => 'Flujo infinito',
			'fileInfo.directPlay' => 'Reproducción directa',
			'fileInfo.directStream' => 'Flujo directo',
			'fileInfo.transcoding' => 'Transcodificación',
			'fileInfo.etag' => 'ETag',
			'fileInfo.versionId' => 'ID de versión',
			'fileInfo.fileId' => 'ID de archivo',
			'fileInfo.defaultAudioTrack' => 'Pista de audio predeterminada',
			'fileInfo.defaultSubtitleTrack' => 'Pista de subtítulos predeterminada',
			'fileInfo.subtitlesOff' => 'Desactivados',
			'fileInfo.flagDefault' => 'Predeterminada',
			'fileInfo.flagForced' => 'Forzada',
			'fileInfo.flagSelected' => 'Seleccionada',
			'fileInfo.flagExternal' => 'Externa',
			'fileInfo.flagHearingImpaired' => 'Para personas con discapacidad auditiva',
			'fileInfo.flagDub' => 'Doblaje',
			'fileInfo.flagOriginal' => 'Original',
			'fileInfo.channelsMono' => 'Mono',
			'fileInfo.dolbyVisionProfile' => ({required Object profile}) => 'Perfil ${profile}',
			'mediaMenu.markAsWatched' => 'Marcar como visto',
			'mediaMenu.markAsUnwatched' => 'Marcar como no visto',
			'mediaMenu.clearProgress' => 'Borrar progreso',
			'mediaMenu.removeFromContinueWatching' => 'Eliminar de Seguir viendo',
			'mediaMenu.viewDetails' => 'Ver detalles',
			'mediaMenu.goToSeries' => 'Ir a la serie',
			'mediaMenu.shufflePlay' => 'Reproducción aleatoria',
			'mediaMenu.shuffleNotAvailableOffline' => 'La reproducción aleatoria no está disponible sin conexión',
			'mediaMenu.fileInfo' => 'Información del archivo',
			'mediaMenu.deleteEpisodeFromServer' => 'Eliminar el episodio del servidor',
			'mediaMenu.deleteSeasonFromServer' => 'Eliminar la temporada del servidor',
			'mediaMenu.deleteShowFromServer' => 'Eliminar la serie del servidor',
			'mediaMenu.deleteMovieFromServer' => 'Eliminar la película del servidor',
			'mediaMenu.deleteEpisodeTitle' => '¿Eliminar este episodio?',
			'mediaMenu.deleteSeasonTitle' => '¿Eliminar esta temporada?',
			'mediaMenu.deleteShowTitle' => '¿Eliminar esta serie?',
			'mediaMenu.deleteMovieTitle' => '¿Eliminar esta película?',
			'mediaMenu.deleteEpisodeConfirm' => 'Eliminar episodio',
			'mediaMenu.deleteSeasonConfirm' => 'Eliminar temporada',
			'mediaMenu.deleteShowConfirm' => 'Eliminar serie',
			'mediaMenu.deleteMovieConfirm' => 'Eliminar película',
			'mediaMenu.deleteAnyway' => 'Eliminar de todos modos',
			'mediaMenu.confirmDeleteTarget' => ({required Object title}) => '¿Eliminar definitivamente ${title} de tu servidor?',
			'mediaMenu.deleteMultipleWarning' => 'Esto incluye todos los episodios y sus archivos.',
			'mediaMenu.deleteEpisodeCountWarning' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n, one: 'Se eliminará ${n} episodio de este elemento junto con su archivo.', other: 'Esto elimina los ${n} episodios que contiene y sus archivos.', ), 
			'mediaMenu.deleteMultiPartWarning' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n, one: 'Este elemento se almacena en ${n} archivo, que se eliminará.', other: 'Este elemento se almacena en ${n} archivos, y todos se eliminarán.', ), 
			'mediaMenu.deleteSharedFileHeading' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n, one: '${n} episodio más se almacena en el mismo archivo y también se eliminará:', other: '${n} episodios más se almacenan en el mismo archivo y también se eliminarán:', ), 
			'mediaMenu.deleteScopeUnverifiedProbeFailed' => 'Luroka no pudo comprobar qué archivos se eliminarán, por lo que podría borrar más de lo indicado arriba. Cancela y vuelve a intentarlo, o elimina de todos modos.',
			'mediaMenu.deleteScopeUnverifiedNoFileInfo' => 'Tu servidor no proporcionó los detalles del archivo de este elemento, por lo que Luroka no puede comprobar qué archivos se eliminarán. Podría borrar más de lo indicado arriba.',
			'mediaMenu.mediaDeletedSuccessfully' => 'Elemento multimedia eliminado con éxito',
			'mediaMenu.mediaFailedToDelete' => 'Error al eliminar el elemento multimedia',
			'mediaMenu.rate' => 'Calificar',
			'mediaMenu.playFromBeginning' => 'Reproducir desde el inicio',
			'mediaMenu.playVersion' => 'Reproducir versión...',
			'mediaMenu.removeFromNextUp' => 'Eliminar de «Siguiente»',
			'rateSheet.title' => 'Calificar',
			'rateSheet.server' => 'Servidor',
			'rateSheet.favorite' => 'Favorito',
			'rateSheet.favorited' => 'Marcado como favorito',
			'rateSheet.saved' => 'Guardado',
			'rateSheet.notAvailable' => 'No se encontró coincidencia',
			'rateSheet.noConnectedServices' => 'Conecta un servicio en Configuración para valorar el contenido en él.',
			'rateSheet.addFavorite' => 'Añadir a favoritos',
			'rateSheet.removeFavorite' => 'Eliminar de favoritos',
			'accessibility.mediaCardMovie' => ({required Object title}) => '${title}, película',
			'accessibility.mediaCardShow' => ({required Object title}) => '${title}, serie de TV',
			'accessibility.mediaCardEpisode' => ({required Object title, required Object episodeInfo}) => '${title}, ${episodeInfo}',
			'accessibility.mediaCardSeason' => ({required Object title, required Object seasonInfo}) => '${title}, ${seasonInfo}',
			'accessibility.mediaCardWatched' => 'visto',
			'accessibility.mediaCardPartiallyWatched' => ({required Object percent}) => '${percent} por ciento visto',
			'accessibility.mediaCardUnwatched' => 'no visto',
			'accessibility.tapToPlay' => 'Toca para reproducir',
			'accessibility.decrease' => 'Disminuir',
			'accessibility.increase' => 'Aumentar',
			'accessibility.decreaseValue' => ({required Object label}) => 'Disminuir ${label}',
			'accessibility.increaseValue' => ({required Object label}) => 'Aumentar ${label}',
			'accessibility.hue' => 'Tono',
			'accessibility.saturation' => 'Saturación',
			'accessibility.brightness' => 'Brillo',
			'accessibility.hexColor' => 'Color hexadecimal',
			'accessibility.expandText' => 'Expandir texto',
			'accessibility.collapseText' => 'Contraer texto',
			'accessibility.alphabetNavigation' => 'Navegación alfabética',
			'accessibility.alphabetScrollHint' => 'Desliza hacia arriba o abajo para avanzar por letra',
			'accessibility.rowColumnPosition' => ({required Object row, required Object rowCount, required Object column, required Object columnCount}) => 'Fila ${row} de ${rowCount}, columna ${column} de ${columnCount}',
			'accessibility.rowPosition' => ({required Object row, required Object rowCount}) => 'Fila ${row} de ${rowCount}',
			'accessibility.autoScrollPlay' => 'Iniciar desplazamiento automático',
			'accessibility.autoScrollPause' => 'Pausar desplazamiento automático',
			'accessibility.hueShort' => 'H',
			'accessibility.saturationShort' => 'S',
			'accessibility.valueShort' => 'V',
			'tooltips.shufflePlay' => 'Reproducción aleatoria',
			'tooltips.playTrailer' => 'Reproducir tráiler',
			'tooltips.markAsWatched' => 'Marcar como visto',
			'tooltips.markAsUnwatched' => 'Marcar como no visto',
			'audioTracks.track' => ({required Object n}) => 'Pista de audio ${n}',
			'videoControls.audioLabel' => 'Audio',
			'videoControls.subtitlesLabel' => 'Subtítulos',
			'videoControls.addTime' => ({required Object amount, required Object unit}) => '+${amount}${unit}',
			'videoControls.letterbox' => 'Con bandas negras',
			'videoControls.fillScreen' => 'Llenar pantalla',
			'videoControls.stretch' => 'Estirar',
			'videoControls.lockRotation' => 'Bloquear rotación',
			'videoControls.unlockRotation' => 'Desbloquear rotación',
			'videoControls.timerActive' => 'Temporizador activo',
			'videoControls.playbackWillPauseIn' => ({required Object duration}) => 'La reproducción se pausará en ${duration}',
			'videoControls.sleepTimerEndOfVideo' => 'Fin del video actual',
			'videoControls.sleepTimerStopAtHeader' => 'Detener en',
			'videoControls.sleepTimerDurationHeader' => 'Temporizador',
			'videoControls.playbackWillPauseAtEnd' => 'La reproducción se pausará al final de este video',
			'videoControls.stillWatching' => '¿Sigues viendo?',
			'videoControls.pausingIn' => ({required Object seconds}) => 'Se pausará en ${seconds}s',
			'videoControls.continueWatching' => 'Continuar',
			'videoControls.autoPlayNext' => 'Reproducir siguiente automáticamente',
			'videoControls.playNext' => 'Reproducir siguiente',
			'videoControls.playButton' => 'Reproducir',
			'videoControls.pauseButton' => 'Pausar',
			'videoControls.playbackPaused' => 'En pausa',
			'videoControls.playbackResumed' => 'Reproduciendo',
			'videoControls.loadingVideo' => 'Cargando el vídeo',
			'videoControls.showPlaybackControls' => 'Mostrar controles de reproducción',
			'videoControls.hidePlaybackControls' => 'Ocultar controles de reproducción',
			'videoControls.seekBackwardButton' => ({required Object seconds}) => 'Retroceder ${seconds} segundos',
			'videoControls.seekForwardButton' => ({required Object seconds}) => 'Avanzar ${seconds} segundos',
			'videoControls.previousButton' => 'Episodio anterior',
			'videoControls.nextButton' => 'Episodio siguiente',
			'videoControls.previousChapterButton' => 'Capítulo anterior',
			'videoControls.nextChapterButton' => 'Capítulo siguiente',
			'videoControls.muteButton' => 'Silenciar',
			'videoControls.unmuteButton' => 'Activar sonido',
			'videoControls.settingsButton' => 'Ajustes de reproducción',
			'videoControls.infoButton' => 'Info',
			'videoControls.tracksButton' => 'Audio y subtítulos',
			'videoControls.chaptersButton' => 'Capítulos',
			'videoControls.versionQualityButton' => 'Versión y calidad',
			'videoControls.versionColumnHeader' => 'Versión',
			'videoControls.qualityColumnHeader' => 'Calidad',
			'videoControls.qualityOriginal' => 'Original',
			'videoControls.qualityPresetLabel' => ({required Object resolution, required Object bitrate}) => '${resolution}p ${bitrate} Mbps',
			'videoControls.qualityBitrateLabel' => ({required Object bitrate}) => '${bitrate} Mbps',
			'videoControls.subtitleOptions' => 'Opciones de subtítulos',
			'videoControls.transcodeUnavailableFallback' => 'Transcodificación no disponible — reproduciendo calidad original',
			'videoControls.subtitleUnavailableFallback' => 'No se pudieron cargar los subtítulos seleccionados — continuando sin subtítulos',
			'videoControls.pipButton' => 'Modo de imagen en imagen',
			'videoControls.aspectRatioButton' => 'Relación de aspecto',
			'videoControls.ambientLighting' => 'Iluminación ambiental',
			'videoControls.fullscreenButton' => 'Entrar en pantalla completa',
			'videoControls.exitFullscreenButton' => 'Salir de pantalla completa',
			'videoControls.alwaysOnTopButton' => 'Siempre visible',
			'videoControls.rotationLockButton' => 'Bloqueo de rotación',
			'videoControls.lockScreen' => 'Bloquear pantalla',
			'videoControls.screenLockButton' => 'Bloqueo de pantalla',
			'videoControls.longPressToUnlock' => 'Mantén pulsado para desbloquear',
			'videoControls.timelineSlider' => 'Línea de tiempo del video',
			'videoControls.volumeSlider' => 'Nivel de volumen',
			'videoControls.endsAt' => ({required Object time}) => 'Termina a las ${time}',
			'videoControls.pipActive' => 'Reproduciendo en modo de imagen en imagen',
			'videoControls.pipFailed' => 'No se pudo iniciar el modo de imagen en imagen',
			'videoControls.screenshotSaved' => 'Captura de pantalla guardada',
			'videoControls.screenshotFailed' => 'No se pudo hacer una captura de pantalla',
			'videoControls.zoomPercent' => ({required Object percent}) => 'Zoom ${percent}%',
			'videoControls.volumePercent' => ({required Object percent}) => 'Volumen ${percent}%',
			'videoControls.pipErrors.androidVersion' => 'Requiere Android 8.0 o más reciente',
			'videoControls.pipErrors.iosVersion' => 'Requiere iOS 15.0 o más reciente',
			'videoControls.pipErrors.permissionDisabled' => 'El modo de imagen en imagen está desactivado. Actívalo en los ajustes del sistema.',
			'videoControls.pipErrors.notSupported' => 'El dispositivo no admite el modo de imagen en imagen',
			'videoControls.pipErrors.voSwitchFailed' => 'No se pudo cambiar la salida de video para el modo de imagen en imagen',
			'videoControls.pipErrors.failed' => 'No se pudo iniciar el modo de imagen en imagen',
			'videoControls.pipErrors.prepareFailed' => 'No se pudo preparar el modo de imagen en imagen',
			'videoControls.pipErrors.unknown' => ({required Object error}) => 'Ocurrió un error: ${error}',
			'videoControls.chapters' => 'Capítulos',
			'videoControls.noChaptersAvailable' => 'No hay capítulos disponibles',
			'videoControls.queue' => 'Cola',
			'videoControls.noQueueItems' => 'No hay elementos en la cola',
			'videoControls.noAudioDevicesAvailable' => 'No hay dispositivos de audio disponibles',
			'videoControls.searchSubtitles' => 'Buscar subtítulos',
			'videoControls.language' => 'Idioma',
			'videoControls.noSubtitlesFound' => 'No se encontraron subtítulos',
			'videoControls.subtitleDownloaded' => 'Subtítulo descargado',
			'videoControls.subtitleDownloadedNotApplied' => 'El subtítulo se descargó, pero no se pudo seleccionar',
			'videoControls.subtitleDownloadFailed' => 'Error al descargar subtítulo',
			'videoControls.searchLanguages' => 'Buscar idiomas...',
			'videoControls.skipIntro' => 'Saltar intro',
			'videoControls.skipCredits' => 'Saltar créditos',
			'videoControls.nextEpisode' => 'Episodio siguiente',
			'videoControls.subtitleTrack' => ({required Object n}) => 'Pista ${n}',
			'videoControls.subtitleFile' => ({required Object name}) => 'Subtítulo ${name}',
			'videoControls.forcedTrack' => ({required Object label}) => '${label} (Forzada)',
			'videoControls.osdSubtitlesOff' => 'Subtítulos: desactivados',
			'videoControls.osdSubtitles' => ({required Object track}) => 'Subtítulos: ${track}',
			'videoControls.osdAudio' => ({required Object track}) => 'Audio: ${track}',
			'messages.markedAsWatched' => 'Marcado como visto',
			'messages.markedAsUnwatched' => 'Marcado como no visto',
			'messages.markedAsWatchedOffline' => 'Marcado como visto (se sincronizará al estar en línea)',
			'messages.markedAsUnwatchedOffline' => 'Marcado como no visto (se sincronizará al estar en línea)',
			'messages.autoRemovedWatchedDownload' => ({required Object title}) => 'Eliminado automáticamente: ${title}',
			'messages.autoRemovedWatchedDownloads' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n, one: 'Se eliminó automáticamente ${n} descarga vista', other: 'Se eliminaron automáticamente ${n} descargas vistas', ), 
			'messages.removedFromContinueWatching' => 'Eliminado de Seguir Viendo',
			'messages.errorLoading' => ({required Object error}) => 'Error: ${error}',
			'messages.searchPartialResults' => 'Algunos servidores de medios no se pudieron buscar. Se muestran los resultados disponibles.',
			'messages.streamInterrupted' => 'La reproducción se interrumpió. Pulsa reproducir o avanza para volver a intentarlo.',
			'messages.liveStreamInterrupted' => 'La transmisión en vivo se interrumpió. Pulsa reproducir para volver a intentarlo.',
			'messages.fileInfoNotAvailable' => 'Información de archivo no disponible',
			'messages.playbackAuthenticationRequired' => 'Vuelve a iniciar sesión en el servidor multimedia para reproducir este elemento.',
			'messages.playbackServerUnavailable' => 'El servidor multimedia no está disponible. Inténtalo de nuevo más tarde.',
			'messages.playbackDataInvalid' => 'El servidor devolvió información de reproducción no válida.',
			'messages.playbackCancelled' => 'Se canceló la reproducción.',
			'messages.playbackFailed' => 'No se pudo iniciar la reproducción.',
			'messages.playbackFailedDetail' => ({required Object error}) => 'No se pudo iniciar la reproducción: ${error}',
			'messages.audioOutputFailed' => 'La salida de audio dejó de responder. Comprueba la conexión de audio del televisor o receptor; si otras aplicaciones tampoco tienen sonido, reinicia el dispositivo.',
			'messages.mediaUnavailable' => 'Este contenido ya no está disponible.',
			'messages.errorLoadingFileInfo' => ({required Object error}) => 'Error al cargar la información del archivo: ${error}',
			'messages.errorLoadingSeries' => 'Error al cargar la serie',
			'messages.musicNotSupported' => 'La reproducción de música aún no es compatible',
			'messages.noDescriptionAvailable' => 'No hay descripción disponible',
			'messages.noProfilesAvailable' => 'No hay perfiles disponibles',
			'messages.contactAdminForProfiles' => 'Contacta a tu administrador del servidor para añadir perfiles',
			'messages.unableToDetermineLibrarySection' => 'No se puede determinar la sección de biblioteca para este elemento',
			'messages.logsCleared' => 'Registros borrados',
			'messages.logsCopied' => 'Registros copiados al portapapeles',
			'messages.noLogsAvailable' => 'No hay registros disponibles',
			'messages.libraryScanning' => ({required Object title}) => 'Escaneando "${title}"...',
			'messages.libraryScanStarted' => ({required Object title}) => 'Escaneo de biblioteca iniciado para "${title}"',
			'messages.libraryScanFailed' => ({required Object error}) => 'Error al escanear biblioteca: ${error}',
			'messages.metadataRefreshing' => ({required Object title}) => 'Actualizando metadatos de "${title}"...',
			'messages.metadataRefreshStarted' => ({required Object title}) => 'Actualización de metadatos iniciada para "${title}"',
			'messages.metadataRefreshFailed' => ({required Object error}) => 'Error al actualizar metadatos: ${error}',
			'messages.logoutConfirm' => '¿Estás seguro de que quieres cerrar sesión?',
			'messages.logoutDeviceConfirm' => '¿Cerrar sesión en Luroka en este dispositivo? Todos los perfiles, incluidos los perfiles de niños, las cuentas de servidor y los medios descargados, se eliminarán de este dispositivo. Puedes volver a iniciar sesión más tarde.',
			'messages.noSeasonsFound' => 'No se encontraron temporadas',
			'messages.seasonsLoadFailed' => 'No se pudieron cargar las temporadas',
			'messages.noEpisodesFound' => 'No se encontraron episodios en la primera temporada',
			'messages.noEpisodesFoundGeneral' => 'No se encontraron episodios',
			'messages.episodesLoadFailed' => 'No se pudieron cargar los episodios',
			'messages.noResultsFound' => 'No se encontraron resultados',
			'messages.sleepTimerSet' => ({required Object label}) => 'Temporizador establecido en ${label}',
			'messages.noItemsAvailable' => 'No hay elementos disponibles',
			'messages.failedToCreatePlayQueueNoItems' => 'No se pudo crear la cola de reproducción: no hay elementos',
			'messages.failedPlayback' => ({required Object action, required Object error}) => 'Error al ${action}: ${error}',
			'messages.switchingToCompatiblePlayer' => 'Cambiando a reproductor compatible...',
			'messages.serverLimitTitle' => 'Error de reproducción',
			'messages.serverLimitBody' => 'Error del servidor (HTTP 500). Un límite de ancho de banda/transcodificación probablemente rechazó esta sesión. Pide al propietario que lo ajuste.',
			'messages.mediaUnreadableTitle' => 'Archivo no disponible',
			'messages.mediaUnreadableBody' => 'El servidor encontró este elemento pero no pudo leer su archivo (HTTP 404). Es probable que el archivo se haya movido o eliminado, o que su almacenamiento esté sin conexión. Pide al propietario del servidor que revise el archivo y vuelva a escanear la biblioteca.',
			'messages.serverBusyTitle' => 'Reproducción no disponible',
			'messages.serverBusyBody' => 'El servidor siguió rechazando la reproducción de este archivo (HTTP 503). Puede que se esté reiniciando, esté ocupado o que el almacenamiento del archivo no esté disponible. Inténtalo de nuevo dentro de un momento; si sigue ocurriendo, pide al propietario del servidor que revise el servidor y el almacenamiento del archivo.',
			'messages.playbackNotAllowedTitle' => 'Reproducción no permitida',
			'messages.playbackNotAllowedBody' => 'El servidor se negó a transmitir este elemento (HTTP 403). Es posible que tu cuenta no tenga permiso para reproducirlo o que el servidor solo permita la reproducción en su red local.',
			'messages.logsUploaded' => 'Registros subidos',
			'messages.logsUploadFailed' => 'Error al subir registros',
			'messages.logId' => 'ID de registro',
			'messages.burnedSubtitlesUseMenu' => 'Los subtítulos están incrustados en esta transmisión. Cámbialos desde el menú de subtítulos.',
			'messages.noVideoUrl' => 'No hay ninguna URL de vídeo disponible',
			'messages.playbackNoMediaSources' => 'El servidor no devolvió ninguna fuente multimedia reproducible',
			'messages.playbackDataNotPrepared' => 'La reproducción se inició antes de que sus datos estuvieran listos',
			'messages.streamSelectionUnavailable' => 'La selección de flujos no está disponible para esta fuente',
			'messages.streamSelectionFailed' => 'No se pudieron aplicar los flujos seleccionados',
			'messages.trackSelectionNotRemembered' => 'Esta selección de pista solo se aplica a la reproducción actual.',
			'messages.serverUnavailableForProfile' => 'No hay ningún servidor disponible para el perfil activo',
			'messages.logSupportReference' => 'Referencia de asistencia',
			'messages.copyFullLogId' => 'Copiar el ID completo del registro',
			'sourceLibraries.title' => 'Tus servidores y bibliotecas',
			'sourceLibraries.description' => 'Elige las bibliotecas que Luroka usa para Inicio, búsqueda, disponibilidad en Descubrir y Estudios. El orden de las filas de Inicio se personaliza aparte.',
			'sourceLibraries.partial' => 'Algunos servidores no se pudieron comprobar. Tus elecciones guardadas para esas bibliotecas se conservan. Actualiza para intentarlo de nuevo.',
			'sourceLibraries.loadFailed' => 'No se pudieron cargar tus bibliotecas. Comprueba la conexión e inténtalo de nuevo.',
			'sourceLibraries.notSelected' => 'No disponible en tus bibliotecas seleccionadas.',
			'sourceLibraries.checkOthers' => 'Comprobar otras fuentes conectadas',
			'sourceLibraries.otherSources' => 'Disponible en otras fuentes conectadas',
			'sourceLibraries.playOnce' => 'Reproducir una vez',
			'sourceLibraries.includeLibrary' => 'Incluir esta biblioteca',
			'sourceLibraries.noOthers' => 'No se encontraron copias en otras fuentes conectadas.',
			'sourceLibraries.chooseOne' => 'Elige al menos una biblioteca para continuar.',
			'subtitlingStyling.text' => 'Texto',
			'subtitlingStyling.border' => 'Borde',
			'subtitlingStyling.background' => 'Fondo',
			'subtitlingStyling.fontSize' => 'Tamaño de fuente',
			'subtitlingStyling.textColor' => 'Color del texto',
			'subtitlingStyling.borderSize' => 'Tamaño del borde',
			'subtitlingStyling.borderColor' => 'Color del borde',
			'subtitlingStyling.backgroundOpacity' => 'Opacidad del fondo',
			'subtitlingStyling.backgroundColor' => 'Color del fondo',
			'subtitlingStyling.position' => 'Posición',
			'subtitlingStyling.assOverride' => 'Sobreescritura ASS',
			'subtitlingStyling.overrideScale' => 'Escala',
			'subtitlingStyling.overrideForce' => 'Forzar',
			'subtitlingStyling.overrideStrip' => 'Quitar estilos',
			'subtitlingStyling.positionTop' => 'Arriba',
			'subtitlingStyling.positionBottom' => 'Abajo',
			'subtitlingStyling.useMargins' => 'Usar márgenes',
			'subtitlingStyling.useMarginsDescription' => 'Permitir subtítulos de texto en el espacio fuera del video. Los subtítulos con estilo pueden mantener su posición original.',
			'subtitlingStyling.anchorToScreen' => 'Anclar a la pantalla',
			'subtitlingStyling.anchorToScreenDescription' => 'Muestra los subtítulos de texto en las barras negras situadas debajo del vídeo panorámico',
			'subtitlingStyling.bold' => 'Negrita',
			'subtitlingStyling.italic' => 'Cursiva',
			_ => null,
		} ?? switch (path) {
			'subtitlingStyling.renderResolution' => 'Resolución de renderizado',
			'subtitlingStyling.renderResolutionScreen' => 'Resolución de pantalla',
			'subtitlingStyling.renderResolutionVideo' => 'Resolución del video',
			'mpvConfig.title' => 'Configuración de mpv',
			'mpvConfig.description' => 'Ajustes avanzados del reproductor de video',
			'mpvConfig.presets' => 'Preajustes',
			'mpvConfig.noPresets' => 'No hay preajustes guardados',
			'mpvConfig.saveAsPreset' => 'Guardar como preajuste...',
			'mpvConfig.presetName' => 'Nombre del preajuste',
			'mpvConfig.presetNameHint' => 'Introduce un nombre para este preajuste',
			'mpvConfig.loadPreset' => 'Cargar',
			'mpvConfig.deletePreset' => 'Eliminar',
			'mpvConfig.presetSaved' => 'Preajuste guardado',
			'mpvConfig.presetLoaded' => 'Preajuste cargado',
			'mpvConfig.presetDeleted' => 'Preajuste eliminado',
			'mpvConfig.confirmDeletePreset' => '¿Estás seguro de que quieres eliminar este preajuste?',
			'mpvConfig.configPlaceholder' => 'gpu-api=vulkan\nhwdec=auto\n# comment',
			'mpvConfig.lineHint' => 'option=value',
			'mpvConfig.addLine' => 'Añadir línea',
			'mpvConfig.removeLine' => 'Eliminar línea',
			'mpvConfig.embeddedVoHint' => 'vo, gpu-context y gpu-api se ignoran en Linux: el vídeo integrado siempre se renderiza mediante vo=libmpv en el plano de vídeo, y gpu-next (que los shaders de cómputo como ArtCNN necesitan) no puede ejecutarse integrado.',
			'dialog.confirmAction' => 'Confirmar acción',
			'profiles.manageProfiles' => 'Administrar perfiles',
			'profiles.quickAccess' => 'Acceso rápido',
			'profiles.signOutDevice' => 'Cerrar sesión en este dispositivo',
			'profiles.addLurokaProfile' => 'Añadir perfil de Luroka',
			'profiles.switchingProfile' => 'Cambiando de perfil…',
			'profiles.deleteThisProfileTitle' => '¿Eliminar este perfil?',
			'profiles.deleteThisProfileMessage' => ({required Object displayName}) => 'Eliminar ${displayName}. Las conexiones no se verán afectadas.',
			'profiles.active' => 'Activo',
			'profiles.manage' => 'Administrar',
			'profiles.delete' => 'Eliminar',
			'profiles.signOut' => 'Cerrar sesión',
			'profiles.signOutPlexTitle' => '¿Cerrar sesión de Plex?',
			'profiles.signOutPlexMessage' => ({required Object displayName}) => '¿Eliminar ${displayName} y todos los usuarios de Plex Home? Puedes iniciar sesión de nuevo cuando quieras.',
			'profiles.signOutPlexDeleteDownloads' => 'También eliminar descargas',
			'profiles.signOutPlexDeleteDownloadsDescription' => 'De lo contrario se quedan en este dispositivo y vuelven cuando inicias sesión de nuevo en esta cuenta.',
			'profiles.signedOutPlex' => 'Sesión de Plex cerrada.',
			'profiles.signOutFailed' => 'Error al cerrar sesión.',
			'profiles.sectionTitle' => 'Perfiles',
			'profiles.summarySingle' => 'Añade perfiles para mezclar usuarios gestionados e identidades locales',
			'profiles.summaryMultipleWithActive' => ({required Object count, required Object activeName}) => '${count} perfiles · activo: ${activeName}',
			'profiles.summaryMultiple' => ({required Object count}) => '${count} perfiles',
			'profiles.removeConnectionTitle' => '¿Eliminar conexión?',
			'profiles.removeConnectionMessage' => ({required Object displayName, required Object connectionLabel}) => 'Eliminar el acceso de ${displayName} a ${connectionLabel}. Los demás perfiles lo conservan.',
			'profiles.deleteProfileTitle' => '¿Eliminar perfil?',
			'profiles.deleteProfileMessage' => ({required Object displayName}) => 'Eliminar ${displayName} y sus conexiones. Los servidores seguirán disponibles.',
			'profiles.profileNameLabel' => 'Nombre del perfil',
			'profiles.pinProtectionLabel' => 'Protección con PIN',
			'profiles.pinManagedByPlex' => 'PIN gestionado por Plex. Edita en plex.tv.',
			'profiles.noPinSetEditOnPlex' => 'Sin PIN establecido. Para requerir uno, edita el usuario Inicio en plex.tv.',
			'profiles.setPin' => 'Establecer PIN',
			'profiles.setPinTitle' => 'Establecer PIN',
			'profiles.confirmPinTitle' => 'Confirmar PIN',
			'profiles.pinSet' => 'PIN establecido',
			'profiles.changePin' => 'Cambiar',
			'profiles.removePin' => 'Eliminar',
			'profiles.connectionsLabel' => 'Conexiones',
			'profiles.add' => 'Añadir',
			'profiles.deleteProfileButton' => 'Eliminar perfil',
			'profiles.noConnectionsHint' => 'Sin conexiones — añade una para usar este perfil.',
			'profiles.noConnections' => 'Sin conexiones',
			'profiles.plexHomeAccount' => 'Cuenta Plex Home',
			'profiles.plexAccountChip' => ({required Object account}) => 'Cuenta Plex: ${account}',
			'profiles.plexAccountUserChip' => ({required Object user, required Object account}) => '${user} a través de ${account}',
			'profiles.connectionDefault' => 'Predeterminada',
			'profiles.connectionAs' => ({required Object displayName}) => 'como ${displayName}',
			'profiles.makeDefault' => 'Establecer como predeterminada',
			'profiles.removeConnection' => 'Eliminar',
			'profiles.profileRenamed' => 'Se cambió el nombre del perfil.',
			'profiles.borrowAddTo' => ({required Object displayName}) => 'Añadir a ${displayName}',
			'profiles.borrowExplain' => 'Toma prestada la conexión de otro perfil. Los perfiles protegidos con PIN requieren un PIN.',
			'profiles.borrowEmpty' => 'Todavía no hay ninguna conexión que tomar prestada.',
			'profiles.borrowEmptySubtitle' => 'Conecta primero Plex, Jellyfin o Emby a otro perfil.',
			'profiles.borrowLoadFailed' => 'No se pudieron cargar las conexiones disponibles. Inténtalo de nuevo.',
			'profiles.borrowFromProfile' => ({required Object displayName}) => 'De ${displayName}',
			'profiles.borrowConnectionBorrowed' => 'Conexión tomada prestada.',
			'profiles.borrowFailed' => 'No se pudo tomar prestada la conexión.',
			'profiles.incorrectPin' => 'PIN incorrecto.',
			'profiles.incorrectPinTryAgain' => 'PIN incorrecto. Inténtalo de nuevo.',
			'profiles.sourceProfileMissingParentAccount' => 'Al perfil de origen le falta su cuenta principal.',
			'profiles.failedToLoadHomeUsers' => 'No se pudieron cargar tus usuarios de Plex Home. Comprueba tu conexión e inténtalo de nuevo.',
			'profiles.failedToVerifyPin' => 'No se pudo verificar el PIN.',
			'profiles.newProfile' => 'Nuevo perfil',
			'profiles.profileNameHint' => 'p. ej., Invitados, Niños, Sala familiar',
			'profiles.pinProtectionOptional' => 'Protección con PIN (opcional)',
			'profiles.pinExplain' => 'Se requiere PIN de 4 dígitos para cambiar de perfil.',
			'profiles.continueButton' => 'Continuar',
			'profiles.pinsDontMatch' => 'Los PIN no coinciden',
			'profiles.tokenIdentityMismatch' => 'El token del perfil de Plex correspondía a un servidor inesperado',
			'connections.sectionTitle' => 'Conexiones',
			'connections.addConnection' => 'Añadir conexión',
			'connections.addConnectionSubtitleNoProfile' => 'Inicia sesión con Plex o conecta un servidor de Jellyfin o Emby',
			'connections.addConnectionSubtitleScoped' => ({required Object displayName}) => 'Añadir a ${displayName}: Plex, Jellyfin, Emby u otra conexión de perfil',
			'connections.sessionExpiredOne' => ({required Object name}) => 'Sesión caducada para ${name}',
			'connections.sessionExpiredMany' => ({required Object count}) => 'Sesión caducada para ${count} servidores',
			'connections.accessDeniedOne' => ({required Object name}) => '${name} denegó el acceso a esta cuenta',
			'connections.accessDeniedMany' => ({required Object count}) => '${count} servidores denegaron el acceso a esta cuenta',
			'connections.signInAgain' => 'Iniciar sesión de nuevo',
			'connections.editMediaBrowserTitle' => ({required Object product}) => 'Editar conexión de ${product}',
			'connections.editMediaBrowserIntro' => ({required Object serverName}) => 'Añade o elimina URL para ${serverName}. Luroka usará la URL accesible con menor latencia.',
			'serversAccounts.title' => 'Servidores y cuentas',
			'serversAccounts.subtitle' => 'Estado de sesión de tus servidores Plex, Jellyfin y Emby',
			'serversAccounts.online' => 'En línea',
			'serversAccounts.offline' => 'Sin conexión',
			'serversAccounts.unknown' => 'Sin sesión aquí',
			'serversAccounts.usedByNone' => 'No lo usa ningún perfil',
			'serversAccounts.usedByOne' => ({required Object name}) => 'Lo usa ${name}',
			'serversAccounts.usedByMany' => ({required Object name, required Object count}) => 'Lo usan ${name} y ${count} más',
			'serversAccounts.serversOnline' => ({required Object online, required Object total}) => '${online} de ${total} servidores en línea',
			'serversAccounts.noServers' => 'Nada conectado todavía. Añade tu cuenta de Plex o un servidor Jellyfin o Emby.',
			'serversAccounts.editUrls' => 'Editar URLs del servidor',
			'accountPreferences.sectionTitle' => 'Preferencias de cuenta',
			'accountPreferences.hubSubtitleSingle' => ({required Object account}) => 'Opciones de audio, subtítulos y biblioteca guardadas en ${account}',
			'accountPreferences.hubSubtitleMultiple' => ({required Object count}) => 'Opciones de audio, subtítulos y biblioteca guardadas en ${count} cuentas',
			'accountPreferences.pickAccount' => 'Cada cuenta guarda sus propias preferencias. Elige la que quieras editar.',
			'accountPreferences.storedOnAccount' => 'Estas opciones se guardan en la cuenta del servidor y se comparten con todos los perfiles y aplicaciones Luroka que utilizan esa cuenta, incluso en otros dispositivos.',
			'accountPreferences.noAccounts' => 'No hay cuentas que configurar',
			'accountPreferences.noAccountsHint' => 'Inicia sesión con Plex o conecta un servidor de Jellyfin o Emby y las preferencias guardadas en esa cuenta aparecerán aquí.',
			'accountPreferences.unavailable' => 'No se puede acceder a esta cuenta',
			'accountPreferences.loadFailed' => 'No se pudieron cargar estas preferencias',
			'accountPreferences.noPreference' => 'Sin preferencia',
			'accountPreferences.notSet' => 'No establecido',
			'accountPreferences.groups.audioAndSubtitles' => 'Audio y subtítulos',
			'accountPreferences.groups.libraryDisplay' => 'Biblioteca',
			'accountPreferences.groups.personalMedia' => 'Medios personales',
			'accountPreferences.preferredAudioLanguage' => 'Idioma de audio preferido',
			'accountPreferences.autoSelectAudio' => 'Elegir audio por idioma',
			'accountPreferences.autoSelectAudioDescription' => 'Desactivado mantiene la pista de audio que el archivo marca como predeterminada.',
			'accountPreferences.preferredSubtitleLanguage' => 'Idioma de subtítulos preferido',
			'accountPreferences.subtitleMode' => 'Activar subtítulos',
			'accountPreferences.subtitleModes.none' => 'Seleccionado manualmente',
			'accountPreferences.subtitleModes.noneDescription' => 'No activar los subtítulos por sí solo.',
			'accountPreferences.subtitleModes.defaultMode' => 'Seguir las marcas de la pista',
			'accountPreferences.subtitleModes.defaultModeDescription' => 'Usar las marcas de predeterminada y forzada guardadas en cada pista de subtítulos.',
			'accountPreferences.subtitleModes.always' => 'Siempre activado',
			'accountPreferences.subtitleModes.alwaysDescription' => 'Activar una pista de subtítulos en el idioma preferido siempre que exista.',
			'accountPreferences.subtitleModes.onlyForced' => 'Solo subtítulos forzados',
			'accountPreferences.subtitleModes.onlyForcedDescription' => 'Cargar solo las pistas marcadas como forzadas.',
			'accountPreferences.subtitleModes.smart' => 'Mostrar con audio extranjero',
			'accountPreferences.subtitleModes.smartDescription' => 'Activar los subtítulos solo cuando el audio está en otro idioma.',
			'accountPreferences.subtitleAccessibility' => 'Subtítulos SDH',
			'accountPreferences.subtitleAccessibilityOptions.preferNonSdh' => 'Preferir subtítulos no SDH',
			'accountPreferences.subtitleAccessibilityOptions.preferSdh' => 'Preferir subtítulos SDH',
			'accountPreferences.subtitleAccessibilityOptions.onlySdh' => 'Solo subtítulos SDH',
			'accountPreferences.subtitleAccessibilityOptions.onlyNonSdh' => 'Solo subtítulos no SDH',
			'accountPreferences.forcedSubtitles' => 'Subtítulos forzados',
			'accountPreferences.forcedSubtitleOptions.preferNonForced' => 'Preferir subtítulos no forzados',
			'accountPreferences.forcedSubtitleOptions.preferForced' => 'Preferir subtítulos forzados',
			'accountPreferences.forcedSubtitleOptions.onlyForced' => 'Solo subtítulos forzados',
			'accountPreferences.forcedSubtitleOptions.onlyNonForced' => 'Solo subtítulos no forzados',
			'accountPreferences.displayMissingEpisodes' => 'Mostrar episodios faltantes',
			'accountPreferences.displayMissingEpisodesDescription' => 'Enumera los episodios que el servidor conoce pero para los que no tiene ningún archivo.',
			'accountPreferences.hidePlayedInLatest' => 'Ocultar elementos vistos en Recientes',
			'accountPreferences.hidePlayedInLatestDescription' => 'Deja fuera de las filas de Recientes del servidor los elementos que ya has visto.',
			'accountPreferences.displayCollectionsView' => 'Mostrar la vista de colecciones',
			'accountPreferences.displayCollectionsViewDescription' => 'Ofrecer la vista de colecciones del servidor junto a tus bibliotecas.',
			'accountPreferences.rewatchingInNextUp' => 'Mantener las series revistas en A continuación',
			'accountPreferences.rewatchingInNextUpDescription' => 'Cuando termines una serie y la vuelvas a empezar, A continuación seguirá tu revisión en lugar de descartarla.',
			'accountPreferences.watchedIndicator' => 'Indicadores de visto',
			'accountPreferences.watchedIndicatorOptions.none' => 'Nunca',
			'accountPreferences.watchedIndicatorOptions.moviesAndShows' => 'Películas y series de TV',
			'accountPreferences.watchedIndicatorOptions.movies' => 'Solo películas',
			'accountPreferences.watchedIndicatorOptions.shows' => 'Solo series de TV',
			'accountPreferences.mediaReviewsVisibility' => 'Valoraciones y reseñas',
			'accountPreferences.mediaReviewsOptions.usersAndCritics' => 'Usuarios y críticos',
			'accountPreferences.mediaReviewsOptions.usersOnly' => 'Solo usuarios',
			'accountPreferences.mediaReviewsOptions.criticsOnly' => 'Solo críticos',
			'accountPreferences.mediaReviewsOptions.nobody' => 'Ocultos',
			'discover.title' => 'Descubrir',
			'discover.noContentAvailable' => 'No hay contenido disponible',
			'discover.addMediaToLibraries' => 'Añade contenido a tus bibliotecas',
			'discover.continueWatching' => 'Seguir viendo',
			'discover.continueWatchingIn' => ({required Object library}) => 'Seguir viendo en ${library}',
			'discover.nextUp' => 'A continuación',
			'discover.nextUpIn' => ({required Object library}) => 'A continuación en ${library}',
			'discover.recentlyAdded' => 'Añadido recientemente',
			'discover.recentlyAddedIn' => ({required Object library}) => 'Añadido recientemente en ${library}',
			'discover.latestAlbumsIn' => ({required Object library}) => 'Últimos álbumes en ${library}',
			'discover.recentlyPlayedIn' => ({required Object library}) => 'Reproducido recientemente en ${library}',
			'discover.mostPlayedIn' => ({required Object library}) => 'Más reproducido en ${library}',
			'discover.playEpisode' => ({required Object season, required Object episode}) => 'T${season}E${episode}',
			'discover.overview' => 'Resumen',
			'discover.cast' => 'Reparto',
			'discover.extras' => 'Tráilers y extras',
			'discover.studio' => 'Estudio',
			'discover.rating' => 'Valoración',
			'discover.director' => 'Director',
			'discover.directors' => 'Directores',
			'discover.movie' => 'Película',
			'discover.tvShow' => 'Serie de TV',
			'discover.minutesLeft' => ({required Object minutes}) => 'quedan ${minutes} min',
			'discover.moreLikeThis' => 'Más contenido similar',
			'discover.titleCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n, one: '${n} título', other: '${n} títulos', ), 
			'discover.person.born' => 'Nacimiento',
			'discover.person.died' => 'Fallecimiento',
			'discover.person.birthplace' => 'Lugar de nacimiento',
			'discover.person.dateWithAge' => ({required Object date, required Object age}) => '${date} (${age} años)',
			'discover.person.dateWithAgeAtDeath' => ({required Object date, required Object age}) => '${date} (fallecido a los ${age})',
			'errors.searchFailed' => ({required Object error}) => 'Error en la búsqueda: ${error}',
			'errors.searchUnavailable' => 'La búsqueda no pudo alcanzar ningún servidor de medios.',
			'errors.connectionTimeout' => ({required Object context}) => 'Tiempo de conexión agotado al cargar ${context}',
			'errors.connectionFailed' => 'No se puede conectar al servidor multimedia',
			'errors.unableToLoad' => ({required Object context}) => 'No se pudo cargar ${context}. Inténtalo de nuevo.',
			'errors.noClientAvailable' => 'No hay cliente disponible',
			'errors.pleaseEnterToken' => 'Introduce un token',
			'errors.invalidToken' => 'Token no válido',
			'errors.failedToVerifyToken' => ({required Object error}) => 'Error al verificar el token: ${error}',
			'errors.failedToSwitchProfile' => ({required Object displayName}) => 'Error al cambiar al perfil ${displayName}',
			'errors.failedToDeleteProfile' => ({required Object displayName}) => 'Error al eliminar ${displayName}',
			'errors.failedToRate' => 'No se pudo actualizar la valoración',
			'errors.reasonTimedOut' => 'se agotó el tiempo de conexión',
			'errors.reasonUnreachable' => 'no se pudo contactar con el servidor',
			'errors.reasonRefused' => 'el servidor rechazó la solicitud',
			'errors.reasonNotFound' => 'el elemento ya no está en el servidor',
			'errors.reasonServerError' => 'el servidor informó de un error',
			'errors.reasonCancelled' => 'se canceló la solicitud',
			'errors.reasonUnexpected' => 'se produjo un error inesperado',
			'libraries.tvLayoutTitle' => 'Selector de bibliotecas en TV',
			'libraries.tvQuickMenu' => 'Menú rápido',
			'libraries.tvCinemaShelf' => 'Estante de cine',
			'libraries.tvPosterGallery' => 'Galería de pósteres',
			'libraries.tvOpenLibrary' => 'Abrir biblioteca',
			'libraries.tvLibraryPosition' => ({required Object index, required Object total}) => '${index} de ${total}',
			'libraries.title' => 'Bibliotecas',
			'libraries.fallbackTitle' => 'Biblioteca',
			'libraries.scanLibraryFiles' => 'Escanear archivos de la biblioteca',
			'libraries.scanLibrary' => 'Escanear biblioteca',
			'libraries.analyze' => 'Analizar',
			'libraries.analyzeLibrary' => 'Analizar biblioteca',
			'libraries.refreshMetadata' => 'Actualizar metadatos',
			'libraries.emptyTrash' => 'Vaciar papelera',
			'libraries.emptyingTrash' => ({required Object title}) => 'Vaciando papelera de "${title}"...',
			'libraries.trashEmptied' => ({required Object title}) => 'Papelera vaciada para "${title}"',
			'libraries.failedToEmptyTrash' => ({required Object error}) => 'Error al vaciar papelera: ${error}',
			'libraries.analyzing' => ({required Object title}) => 'Analizando "${title}"...',
			'libraries.analysisStarted' => ({required Object title}) => 'Análisis iniciado para "${title}"',
			'libraries.failedToAnalyze' => ({required Object error}) => 'Error al analizar la biblioteca: ${error}',
			'libraries.noLibrariesFound' => 'No se encontraron bibliotecas',
			'libraries.allLibrariesHidden' => 'Todas las bibliotecas están ocultas',
			'libraries.hiddenLibrariesCount' => ({required Object count}) => 'Bibliotecas ocultas (${count})',
			'libraries.thisLibraryIsEmpty' => 'Esta biblioteca está vacía',
			'libraries.noItemsMatchFilters' => 'Ningún elemento coincide con los filtros activos',
			'libraries.resetFilters' => 'Restablecer filtros',
			'libraries.all' => 'Todos',
			'libraries.clearAll' => 'Borrar todo',
			'libraries.scanLibraryConfirm' => ({required Object title}) => '¿Estás seguro de que quieres escanear "${title}"?',
			'libraries.analyzeLibraryConfirm' => ({required Object title}) => '¿Estás seguro de que quieres analizar "${title}"?',
			'libraries.refreshMetadataConfirm' => ({required Object title}) => '¿Estás seguro de que quieres actualizar los metadatos de "${title}"?',
			'libraries.emptyTrashConfirm' => ({required Object title}) => '¿Estás seguro de que quieres vaciar la papelera de "${title}"?',
			'libraries.manageLibraries' => 'Gestionar bibliotecas',
			'libraries.sort' => 'Ordenar',
			'libraries.sortBy' => 'Ordenar por',
			'libraries.filters' => 'Filtros',
			'libraries.confirmActionMessage' => '¿Estás seguro de que quieres realizar esta acción?',
			'libraries.showLibrary' => 'Mostrar biblioteca',
			'libraries.hideLibrary' => 'Ocultar biblioteca',
			'libraries.libraryOptions' => 'Opciones de biblioteca',
			'libraries.content' => 'contenido de la biblioteca',
			'libraries.selectLibrary' => 'Seleccionar biblioteca',
			'libraries.filtersWithCount' => ({required Object count}) => 'Filtros (${count})',
			'libraries.noRecommendations' => 'No hay recomendaciones disponibles',
			'libraries.noCollections' => 'No hay colecciones en esta biblioteca',
			'libraries.noFoldersFound' => 'No se encontraron carpetas',
			'libraries.folders' => 'carpetas',
			'libraries.tabs.recommended' => 'Recomendado',
			'libraries.tabs.browse' => 'Explorar',
			'libraries.tabs.collections' => 'Colecciones',
			'libraries.tabs.playlists' => 'Listas de reproducción',
			'libraries.groupings.title' => 'Agrupación',
			'libraries.groupings.all' => 'Todo',
			'libraries.groupings.movies' => 'Películas',
			'libraries.groupings.shows' => 'Series',
			'libraries.groupings.seasons' => 'Temporadas',
			'libraries.groupings.episodes' => 'Episodios',
			'libraries.groupings.artists' => 'Artistas',
			'libraries.groupings.albums' => 'Álbumes',
			'libraries.groupings.tracks' => 'Canciones',
			'libraries.groupings.folders' => 'Carpetas',
			'libraries.filterCategories.genre' => 'Género',
			'libraries.filterCategories.year' => 'Año',
			'libraries.filterCategories.contentRating' => 'Clasificación por edad',
			'libraries.filterCategories.tag' => 'Etiqueta',
			'libraries.filterCategories.unwatched' => 'No vistos',
			'libraries.filterCategories.unplayed' => 'No reproducidos',
			'libraries.filterCategories.favorites' => 'Favoritos',
			'libraries.filterCategories.filePath' => 'Ruta del archivo',
			'libraries.sortLabels.title' => 'Título',
			'libraries.sortLabels.dateAdded' => 'Fecha de adición',
			'libraries.sortLabels.releaseDate' => 'Fecha de estreno',
			'libraries.sortLabels.rating' => 'Valoración',
			'libraries.sortLabels.communityRating' => 'Valoración de la comunidad',
			'libraries.sortLabels.criticRating' => 'Valoración de la crítica',
			'libraries.sortLabels.userRating' => 'Valoración del usuario',
			'libraries.sortLabels.datePlayed' => 'Fecha de reproducción',
			'libraries.sortLabels.playCount' => 'Reproducciones',
			'libraries.sortLabels.productionYear' => 'Año de producción',
			'libraries.sortLabels.runtime' => 'Duración',
			'libraries.sortLabels.officialRating' => 'Clasificación oficial',
			'libraries.sortLabels.premiereDate' => 'Fecha de estreno',
			'libraries.sortLabels.startDate' => 'Fecha de inicio',
			'libraries.sortLabels.airTime' => 'Hora de emisión',
			'libraries.sortLabels.studio' => 'Estudio',
			'libraries.sortLabels.random' => 'Aleatorio',
			'libraries.sortLabels.dateShared' => 'Fecha en que se compartió',
			'libraries.sortLabels.latestEpisodeAirDate' => 'Fecha de emisión del episodio más reciente',
			'libraries.sortLabels.lastEpisodeDateAdded' => 'Fecha en que se añadió el último episodio',
			'libraries.sortLabels.dateDownloaded' => 'Fecha de descarga',
			'libraries.sortLabels.size' => 'Tamaño',
			'libraries.sortLabels.library' => 'Biblioteca',
			'libraries.advancedFilters.include' => 'Incluir',
			'libraries.advancedFilters.exclude' => 'Excluir',
			'libraries.advancedFilters.any' => 'Cualquiera',
			'libraries.advancedFilters.yes' => 'Sí',
			'libraries.advancedFilters.no' => 'No',
			'libraries.advancedFilters.not' => ({required Object value}) => 'No ${value}',
			'libraries.advancedFilters.valueCount' => ({required Object count}) => '${count} seleccionados',
			'libraries.advancedFilters.valueCountExcluded' => ({required Object count}) => '${count} excluidos',
			'libraries.advancedFilters.searchValues' => 'Buscar valores',
			'libraries.advancedFilters.noValues' => 'Sin valores',
			'libraries.advancedFilters.matchContains' => 'Contiene',
			'libraries.advancedFilters.matchNotContains' => 'No contiene',
			'libraries.advancedFilters.matchIs' => 'Es',
			'libraries.advancedFilters.matchIsNot' => 'No es',
			'libraries.advancedFilters.matchBeginsWith' => 'Comienza por',
			'libraries.advancedFilters.matchEndsWith' => 'Termina en',
			'libraries.advancedFilters.textHint' => 'Escribe para filtrar',
			'libraries.advancedFilters.from' => 'Desde',
			'libraries.advancedFilters.to' => 'Hasta',
			'libraries.advancedFilters.range' => ({required Object from, required Object to}) => '${from} a ${to}',
			'libraries.advancedFilters.atLeast' => ({required Object value}) => '${value} y más',
			'libraries.advancedFilters.atMost' => ({required Object value}) => 'Hasta ${value}',
			'libraries.advancedFilters.dateLastDays' => ({required Object count}) => 'Últimos ${count} días',
			'libraries.advancedFilters.dateLastYear' => 'Último año',
			'libraries.advancedFilters.dateOlderThanDays' => ({required Object count}) => 'Más de ${count} días',
			'libraries.advancedFilters.dateOlderThanYear' => 'De hace más de un año',
			'about.title' => 'Acerca de',
			'about.openSourceLicenses' => 'Licencias de código abierto',
			'about.versionLabel' => ({required Object version}) => 'Versión ${version}',
			'about.appDescription' => 'Un cliente de Plex, Jellyfin y Emby para Flutter',
			'about.customSource' => 'Código fuente',
			'about.basedOnLuroka' => 'Basado en Plezy',
			'about.viewLicensesDescription' => 'Ver las licencias de bibliotecas de terceros',
			'about.appSection' => 'App',
			'about.communitySection' => 'Comunidad',
			'about.creditsSection' => 'Créditos',
			'about.legalSection' => 'Legal',
			'about.versionMeta' => ({required Object version, required Object build, required Object platform}) => 'v${version} (${build}) · ${platform}',
			'about.versionMetaNoBuild' => ({required Object version, required Object platform}) => 'v${version} · ${platform}',
			'about.versionUnavailable' => 'Versión no disponible',
			'about.versionDetails' => 'Detalles de la versión',
			'about.versionDetailsTitle' => ({required Object version, required Object build}) => 'Luroka ${version} (${build})',
			'about.platformLine' => ({required Object platform}) => 'Plataforma: ${platform}',
			'about.deviceLine' => ({required Object model}) => 'Dispositivo: ${model}',
			'about.packageLine' => ({required Object package}) => 'Paquete: ${package}',
			'about.localeLine' => ({required Object locale}) => 'Idioma: ${locale}',
			'about.copyDetails' => 'Copiar detalles',
			'about.detailsCopied' => 'Detalles de la app copiados',
			'about.detailsCopyFailed' => 'No se pudieron copiar los detalles de la app',
			'about.checkForUpdatesDescription' => 'Buscar en GitHub una versión más nueva',
			'about.checkingForUpdates' => 'Buscando actualizaciones…',
			'about.whatsNew' => 'Novedades',
			'about.releaseNotesUnavailable' => 'No hay notas de la versión disponibles.',
			'about.sourceCodeDescription' => 'Luroka en GitHub',
			'about.reportIssue' => 'Informar de un problema',
			'about.reportIssueDescription' => 'Cuéntanos qué salió mal',
			'about.documentation' => 'Documentación',
			'about.documentationDescription' => 'Configuración, funciones y notas de compilación',
			'about.upstreamProjectDescription' => 'Proyecto de código abierto de edde746 y colaboradores',
			'about.upstreamWebsite' => 'Sitio web de Luroka',
			'about.attribution' => 'Datos y atribuciones',
			'about.attributionDescription' => 'Metadatos, valoraciones y marcas registradas',
			'about.attributionBody' => 'Este producto usa la API de TMDB pero no está respaldado ni certificado por TMDB. Las listas de popularidad, los metadatos y las valoraciones de IMDb son proporcionados por Cinemeta. Las valoraciones conservan sus etiquetas de origen.',
			'about.trademarkNotices' => 'Plex, Jellyfin, Emby, Trakt, Simkl, MyAnimeList, AniList, TMDB y las marcas relacionadas son marcas registradas de sus respectivos propietarios. Luroka no está afiliado ni respaldado por ellos.',
			'about.privacyPolicy' => 'Política de privacidad',
			'about.privacyPolicyDescription' => 'Cómo se tratan tus datos',
			'about.gplLicense' => 'Licencia GNU GPL-3.0',
			'about.gplLicenseDescription' => 'Luroka es software libre',
			'about.linkOpenFailed' => 'No se pudo abrir este enlace',
			'about.opensInBrowser' => 'Se abre en tu navegador',
			'about.footer' => 'Luroka es software libre bajo GPL-3.0, construido sobre el proyecto de código abierto Luroka.',
			'about.copyright' => ({required Object year}) => '© ${year} Colaboradores de Luroka',
			'serverSelection.noServersFoundForAccount' => ({required Object username, required Object email}) => 'No se encontraron servidores para ${username} (${email})',
			'serverSelection.failedToLoadServers' => ({required Object error}) => 'Error al cargar servidores: ${error}',
			'serverSelection.noValidServers' => 'No se encontraron servidores utilizables en esta cuenta',
			'hubDetail.title' => 'Título',
			'hubDetail.releaseYear' => 'Año de lanzamiento',
			'hubDetail.dateAdded' => 'Añadido el',
			'hubDetail.rating' => 'Valoración',
			'hubDetail.noItemsFound' => 'No se encontraron elementos',
			'logs.previousSession' => 'Sesión anterior',
			'logs.currentSession' => 'Sesión actual',
			'logs.clearLogs' => 'Borrar registros',
			'logs.copyLogs' => 'Copiar registros',
			'logs.uploadLogs' => 'Subir registros',
			'startup.failedTitle' => 'Luroka no pudo iniciarse',
			'startup.failedBody' => 'Algo salió mal durante el inicio. Los detalles de abajo indican qué ha fallado.',
			'startup.failedBodyRepairable' => 'El archivo de ajustes guardados de Luroka está dañado y debe reconstruirse antes de que Luroka pueda iniciarse. Reintentar no servirá: elige Reparar almacenamiento.',
			'startup.phaseLabel' => 'Paso',
			'startup.showDetails' => 'Mostrar detalles',
			'startup.hideDetails' => 'Ocultar detalles',
			'startup.copyDetails' => 'Copiar detalles',
			'startup.detailsCopied' => 'Detalles copiados al portapapeles',
			'startup.uploadDetails' => 'Subir detalles',
			'startup.repairStorage' => 'Reparar almacenamiento',
			'startup.repairTitle' => '¿Reparar los datos guardados?',
			'startup.repairBodyCommon' => 'El archivo de ajustes de Luroka está dañado y no puede leerse. La reparación restablece todos los ajustes a sus valores predeterminados.',
			'startup.repairBodyOneCredential' => 'Un inicio de sesión guardado está dañado y no puede leerse. La reparación elimina solo ese; el resto de tus ajustes se mantienen intactos.',
			'startup.repairBodySignInsKept' => 'Tus servidores y perfiles deberían permanecer con la sesión iniciada.',
			'startup.repairBodySignInsLost' => 'La clave que protege tus inicios de sesión guardados no se puede recuperar de este archivo, por lo que tendrás que iniciar sesión de nuevo en cada servidor y perfil. Nada en tu servidor de medios se ve afectado.',
			'startup.repairBodySessionsUncertain' => 'Los rastreadores (MAL, AniList, Simkl, Trakt) y Seerr se guardan por separado y pueden sobrevivir o no. Luroka te dirá exactamente qué ha conservado.',
			'startup.repairConfirm' => 'Reparar',
			'startup.repairSucceeded' => 'Almacenamiento reparado',
			'startup.repairNeedsRestart' => 'Almacenamiento reparado: es necesario reiniciar',
			'startup.restartRequiredBody' => 'Tus datos se repararon, pero Luroka debe iniciarse de nuevo antes de poder usarlos. Cierra Luroka y ábrelo otra vez.',
			'startup.quitLuroka' => 'Salir de Luroka',
			'startup.repairFailed' => 'Error en la reparación',
			'startup.repairKeptSignIns' => 'Tus servidores y perfiles siguen con la sesión iniciada.',
			'startup.repairLostSignIns' => 'La clave que protege tus inicios de sesión guardados no se pudo recuperar. Tendrás que iniciar sesión de nuevo en cada servidor y perfil.',
			'startup.repairLostSessions' => 'Se perdió al menos una conexión de rastreador o de Seerr y hay que volver a conectarla.',
			'startup.backupTitle' => 'Se ha guardado una copia del archivo dañado',
			'startup.backupWarning' => 'Contiene tus credenciales de inicio de sesión. No la subas ni la compartas.',
			'startup.deleteBackup' => 'Eliminar copia',
			'startup.backupDeleted' => 'Copia eliminada.',
			'startup.previousFailureTitle' => 'Luroka no se inició la última vez',
			'licenses.relatedPackages' => 'Paquetes relacionados',
			'licenses.license' => 'Licencia',
			'licenses.licenseNumber' => ({required Object number}) => 'Licencia ${number}',
			'licenses.licensesCount' => ({required Object count}) => '${count} licencias',
			'licenses.searchHint' => 'Buscar paquetes',
			'licenses.noResults' => ({required Object query}) => 'Ningún paquete coincide con "${query}"',
			'licenses.clearSearch' => 'Borrar búsqueda',
			'navigation.libraries' => 'Bibliotecas',
			'navigation.downloads' => 'Descargas',
			'navigation.liveTv' => 'TV en vivo',
			'navigation.explore' => 'Explorar',
			'explore.title' => 'Explorar',
			'explore.selectSource' => 'Seleccionar fuente',
			'explore.rows.watchlist' => 'Lista de seguimiento',
			'explore.rows.recommendedMovies' => 'Películas recomendadas',
			'explore.rows.recommendedShows' => 'Series recomendadas',
			'explore.rows.trendingMovies' => 'Películas en tendencia',
			'explore.rows.trendingShows' => 'Series en tendencia',
			'explore.rows.popularMovies' => 'Películas populares',
			'explore.rows.popularShows' => 'Series populares',
			'explore.rows.trendingAnime' => 'Anime en tendencia',
			'explore.rows.suggestedAnime' => 'Anime sugerido',
			'explore.rows.airingAnime' => 'Mejor anime en emisión',
			'explore.rows.popularAnime' => 'Anime más popular',
			'explore.rows.trending' => 'Tendencias',
			'explore.rows.comingSoon' => 'Próximamente',
			'explore.rows.upcomingMovies' => 'Próximas películas',
			'explore.rows.upcomingShows' => 'Próximas series',
			'explore.status.airing' => 'En emisión',
			'explore.status.ended' => 'Finalizada',
			'explore.status.canceled' => 'Cancelada',
			'explore.status.upcoming' => 'Próximamente',
			'explore.episodeCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n, one: '${n} episodio', other: '${n} episodios', ), 
			'explore.cast' => 'Reparto',
			'explore.characters' => 'Personajes',
			'explore.addToWatchlist' => 'Añadir a la lista de seguimiento',
			'explore.removeFromWatchlist' => 'Quitar de la lista de seguimiento',
			'explore.addedToWatchlist' => 'Añadido a la lista de seguimiento',
			'explore.removedFromWatchlist' => 'Eliminado de la lista de seguimiento',
			'explore.watchlistUpdateFailed' => 'No se pudo actualizar la lista de seguimiento',
			'explore.watchlistNoMatch' => 'No se pudo asociar este elemento con una lista de seguimiento',
			'explore.notInLibrary' => 'No está en tu biblioteca',
			'explore.inTheseLibraries' => 'En estas bibliotecas',
			'explore.checkingLibrary' => 'Comprobando tu biblioteca...',
			'explore.libraryCheckFailed' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n, one: 'No se pudo comprobar ${n} servidor', other: 'No se pudo comprobar ${n} servidores', ), 
			'explore.emptyTitle' => 'Aquí no hay nada todavía',
			'explore.emptyMessage' => ({required Object source}) => 'Las filas de ${source} aparecerán aquí cuando tengan contenido.',
			'explore.searchHint' => ({required Object source}) => 'Buscar en ${source}',
			'explore.searchEmpty' => ({required Object query}) => 'Sin resultados para "${query}"',
			'explore.searchPrompt' => ({required Object source}) => 'Busca películas y series en ${source}.',
			'explore.searchFailed' => 'La búsqueda falló. Comprueba tu conexión e inténtalo de nuevo.',
			'explore.badge.rankPopular' => ({required Object n}) => '#${n} más popular',
			'explore.badge.rankAiring' => ({required Object n}) => '#${n} en emisión',
			'explore.badge.rankRated' => ({required Object n}) => '#${n} puntuado',
			'explore.badge.rankTrending' => ({required Object n}) => '#${n} en tendencia',
			'explore.badge.rankSeasonal' => ({required Object n, required Object season}) => '#${n} en ${season}',
			'explore.badge.watchingNow' => ({required Object n}) => '${n} viendo',
			'explore.badge.available' => 'Disponible',
			'explore.badge.partiallyAvailable' => 'Parcialmente disponible',
			'explore.badge.availableIn4k' => 'Disponible en 4K',
			'explore.badge.requested' => 'Solicitado',
			'explore.badge.pendingApproval' => 'Pendiente de aprobación',
			'explore.badge.processing' => 'Procesando',
			'explore.badge.declined' => 'Rechazado',
			'explore.badge.requestFailed' => 'La solicitud falló',
			'explore.badge.requested4k' => 'Solicitado en 4K',
			'explore.badge.seasonsAvailable' => ({required Object available, required Object total}) => '${available}/${total} temporadas',
			'explore.badge.nextEpisodeIn' => ({required Object episode, required Object duration}) => 'Ep. ${episode} en ${duration}',
			'explore.badge.nextAiringIn' => ({required Object duration}) => 'Siguiente en ${duration}',
			'explore.badge.episodesShort' => ({required Object n}) => '${n} eps',
			'explore.badge.minutesPerEpisode' => ({required Object n}) => '${n} min/ep',
			'explore.badge.adult' => '18+',
			'explore.stats.listed' => ({required Object n}) => '${n} registrados',
			'explore.stats.viewersDay' => ({required Object n}) => '${n} vistos hoy',
			'explore.stats.viewersWeek' => ({required Object n}) => '${n} vistos esta semana',
			'explore.stats.viewersMonth' => ({required Object n}) => '${n} vistos este mes',
			'explore.stats.viewersYear' => ({required Object n}) => '${n} vistos este año',
			'explore.stats.viewersAllTime' => ({required Object n}) => '${n} espectadores',
			'explore.stats.planning' => ({required Object n}) => '${n} tienen previsto verlo',
			'explore.stats.favorited' => ({required Object n}) => '${n} favoritos',
			'explore.stats.dropRate' => ({required Object percent}) => '${percent} lo abandonaron',
			'explore.stats.comments' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n, one: '${n} comentario', other: '${n} comentarios', ), 
			'explore.stats.votes' => ({required Object n}) => '${n} votos',
			'explore.stats.watching' => ({required Object n}) => '${n} lo están viendo',
			'explore.stats.completed' => ({required Object n}) => '${n} lo completaron',
			'explore.stats.onHold' => ({required Object n}) => '${n} en pausa',
			'explore.stats.dropped' => ({required Object n}) => '${n} lo abandonaron',
			_ => null,
		} ?? switch (path) {
			'explore.season.winter' => 'Invierno',
			'explore.season.spring' => 'Primavera',
			'explore.season.summer' => 'Verano',
			'explore.season.fall' => 'Otoño',
			'explore.season.withYear' => ({required Object season, required Object year}) => '${season} ${year}',
			'explore.format.tv' => 'TV',
			'explore.format.tvShort' => 'Corto de TV',
			'explore.format.movie' => 'Película',
			'explore.format.special' => 'Especial',
			'explore.format.ova' => 'OVA',
			'explore.format.ona' => 'ONA',
			'explore.format.music' => 'Música',
			'explore.format.other' => 'Otro',
			'explore.sourceMaterial.original' => 'Original',
			'explore.sourceMaterial.manga' => 'Manga',
			'explore.sourceMaterial.lightNovel' => 'Novela ligera',
			'explore.sourceMaterial.novel' => 'Novela',
			'explore.sourceMaterial.visualNovel' => 'Novela visual',
			'explore.sourceMaterial.game' => 'Juego',
			'explore.sourceMaterial.webComic' => 'Cómic web',
			'explore.sourceMaterial.musicRelease' => 'Música',
			'explore.sourceMaterial.otherMedia' => 'Otro',
			'explore.creditRole.actor' => 'Actor',
			'explore.creditRole.director' => 'Director',
			'explore.creditRole.writer' => 'Guionista',
			'explore.creditRole.producer' => 'Productor',
			'explore.creditRole.creator' => 'Creador',
			'explore.creditRole.composer' => 'Compositor',
			'explore.relation.prequel' => 'Precuela',
			'explore.relation.sequel' => 'Secuela',
			'explore.relation.sideStory' => 'Historia paralela',
			'explore.relation.spinOff' => 'Spin-off',
			'explore.relation.alternativeVersion' => 'Versión alternativa',
			'explore.relation.summary' => 'Resumen',
			'explore.relation.parentStory' => 'Historia principal',
			'explore.relation.adaptation' => 'Adaptación',
			'explore.relation.other' => 'Relacionado',
			'explore.broadcast' => ({required Object day, required Object time}) => 'Se emite los ${day} a las ${time}',
			'explore.broadcastWithZone' => ({required Object day, required Object time, required Object timezone}) => 'Se emite los ${day} a las ${time} ${timezone}',
			'explore.detail.originalTitle' => 'Título original',
			'explore.detail.alsoKnownAs' => 'También conocido como',
			'explore.detail.studios' => 'Estudios',
			'explore.detail.country' => 'País',
			'explore.detail.language' => 'Idioma',
			'explore.detail.released' => 'Estrenada',
			'explore.detail.physicalRelease' => 'En disco',
			'explore.detail.ended' => 'Finalizada',
			'explore.detail.addedOn' => ({required Object date}) => 'Añadida el ${date}',
			'explore.detail.yourRating' => 'Tu valoración',
			'explore.detail.budget' => 'Presupuesto',
			'explore.detail.revenue' => 'Taquilla',
			'explore.detail.contentAdvisory' => 'Orientación por edades',
			'explore.detail.tags' => 'Etiquetas',
			'explore.detail.revealSpoilerTags' => 'Mostrar etiquetas de spoilers',
			'explore.detail.links' => 'Enlaces',
			'explore.detail.watchOn' => 'Ver en',
			'explore.detail.watchTrailer' => 'Ver tráiler',
			'explore.detail.openOn' => ({required Object site}) => 'Abrir en ${site}',
			'explore.detail.crew' => 'Equipo',
			'explore.detail.ratings' => 'Valoraciones',
			'explore.detail.schedule' => 'Programación',
			'explore.detail.recommendedByUsers' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n, one: 'Recomendada por ${n} usuario', other: 'Recomendada por ${n} usuarios', ), 
			'explore.detail.recommendedBy' => ({required Object who}) => 'Recomendada por ${who}',
			'explore.detail.favoritedBy' => ({required Object who}) => 'Marcada como favorita por ${who}',
			'explore.detail.unairedEpisodes' => ({required Object n}) => '${n} sin estrenar',
			'explore.detail.recommendedByPercent' => ({required Object percent}) => 'Recomendada por el ${percent} de los espectadores',
			'explore.detail.relatedTitles' => 'Títulos relacionados',
			'explore.detail.background' => 'Antecedentes',
			'explore.totalResults' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n, one: '${n} resultado', other: '${n} resultados', ), 
			'liveTv.title' => 'TV en vivo',
			'liveTv.guide' => 'Guía',
			'liveTv.noChannels' => 'No hay canales disponibles',
			'liveTv.noDvr' => 'No hay DVR configurado en ningún servidor',
			'liveTv.serverUnavailable' => 'El servidor de TV en vivo no está disponible.',
			'liveTv.serverNotConnected' => 'El servidor de TV en vivo no está conectado.',
			'liveTv.noPrograms' => 'No hay datos de programación disponibles',
			'liveTv.liveStreamFailed' => 'Falló la transmisión en vivo',
			'liveTv.unknownProgram' => 'Programa desconocido',
			'liveTv.unknownHub' => 'Desconocido',
			'liveTv.unknownError' => 'Error desconocido',
			'liveTv.channelNumber' => ({required Object number}) => 'Canal ${number}',
			'liveTv.unknownChannel' => 'Canal desconocido',
			'liveTv.live' => 'EN VIVO',
			'liveTv.reloadGuide' => 'Recargar guía',
			'liveTv.searchGuide' => 'Buscar en la guía',
			'liveTv.searchHint' => 'Buscar canales y programas',
			'liveTv.searchNoResults' => ({required Object query}) => 'Sin coincidencias para "${query}"',
			'liveTv.channelsSection' => 'Canales',
			'liveTv.programsSection' => 'Programas',
			'liveTv.now' => 'Ahora',
			'liveTv.today' => 'Hoy',
			'liveTv.tomorrow' => 'Mañana',
			'liveTv.midnight' => 'Medianoche',
			'liveTv.overnight' => 'Madrugada',
			'liveTv.morning' => 'Mañana',
			'liveTv.daytime' => 'Día',
			'liveTv.evening' => 'Noche',
			'liveTv.lateNight' => 'Trasnoche',
			'liveTv.whatsOn' => 'En emisión',
			'liveTv.watchChannel' => 'Ver canal',
			'liveTv.favorites' => 'Favoritos',
			'liveTv.reorderFavorites' => 'Reordenar favoritos',
			'liveTv.noFavoriteChannels' => 'No hay canales favoritos',
			'liveTv.noFavoriteChannelsHint' => 'Muestra todos los canales y mantén pulsado uno para añadirlo a tus favoritos.',
			'liveTv.showAllChannels' => 'Mostrar todos los canales',
			'liveTv.favoritesLoadFailed' => 'No se pudieron cargar los favoritos. Comprueba tu conexión e inténtalo de nuevo.',
			'liveTv.favoritesUpdateFailed' => 'No se pudieron actualizar los favoritos. Comprueba tu conexión e inténtalo de nuevo.',
			'liveTv.joinSession' => 'Unirse a sesión en curso',
			'liveTv.watchFromStart' => ({required Object minutes}) => 'Ver desde el inicio (hace ${minutes} min)',
			'liveTv.watchLive' => 'Ver en vivo',
			'liveTv.goToLive' => 'Ir a la emisión en vivo',
			'liveTv.record' => 'Grabar',
			'liveTv.recordEpisode' => 'Grabar episodio',
			'liveTv.recordSeries' => 'Grabar serie',
			'liveTv.recordOptions' => 'Opciones de grabación',
			'liveTv.saveTo' => 'Guardar en',
			'liveTv.recordings' => 'Grabaciones',
			'liveTv.scheduledRecordings' => 'Programadas',
			'liveTv.recordingRules' => 'Reglas de grabación',
			'liveTv.noScheduledRecordings' => 'No hay grabaciones programadas',
			'liveTv.manageRecording' => 'Gestionar grabación',
			'liveTv.cancelRecording' => 'Cancelar grabación',
			'liveTv.cancelRecordingTitle' => '¿Cancelar esta grabación?',
			'liveTv.cancelRecordingMessage' => ({required Object title}) => '${title} ya no se grabará.',
			'liveTv.deleteRule' => 'Eliminar regla',
			'liveTv.deleteRuleTitle' => '¿Eliminar regla de grabación?',
			'liveTv.deleteRuleMessage' => ({required Object title}) => 'Los próximos episodios de ${title} no se grabarán.',
			'liveTv.recordingScheduled' => 'Grabación programada',
			'liveTv.alreadyScheduled' => 'Este programa ya está programado',
			'liveTv.dvrAdminRequired' => 'La configuración DVR requiere una cuenta de administrador',
			'liveTv.recordingFailed' => 'No se pudo programar la grabación',
			'liveTv.recordingTargetMissing' => 'No se pudo determinar la biblioteca de grabación',
			'liveTv.recordNotAvailable' => 'Grabación no disponible para este programa',
			'liveTv.recordingCancelled' => 'Grabación cancelada',
			'liveTv.recordingRuleDeleted' => 'Regla de grabación eliminada',
			'liveTv.processRecordingRules' => 'Reevaluar reglas',
			'liveTv.recordingInProgress' => 'Grabando ahora',
			'liveTv.recordingsCount' => ({required Object count}) => '${count} programadas',
			'liveTv.editRule' => 'Editar regla',
			'liveTv.editRuleAction' => 'Editar',
			'liveTv.recordingRuleUpdated' => 'Regla de grabación actualizada',
			'liveTv.guideReloadRequested' => 'Solicitada actualización de la guía',
			'liveTv.guideReloadFailed' => 'No se pudo actualizar la guía',
			'liveTv.rulesProcessRequested' => 'Solicitada reevaluación de reglas',
			'liveTv.rulesProcessFailed' => 'No se pudieron reevaluar las reglas de grabación',
			'liveTv.recordShow' => 'Grabar programa',
			'liveTv.recordSettings.startEarly' => 'Empezar antes (segundos)',
			'liveTv.recordSettings.endLate' => 'Terminar después (segundos)',
			'liveTv.recordSettings.newOnly' => 'Solo episodios nuevos',
			'liveTv.recordSettings.anyChannel' => 'Grabar en cualquier canal',
			'liveTv.recordSettings.anyTime' => 'Grabar a cualquier hora',
			'liveTv.recordSettings.skipInLibrary' => 'Omitir episodios que ya están en la biblioteca',
			'liveTv.recordSettings.keepUpTo' => 'Episodios que conservar',
			'liveTv.recordSettings.keepUpToHint' => '0 conserva todos los episodios',
			'liveTv.startingInMinutes' => ({required Object minutes}) => 'Empieza en ${minutes} min',
			'liveTv.dayAtTime' => ({required Object day, required Object time}) => '${day} a las ${time}',
			'liveTv.invalidPlaybackData' => ({required Object product}) => '${product} devolvió datos de reproducción de TV en vivo no válidos',
			'liveTv.failedToStartChannel' => 'No se pudo iniciar el canal en vivo',
			'liveTv.failedToBuildStreamUrl' => 'No se pudo generar la URL de transmisión',
			'liveTv.playbackStartFailed' => ({required Object reason}) => 'No se pudo iniciar el canal: ${reason}',
			'liveTv.channelSwitchFailed' => ({required Object reason}) => 'No se pudo cambiar de canal: ${reason}',
			'collections.title' => 'Colecciones',
			'collections.collection' => 'Colección',
			'collections.empty' => 'La colección está vacía',
			'collections.deleteCollection' => 'Eliminar colección',
			'collections.deleteConfirm' => ({required Object title}) => '¿Eliminar "${title}"? No se puede deshacer.',
			'collections.deleted' => 'Colección eliminada',
			'collections.deleteFailed' => 'Error al eliminar la colección',
			'collections.deleteFailedWithError' => ({required Object error}) => 'Error al eliminar la colección: ${error}',
			'collections.selectCollection' => 'Seleccionar colección',
			'collections.collectionName' => 'Nombre de la colección',
			'collections.enterCollectionName' => 'Introduce el nombre de la colección',
			'collections.addedToCollection' => 'Añadido a la colección',
			'collections.errorAddingToCollection' => 'Error al añadir a la colección',
			'collections.created' => 'Colección creada',
			'collections.removeFromCollection' => 'Eliminar de la colección',
			'collections.removeFromCollectionConfirm' => ({required Object title}) => '¿Eliminar "${title}" de esta colección?',
			'collections.removedFromCollection' => 'Eliminado de la colección',
			'collections.removeFromCollectionFailed' => 'Error al eliminar de la colección',
			'collections.removeFromCollectionError' => ({required Object error}) => 'Error al eliminar de la colección: ${error}',
			'collections.searchCollections' => 'Buscar colecciones...',
			'playlists.title' => 'Listas de reproducción',
			'playlists.playlist' => 'Lista de reproducción',
			'playlists.noPlaylists' => 'No se encontraron listas de reproducción',
			'playlists.create' => 'Crear lista de reproducción',
			'playlists.playlistName' => 'Nombre de la lista de reproducción',
			'playlists.enterPlaylistName' => 'Introduce el nombre de la lista de reproducción',
			'playlists.delete' => 'Eliminar lista de reproducción',
			'playlists.removeItem' => 'Eliminar de la lista de reproducción',
			'playlists.smartPlaylist' => 'Lista de reproducción inteligente',
			'playlists.itemCount' => ({required Object count}) => '${count} elementos',
			'playlists.oneItem' => '1 elemento',
			'playlists.emptyPlaylist' => 'Esta lista de reproducción está vacía',
			'playlists.deleteConfirm' => '¿Eliminar lista de reproducción?',
			'playlists.deleteMessage' => ({required Object name}) => '¿Estás seguro de que quieres eliminar "${name}"?',
			'playlists.created' => 'Lista de reproducción creada',
			'playlists.deleted' => 'Lista de reproducción eliminada',
			'playlists.itemAdded' => 'Añadido a la lista de reproducción',
			'playlists.itemRemoved' => 'Eliminado de la lista de reproducción',
			'playlists.selectPlaylist' => 'Seleccionar lista de reproducción',
			'playlists.searchPlaylists' => 'Buscar listas de reproducción...',
			'playlists.errorCreating' => 'Error al crear la lista de reproducción',
			'playlists.errorDeleting' => 'Error al eliminar la lista de reproducción',
			'playlists.errorLoading' => 'Error al cargar las listas de reproducción',
			'playlists.errorAdding' => 'Error al añadir a la lista de reproducción',
			'playlists.errorReordering' => 'Error al reordenar el elemento de la lista de reproducción',
			'playlists.errorRemoving' => 'Error al eliminar de la lista de reproducción',
			'music.classicView' => 'Clásico',
			'music.vinylView' => 'Vinilo',
			'music.goToAlbum' => 'Ir al álbum',
			'music.goToArtist' => 'Ir al artista',
			'music.instantMix' => 'Mezcla instantánea',
			'music.playNext' => 'Reproducir a continuación',
			'music.addToQueue' => 'Añadir a la cola',
			'music.discNumber' => ({required Object n}) => 'Disco ${n}',
			'music.trackCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n, one: '${n} canción', other: '${n} canciones', ), 
			'music.nowPlaying' => 'Reproduciendo ahora',
			'music.playingFrom' => ({required Object title}) => 'Reproduciendo desde ${title}',
			'music.queue' => 'Cola',
			'music.clearQueue' => 'Vaciar la cola',
			'music.lyrics' => 'Letra',
			'music.noLyrics' => 'No hay letra disponible',
			'music.sleepTimer' => 'Temporizador de apagado',
			'music.sleepTimerEndOfTrack' => 'Fin de la canción',
			'music.sleepTimerMinutes' => ({required Object n}) => '${n} minutos',
			'music.stopPlayback' => 'Detener reproducción',
			'music.previousTrack' => 'Canción anterior',
			'music.nextTrack' => 'Canción siguiente',
			'music.repeat' => 'Repetir',
			'music.repeatAll' => 'Repetir todo',
			'music.repeatOne' => 'Repetir una',
			'music.instantMixNoServer' => 'No hay ningún servidor disponible para una mezcla instantánea',
			'music.instantMixFailed' => 'Error al cargar la mezcla instantánea',
			'music.instantMixEmpty' => 'La mezcla instantánea no devolvió ninguna canción',
			'music.noAudioUrl' => ({required Object track}) => 'No hay ninguna URL de audio disponible para ${track}',
			'music.discography.singlesAndEps' => 'Sencillos y EP',
			'music.discography.live' => 'En directo',
			'music.discography.compilations' => 'Recopilaciones',
			'watchTogether.title' => 'Ver juntos',
			'watchTogether.description' => 'Mira contenido sincronizado con amigos y familiares',
			'watchTogether.createRoom' => 'Crear sala',
			'watchTogether.creatingRoom' => 'Creando sala…',
			'watchTogether.joinRoom' => 'Unirse a la sala',
			'watchTogether.joiningRoom' => 'Uniéndose a la sala…',
			'watchTogether.connecting' => 'Conectando…',
			'watchTogether.relayPublic' => 'Las salas usan los relés públicos de Open Watch Party.',
			'watchTogether.relayCustom' => ({required Object url}) => 'Las salas usan tu relé en ${url}.',
			'watchTogether.recentRooms' => 'Salas recientes',
			'watchTogether.roomActions' => 'Acciones de la sala',
			'watchTogether.renameRoom' => 'Renombrar sala',
			'watchTogether.removeRoom' => 'Eliminar',
			'watchTogether.enterRoomCode' => 'Introduce el código de 6 caracteres del anfitrión.',
			'watchTogether.roomCode' => 'Código de la sala',
			'watchTogether.paste' => 'Pegar',
			'watchTogether.noCodeInClipboard' => 'El portapapeles no contiene un código de sala',
			'watchTogether.copyCode' => 'Copiar código',
			'watchTogether.codeCopied' => 'Código de sala copiado',
			'watchTogether.shareInvite' => 'Compartir invitación',
			'watchTogether.qrShare' => 'Compartir código QR',
			'watchTogether.qrHint' => 'Escanea con la app de Luroka para unirte a esta sala.',
			'watchTogether.phasePlaying' => 'Reproduciendo',
			'watchTogether.phasePaused' => 'En pausa',
			'watchTogether.phaseWaiting' => 'Esperando a todos',
			'watchTogether.inviteCopied' => 'Invitación copiada. Pégala en un mensaje.',
			'watchTogether.inviteMessage' => ({required Object code}) => 'Únete a mi sala de Watch Together en Luroka: luroka://watch?code=${code} — o abre Watch Together e introduce ${code}.',
			'watchTogether.openSessionControls' => 'Abrir los controles de la sesión de Ver juntos',
			'watchTogether.reconnecting' => 'Reconectando…',
			'watchTogether.reconnectingDescription' => 'Se perdió la conexión. Vuelves a entrar en la sala automáticamente.',
			'watchTogether.connected' => 'Conectado',
			'watchTogether.disconnected' => 'Desconectado',
			'watchTogether.youAreHost' => 'Eres el anfitrión',
			'watchTogether.hostedBy' => ({required Object name}) => 'Presentado por ${name}',
			'watchTogether.hostControlsPlayback' => 'El anfitrión controla la reproducción',
			'watchTogether.anyoneCanControl' => 'Cualquiera puede controlar la reproducción',
			'watchTogether.roomLocked' => 'Sala bloqueada',
			'watchTogether.nowPlaying' => 'Reproduciendo ahora',
			'watchTogether.nothingPlaying' => 'Nada en reproducción',
			'watchTogether.nothingPlayingHost' => 'Reproduce algo de cualquier biblioteca para compartirlo con la sala.',
			'watchTogether.nothingPlayingGuest' => 'Cuando el anfitrión reproduzca algo, se abrirá aquí.',
			'watchTogether.notShareable' => 'Este vídeo no tiene coincidencia en el catálogo, así que solo pueden verlo quienes tengan acceso al mismo servidor.',
			'watchTogether.searching' => 'Buscando este vídeo en tus bibliotecas…',
			'watchTogether.yourCopy' => 'Tu copia',
			'watchTogether.sharingYourCopy' => 'Estás compartiendo tu copia',
			'watchTogether.playingOtherLength' => ({required Object difference}) => 'Reproduciendo tu copia, ${difference}',
			'watchTogether.mismatchTitle' => 'Tu copia tiene otra duración',
			'watchTogether.mismatchDescription' => ({required Object difference}) => 'Tu copia más cercana es ${difference} que el vídeo de la sala. Puede ser otro montaje o versión.',
			'watchTogether.playAnyway' => 'Reproducir igual',
			'watchTogether.chooseAnotherCopy' => 'Elegir otra copia',
			'watchTogether.dontPlay' => 'No reproducir',
			'watchTogether.unavailableTitle' => 'No tienes este vídeo',
			'watchTogether.unavailableDescription' => 'Luroka no lo encontró en tus bibliotecas. Elige una copia o busca de nuevo.',
			'watchTogether.chooseCopy' => 'Elegir una copia',
			'watchTogether.searchAgain' => 'Buscar de nuevo',
			'watchTogether.noCandidates' => 'No se encontraron copias en tus bibliotecas.',
			'watchTogether.choiceFailed' => 'No se pudo reproducir esta copia para la sala',
			'watchTogether.lengthLonger' => ({required Object duration}) => '${duration} más largo',
			'watchTogether.lengthShorter' => ({required Object duration}) => '${duration} más corto',
			'watchTogether.lengthSame' => 'Misma duración',
			'watchTogether.lengthUnknown' => 'Duración desconocida',
			'watchTogether.joinCurrentPlayback' => 'Unirse a la reproducción actual',
			'watchTogether.joinCurrentPlaybackDescription' => 'Vuelve a lo que el anfitrión está viendo ahora mismo',
			'watchTogether.stopMedia' => 'Detener el vídeo para todos',
			'watchTogether.syncOffset' => 'Desfase de sincronización',
			'watchTogether.syncOffsetDescription' => 'Desplaza tu vídeo si va por delante o por detrás de la sala.',
			'watchTogether.offsetHint' => ({required Object difference}) => 'Tu copia es ${difference} que el vídeo de la sala.',
			'watchTogether.applyDifference' => ({required Object offset}) => 'Usar ${offset}',
			'watchTogether.offsetMinusSecond' => '-1 s',
			'watchTogether.offsetMinusTenth' => '-100 ms',
			'watchTogether.offsetPlusTenth' => '+100 ms',
			'watchTogether.offsetPlusSecond' => '+1 s',
			'watchTogether.participants' => 'Participantes',
			'watchTogether.participantCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n, one: '${n} participante', other: '${n} participantes', ), 
			'watchTogether.hostBadge' => 'ANFITRIÓN',
			'watchTogether.nameYou' => ({required Object name}) => '${name} (Tú)',
			'watchTogether.playerIdle' => 'Inactivo',
			'watchTogether.playerLoading' => 'Cargando',
			'watchTogether.playerReady' => 'Listo',
			'watchTogether.playerBuffering' => 'Almacenando',
			'watchTogether.matchSearching' => 'Buscando',
			'watchTogether.matchMatched' => 'Tiene el vídeo',
			'watchTogether.matchMismatched' => 'Duración distinta',
			'watchTogether.matchUnavailable' => 'No tiene el vídeo',
			'watchTogether.participantOffset' => ({required Object offset}) => 'Desfase ${offset}',
			'watchTogether.makeHost' => 'Hacer anfitrión',
			'watchTogether.makeHostQuestion' => '¿Transferir el rol de anfitrión?',
			'watchTogether.makeHostConfirm' => ({required Object name}) => '${name} controlará la reproducción y dirigirá la sesión para todos.',
			'watchTogether.transfer' => 'Transferir',
			'watchTogether.removeParticipant' => 'Quitar de la sala',
			'watchTogether.removeParticipantQuestion' => ({required Object name}) => '¿Quitar a ${name}?',
			'watchTogether.removeParticipantConfirm' => ({required Object name}) => '${name} sale de la sala. Puede volver a unirse con el código salvo que bloquees la sala.',
			'watchTogether.remove' => 'Quitar',
			'watchTogether.roomSettings' => 'Ajustes de la sala',
			'watchTogether.letEveryoneControl' => 'Permitir que todos controlen la reproducción',
			'watchTogether.lockRoom' => 'Bloquear sala',
			'watchTogether.lockRoomDescription' => 'Nadie nuevo puede unirse',
			'watchTogether.leaveRoom' => 'Salir de la sala',
			'watchTogether.leaveRoomQuestion' => '¿Salir de la sala?',
			'watchTogether.leaveRoomConfirm' => 'Puedes volver a unirte con el código de la sala.',
			'watchTogether.leave' => 'Salir',
			'watchTogether.endRoom' => 'Cerrar sala',
			'watchTogether.endRoomQuestion' => '¿Cerrar la sala?',
			'watchTogether.endRoomConfirm' => 'Esto cierra la sala para todos.',
			'watchTogether.end' => 'Finalizar',
			'watchTogether.playBlockedTitle' => 'La reproducción no comenzó',
			'watchTogether.playBlockedDescription' => 'Pulsa reproducir para ver con la sala.',
			'watchTogether.notices.pressedPlay' => ({required Object name}) => '${name} pulsó reproducir',
			'watchTogether.notices.playbackStarted' => 'Reproducción iniciada',
			'watchTogether.notices.paused' => ({required Object name}) => '${name} pausó',
			'watchTogether.notices.playbackPaused' => 'Reproducción en pausa',
			'watchTogether.notices.jumpedTo' => ({required Object name, required Object position}) => '${name} saltó a ${position}',
			'watchTogether.notices.roomJumpedTo' => ({required Object position}) => 'Salto a ${position}',
			'watchTogether.notices.changedSpeed' => ({required Object name, required Object speed}) => '${name} estableció la velocidad en ${speed}',
			'watchTogether.notices.speedChanged' => ({required Object speed}) => 'Velocidad cambiada a ${speed}',
			'watchTogether.notices.startedMedia' => ({required Object name, required Object title}) => '${name} inició ${title}',
			'watchTogether.notices.mediaStarted' => ({required Object title}) => 'Reproduciendo ${title}',
			'watchTogether.notices.stoppedMedia' => ({required Object name}) => '${name} detuvo el vídeo',
			'watchTogether.notices.mediaStopped' => 'El vídeo se detuvo',
			'watchTogether.notices.waitingFor' => ({required Object name}) => 'Esperando a ${name}...',
			'watchTogether.notices.waitingForSomeone' => 'Esperando a que alguien ponga al día…',
			'watchTogether.notices.finished' => 'Terminado',
			'watchTogether.notices.hostChangedTo' => ({required Object name}) => '${name} ahora es el anfitrión',
			'watchTogether.notices.youAreNowHost' => 'Ahora eres el anfitrión',
			'watchTogether.notices.joined' => ({required Object name}) => '${name} se unió',
			'watchTogether.notices.left' => ({required Object name}) => '${name} se fue',
			'watchTogether.notices.controlRefused' => 'Solo el anfitrión puede controlar la reproducción',
			'watchTogether.notices.searchFailed' => 'Algunos servidores no pudieron buscar el vídeo de la sala',
			'watchTogether.notices.playBlocked' => 'Pulsa reproducir para empezar',
			'watchTogether.notices.shareFailed' => 'No se pudo compartir este vídeo con la sala',
			'watchTogether.notices.notShared' => 'Los vídeos descargados no se comparten con la sala',
			'watchTogether.notices.openFailed' => 'No se pudo abrir el vídeo de la sala',
			'watchTogether.ended.ended' => 'El anfitrión cerró la sala',
			'watchTogether.ended.kicked' => 'Te quitaron de la sala',
			'watchTogether.ended.expired' => 'La sala expiró',
			'watchTogether.ended.replaced' => 'Te uniste a esta sala en otro dispositivo',
			'watchTogether.ended.lost' => 'Se perdió la conexión con la sala',
			'watchTogether.errors.invalidCode' => 'Ese no es un código de sala. Los códigos tienen 6 letras y dígitos, sin 0, 1, I, L ni O.',
			'watchTogether.errors.roomNotFound' => 'Ninguna sala tiene ese código. Puede que se haya cerrado.',
			'watchTogether.errors.roomFull' => 'Esa sala está llena.',
			'watchTogether.errors.roomLocked' => 'El anfitrión bloqueó esa sala.',
			'watchTogether.errors.relayFull' => 'Watch Together está ocupado ahora mismo. Prueba más tarde.',
			'watchTogether.errors.unreachable' => 'No se pudo alcanzar el relé de Watch Together. Comprueba tu conexión.',
			'watchTogether.errors.rateLimited' => 'Demasiados intentos. Espera un momento e inténtalo de nuevo.',
			'watchTogether.errors.clientBlocked' => 'Esta versión de Luroka no puede usar el relé. Actualiza la app.',
			'watchTogether.errors.forbidden' => 'Solo el anfitrión puede hacer eso.',
			'watchTogether.errors.notInRoom' => 'No estás en una sala.',
			'watchTogether.errors.alreadyInRoom' => 'Ya estás en una sala.',
			'watchTogether.errors.resumeFailed' => 'No se pudo volver a entrar en la sala.',
			'watchTogether.errors.unsupported' => 'El relé no admite esto.',
			'watchTogether.errors.generic' => 'Algo salió mal. Inténtalo de nuevo.',
			'watchTogether.untitledEpisode' => ({required Object number}) => 'Episodio ${number}',
			'downloads.title' => 'Descargas',
			'downloads.manage' => 'Gestionar',
			'downloads.tvShows' => 'Series de TV',
			'downloads.movies' => 'Películas',
			'downloads.music' => 'Música',
			'downloads.tracksQueued' => ({required Object count}) => '${count} canciones en cola para descargar',
			'downloads.noDownloads' => 'No hay descargas aún',
			'downloads.noDownloadsDescription' => 'El contenido descargado aparecerá aquí para verlo sin conexión',
			'downloads.downloadNow' => 'Descargar',
			'downloads.deleteDownload' => 'Eliminar descarga',
			'downloads.retryDownload' => 'Reintentar descarga',
			'downloads.downloadQueued' => 'Descarga en cola',
			'downloads.downloadResumed' => 'Descarga reanudada',
			'downloads.serverErrorBitrate' => 'Error del servidor: el archivo puede superar el límite remoto de tasa de bits',
			'downloads.storageFull' => 'Las descargas se detuvieron para proteger el espacio disponible. Libera espacio o elige otra ubicación de descarga e inténtalo de nuevo.',
			'downloads.storageUnavailable' => 'Las descargas se detuvieron porque no se pudo comprobar el almacenamiento disponible. Comprueba la ubicación de descarga y vuelve a intentarlo.',
			'downloads.episodesQueued' => ({required Object count}) => '${count} episodios en cola para descargar',
			'downloads.downloadDeleted' => 'Descarga eliminada',
			'downloads.deleteConfirm' => ({required Object title}) => '¿Eliminar "${title}" de este dispositivo?',
			'downloads.deleteCollectionDownloads' => 'Eliminar descargas',
			'downloads.deleteCollectionDownloadsConfirm' => ({required Object title}) => '¿Eliminar todas las descargas de "${title}" de este dispositivo?',
			'downloads.collectionDownloadsDeleted' => 'Descargas eliminadas',
			'downloads.cancelledDownloadTitle' => 'Descarga cancelada',
			'downloads.cancelledDownloadMessage' => 'Esta descarga se canceló. ¿Qué quieres hacer?',
			'downloads.allEpisodesAlreadyDownloaded' => 'Todos los episodios ya están descargados',
			'downloads.resumeDownload' => 'Reanudar descarga',
			'downloads.cancelledDownload' => 'Descarga cancelada',
			'downloads.syncingFile' => ({required Object file, required Object status}) => '${file} (sincronizando ${status})',
			'downloads.downloadedFileClickToComplete' => ({required Object file}) => '${file} descargado — haz clic para completar',
			'downloads.partialDownloadClickToComplete' => 'Descarga parcial — haz clic para completar',
			'downloads.deleting' => 'Eliminando...',
			'downloads.deletingWithProgress' => ({required Object title, required Object current, required Object total}) => 'Eliminando ${title}... (${current} de ${total})',
			'downloads.queuedTooltip' => 'En cola',
			'downloads.queuedFilesTooltip' => ({required Object files}) => 'En cola: ${files}',
			'downloads.downloadingTooltip' => 'Descargando...',
			'downloads.downloadingFilesTooltip' => ({required Object files}) => 'Descargando ${files}',
			'downloads.noDownloadsTree' => 'Sin descargas',
			'downloads.pauseAll' => 'Pausar todo',
			'downloads.resumeAll' => 'Reanudar todo',
			'downloads.retryAll' => 'Reintentar todo',
			'downloads.retryFailed' => 'Reintentar descargas fallidas',
			'downloads.deleteAll' => 'Eliminar todo',
			'downloads.selectVersion' => 'Seleccionar versión',
			'downloads.allEpisodes' => 'Todos los episodios',
			'downloads.unwatchedOnly' => 'Solo no vistos',
			'downloads.nextNUnwatched' => ({required Object count}) => 'Próximos ${count} no vistos',
			'downloads.customAmount' => 'Cantidad personalizada...',
			'downloads.includeSpecials' => 'Incluir especiales',
			'downloads.howManyEpisodes' => '¿Cuántos episodios?',
			'downloads.invalidEpisodeCount' => 'Introduce un número de episodios válido.',
			'downloads.keepSynced' => 'Mantener sincronizado',
			'downloads.downloadOnce' => 'Descargar una vez',
			'downloads.keepNUnwatched' => ({required Object count}) => 'Mantener ${count} no vistos',
			'downloads.editSyncRule' => 'Editar regla de sincronización',
			'downloads.removeSyncRule' => 'Eliminar regla de sincronización',
			'downloads.removeSyncRuleConfirm' => ({required Object title}) => '¿Dejar de sincronizar "${title}"? Los episodios descargados se conservarán.',
			'downloads.removeListSyncRuleConfirm' => ({required Object title}) => '¿Dejar de sincronizar "${title}"?',
			'downloads.deleteSyncRuleDownloads' => 'Eliminar también las descargas asociadas',
			'downloads.deleteSyncRuleDownloadsDescription' => 'Se conservarán las descargas usadas por otra regla de sincronización o perfil.',
			'downloads.syncRuleCreated' => ({required Object count}) => 'Regla de sincronización creada — se conservarán ${count} episodios no vistos',
			'downloads.syncRuleUpdated' => 'Regla de sincronización actualizada',
			'downloads.syncRuleRemoved' => 'Regla de sincronización eliminada',
			'downloads.syncRuleAndDownloadsRemoved' => 'Regla de sincronización y descargas asociadas eliminadas',
			'downloads.syncRuleCleanupBusy' => 'Las reglas de sincronización se están actualizando. Inténtalo de nuevo en un momento.',
			'downloads.syncRuleCleanupUnavailable' => 'No se pudieron identificar las descargas asociadas de forma segura. Vuelve a conectar el servidor e inténtalo de nuevo, o elimina la regla sin borrar las descargas.',
			'downloads.syncedNewEpisodes' => ({required Object count, required Object title}) => '${count} nuevos episodios sincronizados para ${title}',
			'downloads.activeSyncRules' => 'Reglas de sincronización',
			'downloads.noSyncRules' => 'Sin reglas de sincronización',
			'downloads.manageSyncRule' => 'Gestionar sincronización',
			'downloads.editEpisodeCount' => 'Número de episodios',
			'downloads.editSyncFilter' => 'Filtro de sincronización',
			'downloads.syncAllItems' => 'Sincronizando todos los elementos',
			'downloads.syncUnwatchedItems' => 'Sincronizando elementos no vistos',
			'downloads.syncRuleServerContext' => ({required Object server, required Object status}) => 'Servidor: ${server} • ${status}',
			'downloads.syncRuleAvailable' => 'Disponible',
			'downloads.syncRuleOffline' => 'Sin conexión',
			'downloads.syncRuleSignInRequired' => 'Se requiere iniciar sesión',
			'downloads.syncRuleAccessDenied' => 'Acceso denegado',
			'downloads.syncRuleNotAvailableForProfile' => 'No disponible para el perfil actual',
			'downloads.syncRuleUnknownServer' => 'Servidor desconocido',
			'downloads.syncRuleListCreated' => 'Regla de sincronización creada',
			'downloads.backgroundWarning.bannerBlocked' => 'Las descargas se detendrán al salir de la app',
			'downloads.backgroundWarning.bannerDegraded' => 'Las descargas en segundo plano pueden estar limitadas',
			'downloads.backgroundWarning.bannerAction' => 'Detalles',
			'downloads.backgroundWarning.sheetTitle' => 'Las descargas en segundo plano están bloqueadas',
			'downloads.backgroundWarning.sheetTitleDegraded' => 'Las descargas en segundo plano pueden estar limitadas',
			'downloads.backgroundWarning.sheetIntro' => 'Android impide que Luroka descargue de forma fiable en segundo plano.',
			'downloads.backgroundWarning.sheetIntroDegraded' => 'Tu dispositivo limita cuándo puede descargar Luroka en segundo plano.',
			'downloads.backgroundWarning.reasonBackgroundRestricted' => 'El uso en segundo plano de Luroka está restringido. Configura el uso de batería o en segundo plano como "Sin restricciones".',
			'downloads.backgroundWarning.reasonStandbyRestricted' => 'Android ha puesto a Luroka en un estado de espera restringido. Configura el uso de batería como "Sin restricciones".',
			'downloads.backgroundWarning.reasonDownloadChannelBlocked' => 'Las notificaciones de descargas están desactivadas, por lo que el progreso y los controles podrían no estar disponibles.',
			'downloads.backgroundWarning.reasonNotificationsDisabled' => 'Las notificaciones están desactivadas. En Android 13 o versiones posteriores, son necesarias para las descargas largas en segundo plano.',
			'downloads.backgroundWarning.reasonDataSaver' => 'El Ahorro de datos está activado y bloquea las descargas en segundo plano con datos móviles. Las descargas deberían seguir funcionando con Wi-Fi.',
			'downloads.backgroundWarning.reasonOemUnknown' => 'Las descargas se detuvieron repetidamente mientras Luroka estaba en segundo plano. Revisa la configuración de batería o de uso en segundo plano de Luroka.',
			'downloads.backgroundWarning.openSettings' => 'Abrir configuración',
			'downloads.backgroundWarning.stillNotWorking' => 'Ayuda específica para tu dispositivo',
			'downloads.backgroundWarning.stillNotWorkingDescription' => 'Consulta los pasos para tu dispositivo o envía un registro desde Configuración › Ver registros si el problema continúa.',
			'downloads.backgroundWarning.dialogTitle' => 'Es posible que las descargas no finalicen',
			'downloads.backgroundWarning.dialogDownloadAnyway' => 'Descargar de todos modos',
			'downloads.backgroundWarning.dialogFixFirst' => 'Solucionarlo primero',
			'downloads.backgroundWarning.statusTile' => 'Descargas en segundo plano',
			'downloads.backgroundWarning.statusOk' => 'Permitidas en segundo plano',
			'downloads.backgroundWarning.statusBlocked' => 'Bloqueadas por la configuración del sistema',
			'downloads.backgroundWarning.statusDegraded' => 'Limitadas por la configuración del sistema',
			'downloads.backgroundWarning.statusUnknown' => 'Aún no se ha comprobado',
			'downloads.backgroundWarning.settingsUnavailable' => 'No se pudo abrir la configuración del sistema en este dispositivo',
			'downloads.backgroundWarning.linkUnavailable' => 'No se pudo abrir dontkillmyapp.com en este dispositivo',
			'downloads.options' => 'Opciones de descargas',
			'downloads.groupings.library' => 'Biblioteca',
			'downloads.groupings.collections' => 'Colecciones',
			'downloads.unknownLibrary' => 'Biblioteca desconocida',
			'downloads.unknownShow' => 'Serie desconocida',
			'downloads.unknownSeason' => 'Temporada desconocida',
			'downloads.unknownAlbum' => 'Álbum desconocido',
			'downloads.completedOfTotal' => ({required Object completed, required Object total}) => '${completed}/${total} completadas',
			'downloads.errorFileNotFound' => 'Archivo no encontrado (404)',
			'downloads.errorDownloadNotAllowed' => 'El servidor no permite la descarga (403)',
			'downloads.errorDownloadFailed' => 'Error en la descarga',
			'downloads.errorDownloadFailedWithReason' => ({required Object reason}) => 'Error en la descarga: ${reason}',
			'downloads.errorHttpStatus' => ({required Object status}) => 'Error en la descarga (HTTP ${status})',
			'downloads.errorPostProcessing' => ({required Object reason}) => 'Error en el posprocesamiento: ${reason}',
			'downloads.reasonFileNotSaved' => 'no se pudo guardar el archivo en este dispositivo',
			_ => null,
		} ?? switch (path) {
			'downloads.reasonCannotResume' => 'no se pudo reanudar la descarga parcial',
			'downloads.reasonDeviceStorageFull' => 'este dispositivo no tiene espacio de almacenamiento',
			'downloads.notificationDownloading' => 'Descargando...',
			'downloads.notificationComplete' => 'Descarga completada',
			'downloads.notificationPaused' => 'Descarga pausada',
			'shaders.title' => 'Shaders',
			'shaders.noShaderDescription' => 'Sin mejora de video',
			'shaders.nvscalerDescription' => 'Escalado de imagen NVIDIA para un video más nítido',
			'shaders.artcnnVariantNeutral' => 'Neutral',
			'shaders.artcnnVariantDenoise' => 'Reducción de ruido',
			'shaders.artcnnVariantDenoiseSharpen' => 'Reducción de ruido + enfoque',
			'shaders.qualityFast' => 'Rápido',
			'shaders.qualityHQ' => 'Alta calidad',
			'shaders.mode' => 'Modo',
			'shaders.importShader' => 'Importar shader',
			'shaders.customShaderDescription' => 'Shader GLSL personalizado',
			'shaders.shaderImported' => 'Shader importado',
			'shaders.shaderImportFailed' => 'Error al importar shader',
			'shaders.deleteShader' => 'Eliminar shader',
			'shaders.deleteShaderConfirm' => ({required Object name}) => '¿Eliminar "${name}"?',
			'companionRemote.title' => 'Control remoto',
			'companionRemote.connectedTo' => ({required Object name}) => 'Conectado a ${name}',
			'companionRemote.unknownDevice' => 'Dispositivo desconocido',
			'companionRemote.session.startingServer' => 'Iniciando servidor remoto...',
			'companionRemote.session.hostAddress' => 'Dirección del host',
			'companionRemote.session.connected' => 'Conectado',
			'companionRemote.session.serverRunning' => 'Servidor remoto activo',
			'companionRemote.session.serverStopped' => 'Servidor remoto detenido',
			'companionRemote.session.serverRunningDescription' => 'Los dispositivos móviles de tu red pueden conectarse a esta aplicación',
			'companionRemote.session.serverStoppedDescription' => 'Inicia el servidor para permitir que los dispositivos móviles se conecten',
			'companionRemote.session.usePhoneToControl' => 'Usa tu dispositivo móvil para controlar esta aplicación',
			'companionRemote.session.startServer' => 'Iniciar servidor',
			'companionRemote.session.stopServer' => 'Detener servidor',
			'companionRemote.session.minimize' => 'Minimizar',
			'companionRemote.session.manualAddressHint' => 'Dirección de conexión manual:',
			'companionRemote.pairing.discoveryDescription' => 'Los dispositivos Luroka con la misma cuenta Plex aparecen aquí',
			'companionRemote.pairing.hostAddressHint' => '192.168.1.100:48632',
			'companionRemote.pairing.connecting' => 'Conectando...',
			'companionRemote.pairing.searchingForDevices' => 'Buscando dispositivos...',
			'companionRemote.pairing.noDevicesFound' => 'No se encontraron dispositivos en tu red',
			'companionRemote.pairing.noDevicesHint' => 'Abre Luroka en tu equipo y usa la misma red WiFi',
			'companionRemote.pairing.availableDevices' => 'Dispositivos disponibles',
			'companionRemote.pairing.manualConnection' => 'Conexión manual',
			'companionRemote.pairing.cryptoInitFailed' => 'No se pudo iniciar la conexión segura. Inicia sesión en Plex primero.',
			'companionRemote.pairing.validationHostRequired' => 'Introduce la dirección del host',
			'companionRemote.pairing.validationHostFormat' => 'El formato debe ser IP:puerto (p. ej., 192.168.1.100:48632)',
			'companionRemote.pairing.connectionTimedOut' => 'Tiempo de conexión agotado. Usa la misma red en ambos dispositivos.',
			'companionRemote.pairing.sessionNotFound' => 'Dispositivo no encontrado. Asegúrate de que Luroka esté en ejecución en el host.',
			'companionRemote.pairing.authFailed' => 'Autenticación fallida. Ambos dispositivos necesitan la misma cuenta Plex.',
			'companionRemote.pairing.failedToConnect' => ({required Object error}) => 'Error al conectar: ${error}',
			'companionRemote.remote.disconnectConfirm' => '¿Quieres desconectarte de la sesión remota?',
			'companionRemote.remote.reconnecting' => 'Reconectando...',
			'companionRemote.remote.attemptOf' => ({required Object current}) => 'Intento ${current} de 5',
			'companionRemote.remote.retryNow' => 'Reintentar ahora',
			'companionRemote.remote.tabRemote' => 'Remoto',
			'companionRemote.remote.tabPlay' => 'Reproducir',
			'companionRemote.remote.tabMore' => 'Más',
			'companionRemote.remote.menu' => 'Menú',
			'companionRemote.remote.tabNavigation' => 'Navegación por pestañas',
			'companionRemote.remote.tabDiscover' => 'Descubrir',
			'companionRemote.remote.tabLibraries' => 'Bibliotecas',
			'companionRemote.remote.tabSearch' => 'Buscar',
			'companionRemote.remote.tabDownloads' => 'Descargas',
			'companionRemote.remote.tabSettings' => 'Configuración',
			'companionRemote.remote.previous' => 'Anterior',
			'companionRemote.remote.playPause' => 'Reproducir/Pausar',
			'companionRemote.remote.next' => 'Siguiente',
			'companionRemote.remote.seekBack' => 'Retroceder',
			'companionRemote.remote.stop' => 'Detener',
			'companionRemote.remote.seekForward' => 'Avanzar',
			'companionRemote.remote.volume' => 'Volumen',
			'companionRemote.remote.volumeDown' => 'Bajar',
			'companionRemote.remote.volumeUp' => 'Subir',
			'companionRemote.remote.fullscreen' => 'Pantalla completa',
			'companionRemote.remote.subtitles' => 'Subtítulos',
			'companionRemote.remote.audio' => 'Audio',
			'companionRemote.remote.searchHint' => 'Buscar en escritorio...',
			'companionRemote.errors.noNetworkInterface' => 'No se encontró ninguna interfaz de red',
			'companionRemote.errors.authenticationFailed' => 'Autenticación fallida',
			'companionRemote.errors.serverStartFailed' => ({required Object error}) => 'No se pudo iniciar el servidor remoto: ${error}',
			'companionRemote.errors.commandFailed' => ({required Object error}) => 'No se pudo enviar el comando remoto: ${error}',
			'companionRemote.errors.joinTimedOut' => 'Se agotó el tiempo al unirse a la sesión',
			'companionRemote.errors.failedToConnectAnyAddress' => 'No se pudo conectar a ninguna dirección',
			'companionRemote.errors.connectionLostAfterAttempts' => ({required Object attempts}) => 'Conexión perdida tras ${attempts} intentos',
			'companionRemote.errors.connectionLost' => 'Conexión perdida',
			'companionRemote.closedBeforeAuth' => 'La conexión se cerró antes de la autenticación',
			'videoSettings.playbackSpeed' => 'Velocidad de reproducción',
			'videoSettings.normalSpeed' => 'Normal',
			'videoSettings.sleepTimerActive' => ({required Object duration}) => 'Activo (${duration})',
			'videoSettings.zoom' => 'Zoom',
			'videoSettings.sleepTimer' => 'Temporizador de apagado',
			'videoSettings.audioSync' => 'Sincronización de audio',
			'videoSettings.resyncPlayback' => 'Resincronizar reproducción',
			'videoSettings.resyncPlaybackDescription' => 'Actualizar audio y vídeo en la posición actual',
			'videoSettings.resyncPlaybackDone' => 'Resincronización solicitada',
			'videoSettings.resyncPlaybackFailed' => 'No se pudo resincronizar la reproducción',
			'videoSettings.subtitleSync' => 'Sincronización de subtítulos',
			'videoSettings.hdr' => 'HDR',
			'videoSettings.hdrUnsupported' => 'HDR no está disponible aquí: este compositor de escritorio o esta salida de vídeo no pueden transmitirlo.',
			'videoSettings.hdrToneMapping' => 'Mapeo de tonos HDR',
			'videoSettings.hdrToneMappingCompositor' => 'Compositor',
			'videoSettings.hdrToneMappingCompositorDescription' => 'Transmite los metadatos HDR de la fuente y deja que el compositor de escritorio haga el mapeo.',
			'videoSettings.hdrToneMappingPlayer' => 'Reproductor',
			'videoSettings.hdrToneMappingPlayerDescription' => 'Realiza en el reproductor el mapeo al brillo máximo de la pantalla y luego comunica el resultado al compositor.',
			'videoSettings.hdrToneMappingFailed' => 'No se pudo cambiar el mapeo de tonos HDR; el modo anterior sigue activo.',
			'videoSettings.audioOutput' => 'Salida de audio',
			'videoSettings.performanceOverlay' => 'Indicador de rendimiento',
			'videoSettings.audioOutputDolbyAtmos' => 'Dolby Atmos',
			'videoSettings.audioOutputDolbyAudio' => 'Dolby Audio',
			'videoSettings.audioOutputSurround' => 'Envolvente',
			'videoSettings.audioOutputSpatial' => 'Audio espacial',
			'videoSettings.audioOutputStereo' => 'Estéreo',
			'videoSettings.audioNormalization' => 'Normalizar volumen',
			'videoSettings.audioNormalizationDisablesPassthrough' => 'Decodifica el audio a PCM; la transferencia directa está desactivada mientras esta opción esté activa',
			'performanceOverlay.color' => 'Color',
			'performanceOverlay.performance' => 'Rendimiento',
			'performanceOverlay.buffer' => 'Búfer',
			'performanceOverlay.app' => 'App',
			'performanceOverlay.decoder' => 'Decodificador',
			'performanceOverlay.rawDecoder' => 'Decodificador sin procesar',
			'performanceOverlay.tunneling' => 'Túnel',
			'performanceOverlay.passthrough' => 'Transferencia directa',
			'performanceOverlay.aspect' => 'Aspecto',
			'performanceOverlay.rotation' => 'Rotación',
			'performanceOverlay.dvSource' => 'Origen DV',
			'performanceOverlay.dvPath' => 'Ruta DV',
			'performanceOverlay.dvRouteDecoder' => 'Decodificador Dolby Vision',
			'performanceOverlay.dvRouteDecoderP81' => 'Decodificador Dolby Vision (P7→8.1)',
			'performanceOverlay.dvRouteBaseLayer' => 'Capa base',
			'performanceOverlay.dvRouteBaseLayerHdr10' => 'Capa base HDR10',
			'performanceOverlay.dvRouteBaseLayerHlg' => 'Capa base HLG',
			'performanceOverlay.dvRouteBaseLayerSdr' => 'Capa base SDR',
			'performanceOverlay.dvRouteReshaped' => 'RPU reformada (gpu-next)',
			'performanceOverlay.p7Conversion' => 'Conv. P7',
			'performanceOverlay.sampleRate' => 'Frecuencia de muestreo',
			'performanceOverlay.pixelFormat' => 'Formato de píxel',
			'performanceOverlay.hwFormat' => 'Formato HW',
			'performanceOverlay.matrix' => 'Matriz',
			'performanceOverlay.primaries' => 'Primarios',
			'performanceOverlay.transfer' => 'Transferencia',
			'performanceOverlay.renderFps' => 'FPS render',
			'performanceOverlay.displayFps' => 'FPS pantalla',
			'performanceOverlay.avSync' => 'Sincronía A/V',
			'performanceOverlay.dropped' => 'Descartados',
			'performanceOverlay.dvRpus' => 'DV RPUs',
			'performanceOverlay.dvRpuAverage' => 'Prom. DV RPU',
			'performanceOverlay.dvSampleAverage' => 'Prom. muestra DV',
			'performanceOverlay.maxLuma' => 'Luma máx.',
			'performanceOverlay.minLuma' => 'Luma mín.',
			'performanceOverlay.maxCll' => 'MaxCLL',
			'performanceOverlay.maxFall' => 'MaxFALL',
			'performanceOverlay.cacheUsed' => 'Caché usada',
			'performanceOverlay.cacheLimit' => 'Límite de caché',
			'performanceOverlay.speed' => 'Velocidad',
			'performanceOverlay.player' => 'Reproductor',
			'performanceOverlay.memory' => 'Memoria',
			'performanceOverlay.uiFps' => 'FPS UI',
			'performanceOverlay.fps' => 'FPS',
			'performanceOverlay.decoderAndroidHw' => 'HW de Android',
			'performanceOverlay.decoderNvidiaHw' => 'HW de NVIDIA',
			'performanceOverlay.decoderQualcommHw' => 'HW de Qualcomm',
			'performanceOverlay.decoderMediatekHw' => 'HW de MediaTek',
			'performanceOverlay.decoderExynosHw' => 'HW de Exynos',
			'performanceOverlay.decoderSoftware' => 'Software',
			'performanceOverlay.decoderHardware' => 'Hardware',
			'performanceOverlay.tunnelingActive' => 'Activo',
			'performanceOverlay.dvRpuFailed' => ({required Object converted, required Object failures}) => '${converted} (${failures} con error)',
			'externalPlayer.title' => 'Reproductor externo',
			'externalPlayer.useExternalPlayer' => 'Usar reproductor externo',
			'externalPlayer.useExternalPlayerDescription' => 'Abrir videos en otra aplicación',
			'externalPlayer.selectPlayer' => 'Seleccionar reproductor',
			'externalPlayer.customPlayers' => 'Reproductores personalizados',
			'externalPlayer.systemDefault' => 'Predeterminado del sistema',
			'externalPlayer.addCustomPlayer' => 'Añadir reproductor personalizado',
			'externalPlayer.playerName' => 'Nombre del reproductor',
			'externalPlayer.playerNameHint' => 'Mi reproductor',
			'externalPlayer.playerCommand' => 'Comando',
			'externalPlayer.playerPackage' => 'Nombre del paquete',
			'externalPlayer.playerUrlScheme' => 'Esquema URL',
			'externalPlayer.off' => 'Desactivado',
			'externalPlayer.launchFailed' => 'No se pudo abrir el reproductor externo',
			'externalPlayer.appNotInstalled' => ({required Object name}) => '${name} no está instalado',
			'externalPlayer.playInExternalPlayer' => 'Reproducir en reproductor externo',
			'metadataEdit.editMetadata' => 'Editar...',
			'metadataEdit.screenTitle' => 'Editar metadatos',
			'metadataEdit.basicInfo' => 'Información básica',
			'metadataEdit.artwork' => 'Imágenes',
			'metadataEdit.advancedSettings' => 'Ajustes avanzados',
			'metadataEdit.title' => 'Título',
			'metadataEdit.sortTitle' => 'Título de ordenación',
			'metadataEdit.originalTitle' => 'Título original',
			'metadataEdit.releaseDate' => 'Fecha de estreno',
			'metadataEdit.contentRating' => 'Clasificación de contenido',
			'metadataEdit.studio' => 'Estudio',
			'metadataEdit.tagline' => 'Eslogan',
			'metadataEdit.summary' => 'Resumen',
			'metadataEdit.poster' => 'Póster',
			'metadataEdit.background' => 'Fondo',
			'metadataEdit.logo' => 'Logo',
			'metadataEdit.squareArt' => 'Imagen cuadrada',
			'metadataEdit.selectPoster' => 'Seleccionar póster',
			'metadataEdit.selectBackground' => 'Seleccionar fondo',
			'metadataEdit.selectLogo' => 'Seleccionar logo',
			'metadataEdit.selectSquareArt' => 'Seleccionar imagen cuadrada',
			'metadataEdit.fromUrl' => 'Desde URL',
			'metadataEdit.uploadFile' => 'Subir archivo',
			'metadataEdit.enterImageUrl' => 'Introducir URL de imagen',
			'metadataEdit.imageUrl' => 'URL de imagen',
			'metadataEdit.metadataUpdated' => 'Metadatos actualizados',
			'metadataEdit.metadataUpdateFailed' => 'Error al actualizar los metadatos',
			'metadataEdit.artworkUpdated' => 'Imágenes actualizadas',
			'metadataEdit.artworkUpdateFailed' => 'Error al actualizar las imágenes',
			'metadataEdit.noArtworkAvailable' => 'No hay imágenes disponibles',
			'metadataEdit.artworkOption' => ({required Object index}) => 'Opción de imagen ${index}',
			'metadataEdit.selectedArtworkOption' => ({required Object index}) => 'Opción de imagen ${index}, seleccionada',
			'metadataEdit.notSet' => 'No establecido',
			'metadataEdit.libraryDefault' => 'Predeterminado de biblioteca',
			'metadataEdit.accountDefault' => 'Predeterminado de cuenta',
			'metadataEdit.seriesDefault' => 'Predeterminado de serie',
			'metadataEdit.episodeSorting' => 'Orden de episodios',
			'metadataEdit.oldestFirst' => 'Más antiguos primero',
			'metadataEdit.newestFirst' => 'Más recientes primero',
			'metadataEdit.keep' => 'Conservar',
			'metadataEdit.allEpisodes' => 'Todos los episodios',
			'metadataEdit.latestEpisodes' => ({required Object count}) => '${count} episodios más recientes',
			'metadataEdit.latestEpisode' => 'Episodio más reciente',
			'metadataEdit.episodesAddedPastDays' => ({required Object count}) => 'Episodios añadidos en los últimos ${count} días',
			'metadataEdit.deleteAfterPlaying' => 'Eliminar episodios después de reproducir',
			'metadataEdit.never' => 'Nunca',
			'metadataEdit.afterADay' => 'Después de un día',
			'metadataEdit.afterAWeek' => 'Después de una semana',
			'metadataEdit.afterAMonth' => 'Después de un mes',
			'metadataEdit.onNextRefresh' => 'En la próxima actualización',
			'metadataEdit.seasons' => 'Temporadas',
			'metadataEdit.show' => 'Mostrar',
			'metadataEdit.hide' => 'Ocultar',
			'metadataEdit.episodeOrdering' => 'Orden de episodios',
			'metadataEdit.tmdbAiring' => 'The Movie Database (Emisión)',
			'metadataEdit.tvdbAiring' => 'TheTVDB (Emisión)',
			'metadataEdit.tvdbAbsolute' => 'TheTVDB (Absoluto)',
			'metadataEdit.metadataLanguage' => 'Idioma de metadatos',
			'metadataEdit.useOriginalTitle' => 'Usar título original',
			'metadataEdit.preferredAudioLanguage' => 'Idioma de audio preferido',
			'metadataEdit.preferredSubtitleLanguage' => 'Idioma de subtítulos preferido',
			'metadataEdit.subtitleMode' => 'Selección automática de subtítulos',
			'metadataEdit.manuallySelected' => 'Seleccionado manualmente',
			'metadataEdit.shownWithForeignAudio' => 'Mostrar con audio extranjero',
			'metadataEdit.alwaysEnabled' => 'Siempre activado',
			'metadataEdit.tags' => 'Etiquetas',
			'metadataEdit.addTag' => 'Añadir etiqueta',
			'metadataEdit.genre' => 'Género',
			'metadataEdit.director' => 'Director',
			'metadataEdit.writer' => 'Guionista',
			'metadataEdit.producer' => 'Productor',
			'metadataEdit.country' => 'País',
			'metadataEdit.collection' => 'Colección',
			'metadataEdit.label' => 'Etiqueta',
			'metadataEdit.quickTag' => 'Etiqueta rápida...',
			'matchScreen.match' => 'Asociar...',
			'matchScreen.fixMatch' => 'Corregir asociación...',
			'matchScreen.unmatch' => 'Desasociar',
			'matchScreen.unmatchConfirm' => '¿Borrar esta asociación? Plex tratará el elemento como no asociado hasta que vuelvas a asociarlo.',
			'matchScreen.unmatchSuccess' => 'Elemento desasociado',
			'matchScreen.unmatchFailed' => 'No se pudo desasociar el elemento',
			'matchScreen.matchApplied' => 'Asociación aplicada',
			'matchScreen.matchFailed' => 'No se pudo aplicar la asociación',
			'matchScreen.titleHint' => 'Título',
			'matchScreen.yearHint' => 'Año',
			'matchScreen.search' => 'Buscar',
			'matchScreen.noMatchesFound' => 'No se encontraron coincidencias',
			'serverTasks.title' => 'Tareas del servidor',
			'serverTasks.failedToLoad' => 'Error al cargar tareas',
			'serverTasks.noTasks' => 'No hay tareas en ejecución',
			'trakt.title' => 'Trakt',
			'trakt.connected' => 'Conectado',
			'trakt.connectedAs' => ({required Object username}) => 'Conectado como @${username}',
			'trakt.disconnectConfirm' => '¿Desconectar cuenta de Trakt?',
			'trakt.disconnectConfirmBody' => 'Luroka dejará de enviar eventos a Trakt. Puedes reconectar cuando quieras.',
			'trakt.scrobble' => 'Scrobbling en tiempo real',
			'trakt.scrobbleDescription' => 'Enviar eventos de reproducción, pausa y parada a Trakt durante la reproducción.',
			'trakt.watchedSync' => 'Sincronizar el estado de visualización',
			'trakt.watchedSyncDescription' => 'Cuando marques contenido como visto en Luroka, también se marcará como visto en Trakt.',
			'mdblistShelves.pasteFromPhone' => 'Pegar desde el móvil',
			'mdblistShelves.pasteOnPhone' => 'Pega el enlace de MDBList en el mando a distancia de tu móvil.',
			'mdblistShelves.connectFromPhone' => 'Abre el mando a distancia en tu móvil y selecciona este televisor. Usa la misma red Wi-Fi.',
			'mdblistShelves.scanFromPhone' => 'Abre el mando a distancia en tu móvil y escanea este código. Usa la misma red Wi-Fi.',
			'mdblistShelves.scanTvCode' => 'Escanear código del televisor',
			'mdblistShelves.invalidTvCode' => 'Este no es un código del mando a distancia. Escanea el código que aparece en el televisor.',
			'mdblistShelves.cameraUnavailable' => 'La cámara no está disponible. Permite el acceso a la cámara en los ajustes del móvil.',
			'mdblistShelves.title' => 'Filas de MDBList',
			'mdblistShelves.addLink' => 'Añadir enlace de MDBList',
			'mdblistShelves.invalidLink' => 'Introduce el enlace de una lista de mdblist.com.',
			'mdblistShelves.loadFailed' => 'No se pudo cargar la lista de MDBList.',
			'mdblistShelves.imdb' => 'Usar una lista de IMDb',
			'mdblistShelves.imdbHelp' => 'Para mantener privada tu lista de seguimiento de IMDb, expórtala como CSV e impórtala en las preferencias de MDBList, en Importaciones de terceros. Para actualizarla periódicamente, añade una lista pública de IMDb en Mis listas → Listas externas. Después, vuelve aquí y actualiza.',
			'mdblistShelves.importCsv' => 'Guía de importación CSV',
			'mdblistShelves.external' => 'Listas externas',
			'seerr.yourRequest' => 'Tu solicitud',
			'seerr.statusApproved' => 'Aprobada',
			'seerr.editSeasons' => 'Editar temporadas',
			'seerr.cancelRequest' => 'Cancelar solicitud',
			'seerr.cancelRequestConfirm' => '¿Cancelar esta solicitud en Seerr?',
			'seerr.retryRequest' => 'Reintentar solicitud',
			'seerr.openInSeerr' => 'Abrir en Seerr',
			'seerr.copySeerrLink' => 'Copiar enlace',
			'seerr.checkLibrariesAgain' => 'Volver a comprobar mis bibliotecas',
			'seerr.cantReachSeerr' => 'No se puede conectar con Seerr',
			'seerr.requestDeclined' => 'Rechazada',
			'seerr.requestFailedStatus' => 'La solicitud falló',
			'seerr.requestChanged' => 'Esta solicitud cambió en Seerr. Comprueba su estado e inténtalo de nuevo.',
			'seerr.requestChangeFailed' => 'No se pudo actualizar la solicitud',
			'seerr.myRequests' => 'Mis solicitudes',
			'seerr.readyToWatch' => 'Listo para ver',
			'seerr.newReadyRequests' => ({required Object count}) => '${count} nuevos',
			'seerr.clearReady' => 'Limpiar la lista de títulos listos para ver',
			'seerr.showCleared' => 'Mostrar los retirados',
			'seerr.restoreCleared' => 'Restaurar los retirados',
			'seerr.showArchived' => 'Mostrar archivados',
			'seerr.archiveRequest' => 'Archivar',
			'seerr.archiveCompleted' => 'Archivar solicitudes finalizadas',
			'seerr.archiveCompletedConfirm' => '¿Mover al archivo las solicitudes listas para ver, rechazadas y fallidas? Puedes restaurarlas en cualquier momento.',
			'seerr.restoreRequest' => 'Restaurar',
			'seerr.awaitingApproval' => 'Pendiente de aprobación',
			'seerr.needsAttention' => 'Requiere atención',
			'seerr.searchAndRequest' => 'Buscar y solicitar en Seerr',
			'seerr.availableInSeerr' => 'Disponible según Seerr',
			'seerr.notInYourLibraries' => 'Seerr indica que está disponible, pero no se encontró en tus bibliotecas. El estado puede estar desactualizado.',
			'seerr.requestHistoryFailed' => 'No se pudieron cargar tus solicitudes',
			'seerr.noMyRequests' => 'No hay solicitudes para mostrar',
			'seerr.readyNotifications' => 'Avisos de títulos listos para ver',
			'seerr.readyNotificationsDenied' => 'Permite las notificaciones de Luroka en los ajustes de tu teléfono.',
			'seerr.watchNow' => 'Ver ahora',
			'seerr.requestIsReady' => ({required Object title}) => 'Tu solicitud está lista: ${title}',
			'seerr.title' => 'Seerr',
			'seerr.connectTitle' => 'Conectar Seerr',
			'seerr.serverUrl' => 'URL del servidor',
			'seerr.serverUrlHelper' => 'La dirección de tu instancia de Seerr',
			'seerr.checkServer' => 'Continuar',
			'seerr.signInWithJellyfin' => 'Iniciar sesión con Jellyfin',
			'seerr.signInWithEmby' => 'Iniciar sesión con Emby',
			'seerr.signInWithLocal' => 'Usar una cuenta local',
			'seerr.email' => 'Correo electrónico',
			'seerr.noSignInMethods' => 'Esta instancia de Seerr no ofrece ningún método de inicio de sesión compatible con Luroka.',
			'seerr.instance' => 'Instancia',
			'seerr.disconnectConfirm' => '¿Desconectar Seerr?',
			'seerr.disconnectConfirmBody' => 'Luroka olvidará esta instancia de Seerr. Reconecta cuando quieras.',
			'seerr.request' => 'Solicitar',
			'seerr.request4k' => 'Solicitar en 4K',
			'seerr.seasons' => 'Temporadas',
			'seerr.allSeasons' => 'Todas las temporadas',
			'seerr.chooseEpisodes' => 'Elegir episodios',
			'seerr.nextEpisode' => 'Siguiente episodio que falta',
			'seerr.nextFiveEpisodes' => 'Siguientes 5 episodios que faltan',
			'seerr.episodeSelectionCount' => ({required Object episodes}) => 'Selección: ${episodes}',
			'seerr.episodeSelectionEstimate' => ({required Object episodes}) => 'Selección: unos ${episodes}',
			'seerr.largeEpisodeRequest' => ({required Object limit}) => 'Esta solicitud incluye más de ${limit} episodios. Puedes continuar o seleccionar menos.',
			'seerr.episodesSelected' => ({required Object episodes}) => 'Episodios seleccionados: ${episodes}',
			'seerr.requestEpisodes' => 'Solicitar episodios',
			'seerr.episodeListFailed' => 'No se pudieron cargar los episodios de esta temporada.',
			'seerr.episodeRequestsUnavailable' => 'Este servidor no permite solicitar episodios individuales.',
			'seerr.episodeTitleNotMatched' => 'Esta serie no tiene ID de TMDB. Intenta encontrarla con la búsqueda de Seerr.',
			'seerr.seasonEpisode' => ({required Object season, required Object episode}) => 'Temporada ${season}, episodio ${episode}',
			'seerr.advancedOptions' => 'Avanzado',
			'seerr.destinationServer' => 'Servidor de destino',
			'seerr.qualityProfile' => 'Perfil de calidad',
			'seerr.rootFolder' => 'Carpeta raíz',
			'seerr.languageProfile' => 'Perfil de idioma',
			'seerr.tags' => 'Etiquetas',
			'seerr.noTags' => 'Sin etiquetas',
			'seerr.defaultOption' => ({required Object name}) => '${name} (predeterminado)',
			'seerr.animeNote' => 'Esta serie es un anime.',
			'seerr.requestSubmitted' => 'Solicitud enviada',
			'seerr.requestFailed' => ({required Object error}) => 'La solicitud falló: ${error}',
			'seerr.requestsLoadFailed' => 'No se pudieron cargar las opciones de solicitud',
			'seerr.nothingToRequest' => 'Todo ya está disponible o solicitado.',
			'seerr.statusAvailable' => 'Disponible',
			'seerr.statusPartiallyAvailable' => 'Parcialmente disponible',
			'seerr.notifyMe' => 'Avisarme cuando esté disponible',
			'seerr.notificationsOn' => 'Avisos activados',
			'seerr.alreadyRequested' => 'Ya se ha solicitado',
			'seerr.monitoring' => 'Se está siguiendo este título. Te avisaremos en Luroka cuando aparezca en tu biblioteca.',
			'seerr.watchingAvailability' => 'En espera de disponibilidad',
			'seerr.stopWatching' => 'Desactivar avisos',
			'seerr.requestMissing' => 'Solicitar temporadas que faltan',
			'seerr.requestAgain' => 'Volver a solicitar',
			'seerr.watchFailed' => 'No se pudieron actualizar los avisos.',
			'seerr.statusRequested' => 'Solicitado',
			'seerr.statusProcessing' => 'Procesando',
			'seerr.statusBlocklisted' => 'En la lista de bloqueo',
			'seerr.couldNotReach' => ({required Object url, required Object error}) => 'No se pudo conectar con ${url}: ${error}',
			'seerr.noInstanceAtUrl' => ({required Object url, required Object status}) => 'No hay ninguna instancia de Seerr en ${url} (HTTP ${status})',
			'seerr.behindAuthProxy' => 'Un proxy inverso con autenticación (SSO o autenticación HTTP) respondió en lugar de Seerr. Luroka no puede iniciar sesión a través de él: permite que la ruta /api/v1 de Seerr omita el proxy para esta aplicación, o usa una dirección que llegue a Seerr directamente.',
			'seerr.invalidUrl' => 'Introduce una dirección de servidor como https://seerr.example.com',
			'seerr.quickConnectUnsupported' => 'Esta instancia de Seerr no admite Quick Connect. Necesita Seerr 3.4 o más reciente.',
			'seerr.notInitialized' => 'Esta instancia de Seerr no ha completado la configuración inicial',
			'seerr.noPlexTokenForReauth' => 'No hay ningún token de Plex disponible para volver a iniciar sesión',
			'seerr.noStoredCredentials' => 'No hay credenciales guardadas disponibles para volver a iniciar sesión',
			'seerr.signInRejected' => 'Se rechazó el inicio de sesión',
			'seerr.noSessionCookie' => 'Seerr no proporcionó una cookie de sesión',
			'seerr.freshCookieRejected' => 'Seerr rechazó la nueva cookie de sesión',
			'seerr.noUserInformation' => 'Seerr no devolvió información del usuario',
			'seerr.sessionRejectedAfterReauth' => 'La sesión fue rechazada después de volver a iniciar sesión',
			'seerr.permissionDenied' => 'Seerr denegó esta acción: tu cuenta ya no tiene el permiso necesario',
			'seerr.permissionRevoked' => 'Ya no tienes permiso para solicitar esto',
			'services.title' => 'Servicios',
			'services.hubSubtitle' => 'Sincroniza tu progreso de visualización y solicita nuevos títulos.',
			'services.discoverySection' => 'Descubrimiento y solicitudes',
			'services.trackingSection' => 'Seguimiento y listas',
			'services.seerrDescription' => 'Busca películas y series y envía solicitudes desde tu servidor Seerr.',
			'services.tmdbDescription' => 'Descubre películas y series, carteles, valoraciones y detalles.',
			'services.traktDescription' => 'Haz seguimiento de películas y series, sincroniza el estado de visionado y gestiona tu lista.',
			'services.malDescription' => 'Mantén sincronizados tu lista de anime y tu progreso de visionado.',
			'services.anilistDescription' => 'Sigue anime y sincroniza tu progreso con AniList.',
			'services.simklDescription' => 'Haz seguimiento de películas, series y anime con Simkl.',
			'services.mdblistDescription' => 'Conecta tus listas y valoraciones de películas de MDBList.',
			'services.connectionIntro' => ({required Object service}) => 'Conecta ${service} a tu perfil actual de Luroka. Puedes gestionar esta conexión y sus opciones aquí cuando quieras.',
			'services.connectService' => ({required Object service}) => 'Conectar ${service}',
			'services.seerrConnectDescription' => 'Conecta tu servidor Seerr para descubrir y solicitar películas y series desde Luroka.',
			'services.seerrServerStep' => 'Empieza con la dirección que usas para abrir Seerr. Comprobaremos qué métodos de inicio de sesión admite tu servidor.',
			'services.seerrSignInStep' => 'Elige un método de inicio de sesión compatible con tu servidor.',
			'services.integrations' => 'Integraciones',
			'services.notConnected' => 'No conectado',
			'services.connectedAs' => ({required Object username}) => 'Conectado como @${username}',
			'services.scrobble' => 'Registrar progreso automáticamente',
			'services.scrobbleDescription' => 'Actualiza tu lista cuando termines un episodio o película.',
			'services.disconnectConfirm' => ({required Object service}) => '¿Desconectar ${service}?',
			'services.disconnectConfirmBody' => ({required Object service}) => 'Luroka dejará de actualizar ${service}. Reconecta cuando quieras.',
			'services.connectFailed' => ({required Object service}) => 'No se pudo conectar a ${service}. Inténtalo de nuevo.',
			'services.names.mal' => 'MyAnimeList',
			'services.names.anilist' => 'AniList',
			'services.names.simkl' => 'Simkl',
			'services.names.seerr' => 'Seerr',
			'services.names.mdblist' => 'MDBList',
			'services.simklReconnect.title' => 'Reconectar Simkl',
			'services.simklReconnect.subtitle' => 'Simkl está retirando el método de inicio de sesión que usa esta conexión. Reconectar abre simkl.com para aprobar Luroka — Luroka nunca ve tu contraseña. Tu historial de visionado se queda en Simkl.',
			'services.deviceCode.title' => ({required Object service}) => 'Activar Luroka en ${service}',
			'services.deviceCode.instructions' => 'Escanea el código QR o visita la dirección que aparece a continuación e introduce este código:',
			'services.deviceCode.openToActivate' => ({required Object service}) => 'Abrir ${service} para activar',
			'services.deviceCode.copyCode' => 'Copiar código de activación',
			'services.deviceCode.waitingForAuthorization' => 'Esperando autorización…',
			'services.deviceCode.codeCopied' => 'Código copiado',
			'services.oauthProxy.title' => ({required Object service}) => 'Inicia sesión en ${service}',
			'services.oauthProxy.body' => 'Escanea este código QR o abre la URL en cualquier dispositivo.',
			'services.oauthProxy.openToSignIn' => ({required Object service}) => 'Abrir ${service} para iniciar sesión',
			'services.pendingAuth.copyUrl' => 'Copiar URL de inicio de sesión',
			'services.pendingAuth.urlCopied' => 'URL copiada',
			'services.libraryFilter.title' => 'Filtro de bibliotecas',
			'services.libraryFilter.subtitleAllSyncing' => 'Sincronizando todas las bibliotecas',
			'services.libraryFilter.subtitleNoneSyncing' => 'No se sincroniza ninguna biblioteca',
			'services.libraryFilter.subtitleBlocked' => ({required Object count}) => '${count} bloqueadas',
			'services.libraryFilter.subtitleAllowed' => ({required Object count}) => '${count} permitidas',
			'services.libraryFilter.mode' => 'Modo de filtro',
			'services.libraryFilter.modeBlacklist' => 'Lista de exclusión',
			'services.libraryFilter.modeWhitelist' => 'Lista de inclusión',
			'services.libraryFilter.modeHintBlacklist' => 'Sincronizar todas las bibliotecas excepto las seleccionadas abajo.',
			'services.libraryFilter.modeHintWhitelist' => 'Sincronizar solo las bibliotecas seleccionadas abajo.',
			'services.libraryFilter.libraries' => 'Bibliotecas',
			'services.libraryFilter.noLibraries' => 'No hay bibliotecas disponibles',
			'offlineRecovery.title' => 'Tus servidores están fuera de línea',
			'offlineRecovery.description' => 'Tus descargas aún están disponibles. Intente volver a conectarse cuando su servidor vuelva a funcionar o agregue otro servidor.',
			'offlineRecovery.appleTvDescription' => 'Luroka no pudo comunicarse con sus servidores de medios. Intente volver a conectarse cuando estén disponibles o agregue otro servidor para continuar viendo.',
			'offlineRecovery.kidsDescription' => 'No pudimos comunicarnos con su servidor multimedia. Intente volver a conectarse o pida ayuda a sus padres.',
			'offlineRecovery.retrying' => 'Conectando…',
			'offlineRecovery.addServer' => 'Agregar un servidor',
			'releaseUpdates.manualInstructions' => 'Descargue el archivo de versión de GitHub, extraiga APK e instálelo en su dispositivo Android.',
			'releaseUpdates.tvInstructions' => 'Abra esta dirección en su teléfono o computadora, o escanee el código QR para descargar la versión.',
			'releaseUpdates.pressBackAgain' => 'Presione Atrás nuevamente para salir de la reproducción.',
			'profileIntegrations.title' => 'Haz tuyo Luroka',
			'profileIntegrations.description' => 'Conecte sus servicios favoritos para realizar un seguimiento de lo que mira y solicitar nuevas películas y programas. Cada perfil Luroka tiene sus propias conexiones.',
			'profileIntegrations.step' => 'Integraciones opcionales',
			'profileIntegrations.examples' => 'Trakt · Simkl · AniList · MyAnimeList · Seerr',
			'profileIntegrations.connect' => 'Explorar integraciones',
			'profileIntegrations.later' => 'Configurar más tarde',
			'profileIntegrations.manage' => 'Gestionar integraciones',
			'profileIntegrations.forProfile' => ({required Object name}) => 'Conexiones para ${name}',
			'profileSetupGuide.useDefaults' => 'Usar valores predeterminados',
			'profileSetupGuide.tabletSpotlightStyle' => 'Estilo destacado en tableta',
			'profileSetupGuide.spotlightClassic' => 'Clásico',
			'profileSetupGuide.spotlightMarquee' => 'Marquesina',
			'profileSetupGuide.spotlightTonight' => 'Selecciones de esta noche',
			'profileSetupGuide.phoneSpotlight' => 'Destacado cinematográfico en el teléfono',
			'profileSetupGuide.phoneSpotlightCinematic' => 'Imagen horizontal con el título superpuesto',
			'profileSetupGuide.phoneSpotlightClassic' => 'Tarjeta de póster clásica',
			'profileSetupGuide.title' => 'Configuración del perfil',
			'profileSetupGuide.description' => 'Elija cómo se ve y se siente Luroka para este perfil en este dispositivo. Puedes cambiar todo más tarde en Configuración.',
			'profileSetupGuide.appearanceStep' => 'Apariencia',
			'profileSetupGuide.homeStep' => 'Tu pantalla de inicio',
			'profileSetupGuide.preview' => 'Vista previa',
			'profileSetupGuide.previewTitle' => 'Tu hogar',
			'profileSetupGuide.previewPoster' => 'Póster',
			'profileSetupGuide.posterArtwork' => 'Sólo ilustraciones',
			'profileSetupGuide.posterWithDetails' => 'Mostrar detalles del cartel',
			'profileSetupGuide.musicDescription' => 'Reproduzca el tema de una película o programa mientras su página de detalles esté abierta, cuando esté disponible.',
			'profileSetupGuide.moreThemes' => 'Más temas',
			'profileSetupGuide.fewerThemes' => 'Menos temas',
			'profileSetupGuide.spotlightHeading' => '¿Qué debería aparecer en Spotlight?',
			'profileSetupGuide.progressHeading' => 'Continuar mirando y siguiente',
			'profileSetupGuide.skip' => 'Usa los valores predeterminados y comienza a mirar',
			'profileSetupGuide.finish' => 'empezar a mirar',
			'profileSetupGuide.back' => 'Atrás',
			'profileSetupGuide.kContinue' => 'Continuar',
			'profileSetupGuide.chooseLater' => 'Elija bibliotecas más tarde',
			'profileSetupGuide.libraryScope' => 'Esto cambia lo que aparece en Luroka para este perfil; no cambia los permisos del servidor.',
			'profileSetupGuide.createdTitle' => 'Perfil creado',
			'profileSetupGuide.createdDescription' => 'Tu nuevo perfil está listo. Su propietario podrá personalizarlo la primera vez que lo abra.',
			'profileSetupGuide.switchProfile' => 'Cambiar a este perfil',
			'profileSetupGuide.stayHere' => 'Permanecer en el perfil actual',
			'animeFavorites.filter' => 'animado',
			'animeFavorites.manage' => 'Administrar anime',
			'animeFavorites.description' => 'La detección automática utiliza nombres de bibliotecas de anime y etiquetas o ID de anime disponibles. Elija bibliotecas y corrija favoritos individuales. Las opciones se guardan en este dispositivo para su perfil.',
			'animeFavorites.libraries' => 'Bibliotecas de anime',
			'animeFavorites.libraryHint' => 'Las bibliotecas denominadas Anime se reconocen automáticamente. Seleccione una biblioteca para cambiar su clasificación.',
			_ => null,
		} ?? switch (path) {
			'animeFavorites.titles' => 'Títulos favoritos',
			'animeFavorites.titleHint' => 'Selecciona un título para marcarlo como anime o corregir una coincidencia automática.',
			'animeFavorites.automatic' => 'Automático',
			'animeFavorites.include' => 'animado',
			'animeFavorites.exclude' => 'no animado',
			'animeFavorites.automaticIncluded' => 'Automático · Anime',
			'animeFavorites.automaticExcluded' => 'Automático · No anime',
			'animeFavorites.noLibraries' => 'No hay bibliotecas conectadas disponibles.',
			'animeFavorites.noTitles' => 'No hay películas o programas favoritos disponibles.',
			'animeFavorites.empty' => 'No se encontraron favoritos de anime. Consulta tus bibliotecas de anime o marca un título como anime.',
			'animeFavorites.saveFailed' => 'No se pudo guardar la configuración del anime. Por favor inténtalo de nuevo.',
			'addServer.addMediaBrowserTitle' => ({required Object product}) => 'Añadir servidor ${product}',
			'addServer.serverUrls' => 'Direcciones URL del servidor',
			'addServer.serverUrlsHelper' => 'Se permiten varias URL, separadas por comas.',
			'addServer.findServer' => 'Buscar servidor',
			'addServer.searchingLocalMediaBrowserServers' => ({required Object product}) => 'Buscando servidores ${product} locales...',
			'addServer.localMediaBrowserServers' => ({required Object product}) => 'Servidores ${product} guardados y cercanos',
			'addServer.username' => 'Usuario',
			'addServer.password' => 'Contraseña',
			'addServer.signIn' => 'Iniciar sesión',
			'addServer.change' => 'Cambiar',
			'addServer.required' => 'Obligatorio',
			'addServer.couldNotReachServer' => ({required Object error}) => 'No se pudo conectar con el servidor: ${error}',
			'addServer.signInFailed' => ({required Object error}) => 'Error al iniciar sesión: ${error}',
			'addServer.quickConnectFailed' => ({required Object error}) => 'Quick Connect ha fallado: ${error}',
			'addServer.addPlexTitle' => 'Iniciar sesión con Plex',
			'addServer.pinExpired' => 'El PIN caducó antes de iniciar sesión. Inténtalo de nuevo.',
			'addServer.failedToRegisterAccount' => ({required Object error}) => 'No se pudo registrar la cuenta: ${error}',
			'addServer.enterMediaBrowserUrlError' => ({required Object product}) => 'Introduce la URL de tu servidor ${product}',
			'addServer.addConnectionTitle' => 'Añadir conexión',
			'addServer.addConnectionTitleScoped' => ({required Object name}) => 'Añadir a ${name}',
			'addServer.signInWithPlexCard' => 'Iniciar sesión con Plex',
			'addServer.signInWithPlexCardSubtitle' => 'Autoriza este dispositivo. Se añaden servidores compartidos.',
			'addServer.signInWithPlexCardSubtitleScoped' => 'Autoriza una cuenta Plex. Los usuarios de Inicio se convierten en perfiles.',
			'addServer.connectToMediaBrowserCard' => ({required Object product}) => 'Conectar a ${product}',
			'addServer.connectToMediaBrowserCardSubtitle' => 'Introduce la URL de tu servidor, el nombre de usuario y la contraseña.',
			'addServer.connectToMediaBrowserCardSubtitleScoped' => ({required Object product, required Object name}) => 'Inicia sesión en tu servidor ${product}. Se vincula a ${name}.',
			'addServer.borrowFromAnotherProfile' => 'Tomar prestado de otro perfil',
			'addServer.borrowFromAnotherProfileSubtitle' => 'Reutiliza la conexión de otro perfil. Los perfiles protegidos con PIN requieren un PIN.',
			'addServer.invalidCredentials' => 'Usuario o contraseña no válidos',
			'addServer.authResponseNotJson' => 'La respuesta de autenticación no era un JSON válido',
			'addServer.authResponseIncomplete' => 'La respuesta de inicio de sesión del servidor estaba incompleta',
			'addServer.quickConnectRejected' => 'Quick Connect fue rechazado por el servidor',
			'addServer.quickConnectNotJson' => 'La respuesta de Quick Connect no era un JSON válido',
			'addServer.quickConnectMissingFields' => 'La respuesta de Quick Connect no incluye el código o el secreto',
			'addServer.quickConnectPollRejected' => 'El servidor rechazó el sondeo de Quick Connect',
			'addServer.serverTimedOut' => 'El servidor no respondió a tiempo',
			'addServer.responseNotJson' => 'La respuesta del servidor no era un JSON válido',
			'addServer.responseMissingIdentity' => ({required Object product}) => 'A la respuesta le falta un ID o el nombre del servidor. ¿Es este un servidor ${product}?',
			'addServer.probeFailed' => ({required Object error}) => 'No se pudo conectar con el servidor: ${error}',
			'addServer.enterAtLeastOneUrl' => ({required Object product}) => 'Introduce al menos una URL de servidor ${product}',
			'addServer.noReachableServer' => ({required Object product}) => 'No se encontró ningún servidor ${product} accesible',
			'addServer.urlsPointToDifferentServers' => ({required Object product}) => 'Estas URL apuntan a servidores ${product} distintos',
			'addServer.urlDoesNotMatchServer' => ({required Object product}) => 'Esta URL no corresponde al servidor ${product}',
			'addServer.redirectUnsupported' => 'El servidor redirigió a una URL no compatible',
			'addServer.redirectDifferentHost' => ({required Object product}) => 'El servidor redirigió a un host diferente. Introduce directamente la URL final de ${product}.',
			'addServer.redirectInsecure' => 'El servidor redirigió de HTTPS a una URL no segura',
			'addServer.redirectUnsupportedEnterFinal' => ({required Object product}) => 'El servidor redirigió a una URL no compatible. Introduce directamente la URL final de ${product}.',
			'episodeDetails.previous' => 'Episodio anterior',
			'episodeDetails.next' => 'Siguiente episodio',
			'tvEdgeMenu.title' => 'Navegación en la TV',
			'tvEdgeMenu.top' => 'Barra superior',
			'tvEdgeMenu.both' => 'Barra superior + menú lateral',
			'tvEdgeMenu.hint' => 'Pulsa Izquierda desde el primer elemento de una fila para abrir el menú lateral. Pulsa Derecha o Atrás para volver.',
			'tvEdgeMenu.browse' => 'Explorar',
			'tvEdgeMenu.more' => 'Más',
			'tvEdgeMenu.closeHint' => 'Derecha o Atrás para cerrar',
			'tvEdgeMenu.tryMenu' => 'Probar la navegación',
			'tvEdgeMenu.allLibraries' => 'Todas las bibliotecas',
			'showDetailLayout.title' => 'Mostrar diseño de detalles',
			'showDetailLayout.description' => 'Elige cómo se presentan las series y los episodios en la televisión.',
			'showDetailLayout.cinematic' => 'Cinematográfico',
			'showDetailLayout.compact' => 'Lista de episodios compacta',
			'showDetailLayout.seasons' => 'Elegir una temporada',
			'showDetailLayout.episodes' => 'Episodios',
			'showDetailLayout.details' => 'Detalles',
			'showDetailLayout.cast' => 'Reparto',
			'showDetailLayout.related' => 'Más como esto',
			'iconStyles.title' => 'Estilo de iconos',
			'iconStyles.description' => 'Elige el aspecto de los controles de la aplicación. Los cambios se aplican a este perfil.',
			'iconStyles.current' => 'Luroka Bold',
			'iconStyles.outline' => 'Contorno Material',
			'iconStyles.lucide' => 'Lucide',
			'iconStyles.lucideDescription' => 'Iconos de líneas limpias con alternativas de Material para los símbolos no disponibles.',
			'kidsUi.labelMoonlight' => 'Luz de la luna',
			'kidsUi.labelGalaxy' => 'Galaxia',
			'kidsUi.labelRedCarpet' => 'Alfombra roja',
			'kidsUi.labelTreehouse' => 'Casa del árbol',
			'kidsUi.labelBeach' => 'Playa',
			'kidsUi.labelCastle' => 'Castillo',
			'kidsUi.labelCamping' => 'Acampar',
			'kidsUi.labelWinter' => 'Invierno',
			'kidsUi.labelUnderwater' => 'Bajo el agua',
			'kidsUi.labelTapYourFavourite' => 'Toca tu favorito',
			'kidsUi.labelDecideLater' => 'Decidir más tarde',
			'kidsUi.labelGettingYourMovieReady' => 'Preparando tu película...',
			'kidsUi.labelSkipIntro' => 'Saltar introducción',
			'kidsUi.labelWatchLater' => 'Ver más tarde',
			'kidsUi.labelSavedToWatchLater' => 'Guardado para verlo más tarde',
			'kidsUi.labelRemovedFromWatchLater' => 'Eliminado de Ver más tarde',
			'kidsUi.labelCarousel' => 'Carrusel',
			'kidsUi.labelBeforeBed' => 'Antes de acostarse',
			'kidsUi.labelNewForYou' => 'Nuevo para ti',
			'kidsUi.labelLittleKids' => 'Niños pequeños',
			'kidsUi.labelWorlds' => 'Mundos',
			'kidsUi.labelExploreWorlds' => 'Explora mundos',
			'kidsUi.labelCharacters' => 'Personajes',
			'kidsUi.labelDinosaurs' => 'Dinosaurios',
			'kidsUi.labelDinos' => 'Dinosaurios',
			'kidsUi.labelLibraryListUnavailableCheckYourServerConnection' => 'Lista de bibliotecas no disponible. Verifique la conexión de su servidor.',
			'kidsUi.labelServerLibraryListIncompleteCheckServerAvailability' => 'Lista de bibliotecas del servidor incompleta. Consultar disponibilidad del servidor.',
			'kidsUi.labelNoLibrariesReturnedByTheConnectedServers' => 'No hay bibliotecas devueltas por los servidores conectados.',
			'kidsUi.labelTravel' => 'Viajar',
			'kidsUi.labelWatchAgain' => 'Volver a ver',
			'kidsUi.labelChooseATitle' => 'Elige un título',
			'kidsUi.labelAllTitles' => 'Todos los títulos',
			'kidsUi.labelQuickWatch' => 'Para ver en un rato',
			'kidsUi.labelAddedToMyFavourites' => 'Agregado a Mis favoritos',
			'kidsUi.labelRemovedFromMyFavourites' => 'Eliminado de Mis favoritos',
			'kidsUi.labelPickAStory' => 'Elige una historia',
			'kidsUi.labelNotTonight' => 'Esta noche no',
			'kidsUi.labelIdWatchIt' => 'Yo la vería',
			'kidsUi.labelLoveIt' => '¡Me encanta!',
			'kidsUi.labelAnything' => 'Cualquier cosa',
			'kidsUi.labelViewer' => 'Visor',
			'kidsUi.labelNewToUs' => 'Nuevo para nosotros',
			'kidsUi.labelFavourites' => 'Favoritos',
			'kidsUi.labelNoTakersThisTimeTryShufflingTheMovies' => 'Esta vez no hay interesados. Intente mezclar las películas.',
			'kidsUi.labelThisMovieIsNoLongerAvailableForEveryone' => 'Esta película ya no está disponible para todos.',
			'kidsUi.labelOff' => 'Desactivado',
			'kidsUi.labelShuffle' => 'Barajar',
			'kidsUi.labelGuest' => 'Invitado',
			'kidsUi.labelAddSomeone' => 'Agregar a alguien',
			'kidsUi.labelMum' => 'Mamá',
			'kidsUi.labelDad' => 'Papá',
			'kidsUi.labelFriend' => 'Amigo',
			'kidsUi.labelEnterAName' => 'Introduce un nombre',
			'kidsUi.labelChooseADifferentName' => 'Elija un nombre diferente.',
			'kidsUi.labelCancel' => 'Cancelar',
			'kidsUi.labelAdd' => 'Añadir',
			'kidsUi.labelFamilyNight' => 'Noche en familia',
			'kidsUi.labelJustMe' => 'Solo yo',
			'kidsUi.labelWatchTogether' => 'Ver juntos',
			'kidsUi.labelPastNights' => 'Noches anteriores',
			'kidsUi.labelEveryoneVotesGuestsFollowTheChildrensViewingLimits' => 'Todos votan. Los invitados siguen los límites de visualización de los niños.',
			'kidsUi.labelContinue' => 'Continuar',
			'kidsUi.labelFunny' => 'Divertido',
			'kidsUi.labelMagic' => 'Magia',
			'kidsUi.labelAdventure' => 'Aventura',
			'kidsUi.labelAnimals' => 'Animales',
			'kidsUi.labelSleepy' => 'Sueño',
			'kidsUi.labelAnyLength' => 'Cualquier longitud',
			'kidsUi.labelUpTo30Min' => 'Hasta 30 minutos',
			'kidsUi.labelUpTo1Hour' => 'Hasta 1 hora',
			'kidsUi.labelFullMovie' => 'Película completa',
			'kidsUi.labelSkipAndSurpriseUs' => 'Salta y sorpréndenos',
			'kidsUi.labelFindMovies' => 'Encontrar películas',
			'kidsUi.labelPickForUs' => 'Elige por nosotros',
			'kidsUi.labelAllMatchingMoviesAreAlreadyHere' => 'Todas las películas coincidentes ya están aquí.',
			'kidsUi.labelChooseAnotherMovie' => 'Elige otra película',
			'kidsUi.labelNoMatchesYetTryAnotherMoodOrLength' => 'Aún no hay coincidencias. Pruebe con otro estado de ánimo o duración.',
			'kidsUi.labelStartVoting' => 'Empezar a votar',
			'kidsUi.labelPickForMe' => 'Elige por mi',
			'kidsUi.labelBrowseAll' => 'Explorar todo',
			'kidsUi.labelReplaceLast' => 'Reemplazar último',
			'kidsUi.labelAddMovie' => 'Agregar película',
			'kidsUi.labelChooseYourMovie' => 'Elige tu película',
			'kidsUi.label01Or2Points' => '0, 1 o 2 puntos',
			'kidsUi.labelStillTiedARandomDrawPickedThisMovie' => '¡Todavía empatado! Un sorteo aleatorio eligió esta película.',
			'kidsUi.labelStartMovie' => 'Iniciar película',
			'kidsUi.labelHideResults' => 'Ocultar resultados',
			'kidsUi.labelSeeResults' => 'Ver resultados',
			'kidsUi.labelVoteAgain' => 'Votar de nuevo',
			'kidsUi.labelMoviesYouStartHereWillAppearOnThis' => 'Las películas que comiences aquí aparecerán en este estante.',
			'kidsUi.labelCouldNotSaveYourCinema' => 'No se pudo guardar tu cine.',
			'kidsUi.labelDidYouEnjoyIt' => '¿Lo disfrutaste?',
			'kidsUi.labelLovedIt' => 'Me encantó',
			'kidsUi.labelItWasGood' => 'Fue bueno',
			'kidsUi.labelNotForMe' => 'No para mi',
			'kidsUi.labelCouldNotSaveYourRating' => 'No se pudo guardar tu calificación.',
			'kidsUi.labelMovieNight' => 'Noche de cine',
			'kidsUi.labelWhosWatching' => '¿Quién está mirando?',
			'kidsUi.labelWhatsTheMood' => '¿Cuál es el estado de ánimo?',
			'kidsUi.labelChooseAMoodAndALength' => 'Elija un estado de ánimo y una duración.',
			'kidsUi.labelTonightsNominees' => 'Los nominados de esta noche',
			'kidsUi.labelChooseAMovieOrBrowseAll' => 'Elija una película o explore todas.',
			'kidsUi.labelChooseAPosterToReplaceIt' => 'Elija un cartel para reemplazarlo.',
			'kidsUi.labelYourVotesArePrivate' => 'Tus votos son privados.',
			'kidsUi.labelReady' => 'Listo',
			'kidsUi.labelItsATie' => '¡Es un empate!',
			'kidsUi.labelRateTheFinalistsAgainAnotherTieGoesTo' => 'Vuelve a valorar a los finalistas. Otro empate pasa a un sorteo aleatorio.',
			'kidsUi.labelFinalVote' => 'Votación final',
			'kidsUi.labelStillTied' => '¡Todavía empatado!',
			'kidsUi.labelLetTheWheelDecide' => 'Deja que la rueda decida.',
			'kidsUi.labelTonightsMovie' => 'La película de esta noche',
			'kidsUi.labelTonightsWinner' => '¡El ganador de esta noche!',
			'kidsUi.labelChosenByDraw' => 'Elegido por sorteo',
			'kidsUi.labelChooseAMovieToRateIt' => 'Elija una película para calificarla.',
			'kidsUi.labelYourCinema' => 'Tu cine',
			'kidsUi.labelRememberedForYourNextMovieNight' => 'Recordado para tu próxima noche de cine.',
			'kidsUi.labelNoIntro' => 'Sin introducción',
			'kidsUi.labelOriginal' => 'Originales',
			'kidsUi.labelLagoon' => 'Laguna',
			'kidsUi.labelPeach' => 'Durazno',
			'kidsUi.labelLilac' => 'Lila',
			'kidsUi.labelSailor' => 'Marinero',
			'kidsUi.labelExplorer' => 'Explorador',
			'kidsUi.labelBest' => 'Mejor',
			'kidsUi.labelMovies' => 'Películas',
			'kidsUi.labelLibraryUnavailable' => 'Biblioteca no disponible',
			'kidsUi.labelNoMorePermittedEpisodesAvailable' => 'No hay más episodios permitidos disponibles',
			'kidsUi.labelWholeSeason' => 'Toda la temporada',
			'kidsUi.labelSaveSelection' => 'Guardar selección',
			'kidsUi.labelCouldNotLoadEpisodesTryAgain' => 'No se pudieron cargar episodios. Intentar otra vez.',
			'kidsUi.labelNoMoviesFitThisTripTryMoreTime' => 'No hay películas que se ajusten a este viaje. Prueba con más tiempo o espacio libre.',
			'kidsUi.labelSelected' => 'Seleccionado',
			'kidsUi.labelDownloaded' => 'Descargado',
			'kidsUi.labelSmallest' => 'Más pequeño',
			'kidsUi.labelPackForMyTrip' => 'Empacar para mi viaje',
			'kidsUi.labelPickYourTripLengthAndFilePreferencePack' => 'Elija la duración de su viaje y su preferencia de archivo. Pack para mi viaje reemplaza la selección con películas que encajan. La calidad depende de las versiones disponibles.',
			'kidsUi.labelSearchTitles' => 'Buscar títulos',
			'kidsUi.labelJumpToLetter' => 'Saltar a la letra',
			'kidsUi.labelAll' => 'Todos',
			'kidsUi.labelShows' => 'Series de TV',
			'kidsUi.labelNoTitlesHereYet' => 'Aún no hay títulos aquí',
			'kidsUi.labelCouldNotCancelDownload' => 'No se pudo cancelar la descarga',
			'kidsUi.labelShow' => 'Serie de TV',
			'kidsUi.labelContinueWatching' => 'Seguir viendo',
			'kidsUi.labelShortAdventures' => 'Aventuras cortas',
			'kidsUi.labelMiniMovies' => 'Minipelículas',
			'kidsUi.labelSomethingNew' => 'Algo nuevo',
			'kidsUi.labelFindMoreShows' => 'Encuentra más programas',
			'kidsUi.labelResume' => 'Reanudar',
			'kidsUi.labelPlay' => 'Reproducir',
			'kidsUi.labelStartWatching' => 'Empezar a mirar',
			'kidsUi.labelPreviousTitle' => 'Título anterior',
			'kidsUi.labelNextTitle' => 'Siguiente título',
			'kidsUi.labelDetails' => 'Detalles',
			'kidsUi.labelRemoveFavourite' => 'Eliminar favorito',
			'kidsUi.labelAddFavourite' => 'Agregar favorito',
			'kidsUi.labelRemoveFromWatchLater' => 'Quitar de Ver más tarde',
			'kidsUi.labelAddToWatchLater' => 'Añadir para ver más tarde',
			'kidsUi.labelPlayAgain' => 'Jugar de nuevo',
			'kidsUi.labelMoreEpisodes' => 'Más episodios',
			'kidsUi.labelJustOneEpisode' => 'Solo un episodio',
			'kidsUi.labelFinishAMovieOrEpisodeAndItWill' => 'Termina una película o episodio y aparecerá aquí.',
			'kidsUi.labelYourFinishedStoriesArentAvailableRightNow' => 'Tus historias terminadas no están disponibles en este momento.',
			'kidsUi.labelChooseYourFirstStoryForThisCollection' => 'Elige tu primera historia para esta colección.',
			'kidsUi.labelNoStoriesFitThisTimeTryALonger' => 'Esta vez no caben historias. Pruebe una opción más larga.',
			'kidsUi.labelPickAnotherStory' => 'Elige otra historia',
			'kidsUi.labelAddTitles' => 'Agregar títulos',
			'kidsUi.labelKidsRadio' => 'Radio para niños',
			'kidsUi.labelMyFavourites' => 'Mis favoritos',
			'kidsUi.labelSomeStoriesAreUnavailable' => 'Algunas historias no están disponibles',
			'kidsUi.labelSeeAll' => 'Ver todo',
			'kidsUi.labelMyCollections' => 'Mis colecciones',
			'kidsUi.labelEditCollections' => 'Editar colecciones',
			'kidsUi.labelPrepareForTravelParentPin' => 'Prepárese para viajar · PIN de padres',
			'kidsUi.labelWaitingForAnAvailableCopy' => 'Esperando una copia disponible',
			'kidsUi.labelWaitingForTheHostToPickAMovie' => 'Esperando que el anfitrión elija una película',
			'kidsUi.labelThemeColour' => 'Color del tema',
			'kidsUi.labelDefault' => 'Predeterminado',
			'kidsUi.labelSaved' => 'Guardado',
			'kidsUi.labelCouldNotPlayThisTrack' => 'No se pudo reproducir esta pista.',
			'kidsUi.labelNoApprovedTracksAvailableRightNow' => 'No hay pistas aprobadas disponibles en este momento.',
			'kidsUi.labelSleepTimer' => 'Temporizador de sueño',
			'kidsUi.labelMusicAndStoriesPickedByAParent' => 'Música e historias elegidas por uno de los padres.',
			'kidsUi.labelTravelMyDownloads' => 'Viajes • Mis descargas',
			'kidsUi.labelWaitingForAParent' => 'Esperando a un padre',
			'kidsUi.labelAskAParent' => 'Pregúntale a un padre',
			'kidsUi.labelHomeStyle' => 'Estilo hogareño',
			'kidsUi.labelAuto' => 'Automático',
			'kidsUi.labelKids' => 'Niños',
			'kidsUi.labelOlderKids' => 'Niños mayores',
			'kidsUi.labelMyCompanion' => 'Mi compañero',
			'kidsUi.labelReadFocusedTitlesAloud' => 'Leer títulos enfocados en voz alta',
			'kidsUi.labelHomeAvatarAccessory' => 'Accesorio de avatar para el hogar',
			'kidsUi.labelOutfit' => 'Traje',
			'kidsUi.labelColour' => 'Color',
			'kidsUi.labelFamilyIntelligence' => 'Inteligencia familiar',
			'kidsUi.labelCheckAgeRatingsReviewTitlesAndSetContent' => 'Verifique las clasificaciones por edades, revise los títulos y establezca límites de contenido',
			'kidsUi.labelSensitiveContent' => 'Contenido sensible',
			'kidsUi.labelHidesMatchesInEnglishDescriptionsGenresAndAdvisories' => 'Oculta coincidencias en descripciones, géneros y avisos en inglés. Las etiquetas faltantes o incompletas pueden perder escenas.',
			'kidsUi.labelTravelDownloadAllowance' => 'Subsidio de descarga de viaje',
			'kidsUi.labelUsesReportedMediaSizesExistingDownloadsAreKept' => 'Utiliza tamaños de medios informados. Las descargas existentes se mantienen.',
			'kidsUi.labelNoLimit' => 'Sin límite',
			'kidsUi.labelPlayTheNextEpisodeAutomatically' => 'Reproduce el siguiente episodio automáticamente',
			'kidsUi.labelAlwaysOffInTheLast30MinutesBefore' => 'Siempre apagado en los últimos 30 minutos antes de acostarse.',
			'kidsUi.labelOnlyStartMoviesThatFitBeforeBedtime' => 'Empiece solo películas que encajen antes de acostarse',
			'kidsUi.labelUsesTheFullRuntimeMoviesWithoutARuntime' => 'Utiliza el tiempo de ejecución completo. Las películas sin tiempo de ejecución necesitan que esto esté desactivado.',
			'kidsUi.labelSaturdayAndSunday' => 'Sabado y domingo',
			'kidsUi.labelUseDailyLimit' => 'Usar límite diario',
			'kidsUi.labelLearningHours' => 'Horas de aprendizaje',
			'kidsUi.labelOnlyTitlesMarkedByAParentInKids' => 'Solo los títulos marcados por uno de los padres en los perfiles de Niños pueden reproducirse durante este horario. Sin ningún título marcado, la reproducción se bloquea.',
			'kidsUi.labelLearningStarts' => 'El aprendizaje comienza',
			'kidsUi.labelLearningEnds' => 'El aprendizaje termina',
			'kidsUi.labelLearning' => 'Aprendizaje',
			'kidsUi.labelReviewOnThisDevice' => 'Revisar en este dispositivo',
			'kidsUi.labelAllowOnePlaybackStart' => 'Permitir un inicio de reproducción',
			'kidsUi.labelApproveThisEpisode' => 'Aprobar este episodio',
			'kidsUi.labelAlwaysApproveAgeAndLibraryRulesStillApply' => 'Aprobar siempre. Se siguen aplicando las reglas de edad y biblioteca.',
			'kidsUi.labelDeny' => 'Negar',
			'kidsUi.labelNoLibraryTitlesOnHomeOpenAMovie' => 'No hay títulos de biblioteca en Inicio. Abra una película o programa y elija Perfiles infantiles.',
			'kidsUi.labelAParentRatingCanFillAMissingRating' => 'Una calificación de los padres puede completar una calificación faltante. Aún se aplican reglas de biblioteca y edad más estrictas.',
			'kidsUi.labelParentMinimumAge' => 'Edad mínima de los padres',
			'kidsUi.labelNotSet' => 'No establecido',
			'kidsUi.labelNotAssessed' => 'No evaluado',
			'kidsUi.labelBlockThisTitle' => 'Bloquear este título',
			'kidsUi.labelConflictingTitleIdsCheckYourServerMatch' => 'ID de título en conflicto · verifique la coincidencia de su servidor',
			'kidsUi.labelBlocked' => 'Bloqueado',
			'kidsUi.labelFamilyGuide' => 'Guía familiar',
			'kidsUi.labelMovieNightCinemaIntro' => 'Introducción al cine de la noche de cine',
			'kidsUi.labelShowTheTheatreWhileTheMovieLoads' => 'Muestra el cine mientras se carga la película.',
			'kidsUi.labelWorldsLibraryCheck' => 'Consulta de la biblioteca del mundo',
			'kidsUi.labelAllAvailableLibrariesLoaded' => 'Todas las bibliotecas disponibles cargadas.',
			'kidsUi.labelCheckUsUkAndGermanCertificationsThroughTmdb' => 'Consulte las certificaciones de EE. UU., Reino Unido y Alemania a través de TMDB y busque pistas de contenido en las descripciones de Cinemeta. Los cheques comparten ID de título, no detalles del niño. Las reseñas se guardan en este dispositivo.',
			'kidsUi.labelCheckMoviesAndShowsOnHome' => 'Ver películas y programas en Inicio',
			'kidsUi.labelCheckThisTitle' => 'Mira este título',
			'kidsUi.labelOnlyVerifiedTitles' => 'Sólo títulos verificados',
			'kidsUi.labelHideUncheckedTitlesAndConflictingRatingsUntilReviewed' => 'Oculte títulos no marcados y calificaciones contradictorias hasta que se revisen. Se requiere una edad conocida.',
			'kidsUi.labelContentLimits' => 'Límites de contenido',
			'kidsUi.labelMaximumIntensityAllowed' => 'Intensidad máxima permitida',
			'kidsUi.labelUsesYourAssessmentsAndEnglishMetadataCluesUnlabelled' => 'Utiliza sus evaluaciones y pistas de metadatos en inglés. Es posible que se pierdan las escenas sin etiquetar.',
			'kidsUi.labelNeedsReview' => 'Necesita revisión',
			'kidsUi.labelCheckedTitles' => 'Títulos comprobados',
			'kidsUi.labelPyjamas' => 'Pijamas',
			'kidsUi.labelGoodnight' => 'Buenas noches',
			'kidsUi.labelFinishThisEpisode' => 'Termina este episodio',
			'kidsUi.labelRemoveFromKidsRadio' => 'Quitar de la radio infantil',
			'kidsUi.labelAddToKidsRadioRatingAndLibraryRules' => 'Agregar a Kids Radio • se aplican reglas de clasificación y biblioteca',
			'kidsUi.labelRemoveFromAskAParent' => 'Quitar de Preguntar a un padre',
			'kidsUi.labelShowTitleInAskAParent' => 'Mostrar título en Pregúntale a un padre',
			'kidsUi.labelRemoveFromLearningHours' => 'Eliminar de las horas de aprendizaje',
			'kidsUi.labelAllowDuringLearningHours' => 'Permitir durante las horas de aprendizaje',
			'kidsUi.labelRemoveFromParentPicks' => 'Quitar de las selecciones de los padres',
			'kidsUi.labelSendToParentPicks' => 'Enviar a selecciones de padres',
			'kidsUi.labelUnhide' => 'Mostrar',
			'kidsUi.labelHide' => 'Ocultar',
			'kidsUi.labelRemoveApproval' => 'Quitar aprobación',
			'kidsUi.labelApprove' => 'Aprobar',
			'kidsUi.labelApproveForAllLinkedKids' => 'Aprobar para todos los niños vinculados',
			'kidsUi.labelParentPicks' => 'Selecciones de padres',
			'kidsUi.labelSpace' => 'Espacio',
			'kidsUi.labelBecauseYouLove' => 'Porque te gusta…',
			'kidsUi.labelNewAdventures' => 'Nuevas aventuras',
			'kidsUi.labelCosyStories' => 'Historias acogedoras',
			'kidsUi.labelMadeForYou' => 'Hecho para ti',
			'kidsUi.labelFastFun' => 'Rápido y divertido',
			'kidsUi.labelHeroes' => 'Héroes',
			'kidsUi.labelFairyTales' => 'Cuentos de hadas',
			'kidsUi.labelSingAlong' => 'Cantar',
			'kidsUi.labelRobots' => 'Robots',
			'kidsUi.labelDragons' => 'Dragones',
			'kidsUi.labelMysteries' => 'Misterios',
			'kidsUi.labelSports' => 'Deportes',
			'kidsUi.labelPirates' => 'Piratas',
			'kidsUi.labelBedtime' => 'Hora de dormir',
			'kidsUi.labelTogether' => 'Juntos',
			'kidsUi.labelCrown' => 'Corona',
			'kidsUi.labelFlower' => 'Flor',
			'kidsUi.labelStar' => 'Estrella',
			'kidsUi.labelHeadphones' => 'Auriculares',
			'kidsUi.labelNone' => 'Ninguno',
			'kidsUi.labelFox' => 'Zorro',
			'kidsUi.labelBear' => 'Oso',
			'kidsUi.labelOwl' => 'Búho',
			'kidsUi.labelPanda' => 'Panda',
			'kidsUi.labelCat' => 'Gato',
			'kidsUi.labelDog' => 'Perro',
			'kidsUi.labelScaryScenes' => 'Escenas de miedo',
			'kidsUi.labelViolence' => 'Violencia',
			'kidsUi.labelStrongLanguage' => 'Lenguaje fuerte',
			'kidsUi.labelMatureThemes' => 'Temas maduros',
			'kidsUi.labelFlashingLights' => 'Luces intermitentes',
			'kidsUi.labelIntenseScenes' => 'Escenas intensas',
			'kidsUi.labelSexualContent' => 'Contenido sexual',
			'kidsUi.labelAlcoholAndDrugs' => 'Alcohol y drogas',
			'kidsUi.labelMild' => 'Leve',
			'kidsUi.labelModerate' => 'Moderado',
			'kidsUi.labelStrong' => 'Fuerte',
			'kidsUi.labelWatchRequest' => 'Solicitud para ver un título',
			'kidsUi.labelIncludingShortEpisodes' => 'Incluyendo episodios cortos',
			'kidsUi.labelSpaceUnknown' => 'Espacio desconocido',
			'kidsUi.labelUnrated' => 'Sin clasificar',
			'kidsUi.labelConnectTmdbInDiscoverForCertifications' => 'Conecte TMDB en Discover para obtener certificaciones.',
			'kidsUi.labelMovie' => 'Película',
			'kidsUi.welcomeName' => ({required Object name}) => 'Bienvenido, ${name}',
			'kidsUi.turnName' => ({required Object name}) => 'El turno de ${name}',
			'kidsUi.passName' => ({required Object name}) => 'Pase a ${name}',
			'kidsUi.chooseDevice' => ({required Object name}) => 'Deja que ${name} elija',
			'kidsUi.voteDevice' => ({required Object name}) => 'Vota por ${name}',
			'kidsUi.seatCount' => ({required Object count}) => '${count} de 8 asientos ocupados',
			'kidsUi.voterCount' => ({required Object number, required Object total}) => 'Votante ${number} de ${total}',
			'kidsUi.movieCount' => ({required Object number, required Object total}) => '${number} de ${total}',
			'kidsUi.pointTotal' => ({required Object score}) => '${score} puntos',
			'kidsUi.availableTime' => ({required Object count}) => '${count} minutos disponibles',
			'kidsUi.minutesShort' => ({required Object count}) => '${count} minutos',
			'kidsUi.minutesLeft' => ({required Object count}) => 'Quedan ${count} minutos',
			'kidsUi.hoursShort' => ({required Object count}) => '${count} horas',
			'kidsUi.cinemaName' => ({required Object name}) => 'Cine: ${name}',
			'kidsUi.becauseTitle' => ({required Object name}) => 'Porque viste ${name}',
			'kidsUi.addCollection' => ({required Object name}) => 'Añadir a ${name}',
			'kidsUi.removeCollection' => ({required Object name}) => 'Quitar de ${name}',
			'kidsUi.travelTitle' => ({required Object count}) => 'Descargar seleccionados (${count})',
			'kidsUi.travelQueue' => ({required Object count}) => '${count} en cola',
			'kidsUi.travelMissing' => ({required Object count}) => '${count} no en cola. Verifique la configuración de conexión, almacenamiento y descarga.',
			'kidsUi.spaceFree' => ({required Object size}) => '${size} disponible',
			'kidsUi.spaceSelected' => ({required Object size}) => '${size} seleccionado',
			'kidsUi.checkingTitles' => ({required Object number, required Object total}) => 'Comprobando ${number} de ${total}',
			'kidsUi.checkedTitles' => ({required Object count}) => '${count} comprobado',
			'kidsUi.failedTitles' => ({required Object count}) => '${count} no disponible',
			'kidsUi.cannotOpen' => ({required Object name}) => 'No se pudo abrir ${name}.',
			'kidsUi.serverRating' => ({required Object name}) => 'Servidor: ${name}',
			'kidsUi.parentRating' => ({required Object name}) => 'Padre: ${name}',
			'kidsUi.contentClues' => ({required Object name}) => 'Pistas de cine: ${name}',
			'kidsUi.titlesLoaded' => ({required Object count}) => '${count} títulos cargados',
			'kidsUi.continueShow' => ({required Object season, required Object episode}) => 'Continuar S${season} E${episode}',
			'kidsUi.episodeNumber' => ({required Object episode}) => 'E${episode}',
			'kidsUi.seasonEpisode' => ({required Object season, required Object episode}) => 'S${season} E${episode}',
			'kidsUi.labelEmotionalDistress' => 'Angustia emocional',
			'kidsUi.labelRooftops' => 'Tejados',
			'kidsUi.labelMoonrise' => 'Salida de la luna',
			'kidsUi.labelSunlitCoast' => 'Costa soleada',
			'kidsUi.labelAfterglow' => 'Resplandor',
			_ => null,
		};
	}
}
