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
class TranslationsFr extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsFr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.fr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <fr>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	late final TranslationsFr _root = this; // ignore: unused_field

	@override 
	TranslationsFr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsFr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$tonight$fr tonight = _Translations$tonight$fr._(_root);
	@override late final _Translations$mobileLibrary$fr mobileLibrary = _Translations$mobileLibrary$fr._(_root);
	@override late final _Translations$profileStartup$fr profileStartup = _Translations$profileStartup$fr._(_root);
	@override late final _Translations$subtitleUpload$fr subtitleUpload = _Translations$subtitleUpload$fr._(_root);
	@override late final _Translations$personSpotlight$fr personSpotlight = _Translations$personSpotlight$fr._(_root);
	@override late final _Translations$detailExtras$fr detailExtras = _Translations$detailExtras$fr._(_root);
	@override late final _Translations$favoriteAvailability$fr favoriteAvailability = _Translations$favoriteAvailability$fr._(_root);
	@override late final _Translations$mobileUi$fr mobileUi = _Translations$mobileUi$fr._(_root);
	@override late final _Translations$family$fr family = _Translations$family$fr._(_root);
	@override late final _Translations$posterDetails$fr posterDetails = _Translations$posterDetails$fr._(_root);
	@override late final _Translations$libraryPolish$fr libraryPolish = _Translations$libraryPolish$fr._(_root);
	@override late final _Translations$showSchedule$fr showSchedule = _Translations$showSchedule$fr._(_root);
	@override late final _Translations$awardsCatalog$fr awardsCatalog = _Translations$awardsCatalog$fr._(_root);
	@override late final _Translations$searchDiscovery$fr searchDiscovery = _Translations$searchDiscovery$fr._(_root);
	@override late final _Translations$lurokaPlayerDesign$fr lurokaPlayerDesign = _Translations$lurokaPlayerDesign$fr._(_root);
	@override late final _Translations$lurokaWorkspace$fr lurokaWorkspace = _Translations$lurokaWorkspace$fr._(_root);
	@override late final _Translations$mobileFixes$fr mobileFixes = _Translations$mobileFixes$fr._(_root);
	@override late final _Translations$downloadsRedesign$fr downloadsRedesign = _Translations$downloadsRedesign$fr._(_root);
	@override late final _Translations$kidsShelf$fr kidsShelf = _Translations$kidsShelf$fr._(_root);
	@override late final _Translations$kidsHome$fr kidsHome = _Translations$kidsHome$fr._(_root);
	@override late final _Translations$tvSettingsV2$fr tvSettingsV2 = _Translations$tvSettingsV2$fr._(_root);
	@override late final _Translations$settingsRedesign$fr settingsRedesign = _Translations$settingsRedesign$fr._(_root);
	@override late final _Translations$onboarding$fr onboarding = _Translations$onboarding$fr._(_root);
	@override late final _Translations$household$fr household = _Translations$household$fr._(_root);
	@override late final _Translations$detailComposition$fr detailComposition = _Translations$detailComposition$fr._(_root);
	@override late final _Translations$kids$fr kids = _Translations$kids$fr._(_root);
	@override late final _Translations$lurokaDiscovery$fr lurokaDiscovery = _Translations$lurokaDiscovery$fr._(_root);
	@override late final _Translations$app$fr app = _Translations$app$fr._(_root);
	@override late final _Translations$appIcon$fr appIcon = _Translations$appIcon$fr._(_root);
	@override late final _Translations$auth$fr auth = _Translations$auth$fr._(_root);
	@override late final _Translations$common$fr common = _Translations$common$fr._(_root);
	@override late final _Translations$tvHints$fr tvHints = _Translations$tvHints$fr._(_root);
	@override late final _Translations$screens$fr screens = _Translations$screens$fr._(_root);
	@override late final _Translations$mediaExtras$fr mediaExtras = _Translations$mediaExtras$fr._(_root);
	@override late final _Translations$update$fr update = _Translations$update$fr._(_root);
	@override late final _Translations$supporter$fr supporter = _Translations$supporter$fr._(_root);
	@override late final _Translations$settings$fr settings = _Translations$settings$fr._(_root);
	@override late final _Translations$themeEditor$fr themeEditor = _Translations$themeEditor$fr._(_root);
	@override late final _Translations$seriesBrowser$fr seriesBrowser = _Translations$seriesBrowser$fr._(_root);
	@override late final _Translations$titlePage$fr titlePage = _Translations$titlePage$fr._(_root);
	@override late final _Translations$tvMenus$fr tvMenus = _Translations$tvMenus$fr._(_root);
	@override late final _Translations$lurokaPlayer$fr lurokaPlayer = _Translations$lurokaPlayer$fr._(_root);
	@override late final _Translations$lurokaSettings$fr lurokaSettings = _Translations$lurokaSettings$fr._(_root);
	@override late final _Translations$playerChrome$fr playerChrome = _Translations$playerChrome$fr._(_root);
	@override late final _Translations$tvLayout$fr tvLayout = _Translations$tvLayout$fr._(_root);
	@override late final _Translations$studios$fr studios = _Translations$studios$fr._(_root);
	@override late final _Translations$dashboard$fr dashboard = _Translations$dashboard$fr._(_root);
	@override late final _Translations$lurokaCatalog$fr lurokaCatalog = _Translations$lurokaCatalog$fr._(_root);
	@override late final _Translations$referenceDetails$fr referenceDetails = _Translations$referenceDetails$fr._(_root);
	@override late final _Translations$lurokaThemes$fr lurokaThemes = _Translations$lurokaThemes$fr._(_root);
	@override late final _Translations$customPerformance$fr customPerformance = _Translations$customPerformance$fr._(_root);
	@override late final _Translations$homeLayout$fr homeLayout = _Translations$homeLayout$fr._(_root);
	@override late final _Translations$screenTime$fr screenTime = _Translations$screenTime$fr._(_root);
	@override late final _Translations$activityStats$fr activityStats = _Translations$activityStats$fr._(_root);
	@override late final _Translations$search$fr search = _Translations$search$fr._(_root);
	@override late final _Translations$hotkeys$fr hotkeys = _Translations$hotkeys$fr._(_root);
	@override late final _Translations$fileInfo$fr fileInfo = _Translations$fileInfo$fr._(_root);
	@override late final _Translations$mediaMenu$fr mediaMenu = _Translations$mediaMenu$fr._(_root);
	@override late final _Translations$rateSheet$fr rateSheet = _Translations$rateSheet$fr._(_root);
	@override late final _Translations$accessibility$fr accessibility = _Translations$accessibility$fr._(_root);
	@override late final _Translations$tooltips$fr tooltips = _Translations$tooltips$fr._(_root);
	@override late final _Translations$audioTracks$fr audioTracks = _Translations$audioTracks$fr._(_root);
	@override late final _Translations$videoControls$fr videoControls = _Translations$videoControls$fr._(_root);
	@override late final _Translations$messages$fr messages = _Translations$messages$fr._(_root);
	@override late final _Translations$sourceLibraries$fr sourceLibraries = _Translations$sourceLibraries$fr._(_root);
	@override late final _Translations$subtitlingStyling$fr subtitlingStyling = _Translations$subtitlingStyling$fr._(_root);
	@override late final _Translations$mpvConfig$fr mpvConfig = _Translations$mpvConfig$fr._(_root);
	@override late final _Translations$dialog$fr dialog = _Translations$dialog$fr._(_root);
	@override late final _Translations$profiles$fr profiles = _Translations$profiles$fr._(_root);
	@override late final _Translations$connections$fr connections = _Translations$connections$fr._(_root);
	@override late final _Translations$serversAccounts$fr serversAccounts = _Translations$serversAccounts$fr._(_root);
	@override late final _Translations$accountPreferences$fr accountPreferences = _Translations$accountPreferences$fr._(_root);
	@override late final _Translations$discover$fr discover = _Translations$discover$fr._(_root);
	@override late final _Translations$errors$fr errors = _Translations$errors$fr._(_root);
	@override late final _Translations$libraries$fr libraries = _Translations$libraries$fr._(_root);
	@override late final _Translations$about$fr about = _Translations$about$fr._(_root);
	@override late final _Translations$serverSelection$fr serverSelection = _Translations$serverSelection$fr._(_root);
	@override late final _Translations$hubDetail$fr hubDetail = _Translations$hubDetail$fr._(_root);
	@override late final _Translations$logs$fr logs = _Translations$logs$fr._(_root);
	@override late final _Translations$startup$fr startup = _Translations$startup$fr._(_root);
	@override late final _Translations$licenses$fr licenses = _Translations$licenses$fr._(_root);
	@override late final _Translations$navigation$fr navigation = _Translations$navigation$fr._(_root);
	@override late final _Translations$explore$fr explore = _Translations$explore$fr._(_root);
	@override late final _Translations$liveTv$fr liveTv = _Translations$liveTv$fr._(_root);
	@override late final _Translations$collections$fr collections = _Translations$collections$fr._(_root);
	@override late final _Translations$playlists$fr playlists = _Translations$playlists$fr._(_root);
	@override late final _Translations$music$fr music = _Translations$music$fr._(_root);
	@override late final _Translations$watchTogether$fr watchTogether = _Translations$watchTogether$fr._(_root);
	@override late final _Translations$downloads$fr downloads = _Translations$downloads$fr._(_root);
	@override late final _Translations$shaders$fr shaders = _Translations$shaders$fr._(_root);
	@override late final _Translations$companionRemote$fr companionRemote = _Translations$companionRemote$fr._(_root);
	@override late final _Translations$showDetailLayout$fr showDetailLayout = _Translations$showDetailLayout$fr._(_root);
	@override late final _Translations$iconStyles$fr iconStyles = _Translations$iconStyles$fr._(_root);
	@override late final _Translations$videoSettings$fr videoSettings = _Translations$videoSettings$fr._(_root);
	@override late final _Translations$performanceOverlay$fr performanceOverlay = _Translations$performanceOverlay$fr._(_root);
	@override late final _Translations$externalPlayer$fr externalPlayer = _Translations$externalPlayer$fr._(_root);
	@override late final _Translations$metadataEdit$fr metadataEdit = _Translations$metadataEdit$fr._(_root);
	@override late final _Translations$matchScreen$fr matchScreen = _Translations$matchScreen$fr._(_root);
	@override late final _Translations$serverTasks$fr serverTasks = _Translations$serverTasks$fr._(_root);
	@override late final _Translations$trakt$fr trakt = _Translations$trakt$fr._(_root);
	@override late final _Translations$mdblistShelves$fr mdblistShelves = _Translations$mdblistShelves$fr._(_root);
	@override late final _Translations$seerr$fr seerr = _Translations$seerr$fr._(_root);
	@override late final _Translations$services$fr services = _Translations$services$fr._(_root);
	@override late final _Translations$offlineRecovery$fr offlineRecovery = _Translations$offlineRecovery$fr._(_root);
	@override late final _Translations$releaseUpdates$fr releaseUpdates = _Translations$releaseUpdates$fr._(_root);
	@override late final _Translations$profileIntegrations$fr profileIntegrations = _Translations$profileIntegrations$fr._(_root);
	@override late final _Translations$profileSetupGuide$fr profileSetupGuide = _Translations$profileSetupGuide$fr._(_root);
	@override late final _Translations$animeFavorites$fr animeFavorites = _Translations$animeFavorites$fr._(_root);
	@override late final _Translations$addServer$fr addServer = _Translations$addServer$fr._(_root);
	@override late final _Translations$episodeDetails$fr episodeDetails = _Translations$episodeDetails$fr._(_root);
	@override late final _Translations$tvEdgeMenu$fr tvEdgeMenu = _Translations$tvEdgeMenu$fr._(_root);
	@override late final _Translations$kidsUi$fr kidsUi = _Translations$kidsUi$fr._(_root);
}

// Path: tonight
class _Translations$tonight$fr extends Translations$tonight$en {
	_Translations$tonight$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Qu’est-ce qu’on regarde ce soir ?';
	@override String get shortcut => 'Jusqu’à trois films non vus de vos bibliothèques.';
	@override String get length => 'Temps disponible';
	@override String get anyLength => 'Toutes durées';
	@override String minutes({required Object value}) => '${value} min';
	@override String upTo({required Object value}) => 'Jusqu’à ${value}';
	@override String get genres => 'Genres';
	@override String get anyGenre => 'Tous les genres';
	@override String get matchAnyGenre => 'Un film peut correspondre à n’importe lequel des genres sélectionnés.';
	@override String get noGenres => 'Aucun genre n’est répertorié dans les bibliothèques sélectionnées.';
	@override String get genreFailed => 'Impossible de charger les genres. Fermez le menu et réessayez.';
	@override String get animation => 'Animation';
	@override String get includeAnimation => 'Avec animation';
	@override String get noAnimation => 'Sans animation';
	@override String get animationOnly => 'Animation uniquement';
	@override String get shortlist => 'Sélection du soir';
	@override String get more => 'Afficher trois autres films';
	@override String get newSample => 'Chercher d’autres films';
	@override String get noMore => 'Aucun autre résultat';
	@override String get noMatches => 'Aucun film non vu ne correspond. Changez de genres ou choisissez plus de temps.';
	@override String get noSampleMatches => 'Aucun résultat dans cette sélection. Modifiez les filtres ou cherchez à nouveau.';
	@override String get unavailable => 'Ces suggestions ne sont plus disponibles pour ce profil.';
	@override String timeToSpare({required Object duration}) => 'Il reste ${duration}';
	@override String get details => 'Détails';
	@override String get swap => 'Remplacer ce film';
}

// Path: mobileLibrary
class _Translations$mobileLibrary$fr extends Translations$mobileLibrary$en {
	_Translations$mobileLibrary$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get pickerSubtitle => 'Choisissez une collection à explorer';
	@override String get searchLibraries => 'Rechercher des bibliothèques';
	@override String get noLibraries => 'Aucune bibliothèque correspondante';
	@override String get ascending => 'Ascendant';
	@override String get descending => 'Décroissant';
	@override String get sort => 'Trier';
	@override String unwatchedCount({required Object count}) => '${count} épisodes non regardés';
	@override String get latestEpisode => 'Dernier épisode';
}

// Path: profileStartup
class _Translations$profileStartup$fr extends Translations$profileStartup$en {
	_Translations$profileStartup$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get autoLogin => 'Ouvrir le dernier profil utilisé';
	@override String get autoLoginHint => 'Ouvrez automatiquement le dernier profil lorsqu\'il ne nécessite pas de PIN.';
	@override String get allowKidsExit => 'Autoriser la sortie du profil Enfants sans code PIN parental';
	@override String get allowKidsExitHint => 'Permet à l’enfant de passer à un autre profil sans le code PIN parental. Les codes PIN de profil restent actifs.';
	@override String get chooseKidsConnection => 'Choisissez un autre compte ou serveur';
	@override String get chooseKidsConnectionHint => 'Après avoir enregistré, connectez un compte séparé ou choisissez une connexion à partir d\'un autre profil.';
}

// Path: subtitleUpload
class _Translations$subtitleUpload$fr extends Translations$subtitleUpload$en {
	_Translations$subtitleUpload$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get fromPhone => 'Envoyer un SRT depuis le téléphone (QR)';
	@override String get deviceHint => 'Avec Emby, les sous-titres sont enregistrés uniquement sur cet appareil.';
	@override String get deviceSaved => 'Sous-titres enregistrés sur cet appareil. Rouvrez la vidéo et sélectionnez-les dans Sous-titres.';
	@override String get phoneFile => 'Choisissez un fichier SRT (5 Mo maximum).';
	@override String get phoneReceived => 'Le téléviseur a reçu le fichier. Consultez le résultat sur le téléviseur.';
	@override String get phoneFailed => 'Échec de l’envoi. Vérifiez le fichier, la connexion Wi-Fi et le code QR du téléviseur.';
	@override String get chooseFile => 'Télécharger le fichier de sous-titres';
	@override String language({required Object name}) => 'Language: ${name}';
	@override String get localFile => 'Choose file';
	@override String get qrInstructions => 'Scan with your phone’s camera. Keep both devices on the same local network and choose an .srt file up to 5 MB.';
	@override String get qrExpired => 'This QR code has expired. Get a new code to try again.';
	@override String get qrNetworkError => 'Couldn’t open a transfer on this network. Check your TV’s connection and try again.';
	@override String get newQrCode => 'Get a new code';
	@override String get applied => 'Subtitle uploaded and selected.';
	@override String get notApplied => 'Subtitle uploaded, but couldn’t activate it yet. Check Subtitles after the server refreshes.';
	@override String get hint => 'Depuis cet appareil : SRT, ASS, SSA ou VTT, jusqu’à 5 Mo.';
	@override String get success => 'Sous-titre téléchargé sur le serveur. Il apparaîtra lorsque le serveur actualisera l\'élément.';
	@override String get failed => 'Impossible de télécharger le sous-titre. Vérifiez les autorisations du fichier et du serveur.';
}

// Path: personSpotlight
class _Translations$personSpotlight$fr extends Translations$personSpotlight$en {
	_Translations$personSpotlight$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get inYourLibraries => 'dans vos bibliothèques';
	@override String libraryTitles({required Object n}) => 'Dans vos bibliothèques · Titres ${n}';
	@override String get readBiography => 'Lire la biographie';
	@override String get newestFirst => 'Le plus récent en premier';
	@override String get oldestFirst => 'Le plus ancien en premier';
	@override String get titleAscending => 'Titre A à Z';
	@override String get sortTitles => 'Trier la filmographie';
	@override String unwatchedEpisodes({required Object n}) => '${n} épisodes non regardés';
	@override String copies({required Object n}) => 'Copies de bibliothèque ${n}';
	@override String versions({required Object n}) => 'Versions du fichier ${n}';
	@override String get retryTitles => 'Impossible de charger tous les titres. Réessayer';
}

// Path: detailExtras
class _Translations$detailExtras$fr extends Translations$detailExtras$en {
	_Translations$detailExtras$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get onlineVideos => 'Remorques et extras';
	@override String get reviews => 'Avis';
	@override String get readReview => 'Lire la critique complète';
	@override String directedBy({required Object name}) => 'Plus réalisé par ${name}';
	@override String get startingPlayback => 'Démarrage de la lecture…';
	@override String get switchingPlayer => 'Changement de lecteur…';
	@override String get exitTrailer => 'Voulez-vous vraiment quitter la bande-annonce ?';
	@override String get tryingAlternate => 'Essai d’une autre vidéo…';
	@override String get previewUnavailable => 'Cet aperçu n\'a pas pu être lu. Vous pouvez plutôt l\'ouvrir dans son application d\'origine.';
	@override String get openExternally => 'Ouvrir la vidéo originale';
}

// Path: favoriteAvailability
class _Translations$favoriteAvailability$fr extends Translations$favoriteAvailability$en {
	_Translations$favoriteAvailability$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String availableCount({required Object count}) => '${count} favoris sont maintenant disponibles';
	@override String get viewFavorites => 'Voir les favoris';
	@override String get available => 'Ce favori est maintenant disponible dans vos bibliothèques sélectionnées.';
	@override String newEpisodes({required Object count}) => 'Nouveaux épisodes disponibles : ${count}';
}

// Path: mobileUi
class _Translations$mobileUi$fr extends Translations$mobileUi$en {
	_Translations$mobileUi$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get readMore => 'Lire la suite';
	@override String get readLess => 'Afficher moins';
	@override String get playbackTools => 'Options de lecture';
	@override String get streamingQuality => 'Qualité de diffusion';
	@override String get fileVersions => 'Versions de fichiers';
	@override String get qualityAndVersions => 'Qualité du streaming et versions des fichiers';
	@override String get hidePlaybackTools => 'Masquer les outils de lecture';
	@override String remaining({required Object time}) => '${time} gauche';
	@override String endsAt({required Object time}) => 'Se termine à ${time}';
	@override String get collection => 'Votre collection';
	@override String get nowPlaying => 'MAINTENANT JOUER';
	@override String get popularLibrary => 'Populaire dans votre bibliothèque';
	@override String get weeklyLibrary => 'Tendance dans votre bibliothèque cette semaine';
}

// Path: family
class _Translations$family$fr extends Translations$family$en {
	_Translations$family$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Profils et famille';
	@override String get yourPeople => 'Votre peuple';
	@override String get manageHint => 'Gérez les personnes, la sécurité des enfants et l\'activité de visualisation sur cet appareil.';
	@override String get people => 'Les gens';
	@override String peopleCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: 'Personne ${n}',
		other: 'Personnes ${n}',
	);
	@override String kidsCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: '${n} enfant',
		other: '${n} enfants',
	);
	@override String get you => 'Vous';
	@override String get adult => 'Adulte';
	@override String get child => 'Enfant';
	@override String get adultTeen => 'Adulte ou ado';
	@override String get adultHint => 'Leur propre profil, le profil optionnel PIN et leurs propres connexions serveur.';
	@override String get childHint => 'Limites d’âge, bibliothèques sûres et interface adaptée aux enfants. Le code PIN parental protège ces réglages.';
	@override String upToAge({required Object age}) => 'Jusqu\'à l\'âge ${age}';
	@override String get allAges => 'Tous les âges';
	@override String get switchProfile => 'Changer de profil';
	@override String get switchHint => 'Choisissez qui regarde. Gérer une personne ne change pas de profil.';
	@override String get addPerson => 'Ajouter une personne';
	@override String get addChild => 'Ajouter un enfant';
	@override String get addHint => 'Créez un profil adulte, adolescent ou enfant sur cet appareil.';
	@override String get emptyPeople => 'Faites de la place à tous ceux qui regardent avec vous.';
	@override String get emptyKids => 'Aucun profil d\'enfant pour l\'instant. Ajoutez un enfant pour choisir les limites d\'âge et les bibliothèques sécurisées.';
	@override String get safety => 'Enfants et sécurité';
	@override String get safetyHint => 'Code PIN parental, profils enfants et limites d’âge.';
	@override String get protection => 'Protection';
	@override String get kidsProfiles => 'Profils enfants';
	@override String get backupHistory => 'Sauvegarde et historique';
	@override String get parentPinOn => 'Code PIN parental activé';
	@override String get profilePin => 'Code PIN du profil';
	@override String get confirmParentPin => 'Confirmer le code PIN parental';
	@override String get parentPinOff => 'Code PIN parental non défini';
	@override String get missingPin => 'Ajoutez un code PIN parental pour protéger ces réglages.';
	@override String get hideScope => 'Masquez l’activité des enfants dans Continuer à regarder dans ce profil Luroka. Cela ne modifie pas l’historique de surveillance du serveur partagé.';
	@override String get localScope => 'Les profils et restrictions des enfants sont stockés sur cet appareil. Les profils utilisant le même compte serveur partagent toujours la progression de la surveillance de ce compte.';
	@override String get clearHistoryConfirm => 'Autoriser les titres regardés par les enfants à apparaître à nouveau dans Continuer à regarder ? Les profils des enfants, les restrictions, les statistiques de temps de visionnage et l\'historique de surveillance du serveur seront conservés.';
	@override String get editRestrictions => 'Modifier les restrictions relatives aux enfants';
	@override String get activity => 'Affichage de l\'activité';
	@override String namedActivity({required Object name}) => 'Activité de visualisation de ${name}';
	@override String get thisProfile => 'Ce profil';
	@override String get activityScope => 'Temps de lecture enregistré par Luroka sur cet appareil pour le profil actif. Il s\'agit de statistiques, et non de limites d\'affichage ou d\'historique complet du serveur.';
	@override String get activityUnavailable => 'L\'activité de visualisation n\'est pas encore disponible pour ce profil.';
	@override String get finished => 'Terminé';
}

// Path: posterDetails
class _Translations$posterDetails$fr extends Translations$posterDetails$en {
	_Translations$posterDetails$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get showThemeMusic => 'Jouer de la musique à thème';
	@override String get showThemeMusicDescription => 'Lisez le thème d\'un film ou d\'une émission pendant que sa page de détails est ouverte, lorsqu\'elle est disponible sur le serveur.';
	@override String get catalogEpisodeInfo => 'Afficher le nombre d\'épisodes et la durée d\'exécution sur les fiches du catalogue';
	@override String get catalogEpisodeInfoDescription => 'Afficher le nombre d\'épisodes et la durée moyenne sur les affiches Découvrir.';
	@override String get title => 'Détails de l\'affiche';
	@override String get description => 'Affichez le titre, l\'année et la note IMDb sous les affiches dans Studio, Recherche, Découverte et Bibliothèques. Les notes IMDb manquantes restent masquées. Désactivez cette option pour les affiches contenant uniquement des illustrations.';
}

// Path: libraryPolish
class _Translations$libraryPolish$fr extends Translations$libraryPolish$en {
	_Translations$libraryPolish$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get compactTvNavigation => 'Navigation dans la bibliothèque compacte';
	@override String get compactTvNavigationDescription => 'Affichez les sections de la bibliothèque et parcourez les options dans un menu coulissant, laissant plus de place aux affiches.';
	@override String get openLibraryMenu => 'Ouvrir le menu de la bibliothèque';
	@override String get posterDetails => 'Détails de l\'affiche';
	@override String get showPosterDetails => 'Afficher les détails de l\'affiche · nom, année et IMDb';
	@override String get hidePosterDetails => 'Masquer les détails de l\'affiche';
	@override String get overview => 'Aperçu';
	@override String get refreshing => 'Bibliothèque rafraîchissante…';
	@override String get serverCollections => 'Toutes les collections sur ce serveur';
	@override String get serverPlaylists => 'Toutes les playlists vidéo sur ce serveur';
	@override String get libraryCollections => 'Collections dans cette bibliothèque';
	@override String get searchCollections => 'Rechercher des collections';
	@override String get searchPlaylists => 'Rechercher des listes de lecture';
	@override String get searchHint => 'Rechercher par nom';
	@override String get titleAscending => 'Titre A à Z';
	@override String get titleDescending => 'Titre Z-A';
	@override String get clearFilters => 'Effacer les filtres';
	@override String get playlistEmptyTitle => 'Vos soirées cinéma, dans votre commande';
	@override String get playlistEmptyHint => 'Ouvrez le menu Plus d\'un titre et choisissez Ajouter à la playlist pour créer votre première playlist.';
	@override String get noMatches => 'Aucun nom correspondant';
	@override String get indexing => 'Recherche dans le catalogue complet…';
}

// Path: showSchedule
class _Translations$showSchedule$fr extends Translations$showSchedule$en {
	_Translations$showSchedule$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get today => 'Aujourd\'hui';
	@override String get tomorrow => 'Demain';
	@override String get latestUpcoming => 'Derniers et à venir';
	@override String get latestEpisode => 'Dernier épisode';
	@override String get upcoming => 'À venir';
	@override String get inLibrary => 'Dans votre bibliothèque';
	@override String get notInLibrary => 'Pas dans votre bibliothèque';
	@override String get notYetAired => 'Pas encore diffusé';
	@override String episode({required Object number}) => 'Épisode ${number}';
	@override String get caughtUp => 'Vous êtes tous rattrapés';
	@override String get finished => 'Vous avez terminé cette série';
	@override String nextAirs({required Object date}) => 'Le prochain épisode est diffusé ${date}';
	@override String get watchBeginning => 'A regarder depuis le début';
	@override String get replay => 'Rejouer';
	@override String get playNext => 'Jouer ensuite';
}

// Path: awardsCatalog
class _Translations$awardsCatalog$fr extends Translations$awardsCatalog$en {
	_Translations$awardsCatalog$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get awards => 'Récompenses';
	@override String get customize => 'Personnaliser';
	@override String get chooseShelves => 'Personnaliser Découvrir';
	@override String get shelvesDescription => 'Choisissez les lignes que vous souhaitez sur Découvrir. Les lignes de récompenses affichent les gagnants de vos bibliothèques. Vos choix sont enregistrés pour ce profil.';
	@override String get restoreShelves => 'Restaurer les valeurs par défaut';
	@override String get charts => 'Graphiques IMDb';
	@override String get generalShelves => 'Populaire et tendance';
	@override String get saveShelvesFailed => 'Impossible d\'enregistrer vos choix Découvrir. Veuillez réessayer.';
	@override String get comedyActress => 'Actrice principale · Comédie';
	@override String get leadDramaActor => 'Acteur principal · Drame';
	@override String get leadDramaActress => 'Actrice principale · Drame';
	@override String get comedySupportingActor => 'Acteur dans un second rôle · Comédie';
	@override String get comedySupportingActress => 'Actrice dans un second rôle · Comédie';
	@override String get leadingPerformance => 'Ours d\'argent · Meilleure performance';
	@override String get globesComedySeries => 'Meilleure série télévisée · Comédie musicale ou comédie';
	@override String get limitedSupportingActor => 'Acteur dans un second rôle · Série limitée ou film';
	@override String get limitedSupportingActress => 'Actrice dans un second rôle · Série limitée ou film';
	@override String get berlinDocumentary => 'Prix du documentaire de la Berlinale';
	@override String get title => 'Prix et festivals';
	@override String get chooseCategory => 'Choisissez une catégorie de récompense';
	@override String get winners => 'Gagnants';
	@override String get nominees => 'Nominés';
	@override String get releaseDecade => 'Décennie de sortie';
	@override String get allYears => 'Toutes les années';
	@override String get loading => 'Chargement des titres de récompenses…';
	@override String get matching => 'Trouver ces titres dans vos bibliothèques…';
	@override String get unavailable => 'Les données sur les récompenses ne sont pas disponibles pour le moment. Essayer à nouveau.';
	@override String get empty => 'Aucun titre correspondant dans vos bibliothèques visibles pour cette catégorie.';
	@override String get coverage => 'L\'adhésion provient de Wikidata et peut être incomplète. Les catégories d\'acteurs et de réalisateurs présentent les films ou émissions pour lesquels ils ont été récompensés. Les années font référence à la sortie du titre, pas à la cérémonie.';
	@override String get picture => 'Meilleure image';
	@override String get film => 'Meilleur film';
	@override String get international => 'Meilleur long métrage international';
	@override String get internationalFilm => 'Meilleur film international';
	@override String get nonEnglishFilm => 'Meilleur film pas en langue anglaise';
	@override String get animated => 'Meilleur film d\'animation';
	@override String get animatedFilm => 'Meilleur film d\'animation';
	@override String get documentary => 'Meilleur long métrage documentaire';
	@override String get director => 'Meilleur réalisateur';
	@override String get actor => 'Meilleur acteur';
	@override String get actress => 'Meilleure actrice';
	@override String get supportingActor => 'Meilleur acteur dans un second rôle';
	@override String get supportingActress => 'Meilleure actrice dans un second rôle';
	@override String get originalScreenplay => 'Meilleur scénario original';
	@override String get adaptedScreenplay => 'Meilleur scénario adapté';
	@override String get screenplay => 'Meilleur scénario';
	@override String get cinematography => 'Meilleure cinématographie';
	@override String get editing => 'Meilleur montage';
	@override String get score => 'Meilleure musique originale';
	@override String get song => 'Meilleure chanson originale';
	@override String get sound => 'Meilleur son';
	@override String get effects => 'Meilleurs effets visuels';
	@override String get productionDesign => 'Meilleure conception de production';
	@override String get costume => 'Meilleure conception de costumes';
	@override String get makeup => 'Meilleur maquillage et coiffure';
	@override String get dramaSeries => 'Série dramatique exceptionnelle';
	@override String get comedySeries => 'Série comique exceptionnelle';
	@override String get limitedSeries => 'Série limitée exceptionnelle';
	@override String get animatedProgram => 'Programme d\'animation exceptionnel';
	@override String get comedyActor => 'Acteur principal · Comédie';
	@override String get limitedActor => 'Acteur principal · Série limitée ou film';
	@override String get limitedActress => 'Actrice principale · Série limitée ou film';
	@override String get limitedDirecting => 'Réalisation · Série limitée ou film';
	@override String get britishFilm => 'Meilleur film britannique';
	@override String get goldenBear => 'Ours d\'or';
	@override String get grandJury => 'Grand Prix du Jury';
	@override String get jury => 'Prix du Jury';
	@override String get teddy => 'Prix Teddy';
	@override String get goldenLion => 'Lion d\'or';
	@override String get volpiActor => 'Coupe Volpi · Meilleur acteur';
	@override String get volpiActress => 'Coupe Volpi · Meilleure actrice';
	@override String get queerLion => 'Lion étrange';
	@override String get dramaFilm => 'Meilleur film · Drame';
	@override String get comedyFilm => 'Meilleur film · Comédie musicale ou comédie';
	@override String get dramaActor => 'Meilleur acteur · Drame';
	@override String get dramaActress => 'Meilleure actrice · Drame';
	@override String get usDramatic => 'Grand Prix du Jury dramatique américain';
	@override String get documentaryJury => 'Grand Prix du Jury Documentaire';
	@override String get worldCinema => 'Grand Prix du Jury des Cinémas du Monde';
	@override String get dramaticAudience => 'Prix du public dramatique américain';
	@override String get usDirecting => 'Prix de la réalisation américaine';
	@override String get peopleChoice => 'Prix du public';
	@override String get canadianFilm => 'Meilleur film canadien';
	@override String get firstFeature => 'Meilleur premier long métrage';
	@override String get cassavetes => 'Prix John Cassavetes';
	@override String get scienceFiction => 'Meilleur film de science-fiction';
	@override String get fantasy => 'Meilleur film fantastique';
	@override String get horror => 'Meilleur film d\'horreur';
	@override String get action => 'Meilleur film d\'action ou d\'aventure';
	@override String get thriller => 'Meilleur film policier';
}

// Path: searchDiscovery
class _Translations$searchDiscovery$fr extends Translations$searchDiscovery$en {
	_Translations$searchDiscovery$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get suggestions => 'Quelque chose à regarder';
	@override String get collections => 'Prix et collections';
	@override String get collectionsHint => 'Les lauréats et les classements sélectionnés de vos bibliothèques';
	@override String get all => 'Toute découverte';
	@override String get awards => 'Prix ​​et palmarès';
}

// Path: lurokaPlayerDesign
class _Translations$lurokaPlayerDesign$fr extends Translations$lurokaPlayerDesign$en {
	_Translations$lurokaPlayerDesign$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get seeking => 'Rechercher un aperçu';
	@override String get keepWatching => 'Continuez à regarder';
	@override String get upNext => 'À suivre';
	@override String playingIn({required Object seconds}) => 'Lecture dans ${seconds} s';
}

// Path: lurokaWorkspace
class _Translations$lurokaWorkspace$fr extends Translations$lurokaWorkspace$en {
	_Translations$lurokaWorkspace$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get everyday => 'Quotidien';
	@override String get homeDiscovery => 'Accueil et découverte';
	@override String get librariesAccounts => 'Bibliothèques et comptes';
	@override String get profilesFamily => 'Profils et famille';
	@override String get thisDevice => 'Cet appareil';
	@override String get thisProfile => 'Ce profil';
	@override String get searchSettings => 'Paramètres de recherche';
	@override String get savedAutomatically => 'Les modifications sont enregistrées automatiquement. Tous les jours et Avancé modifient uniquement les commandes affichées.';
	@override String get audioSubtitles => 'Audio et sous-titres';
	@override String get audioDescription => 'Sortie sonore, volume et apparence des sous-titres. Les langues préférées sont définies par compte de serveur à l\'aide des préférences du compte une fois connecté.';
	@override String get pictureSound => 'Image et son';
	@override String get pictureDescription => 'Correspondance de fréquence d\'images, résolution, réglage HDR et Dolby Vision pour cet appareil.';
	@override String get engineDescription => 'Moteur de lecture, décodage, configuration personnalisée et règles de lecture avancées.';
	@override String get networkStreaming => 'Réseau et diffusion en continu';
	@override String get networkDescription => 'Qualité du streaming, préférences de codec de lecture directe et choix de bande passante.';
	@override String get homeOptions => 'Options de l’accueil';
	@override String get refreshHome => 'Actualiser l\'accueil et populaire maintenant';
	@override String get customizeHome => 'Personnaliser l’accueil';
	@override String get spotlight => 'À la une sur l’accueil';
	@override String get rotateSpotlight => 'Faites pivoter automatiquement les titres en vedette';
	@override String get rotateDescription => 'Les titres à la une changent lorsque l’accueil est inactif. Toute interaction interrompt la rotation. Parcourir les rangées, ouvrir une page ou quitter l’application la met en pause.';
	@override String get rotationInterval => 'Temps entre les titres présentés';
}

// Path: mobileFixes
class _Translations$mobileFixes$fr extends Translations$mobileFixes$en {
	_Translations$mobileFixes$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get connectionRecoveryHint => 'Serveur indisponible ? Gérez vos comptes ou connectez un autre serveur.';
}

// Path: downloadsRedesign
class _Translations$downloadsRedesign$fr extends Translations$downloadsRedesign$en {
	_Translations$downloadsRedesign$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get shelfSize => 'Articles par étagère';
	@override String get shelfSizeHint => 'Affichez 16, 32 ou 48 éléments dans les étagères Continuer à regarder et Recommandations. Les serveurs peuvent renvoyer moins de titres disponibles.';
	@override String get subtitle => 'Vos favoris, prêts pour le voyage.';
	@override String get transfers => 'Transferts';
	@override String get ready => 'Prêt hors ligne';
	@override String get active => 'Téléchargement';
	@override String get waiting => 'En attente';
	@override String get downloaded => 'Téléchargé';
	@override String get speed => 'Vitesse de téléchargement';
	@override String get notificationProgress => '{progress} · {networkSpeed} · {timeRemaining} restant';
}

// Path: kidsShelf
class _Translations$kidsShelf$fr extends Translations$kidsShelf$en {
	_Translations$kidsShelf$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get quietScenery => 'Paysage nocturne paisible';
	@override String get movieShelf => 'L\'heure du film';
	@override String get showShelf => 'Séries TV';
	@override String get aurora => 'Aurora';
	@override String get marquee => 'Chapiteau';
	@override String get electric => 'Électrique';
	@override String get midnight => 'Minuit';
	@override String get yourShelf => 'Votre étagère à cinéma';
	@override String get all => 'Tout';
	@override String get pickSomething => 'Que veux-tu regarder ?';
	@override String get atmosphere => 'Ambiance de l’accueil';
	@override String get atmosphereHint => 'Choisis les couleurs de l’accueil des enfants. La cabane dans l’arbre reste la même.';
	@override String get sunshine => 'Soleil';
	@override String get berry => 'Baie';
	@override String get mint => 'Menthe';
	@override String get sky => 'Ciel';
	@override String get atmospherePreview => 'Aperçu de l’accueil';
}

// Path: kidsHome
class _Translations$kidsHome$fr extends Translations$kidsHome$en {
	_Translations$kidsHome$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get everything => 'Pour toi';
	@override String get keepWatching => 'Continuez à regarder';
	@override String get emptyFilter => 'Rien ici encore. Essayez pour vous ou demandez à votre adulte d\'ajouter quelque chose que vous aimez.';
}

// Path: tvSettingsV2
class _Translations$tvSettingsV2$fr extends Translations$tvSettingsV2$en {
	_Translations$tvSettingsV2$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get watchingAppearance => 'Lecture et apparence';
	@override String get accountsSystem => 'Comptes et système';
	@override String get audioHint => 'Langue audio préférée, sortie audio et volume';
	@override String get backupHint => 'Créer ou restaurer une sauvegarde chiffrée';
	@override String get downloadsHint => 'Stockage et préférences de téléchargement';
	@override String get moreThemes => 'Plus de thèmes et de couleurs personnalisées';
	@override String get moreThemesHint => 'Ouvrez tous les préréglages disponibles et les options de thème personnalisé.';
	@override String get previewLive => 'Aperçu en direct';
	@override String get previewIllustration => 'Exemple d\'aperçu';
	@override String previewShelfCount({required Object count}) => 'Jusqu\'à ${count} articles par étagère';
	@override String get simple => 'Simple';
	@override String get homeNavigation => 'Accueil et navigation';
	@override String get libraryCards => 'Bibliothèque et cartes';
	@override String get accountsLibraries => 'Comptes et bibliothèques';
	@override String get profilesFamily => 'Profils et famille';
	@override String get aboutSupport => 'À propos et assistance';
	@override String get playback => 'Lecture';
	@override String get homeHint => 'Choisissez ce qui apparaît sur l\'accueil et dans la navigation.';
	@override String get libraryHint => 'Ajustez la taille des affiches, les étiquettes et les indicateurs surveillés.';
	@override String get advancedPlayback => 'Moteur de lecteur et streaming';
	@override String get advancedPlaybackHint => 'Lecteur, sortie vidéo, streaming et choix de lecture avancés.';
	@override String get advancedTools => 'Diagnostics et sauvegardes';
	@override String get advancedToolsHint => 'Journaux, dépannage, sauvegarde et réinitialisation des paramètres.';
	@override String get themePreview => 'Aperçu du thème';
	@override String get libraryPreview => 'Aperçu de la bibliothèque';
	@override String get homePreview => 'Aperçu de la maison';
	@override String get homePreviewStyle => 'Style de l’aperçu sur l’accueil';
	@override String get subtitlePreview => 'Aperçu des sous-titres';
	@override String get subtitleSample => 'Vos sous-titres ressembleront à ceci.';
	@override String get previewPlaceholder => 'Votre œuvre apparaît ici';
	@override String get posterSize => 'Taille de l\'affiche';
	@override String get serverRecommendations => 'Recommandations d\'accueil de votre serveur';
	@override String get tvLayout => 'Utiliser la disposition TV';
	@override String get hardwareDecode => 'Utiliser le décodage vidéo matériel';
	@override String get serverNames => 'Afficher les noms de serveur sur les lignes d\'accueil';
	@override String get settingsSaved => 'Les modifications sont enregistrées automatiquement.';
	@override String get morePlayback => 'Lecture avancée';
	@override String get screenDisplay => 'Image et son';
	@override String get engine => 'Moteur de lecteur';
	@override String get network => 'Streaming et réseau';
	@override String get performance => 'Performances';
	@override String get simpleAudio => 'Langues et apparence des sous-titres';
}

// Path: settingsRedesign
class _Translations$settingsRedesign$fr extends Translations$settingsRedesign$en {
	_Translations$settingsRedesign$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get themeEffects => 'Thème et effets';
	@override String get libraryLayout => 'Disposition de la bibliothèque';
	@override String get posterInformation => 'Informations sur l\'affiche';
	@override String get libraryBehavior => 'Comportement de la bibliothèque';
	@override String get appearanceHint => 'Personnalisez l\'apparence, la disposition et le comportement de Luroka.';
	@override String get livePreview => 'Aperçu en direct';
	@override String get previewHint => 'Voyez à quoi ressemblera votre bibliothèque avec les paramètres actuels.';
	@override String get showLiveTv => 'Afficher la télévision en direct';
	@override String get showLiveTvHint => 'Afficher Live TV dans la navigation lorsqu\'un serveur connecté le prend en charge. Cela ne change pas votre serveur.';
	@override String get aboutTagline => 'Vos médias. Votre espace.';
	@override String get aboutDescription => 'Luroka rassemble vos bibliothèques Plex, Jellyfin et Emby dans un lecteur cinématique pour téléphones, téléviseurs et ordinateurs de bureau.';
	@override String get aboutFeatures => 'Parcourez vos bibliothèques, reprenez des films et des émissions, personnalisez vos profils, profitez de téléchargements et regardez-les ensemble. La télévision en direct est disponible avec un serveur compatible.';
	@override String get services => 'Connectez votre monde';
	@override String get updateSource => 'Source de mise à jour';
	@override String get updateSourceHint => 'Adresse HTTPS de votre flux de version Luroka. Votre distributeur peut le préconfigurer dans l\'application.';
	@override String get updateNotConfigured => 'Les mises à jour automatiques ne sont pas configurées pour cette version.';
	@override String get downloadInstall => 'Télécharger et installer';
	@override String get installUpdate => 'Installer la mise à jour';
	@override String get downloading => 'Téléchargement de la mise à jour…';
	@override String get downloadFailed => 'Impossible de télécharger ou de vérifier la mise à jour. Veuillez réessayer.';
	@override String get installPermission => 'Autorisez Luroka à installer les mises à jour dans les paramètres Android, puis revenez et sélectionnez Installer la mise à jour.';
	@override String get updateReady => 'Téléchargement vérifié. Prêt à installer.';
	@override String get releaseNotes => 'Notes de version';
	@override String get invalidFeed => 'Saisissez une adresse de flux de mise à jour HTTPS valide.';
}

// Path: onboarding
class _Translations$onboarding$fr extends Translations$onboarding$en {
	_Translations$onboarding$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get privateQr => 'Code QR privé de Luroka';
	@override String get serverType => 'Type de serveur';
	@override String get signInAndSend => 'Se connecter et envoyer';
	@override String get connectionSent => 'Connexion envoyée. Terminez la configuration sur votre téléviseur.';
	@override String get usePhoneServer => 'Utiliser un serveur de ce téléphone';
	@override String get tvSession => 'Saisissez votre mot de passe pour créer une session distincte sur le téléviseur.';
	@override String get chooseLibraries => 'Choisir les bibliothèques';
	@override String get deferAll => 'Si vous choisissez plus tard, les bibliothèques accessibles seront visibles, sauf celles qui sont masquées.';
	@override String get deferSelection => 'Si vous choisissez plus tard, les nouvelles bibliothèques ne seront pas ajoutées automatiquement à votre sélection enregistrée.';
	@override String get scanHint => 'Scannez un code QR avec Luroka sur votre téléphone.';
	@override String nearbyHint({required Object product}) => 'Recherchez des serveurs ${product} sur votre réseau.';
	@override String get manualHint => 'Saisissez une URL ou une adresse IP.';
	@override String get displaySound => 'Affichage et son';
	@override String get sideMenu => 'Afficher le menu latéral';
	@override String progress({required Object step, required Object total}) => 'Étape ${step} sur ${total}';
	@override String get restoreBackup => 'Restaurer une sauvegarde';
	@override String get method => 'Comment souhaitez-vous vous connecter ?';
	@override String get nearby => 'Chercher un serveur local';
	@override String get noNearby => 'Aucun serveur à proximité.';
	@override String get removeServer => 'Retirer le serveur';
	@override String get removeTitle => 'Retirer le serveur ?';
	@override String removeMessage({required Object server, required Object profile}) => 'Retirer ${server} du profil ${profile} ? Les téléchargements de ce profil depuis ce serveur peuvent aussi être supprimés. Les autres profils conservent leur accès.';
	@override String get newServer => 'Nouvelle connexion';
	@override String get connectStep => '01 · Connectez-vous';
	@override String get connectTitle => 'Bienvenue à Luroka';
	@override String get connectHint => 'Choisissez un serveur multimédia pour commencer.';
	@override String get serverAddressHint => 'Entrez l\'adresse de votre serveur ou choisissez un serveur trouvé sur votre réseau.';
	@override String get serverSignInHint => 'Utilisez le nom d\'utilisateur et le mot de passe de votre serveur pour connecter vos bibliothèques.';
	@override String get serverAddressTitle => 'Adresse du serveur';
	@override String get serverAccountTitle => 'Votre compte serveur';
	@override String get plexHomeTitle => 'Choisissez votre utilisateur Plex Home';
	@override String get plexHomeHint => 'Sélectionnez l\'utilisateur Plex dont vous souhaitez utiliser les bibliothèques. Vous configurerez ensuite votre profil Luroka.';
	@override String get chooseService => 'Choisissez votre prestation';
	@override String get profileStep => '02 · Votre profil';
	@override String get profileTitle => 'Créez votre profil';
	@override String get profileHint => 'Choisissez un nom et un avatar pour votre profil Luroka. Votre compte connecté reste le même.';
	@override String get readyStep => '03 · Prêt à regarder';
	@override String get readyTitle => 'Un peu plus toi.';
	@override String get readyHint => 'Rassemblez vos services ou faites de la place à quelqu\'un d\'autre. Vous pourrez toujours le faire plus tard.';
	@override String get addService => 'Connecter un autre service';
	@override String get editProfile => 'Modifiez votre nom et votre avatar';
	@override String get connected => 'Connecté et prêt';
	@override String get backToProfile => 'Retour à votre profil';
	@override String get showOtherPlexHome => 'Afficher les autres membres de la maison Plex';
	@override String get showOtherPlexHomeHint => 'Désactivé par défaut. Vos profils Luroka et les membres Plex Home que vous avez utilisés restent visibles. Allumez pour choisir quelqu\'un d\'autre.';
}

// Path: household
class _Translations$household$fr extends Translations$household$en {
	_Translations$household$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Votre foyer Luroka';
	@override String get welcome => 'Personnalisez Luroka';
	@override String get welcomeHint => 'Votre premier compte est connecté. Personnalisez votre profil ou ajoutez quelqu\'un d\'autre avant de commencer à regarder.';
	@override String get profiles => 'Profils et foyer';
	@override String get manageHint => 'Ajoutez des personnes, modifiez des images et gérez les connexions de chaque profil.';
	@override String get addProfile => 'Ajouter le profil Luroka';
	@override String get addHint => 'Chaque personne peut connecter son propre identifiant Plex, Emby ou Jellyfin. Seules les connexions ajoutées à leur profil apparaissent pour eux.';
	@override String get sharedHint => 'La réutilisation de la connexion d’un autre profil partage le statut de surveillance et la progression de la lecture de cet utilisateur du serveur. Choisissez une connexion distincte pour un historique de visualisation indépendant.';
	@override String get personalise => 'Personnaliser le profil';
	@override String get changePicture => 'Changer la photo de profil';
	@override String get pictureHint => 'Choisissez un avatar Luroka ou une photo. Cela modifie l\'image sur cet appareil uniquement ; votre compte serveur n\'est pas touché.';
	@override String get serverPicture => 'Utiliser l\'image/les initiales du serveur';
	@override String get choosePhoto => 'Choisissez une photo';
	@override String get photoHint => 'JPEG, PNG ou autre image prise en charge, jusqu\'à 10 Mo. Les photos sont redimensionnées et stockées sur cet appareil.';
	@override String get pictureSaved => 'Photo de profil mise à jour';
	@override String get pictureFailed => 'Impossible de mettre à jour la photo de profil. Essayez une image prise en charge jusqu\'à 10 Mo.';
	@override String get saveFailed => 'Impossible d\'enregistrer les paramètres de profil. Veuillez réessayer.';
	@override String get startWatching => 'Commencez à regarder';
	@override String get manageProfiles => 'Gérer ou changer de profil';
	@override String get addLater => 'Vous pouvez ajouter plus de personnes ultérieurement dans Paramètres → Profils et foyer.';
	@override String get connectionRequired => 'Ajoutez une connexion au serveur pour terminer la configuration de ce profil.';
	@override String get mountain => 'Montagne';
	@override String get orbit => 'Explorateur';
	@override String get waves => 'Océan';
	@override String get blossom => 'Fleur';
	@override String get lightning => 'Foudre';
	@override String get moon => 'Lune';
	@override String get avatarGallery => 'Choisissez un avatar';
	@override String get avatarIllustrationHint => 'Portraits originaux illustrés, enfants et amis des animaux';
	@override String get avatarPortraitSunrise => 'Portrait au lever du soleil';
	@override String get avatarPortraitMeadow => 'Portrait de prairie';
	@override String get avatarPortraitBerry => 'Portrait de baies';
	@override String get avatarPortraitGolden => 'Portrait doré';
	@override String get avatarPortraitIndigo => 'Portrait indigo';
	@override String get avatarPortraitOcean => 'Portrait d\'océan';
	@override String get avatarKidArtist => 'Petit artiste';
	@override String get avatarKidSkater => 'Petit patineur';
	@override String get avatarCat => 'Chat curieux';
	@override String get avatarDog => 'Chien heureux';
	@override String get avatarPanda => 'Panda';
	@override String get avatarOwl => 'Chouette';
	@override String get avatarFox => 'Renard';
	@override String get avatarDinosaur => 'Dinosaure';
	@override String get avatarRobot => 'Robots';
}

// Path: detailComposition
class _Translations$detailComposition$fr extends Translations$detailComposition$en {
	_Translations$detailComposition$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get startOver => 'Recommencer';
	@override String get seriesCast => 'Casting de la série';
	@override String get streamingQuality => 'Qualité du streaming…';
	@override String get trailer => 'Bande-annonce';
	@override String get manageMedia => 'Gérer les médias…';
	@override String get playbackOptions => 'Options de lecture…';
	@override String get moreActions => 'Plus de propositions';
	@override String get watched => 'Regardé';
	@override String get unwatched => 'Non surveillé';
	@override String endsAt({required Object time}) => 'Se termine à ${time}';
	@override String get automatic => 'Automatique';
	@override String get usePreferences => 'Utilisez vos préférences de lecture';
	@override String get mediaInformation => 'Informations médias';
	@override String get fullFileInformation => 'Informations complètes sur le dossier';
	@override String get castAndCrew => 'Casting et équipe';
}

// Path: kids
class _Translations$kids$fr extends Translations$kids$en {
	_Translations$kids$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get serverAccount => 'Serveur et compte';
	@override String get serverAccountHint => 'Choisissez d’où proviennent les films et séries de ce profil.';
	@override String get useCurrentAccount => 'Utiliser mon compte actuel';
	@override String get currentAccountHint => 'La progression de lecture peut être partagée avec votre profil.';
	@override String get differentAccountHint => 'Connectez-vous ou choisissez une connexion enregistrée à l’étape suivante.';
	@override String get continueToConnection => 'Passer à la connexion';
	@override String get createProfile => 'Créer le profil';
	@override String get manageConnections => 'Gérer les connexions';
	@override String get approvedOnly => 'Titres approuvés uniquement';
	@override String get approvedOnlyHint => 'Ouvrez un film ou une série et choisissez Plus → Approuver pour les enfants. Les règles d’âge et de bibliothèque s’appliquent toujours. Les nouveaux titres des listes ne sont pas approuvés automatiquement.';
	@override String get approvedTitles => 'Titres approuvés';
	@override String get approveForKids => 'Approuver pour les enfants';
	@override String get watchAgain => 'Revoir';
	@override String get myFavorites => 'Mes favoris';
	@override String get newEpisodesOfMyShows => 'Nouveaux épisodes de mes séries';
	@override String get parentList => 'Liste MDBList choisie par un parent';
	@override String get parentListHint => 'Choisissez une liste pour l’accueil enfant. Seuls les titres autorisés pour ce profil peuvent apparaître.';
	@override String get allLibrariesHint => 'Les nouvelles bibliothèques de films et de séries seront également incluses. Désactivez cette option pour choisir des bibliothèques précises.';
	@override String get appearanceSection => 'Apparence';
	@override String get disableParentPin => 'Désactiver le code PIN parental';
	@override String get disableParentPinConfirm => 'Désactiver le code PIN parental pour tous les profils enfants ? Les enfants pourront passer à des profils non protégés et contourner les limites de temps d’écran. Les codes PIN des profils resteront actifs.';
	@override String get discardAction => 'Abandonner les modifications';
	@override String get discardMessage => 'Vos modifications n’ont pas été enregistrées.';
	@override String get discardTitle => 'Abandonner les modifications ?';
	@override String get editorTitle => 'Paramètres du profil enfant';
	@override String libraryCount({required Object count}) => 'Bibliothèques sélectionnées : ${count}';
	@override String get moreSection => 'Plus';
	@override String get pinChoice => 'Utiliser un code PIN parental';
	@override String get pinChoiceHint => 'Recommandé. Sans code PIN parental, les enfants peuvent passer à des profils non protégés et modifier les paramètres enfants. Ils peuvent contourner les limites de temps d’écran en changeant de profil.';
	@override String get pinDifference => 'Un code PIN parental protège les paramètres enfants. Un code PIN de profil protège un profil individuel. L’obligation du code PIN parental pour quitter le profil enfant se règle séparément.';
	@override String get pinDisabledWarning => 'Sans code PIN parental, les enfants peuvent quitter le profil enfant et accéder à des profils non protégés. Ils peuvent contourner les limites de temps d’écran en changeant de profil. Les codes PIN individuels restent actifs.';
	@override String get profileSection => 'Profil';
	@override String get timeLimitNoPinHint => 'Changez de profil pour gérer le temps d’écran. Sans code PIN parental, tout le monde peut passer à un profil non protégé.';
	@override String get watchSection => 'Ce qu’ils peuvent regarder';
	@override String get timeLimits => 'Limites de temps d\'écran';
	@override String get dailyWatchLimit => 'Durée de visionnage quotidienne';
	@override String get dailyWatchLimitHint => 'Limite la lecture vidéo sur cet appareil chaque jour.';
	@override String get noTimeLimit => 'Aucune limite';
	@override String minutesLimit({required Object minutes}) => '${minutes} minutes';
	@override String get bedtime => 'L\'heure du coucher';
	@override String get bedtimeHint => 'Le code PIN parental est nécessaire pour utiliser ce profil pendant ces heures.';
	@override String get bedtimeStart => 'L\'heure du coucher commence';
	@override String get bedtimeEnd => 'L\'heure du coucher se termine';
	@override String get timeLimitReached => 'Le temps de visionnage est terminé pour aujourd\'hui';
	@override String get bedtimeReached => 'C\'est l\'heure du coucher';
	@override String get timeLimitParentHint => 'Demandez à un parent de saisir son PIN pour continuer cette session.';
	@override String get parentUnlock => 'Déverrouillage parental';
	@override String get backupProfile => 'Sauvegarder le profil des enfants';
	@override String get backupExplain => 'Sauvegardez le nom enregistré, le caractère, les restrictions, l’apparence et les exclusions de visualisation locale de ce profil. Les codes PIN parents, les connexions au serveur, les téléchargements et la progression de la lecture sur le serveur ne sont pas inclus.';
	@override String get saveBackupFile => 'Enregistrer le fichier de sauvegarde';
	@override String get copyBackup => 'Copier le texte de sauvegarde';
	@override String backupSaved({required Object path}) => 'Sauvegarde du profil des enfants enregistrée dans ${path}';
	@override String get backupCopied => 'Sauvegarde du profil des enfants copiée';
	@override String get backupFailed => 'Impossible d\'enregistrer la sauvegarde du profil des enfants. Veuillez réessayer.';
	@override String get restoreProfile => 'Restaurer le profil des enfants';
	@override String get chooseBackupFile => 'Choisissez le fichier de sauvegarde';
	@override String get pasteBackup => 'Coller le texte de sauvegarde';
	@override String get backupText => 'Sauvegarde du profil des enfants JSON';
	@override String get pasteFromClipboard => 'Coller depuis le presse-papiers';
	@override String get restoreReview => 'Vérifiez ces paramètres restaurés, puis enregistrez pour créer un nouveau profil d\'enfant en utilisant vos connexions serveur actuelles. Les profils existants ne sont pas écrasés. Les sélections de bibliothèques et les exclusions d\'affichage correspondent uniquement aux mêmes ID de serveur/bibliothèque.';
	@override String get restoreInvalid => 'Il ne s\'agit pas d\'une sauvegarde de profil d\'enfant prise en charge valide. Choisissez une sauvegarde JSON du profil pour enfants Luroka.';
	@override String get deleteProfile => 'Supprimer le profil des enfants';
	@override String deleteExplain({required Object name}) => 'Supprimer ${name} de Luroka ? Leurs paramètres locaux, téléchargements et exclusions de visualisation seront supprimés. Votre compte serveur et votre historique côté serveur resteront. Créez d\'abord une sauvegarde si vous souhaitez restaurer le profil ultérieurement.';
	@override String get profileDeleted => 'Profil des enfants supprimé';
	@override String get allowedLibraries => 'Bibliothèques autorisées';
	@override String get unavailableLibrary => 'Bibliothèque précédemment sélectionnée (actuellement indisponible)';
	@override String get allLibraries => 'Autoriser toutes les bibliothèques de films et de séries télévisées connectées';
	@override String get librariesExplain => 'Désactivez cette option pour choisir des bibliothèques spécifiques. Les règles d\'âge et d\'animation s\'appliquent toujours dans les bibliothèques sélectionnées. Les nouvelles bibliothèques ne sont pas ajoutées automatiquement lors de l\'utilisation d\'une sélection.';
	@override String get librariesUnavailable => 'Aucune bibliothèque de films ou de télévision n\'est chargée. Connectez-vous au serveur et ouvrez les bibliothèques, puis revenez ici pour choisir.';
	@override String get noLibrariesSelected => 'Aucune bibliothèque sélectionnée : cet enfant ne verra aucun titre.';
	@override String get animationOnly => 'Animation uniquement';
	@override String get animationExplain => 'Affichez uniquement les titres étiquetés avec le genre Animation sur votre serveur. Cela ne remplace pas la limite d\'âge : l\'animation peut également être destinée aux adultes. Les métadonnées de genre manquantes sont masquées.';
	@override String get allowUnrated => 'Autoriser les titres sans limite d\'âge';
	@override String get unratedExplain => 'Désactivé par défaut. Lorsqu\'elles sont activées, des classifications manquantes ou non classées peuvent apparaître si la bibliothèque et les règles d\'animation le permettent. Leur adéquation ne peut pas être vérifiée par l’âge. Les classements connus au-dessus de la limite d’âge et les classements non reconnus restent masqués.';
	@override String get whoIsWatching => 'Qui regarde ?';
	@override String get chooseAdventure => 'Un petit monde de grandes aventures.';
	@override String get chooseProfile => 'Choisissez votre espace. Faites-en une soirée cinéma.';
	@override String welcome({required Object name}) => 'Bonjour, ${name} !';
	@override String welcomeOlder({required Object name}) => 'Votre prochaine grande histoire, ${name}.';
	@override String get homeSubtitle => 'De grandes aventures. Petites découvertes. Tout pour toi.';
	@override String get homeSubtitleOlder => 'Trouvez un nouveau favori. Reprenez là où vous vous êtes arrêté.';
	@override String get featured => 'La grande aventure d\'aujourd\'hui';
	@override String get featuredOlder => 'Sous les projecteurs';
	@override String get moreInfo => 'Plus d\'informations';
	@override String get movies => 'Films';
	@override String get shows => 'Séries TV';
	@override String get profiles => 'Profils';
	@override String get adultBadge => 'Adultes';
	@override String get avatar => 'Choisissez votre personnage';
	@override String get avatarExplorer => 'Explorateur de l\'espace';
	@override String get avatarFox => 'Renard';
	@override String get avatarDinosaur => 'Dinosaure';
	@override String get avatarRobot => 'Robots';
	@override String get avatarChildArtist => 'Petit artiste';
	@override String get avatarChildSkater => 'Petit patineur';
	@override String get avatarSunrisePerson => 'Portrait au lever du soleil';
	@override String get avatarOceanPerson => 'Portrait d\'océan';
	@override String get avatarCat => 'Chat curieux';
	@override String get avatarDog => 'Chien heureux';
	@override String get avatarPanda => 'Panda';
	@override String get avatarOwl => 'Chouette';
	@override String get avatarBear => 'Ours';
	@override String get continueAdventure => 'Continuez l\'aventure';
	@override String get freshStories => 'De nouvelles histoires à découvrir';
	@override String get yourMovies => 'Favoris du cinéma';
	@override String get yourShows => 'Encore un épisode';
	@override String get emptyHint => 'De nouvelles aventures apparaîtront ici lorsque votre serveur disposera de titres avec une classification d\'âge autorisée.';
	@override String get title => 'Luroka pour enfants';
	@override String get addProfile => 'Ajouter un profil d\'enfant';
	@override String get parentalControls => 'Contrôle parental';
	@override String get parentPin => 'Code PIN parental';
	@override String get setParentPin => 'Définir le code PIN parental';
	@override String get changeParentPin => 'Modifier le code PIN parental';
	@override String get pinExplain => 'Ce code PIN protège les profils adultes et le contrôle parental sur cet appareil.';
	@override String get name => 'Nom de l\'enfant';
	@override String get ageGroup => 'Classe d\'âge autorisée';
	@override String get allAges => 'Tous âges · G, TV-Y, TV-G, U';
	@override String get age7 => 'Jusqu\'à 7 · également PG, TV-PG, TV-Y7';
	@override String get age12 => 'Jusqu\'à 12 · également 12 et 12A';
	@override String get age16 => 'Jusqu\'à 16 · également PG-13, TV-14, 15 et 16';
	@override String get ratingExplain => 'Les titres dépassant la limite d’âge et les classifications non reconnues sont masqués. Les titres sans note sont masqués, sauf si vous les autorisez ci-dessous. Les épisodes non classés peuvent hériter d\'une classification de série approuvée. Les notes dépendent des métadonnées de votre serveur.';
	@override String get theme => 'Apparition des enfants';
	@override String get themeExplain => 'Utilisez un thème coloré lorsque ce profil est actif.';
	@override String get sharedLogin => 'Utilise votre connexion au serveur existante. La progression et le statut surveillé des Plex/Emby restent partagés. Les restrictions et les profils des enfants sont stockés sur cet appareil.';
	@override String get hideWatched => 'Masquer le visionnage des enfants dans mon programme Continuer à regarder';
	@override String get hideExplain => 'Masquez les films et les séries entières diffusés par les profils d\'enfants sur cet appareil. Cela ne les supprime pas de votre bibliothèque et ne modifie pas l\'historique du serveur.';
	@override String get clearHistory => 'Réinitialiser les exclusions de visionnage pour les enfants';
	@override String get historyReset => 'Réinitialisation des exclusions de visionnage pour les enfants';
	@override String get blocked => 'Ce titre n\'est pas disponible dans ce profil d\'enfant.';
	@override String get switchProfile => 'Changer de profil';
	@override String get manageFromAdult => 'Passez à un profil adulte pour gérer les paramètres.';
	@override String get noConnections => 'Connectez un serveur à votre profil adulte avant d\'ajouter un profil enfant.';
	@override String get created => 'Profil enfant créé';
	@override String get updated => 'Profil des enfants mis à jour';
	@override String get saveFailed => 'Impossible d\'enregistrer le contrôle parental. Veuillez réessayer.';
	@override String get kidsBadge => 'Enfants';
}

// Path: lurokaDiscovery
class _Translations$lurokaDiscovery$fr extends Translations$lurokaDiscovery$en {
	_Translations$lurokaDiscovery$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get setupIntro => 'Découvrir fonctionne sans compte. Connectez TMDb pour voir les tendances de la semaine.';
	@override String get enterKeyManually => 'Saisir la clé manuellement';
	@override String get keyHelp => 'Utilisez une clé API ou un jeton d’accès en lecture de themoviedb.org/settings/api. Il est enregistré sur cet appareil.';
	@override String get title => 'Découvrir';
	@override String get chooseLibraryHint => 'Choisissez une bibliothèque à explorer';
	@override String get chooseCopyHint => 'Disponible dans plusieurs bibliothèques. Choisissez votre copie préférée.';
	@override String get weeklyMovies => 'Films tendances cette semaine · TMDb';
	@override String get weeklyShows => 'Émissions tendances cette semaine · TMDb';
	@override String get weeklyLibrary => 'Tendance cette semaine · Dans votre bibliothèque';
	@override String get popularLibrary => 'Populaire actuellement · Dans votre bibliothèque · Cinemeta';
	@override String get publicFeedError => 'La découverte Cinemeta n\'est pas disponible. Veuillez réessayer.';
	@override String get oscars => 'Oscars · Gagnants du meilleur film';
	@override String get imdb100 => 'IMDb Top 100 des films · Instantané de septembre 2026';
	@override String get imdbTv100 => 'IMDb Top 100 des émissions · Instantané de septembre 2026';
	@override String get emmyComedy => 'Emmys · Gagnants des séries comiques · 1971-2026';
	@override String get emmys => 'Emmys · Gagnants des séries dramatiques · 1966-2026';
	@override String get bafta => 'BAFTA · Gagnants du meilleur film';
	@override String get cannes => 'Cannes · Palme d\'Or';
	@override String get awardsNote => 'Les collections de récompenses comprennent l\'Oscar du meilleur film historique, les lauréats des Emmy dramatiques/comédies et les sélections élargies des BAFTA/Cannes. Les titres gagnants répétés apparaissent une fois. L\'adhésion utilise des historiques de catégories de récompenses et des faits Wikidata. Les listes des 100 meilleurs films/émissions IMDb conservent les instantanés des graphiques de septembre 2026 à partir de mmdju/imdb-top250-api. Seules les correspondances dans vos bibliothèques en ligne visibles apparaissent ; la taille de la collection dépend de la disponibilité de la bibliothèque.';
	@override String get attribution => 'Les listes de popularité publiques, les métadonnées et les classements IMDb sont fournis par Cinemeta ; ses listes populaires ne sont pas des graphiques de visualisation hebdomadaires. Ce produit utilise le TMDB API mais n\'est ni approuvé ni certifié par TMDB. Les tendances hebdomadaires optionnelles TMDb reflètent l\'intérêt pour TMDb, et non l\'affichage des chiffres. Les partitions conservent leurs étiquettes de source.';
	@override String get tmdbSettings => 'Sources de découverte';
	@override String get setupDescription => 'La découverte Cinemeta fonctionne immédiatement sans compte : films et émissions populaires, classements IMDb et lauréats. Connectez éventuellement TMDb pour les tendances hebdomadaires à l\'aide d\'une clé API ou d\'un jeton d\'accès en lecture API depuis themovedb.org/settings/api. Votre identifiant est stocké sur cet appareil.';
	@override String get apiKey => 'Clé TMDb API/jeton d\'accès en lecture';
	@override String get connect => 'Connectez TMDb';
	@override String get connecting => 'Connexion…';
	@override String get connected => 'TMDb connecté · Tendances hebdomadaires et récompenses activées';
	@override String get builtInKeyNote => 'Fonctionnant sur la clé partagée intégrée Luroka de Luroka. Ajoutez votre propre clé gratuite ci-dessous pour des limites de débit dédiées et un contrôle total.';
	@override String get disconnect => 'Déconnecter TMDb';
	@override String get invalidKey => 'Impossible de valider TMDb. Vérifiez vos informations d\'identification et votre connexion Internet.';
	@override String get feedError => 'La découverte TMDb n\'est pas disponible. Veuillez réessayer.';
	@override String get allTitles => 'Tous les titres';
	@override String get available => 'Dans votre bibliothèque';
	@override String get checking => 'Vérification de vos bibliothèques…';
	@override String get availabilityUnknown => 'Certaines bibliothèques n\'ont pas pu être vérifiées. Essayez de rafraîchir.';
	@override String get noAvailable => 'Aucun titre correspondant trouvé dans les bibliothèques vérifiées.';
	@override String get sourceInfo => 'Tendances hebdomadaires et lauréats sélectionnés · TMDb';
	@override String get configure => 'Paramètres de découverte';
	@override String get filterOwned => 'Dans mes bibliothèques';
	@override String get statusRetry => 'Impossible de vérifier Seerr · Réessayer';
}

// Path: app
class _Translations$app$fr extends Translations$app$en {
	_Translations$app$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Luroka';
}

// Path: appIcon
class _Translations$appIcon$fr extends Translations$appIcon$en {
	_Translations$appIcon$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Icône de l\'application';
	@override String get defaultIcon => 'Par défaut';
	@override String get current => 'Icône actuelle';
	@override String get locked => 'Avantage de supporter';
	@override String get lockedHint => 'Les icônes alternatives sont un avantage des supporters.';
	@override String get changeFailed => 'Impossible de changer l\'icône de l\'application';
	@override String get launcherHint => 'La nouvelle icône apparaît sur votre écran d\'accueil une fois que vous quittez Luroka.';
	@override String get tvLauncherHint => 'La nouvelle bannière apparaît une fois que vous quittez Luroka. Android TV peut continuer à afficher l\'ancien jusqu\'au redémarrage du téléviseur.';
	@override late final _Translations$appIcon$names$fr names = _Translations$appIcon$names$fr._(_root);
}

// Path: auth
class _Translations$auth$fr extends Translations$auth$en {
	_Translations$auth$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get plexQrSignIn => 'Se connecter à Plex avec un code QR';
	@override String get setUpWithPhone => 'Configurer avec le téléphone';
	@override String get loadingRestoredData => 'Chargement de vos profils et connexions restaurés…';
	@override String get loadingRestoredDataFailed => 'Impossible de charger les données restaurées. Réessayez ou rouvrez Luroka.';
	@override String get connectTv => 'Connecter une télévision';
	@override String get restoreEncryptedBackup => 'Restaurer une sauvegarde chiffrée';
	@override String get restoreCloudBackup => 'Restaurer une sauvegarde cloud';
	@override String get saveEncryptedBackup => 'Enregistrer la sauvegarde chiffrée';
	@override String get backupSaved => 'Sauvegarde enregistrée';
	@override String get createEncryptedBackup => 'Créer une sauvegarde chiffrée';
	@override String get confirmBackupPassword => 'Confirmer le mot de passe';
	@override String get enterBackupPassword => 'Saisissez un mot de passe.';
	@override String get confirmBackupPasswordError => 'Saisissez un mot de passe et confirmez-le.';
	@override String get restoreBackupAction => 'Restaurer';
	@override String get backupCreateInstructions => 'Inclut les profils, les identifiants des serveurs et les données de visionnage locales. Gardez le mot de passe en lieu sûr ; il est nécessaire à la restauration.';
	@override String get backupRestoreInstructions => 'Saisissez le mot de passe ou le code de récupération cloud utilisé pour créer cette sauvegarde. La restauration nécessite une base de profils vide.';
	@override String get backupCreateFailed => 'Impossible de créer la sauvegarde chiffrée.';
	@override String get backupRestoreFailed => 'Impossible de restaurer cette sauvegarde. Vérifiez le mot de passe et utilisez une installation vide.';
	@override String get recoveryCodeStep => 'Étape 2 sur 3 : Enregistrez votre code de récupération';
	@override String get backupNotUploaded => 'Pas encore envoyé. Terminez l’étape 3 et attendez la confirmation de création de la sauvegarde cloud avant de la restaurer.';
	@override String get recoveryCodeSavedContinue => 'J’ai enregistré mon code — continuer';
	@override String get recoveryCodeSaveFile => 'Enregistrer le code dans un fichier';
	@override String get recoveryCodeShowQr => 'Afficher le code QR';
	@override String get recoveryCodeHideQr => 'Masquer le code QR';
	@override String get recoveryCopied => 'Code de récupération copié. Enregistrez-le dans un endroit privé.';
	@override String get recoveryCopyFailed => 'Impossible de copier le code de récupération.';
	@override String get recoverySaveDialog => 'Enregistrer le code de récupération en privé';
	@override String get recoverySaved => 'Code de récupération enregistré. Gardez le fichier privé.';
	@override String get recoverySaveFailed => 'Impossible d’enregistrer le code de récupération. Essayez plutôt de le copier.';
	@override String get cloudRestoreApplyFailed => 'La sauvegarde a été téléchargée, mais n’a pas pu être restaurée sur cet appareil. Réessayez ou contactez l’assistance.';
	@override String get cloudBackupNotFound => 'Aucune sauvegarde cloud ne correspond à ce code. Sur l’appareil d’origine, terminez l’étape 3 et attendez la confirmation de création de la sauvegarde. Vérifiez que vous utilisez le code enregistré pour cette sauvegarde ; elle a aussi pu expirer ou être supprimée.';
	@override String get cloudBackupConnectionFailed => 'Impossible de se connecter au service de sauvegarde. Vérifiez votre connexion Internet et réessayez.';
	@override String get cloudBackupInvalidFormat => 'Le code de récupération ou le format de la sauvegarde n’a pas pu être lu. Vérifiez le code complet et réessayez.';
	@override String get cloudClockError => 'L’expiration ne correspond pas à l’heure de cet appareil. Vérifiez la date et l’heure automatiques, puis réessayez.';
	@override String get cloudServiceResponseError => 'Le service de sauvegarde a renvoyé une réponse invalide. Réessayez plus tard.';
	@override String get cloudCodeInvalid => 'Le code de récupération est incomplet ou invalide. Saisissez le code complet, y compris lrb1-.';
	@override String get cloudContentsInvalid => 'La sauvegarde a été trouvée, mais cette version de Luroka ne peut pas la lire.';
	@override String get recoveryQrPhoto => 'Choisir une photo du QR de sauvegarde';
	@override String get recoverySent => 'Code envoyé. Vérifiez la sauvegarde sur le téléviseur.';
	@override String get recoveryUseBrowser => 'Restaurer dans ce navigateur';
	@override String get cloudReview => 'Vérifier la sauvegarde';
	@override String get cloudIncludesConnections => 'Contient les connexions enregistrées.';
	@override String get cloudEmptyTitle => 'Restaurer sur une installation vide';
	@override String get cloudEmptyBody => 'Les sauvegardes cloud ne peuvent pas être fusionnées avec les profils ou connexions existants. Sur une installation vide, choisissez « Restaurer la sauvegarde cloud » à l’accueil et saisissez votre code de récupération.';
	@override String get cloudServiceBusy => 'Le service de sauvegarde est occupé. Patientez un instant et réessayez.';
	@override String get cloudStepChoose => 'Étape 1 sur 3 : Choisir les profils';
	@override String get cloudStepUpload => 'Étape 3 sur 3 : Envoyer la sauvegarde';
	@override String get cloudUploadUncertainTitle => 'État de l’envoi inconnu';
	@override String get cloudUploadUncertain => 'L’envoi n’a pas pu être confirmé. Il est peut-être terminé. Conservez votre code de récupération et réessayez depuis cet écran pour vérifier la même sauvegarde.';
	@override String get cloudUploadFailedTitle => 'Sauvegarde non envoyée';
	@override String get cloudUploadFailed => 'La sauvegarde n’a pas été envoyée. Vérifiez la sélection et réessayez.';
	@override String get cloudBackupOpenFailed => 'Impossible d’ouvrir la sauvegarde. Vérifiez votre code de récupération et réessayez.';
	@override String get cloudBackupSelectProfiles => 'Sélectionnez les profils à inclure. La sauvegarde est chiffrée avant l’envoi et reste disponible pendant 90 jours.';
	@override String get cloudBackupIncludeLogins => 'Inclure les identifiants enregistrés des serveurs et intégrations';
	@override String get cloudBackupLoginsWarning => 'Inclut les comptes Plex liés et les autres identifiants enregistrés pour faciliter la reconnexion. Toute personne disposant du code de récupération pourrait les utiliser.';
	@override String get cloudBackupNoLogins => 'Sans identifiants enregistrés, vous devrez reconnecter les serveurs après la restauration.';
	@override String get pairingHttpPhoneTitle => 'Utiliser HTTP pour ce serveur ?';
	@override String get pairingHttpPhoneWarning => 'Vos identifiants de serveur et votre trafic multimédia ne seront pas chiffrés. Les personnes sur le réseau pourraient les lire. HTTPS est recommandé. Le transfert Luroka reste chiffré.';
	@override String get pairingHttpTvTitle => 'Utiliser un serveur non chiffré ?';
	@override String get pairingHttpTvWarning => 'Votre téléphone a choisi HTTP. Les personnes sur ce réseau pourraient lire le jeton d’accès de votre télévision et le trafic multimédia. Utilisez uniquement un réseau de confiance. HTTPS est recommandé.';
	@override String get pairingUseHttp => 'Utiliser HTTP';
	@override String get pairingTvTitle => 'Connecter Jellyfin ou Emby avec votre téléphone';
	@override String pairingIntegrationTitle({required Object name}) => 'Configurer ${name} avec votre téléphone';
	@override String pairingScanIntegration({required Object section, required Object scan}) => 'Sur votre téléphone, ouvrez les réglages de Luroka → ${section} → ${scan}. Le code expire dans cinq minutes.';
	@override String get pairingPhoneIntro => 'Configurez un serveur multimédia ou une intégration sans utiliser la télécommande pour la saisie. Scannez le code du téléviseur et comparez les chiffres.';
	@override String get pairingIntegrationHint => 'Ces réglages sont chiffrés pour votre téléviseur. Vérifiez-les et terminez la configuration sur celui-ci.';
	@override String get pairingFinishOnTv => 'Connexion envoyée. Terminez la configuration sur votre téléviseur.';
	@override String get pairingUsernameOrEmail => 'Nom d’utilisateur ou adresse e-mail';
	@override String get pairingSeerrOptional => 'Pour envoyer uniquement l’URL, laissez les deux champs de connexion vides.';
	@override String get pairingIntegrationInvalid => 'Vérifiez les champs et réessayez.';
	@override String get pairingSeerrHttpWarning => 'Votre téléviseur enverra votre mot de passe Seerr via une connexion non chiffrée. Continuez uniquement sur un réseau de confiance.';
	@override String get pairingScanInvitation => 'Scannez avec votre téléphone. L’invitation expire dans cinq minutes.';
	@override String get pairingWaitForPhone => 'En attente de la connexion de votre téléphone…';
	@override String get pairingComparePhone => 'Comparez ce code avec celui de votre téléphone :';
	@override String get pairingConfirmOnPhone => 'Si les codes correspondent, confirmez sur votre téléphone.';
	@override String get pairingAdultOnly => 'L’association est disponible uniquement depuis un profil adulte.';
	@override String get pairingProfileChanged => 'L’accès au profil a changé. L’association a été annulée.';
	@override String get pairingServiceUnavailable => 'Le service d’association est indisponible. Réessayez ou saisissez le serveur manuellement.';
	@override String get pairingExpired => 'L’association a expiré ou a été interrompue. Recommencez.';
	@override String get pairingVerifyFailed => 'Impossible de vérifier le serveur et le compte. Recommencez l’association.';
	@override String get pairingScanOrPaste => 'Scannez le code de la télévision ou collez l’invitation.';
	@override String get pairingScanTv => 'Scanner le code de la télévision';
	@override String get pairingTvInvitation => 'Invitation de la télévision';
	@override String pairingCheckTvCode({required Object code}) => 'Vérifiez que votre télévision affiche le même code : ${code}';
	@override String get pairingCodesMatch => 'Les codes correspondent';
	@override String get recoveryCodeLabel => 'Code de récupération';
	@override String get recoveryCodeScan => 'Scanner le code de récupération';
	@override String get pairingRecoveryInstructions => 'Scannez ou collez votre code de récupération enregistré. Il sera chiffré pour votre télévision.';
	@override String get pairingSendTv => 'Envoyer à la télévision';
	@override String get pairingServerLoginHint => 'Connectez-vous à votre serveur. Votre mot de passe est envoyé à ce serveur, pas à Luroka.';
	@override String get recoveryCodeWarning => 'Ce code est nécessaire pour restaurer ou supprimer votre sauvegarde. Toute personne qui le possède peut accéder à la sauvegarde. Si vous le perdez, Luroka ne peut pas le récupérer.';
	@override String get recoveryCodePrivateFile => 'Copiez ou enregistrez le code uniquement dans un endroit privé. Le fichier enregistré contenant le code n’est pas chiffré.';
	@override String get recoveryCodePhoneInstructions => 'Conservez une copie privée de ce code. Pour restaurer sur votre téléphone, ouvrez l’option de restauration cloud de Luroka et choisissez de scanner le code de récupération.';
	@override String get signInWithPlex => 'Se connecter avec Plex';
	@override String get showQRCode => 'Afficher le code QR';
	@override String get authenticate => 'S\'authentifier';
	@override String get authenticationTimeout => 'Délai d\'authentification expiré. Veuillez réessayer.';
	@override String get scanQRToSignIn => 'Scannez ce QR code pour vous connecter';
	@override String get waitingForAuth => 'En attente d\'authentification...\nConnectez-vous depuis votre navigateur.';
	@override String get useBrowser => 'Utiliser le navigateur';
	@override String get or => 'ou';
	@override String connectToMediaBrowser({required Object product}) => 'Se connecter à ${product}';
	@override String get quickConnect => 'Quick Connect';
	@override String get useQuickConnect => 'Utiliser Quick Connect';
	@override String get quickConnectInstructions => 'Ouvrez Quick Connect dans Jellyfin et saisissez ce code.';
	@override String get quickConnectWaiting => 'En attente d\'approbation…';
	@override String get quickConnectCancel => 'Annuler';
	@override String get quickConnectExpired => 'Quick Connect a expiré. Réessayez.';
	@override String get localDataRecoveryRequired => 'Luroka n’a pas pu récupérer en toute sécurité les données locales de connexion et de lecture en attente. Veuillez vous reconnecter.';
	@override String get pinCheckRejected => 'La vérification du code PIN Plex a été refusée';
}

// Path: common
class _Translations$common$fr extends Translations$common$en {
	_Translations$common$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Annuler';
	@override String get save => 'Enregistrer';
	@override String get close => 'Fermer';
	@override String get clear => 'Effacer';
	@override String get reset => 'Réinitialiser';
	@override String get later => 'Plus tard';
	@override String get submit => 'Soumettre';
	@override String get confirm => 'Confirmer';
	@override String get retry => 'Réessayer';
	@override String get logout => 'Se déconnecter';
	@override String get unknown => 'Inconnu';
	@override String get refresh => 'Rafraîchir';
	@override String get yes => 'Oui';
	@override String get no => 'Non';
	@override String get delete => 'Supprimer';
	@override String get edit => 'Modifier';
	@override String get shuffle => 'Mélanger';
	@override String get addTo => 'Ajouter à…';
	@override String get createNew => 'Créer';
	@override String get connect => 'Se connecter';
	@override String get disconnect => 'Se déconnecter';
	@override String get play => 'Lire';
	@override String get pause => 'Pause';
	@override String get resume => 'Reprendre';
	@override String get error => 'Erreur';
	@override String get search => 'Recherche';
	@override String get home => 'Accueil';
	@override String get back => 'Retour';
	@override String get settings => 'Paramètres';
	@override String get mute => 'Couper le son';
	@override String get ok => 'OK';
	@override String get off => 'Désactivé';
	@override String get options => 'Options';
	@override String seasonNumber({required Object number}) => 'Saison ${number}';
	@override String episodeNumberTitle({required Object number, required Object title}) => 'Épisode ${number} – ${title}';
	@override String chapterNumber({required Object number}) => 'Chapitre ${number}';
	@override String get reconnect => 'Se reconnecter';
	@override String get viewAll => 'Tout afficher';
	@override String get serversUnreachable => 'Serveurs inaccessibles';
	@override String get loading => 'Chargement...';
	@override String get fullscreen => 'Plein écran';
	@override String get exitFullscreen => 'Quitter le plein écran';
	@override late final _Translations$common$ratingSource$fr ratingSource = _Translations$common$ratingSource$fr._(_root);
	@override String get notAvailable => 'N/A';
	@override String get url => 'URL';
	@override String get letterKeys => 'ABC';
	@override late final _Translations$common$mediaKind$fr mediaKind = _Translations$common$mediaKind$fr._(_root);
	@override String get stay => 'Rester';
	@override String get exitApp => 'Quitter';
	@override String get exitAppBody => 'Êtes-vous sûr de vouloir quitter Luroka ?';
}

// Path: tvHints
class _Translations$tvHints$fr extends Translations$tvHints$en {
	_Translations$tvHints$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get select => 'Sélectionnez';
	@override String get browse => 'Parcourir';
	@override String get back => 'Retour';
}

// Path: screens
class _Translations$screens$fr extends Translations$screens$en {
	_Translations$screens$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get licenses => 'Licences';
	@override String get switchProfile => 'Changer de profil';
	@override String get subtitleStyling => 'Configuration des sous-titres';
	@override String get mpvConfig => 'mpv.conf';
	@override String get logs => 'Journaux';
}

// Path: mediaExtras
class _Translations$mediaExtras$fr extends Translations$mediaExtras$en {
	_Translations$mediaExtras$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get trailers => 'Remorques';
	@override String get featurettes => 'Featurettes';
	@override String get interviews => 'Entretiens';
	@override String get deletedScenes => 'Scènes supprimées';
	@override String get behindTheScenes => 'Dans les coulisses';
	@override String get scenesAndClips => 'Scènes et extraits';
	@override String get other => 'Autres extras';
}

// Path: update
class _Translations$update$fr extends Translations$update$en {
	_Translations$update$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get available => 'Mise à jour disponible';
	@override String versionAvailable({required Object version}) => 'Version ${version} disponible';
	@override String currentVersion({required Object version}) => 'Actuelle : ${version}';
	@override String get skipVersion => 'Ignorer cette version';
	@override String get viewRelease => 'Voir les notes de version';
	@override String get latestVersion => 'Vous utilisez la dernière version';
	@override String get checkFailed => 'Échec de la vérification des mises à jour';
}

// Path: supporter
class _Translations$supporter$fr extends Translations$supporter$en {
	_Translations$supporter$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Supporteur Luroka';
	@override String get intro => 'Un achat unique qui soutient le développement de Luroka et débloque des extras cosmétiques :';
	@override String get presetThemes => 'Thèmes prédéfinis';
	@override String get presetThemesDescription => 'Braise, Glacier, Forêt, Prune et Papier';
	@override String get customTheme => 'Thème personnalisé';
	@override String get customThemeDescription => 'Choisissez vous-même chaque couleur';
	@override String get appIcons => 'Icônes d\'application';
	@override String get appIconsDescription => 'Choisissez une autre icône Luroka';
	@override String buy({required Object price}) => 'Acheter pour ${price}';
	@override String get loadingPrice => 'Chargement du prix...';
	@override String get restore => 'Restaurer les achats';
	@override String get pending => 'Votre achat est en attente de paiement ou d\'approbation. Les extras se débloquent dès que le magasin le termine.';
	@override String get thankYouTitle => 'Merci de soutenir Luroka';
	@override String get thankYouBody => 'Vos extras Supporter sont débloqués.';
	@override String get tileSubtitle => 'Débloquez des thèmes et des icônes d\'application avec un achat unique';
	@override String get tileSubtitleThemesOnly => 'Débloquez des thèmes avec un achat unique';
	@override String get tileUnlocked => 'Merci pour votre soutien';
	@override late final _Translations$supporter$errors$fr errors = _Translations$supporter$errors$fr._(_root);
}

// Path: settings
class _Translations$settings$fr extends Translations$settings$en {
	_Translations$settings$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Paramètres';
	@override String get supportDeveloper => 'Soutenir Luroka';
	@override String get supportDeveloperDescription => 'Faites un don via Liberapay pour financer le développement';
	@override String get language => 'Langue';
	@override String get theme => 'Thème';
	@override String get appearance => 'Apparence';
	@override String get videoPlayback => 'Lecture vidéo';
	@override String get videoPlaybackDescription => 'Configurer le comportement de lecture';
	@override String get advanced => 'Avancé';
	@override String get episodePosterMode => 'Style de l’affiche de l’épisode';
	@override String get seriesPoster => 'Affiche de la série';
	@override String get seasonPoster => 'Affiche de la saison';
	@override String get episodeThumbnail => 'Miniature';
	@override String get homeHeroSize => 'Taille du carrousel';
	@override String get homeHeroSizeSmall => 'Petit';
	@override String get homeHeroSizeMedium => 'Moyen';
	@override String get homeHeroSizeLarge => 'Grand';
	@override String get secondsLabel => 'Secondes';
	@override String get minutesLabel => 'Minutes';
	@override String get secondsShort => 's';
	@override String get minutesShort => 'm';
	@override String durationHint({required Object min, required Object max}) => 'Saisissez la durée (${min}–${max})';
	@override String get systemTheme => 'Système';
	@override String get lightTheme => 'Givre';
	@override String get darkTheme => 'Graphite';
	@override String get oledTheme => 'OLED';
	@override String get libraryDensity => 'Densité des bibliothèques';
	@override String get desktopTextSize => 'Text size';
	@override String get displayScale => 'Échelle d\'affichage';
	@override String get compact => 'Compact';
	@override String get comfortable => 'Confortable';
	@override String get gridSpacing => 'Espacement de la grille';
	@override String get gridSpacingTight => 'Resserré';
	@override String get gridSpacingNormal => 'Normal';
	@override String get gridSpacingSpacious => 'Aéré';
	@override String get tvCornerSpotlightBackdrop => 'Illustration en vedette dans le coin';
	@override String get tvCornerSpotlightBackdropDescription => 'Afficher l’illustration en vedette dans le coin supérieur droit plutôt qu’en plein écran';
	@override String get viewMode => 'Mode d\'affichage';
	@override String get gridView => 'Grille';
	@override String get listView => 'Liste';
	@override String get continueWatchingAction => 'Action de « Continuer à regarder »';
	@override String get continueWatchingPlay => 'Lire';
	@override String get continueWatchingDetails => 'Ouvrir les détails';
	@override String get episodeAction => 'Action des épisodes';
	@override String get episodePlay => 'Lire';
	@override String get episodeDetails => 'Ouvrir les détails';
	@override String get useGlobalHubs => 'Utiliser la mise en page d\'accueil';
	@override String get useGlobalHubsDescription => 'Afficher des hubs d\'accueil unifiés. Sinon, utiliser les recommandations de bibliothèque.';
	@override String get showServerNameOnHubs => 'Afficher le nom du serveur sur les hubs';
	@override String get showServerNameOnHubsDescription => 'Toujours afficher les noms des serveurs dans les titres des hubs.';
	@override String get groupLibrariesByServer => 'Grouper les bibliothèques par serveur';
	@override String get groupLibrariesByServerDescription => 'Regrouper les bibliothèques de la barre latérale par serveur multimédia.';
	@override String get alwaysKeepSidebarOpen => 'Toujours garder la barre latérale ouverte';
	@override String get alwaysKeepSidebarOpenDescription => 'La barre latérale reste étendue et la zone de contenu s\'adapte';
	@override String get showUnwatchedCount => 'Afficher le nombre d’éléments non vus';
	@override String get showUnwatchedCountDescription => 'Afficher le nombre d’épisodes non vus pour les séries et les saisons';
	@override String get showWatchedIndicators => 'Afficher les indicateurs de visionnage';
	@override String get showWatchedIndicatorsDescription => 'Afficher une coche sur les films, séries et épisodes déjà vus';
	@override String get showEpisodeNumberOnCards => 'Afficher le numéro de l’épisode sur les cartes';
	@override String get showEpisodeNumberOnCardsDescription => 'Afficher les numéros de saison et d’épisode sur les cartes d’épisode';
	@override String get showSeasonPostersOnTabs => 'Afficher les affiches de saison sur les onglets';
	@override String get showSeasonPostersOnTabsDescription => 'Afficher l’affiche de chaque saison au-dessus de son onglet';
	@override String get tvFullCardLayout => 'Cartes TV plein format';
	@override String get tvFullCardLayoutDescription => 'Utiliser des cartes TV composées uniquement d’une image, avec le nom des acteurs en surimpression';
	@override String get focusGlow => 'Halo de sélection';
	@override String get focusGlowDescription => 'Afficher un léger halo autour de la carte sélectionnée';
	@override String get visualEffects => 'Effets visuels';
	@override String get visualEffectsAuto => 'Automatique';
	@override String get visualEffectsAutoDescription => 'Réduire automatiquement les effets sur les appareils peu puissants';
	@override String get visualEffectsFull => 'Complets';
	@override String get visualEffectsReduced => 'Réduits';
	@override String get visualEffectsReducedDescription => 'Moins d’animations et d’illustrations de plus faible résolution';
	@override String get hideSpoilers => 'Masquer les spoilers des épisodes non vus';
	@override String get hideSpoilersDescription => 'Flouter les miniatures et descriptions des épisodes non vus';
	@override String get playerBackend => 'Moteur de lecture';
	@override String get playerBackendDescription => 'mpv lit plus de formats et active plus de fonctionnalités – recommandé. ExoPlayer est utile en cas d\'échec ou de bégaiement de la lecture sur cet appareil.';
	@override String get exoPlayer => 'ExoPlayer';
	@override String get mpv => 'mpv';
	@override String get hardwareDecoding => 'Décodage matériel';
	@override String get hardwareDecodingDescription => 'Utiliser l’accélération matérielle lorsqu’elle est disponible';
	@override String get playbackBuffer => 'Tampon de lecture';
	@override String get playbackBufferAuto => 'Auto (recommandé)';
	@override String get playbackBufferLarge => 'Grand';
	@override String get playbackBufferExtraLarge => 'Très grand';
	@override String get playbackBufferDescription => 'Tampon supplémentaire contre les connexions instables. Également limité par la taille du tampon.';
	@override String get defaultQualityTitle => 'Qualité par défaut';
	@override String get streamingQualityOriginalHint => 'Lit le fichier exactement tel qu\'il est stocké : meilleure qualité, utilise le plus de bande passante';
	@override String get cellularQualityTitle => 'Qualité par défaut sur les données mobiles';
	@override String get cellularQualitySameAsDefault => 'Identique à la qualité par défaut';
	@override String get directPlayCoveredQuality => 'Lire les vidéos plus petites en qualité originale';
	@override String get directPlayCoveredQualityDescription => 'Lire directement les vidéos déjà dans la limite de qualité au lieu de les transcoder';
	@override String get videoCodecs => 'Codecs vidéo';
	@override String get videoCodecsDescription => 'Le serveur transcode les codecs non cochés';
	@override String get videoCodecsAlwaysAccepted => 'Toujours accepté';
	@override String get musicQualityTitle => 'Qualité de la musique';
	@override String get subtitleStyling => 'Style des sous-titres';
	@override String get subtitleStylingDescription => 'Personnaliser l’apparence des sous-titres';
	@override String get smallSkipDuration => 'Durée du saut court';
	@override String get largeSkipDuration => 'Durée du saut long';
	@override String get rewindOnResume => 'Rembobiner à la reprise';
	@override String secondsUnit({required Object seconds}) => '${seconds} secondes';
	@override String get defaultSleepTimer => 'Minuterie de mise en veille par défaut';
	@override String get automaticPauseScreen => 'Écran de pause automatique';
	@override String get pauseAdaptive => 'Adaptatif';
	@override String get pauseMinimal => 'Minimaliste';
	@override String get cinematicPauseScreen => 'Écran de pause cinématique';
	@override String get cinematicPauseScreenDescription => 'Afficher les détails du titre après une pause sur la télévision';
	@override String minutesUnit({required Object minutes}) => '${minutes} minutes';
	@override String get rememberTrackSelections => 'Mémoriser les pistes choisies pour chaque série ou film';
	@override String get rememberTrackSelectionsDescription => 'Mémoriser les choix audio et sous-titres par titre';
	@override String get rememberTrackSelectionsBackendRule => 'Plex enregistre chaque choix sur le serveur pour chaque fichier ; Jellyfin active aussi l’option « Mémoriser les sélections » du compte ; Emby n’est pas pris en charge';
	@override String get followServerTrackSelections => 'Utiliser les pistes sélectionnées sur le serveur pour chaque épisode';
	@override String get followServerTrackSelectionsDescription => 'Au changement d\'épisode, appliquer l\'audio et les sous-titres sélectionnés sur le serveur au lieu de conserver le choix en cours';
	@override String get resumeMusicOnLaunch => 'Mémoriser la session musicale';
	@override String get resumeMusicOnLaunchDescription => 'Au lancement de l\'application, rouvrir le dernier titre en pause là où il s\'était arrêté';
	@override String get showChapterMarkersOnTimeline => 'Afficher les marqueurs de chapitres sur la barre de lecture';
	@override String get showChapterMarkersOnTimelineDescription => 'Segmenter la barre de lecture aux limites des chapitres';
	@override String get specialsOrdering => 'Épisodes spéciaux dans l’ordre des épisodes';
	@override String get specialsOrderingDescription => 'Position des épisodes spéciaux dans l’ordre de visionnage d’une série';
	@override String get specialsOrderingServer => 'Suivre l’ordre du serveur';
	@override String get specialsOrderingAirDate => 'Intercaler selon la date de diffusion';
	@override String get specialsOrderingLast => 'Après les saisons normales';
	@override String get clickVideoTogglesPlayback => 'Cliquer sur la vidéo pour alterner entre lecture et pause';
	@override String get clickVideoTogglesPlaybackDescription => 'Cliquer sur la vidéo pour lire ou mettre en pause plutôt que d’afficher les commandes';
	@override String get videoPlayerControls => 'Commandes du lecteur vidéo';
	@override String get keyboardShortcuts => 'Raccourcis clavier';
	@override String get keyboardShortcutsDescription => 'Personnaliser les raccourcis clavier';
	@override String get videoPlayerNavigation => 'Navigation dans le lecteur vidéo';
	@override String get videoPlayerNavigationDescription => 'Utiliser les touches fléchées pour parcourir les commandes du lecteur vidéo';
	@override String get watchTogetherRelay => 'Relais pour Regarder ensemble';
	@override String get watchTogetherRelayDescription => 'Relais Public Open Watch Party, sauf si vous définissez le vôtre';
	@override String get watchTogetherRelayHint => 'https://mon-relais.exemple.fr';
	@override String get watchTogetherRelayInvalid => 'Saisissez une URL de base HTTP ou HTTPS valide pour le relais.';
	@override String get crashReporting => 'Rapports de plantage';
	@override String get crashReportingDescription => 'Envoyer des rapports de plantage pour améliorer l\'application';
	@override String get debugLogging => 'Journalisation de débogage';
	@override String get debugLoggingDescription => 'Activer la journalisation détaillée pour le dépannage';
	@override String get viewLogs => 'Voir les journaux';
	@override String get viewLogsDescription => 'Voir les journaux de l’application';
	@override String get clearImageCache => 'Vider le cache d\'images';
	@override String get clearImageCacheDescription => 'Vide les affiches et vignettes en cache. Les images peuvent se charger plus lentement jusqu\'à leur prochain téléchargement.';
	@override String get clearImageCacheSuccess => 'Cache d\'images vidé avec succès';
	@override String get resetSettings => 'Réinitialiser les paramètres';
	@override String get resetSettingsDescription => 'Restaurer les paramètres par défaut. Action irréversible.';
	@override String get resetSettingsSuccess => 'Réinitialisation des paramètres réussie';
	@override String get backup => 'Sauvegarde';
	@override String get exportSettings => 'Exporter les paramètres';
	@override String get exportSettingsDescription => 'Enregistrer vos préférences dans un fichier';
	@override String get exportSettingsSuccess => 'Paramètres exportés';
	@override String get importSettings => 'Importer les paramètres';
	@override String get importSettingsDescription => 'Restaurer les préférences depuis un fichier';
	@override String get importSettingsConfirm => 'Cela remplacera vos paramètres actuels. Continuer ?';
	@override String get importSettingsSuccess => 'Paramètres importés';
	@override String get importSettingsInvalidFile => 'Ce fichier n’est pas une exportation valide des paramètres de Luroka';
	@override String get importSettingsNoUser => 'Connectez-vous avant d’importer les paramètres';
	@override String get shortcutsReset => 'Raccourcis réinitialisés aux valeurs par défaut';
	@override String get resetShortcutsConfirm => 'Cela remplacera vos raccourcis personnalisés par les raccourcis par défaut. Continuer?';
	@override String get about => 'À propos';
	@override String get aboutDescription => 'Informations sur l\'application et licences';
	@override String get updates => 'Mises à jour';
	@override String get updateAvailable => 'Mise à jour disponible';
	@override String get checkForUpdates => 'Vérifier les mises à jour';
	@override String get autoCheckUpdatesOnStartup => 'Vérifier automatiquement les mises à jour au démarrage';
	@override String get autoCheckUpdatesOnStartupDescription => 'Notifier au lancement quand une mise à jour est disponible';
	@override String get validationErrorEnterNumber => 'Veuillez saisir un nombre valide';
	@override String validationErrorDuration({required Object min, required Object max, required Object unit}) => 'La durée doit être comprise entre ${min} et ${max} ${unit}';
	@override String shortcutAlreadyAssigned({required Object action}) => 'Raccourci déjà attribué à ${action}';
	@override String shortcutUpdated({required Object action}) => 'Raccourci mis à jour pour ${action}';
	@override String get saveFailed => 'Impossible d’enregistrer les modifications. Réessayez.';
	@override String get autoPlayAndSkip => 'Lecture automatique et saut';
	@override String get autoPlayNextEpisode => 'Lire automatiquement l\'épisode suivant';
	@override String get autoPlayNextEpisodeDescription => 'Lancer automatiquement l\'épisode suivant lorsqu\'un épisode se termine';
	@override String get shuffleStartsFromBeginning => 'La lecture aléatoire commence au début';
	@override String get shuffleStartsFromBeginningDescription => 'Lire chaque épisode depuis le début en lecture aléatoire au lieu de le reprendre';
	@override String get playNextCountdown => 'Compte à rebours avant l\'épisode suivant';
	@override String get playNextCountdownImmediate => 'Lire immédiatement';
	@override String get skipIntroMode => 'Passer l’intro';
	@override String get skipIntroModeOffDescription => 'Lire les intros normalement sans bouton de saut';
	@override String get skipIntroModeButtonDescription => 'Afficher un bouton de saut au début d’une intro';
	@override String get skipIntroModeAutoDescription => 'Passer les intros automatiquement après le délai ci-dessous';
	@override String get skipCreditsMode => 'Passer le générique';
	@override String get skipCreditsModeOffDescription => 'Lire le générique normalement sans bouton de saut';
	@override String get skipCreditsModeButtonDescription => 'Afficher un bouton de saut au début du générique';
	@override String get skipCreditsModeAutoDescription => 'Passer le générique automatiquement et lire l’épisode suivant';
	@override String get skipMarkerModeOff => 'Désactivé';
	@override String get skipMarkerModeButton => 'Afficher le bouton';
	@override String get skipMarkerModeAuto => 'Automatique';
	@override String get forceSkipMarkerFallback => 'Forcer les marqueurs de secours';
	@override String get forceSkipMarkerFallbackDescription => 'Utiliser les motifs des titres de chapitre même lorsque Plex fournit des marqueurs';
	@override String get autoSkipDelay => 'Délai avant le saut automatique';
	@override String autoSkipDelayDescription({required Object seconds}) => 'Attendre ${seconds} secondes avant le saut automatique';
	@override String get introPattern => 'Motif du marqueur d’introduction';
	@override String get introPatternDescription => 'Expression régulière permettant de reconnaître les marqueurs d’introduction dans les titres de chapitre';
	@override String get creditsPattern => 'Motif du marqueur de générique';
	@override String get creditsPatternDescription => 'Expression régulière permettant de reconnaître les marqueurs de générique dans les titres de chapitre';
	@override String get invalidRegex => 'Expression régulière invalide';
	@override String get regex => 'Expression régulière';
	@override String get downloads => 'Téléchargements';
	@override String get downloadLocationDescription => 'Choisir où stocker le contenu téléchargé';
	@override String get downloadLocationDefault => 'Par défaut (stockage de l\'application)';
	@override String get downloadLocationCustom => 'Emplacement personnalisé';
	@override String get selectFolder => 'Sélectionner un dossier';
	@override String get resetToDefault => 'Réinitialiser les paramètres par défaut';
	@override String currentPath({required Object path}) => 'Actuel : ${path}';
	@override String get downloadLocationChanged => 'Emplacement de téléchargement modifié';
	@override String get downloadLocationReset => 'Emplacement de téléchargement réinitialisé à la valeur par défaut';
	@override String get downloadLocationInvalid => 'Le dossier sélectionné n\'est pas accessible en écriture';
	@override String get downloadLocationPickerUnavailable => 'La sélection de dossier n’est pas disponible sur cet appareil';
	@override String get downloadOnWifiOnly => 'Télécharger uniquement en Wi-Fi';
	@override String get downloadOnWifiOnlyDescription => 'Empêcher les téléchargements via les données mobiles';
	@override String get downloadWifiScope => 'S\'applique à tous les profils et téléchargements sur cet appareil.';
	@override String get autoRemoveWatchedDownloads => 'Supprimer automatiquement les téléchargements vus';
	@override String get autoRemoveWatchedDownloadsDescription => 'Supprimer automatiquement les téléchargements vus';
	@override String get cellularDownloadBlocked => 'Les téléchargements sont bloqués sur le réseau mobile. Utilisez le Wi-Fi ou modifiez ce paramètre.';
	@override String get maxVolume => 'Volume maximal';
	@override String get maxVolumeDescription => 'Autoriser l\'augmentation du volume au-delà de 100 % pour les médias silencieux';
	@override String maxVolumePercent({required Object percent}) => '${percent}%';
	@override String get discordRichPresence => 'Statut d’activité Discord';
	@override String get discordRichPresenceDescription => 'Afficher sur Discord ce que vous regardez';
	@override String get services => 'Services';
	@override String get servicesDescription => 'Connecter Trakt, MyAnimeList, Seerr et d’autres services';
	@override String get manageLibrariesDescription => 'Réorganiser et masquer les bibliothèques';
	@override String get companionRemoteServer => 'Serveur de télécommande';
	@override String get companionRemoteServerDescription => 'Autoriser les appareils mobiles de votre réseau à contrôler cette application';
	@override String get companionRemoteServerStartFailed => 'Impossible de démarrer le serveur de télécommande';
	@override String get companionRemoteServerStopFailed => 'Impossible d\'arrêter le serveur de télécommande';
	@override String get autoPip => 'Mode image dans l’image automatique';
	@override String get autoPipDescription => 'Passer en mode image dans l’image si vous quittez l’application pendant la lecture';
	@override String get matchContentFrameRate => 'Adapter la fréquence d’images au contenu';
	@override String get matchContentFrameRateDescription => 'Adapter la fréquence de rafraîchissement de l’écran au contenu vidéo';
	@override String get matchContentResolution => 'Adapter à la résolution du contenu';
	@override String get matchContentResolutionDescription => 'Bascule l’affichage sur la résolution native de la vidéo pour que votre téléviseur gère la mise à l’échelle. Les menus et les sous-titres sont eux aussi mis à l’échelle pendant la lecture';
	@override String get matchRefreshRate => 'Adapter la fréquence de rafraîchissement';
	@override String get matchRefreshRateDescription => 'Adapter la fréquence d\'affichage en plein écran';
	@override String get matchDynamicRange => 'Adapter la plage dynamique';
	@override String get matchDynamicRangeDescription => 'Activer HDR pour le contenu HDR, puis revenir en SDR';
	@override String get displaySwitchDelay => 'Délai de changement d\'affichage';
	@override String get tunneledPlayback => 'Lecture tunnelée';
	@override String get tunneledPlaybackDescription => 'Utiliser le tunneling vidéo. Désactivez si la lecture HDR affiche un écran noir ou si l’image saccade.';
	@override String get audioPassthrough => 'Transmission audio directe';
	@override String get audioPassthroughDescription => 'Envoyer l’audio Dolby/DTS à votre ampli ou téléviseur sans le réencoder afin de préserver le son surround. Désactivez cette option en l’absence de son.';
	@override String get audioPassthroughDescriptionApple => 'Utiliser le décodeur Dolby natif d’Apple pour le Dolby Digital Plus, y compris Atmos. Le DTS et le TrueHD sont toujours lus en PCM multicanal. Désactivez cette option en l’absence de son.';
	@override String get audioPassthroughDescriptionAppleSpatial => 'Utilisez le décodeur Dolby natif d\'Apple pour Dolby Digital Plus, y compris Atmos. Sur iOS, iPadOS et tvOS 26 ou version ultérieure, TrueHD Atmos et DTS:X sont lus comme audio spatial. Les autres pistes DTS et TrueHD sont lues en PCM multicanal. Éteignez si vous n\'avez pas de son.';
	@override String get audioPassthroughOverriddenByNormalization => 'Désactivée tant que la normalisation du volume est active';
	@override String get audioChannelLimit => 'Canaux audio';
	@override String get audioChannelLimitDescription => 'Mixez l\'audio décodé pour les haut-parleurs, les écouteurs ou les configurations HDMI qui ne peuvent pas lire tous les canaux';
	@override String get audioChannelLimitOriginal => 'Originale';
	@override String get audioChannelLimitOriginalDescription => 'Jouer toutes les chaînes de la piste';
	@override String get audioChannelLimitSurround51 => 'Jusqu\'à 5.1';
	@override String get audioChannelLimitSurround51Description => 'Mélangez 7.1 jusqu\'à 5.1 pour les téléviseurs et les récepteurs qui n\'acceptent que 5.1 PCM. Le passage n’est pas affecté.';
	@override String get audioChannelLimitStereo => 'Stéréo';
	@override String get audioChannelLimitStereoDescription => 'Mixez jusqu\'à deux canaux pour des haut-parleurs stéréo ou des écouteurs. Désactive le relais.';
	@override String get downmixCenterBoost => 'Renforcement du canal central';
	@override String downmixCenterBoostValue({required Object db}) => '${db} dB';
	@override String get downmixCenterBoostLabel => 'Renforcement (dB)';
	@override String get downmixCenterBoostShort => 'dB';
	@override String get audioDownmixNormalize => 'Normaliser le volume lors de la conversion en stéréo';
	@override String get audioDownmixNormalizeDescription => 'Atténuer le mixage pour éviter la saturation. Désactivez cette option pour conserver le volume d’origine, au risque de déformer les scènes bruyantes.';
	@override String get dvConversionMode => 'Conversion Dolby Vision';
	@override String get dvConversionModeDescription => 'Choisir comment les fichiers Dolby Vision de profil 7 sont gérés.';
	@override String get dvConversionAuto => 'Auto';
	@override String get dvConversionNative => 'Natif / désactivé';
	@override String get dvConversionDv81 => 'P7 → P8.1';
	@override String get dvConversionHevcStrip => 'P7 → HEVC';
	@override String get dvConversionAutoDescription => 'Utiliser la détection des capacités de l’appareil et le comportement de repli normal';
	@override String get dvConversionNativeDescription => 'Forcer le DV7 natif et bloquer la nouvelle tentative de conversion DV';
	@override String get dvConversionDv81Description => 'Forcer la conversion RPU intégrée vers le profil 8.1 de Dolby Vision';
	@override String get dvConversionHevcStripDescription => 'Supprimer les couches RPU/EL Dolby Vision et présenter du HEVC simple';
	@override String get disableDolbyVision => 'Désactiver Dolby Vision';
	@override String get disableDolbyVisionDescription => 'Lire la couche HDR10 ou HLG du fichier au lieu de Dolby Vision, si elle existe';
	@override String get hdrSdrConversion => 'Conversion HDR vers SDR';
	@override String get hdrSdrConversionDescription => 'Choisir ce qui convertit les vidéos HDR lorsque l’écran ne peut pas afficher le HDR.';
	@override String get hdrSdrConversionAuto => 'Auto';
	@override String get hdrSdrConversionAutoDescription => 'Appareil à partir d’Android 9, lecteur sur les versions antérieures';
	@override String get hdrSdrConversionDevice => 'Appareil';
	@override String get hdrSdrConversionDeviceDescription => 'Le matériel vidéo de l’appareil effectue la conversion. Le plus rapide, mais les couleurs dépendent de l’appareil';
	@override String get hdrSdrConversionPlayer => 'Lecteur';
	@override String get hdrSdrConversionPlayerDescription => 'Le lecteur effectue la conversion. Couleurs homogènes, mais la 4K peut saccader sur les box TV d’entrée de gamme';
	@override String get deinterlace => 'Désentrelacement';
	@override String get deinterlaceDescription => 'Supprimer les artefacts de peignage des vidéos entrelacées (lecteur mpv uniquement)';
	@override String get deinterlaceOff => 'Désactivé';
	@override String get deinterlaceOffDescription => 'Afficher la vidéo entrelacée telle qu\'elle est décodée';
	@override String get deinterlaceVideo => 'Vidéo';
	@override String get deinterlaceVideoDescription => 'Transformez chaque champ en un cadre complet. Pour les vidéos tournées pour la télévision, comme les sports, les actualités et les concerts';
	@override String get deinterlaceFilm => 'Cinéma';
	@override String get deinterlaceFilmDescription => 'Restaurez les images originales du film et de l\'animation téléciné à 29,97 ips, courant sur les DVD NTSC. Vidéo tournée pour le bégaiement de la télévision. La télévision en direct utilise la vidéo';
	@override String get requireProfileSelectionOnOpen => 'Demander le profil à l\'ouverture';
	@override String get requireProfileSelectionOnOpenDescription => 'Afficher la sélection de profil à chaque ouverture de l\'application';
	@override String get forceTvMode => 'Forcer le mode TV';
	@override String get forceTvModeKeepTitle => 'Conserver la disposition TV ?';
	@override String forceTvModeKeepBody({required Object seconds}) => 'La disposition du téléviseur est conçue pour les télécommandes. Revenir à la disposition normale dans les ${seconds} s.';
	@override String get forceTvModeKeepConfirm => 'Conserver la disposition du téléviseur';
	@override String get forceTvModeReverted => 'Disposition du téléviseur inversée';
	@override String get forceTvModeDescription => 'Forcer l’interface TV sur les appareils qui ne sont pas détectés automatiquement. Redémarrage requis.';
	@override String get classicDesktopLayout => 'Mise en page bureau classique';
	@override String get classicDesktopLayoutDescription => 'Utiliser la mise en page bureau avec navigation latérale au lieu de celle de la TV';
	@override String get startInFullscreen => 'Démarrer en plein écran';
	@override String get startInFullscreenDescription => 'Ouvrir Luroka en mode plein écran au lancement';
	@override String get exitFullscreenOnPlayerClose => 'Quitter le plein écran à la fermeture du lecteur';
	@override String get exitFullscreenOnPlayerCloseDescription => 'Quitter automatiquement le plein écran lors de la fermeture du lecteur vidéo';
	@override String get autoHidePerformanceOverlay => 'Masquer automatiquement les données de performance';
	@override String get autoHidePerformanceOverlayDescription => 'Masquer progressivement les données de performance avec les commandes de lecture';
	@override String get showNavBarLabels => 'Afficher les libellés de la barre de navigation';
	@override String get showNavBarLabelsDescription => 'Afficher les libellés sous les icônes de la barre de navigation';
	@override String get startupSection => 'Section de démarrage';
	@override String get showExploreTab => 'Afficher l’onglet Explorer';
	@override String get showExploreTabDescription => 'Afficher l’onglet Explorer avec le contenu de Plex Discover et des services de suivi connectés';
	@override String get liveTvDefaultFavorites => 'Chaînes favorites par défaut';
	@override String get liveTvDefaultFavoritesDescription => 'Afficher uniquement les chaînes favorites à l\'ouverture de la TV en direct';
	@override String get general => 'Général';
	@override String get generalDescription => 'Langue, démarrage et comportement de la fenêtre';
	@override String get languageAndRegion => 'Langue et région';
	@override String get startup => 'Démarrage';
	@override String get display => 'Affichage';
	@override String get libraryAndCards => 'Bibliothèque et cartes';
	@override String get homeScreen => 'Écran d\'accueil';
	@override String get navigation => 'Navigation';
	@override String get window => 'Fenêtre';
	@override String get liveTv => 'TV en direct';
	@override String get player => 'Lecteur';
	@override String get videoAndDisplay => 'Vidéo et affichage';
	@override String get audio => 'Audio';
	@override String get quality => 'Qualité';
	@override String get subtitles => 'Sous-titres';
	@override String get seekAndTiming => 'Déplacement et minutage';
	@override String get behavior => 'Comportement';
	@override String get gestures => 'Gestes';
	@override String get gestureBrightnessSwipe => 'Balayage de luminosité';
	@override String get gestureBrightnessSwipeDescription => 'Balayez vers le haut ou le bas sur le bord gauche pour régler la luminosité';
	@override String get gestureVolumeSwipe => 'Balayage de volume';
	@override String get gestureVolumeSwipeDescription => 'Balayez vers le haut ou le bas sur le bord droit pour régler le volume';
	@override String get gesturePinchToZoom => 'Pincer pour zoomer';
	@override String get gesturePinchToZoomDescription => 'Pincez la vidéo pour zoomer ou dézoomer';
	@override String get rememberBrightnessLevel => 'Mémoriser le niveau de luminosité';
	@override String get rememberBrightnessLevelDescription => 'Démarrer la lecture à la luminosité définie par le dernier balayage';
	@override String get controls => 'Commandes';
	@override String get rememberPlayerChanges => 'Mémoriser les modifications du lecteur';
	@override String get rememberPlayerChangesDescription => 'Où une modification effectuée pendant la lecture est enregistrée et réappliquée';
	@override String get scopePlaybackSpeed => 'Vitesse de lecture';
	@override String get scopeShaderPreset => 'Préréglage du shader';
	@override String get scopeAspectRatio => 'Format d’image';
	@override String get scopeSyncOffsets => 'Synchronisation audio et sous-titres';
	@override String get playerScopeOff => 'Ne pas enregistrer';
	@override String get playerScopeGlobal => 'Partout';
	@override String get playerScopeLibrary => 'Par bibliothèque';
	@override String get playerScopeTitle => 'Par série ou film';
	@override String get exportDialogTitle => 'Exporter les paramètres de Luroka';
	@override String get velvetHourTheme => 'L\'heure du velours';
	@override String get backdropBrightness => 'Luminosité de l’arrière-plan';
	@override String get backdropBrightnessDescription => 'Ajustez l’ombrage sur l’écran d’accueil et l’illustration du titre. La valeur par défaut est 100 %.';
	@override String get showEarlyNextEpisode => 'Afficher Suivant avant la fin d’un épisode';
	@override String get showEarlyNextEpisodeDescription => 'Afficher l\'épisode suivant pendant le générique ou dans les 30 dernières secondes.';
}

// Path: themeEditor
class _Translations$themeEditor$fr extends Translations$themeEditor$en {
	_Translations$themeEditor$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get builtIn => 'Intégré';
	@override String get presets => 'Préréglages';
	@override String get custom => 'Personnalisé';
	@override String get customEmpty => 'Pas encore créé';
	@override String get editCustom => 'Modifier un thème personnalisé';
	@override String get editCustomDescription => 'Choisissez vous-même chaque couleur';
	@override String get locked => 'Débloquez avec Supporter';
	@override String get savedLocked => 'Enregistré – se déverrouille avec Supporter';
	@override String get title => 'Thème personnalisé';
	@override String get startFrom => 'Commencer à partir de';
	@override String get startFromDescription => 'Copiez toutes les couleurs d\'un autre thème';
	@override String get colors => 'Couleurs';
	@override String get preview => 'Aperçu';
	@override late final _Translations$themeEditor$slots$fr slots = _Translations$themeEditor$slots$fr._(_root);
	@override String get opacity => 'Opacité';
	@override String get hexHint => '#RRGGBB ou #AARRGGBB';
	@override String get fromOtherThemes => 'D\'autres thèmes';
	@override String swatchLabel({required Object theme, required Object color}) => '${theme} ${color}';
	@override late final _Translations$themeEditor$contrast$fr contrast = _Translations$themeEditor$contrast$fr._(_root);
	@override String lowContrast({required Object pair, required Object ratio, required Object minimum}) => '${pair} : ${ratio}:1, en dessous du ${minimum}:1 recommandé';
	@override String get discardTitle => 'Supprimer les modifications ?';
	@override String get discardMessage => 'Vos changements de couleur non enregistrés seront perdus.';
	@override String get discard => 'Jeter';
	@override String previewCardTitle({required Object number}) => 'Épisode ${number}';
	@override String previewCardSubtitle({required Object minutes}) => '${minutes} min restant';
	@override String get previewSwitch => 'Lecture automatique';
	@override String get previewMutedText => 'Le texte secondaire se lit comme ceci';
}

// Path: seriesBrowser
class _Translations$seriesBrowser$fr extends Translations$seriesBrowser$en {
	_Translations$seriesBrowser$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get oneEpisode => '1 épisode';
	@override String watchedCount({required Object count}) => '${count} surveillé';
	@override String episodeCount({required Object count}) => 'Épisodes ${count}';
	@override String episodesFor({required Object season}) => '${season} · Épisodes';
	@override String get enterHint => 'Sélectionner : saison ouverte · ↓ : épisodes';
}

// Path: titlePage
class _Translations$titlePage$fr extends Translations$titlePage$en {
	_Translations$titlePage$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get genre => 'Genre';
	@override String remaining({required Object time}) => '${time} restant';
	@override String continueEpisode({required Object season, required Object episode}) => 'Continuer S${season} E${episode}';
	@override String get watchlist => 'Liste de surveillance';
	@override String get more => 'Plus';
}

// Path: tvMenus
class _Translations$tvMenus$fr extends Translations$tvMenus$en {
	_Translations$tvMenus$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get appearanceDescription => 'Thème, marges d\'écran et affiches';
}

// Path: lurokaPlayer
class _Translations$lurokaPlayer$fr extends Translations$lurokaPlayer$en {
	_Translations$lurokaPlayer$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Paramètres du lecteur';
	@override String get watch => 'Regarder';
	@override String get watchDescription => 'Fixez le rythme, détendez-vous et décidez de la suite.';
	@override String get picture => 'Paramètres d\'image';
	@override String get pictureDescription => 'Zoom, HDR et traitement vidéo';
	@override String get sound => 'Audio et sous-titres';
	@override String get audioSettings => 'Paramètres audio';
	@override String get soundDescription => 'Synchronisation, volume et sortie audio';
	@override String get chooseTracks => 'Choisissez les langues et les pistes de sous-titres';
	@override String get tools => 'Avancé';
	@override String get toolsDescription => 'Informations de lecture et diagnostics';
	@override String get preferences => 'Préférences de lecture';
	@override String get preferencesDescription => 'Votre cinéma, vos défauts. Commencez par le son et les sous-titres, puis affinez le streaming et votre écran.';
	@override String get streamPreferences => 'Qualité de diffusion';
	@override String get displayPreferences => 'Affichage';
	@override String get enginePreferences => 'Options avancées du lecteur';
	@override String get seekPreferences => 'Cherchant';
	@override String get watchPreferences => 'Lecture automatique et saut';
	@override String get rememberPreferences => 'Mémoriser les préférences';
}

// Path: lurokaSettings
class _Translations$lurokaSettings$fr extends Translations$lurokaSettings$en {
	_Translations$lurokaSettings$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get quickSetup => 'Configuration rapide';
	@override String get quickSetupDescription => 'Commencez par l\'essentiel : une navigation TV plus fluide, un ajustement d\'écran confortable, la disposition de votre écran d\'accueil et vos préférences de lecture.';
	@override String get experience => 'Votre expérience';
	@override String get experienceDescription => 'Faites en sorte que Luroka se sente bien : apparence, langues, lecture, bibliothèques et temps d\'écran.';
	@override String get remoteHint => '↑ ↓ Parcourir les catégories · → / Sélectionnez Ouvrir les options · ← Retour aux catégories';
}

// Path: playerChrome
class _Translations$playerChrome$fr extends Translations$playerChrome$en {
	_Translations$playerChrome$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get browse => 'Chapitres et file d\'attente';
	@override String get backToPlayback => 'Retour à la lecture';
	@override String get nowPlaying => 'MAINTENANT JOUER';
	@override String get options => 'OPTIONS DU JOUEUR';
}

// Path: tvLayout
class _Translations$tvLayout$fr extends Translations$tvLayout$en {
	_Translations$tvLayout$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get screenMargins => 'Marges de l\'écran TV';
	@override String get screenMarginsDescription => 'Réduisez les bords de l\'application si votre téléviseur coupe une partie de l\'image';
	@override String get screenMarginsDefault => '0 % (par défaut)';
}

// Path: studios
class _Translations$studios$fr extends Translations$studios$en {
	_Translations$studios$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String exploreStudio({required Object name}) => 'Explorer ${name}';
	@override String get browseStudio => 'Explorer le studio';
	@override String get checkingCopies => 'Vérification d\'autres bibliothèques… Choisissez une copie connue à tout moment.';
	@override String get incompleteCopies => 'Certaines bibliothèques n\'ont pas pu être vérifiées. Choisissez une copie connue ou annulez et réessayez.';
	@override String get partialFavorites => 'Certains favoris n\'ont pas pu être chargés. Sélectionnez Actualiser pour réessayer.';
	@override String get copyLookupFailedTitle => 'Impossible de vérifier toutes les copies';
	@override String get copyLookupFailedMessage => 'Certaines bibliothèques n\'ont pas répondu. Vous pouvez ouvrir l\'une des copies déjà trouvées ou annuler et réessayer.';
	@override String get openKnownCopies => 'Afficher les copies connues';
	@override String get browseAll => 'Parcourir tout';
	@override String titleCount({required Object count}) => 'Titres ${count}';
	@override String get topRated => 'Les mieux notés';
	@override String get mostWatched => 'Les plus regardés dans votre bibliothèque';
	@override String get collection => 'COLLECTION D\'ATELIER';
	@override String loadedTitles({required Object count}) => 'Titres ${count} chargés';
	@override String get sort => 'Trier les titres';
	@override String get sortTitleAscending => 'Titre A à Z';
	@override String get sortTitleDescending => 'Titre Z-A';
	@override String get sortNewest => 'Dernière version';
	@override String get sortOldest => 'Version la plus ancienne';
	@override String get sortAdded => 'Récemment ajouté';
	@override String get sortEpisodeAdded => 'Épisode récemment ajouté';
	@override String get sortRating => 'Les mieux notés';
	@override String get title => 'Parcourir par studio';
	@override String get all => 'Tout';
	@override String get movies => 'Films';
	@override String get shows => 'Émissions de télévision';
	@override String get loadMore => 'Charger plus de titres';
	@override String get empty => 'Aucun titre correspondant dans vos bibliothèques actuellement visibles.';
	@override String get retry => 'Impossible de charger d\'autres titres : sélectionnez pour réessayer';
	@override String get description => 'Explorez les films et émissions de ce studio dans vos bibliothèques.';
}

// Path: dashboard
class _Translations$dashboard$fr extends Translations$dashboard$en {
	_Translations$dashboard$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get previousFeature => 'Titre vedette précédent';
	@override String get nextFeature => 'Titre suivant en vedette';
	@override String get cinemaHome => 'ACCUEIL';
	@override String get episodeFallback => 'Épisode télé';
	@override String timeLeft({required Object minutes}) => '${minutes} min restantes';
	@override String timeLeftHours({required Object hours, required Object minutes}) => '${hours} h ${minutes} min restantes';
	@override String get spoilerHidden => 'Détails de l\'épisode masqués par votre préférence de spoiler.';
	@override String get synopsisUnavailable => 'Ouvrez les détails pour en savoir plus sur ce titre.';
	@override String get yourSpace => 'VOTRE ESPACE';
	@override String get title => 'Votre cinéma.';
	@override String get subtitle => 'Reprenez une histoire ou trouvez la suivante.';
	@override String get featured => 'À LA UNE SUR LUROKA';
	@override String get jumpBackIn => 'Reprendre le visionnage';
	@override String episodeLabel({required Object season, required Object episode}) => 'S${season} · E${episode}';
	@override String get anotherPick => 'Un autre choix';
	@override String get exploreSeries => 'Explorer la série';
	@override String get showFeatured => 'À la une sur l’accueil';
	@override String get showFeaturedDescription => 'Afficher les films et émissions en vedette en haut de la page d\'accueil.';
}

// Path: lurokaCatalog
class _Translations$lurokaCatalog$fr extends Translations$lurokaCatalog$en {
	_Translations$lurokaCatalog$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get aboutPerson => 'SOUS LES PROJECTEURS';
	@override String get biographyUnavailable => 'Une biographie n\'est pas disponible sur ce serveur.';
	@override String get filmography => 'Films et émissions dans vos bibliothèques';
	@override String get recommended => 'Recommandations';
	@override String get browse => 'Tous les titres';
	@override String get collections => 'Collections';
	@override String get browseHint => 'Explorez votre catalogue. Façonnez la sélection avec des filtres et un tri.';
	@override String get recommendedHint => 'Trouvez votre prochaine histoire';
	@override String get details => 'Derrière l\'histoire';
}

// Path: referenceDetails
class _Translations$referenceDetails$fr extends Translations$referenceDetails$en {
	_Translations$referenceDetails$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get oneEpisodeLeft => 'Il reste 1 épisode';
	@override String get playAll => 'Jouer à tout';
	@override String get present => 'Présent';
	@override String get continuing => 'Continuer';
	@override String get upNext => 'À suivre';
	@override String episodesLeft({required Object count}) => 'Épisodes ${count} restants';
}

// Path: lurokaThemes
class _Translations$lurokaThemes$fr extends Translations$lurokaThemes$en {
	_Translations$lurokaThemes$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get patina => 'Patine';
	@override String get afterimage => 'Rémanence';
	@override String get letterpress => 'Typographie';
	@override String get title => 'Palettes cinéma Luroka';
	@override String get coral => 'Corail';
	@override String get ocean => 'Océan';
	@override String get jade => 'Jade';
	@override String get amethyst => 'Améthyste';
	@override String get silverScreen => 'Écran d’argent';
	@override String get blackCherry => 'Cerise noire';
	@override String get darkThemes => 'À la nuit tombée';
	@override String get lightThemes => 'Lumière du jour';
	@override String get moreThemes => 'Plus de thèmes';
	@override String get moreThemesDescription => 'Parcourez des palettes supplémentaires et des couleurs personnalisées';
	@override String get obsidian => 'Obsidienne';
	@override String get nocturne => 'Nocturne';
	@override String get burgundy => 'Bourgogne';
	@override String get slate => 'Ardoise';
	@override String get espresso => 'Expresso';
	@override String get pearl => 'Perle';
	@override String get linen => 'Lin';
	@override String get sunrise => 'Lever du soleil';
	@override String get coastal => 'Côtier';
	@override String get latte => 'Latté';
	@override String get sage => 'Sauge';
	@override String get lavender => 'Lavande';
}

// Path: customPerformance
class _Translations$customPerformance$fr extends Translations$customPerformance$en {
	_Translations$customPerformance$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Performances et effets';
	@override String get fireStickMode => 'Mode appareil basse consommation';
	@override String get description => 'Utilisez des effets réduits, des arrière-plans statiques, des illustrations limitées à 720p et un cache d\'images de 40 Mio. Lorsqu\'il est activé, cela remplace les effets visuels ; le désactiver restaure vos préférences d’effets visuels.';
	@override String get detailsTitle => 'Détails des performances';
	@override String get details => 'Effets actifs, limite de cache d\'images et mesures des performances de navigation';
	@override String get effectsTier => 'Niveau d\'effets actifs';
	@override String get imageCache => 'Limite du cache d\'images';
	@override String get measurement => 'Mesure de navigation';
	@override String get measureInstructions => 'Démarrez un échantillon de 20 secondes, revenez à Accueil et parcourez à l\'aide de la télécommande. Revenez ici pour voir les résultats. Répétez les mêmes actions avec le mode activé et désactivé pour comparer. Cela mesure le travail de l’interface utilisateur Flutter, et non les performances du décodeur vidéo.';
	@override String get startSample => 'Démarrer un échantillon de 20 secondes';
	@override String get stopSample => 'Terminer l\'échantillon maintenant';
	@override String get sampling => 'Échantillonnage : revenez à Accueil et parcourez. Les résultats seront conservés ici.';
	@override String get frames => 'Images échantillonnées';
	@override String get slowFrames => 'Cadres au-dessus du budget';
	@override String get buildP95 => 'Temps de création de l\'interface utilisateur (95e centile)';
	@override String get rasterP95 => 'Temps raster (95e percentile)';
	@override String get frameBudget => 'Budget par image';
	@override String get processMemory => 'Mémoire de processus d\'application à la fin de l\'échantillon';
	@override String get noFrames => 'Aucune image rendue n\'a été capturée. Démarrez un autre échantillon et parcourez l’application.';
}

// Path: homeLayout
class _Translations$homeLayout$fr extends Translations$homeLayout$en {
	_Translations$homeLayout$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get upcomingRestoreHint => 'Vous pouvez réafficher la série depuis Personnaliser l’accueil.';
	@override String get hideUpcoming => 'Masquer des épisodes à venir';
	@override String get hiddenUpcoming => 'Séries masquées des épisodes à venir';
	@override String get noHiddenUpcoming => 'Aucune série masquée';
	@override String get manageStudios => 'Choisir et commander des studios';
	@override String get manageStudiosDescription => 'Choisissez les studios qui apparaissent pour ce profil et organisez leur commande.';
	@override String get studioUnavailable => 'Seuls les studios trouvés dans vos bibliothèques sélectionnées apparaissent sur Accueil.';
	@override String get showAllStudios => 'Afficher tous les studios';
	@override String get hideAllStudios => 'Masquer tous les studios';
	@override String get reorderStudio => 'Modifier l\'ordre des studios';
	@override String get tvSpotlightStyle => 'Style de la sélection';
	@override String get immersiveCinema => 'Cinéma immersif';
	@override String get livingSpotlight => 'Sélection animée';
	@override String get landscapeCards => 'Paysage';
	@override String get posterCards => 'Affiches';
	@override String get episodeThumbnails => 'Images des épisodes dans Continuer à regarder';
	@override String get episodeThumbnailsDescription => 'Affichez des images d\'épisodes au lieu d\'affiches de séries ou de saisons dans Continuer à regarder et Suivant.';
	@override String get spotlightSource => 'Source du contenu à la une';
	@override String get spotlightSourceDescription => 'For You utilise l’activité de visualisation de ce profil sur cet appareil, ainsi que les favoris et les titres de bibliothèque.';
	@override String get spotlightForYou => 'Pour toi';
	@override String get spotlightForYouDescription => 'Un mélange de ce que vous regardez, de vos favoris, des nouveaux ajouts et des tendances, en utilisant l\'activité de visualisation de ce profil sur cet appareil.';
	@override String get spotlightTrending => 'Tendance';
	@override String get spotlightTrendingDescription => 'Films et émissions populaires dans vos bibliothèques.';
	@override String get spotlightContinue => 'Continuer à regarder';
	@override String get spotlightContinueDescription => 'Titres que vous avez commencés et épisodes que vous pouvez continuer.';
	@override String get spotlightFavorites => 'De vos favoris';
	@override String get spotlightInspired => 'Inspiré par votre visionnage';
	@override String get spotlightNextUp => 'Ensuite';
	@override String get title => 'Personnaliser la maison';
	@override String get description => 'Choisissez l\'ordre des lignes et la visibilité de ce profil. Sélectionnez une ligne pour la déplacer ou la masquer.';
	@override String get rows => 'Lignes d\'accueil';
	@override String get progressLayout => 'Continuez à regarder et ensuite';
	@override String get progressCombined => 'Combiné en une seule rangée';
	@override String get progressSeparate => 'Lignes séparées';
	@override String get progressDescription => 'Séparez Next Up lorsqu’il est pris en charge par le serveur. Les autres serveurs restent combinés.';
	@override String get visible => 'Visible';
	@override String get hidden => 'Caché';
	@override String get showRow => 'Afficher la ligne';
	@override String get hideRow => 'Masquer la ligne';
	@override String get moveUp => 'Monter';
	@override String get moveRow => 'Déplacer la ligne';
	@override String get moveToTop => 'Déplacer tout en haut';
	@override String get moveToBottom => 'Déplacer tout en bas';
	@override String get undo => 'Annuler';
	@override String get serverArt => 'Préférer les images du serveur';
	@override String get minimal => 'Minimaliste';
	@override String get addRow => 'Ajouter une ligne';
	@override String get cardStyle => 'Style de carte';
	@override String get rowSearch => 'Rechercher une ligne';
	@override String get progressHelp => 'Reprenez les films et épisodes en cours ou lancez le prochain épisode d’une série. Affichez ces deux catégories ensemble ou sur deux lignes distinctes.';
	@override String windowDays({required Object count}) => '${count} jours';
	@override String get moveDown => 'Descendre';
	@override String get pinnedCollections => 'Collections épinglées';
	@override String get pinInstructions => 'Ouvrez le menu d\'une collection et choisissez Pin pour Accueil. Sélectionnez ici une collection épinglée pour supprimer son raccourci.';
	@override String get pinCollection => 'Pin à la maison';
	@override String get unpinCollection => 'Désépingler de la maison';
	@override String get reset => 'Restaurer les lignes par défaut';
	@override String get resetDescription => 'Restaurer l\'ordre d\'origine des lignes et afficher toutes les lignes de ce profil ? Vos collections épinglées seront conservées.';
	@override String get saveFailed => 'Impossible d\'enregistrer l\'agencement de votre maison. Veuillez réessayer.';
	@override String get emptyHint => 'Les lignes peuvent être masquées. Ouvrez Personnaliser l\'accueil pour les afficher à nouveau.';
	@override String get upcomingEpisodes => 'Prochains épisodes';
	@override String get upcomingOff => 'Désactivé';
	@override String get upcomingFavorites => 'Favoris';
	@override String get upcomingWatched => 'Déjà regardés';
	@override String get upcomingAll => 'Toutes les émissions';
	@override String get upcomingBoth => 'Favoris et déjà regardés';
	@override String get upcomingWatchedFavorites => 'Favoris avec progression de visionnage';
	@override String get upcomingHint => 'Les prochaines dates de diffusion ne sont vérifiées en arrière-plan que lorsque cette ligne est activée. Les résultats sont limités et peuvent ne pas encore être disponibles sur votre serveur.';
	@override String airDate({required Object date}) => 'Date de diffusion : ${date}';
}

// Path: screenTime
class _Translations$screenTime$fr extends Translations$screenTime$en {
	_Translations$screenTime$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Temps d\'écran';
	@override String get description => 'Voir le temps passé à regarder des vidéos sur ce profil';
	@override String get today => 'Aujourd\'hui';
	@override String get thisWeek => 'Cette semaine';
	@override String get thisMonth => 'Ce mois-ci';
	@override String get lessThanMinute => '< 1 min';
	@override String minutes({required Object count}) => '${count} min';
	@override String hours({required Object count}) => '${count} heures';
	@override String hoursMinutes({required Object hours, required Object minutes}) => '${hours} heures ${minutes} min';
}

// Path: activityStats
class _Translations$activityStats$fr extends Translations$activityStats$en {
	_Translations$activityStats$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Affichage des statistiques';
	@override String get period => 'Période';
	@override String get last7Days => '7 jours';
	@override String get last30Days => '30 jours';
	@override String get last90Days => '90 jours';
	@override String get thisYear => 'Année';
	@override String get allTime => 'Tout';
	@override String get heroAllTime => 'Tout le temps';
	@override String get heroDailyAverage => 'Moyenne quotidienne';
	@override String get consistency => 'Cohérence';
	@override String get currentStreak => 'Série actuelle';
	@override String dayCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: 'Jour ${n}',
		other: '${n} jours',
	);
	@override String get longestStreak => 'La plus longue séquence';
	@override String get bestDay => 'Meilleur jour';
	@override String get bestWeek => 'Meilleure semaine';
	@override String get trendTitle => 'Regarder l\'heure';
	@override String get trendToday => 'Aujourd\'hui';
	@override String gapDetail({required Object stat, required Object range}) => '${stat} sur ${range}';
	@override String get patternsTitle => 'Vos patrons';
	@override String mostlyKind({required Object kind}) => 'Principalement ${kind}';
	@override String get weekdayTitle => 'En semaine';
	@override String get hoursTitle => 'Par heure de la journée';
	@override String get amLabel => 'SUIS';
	@override String get pmLabel => 'MP';
	@override String get kindsTitle => 'Par catégorie';
	@override String get kindMovie => 'Films';
	@override String get kindTv => 'Télévision';
	@override String get kindLiveTv => 'Télévision en direct';
	@override String get kindMusic => 'Musique';
	@override String get kindOther => 'Autre';
	@override String get topTitlesTitle => 'Les plus regardés';
	@override String get sessionsTitle => 'Séances récentes';
	@override String get recentViewingTitle => 'Visualisation récente';
	@override String get recentViewingHint => 'Durée totale de visionnage au cours de la période sélectionnée. Les dates indiquent le dernier visionnage.';
	@override String get showMore => 'Afficher plus';
	@override String get sessionNoTitle => 'Lecture non identifiée';
	@override String get emptyTitle => 'Rien ici encore';
	@override String get emptyBody => 'Regardez quelque chose et vos statistiques s\'accumuleront ici.';
	@override String get noDataInPeriod => 'Aucune lecture enregistrée pendant cette période.';
	@override String get overview => 'Aperçu';
	@override String get history => 'Historique';
	@override String get patternsTab => 'Modèles';
	@override String get gettingStarted => 'L\'activité ne fait que commencer. Les tendances de visionnage apparaîtront après quelques jours d\'activité.';
	@override String get monthlyRecap => 'Récapitulatif mensuel';
	@override String get measurementHint => 'La durée reflète la lecture enregistrée, et non les titres visionnés en entier.';
	@override String get ledgerScope => 'L’activité provient du registre de lecture Luroka local de ce profil. L’historique de visionnage sur le serveur et la lecture dans d’autres applications ne sont pas inclus.';
	@override String get watchedPeriod => 'Regardé au cours de cette période';
	@override String get activeDays => 'Jours d\'activité';
	@override String get dailyAverage => 'Moyenne quotidienne';
	@override String get previousPeriod => 'Période précédente';
	@override String get insufficientHistory => 'Historique insuffisant';
	@override String get drillDown => 'Afficher l\'activité pour ces dates';
	@override String get searchHistory => 'Rechercher dans l\'historique de visionnage';
	@override String get allKinds => 'Tout';
	@override String get moviesFilter => 'Films';
	@override String get episodesFilter => 'Épisodes';
	@override String get datesFilter => 'Dates';
	@override String get clearDates => 'Effacer les dates';
	@override String get noMatches => 'Aucun visionnage ne correspond à ces filtres.';
	@override String get allHistory => 'Afficher tout l\'historique';
	@override String get historyError => 'Impossible de charger l\'historique. Veuillez réessayer.';
	@override String titlesPlayed({required Object count}) => '${count} titres lus · épisodes comptés séparément';
	@override String monthWatched({required Object duration}) => '${duration} regardé(s) ce mois-ci';
	@override String lifetimeSummary({required Object total, required Object average}) => 'Depuis le début : ${total} · Moyenne quotidienne : ${average}';
	@override String chartScale({required Object duration}) => 'Échelle : 0 – ${duration}';
	@override String get titlesPlayedLabel => 'Titres lus';
	@override String get playedHint => 'Les épisodes sont comptés séparément. La durée de lecture n\'indique pas l\'achèvement.';
}

// Path: search
class _Translations$search$fr extends Translations$search$en {
	_Translations$search$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get bestMatch => 'Meilleur résultat';
	@override String get voice => 'Recherche vocale';
	@override String get hint => 'Rechercher des films, des séries, de la musique...';
	@override String get tryDifferentTerm => 'Essayez un autre terme de recherche';
	@override String get searchYourMedia => 'Rechercher dans vos médias';
	@override String get enterTitleActorOrKeyword => 'Entrez un titre, un acteur ou un mot-clé';
	@override String get people => 'Les gens';
	@override String get recentSearches => 'Recherches récentes';
	@override String get clearHistory => 'Effacer l\'historique';
}

// Path: hotkeys
class _Translations$hotkeys$fr extends Translations$hotkeys$en {
	_Translations$hotkeys$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String setShortcutFor({required Object actionName}) => 'Définir un raccourci pour ${actionName}';
	@override String get clearShortcut => 'Effacer le raccourci';
	@override String get noShortcutSet => 'Aucun raccourci défini';
	@override String get currentShortcut => 'Raccourci actuel :';
	@override String get pressToRecord => 'Sélectionner pour enregistrer un raccourci';
	@override String get recordingShortcut => 'Appuyez maintenant sur le raccourci';
	@override late final _Translations$hotkeys$actions$fr actions = _Translations$hotkeys$actions$fr._(_root);
}

// Path: fileInfo
class _Translations$fileInfo$fr extends Translations$fileInfo$en {
	_Translations$fileInfo$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Informations sur le fichier';
	@override String get overview => 'Aperçu';
	@override String get video => 'Vidéo';
	@override String get audio => 'Audio';
	@override String get subtitles => 'Sous-titres';
	@override String get images => 'Images intégrées';
	@override String get dataStreams => 'Flux de données';
	@override String get lyrics => 'Paroles';
	@override String get file => 'Fichier';
	@override String get attachments => 'Pièces jointes';
	@override String get delivery => 'Diffusion';
	@override String versionCounter({required Object index, required Object count}) => 'Version ${index} sur ${count}';
	@override String fileCounter({required Object index, required Object count}) => 'Fichier ${index} sur ${count}';
	@override String get noStreams => 'Le serveur n\'a signalé aucun flux pour ce fichier.';
	@override String get copyPath => 'Copier le chemin';
	@override String get pathCopied => 'Chemin du fichier copié';
	@override String get codec => 'Codec';
	@override String get codecTag => 'Balise de codec';
	@override String get resolution => 'Résolution';
	@override String get codedResolution => 'Résolution codée';
	@override String get bitrate => 'Débit';
	@override String get frameRate => 'Fréquence d\'images';
	@override String get rotation => 'Rotation';
	@override String get comment => 'Commentaire';
	@override String get audioDescription => 'Audiodescription';
	@override String get headerCompression => 'Compression d\'en-tête';
	@override String get sidecarFile => 'Fichier annexe';
	@override String get transportTimestamp => 'Horodatage du transport';
	@override String get displayOffset => 'Décalage d\'affichage';
	@override String get previewFailureCode => 'Code d\'échec de l\'aperçu';
	@override String get previewRetries => 'Tentatives d\'aperçu';
	@override String get aspectRatio => 'Format d\'image';
	@override String get pixelAspectRatio => 'Rapport d\'aspect des pixels';
	@override String get profile => 'Profil';
	@override String get level => 'Niveau';
	@override String get bitDepth => 'Profondeur de bits';
	@override String get pixelFormat => 'Format de pixels';
	@override String get colorSpace => 'Espace colorimétrique';
	@override String get colorRange => 'Gamme de couleurs';
	@override String get colorPrimaries => 'Couleurs primaires';
	@override String get colorTransfer => 'Transfert de couleur';
	@override String get chromaSubsampling => 'Sous-échantillonnage chromatique';
	@override String get chromaLocation => 'Position du chroma';
	@override String get scanType => 'Type de balayage';
	@override String get interlaced => 'Entrelacé';
	@override String get anamorphic => 'Anamorphique';
	@override String get referenceFrames => 'Images de référence';
	@override String get dynamicRange => 'Plage dynamique';
	@override String get dolbyVision => 'Dolby Vision';
	@override String get dolbyVisionLevel => 'Niveau Dolby Vision';
	@override String get dolbyVisionVersion => 'Version Dolby Vision';
	@override String get dolbyVisionLayers => 'Couches Dolby Vision';
	@override String get baseLayerCompatibility => 'Compatibilité de la couche de base';
	@override String get avcBitstream => 'Flux binaire AVC';
	@override String get nalLengthSize => 'Taille de longueur NAL';
	@override String get scalingMatrix => 'Matrice de mise à l\'échelle personnalisée';
	@override String get streamIdentifier => 'Identifiant de flux';
	@override String get streamIndex => 'Index de flux';
	@override String get streamId => 'ID de flux';
	@override String get language => 'Langue';
	@override String get languageCode => 'Code de langue';
	@override String get streamTitle => 'Titre de la piste';
	@override String get channels => 'Canaux';
	@override String get sampleRate => 'Fréquence d\'échantillonnage';
	@override String get spatialAudio => 'Audio spatial';
	@override String get textBased => 'Basé sur du texte';
	@override String get subtitleFormat => 'Format annexe';
	@override String get provider => 'Fournisseur';
	@override String get matchScore => 'Score de correspondance';
	@override String get externalDelivery => 'Peut être diffusé séparément';
	@override String get sidecarPath => 'Chemin du fichier annexe';
	@override String get sourceStream => 'Copié depuis';
	@override String get temporary => 'Temporaire';
	@override String get timeBase => 'Base de temps';
	@override String get overallBitrate => 'Débit global';
	@override String get path => 'Chemin';
	@override String get fileName => 'Nom du fichier';
	@override String get size => 'Taille';
	@override String get totalSize => 'Taille totale';
	@override String get container => 'Conteneur';
	@override String get duration => 'Durée';
	@override String get previewThumbnails => 'Vignettes d\'aperçu';
	@override String get previewIndex => 'Index d\'aperçu';
	@override String get packetLength => 'Longueur du paquet';
	@override String get filePresent => 'Fichier présent';
	@override String get fileReadable => 'Lisible par le serveur';
	@override String get streamPath => 'Chemin du flux';
	@override String get optimizedForStreaming => 'Optimisé pour le streaming';
	@override String get has64bitOffsets => 'Décalages 64 bits';
	@override String get protocol => 'Protocole';
	@override String get mediaType => 'Type de média';
	@override String get sourceKind => 'Type de source';
	@override String get optimizedVersion => 'Version optimisée';
	@override String get optimizationTarget => 'Cible d\'optimisation';
	@override String get deletedAt => 'Supprimé';
	@override String get remoteSource => 'Source distante';
	@override String get infiniteStream => 'Flux infini';
	@override String get directPlay => 'Lecture directe';
	@override String get directStream => 'Flux direct';
	@override String get transcoding => 'Transcodage';
	@override String get etag => 'ETag';
	@override String get versionId => 'ID de version';
	@override String get fileId => 'ID de fichier';
	@override String get defaultAudioTrack => 'Piste audio par défaut';
	@override String get defaultSubtitleTrack => 'Piste de sous-titres par défaut';
	@override String get subtitlesOff => 'Désactivés';
	@override String get flagDefault => 'Par défaut';
	@override String get flagForced => 'Forcé';
	@override String get flagSelected => 'Sélectionné';
	@override String get flagExternal => 'Externe';
	@override String get flagHearingImpaired => 'Sourds et malentendants';
	@override String get flagDub => 'Doublage';
	@override String get flagOriginal => 'Originale';
	@override String get channelsMono => 'Mono';
	@override String dolbyVisionProfile({required Object profile}) => 'Profil ${profile}';
}

// Path: mediaMenu
class _Translations$mediaMenu$fr extends Translations$mediaMenu$en {
	_Translations$mediaMenu$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get markAsWatched => 'Marquer comme vu';
	@override String get markAsUnwatched => 'Marquer comme non visionné';
	@override String get clearProgress => 'Des progrès évidents';
	@override String get removeFromContinueWatching => 'Supprimer de la liste "Continuer à regarder"';
	@override String get viewDetails => 'Voir les détails';
	@override String get goToSeries => 'Aller à la série';
	@override String get shufflePlay => 'Lecture aléatoire';
	@override String get shuffleNotAvailableOffline => 'La lecture aléatoire n’est pas disponible hors ligne';
	@override String get fileInfo => 'Informations sur le fichier';
	@override String get deleteEpisodeFromServer => 'Supprimer l\'épisode du serveur';
	@override String get deleteSeasonFromServer => 'Supprimer la saison du serveur';
	@override String get deleteShowFromServer => 'Supprimer la série du serveur';
	@override String get deleteMovieFromServer => 'Supprimer le film du serveur';
	@override String get deleteEpisodeTitle => 'Supprimer cet épisode ?';
	@override String get deleteSeasonTitle => 'Supprimer cette saison ?';
	@override String get deleteShowTitle => 'Supprimer cette série ?';
	@override String get deleteMovieTitle => 'Supprimer ce film ?';
	@override String get deleteEpisodeConfirm => 'Supprimer l\'épisode';
	@override String get deleteSeasonConfirm => 'Supprimer la saison';
	@override String get deleteShowConfirm => 'Supprimer la série';
	@override String get deleteMovieConfirm => 'Supprimer le film';
	@override String get deleteAnyway => 'Supprimer quand même';
	@override String confirmDeleteTarget({required Object title}) => 'Supprimer définitivement ${title} de votre serveur ?';
	@override String get deleteMultipleWarning => 'Cela inclut tous les épisodes et leurs fichiers.';
	@override String deleteEpisodeCountWarning({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: 'Cela supprime ${n} épisode qu\'elle contient, ainsi que son fichier.',
		other: 'Cela supprime les ${n} épisodes qu\'elle contient, ainsi que leurs fichiers.',
	);
	@override String deleteMultiPartWarning({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: 'Cet élément est stocké sous forme de ${n} fichier, qui sera supprimé.',
		other: 'Cet élément est stocké sur ${n} fichiers, et ils seront tous supprimés.',
	);
	@override String deleteSharedFileHeading({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: '${n} autre épisode est stocké dans le même fichier et sera également supprimé :',
		other: '${n} autres épisodes sont stockés dans le même fichier et seront également supprimés :',
	);
	@override String get deleteScopeUnverifiedProbeFailed => 'Luroka n\'a pas pu vérifier quels fichiers seront supprimés ; il risque donc d\'en supprimer plus que l\'élément nommé ci-dessus. Annulez et réessayez, ou supprimez quand même.';
	@override String get deleteScopeUnverifiedNoFileInfo => 'Votre serveur n\'a pas fourni les détails du fichier pour cet élément, Luroka ne peut donc pas vérifier quels fichiers seront supprimés. Il risque d\'en supprimer plus que l\'élément nommé ci-dessus.';
	@override String get mediaDeletedSuccessfully => 'Élément média supprimé avec succès';
	@override String get mediaFailedToDelete => 'Échec de la suppression de l\'élément média';
	@override String get rate => 'Noter';
	@override String get playFromBeginning => 'Lire depuis le début';
	@override String get playVersion => 'Lire la version...';
	@override String get removeFromNextUp => 'Supprimer de À suivre';
}

// Path: rateSheet
class _Translations$rateSheet$fr extends Translations$rateSheet$en {
	_Translations$rateSheet$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Noter';
	@override String get server => 'Serveur';
	@override String get favorite => 'Favori';
	@override String get favorited => 'Ajouté aux favoris';
	@override String get saved => 'Enregistré';
	@override String get notAvailable => 'Aucune correspondance trouvée';
	@override String get noConnectedServices => 'Connectez un service dans les paramètres pour pouvoir y attribuer une note.';
	@override String get addFavorite => 'Ajouter aux favoris';
	@override String get removeFavorite => 'Supprimer des favoris';
}

// Path: accessibility
class _Translations$accessibility$fr extends Translations$accessibility$en {
	_Translations$accessibility$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String mediaCardMovie({required Object title}) => '${title}, film';
	@override String mediaCardShow({required Object title}) => '${title}, série TV';
	@override String mediaCardEpisode({required Object title, required Object episodeInfo}) => '${title}, ${episodeInfo}';
	@override String mediaCardSeason({required Object title, required Object seasonInfo}) => '${title}, ${seasonInfo}';
	@override String get mediaCardWatched => 'visionné';
	@override String mediaCardPartiallyWatched({required Object percent}) => '${percent} pour cent visionné';
	@override String get mediaCardUnwatched => 'non visionné';
	@override String get tapToPlay => 'Appuyez pour lire';
	@override String get decrease => 'Diminuer';
	@override String get increase => 'Augmenter';
	@override String decreaseValue({required Object label}) => 'Diminuer ${label}';
	@override String increaseValue({required Object label}) => 'Augmenter ${label}';
	@override String get hue => 'Teinte';
	@override String get saturation => 'Saturation';
	@override String get brightness => 'Luminosité';
	@override String get hexColor => 'Couleur hexadécimale';
	@override String get expandText => 'Développer le texte';
	@override String get collapseText => 'Replier le texte';
	@override String get alphabetNavigation => 'Navigation alphabétique';
	@override String get alphabetScrollHint => 'Balayez vers le haut ou le bas pour changer de lettre';
	@override String rowColumnPosition({required Object row, required Object rowCount, required Object column, required Object columnCount}) => 'Ligne ${row} sur ${rowCount}, colonne ${column} sur ${columnCount}';
	@override String rowPosition({required Object row, required Object rowCount}) => 'Ligne ${row} sur ${rowCount}';
	@override String get autoScrollPlay => 'Lancer le défilement automatique';
	@override String get autoScrollPause => 'Suspendre le défilement automatique';
	@override String get hueShort => 'T';
	@override String get saturationShort => 'S';
	@override String get valueShort => 'V';
}

// Path: tooltips
class _Translations$tooltips$fr extends Translations$tooltips$en {
	_Translations$tooltips$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get shufflePlay => 'Lecture aléatoire';
	@override String get playTrailer => 'Lire la bande-annonce';
	@override String get markAsWatched => 'Marquer comme vu';
	@override String get markAsUnwatched => 'Marquer comme non vu';
}

// Path: audioTracks
class _Translations$audioTracks$fr extends Translations$audioTracks$en {
	_Translations$audioTracks$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String track({required Object n}) => 'Piste audio ${n}';
}

// Path: videoControls
class _Translations$videoControls$fr extends Translations$videoControls$en {
	_Translations$videoControls$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get audioLabel => 'Audio';
	@override String get subtitlesLabel => 'Sous-titres';
	@override String addTime({required Object amount, required Object unit}) => '+${amount}${unit}';
	@override String get letterbox => 'Format letterbox';
	@override String get fillScreen => 'Remplir l’écran';
	@override String get stretch => 'Étirer';
	@override String get lockRotation => 'Verrouiller la rotation';
	@override String get unlockRotation => 'Déverrouiller la rotation';
	@override String get timerActive => 'Minuterie active';
	@override String playbackWillPauseIn({required Object duration}) => 'La lecture sera mise en pause dans ${duration}';
	@override String get sleepTimerEndOfVideo => 'Fin de la vidéo actuelle';
	@override String get sleepTimerStopAtHeader => 'Arrêter à';
	@override String get sleepTimerDurationHeader => 'Minuterie';
	@override String get playbackWillPauseAtEnd => 'La lecture sera mise en pause à la fin de cette vidéo';
	@override String get stillWatching => 'Toujours en train de regarder ?';
	@override String pausingIn({required Object seconds}) => 'Pause dans ${seconds}s';
	@override String get continueWatching => 'Continuer';
	@override String get autoPlayNext => 'Lecture automatique de l’élément suivant';
	@override String get playNext => 'Lire l\'épisode suivant';
	@override String get playButton => 'Lire';
	@override String get pauseButton => 'Pause';
	@override String get playbackPaused => 'En pause';
	@override String get playbackResumed => 'En lecture';
	@override String get loadingVideo => 'Chargement de la vidéo';
	@override String get showPlaybackControls => 'Afficher les commandes de lecture';
	@override String get hidePlaybackControls => 'Masquer les commandes de lecture';
	@override String seekBackwardButton({required Object seconds}) => 'Reculer de ${seconds} secondes';
	@override String seekForwardButton({required Object seconds}) => 'Avancer de ${seconds} secondes';
	@override String get previousButton => 'Épisode précédent';
	@override String get nextButton => 'Épisode suivant';
	@override String get previousChapterButton => 'Chapitre précédent';
	@override String get nextChapterButton => 'Chapitre suivant';
	@override String get muteButton => 'Couper le son';
	@override String get unmuteButton => 'Rétablir le son';
	@override String get settingsButton => 'Paramètres de lecture';
	@override String get infoButton => 'Informations';
	@override String get tracksButton => 'Audio et sous-titres';
	@override String get chaptersButton => 'Chapitres';
	@override String get versionQualityButton => 'Version et qualité';
	@override String get versionColumnHeader => 'Version';
	@override String get qualityColumnHeader => 'Qualité';
	@override String get qualityOriginal => 'Originale';
	@override String qualityPresetLabel({required Object resolution, required Object bitrate}) => '${resolution}p ${bitrate} Mbps';
	@override String qualityBitrateLabel({required Object bitrate}) => '${bitrate} Mbit/s';
	@override String get subtitleOptions => 'Options des sous-titres';
	@override String get transcodeUnavailableFallback => 'Transcodage indisponible — lecture en qualité originale';
	@override String get subtitleUnavailableFallback => 'Impossible de charger les sous-titres sélectionnés — poursuite de la lecture sans sous-titres';
	@override String get pipButton => 'Mode image dans l’image';
	@override String get aspectRatioButton => 'Format d\'image';
	@override String get ambientLighting => 'Éclairage ambiant';
	@override String get fullscreenButton => 'Passer en mode plein écran';
	@override String get exitFullscreenButton => 'Quitter le mode plein écran';
	@override String get alwaysOnTopButton => 'Toujours au premier plan';
	@override String get rotationLockButton => 'Verrouillage de rotation';
	@override String get lockScreen => 'Verrouiller l\'écran';
	@override String get screenLockButton => 'Verrouillage de l\'écran';
	@override String get longPressToUnlock => 'Appui long pour déverrouiller';
	@override String get timelineSlider => 'Barre de progression vidéo';
	@override String get volumeSlider => 'Niveau du volume';
	@override String endsAt({required Object time}) => 'Se termine à ${time}';
	@override String get pipActive => 'Lecture en mode image dans l\'image';
	@override String get pipFailed => 'Échec du démarrage du mode image dans l\'image';
	@override String get screenshotSaved => 'Capture d\'écran enregistrée';
	@override String get screenshotFailed => 'Impossible de prendre une capture d\'écran';
	@override String zoomPercent({required Object percent}) => 'Zoom ${percent} %';
	@override String volumePercent({required Object percent}) => 'Volume ${percent} %';
	@override late final _Translations$videoControls$pipErrors$fr pipErrors = _Translations$videoControls$pipErrors$fr._(_root);
	@override String get chapters => 'Chapitres';
	@override String get noChaptersAvailable => 'Aucun chapitre disponible';
	@override String get queue => 'File d\'attente';
	@override String get noQueueItems => 'Aucun élément dans la file d\'attente';
	@override String get noAudioDevicesAvailable => 'Aucun appareil audio disponible';
	@override String get searchSubtitles => 'Rechercher des sous-titres';
	@override String get language => 'Langue';
	@override String get noSubtitlesFound => 'Aucun sous-titre trouvé';
	@override String get subtitleDownloaded => 'Sous-titre téléchargé';
	@override String get subtitleDownloadedNotApplied => 'Le sous-titre a été téléchargé, mais n’a pas pu être sélectionné';
	@override String get subtitleDownloadFailed => 'Échec du téléchargement du sous-titre';
	@override String get searchLanguages => 'Rechercher des langues...';
	@override String get skipIntro => 'Passer l’intro';
	@override String get skipCredits => 'Passer le générique';
	@override String get nextEpisode => 'Épisode suivant';
	@override String subtitleTrack({required Object n}) => 'Piste ${n}';
	@override String subtitleFile({required Object name}) => 'Sous-titre ${name}';
	@override String forcedTrack({required Object label}) => '${label} (forcé)';
	@override String get osdSubtitlesOff => 'Sous-titres : désactivés';
	@override String osdSubtitles({required Object track}) => 'Sous-titres : ${track}';
	@override String osdAudio({required Object track}) => 'Audio : ${track}';
}

// Path: messages
class _Translations$messages$fr extends Translations$messages$en {
	_Translations$messages$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get markedAsWatched => 'Marqué comme vu';
	@override String get markedAsUnwatched => 'Marqué comme non vu';
	@override String get markedAsWatchedOffline => 'Marqué comme vu (se synchronisera lorsque vous serez en ligne)';
	@override String get markedAsUnwatchedOffline => 'Marqué comme non vu (sera synchronisé lorsque vous serez en ligne)';
	@override String autoRemovedWatchedDownload({required Object title}) => 'Supprimé automatiquement : ${title}';
	@override String autoRemovedWatchedDownloads({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: '${n} téléchargement vu supprimé automatiquement',
		other: '${n} téléchargements vus supprimés automatiquement',
	);
	@override String get removedFromContinueWatching => 'Supprimé de « Continuer à regarder »';
	@override String errorLoading({required Object error}) => 'Erreur : ${error}';
	@override String get searchPartialResults => 'Certains serveurs multimédia n\'ont pas pu être interrogés. Affichage des résultats disponibles.';
	@override String get streamInterrupted => 'La lecture a été interrompue. Appuyez sur Lecture ou avancez pour réessayer.';
	@override String get liveStreamInterrupted => 'Le direct a été interrompu. Appuyez sur Lecture pour réessayer.';
	@override String get fileInfoNotAvailable => 'Informations sur le fichier non disponibles';
	@override String get playbackAuthenticationRequired => 'Reconnectez-vous au serveur multimédia pour lire cet élément.';
	@override String get playbackServerUnavailable => 'Le serveur multimédia est indisponible. Réessayez plus tard.';
	@override String get playbackDataInvalid => 'Le serveur a renvoyé des informations de lecture non valides.';
	@override String get playbackCancelled => 'La lecture a été annulée.';
	@override String get playbackFailed => 'Impossible de démarrer la lecture.';
	@override String playbackFailedDetail({required Object error}) => 'Impossible de démarrer la lecture : ${error}';
	@override String get audioOutputFailed => 'La sortie audio a cessé de répondre. Vérifiez la connexion audio du téléviseur ou de l’ampli ; si les autres applications n’ont pas de son non plus, redémarrez l’appareil.';
	@override String get mediaUnavailable => 'Ce contenu n’est plus disponible.';
	@override String errorLoadingFileInfo({required Object error}) => 'Erreur lors du chargement des informations sur le fichier : ${error}';
	@override String get errorLoadingSeries => 'Erreur lors du chargement de la série';
	@override String get musicNotSupported => 'La lecture de musique n\'est pas encore prise en charge';
	@override String get noDescriptionAvailable => 'Aucune description disponible';
	@override String get noProfilesAvailable => 'Aucun profil disponible';
	@override String get contactAdminForProfiles => 'Contactez votre administrateur serveur pour ajouter des profils';
	@override String get unableToDetermineLibrarySection => 'Impossible de déterminer la section de la bibliothèque pour cet élément';
	@override String get logsCleared => 'Journaux effacés';
	@override String get logsCopied => 'Journaux copiés dans le presse-papiers';
	@override String get noLogsAvailable => 'Aucun journal disponible';
	@override String libraryScanning({required Object title}) => 'Analyse de « ${title} »…';
	@override String libraryScanStarted({required Object title}) => 'Analyse de la bibliothèque lancée pour « ${title} »';
	@override String libraryScanFailed({required Object error}) => 'Échec de l’analyse de la bibliothèque : ${error}';
	@override String metadataRefreshing({required Object title}) => 'Actualisation des métadonnées de « ${title} »…';
	@override String metadataRefreshStarted({required Object title}) => 'Actualisation des métadonnées lancée pour « ${title} »';
	@override String metadataRefreshFailed({required Object error}) => 'Échec de l’actualisation des métadonnées : ${error}';
	@override String get logoutConfirm => 'Êtes-vous sûr de vouloir vous déconnecter ?';
	@override String get logoutDeviceConfirm => 'Se déconnecter de Luroka sur cet appareil ? Tous les profils, y compris les profils Enfants, les comptes de serveur et les médias téléchargés seront supprimés de cet appareil. Vous pourrez vous reconnecter plus tard.';
	@override String get noSeasonsFound => 'Aucune saison trouvée';
	@override String get seasonsLoadFailed => 'Impossible de charger les saisons';
	@override String get noEpisodesFound => 'Aucun épisode trouvé dans la première saison';
	@override String get noEpisodesFoundGeneral => 'Aucun épisode trouvé';
	@override String get episodesLoadFailed => 'Impossible de charger les épisodes';
	@override String get noResultsFound => 'Aucun résultat trouvé';
	@override String sleepTimerSet({required Object label}) => 'Minuterie de mise en veille réglée sur ${label}';
	@override String get noItemsAvailable => 'Aucun élément disponible';
	@override String get failedToCreatePlayQueueNoItems => 'Impossible de créer la file d’attente de lecture : aucun élément';
	@override String failedPlayback({required Object action, required Object error}) => 'Échec de ${action} : ${error}';
	@override String get switchingToCompatiblePlayer => 'Passage au lecteur compatible...';
	@override String get serverLimitTitle => 'Échec de la lecture';
	@override String get serverLimitBody => 'Erreur serveur (HTTP 500). Une limite de bande passante/transcodage a probablement rejeté cette session. Demandez au propriétaire de l\'ajuster.';
	@override String get mediaUnreadableTitle => 'Fichier indisponible';
	@override String get mediaUnreadableBody => 'Le serveur a trouvé cet élément mais n\'a pas pu lire son fichier (HTTP 404). Le fichier a probablement été déplacé, supprimé, ou son stockage est hors ligne. Demandez au propriétaire du serveur de vérifier le fichier et de relancer l\'analyse de la bibliothèque.';
	@override String get serverBusyTitle => 'Flux indisponible';
	@override String get serverBusyBody => 'Le serveur a refusé à plusieurs reprises de diffuser ce fichier (HTTP 503). Il est peut-être en cours de redémarrage ou occupé, ou le stockage du fichier est peut-être hors ligne. Réessayez dans un instant. Si le problème persiste, demandez au propriétaire du serveur de vérifier le serveur et le stockage du fichier.';
	@override String get playbackNotAllowedTitle => 'Lecture non autorisée';
	@override String get playbackNotAllowedBody => 'Le serveur a refusé de diffuser cet élément (HTTP 403). Votre compte n\'a peut-être pas l\'autorisation de le lire, ou le serveur n\'autorise peut-être la lecture que sur son réseau local.';
	@override String get logsUploaded => 'Journaux envoyés';
	@override String get logsUploadFailed => 'Échec de l’envoi des journaux';
	@override String get logId => 'Identifiant du journal';
	@override String get burnedSubtitlesUseMenu => 'Les sous-titres sont incrustés à l’image de ce flux. Modifiez-les depuis le menu des sous-titres.';
	@override String get noVideoUrl => 'Aucune URL vidéo disponible';
	@override String get playbackNoMediaSources => 'Le serveur n’a renvoyé aucune source multimédia lisible';
	@override String get playbackDataNotPrepared => 'La lecture a été lancée avant que les données nécessaires soient prêtes';
	@override String get streamSelectionUnavailable => 'La sélection des flux n’est pas disponible pour cette source';
	@override String get streamSelectionFailed => 'Impossible d’appliquer les flux sélectionnés';
	@override String get trackSelectionNotRemembered => 'Ce choix de piste ne s’applique qu’à la lecture en cours.';
	@override String get serverUnavailableForProfile => 'Aucun serveur n’est disponible pour le profil actif';
	@override String get logSupportReference => 'Référence d\'assistance';
	@override String get copyFullLogId => 'Copier l\'ID complet du journal';
}

// Path: sourceLibraries
class _Translations$sourceLibraries$fr extends Translations$sourceLibraries$en {
	_Translations$sourceLibraries$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vos serveurs & bibliothèques';
	@override String get description => 'Choisissez les bibliothèques que Luroka utilise pour l\'accueil, la recherche, la découverte de la disponibilité et les studios. L’ordre des lignes d’accueil est personnalisé séparément.';
	@override String get partial => 'Certains serveurs n\'ont pas pu être vérifiés. Vos choix enregistrés pour ces bibliothèques sont conservés. Actualisez pour réessayer.';
	@override String get loadFailed => 'Impossible de charger vos bibliothèques. Vérifiez la connexion et réessayez.';
	@override String get notSelected => 'Non disponible dans les bibliothèques sélectionnées.';
	@override String get checkOthers => 'Vérifiez les autres sources connectées';
	@override String get otherSources => 'Disponible sur d\'autres sources connectées';
	@override String get playOnce => 'Jouer une fois';
	@override String get includeLibrary => 'Inclure cette bibliothèque';
	@override String get noOthers => 'Aucune copie trouvée sur d\'autres sources connectées.';
	@override String get chooseOne => 'Choisissez au moins une bibliothèque pour continuer.';
}

// Path: subtitlingStyling
class _Translations$subtitlingStyling$fr extends Translations$subtitlingStyling$en {
	_Translations$subtitlingStyling$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get text => 'Texte';
	@override String get border => 'Bordure';
	@override String get background => 'Arrière-plan';
	@override String get fontSize => 'Taille de la police';
	@override String get textColor => 'Couleur du texte';
	@override String get borderSize => 'Taille de la bordure';
	@override String get borderColor => 'Couleur de la bordure';
	@override String get backgroundOpacity => 'Opacité d\'arrière-plan';
	@override String get backgroundColor => 'Couleur d\'arrière-plan';
	@override String get position => 'Position';
	@override String get assOverride => 'Remplacement ASS';
	@override String get overrideScale => 'Mettre à l’échelle';
	@override String get overrideForce => 'Forcer';
	@override String get overrideStrip => 'Supprimer le style';
	@override String get positionTop => 'Haut';
	@override String get positionBottom => 'Bas';
	@override String get useMargins => 'Utiliser les marges';
	@override String get useMarginsDescription => 'Autoriser les sous-titres textuels dans l’espace en dehors de la vidéo. Les sous-titres stylés peuvent conserver leur position d’origine.';
	@override String get anchorToScreen => 'Ancrer à l’écran';
	@override String get anchorToScreenDescription => 'Afficher les sous-titres textuels dans les bandes noires sous les vidéos en écran large';
	@override String get bold => 'Gras';
	@override String get italic => 'Italique';
	@override String get renderResolution => 'Résolution de rendu';
	@override String get renderResolutionScreen => 'Résolution de l\'écran';
	@override String get renderResolutionVideo => 'Résolution de la vidéo';
}

// Path: mpvConfig
class _Translations$mpvConfig$fr extends Translations$mpvConfig$en {
	_Translations$mpvConfig$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Configuration mpv';
	@override String get description => 'Paramètres avancés du lecteur vidéo';
	@override String get presets => 'Préréglages';
	@override String get noPresets => 'Aucun préréglage enregistré';
	@override String get saveAsPreset => 'Enregistrer comme préréglage...';
	@override String get presetName => 'Nom du préréglage';
	@override String get presetNameHint => 'Entrez un nom pour ce préréglage';
	@override String get loadPreset => 'Charger';
	@override String get deletePreset => 'Supprimer';
	@override String get presetSaved => 'Préréglage enregistré';
	@override String get presetLoaded => 'Préréglage chargé';
	@override String get presetDeleted => 'Préréglage supprimé';
	@override String get confirmDeletePreset => 'Êtes-vous sûr de vouloir supprimer ce préréglage ?';
	@override String get configPlaceholder => 'gpu-api=vulkan\nhwdec=auto\n# comment';
	@override String get lineHint => 'option=value';
	@override String get addLine => 'Ajouter une ligne';
	@override String get removeLine => 'Supprimer la ligne';
	@override String get embeddedVoHint => 'vo, gpu-context et gpu-api sont ignorés sous Linux : la vidéo intégrée est toujours rendue via vo=libmpv sur le plan vidéo, et gpu-next (dont les shaders de calcul comme ArtCNN ont besoin) ne peut pas fonctionner en mode intégré.';
}

// Path: dialog
class _Translations$dialog$fr extends Translations$dialog$en {
	_Translations$dialog$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get confirmAction => 'Confirmer l\'action';
}

// Path: profiles
class _Translations$profiles$fr extends Translations$profiles$en {
	_Translations$profiles$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get manageProfiles => 'Gérer les profils';
	@override String get quickAccess => 'Accès rapide';
	@override String get signOutDevice => 'Se déconnecter de cet appareil';
	@override String get addLurokaProfile => 'Ajouter le profil Luroka';
	@override String get switchingProfile => 'Changement de profil…';
	@override String get deleteThisProfileTitle => 'Supprimer ce profil ?';
	@override String deleteThisProfileMessage({required Object displayName}) => 'Supprimer ${displayName}. Les connexions ne sont pas affectées.';
	@override String get active => 'Actif';
	@override String get manage => 'Gérer';
	@override String get delete => 'Supprimer';
	@override String get signOut => 'Se déconnecter';
	@override String get signOutPlexTitle => 'Se déconnecter de Plex ?';
	@override String signOutPlexMessage({required Object displayName}) => 'Supprimer ${displayName} et tous les utilisateurs Plex Home ? Reconnexion possible à tout moment.';
	@override String get signOutPlexDeleteDownloads => 'Supprimez également les téléchargements';
	@override String get signOutPlexDeleteDownloadsDescription => 'Sinon, ils restent sur cet appareil et reviennent lorsque vous vous reconnectez à ce compte.';
	@override String get signedOutPlex => 'Déconnecté de Plex.';
	@override String get signOutFailed => 'Échec de la déconnexion.';
	@override String get sectionTitle => 'Profils';
	@override String get summarySingle => 'Ajoutez des profils pour mélanger utilisateurs gérés et identités locales';
	@override String summaryMultipleWithActive({required Object count, required Object activeName}) => '${count} profils · actif : ${activeName}';
	@override String summaryMultiple({required Object count}) => '${count} profils';
	@override String get removeConnectionTitle => 'Retirer la connexion ?';
	@override String removeConnectionMessage({required Object displayName, required Object connectionLabel}) => 'Supprimer l\'accès de ${displayName} à ${connectionLabel}. Les autres profils le conservent.';
	@override String get deleteProfileTitle => 'Supprimer le profil ?';
	@override String deleteProfileMessage({required Object displayName}) => 'Supprimer ${displayName} et ses connexions. Les serveurs restent disponibles.';
	@override String get profileNameLabel => 'Nom du profil';
	@override String get pinProtectionLabel => 'Protection par code PIN';
	@override String get pinManagedByPlex => 'PIN géré par Plex. Modifier sur plex.tv.';
	@override String get noPinSetEditOnPlex => 'Aucun PIN défini. Pour en exiger un, modifiez l\'utilisateur Accueil sur plex.tv.';
	@override String get setPin => 'Définir un PIN';
	@override String get setPinTitle => 'Définir un PIN';
	@override String get confirmPinTitle => 'Confirmer le PIN';
	@override String get pinSet => 'PIN défini';
	@override String get changePin => 'Modifier';
	@override String get removePin => 'Retirer';
	@override String get connectionsLabel => 'Connexions';
	@override String get add => 'Ajouter';
	@override String get deleteProfileButton => 'Supprimer le profil';
	@override String get noConnectionsHint => 'Aucune connexion — ajoutez-en une pour utiliser ce profil.';
	@override String get noConnections => 'Aucune connexion';
	@override String get plexHomeAccount => 'Compte Plex Home';
	@override String plexAccountChip({required Object account}) => 'Compte Plex : ${account}';
	@override String plexAccountUserChip({required Object user, required Object account}) => '${user} via ${account}';
	@override String get connectionDefault => 'Par défaut';
	@override String connectionAs({required Object displayName}) => 'en tant que ${displayName}';
	@override String get makeDefault => 'Définir par défaut';
	@override String get removeConnection => 'Retirer';
	@override String get profileRenamed => 'Profil renommé.';
	@override String borrowAddTo({required Object displayName}) => 'Ajouter à ${displayName}';
	@override String get borrowExplain => 'Emprunter la connexion d\'un autre profil. Les profils protégés par PIN exigent un PIN.';
	@override String get borrowEmpty => 'Rien à emprunter pour le moment.';
	@override String get borrowEmptySubtitle => 'Connectez d\'abord Plex, Jellyfin ou Emby à un autre profil.';
	@override String get borrowLoadFailed => 'Impossible de charger les connexions disponibles. Réessayez.';
	@override String borrowFromProfile({required Object displayName}) => 'De ${displayName}';
	@override String get borrowConnectionBorrowed => 'Connexion empruntée.';
	@override String get borrowFailed => 'Impossible d\'emprunter la connexion.';
	@override String get incorrectPin => 'PIN incorrect.';
	@override String get incorrectPinTryAgain => 'PIN incorrect. Veuillez réessayer.';
	@override String get sourceProfileMissingParentAccount => 'Le profil source ne possède pas de compte parent.';
	@override String get failedToLoadHomeUsers => 'Impossible de charger vos utilisateurs Plex Home. Vérifiez votre connexion et réessayez.';
	@override String get failedToVerifyPin => 'Impossible de vérifier le PIN.';
	@override String get newProfile => 'Nouveau profil';
	@override String get profileNameHint => 'ex. Invités, Enfants, Salon familial';
	@override String get pinProtectionOptional => 'Protection par PIN (optionnelle)';
	@override String get pinExplain => 'PIN à 4 chiffres requis pour changer de profil.';
	@override String get continueButton => 'Continuer';
	@override String get pinsDontMatch => 'Les PIN ne correspondent pas';
	@override String get tokenIdentityMismatch => 'Le jeton du profil Plex correspond à un serveur inattendu';
}

// Path: connections
class _Translations$connections$fr extends Translations$connections$en {
	_Translations$connections$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get sectionTitle => 'Connexions';
	@override String get addConnection => 'Ajouter une connexion';
	@override String get addConnectionSubtitleNoProfile => 'Connectez-vous avec Plex ou connectez un serveur Jellyfin ou Emby';
	@override String addConnectionSubtitleScoped({required Object displayName}) => 'Ajouter à ${displayName} : Plex, Jellyfin, Emby ou une autre connexion de profil';
	@override String sessionExpiredOne({required Object name}) => 'Session expirée pour ${name}';
	@override String sessionExpiredMany({required Object count}) => 'Session expirée pour ${count} serveurs';
	@override String accessDeniedOne({required Object name}) => '${name} a refusé l\'accès à ce compte';
	@override String accessDeniedMany({required Object count}) => '${count} serveurs ont refusé l\'accès à ce compte';
	@override String get signInAgain => 'Se reconnecter';
	@override String editMediaBrowserTitle({required Object product}) => 'Modifier la connexion ${product}';
	@override String editMediaBrowserIntro({required Object serverName}) => 'Ajoutez ou retirez des URL pour ${serverName}. Luroka utilisera l\'URL joignable avec la latence la plus faible.';
}

// Path: serversAccounts
class _Translations$serversAccounts$fr extends Translations$serversAccounts$en {
	_Translations$serversAccounts$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Serveurs et comptes';
	@override String get subtitle => 'Statut de connexion pour vos serveurs Plex, Jellyfin et Emby';
	@override String get online => 'En ligne';
	@override String get offline => 'Hors ligne';
	@override String get unknown => 'Pas connecté ici';
	@override String get usedByNone => 'Non utilisé par aucun profil';
	@override String usedByOne({required Object name}) => 'Utilisé par ${name}';
	@override String usedByMany({required Object name, required Object count}) => 'Utilisé par ${name} et ${count} plus';
	@override String serversOnline({required Object online, required Object total}) => '${online} des serveurs ${total} en ligne';
	@override String get noServers => 'Rien de connecté pour l\'instant. Ajoutez votre compte Plex ou un serveur Jellyfin ou Emby.';
	@override String get editUrls => 'Modifier les URL du serveur';
}

// Path: accountPreferences
class _Translations$accountPreferences$fr extends Translations$accountPreferences$en {
	_Translations$accountPreferences$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get sectionTitle => 'Préférences du compte';
	@override String hubSubtitleSingle({required Object account}) => 'Options audio, sous-titres et bibliothèque enregistrées sur ${account}';
	@override String hubSubtitleMultiple({required Object count}) => 'Options audio, sous-titres et bibliothèque enregistrées sur ${count} comptes';
	@override String get pickAccount => 'Chaque compte enregistre ses propres préférences. Choisissez celui à modifier.';
	@override String get storedOnAccount => 'Ces options sont enregistrées sur le compte du serveur et partagées par chaque profil et application Luroka utilisant ce compte, y compris sur d\'autres appareils.';
	@override String get noAccounts => 'Aucun compte à configurer';
	@override String get noAccountsHint => 'Connectez-vous à Plex, ou connectez un serveur Jellyfin ou Emby : les préférences enregistrées sur ce compte apparaîtront ici.';
	@override String get unavailable => 'Impossible de joindre ce compte';
	@override String get loadFailed => 'Impossible de charger ces préférences';
	@override String get noPreference => 'Aucune préférence';
	@override String get notSet => 'Non défini';
	@override late final _Translations$accountPreferences$groups$fr groups = _Translations$accountPreferences$groups$fr._(_root);
	@override String get preferredAudioLanguage => 'Langue audio préférée';
	@override String get autoSelectAudio => 'Choisir l\'audio par langue';
	@override String get autoSelectAudioDescription => 'Désactivé : la piste audio marquée par défaut dans le fichier est conservée.';
	@override String get preferredSubtitleLanguage => 'Langue de sous-titres préférée';
	@override String get subtitleMode => 'Activer les sous-titres';
	@override late final _Translations$accountPreferences$subtitleModes$fr subtitleModes = _Translations$accountPreferences$subtitleModes$fr._(_root);
	@override String get subtitleAccessibility => 'Sous-titres SDH';
	@override late final _Translations$accountPreferences$subtitleAccessibilityOptions$fr subtitleAccessibilityOptions = _Translations$accountPreferences$subtitleAccessibilityOptions$fr._(_root);
	@override String get forcedSubtitles => 'Sous-titres forcés';
	@override late final _Translations$accountPreferences$forcedSubtitleOptions$fr forcedSubtitleOptions = _Translations$accountPreferences$forcedSubtitleOptions$fr._(_root);
	@override String get displayMissingEpisodes => 'Afficher les épisodes manquants';
	@override String get displayMissingEpisodesDescription => 'Répertorier les épisodes connus du serveur mais sans fichier.';
	@override String get hidePlayedInLatest => 'Masquer les éléments vus dans « Récemment ajouté »';
	@override String get hidePlayedInLatestDescription => 'Exclure les éléments déjà vus des lignes « Récemment ajouté » du serveur.';
	@override String get displayCollectionsView => 'Afficher la vue Collections';
	@override String get displayCollectionsViewDescription => 'Proposer la vue Collections du serveur en plus de vos bibliothèques.';
	@override String get rewatchingInNextUp => 'Conserver les séries revues dans « À suivre »';
	@override String get rewatchingInNextUpDescription => 'Une fois une série terminée, si vous la recommencez, « À suivre » suit le revisionnage au lieu de la retirer.';
	@override String get watchedIndicator => 'Indicateurs de visionnage';
	@override late final _Translations$accountPreferences$watchedIndicatorOptions$fr watchedIndicatorOptions = _Translations$accountPreferences$watchedIndicatorOptions$fr._(_root);
	@override String get mediaReviewsVisibility => 'Notes et critiques';
	@override late final _Translations$accountPreferences$mediaReviewsOptions$fr mediaReviewsOptions = _Translations$accountPreferences$mediaReviewsOptions$fr._(_root);
}

// Path: discover
class _Translations$discover$fr extends Translations$discover$en {
	_Translations$discover$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Découvrir';
	@override String get noContentAvailable => 'Aucun contenu disponible';
	@override String get addMediaToLibraries => 'Ajoutez des médias à vos bibliothèques';
	@override String get continueWatching => 'Continuer à regarder';
	@override String continueWatchingIn({required Object library}) => 'Continuer à regarder dans ${library}';
	@override String get nextUp => 'À suivre';
	@override String nextUpIn({required Object library}) => 'À suivre dans ${library}';
	@override String get recentlyAdded => 'Récemment ajouté';
	@override String recentlyAddedIn({required Object library}) => 'Récemment ajouté dans ${library}';
	@override String latestAlbumsIn({required Object library}) => 'Derniers albums dans ${library}';
	@override String recentlyPlayedIn({required Object library}) => 'Récemment lus dans ${library}';
	@override String mostPlayedIn({required Object library}) => 'Les plus lus dans ${library}';
	@override String playEpisode({required Object season, required Object episode}) => 'S${season}E${episode}';
	@override String get overview => 'Aperçu';
	@override String get cast => 'Distribution';
	@override String get extras => 'Bandes-annonces et bonus';
	@override String get studio => 'Studio';
	@override String get rating => 'Évaluation';
	@override String get director => 'Réalisateur';
	@override String get directors => 'Réalisateurs';
	@override String get movie => 'Film';
	@override String get tvShow => 'Série TV';
	@override String minutesLeft({required Object minutes}) => '${minutes} min restantes';
	@override String get moreLikeThis => 'Plus de contenus similaires';
	@override String titleCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: '${n} titre',
		other: '${n} titres',
	);
	@override late final _Translations$discover$person$fr person = _Translations$discover$person$fr._(_root);
}

// Path: errors
class _Translations$errors$fr extends Translations$errors$en {
	_Translations$errors$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String searchFailed({required Object error}) => 'Échec de la recherche : ${error}';
	@override String get searchUnavailable => 'La recherche n\'a pu atteindre aucun serveur multimédia.';
	@override String connectionTimeout({required Object context}) => 'Délai d\'attente de connexion dépassé pendant le chargement ${context}';
	@override String get connectionFailed => 'Impossible de se connecter au serveur multimédia';
	@override String unableToLoad({required Object context}) => 'Impossible de charger ${context}. Réessayez.';
	@override String get noClientAvailable => 'Aucun client disponible';
	@override String get pleaseEnterToken => 'Veuillez saisir un jeton';
	@override String get invalidToken => 'Jeton non valide';
	@override String failedToVerifyToken({required Object error}) => 'Échec de la vérification du jeton : ${error}';
	@override String failedToSwitchProfile({required Object displayName}) => 'Impossible de changer de profil vers ${displayName}';
	@override String failedToDeleteProfile({required Object displayName}) => 'Impossible de supprimer ${displayName}';
	@override String get failedToRate => 'Impossible de mettre à jour la note';
	@override String get reasonTimedOut => 'le délai d\'attente de la connexion a été dépassé';
	@override String get reasonUnreachable => 'le serveur n\'a pas pu être atteint';
	@override String get reasonRefused => 'le serveur a refusé la requête';
	@override String get reasonNotFound => 'l\'élément ne se trouve plus sur le serveur';
	@override String get reasonServerError => 'le serveur a signalé une erreur';
	@override String get reasonCancelled => 'la requête a été annulée';
	@override String get reasonUnexpected => 'une erreur inattendue s\'est produite';
}

// Path: libraries
class _Translations$libraries$fr extends Translations$libraries$en {
	_Translations$libraries$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get tvLayoutTitle => 'Sélecteur de bibliothèques sur TV';
	@override String get tvQuickMenu => 'Menu rapide';
	@override String get tvCinemaShelf => 'Rangée cinéma';
	@override String get tvPosterGallery => 'Galerie d’affiches';
	@override String get tvOpenLibrary => 'Ouvrir la bibliothèque';
	@override String tvLibraryPosition({required Object index, required Object total}) => '${index} sur ${total}';
	@override String get title => 'Bibliothèques';
	@override String get fallbackTitle => 'Bibliothèque';
	@override String get scanLibraryFiles => 'Scanner les fichiers de la bibliothèque';
	@override String get scanLibrary => 'Scanner la bibliothèque';
	@override String get analyze => 'Analyser';
	@override String get analyzeLibrary => 'Analyser la bibliothèque';
	@override String get refreshMetadata => 'Actualiser les métadonnées';
	@override String get emptyTrash => 'Vider la corbeille';
	@override String emptyingTrash({required Object title}) => 'Vidage de la corbeille de « ${title} »…';
	@override String trashEmptied({required Object title}) => 'Corbeille vidée pour « ${title} »';
	@override String failedToEmptyTrash({required Object error}) => 'Échec du vidage de la corbeille : ${error}';
	@override String analyzing({required Object title}) => 'Analyse de « ${title} »…';
	@override String analysisStarted({required Object title}) => 'Analyse lancée pour « ${title} »';
	@override String failedToAnalyze({required Object error}) => 'Échec de l’analyse de la bibliothèque : ${error}';
	@override String get noLibrariesFound => 'Aucune bibliothèque trouvée';
	@override String get allLibrariesHidden => 'Toutes les bibliothèques sont masquées';
	@override String hiddenLibrariesCount({required Object count}) => 'Bibliothèques masquées (${count})';
	@override String get thisLibraryIsEmpty => 'Cette bibliothèque est vide';
	@override String get noItemsMatchFilters => 'Aucun élément ne correspond aux filtres actifs';
	@override String get resetFilters => 'Réinitialiser les filtres';
	@override String get all => 'Tout';
	@override String get clearAll => 'Tout effacer';
	@override String scanLibraryConfirm({required Object title}) => 'Voulez-vous vraiment scanner « ${title} » ?';
	@override String analyzeLibraryConfirm({required Object title}) => 'Voulez-vous vraiment analyser « ${title} » ?';
	@override String refreshMetadataConfirm({required Object title}) => 'Voulez-vous vraiment actualiser les métadonnées de « ${title} » ?';
	@override String emptyTrashConfirm({required Object title}) => 'Voulez-vous vraiment vider la corbeille de « ${title} » ?';
	@override String get manageLibraries => 'Gérer les bibliothèques';
	@override String get sort => 'Trier';
	@override String get sortBy => 'Trier par';
	@override String get filters => 'Filtres';
	@override String get confirmActionMessage => 'Êtes-vous sûr de vouloir effectuer cette action ?';
	@override String get showLibrary => 'Afficher la bibliothèque';
	@override String get hideLibrary => 'Masquer la bibliothèque';
	@override String get libraryOptions => 'Options de bibliothèque';
	@override String get content => 'contenu de la bibliothèque';
	@override String get selectLibrary => 'Sélectionner la bibliothèque';
	@override String filtersWithCount({required Object count}) => 'Filtres (${count})';
	@override String get noRecommendations => 'Aucune recommandation disponible';
	@override String get noCollections => 'Aucune collection dans cette bibliothèque';
	@override String get noFoldersFound => 'Aucun dossier trouvé';
	@override String get folders => 'dossiers';
	@override late final _Translations$libraries$tabs$fr tabs = _Translations$libraries$tabs$fr._(_root);
	@override late final _Translations$libraries$groupings$fr groupings = _Translations$libraries$groupings$fr._(_root);
	@override late final _Translations$libraries$filterCategories$fr filterCategories = _Translations$libraries$filterCategories$fr._(_root);
	@override late final _Translations$libraries$sortLabels$fr sortLabels = _Translations$libraries$sortLabels$fr._(_root);
	@override late final _Translations$libraries$advancedFilters$fr advancedFilters = _Translations$libraries$advancedFilters$fr._(_root);
}

// Path: about
class _Translations$about$fr extends Translations$about$en {
	_Translations$about$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'À propos';
	@override String get openSourceLicenses => 'Licences libres';
	@override String versionLabel({required Object version}) => 'Version ${version}';
	@override String get appDescription => 'Un magnifique client Plex, Jellyfin et Emby pour Flutter';
	@override String get customSource => 'Code source';
	@override String get basedOnLuroka => 'Construit sur la base de code Plezy';
	@override String get viewLicensesDescription => 'Afficher les licences des bibliothèques tierces';
	@override String get appSection => 'Application';
	@override String get communitySection => 'Communauté';
	@override String get creditsSection => 'Crédits';
	@override String get legalSection => 'Juridique';
	@override String versionMeta({required Object version, required Object build, required Object platform}) => 'v${version} (${build}) · ${platform}';
	@override String versionMetaNoBuild({required Object version, required Object platform}) => 'v${version} · ${platform}';
	@override String get versionUnavailable => 'Version indisponible';
	@override String get versionDetails => 'Détails des versions';
	@override String versionDetailsTitle({required Object version, required Object build}) => 'Luroka ${version} (${build})';
	@override String platformLine({required Object platform}) => 'Plateforme : ${platform}';
	@override String deviceLine({required Object model}) => 'Appareil : ${model}';
	@override String packageLine({required Object package}) => 'Colis : ${package}';
	@override String localeLine({required Object locale}) => 'Langue : ${locale}';
	@override String get copyDetails => 'Copier les détails';
	@override String get detailsCopied => 'Détails de l\'application copiés';
	@override String get detailsCopyFailed => 'Impossible de copier les détails de l\'application';
	@override String get checkForUpdatesDescription => 'Vérifiez GitHub pour une version plus récente';
	@override String get checkingForUpdates => 'Vérification des mises à jour…';
	@override String get whatsNew => 'Quoi de neuf';
	@override String get releaseNotesUnavailable => 'Aucune note de version n\'est disponible.';
	@override String get sourceCodeDescription => 'Luroka sur GitHub';
	@override String get reportIssue => 'Signaler un problème';
	@override String get reportIssueDescription => 'Dites-nous ce qui n\'a pas fonctionné';
	@override String get documentation => 'Documentation';
	@override String get documentationDescription => 'Configuration, fonctionnalités et notes de construction';
	@override String get upstreamProjectDescription => 'Projet open source par edde746 et contributeurs';
	@override String get upstreamWebsite => 'Site Web en amont';
	@override String get attribution => 'Données et attributions';
	@override String get attributionDescription => 'Métadonnées, notes et marques déposées';
	@override String get attributionBody => 'Ce produit utilise le TMDB API mais n\'est ni approuvé ni certifié par TMDB. Les listes de popularité, les métadonnées et les notes IMDb sont fournies par Cinemeta. Les partitions conservent leurs étiquettes de source.';
	@override String get trademarkNotices => 'Plex, Jellyfin, Emby, Trakt, Simkl, MyAnimeList, AniList, TMDB et les marques associées sont des marques commerciales de leurs propriétaires respectifs. Luroka n’est ni affilié ni approuvé par eux.';
	@override String get privacyPolicy => 'Politique de confidentialité';
	@override String get privacyPolicyDescription => 'Comment vos données sont traitées';
	@override String get gplLicense => 'Licence GNU GPL-3.0';
	@override String get gplLicenseDescription => 'Luroka est un logiciel gratuit';
	@override String get linkOpenFailed => 'Impossible d\'ouvrir ce lien';
	@override String get opensInBrowser => 'S\'ouvre dans votre navigateur';
	@override String get footer => 'Luroka est un logiciel libre sous GPL-3.0.';
	@override String copyright({required Object year}) => '© Contributeurs ${year} Luroka';
}

// Path: serverSelection
class _Translations$serverSelection$fr extends Translations$serverSelection$en {
	_Translations$serverSelection$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String noServersFoundForAccount({required Object username, required Object email}) => 'Aucun serveur trouvé pour ${username} (${email})';
	@override String failedToLoadServers({required Object error}) => 'Échec du chargement des serveurs : ${error}';
	@override String get noValidServers => 'Aucun serveur utilisable n’a été trouvé sur ce compte';
}

// Path: hubDetail
class _Translations$hubDetail$fr extends Translations$hubDetail$en {
	_Translations$hubDetail$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Titre';
	@override String get releaseYear => 'Année de sortie';
	@override String get dateAdded => 'Date d\'ajout';
	@override String get rating => 'Évaluation';
	@override String get noItemsFound => 'Aucun élément trouvé';
}

// Path: logs
class _Translations$logs$fr extends Translations$logs$en {
	_Translations$logs$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get previousSession => 'Session précédente';
	@override String get currentSession => 'Session actuelle';
	@override String get clearLogs => 'Effacer les journaux';
	@override String get copyLogs => 'Copier les journaux';
	@override String get uploadLogs => 'Envoyer les journaux';
}

// Path: startup
class _Translations$startup$fr extends Translations$startup$en {
	_Translations$startup$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get failedTitle => 'Luroka n\'a pas pu démarrer';
	@override String get failedBody => 'Une erreur s\'est produite au démarrage. Les détails ci-dessous identifient la cause.';
	@override String get failedBodyRepairable => 'Le fichier de paramètres enregistré de Luroka est endommagé et doit être reconstruit avant que Luroka ne puisse démarrer. Réessayer ne servira à rien — choisissez Réparer le stockage.';
	@override String get phaseLabel => 'Étape';
	@override String get showDetails => 'Afficher les détails';
	@override String get hideDetails => 'Masquer les détails';
	@override String get copyDetails => 'Copier les détails';
	@override String get detailsCopied => 'Détails copiés dans le presse-papiers';
	@override String get uploadDetails => 'Téléverser les détails';
	@override String get repairStorage => 'Réparer le stockage';
	@override String get repairTitle => 'Réparer les données stockées ?';
	@override String get repairBodyCommon => 'Le fichier de paramètres de Luroka est endommagé et illisible. La réparation rétablit tous les paramètres par défaut.';
	@override String get repairBodyOneCredential => 'Une connexion enregistrée est endommagée et illisible. La réparation ne supprime que celle-ci ; vos autres paramètres sont laissés intacts.';
	@override String get repairBodySignInsKept => 'Vos serveurs et profils devraient rester connectés.';
	@override String get repairBodySignInsLost => 'La clé qui protège vos connexions enregistrées ne peut pas être récupérée à partir de ce fichier ; vous devrez donc vous reconnecter à chaque serveur et profil. Rien sur votre serveur multimédia n\'est affecté.';
	@override String get repairBodySessionsUncertain => 'Les trackers (MAL, AniList, Simkl, Trakt) et Seerr sont stockés séparément et peuvent ou non être conservés. Luroka vous indiquera exactement ce qu\'il a gardé.';
	@override String get repairConfirm => 'Réparer';
	@override String get repairSucceeded => 'Stockage réparé';
	@override String get repairNeedsRestart => 'Stockage réparé — redémarrage requis';
	@override String get restartRequiredBody => 'Vos données ont été réparées, mais Luroka doit redémarrer pour pouvoir les utiliser. Fermez Luroka puis rouvrez-le.';
	@override String get quitLuroka => 'Quitter Luroka';
	@override String get repairFailed => 'Échec de la réparation';
	@override String get repairKeptSignIns => 'Vos serveurs et profils sont toujours connectés.';
	@override String get repairLostSignIns => 'La clé qui protégeait vos connexions enregistrées n\'a pas pu être récupérée. Vous devrez vous reconnecter à chaque serveur et profil.';
	@override String get repairLostSessions => 'Au moins une connexion à un tracker ou à Seerr a été perdue et devra être rétablie.';
	@override String get backupTitle => 'Une copie du fichier endommagé a été conservée';
	@override String get backupWarning => 'Elle contient vos identifiants de connexion. Ne la téléversez pas et ne la partagez pas.';
	@override String get deleteBackup => 'Supprimer la copie';
	@override String get backupDeleted => 'Copie supprimée.';
	@override String get previousFailureTitle => 'Luroka n\'a pas réussi à démarrer la dernière fois';
}

// Path: licenses
class _Translations$licenses$fr extends Translations$licenses$en {
	_Translations$licenses$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get relatedPackages => 'Paquets associés';
	@override String get license => 'Licence';
	@override String licenseNumber({required Object number}) => 'Licence ${number}';
	@override String licensesCount({required Object count}) => '${count} licences';
	@override String get searchHint => 'Rechercher des forfaits';
	@override String noResults({required Object query}) => 'Aucun package ne correspond à "${query}"';
	@override String get clearSearch => 'Effacer la recherche';
}

// Path: navigation
class _Translations$navigation$fr extends Translations$navigation$en {
	_Translations$navigation$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get libraries => 'Bibliothèques';
	@override String get downloads => 'Téléchargements';
	@override String get liveTv => 'TV en direct';
	@override String get explore => 'Explorer';
}

// Path: explore
class _Translations$explore$fr extends Translations$explore$en {
	_Translations$explore$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Explorer';
	@override String get selectSource => 'Sélectionner la source';
	@override late final _Translations$explore$rows$fr rows = _Translations$explore$rows$fr._(_root);
	@override late final _Translations$explore$status$fr status = _Translations$explore$status$fr._(_root);
	@override String episodeCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: '${n} épisode',
		other: '${n} épisodes',
	);
	@override String get cast => 'Distribution';
	@override String get characters => 'Personnages';
	@override String get addToWatchlist => 'Ajouter à la liste de suivi';
	@override String get removeFromWatchlist => 'Retirer de la liste de suivi';
	@override String get addedToWatchlist => 'Ajouté à la liste de suivi';
	@override String get removedFromWatchlist => 'Retiré de la liste de suivi';
	@override String get watchlistUpdateFailed => 'Impossible de mettre à jour la liste de suivi';
	@override String get watchlistNoMatch => 'Impossible d’associer cet élément à une liste de suivi';
	@override String get notInLibrary => 'Absent de votre bibliothèque';
	@override String get inTheseLibraries => 'Dans ces bibliothèques';
	@override String get checkingLibrary => 'Vérification de votre bibliothèque...';
	@override String libraryCheckFailed({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: 'Impossible de vérifier ${n} serveur',
		other: 'Impossible de vérifier ${n} serveurs',
	);
	@override String get emptyTitle => 'Rien ici pour l\'instant';
	@override String emptyMessage({required Object source}) => 'Les lignes de ${source} apparaîtront ici dès qu’elles contiendront des éléments.';
	@override String searchHint({required Object source}) => 'Rechercher dans ${source}';
	@override String searchEmpty({required Object query}) => 'Aucun résultat pour "${query}"';
	@override String searchPrompt({required Object source}) => 'Recherchez des films et des séries sur ${source}.';
	@override String get searchFailed => 'Échec de la recherche. Vérifiez votre connexion et réessayez.';
	@override late final _Translations$explore$badge$fr badge = _Translations$explore$badge$fr._(_root);
	@override late final _Translations$explore$stats$fr stats = _Translations$explore$stats$fr._(_root);
	@override late final _Translations$explore$season$fr season = _Translations$explore$season$fr._(_root);
	@override late final _Translations$explore$format$fr format = _Translations$explore$format$fr._(_root);
	@override late final _Translations$explore$sourceMaterial$fr sourceMaterial = _Translations$explore$sourceMaterial$fr._(_root);
	@override late final _Translations$explore$creditRole$fr creditRole = _Translations$explore$creditRole$fr._(_root);
	@override late final _Translations$explore$relation$fr relation = _Translations$explore$relation$fr._(_root);
	@override String broadcast({required Object day, required Object time}) => 'Diffusé le ${day} à ${time}';
	@override String broadcastWithZone({required Object day, required Object time, required Object timezone}) => 'Diffusé le ${day} à ${time} ${timezone}';
	@override late final _Translations$explore$detail$fr detail = _Translations$explore$detail$fr._(_root);
	@override String totalResults({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: '${n} résultat',
		other: '${n} résultats',
	);
}

// Path: liveTv
class _Translations$liveTv$fr extends Translations$liveTv$en {
	_Translations$liveTv$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'TV en direct';
	@override String get guide => 'Guide';
	@override String get noChannels => 'Aucune chaîne disponible';
	@override String get noDvr => 'Aucun DVR configuré sur les serveurs';
	@override String get serverUnavailable => 'Le serveur de TV en direct n’est pas disponible.';
	@override String get serverNotConnected => 'Le serveur de TV en direct n’est pas connecté.';
	@override String get noPrograms => 'Aucune donnée de programme disponible';
	@override String get liveStreamFailed => 'Échec du direct';
	@override String get unknownProgram => 'Programme inconnu';
	@override String get unknownHub => 'Inconnu';
	@override String get unknownError => 'Erreur inconnue';
	@override String channelNumber({required Object number}) => 'Chaîne ${number}';
	@override String get unknownChannel => 'Chaîne inconnue';
	@override String get live => 'EN DIRECT';
	@override String get reloadGuide => 'Recharger le guide';
	@override String get searchGuide => 'Rechercher dans le guide';
	@override String get searchHint => 'Rechercher des chaînes et des programmes';
	@override String searchNoResults({required Object query}) => 'Aucune correspondance pour "${query}"';
	@override String get channelsSection => 'Chaînes';
	@override String get programsSection => 'Programmes';
	@override String get now => 'Maintenant';
	@override String get today => 'Aujourd\'hui';
	@override String get tomorrow => 'Demain';
	@override String get midnight => 'Minuit';
	@override String get overnight => 'Nuit';
	@override String get morning => 'Matin';
	@override String get daytime => 'Journée';
	@override String get evening => 'Soirée';
	@override String get lateNight => 'Fin de soirée';
	@override String get whatsOn => 'En ce moment';
	@override String get watchChannel => 'Regarder la chaîne';
	@override String get favorites => 'Favoris';
	@override String get reorderFavorites => 'Réorganiser les favoris';
	@override String get noFavoriteChannels => 'Aucune chaîne favorite';
	@override String get noFavoriteChannelsHint => 'Affichez toutes les chaînes, puis appuyez longuement sur une chaîne pour l’ajouter à vos favoris.';
	@override String get showAllChannels => 'Afficher toutes les chaînes';
	@override String get favoritesLoadFailed => 'Impossible de charger les favoris. Vérifiez votre connexion et réessayez.';
	@override String get favoritesUpdateFailed => 'Impossible de mettre à jour les favoris. Vérifiez votre connexion et réessayez.';
	@override String get joinSession => 'Rejoindre la session en cours';
	@override String watchFromStart({required Object minutes}) => 'Regarder depuis le début (il y a ${minutes} min)';
	@override String get watchLive => 'Regarder en direct';
	@override String get goToLive => 'Aller au direct';
	@override String get record => 'Enregistrer';
	@override String get recordEpisode => 'Enregistrer l\'épisode';
	@override String get recordSeries => 'Enregistrer la série';
	@override String get recordOptions => 'Options d\'enregistrement';
	@override String get saveTo => 'Enregistrer dans';
	@override String get recordings => 'Enregistrements';
	@override String get scheduledRecordings => 'Programmés';
	@override String get recordingRules => 'Règles d\'enregistrement';
	@override String get noScheduledRecordings => 'Aucun enregistrement programmé';
	@override String get manageRecording => 'Gérer l\'enregistrement';
	@override String get cancelRecording => 'Annuler l\'enregistrement';
	@override String get cancelRecordingTitle => 'Annuler cet enregistrement ?';
	@override String cancelRecordingMessage({required Object title}) => '${title} ne sera plus enregistré.';
	@override String get deleteRule => 'Supprimer la règle';
	@override String get deleteRuleTitle => 'Supprimer la règle d\'enregistrement ?';
	@override String deleteRuleMessage({required Object title}) => 'Les prochains épisodes de ${title} ne seront pas enregistrés.';
	@override String get recordingScheduled => 'Enregistrement programmé';
	@override String get alreadyScheduled => 'Ce programme est déjà programmé';
	@override String get dvrAdminRequired => 'Les paramètres DVR nécessitent un compte administrateur';
	@override String get recordingFailed => 'Impossible de programmer l\'enregistrement';
	@override String get recordingTargetMissing => 'Impossible de déterminer la bibliothèque d\'enregistrement';
	@override String get recordNotAvailable => 'Enregistrement non disponible pour ce programme';
	@override String get recordingCancelled => 'Enregistrement annulé';
	@override String get recordingRuleDeleted => 'Règle d\'enregistrement supprimée';
	@override String get processRecordingRules => 'Réévaluer les règles';
	@override String get recordingInProgress => 'Enregistrement en cours';
	@override String recordingsCount({required Object count}) => '${count} programmés';
	@override String get editRule => 'Modifier la règle';
	@override String get editRuleAction => 'Modifier';
	@override String get recordingRuleUpdated => 'Règle d\'enregistrement mise à jour';
	@override String get guideReloadRequested => 'Mise à jour du guide demandée';
	@override String get guideReloadFailed => 'Impossible d’actualiser le guide';
	@override String get rulesProcessRequested => 'Réévaluation des règles demandée';
	@override String get rulesProcessFailed => 'Impossible de réévaluer les règles d’enregistrement';
	@override String get recordShow => 'Enregistrer l\'émission';
	@override late final _Translations$liveTv$recordSettings$fr recordSettings = _Translations$liveTv$recordSettings$fr._(_root);
	@override String startingInMinutes({required Object minutes}) => 'Commence dans ${minutes} min';
	@override String dayAtTime({required Object day, required Object time}) => '${day} à ${time}';
	@override String invalidPlaybackData({required Object product}) => '${product} a renvoyé des données de lecture de TV en direct non valides';
	@override String get failedToStartChannel => 'Impossible de lancer la chaîne en direct';
	@override String get failedToBuildStreamUrl => 'Impossible de générer l’URL du flux';
	@override String playbackStartFailed({required Object reason}) => 'Impossible de démarrer la chaîne : ${reason}';
	@override String channelSwitchFailed({required Object reason}) => 'Impossible de changer de chaîne : ${reason}';
}

// Path: collections
class _Translations$collections$fr extends Translations$collections$en {
	_Translations$collections$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Collections';
	@override String get collection => 'Collection';
	@override String get empty => 'La collection est vide';
	@override String get deleteCollection => 'Supprimer la collection';
	@override String deleteConfirm({required Object title}) => 'Supprimer "${title}" ? Action irréversible.';
	@override String get deleted => 'Collection supprimée';
	@override String get deleteFailed => 'Échec de la suppression de la collection';
	@override String deleteFailedWithError({required Object error}) => 'Échec de la suppression de la collection : ${error}';
	@override String get selectCollection => 'Sélectionner une collection';
	@override String get collectionName => 'Nom de la collection';
	@override String get enterCollectionName => 'Entrez le nom de la collection';
	@override String get addedToCollection => 'Ajouté à la collection';
	@override String get errorAddingToCollection => 'Échec de l\'ajout à la collection';
	@override String get created => 'Collection créée';
	@override String get removeFromCollection => 'Supprimer de la collection';
	@override String removeFromCollectionConfirm({required Object title}) => 'Retirer "${title}" de cette collection ?';
	@override String get removedFromCollection => 'Retiré de la collection';
	@override String get removeFromCollectionFailed => 'Impossible de supprimer de la collection';
	@override String removeFromCollectionError({required Object error}) => 'Erreur lors du retrait de la collection : ${error}';
	@override String get searchCollections => 'Rechercher des collections...';
}

// Path: playlists
class _Translations$playlists$fr extends Translations$playlists$en {
	_Translations$playlists$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Playlists';
	@override String get playlist => 'Playlist';
	@override String get noPlaylists => 'Aucune playlist trouvée';
	@override String get create => 'Créer une playlist';
	@override String get playlistName => 'Nom de playlist';
	@override String get enterPlaylistName => 'Saisissez le nom de la playlist';
	@override String get delete => 'Supprimer la playlist';
	@override String get removeItem => 'Retirer de la playlist';
	@override String get smartPlaylist => 'Playlist intelligente';
	@override String itemCount({required Object count}) => '${count} éléments';
	@override String get oneItem => '1 élément';
	@override String get emptyPlaylist => 'Cette playlist est vide';
	@override String get deleteConfirm => 'Supprimer la playlist ?';
	@override String deleteMessage({required Object name}) => 'Voulez-vous vraiment supprimer « ${name} » ?';
	@override String get created => 'Playlist créée';
	@override String get deleted => 'Playlist supprimée';
	@override String get itemAdded => 'Ajouté à la playlist';
	@override String get itemRemoved => 'Retiré de la playlist';
	@override String get selectPlaylist => 'Sélectionner une playlist';
	@override String get searchPlaylists => 'Rechercher des playlists...';
	@override String get errorCreating => 'Échec de la création de la playlist';
	@override String get errorDeleting => 'Échec de la suppression de la playlist';
	@override String get errorLoading => 'Échec du chargement des playlists';
	@override String get errorAdding => 'Échec de l’ajout à la playlist';
	@override String get errorReordering => 'Échec de la réorganisation de l’élément de la playlist';
	@override String get errorRemoving => 'Échec du retrait de l’élément de la playlist';
}

// Path: music
class _Translations$music$fr extends Translations$music$en {
	_Translations$music$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get classicView => 'Classique';
	@override String get vinylView => 'Vinyle';
	@override String get goToAlbum => 'Aller à l\'album';
	@override String get goToArtist => 'Aller à l\'artiste';
	@override String get instantMix => 'Mix instantané';
	@override String get playNext => 'Lire ensuite';
	@override String get addToQueue => 'Ajouter à la file d\'attente';
	@override String discNumber({required Object n}) => 'Disque ${n}';
	@override String trackCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: '${n} titre',
		other: '${n} titres',
	);
	@override String get nowPlaying => 'Lecture en cours';
	@override String playingFrom({required Object title}) => 'Lecture depuis ${title}';
	@override String get queue => 'File d\'attente';
	@override String get clearQueue => 'Vider la file d\'attente';
	@override String get lyrics => 'Paroles';
	@override String get noLyrics => 'Aucune parole disponible';
	@override String get sleepTimer => 'Minuterie de veille';
	@override String get sleepTimerEndOfTrack => 'Fin du titre';
	@override String sleepTimerMinutes({required Object n}) => '${n} minutes';
	@override String get stopPlayback => 'Arrêter la lecture';
	@override String get previousTrack => 'Titre précédent';
	@override String get nextTrack => 'Titre suivant';
	@override String get repeat => 'Répéter';
	@override String get repeatAll => 'Tout répéter';
	@override String get repeatOne => 'Répéter le titre';
	@override String get instantMixNoServer => 'Aucun serveur n’est disponible pour créer un mix instantané';
	@override String get instantMixFailed => 'Impossible de charger le mix instantané';
	@override String get instantMixEmpty => 'Le mix instantané n\'a renvoyé aucun titre';
	@override String noAudioUrl({required Object track}) => 'Aucune URL audio n’est disponible pour ${track}';
	@override late final _Translations$music$discography$fr discography = _Translations$music$discography$fr._(_root);
}

// Path: watchTogether
class _Translations$watchTogether$fr extends Translations$watchTogether$en {
	_Translations$watchTogether$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Regarder ensemble';
	@override String get description => 'Regarder du contenu en synchronisation avec vos proches';
	@override String get createRoom => 'Créer une pièce';
	@override String get creatingRoom => 'Création d\'une salle...';
	@override String get joinRoom => 'Rejoindre la salle';
	@override String get joiningRoom => 'Rejoindre la salle...';
	@override String get connecting => 'Connexion...';
	@override String get relayPublic => 'Les salles utilisent les relais publics Open Watch Party.';
	@override String relayCustom({required Object url}) => 'Les pièces utilisent votre relais à ${url}.';
	@override String get recentRooms => 'Salons récents';
	@override String get roomActions => 'Actions de la salle';
	@override String get renameRoom => 'Renommer le salon';
	@override String get removeRoom => 'Supprimer';
	@override String get enterRoomCode => 'Saisissez le code à 6 caractères de l\'hôte.';
	@override String get roomCode => 'Code de la chambre';
	@override String get paste => 'Coller';
	@override String get noCodeInClipboard => 'Le presse-papiers ne contient pas de code de chambre';
	@override String get copyCode => 'Copier le code';
	@override String get codeCopied => 'Code de la chambre copié';
	@override String get shareInvite => 'Partager l\'invitation';
	@override String get qrShare => 'Partager le code QR';
	@override String get qrHint => 'Scannez avec l\'application Luroka pour rejoindre cette salle.';
	@override String get phasePlaying => 'Jouer';
	@override String get phasePaused => 'En pause';
	@override String get phaseWaiting => 'En attendant tout le monde';
	@override String get inviteCopied => 'Invitation copiée. Collez-le dans un message.';
	@override String inviteMessage({required Object code}) => 'Rejoignez ma salle Watch Together dans Luroka : luroka://watch?code=${code} — ou ouvrez Watch Together et entrez ${code}.';
	@override String get openSessionControls => 'Ouvrir les commandes de la session Regarder ensemble';
	@override String get reconnecting => 'Reconnexion...';
	@override String get reconnectingDescription => 'La connexion a été interrompue. Vous rejoignez automatiquement la salle.';
	@override String get connected => 'Connecté';
	@override String get disconnected => 'Déconnecté';
	@override String get youAreHost => 'Vous êtes l\'hôte';
	@override String hostedBy({required Object name}) => 'Hébergé par ${name}';
	@override String get hostControlsPlayback => 'L\'hôte contrôle la lecture';
	@override String get anyoneCanControl => 'Tout le monde peut contrôler la lecture';
	@override String get roomLocked => 'Chambre verrouillée';
	@override String get nowPlaying => 'Lecture en cours';
	@override String get nothingPlaying => 'Rien ne joue';
	@override String get nothingPlayingHost => 'Jouez quelque chose de n’importe quelle bibliothèque pour le partager avec la pièce.';
	@override String get nothingPlayingGuest => 'Lorsque l\'hôte joue quelque chose, celui-ci s\'ouvre ici.';
	@override String get notShareable => 'Cette vidéo n\'a aucune correspondance dans le catalogue, donc seules les personnes ayant accès au même serveur peuvent la lire.';
	@override String get searching => 'Vous recherchez cette vidéo dans vos bibliothèques...';
	@override String get yourCopy => 'Votre copie';
	@override String get sharingYourCopy => 'Vous partagez votre copie';
	@override String playingOtherLength({required Object difference}) => 'Lecture de votre copie, ${difference}';
	@override String get mismatchTitle => 'Votre copie est d\'une longueur différente';
	@override String mismatchDescription({required Object difference}) => 'Votre copie la plus proche est ${difference} que la vidéo de la salle. Il peut s\'agir d\'une autre coupe ou version.';
	@override String get playAnyway => 'Jouer quand même';
	@override String get chooseAnotherCopy => 'Choisissez une autre copie';
	@override String get dontPlay => 'Ne joue pas';
	@override String get unavailableTitle => 'Vous n\'avez pas cette vidéo';
	@override String get unavailableDescription => 'Luroka n\'a pas pu le trouver dans vos bibliothèques. Choisissez-en une copie vous-même ou effectuez une nouvelle recherche.';
	@override String get chooseCopy => 'Choisissez une copie';
	@override String get searchAgain => 'Rechercher à nouveau';
	@override String get noCandidates => 'Aucune copie trouvée dans vos bibliothèques.';
	@override String get choiceFailed => 'Impossible de lire cette copie pour la pièce';
	@override String lengthLonger({required Object duration}) => '${duration} plus longtemps';
	@override String lengthShorter({required Object duration}) => '${duration} plus court';
	@override String get lengthSame => 'Même longueur';
	@override String get lengthUnknown => 'Longueur inconnue';
	@override String get joinCurrentPlayback => 'Rejoindre la lecture en cours';
	@override String get joinCurrentPlaybackDescription => 'Reprendre le contenu que l’hôte regarde actuellement';
	@override String get stopMedia => 'Arrêtez la vidéo pour tout le monde';
	@override String get syncOffset => 'Décalage de synchronisation';
	@override String get syncOffsetDescription => 'Décalez votre vidéo si elle se déroule devant ou derrière la pièce.';
	@override String offsetHint({required Object difference}) => 'Votre copie est ${difference} que la vidéo de la salle.';
	@override String applyDifference({required Object offset}) => 'Utiliser ${offset}';
	@override String get offsetMinusSecond => '-1 s';
	@override String get offsetMinusTenth => '-100 ms';
	@override String get offsetPlusTenth => '+100 ms';
	@override String get offsetPlusSecond => '+1 s';
	@override String get participants => 'Participants';
	@override String participantCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: 'Participant ${n}',
		other: 'Participants ${n}',
	);
	@override String get hostBadge => 'HÔTE';
	@override String nameYou({required Object name}) => '${name} (Vous)';
	@override String get playerIdle => 'Inactif';
	@override String get playerLoading => 'Chargement';
	@override String get playerReady => 'Prêt';
	@override String get playerBuffering => 'Mise en mémoire tampon';
	@override String get matchSearching => 'Recherche';
	@override String get matchMatched => 'A la vidéo';
	@override String get matchMismatched => 'Longueur différente';
	@override String get matchUnavailable => 'Je n\'ai pas la vidéo';
	@override String participantOffset({required Object offset}) => 'Décalage ${offset}';
	@override String get makeHost => 'Nommer hôte';
	@override String get makeHostQuestion => 'Transférer le rôle d’hôte ?';
	@override String makeHostConfirm({required Object name}) => '${name} contrôlera la lecture et dirigera la session pour tout le monde.';
	@override String get transfer => 'Transférer';
	@override String get removeParticipant => 'Supprimer de la pièce';
	@override String removeParticipantQuestion({required Object name}) => 'Supprimer ${name} ?';
	@override String removeParticipantConfirm({required Object name}) => '${name} quitte la pièce. Ils peuvent se joindre à nouveau avec le code à moins que vous ne fermiez la salle à clé.';
	@override String get remove => 'Supprimer';
	@override String get roomSettings => 'Paramètres de la pièce';
	@override String get letEveryoneControl => 'Laissez tout le monde contrôler la lecture';
	@override String get lockRoom => 'Salle des vestiaires';
	@override String get lockRoomDescription => 'Personne de nouveau ne peut rejoindre';
	@override String get leaveRoom => 'Quitter la pièce';
	@override String get leaveRoomQuestion => 'Quitter la pièce ?';
	@override String get leaveRoomConfirm => 'Vous pouvez vous réinscrire avec le code de la chambre.';
	@override String get leave => 'Quitter';
	@override String get endRoom => 'Salle de fin';
	@override String get endRoomQuestion => 'Fin de la salle ?';
	@override String get endRoomConfirm => 'Cela met fin à la salle pour tout le monde.';
	@override String get end => 'Terminer';
	@override String get playBlockedTitle => 'La lecture n\'a pas démarré';
	@override String get playBlockedDescription => 'Appuyez sur play pour commencer à regarder avec la pièce.';
	@override late final _Translations$watchTogether$notices$fr notices = _Translations$watchTogether$notices$fr._(_root);
	@override late final _Translations$watchTogether$ended$fr ended = _Translations$watchTogether$ended$fr._(_root);
	@override late final _Translations$watchTogether$errors$fr errors = _Translations$watchTogether$errors$fr._(_root);
	@override String untitledEpisode({required Object number}) => 'Épisode ${number}';
}

// Path: downloads
class _Translations$downloads$fr extends Translations$downloads$en {
	_Translations$downloads$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Téléchargements';
	@override String get manage => 'Gérer';
	@override String get tvShows => 'Séries TV';
	@override String get movies => 'Films';
	@override String get music => 'Musique';
	@override String tracksQueued({required Object count}) => '${count} titres en file d\'attente de téléchargement';
	@override String get noDownloads => 'Aucun téléchargement pour le moment';
	@override String get noDownloadsDescription => 'Le contenu téléchargé apparaîtra ici pour être consulté hors ligne.';
	@override String get downloadNow => 'Télécharger';
	@override String get deleteDownload => 'Supprimer le téléchargement';
	@override String get retryDownload => 'Réessayer le téléchargement';
	@override String get downloadQueued => 'Téléchargement en attente';
	@override String get downloadResumed => 'Téléchargement repris';
	@override String get serverErrorBitrate => 'Erreur du serveur : le fichier peut dépasser la limite de débit distant';
	@override String get storageFull => 'Les téléchargements ont été arrêtés pour préserver l’espace de stockage disponible. Libérez de l’espace ou choisissez un autre emplacement de téléchargement, puis réessayez.';
	@override String get storageUnavailable => 'Les téléchargements ont été arrêtés car l’espace de stockage disponible n’a pas pu être vérifié. Vérifiez l’emplacement de téléchargement, puis réessayez.';
	@override String episodesQueued({required Object count}) => '${count} épisodes en attente de téléchargement';
	@override String get downloadDeleted => 'Téléchargement supprimé';
	@override String deleteConfirm({required Object title}) => 'Supprimer « ${title} » de cet appareil ?';
	@override String get deleteCollectionDownloads => 'Supprimer les téléchargements';
	@override String deleteCollectionDownloadsConfirm({required Object title}) => 'Supprimer tous les téléchargements dans « ${title} » de cet appareil ?';
	@override String get collectionDownloadsDeleted => 'Téléchargements supprimés';
	@override String get cancelledDownloadTitle => 'Téléchargement annulé';
	@override String get cancelledDownloadMessage => 'Ce téléchargement a été annulé. Que voulez-vous faire ?';
	@override String get allEpisodesAlreadyDownloaded => 'Tous les épisodes sont déjà téléchargés';
	@override String get resumeDownload => 'Reprendre le téléchargement';
	@override String get cancelledDownload => 'Téléchargement annulé';
	@override String syncingFile({required Object file, required Object status}) => '${file} (synchronisation ${status})';
	@override String downloadedFileClickToComplete({required Object file}) => '${file} téléchargé — cliquez pour terminer';
	@override String get partialDownloadClickToComplete => 'Téléchargement partiel — cliquez pour terminer';
	@override String get deleting => 'Suppression...';
	@override String deletingWithProgress({required Object title, required Object current, required Object total}) => 'Suppression de ${title}... (${current} sur ${total})';
	@override String get queuedTooltip => 'En attente';
	@override String queuedFilesTooltip({required Object files}) => 'En attente : ${files}';
	@override String get downloadingTooltip => 'Téléchargement...';
	@override String downloadingFilesTooltip({required Object files}) => 'Téléchargement de ${files}';
	@override String get noDownloadsTree => 'Aucun téléchargement';
	@override String get pauseAll => 'Tout mettre en pause';
	@override String get resumeAll => 'Tout reprendre';
	@override String get retryAll => 'Tout réessayer';
	@override String get retryFailed => 'Réessayez les téléchargements ayant échoué';
	@override String get deleteAll => 'Tout supprimer';
	@override String get selectVersion => 'Sélectionner la version';
	@override String get allEpisodes => 'Tous les épisodes';
	@override String get unwatchedOnly => 'Non vus uniquement';
	@override String nextNUnwatched({required Object count}) => '${count} prochains non vus';
	@override String get customAmount => 'Quantité personnalisée...';
	@override String get includeSpecials => 'Inclure les spéciaux';
	@override String get howManyEpisodes => 'Combien d\'épisodes ?';
	@override String get invalidEpisodeCount => 'Saisissez un nombre d\'épisodes valide.';
	@override String get keepSynced => 'Garder synchronisé';
	@override String get downloadOnce => 'Télécharger une fois';
	@override String keepNUnwatched({required Object count}) => 'Garder ${count} non vus';
	@override String get editSyncRule => 'Modifier la règle de synchronisation';
	@override String get removeSyncRule => 'Supprimer la règle de synchronisation';
	@override String removeSyncRuleConfirm({required Object title}) => 'Arrêter la synchronisation de « ${title} » ? Les épisodes téléchargés seront conservés.';
	@override String removeListSyncRuleConfirm({required Object title}) => 'Arrêter la synchronisation de « ${title} » ?';
	@override String get deleteSyncRuleDownloads => 'Supprimer aussi les téléchargements associés';
	@override String get deleteSyncRuleDownloadsDescription => 'Les téléchargements utilisés par une autre règle de synchronisation ou un autre profil seront conservés.';
	@override String syncRuleCreated({required Object count}) => 'Règle de synchronisation créée — ${count} épisodes non vus conservés';
	@override String get syncRuleUpdated => 'Règle de synchronisation mise à jour';
	@override String get syncRuleRemoved => 'Règle de synchronisation supprimée';
	@override String get syncRuleAndDownloadsRemoved => 'Règle de synchronisation et téléchargements associés supprimés';
	@override String get syncRuleCleanupBusy => 'Les règles de synchronisation sont en cours de mise à jour. Réessayez dans un instant.';
	@override String get syncRuleCleanupUnavailable => 'Les téléchargements associés n\'ont pas pu être identifiés en toute sécurité. Reconnectez le serveur et réessayez, ou retirez la règle sans supprimer les téléchargements.';
	@override String syncedNewEpisodes({required Object count, required Object title}) => '${count} nouveaux épisodes synchronisés pour ${title}';
	@override String get activeSyncRules => 'Règles de synchronisation';
	@override String get noSyncRules => 'Aucune règle de synchronisation';
	@override String get manageSyncRule => 'Gérer la synchronisation';
	@override String get editEpisodeCount => 'Nombre d’épisodes';
	@override String get editSyncFilter => 'Filtre de synchronisation';
	@override String get syncAllItems => 'Synchronisation de tous les éléments';
	@override String get syncUnwatchedItems => 'Synchronisation des éléments non vus';
	@override String syncRuleServerContext({required Object server, required Object status}) => 'Serveur : ${server} • ${status}';
	@override String get syncRuleAvailable => 'Disponible';
	@override String get syncRuleOffline => 'Hors ligne';
	@override String get syncRuleSignInRequired => 'Connexion requise';
	@override String get syncRuleAccessDenied => 'Accès refusé';
	@override String get syncRuleNotAvailableForProfile => 'Non disponible pour le profil actuel';
	@override String get syncRuleUnknownServer => 'Serveur inconnu';
	@override String get syncRuleListCreated => 'Règle de synchronisation créée';
	@override late final _Translations$downloads$backgroundWarning$fr backgroundWarning = _Translations$downloads$backgroundWarning$fr._(_root);
	@override String get options => 'Options de téléchargement';
	@override late final _Translations$downloads$groupings$fr groupings = _Translations$downloads$groupings$fr._(_root);
	@override String get unknownLibrary => 'Bibliothèque inconnue';
	@override String get unknownShow => 'Série inconnue';
	@override String get unknownSeason => 'Saison inconnue';
	@override String get unknownAlbum => 'Album inconnu';
	@override String completedOfTotal({required Object completed, required Object total}) => '${completed}/${total} terminés';
	@override String get errorFileNotFound => 'Fichier introuvable (404)';
	@override String get errorDownloadNotAllowed => 'Téléchargement non autorisé par le serveur (403)';
	@override String get errorDownloadFailed => 'Échec du téléchargement';
	@override String errorDownloadFailedWithReason({required Object reason}) => 'Échec du téléchargement : ${reason}';
	@override String errorHttpStatus({required Object status}) => 'Échec du téléchargement (HTTP ${status})';
	@override String errorPostProcessing({required Object reason}) => 'Échec du post-traitement : ${reason}';
	@override String get reasonFileNotSaved => 'le fichier n\'a pas pu être enregistré sur cet appareil';
	@override String get reasonCannotResume => 'le téléchargement partiel n\'a pas pu être repris';
	@override String get reasonDeviceStorageFull => 'cet appareil n\'a plus d\'espace de stockage';
	@override String get notificationDownloading => 'Téléchargement...';
	@override String get notificationComplete => 'Téléchargement terminé';
	@override String get notificationPaused => 'Téléchargement en pause';
}

// Path: shaders
class _Translations$shaders$fr extends Translations$shaders$en {
	_Translations$shaders$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Shaders';
	@override String get noShaderDescription => 'Aucune amélioration vidéo';
	@override String get nvscalerDescription => 'Mise à l\'échelle NVIDIA pour une vidéo plus nette';
	@override String get artcnnVariantNeutral => 'Neutre';
	@override String get artcnnVariantDenoise => 'Réduction du bruit';
	@override String get artcnnVariantDenoiseSharpen => 'Réduction du bruit + netteté';
	@override String get qualityFast => 'Rapide';
	@override String get qualityHQ => 'Haute qualité';
	@override String get mode => 'Mode';
	@override String get importShader => 'Importer un shader';
	@override String get customShaderDescription => 'Shader GLSL personnalisé';
	@override String get shaderImported => 'Shader importé';
	@override String get shaderImportFailed => 'Échec de l\'importation du shader';
	@override String get deleteShader => 'Supprimer le shader';
	@override String deleteShaderConfirm({required Object name}) => 'Supprimer "${name}" ?';
}

// Path: companionRemote
class _Translations$companionRemote$fr extends Translations$companionRemote$en {
	_Translations$companionRemote$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Télécommande compagnon';
	@override String connectedTo({required Object name}) => 'Connecté à ${name}';
	@override String get unknownDevice => 'Appareil inconnu';
	@override late final _Translations$companionRemote$session$fr session = _Translations$companionRemote$session$fr._(_root);
	@override late final _Translations$companionRemote$pairing$fr pairing = _Translations$companionRemote$pairing$fr._(_root);
	@override late final _Translations$companionRemote$remote$fr remote = _Translations$companionRemote$remote$fr._(_root);
	@override late final _Translations$companionRemote$errors$fr errors = _Translations$companionRemote$errors$fr._(_root);
	@override String get closedBeforeAuth => 'La connexion a été fermée avant l’authentification';
}

// Path: showDetailLayout
class _Translations$showDetailLayout$fr extends Translations$showDetailLayout$en {
	_Translations$showDetailLayout$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Présentation des séries';
	@override String get description => 'Choisissez la présentation des séries et épisodes sur la télévision.';
	@override String get cinematic => 'Cinématique';
	@override String get compact => 'Liste compacte des épisodes';
	@override String get seasons => 'Choisir une saison';
	@override String get episodes => 'Épisodes';
	@override String get details => 'Détails';
	@override String get cast => 'Distribution';
	@override String get related => 'Titres similaires';
}

// Path: iconStyles
class _Translations$iconStyles$fr extends Translations$iconStyles$en {
	_Translations$iconStyles$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Style des icônes';
	@override String get description => 'Choisissez l’apparence des commandes pour ce profil.';
	@override String get current => 'Luroka gras';
	@override String get outline => 'Material contour';
	@override String get lucide => 'Lucide';
	@override String get lucideDescription => 'Icônes linéaires avec remplacement Material si nécessaire.';
}

// Path: videoSettings
class _Translations$videoSettings$fr extends Translations$videoSettings$en {
	_Translations$videoSettings$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get playbackSpeed => 'Vitesse de lecture';
	@override String get normalSpeed => 'Normale';
	@override String sleepTimerActive({required Object duration}) => 'Actif (${duration})';
	@override String get zoom => 'Zoom';
	@override String get sleepTimer => 'Minuterie de mise en veille';
	@override String get audioSync => 'Synchronisation audio';
	@override String get resyncPlayback => 'Resynchroniser la lecture';
	@override String get resyncPlaybackDescription => 'Actualiser l\'audio et la vidéo à la position actuelle';
	@override String get resyncPlaybackDone => 'Resynchronisation demandée';
	@override String get resyncPlaybackFailed => 'Impossible de resynchroniser la lecture';
	@override String get subtitleSync => 'Synchronisation des sous-titres';
	@override String get hdr => 'HDR';
	@override String get hdrUnsupported => 'Le HDR n’est pas disponible ici : ce compositeur de bureau ou cette sortie vidéo ne permet pas de le transmettre.';
	@override String get hdrToneMapping => 'Mappage tonal HDR';
	@override String get hdrToneMappingCompositor => 'Compositeur';
	@override String get hdrToneMappingCompositorDescription => 'Transmettre les métadonnées HDR de la source et laisser le compositeur de bureau effectuer le mappage.';
	@override String get hdrToneMappingPlayer => 'Lecteur';
	@override String get hdrToneMappingPlayerDescription => 'Effectuer dans le lecteur le mappage selon la luminosité maximale de l’écran, puis indiquer le résultat au compositeur.';
	@override String get hdrToneMappingFailed => 'Impossible de modifier le mappage tonal HDR : le mode précédent reste actif.';
	@override String get audioOutput => 'Sortie audio';
	@override String get performanceOverlay => 'Données de performance';
	@override String get audioOutputDolbyAtmos => 'Dolby Atmos';
	@override String get audioOutputDolbyAudio => 'Dolby Audio';
	@override String get audioOutputSurround => 'Surround';
	@override String get audioOutputSpatial => 'Audio spatial';
	@override String get audioOutputStereo => 'Stéréo';
	@override String get audioNormalization => 'Normaliser le volume';
	@override String get audioNormalizationDisablesPassthrough => 'Décode l’audio en PCM ; la transmission directe est désactivée tant que cette option est active';
}

// Path: performanceOverlay
class _Translations$performanceOverlay$fr extends Translations$performanceOverlay$en {
	_Translations$performanceOverlay$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get color => 'Couleur';
	@override String get performance => 'Performances';
	@override String get buffer => 'Tampon';
	@override String get app => 'Application';
	@override String get decoder => 'Décodeur';
	@override String get rawDecoder => 'Décodeur brut';
	@override String get tunneling => 'Tunnel';
	@override String get passthrough => 'Transmission directe';
	@override String get aspect => 'Format';
	@override String get rotation => 'Rotation';
	@override String get dvSource => 'Source DV';
	@override String get dvPath => 'Chemin DV';
	@override String get dvRouteDecoder => 'Décodeur Dolby Vision';
	@override String get dvRouteDecoderP81 => 'Décodeur Dolby Vision (P7→8.1)';
	@override String get dvRouteBaseLayer => 'Couche de base';
	@override String get dvRouteBaseLayerHdr10 => 'Couche de base HDR10';
	@override String get dvRouteBaseLayerHlg => 'Couche de base HLG';
	@override String get dvRouteBaseLayerSdr => 'Couche de base SDR';
	@override String get dvRouteReshaped => 'RPU remodelé (gpu-next)';
	@override String get p7Conversion => 'Conv. P7';
	@override String get sampleRate => 'Fréquence d’échantillonnage';
	@override String get pixelFormat => 'Fmt pixel';
	@override String get hwFormat => 'Fmt HW';
	@override String get matrix => 'Matrice';
	@override String get primaries => 'Primaires';
	@override String get transfer => 'Transfert';
	@override String get renderFps => 'FPS rendu';
	@override String get displayFps => 'FPS écran';
	@override String get avSync => 'Synchro A/V';
	@override String get dropped => 'Perdues';
	@override String get dvRpus => 'DV RPU';
	@override String get dvRpuAverage => 'Moy. DV RPU';
	@override String get dvSampleAverage => 'Moy. échant. DV';
	@override String get maxLuma => 'Luma max.';
	@override String get minLuma => 'Luma min.';
	@override String get maxCll => 'MaxCLL';
	@override String get maxFall => 'MaxFALL';
	@override String get cacheUsed => 'Cache utilisé';
	@override String get cacheLimit => 'Limite du cache';
	@override String get speed => 'Vitesse';
	@override String get player => 'Lecteur';
	@override String get memory => 'Mémoire';
	@override String get uiFps => 'FPS UI';
	@override String get fps => 'FPS';
	@override String get decoderAndroidHw => 'Matériel Android';
	@override String get decoderNvidiaHw => 'Matériel NVIDIA';
	@override String get decoderQualcommHw => 'Matériel Qualcomm';
	@override String get decoderMediatekHw => 'Matériel MediaTek';
	@override String get decoderExynosHw => 'Matériel Exynos';
	@override String get decoderSoftware => 'Logiciel';
	@override String get decoderHardware => 'Matériel';
	@override String get tunnelingActive => 'Actif';
	@override String dvRpuFailed({required Object converted, required Object failures}) => '${converted} (${failures} échecs)';
}

// Path: externalPlayer
class _Translations$externalPlayer$fr extends Translations$externalPlayer$en {
	_Translations$externalPlayer$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Lecteur externe';
	@override String get useExternalPlayer => 'Utiliser un lecteur externe';
	@override String get useExternalPlayerDescription => 'Ouvrir les vidéos dans une autre application';
	@override String get selectPlayer => 'Sélectionner le lecteur';
	@override String get customPlayers => 'Lecteurs personnalisés';
	@override String get systemDefault => 'Par défaut du système';
	@override String get addCustomPlayer => 'Ajouter un lecteur personnalisé';
	@override String get playerName => 'Nom du lecteur';
	@override String get playerNameHint => 'Mon lecteur';
	@override String get playerCommand => 'Commande';
	@override String get playerPackage => 'Nom du paquet';
	@override String get playerUrlScheme => 'Schéma URL';
	@override String get off => 'Désactivé';
	@override String get launchFailed => 'Impossible d\'ouvrir le lecteur externe';
	@override String appNotInstalled({required Object name}) => '${name} n\'est pas installé';
	@override String get playInExternalPlayer => 'Lire dans un lecteur externe';
}

// Path: metadataEdit
class _Translations$metadataEdit$fr extends Translations$metadataEdit$en {
	_Translations$metadataEdit$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get editMetadata => 'Modifier...';
	@override String get screenTitle => 'Modifier les métadonnées';
	@override String get basicInfo => 'Informations de base';
	@override String get artwork => 'Illustrations';
	@override String get advancedSettings => 'Paramètres avancés';
	@override String get title => 'Titre';
	@override String get sortTitle => 'Titre de tri';
	@override String get originalTitle => 'Titre original';
	@override String get releaseDate => 'Date de sortie';
	@override String get contentRating => 'Classification';
	@override String get studio => 'Studio';
	@override String get tagline => 'Slogan';
	@override String get summary => 'Résumé';
	@override String get poster => 'Affiche';
	@override String get background => 'Arrière-plan';
	@override String get logo => 'Logo';
	@override String get squareArt => 'Image carrée';
	@override String get selectPoster => 'Sélectionner l\'affiche';
	@override String get selectBackground => 'Sélectionner l\'arrière-plan';
	@override String get selectLogo => 'Sélectionner le logo';
	@override String get selectSquareArt => 'Sélectionner l\'image carrée';
	@override String get fromUrl => 'Depuis une URL';
	@override String get uploadFile => 'Importer un fichier';
	@override String get enterImageUrl => 'Entrer l\'URL de l\'image';
	@override String get imageUrl => 'URL de l\'image';
	@override String get metadataUpdated => 'Métadonnées mises à jour';
	@override String get metadataUpdateFailed => 'Échec de la mise à jour des métadonnées';
	@override String get artworkUpdated => 'Illustrations mises à jour';
	@override String get artworkUpdateFailed => 'Échec de la mise à jour des illustrations';
	@override String get noArtworkAvailable => 'Aucune illustration disponible';
	@override String artworkOption({required Object index}) => 'Option d\'illustration ${index}';
	@override String selectedArtworkOption({required Object index}) => 'Option d\'illustration ${index}, sélectionnée';
	@override String get notSet => 'Non défini';
	@override String get libraryDefault => 'Par défaut de la bibliothèque';
	@override String get accountDefault => 'Par défaut du compte';
	@override String get seriesDefault => 'Par défaut de la série';
	@override String get episodeSorting => 'Tri des épisodes';
	@override String get oldestFirst => 'Plus anciens en premier';
	@override String get newestFirst => 'Plus récents en premier';
	@override String get keep => 'Conserver';
	@override String get allEpisodes => 'Tous les épisodes';
	@override String latestEpisodes({required Object count}) => '${count} derniers épisodes';
	@override String get latestEpisode => 'Dernier épisode';
	@override String episodesAddedPastDays({required Object count}) => 'Épisodes ajoutés ces ${count} derniers jours';
	@override String get deleteAfterPlaying => 'Supprimer les épisodes après lecture';
	@override String get never => 'Jamais';
	@override String get afterADay => 'Après un jour';
	@override String get afterAWeek => 'Après une semaine';
	@override String get afterAMonth => 'Après un mois';
	@override String get onNextRefresh => 'Au prochain rafraîchissement';
	@override String get seasons => 'Saisons';
	@override String get show => 'Afficher';
	@override String get hide => 'Masquer';
	@override String get episodeOrdering => 'Ordre des épisodes';
	@override String get tmdbAiring => 'The Movie Database (Diffusion)';
	@override String get tvdbAiring => 'TheTVDB (Diffusion)';
	@override String get tvdbAbsolute => 'TheTVDB (Absolu)';
	@override String get metadataLanguage => 'Langue des métadonnées';
	@override String get useOriginalTitle => 'Utiliser le titre original';
	@override String get preferredAudioLanguage => 'Langue audio préférée';
	@override String get preferredSubtitleLanguage => 'Langue de sous-titres préférée';
	@override String get subtitleMode => 'Sélection automatique des sous-titres';
	@override String get manuallySelected => 'Sélectionné manuellement';
	@override String get shownWithForeignAudio => 'Avec l’audio en langue étrangère';
	@override String get alwaysEnabled => 'Toujours activé';
	@override String get tags => 'Étiquettes';
	@override String get addTag => 'Ajouter une étiquette';
	@override String get genre => 'Genre';
	@override String get director => 'Réalisateur';
	@override String get writer => 'Scénariste';
	@override String get producer => 'Producteur';
	@override String get country => 'Pays';
	@override String get collection => 'Collection';
	@override String get label => 'Label';
	@override String get quickTag => 'Tag rapide...';
}

// Path: matchScreen
class _Translations$matchScreen$fr extends Translations$matchScreen$en {
	_Translations$matchScreen$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get match => 'Associer...';
	@override String get fixMatch => 'Corriger l\'association...';
	@override String get unmatch => 'Dissocier';
	@override String get unmatchConfirm => 'Effacer cette correspondance ? Plex la traitera comme non associée jusqu\'à réassociation.';
	@override String get unmatchSuccess => 'Association supprimée';
	@override String get unmatchFailed => 'Échec de la dissociation';
	@override String get matchApplied => 'Association appliquée';
	@override String get matchFailed => 'Échec de l\'application';
	@override String get titleHint => 'Titre';
	@override String get yearHint => 'Année';
	@override String get search => 'Rechercher';
	@override String get noMatchesFound => 'Aucune correspondance';
}

// Path: serverTasks
class _Translations$serverTasks$fr extends Translations$serverTasks$en {
	_Translations$serverTasks$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tâches du serveur';
	@override String get failedToLoad => 'Échec du chargement des tâches';
	@override String get noTasks => 'Aucune tâche en cours';
}

// Path: trakt
class _Translations$trakt$fr extends Translations$trakt$en {
	_Translations$trakt$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Trakt';
	@override String get connected => 'Connecté';
	@override String connectedAs({required Object username}) => 'Connecté en tant que @${username}';
	@override String get disconnectConfirm => 'Déconnecter le compte Trakt ?';
	@override String get disconnectConfirmBody => 'Luroka cessera d’envoyer des événements à Trakt. Vous pourrez vous reconnecter à tout moment.';
	@override String get scrobble => 'Scrobbling en temps réel';
	@override String get scrobbleDescription => 'Envoyer les événements de lecture, pause et arrêt à Trakt pendant la lecture.';
	@override String get watchedSync => 'Synchroniser le statut « vu »';
	@override String get watchedSyncDescription => 'Lorsque vous marquez des éléments comme vus dans Luroka, ils sont également marqués comme vus sur Trakt.';
}

// Path: mdblistShelves
class _Translations$mdblistShelves$fr extends Translations$mdblistShelves$en {
	_Translations$mdblistShelves$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get pasteFromPhone => 'Coller depuis le téléphone';
	@override String get pasteOnPhone => 'Collez votre lien MDBList dans la télécommande sur votre téléphone.';
	@override String get connectFromPhone => 'Ouvrez la télécommande sur votre téléphone et sélectionnez ce téléviseur. Utilisez le même réseau Wi-Fi.';
	@override String get scanFromPhone => 'Ouvrez la télécommande sur votre téléphone et scannez ce code. Utilisez le même réseau Wi-Fi.';
	@override String get scanTvCode => 'Scanner le code du téléviseur';
	@override String get invalidTvCode => 'Ce code n’est pas destiné à la télécommande. Scannez le code affiché sur votre téléviseur.';
	@override String get cameraUnavailable => 'La caméra est indisponible. Autorisez son accès dans les réglages de votre téléphone.';
	@override String get title => 'Rangées MDBList';
	@override String get addLink => 'Ajouter un lien MDBList';
	@override String get invalidLink => 'Saisissez un lien de liste mdblist.com.';
	@override String get loadFailed => 'Impossible de charger la liste depuis MDBList.';
	@override String get imdb => 'Utiliser une liste IMDb';
	@override String get imdbHelp => 'Pour garder votre liste de suivi IMDb privée, exportez-la en CSV et importez-la dans les préférences MDBList, sous Imports tiers. Pour des mises à jour régulières, ajoutez une liste IMDb publique dans Mes listes → Listes externes. Revenez ici et actualisez.';
	@override String get importCsv => 'Guide d’importation CSV';
	@override String get external => 'Listes externes';
}

// Path: seerr
class _Translations$seerr$fr extends Translations$seerr$en {
	_Translations$seerr$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get yourRequest => 'Votre demande';
	@override String get statusApproved => 'Approuvée';
	@override String get editSeasons => 'Modifier les saisons';
	@override String get cancelRequest => 'Annuler la demande';
	@override String get cancelRequestConfirm => 'Annuler cette demande dans Seerr ?';
	@override String get retryRequest => 'Réessayer la demande';
	@override String get openInSeerr => 'Ouvrir dans Seerr';
	@override String get copySeerrLink => 'Copier le lien';
	@override String get checkLibrariesAgain => 'Revérifier mes bibliothèques';
	@override String get cantReachSeerr => 'Impossible de joindre Seerr';
	@override String get requestDeclined => 'Refusée';
	@override String get requestFailedStatus => 'Échec de la demande';
	@override String get requestChanged => 'Cette demande a changé dans Seerr. Vérifiez son état et réessayez.';
	@override String get requestChangeFailed => 'Impossible de mettre à jour la demande';
	@override String get myRequests => 'Mes demandes';
	@override String get readyToWatch => 'Prêt à regarder';
	@override String newReadyRequests({required Object count}) => '${count} nouveaux';
	@override String get clearReady => 'Vider la liste Prêt à regarder';
	@override String get showCleared => 'Afficher les éléments retirés';
	@override String get restoreCleared => 'Rétablir les éléments retirés';
	@override String get showArchived => 'Afficher les demandes archivées';
	@override String get archiveRequest => 'Archiver';
	@override String get archiveCompleted => 'Archiver les demandes terminées';
	@override String get archiveCompletedConfirm => 'Archiver les demandes prêtes à regarder, refusées ou en échec ? Vous pourrez les rétablir à tout moment.';
	@override String get restoreRequest => 'Rétablir';
	@override String get awaitingApproval => 'En attente d’approbation';
	@override String get needsAttention => 'À vérifier';
	@override String get searchAndRequest => 'Rechercher et demander sur Seerr';
	@override String get availableInSeerr => 'Disponible selon Seerr';
	@override String get notInYourLibraries => 'Seerr indique que ce titre est disponible, mais il est introuvable dans vos bibliothèques. Le statut peut être obsolète.';
	@override String get requestHistoryFailed => 'Impossible de charger vos demandes';
	@override String get noMyRequests => 'Aucune demande à afficher';
	@override String get readyNotifications => 'Notifications de disponibilité';
	@override String get readyNotificationsDenied => 'Autorisez les notifications de Luroka dans les réglages de votre téléphone.';
	@override String get watchNow => 'Regarder maintenant';
	@override String requestIsReady({required Object title}) => 'Votre demande est prête : ${title}';
	@override String get title => 'Seerr';
	@override String get connectTitle => 'Se connecter à Seerr';
	@override String get serverUrl => 'URL du serveur';
	@override String get serverUrlHelper => 'L\'adresse de votre instance Seerr';
	@override String get checkServer => 'Continuer';
	@override String get signInWithJellyfin => 'Se connecter avec Jellyfin';
	@override String get signInWithEmby => 'Se connecter avec Emby';
	@override String get signInWithLocal => 'Utiliser un compte local';
	@override String get email => 'E-mail';
	@override String get noSignInMethods => 'Cette instance Seerr ne propose aucune méthode de connexion prise en charge par Luroka.';
	@override String get instance => 'Instance';
	@override String get disconnectConfirm => 'Déconnecter Seerr ?';
	@override String get disconnectConfirmBody => 'Luroka oubliera cette instance Seerr. Vous pourrez vous reconnecter à tout moment.';
	@override String get request => 'Demander';
	@override String get request4k => 'Demander en 4K';
	@override String get seasons => 'Saisons';
	@override String get allSeasons => 'Toutes les saisons';
	@override String get chooseEpisodes => 'Choisir des épisodes';
	@override String get nextEpisode => 'Prochain épisode manquant';
	@override String get nextFiveEpisodes => '5 prochains épisodes manquants';
	@override String episodeSelectionCount({required Object episodes}) => 'Sélection : ${episodes}';
	@override String episodeSelectionEstimate({required Object episodes}) => 'Sélection : environ ${episodes}';
	@override String largeEpisodeRequest({required Object limit}) => 'Cette demande contient plus de ${limit} épisodes. Vous pouvez continuer ou en sélectionner moins.';
	@override String episodesSelected({required Object episodes}) => 'Épisodes sélectionnés : ${episodes}';
	@override String get requestEpisodes => 'Demander des épisodes';
	@override String get episodeListFailed => 'Impossible de charger les épisodes de cette saison.';
	@override String get episodeRequestsUnavailable => 'Ce serveur ne permet pas de demander des épisodes individuels.';
	@override String get episodeTitleNotMatched => 'Cette série n’a pas d’identifiant TMDB. Essayez de la trouver avec la recherche Seerr.';
	@override String seasonEpisode({required Object season, required Object episode}) => 'Saison ${season}, épisode ${episode}';
	@override String get advancedOptions => 'Avancé';
	@override String get destinationServer => 'Serveur de destination';
	@override String get qualityProfile => 'Profil de qualité';
	@override String get rootFolder => 'Dossier racine';
	@override String get languageProfile => 'Profil de langue';
	@override String get tags => 'Étiquettes';
	@override String get noTags => 'Aucune étiquette';
	@override String defaultOption({required Object name}) => '${name} (par défaut)';
	@override String get animeNote => 'Cette série est un anime.';
	@override String get requestSubmitted => 'Demande envoyée';
	@override String requestFailed({required Object error}) => 'Échec de la demande : ${error}';
	@override String get requestsLoadFailed => 'Impossible de charger les options de demande';
	@override String get nothingToRequest => 'Tout est déjà disponible ou demandé.';
	@override String get statusAvailable => 'Disponible';
	@override String get statusPartiallyAvailable => 'Partiellement disponible';
	@override String get notifyMe => 'Me prévenir dès que disponible';
	@override String get notificationsOn => 'Notifications activées';
	@override String get alreadyRequested => 'Déjà demandé';
	@override String get monitoring => 'Ce titre est suivi. Luroka vous préviendra dès qu’il apparaîtra dans votre bibliothèque.';
	@override String get watchingAvailability => 'En attente de disponibilité';
	@override String get stopWatching => 'Désactiver les notifications';
	@override String get requestMissing => 'Demander les saisons manquantes';
	@override String get requestAgain => 'Redemander';
	@override String get watchFailed => 'Impossible de mettre à jour les notifications.';
	@override String get statusRequested => 'Demandé';
	@override String get statusProcessing => 'En cours de traitement';
	@override String get statusBlocklisted => 'Sur la liste de blocage';
	@override String couldNotReach({required Object url, required Object error}) => 'Impossible de joindre ${url} : ${error}';
	@override String noInstanceAtUrl({required Object url, required Object status}) => 'Aucune instance Seerr à l’adresse ${url} (HTTP ${status})';
	@override String get behindAuthProxy => 'Un proxy inverse avec authentification (SSO ou authentification HTTP) a répondu à la place de Seerr. Luroka ne peut pas se connecter à travers lui : laissez le chemin /api/v1 de Seerr contourner le proxy pour cette application, ou utilisez une adresse qui atteint Seerr directement.';
	@override String get invalidUrl => 'Saisissez une adresse de serveur comme https://seerr.example.com';
	@override String get quickConnectUnsupported => 'Cette instance Seerr ne prend pas en charge Quick Connect. Elle nécessite Seerr 3.4 ou version ultérieure.';
	@override String get notInitialized => 'La configuration initiale de cette instance Seerr n’est pas terminée';
	@override String get noPlexTokenForReauth => 'Aucun jeton Plex n’est disponible pour se reconnecter';
	@override String get noStoredCredentials => 'Aucun identifiant enregistré n’est disponible pour se reconnecter';
	@override String get signInRejected => 'La connexion a été refusée';
	@override String get noSessionCookie => 'Seerr n’a pas fourni de cookie de session';
	@override String get freshCookieRejected => 'Seerr a refusé le nouveau cookie de session';
	@override String get noUserInformation => 'Seerr n’a renvoyé aucune information sur l’utilisateur';
	@override String get sessionRejectedAfterReauth => 'La session a été refusée après la reconnexion';
	@override String get permissionDenied => 'Seerr a refusé cette action : votre compte ne dispose plus de la permission requise';
	@override String get permissionRevoked => 'Vous n’avez plus la permission de faire cette demande';
}

// Path: services
class _Translations$services$fr extends Translations$services$en {
	_Translations$services$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Services';
	@override String get hubSubtitle => 'Synchronisez votre progression et demandez de nouveaux titres.';
	@override String get discoverySection => 'Découverte et demandes';
	@override String get trackingSection => 'Suivi et listes';
	@override String get seerrDescription => 'Recherchez des films et des séries et envoyez des demandes depuis votre serveur Seerr.';
	@override String get tmdbDescription => 'Découvrez des films et des séries, leurs affiches, leurs notes et leurs détails.';
	@override String get traktDescription => 'Suivez les films et les séries, synchronisez le statut de visionnage et gérez votre liste.';
	@override String get malDescription => 'Gardez votre liste d’anime et votre progression de visionnage synchronisées.';
	@override String get anilistDescription => 'Suivez des anime et synchronisez votre progression avec AniList.';
	@override String get simklDescription => 'Suivez vos films, séries et anime avec Simkl.';
	@override String get mdblistDescription => 'Connectez vos listes MDBList et vos notes de films.';
	@override String connectionIntro({required Object service}) => 'Connectez ${service} à votre profil Luroka actuel. Vous pourrez gérer cette connexion et ses options ici à tout moment.';
	@override String connectService({required Object service}) => 'Connecter ${service}';
	@override String get seerrConnectDescription => 'Connectez votre serveur Seerr pour découvrir et demander des films et des séries depuis Luroka.';
	@override String get seerrServerStep => 'Saisissez l’adresse que vous utilisez pour ouvrir Seerr. Nous vérifierons les méthodes de connexion prises en charge par votre serveur.';
	@override String get seerrSignInStep => 'Choisissez une méthode de connexion prise en charge par votre serveur.';
	@override String get integrations => 'Intégrations';
	@override String get notConnected => 'Non connecté';
	@override String connectedAs({required Object username}) => 'Connecté en tant que @${username}';
	@override String get scrobble => 'Suivre la progression automatiquement';
	@override String get scrobbleDescription => 'Mettre à jour votre liste lorsque vous terminez un épisode ou un film.';
	@override String disconnectConfirm({required Object service}) => 'Déconnecter ${service} ?';
	@override String disconnectConfirmBody({required Object service}) => 'Luroka cessera de mettre à jour ${service}. Vous pourrez vous reconnecter à tout moment.';
	@override String connectFailed({required Object service}) => 'Échec de la connexion à ${service}. Réessayez.';
	@override late final _Translations$services$names$fr names = _Translations$services$names$fr._(_root);
	@override late final _Translations$services$simklReconnect$fr simklReconnect = _Translations$services$simklReconnect$fr._(_root);
	@override late final _Translations$services$deviceCode$fr deviceCode = _Translations$services$deviceCode$fr._(_root);
	@override late final _Translations$services$oauthProxy$fr oauthProxy = _Translations$services$oauthProxy$fr._(_root);
	@override late final _Translations$services$pendingAuth$fr pendingAuth = _Translations$services$pendingAuth$fr._(_root);
	@override late final _Translations$services$libraryFilter$fr libraryFilter = _Translations$services$libraryFilter$fr._(_root);
}

// Path: offlineRecovery
class _Translations$offlineRecovery$fr extends Translations$offlineRecovery$en {
	_Translations$offlineRecovery$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vos serveurs sont hors ligne';
	@override String get description => 'Vos téléchargements sont toujours disponibles. Essayez de vous reconnecter lorsque votre serveur est de retour ou ajoutez un autre serveur.';
	@override String get appleTvDescription => 'Luroka n\'a pas pu atteindre vos serveurs multimédias. Essayez de vous reconnecter lorsqu\'ils sont disponibles ou ajoutez un autre serveur pour continuer à regarder.';
	@override String get kidsDescription => 'Nous n\'avons pas pu accéder à votre serveur multimédia. Essayez de vous reconnecter ou demandez de l\'aide à un parent.';
	@override String get retrying => 'Connexion…';
	@override String get addServer => 'Ajouter un serveur';
}

// Path: releaseUpdates
class _Translations$releaseUpdates$fr extends Translations$releaseUpdates$en {
	_Translations$releaseUpdates$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get manualInstructions => 'Téléchargez l\'archive de version de GitHub, extrayez le APK et installez-le sur votre appareil Android.';
	@override String get tvInstructions => 'Ouvrez cette adresse sur votre téléphone ou votre ordinateur, ou scannez le code QR pour télécharger le communiqué.';
	@override String get pressBackAgain => 'Appuyez à nouveau sur Retour pour quitter la lecture';
}

// Path: profileIntegrations
class _Translations$profileIntegrations$fr extends Translations$profileIntegrations$en {
	_Translations$profileIntegrations$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Personnalisez Luroka';
	@override String get description => 'Connectez vos services préférés pour suivre ce que vous regardez et demander de nouveaux films et émissions. Chaque profil Luroka possède ses propres connexions.';
	@override String get step => 'Intégrations facultatives';
	@override String get examples => 'Trakt · Simkl · AniList · MyAnimeList · Seerr';
	@override String get connect => 'Explorer les intégrations';
	@override String get later => 'Configurer plus tard';
	@override String get manage => 'Gérer les intégrations';
	@override String forProfile({required Object name}) => 'Connexions pour ${name}';
}

// Path: profileSetupGuide
class _Translations$profileSetupGuide$fr extends Translations$profileSetupGuide$en {
	_Translations$profileSetupGuide$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get useDefaults => 'Utiliser les réglages par défaut';
	@override String get tabletSpotlightStyle => 'Style de la sélection sur tablette';
	@override String get spotlightClassic => 'Classique';
	@override String get spotlightMarquee => 'Marquee';
	@override String get spotlightTonight => 'Les choix de ce soir';
	@override String get phoneSpotlight => 'Sélection cinéma sur téléphone';
	@override String get phoneSpotlightCinematic => 'Image horizontale avec le titre superposé';
	@override String get phoneSpotlightClassic => 'Carte d’affiche classique';
	@override String get title => 'Configuration du profil';
	@override String get description => 'Choisissez l\'apparence de Luroka pour ce profil sur cet appareil. Vous pourrez tout modifier plus tard dans Paramètres.';
	@override String get appearanceStep => 'Apparence';
	@override String get homeStep => 'Votre écran d\'accueil';
	@override String get preview => 'Aperçu';
	@override String get previewTitle => 'Votre maison';
	@override String get previewPoster => 'Affiche';
	@override String get posterArtwork => 'Oeuvre uniquement';
	@override String get posterWithDetails => 'Afficher les détails de l\'affiche';
	@override String get musicDescription => 'Lisez le thème d\'un film ou d\'une émission pendant que sa page de détails est ouverte, lorsqu\'elle est disponible.';
	@override String get moreThemes => 'Plus de thèmes';
	@override String get fewerThemes => 'Moins de thèmes';
	@override String get spotlightHeading => 'Que doit apparaître dans Spotlight ?';
	@override String get progressHeading => 'Continuez à regarder et ensuite';
	@override String get skip => 'Utilisez les paramètres par défaut et commencez à regarder';
	@override String get finish => 'Commencez à regarder';
	@override String get back => 'Retour';
	@override String get kContinue => 'Continuer';
	@override String get chooseLater => 'Choisissez les bibliothèques plus tard';
	@override String get libraryScope => 'Cela modifie ce qui apparaît dans Luroka pour ce profil ; cela ne modifie pas les autorisations du serveur.';
	@override String get createdTitle => 'Profil créé';
	@override String get createdDescription => 'Votre nouveau profil est prêt. Son propriétaire peut le personnaliser dès la première ouverture.';
	@override String get switchProfile => 'Passer à ce profil';
	@override String get stayHere => 'Rester sur le profil actuel';
}

// Path: animeFavorites
class _Translations$animeFavorites$fr extends Translations$animeFavorites$en {
	_Translations$animeFavorites$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get filter => 'Anime';
	@override String get manage => 'Gérer les animes';
	@override String get description => 'La détection automatique utilise les noms de bibliothèques d\'anime et les balises ou identifiants d\'anime disponibles. Choisissez les bibliothèques et corrigez les favoris individuels. Les choix sont enregistrés sur cet appareil pour votre profil.';
	@override String get libraries => 'Bibliothèques d\'anime';
	@override String get libraryHint => 'Les bibliothèques nommées Anime sont reconnues automatiquement. Sélectionnez une bibliothèque pour modifier sa classification.';
	@override String get titles => 'Titres favoris';
	@override String get titleHint => 'Sélectionnez un titre pour le marquer comme anime ou corrigez une correspondance automatique.';
	@override String get automatic => 'Automatique';
	@override String get include => 'Anime';
	@override String get exclude => 'Pas d\'anime';
	@override String get automaticIncluded => 'Automatique · Anime';
	@override String get automaticExcluded => 'Automatique · Pas d\'anime';
	@override String get noLibraries => 'Aucune bibliothèque connectée disponible.';
	@override String get noTitles => 'Aucun film ou émission préféré disponible.';
	@override String get empty => 'Aucun favori d\'anime trouvé. Vérifiez vos bibliothèques d\'anime ou marquez un titre comme anime.';
	@override String get saveFailed => 'Impossible d\'enregistrer vos paramètres d\'anime. Veuillez réessayer.';
}

// Path: addServer
class _Translations$addServer$fr extends Translations$addServer$en {
	_Translations$addServer$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String addMediaBrowserTitle({required Object product}) => 'Ajouter un serveur ${product}';
	@override String get serverUrls => 'URL du serveur';
	@override String get serverUrlsHelper => 'Plusieurs URL possibles, séparées par des virgules.';
	@override String get findServer => 'Rechercher un serveur';
	@override String searchingLocalMediaBrowserServers({required Object product}) => 'Recherche de serveurs ${product} locaux...';
	@override String localMediaBrowserServers({required Object product}) => 'Serveurs ${product} enregistrés et à proximité';
	@override String get username => 'Nom d\'utilisateur';
	@override String get password => 'Mot de passe';
	@override String get signIn => 'Se connecter';
	@override String get change => 'Modifier';
	@override String get required => 'Requis';
	@override String couldNotReachServer({required Object error}) => 'Impossible de joindre le serveur : ${error}';
	@override String signInFailed({required Object error}) => 'Échec de la connexion : ${error}';
	@override String quickConnectFailed({required Object error}) => 'Échec de Quick Connect : ${error}';
	@override String get addPlexTitle => 'Se connecter avec Plex';
	@override String get pinExpired => 'Le PIN a expiré avant la connexion. Veuillez réessayer.';
	@override String failedToRegisterAccount({required Object error}) => 'Échec de l\'enregistrement du compte : ${error}';
	@override String enterMediaBrowserUrlError({required Object product}) => 'Saisissez l\'URL de votre serveur ${product}';
	@override String get addConnectionTitle => 'Ajouter une connexion';
	@override String addConnectionTitleScoped({required Object name}) => 'Ajouter à ${name}';
	@override String get signInWithPlexCard => 'Se connecter avec Plex';
	@override String get signInWithPlexCardSubtitle => 'Autorisez cet appareil. Les serveurs partagés sont ajoutés.';
	@override String get signInWithPlexCardSubtitleScoped => 'Autorisez un compte Plex. Les utilisateurs Accueil deviennent des profils.';
	@override String connectToMediaBrowserCard({required Object product}) => 'Se connecter à ${product}';
	@override String get connectToMediaBrowserCardSubtitle => 'Saisissez l\'URL de votre serveur, votre nom d\'utilisateur et votre mot de passe.';
	@override String connectToMediaBrowserCardSubtitleScoped({required Object product, required Object name}) => 'Connectez-vous à votre serveur ${product}. Sera associé à ${name}.';
	@override String get borrowFromAnotherProfile => 'Emprunter à un autre profil';
	@override String get borrowFromAnotherProfileSubtitle => 'Réutiliser la connexion d\'un autre profil. Les profils protégés par PIN exigent un PIN.';
	@override String get invalidCredentials => 'Nom d’utilisateur ou mot de passe incorrect';
	@override String get authResponseNotJson => 'La réponse d’authentification n’était pas au format JSON valide';
	@override String get authResponseIncomplete => 'La réponse de connexion du serveur était incomplète';
	@override String get quickConnectRejected => 'Quick Connect a été refusé par le serveur';
	@override String get quickConnectNotJson => 'La réponse de Quick Connect n’était pas au format JSON valide';
	@override String get quickConnectMissingFields => 'Il manque un code ou un secret dans la réponse de Quick Connect';
	@override String get quickConnectPollRejected => 'L’interrogation de Quick Connect a été refusée par le serveur';
	@override String get serverTimedOut => 'Le serveur n’a pas répondu à temps';
	@override String get responseNotJson => 'La réponse du serveur n’était pas au format JSON valide';
	@override String responseMissingIdentity({required Object product}) => 'Il manque un identifiant ou un nom de serveur dans la réponse : s’agit-il d’un serveur ${product} ?';
	@override String probeFailed({required Object error}) => 'Impossible de joindre le serveur : ${error}';
	@override String enterAtLeastOneUrl({required Object product}) => 'Saisissez l’URL d’au moins un serveur ${product}';
	@override String noReachableServer({required Object product}) => 'Aucun serveur ${product} joignable n’a été trouvé';
	@override String urlsPointToDifferentServers({required Object product}) => 'Ces URL renvoient vers différents serveurs ${product}';
	@override String urlDoesNotMatchServer({required Object product}) => 'Cette URL ne correspond pas au serveur ${product}';
	@override String get redirectUnsupported => 'Le serveur a redirigé vers une URL non prise en charge';
	@override String redirectDifferentHost({required Object product}) => 'Le serveur a redirigé vers un hôte différent. Saisissez directement l’URL finale du serveur ${product}.';
	@override String get redirectInsecure => 'Le serveur a redirigé de HTTPS vers une URL non sécurisée';
	@override String redirectUnsupportedEnterFinal({required Object product}) => 'Le serveur a redirigé vers une URL non prise en charge. Saisissez directement l’URL finale du serveur ${product}.';
}

// Path: episodeDetails
class _Translations$episodeDetails$fr extends Translations$episodeDetails$en {
	_Translations$episodeDetails$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get previous => 'Épisode précédent';
	@override String get next => 'Épisode suivant';
}

// Path: tvEdgeMenu
class _Translations$tvEdgeMenu$fr extends Translations$tvEdgeMenu$en {
	_Translations$tvEdgeMenu$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Navigation TV';
	@override String get top => 'Barre supérieure';
	@override String get both => 'Barre supérieure + menu latéral';
	@override String get hint => 'Appuyez sur Gauche à partir du premier élément d\'une ligne pour ouvrir le menu latéral. Appuyez sur Droite ou Retour pour revenir en arrière.';
	@override String get browse => 'Parcourir';
	@override String get more => 'Plus';
	@override String get closeHint => 'Droite ou Retour pour fermer';
	@override String get tryMenu => 'Essayer la navigation';
	@override String get allLibraries => 'Toutes les bibliothèques';
}

// Path: kidsUi
class _Translations$kidsUi$fr extends Translations$kidsUi$en {
	_Translations$kidsUi$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get labelMoonlight => 'Clair de lune';
	@override String get labelGalaxy => 'Galaxie';
	@override String get labelRedCarpet => 'Tapis rouge';
	@override String get labelTreehouse => 'Cabane dans les arbres';
	@override String get labelBeach => 'Plage';
	@override String get labelCastle => 'Château';
	@override String get labelCamping => 'Camping';
	@override String get labelWinter => 'Hiver';
	@override String get labelUnderwater => 'Sous l\'eau';
	@override String get labelTapYourFavourite => 'Appuyez sur votre favori';
	@override String get labelDecideLater => 'Décidez plus tard';
	@override String get labelGettingYourMovieReady => 'Préparez votre film…';
	@override String get labelSkipIntro => 'Passer l\'introduction';
	@override String get labelWatchLater => 'À voir plus tard';
	@override String get labelSavedToWatchLater => 'Enregistré pour être visionné plus tard';
	@override String get labelRemovedFromWatchLater => 'Supprimé de Watch plus tard';
	@override String get labelCarousel => 'Carrousel';
	@override String get labelBeforeBed => 'Avant de se coucher';
	@override String get labelNewForYou => 'Nouveau pour vous';
	@override String get labelLittleKids => 'Petits enfants';
	@override String get labelWorlds => 'Mondes';
	@override String get labelExploreWorlds => 'Explorer les mondes';
	@override String get labelCharacters => 'Personnages';
	@override String get labelDinosaurs => 'Dinosaures';
	@override String get labelDinos => 'Dinosaures';
	@override String get labelLibraryListUnavailableCheckYourServerConnection => 'Liste des bibliothèques indisponible. Vérifiez votre connexion au serveur.';
	@override String get labelServerLibraryListIncompleteCheckServerAvailability => 'Liste des bibliothèques de serveurs incomplète. Vérifiez la disponibilité du serveur.';
	@override String get labelNoLibrariesReturnedByTheConnectedServers => 'Aucune bibliothèque renvoyée par les serveurs connectés.';
	@override String get labelTravel => 'Voyage';
	@override String get labelWatchAgain => 'Revoir';
	@override String get labelChooseATitle => 'Choisissez un titre';
	@override String get labelAllTitles => 'Tous les titres';
	@override String get labelQuickWatch => 'Formats courts';
	@override String get labelAddedToMyFavourites => 'Ajouté à Mes favoris';
	@override String get labelRemovedFromMyFavourites => 'Supprimé de Mes favoris';
	@override String get labelPickAStory => 'Choisir une histoire';
	@override String get labelNotTonight => 'Pas ce soir';
	@override String get labelIdWatchIt => 'Je le regarderais';
	@override String get labelLoveIt => 'J\'adore ça !';
	@override String get labelAnything => 'N\'importe quoi';
	@override String get labelViewer => 'Visionneuse';
	@override String get labelNewToUs => 'Nouveau pour nous';
	@override String get labelFavourites => 'Favoris';
	@override String get labelNoTakersThisTimeTryShufflingTheMovies => 'Pas de preneur cette fois. Essayez de mélanger les films.';
	@override String get labelThisMovieIsNoLongerAvailableForEveryone => 'Ce film n\'est plus disponible pour tout le monde.';
	@override String get labelOff => 'Désactivé';
	@override String get labelShuffle => 'Mélanger';
	@override String get labelGuest => 'Invité';
	@override String get labelAddSomeone => 'Ajouter quelqu\'un';
	@override String get labelMum => 'Maman';
	@override String get labelDad => 'Papa';
	@override String get labelFriend => 'Ami';
	@override String get labelEnterAName => 'Entrez un nom';
	@override String get labelChooseADifferentName => 'Choisissez un autre nom.';
	@override String get labelCancel => 'Annuler';
	@override String get labelAdd => 'Ajouter';
	@override String get labelFamilyNight => 'Soirée en famille';
	@override String get labelJustMe => 'Moi uniquement';
	@override String get labelWatchTogether => 'Regarder ensemble';
	@override String get labelPastNights => 'Soirées passées';
	@override String get labelEveryoneVotesGuestsFollowTheChildrensViewingLimits => 'Tout le monde vote. Les invités respectent les limites de visualisation des enfants.';
	@override String get labelContinue => 'Continuer';
	@override String get labelFunny => 'Drôle';
	@override String get labelMagic => 'Magie';
	@override String get labelAdventure => 'Aventure';
	@override String get labelAnimals => 'Animaux';
	@override String get labelSleepy => 'Somnolent';
	@override String get labelAnyLength => 'N\'importe quelle longueur';
	@override String get labelUpTo30Min => 'Jusqu\'à 30 minutes';
	@override String get labelUpTo1Hour => 'Jusqu\'à 1 heure';
	@override String get labelFullMovie => 'Film complet';
	@override String get labelSkipAndSurpriseUs => 'Sautez et surprenez-nous';
	@override String get labelFindMovies => 'Rechercher des films';
	@override String get labelPickForUs => 'Choisissez pour nous';
	@override String get labelAllMatchingMoviesAreAlreadyHere => 'Tous les films correspondants sont déjà là.';
	@override String get labelChooseAnotherMovie => 'Choisissez un autre film';
	@override String get labelNoMatchesYetTryAnotherMoodOrLength => 'Aucun match pour l\'instant. Essayez une autre ambiance ou durée.';
	@override String get labelStartVoting => 'Commencez à voter';
	@override String get labelPickForMe => 'Choisissez pour moi';
	@override String get labelBrowseAll => 'Parcourir tout';
	@override String get labelReplaceLast => 'Remplacer en dernier';
	@override String get labelAddMovie => 'Ajouter un film';
	@override String get labelChooseYourMovie => 'Choisissez votre film';
	@override String get label01Or2Points => '0, 1 ou 2 points';
	@override String get labelStillTiedARandomDrawPickedThisMovie => 'Toujours à égalité ! Un tirage au sort a sélectionné ce film.';
	@override String get labelStartMovie => 'Démarrer le film';
	@override String get labelHideResults => 'Masquer les résultats';
	@override String get labelSeeResults => 'Voir les résultats';
	@override String get labelVoteAgain => 'Votez à nouveau';
	@override String get labelMoviesYouStartHereWillAppearOnThis => 'Les films que vous démarrez ici apparaîtront sur cette étagère.';
	@override String get labelCouldNotSaveYourCinema => 'Impossible de sauvegarder votre cinéma.';
	@override String get labelDidYouEnjoyIt => 'Avez-vous apprécié ?';
	@override String get labelLovedIt => 'J\'ai adoré';
	@override String get labelItWasGood => 'C\'était bien';
	@override String get labelNotForMe => 'Pas pour moi';
	@override String get labelCouldNotSaveYourRating => 'Impossible d\'enregistrer votre note.';
	@override String get labelMovieNight => 'Soirée cinéma';
	@override String get labelWhosWatching => 'Qui regarde ?';
	@override String get labelWhatsTheMood => 'Quelle est l’ambiance ?';
	@override String get labelChooseAMoodAndALength => 'Choisissez une ambiance et une durée.';
	@override String get labelTonightsNominees => 'Les nominés de ce soir';
	@override String get labelChooseAMovieOrBrowseAll => 'Choisissez un film ou parcourez-le tous.';
	@override String get labelChooseAPosterToReplaceIt => 'Choisissez une affiche pour la remplacer.';
	@override String get labelYourVotesArePrivate => 'Vos votes sont privés.';
	@override String get labelReady => 'Prêt';
	@override String get labelItsATie => 'C\'est une égalité !';
	@override String get labelRateTheFinalistsAgainAnotherTieGoesTo => 'Évaluez à nouveau les finalistes. Une autre égalité revient à un tirage au sort.';
	@override String get labelFinalVote => 'Vote final';
	@override String get labelStillTied => 'Toujours à égalité !';
	@override String get labelLetTheWheelDecide => 'Laissez la roue décider.';
	@override String get labelTonightsMovie => 'Le film de ce soir';
	@override String get labelTonightsWinner => 'Le gagnant de ce soir !';
	@override String get labelChosenByDraw => 'Choisi par tirage au sort';
	@override String get labelChooseAMovieToRateIt => 'Choisissez un film pour le noter.';
	@override String get labelYourCinema => 'Votre cinéma';
	@override String get labelRememberedForYourNextMovieNight => 'À retenir pour votre prochaine soirée cinéma.';
	@override String get labelNoIntro => 'Pas d\'introduction';
	@override String get labelOriginal => 'Originale';
	@override String get labelLagoon => 'Lagon';
	@override String get labelPeach => 'Pêche';
	@override String get labelLilac => 'Lilas';
	@override String get labelSailor => 'Marin';
	@override String get labelExplorer => 'Explorateur';
	@override String get labelBest => 'Meilleur';
	@override String get labelMovies => 'Films';
	@override String get labelLibraryUnavailable => 'Bibliothèque indisponible';
	@override String get labelNoMorePermittedEpisodesAvailable => 'Plus d\'épisodes autorisés disponibles';
	@override String get labelWholeSeason => 'Toute la saison';
	@override String get labelSaveSelection => 'Enregistrer la sélection';
	@override String get labelCouldNotLoadEpisodesTryAgain => 'Impossible de charger les épisodes. Essayer à nouveau.';
	@override String get labelNoMoviesFitThisTripTryMoreTime => 'Aucun film ne correspond à ce voyage. Essayez plus de temps ou d\'espace libre.';
	@override String get labelSelected => 'Sélectionné';
	@override String get labelDownloaded => 'Téléchargé';
	@override String get labelSmallest => 'Le plus petit';
	@override String get labelPackForMyTrip => 'Pack pour mon voyage';
	@override String get labelPickYourTripLengthAndFilePreferencePack => 'Choisissez la durée de votre voyage et vos préférences de fichier. Pack pour mon voyage remplace la sélection par des films adaptés. La qualité dépend des versions disponibles.';
	@override String get labelSearchTitles => 'Rechercher des titres';
	@override String get labelJumpToLetter => 'Aller à la lettre';
	@override String get labelAll => 'Tout';
	@override String get labelShows => 'Séries TV';
	@override String get labelNoTitlesHereYet => 'Pas de titres ici pour l\'instant';
	@override String get labelCouldNotCancelDownload => 'Impossible d\'annuler le téléchargement';
	@override String get labelShow => 'Série TV';
	@override String get labelContinueWatching => 'Continuer à regarder';
	@override String get labelShortAdventures => 'De courtes aventures';
	@override String get labelMiniMovies => 'Mini-films';
	@override String get labelSomethingNew => 'Quelque chose de nouveau';
	@override String get labelFindMoreShows => 'Trouver plus de spectacles';
	@override String get labelResume => 'Reprendre';
	@override String get labelPlay => 'Lire';
	@override String get labelStartWatching => 'Commencez à regarder';
	@override String get labelPreviousTitle => 'Titre précédent';
	@override String get labelNextTitle => 'Titre suivant';
	@override String get labelDetails => 'Détails';
	@override String get labelRemoveFavourite => 'Supprimer le favori';
	@override String get labelAddFavourite => 'Ajouter un favori';
	@override String get labelRemoveFromWatchLater => 'Supprimer de la liste Watch plus tard';
	@override String get labelAddToWatchLater => 'Ajouter à Regarder plus tard';
	@override String get labelPlayAgain => 'Rejouer';
	@override String get labelMoreEpisodes => 'Plus d\'épisodes';
	@override String get labelJustOneEpisode => 'Juste un épisode';
	@override String get labelFinishAMovieOrEpisodeAndItWill => 'Terminez un film ou un épisode et il apparaîtra ici.';
	@override String get labelYourFinishedStoriesArentAvailableRightNow => 'Vos histoires terminées ne sont pas disponibles pour le moment.';
	@override String get labelChooseYourFirstStoryForThisCollection => 'Choisissez votre première histoire pour cette collection.';
	@override String get labelNoStoriesFitThisTimeTryALonger => 'Aucune histoire ne convient cette fois. Essayez un choix plus long.';
	@override String get labelPickAnotherStory => 'Choisissez une autre histoire';
	@override String get labelAddTitles => 'Ajouter des titres';
	@override String get labelKidsRadio => 'Radio pour enfants';
	@override String get labelMyFavourites => 'Mes favoris';
	@override String get labelSomeStoriesAreUnavailable => 'Certaines histoires ne sont pas disponibles';
	@override String get labelSeeAll => 'Voir tout';
	@override String get labelMyCollections => 'Mes collections';
	@override String get labelEditCollections => 'Modifier les collections';
	@override String get labelPrepareForTravelParentPin => 'Préparer le voyage · Code PIN parent';
	@override String get labelWaitingForAnAvailableCopy => 'En attente d\'une copie disponible';
	@override String get labelWaitingForTheHostToPickAMovie => 'En attendant que l\'hôte choisisse un film';
	@override String get labelThemeColour => 'Couleur du thème';
	@override String get labelDefault => 'Par défaut';
	@override String get labelSaved => 'Enregistré';
	@override String get labelCouldNotPlayThisTrack => 'Impossible de lire ce morceau.';
	@override String get labelNoApprovedTracksAvailableRightNow => 'Aucune piste approuvée disponible pour le moment.';
	@override String get labelSleepTimer => 'Minuterie de mise en veille';
	@override String get labelMusicAndStoriesPickedByAParent => 'Musique et histoires choisies par un parent';
	@override String get labelTravelMyDownloads => 'Voyages • Mes téléchargements';
	@override String get labelWaitingForAParent => 'En attendant un parent';
	@override String get labelAskAParent => 'Demandez à un parent';
	@override String get labelHomeStyle => 'Style de maison';
	@override String get labelAuto => 'Automatique';
	@override String get labelKids => 'Enfants';
	@override String get labelOlderKids => 'Enfants plus âgés';
	@override String get labelMyCompanion => 'Mon compagnon';
	@override String get labelReadFocusedTitlesAloud => 'Lire à haute voix des titres ciblés';
	@override String get labelHomeAvatarAccessory => 'Accessoire avatar maison';
	@override String get labelOutfit => 'Tenue';
	@override String get labelColour => 'Couleur';
	@override String get labelFamilyIntelligence => 'Renseignement familial';
	@override String get labelCheckAgeRatingsReviewTitlesAndSetContent => 'Vérifiez les catégories d\'âge, examinez les titres et définissez les limites de contenu';
	@override String get labelSensitiveContent => 'Contenu sensible';
	@override String get labelHidesMatchesInEnglishDescriptionsGenresAndAdvisories => 'Masque les correspondances dans les descriptions, genres et avis en anglais. Des étiquettes manquantes ou incomplètes peuvent manquer des scènes.';
	@override String get labelTravelDownloadAllowance => 'Indemnité de téléchargement de voyage';
	@override String get labelUsesReportedMediaSizesExistingDownloadsAreKept => 'Utilise les tailles de support signalées. Les téléchargements existants sont conservés.';
	@override String get labelNoLimit => 'Aucune limite';
	@override String get labelPlayTheNextEpisodeAutomatically => 'Lire automatiquement l\'épisode suivant';
	@override String get labelAlwaysOffInTheLast30MinutesBefore => 'Toujours éteint dans les 30 dernières minutes avant le coucher.';
	@override String get labelOnlyStartMoviesThatFitBeforeBedtime => 'Ne démarrez les films qui vous conviennent qu\'avant le coucher';
	@override String get labelUsesTheFullRuntimeMoviesWithoutARuntime => 'Utilise le runtime complet. Les films sans durée d\'exécution doivent être désactivés.';
	@override String get labelSaturdayAndSunday => 'Samedi et dimanche';
	@override String get labelUseDailyLimit => 'Utiliser la limite quotidienne';
	@override String get labelLearningHours => 'Heures d\'apprentissage';
	@override String get labelOnlyTitlesMarkedByAParentInKids => 'Seuls les titres marqués par un parent dans les profils Enfants peuvent être lus pendant ces heures. Sans aucun titre marqué, la lecture est bloquée.';
	@override String get labelLearningStarts => 'L\'apprentissage commence';
	@override String get labelLearningEnds => 'L\'apprentissage se termine';
	@override String get labelLearning => 'Apprentissage';
	@override String get labelReviewOnThisDevice => 'Avis sur cet appareil';
	@override String get labelAllowOnePlaybackStart => 'Autoriser un démarrage de lecture';
	@override String get labelApproveThisEpisode => 'Approuver cet épisode';
	@override String get labelAlwaysApproveAgeAndLibraryRulesStillApply => 'Toujours approuver • Les règles d\'âge et de bibliothèque s\'appliquent toujours';
	@override String get labelDeny => 'Refuser';
	@override String get labelNoLibraryTitlesOnHomeOpenAMovie => 'Aucun titre de bibliothèque sur Accueil. Ouvrez un film ou une émission et choisissez Profils enfants.';
	@override String get labelAParentRatingCanFillAMissingRating => 'Une note parentale peut combler une note manquante. Des règles plus strictes en matière d\'âge et de bibliothèque s\'appliquent toujours.';
	@override String get labelParentMinimumAge => 'Âge minimum des parents';
	@override String get labelNotSet => 'Non défini';
	@override String get labelNotAssessed => 'Non évalué';
	@override String get labelBlockThisTitle => 'Bloquer ce titre';
	@override String get labelConflictingTitleIdsCheckYourServerMatch => 'ID de titre en conflit · vérifiez la correspondance de votre serveur';
	@override String get labelBlocked => 'Bloqué';
	@override String get labelFamilyGuide => 'Guide famille';
	@override String get labelMovieNightCinemaIntro => 'Introduction au cinéma pour la soirée cinéma';
	@override String get labelShowTheTheatreWhileTheMovieLoads => 'Montrez le cinéma pendant le chargement du film.';
	@override String get labelWorldsLibraryCheck => 'Vérification de la bibliothèque du monde';
	@override String get labelAllAvailableLibrariesLoaded => 'Toutes les bibliothèques disponibles chargées.';
	@override String get labelCheckUsUkAndGermanCertificationsThroughTmdb => 'Vérifiez les certifications américaines, britanniques et allemandes via TMDB et recherchez des indices de contenu dans les descriptions Cinemeta. Vérifie les identifiants de titre de partage, pas les détails des enfants. Les avis sont enregistrés sur cet appareil.';
	@override String get labelCheckMoviesAndShowsOnHome => 'Vérifier des films et des émissions sur la page d\'accueil';
	@override String get labelCheckThisTitle => 'Vérifiez ce titre';
	@override String get labelOnlyVerifiedTitles => 'Uniquement les titres vérifiés';
	@override String get labelHideUncheckedTitlesAndConflictingRatingsUntilReviewed => 'Masquez les titres non cochés et les notes contradictoires jusqu\'à leur révision. Un âge connu est requis.';
	@override String get labelContentLimits => 'Limites de contenu';
	@override String get labelMaximumIntensityAllowed => 'Intensité maximale autorisée';
	@override String get labelUsesYourAssessmentsAndEnglishMetadataCluesUnlabelled => 'Utilise vos évaluations et les indices de métadonnées en anglais. Des scènes sans étiquette peuvent être manquées.';
	@override String get labelNeedsReview => 'Besoin d\'un examen';
	@override String get labelCheckedTitles => 'Titres vérifiés';
	@override String get labelPyjamas => 'Pyjamas';
	@override String get labelGoodnight => 'Bonne nuit';
	@override String get labelFinishThisEpisode => 'Terminez cet épisode';
	@override String get labelRemoveFromKidsRadio => 'Supprimer de la radio pour enfants';
	@override String get labelAddToKidsRadioRatingAndLibraryRules => 'Ajouter à Kids Radio • Les règles de classification et de bibliothèque s\'appliquent';
	@override String get labelRemoveFromAskAParent => 'Supprimer de Demander à un parent';
	@override String get labelShowTitleInAskAParent => 'Afficher le titre dans Demander à un parent';
	@override String get labelRemoveFromLearningHours => 'Supprimer des heures d\'apprentissage';
	@override String get labelAllowDuringLearningHours => 'Autoriser pendant les heures d\'apprentissage';
	@override String get labelRemoveFromParentPicks => 'Supprimer des sélections parentales';
	@override String get labelSendToParentPicks => 'Envoyer aux parents les choix';
	@override String get labelUnhide => 'Afficher';
	@override String get labelHide => 'Masquer';
	@override String get labelRemoveApproval => 'Supprimer l\'approbation';
	@override String get labelApprove => 'Approuver';
	@override String get labelApproveForAllLinkedKids => 'Approuver pour tous les enfants liés';
	@override String get labelParentPicks => 'Choix des parents';
	@override String get labelSpace => 'Espace';
	@override String get labelBecauseYouLove => 'Parce que tu aimes…';
	@override String get labelNewAdventures => 'Nouvelles aventures';
	@override String get labelCosyStories => 'Des histoires douillettes';
	@override String get labelMadeForYou => 'Fait pour vous';
	@override String get labelFastFun => 'Rapide et amusant';
	@override String get labelHeroes => 'Héros';
	@override String get labelFairyTales => 'Contes de fées';
	@override String get labelSingAlong => 'Chantez avec vous';
	@override String get labelRobots => 'Robots';
	@override String get labelDragons => 'Dragons';
	@override String get labelMysteries => 'Mystères';
	@override String get labelSports => 'Sport';
	@override String get labelPirates => 'Pirates';
	@override String get labelBedtime => 'L\'heure du coucher';
	@override String get labelTogether => 'Ensemble';
	@override String get labelCrown => 'Couronne';
	@override String get labelFlower => 'Fleur';
	@override String get labelStar => 'Étoile';
	@override String get labelHeadphones => 'Écouteurs';
	@override String get labelNone => 'Aucun';
	@override String get labelFox => 'Renard';
	@override String get labelBear => 'Ours';
	@override String get labelOwl => 'Chouette';
	@override String get labelPanda => 'Panda';
	@override String get labelCat => 'Chat';
	@override String get labelDog => 'Chien';
	@override String get labelScaryScenes => 'Scènes effrayantes';
	@override String get labelViolence => 'Violences';
	@override String get labelStrongLanguage => 'Langage fort';
	@override String get labelMatureThemes => 'Thèmes matures';
	@override String get labelFlashingLights => 'Feux clignotants';
	@override String get labelIntenseScenes => 'Scènes intenses';
	@override String get labelSexualContent => 'Contenu sexuel';
	@override String get labelAlcoholAndDrugs => 'Alcool et drogues';
	@override String get labelMild => 'Doux';
	@override String get labelModerate => 'Modéré';
	@override String get labelStrong => 'Fort';
	@override String get labelWatchRequest => 'Demande de visionnage';
	@override String get labelIncludingShortEpisodes => 'Y compris des épisodes courts';
	@override String get labelSpaceUnknown => 'Espace inconnu';
	@override String get labelUnrated => 'Non classé';
	@override String get labelConnectTmdbInDiscoverForCertifications => 'Connectez TMDB dans Discover pour les certifications.';
	@override String get labelMovie => 'Film';
	@override String welcomeName({required Object name}) => 'Bienvenue, ${name}';
	@override String turnName({required Object name}) => 'Le tour de ${name}';
	@override String passName({required Object name}) => 'Passer au ${name}';
	@override String chooseDevice({required Object name}) => 'Laissez ${name} choisir';
	@override String voteDevice({required Object name}) => 'Votez sur ${name}';
	@override String seatCount({required Object count}) => '${count} sièges sur 8 pourvus';
	@override String voterCount({required Object number, required Object total}) => 'Électeur ${number} sur ${total}';
	@override String movieCount({required Object number, required Object total}) => '${number} sur ${total}';
	@override String pointTotal({required Object score}) => '${score} points';
	@override String availableTime({required Object count}) => '${count} minutes disponibles';
	@override String minutesShort({required Object count}) => '${count} minutes';
	@override String minutesLeft({required Object count}) => '${count} minutes restantes';
	@override String hoursShort({required Object count}) => '${count} heures';
	@override String cinemaName({required Object name}) => 'Cinéma : ${name}';
	@override String becauseTitle({required Object name}) => 'Parce que tu as regardé ${name}';
	@override String addCollection({required Object name}) => 'Ajouter à ${name}';
	@override String removeCollection({required Object name}) => 'Supprimer du ${name}';
	@override String travelTitle({required Object count}) => 'Télécharger sélectionné (${count})';
	@override String travelQueue({required Object count}) => '${count} en file d\'attente';
	@override String travelMissing({required Object count}) => '${count} non mis en file d\'attente. Vérifiez les paramètres de connexion, de stockage et de téléchargement.';
	@override String spaceFree({required Object size}) => '${size} disponible';
	@override String spaceSelected({required Object size}) => '${size} sélectionnés';
	@override String checkingTitles({required Object number, required Object total}) => 'Vérification de ${number} sur ${total}';
	@override String checkedTitles({required Object count}) => '${count} vérifié';
	@override String failedTitles({required Object count}) => '${count} indisponible';
	@override String cannotOpen({required Object name}) => 'Impossible d\'ouvrir le ${name}.';
	@override String serverRating({required Object name}) => 'Serveur : ${name}';
	@override String parentRating({required Object name}) => 'Parent : ${name}';
	@override String contentClues({required Object name}) => 'Indices Cinemeta : ${name}';
	@override String titlesLoaded({required Object count}) => '${count} titres chargés';
	@override String continueShow({required Object season, required Object episode}) => 'Continuer S${season} E${episode}';
	@override String episodeNumber({required Object episode}) => 'E${episode}';
	@override String seasonEpisode({required Object season, required Object episode}) => 'S${season} E${episode}';
	@override String get labelEmotionalDistress => 'Détresse émotionnelle';
	@override String get labelRooftops => 'Toits';
	@override String get labelMoonrise => 'Lever de lune';
	@override String get labelSunlitCoast => 'Côte ensoleillée';
	@override String get labelAfterglow => 'Rémanence';
}

// Path: appIcon.names
class _Translations$appIcon$names$fr extends Translations$appIcon$names$en {
	_Translations$appIcon$names$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get midnight => 'Minuit';
	@override String get ember => 'Braise';
	@override String get paper => 'Papier';
	@override String get oled => 'OLED';
	@override String get line => 'Ligne';
	@override String get ocean => 'Océan';
	@override String get ultraviolet => 'Ultra-violet';
	@override String get matcha => 'Matcha';
	@override String get sunset => 'Coucher de soleil';
	@override String get gold => 'Or';
	@override String get titanium => 'Titane';
	@override String get glass => 'Verre';
	@override String get crt => 'CRT';
	@override String get vhs => 'VHS';
	@override String get synthwave => 'Synthwave';
	@override String get pixel => 'Pixels';
	@override String get neon => 'Néon';
	@override String get sticker => 'Autocollant';
	@override String get ticket => 'Billet';
	@override String get pop => 'Pop';
	@override String get strata => 'Strates';
	@override String get facet => 'Facette';
	@override String get tilde => 'Tilde';
}

// Path: common.ratingSource
class _Translations$common$ratingSource$fr extends Translations$common$ratingSource$en {
	_Translations$common$ratingSource$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get critic => 'Critiques';
	@override String get audience => 'Public';
	@override String get imdb => 'IMDb';
	@override String get tmdb => 'TMDB';
	@override String get rottenTomatoes => 'Rotten Tomatoes';
	@override String get simkl => 'Simkl';
	@override String get mal => 'MyAnimeList';
	@override String get anilist => 'AniList';
	@override String get trakt => 'Trakt';
	@override String get rottenTomatoesCritic => 'Critiques Rotten Tomatoes';
	@override String get rottenTomatoesAudience => 'Public Rotten Tomatoes';
	@override String get metacritic => 'Metacritic';
	@override String get letterboxd => 'Letterboxd';
}

// Path: common.mediaKind
class _Translations$common$mediaKind$fr extends Translations$common$mediaKind$en {
	_Translations$common$mediaKind$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get movie => 'Film';
	@override String get show => 'Série';
	@override String get season => 'Saison';
	@override String get episode => 'Épisode';
	@override String get artist => 'Artiste';
	@override String get album => 'Album';
	@override String get track => 'Titre';
	@override String get collection => 'Collection';
	@override String get playlist => 'Playlist';
	@override String get clip => 'Clip';
	@override String get photo => 'Photo';
	@override String get folder => 'Dossier';
}

// Path: supporter.errors
class _Translations$supporter$errors$fr extends Translations$supporter$errors$en {
	_Translations$supporter$errors$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get storeUnavailable => 'Les achats ne sont pas disponibles. Vérifiez que vous êtes connecté à la boutique et que les achats sont autorisés sur cet appareil.';
	@override String get productNotFound => 'L\'achat Supporter n\'est pas disponible dans votre magasin pour le moment.';
	@override String get productQueryFailed => 'Impossible de charger le prix. Vérifiez votre connexion et réessayez.';
	@override String get purchaseFailed => 'L\'achat n\'a pas abouti. Essayer à nouveau.';
	@override String get restoreFailed => 'Impossible de joindre le magasin pour restaurer votre achat. Essayer à nouveau.';
	@override String get nothingToRestore => 'Aucun achat Supporter n\'a été trouvé pour ce compte de magasin.';
}

// Path: themeEditor.slots
class _Translations$themeEditor$slots$fr extends Translations$themeEditor$slots$en {
	_Translations$themeEditor$slots$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get bg => 'Contexte';
	@override String get surface => 'Surface';
	@override String get outline => 'Aperçu';
	@override String get text => 'Texte';
	@override String get textMuted => 'Texte secondaire';
	@override String get accent => 'Accent';
}

// Path: themeEditor.contrast
class _Translations$themeEditor$contrast$fr extends Translations$themeEditor$contrast$en {
	_Translations$themeEditor$contrast$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get textOnBg => 'Texte en arrière-plan';
	@override String get textOnSurface => 'Texte sur la surface';
	@override String get textMutedOnBg => 'Texte secondaire en arrière-plan';
	@override String get textMutedOnSurface => 'Texte secondaire sur la surface';
	@override String get accentOnBg => 'Accent sur l\'arrière-plan';
	@override String get accentOnSurface => 'Accent sur la surface';
	@override String get labelOnAccent => 'Etiquette du bouton sur l\'accent';
}

// Path: hotkeys.actions
class _Translations$hotkeys$actions$fr extends Translations$hotkeys$actions$en {
	_Translations$hotkeys$actions$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get playPause => 'Lecture/Pause';
	@override String get volumeUp => 'Augmenter le volume';
	@override String get volumeDown => 'Baisser le volume';
	@override String seekForward({required Object seconds}) => 'Avancer (${seconds}s)';
	@override String seekBackward({required Object seconds}) => 'Reculer (${seconds}s)';
	@override String get fullscreenToggle => 'Basculer en mode plein écran';
	@override String get muteToggle => 'Activer/désactiver le mode silencieux';
	@override String get subtitleToggle => 'Activer/désactiver les sous-titres';
	@override String get audioTrackNext => 'Piste audio suivante';
	@override String get subtitleTrackNext => 'Piste de sous-titres suivante';
	@override String get chapterNext => 'Chapitre suivant';
	@override String get chapterPrevious => 'Chapitre précédent';
	@override String get episodeNext => 'Épisode suivant';
	@override String get episodePrevious => 'Épisode précédent';
	@override String get speedIncrease => 'Augmenter la vitesse';
	@override String get speedDecrease => 'Réduire la vitesse';
	@override String get speedReset => 'Réinitialiser la vitesse';
	@override String get zoomIn => 'Zoom avant';
	@override String get zoomOut => 'Zoom arrière';
	@override String get zoomReset => 'Réinitialiser le zoom';
	@override String get subSeekNext => 'Rechercher le sous-titre suivant';
	@override String get subSeekPrev => 'Rechercher le sous-titre précédent';
	@override String get shaderToggle => 'Activer/désactiver les shaders';
	@override String get skipMarker => 'Passer l\'intro/le générique';
	@override String get screenshot => 'Prendre une capture d\'écran';
}

// Path: videoControls.pipErrors
class _Translations$videoControls$pipErrors$fr extends Translations$videoControls$pipErrors$en {
	_Translations$videoControls$pipErrors$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get androidVersion => 'Nécessite Android 8.0 ou plus récent';
	@override String get iosVersion => 'Nécessite iOS 15.0 ou plus récent';
	@override String get permissionDisabled => 'Le mode image dans l’image est désactivé. Activez-le dans les paramètres système.';
	@override String get notSupported => 'Cet appareil ne prend pas en charge le mode image dans l\'image';
	@override String get voSwitchFailed => 'Échec du changement de sortie vidéo pour l\'image dans l\'image';
	@override String get failed => 'Échec du démarrage du mode image dans l\'image';
	@override String get prepareFailed => 'Impossible de préparer le mode image dans l\'image';
	@override String unknown({required Object error}) => 'Une erreur s\'est produite : ${error}';
}

// Path: accountPreferences.groups
class _Translations$accountPreferences$groups$fr extends Translations$accountPreferences$groups$en {
	_Translations$accountPreferences$groups$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get audioAndSubtitles => 'Audio et sous-titres';
	@override String get libraryDisplay => 'Bibliothèque';
	@override String get personalMedia => 'Médias personnels';
}

// Path: accountPreferences.subtitleModes
class _Translations$accountPreferences$subtitleModes$fr extends Translations$accountPreferences$subtitleModes$en {
	_Translations$accountPreferences$subtitleModes$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get none => 'Sélection manuelle';
	@override String get noneDescription => 'Ne jamais activer les sous-titres automatiquement.';
	@override String get defaultMode => 'Suivre les indicateurs des pistes';
	@override String get defaultModeDescription => 'Utiliser les indicateurs par défaut et forcés enregistrés sur chaque piste de sous-titres.';
	@override String get always => 'Toujours activé';
	@override String get alwaysDescription => 'Activer une piste de sous-titres dans la langue préférée lorsqu\'elle existe.';
	@override String get onlyForced => 'Sous-titres forcés uniquement';
	@override String get onlyForcedDescription => 'Charger uniquement les pistes marquées comme forcées.';
	@override String get smart => 'Avec l\'audio en langue étrangère';
	@override String get smartDescription => 'Activer les sous-titres uniquement lorsque l\'audio est dans une autre langue.';
}

// Path: accountPreferences.subtitleAccessibilityOptions
class _Translations$accountPreferences$subtitleAccessibilityOptions$fr extends Translations$accountPreferences$subtitleAccessibilityOptions$en {
	_Translations$accountPreferences$subtitleAccessibilityOptions$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get preferNonSdh => 'Préférer les sous-titres non SDH';
	@override String get preferSdh => 'Préférer les sous-titres SDH';
	@override String get onlySdh => 'Sous-titres SDH uniquement';
	@override String get onlyNonSdh => 'Sous-titres non SDH uniquement';
}

// Path: accountPreferences.forcedSubtitleOptions
class _Translations$accountPreferences$forcedSubtitleOptions$fr extends Translations$accountPreferences$forcedSubtitleOptions$en {
	_Translations$accountPreferences$forcedSubtitleOptions$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get preferNonForced => 'Préférer les sous-titres non forcés';
	@override String get preferForced => 'Préférer les sous-titres forcés';
	@override String get onlyForced => 'Sous-titres forcés uniquement';
	@override String get onlyNonForced => 'Sous-titres non forcés uniquement';
}

// Path: accountPreferences.watchedIndicatorOptions
class _Translations$accountPreferences$watchedIndicatorOptions$fr extends Translations$accountPreferences$watchedIndicatorOptions$en {
	_Translations$accountPreferences$watchedIndicatorOptions$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get none => 'Jamais';
	@override String get moviesAndShows => 'Films et séries TV';
	@override String get movies => 'Films uniquement';
	@override String get shows => 'Séries TV uniquement';
}

// Path: accountPreferences.mediaReviewsOptions
class _Translations$accountPreferences$mediaReviewsOptions$fr extends Translations$accountPreferences$mediaReviewsOptions$en {
	_Translations$accountPreferences$mediaReviewsOptions$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get usersAndCritics => 'Utilisateurs et critiques';
	@override String get usersOnly => 'Utilisateurs uniquement';
	@override String get criticsOnly => 'Critiques uniquement';
	@override String get nobody => 'Masquées';
}

// Path: discover.person
class _Translations$discover$person$fr extends Translations$discover$person$en {
	_Translations$discover$person$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get born => 'Né';
	@override String get died => 'Décédé';
	@override String get birthplace => 'Lieu de naissance';
	@override String dateWithAge({required Object date, required Object age}) => '${date} (âge ${age})';
	@override String dateWithAgeAtDeath({required Object date, required Object age}) => '${date} (${age} vieilli)';
}

// Path: libraries.tabs
class _Translations$libraries$tabs$fr extends Translations$libraries$tabs$en {
	_Translations$libraries$tabs$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get recommended => 'Recommandé';
	@override String get browse => 'Parcourir';
	@override String get collections => 'Collections';
	@override String get playlists => 'Playlists';
}

// Path: libraries.groupings
class _Translations$libraries$groupings$fr extends Translations$libraries$groupings$en {
	_Translations$libraries$groupings$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Regroupement';
	@override String get all => 'Tous';
	@override String get movies => 'Films';
	@override String get shows => 'Séries TV';
	@override String get seasons => 'Saisons';
	@override String get episodes => 'Épisodes';
	@override String get artists => 'Artistes';
	@override String get albums => 'Albums';
	@override String get tracks => 'Titres';
	@override String get folders => 'Dossiers';
}

// Path: libraries.filterCategories
class _Translations$libraries$filterCategories$fr extends Translations$libraries$filterCategories$en {
	_Translations$libraries$filterCategories$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get genre => 'Genre';
	@override String get year => 'Année';
	@override String get contentRating => 'Classification';
	@override String get tag => 'Étiquette';
	@override String get unwatched => 'Non vus';
	@override String get unplayed => 'Non lus';
	@override String get favorites => 'Favoris';
	@override String get filePath => 'Chemin du fichier';
}

// Path: libraries.sortLabels
class _Translations$libraries$sortLabels$fr extends Translations$libraries$sortLabels$en {
	_Translations$libraries$sortLabels$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Titre';
	@override String get dateAdded => 'Date d\'ajout';
	@override String get releaseDate => 'Date de sortie';
	@override String get rating => 'Note';
	@override String get communityRating => 'Note communautaire';
	@override String get criticRating => 'Note critique';
	@override String get userRating => 'Note utilisateur';
	@override String get datePlayed => 'Date de lecture';
	@override String get playCount => 'Lectures';
	@override String get productionYear => 'Année de production';
	@override String get runtime => 'Durée';
	@override String get officialRating => 'Classification officielle';
	@override String get premiereDate => 'Date de première';
	@override String get startDate => 'Date de début';
	@override String get airTime => 'Heure de diffusion';
	@override String get studio => 'Studio';
	@override String get random => 'Aléatoire';
	@override String get dateShared => 'Date de partage';
	@override String get latestEpisodeAirDate => 'Dernière date de diffusion';
	@override String get lastEpisodeDateAdded => 'Date d\'ajout du dernier épisode';
	@override String get dateDownloaded => 'Date de téléchargement';
	@override String get size => 'Taille';
	@override String get library => 'Bibliothèque';
}

// Path: libraries.advancedFilters
class _Translations$libraries$advancedFilters$fr extends Translations$libraries$advancedFilters$en {
	_Translations$libraries$advancedFilters$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get include => 'Inclure';
	@override String get exclude => 'Exclure';
	@override String get any => 'N\'importe lequel';
	@override String get yes => 'Oui';
	@override String get no => 'Non';
	@override String not({required Object value}) => 'Pas ${value}';
	@override String valueCount({required Object count}) => '${count} sélectionné';
	@override String valueCountExcluded({required Object count}) => '${count} exclu';
	@override String get searchValues => 'Rechercher des valeurs';
	@override String get noValues => 'Aucune valeur';
	@override String get matchContains => 'Contient';
	@override String get matchNotContains => 'Ne contient pas';
	@override String get matchIs => 'Est-ce';
	@override String get matchIsNot => 'N\'est-ce pas';
	@override String get matchBeginsWith => 'Commence par';
	@override String get matchEndsWith => 'Se termine par';
	@override String get textHint => 'Tapez pour correspondre';
	@override String get from => 'De';
	@override String get to => 'À';
	@override String range({required Object from, required Object to}) => '${from} à ${to}';
	@override String atLeast({required Object value}) => '${value} et plus';
	@override String atMost({required Object value}) => 'Jusqu\'à ${value}';
	@override String dateLastDays({required Object count}) => 'Derniers jours ${count}';
	@override String get dateLastYear => 'Année passée';
	@override String dateOlderThanDays({required Object count}) => 'Plus ancien que ${count} jours';
	@override String get dateOlderThanYear => 'Plus d\'un an';
}

// Path: explore.rows
class _Translations$explore$rows$fr extends Translations$explore$rows$en {
	_Translations$explore$rows$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get watchlist => 'Liste de suivi';
	@override String get recommendedMovies => 'Films recommandés';
	@override String get recommendedShows => 'Séries recommandées';
	@override String get trendingMovies => 'Films tendance';
	@override String get trendingShows => 'Séries tendance';
	@override String get popularMovies => 'Films populaires';
	@override String get popularShows => 'Séries populaires';
	@override String get trendingAnime => 'Animes tendance';
	@override String get suggestedAnime => 'Animes suggérés';
	@override String get airingAnime => 'Meilleurs animes en diffusion';
	@override String get popularAnime => 'Animes les plus populaires';
	@override String get trending => 'Tendances';
	@override String get comingSoon => 'Prochainement';
	@override String get upcomingMovies => 'Films à venir';
	@override String get upcomingShows => 'Séries à venir';
}

// Path: explore.status
class _Translations$explore$status$fr extends Translations$explore$status$en {
	_Translations$explore$status$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get airing => 'En cours';
	@override String get ended => 'Terminé';
	@override String get canceled => 'Annulé';
	@override String get upcoming => 'À venir';
}

// Path: explore.badge
class _Translations$explore$badge$fr extends Translations$explore$badge$en {
	_Translations$explore$badge$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String rankPopular({required Object n}) => '#${n} populaire';
	@override String rankAiring({required Object n}) => '#${n} en diffusion';
	@override String rankRated({required Object n}) => '#${n} mieux noté';
	@override String rankTrending({required Object n}) => '#${n} tendance';
	@override String rankSeasonal({required Object n, required Object season}) => '#${n} de ${season}';
	@override String watchingNow({required Object n}) => '${n} regardent';
	@override String get available => 'Disponible';
	@override String get partiallyAvailable => 'Partiellement disponible';
	@override String get availableIn4k => '4K disponible';
	@override String get requested => 'Demandé';
	@override String get pendingApproval => 'En attente d\'approbation';
	@override String get processing => 'En cours de traitement';
	@override String get declined => 'Refusé';
	@override String get requestFailed => 'Échec de la demande';
	@override String get requested4k => '4K demandé';
	@override String seasonsAvailable({required Object available, required Object total}) => '${available}/${total} saisons';
	@override String nextEpisodeIn({required Object episode, required Object duration}) => 'Ép ${episode} dans ${duration}';
	@override String nextAiringIn({required Object duration}) => 'Prochain dans ${duration}';
	@override String episodesShort({required Object n}) => '${n} ép';
	@override String minutesPerEpisode({required Object n}) => '${n} min/ép';
	@override String get adult => '18+';
}

// Path: explore.stats
class _Translations$explore$stats$fr extends Translations$explore$stats$en {
	_Translations$explore$stats$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String listed({required Object n}) => '${n} répertoriés';
	@override String viewersDay({required Object n}) => '${n} vus aujourd\'hui';
	@override String viewersWeek({required Object n}) => '${n} vus cette semaine';
	@override String viewersMonth({required Object n}) => '${n} vus ce mois-ci';
	@override String viewersYear({required Object n}) => '${n} vus cette année';
	@override String viewersAllTime({required Object n}) => '${n} spectateurs';
	@override String planning({required Object n}) => '${n} prévoient de le regarder';
	@override String favorited({required Object n}) => '${n} favoris';
	@override String dropRate({required Object percent}) => '${percent} l\'ont abandonné';
	@override String comments({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: '${n} commentaire',
		other: '${n} commentaires',
	);
	@override String votes({required Object n}) => '${n} votes';
	@override String watching({required Object n}) => '${n} le regardent';
	@override String completed({required Object n}) => '${n} l\'ont terminé';
	@override String onHold({required Object n}) => '${n} en pause';
	@override String dropped({required Object n}) => '${n} ont abandonné';
}

// Path: explore.season
class _Translations$explore$season$fr extends Translations$explore$season$en {
	_Translations$explore$season$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get winter => 'Hiver';
	@override String get spring => 'Printemps';
	@override String get summer => 'Été';
	@override String get fall => 'Automne';
	@override String withYear({required Object season, required Object year}) => '${season} ${year}';
}

// Path: explore.format
class _Translations$explore$format$fr extends Translations$explore$format$en {
	_Translations$explore$format$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get tv => 'TV';
	@override String get tvShort => 'Court TV';
	@override String get movie => 'Film';
	@override String get special => 'Spécial';
	@override String get ova => 'OVA';
	@override String get ona => 'ONA';
	@override String get music => 'Musique';
	@override String get other => 'Autre';
}

// Path: explore.sourceMaterial
class _Translations$explore$sourceMaterial$fr extends Translations$explore$sourceMaterial$en {
	_Translations$explore$sourceMaterial$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get original => 'Original';
	@override String get manga => 'Manga';
	@override String get lightNovel => 'Light novel';
	@override String get novel => 'Roman';
	@override String get visualNovel => 'Visual novel';
	@override String get game => 'Jeu';
	@override String get webComic => 'Webcomic';
	@override String get musicRelease => 'Musique';
	@override String get otherMedia => 'Autre';
}

// Path: explore.creditRole
class _Translations$explore$creditRole$fr extends Translations$explore$creditRole$en {
	_Translations$explore$creditRole$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get actor => 'Acteur';
	@override String get director => 'Réalisateur';
	@override String get writer => 'Scénariste';
	@override String get producer => 'Producteur';
	@override String get creator => 'Créateur';
	@override String get composer => 'Compositeur';
}

// Path: explore.relation
class _Translations$explore$relation$fr extends Translations$explore$relation$en {
	_Translations$explore$relation$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get prequel => 'Préquelle';
	@override String get sequel => 'Suite';
	@override String get sideStory => 'Histoire parallèle';
	@override String get spinOff => 'Spin-off';
	@override String get alternativeVersion => 'Version alternative';
	@override String get summary => 'Résumé';
	@override String get parentStory => 'Histoire principale';
	@override String get adaptation => 'Adaptation';
	@override String get other => 'Lié';
}

// Path: explore.detail
class _Translations$explore$detail$fr extends Translations$explore$detail$en {
	_Translations$explore$detail$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get originalTitle => 'Titre original';
	@override String get alsoKnownAs => 'Également connu sous';
	@override String get studios => 'Studios';
	@override String get country => 'Pays';
	@override String get language => 'Langue';
	@override String get released => 'Sorti';
	@override String get physicalRelease => 'En disque';
	@override String get ended => 'Terminé';
	@override String addedOn({required Object date}) => 'Ajouté le ${date}';
	@override String get yourRating => 'Votre note';
	@override String get budget => 'Budget';
	@override String get revenue => 'Box-office';
	@override String get contentAdvisory => 'Recommandation d\'âge';
	@override String get tags => 'Étiquettes';
	@override String get revealSpoilerTags => 'Afficher les tags spoiler';
	@override String get links => 'Liens';
	@override String get watchOn => 'Regarder sur';
	@override String get watchTrailer => 'Regarder la bande-annonce';
	@override String openOn({required Object site}) => 'Ouvrir sur ${site}';
	@override String get crew => 'Équipe';
	@override String get ratings => 'Notes';
	@override String get schedule => 'Programme';
	@override String recommendedByUsers({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: 'Recommandé par ${n} utilisateur',
		other: 'Recommandé par ${n} utilisateurs',
	);
	@override String recommendedBy({required Object who}) => 'Recommandé par ${who}';
	@override String favoritedBy({required Object who}) => 'Ajouté aux favoris par ${who}';
	@override String unairedEpisodes({required Object n}) => '${n} pas encore diffusés';
	@override String recommendedByPercent({required Object percent}) => 'Recommandé par ${percent} des spectateurs';
	@override String get relatedTitles => 'Titres liés';
	@override String get background => 'Contexte';
}

// Path: liveTv.recordSettings
class _Translations$liveTv$recordSettings$fr extends Translations$liveTv$recordSettings$en {
	_Translations$liveTv$recordSettings$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get startEarly => 'Démarrer en avance (secondes)';
	@override String get endLate => 'Terminer en retard (secondes)';
	@override String get newOnly => 'Uniquement les nouveaux épisodes';
	@override String get anyChannel => 'Enregistrer sur n’importe quelle chaîne';
	@override String get anyTime => 'Enregistrer à n’importe quelle heure';
	@override String get skipInLibrary => 'Ignorer les épisodes déjà présents dans la bibliothèque';
	@override String get keepUpTo => 'Épisodes à conserver';
	@override String get keepUpToHint => '0 conserve tous les épisodes';
}

// Path: music.discography
class _Translations$music$discography$fr extends Translations$music$discography$en {
	_Translations$music$discography$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get singlesAndEps => 'Singles et EP';
	@override String get live => 'Live';
	@override String get compilations => 'Compilations';
}

// Path: watchTogether.notices
class _Translations$watchTogether$notices$fr extends Translations$watchTogether$notices$en {
	_Translations$watchTogether$notices$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String pressedPlay({required Object name}) => '${name} a appuyé sur la lecture';
	@override String get playbackStarted => 'La lecture a commencé';
	@override String paused({required Object name}) => '${name} a mis en pause';
	@override String get playbackPaused => 'Lecture interrompue';
	@override String jumpedTo({required Object name, required Object position}) => '${name} est passé à ${position}';
	@override String roomJumpedTo({required Object position}) => 'Passé à ${position}';
	@override String changedSpeed({required Object name, required Object speed}) => '${name} a réglé la vitesse sur ${speed}';
	@override String speedChanged({required Object speed}) => 'Vitesse réglée sur ${speed}';
	@override String startedMedia({required Object name, required Object title}) => '${name} a démarré ${title}';
	@override String mediaStarted({required Object title}) => 'Lecture en cours de ${title}';
	@override String stoppedMedia({required Object name}) => '${name} a arrêté la vidéo';
	@override String get mediaStopped => 'La vidéo s\'est arrêtée';
	@override String waitingFor({required Object name}) => 'En attente de ${name}...';
	@override String get waitingForSomeone => 'En attendant que quelqu\'un me rattrape...';
	@override String get finished => 'Terminé';
	@override String hostChangedTo({required Object name}) => '${name} est maintenant l’hôte';
	@override String get youAreNowHost => 'Vous êtes maintenant l’hôte';
	@override String joined({required Object name}) => '${name} a rejoint';
	@override String left({required Object name}) => '${name} est parti';
	@override String get controlRefused => 'Seul l\'hôte peut contrôler la lecture';
	@override String get searchFailed => 'Certains serveurs n\'ont pas pu être recherchés pour la vidéo de la salle';
	@override String get playBlocked => 'Appuyez sur play pour commencer';
	@override String get shareFailed => 'Impossible de partager cette vidéo avec le salon';
	@override String get notShared => 'Les vidéos téléchargées ne sont pas partagées avec le salon';
	@override String get openFailed => 'Impossible d\'ouvrir la vidéo de la salle';
}

// Path: watchTogether.ended
class _Translations$watchTogether$ended$fr extends Translations$watchTogether$ended$en {
	_Translations$watchTogether$ended$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get ended => 'L\'hôte a fermé la salle';
	@override String get kicked => 'Vous avez été expulsé de la pièce';
	@override String get expired => 'La chambre a expiré';
	@override String get replaced => 'Vous avez rejoint cette salle sur un autre appareil';
	@override String get lost => 'Perdu la connexion avec la pièce';
}

// Path: watchTogether.errors
class _Translations$watchTogether$errors$fr extends Translations$watchTogether$errors$en {
	_Translations$watchTogether$errors$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get invalidCode => 'Ce n\'est pas un code de chambre. Les codes comportent 6 lettres et chiffres, sans 0, 1, I, L ou O.';
	@override String get roomNotFound => 'Aucune pièce n\'a ce code. C’est peut-être terminé.';
	@override String get roomFull => 'Cette salle est pleine.';
	@override String get roomLocked => 'L\'hôte a verrouillé cette pièce.';
	@override String get relayFull => 'Watch Together est occupé en ce moment. Réessayez plus tard.';
	@override String get unreachable => 'Impossible d\'atteindre le relais Watch Together. Vérifiez votre connexion.';
	@override String get rateLimited => 'Trop de tentatives. Attendez un moment et réessayez.';
	@override String get clientBlocked => 'Cette version de Luroka ne peut pas utiliser le relais. Mettez à jour l\'application.';
	@override String get forbidden => 'Seul l\'hôte peut le faire.';
	@override String get notInRoom => 'Vous n\'êtes pas dans une pièce.';
	@override String get alreadyInRoom => 'Vous êtes déjà dans une pièce.';
	@override String get resumeFailed => 'Impossible de rejoindre la salle.';
	@override String get unsupported => 'Le relais ne prend pas en charge cela.';
	@override String get generic => 'Quelque chose s\'est mal passé. Essayer à nouveau.';
}

// Path: downloads.backgroundWarning
class _Translations$downloads$backgroundWarning$fr extends Translations$downloads$backgroundWarning$en {
	_Translations$downloads$backgroundWarning$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get bannerBlocked => 'Les téléchargements s’arrêteront lorsque vous quitterez l’application';
	@override String get bannerDegraded => 'Les téléchargements en arrière-plan peuvent être limités';
	@override String get bannerAction => 'Détails';
	@override String get sheetTitle => 'Les téléchargements en arrière-plan sont bloqués';
	@override String get sheetTitleDegraded => 'Les téléchargements en arrière-plan peuvent être limités';
	@override String get sheetIntro => 'Android empêche Luroka de télécharger de façon fiable en arrière-plan.';
	@override String get sheetIntroDegraded => 'Votre appareil limite les moments où Luroka peut télécharger en arrière-plan.';
	@override String get reasonBackgroundRestricted => 'L’utilisation de Luroka en arrière-plan est restreinte. Dans les paramètres de batterie ou d’utilisation en arrière-plan, sélectionnez « Sans restriction ».';
	@override String get reasonStandbyRestricted => 'Android a placé Luroka en veille restreinte. Réglez l’utilisation de la batterie sur « Sans restriction ».';
	@override String get reasonDownloadChannelBlocked => 'Les notifications de téléchargement sont désactivées. La progression et les commandes peuvent donc être indisponibles.';
	@override String get reasonNotificationsDisabled => 'Les notifications sont désactivées. Sur Android 13 ou version ultérieure, elles sont nécessaires pour les longs téléchargements en arrière-plan.';
	@override String get reasonDataSaver => 'L’Économiseur de données est activé et bloque les téléchargements en arrière-plan via les données mobiles. Ils devraient toujours fonctionner en Wi-Fi.';
	@override String get reasonOemUnknown => 'Les téléchargements se sont arrêtés plusieurs fois lorsque Luroka était en arrière-plan. Vérifiez les paramètres de batterie ou d’utilisation en arrière-plan de Luroka.';
	@override String get openSettings => 'Ouvrir les paramètres';
	@override String get stillNotWorking => 'Aide spécifique à l’appareil';
	@override String get stillNotWorkingDescription => 'Consultez les étapes adaptées à votre appareil ou, si le problème persiste, envoyez un journal depuis Paramètres › Voir les journaux.';
	@override String get dialogTitle => 'Les téléchargements risquent de ne pas aboutir';
	@override String get dialogDownloadAnyway => 'Télécharger quand même';
	@override String get dialogFixFirst => 'Corriger d’abord';
	@override String get statusTile => 'Téléchargements en arrière-plan';
	@override String get statusOk => 'Exécution en arrière-plan autorisée';
	@override String get statusBlocked => 'Bloqués par les paramètres système';
	@override String get statusDegraded => 'Limités par les paramètres système';
	@override String get statusUnknown => 'Pas encore vérifié';
	@override String get settingsUnavailable => 'Impossible d’ouvrir les paramètres système sur cet appareil';
	@override String get linkUnavailable => 'Impossible d’ouvrir dontkillmyapp.com sur cet appareil';
}

// Path: downloads.groupings
class _Translations$downloads$groupings$fr extends Translations$downloads$groupings$en {
	_Translations$downloads$groupings$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get library => 'Bibliothèque';
	@override String get collections => 'Collections';
}

// Path: companionRemote.session
class _Translations$companionRemote$session$fr extends Translations$companionRemote$session$en {
	_Translations$companionRemote$session$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get startingServer => 'Démarrage du serveur de télécommande…';
	@override String get hostAddress => 'Adresse de l’hôte';
	@override String get connected => 'Connecté';
	@override String get serverRunning => 'Serveur de télécommande actif';
	@override String get serverStopped => 'Serveur de télécommande arrêté';
	@override String get serverRunningDescription => 'Les appareils mobiles de votre réseau peuvent se connecter à cette application';
	@override String get serverStoppedDescription => 'Démarrez le serveur pour permettre aux appareils mobiles de se connecter';
	@override String get usePhoneToControl => 'Utilisez votre appareil mobile pour contrôler cette application';
	@override String get startServer => 'Démarrer le serveur';
	@override String get stopServer => 'Arrêter le serveur';
	@override String get minimize => 'Réduire';
	@override String get manualAddressHint => 'Adresse de connexion manuelle :';
}

// Path: companionRemote.pairing
class _Translations$companionRemote$pairing$fr extends Translations$companionRemote$pairing$en {
	_Translations$companionRemote$pairing$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get discoveryDescription => 'Les appareils Luroka avec le même compte Plex apparaissent ici';
	@override String get hostAddressHint => '192.168.1.100:48632';
	@override String get connecting => 'Connexion...';
	@override String get searchingForDevices => 'Recherche d\'appareils...';
	@override String get noDevicesFound => 'Aucun appareil trouvé sur votre réseau';
	@override String get noDevicesHint => 'Ouvrez Luroka sur votre ordinateur et utilisez le même réseau Wi-Fi';
	@override String get availableDevices => 'Appareils disponibles';
	@override String get manualConnection => 'Connexion manuelle';
	@override String get cryptoInitFailed => 'Impossible de démarrer la connexion sécurisée. Connectez-vous d\'abord à Plex.';
	@override String get validationHostRequired => 'Veuillez saisir l’adresse de l’hôte';
	@override String get validationHostFormat => 'Le format doit être IP:port (p. ex. 192.168.1.100:48632)';
	@override String get connectionTimedOut => 'Délai de connexion dépassé. Utilisez le même réseau sur les deux appareils.';
	@override String get sessionNotFound => 'Appareil introuvable. Assurez-vous que Luroka fonctionne sur l\'hôte.';
	@override String get authFailed => 'Échec de l\'authentification. Les deux appareils doivent utiliser le même compte Plex.';
	@override String failedToConnect({required Object error}) => 'Échec de la connexion : ${error}';
}

// Path: companionRemote.remote
class _Translations$companionRemote$remote$fr extends Translations$companionRemote$remote$en {
	_Translations$companionRemote$remote$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get disconnectConfirm => 'Voulez-vous vous déconnecter de la session distante ?';
	@override String get reconnecting => 'Reconnexion...';
	@override String attemptOf({required Object current}) => 'Tentative ${current} sur 5';
	@override String get retryNow => 'Réessayer maintenant';
	@override String get tabRemote => 'Télécommande';
	@override String get tabPlay => 'Lecture';
	@override String get tabMore => 'Plus';
	@override String get menu => 'Menu';
	@override String get tabNavigation => 'Navigation par onglets';
	@override String get tabDiscover => 'Découvrir';
	@override String get tabLibraries => 'Bibliothèques';
	@override String get tabSearch => 'Rechercher';
	@override String get tabDownloads => 'Téléchargements';
	@override String get tabSettings => 'Paramètres';
	@override String get previous => 'Précédent';
	@override String get playPause => 'Lecture/Pause';
	@override String get next => 'Suivant';
	@override String get seekBack => 'Reculer';
	@override String get stop => 'Arrêter';
	@override String get seekForward => 'Avancer';
	@override String get volume => 'Volume';
	@override String get volumeDown => 'Baisser';
	@override String get volumeUp => 'Augmenter';
	@override String get fullscreen => 'Plein écran';
	@override String get subtitles => 'Sous-titres';
	@override String get audio => 'Audio';
	@override String get searchHint => 'Rechercher sur l’ordinateur…';
}

// Path: companionRemote.errors
class _Translations$companionRemote$errors$fr extends Translations$companionRemote$errors$en {
	_Translations$companionRemote$errors$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get noNetworkInterface => 'Aucune interface réseau trouvée';
	@override String get authenticationFailed => 'Échec de l’authentification';
	@override String serverStartFailed({required Object error}) => 'Impossible de démarrer le serveur de télécommande : ${error}';
	@override String commandFailed({required Object error}) => 'Impossible d’envoyer la commande à distance : ${error}';
	@override String get joinTimedOut => 'Délai dépassé lors de la connexion à la session';
	@override String get failedToConnectAnyAddress => 'Impossible de se connecter à une adresse';
	@override String connectionLostAfterAttempts({required Object attempts}) => 'Connexion perdue après ${attempts} tentatives';
	@override String get connectionLost => 'Connexion perdue';
}

// Path: services.names
class _Translations$services$names$fr extends Translations$services$names$en {
	_Translations$services$names$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get mal => 'MyAnimeList';
	@override String get anilist => 'AniList';
	@override String get simkl => 'Simkl';
	@override String get seerr => 'Seerr';
	@override String get mdblist => 'MDBList';
}

// Path: services.simklReconnect
class _Translations$services$simklReconnect$fr extends Translations$services$simklReconnect$en {
	_Translations$services$simklReconnect$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Reconnecter Simkl';
	@override String get subtitle => 'Simkl supprime la méthode de connexion utilisée par cette connexion. La reconnexion ouvre simkl.com pour approuver Luroka — Luroka ne voit jamais votre mot de passe. L\'historique de vos vidéos regardées reste sur Simkl.';
}

// Path: services.deviceCode
class _Translations$services$deviceCode$fr extends Translations$services$deviceCode$en {
	_Translations$services$deviceCode$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String title({required Object service}) => 'Activer Luroka sur ${service}';
	@override String get instructions => 'Scannez le code QR ou accédez à l’adresse ci-dessous et saisissez ce code :';
	@override String openToActivate({required Object service}) => 'Ouvrir ${service} pour activer';
	@override String get copyCode => 'Copier le code d\'activation';
	@override String get waitingForAuthorization => 'En attente d\'autorisation…';
	@override String get codeCopied => 'Code copié';
}

// Path: services.oauthProxy
class _Translations$services$oauthProxy$fr extends Translations$services$oauthProxy$en {
	_Translations$services$oauthProxy$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String title({required Object service}) => 'Se connecter à ${service}';
	@override String get body => 'Scannez ce code QR ou ouvrez l\'URL sur n\'importe quel appareil.';
	@override String openToSignIn({required Object service}) => 'Ouvrir ${service} pour se connecter';
}

// Path: services.pendingAuth
class _Translations$services$pendingAuth$fr extends Translations$services$pendingAuth$en {
	_Translations$services$pendingAuth$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get copyUrl => 'Copier l\'URL de connexion';
	@override String get urlCopied => 'URL copiée';
}

// Path: services.libraryFilter
class _Translations$services$libraryFilter$fr extends Translations$services$libraryFilter$en {
	_Translations$services$libraryFilter$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Filtre de bibliothèques';
	@override String get subtitleAllSyncing => 'Synchronisation de toutes les bibliothèques';
	@override String get subtitleNoneSyncing => 'Aucune synchronisation';
	@override String subtitleBlocked({required Object count}) => '${count} bloquées';
	@override String subtitleAllowed({required Object count}) => '${count} autorisées';
	@override String get mode => 'Mode de filtrage';
	@override String get modeBlacklist => 'Liste d’exclusion';
	@override String get modeWhitelist => 'Liste d’inclusion';
	@override String get modeHintBlacklist => 'Synchroniser toutes les bibliothèques sauf celles cochées ci-dessous.';
	@override String get modeHintWhitelist => 'Synchroniser uniquement les bibliothèques cochées ci-dessous.';
	@override String get libraries => 'Bibliothèques';
	@override String get noLibraries => 'Aucune bibliothèque disponible';
}

/// The flat map containing all translations for locale <fr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsFr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'tonight.title' => 'Qu’est-ce qu’on regarde ce soir ?',
			'tonight.shortcut' => 'Jusqu’à trois films non vus de vos bibliothèques.',
			'tonight.length' => 'Temps disponible',
			'tonight.anyLength' => 'Toutes durées',
			'tonight.minutes' => ({required Object value}) => '${value} min',
			'tonight.upTo' => ({required Object value}) => 'Jusqu’à ${value}',
			'tonight.genres' => 'Genres',
			'tonight.anyGenre' => 'Tous les genres',
			'tonight.matchAnyGenre' => 'Un film peut correspondre à n’importe lequel des genres sélectionnés.',
			'tonight.noGenres' => 'Aucun genre n’est répertorié dans les bibliothèques sélectionnées.',
			'tonight.genreFailed' => 'Impossible de charger les genres. Fermez le menu et réessayez.',
			'tonight.animation' => 'Animation',
			'tonight.includeAnimation' => 'Avec animation',
			'tonight.noAnimation' => 'Sans animation',
			'tonight.animationOnly' => 'Animation uniquement',
			'tonight.shortlist' => 'Sélection du soir',
			'tonight.more' => 'Afficher trois autres films',
			'tonight.newSample' => 'Chercher d’autres films',
			'tonight.noMore' => 'Aucun autre résultat',
			'tonight.noMatches' => 'Aucun film non vu ne correspond. Changez de genres ou choisissez plus de temps.',
			'tonight.noSampleMatches' => 'Aucun résultat dans cette sélection. Modifiez les filtres ou cherchez à nouveau.',
			'tonight.unavailable' => 'Ces suggestions ne sont plus disponibles pour ce profil.',
			'tonight.timeToSpare' => ({required Object duration}) => 'Il reste ${duration}',
			'tonight.details' => 'Détails',
			'tonight.swap' => 'Remplacer ce film',
			'mobileLibrary.pickerSubtitle' => 'Choisissez une collection à explorer',
			'mobileLibrary.searchLibraries' => 'Rechercher des bibliothèques',
			'mobileLibrary.noLibraries' => 'Aucune bibliothèque correspondante',
			'mobileLibrary.ascending' => 'Ascendant',
			'mobileLibrary.descending' => 'Décroissant',
			'mobileLibrary.sort' => 'Trier',
			'mobileLibrary.unwatchedCount' => ({required Object count}) => '${count} épisodes non regardés',
			'mobileLibrary.latestEpisode' => 'Dernier épisode',
			'profileStartup.autoLogin' => 'Ouvrir le dernier profil utilisé',
			'profileStartup.autoLoginHint' => 'Ouvrez automatiquement le dernier profil lorsqu\'il ne nécessite pas de PIN.',
			'profileStartup.allowKidsExit' => 'Autoriser la sortie du profil Enfants sans code PIN parental',
			'profileStartup.allowKidsExitHint' => 'Permet à l’enfant de passer à un autre profil sans le code PIN parental. Les codes PIN de profil restent actifs.',
			'profileStartup.chooseKidsConnection' => 'Choisissez un autre compte ou serveur',
			'profileStartup.chooseKidsConnectionHint' => 'Après avoir enregistré, connectez un compte séparé ou choisissez une connexion à partir d\'un autre profil.',
			'subtitleUpload.fromPhone' => 'Envoyer un SRT depuis le téléphone (QR)',
			'subtitleUpload.deviceHint' => 'Avec Emby, les sous-titres sont enregistrés uniquement sur cet appareil.',
			'subtitleUpload.deviceSaved' => 'Sous-titres enregistrés sur cet appareil. Rouvrez la vidéo et sélectionnez-les dans Sous-titres.',
			'subtitleUpload.phoneFile' => 'Choisissez un fichier SRT (5 Mo maximum).',
			'subtitleUpload.phoneReceived' => 'Le téléviseur a reçu le fichier. Consultez le résultat sur le téléviseur.',
			'subtitleUpload.phoneFailed' => 'Échec de l’envoi. Vérifiez le fichier, la connexion Wi-Fi et le code QR du téléviseur.',
			'subtitleUpload.chooseFile' => 'Télécharger le fichier de sous-titres',
			'subtitleUpload.language' => ({required Object name}) => 'Language: ${name}',
			'subtitleUpload.localFile' => 'Choose file',
			'subtitleUpload.qrInstructions' => 'Scan with your phone’s camera. Keep both devices on the same local network and choose an .srt file up to 5 MB.',
			'subtitleUpload.qrExpired' => 'This QR code has expired. Get a new code to try again.',
			'subtitleUpload.qrNetworkError' => 'Couldn’t open a transfer on this network. Check your TV’s connection and try again.',
			'subtitleUpload.newQrCode' => 'Get a new code',
			'subtitleUpload.applied' => 'Subtitle uploaded and selected.',
			'subtitleUpload.notApplied' => 'Subtitle uploaded, but couldn’t activate it yet. Check Subtitles after the server refreshes.',
			'subtitleUpload.hint' => 'Depuis cet appareil : SRT, ASS, SSA ou VTT, jusqu’à 5 Mo.',
			'subtitleUpload.success' => 'Sous-titre téléchargé sur le serveur. Il apparaîtra lorsque le serveur actualisera l\'élément.',
			'subtitleUpload.failed' => 'Impossible de télécharger le sous-titre. Vérifiez les autorisations du fichier et du serveur.',
			'personSpotlight.inYourLibraries' => 'dans vos bibliothèques',
			'personSpotlight.libraryTitles' => ({required Object n}) => 'Dans vos bibliothèques · Titres ${n}',
			'personSpotlight.readBiography' => 'Lire la biographie',
			'personSpotlight.newestFirst' => 'Le plus récent en premier',
			'personSpotlight.oldestFirst' => 'Le plus ancien en premier',
			'personSpotlight.titleAscending' => 'Titre A à Z',
			'personSpotlight.sortTitles' => 'Trier la filmographie',
			'personSpotlight.unwatchedEpisodes' => ({required Object n}) => '${n} épisodes non regardés',
			'personSpotlight.copies' => ({required Object n}) => 'Copies de bibliothèque ${n}',
			'personSpotlight.versions' => ({required Object n}) => 'Versions du fichier ${n}',
			'personSpotlight.retryTitles' => 'Impossible de charger tous les titres. Réessayer',
			'detailExtras.onlineVideos' => 'Remorques et extras',
			'detailExtras.reviews' => 'Avis',
			'detailExtras.readReview' => 'Lire la critique complète',
			'detailExtras.directedBy' => ({required Object name}) => 'Plus réalisé par ${name}',
			'detailExtras.startingPlayback' => 'Démarrage de la lecture…',
			'detailExtras.switchingPlayer' => 'Changement de lecteur…',
			'detailExtras.exitTrailer' => 'Voulez-vous vraiment quitter la bande-annonce ?',
			'detailExtras.tryingAlternate' => 'Essai d’une autre vidéo…',
			'detailExtras.previewUnavailable' => 'Cet aperçu n\'a pas pu être lu. Vous pouvez plutôt l\'ouvrir dans son application d\'origine.',
			'detailExtras.openExternally' => 'Ouvrir la vidéo originale',
			'favoriteAvailability.availableCount' => ({required Object count}) => '${count} favoris sont maintenant disponibles',
			'favoriteAvailability.viewFavorites' => 'Voir les favoris',
			'favoriteAvailability.available' => 'Ce favori est maintenant disponible dans vos bibliothèques sélectionnées.',
			'favoriteAvailability.newEpisodes' => ({required Object count}) => 'Nouveaux épisodes disponibles : ${count}',
			'mobileUi.readMore' => 'Lire la suite',
			'mobileUi.readLess' => 'Afficher moins',
			'mobileUi.playbackTools' => 'Options de lecture',
			'mobileUi.streamingQuality' => 'Qualité de diffusion',
			'mobileUi.fileVersions' => 'Versions de fichiers',
			'mobileUi.qualityAndVersions' => 'Qualité du streaming et versions des fichiers',
			'mobileUi.hidePlaybackTools' => 'Masquer les outils de lecture',
			'mobileUi.remaining' => ({required Object time}) => '${time} gauche',
			'mobileUi.endsAt' => ({required Object time}) => 'Se termine à ${time}',
			'mobileUi.collection' => 'Votre collection',
			'mobileUi.nowPlaying' => 'MAINTENANT JOUER',
			'mobileUi.popularLibrary' => 'Populaire dans votre bibliothèque',
			'mobileUi.weeklyLibrary' => 'Tendance dans votre bibliothèque cette semaine',
			'family.title' => 'Profils et famille',
			'family.yourPeople' => 'Votre peuple',
			'family.manageHint' => 'Gérez les personnes, la sécurité des enfants et l\'activité de visualisation sur cet appareil.',
			'family.people' => 'Les gens',
			'family.peopleCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: 'Personne ${n}', other: 'Personnes ${n}', ), 
			'family.kidsCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: '${n} enfant', other: '${n} enfants', ), 
			'family.you' => 'Vous',
			'family.adult' => 'Adulte',
			'family.child' => 'Enfant',
			'family.adultTeen' => 'Adulte ou ado',
			'family.adultHint' => 'Leur propre profil, le profil optionnel PIN et leurs propres connexions serveur.',
			'family.childHint' => 'Limites d’âge, bibliothèques sûres et interface adaptée aux enfants. Le code PIN parental protège ces réglages.',
			'family.upToAge' => ({required Object age}) => 'Jusqu\'à l\'âge ${age}',
			'family.allAges' => 'Tous les âges',
			'family.switchProfile' => 'Changer de profil',
			'family.switchHint' => 'Choisissez qui regarde. Gérer une personne ne change pas de profil.',
			'family.addPerson' => 'Ajouter une personne',
			'family.addChild' => 'Ajouter un enfant',
			'family.addHint' => 'Créez un profil adulte, adolescent ou enfant sur cet appareil.',
			'family.emptyPeople' => 'Faites de la place à tous ceux qui regardent avec vous.',
			'family.emptyKids' => 'Aucun profil d\'enfant pour l\'instant. Ajoutez un enfant pour choisir les limites d\'âge et les bibliothèques sécurisées.',
			'family.safety' => 'Enfants et sécurité',
			'family.safetyHint' => 'Code PIN parental, profils enfants et limites d’âge.',
			'family.protection' => 'Protection',
			'family.kidsProfiles' => 'Profils enfants',
			'family.backupHistory' => 'Sauvegarde et historique',
			'family.parentPinOn' => 'Code PIN parental activé',
			'family.profilePin' => 'Code PIN du profil',
			'family.confirmParentPin' => 'Confirmer le code PIN parental',
			'family.parentPinOff' => 'Code PIN parental non défini',
			'family.missingPin' => 'Ajoutez un code PIN parental pour protéger ces réglages.',
			'family.hideScope' => 'Masquez l’activité des enfants dans Continuer à regarder dans ce profil Luroka. Cela ne modifie pas l’historique de surveillance du serveur partagé.',
			'family.localScope' => 'Les profils et restrictions des enfants sont stockés sur cet appareil. Les profils utilisant le même compte serveur partagent toujours la progression de la surveillance de ce compte.',
			'family.clearHistoryConfirm' => 'Autoriser les titres regardés par les enfants à apparaître à nouveau dans Continuer à regarder ? Les profils des enfants, les restrictions, les statistiques de temps de visionnage et l\'historique de surveillance du serveur seront conservés.',
			'family.editRestrictions' => 'Modifier les restrictions relatives aux enfants',
			'family.activity' => 'Affichage de l\'activité',
			'family.namedActivity' => ({required Object name}) => 'Activité de visualisation de ${name}',
			'family.thisProfile' => 'Ce profil',
			'family.activityScope' => 'Temps de lecture enregistré par Luroka sur cet appareil pour le profil actif. Il s\'agit de statistiques, et non de limites d\'affichage ou d\'historique complet du serveur.',
			'family.activityUnavailable' => 'L\'activité de visualisation n\'est pas encore disponible pour ce profil.',
			'family.finished' => 'Terminé',
			'posterDetails.showThemeMusic' => 'Jouer de la musique à thème',
			'posterDetails.showThemeMusicDescription' => 'Lisez le thème d\'un film ou d\'une émission pendant que sa page de détails est ouverte, lorsqu\'elle est disponible sur le serveur.',
			'posterDetails.catalogEpisodeInfo' => 'Afficher le nombre d\'épisodes et la durée d\'exécution sur les fiches du catalogue',
			'posterDetails.catalogEpisodeInfoDescription' => 'Afficher le nombre d\'épisodes et la durée moyenne sur les affiches Découvrir.',
			'posterDetails.title' => 'Détails de l\'affiche',
			'posterDetails.description' => 'Affichez le titre, l\'année et la note IMDb sous les affiches dans Studio, Recherche, Découverte et Bibliothèques. Les notes IMDb manquantes restent masquées. Désactivez cette option pour les affiches contenant uniquement des illustrations.',
			'libraryPolish.compactTvNavigation' => 'Navigation dans la bibliothèque compacte',
			'libraryPolish.compactTvNavigationDescription' => 'Affichez les sections de la bibliothèque et parcourez les options dans un menu coulissant, laissant plus de place aux affiches.',
			'libraryPolish.openLibraryMenu' => 'Ouvrir le menu de la bibliothèque',
			'libraryPolish.posterDetails' => 'Détails de l\'affiche',
			'libraryPolish.showPosterDetails' => 'Afficher les détails de l\'affiche · nom, année et IMDb',
			'libraryPolish.hidePosterDetails' => 'Masquer les détails de l\'affiche',
			'libraryPolish.overview' => 'Aperçu',
			'libraryPolish.refreshing' => 'Bibliothèque rafraîchissante…',
			'libraryPolish.serverCollections' => 'Toutes les collections sur ce serveur',
			'libraryPolish.serverPlaylists' => 'Toutes les playlists vidéo sur ce serveur',
			'libraryPolish.libraryCollections' => 'Collections dans cette bibliothèque',
			'libraryPolish.searchCollections' => 'Rechercher des collections',
			'libraryPolish.searchPlaylists' => 'Rechercher des listes de lecture',
			'libraryPolish.searchHint' => 'Rechercher par nom',
			'libraryPolish.titleAscending' => 'Titre A à Z',
			'libraryPolish.titleDescending' => 'Titre Z-A',
			'libraryPolish.clearFilters' => 'Effacer les filtres',
			'libraryPolish.playlistEmptyTitle' => 'Vos soirées cinéma, dans votre commande',
			'libraryPolish.playlistEmptyHint' => 'Ouvrez le menu Plus d\'un titre et choisissez Ajouter à la playlist pour créer votre première playlist.',
			'libraryPolish.noMatches' => 'Aucun nom correspondant',
			'libraryPolish.indexing' => 'Recherche dans le catalogue complet…',
			'showSchedule.today' => 'Aujourd\'hui',
			'showSchedule.tomorrow' => 'Demain',
			'showSchedule.latestUpcoming' => 'Derniers et à venir',
			'showSchedule.latestEpisode' => 'Dernier épisode',
			'showSchedule.upcoming' => 'À venir',
			'showSchedule.inLibrary' => 'Dans votre bibliothèque',
			'showSchedule.notInLibrary' => 'Pas dans votre bibliothèque',
			'showSchedule.notYetAired' => 'Pas encore diffusé',
			'showSchedule.episode' => ({required Object number}) => 'Épisode ${number}',
			'showSchedule.caughtUp' => 'Vous êtes tous rattrapés',
			'showSchedule.finished' => 'Vous avez terminé cette série',
			'showSchedule.nextAirs' => ({required Object date}) => 'Le prochain épisode est diffusé ${date}',
			'showSchedule.watchBeginning' => 'A regarder depuis le début',
			'showSchedule.replay' => 'Rejouer',
			'showSchedule.playNext' => 'Jouer ensuite',
			'awardsCatalog.awards' => 'Récompenses',
			'awardsCatalog.customize' => 'Personnaliser',
			'awardsCatalog.chooseShelves' => 'Personnaliser Découvrir',
			'awardsCatalog.shelvesDescription' => 'Choisissez les lignes que vous souhaitez sur Découvrir. Les lignes de récompenses affichent les gagnants de vos bibliothèques. Vos choix sont enregistrés pour ce profil.',
			'awardsCatalog.restoreShelves' => 'Restaurer les valeurs par défaut',
			'awardsCatalog.charts' => 'Graphiques IMDb',
			'awardsCatalog.generalShelves' => 'Populaire et tendance',
			'awardsCatalog.saveShelvesFailed' => 'Impossible d\'enregistrer vos choix Découvrir. Veuillez réessayer.',
			'awardsCatalog.comedyActress' => 'Actrice principale · Comédie',
			'awardsCatalog.leadDramaActor' => 'Acteur principal · Drame',
			'awardsCatalog.leadDramaActress' => 'Actrice principale · Drame',
			'awardsCatalog.comedySupportingActor' => 'Acteur dans un second rôle · Comédie',
			'awardsCatalog.comedySupportingActress' => 'Actrice dans un second rôle · Comédie',
			'awardsCatalog.leadingPerformance' => 'Ours d\'argent · Meilleure performance',
			'awardsCatalog.globesComedySeries' => 'Meilleure série télévisée · Comédie musicale ou comédie',
			'awardsCatalog.limitedSupportingActor' => 'Acteur dans un second rôle · Série limitée ou film',
			'awardsCatalog.limitedSupportingActress' => 'Actrice dans un second rôle · Série limitée ou film',
			'awardsCatalog.berlinDocumentary' => 'Prix du documentaire de la Berlinale',
			'awardsCatalog.title' => 'Prix et festivals',
			'awardsCatalog.chooseCategory' => 'Choisissez une catégorie de récompense',
			'awardsCatalog.winners' => 'Gagnants',
			'awardsCatalog.nominees' => 'Nominés',
			'awardsCatalog.releaseDecade' => 'Décennie de sortie',
			'awardsCatalog.allYears' => 'Toutes les années',
			'awardsCatalog.loading' => 'Chargement des titres de récompenses…',
			'awardsCatalog.matching' => 'Trouver ces titres dans vos bibliothèques…',
			'awardsCatalog.unavailable' => 'Les données sur les récompenses ne sont pas disponibles pour le moment. Essayer à nouveau.',
			'awardsCatalog.empty' => 'Aucun titre correspondant dans vos bibliothèques visibles pour cette catégorie.',
			'awardsCatalog.coverage' => 'L\'adhésion provient de Wikidata et peut être incomplète. Les catégories d\'acteurs et de réalisateurs présentent les films ou émissions pour lesquels ils ont été récompensés. Les années font référence à la sortie du titre, pas à la cérémonie.',
			'awardsCatalog.picture' => 'Meilleure image',
			'awardsCatalog.film' => 'Meilleur film',
			'awardsCatalog.international' => 'Meilleur long métrage international',
			'awardsCatalog.internationalFilm' => 'Meilleur film international',
			'awardsCatalog.nonEnglishFilm' => 'Meilleur film pas en langue anglaise',
			'awardsCatalog.animated' => 'Meilleur film d\'animation',
			'awardsCatalog.animatedFilm' => 'Meilleur film d\'animation',
			'awardsCatalog.documentary' => 'Meilleur long métrage documentaire',
			'awardsCatalog.director' => 'Meilleur réalisateur',
			'awardsCatalog.actor' => 'Meilleur acteur',
			'awardsCatalog.actress' => 'Meilleure actrice',
			'awardsCatalog.supportingActor' => 'Meilleur acteur dans un second rôle',
			'awardsCatalog.supportingActress' => 'Meilleure actrice dans un second rôle',
			'awardsCatalog.originalScreenplay' => 'Meilleur scénario original',
			'awardsCatalog.adaptedScreenplay' => 'Meilleur scénario adapté',
			'awardsCatalog.screenplay' => 'Meilleur scénario',
			'awardsCatalog.cinematography' => 'Meilleure cinématographie',
			'awardsCatalog.editing' => 'Meilleur montage',
			'awardsCatalog.score' => 'Meilleure musique originale',
			'awardsCatalog.song' => 'Meilleure chanson originale',
			'awardsCatalog.sound' => 'Meilleur son',
			'awardsCatalog.effects' => 'Meilleurs effets visuels',
			'awardsCatalog.productionDesign' => 'Meilleure conception de production',
			'awardsCatalog.costume' => 'Meilleure conception de costumes',
			'awardsCatalog.makeup' => 'Meilleur maquillage et coiffure',
			'awardsCatalog.dramaSeries' => 'Série dramatique exceptionnelle',
			'awardsCatalog.comedySeries' => 'Série comique exceptionnelle',
			'awardsCatalog.limitedSeries' => 'Série limitée exceptionnelle',
			'awardsCatalog.animatedProgram' => 'Programme d\'animation exceptionnel',
			'awardsCatalog.comedyActor' => 'Acteur principal · Comédie',
			'awardsCatalog.limitedActor' => 'Acteur principal · Série limitée ou film',
			'awardsCatalog.limitedActress' => 'Actrice principale · Série limitée ou film',
			'awardsCatalog.limitedDirecting' => 'Réalisation · Série limitée ou film',
			'awardsCatalog.britishFilm' => 'Meilleur film britannique',
			'awardsCatalog.goldenBear' => 'Ours d\'or',
			'awardsCatalog.grandJury' => 'Grand Prix du Jury',
			'awardsCatalog.jury' => 'Prix du Jury',
			'awardsCatalog.teddy' => 'Prix Teddy',
			'awardsCatalog.goldenLion' => 'Lion d\'or',
			'awardsCatalog.volpiActor' => 'Coupe Volpi · Meilleur acteur',
			'awardsCatalog.volpiActress' => 'Coupe Volpi · Meilleure actrice',
			'awardsCatalog.queerLion' => 'Lion étrange',
			'awardsCatalog.dramaFilm' => 'Meilleur film · Drame',
			'awardsCatalog.comedyFilm' => 'Meilleur film · Comédie musicale ou comédie',
			'awardsCatalog.dramaActor' => 'Meilleur acteur · Drame',
			'awardsCatalog.dramaActress' => 'Meilleure actrice · Drame',
			'awardsCatalog.usDramatic' => 'Grand Prix du Jury dramatique américain',
			'awardsCatalog.documentaryJury' => 'Grand Prix du Jury Documentaire',
			'awardsCatalog.worldCinema' => 'Grand Prix du Jury des Cinémas du Monde',
			'awardsCatalog.dramaticAudience' => 'Prix du public dramatique américain',
			'awardsCatalog.usDirecting' => 'Prix de la réalisation américaine',
			'awardsCatalog.peopleChoice' => 'Prix du public',
			'awardsCatalog.canadianFilm' => 'Meilleur film canadien',
			'awardsCatalog.firstFeature' => 'Meilleur premier long métrage',
			'awardsCatalog.cassavetes' => 'Prix John Cassavetes',
			'awardsCatalog.scienceFiction' => 'Meilleur film de science-fiction',
			'awardsCatalog.fantasy' => 'Meilleur film fantastique',
			'awardsCatalog.horror' => 'Meilleur film d\'horreur',
			'awardsCatalog.action' => 'Meilleur film d\'action ou d\'aventure',
			'awardsCatalog.thriller' => 'Meilleur film policier',
			'searchDiscovery.suggestions' => 'Quelque chose à regarder',
			'searchDiscovery.collections' => 'Prix et collections',
			'searchDiscovery.collectionsHint' => 'Les lauréats et les classements sélectionnés de vos bibliothèques',
			'searchDiscovery.all' => 'Toute découverte',
			'searchDiscovery.awards' => 'Prix ​​et palmarès',
			'lurokaPlayerDesign.seeking' => 'Rechercher un aperçu',
			'lurokaPlayerDesign.keepWatching' => 'Continuez à regarder',
			'lurokaPlayerDesign.upNext' => 'À suivre',
			'lurokaPlayerDesign.playingIn' => ({required Object seconds}) => 'Lecture dans ${seconds} s',
			'lurokaWorkspace.everyday' => 'Quotidien',
			'lurokaWorkspace.homeDiscovery' => 'Accueil et découverte',
			'lurokaWorkspace.librariesAccounts' => 'Bibliothèques et comptes',
			'lurokaWorkspace.profilesFamily' => 'Profils et famille',
			'lurokaWorkspace.thisDevice' => 'Cet appareil',
			'lurokaWorkspace.thisProfile' => 'Ce profil',
			'lurokaWorkspace.searchSettings' => 'Paramètres de recherche',
			'lurokaWorkspace.savedAutomatically' => 'Les modifications sont enregistrées automatiquement. Tous les jours et Avancé modifient uniquement les commandes affichées.',
			'lurokaWorkspace.audioSubtitles' => 'Audio et sous-titres',
			'lurokaWorkspace.audioDescription' => 'Sortie sonore, volume et apparence des sous-titres. Les langues préférées sont définies par compte de serveur à l\'aide des préférences du compte une fois connecté.',
			'lurokaWorkspace.pictureSound' => 'Image et son',
			'lurokaWorkspace.pictureDescription' => 'Correspondance de fréquence d\'images, résolution, réglage HDR et Dolby Vision pour cet appareil.',
			'lurokaWorkspace.engineDescription' => 'Moteur de lecture, décodage, configuration personnalisée et règles de lecture avancées.',
			'lurokaWorkspace.networkStreaming' => 'Réseau et diffusion en continu',
			'lurokaWorkspace.networkDescription' => 'Qualité du streaming, préférences de codec de lecture directe et choix de bande passante.',
			'lurokaWorkspace.homeOptions' => 'Options de l’accueil',
			'lurokaWorkspace.refreshHome' => 'Actualiser l\'accueil et populaire maintenant',
			'lurokaWorkspace.customizeHome' => 'Personnaliser l’accueil',
			'lurokaWorkspace.spotlight' => 'À la une sur l’accueil',
			'lurokaWorkspace.rotateSpotlight' => 'Faites pivoter automatiquement les titres en vedette',
			'lurokaWorkspace.rotateDescription' => 'Les titres à la une changent lorsque l’accueil est inactif. Toute interaction interrompt la rotation. Parcourir les rangées, ouvrir une page ou quitter l’application la met en pause.',
			'lurokaWorkspace.rotationInterval' => 'Temps entre les titres présentés',
			'mobileFixes.connectionRecoveryHint' => 'Serveur indisponible ? Gérez vos comptes ou connectez un autre serveur.',
			'downloadsRedesign.shelfSize' => 'Articles par étagère',
			'downloadsRedesign.shelfSizeHint' => 'Affichez 16, 32 ou 48 éléments dans les étagères Continuer à regarder et Recommandations. Les serveurs peuvent renvoyer moins de titres disponibles.',
			'downloadsRedesign.subtitle' => 'Vos favoris, prêts pour le voyage.',
			'downloadsRedesign.transfers' => 'Transferts',
			'downloadsRedesign.ready' => 'Prêt hors ligne',
			'downloadsRedesign.active' => 'Téléchargement',
			'downloadsRedesign.waiting' => 'En attente',
			'downloadsRedesign.downloaded' => 'Téléchargé',
			'downloadsRedesign.speed' => 'Vitesse de téléchargement',
			'downloadsRedesign.notificationProgress' => '{progress} · {networkSpeed} · {timeRemaining} restant',
			'kidsShelf.quietScenery' => 'Paysage nocturne paisible',
			'kidsShelf.movieShelf' => 'L\'heure du film',
			'kidsShelf.showShelf' => 'Séries TV',
			'kidsShelf.aurora' => 'Aurora',
			'kidsShelf.marquee' => 'Chapiteau',
			'kidsShelf.electric' => 'Électrique',
			'kidsShelf.midnight' => 'Minuit',
			'kidsShelf.yourShelf' => 'Votre étagère à cinéma',
			'kidsShelf.all' => 'Tout',
			'kidsShelf.pickSomething' => 'Que veux-tu regarder ?',
			'kidsShelf.atmosphere' => 'Ambiance de l’accueil',
			'kidsShelf.atmosphereHint' => 'Choisis les couleurs de l’accueil des enfants. La cabane dans l’arbre reste la même.',
			'kidsShelf.sunshine' => 'Soleil',
			'kidsShelf.berry' => 'Baie',
			'kidsShelf.mint' => 'Menthe',
			'kidsShelf.sky' => 'Ciel',
			'kidsShelf.atmospherePreview' => 'Aperçu de l’accueil',
			'kidsHome.everything' => 'Pour toi',
			'kidsHome.keepWatching' => 'Continuez à regarder',
			'kidsHome.emptyFilter' => 'Rien ici encore. Essayez pour vous ou demandez à votre adulte d\'ajouter quelque chose que vous aimez.',
			'tvSettingsV2.watchingAppearance' => 'Lecture et apparence',
			'tvSettingsV2.accountsSystem' => 'Comptes et système',
			'tvSettingsV2.audioHint' => 'Langue audio préférée, sortie audio et volume',
			'tvSettingsV2.backupHint' => 'Créer ou restaurer une sauvegarde chiffrée',
			'tvSettingsV2.downloadsHint' => 'Stockage et préférences de téléchargement',
			'tvSettingsV2.moreThemes' => 'Plus de thèmes et de couleurs personnalisées',
			'tvSettingsV2.moreThemesHint' => 'Ouvrez tous les préréglages disponibles et les options de thème personnalisé.',
			'tvSettingsV2.previewLive' => 'Aperçu en direct',
			'tvSettingsV2.previewIllustration' => 'Exemple d\'aperçu',
			'tvSettingsV2.previewShelfCount' => ({required Object count}) => 'Jusqu\'à ${count} articles par étagère',
			'tvSettingsV2.simple' => 'Simple',
			'tvSettingsV2.homeNavigation' => 'Accueil et navigation',
			'tvSettingsV2.libraryCards' => 'Bibliothèque et cartes',
			'tvSettingsV2.accountsLibraries' => 'Comptes et bibliothèques',
			'tvSettingsV2.profilesFamily' => 'Profils et famille',
			'tvSettingsV2.aboutSupport' => 'À propos et assistance',
			'tvSettingsV2.playback' => 'Lecture',
			'tvSettingsV2.homeHint' => 'Choisissez ce qui apparaît sur l\'accueil et dans la navigation.',
			'tvSettingsV2.libraryHint' => 'Ajustez la taille des affiches, les étiquettes et les indicateurs surveillés.',
			'tvSettingsV2.advancedPlayback' => 'Moteur de lecteur et streaming',
			'tvSettingsV2.advancedPlaybackHint' => 'Lecteur, sortie vidéo, streaming et choix de lecture avancés.',
			'tvSettingsV2.advancedTools' => 'Diagnostics et sauvegardes',
			'tvSettingsV2.advancedToolsHint' => 'Journaux, dépannage, sauvegarde et réinitialisation des paramètres.',
			'tvSettingsV2.themePreview' => 'Aperçu du thème',
			'tvSettingsV2.libraryPreview' => 'Aperçu de la bibliothèque',
			'tvSettingsV2.homePreview' => 'Aperçu de la maison',
			'tvSettingsV2.homePreviewStyle' => 'Style de l’aperçu sur l’accueil',
			'tvSettingsV2.subtitlePreview' => 'Aperçu des sous-titres',
			'tvSettingsV2.subtitleSample' => 'Vos sous-titres ressembleront à ceci.',
			'tvSettingsV2.previewPlaceholder' => 'Votre œuvre apparaît ici',
			'tvSettingsV2.posterSize' => 'Taille de l\'affiche',
			'tvSettingsV2.serverRecommendations' => 'Recommandations d\'accueil de votre serveur',
			'tvSettingsV2.tvLayout' => 'Utiliser la disposition TV',
			'tvSettingsV2.hardwareDecode' => 'Utiliser le décodage vidéo matériel',
			'tvSettingsV2.serverNames' => 'Afficher les noms de serveur sur les lignes d\'accueil',
			'tvSettingsV2.settingsSaved' => 'Les modifications sont enregistrées automatiquement.',
			'tvSettingsV2.morePlayback' => 'Lecture avancée',
			'tvSettingsV2.screenDisplay' => 'Image et son',
			'tvSettingsV2.engine' => 'Moteur de lecteur',
			'tvSettingsV2.network' => 'Streaming et réseau',
			'tvSettingsV2.performance' => 'Performances',
			'tvSettingsV2.simpleAudio' => 'Langues et apparence des sous-titres',
			'settingsRedesign.themeEffects' => 'Thème et effets',
			'settingsRedesign.libraryLayout' => 'Disposition de la bibliothèque',
			'settingsRedesign.posterInformation' => 'Informations sur l\'affiche',
			'settingsRedesign.libraryBehavior' => 'Comportement de la bibliothèque',
			'settingsRedesign.appearanceHint' => 'Personnalisez l\'apparence, la disposition et le comportement de Luroka.',
			'settingsRedesign.livePreview' => 'Aperçu en direct',
			'settingsRedesign.previewHint' => 'Voyez à quoi ressemblera votre bibliothèque avec les paramètres actuels.',
			'settingsRedesign.showLiveTv' => 'Afficher la télévision en direct',
			'settingsRedesign.showLiveTvHint' => 'Afficher Live TV dans la navigation lorsqu\'un serveur connecté le prend en charge. Cela ne change pas votre serveur.',
			'settingsRedesign.aboutTagline' => 'Vos médias. Votre espace.',
			'settingsRedesign.aboutDescription' => 'Luroka rassemble vos bibliothèques Plex, Jellyfin et Emby dans un lecteur cinématique pour téléphones, téléviseurs et ordinateurs de bureau.',
			'settingsRedesign.aboutFeatures' => 'Parcourez vos bibliothèques, reprenez des films et des émissions, personnalisez vos profils, profitez de téléchargements et regardez-les ensemble. La télévision en direct est disponible avec un serveur compatible.',
			'settingsRedesign.services' => 'Connectez votre monde',
			'settingsRedesign.updateSource' => 'Source de mise à jour',
			'settingsRedesign.updateSourceHint' => 'Adresse HTTPS de votre flux de version Luroka. Votre distributeur peut le préconfigurer dans l\'application.',
			'settingsRedesign.updateNotConfigured' => 'Les mises à jour automatiques ne sont pas configurées pour cette version.',
			'settingsRedesign.downloadInstall' => 'Télécharger et installer',
			'settingsRedesign.installUpdate' => 'Installer la mise à jour',
			'settingsRedesign.downloading' => 'Téléchargement de la mise à jour…',
			'settingsRedesign.downloadFailed' => 'Impossible de télécharger ou de vérifier la mise à jour. Veuillez réessayer.',
			'settingsRedesign.installPermission' => 'Autorisez Luroka à installer les mises à jour dans les paramètres Android, puis revenez et sélectionnez Installer la mise à jour.',
			'settingsRedesign.updateReady' => 'Téléchargement vérifié. Prêt à installer.',
			'settingsRedesign.releaseNotes' => 'Notes de version',
			'settingsRedesign.invalidFeed' => 'Saisissez une adresse de flux de mise à jour HTTPS valide.',
			'onboarding.privateQr' => 'Code QR privé de Luroka',
			'onboarding.serverType' => 'Type de serveur',
			'onboarding.signInAndSend' => 'Se connecter et envoyer',
			'onboarding.connectionSent' => 'Connexion envoyée. Terminez la configuration sur votre téléviseur.',
			'onboarding.usePhoneServer' => 'Utiliser un serveur de ce téléphone',
			'onboarding.tvSession' => 'Saisissez votre mot de passe pour créer une session distincte sur le téléviseur.',
			'onboarding.chooseLibraries' => 'Choisir les bibliothèques',
			'onboarding.deferAll' => 'Si vous choisissez plus tard, les bibliothèques accessibles seront visibles, sauf celles qui sont masquées.',
			'onboarding.deferSelection' => 'Si vous choisissez plus tard, les nouvelles bibliothèques ne seront pas ajoutées automatiquement à votre sélection enregistrée.',
			'onboarding.scanHint' => 'Scannez un code QR avec Luroka sur votre téléphone.',
			'onboarding.nearbyHint' => ({required Object product}) => 'Recherchez des serveurs ${product} sur votre réseau.',
			'onboarding.manualHint' => 'Saisissez une URL ou une adresse IP.',
			'onboarding.displaySound' => 'Affichage et son',
			'onboarding.sideMenu' => 'Afficher le menu latéral',
			'onboarding.progress' => ({required Object step, required Object total}) => 'Étape ${step} sur ${total}',
			'onboarding.restoreBackup' => 'Restaurer une sauvegarde',
			'onboarding.method' => 'Comment souhaitez-vous vous connecter ?',
			'onboarding.nearby' => 'Chercher un serveur local',
			'onboarding.noNearby' => 'Aucun serveur à proximité.',
			'onboarding.removeServer' => 'Retirer le serveur',
			'onboarding.removeTitle' => 'Retirer le serveur ?',
			'onboarding.removeMessage' => ({required Object server, required Object profile}) => 'Retirer ${server} du profil ${profile} ? Les téléchargements de ce profil depuis ce serveur peuvent aussi être supprimés. Les autres profils conservent leur accès.',
			'onboarding.newServer' => 'Nouvelle connexion',
			'onboarding.connectStep' => '01 · Connectez-vous',
			'onboarding.connectTitle' => 'Bienvenue à Luroka',
			'onboarding.connectHint' => 'Choisissez un serveur multimédia pour commencer.',
			'onboarding.serverAddressHint' => 'Entrez l\'adresse de votre serveur ou choisissez un serveur trouvé sur votre réseau.',
			'onboarding.serverSignInHint' => 'Utilisez le nom d\'utilisateur et le mot de passe de votre serveur pour connecter vos bibliothèques.',
			'onboarding.serverAddressTitle' => 'Adresse du serveur',
			'onboarding.serverAccountTitle' => 'Votre compte serveur',
			'onboarding.plexHomeTitle' => 'Choisissez votre utilisateur Plex Home',
			'onboarding.plexHomeHint' => 'Sélectionnez l\'utilisateur Plex dont vous souhaitez utiliser les bibliothèques. Vous configurerez ensuite votre profil Luroka.',
			'onboarding.chooseService' => 'Choisissez votre prestation',
			'onboarding.profileStep' => '02 · Votre profil',
			'onboarding.profileTitle' => 'Créez votre profil',
			'onboarding.profileHint' => 'Choisissez un nom et un avatar pour votre profil Luroka. Votre compte connecté reste le même.',
			'onboarding.readyStep' => '03 · Prêt à regarder',
			'onboarding.readyTitle' => 'Un peu plus toi.',
			'onboarding.readyHint' => 'Rassemblez vos services ou faites de la place à quelqu\'un d\'autre. Vous pourrez toujours le faire plus tard.',
			'onboarding.addService' => 'Connecter un autre service',
			'onboarding.editProfile' => 'Modifiez votre nom et votre avatar',
			'onboarding.connected' => 'Connecté et prêt',
			'onboarding.backToProfile' => 'Retour à votre profil',
			'onboarding.showOtherPlexHome' => 'Afficher les autres membres de la maison Plex',
			'onboarding.showOtherPlexHomeHint' => 'Désactivé par défaut. Vos profils Luroka et les membres Plex Home que vous avez utilisés restent visibles. Allumez pour choisir quelqu\'un d\'autre.',
			'household.title' => 'Votre foyer Luroka',
			'household.welcome' => 'Personnalisez Luroka',
			'household.welcomeHint' => 'Votre premier compte est connecté. Personnalisez votre profil ou ajoutez quelqu\'un d\'autre avant de commencer à regarder.',
			'household.profiles' => 'Profils et foyer',
			'household.manageHint' => 'Ajoutez des personnes, modifiez des images et gérez les connexions de chaque profil.',
			'household.addProfile' => 'Ajouter le profil Luroka',
			'household.addHint' => 'Chaque personne peut connecter son propre identifiant Plex, Emby ou Jellyfin. Seules les connexions ajoutées à leur profil apparaissent pour eux.',
			'household.sharedHint' => 'La réutilisation de la connexion d’un autre profil partage le statut de surveillance et la progression de la lecture de cet utilisateur du serveur. Choisissez une connexion distincte pour un historique de visualisation indépendant.',
			'household.personalise' => 'Personnaliser le profil',
			'household.changePicture' => 'Changer la photo de profil',
			'household.pictureHint' => 'Choisissez un avatar Luroka ou une photo. Cela modifie l\'image sur cet appareil uniquement ; votre compte serveur n\'est pas touché.',
			'household.serverPicture' => 'Utiliser l\'image/les initiales du serveur',
			'household.choosePhoto' => 'Choisissez une photo',
			'household.photoHint' => 'JPEG, PNG ou autre image prise en charge, jusqu\'à 10 Mo. Les photos sont redimensionnées et stockées sur cet appareil.',
			'household.pictureSaved' => 'Photo de profil mise à jour',
			'household.pictureFailed' => 'Impossible de mettre à jour la photo de profil. Essayez une image prise en charge jusqu\'à 10 Mo.',
			'household.saveFailed' => 'Impossible d\'enregistrer les paramètres de profil. Veuillez réessayer.',
			'household.startWatching' => 'Commencez à regarder',
			'household.manageProfiles' => 'Gérer ou changer de profil',
			'household.addLater' => 'Vous pouvez ajouter plus de personnes ultérieurement dans Paramètres → Profils et foyer.',
			'household.connectionRequired' => 'Ajoutez une connexion au serveur pour terminer la configuration de ce profil.',
			'household.mountain' => 'Montagne',
			'household.orbit' => 'Explorateur',
			'household.waves' => 'Océan',
			'household.blossom' => 'Fleur',
			'household.lightning' => 'Foudre',
			'household.moon' => 'Lune',
			'household.avatarGallery' => 'Choisissez un avatar',
			'household.avatarIllustrationHint' => 'Portraits originaux illustrés, enfants et amis des animaux',
			'household.avatarPortraitSunrise' => 'Portrait au lever du soleil',
			'household.avatarPortraitMeadow' => 'Portrait de prairie',
			'household.avatarPortraitBerry' => 'Portrait de baies',
			'household.avatarPortraitGolden' => 'Portrait doré',
			'household.avatarPortraitIndigo' => 'Portrait indigo',
			'household.avatarPortraitOcean' => 'Portrait d\'océan',
			'household.avatarKidArtist' => 'Petit artiste',
			'household.avatarKidSkater' => 'Petit patineur',
			'household.avatarCat' => 'Chat curieux',
			'household.avatarDog' => 'Chien heureux',
			'household.avatarPanda' => 'Panda',
			'household.avatarOwl' => 'Chouette',
			'household.avatarFox' => 'Renard',
			'household.avatarDinosaur' => 'Dinosaure',
			'household.avatarRobot' => 'Robots',
			'detailComposition.startOver' => 'Recommencer',
			'detailComposition.seriesCast' => 'Casting de la série',
			'detailComposition.streamingQuality' => 'Qualité du streaming…',
			'detailComposition.trailer' => 'Bande-annonce',
			'detailComposition.manageMedia' => 'Gérer les médias…',
			'detailComposition.playbackOptions' => 'Options de lecture…',
			'detailComposition.moreActions' => 'Plus de propositions',
			'detailComposition.watched' => 'Regardé',
			'detailComposition.unwatched' => 'Non surveillé',
			'detailComposition.endsAt' => ({required Object time}) => 'Se termine à ${time}',
			'detailComposition.automatic' => 'Automatique',
			'detailComposition.usePreferences' => 'Utilisez vos préférences de lecture',
			'detailComposition.mediaInformation' => 'Informations médias',
			'detailComposition.fullFileInformation' => 'Informations complètes sur le dossier',
			'detailComposition.castAndCrew' => 'Casting et équipe',
			'kids.serverAccount' => 'Serveur et compte',
			'kids.serverAccountHint' => 'Choisissez d’où proviennent les films et séries de ce profil.',
			'kids.useCurrentAccount' => 'Utiliser mon compte actuel',
			'kids.currentAccountHint' => 'La progression de lecture peut être partagée avec votre profil.',
			'kids.differentAccountHint' => 'Connectez-vous ou choisissez une connexion enregistrée à l’étape suivante.',
			'kids.continueToConnection' => 'Passer à la connexion',
			'kids.createProfile' => 'Créer le profil',
			'kids.manageConnections' => 'Gérer les connexions',
			'kids.approvedOnly' => 'Titres approuvés uniquement',
			'kids.approvedOnlyHint' => 'Ouvrez un film ou une série et choisissez Plus → Approuver pour les enfants. Les règles d’âge et de bibliothèque s’appliquent toujours. Les nouveaux titres des listes ne sont pas approuvés automatiquement.',
			'kids.approvedTitles' => 'Titres approuvés',
			'kids.approveForKids' => 'Approuver pour les enfants',
			'kids.watchAgain' => 'Revoir',
			_ => null,
		} ?? switch (path) {
			'kids.myFavorites' => 'Mes favoris',
			'kids.newEpisodesOfMyShows' => 'Nouveaux épisodes de mes séries',
			'kids.parentList' => 'Liste MDBList choisie par un parent',
			'kids.parentListHint' => 'Choisissez une liste pour l’accueil enfant. Seuls les titres autorisés pour ce profil peuvent apparaître.',
			'kids.allLibrariesHint' => 'Les nouvelles bibliothèques de films et de séries seront également incluses. Désactivez cette option pour choisir des bibliothèques précises.',
			'kids.appearanceSection' => 'Apparence',
			'kids.disableParentPin' => 'Désactiver le code PIN parental',
			'kids.disableParentPinConfirm' => 'Désactiver le code PIN parental pour tous les profils enfants ? Les enfants pourront passer à des profils non protégés et contourner les limites de temps d’écran. Les codes PIN des profils resteront actifs.',
			'kids.discardAction' => 'Abandonner les modifications',
			'kids.discardMessage' => 'Vos modifications n’ont pas été enregistrées.',
			'kids.discardTitle' => 'Abandonner les modifications ?',
			'kids.editorTitle' => 'Paramètres du profil enfant',
			'kids.libraryCount' => ({required Object count}) => 'Bibliothèques sélectionnées : ${count}',
			'kids.moreSection' => 'Plus',
			'kids.pinChoice' => 'Utiliser un code PIN parental',
			'kids.pinChoiceHint' => 'Recommandé. Sans code PIN parental, les enfants peuvent passer à des profils non protégés et modifier les paramètres enfants. Ils peuvent contourner les limites de temps d’écran en changeant de profil.',
			'kids.pinDifference' => 'Un code PIN parental protège les paramètres enfants. Un code PIN de profil protège un profil individuel. L’obligation du code PIN parental pour quitter le profil enfant se règle séparément.',
			'kids.pinDisabledWarning' => 'Sans code PIN parental, les enfants peuvent quitter le profil enfant et accéder à des profils non protégés. Ils peuvent contourner les limites de temps d’écran en changeant de profil. Les codes PIN individuels restent actifs.',
			'kids.profileSection' => 'Profil',
			'kids.timeLimitNoPinHint' => 'Changez de profil pour gérer le temps d’écran. Sans code PIN parental, tout le monde peut passer à un profil non protégé.',
			'kids.watchSection' => 'Ce qu’ils peuvent regarder',
			'kids.timeLimits' => 'Limites de temps d\'écran',
			'kids.dailyWatchLimit' => 'Durée de visionnage quotidienne',
			'kids.dailyWatchLimitHint' => 'Limite la lecture vidéo sur cet appareil chaque jour.',
			'kids.noTimeLimit' => 'Aucune limite',
			'kids.minutesLimit' => ({required Object minutes}) => '${minutes} minutes',
			'kids.bedtime' => 'L\'heure du coucher',
			'kids.bedtimeHint' => 'Le code PIN parental est nécessaire pour utiliser ce profil pendant ces heures.',
			'kids.bedtimeStart' => 'L\'heure du coucher commence',
			'kids.bedtimeEnd' => 'L\'heure du coucher se termine',
			'kids.timeLimitReached' => 'Le temps de visionnage est terminé pour aujourd\'hui',
			'kids.bedtimeReached' => 'C\'est l\'heure du coucher',
			'kids.timeLimitParentHint' => 'Demandez à un parent de saisir son PIN pour continuer cette session.',
			'kids.parentUnlock' => 'Déverrouillage parental',
			'kids.backupProfile' => 'Sauvegarder le profil des enfants',
			'kids.backupExplain' => 'Sauvegardez le nom enregistré, le caractère, les restrictions, l’apparence et les exclusions de visualisation locale de ce profil. Les codes PIN parents, les connexions au serveur, les téléchargements et la progression de la lecture sur le serveur ne sont pas inclus.',
			'kids.saveBackupFile' => 'Enregistrer le fichier de sauvegarde',
			'kids.copyBackup' => 'Copier le texte de sauvegarde',
			'kids.backupSaved' => ({required Object path}) => 'Sauvegarde du profil des enfants enregistrée dans ${path}',
			'kids.backupCopied' => 'Sauvegarde du profil des enfants copiée',
			'kids.backupFailed' => 'Impossible d\'enregistrer la sauvegarde du profil des enfants. Veuillez réessayer.',
			'kids.restoreProfile' => 'Restaurer le profil des enfants',
			'kids.chooseBackupFile' => 'Choisissez le fichier de sauvegarde',
			'kids.pasteBackup' => 'Coller le texte de sauvegarde',
			'kids.backupText' => 'Sauvegarde du profil des enfants JSON',
			'kids.pasteFromClipboard' => 'Coller depuis le presse-papiers',
			'kids.restoreReview' => 'Vérifiez ces paramètres restaurés, puis enregistrez pour créer un nouveau profil d\'enfant en utilisant vos connexions serveur actuelles. Les profils existants ne sont pas écrasés. Les sélections de bibliothèques et les exclusions d\'affichage correspondent uniquement aux mêmes ID de serveur/bibliothèque.',
			'kids.restoreInvalid' => 'Il ne s\'agit pas d\'une sauvegarde de profil d\'enfant prise en charge valide. Choisissez une sauvegarde JSON du profil pour enfants Luroka.',
			'kids.deleteProfile' => 'Supprimer le profil des enfants',
			'kids.deleteExplain' => ({required Object name}) => 'Supprimer ${name} de Luroka ? Leurs paramètres locaux, téléchargements et exclusions de visualisation seront supprimés. Votre compte serveur et votre historique côté serveur resteront. Créez d\'abord une sauvegarde si vous souhaitez restaurer le profil ultérieurement.',
			'kids.profileDeleted' => 'Profil des enfants supprimé',
			'kids.allowedLibraries' => 'Bibliothèques autorisées',
			'kids.unavailableLibrary' => 'Bibliothèque précédemment sélectionnée (actuellement indisponible)',
			'kids.allLibraries' => 'Autoriser toutes les bibliothèques de films et de séries télévisées connectées',
			'kids.librariesExplain' => 'Désactivez cette option pour choisir des bibliothèques spécifiques. Les règles d\'âge et d\'animation s\'appliquent toujours dans les bibliothèques sélectionnées. Les nouvelles bibliothèques ne sont pas ajoutées automatiquement lors de l\'utilisation d\'une sélection.',
			'kids.librariesUnavailable' => 'Aucune bibliothèque de films ou de télévision n\'est chargée. Connectez-vous au serveur et ouvrez les bibliothèques, puis revenez ici pour choisir.',
			'kids.noLibrariesSelected' => 'Aucune bibliothèque sélectionnée : cet enfant ne verra aucun titre.',
			'kids.animationOnly' => 'Animation uniquement',
			'kids.animationExplain' => 'Affichez uniquement les titres étiquetés avec le genre Animation sur votre serveur. Cela ne remplace pas la limite d\'âge : l\'animation peut également être destinée aux adultes. Les métadonnées de genre manquantes sont masquées.',
			'kids.allowUnrated' => 'Autoriser les titres sans limite d\'âge',
			'kids.unratedExplain' => 'Désactivé par défaut. Lorsqu\'elles sont activées, des classifications manquantes ou non classées peuvent apparaître si la bibliothèque et les règles d\'animation le permettent. Leur adéquation ne peut pas être vérifiée par l’âge. Les classements connus au-dessus de la limite d’âge et les classements non reconnus restent masqués.',
			'kids.whoIsWatching' => 'Qui regarde ?',
			'kids.chooseAdventure' => 'Un petit monde de grandes aventures.',
			'kids.chooseProfile' => 'Choisissez votre espace. Faites-en une soirée cinéma.',
			'kids.welcome' => ({required Object name}) => 'Bonjour, ${name} !',
			'kids.welcomeOlder' => ({required Object name}) => 'Votre prochaine grande histoire, ${name}.',
			'kids.homeSubtitle' => 'De grandes aventures. Petites découvertes. Tout pour toi.',
			'kids.homeSubtitleOlder' => 'Trouvez un nouveau favori. Reprenez là où vous vous êtes arrêté.',
			'kids.featured' => 'La grande aventure d\'aujourd\'hui',
			'kids.featuredOlder' => 'Sous les projecteurs',
			'kids.moreInfo' => 'Plus d\'informations',
			'kids.movies' => 'Films',
			'kids.shows' => 'Séries TV',
			'kids.profiles' => 'Profils',
			'kids.adultBadge' => 'Adultes',
			'kids.avatar' => 'Choisissez votre personnage',
			'kids.avatarExplorer' => 'Explorateur de l\'espace',
			'kids.avatarFox' => 'Renard',
			'kids.avatarDinosaur' => 'Dinosaure',
			'kids.avatarRobot' => 'Robots',
			'kids.avatarChildArtist' => 'Petit artiste',
			'kids.avatarChildSkater' => 'Petit patineur',
			'kids.avatarSunrisePerson' => 'Portrait au lever du soleil',
			'kids.avatarOceanPerson' => 'Portrait d\'océan',
			'kids.avatarCat' => 'Chat curieux',
			'kids.avatarDog' => 'Chien heureux',
			'kids.avatarPanda' => 'Panda',
			'kids.avatarOwl' => 'Chouette',
			'kids.avatarBear' => 'Ours',
			'kids.continueAdventure' => 'Continuez l\'aventure',
			'kids.freshStories' => 'De nouvelles histoires à découvrir',
			'kids.yourMovies' => 'Favoris du cinéma',
			'kids.yourShows' => 'Encore un épisode',
			'kids.emptyHint' => 'De nouvelles aventures apparaîtront ici lorsque votre serveur disposera de titres avec une classification d\'âge autorisée.',
			'kids.title' => 'Luroka pour enfants',
			'kids.addProfile' => 'Ajouter un profil d\'enfant',
			'kids.parentalControls' => 'Contrôle parental',
			'kids.parentPin' => 'Code PIN parental',
			'kids.setParentPin' => 'Définir le code PIN parental',
			'kids.changeParentPin' => 'Modifier le code PIN parental',
			'kids.pinExplain' => 'Ce code PIN protège les profils adultes et le contrôle parental sur cet appareil.',
			'kids.name' => 'Nom de l\'enfant',
			'kids.ageGroup' => 'Classe d\'âge autorisée',
			'kids.allAges' => 'Tous âges · G, TV-Y, TV-G, U',
			'kids.age7' => 'Jusqu\'à 7 · également PG, TV-PG, TV-Y7',
			'kids.age12' => 'Jusqu\'à 12 · également 12 et 12A',
			'kids.age16' => 'Jusqu\'à 16 · également PG-13, TV-14, 15 et 16',
			'kids.ratingExplain' => 'Les titres dépassant la limite d’âge et les classifications non reconnues sont masqués. Les titres sans note sont masqués, sauf si vous les autorisez ci-dessous. Les épisodes non classés peuvent hériter d\'une classification de série approuvée. Les notes dépendent des métadonnées de votre serveur.',
			'kids.theme' => 'Apparition des enfants',
			'kids.themeExplain' => 'Utilisez un thème coloré lorsque ce profil est actif.',
			'kids.sharedLogin' => 'Utilise votre connexion au serveur existante. La progression et le statut surveillé des Plex/Emby restent partagés. Les restrictions et les profils des enfants sont stockés sur cet appareil.',
			'kids.hideWatched' => 'Masquer le visionnage des enfants dans mon programme Continuer à regarder',
			'kids.hideExplain' => 'Masquez les films et les séries entières diffusés par les profils d\'enfants sur cet appareil. Cela ne les supprime pas de votre bibliothèque et ne modifie pas l\'historique du serveur.',
			'kids.clearHistory' => 'Réinitialiser les exclusions de visionnage pour les enfants',
			'kids.historyReset' => 'Réinitialisation des exclusions de visionnage pour les enfants',
			'kids.blocked' => 'Ce titre n\'est pas disponible dans ce profil d\'enfant.',
			'kids.switchProfile' => 'Changer de profil',
			'kids.manageFromAdult' => 'Passez à un profil adulte pour gérer les paramètres.',
			'kids.noConnections' => 'Connectez un serveur à votre profil adulte avant d\'ajouter un profil enfant.',
			'kids.created' => 'Profil enfant créé',
			'kids.updated' => 'Profil des enfants mis à jour',
			'kids.saveFailed' => 'Impossible d\'enregistrer le contrôle parental. Veuillez réessayer.',
			'kids.kidsBadge' => 'Enfants',
			'lurokaDiscovery.setupIntro' => 'Découvrir fonctionne sans compte. Connectez TMDb pour voir les tendances de la semaine.',
			'lurokaDiscovery.enterKeyManually' => 'Saisir la clé manuellement',
			'lurokaDiscovery.keyHelp' => 'Utilisez une clé API ou un jeton d’accès en lecture de themoviedb.org/settings/api. Il est enregistré sur cet appareil.',
			'lurokaDiscovery.title' => 'Découvrir',
			'lurokaDiscovery.chooseLibraryHint' => 'Choisissez une bibliothèque à explorer',
			'lurokaDiscovery.chooseCopyHint' => 'Disponible dans plusieurs bibliothèques. Choisissez votre copie préférée.',
			'lurokaDiscovery.weeklyMovies' => 'Films tendances cette semaine · TMDb',
			'lurokaDiscovery.weeklyShows' => 'Émissions tendances cette semaine · TMDb',
			'lurokaDiscovery.weeklyLibrary' => 'Tendance cette semaine · Dans votre bibliothèque',
			'lurokaDiscovery.popularLibrary' => 'Populaire actuellement · Dans votre bibliothèque · Cinemeta',
			'lurokaDiscovery.publicFeedError' => 'La découverte Cinemeta n\'est pas disponible. Veuillez réessayer.',
			'lurokaDiscovery.oscars' => 'Oscars · Gagnants du meilleur film',
			'lurokaDiscovery.imdb100' => 'IMDb Top 100 des films · Instantané de septembre 2026',
			'lurokaDiscovery.imdbTv100' => 'IMDb Top 100 des émissions · Instantané de septembre 2026',
			'lurokaDiscovery.emmyComedy' => 'Emmys · Gagnants des séries comiques · 1971-2026',
			'lurokaDiscovery.emmys' => 'Emmys · Gagnants des séries dramatiques · 1966-2026',
			'lurokaDiscovery.bafta' => 'BAFTA · Gagnants du meilleur film',
			'lurokaDiscovery.cannes' => 'Cannes · Palme d\'Or',
			'lurokaDiscovery.awardsNote' => 'Les collections de récompenses comprennent l\'Oscar du meilleur film historique, les lauréats des Emmy dramatiques/comédies et les sélections élargies des BAFTA/Cannes. Les titres gagnants répétés apparaissent une fois. L\'adhésion utilise des historiques de catégories de récompenses et des faits Wikidata. Les listes des 100 meilleurs films/émissions IMDb conservent les instantanés des graphiques de septembre 2026 à partir de mmdju/imdb-top250-api. Seules les correspondances dans vos bibliothèques en ligne visibles apparaissent ; la taille de la collection dépend de la disponibilité de la bibliothèque.',
			'lurokaDiscovery.attribution' => 'Les listes de popularité publiques, les métadonnées et les classements IMDb sont fournis par Cinemeta ; ses listes populaires ne sont pas des graphiques de visualisation hebdomadaires. Ce produit utilise le TMDB API mais n\'est ni approuvé ni certifié par TMDB. Les tendances hebdomadaires optionnelles TMDb reflètent l\'intérêt pour TMDb, et non l\'affichage des chiffres. Les partitions conservent leurs étiquettes de source.',
			'lurokaDiscovery.tmdbSettings' => 'Sources de découverte',
			'lurokaDiscovery.setupDescription' => 'La découverte Cinemeta fonctionne immédiatement sans compte : films et émissions populaires, classements IMDb et lauréats. Connectez éventuellement TMDb pour les tendances hebdomadaires à l\'aide d\'une clé API ou d\'un jeton d\'accès en lecture API depuis themovedb.org/settings/api. Votre identifiant est stocké sur cet appareil.',
			'lurokaDiscovery.apiKey' => 'Clé TMDb API/jeton d\'accès en lecture',
			'lurokaDiscovery.connect' => 'Connectez TMDb',
			'lurokaDiscovery.connecting' => 'Connexion…',
			'lurokaDiscovery.connected' => 'TMDb connecté · Tendances hebdomadaires et récompenses activées',
			'lurokaDiscovery.builtInKeyNote' => 'Fonctionnant sur la clé partagée intégrée Luroka de Luroka. Ajoutez votre propre clé gratuite ci-dessous pour des limites de débit dédiées et un contrôle total.',
			'lurokaDiscovery.disconnect' => 'Déconnecter TMDb',
			'lurokaDiscovery.invalidKey' => 'Impossible de valider TMDb. Vérifiez vos informations d\'identification et votre connexion Internet.',
			'lurokaDiscovery.feedError' => 'La découverte TMDb n\'est pas disponible. Veuillez réessayer.',
			'lurokaDiscovery.allTitles' => 'Tous les titres',
			'lurokaDiscovery.available' => 'Dans votre bibliothèque',
			'lurokaDiscovery.checking' => 'Vérification de vos bibliothèques…',
			'lurokaDiscovery.availabilityUnknown' => 'Certaines bibliothèques n\'ont pas pu être vérifiées. Essayez de rafraîchir.',
			'lurokaDiscovery.noAvailable' => 'Aucun titre correspondant trouvé dans les bibliothèques vérifiées.',
			'lurokaDiscovery.sourceInfo' => 'Tendances hebdomadaires et lauréats sélectionnés · TMDb',
			'lurokaDiscovery.configure' => 'Paramètres de découverte',
			'lurokaDiscovery.filterOwned' => 'Dans mes bibliothèques',
			'lurokaDiscovery.statusRetry' => 'Impossible de vérifier Seerr · Réessayer',
			'app.title' => 'Luroka',
			'appIcon.title' => 'Icône de l\'application',
			'appIcon.defaultIcon' => 'Par défaut',
			'appIcon.current' => 'Icône actuelle',
			'appIcon.locked' => 'Avantage de supporter',
			'appIcon.lockedHint' => 'Les icônes alternatives sont un avantage des supporters.',
			'appIcon.changeFailed' => 'Impossible de changer l\'icône de l\'application',
			'appIcon.launcherHint' => 'La nouvelle icône apparaît sur votre écran d\'accueil une fois que vous quittez Luroka.',
			'appIcon.tvLauncherHint' => 'La nouvelle bannière apparaît une fois que vous quittez Luroka. Android TV peut continuer à afficher l\'ancien jusqu\'au redémarrage du téléviseur.',
			'appIcon.names.midnight' => 'Minuit',
			'appIcon.names.ember' => 'Braise',
			'appIcon.names.paper' => 'Papier',
			'appIcon.names.oled' => 'OLED',
			'appIcon.names.line' => 'Ligne',
			'appIcon.names.ocean' => 'Océan',
			'appIcon.names.ultraviolet' => 'Ultra-violet',
			'appIcon.names.matcha' => 'Matcha',
			'appIcon.names.sunset' => 'Coucher de soleil',
			'appIcon.names.gold' => 'Or',
			'appIcon.names.titanium' => 'Titane',
			'appIcon.names.glass' => 'Verre',
			'appIcon.names.crt' => 'CRT',
			'appIcon.names.vhs' => 'VHS',
			'appIcon.names.synthwave' => 'Synthwave',
			'appIcon.names.pixel' => 'Pixels',
			'appIcon.names.neon' => 'Néon',
			'appIcon.names.sticker' => 'Autocollant',
			'appIcon.names.ticket' => 'Billet',
			'appIcon.names.pop' => 'Pop',
			'appIcon.names.strata' => 'Strates',
			'appIcon.names.facet' => 'Facette',
			'appIcon.names.tilde' => 'Tilde',
			'auth.plexQrSignIn' => 'Se connecter à Plex avec un code QR',
			'auth.setUpWithPhone' => 'Configurer avec le téléphone',
			'auth.loadingRestoredData' => 'Chargement de vos profils et connexions restaurés…',
			'auth.loadingRestoredDataFailed' => 'Impossible de charger les données restaurées. Réessayez ou rouvrez Luroka.',
			'auth.connectTv' => 'Connecter une télévision',
			'auth.restoreEncryptedBackup' => 'Restaurer une sauvegarde chiffrée',
			'auth.restoreCloudBackup' => 'Restaurer une sauvegarde cloud',
			'auth.saveEncryptedBackup' => 'Enregistrer la sauvegarde chiffrée',
			'auth.backupSaved' => 'Sauvegarde enregistrée',
			'auth.createEncryptedBackup' => 'Créer une sauvegarde chiffrée',
			'auth.confirmBackupPassword' => 'Confirmer le mot de passe',
			'auth.enterBackupPassword' => 'Saisissez un mot de passe.',
			'auth.confirmBackupPasswordError' => 'Saisissez un mot de passe et confirmez-le.',
			'auth.restoreBackupAction' => 'Restaurer',
			'auth.backupCreateInstructions' => 'Inclut les profils, les identifiants des serveurs et les données de visionnage locales. Gardez le mot de passe en lieu sûr ; il est nécessaire à la restauration.',
			'auth.backupRestoreInstructions' => 'Saisissez le mot de passe ou le code de récupération cloud utilisé pour créer cette sauvegarde. La restauration nécessite une base de profils vide.',
			'auth.backupCreateFailed' => 'Impossible de créer la sauvegarde chiffrée.',
			'auth.backupRestoreFailed' => 'Impossible de restaurer cette sauvegarde. Vérifiez le mot de passe et utilisez une installation vide.',
			'auth.recoveryCodeStep' => 'Étape 2 sur 3 : Enregistrez votre code de récupération',
			'auth.backupNotUploaded' => 'Pas encore envoyé. Terminez l’étape 3 et attendez la confirmation de création de la sauvegarde cloud avant de la restaurer.',
			'auth.recoveryCodeSavedContinue' => 'J’ai enregistré mon code — continuer',
			'auth.recoveryCodeSaveFile' => 'Enregistrer le code dans un fichier',
			'auth.recoveryCodeShowQr' => 'Afficher le code QR',
			'auth.recoveryCodeHideQr' => 'Masquer le code QR',
			'auth.recoveryCopied' => 'Code de récupération copié. Enregistrez-le dans un endroit privé.',
			'auth.recoveryCopyFailed' => 'Impossible de copier le code de récupération.',
			'auth.recoverySaveDialog' => 'Enregistrer le code de récupération en privé',
			'auth.recoverySaved' => 'Code de récupération enregistré. Gardez le fichier privé.',
			'auth.recoverySaveFailed' => 'Impossible d’enregistrer le code de récupération. Essayez plutôt de le copier.',
			'auth.cloudRestoreApplyFailed' => 'La sauvegarde a été téléchargée, mais n’a pas pu être restaurée sur cet appareil. Réessayez ou contactez l’assistance.',
			'auth.cloudBackupNotFound' => 'Aucune sauvegarde cloud ne correspond à ce code. Sur l’appareil d’origine, terminez l’étape 3 et attendez la confirmation de création de la sauvegarde. Vérifiez que vous utilisez le code enregistré pour cette sauvegarde ; elle a aussi pu expirer ou être supprimée.',
			'auth.cloudBackupConnectionFailed' => 'Impossible de se connecter au service de sauvegarde. Vérifiez votre connexion Internet et réessayez.',
			'auth.cloudBackupInvalidFormat' => 'Le code de récupération ou le format de la sauvegarde n’a pas pu être lu. Vérifiez le code complet et réessayez.',
			'auth.cloudClockError' => 'L’expiration ne correspond pas à l’heure de cet appareil. Vérifiez la date et l’heure automatiques, puis réessayez.',
			'auth.cloudServiceResponseError' => 'Le service de sauvegarde a renvoyé une réponse invalide. Réessayez plus tard.',
			'auth.cloudCodeInvalid' => 'Le code de récupération est incomplet ou invalide. Saisissez le code complet, y compris lrb1-.',
			'auth.cloudContentsInvalid' => 'La sauvegarde a été trouvée, mais cette version de Luroka ne peut pas la lire.',
			'auth.recoveryQrPhoto' => 'Choisir une photo du QR de sauvegarde',
			'auth.recoverySent' => 'Code envoyé. Vérifiez la sauvegarde sur le téléviseur.',
			'auth.recoveryUseBrowser' => 'Restaurer dans ce navigateur',
			'auth.cloudReview' => 'Vérifier la sauvegarde',
			'auth.cloudIncludesConnections' => 'Contient les connexions enregistrées.',
			'auth.cloudEmptyTitle' => 'Restaurer sur une installation vide',
			'auth.cloudEmptyBody' => 'Les sauvegardes cloud ne peuvent pas être fusionnées avec les profils ou connexions existants. Sur une installation vide, choisissez « Restaurer la sauvegarde cloud » à l’accueil et saisissez votre code de récupération.',
			'auth.cloudServiceBusy' => 'Le service de sauvegarde est occupé. Patientez un instant et réessayez.',
			'auth.cloudStepChoose' => 'Étape 1 sur 3 : Choisir les profils',
			'auth.cloudStepUpload' => 'Étape 3 sur 3 : Envoyer la sauvegarde',
			'auth.cloudUploadUncertainTitle' => 'État de l’envoi inconnu',
			'auth.cloudUploadUncertain' => 'L’envoi n’a pas pu être confirmé. Il est peut-être terminé. Conservez votre code de récupération et réessayez depuis cet écran pour vérifier la même sauvegarde.',
			'auth.cloudUploadFailedTitle' => 'Sauvegarde non envoyée',
			'auth.cloudUploadFailed' => 'La sauvegarde n’a pas été envoyée. Vérifiez la sélection et réessayez.',
			'auth.cloudBackupOpenFailed' => 'Impossible d’ouvrir la sauvegarde. Vérifiez votre code de récupération et réessayez.',
			'auth.cloudBackupSelectProfiles' => 'Sélectionnez les profils à inclure. La sauvegarde est chiffrée avant l’envoi et reste disponible pendant 90 jours.',
			'auth.cloudBackupIncludeLogins' => 'Inclure les identifiants enregistrés des serveurs et intégrations',
			'auth.cloudBackupLoginsWarning' => 'Inclut les comptes Plex liés et les autres identifiants enregistrés pour faciliter la reconnexion. Toute personne disposant du code de récupération pourrait les utiliser.',
			'auth.cloudBackupNoLogins' => 'Sans identifiants enregistrés, vous devrez reconnecter les serveurs après la restauration.',
			'auth.pairingHttpPhoneTitle' => 'Utiliser HTTP pour ce serveur ?',
			'auth.pairingHttpPhoneWarning' => 'Vos identifiants de serveur et votre trafic multimédia ne seront pas chiffrés. Les personnes sur le réseau pourraient les lire. HTTPS est recommandé. Le transfert Luroka reste chiffré.',
			'auth.pairingHttpTvTitle' => 'Utiliser un serveur non chiffré ?',
			'auth.pairingHttpTvWarning' => 'Votre téléphone a choisi HTTP. Les personnes sur ce réseau pourraient lire le jeton d’accès de votre télévision et le trafic multimédia. Utilisez uniquement un réseau de confiance. HTTPS est recommandé.',
			'auth.pairingUseHttp' => 'Utiliser HTTP',
			'auth.pairingTvTitle' => 'Connecter Jellyfin ou Emby avec votre téléphone',
			'auth.pairingIntegrationTitle' => ({required Object name}) => 'Configurer ${name} avec votre téléphone',
			'auth.pairingScanIntegration' => ({required Object section, required Object scan}) => 'Sur votre téléphone, ouvrez les réglages de Luroka → ${section} → ${scan}. Le code expire dans cinq minutes.',
			'auth.pairingPhoneIntro' => 'Configurez un serveur multimédia ou une intégration sans utiliser la télécommande pour la saisie. Scannez le code du téléviseur et comparez les chiffres.',
			'auth.pairingIntegrationHint' => 'Ces réglages sont chiffrés pour votre téléviseur. Vérifiez-les et terminez la configuration sur celui-ci.',
			'auth.pairingFinishOnTv' => 'Connexion envoyée. Terminez la configuration sur votre téléviseur.',
			'auth.pairingUsernameOrEmail' => 'Nom d’utilisateur ou adresse e-mail',
			'auth.pairingSeerrOptional' => 'Pour envoyer uniquement l’URL, laissez les deux champs de connexion vides.',
			'auth.pairingIntegrationInvalid' => 'Vérifiez les champs et réessayez.',
			'auth.pairingSeerrHttpWarning' => 'Votre téléviseur enverra votre mot de passe Seerr via une connexion non chiffrée. Continuez uniquement sur un réseau de confiance.',
			'auth.pairingScanInvitation' => 'Scannez avec votre téléphone. L’invitation expire dans cinq minutes.',
			'auth.pairingWaitForPhone' => 'En attente de la connexion de votre téléphone…',
			'auth.pairingComparePhone' => 'Comparez ce code avec celui de votre téléphone :',
			'auth.pairingConfirmOnPhone' => 'Si les codes correspondent, confirmez sur votre téléphone.',
			'auth.pairingAdultOnly' => 'L’association est disponible uniquement depuis un profil adulte.',
			'auth.pairingProfileChanged' => 'L’accès au profil a changé. L’association a été annulée.',
			'auth.pairingServiceUnavailable' => 'Le service d’association est indisponible. Réessayez ou saisissez le serveur manuellement.',
			'auth.pairingExpired' => 'L’association a expiré ou a été interrompue. Recommencez.',
			'auth.pairingVerifyFailed' => 'Impossible de vérifier le serveur et le compte. Recommencez l’association.',
			'auth.pairingScanOrPaste' => 'Scannez le code de la télévision ou collez l’invitation.',
			'auth.pairingScanTv' => 'Scanner le code de la télévision',
			'auth.pairingTvInvitation' => 'Invitation de la télévision',
			'auth.pairingCheckTvCode' => ({required Object code}) => 'Vérifiez que votre télévision affiche le même code : ${code}',
			'auth.pairingCodesMatch' => 'Les codes correspondent',
			'auth.recoveryCodeLabel' => 'Code de récupération',
			'auth.recoveryCodeScan' => 'Scanner le code de récupération',
			'auth.pairingRecoveryInstructions' => 'Scannez ou collez votre code de récupération enregistré. Il sera chiffré pour votre télévision.',
			'auth.pairingSendTv' => 'Envoyer à la télévision',
			'auth.pairingServerLoginHint' => 'Connectez-vous à votre serveur. Votre mot de passe est envoyé à ce serveur, pas à Luroka.',
			'auth.recoveryCodeWarning' => 'Ce code est nécessaire pour restaurer ou supprimer votre sauvegarde. Toute personne qui le possède peut accéder à la sauvegarde. Si vous le perdez, Luroka ne peut pas le récupérer.',
			'auth.recoveryCodePrivateFile' => 'Copiez ou enregistrez le code uniquement dans un endroit privé. Le fichier enregistré contenant le code n’est pas chiffré.',
			'auth.recoveryCodePhoneInstructions' => 'Conservez une copie privée de ce code. Pour restaurer sur votre téléphone, ouvrez l’option de restauration cloud de Luroka et choisissez de scanner le code de récupération.',
			'auth.signInWithPlex' => 'Se connecter avec Plex',
			'auth.showQRCode' => 'Afficher le code QR',
			'auth.authenticate' => 'S\'authentifier',
			'auth.authenticationTimeout' => 'Délai d\'authentification expiré. Veuillez réessayer.',
			'auth.scanQRToSignIn' => 'Scannez ce QR code pour vous connecter',
			'auth.waitingForAuth' => 'En attente d\'authentification...\nConnectez-vous depuis votre navigateur.',
			'auth.useBrowser' => 'Utiliser le navigateur',
			'auth.or' => 'ou',
			'auth.connectToMediaBrowser' => ({required Object product}) => 'Se connecter à ${product}',
			'auth.quickConnect' => 'Quick Connect',
			'auth.useQuickConnect' => 'Utiliser Quick Connect',
			'auth.quickConnectInstructions' => 'Ouvrez Quick Connect dans Jellyfin et saisissez ce code.',
			'auth.quickConnectWaiting' => 'En attente d\'approbation…',
			'auth.quickConnectCancel' => 'Annuler',
			'auth.quickConnectExpired' => 'Quick Connect a expiré. Réessayez.',
			'auth.localDataRecoveryRequired' => 'Luroka n’a pas pu récupérer en toute sécurité les données locales de connexion et de lecture en attente. Veuillez vous reconnecter.',
			'auth.pinCheckRejected' => 'La vérification du code PIN Plex a été refusée',
			'common.cancel' => 'Annuler',
			'common.save' => 'Enregistrer',
			'common.close' => 'Fermer',
			'common.clear' => 'Effacer',
			'common.reset' => 'Réinitialiser',
			'common.later' => 'Plus tard',
			'common.submit' => 'Soumettre',
			'common.confirm' => 'Confirmer',
			'common.retry' => 'Réessayer',
			'common.logout' => 'Se déconnecter',
			'common.unknown' => 'Inconnu',
			'common.refresh' => 'Rafraîchir',
			'common.yes' => 'Oui',
			'common.no' => 'Non',
			'common.delete' => 'Supprimer',
			'common.edit' => 'Modifier',
			'common.shuffle' => 'Mélanger',
			'common.addTo' => 'Ajouter à…',
			'common.createNew' => 'Créer',
			'common.connect' => 'Se connecter',
			'common.disconnect' => 'Se déconnecter',
			'common.play' => 'Lire',
			'common.pause' => 'Pause',
			'common.resume' => 'Reprendre',
			'common.error' => 'Erreur',
			'common.search' => 'Recherche',
			'common.home' => 'Accueil',
			'common.back' => 'Retour',
			'common.settings' => 'Paramètres',
			'common.mute' => 'Couper le son',
			'common.ok' => 'OK',
			'common.off' => 'Désactivé',
			'common.options' => 'Options',
			'common.seasonNumber' => ({required Object number}) => 'Saison ${number}',
			'common.episodeNumberTitle' => ({required Object number, required Object title}) => 'Épisode ${number} – ${title}',
			'common.chapterNumber' => ({required Object number}) => 'Chapitre ${number}',
			'common.reconnect' => 'Se reconnecter',
			'common.viewAll' => 'Tout afficher',
			'common.serversUnreachable' => 'Serveurs inaccessibles',
			'common.loading' => 'Chargement...',
			'common.fullscreen' => 'Plein écran',
			'common.exitFullscreen' => 'Quitter le plein écran',
			'common.ratingSource.critic' => 'Critiques',
			'common.ratingSource.audience' => 'Public',
			'common.ratingSource.imdb' => 'IMDb',
			'common.ratingSource.tmdb' => 'TMDB',
			'common.ratingSource.rottenTomatoes' => 'Rotten Tomatoes',
			'common.ratingSource.simkl' => 'Simkl',
			'common.ratingSource.mal' => 'MyAnimeList',
			'common.ratingSource.anilist' => 'AniList',
			'common.ratingSource.trakt' => 'Trakt',
			'common.ratingSource.rottenTomatoesCritic' => 'Critiques Rotten Tomatoes',
			'common.ratingSource.rottenTomatoesAudience' => 'Public Rotten Tomatoes',
			'common.ratingSource.metacritic' => 'Metacritic',
			'common.ratingSource.letterboxd' => 'Letterboxd',
			'common.notAvailable' => 'N/A',
			'common.url' => 'URL',
			'common.letterKeys' => 'ABC',
			'common.mediaKind.movie' => 'Film',
			'common.mediaKind.show' => 'Série',
			'common.mediaKind.season' => 'Saison',
			'common.mediaKind.episode' => 'Épisode',
			'common.mediaKind.artist' => 'Artiste',
			'common.mediaKind.album' => 'Album',
			'common.mediaKind.track' => 'Titre',
			'common.mediaKind.collection' => 'Collection',
			'common.mediaKind.playlist' => 'Playlist',
			'common.mediaKind.clip' => 'Clip',
			'common.mediaKind.photo' => 'Photo',
			'common.mediaKind.folder' => 'Dossier',
			'common.stay' => 'Rester',
			'common.exitApp' => 'Quitter',
			'common.exitAppBody' => 'Êtes-vous sûr de vouloir quitter Luroka ?',
			'tvHints.select' => 'Sélectionnez',
			'tvHints.browse' => 'Parcourir',
			'tvHints.back' => 'Retour',
			'screens.licenses' => 'Licences',
			'screens.switchProfile' => 'Changer de profil',
			'screens.subtitleStyling' => 'Configuration des sous-titres',
			'screens.mpvConfig' => 'mpv.conf',
			'screens.logs' => 'Journaux',
			'mediaExtras.trailers' => 'Remorques',
			'mediaExtras.featurettes' => 'Featurettes',
			'mediaExtras.interviews' => 'Entretiens',
			'mediaExtras.deletedScenes' => 'Scènes supprimées',
			'mediaExtras.behindTheScenes' => 'Dans les coulisses',
			'mediaExtras.scenesAndClips' => 'Scènes et extraits',
			'mediaExtras.other' => 'Autres extras',
			'update.available' => 'Mise à jour disponible',
			'update.versionAvailable' => ({required Object version}) => 'Version ${version} disponible',
			'update.currentVersion' => ({required Object version}) => 'Actuelle : ${version}',
			'update.skipVersion' => 'Ignorer cette version',
			'update.viewRelease' => 'Voir les notes de version',
			'update.latestVersion' => 'Vous utilisez la dernière version',
			'update.checkFailed' => 'Échec de la vérification des mises à jour',
			'supporter.title' => 'Supporteur Luroka',
			'supporter.intro' => 'Un achat unique qui soutient le développement de Luroka et débloque des extras cosmétiques :',
			'supporter.presetThemes' => 'Thèmes prédéfinis',
			'supporter.presetThemesDescription' => 'Braise, Glacier, Forêt, Prune et Papier',
			'supporter.customTheme' => 'Thème personnalisé',
			'supporter.customThemeDescription' => 'Choisissez vous-même chaque couleur',
			'supporter.appIcons' => 'Icônes d\'application',
			'supporter.appIconsDescription' => 'Choisissez une autre icône Luroka',
			'supporter.buy' => ({required Object price}) => 'Acheter pour ${price}',
			'supporter.loadingPrice' => 'Chargement du prix...',
			'supporter.restore' => 'Restaurer les achats',
			'supporter.pending' => 'Votre achat est en attente de paiement ou d\'approbation. Les extras se débloquent dès que le magasin le termine.',
			'supporter.thankYouTitle' => 'Merci de soutenir Luroka',
			'supporter.thankYouBody' => 'Vos extras Supporter sont débloqués.',
			'supporter.tileSubtitle' => 'Débloquez des thèmes et des icônes d\'application avec un achat unique',
			'supporter.tileSubtitleThemesOnly' => 'Débloquez des thèmes avec un achat unique',
			'supporter.tileUnlocked' => 'Merci pour votre soutien',
			'supporter.errors.storeUnavailable' => 'Les achats ne sont pas disponibles. Vérifiez que vous êtes connecté à la boutique et que les achats sont autorisés sur cet appareil.',
			'supporter.errors.productNotFound' => 'L\'achat Supporter n\'est pas disponible dans votre magasin pour le moment.',
			'supporter.errors.productQueryFailed' => 'Impossible de charger le prix. Vérifiez votre connexion et réessayez.',
			'supporter.errors.purchaseFailed' => 'L\'achat n\'a pas abouti. Essayer à nouveau.',
			'supporter.errors.restoreFailed' => 'Impossible de joindre le magasin pour restaurer votre achat. Essayer à nouveau.',
			'supporter.errors.nothingToRestore' => 'Aucun achat Supporter n\'a été trouvé pour ce compte de magasin.',
			'settings.title' => 'Paramètres',
			'settings.supportDeveloper' => 'Soutenir Luroka',
			'settings.supportDeveloperDescription' => 'Faites un don via Liberapay pour financer le développement',
			'settings.language' => 'Langue',
			'settings.theme' => 'Thème',
			'settings.appearance' => 'Apparence',
			'settings.videoPlayback' => 'Lecture vidéo',
			'settings.videoPlaybackDescription' => 'Configurer le comportement de lecture',
			'settings.advanced' => 'Avancé',
			'settings.episodePosterMode' => 'Style de l’affiche de l’épisode',
			'settings.seriesPoster' => 'Affiche de la série',
			'settings.seasonPoster' => 'Affiche de la saison',
			'settings.episodeThumbnail' => 'Miniature',
			'settings.homeHeroSize' => 'Taille du carrousel',
			'settings.homeHeroSizeSmall' => 'Petit',
			'settings.homeHeroSizeMedium' => 'Moyen',
			'settings.homeHeroSizeLarge' => 'Grand',
			'settings.secondsLabel' => 'Secondes',
			'settings.minutesLabel' => 'Minutes',
			'settings.secondsShort' => 's',
			'settings.minutesShort' => 'm',
			'settings.durationHint' => ({required Object min, required Object max}) => 'Saisissez la durée (${min}–${max})',
			'settings.systemTheme' => 'Système',
			'settings.lightTheme' => 'Givre',
			'settings.darkTheme' => 'Graphite',
			'settings.oledTheme' => 'OLED',
			'settings.libraryDensity' => 'Densité des bibliothèques',
			'settings.desktopTextSize' => 'Text size',
			'settings.displayScale' => 'Échelle d\'affichage',
			'settings.compact' => 'Compact',
			'settings.comfortable' => 'Confortable',
			'settings.gridSpacing' => 'Espacement de la grille',
			'settings.gridSpacingTight' => 'Resserré',
			'settings.gridSpacingNormal' => 'Normal',
			'settings.gridSpacingSpacious' => 'Aéré',
			'settings.tvCornerSpotlightBackdrop' => 'Illustration en vedette dans le coin',
			'settings.tvCornerSpotlightBackdropDescription' => 'Afficher l’illustration en vedette dans le coin supérieur droit plutôt qu’en plein écran',
			'settings.viewMode' => 'Mode d\'affichage',
			'settings.gridView' => 'Grille',
			'settings.listView' => 'Liste',
			'settings.continueWatchingAction' => 'Action de « Continuer à regarder »',
			'settings.continueWatchingPlay' => 'Lire',
			'settings.continueWatchingDetails' => 'Ouvrir les détails',
			'settings.episodeAction' => 'Action des épisodes',
			'settings.episodePlay' => 'Lire',
			'settings.episodeDetails' => 'Ouvrir les détails',
			'settings.useGlobalHubs' => 'Utiliser la mise en page d\'accueil',
			'settings.useGlobalHubsDescription' => 'Afficher des hubs d\'accueil unifiés. Sinon, utiliser les recommandations de bibliothèque.',
			'settings.showServerNameOnHubs' => 'Afficher le nom du serveur sur les hubs',
			'settings.showServerNameOnHubsDescription' => 'Toujours afficher les noms des serveurs dans les titres des hubs.',
			'settings.groupLibrariesByServer' => 'Grouper les bibliothèques par serveur',
			'settings.groupLibrariesByServerDescription' => 'Regrouper les bibliothèques de la barre latérale par serveur multimédia.',
			'settings.alwaysKeepSidebarOpen' => 'Toujours garder la barre latérale ouverte',
			'settings.alwaysKeepSidebarOpenDescription' => 'La barre latérale reste étendue et la zone de contenu s\'adapte',
			'settings.showUnwatchedCount' => 'Afficher le nombre d’éléments non vus',
			'settings.showUnwatchedCountDescription' => 'Afficher le nombre d’épisodes non vus pour les séries et les saisons',
			'settings.showWatchedIndicators' => 'Afficher les indicateurs de visionnage',
			'settings.showWatchedIndicatorsDescription' => 'Afficher une coche sur les films, séries et épisodes déjà vus',
			'settings.showEpisodeNumberOnCards' => 'Afficher le numéro de l’épisode sur les cartes',
			'settings.showEpisodeNumberOnCardsDescription' => 'Afficher les numéros de saison et d’épisode sur les cartes d’épisode',
			'settings.showSeasonPostersOnTabs' => 'Afficher les affiches de saison sur les onglets',
			'settings.showSeasonPostersOnTabsDescription' => 'Afficher l’affiche de chaque saison au-dessus de son onglet',
			'settings.tvFullCardLayout' => 'Cartes TV plein format',
			'settings.tvFullCardLayoutDescription' => 'Utiliser des cartes TV composées uniquement d’une image, avec le nom des acteurs en surimpression',
			'settings.focusGlow' => 'Halo de sélection',
			'settings.focusGlowDescription' => 'Afficher un léger halo autour de la carte sélectionnée',
			'settings.visualEffects' => 'Effets visuels',
			'settings.visualEffectsAuto' => 'Automatique',
			'settings.visualEffectsAutoDescription' => 'Réduire automatiquement les effets sur les appareils peu puissants',
			'settings.visualEffectsFull' => 'Complets',
			'settings.visualEffectsReduced' => 'Réduits',
			'settings.visualEffectsReducedDescription' => 'Moins d’animations et d’illustrations de plus faible résolution',
			'settings.hideSpoilers' => 'Masquer les spoilers des épisodes non vus',
			'settings.hideSpoilersDescription' => 'Flouter les miniatures et descriptions des épisodes non vus',
			'settings.playerBackend' => 'Moteur de lecture',
			'settings.playerBackendDescription' => 'mpv lit plus de formats et active plus de fonctionnalités – recommandé. ExoPlayer est utile en cas d\'échec ou de bégaiement de la lecture sur cet appareil.',
			'settings.exoPlayer' => 'ExoPlayer',
			'settings.mpv' => 'mpv',
			'settings.hardwareDecoding' => 'Décodage matériel',
			'settings.hardwareDecodingDescription' => 'Utiliser l’accélération matérielle lorsqu’elle est disponible',
			'settings.playbackBuffer' => 'Tampon de lecture',
			'settings.playbackBufferAuto' => 'Auto (recommandé)',
			'settings.playbackBufferLarge' => 'Grand',
			'settings.playbackBufferExtraLarge' => 'Très grand',
			'settings.playbackBufferDescription' => 'Tampon supplémentaire contre les connexions instables. Également limité par la taille du tampon.',
			'settings.defaultQualityTitle' => 'Qualité par défaut',
			'settings.streamingQualityOriginalHint' => 'Lit le fichier exactement tel qu\'il est stocké : meilleure qualité, utilise le plus de bande passante',
			'settings.cellularQualityTitle' => 'Qualité par défaut sur les données mobiles',
			'settings.cellularQualitySameAsDefault' => 'Identique à la qualité par défaut',
			'settings.directPlayCoveredQuality' => 'Lire les vidéos plus petites en qualité originale',
			_ => null,
		} ?? switch (path) {
			'settings.directPlayCoveredQualityDescription' => 'Lire directement les vidéos déjà dans la limite de qualité au lieu de les transcoder',
			'settings.videoCodecs' => 'Codecs vidéo',
			'settings.videoCodecsDescription' => 'Le serveur transcode les codecs non cochés',
			'settings.videoCodecsAlwaysAccepted' => 'Toujours accepté',
			'settings.musicQualityTitle' => 'Qualité de la musique',
			'settings.subtitleStyling' => 'Style des sous-titres',
			'settings.subtitleStylingDescription' => 'Personnaliser l’apparence des sous-titres',
			'settings.smallSkipDuration' => 'Durée du saut court',
			'settings.largeSkipDuration' => 'Durée du saut long',
			'settings.rewindOnResume' => 'Rembobiner à la reprise',
			'settings.secondsUnit' => ({required Object seconds}) => '${seconds} secondes',
			'settings.defaultSleepTimer' => 'Minuterie de mise en veille par défaut',
			'settings.automaticPauseScreen' => 'Écran de pause automatique',
			'settings.pauseAdaptive' => 'Adaptatif',
			'settings.pauseMinimal' => 'Minimaliste',
			'settings.cinematicPauseScreen' => 'Écran de pause cinématique',
			'settings.cinematicPauseScreenDescription' => 'Afficher les détails du titre après une pause sur la télévision',
			'settings.minutesUnit' => ({required Object minutes}) => '${minutes} minutes',
			'settings.rememberTrackSelections' => 'Mémoriser les pistes choisies pour chaque série ou film',
			'settings.rememberTrackSelectionsDescription' => 'Mémoriser les choix audio et sous-titres par titre',
			'settings.rememberTrackSelectionsBackendRule' => 'Plex enregistre chaque choix sur le serveur pour chaque fichier ; Jellyfin active aussi l’option « Mémoriser les sélections » du compte ; Emby n’est pas pris en charge',
			'settings.followServerTrackSelections' => 'Utiliser les pistes sélectionnées sur le serveur pour chaque épisode',
			'settings.followServerTrackSelectionsDescription' => 'Au changement d\'épisode, appliquer l\'audio et les sous-titres sélectionnés sur le serveur au lieu de conserver le choix en cours',
			'settings.resumeMusicOnLaunch' => 'Mémoriser la session musicale',
			'settings.resumeMusicOnLaunchDescription' => 'Au lancement de l\'application, rouvrir le dernier titre en pause là où il s\'était arrêté',
			'settings.showChapterMarkersOnTimeline' => 'Afficher les marqueurs de chapitres sur la barre de lecture',
			'settings.showChapterMarkersOnTimelineDescription' => 'Segmenter la barre de lecture aux limites des chapitres',
			'settings.specialsOrdering' => 'Épisodes spéciaux dans l’ordre des épisodes',
			'settings.specialsOrderingDescription' => 'Position des épisodes spéciaux dans l’ordre de visionnage d’une série',
			'settings.specialsOrderingServer' => 'Suivre l’ordre du serveur',
			'settings.specialsOrderingAirDate' => 'Intercaler selon la date de diffusion',
			'settings.specialsOrderingLast' => 'Après les saisons normales',
			'settings.clickVideoTogglesPlayback' => 'Cliquer sur la vidéo pour alterner entre lecture et pause',
			'settings.clickVideoTogglesPlaybackDescription' => 'Cliquer sur la vidéo pour lire ou mettre en pause plutôt que d’afficher les commandes',
			'settings.videoPlayerControls' => 'Commandes du lecteur vidéo',
			'settings.keyboardShortcuts' => 'Raccourcis clavier',
			'settings.keyboardShortcutsDescription' => 'Personnaliser les raccourcis clavier',
			'settings.videoPlayerNavigation' => 'Navigation dans le lecteur vidéo',
			'settings.videoPlayerNavigationDescription' => 'Utiliser les touches fléchées pour parcourir les commandes du lecteur vidéo',
			'settings.watchTogetherRelay' => 'Relais pour Regarder ensemble',
			'settings.watchTogetherRelayDescription' => 'Relais Public Open Watch Party, sauf si vous définissez le vôtre',
			'settings.watchTogetherRelayHint' => 'https://mon-relais.exemple.fr',
			'settings.watchTogetherRelayInvalid' => 'Saisissez une URL de base HTTP ou HTTPS valide pour le relais.',
			'settings.crashReporting' => 'Rapports de plantage',
			'settings.crashReportingDescription' => 'Envoyer des rapports de plantage pour améliorer l\'application',
			'settings.debugLogging' => 'Journalisation de débogage',
			'settings.debugLoggingDescription' => 'Activer la journalisation détaillée pour le dépannage',
			'settings.viewLogs' => 'Voir les journaux',
			'settings.viewLogsDescription' => 'Voir les journaux de l’application',
			'settings.clearImageCache' => 'Vider le cache d\'images',
			'settings.clearImageCacheDescription' => 'Vide les affiches et vignettes en cache. Les images peuvent se charger plus lentement jusqu\'à leur prochain téléchargement.',
			'settings.clearImageCacheSuccess' => 'Cache d\'images vidé avec succès',
			'settings.resetSettings' => 'Réinitialiser les paramètres',
			'settings.resetSettingsDescription' => 'Restaurer les paramètres par défaut. Action irréversible.',
			'settings.resetSettingsSuccess' => 'Réinitialisation des paramètres réussie',
			'settings.backup' => 'Sauvegarde',
			'settings.exportSettings' => 'Exporter les paramètres',
			'settings.exportSettingsDescription' => 'Enregistrer vos préférences dans un fichier',
			'settings.exportSettingsSuccess' => 'Paramètres exportés',
			'settings.importSettings' => 'Importer les paramètres',
			'settings.importSettingsDescription' => 'Restaurer les préférences depuis un fichier',
			'settings.importSettingsConfirm' => 'Cela remplacera vos paramètres actuels. Continuer ?',
			'settings.importSettingsSuccess' => 'Paramètres importés',
			'settings.importSettingsInvalidFile' => 'Ce fichier n’est pas une exportation valide des paramètres de Luroka',
			'settings.importSettingsNoUser' => 'Connectez-vous avant d’importer les paramètres',
			'settings.shortcutsReset' => 'Raccourcis réinitialisés aux valeurs par défaut',
			'settings.resetShortcutsConfirm' => 'Cela remplacera vos raccourcis personnalisés par les raccourcis par défaut. Continuer?',
			'settings.about' => 'À propos',
			'settings.aboutDescription' => 'Informations sur l\'application et licences',
			'settings.updates' => 'Mises à jour',
			'settings.updateAvailable' => 'Mise à jour disponible',
			'settings.checkForUpdates' => 'Vérifier les mises à jour',
			'settings.autoCheckUpdatesOnStartup' => 'Vérifier automatiquement les mises à jour au démarrage',
			'settings.autoCheckUpdatesOnStartupDescription' => 'Notifier au lancement quand une mise à jour est disponible',
			'settings.validationErrorEnterNumber' => 'Veuillez saisir un nombre valide',
			'settings.validationErrorDuration' => ({required Object min, required Object max, required Object unit}) => 'La durée doit être comprise entre ${min} et ${max} ${unit}',
			'settings.shortcutAlreadyAssigned' => ({required Object action}) => 'Raccourci déjà attribué à ${action}',
			'settings.shortcutUpdated' => ({required Object action}) => 'Raccourci mis à jour pour ${action}',
			'settings.saveFailed' => 'Impossible d’enregistrer les modifications. Réessayez.',
			'settings.autoPlayAndSkip' => 'Lecture automatique et saut',
			'settings.autoPlayNextEpisode' => 'Lire automatiquement l\'épisode suivant',
			'settings.autoPlayNextEpisodeDescription' => 'Lancer automatiquement l\'épisode suivant lorsqu\'un épisode se termine',
			'settings.shuffleStartsFromBeginning' => 'La lecture aléatoire commence au début',
			'settings.shuffleStartsFromBeginningDescription' => 'Lire chaque épisode depuis le début en lecture aléatoire au lieu de le reprendre',
			'settings.playNextCountdown' => 'Compte à rebours avant l\'épisode suivant',
			'settings.playNextCountdownImmediate' => 'Lire immédiatement',
			'settings.skipIntroMode' => 'Passer l’intro',
			'settings.skipIntroModeOffDescription' => 'Lire les intros normalement sans bouton de saut',
			'settings.skipIntroModeButtonDescription' => 'Afficher un bouton de saut au début d’une intro',
			'settings.skipIntroModeAutoDescription' => 'Passer les intros automatiquement après le délai ci-dessous',
			'settings.skipCreditsMode' => 'Passer le générique',
			'settings.skipCreditsModeOffDescription' => 'Lire le générique normalement sans bouton de saut',
			'settings.skipCreditsModeButtonDescription' => 'Afficher un bouton de saut au début du générique',
			'settings.skipCreditsModeAutoDescription' => 'Passer le générique automatiquement et lire l’épisode suivant',
			'settings.skipMarkerModeOff' => 'Désactivé',
			'settings.skipMarkerModeButton' => 'Afficher le bouton',
			'settings.skipMarkerModeAuto' => 'Automatique',
			'settings.forceSkipMarkerFallback' => 'Forcer les marqueurs de secours',
			'settings.forceSkipMarkerFallbackDescription' => 'Utiliser les motifs des titres de chapitre même lorsque Plex fournit des marqueurs',
			'settings.autoSkipDelay' => 'Délai avant le saut automatique',
			'settings.autoSkipDelayDescription' => ({required Object seconds}) => 'Attendre ${seconds} secondes avant le saut automatique',
			'settings.introPattern' => 'Motif du marqueur d’introduction',
			'settings.introPatternDescription' => 'Expression régulière permettant de reconnaître les marqueurs d’introduction dans les titres de chapitre',
			'settings.creditsPattern' => 'Motif du marqueur de générique',
			'settings.creditsPatternDescription' => 'Expression régulière permettant de reconnaître les marqueurs de générique dans les titres de chapitre',
			'settings.invalidRegex' => 'Expression régulière invalide',
			'settings.regex' => 'Expression régulière',
			'settings.downloads' => 'Téléchargements',
			'settings.downloadLocationDescription' => 'Choisir où stocker le contenu téléchargé',
			'settings.downloadLocationDefault' => 'Par défaut (stockage de l\'application)',
			'settings.downloadLocationCustom' => 'Emplacement personnalisé',
			'settings.selectFolder' => 'Sélectionner un dossier',
			'settings.resetToDefault' => 'Réinitialiser les paramètres par défaut',
			'settings.currentPath' => ({required Object path}) => 'Actuel : ${path}',
			'settings.downloadLocationChanged' => 'Emplacement de téléchargement modifié',
			'settings.downloadLocationReset' => 'Emplacement de téléchargement réinitialisé à la valeur par défaut',
			'settings.downloadLocationInvalid' => 'Le dossier sélectionné n\'est pas accessible en écriture',
			'settings.downloadLocationPickerUnavailable' => 'La sélection de dossier n’est pas disponible sur cet appareil',
			'settings.downloadOnWifiOnly' => 'Télécharger uniquement en Wi-Fi',
			'settings.downloadOnWifiOnlyDescription' => 'Empêcher les téléchargements via les données mobiles',
			'settings.downloadWifiScope' => 'S\'applique à tous les profils et téléchargements sur cet appareil.',
			'settings.autoRemoveWatchedDownloads' => 'Supprimer automatiquement les téléchargements vus',
			'settings.autoRemoveWatchedDownloadsDescription' => 'Supprimer automatiquement les téléchargements vus',
			'settings.cellularDownloadBlocked' => 'Les téléchargements sont bloqués sur le réseau mobile. Utilisez le Wi-Fi ou modifiez ce paramètre.',
			'settings.maxVolume' => 'Volume maximal',
			'settings.maxVolumeDescription' => 'Autoriser l\'augmentation du volume au-delà de 100 % pour les médias silencieux',
			'settings.maxVolumePercent' => ({required Object percent}) => '${percent}%',
			'settings.discordRichPresence' => 'Statut d’activité Discord',
			'settings.discordRichPresenceDescription' => 'Afficher sur Discord ce que vous regardez',
			'settings.services' => 'Services',
			'settings.servicesDescription' => 'Connecter Trakt, MyAnimeList, Seerr et d’autres services',
			'settings.manageLibrariesDescription' => 'Réorganiser et masquer les bibliothèques',
			'settings.companionRemoteServer' => 'Serveur de télécommande',
			'settings.companionRemoteServerDescription' => 'Autoriser les appareils mobiles de votre réseau à contrôler cette application',
			'settings.companionRemoteServerStartFailed' => 'Impossible de démarrer le serveur de télécommande',
			'settings.companionRemoteServerStopFailed' => 'Impossible d\'arrêter le serveur de télécommande',
			'settings.autoPip' => 'Mode image dans l’image automatique',
			'settings.autoPipDescription' => 'Passer en mode image dans l’image si vous quittez l’application pendant la lecture',
			'settings.matchContentFrameRate' => 'Adapter la fréquence d’images au contenu',
			'settings.matchContentFrameRateDescription' => 'Adapter la fréquence de rafraîchissement de l’écran au contenu vidéo',
			'settings.matchContentResolution' => 'Adapter à la résolution du contenu',
			'settings.matchContentResolutionDescription' => 'Bascule l’affichage sur la résolution native de la vidéo pour que votre téléviseur gère la mise à l’échelle. Les menus et les sous-titres sont eux aussi mis à l’échelle pendant la lecture',
			'settings.matchRefreshRate' => 'Adapter la fréquence de rafraîchissement',
			'settings.matchRefreshRateDescription' => 'Adapter la fréquence d\'affichage en plein écran',
			'settings.matchDynamicRange' => 'Adapter la plage dynamique',
			'settings.matchDynamicRangeDescription' => 'Activer HDR pour le contenu HDR, puis revenir en SDR',
			'settings.displaySwitchDelay' => 'Délai de changement d\'affichage',
			'settings.tunneledPlayback' => 'Lecture tunnelée',
			'settings.tunneledPlaybackDescription' => 'Utiliser le tunneling vidéo. Désactivez si la lecture HDR affiche un écran noir ou si l’image saccade.',
			'settings.audioPassthrough' => 'Transmission audio directe',
			'settings.audioPassthroughDescription' => 'Envoyer l’audio Dolby/DTS à votre ampli ou téléviseur sans le réencoder afin de préserver le son surround. Désactivez cette option en l’absence de son.',
			'settings.audioPassthroughDescriptionApple' => 'Utiliser le décodeur Dolby natif d’Apple pour le Dolby Digital Plus, y compris Atmos. Le DTS et le TrueHD sont toujours lus en PCM multicanal. Désactivez cette option en l’absence de son.',
			'settings.audioPassthroughDescriptionAppleSpatial' => 'Utilisez le décodeur Dolby natif d\'Apple pour Dolby Digital Plus, y compris Atmos. Sur iOS, iPadOS et tvOS 26 ou version ultérieure, TrueHD Atmos et DTS:X sont lus comme audio spatial. Les autres pistes DTS et TrueHD sont lues en PCM multicanal. Éteignez si vous n\'avez pas de son.',
			'settings.audioPassthroughOverriddenByNormalization' => 'Désactivée tant que la normalisation du volume est active',
			'settings.audioChannelLimit' => 'Canaux audio',
			'settings.audioChannelLimitDescription' => 'Mixez l\'audio décodé pour les haut-parleurs, les écouteurs ou les configurations HDMI qui ne peuvent pas lire tous les canaux',
			'settings.audioChannelLimitOriginal' => 'Originale',
			'settings.audioChannelLimitOriginalDescription' => 'Jouer toutes les chaînes de la piste',
			'settings.audioChannelLimitSurround51' => 'Jusqu\'à 5.1',
			'settings.audioChannelLimitSurround51Description' => 'Mélangez 7.1 jusqu\'à 5.1 pour les téléviseurs et les récepteurs qui n\'acceptent que 5.1 PCM. Le passage n’est pas affecté.',
			'settings.audioChannelLimitStereo' => 'Stéréo',
			'settings.audioChannelLimitStereoDescription' => 'Mixez jusqu\'à deux canaux pour des haut-parleurs stéréo ou des écouteurs. Désactive le relais.',
			'settings.downmixCenterBoost' => 'Renforcement du canal central',
			'settings.downmixCenterBoostValue' => ({required Object db}) => '${db} dB',
			'settings.downmixCenterBoostLabel' => 'Renforcement (dB)',
			'settings.downmixCenterBoostShort' => 'dB',
			'settings.audioDownmixNormalize' => 'Normaliser le volume lors de la conversion en stéréo',
			'settings.audioDownmixNormalizeDescription' => 'Atténuer le mixage pour éviter la saturation. Désactivez cette option pour conserver le volume d’origine, au risque de déformer les scènes bruyantes.',
			'settings.dvConversionMode' => 'Conversion Dolby Vision',
			'settings.dvConversionModeDescription' => 'Choisir comment les fichiers Dolby Vision de profil 7 sont gérés.',
			'settings.dvConversionAuto' => 'Auto',
			'settings.dvConversionNative' => 'Natif / désactivé',
			'settings.dvConversionDv81' => 'P7 → P8.1',
			'settings.dvConversionHevcStrip' => 'P7 → HEVC',
			'settings.dvConversionAutoDescription' => 'Utiliser la détection des capacités de l’appareil et le comportement de repli normal',
			'settings.dvConversionNativeDescription' => 'Forcer le DV7 natif et bloquer la nouvelle tentative de conversion DV',
			'settings.dvConversionDv81Description' => 'Forcer la conversion RPU intégrée vers le profil 8.1 de Dolby Vision',
			'settings.dvConversionHevcStripDescription' => 'Supprimer les couches RPU/EL Dolby Vision et présenter du HEVC simple',
			'settings.disableDolbyVision' => 'Désactiver Dolby Vision',
			'settings.disableDolbyVisionDescription' => 'Lire la couche HDR10 ou HLG du fichier au lieu de Dolby Vision, si elle existe',
			'settings.hdrSdrConversion' => 'Conversion HDR vers SDR',
			'settings.hdrSdrConversionDescription' => 'Choisir ce qui convertit les vidéos HDR lorsque l’écran ne peut pas afficher le HDR.',
			'settings.hdrSdrConversionAuto' => 'Auto',
			'settings.hdrSdrConversionAutoDescription' => 'Appareil à partir d’Android 9, lecteur sur les versions antérieures',
			'settings.hdrSdrConversionDevice' => 'Appareil',
			'settings.hdrSdrConversionDeviceDescription' => 'Le matériel vidéo de l’appareil effectue la conversion. Le plus rapide, mais les couleurs dépendent de l’appareil',
			'settings.hdrSdrConversionPlayer' => 'Lecteur',
			'settings.hdrSdrConversionPlayerDescription' => 'Le lecteur effectue la conversion. Couleurs homogènes, mais la 4K peut saccader sur les box TV d’entrée de gamme',
			'settings.deinterlace' => 'Désentrelacement',
			'settings.deinterlaceDescription' => 'Supprimer les artefacts de peignage des vidéos entrelacées (lecteur mpv uniquement)',
			'settings.deinterlaceOff' => 'Désactivé',
			'settings.deinterlaceOffDescription' => 'Afficher la vidéo entrelacée telle qu\'elle est décodée',
			'settings.deinterlaceVideo' => 'Vidéo',
			'settings.deinterlaceVideoDescription' => 'Transformez chaque champ en un cadre complet. Pour les vidéos tournées pour la télévision, comme les sports, les actualités et les concerts',
			'settings.deinterlaceFilm' => 'Cinéma',
			'settings.deinterlaceFilmDescription' => 'Restaurez les images originales du film et de l\'animation téléciné à 29,97 ips, courant sur les DVD NTSC. Vidéo tournée pour le bégaiement de la télévision. La télévision en direct utilise la vidéo',
			'settings.requireProfileSelectionOnOpen' => 'Demander le profil à l\'ouverture',
			'settings.requireProfileSelectionOnOpenDescription' => 'Afficher la sélection de profil à chaque ouverture de l\'application',
			'settings.forceTvMode' => 'Forcer le mode TV',
			'settings.forceTvModeKeepTitle' => 'Conserver la disposition TV ?',
			'settings.forceTvModeKeepBody' => ({required Object seconds}) => 'La disposition du téléviseur est conçue pour les télécommandes. Revenir à la disposition normale dans les ${seconds} s.',
			'settings.forceTvModeKeepConfirm' => 'Conserver la disposition du téléviseur',
			'settings.forceTvModeReverted' => 'Disposition du téléviseur inversée',
			'settings.forceTvModeDescription' => 'Forcer l’interface TV sur les appareils qui ne sont pas détectés automatiquement. Redémarrage requis.',
			'settings.classicDesktopLayout' => 'Mise en page bureau classique',
			'settings.classicDesktopLayoutDescription' => 'Utiliser la mise en page bureau avec navigation latérale au lieu de celle de la TV',
			'settings.startInFullscreen' => 'Démarrer en plein écran',
			'settings.startInFullscreenDescription' => 'Ouvrir Luroka en mode plein écran au lancement',
			'settings.exitFullscreenOnPlayerClose' => 'Quitter le plein écran à la fermeture du lecteur',
			'settings.exitFullscreenOnPlayerCloseDescription' => 'Quitter automatiquement le plein écran lors de la fermeture du lecteur vidéo',
			'settings.autoHidePerformanceOverlay' => 'Masquer automatiquement les données de performance',
			'settings.autoHidePerformanceOverlayDescription' => 'Masquer progressivement les données de performance avec les commandes de lecture',
			'settings.showNavBarLabels' => 'Afficher les libellés de la barre de navigation',
			'settings.showNavBarLabelsDescription' => 'Afficher les libellés sous les icônes de la barre de navigation',
			'settings.startupSection' => 'Section de démarrage',
			'settings.showExploreTab' => 'Afficher l’onglet Explorer',
			'settings.showExploreTabDescription' => 'Afficher l’onglet Explorer avec le contenu de Plex Discover et des services de suivi connectés',
			'settings.liveTvDefaultFavorites' => 'Chaînes favorites par défaut',
			'settings.liveTvDefaultFavoritesDescription' => 'Afficher uniquement les chaînes favorites à l\'ouverture de la TV en direct',
			'settings.general' => 'Général',
			'settings.generalDescription' => 'Langue, démarrage et comportement de la fenêtre',
			'settings.languageAndRegion' => 'Langue et région',
			'settings.startup' => 'Démarrage',
			'settings.display' => 'Affichage',
			'settings.libraryAndCards' => 'Bibliothèque et cartes',
			'settings.homeScreen' => 'Écran d\'accueil',
			'settings.navigation' => 'Navigation',
			'settings.window' => 'Fenêtre',
			'settings.liveTv' => 'TV en direct',
			'settings.player' => 'Lecteur',
			'settings.videoAndDisplay' => 'Vidéo et affichage',
			'settings.audio' => 'Audio',
			'settings.quality' => 'Qualité',
			'settings.subtitles' => 'Sous-titres',
			'settings.seekAndTiming' => 'Déplacement et minutage',
			'settings.behavior' => 'Comportement',
			'settings.gestures' => 'Gestes',
			'settings.gestureBrightnessSwipe' => 'Balayage de luminosité',
			'settings.gestureBrightnessSwipeDescription' => 'Balayez vers le haut ou le bas sur le bord gauche pour régler la luminosité',
			'settings.gestureVolumeSwipe' => 'Balayage de volume',
			'settings.gestureVolumeSwipeDescription' => 'Balayez vers le haut ou le bas sur le bord droit pour régler le volume',
			'settings.gesturePinchToZoom' => 'Pincer pour zoomer',
			'settings.gesturePinchToZoomDescription' => 'Pincez la vidéo pour zoomer ou dézoomer',
			'settings.rememberBrightnessLevel' => 'Mémoriser le niveau de luminosité',
			'settings.rememberBrightnessLevelDescription' => 'Démarrer la lecture à la luminosité définie par le dernier balayage',
			'settings.controls' => 'Commandes',
			'settings.rememberPlayerChanges' => 'Mémoriser les modifications du lecteur',
			'settings.rememberPlayerChangesDescription' => 'Où une modification effectuée pendant la lecture est enregistrée et réappliquée',
			'settings.scopePlaybackSpeed' => 'Vitesse de lecture',
			'settings.scopeShaderPreset' => 'Préréglage du shader',
			'settings.scopeAspectRatio' => 'Format d’image',
			'settings.scopeSyncOffsets' => 'Synchronisation audio et sous-titres',
			'settings.playerScopeOff' => 'Ne pas enregistrer',
			'settings.playerScopeGlobal' => 'Partout',
			'settings.playerScopeLibrary' => 'Par bibliothèque',
			'settings.playerScopeTitle' => 'Par série ou film',
			'settings.exportDialogTitle' => 'Exporter les paramètres de Luroka',
			'settings.velvetHourTheme' => 'L\'heure du velours',
			'settings.backdropBrightness' => 'Luminosité de l’arrière-plan',
			'settings.backdropBrightnessDescription' => 'Ajustez l’ombrage sur l’écran d’accueil et l’illustration du titre. La valeur par défaut est 100 %.',
			'settings.showEarlyNextEpisode' => 'Afficher Suivant avant la fin d’un épisode',
			'settings.showEarlyNextEpisodeDescription' => 'Afficher l\'épisode suivant pendant le générique ou dans les 30 dernières secondes.',
			'themeEditor.builtIn' => 'Intégré',
			'themeEditor.presets' => 'Préréglages',
			'themeEditor.custom' => 'Personnalisé',
			'themeEditor.customEmpty' => 'Pas encore créé',
			'themeEditor.editCustom' => 'Modifier un thème personnalisé',
			'themeEditor.editCustomDescription' => 'Choisissez vous-même chaque couleur',
			'themeEditor.locked' => 'Débloquez avec Supporter',
			'themeEditor.savedLocked' => 'Enregistré – se déverrouille avec Supporter',
			'themeEditor.title' => 'Thème personnalisé',
			'themeEditor.startFrom' => 'Commencer à partir de',
			'themeEditor.startFromDescription' => 'Copiez toutes les couleurs d\'un autre thème',
			'themeEditor.colors' => 'Couleurs',
			'themeEditor.preview' => 'Aperçu',
			'themeEditor.slots.bg' => 'Contexte',
			'themeEditor.slots.surface' => 'Surface',
			'themeEditor.slots.outline' => 'Aperçu',
			'themeEditor.slots.text' => 'Texte',
			'themeEditor.slots.textMuted' => 'Texte secondaire',
			'themeEditor.slots.accent' => 'Accent',
			'themeEditor.opacity' => 'Opacité',
			'themeEditor.hexHint' => '#RRGGBB ou #AARRGGBB',
			'themeEditor.fromOtherThemes' => 'D\'autres thèmes',
			'themeEditor.swatchLabel' => ({required Object theme, required Object color}) => '${theme} ${color}',
			'themeEditor.contrast.textOnBg' => 'Texte en arrière-plan',
			'themeEditor.contrast.textOnSurface' => 'Texte sur la surface',
			'themeEditor.contrast.textMutedOnBg' => 'Texte secondaire en arrière-plan',
			'themeEditor.contrast.textMutedOnSurface' => 'Texte secondaire sur la surface',
			'themeEditor.contrast.accentOnBg' => 'Accent sur l\'arrière-plan',
			'themeEditor.contrast.accentOnSurface' => 'Accent sur la surface',
			'themeEditor.contrast.labelOnAccent' => 'Etiquette du bouton sur l\'accent',
			'themeEditor.lowContrast' => ({required Object pair, required Object ratio, required Object minimum}) => '${pair} : ${ratio}:1, en dessous du ${minimum}:1 recommandé',
			'themeEditor.discardTitle' => 'Supprimer les modifications ?',
			'themeEditor.discardMessage' => 'Vos changements de couleur non enregistrés seront perdus.',
			'themeEditor.discard' => 'Jeter',
			'themeEditor.previewCardTitle' => ({required Object number}) => 'Épisode ${number}',
			'themeEditor.previewCardSubtitle' => ({required Object minutes}) => '${minutes} min restant',
			'themeEditor.previewSwitch' => 'Lecture automatique',
			'themeEditor.previewMutedText' => 'Le texte secondaire se lit comme ceci',
			'seriesBrowser.oneEpisode' => '1 épisode',
			'seriesBrowser.watchedCount' => ({required Object count}) => '${count} surveillé',
			'seriesBrowser.episodeCount' => ({required Object count}) => 'Épisodes ${count}',
			'seriesBrowser.episodesFor' => ({required Object season}) => '${season} · Épisodes',
			'seriesBrowser.enterHint' => 'Sélectionner : saison ouverte · ↓ : épisodes',
			'titlePage.genre' => 'Genre',
			'titlePage.remaining' => ({required Object time}) => '${time} restant',
			'titlePage.continueEpisode' => ({required Object season, required Object episode}) => 'Continuer S${season} E${episode}',
			'titlePage.watchlist' => 'Liste de surveillance',
			'titlePage.more' => 'Plus',
			'tvMenus.appearanceDescription' => 'Thème, marges d\'écran et affiches',
			'lurokaPlayer.title' => 'Paramètres du lecteur',
			'lurokaPlayer.watch' => 'Regarder',
			'lurokaPlayer.watchDescription' => 'Fixez le rythme, détendez-vous et décidez de la suite.',
			'lurokaPlayer.picture' => 'Paramètres d\'image',
			'lurokaPlayer.pictureDescription' => 'Zoom, HDR et traitement vidéo',
			'lurokaPlayer.sound' => 'Audio et sous-titres',
			'lurokaPlayer.audioSettings' => 'Paramètres audio',
			'lurokaPlayer.soundDescription' => 'Synchronisation, volume et sortie audio',
			'lurokaPlayer.chooseTracks' => 'Choisissez les langues et les pistes de sous-titres',
			'lurokaPlayer.tools' => 'Avancé',
			'lurokaPlayer.toolsDescription' => 'Informations de lecture et diagnostics',
			'lurokaPlayer.preferences' => 'Préférences de lecture',
			'lurokaPlayer.preferencesDescription' => 'Votre cinéma, vos défauts. Commencez par le son et les sous-titres, puis affinez le streaming et votre écran.',
			'lurokaPlayer.streamPreferences' => 'Qualité de diffusion',
			'lurokaPlayer.displayPreferences' => 'Affichage',
			'lurokaPlayer.enginePreferences' => 'Options avancées du lecteur',
			'lurokaPlayer.seekPreferences' => 'Cherchant',
			'lurokaPlayer.watchPreferences' => 'Lecture automatique et saut',
			'lurokaPlayer.rememberPreferences' => 'Mémoriser les préférences',
			'lurokaSettings.quickSetup' => 'Configuration rapide',
			'lurokaSettings.quickSetupDescription' => 'Commencez par l\'essentiel : une navigation TV plus fluide, un ajustement d\'écran confortable, la disposition de votre écran d\'accueil et vos préférences de lecture.',
			'lurokaSettings.experience' => 'Votre expérience',
			'lurokaSettings.experienceDescription' => 'Faites en sorte que Luroka se sente bien : apparence, langues, lecture, bibliothèques et temps d\'écran.',
			'lurokaSettings.remoteHint' => '↑ ↓ Parcourir les catégories · → / Sélectionnez Ouvrir les options · ← Retour aux catégories',
			'playerChrome.browse' => 'Chapitres et file d\'attente',
			'playerChrome.backToPlayback' => 'Retour à la lecture',
			'playerChrome.nowPlaying' => 'MAINTENANT JOUER',
			'playerChrome.options' => 'OPTIONS DU JOUEUR',
			'tvLayout.screenMargins' => 'Marges de l\'écran TV',
			'tvLayout.screenMarginsDescription' => 'Réduisez les bords de l\'application si votre téléviseur coupe une partie de l\'image',
			'tvLayout.screenMarginsDefault' => '0 % (par défaut)',
			'studios.exploreStudio' => ({required Object name}) => 'Explorer ${name}',
			'studios.browseStudio' => 'Explorer le studio',
			'studios.checkingCopies' => 'Vérification d\'autres bibliothèques… Choisissez une copie connue à tout moment.',
			'studios.incompleteCopies' => 'Certaines bibliothèques n\'ont pas pu être vérifiées. Choisissez une copie connue ou annulez et réessayez.',
			'studios.partialFavorites' => 'Certains favoris n\'ont pas pu être chargés. Sélectionnez Actualiser pour réessayer.',
			'studios.copyLookupFailedTitle' => 'Impossible de vérifier toutes les copies',
			'studios.copyLookupFailedMessage' => 'Certaines bibliothèques n\'ont pas répondu. Vous pouvez ouvrir l\'une des copies déjà trouvées ou annuler et réessayer.',
			'studios.openKnownCopies' => 'Afficher les copies connues',
			'studios.browseAll' => 'Parcourir tout',
			'studios.titleCount' => ({required Object count}) => 'Titres ${count}',
			'studios.topRated' => 'Les mieux notés',
			'studios.mostWatched' => 'Les plus regardés dans votre bibliothèque',
			'studios.collection' => 'COLLECTION D\'ATELIER',
			'studios.loadedTitles' => ({required Object count}) => 'Titres ${count} chargés',
			'studios.sort' => 'Trier les titres',
			'studios.sortTitleAscending' => 'Titre A à Z',
			'studios.sortTitleDescending' => 'Titre Z-A',
			'studios.sortNewest' => 'Dernière version',
			'studios.sortOldest' => 'Version la plus ancienne',
			'studios.sortAdded' => 'Récemment ajouté',
			'studios.sortEpisodeAdded' => 'Épisode récemment ajouté',
			'studios.sortRating' => 'Les mieux notés',
			'studios.title' => 'Parcourir par studio',
			'studios.all' => 'Tout',
			'studios.movies' => 'Films',
			'studios.shows' => 'Émissions de télévision',
			'studios.loadMore' => 'Charger plus de titres',
			'studios.empty' => 'Aucun titre correspondant dans vos bibliothèques actuellement visibles.',
			'studios.retry' => 'Impossible de charger d\'autres titres : sélectionnez pour réessayer',
			'studios.description' => 'Explorez les films et émissions de ce studio dans vos bibliothèques.',
			'dashboard.previousFeature' => 'Titre vedette précédent',
			'dashboard.nextFeature' => 'Titre suivant en vedette',
			'dashboard.cinemaHome' => 'ACCUEIL',
			'dashboard.episodeFallback' => 'Épisode télé',
			'dashboard.timeLeft' => ({required Object minutes}) => '${minutes} min restantes',
			'dashboard.timeLeftHours' => ({required Object hours, required Object minutes}) => '${hours} h ${minutes} min restantes',
			'dashboard.spoilerHidden' => 'Détails de l\'épisode masqués par votre préférence de spoiler.',
			'dashboard.synopsisUnavailable' => 'Ouvrez les détails pour en savoir plus sur ce titre.',
			'dashboard.yourSpace' => 'VOTRE ESPACE',
			'dashboard.title' => 'Votre cinéma.',
			'dashboard.subtitle' => 'Reprenez une histoire ou trouvez la suivante.',
			'dashboard.featured' => 'À LA UNE SUR LUROKA',
			'dashboard.jumpBackIn' => 'Reprendre le visionnage',
			'dashboard.episodeLabel' => ({required Object season, required Object episode}) => 'S${season} · E${episode}',
			'dashboard.anotherPick' => 'Un autre choix',
			'dashboard.exploreSeries' => 'Explorer la série',
			'dashboard.showFeatured' => 'À la une sur l’accueil',
			'dashboard.showFeaturedDescription' => 'Afficher les films et émissions en vedette en haut de la page d\'accueil.',
			'lurokaCatalog.aboutPerson' => 'SOUS LES PROJECTEURS',
			'lurokaCatalog.biographyUnavailable' => 'Une biographie n\'est pas disponible sur ce serveur.',
			'lurokaCatalog.filmography' => 'Films et émissions dans vos bibliothèques',
			'lurokaCatalog.recommended' => 'Recommandations',
			'lurokaCatalog.browse' => 'Tous les titres',
			'lurokaCatalog.collections' => 'Collections',
			'lurokaCatalog.browseHint' => 'Explorez votre catalogue. Façonnez la sélection avec des filtres et un tri.',
			'lurokaCatalog.recommendedHint' => 'Trouvez votre prochaine histoire',
			'lurokaCatalog.details' => 'Derrière l\'histoire',
			'referenceDetails.oneEpisodeLeft' => 'Il reste 1 épisode',
			'referenceDetails.playAll' => 'Jouer à tout',
			'referenceDetails.present' => 'Présent',
			'referenceDetails.continuing' => 'Continuer',
			'referenceDetails.upNext' => 'À suivre',
			'referenceDetails.episodesLeft' => ({required Object count}) => 'Épisodes ${count} restants',
			'lurokaThemes.patina' => 'Patine',
			'lurokaThemes.afterimage' => 'Rémanence',
			'lurokaThemes.letterpress' => 'Typographie',
			'lurokaThemes.title' => 'Palettes cinéma Luroka',
			'lurokaThemes.coral' => 'Corail',
			'lurokaThemes.ocean' => 'Océan',
			'lurokaThemes.jade' => 'Jade',
			'lurokaThemes.amethyst' => 'Améthyste',
			'lurokaThemes.silverScreen' => 'Écran d’argent',
			'lurokaThemes.blackCherry' => 'Cerise noire',
			'lurokaThemes.darkThemes' => 'À la nuit tombée',
			'lurokaThemes.lightThemes' => 'Lumière du jour',
			'lurokaThemes.moreThemes' => 'Plus de thèmes',
			'lurokaThemes.moreThemesDescription' => 'Parcourez des palettes supplémentaires et des couleurs personnalisées',
			'lurokaThemes.obsidian' => 'Obsidienne',
			'lurokaThemes.nocturne' => 'Nocturne',
			'lurokaThemes.burgundy' => 'Bourgogne',
			'lurokaThemes.slate' => 'Ardoise',
			'lurokaThemes.espresso' => 'Expresso',
			'lurokaThemes.pearl' => 'Perle',
			'lurokaThemes.linen' => 'Lin',
			'lurokaThemes.sunrise' => 'Lever du soleil',
			'lurokaThemes.coastal' => 'Côtier',
			'lurokaThemes.latte' => 'Latté',
			'lurokaThemes.sage' => 'Sauge',
			'lurokaThemes.lavender' => 'Lavande',
			'customPerformance.title' => 'Performances et effets',
			'customPerformance.fireStickMode' => 'Mode appareil basse consommation',
			'customPerformance.description' => 'Utilisez des effets réduits, des arrière-plans statiques, des illustrations limitées à 720p et un cache d\'images de 40 Mio. Lorsqu\'il est activé, cela remplace les effets visuels ; le désactiver restaure vos préférences d’effets visuels.',
			'customPerformance.detailsTitle' => 'Détails des performances',
			'customPerformance.details' => 'Effets actifs, limite de cache d\'images et mesures des performances de navigation',
			'customPerformance.effectsTier' => 'Niveau d\'effets actifs',
			'customPerformance.imageCache' => 'Limite du cache d\'images',
			'customPerformance.measurement' => 'Mesure de navigation',
			'customPerformance.measureInstructions' => 'Démarrez un échantillon de 20 secondes, revenez à Accueil et parcourez à l\'aide de la télécommande. Revenez ici pour voir les résultats. Répétez les mêmes actions avec le mode activé et désactivé pour comparer. Cela mesure le travail de l’interface utilisateur Flutter, et non les performances du décodeur vidéo.',
			'customPerformance.startSample' => 'Démarrer un échantillon de 20 secondes',
			'customPerformance.stopSample' => 'Terminer l\'échantillon maintenant',
			'customPerformance.sampling' => 'Échantillonnage : revenez à Accueil et parcourez. Les résultats seront conservés ici.',
			'customPerformance.frames' => 'Images échantillonnées',
			'customPerformance.slowFrames' => 'Cadres au-dessus du budget',
			'customPerformance.buildP95' => 'Temps de création de l\'interface utilisateur (95e centile)',
			'customPerformance.rasterP95' => 'Temps raster (95e percentile)',
			'customPerformance.frameBudget' => 'Budget par image',
			'customPerformance.processMemory' => 'Mémoire de processus d\'application à la fin de l\'échantillon',
			'customPerformance.noFrames' => 'Aucune image rendue n\'a été capturée. Démarrez un autre échantillon et parcourez l’application.',
			'homeLayout.upcomingRestoreHint' => 'Vous pouvez réafficher la série depuis Personnaliser l’accueil.',
			'homeLayout.hideUpcoming' => 'Masquer des épisodes à venir',
			'homeLayout.hiddenUpcoming' => 'Séries masquées des épisodes à venir',
			'homeLayout.noHiddenUpcoming' => 'Aucune série masquée',
			'homeLayout.manageStudios' => 'Choisir et commander des studios',
			'homeLayout.manageStudiosDescription' => 'Choisissez les studios qui apparaissent pour ce profil et organisez leur commande.',
			'homeLayout.studioUnavailable' => 'Seuls les studios trouvés dans vos bibliothèques sélectionnées apparaissent sur Accueil.',
			'homeLayout.showAllStudios' => 'Afficher tous les studios',
			'homeLayout.hideAllStudios' => 'Masquer tous les studios',
			'homeLayout.reorderStudio' => 'Modifier l\'ordre des studios',
			'homeLayout.tvSpotlightStyle' => 'Style de la sélection',
			'homeLayout.immersiveCinema' => 'Cinéma immersif',
			'homeLayout.livingSpotlight' => 'Sélection animée',
			'homeLayout.landscapeCards' => 'Paysage',
			'homeLayout.posterCards' => 'Affiches',
			'homeLayout.episodeThumbnails' => 'Images des épisodes dans Continuer à regarder',
			'homeLayout.episodeThumbnailsDescription' => 'Affichez des images d\'épisodes au lieu d\'affiches de séries ou de saisons dans Continuer à regarder et Suivant.',
			'homeLayout.spotlightSource' => 'Source du contenu à la une',
			'homeLayout.spotlightSourceDescription' => 'For You utilise l’activité de visualisation de ce profil sur cet appareil, ainsi que les favoris et les titres de bibliothèque.',
			'homeLayout.spotlightForYou' => 'Pour toi',
			'homeLayout.spotlightForYouDescription' => 'Un mélange de ce que vous regardez, de vos favoris, des nouveaux ajouts et des tendances, en utilisant l\'activité de visualisation de ce profil sur cet appareil.',
			'homeLayout.spotlightTrending' => 'Tendance',
			'homeLayout.spotlightTrendingDescription' => 'Films et émissions populaires dans vos bibliothèques.',
			'homeLayout.spotlightContinue' => 'Continuer à regarder',
			'homeLayout.spotlightContinueDescription' => 'Titres que vous avez commencés et épisodes que vous pouvez continuer.',
			'homeLayout.spotlightFavorites' => 'De vos favoris',
			'homeLayout.spotlightInspired' => 'Inspiré par votre visionnage',
			'homeLayout.spotlightNextUp' => 'Ensuite',
			'homeLayout.title' => 'Personnaliser la maison',
			'homeLayout.description' => 'Choisissez l\'ordre des lignes et la visibilité de ce profil. Sélectionnez une ligne pour la déplacer ou la masquer.',
			'homeLayout.rows' => 'Lignes d\'accueil',
			'homeLayout.progressLayout' => 'Continuez à regarder et ensuite',
			'homeLayout.progressCombined' => 'Combiné en une seule rangée',
			'homeLayout.progressSeparate' => 'Lignes séparées',
			'homeLayout.progressDescription' => 'Séparez Next Up lorsqu’il est pris en charge par le serveur. Les autres serveurs restent combinés.',
			'homeLayout.visible' => 'Visible',
			'homeLayout.hidden' => 'Caché',
			'homeLayout.showRow' => 'Afficher la ligne',
			'homeLayout.hideRow' => 'Masquer la ligne',
			'homeLayout.moveUp' => 'Monter',
			'homeLayout.moveRow' => 'Déplacer la ligne',
			'homeLayout.moveToTop' => 'Déplacer tout en haut',
			'homeLayout.moveToBottom' => 'Déplacer tout en bas',
			'homeLayout.undo' => 'Annuler',
			'homeLayout.serverArt' => 'Préférer les images du serveur',
			'homeLayout.minimal' => 'Minimaliste',
			'homeLayout.addRow' => 'Ajouter une ligne',
			'homeLayout.cardStyle' => 'Style de carte',
			'homeLayout.rowSearch' => 'Rechercher une ligne',
			'homeLayout.progressHelp' => 'Reprenez les films et épisodes en cours ou lancez le prochain épisode d’une série. Affichez ces deux catégories ensemble ou sur deux lignes distinctes.',
			'homeLayout.windowDays' => ({required Object count}) => '${count} jours',
			'homeLayout.moveDown' => 'Descendre',
			'homeLayout.pinnedCollections' => 'Collections épinglées',
			'homeLayout.pinInstructions' => 'Ouvrez le menu d\'une collection et choisissez Pin pour Accueil. Sélectionnez ici une collection épinglée pour supprimer son raccourci.',
			'homeLayout.pinCollection' => 'Pin à la maison',
			'homeLayout.unpinCollection' => 'Désépingler de la maison',
			'homeLayout.reset' => 'Restaurer les lignes par défaut',
			'homeLayout.resetDescription' => 'Restaurer l\'ordre d\'origine des lignes et afficher toutes les lignes de ce profil ? Vos collections épinglées seront conservées.',
			'homeLayout.saveFailed' => 'Impossible d\'enregistrer l\'agencement de votre maison. Veuillez réessayer.',
			'homeLayout.emptyHint' => 'Les lignes peuvent être masquées. Ouvrez Personnaliser l\'accueil pour les afficher à nouveau.',
			'homeLayout.upcomingEpisodes' => 'Prochains épisodes',
			'homeLayout.upcomingOff' => 'Désactivé',
			_ => null,
		} ?? switch (path) {
			'homeLayout.upcomingFavorites' => 'Favoris',
			'homeLayout.upcomingWatched' => 'Déjà regardés',
			'homeLayout.upcomingAll' => 'Toutes les émissions',
			'homeLayout.upcomingBoth' => 'Favoris et déjà regardés',
			'homeLayout.upcomingWatchedFavorites' => 'Favoris avec progression de visionnage',
			'homeLayout.upcomingHint' => 'Les prochaines dates de diffusion ne sont vérifiées en arrière-plan que lorsque cette ligne est activée. Les résultats sont limités et peuvent ne pas encore être disponibles sur votre serveur.',
			'homeLayout.airDate' => ({required Object date}) => 'Date de diffusion : ${date}',
			'screenTime.title' => 'Temps d\'écran',
			'screenTime.description' => 'Voir le temps passé à regarder des vidéos sur ce profil',
			'screenTime.today' => 'Aujourd\'hui',
			'screenTime.thisWeek' => 'Cette semaine',
			'screenTime.thisMonth' => 'Ce mois-ci',
			'screenTime.lessThanMinute' => '< 1 min',
			'screenTime.minutes' => ({required Object count}) => '${count} min',
			'screenTime.hours' => ({required Object count}) => '${count} heures',
			'screenTime.hoursMinutes' => ({required Object hours, required Object minutes}) => '${hours} heures ${minutes} min',
			'activityStats.title' => 'Affichage des statistiques',
			'activityStats.period' => 'Période',
			'activityStats.last7Days' => '7 jours',
			'activityStats.last30Days' => '30 jours',
			'activityStats.last90Days' => '90 jours',
			'activityStats.thisYear' => 'Année',
			'activityStats.allTime' => 'Tout',
			'activityStats.heroAllTime' => 'Tout le temps',
			'activityStats.heroDailyAverage' => 'Moyenne quotidienne',
			'activityStats.consistency' => 'Cohérence',
			'activityStats.currentStreak' => 'Série actuelle',
			'activityStats.dayCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: 'Jour ${n}', other: '${n} jours', ), 
			'activityStats.longestStreak' => 'La plus longue séquence',
			'activityStats.bestDay' => 'Meilleur jour',
			'activityStats.bestWeek' => 'Meilleure semaine',
			'activityStats.trendTitle' => 'Regarder l\'heure',
			'activityStats.trendToday' => 'Aujourd\'hui',
			'activityStats.gapDetail' => ({required Object stat, required Object range}) => '${stat} sur ${range}',
			'activityStats.patternsTitle' => 'Vos patrons',
			'activityStats.mostlyKind' => ({required Object kind}) => 'Principalement ${kind}',
			'activityStats.weekdayTitle' => 'En semaine',
			'activityStats.hoursTitle' => 'Par heure de la journée',
			'activityStats.amLabel' => 'SUIS',
			'activityStats.pmLabel' => 'MP',
			'activityStats.kindsTitle' => 'Par catégorie',
			'activityStats.kindMovie' => 'Films',
			'activityStats.kindTv' => 'Télévision',
			'activityStats.kindLiveTv' => 'Télévision en direct',
			'activityStats.kindMusic' => 'Musique',
			'activityStats.kindOther' => 'Autre',
			'activityStats.topTitlesTitle' => 'Les plus regardés',
			'activityStats.sessionsTitle' => 'Séances récentes',
			'activityStats.recentViewingTitle' => 'Visualisation récente',
			'activityStats.recentViewingHint' => 'Durée totale de visionnage au cours de la période sélectionnée. Les dates indiquent le dernier visionnage.',
			'activityStats.showMore' => 'Afficher plus',
			'activityStats.sessionNoTitle' => 'Lecture non identifiée',
			'activityStats.emptyTitle' => 'Rien ici encore',
			'activityStats.emptyBody' => 'Regardez quelque chose et vos statistiques s\'accumuleront ici.',
			'activityStats.noDataInPeriod' => 'Aucune lecture enregistrée pendant cette période.',
			'activityStats.overview' => 'Aperçu',
			'activityStats.history' => 'Historique',
			'activityStats.patternsTab' => 'Modèles',
			'activityStats.gettingStarted' => 'L\'activité ne fait que commencer. Les tendances de visionnage apparaîtront après quelques jours d\'activité.',
			'activityStats.monthlyRecap' => 'Récapitulatif mensuel',
			'activityStats.measurementHint' => 'La durée reflète la lecture enregistrée, et non les titres visionnés en entier.',
			'activityStats.ledgerScope' => 'L’activité provient du registre de lecture Luroka local de ce profil. L’historique de visionnage sur le serveur et la lecture dans d’autres applications ne sont pas inclus.',
			'activityStats.watchedPeriod' => 'Regardé au cours de cette période',
			'activityStats.activeDays' => 'Jours d\'activité',
			'activityStats.dailyAverage' => 'Moyenne quotidienne',
			'activityStats.previousPeriod' => 'Période précédente',
			'activityStats.insufficientHistory' => 'Historique insuffisant',
			'activityStats.drillDown' => 'Afficher l\'activité pour ces dates',
			'activityStats.searchHistory' => 'Rechercher dans l\'historique de visionnage',
			'activityStats.allKinds' => 'Tout',
			'activityStats.moviesFilter' => 'Films',
			'activityStats.episodesFilter' => 'Épisodes',
			'activityStats.datesFilter' => 'Dates',
			'activityStats.clearDates' => 'Effacer les dates',
			'activityStats.noMatches' => 'Aucun visionnage ne correspond à ces filtres.',
			'activityStats.allHistory' => 'Afficher tout l\'historique',
			'activityStats.historyError' => 'Impossible de charger l\'historique. Veuillez réessayer.',
			'activityStats.titlesPlayed' => ({required Object count}) => '${count} titres lus · épisodes comptés séparément',
			'activityStats.monthWatched' => ({required Object duration}) => '${duration} regardé(s) ce mois-ci',
			'activityStats.lifetimeSummary' => ({required Object total, required Object average}) => 'Depuis le début : ${total} · Moyenne quotidienne : ${average}',
			'activityStats.chartScale' => ({required Object duration}) => 'Échelle : 0 – ${duration}',
			'activityStats.titlesPlayedLabel' => 'Titres lus',
			'activityStats.playedHint' => 'Les épisodes sont comptés séparément. La durée de lecture n\'indique pas l\'achèvement.',
			'search.bestMatch' => 'Meilleur résultat',
			'search.voice' => 'Recherche vocale',
			'search.hint' => 'Rechercher des films, des séries, de la musique...',
			'search.tryDifferentTerm' => 'Essayez un autre terme de recherche',
			'search.searchYourMedia' => 'Rechercher dans vos médias',
			'search.enterTitleActorOrKeyword' => 'Entrez un titre, un acteur ou un mot-clé',
			'search.people' => 'Les gens',
			'search.recentSearches' => 'Recherches récentes',
			'search.clearHistory' => 'Effacer l\'historique',
			'hotkeys.setShortcutFor' => ({required Object actionName}) => 'Définir un raccourci pour ${actionName}',
			'hotkeys.clearShortcut' => 'Effacer le raccourci',
			'hotkeys.noShortcutSet' => 'Aucun raccourci défini',
			'hotkeys.currentShortcut' => 'Raccourci actuel :',
			'hotkeys.pressToRecord' => 'Sélectionner pour enregistrer un raccourci',
			'hotkeys.recordingShortcut' => 'Appuyez maintenant sur le raccourci',
			'hotkeys.actions.playPause' => 'Lecture/Pause',
			'hotkeys.actions.volumeUp' => 'Augmenter le volume',
			'hotkeys.actions.volumeDown' => 'Baisser le volume',
			'hotkeys.actions.seekForward' => ({required Object seconds}) => 'Avancer (${seconds}s)',
			'hotkeys.actions.seekBackward' => ({required Object seconds}) => 'Reculer (${seconds}s)',
			'hotkeys.actions.fullscreenToggle' => 'Basculer en mode plein écran',
			'hotkeys.actions.muteToggle' => 'Activer/désactiver le mode silencieux',
			'hotkeys.actions.subtitleToggle' => 'Activer/désactiver les sous-titres',
			'hotkeys.actions.audioTrackNext' => 'Piste audio suivante',
			'hotkeys.actions.subtitleTrackNext' => 'Piste de sous-titres suivante',
			'hotkeys.actions.chapterNext' => 'Chapitre suivant',
			'hotkeys.actions.chapterPrevious' => 'Chapitre précédent',
			'hotkeys.actions.episodeNext' => 'Épisode suivant',
			'hotkeys.actions.episodePrevious' => 'Épisode précédent',
			'hotkeys.actions.speedIncrease' => 'Augmenter la vitesse',
			'hotkeys.actions.speedDecrease' => 'Réduire la vitesse',
			'hotkeys.actions.speedReset' => 'Réinitialiser la vitesse',
			'hotkeys.actions.zoomIn' => 'Zoom avant',
			'hotkeys.actions.zoomOut' => 'Zoom arrière',
			'hotkeys.actions.zoomReset' => 'Réinitialiser le zoom',
			'hotkeys.actions.subSeekNext' => 'Rechercher le sous-titre suivant',
			'hotkeys.actions.subSeekPrev' => 'Rechercher le sous-titre précédent',
			'hotkeys.actions.shaderToggle' => 'Activer/désactiver les shaders',
			'hotkeys.actions.skipMarker' => 'Passer l\'intro/le générique',
			'hotkeys.actions.screenshot' => 'Prendre une capture d\'écran',
			'fileInfo.title' => 'Informations sur le fichier',
			'fileInfo.overview' => 'Aperçu',
			'fileInfo.video' => 'Vidéo',
			'fileInfo.audio' => 'Audio',
			'fileInfo.subtitles' => 'Sous-titres',
			'fileInfo.images' => 'Images intégrées',
			'fileInfo.dataStreams' => 'Flux de données',
			'fileInfo.lyrics' => 'Paroles',
			'fileInfo.file' => 'Fichier',
			'fileInfo.attachments' => 'Pièces jointes',
			'fileInfo.delivery' => 'Diffusion',
			'fileInfo.versionCounter' => ({required Object index, required Object count}) => 'Version ${index} sur ${count}',
			'fileInfo.fileCounter' => ({required Object index, required Object count}) => 'Fichier ${index} sur ${count}',
			'fileInfo.noStreams' => 'Le serveur n\'a signalé aucun flux pour ce fichier.',
			'fileInfo.copyPath' => 'Copier le chemin',
			'fileInfo.pathCopied' => 'Chemin du fichier copié',
			'fileInfo.codec' => 'Codec',
			'fileInfo.codecTag' => 'Balise de codec',
			'fileInfo.resolution' => 'Résolution',
			'fileInfo.codedResolution' => 'Résolution codée',
			'fileInfo.bitrate' => 'Débit',
			'fileInfo.frameRate' => 'Fréquence d\'images',
			'fileInfo.rotation' => 'Rotation',
			'fileInfo.comment' => 'Commentaire',
			'fileInfo.audioDescription' => 'Audiodescription',
			'fileInfo.headerCompression' => 'Compression d\'en-tête',
			'fileInfo.sidecarFile' => 'Fichier annexe',
			'fileInfo.transportTimestamp' => 'Horodatage du transport',
			'fileInfo.displayOffset' => 'Décalage d\'affichage',
			'fileInfo.previewFailureCode' => 'Code d\'échec de l\'aperçu',
			'fileInfo.previewRetries' => 'Tentatives d\'aperçu',
			'fileInfo.aspectRatio' => 'Format d\'image',
			'fileInfo.pixelAspectRatio' => 'Rapport d\'aspect des pixels',
			'fileInfo.profile' => 'Profil',
			'fileInfo.level' => 'Niveau',
			'fileInfo.bitDepth' => 'Profondeur de bits',
			'fileInfo.pixelFormat' => 'Format de pixels',
			'fileInfo.colorSpace' => 'Espace colorimétrique',
			'fileInfo.colorRange' => 'Gamme de couleurs',
			'fileInfo.colorPrimaries' => 'Couleurs primaires',
			'fileInfo.colorTransfer' => 'Transfert de couleur',
			'fileInfo.chromaSubsampling' => 'Sous-échantillonnage chromatique',
			'fileInfo.chromaLocation' => 'Position du chroma',
			'fileInfo.scanType' => 'Type de balayage',
			'fileInfo.interlaced' => 'Entrelacé',
			'fileInfo.anamorphic' => 'Anamorphique',
			'fileInfo.referenceFrames' => 'Images de référence',
			'fileInfo.dynamicRange' => 'Plage dynamique',
			'fileInfo.dolbyVision' => 'Dolby Vision',
			'fileInfo.dolbyVisionLevel' => 'Niveau Dolby Vision',
			'fileInfo.dolbyVisionVersion' => 'Version Dolby Vision',
			'fileInfo.dolbyVisionLayers' => 'Couches Dolby Vision',
			'fileInfo.baseLayerCompatibility' => 'Compatibilité de la couche de base',
			'fileInfo.avcBitstream' => 'Flux binaire AVC',
			'fileInfo.nalLengthSize' => 'Taille de longueur NAL',
			'fileInfo.scalingMatrix' => 'Matrice de mise à l\'échelle personnalisée',
			'fileInfo.streamIdentifier' => 'Identifiant de flux',
			'fileInfo.streamIndex' => 'Index de flux',
			'fileInfo.streamId' => 'ID de flux',
			'fileInfo.language' => 'Langue',
			'fileInfo.languageCode' => 'Code de langue',
			'fileInfo.streamTitle' => 'Titre de la piste',
			'fileInfo.channels' => 'Canaux',
			'fileInfo.sampleRate' => 'Fréquence d\'échantillonnage',
			'fileInfo.spatialAudio' => 'Audio spatial',
			'fileInfo.textBased' => 'Basé sur du texte',
			'fileInfo.subtitleFormat' => 'Format annexe',
			'fileInfo.provider' => 'Fournisseur',
			'fileInfo.matchScore' => 'Score de correspondance',
			'fileInfo.externalDelivery' => 'Peut être diffusé séparément',
			'fileInfo.sidecarPath' => 'Chemin du fichier annexe',
			'fileInfo.sourceStream' => 'Copié depuis',
			'fileInfo.temporary' => 'Temporaire',
			'fileInfo.timeBase' => 'Base de temps',
			'fileInfo.overallBitrate' => 'Débit global',
			'fileInfo.path' => 'Chemin',
			'fileInfo.fileName' => 'Nom du fichier',
			'fileInfo.size' => 'Taille',
			'fileInfo.totalSize' => 'Taille totale',
			'fileInfo.container' => 'Conteneur',
			'fileInfo.duration' => 'Durée',
			'fileInfo.previewThumbnails' => 'Vignettes d\'aperçu',
			'fileInfo.previewIndex' => 'Index d\'aperçu',
			'fileInfo.packetLength' => 'Longueur du paquet',
			'fileInfo.filePresent' => 'Fichier présent',
			'fileInfo.fileReadable' => 'Lisible par le serveur',
			'fileInfo.streamPath' => 'Chemin du flux',
			'fileInfo.optimizedForStreaming' => 'Optimisé pour le streaming',
			'fileInfo.has64bitOffsets' => 'Décalages 64 bits',
			'fileInfo.protocol' => 'Protocole',
			'fileInfo.mediaType' => 'Type de média',
			'fileInfo.sourceKind' => 'Type de source',
			'fileInfo.optimizedVersion' => 'Version optimisée',
			'fileInfo.optimizationTarget' => 'Cible d\'optimisation',
			'fileInfo.deletedAt' => 'Supprimé',
			'fileInfo.remoteSource' => 'Source distante',
			'fileInfo.infiniteStream' => 'Flux infini',
			'fileInfo.directPlay' => 'Lecture directe',
			'fileInfo.directStream' => 'Flux direct',
			'fileInfo.transcoding' => 'Transcodage',
			'fileInfo.etag' => 'ETag',
			'fileInfo.versionId' => 'ID de version',
			'fileInfo.fileId' => 'ID de fichier',
			'fileInfo.defaultAudioTrack' => 'Piste audio par défaut',
			'fileInfo.defaultSubtitleTrack' => 'Piste de sous-titres par défaut',
			'fileInfo.subtitlesOff' => 'Désactivés',
			'fileInfo.flagDefault' => 'Par défaut',
			'fileInfo.flagForced' => 'Forcé',
			'fileInfo.flagSelected' => 'Sélectionné',
			'fileInfo.flagExternal' => 'Externe',
			'fileInfo.flagHearingImpaired' => 'Sourds et malentendants',
			'fileInfo.flagDub' => 'Doublage',
			'fileInfo.flagOriginal' => 'Originale',
			'fileInfo.channelsMono' => 'Mono',
			'fileInfo.dolbyVisionProfile' => ({required Object profile}) => 'Profil ${profile}',
			'mediaMenu.markAsWatched' => 'Marquer comme vu',
			'mediaMenu.markAsUnwatched' => 'Marquer comme non visionné',
			'mediaMenu.clearProgress' => 'Des progrès évidents',
			'mediaMenu.removeFromContinueWatching' => 'Supprimer de la liste "Continuer à regarder"',
			'mediaMenu.viewDetails' => 'Voir les détails',
			'mediaMenu.goToSeries' => 'Aller à la série',
			'mediaMenu.shufflePlay' => 'Lecture aléatoire',
			'mediaMenu.shuffleNotAvailableOffline' => 'La lecture aléatoire n’est pas disponible hors ligne',
			'mediaMenu.fileInfo' => 'Informations sur le fichier',
			'mediaMenu.deleteEpisodeFromServer' => 'Supprimer l\'épisode du serveur',
			'mediaMenu.deleteSeasonFromServer' => 'Supprimer la saison du serveur',
			'mediaMenu.deleteShowFromServer' => 'Supprimer la série du serveur',
			'mediaMenu.deleteMovieFromServer' => 'Supprimer le film du serveur',
			'mediaMenu.deleteEpisodeTitle' => 'Supprimer cet épisode ?',
			'mediaMenu.deleteSeasonTitle' => 'Supprimer cette saison ?',
			'mediaMenu.deleteShowTitle' => 'Supprimer cette série ?',
			'mediaMenu.deleteMovieTitle' => 'Supprimer ce film ?',
			'mediaMenu.deleteEpisodeConfirm' => 'Supprimer l\'épisode',
			'mediaMenu.deleteSeasonConfirm' => 'Supprimer la saison',
			'mediaMenu.deleteShowConfirm' => 'Supprimer la série',
			'mediaMenu.deleteMovieConfirm' => 'Supprimer le film',
			'mediaMenu.deleteAnyway' => 'Supprimer quand même',
			'mediaMenu.confirmDeleteTarget' => ({required Object title}) => 'Supprimer définitivement ${title} de votre serveur ?',
			'mediaMenu.deleteMultipleWarning' => 'Cela inclut tous les épisodes et leurs fichiers.',
			'mediaMenu.deleteEpisodeCountWarning' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: 'Cela supprime ${n} épisode qu\'elle contient, ainsi que son fichier.', other: 'Cela supprime les ${n} épisodes qu\'elle contient, ainsi que leurs fichiers.', ), 
			'mediaMenu.deleteMultiPartWarning' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: 'Cet élément est stocké sous forme de ${n} fichier, qui sera supprimé.', other: 'Cet élément est stocké sur ${n} fichiers, et ils seront tous supprimés.', ), 
			'mediaMenu.deleteSharedFileHeading' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: '${n} autre épisode est stocké dans le même fichier et sera également supprimé :', other: '${n} autres épisodes sont stockés dans le même fichier et seront également supprimés :', ), 
			'mediaMenu.deleteScopeUnverifiedProbeFailed' => 'Luroka n\'a pas pu vérifier quels fichiers seront supprimés ; il risque donc d\'en supprimer plus que l\'élément nommé ci-dessus. Annulez et réessayez, ou supprimez quand même.',
			'mediaMenu.deleteScopeUnverifiedNoFileInfo' => 'Votre serveur n\'a pas fourni les détails du fichier pour cet élément, Luroka ne peut donc pas vérifier quels fichiers seront supprimés. Il risque d\'en supprimer plus que l\'élément nommé ci-dessus.',
			'mediaMenu.mediaDeletedSuccessfully' => 'Élément média supprimé avec succès',
			'mediaMenu.mediaFailedToDelete' => 'Échec de la suppression de l\'élément média',
			'mediaMenu.rate' => 'Noter',
			'mediaMenu.playFromBeginning' => 'Lire depuis le début',
			'mediaMenu.playVersion' => 'Lire la version...',
			'mediaMenu.removeFromNextUp' => 'Supprimer de À suivre',
			'rateSheet.title' => 'Noter',
			'rateSheet.server' => 'Serveur',
			'rateSheet.favorite' => 'Favori',
			'rateSheet.favorited' => 'Ajouté aux favoris',
			'rateSheet.saved' => 'Enregistré',
			'rateSheet.notAvailable' => 'Aucune correspondance trouvée',
			'rateSheet.noConnectedServices' => 'Connectez un service dans les paramètres pour pouvoir y attribuer une note.',
			'rateSheet.addFavorite' => 'Ajouter aux favoris',
			'rateSheet.removeFavorite' => 'Supprimer des favoris',
			'accessibility.mediaCardMovie' => ({required Object title}) => '${title}, film',
			'accessibility.mediaCardShow' => ({required Object title}) => '${title}, série TV',
			'accessibility.mediaCardEpisode' => ({required Object title, required Object episodeInfo}) => '${title}, ${episodeInfo}',
			'accessibility.mediaCardSeason' => ({required Object title, required Object seasonInfo}) => '${title}, ${seasonInfo}',
			'accessibility.mediaCardWatched' => 'visionné',
			'accessibility.mediaCardPartiallyWatched' => ({required Object percent}) => '${percent} pour cent visionné',
			'accessibility.mediaCardUnwatched' => 'non visionné',
			'accessibility.tapToPlay' => 'Appuyez pour lire',
			'accessibility.decrease' => 'Diminuer',
			'accessibility.increase' => 'Augmenter',
			'accessibility.decreaseValue' => ({required Object label}) => 'Diminuer ${label}',
			'accessibility.increaseValue' => ({required Object label}) => 'Augmenter ${label}',
			'accessibility.hue' => 'Teinte',
			'accessibility.saturation' => 'Saturation',
			'accessibility.brightness' => 'Luminosité',
			'accessibility.hexColor' => 'Couleur hexadécimale',
			'accessibility.expandText' => 'Développer le texte',
			'accessibility.collapseText' => 'Replier le texte',
			'accessibility.alphabetNavigation' => 'Navigation alphabétique',
			'accessibility.alphabetScrollHint' => 'Balayez vers le haut ou le bas pour changer de lettre',
			'accessibility.rowColumnPosition' => ({required Object row, required Object rowCount, required Object column, required Object columnCount}) => 'Ligne ${row} sur ${rowCount}, colonne ${column} sur ${columnCount}',
			'accessibility.rowPosition' => ({required Object row, required Object rowCount}) => 'Ligne ${row} sur ${rowCount}',
			'accessibility.autoScrollPlay' => 'Lancer le défilement automatique',
			'accessibility.autoScrollPause' => 'Suspendre le défilement automatique',
			'accessibility.hueShort' => 'T',
			'accessibility.saturationShort' => 'S',
			'accessibility.valueShort' => 'V',
			'tooltips.shufflePlay' => 'Lecture aléatoire',
			'tooltips.playTrailer' => 'Lire la bande-annonce',
			'tooltips.markAsWatched' => 'Marquer comme vu',
			'tooltips.markAsUnwatched' => 'Marquer comme non vu',
			'audioTracks.track' => ({required Object n}) => 'Piste audio ${n}',
			'videoControls.audioLabel' => 'Audio',
			'videoControls.subtitlesLabel' => 'Sous-titres',
			'videoControls.addTime' => ({required Object amount, required Object unit}) => '+${amount}${unit}',
			'videoControls.letterbox' => 'Format letterbox',
			'videoControls.fillScreen' => 'Remplir l’écran',
			'videoControls.stretch' => 'Étirer',
			'videoControls.lockRotation' => 'Verrouiller la rotation',
			'videoControls.unlockRotation' => 'Déverrouiller la rotation',
			'videoControls.timerActive' => 'Minuterie active',
			'videoControls.playbackWillPauseIn' => ({required Object duration}) => 'La lecture sera mise en pause dans ${duration}',
			'videoControls.sleepTimerEndOfVideo' => 'Fin de la vidéo actuelle',
			'videoControls.sleepTimerStopAtHeader' => 'Arrêter à',
			'videoControls.sleepTimerDurationHeader' => 'Minuterie',
			'videoControls.playbackWillPauseAtEnd' => 'La lecture sera mise en pause à la fin de cette vidéo',
			'videoControls.stillWatching' => 'Toujours en train de regarder ?',
			'videoControls.pausingIn' => ({required Object seconds}) => 'Pause dans ${seconds}s',
			'videoControls.continueWatching' => 'Continuer',
			'videoControls.autoPlayNext' => 'Lecture automatique de l’élément suivant',
			'videoControls.playNext' => 'Lire l\'épisode suivant',
			'videoControls.playButton' => 'Lire',
			'videoControls.pauseButton' => 'Pause',
			'videoControls.playbackPaused' => 'En pause',
			'videoControls.playbackResumed' => 'En lecture',
			'videoControls.loadingVideo' => 'Chargement de la vidéo',
			'videoControls.showPlaybackControls' => 'Afficher les commandes de lecture',
			'videoControls.hidePlaybackControls' => 'Masquer les commandes de lecture',
			'videoControls.seekBackwardButton' => ({required Object seconds}) => 'Reculer de ${seconds} secondes',
			'videoControls.seekForwardButton' => ({required Object seconds}) => 'Avancer de ${seconds} secondes',
			'videoControls.previousButton' => 'Épisode précédent',
			'videoControls.nextButton' => 'Épisode suivant',
			'videoControls.previousChapterButton' => 'Chapitre précédent',
			'videoControls.nextChapterButton' => 'Chapitre suivant',
			'videoControls.muteButton' => 'Couper le son',
			'videoControls.unmuteButton' => 'Rétablir le son',
			'videoControls.settingsButton' => 'Paramètres de lecture',
			'videoControls.infoButton' => 'Informations',
			'videoControls.tracksButton' => 'Audio et sous-titres',
			'videoControls.chaptersButton' => 'Chapitres',
			'videoControls.versionQualityButton' => 'Version et qualité',
			'videoControls.versionColumnHeader' => 'Version',
			'videoControls.qualityColumnHeader' => 'Qualité',
			'videoControls.qualityOriginal' => 'Originale',
			'videoControls.qualityPresetLabel' => ({required Object resolution, required Object bitrate}) => '${resolution}p ${bitrate} Mbps',
			'videoControls.qualityBitrateLabel' => ({required Object bitrate}) => '${bitrate} Mbit/s',
			'videoControls.subtitleOptions' => 'Options des sous-titres',
			'videoControls.transcodeUnavailableFallback' => 'Transcodage indisponible — lecture en qualité originale',
			'videoControls.subtitleUnavailableFallback' => 'Impossible de charger les sous-titres sélectionnés — poursuite de la lecture sans sous-titres',
			'videoControls.pipButton' => 'Mode image dans l’image',
			'videoControls.aspectRatioButton' => 'Format d\'image',
			'videoControls.ambientLighting' => 'Éclairage ambiant',
			'videoControls.fullscreenButton' => 'Passer en mode plein écran',
			'videoControls.exitFullscreenButton' => 'Quitter le mode plein écran',
			'videoControls.alwaysOnTopButton' => 'Toujours au premier plan',
			'videoControls.rotationLockButton' => 'Verrouillage de rotation',
			'videoControls.lockScreen' => 'Verrouiller l\'écran',
			'videoControls.screenLockButton' => 'Verrouillage de l\'écran',
			'videoControls.longPressToUnlock' => 'Appui long pour déverrouiller',
			'videoControls.timelineSlider' => 'Barre de progression vidéo',
			'videoControls.volumeSlider' => 'Niveau du volume',
			'videoControls.endsAt' => ({required Object time}) => 'Se termine à ${time}',
			'videoControls.pipActive' => 'Lecture en mode image dans l\'image',
			'videoControls.pipFailed' => 'Échec du démarrage du mode image dans l\'image',
			'videoControls.screenshotSaved' => 'Capture d\'écran enregistrée',
			'videoControls.screenshotFailed' => 'Impossible de prendre une capture d\'écran',
			'videoControls.zoomPercent' => ({required Object percent}) => 'Zoom ${percent} %',
			'videoControls.volumePercent' => ({required Object percent}) => 'Volume ${percent} %',
			'videoControls.pipErrors.androidVersion' => 'Nécessite Android 8.0 ou plus récent',
			'videoControls.pipErrors.iosVersion' => 'Nécessite iOS 15.0 ou plus récent',
			'videoControls.pipErrors.permissionDisabled' => 'Le mode image dans l’image est désactivé. Activez-le dans les paramètres système.',
			'videoControls.pipErrors.notSupported' => 'Cet appareil ne prend pas en charge le mode image dans l\'image',
			'videoControls.pipErrors.voSwitchFailed' => 'Échec du changement de sortie vidéo pour l\'image dans l\'image',
			'videoControls.pipErrors.failed' => 'Échec du démarrage du mode image dans l\'image',
			'videoControls.pipErrors.prepareFailed' => 'Impossible de préparer le mode image dans l\'image',
			'videoControls.pipErrors.unknown' => ({required Object error}) => 'Une erreur s\'est produite : ${error}',
			'videoControls.chapters' => 'Chapitres',
			'videoControls.noChaptersAvailable' => 'Aucun chapitre disponible',
			'videoControls.queue' => 'File d\'attente',
			'videoControls.noQueueItems' => 'Aucun élément dans la file d\'attente',
			'videoControls.noAudioDevicesAvailable' => 'Aucun appareil audio disponible',
			'videoControls.searchSubtitles' => 'Rechercher des sous-titres',
			'videoControls.language' => 'Langue',
			'videoControls.noSubtitlesFound' => 'Aucun sous-titre trouvé',
			'videoControls.subtitleDownloaded' => 'Sous-titre téléchargé',
			'videoControls.subtitleDownloadedNotApplied' => 'Le sous-titre a été téléchargé, mais n’a pas pu être sélectionné',
			'videoControls.subtitleDownloadFailed' => 'Échec du téléchargement du sous-titre',
			'videoControls.searchLanguages' => 'Rechercher des langues...',
			'videoControls.skipIntro' => 'Passer l’intro',
			'videoControls.skipCredits' => 'Passer le générique',
			'videoControls.nextEpisode' => 'Épisode suivant',
			'videoControls.subtitleTrack' => ({required Object n}) => 'Piste ${n}',
			'videoControls.subtitleFile' => ({required Object name}) => 'Sous-titre ${name}',
			'videoControls.forcedTrack' => ({required Object label}) => '${label} (forcé)',
			'videoControls.osdSubtitlesOff' => 'Sous-titres : désactivés',
			'videoControls.osdSubtitles' => ({required Object track}) => 'Sous-titres : ${track}',
			'videoControls.osdAudio' => ({required Object track}) => 'Audio : ${track}',
			'messages.markedAsWatched' => 'Marqué comme vu',
			'messages.markedAsUnwatched' => 'Marqué comme non vu',
			'messages.markedAsWatchedOffline' => 'Marqué comme vu (se synchronisera lorsque vous serez en ligne)',
			'messages.markedAsUnwatchedOffline' => 'Marqué comme non vu (sera synchronisé lorsque vous serez en ligne)',
			'messages.autoRemovedWatchedDownload' => ({required Object title}) => 'Supprimé automatiquement : ${title}',
			'messages.autoRemovedWatchedDownloads' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: '${n} téléchargement vu supprimé automatiquement', other: '${n} téléchargements vus supprimés automatiquement', ), 
			'messages.removedFromContinueWatching' => 'Supprimé de « Continuer à regarder »',
			'messages.errorLoading' => ({required Object error}) => 'Erreur : ${error}',
			'messages.searchPartialResults' => 'Certains serveurs multimédia n\'ont pas pu être interrogés. Affichage des résultats disponibles.',
			'messages.streamInterrupted' => 'La lecture a été interrompue. Appuyez sur Lecture ou avancez pour réessayer.',
			'messages.liveStreamInterrupted' => 'Le direct a été interrompu. Appuyez sur Lecture pour réessayer.',
			'messages.fileInfoNotAvailable' => 'Informations sur le fichier non disponibles',
			'messages.playbackAuthenticationRequired' => 'Reconnectez-vous au serveur multimédia pour lire cet élément.',
			'messages.playbackServerUnavailable' => 'Le serveur multimédia est indisponible. Réessayez plus tard.',
			'messages.playbackDataInvalid' => 'Le serveur a renvoyé des informations de lecture non valides.',
			'messages.playbackCancelled' => 'La lecture a été annulée.',
			'messages.playbackFailed' => 'Impossible de démarrer la lecture.',
			'messages.playbackFailedDetail' => ({required Object error}) => 'Impossible de démarrer la lecture : ${error}',
			'messages.audioOutputFailed' => 'La sortie audio a cessé de répondre. Vérifiez la connexion audio du téléviseur ou de l’ampli ; si les autres applications n’ont pas de son non plus, redémarrez l’appareil.',
			'messages.mediaUnavailable' => 'Ce contenu n’est plus disponible.',
			'messages.errorLoadingFileInfo' => ({required Object error}) => 'Erreur lors du chargement des informations sur le fichier : ${error}',
			'messages.errorLoadingSeries' => 'Erreur lors du chargement de la série',
			'messages.musicNotSupported' => 'La lecture de musique n\'est pas encore prise en charge',
			'messages.noDescriptionAvailable' => 'Aucune description disponible',
			'messages.noProfilesAvailable' => 'Aucun profil disponible',
			'messages.contactAdminForProfiles' => 'Contactez votre administrateur serveur pour ajouter des profils',
			'messages.unableToDetermineLibrarySection' => 'Impossible de déterminer la section de la bibliothèque pour cet élément',
			'messages.logsCleared' => 'Journaux effacés',
			'messages.logsCopied' => 'Journaux copiés dans le presse-papiers',
			'messages.noLogsAvailable' => 'Aucun journal disponible',
			'messages.libraryScanning' => ({required Object title}) => 'Analyse de « ${title} »…',
			'messages.libraryScanStarted' => ({required Object title}) => 'Analyse de la bibliothèque lancée pour « ${title} »',
			'messages.libraryScanFailed' => ({required Object error}) => 'Échec de l’analyse de la bibliothèque : ${error}',
			'messages.metadataRefreshing' => ({required Object title}) => 'Actualisation des métadonnées de « ${title} »…',
			'messages.metadataRefreshStarted' => ({required Object title}) => 'Actualisation des métadonnées lancée pour « ${title} »',
			'messages.metadataRefreshFailed' => ({required Object error}) => 'Échec de l’actualisation des métadonnées : ${error}',
			'messages.logoutConfirm' => 'Êtes-vous sûr de vouloir vous déconnecter ?',
			'messages.logoutDeviceConfirm' => 'Se déconnecter de Luroka sur cet appareil ? Tous les profils, y compris les profils Enfants, les comptes de serveur et les médias téléchargés seront supprimés de cet appareil. Vous pourrez vous reconnecter plus tard.',
			'messages.noSeasonsFound' => 'Aucune saison trouvée',
			'messages.seasonsLoadFailed' => 'Impossible de charger les saisons',
			'messages.noEpisodesFound' => 'Aucun épisode trouvé dans la première saison',
			'messages.noEpisodesFoundGeneral' => 'Aucun épisode trouvé',
			'messages.episodesLoadFailed' => 'Impossible de charger les épisodes',
			'messages.noResultsFound' => 'Aucun résultat trouvé',
			'messages.sleepTimerSet' => ({required Object label}) => 'Minuterie de mise en veille réglée sur ${label}',
			'messages.noItemsAvailable' => 'Aucun élément disponible',
			'messages.failedToCreatePlayQueueNoItems' => 'Impossible de créer la file d’attente de lecture : aucun élément',
			'messages.failedPlayback' => ({required Object action, required Object error}) => 'Échec de ${action} : ${error}',
			'messages.switchingToCompatiblePlayer' => 'Passage au lecteur compatible...',
			'messages.serverLimitTitle' => 'Échec de la lecture',
			'messages.serverLimitBody' => 'Erreur serveur (HTTP 500). Une limite de bande passante/transcodage a probablement rejeté cette session. Demandez au propriétaire de l\'ajuster.',
			'messages.mediaUnreadableTitle' => 'Fichier indisponible',
			'messages.mediaUnreadableBody' => 'Le serveur a trouvé cet élément mais n\'a pas pu lire son fichier (HTTP 404). Le fichier a probablement été déplacé, supprimé, ou son stockage est hors ligne. Demandez au propriétaire du serveur de vérifier le fichier et de relancer l\'analyse de la bibliothèque.',
			'messages.serverBusyTitle' => 'Flux indisponible',
			'messages.serverBusyBody' => 'Le serveur a refusé à plusieurs reprises de diffuser ce fichier (HTTP 503). Il est peut-être en cours de redémarrage ou occupé, ou le stockage du fichier est peut-être hors ligne. Réessayez dans un instant. Si le problème persiste, demandez au propriétaire du serveur de vérifier le serveur et le stockage du fichier.',
			'messages.playbackNotAllowedTitle' => 'Lecture non autorisée',
			'messages.playbackNotAllowedBody' => 'Le serveur a refusé de diffuser cet élément (HTTP 403). Votre compte n\'a peut-être pas l\'autorisation de le lire, ou le serveur n\'autorise peut-être la lecture que sur son réseau local.',
			'messages.logsUploaded' => 'Journaux envoyés',
			'messages.logsUploadFailed' => 'Échec de l’envoi des journaux',
			'messages.logId' => 'Identifiant du journal',
			'messages.burnedSubtitlesUseMenu' => 'Les sous-titres sont incrustés à l’image de ce flux. Modifiez-les depuis le menu des sous-titres.',
			'messages.noVideoUrl' => 'Aucune URL vidéo disponible',
			'messages.playbackNoMediaSources' => 'Le serveur n’a renvoyé aucune source multimédia lisible',
			'messages.playbackDataNotPrepared' => 'La lecture a été lancée avant que les données nécessaires soient prêtes',
			'messages.streamSelectionUnavailable' => 'La sélection des flux n’est pas disponible pour cette source',
			'messages.streamSelectionFailed' => 'Impossible d’appliquer les flux sélectionnés',
			'messages.trackSelectionNotRemembered' => 'Ce choix de piste ne s’applique qu’à la lecture en cours.',
			'messages.serverUnavailableForProfile' => 'Aucun serveur n’est disponible pour le profil actif',
			'messages.logSupportReference' => 'Référence d\'assistance',
			'messages.copyFullLogId' => 'Copier l\'ID complet du journal',
			'sourceLibraries.title' => 'Vos serveurs & bibliothèques',
			'sourceLibraries.description' => 'Choisissez les bibliothèques que Luroka utilise pour l\'accueil, la recherche, la découverte de la disponibilité et les studios. L’ordre des lignes d’accueil est personnalisé séparément.',
			'sourceLibraries.partial' => 'Certains serveurs n\'ont pas pu être vérifiés. Vos choix enregistrés pour ces bibliothèques sont conservés. Actualisez pour réessayer.',
			'sourceLibraries.loadFailed' => 'Impossible de charger vos bibliothèques. Vérifiez la connexion et réessayez.',
			'sourceLibraries.notSelected' => 'Non disponible dans les bibliothèques sélectionnées.',
			'sourceLibraries.checkOthers' => 'Vérifiez les autres sources connectées',
			'sourceLibraries.otherSources' => 'Disponible sur d\'autres sources connectées',
			'sourceLibraries.playOnce' => 'Jouer une fois',
			'sourceLibraries.includeLibrary' => 'Inclure cette bibliothèque',
			'sourceLibraries.noOthers' => 'Aucune copie trouvée sur d\'autres sources connectées.',
			'sourceLibraries.chooseOne' => 'Choisissez au moins une bibliothèque pour continuer.',
			'subtitlingStyling.text' => 'Texte',
			'subtitlingStyling.border' => 'Bordure',
			'subtitlingStyling.background' => 'Arrière-plan',
			'subtitlingStyling.fontSize' => 'Taille de la police',
			'subtitlingStyling.textColor' => 'Couleur du texte',
			'subtitlingStyling.borderSize' => 'Taille de la bordure',
			'subtitlingStyling.borderColor' => 'Couleur de la bordure',
			'subtitlingStyling.backgroundOpacity' => 'Opacité d\'arrière-plan',
			'subtitlingStyling.backgroundColor' => 'Couleur d\'arrière-plan',
			'subtitlingStyling.position' => 'Position',
			'subtitlingStyling.assOverride' => 'Remplacement ASS',
			'subtitlingStyling.overrideScale' => 'Mettre à l’échelle',
			'subtitlingStyling.overrideForce' => 'Forcer',
			'subtitlingStyling.overrideStrip' => 'Supprimer le style',
			'subtitlingStyling.positionTop' => 'Haut',
			'subtitlingStyling.positionBottom' => 'Bas',
			'subtitlingStyling.useMargins' => 'Utiliser les marges',
			'subtitlingStyling.useMarginsDescription' => 'Autoriser les sous-titres textuels dans l’espace en dehors de la vidéo. Les sous-titres stylés peuvent conserver leur position d’origine.',
			'subtitlingStyling.anchorToScreen' => 'Ancrer à l’écran',
			'subtitlingStyling.anchorToScreenDescription' => 'Afficher les sous-titres textuels dans les bandes noires sous les vidéos en écran large',
			'subtitlingStyling.bold' => 'Gras',
			'subtitlingStyling.italic' => 'Italique',
			_ => null,
		} ?? switch (path) {
			'subtitlingStyling.renderResolution' => 'Résolution de rendu',
			'subtitlingStyling.renderResolutionScreen' => 'Résolution de l\'écran',
			'subtitlingStyling.renderResolutionVideo' => 'Résolution de la vidéo',
			'mpvConfig.title' => 'Configuration mpv',
			'mpvConfig.description' => 'Paramètres avancés du lecteur vidéo',
			'mpvConfig.presets' => 'Préréglages',
			'mpvConfig.noPresets' => 'Aucun préréglage enregistré',
			'mpvConfig.saveAsPreset' => 'Enregistrer comme préréglage...',
			'mpvConfig.presetName' => 'Nom du préréglage',
			'mpvConfig.presetNameHint' => 'Entrez un nom pour ce préréglage',
			'mpvConfig.loadPreset' => 'Charger',
			'mpvConfig.deletePreset' => 'Supprimer',
			'mpvConfig.presetSaved' => 'Préréglage enregistré',
			'mpvConfig.presetLoaded' => 'Préréglage chargé',
			'mpvConfig.presetDeleted' => 'Préréglage supprimé',
			'mpvConfig.confirmDeletePreset' => 'Êtes-vous sûr de vouloir supprimer ce préréglage ?',
			'mpvConfig.configPlaceholder' => 'gpu-api=vulkan\nhwdec=auto\n# comment',
			'mpvConfig.lineHint' => 'option=value',
			'mpvConfig.addLine' => 'Ajouter une ligne',
			'mpvConfig.removeLine' => 'Supprimer la ligne',
			'mpvConfig.embeddedVoHint' => 'vo, gpu-context et gpu-api sont ignorés sous Linux : la vidéo intégrée est toujours rendue via vo=libmpv sur le plan vidéo, et gpu-next (dont les shaders de calcul comme ArtCNN ont besoin) ne peut pas fonctionner en mode intégré.',
			'dialog.confirmAction' => 'Confirmer l\'action',
			'profiles.manageProfiles' => 'Gérer les profils',
			'profiles.quickAccess' => 'Accès rapide',
			'profiles.signOutDevice' => 'Se déconnecter de cet appareil',
			'profiles.addLurokaProfile' => 'Ajouter le profil Luroka',
			'profiles.switchingProfile' => 'Changement de profil…',
			'profiles.deleteThisProfileTitle' => 'Supprimer ce profil ?',
			'profiles.deleteThisProfileMessage' => ({required Object displayName}) => 'Supprimer ${displayName}. Les connexions ne sont pas affectées.',
			'profiles.active' => 'Actif',
			'profiles.manage' => 'Gérer',
			'profiles.delete' => 'Supprimer',
			'profiles.signOut' => 'Se déconnecter',
			'profiles.signOutPlexTitle' => 'Se déconnecter de Plex ?',
			'profiles.signOutPlexMessage' => ({required Object displayName}) => 'Supprimer ${displayName} et tous les utilisateurs Plex Home ? Reconnexion possible à tout moment.',
			'profiles.signOutPlexDeleteDownloads' => 'Supprimez également les téléchargements',
			'profiles.signOutPlexDeleteDownloadsDescription' => 'Sinon, ils restent sur cet appareil et reviennent lorsque vous vous reconnectez à ce compte.',
			'profiles.signedOutPlex' => 'Déconnecté de Plex.',
			'profiles.signOutFailed' => 'Échec de la déconnexion.',
			'profiles.sectionTitle' => 'Profils',
			'profiles.summarySingle' => 'Ajoutez des profils pour mélanger utilisateurs gérés et identités locales',
			'profiles.summaryMultipleWithActive' => ({required Object count, required Object activeName}) => '${count} profils · actif : ${activeName}',
			'profiles.summaryMultiple' => ({required Object count}) => '${count} profils',
			'profiles.removeConnectionTitle' => 'Retirer la connexion ?',
			'profiles.removeConnectionMessage' => ({required Object displayName, required Object connectionLabel}) => 'Supprimer l\'accès de ${displayName} à ${connectionLabel}. Les autres profils le conservent.',
			'profiles.deleteProfileTitle' => 'Supprimer le profil ?',
			'profiles.deleteProfileMessage' => ({required Object displayName}) => 'Supprimer ${displayName} et ses connexions. Les serveurs restent disponibles.',
			'profiles.profileNameLabel' => 'Nom du profil',
			'profiles.pinProtectionLabel' => 'Protection par code PIN',
			'profiles.pinManagedByPlex' => 'PIN géré par Plex. Modifier sur plex.tv.',
			'profiles.noPinSetEditOnPlex' => 'Aucun PIN défini. Pour en exiger un, modifiez l\'utilisateur Accueil sur plex.tv.',
			'profiles.setPin' => 'Définir un PIN',
			'profiles.setPinTitle' => 'Définir un PIN',
			'profiles.confirmPinTitle' => 'Confirmer le PIN',
			'profiles.pinSet' => 'PIN défini',
			'profiles.changePin' => 'Modifier',
			'profiles.removePin' => 'Retirer',
			'profiles.connectionsLabel' => 'Connexions',
			'profiles.add' => 'Ajouter',
			'profiles.deleteProfileButton' => 'Supprimer le profil',
			'profiles.noConnectionsHint' => 'Aucune connexion — ajoutez-en une pour utiliser ce profil.',
			'profiles.noConnections' => 'Aucune connexion',
			'profiles.plexHomeAccount' => 'Compte Plex Home',
			'profiles.plexAccountChip' => ({required Object account}) => 'Compte Plex : ${account}',
			'profiles.plexAccountUserChip' => ({required Object user, required Object account}) => '${user} via ${account}',
			'profiles.connectionDefault' => 'Par défaut',
			'profiles.connectionAs' => ({required Object displayName}) => 'en tant que ${displayName}',
			'profiles.makeDefault' => 'Définir par défaut',
			'profiles.removeConnection' => 'Retirer',
			'profiles.profileRenamed' => 'Profil renommé.',
			'profiles.borrowAddTo' => ({required Object displayName}) => 'Ajouter à ${displayName}',
			'profiles.borrowExplain' => 'Emprunter la connexion d\'un autre profil. Les profils protégés par PIN exigent un PIN.',
			'profiles.borrowEmpty' => 'Rien à emprunter pour le moment.',
			'profiles.borrowEmptySubtitle' => 'Connectez d\'abord Plex, Jellyfin ou Emby à un autre profil.',
			'profiles.borrowLoadFailed' => 'Impossible de charger les connexions disponibles. Réessayez.',
			'profiles.borrowFromProfile' => ({required Object displayName}) => 'De ${displayName}',
			'profiles.borrowConnectionBorrowed' => 'Connexion empruntée.',
			'profiles.borrowFailed' => 'Impossible d\'emprunter la connexion.',
			'profiles.incorrectPin' => 'PIN incorrect.',
			'profiles.incorrectPinTryAgain' => 'PIN incorrect. Veuillez réessayer.',
			'profiles.sourceProfileMissingParentAccount' => 'Le profil source ne possède pas de compte parent.',
			'profiles.failedToLoadHomeUsers' => 'Impossible de charger vos utilisateurs Plex Home. Vérifiez votre connexion et réessayez.',
			'profiles.failedToVerifyPin' => 'Impossible de vérifier le PIN.',
			'profiles.newProfile' => 'Nouveau profil',
			'profiles.profileNameHint' => 'ex. Invités, Enfants, Salon familial',
			'profiles.pinProtectionOptional' => 'Protection par PIN (optionnelle)',
			'profiles.pinExplain' => 'PIN à 4 chiffres requis pour changer de profil.',
			'profiles.continueButton' => 'Continuer',
			'profiles.pinsDontMatch' => 'Les PIN ne correspondent pas',
			'profiles.tokenIdentityMismatch' => 'Le jeton du profil Plex correspond à un serveur inattendu',
			'connections.sectionTitle' => 'Connexions',
			'connections.addConnection' => 'Ajouter une connexion',
			'connections.addConnectionSubtitleNoProfile' => 'Connectez-vous avec Plex ou connectez un serveur Jellyfin ou Emby',
			'connections.addConnectionSubtitleScoped' => ({required Object displayName}) => 'Ajouter à ${displayName} : Plex, Jellyfin, Emby ou une autre connexion de profil',
			'connections.sessionExpiredOne' => ({required Object name}) => 'Session expirée pour ${name}',
			'connections.sessionExpiredMany' => ({required Object count}) => 'Session expirée pour ${count} serveurs',
			'connections.accessDeniedOne' => ({required Object name}) => '${name} a refusé l\'accès à ce compte',
			'connections.accessDeniedMany' => ({required Object count}) => '${count} serveurs ont refusé l\'accès à ce compte',
			'connections.signInAgain' => 'Se reconnecter',
			'connections.editMediaBrowserTitle' => ({required Object product}) => 'Modifier la connexion ${product}',
			'connections.editMediaBrowserIntro' => ({required Object serverName}) => 'Ajoutez ou retirez des URL pour ${serverName}. Luroka utilisera l\'URL joignable avec la latence la plus faible.',
			'serversAccounts.title' => 'Serveurs et comptes',
			'serversAccounts.subtitle' => 'Statut de connexion pour vos serveurs Plex, Jellyfin et Emby',
			'serversAccounts.online' => 'En ligne',
			'serversAccounts.offline' => 'Hors ligne',
			'serversAccounts.unknown' => 'Pas connecté ici',
			'serversAccounts.usedByNone' => 'Non utilisé par aucun profil',
			'serversAccounts.usedByOne' => ({required Object name}) => 'Utilisé par ${name}',
			'serversAccounts.usedByMany' => ({required Object name, required Object count}) => 'Utilisé par ${name} et ${count} plus',
			'serversAccounts.serversOnline' => ({required Object online, required Object total}) => '${online} des serveurs ${total} en ligne',
			'serversAccounts.noServers' => 'Rien de connecté pour l\'instant. Ajoutez votre compte Plex ou un serveur Jellyfin ou Emby.',
			'serversAccounts.editUrls' => 'Modifier les URL du serveur',
			'accountPreferences.sectionTitle' => 'Préférences du compte',
			'accountPreferences.hubSubtitleSingle' => ({required Object account}) => 'Options audio, sous-titres et bibliothèque enregistrées sur ${account}',
			'accountPreferences.hubSubtitleMultiple' => ({required Object count}) => 'Options audio, sous-titres et bibliothèque enregistrées sur ${count} comptes',
			'accountPreferences.pickAccount' => 'Chaque compte enregistre ses propres préférences. Choisissez celui à modifier.',
			'accountPreferences.storedOnAccount' => 'Ces options sont enregistrées sur le compte du serveur et partagées par chaque profil et application Luroka utilisant ce compte, y compris sur d\'autres appareils.',
			'accountPreferences.noAccounts' => 'Aucun compte à configurer',
			'accountPreferences.noAccountsHint' => 'Connectez-vous à Plex, ou connectez un serveur Jellyfin ou Emby : les préférences enregistrées sur ce compte apparaîtront ici.',
			'accountPreferences.unavailable' => 'Impossible de joindre ce compte',
			'accountPreferences.loadFailed' => 'Impossible de charger ces préférences',
			'accountPreferences.noPreference' => 'Aucune préférence',
			'accountPreferences.notSet' => 'Non défini',
			'accountPreferences.groups.audioAndSubtitles' => 'Audio et sous-titres',
			'accountPreferences.groups.libraryDisplay' => 'Bibliothèque',
			'accountPreferences.groups.personalMedia' => 'Médias personnels',
			'accountPreferences.preferredAudioLanguage' => 'Langue audio préférée',
			'accountPreferences.autoSelectAudio' => 'Choisir l\'audio par langue',
			'accountPreferences.autoSelectAudioDescription' => 'Désactivé : la piste audio marquée par défaut dans le fichier est conservée.',
			'accountPreferences.preferredSubtitleLanguage' => 'Langue de sous-titres préférée',
			'accountPreferences.subtitleMode' => 'Activer les sous-titres',
			'accountPreferences.subtitleModes.none' => 'Sélection manuelle',
			'accountPreferences.subtitleModes.noneDescription' => 'Ne jamais activer les sous-titres automatiquement.',
			'accountPreferences.subtitleModes.defaultMode' => 'Suivre les indicateurs des pistes',
			'accountPreferences.subtitleModes.defaultModeDescription' => 'Utiliser les indicateurs par défaut et forcés enregistrés sur chaque piste de sous-titres.',
			'accountPreferences.subtitleModes.always' => 'Toujours activé',
			'accountPreferences.subtitleModes.alwaysDescription' => 'Activer une piste de sous-titres dans la langue préférée lorsqu\'elle existe.',
			'accountPreferences.subtitleModes.onlyForced' => 'Sous-titres forcés uniquement',
			'accountPreferences.subtitleModes.onlyForcedDescription' => 'Charger uniquement les pistes marquées comme forcées.',
			'accountPreferences.subtitleModes.smart' => 'Avec l\'audio en langue étrangère',
			'accountPreferences.subtitleModes.smartDescription' => 'Activer les sous-titres uniquement lorsque l\'audio est dans une autre langue.',
			'accountPreferences.subtitleAccessibility' => 'Sous-titres SDH',
			'accountPreferences.subtitleAccessibilityOptions.preferNonSdh' => 'Préférer les sous-titres non SDH',
			'accountPreferences.subtitleAccessibilityOptions.preferSdh' => 'Préférer les sous-titres SDH',
			'accountPreferences.subtitleAccessibilityOptions.onlySdh' => 'Sous-titres SDH uniquement',
			'accountPreferences.subtitleAccessibilityOptions.onlyNonSdh' => 'Sous-titres non SDH uniquement',
			'accountPreferences.forcedSubtitles' => 'Sous-titres forcés',
			'accountPreferences.forcedSubtitleOptions.preferNonForced' => 'Préférer les sous-titres non forcés',
			'accountPreferences.forcedSubtitleOptions.preferForced' => 'Préférer les sous-titres forcés',
			'accountPreferences.forcedSubtitleOptions.onlyForced' => 'Sous-titres forcés uniquement',
			'accountPreferences.forcedSubtitleOptions.onlyNonForced' => 'Sous-titres non forcés uniquement',
			'accountPreferences.displayMissingEpisodes' => 'Afficher les épisodes manquants',
			'accountPreferences.displayMissingEpisodesDescription' => 'Répertorier les épisodes connus du serveur mais sans fichier.',
			'accountPreferences.hidePlayedInLatest' => 'Masquer les éléments vus dans « Récemment ajouté »',
			'accountPreferences.hidePlayedInLatestDescription' => 'Exclure les éléments déjà vus des lignes « Récemment ajouté » du serveur.',
			'accountPreferences.displayCollectionsView' => 'Afficher la vue Collections',
			'accountPreferences.displayCollectionsViewDescription' => 'Proposer la vue Collections du serveur en plus de vos bibliothèques.',
			'accountPreferences.rewatchingInNextUp' => 'Conserver les séries revues dans « À suivre »',
			'accountPreferences.rewatchingInNextUpDescription' => 'Une fois une série terminée, si vous la recommencez, « À suivre » suit le revisionnage au lieu de la retirer.',
			'accountPreferences.watchedIndicator' => 'Indicateurs de visionnage',
			'accountPreferences.watchedIndicatorOptions.none' => 'Jamais',
			'accountPreferences.watchedIndicatorOptions.moviesAndShows' => 'Films et séries TV',
			'accountPreferences.watchedIndicatorOptions.movies' => 'Films uniquement',
			'accountPreferences.watchedIndicatorOptions.shows' => 'Séries TV uniquement',
			'accountPreferences.mediaReviewsVisibility' => 'Notes et critiques',
			'accountPreferences.mediaReviewsOptions.usersAndCritics' => 'Utilisateurs et critiques',
			'accountPreferences.mediaReviewsOptions.usersOnly' => 'Utilisateurs uniquement',
			'accountPreferences.mediaReviewsOptions.criticsOnly' => 'Critiques uniquement',
			'accountPreferences.mediaReviewsOptions.nobody' => 'Masquées',
			'discover.title' => 'Découvrir',
			'discover.noContentAvailable' => 'Aucun contenu disponible',
			'discover.addMediaToLibraries' => 'Ajoutez des médias à vos bibliothèques',
			'discover.continueWatching' => 'Continuer à regarder',
			'discover.continueWatchingIn' => ({required Object library}) => 'Continuer à regarder dans ${library}',
			'discover.nextUp' => 'À suivre',
			'discover.nextUpIn' => ({required Object library}) => 'À suivre dans ${library}',
			'discover.recentlyAdded' => 'Récemment ajouté',
			'discover.recentlyAddedIn' => ({required Object library}) => 'Récemment ajouté dans ${library}',
			'discover.latestAlbumsIn' => ({required Object library}) => 'Derniers albums dans ${library}',
			'discover.recentlyPlayedIn' => ({required Object library}) => 'Récemment lus dans ${library}',
			'discover.mostPlayedIn' => ({required Object library}) => 'Les plus lus dans ${library}',
			'discover.playEpisode' => ({required Object season, required Object episode}) => 'S${season}E${episode}',
			'discover.overview' => 'Aperçu',
			'discover.cast' => 'Distribution',
			'discover.extras' => 'Bandes-annonces et bonus',
			'discover.studio' => 'Studio',
			'discover.rating' => 'Évaluation',
			'discover.director' => 'Réalisateur',
			'discover.directors' => 'Réalisateurs',
			'discover.movie' => 'Film',
			'discover.tvShow' => 'Série TV',
			'discover.minutesLeft' => ({required Object minutes}) => '${minutes} min restantes',
			'discover.moreLikeThis' => 'Plus de contenus similaires',
			'discover.titleCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: '${n} titre', other: '${n} titres', ), 
			'discover.person.born' => 'Né',
			'discover.person.died' => 'Décédé',
			'discover.person.birthplace' => 'Lieu de naissance',
			'discover.person.dateWithAge' => ({required Object date, required Object age}) => '${date} (âge ${age})',
			'discover.person.dateWithAgeAtDeath' => ({required Object date, required Object age}) => '${date} (${age} vieilli)',
			'errors.searchFailed' => ({required Object error}) => 'Échec de la recherche : ${error}',
			'errors.searchUnavailable' => 'La recherche n\'a pu atteindre aucun serveur multimédia.',
			'errors.connectionTimeout' => ({required Object context}) => 'Délai d\'attente de connexion dépassé pendant le chargement ${context}',
			'errors.connectionFailed' => 'Impossible de se connecter au serveur multimédia',
			'errors.unableToLoad' => ({required Object context}) => 'Impossible de charger ${context}. Réessayez.',
			'errors.noClientAvailable' => 'Aucun client disponible',
			'errors.pleaseEnterToken' => 'Veuillez saisir un jeton',
			'errors.invalidToken' => 'Jeton non valide',
			'errors.failedToVerifyToken' => ({required Object error}) => 'Échec de la vérification du jeton : ${error}',
			'errors.failedToSwitchProfile' => ({required Object displayName}) => 'Impossible de changer de profil vers ${displayName}',
			'errors.failedToDeleteProfile' => ({required Object displayName}) => 'Impossible de supprimer ${displayName}',
			'errors.failedToRate' => 'Impossible de mettre à jour la note',
			'errors.reasonTimedOut' => 'le délai d\'attente de la connexion a été dépassé',
			'errors.reasonUnreachable' => 'le serveur n\'a pas pu être atteint',
			'errors.reasonRefused' => 'le serveur a refusé la requête',
			'errors.reasonNotFound' => 'l\'élément ne se trouve plus sur le serveur',
			'errors.reasonServerError' => 'le serveur a signalé une erreur',
			'errors.reasonCancelled' => 'la requête a été annulée',
			'errors.reasonUnexpected' => 'une erreur inattendue s\'est produite',
			'libraries.tvLayoutTitle' => 'Sélecteur de bibliothèques sur TV',
			'libraries.tvQuickMenu' => 'Menu rapide',
			'libraries.tvCinemaShelf' => 'Rangée cinéma',
			'libraries.tvPosterGallery' => 'Galerie d’affiches',
			'libraries.tvOpenLibrary' => 'Ouvrir la bibliothèque',
			'libraries.tvLibraryPosition' => ({required Object index, required Object total}) => '${index} sur ${total}',
			'libraries.title' => 'Bibliothèques',
			'libraries.fallbackTitle' => 'Bibliothèque',
			'libraries.scanLibraryFiles' => 'Scanner les fichiers de la bibliothèque',
			'libraries.scanLibrary' => 'Scanner la bibliothèque',
			'libraries.analyze' => 'Analyser',
			'libraries.analyzeLibrary' => 'Analyser la bibliothèque',
			'libraries.refreshMetadata' => 'Actualiser les métadonnées',
			'libraries.emptyTrash' => 'Vider la corbeille',
			'libraries.emptyingTrash' => ({required Object title}) => 'Vidage de la corbeille de « ${title} »…',
			'libraries.trashEmptied' => ({required Object title}) => 'Corbeille vidée pour « ${title} »',
			'libraries.failedToEmptyTrash' => ({required Object error}) => 'Échec du vidage de la corbeille : ${error}',
			'libraries.analyzing' => ({required Object title}) => 'Analyse de « ${title} »…',
			'libraries.analysisStarted' => ({required Object title}) => 'Analyse lancée pour « ${title} »',
			'libraries.failedToAnalyze' => ({required Object error}) => 'Échec de l’analyse de la bibliothèque : ${error}',
			'libraries.noLibrariesFound' => 'Aucune bibliothèque trouvée',
			'libraries.allLibrariesHidden' => 'Toutes les bibliothèques sont masquées',
			'libraries.hiddenLibrariesCount' => ({required Object count}) => 'Bibliothèques masquées (${count})',
			'libraries.thisLibraryIsEmpty' => 'Cette bibliothèque est vide',
			'libraries.noItemsMatchFilters' => 'Aucun élément ne correspond aux filtres actifs',
			'libraries.resetFilters' => 'Réinitialiser les filtres',
			'libraries.all' => 'Tout',
			'libraries.clearAll' => 'Tout effacer',
			'libraries.scanLibraryConfirm' => ({required Object title}) => 'Voulez-vous vraiment scanner « ${title} » ?',
			'libraries.analyzeLibraryConfirm' => ({required Object title}) => 'Voulez-vous vraiment analyser « ${title} » ?',
			'libraries.refreshMetadataConfirm' => ({required Object title}) => 'Voulez-vous vraiment actualiser les métadonnées de « ${title} » ?',
			'libraries.emptyTrashConfirm' => ({required Object title}) => 'Voulez-vous vraiment vider la corbeille de « ${title} » ?',
			'libraries.manageLibraries' => 'Gérer les bibliothèques',
			'libraries.sort' => 'Trier',
			'libraries.sortBy' => 'Trier par',
			'libraries.filters' => 'Filtres',
			'libraries.confirmActionMessage' => 'Êtes-vous sûr de vouloir effectuer cette action ?',
			'libraries.showLibrary' => 'Afficher la bibliothèque',
			'libraries.hideLibrary' => 'Masquer la bibliothèque',
			'libraries.libraryOptions' => 'Options de bibliothèque',
			'libraries.content' => 'contenu de la bibliothèque',
			'libraries.selectLibrary' => 'Sélectionner la bibliothèque',
			'libraries.filtersWithCount' => ({required Object count}) => 'Filtres (${count})',
			'libraries.noRecommendations' => 'Aucune recommandation disponible',
			'libraries.noCollections' => 'Aucune collection dans cette bibliothèque',
			'libraries.noFoldersFound' => 'Aucun dossier trouvé',
			'libraries.folders' => 'dossiers',
			'libraries.tabs.recommended' => 'Recommandé',
			'libraries.tabs.browse' => 'Parcourir',
			'libraries.tabs.collections' => 'Collections',
			'libraries.tabs.playlists' => 'Playlists',
			'libraries.groupings.title' => 'Regroupement',
			'libraries.groupings.all' => 'Tous',
			'libraries.groupings.movies' => 'Films',
			'libraries.groupings.shows' => 'Séries TV',
			'libraries.groupings.seasons' => 'Saisons',
			'libraries.groupings.episodes' => 'Épisodes',
			'libraries.groupings.artists' => 'Artistes',
			'libraries.groupings.albums' => 'Albums',
			'libraries.groupings.tracks' => 'Titres',
			'libraries.groupings.folders' => 'Dossiers',
			'libraries.filterCategories.genre' => 'Genre',
			'libraries.filterCategories.year' => 'Année',
			'libraries.filterCategories.contentRating' => 'Classification',
			'libraries.filterCategories.tag' => 'Étiquette',
			'libraries.filterCategories.unwatched' => 'Non vus',
			'libraries.filterCategories.unplayed' => 'Non lus',
			'libraries.filterCategories.favorites' => 'Favoris',
			'libraries.filterCategories.filePath' => 'Chemin du fichier',
			'libraries.sortLabels.title' => 'Titre',
			'libraries.sortLabels.dateAdded' => 'Date d\'ajout',
			'libraries.sortLabels.releaseDate' => 'Date de sortie',
			'libraries.sortLabels.rating' => 'Note',
			'libraries.sortLabels.communityRating' => 'Note communautaire',
			'libraries.sortLabels.criticRating' => 'Note critique',
			'libraries.sortLabels.userRating' => 'Note utilisateur',
			'libraries.sortLabels.datePlayed' => 'Date de lecture',
			'libraries.sortLabels.playCount' => 'Lectures',
			'libraries.sortLabels.productionYear' => 'Année de production',
			'libraries.sortLabels.runtime' => 'Durée',
			'libraries.sortLabels.officialRating' => 'Classification officielle',
			'libraries.sortLabels.premiereDate' => 'Date de première',
			'libraries.sortLabels.startDate' => 'Date de début',
			'libraries.sortLabels.airTime' => 'Heure de diffusion',
			'libraries.sortLabels.studio' => 'Studio',
			'libraries.sortLabels.random' => 'Aléatoire',
			'libraries.sortLabels.dateShared' => 'Date de partage',
			'libraries.sortLabels.latestEpisodeAirDate' => 'Dernière date de diffusion',
			'libraries.sortLabels.lastEpisodeDateAdded' => 'Date d\'ajout du dernier épisode',
			'libraries.sortLabels.dateDownloaded' => 'Date de téléchargement',
			'libraries.sortLabels.size' => 'Taille',
			'libraries.sortLabels.library' => 'Bibliothèque',
			'libraries.advancedFilters.include' => 'Inclure',
			'libraries.advancedFilters.exclude' => 'Exclure',
			'libraries.advancedFilters.any' => 'N\'importe lequel',
			'libraries.advancedFilters.yes' => 'Oui',
			'libraries.advancedFilters.no' => 'Non',
			'libraries.advancedFilters.not' => ({required Object value}) => 'Pas ${value}',
			'libraries.advancedFilters.valueCount' => ({required Object count}) => '${count} sélectionné',
			'libraries.advancedFilters.valueCountExcluded' => ({required Object count}) => '${count} exclu',
			'libraries.advancedFilters.searchValues' => 'Rechercher des valeurs',
			'libraries.advancedFilters.noValues' => 'Aucune valeur',
			'libraries.advancedFilters.matchContains' => 'Contient',
			'libraries.advancedFilters.matchNotContains' => 'Ne contient pas',
			'libraries.advancedFilters.matchIs' => 'Est-ce',
			'libraries.advancedFilters.matchIsNot' => 'N\'est-ce pas',
			'libraries.advancedFilters.matchBeginsWith' => 'Commence par',
			'libraries.advancedFilters.matchEndsWith' => 'Se termine par',
			'libraries.advancedFilters.textHint' => 'Tapez pour correspondre',
			'libraries.advancedFilters.from' => 'De',
			'libraries.advancedFilters.to' => 'À',
			'libraries.advancedFilters.range' => ({required Object from, required Object to}) => '${from} à ${to}',
			'libraries.advancedFilters.atLeast' => ({required Object value}) => '${value} et plus',
			'libraries.advancedFilters.atMost' => ({required Object value}) => 'Jusqu\'à ${value}',
			'libraries.advancedFilters.dateLastDays' => ({required Object count}) => 'Derniers jours ${count}',
			'libraries.advancedFilters.dateLastYear' => 'Année passée',
			'libraries.advancedFilters.dateOlderThanDays' => ({required Object count}) => 'Plus ancien que ${count} jours',
			'libraries.advancedFilters.dateOlderThanYear' => 'Plus d\'un an',
			'about.title' => 'À propos',
			'about.openSourceLicenses' => 'Licences libres',
			'about.versionLabel' => ({required Object version}) => 'Version ${version}',
			'about.appDescription' => 'Un magnifique client Plex, Jellyfin et Emby pour Flutter',
			'about.customSource' => 'Code source',
			'about.basedOnLuroka' => 'Construit sur la base de code Plezy',
			'about.viewLicensesDescription' => 'Afficher les licences des bibliothèques tierces',
			'about.appSection' => 'Application',
			'about.communitySection' => 'Communauté',
			'about.creditsSection' => 'Crédits',
			'about.legalSection' => 'Juridique',
			'about.versionMeta' => ({required Object version, required Object build, required Object platform}) => 'v${version} (${build}) · ${platform}',
			'about.versionMetaNoBuild' => ({required Object version, required Object platform}) => 'v${version} · ${platform}',
			'about.versionUnavailable' => 'Version indisponible',
			'about.versionDetails' => 'Détails des versions',
			'about.versionDetailsTitle' => ({required Object version, required Object build}) => 'Luroka ${version} (${build})',
			'about.platformLine' => ({required Object platform}) => 'Plateforme : ${platform}',
			'about.deviceLine' => ({required Object model}) => 'Appareil : ${model}',
			'about.packageLine' => ({required Object package}) => 'Colis : ${package}',
			'about.localeLine' => ({required Object locale}) => 'Langue : ${locale}',
			'about.copyDetails' => 'Copier les détails',
			'about.detailsCopied' => 'Détails de l\'application copiés',
			'about.detailsCopyFailed' => 'Impossible de copier les détails de l\'application',
			'about.checkForUpdatesDescription' => 'Vérifiez GitHub pour une version plus récente',
			'about.checkingForUpdates' => 'Vérification des mises à jour…',
			'about.whatsNew' => 'Quoi de neuf',
			'about.releaseNotesUnavailable' => 'Aucune note de version n\'est disponible.',
			'about.sourceCodeDescription' => 'Luroka sur GitHub',
			'about.reportIssue' => 'Signaler un problème',
			'about.reportIssueDescription' => 'Dites-nous ce qui n\'a pas fonctionné',
			'about.documentation' => 'Documentation',
			'about.documentationDescription' => 'Configuration, fonctionnalités et notes de construction',
			'about.upstreamProjectDescription' => 'Projet open source par edde746 et contributeurs',
			'about.upstreamWebsite' => 'Site Web en amont',
			'about.attribution' => 'Données et attributions',
			'about.attributionDescription' => 'Métadonnées, notes et marques déposées',
			'about.attributionBody' => 'Ce produit utilise le TMDB API mais n\'est ni approuvé ni certifié par TMDB. Les listes de popularité, les métadonnées et les notes IMDb sont fournies par Cinemeta. Les partitions conservent leurs étiquettes de source.',
			'about.trademarkNotices' => 'Plex, Jellyfin, Emby, Trakt, Simkl, MyAnimeList, AniList, TMDB et les marques associées sont des marques commerciales de leurs propriétaires respectifs. Luroka n’est ni affilié ni approuvé par eux.',
			'about.privacyPolicy' => 'Politique de confidentialité',
			'about.privacyPolicyDescription' => 'Comment vos données sont traitées',
			'about.gplLicense' => 'Licence GNU GPL-3.0',
			'about.gplLicenseDescription' => 'Luroka est un logiciel gratuit',
			'about.linkOpenFailed' => 'Impossible d\'ouvrir ce lien',
			'about.opensInBrowser' => 'S\'ouvre dans votre navigateur',
			'about.footer' => 'Luroka est un logiciel libre sous GPL-3.0.',
			'about.copyright' => ({required Object year}) => '© Contributeurs ${year} Luroka',
			'serverSelection.noServersFoundForAccount' => ({required Object username, required Object email}) => 'Aucun serveur trouvé pour ${username} (${email})',
			'serverSelection.failedToLoadServers' => ({required Object error}) => 'Échec du chargement des serveurs : ${error}',
			'serverSelection.noValidServers' => 'Aucun serveur utilisable n’a été trouvé sur ce compte',
			'hubDetail.title' => 'Titre',
			'hubDetail.releaseYear' => 'Année de sortie',
			'hubDetail.dateAdded' => 'Date d\'ajout',
			'hubDetail.rating' => 'Évaluation',
			'hubDetail.noItemsFound' => 'Aucun élément trouvé',
			'logs.previousSession' => 'Session précédente',
			'logs.currentSession' => 'Session actuelle',
			'logs.clearLogs' => 'Effacer les journaux',
			'logs.copyLogs' => 'Copier les journaux',
			'logs.uploadLogs' => 'Envoyer les journaux',
			'startup.failedTitle' => 'Luroka n\'a pas pu démarrer',
			'startup.failedBody' => 'Une erreur s\'est produite au démarrage. Les détails ci-dessous identifient la cause.',
			'startup.failedBodyRepairable' => 'Le fichier de paramètres enregistré de Luroka est endommagé et doit être reconstruit avant que Luroka ne puisse démarrer. Réessayer ne servira à rien — choisissez Réparer le stockage.',
			'startup.phaseLabel' => 'Étape',
			'startup.showDetails' => 'Afficher les détails',
			'startup.hideDetails' => 'Masquer les détails',
			'startup.copyDetails' => 'Copier les détails',
			'startup.detailsCopied' => 'Détails copiés dans le presse-papiers',
			'startup.uploadDetails' => 'Téléverser les détails',
			'startup.repairStorage' => 'Réparer le stockage',
			'startup.repairTitle' => 'Réparer les données stockées ?',
			'startup.repairBodyCommon' => 'Le fichier de paramètres de Luroka est endommagé et illisible. La réparation rétablit tous les paramètres par défaut.',
			'startup.repairBodyOneCredential' => 'Une connexion enregistrée est endommagée et illisible. La réparation ne supprime que celle-ci ; vos autres paramètres sont laissés intacts.',
			'startup.repairBodySignInsKept' => 'Vos serveurs et profils devraient rester connectés.',
			'startup.repairBodySignInsLost' => 'La clé qui protège vos connexions enregistrées ne peut pas être récupérée à partir de ce fichier ; vous devrez donc vous reconnecter à chaque serveur et profil. Rien sur votre serveur multimédia n\'est affecté.',
			'startup.repairBodySessionsUncertain' => 'Les trackers (MAL, AniList, Simkl, Trakt) et Seerr sont stockés séparément et peuvent ou non être conservés. Luroka vous indiquera exactement ce qu\'il a gardé.',
			'startup.repairConfirm' => 'Réparer',
			'startup.repairSucceeded' => 'Stockage réparé',
			'startup.repairNeedsRestart' => 'Stockage réparé — redémarrage requis',
			'startup.restartRequiredBody' => 'Vos données ont été réparées, mais Luroka doit redémarrer pour pouvoir les utiliser. Fermez Luroka puis rouvrez-le.',
			'startup.quitLuroka' => 'Quitter Luroka',
			'startup.repairFailed' => 'Échec de la réparation',
			'startup.repairKeptSignIns' => 'Vos serveurs et profils sont toujours connectés.',
			'startup.repairLostSignIns' => 'La clé qui protégeait vos connexions enregistrées n\'a pas pu être récupérée. Vous devrez vous reconnecter à chaque serveur et profil.',
			'startup.repairLostSessions' => 'Au moins une connexion à un tracker ou à Seerr a été perdue et devra être rétablie.',
			'startup.backupTitle' => 'Une copie du fichier endommagé a été conservée',
			'startup.backupWarning' => 'Elle contient vos identifiants de connexion. Ne la téléversez pas et ne la partagez pas.',
			'startup.deleteBackup' => 'Supprimer la copie',
			'startup.backupDeleted' => 'Copie supprimée.',
			'startup.previousFailureTitle' => 'Luroka n\'a pas réussi à démarrer la dernière fois',
			'licenses.relatedPackages' => 'Paquets associés',
			'licenses.license' => 'Licence',
			'licenses.licenseNumber' => ({required Object number}) => 'Licence ${number}',
			'licenses.licensesCount' => ({required Object count}) => '${count} licences',
			'licenses.searchHint' => 'Rechercher des forfaits',
			'licenses.noResults' => ({required Object query}) => 'Aucun package ne correspond à "${query}"',
			'licenses.clearSearch' => 'Effacer la recherche',
			'navigation.libraries' => 'Bibliothèques',
			'navigation.downloads' => 'Téléchargements',
			'navigation.liveTv' => 'TV en direct',
			'navigation.explore' => 'Explorer',
			'explore.title' => 'Explorer',
			'explore.selectSource' => 'Sélectionner la source',
			'explore.rows.watchlist' => 'Liste de suivi',
			'explore.rows.recommendedMovies' => 'Films recommandés',
			'explore.rows.recommendedShows' => 'Séries recommandées',
			'explore.rows.trendingMovies' => 'Films tendance',
			'explore.rows.trendingShows' => 'Séries tendance',
			'explore.rows.popularMovies' => 'Films populaires',
			'explore.rows.popularShows' => 'Séries populaires',
			'explore.rows.trendingAnime' => 'Animes tendance',
			'explore.rows.suggestedAnime' => 'Animes suggérés',
			'explore.rows.airingAnime' => 'Meilleurs animes en diffusion',
			'explore.rows.popularAnime' => 'Animes les plus populaires',
			'explore.rows.trending' => 'Tendances',
			'explore.rows.comingSoon' => 'Prochainement',
			'explore.rows.upcomingMovies' => 'Films à venir',
			'explore.rows.upcomingShows' => 'Séries à venir',
			'explore.status.airing' => 'En cours',
			'explore.status.ended' => 'Terminé',
			'explore.status.canceled' => 'Annulé',
			'explore.status.upcoming' => 'À venir',
			'explore.episodeCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: '${n} épisode', other: '${n} épisodes', ), 
			'explore.cast' => 'Distribution',
			'explore.characters' => 'Personnages',
			'explore.addToWatchlist' => 'Ajouter à la liste de suivi',
			'explore.removeFromWatchlist' => 'Retirer de la liste de suivi',
			'explore.addedToWatchlist' => 'Ajouté à la liste de suivi',
			'explore.removedFromWatchlist' => 'Retiré de la liste de suivi',
			'explore.watchlistUpdateFailed' => 'Impossible de mettre à jour la liste de suivi',
			'explore.watchlistNoMatch' => 'Impossible d’associer cet élément à une liste de suivi',
			'explore.notInLibrary' => 'Absent de votre bibliothèque',
			'explore.inTheseLibraries' => 'Dans ces bibliothèques',
			'explore.checkingLibrary' => 'Vérification de votre bibliothèque...',
			'explore.libraryCheckFailed' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: 'Impossible de vérifier ${n} serveur', other: 'Impossible de vérifier ${n} serveurs', ), 
			'explore.emptyTitle' => 'Rien ici pour l\'instant',
			'explore.emptyMessage' => ({required Object source}) => 'Les lignes de ${source} apparaîtront ici dès qu’elles contiendront des éléments.',
			'explore.searchHint' => ({required Object source}) => 'Rechercher dans ${source}',
			'explore.searchEmpty' => ({required Object query}) => 'Aucun résultat pour "${query}"',
			'explore.searchPrompt' => ({required Object source}) => 'Recherchez des films et des séries sur ${source}.',
			'explore.searchFailed' => 'Échec de la recherche. Vérifiez votre connexion et réessayez.',
			'explore.badge.rankPopular' => ({required Object n}) => '#${n} populaire',
			'explore.badge.rankAiring' => ({required Object n}) => '#${n} en diffusion',
			'explore.badge.rankRated' => ({required Object n}) => '#${n} mieux noté',
			'explore.badge.rankTrending' => ({required Object n}) => '#${n} tendance',
			'explore.badge.rankSeasonal' => ({required Object n, required Object season}) => '#${n} de ${season}',
			'explore.badge.watchingNow' => ({required Object n}) => '${n} regardent',
			'explore.badge.available' => 'Disponible',
			'explore.badge.partiallyAvailable' => 'Partiellement disponible',
			'explore.badge.availableIn4k' => '4K disponible',
			'explore.badge.requested' => 'Demandé',
			'explore.badge.pendingApproval' => 'En attente d\'approbation',
			'explore.badge.processing' => 'En cours de traitement',
			'explore.badge.declined' => 'Refusé',
			'explore.badge.requestFailed' => 'Échec de la demande',
			'explore.badge.requested4k' => '4K demandé',
			'explore.badge.seasonsAvailable' => ({required Object available, required Object total}) => '${available}/${total} saisons',
			'explore.badge.nextEpisodeIn' => ({required Object episode, required Object duration}) => 'Ép ${episode} dans ${duration}',
			'explore.badge.nextAiringIn' => ({required Object duration}) => 'Prochain dans ${duration}',
			'explore.badge.episodesShort' => ({required Object n}) => '${n} ép',
			'explore.badge.minutesPerEpisode' => ({required Object n}) => '${n} min/ép',
			'explore.badge.adult' => '18+',
			'explore.stats.listed' => ({required Object n}) => '${n} répertoriés',
			'explore.stats.viewersDay' => ({required Object n}) => '${n} vus aujourd\'hui',
			'explore.stats.viewersWeek' => ({required Object n}) => '${n} vus cette semaine',
			'explore.stats.viewersMonth' => ({required Object n}) => '${n} vus ce mois-ci',
			'explore.stats.viewersYear' => ({required Object n}) => '${n} vus cette année',
			'explore.stats.viewersAllTime' => ({required Object n}) => '${n} spectateurs',
			'explore.stats.planning' => ({required Object n}) => '${n} prévoient de le regarder',
			'explore.stats.favorited' => ({required Object n}) => '${n} favoris',
			'explore.stats.dropRate' => ({required Object percent}) => '${percent} l\'ont abandonné',
			'explore.stats.comments' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: '${n} commentaire', other: '${n} commentaires', ), 
			'explore.stats.votes' => ({required Object n}) => '${n} votes',
			'explore.stats.watching' => ({required Object n}) => '${n} le regardent',
			'explore.stats.completed' => ({required Object n}) => '${n} l\'ont terminé',
			'explore.stats.onHold' => ({required Object n}) => '${n} en pause',
			'explore.stats.dropped' => ({required Object n}) => '${n} ont abandonné',
			_ => null,
		} ?? switch (path) {
			'explore.season.winter' => 'Hiver',
			'explore.season.spring' => 'Printemps',
			'explore.season.summer' => 'Été',
			'explore.season.fall' => 'Automne',
			'explore.season.withYear' => ({required Object season, required Object year}) => '${season} ${year}',
			'explore.format.tv' => 'TV',
			'explore.format.tvShort' => 'Court TV',
			'explore.format.movie' => 'Film',
			'explore.format.special' => 'Spécial',
			'explore.format.ova' => 'OVA',
			'explore.format.ona' => 'ONA',
			'explore.format.music' => 'Musique',
			'explore.format.other' => 'Autre',
			'explore.sourceMaterial.original' => 'Original',
			'explore.sourceMaterial.manga' => 'Manga',
			'explore.sourceMaterial.lightNovel' => 'Light novel',
			'explore.sourceMaterial.novel' => 'Roman',
			'explore.sourceMaterial.visualNovel' => 'Visual novel',
			'explore.sourceMaterial.game' => 'Jeu',
			'explore.sourceMaterial.webComic' => 'Webcomic',
			'explore.sourceMaterial.musicRelease' => 'Musique',
			'explore.sourceMaterial.otherMedia' => 'Autre',
			'explore.creditRole.actor' => 'Acteur',
			'explore.creditRole.director' => 'Réalisateur',
			'explore.creditRole.writer' => 'Scénariste',
			'explore.creditRole.producer' => 'Producteur',
			'explore.creditRole.creator' => 'Créateur',
			'explore.creditRole.composer' => 'Compositeur',
			'explore.relation.prequel' => 'Préquelle',
			'explore.relation.sequel' => 'Suite',
			'explore.relation.sideStory' => 'Histoire parallèle',
			'explore.relation.spinOff' => 'Spin-off',
			'explore.relation.alternativeVersion' => 'Version alternative',
			'explore.relation.summary' => 'Résumé',
			'explore.relation.parentStory' => 'Histoire principale',
			'explore.relation.adaptation' => 'Adaptation',
			'explore.relation.other' => 'Lié',
			'explore.broadcast' => ({required Object day, required Object time}) => 'Diffusé le ${day} à ${time}',
			'explore.broadcastWithZone' => ({required Object day, required Object time, required Object timezone}) => 'Diffusé le ${day} à ${time} ${timezone}',
			'explore.detail.originalTitle' => 'Titre original',
			'explore.detail.alsoKnownAs' => 'Également connu sous',
			'explore.detail.studios' => 'Studios',
			'explore.detail.country' => 'Pays',
			'explore.detail.language' => 'Langue',
			'explore.detail.released' => 'Sorti',
			'explore.detail.physicalRelease' => 'En disque',
			'explore.detail.ended' => 'Terminé',
			'explore.detail.addedOn' => ({required Object date}) => 'Ajouté le ${date}',
			'explore.detail.yourRating' => 'Votre note',
			'explore.detail.budget' => 'Budget',
			'explore.detail.revenue' => 'Box-office',
			'explore.detail.contentAdvisory' => 'Recommandation d\'âge',
			'explore.detail.tags' => 'Étiquettes',
			'explore.detail.revealSpoilerTags' => 'Afficher les tags spoiler',
			'explore.detail.links' => 'Liens',
			'explore.detail.watchOn' => 'Regarder sur',
			'explore.detail.watchTrailer' => 'Regarder la bande-annonce',
			'explore.detail.openOn' => ({required Object site}) => 'Ouvrir sur ${site}',
			'explore.detail.crew' => 'Équipe',
			'explore.detail.ratings' => 'Notes',
			'explore.detail.schedule' => 'Programme',
			'explore.detail.recommendedByUsers' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: 'Recommandé par ${n} utilisateur', other: 'Recommandé par ${n} utilisateurs', ), 
			'explore.detail.recommendedBy' => ({required Object who}) => 'Recommandé par ${who}',
			'explore.detail.favoritedBy' => ({required Object who}) => 'Ajouté aux favoris par ${who}',
			'explore.detail.unairedEpisodes' => ({required Object n}) => '${n} pas encore diffusés',
			'explore.detail.recommendedByPercent' => ({required Object percent}) => 'Recommandé par ${percent} des spectateurs',
			'explore.detail.relatedTitles' => 'Titres liés',
			'explore.detail.background' => 'Contexte',
			'explore.totalResults' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: '${n} résultat', other: '${n} résultats', ), 
			'liveTv.title' => 'TV en direct',
			'liveTv.guide' => 'Guide',
			'liveTv.noChannels' => 'Aucune chaîne disponible',
			'liveTv.noDvr' => 'Aucun DVR configuré sur les serveurs',
			'liveTv.serverUnavailable' => 'Le serveur de TV en direct n’est pas disponible.',
			'liveTv.serverNotConnected' => 'Le serveur de TV en direct n’est pas connecté.',
			'liveTv.noPrograms' => 'Aucune donnée de programme disponible',
			'liveTv.liveStreamFailed' => 'Échec du direct',
			'liveTv.unknownProgram' => 'Programme inconnu',
			'liveTv.unknownHub' => 'Inconnu',
			'liveTv.unknownError' => 'Erreur inconnue',
			'liveTv.channelNumber' => ({required Object number}) => 'Chaîne ${number}',
			'liveTv.unknownChannel' => 'Chaîne inconnue',
			'liveTv.live' => 'EN DIRECT',
			'liveTv.reloadGuide' => 'Recharger le guide',
			'liveTv.searchGuide' => 'Rechercher dans le guide',
			'liveTv.searchHint' => 'Rechercher des chaînes et des programmes',
			'liveTv.searchNoResults' => ({required Object query}) => 'Aucune correspondance pour "${query}"',
			'liveTv.channelsSection' => 'Chaînes',
			'liveTv.programsSection' => 'Programmes',
			'liveTv.now' => 'Maintenant',
			'liveTv.today' => 'Aujourd\'hui',
			'liveTv.tomorrow' => 'Demain',
			'liveTv.midnight' => 'Minuit',
			'liveTv.overnight' => 'Nuit',
			'liveTv.morning' => 'Matin',
			'liveTv.daytime' => 'Journée',
			'liveTv.evening' => 'Soirée',
			'liveTv.lateNight' => 'Fin de soirée',
			'liveTv.whatsOn' => 'En ce moment',
			'liveTv.watchChannel' => 'Regarder la chaîne',
			'liveTv.favorites' => 'Favoris',
			'liveTv.reorderFavorites' => 'Réorganiser les favoris',
			'liveTv.noFavoriteChannels' => 'Aucune chaîne favorite',
			'liveTv.noFavoriteChannelsHint' => 'Affichez toutes les chaînes, puis appuyez longuement sur une chaîne pour l’ajouter à vos favoris.',
			'liveTv.showAllChannels' => 'Afficher toutes les chaînes',
			'liveTv.favoritesLoadFailed' => 'Impossible de charger les favoris. Vérifiez votre connexion et réessayez.',
			'liveTv.favoritesUpdateFailed' => 'Impossible de mettre à jour les favoris. Vérifiez votre connexion et réessayez.',
			'liveTv.joinSession' => 'Rejoindre la session en cours',
			'liveTv.watchFromStart' => ({required Object minutes}) => 'Regarder depuis le début (il y a ${minutes} min)',
			'liveTv.watchLive' => 'Regarder en direct',
			'liveTv.goToLive' => 'Aller au direct',
			'liveTv.record' => 'Enregistrer',
			'liveTv.recordEpisode' => 'Enregistrer l\'épisode',
			'liveTv.recordSeries' => 'Enregistrer la série',
			'liveTv.recordOptions' => 'Options d\'enregistrement',
			'liveTv.saveTo' => 'Enregistrer dans',
			'liveTv.recordings' => 'Enregistrements',
			'liveTv.scheduledRecordings' => 'Programmés',
			'liveTv.recordingRules' => 'Règles d\'enregistrement',
			'liveTv.noScheduledRecordings' => 'Aucun enregistrement programmé',
			'liveTv.manageRecording' => 'Gérer l\'enregistrement',
			'liveTv.cancelRecording' => 'Annuler l\'enregistrement',
			'liveTv.cancelRecordingTitle' => 'Annuler cet enregistrement ?',
			'liveTv.cancelRecordingMessage' => ({required Object title}) => '${title} ne sera plus enregistré.',
			'liveTv.deleteRule' => 'Supprimer la règle',
			'liveTv.deleteRuleTitle' => 'Supprimer la règle d\'enregistrement ?',
			'liveTv.deleteRuleMessage' => ({required Object title}) => 'Les prochains épisodes de ${title} ne seront pas enregistrés.',
			'liveTv.recordingScheduled' => 'Enregistrement programmé',
			'liveTv.alreadyScheduled' => 'Ce programme est déjà programmé',
			'liveTv.dvrAdminRequired' => 'Les paramètres DVR nécessitent un compte administrateur',
			'liveTv.recordingFailed' => 'Impossible de programmer l\'enregistrement',
			'liveTv.recordingTargetMissing' => 'Impossible de déterminer la bibliothèque d\'enregistrement',
			'liveTv.recordNotAvailable' => 'Enregistrement non disponible pour ce programme',
			'liveTv.recordingCancelled' => 'Enregistrement annulé',
			'liveTv.recordingRuleDeleted' => 'Règle d\'enregistrement supprimée',
			'liveTv.processRecordingRules' => 'Réévaluer les règles',
			'liveTv.recordingInProgress' => 'Enregistrement en cours',
			'liveTv.recordingsCount' => ({required Object count}) => '${count} programmés',
			'liveTv.editRule' => 'Modifier la règle',
			'liveTv.editRuleAction' => 'Modifier',
			'liveTv.recordingRuleUpdated' => 'Règle d\'enregistrement mise à jour',
			'liveTv.guideReloadRequested' => 'Mise à jour du guide demandée',
			'liveTv.guideReloadFailed' => 'Impossible d’actualiser le guide',
			'liveTv.rulesProcessRequested' => 'Réévaluation des règles demandée',
			'liveTv.rulesProcessFailed' => 'Impossible de réévaluer les règles d’enregistrement',
			'liveTv.recordShow' => 'Enregistrer l\'émission',
			'liveTv.recordSettings.startEarly' => 'Démarrer en avance (secondes)',
			'liveTv.recordSettings.endLate' => 'Terminer en retard (secondes)',
			'liveTv.recordSettings.newOnly' => 'Uniquement les nouveaux épisodes',
			'liveTv.recordSettings.anyChannel' => 'Enregistrer sur n’importe quelle chaîne',
			'liveTv.recordSettings.anyTime' => 'Enregistrer à n’importe quelle heure',
			'liveTv.recordSettings.skipInLibrary' => 'Ignorer les épisodes déjà présents dans la bibliothèque',
			'liveTv.recordSettings.keepUpTo' => 'Épisodes à conserver',
			'liveTv.recordSettings.keepUpToHint' => '0 conserve tous les épisodes',
			'liveTv.startingInMinutes' => ({required Object minutes}) => 'Commence dans ${minutes} min',
			'liveTv.dayAtTime' => ({required Object day, required Object time}) => '${day} à ${time}',
			'liveTv.invalidPlaybackData' => ({required Object product}) => '${product} a renvoyé des données de lecture de TV en direct non valides',
			'liveTv.failedToStartChannel' => 'Impossible de lancer la chaîne en direct',
			'liveTv.failedToBuildStreamUrl' => 'Impossible de générer l’URL du flux',
			'liveTv.playbackStartFailed' => ({required Object reason}) => 'Impossible de démarrer la chaîne : ${reason}',
			'liveTv.channelSwitchFailed' => ({required Object reason}) => 'Impossible de changer de chaîne : ${reason}',
			'collections.title' => 'Collections',
			'collections.collection' => 'Collection',
			'collections.empty' => 'La collection est vide',
			'collections.deleteCollection' => 'Supprimer la collection',
			'collections.deleteConfirm' => ({required Object title}) => 'Supprimer "${title}" ? Action irréversible.',
			'collections.deleted' => 'Collection supprimée',
			'collections.deleteFailed' => 'Échec de la suppression de la collection',
			'collections.deleteFailedWithError' => ({required Object error}) => 'Échec de la suppression de la collection : ${error}',
			'collections.selectCollection' => 'Sélectionner une collection',
			'collections.collectionName' => 'Nom de la collection',
			'collections.enterCollectionName' => 'Entrez le nom de la collection',
			'collections.addedToCollection' => 'Ajouté à la collection',
			'collections.errorAddingToCollection' => 'Échec de l\'ajout à la collection',
			'collections.created' => 'Collection créée',
			'collections.removeFromCollection' => 'Supprimer de la collection',
			'collections.removeFromCollectionConfirm' => ({required Object title}) => 'Retirer "${title}" de cette collection ?',
			'collections.removedFromCollection' => 'Retiré de la collection',
			'collections.removeFromCollectionFailed' => 'Impossible de supprimer de la collection',
			'collections.removeFromCollectionError' => ({required Object error}) => 'Erreur lors du retrait de la collection : ${error}',
			'collections.searchCollections' => 'Rechercher des collections...',
			'playlists.title' => 'Playlists',
			'playlists.playlist' => 'Playlist',
			'playlists.noPlaylists' => 'Aucune playlist trouvée',
			'playlists.create' => 'Créer une playlist',
			'playlists.playlistName' => 'Nom de playlist',
			'playlists.enterPlaylistName' => 'Saisissez le nom de la playlist',
			'playlists.delete' => 'Supprimer la playlist',
			'playlists.removeItem' => 'Retirer de la playlist',
			'playlists.smartPlaylist' => 'Playlist intelligente',
			'playlists.itemCount' => ({required Object count}) => '${count} éléments',
			'playlists.oneItem' => '1 élément',
			'playlists.emptyPlaylist' => 'Cette playlist est vide',
			'playlists.deleteConfirm' => 'Supprimer la playlist ?',
			'playlists.deleteMessage' => ({required Object name}) => 'Voulez-vous vraiment supprimer « ${name} » ?',
			'playlists.created' => 'Playlist créée',
			'playlists.deleted' => 'Playlist supprimée',
			'playlists.itemAdded' => 'Ajouté à la playlist',
			'playlists.itemRemoved' => 'Retiré de la playlist',
			'playlists.selectPlaylist' => 'Sélectionner une playlist',
			'playlists.searchPlaylists' => 'Rechercher des playlists...',
			'playlists.errorCreating' => 'Échec de la création de la playlist',
			'playlists.errorDeleting' => 'Échec de la suppression de la playlist',
			'playlists.errorLoading' => 'Échec du chargement des playlists',
			'playlists.errorAdding' => 'Échec de l’ajout à la playlist',
			'playlists.errorReordering' => 'Échec de la réorganisation de l’élément de la playlist',
			'playlists.errorRemoving' => 'Échec du retrait de l’élément de la playlist',
			'music.classicView' => 'Classique',
			'music.vinylView' => 'Vinyle',
			'music.goToAlbum' => 'Aller à l\'album',
			'music.goToArtist' => 'Aller à l\'artiste',
			'music.instantMix' => 'Mix instantané',
			'music.playNext' => 'Lire ensuite',
			'music.addToQueue' => 'Ajouter à la file d\'attente',
			'music.discNumber' => ({required Object n}) => 'Disque ${n}',
			'music.trackCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: '${n} titre', other: '${n} titres', ), 
			'music.nowPlaying' => 'Lecture en cours',
			'music.playingFrom' => ({required Object title}) => 'Lecture depuis ${title}',
			'music.queue' => 'File d\'attente',
			'music.clearQueue' => 'Vider la file d\'attente',
			'music.lyrics' => 'Paroles',
			'music.noLyrics' => 'Aucune parole disponible',
			'music.sleepTimer' => 'Minuterie de veille',
			'music.sleepTimerEndOfTrack' => 'Fin du titre',
			'music.sleepTimerMinutes' => ({required Object n}) => '${n} minutes',
			'music.stopPlayback' => 'Arrêter la lecture',
			'music.previousTrack' => 'Titre précédent',
			'music.nextTrack' => 'Titre suivant',
			'music.repeat' => 'Répéter',
			'music.repeatAll' => 'Tout répéter',
			'music.repeatOne' => 'Répéter le titre',
			'music.instantMixNoServer' => 'Aucun serveur n’est disponible pour créer un mix instantané',
			'music.instantMixFailed' => 'Impossible de charger le mix instantané',
			'music.instantMixEmpty' => 'Le mix instantané n\'a renvoyé aucun titre',
			'music.noAudioUrl' => ({required Object track}) => 'Aucune URL audio n’est disponible pour ${track}',
			'music.discography.singlesAndEps' => 'Singles et EP',
			'music.discography.live' => 'Live',
			'music.discography.compilations' => 'Compilations',
			'watchTogether.title' => 'Regarder ensemble',
			'watchTogether.description' => 'Regarder du contenu en synchronisation avec vos proches',
			'watchTogether.createRoom' => 'Créer une pièce',
			'watchTogether.creatingRoom' => 'Création d\'une salle...',
			'watchTogether.joinRoom' => 'Rejoindre la salle',
			'watchTogether.joiningRoom' => 'Rejoindre la salle...',
			'watchTogether.connecting' => 'Connexion...',
			'watchTogether.relayPublic' => 'Les salles utilisent les relais publics Open Watch Party.',
			'watchTogether.relayCustom' => ({required Object url}) => 'Les pièces utilisent votre relais à ${url}.',
			'watchTogether.recentRooms' => 'Salons récents',
			'watchTogether.roomActions' => 'Actions de la salle',
			'watchTogether.renameRoom' => 'Renommer le salon',
			'watchTogether.removeRoom' => 'Supprimer',
			'watchTogether.enterRoomCode' => 'Saisissez le code à 6 caractères de l\'hôte.',
			'watchTogether.roomCode' => 'Code de la chambre',
			'watchTogether.paste' => 'Coller',
			'watchTogether.noCodeInClipboard' => 'Le presse-papiers ne contient pas de code de chambre',
			'watchTogether.copyCode' => 'Copier le code',
			'watchTogether.codeCopied' => 'Code de la chambre copié',
			'watchTogether.shareInvite' => 'Partager l\'invitation',
			'watchTogether.qrShare' => 'Partager le code QR',
			'watchTogether.qrHint' => 'Scannez avec l\'application Luroka pour rejoindre cette salle.',
			'watchTogether.phasePlaying' => 'Jouer',
			'watchTogether.phasePaused' => 'En pause',
			'watchTogether.phaseWaiting' => 'En attendant tout le monde',
			'watchTogether.inviteCopied' => 'Invitation copiée. Collez-le dans un message.',
			'watchTogether.inviteMessage' => ({required Object code}) => 'Rejoignez ma salle Watch Together dans Luroka : luroka://watch?code=${code} — ou ouvrez Watch Together et entrez ${code}.',
			'watchTogether.openSessionControls' => 'Ouvrir les commandes de la session Regarder ensemble',
			'watchTogether.reconnecting' => 'Reconnexion...',
			'watchTogether.reconnectingDescription' => 'La connexion a été interrompue. Vous rejoignez automatiquement la salle.',
			'watchTogether.connected' => 'Connecté',
			'watchTogether.disconnected' => 'Déconnecté',
			'watchTogether.youAreHost' => 'Vous êtes l\'hôte',
			'watchTogether.hostedBy' => ({required Object name}) => 'Hébergé par ${name}',
			'watchTogether.hostControlsPlayback' => 'L\'hôte contrôle la lecture',
			'watchTogether.anyoneCanControl' => 'Tout le monde peut contrôler la lecture',
			'watchTogether.roomLocked' => 'Chambre verrouillée',
			'watchTogether.nowPlaying' => 'Lecture en cours',
			'watchTogether.nothingPlaying' => 'Rien ne joue',
			'watchTogether.nothingPlayingHost' => 'Jouez quelque chose de n’importe quelle bibliothèque pour le partager avec la pièce.',
			'watchTogether.nothingPlayingGuest' => 'Lorsque l\'hôte joue quelque chose, celui-ci s\'ouvre ici.',
			'watchTogether.notShareable' => 'Cette vidéo n\'a aucune correspondance dans le catalogue, donc seules les personnes ayant accès au même serveur peuvent la lire.',
			'watchTogether.searching' => 'Vous recherchez cette vidéo dans vos bibliothèques...',
			'watchTogether.yourCopy' => 'Votre copie',
			'watchTogether.sharingYourCopy' => 'Vous partagez votre copie',
			'watchTogether.playingOtherLength' => ({required Object difference}) => 'Lecture de votre copie, ${difference}',
			'watchTogether.mismatchTitle' => 'Votre copie est d\'une longueur différente',
			'watchTogether.mismatchDescription' => ({required Object difference}) => 'Votre copie la plus proche est ${difference} que la vidéo de la salle. Il peut s\'agir d\'une autre coupe ou version.',
			'watchTogether.playAnyway' => 'Jouer quand même',
			'watchTogether.chooseAnotherCopy' => 'Choisissez une autre copie',
			'watchTogether.dontPlay' => 'Ne joue pas',
			'watchTogether.unavailableTitle' => 'Vous n\'avez pas cette vidéo',
			'watchTogether.unavailableDescription' => 'Luroka n\'a pas pu le trouver dans vos bibliothèques. Choisissez-en une copie vous-même ou effectuez une nouvelle recherche.',
			'watchTogether.chooseCopy' => 'Choisissez une copie',
			'watchTogether.searchAgain' => 'Rechercher à nouveau',
			'watchTogether.noCandidates' => 'Aucune copie trouvée dans vos bibliothèques.',
			'watchTogether.choiceFailed' => 'Impossible de lire cette copie pour la pièce',
			'watchTogether.lengthLonger' => ({required Object duration}) => '${duration} plus longtemps',
			'watchTogether.lengthShorter' => ({required Object duration}) => '${duration} plus court',
			'watchTogether.lengthSame' => 'Même longueur',
			'watchTogether.lengthUnknown' => 'Longueur inconnue',
			'watchTogether.joinCurrentPlayback' => 'Rejoindre la lecture en cours',
			'watchTogether.joinCurrentPlaybackDescription' => 'Reprendre le contenu que l’hôte regarde actuellement',
			'watchTogether.stopMedia' => 'Arrêtez la vidéo pour tout le monde',
			'watchTogether.syncOffset' => 'Décalage de synchronisation',
			'watchTogether.syncOffsetDescription' => 'Décalez votre vidéo si elle se déroule devant ou derrière la pièce.',
			'watchTogether.offsetHint' => ({required Object difference}) => 'Votre copie est ${difference} que la vidéo de la salle.',
			'watchTogether.applyDifference' => ({required Object offset}) => 'Utiliser ${offset}',
			'watchTogether.offsetMinusSecond' => '-1 s',
			'watchTogether.offsetMinusTenth' => '-100 ms',
			'watchTogether.offsetPlusTenth' => '+100 ms',
			'watchTogether.offsetPlusSecond' => '+1 s',
			'watchTogether.participants' => 'Participants',
			'watchTogether.participantCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: 'Participant ${n}', other: 'Participants ${n}', ), 
			'watchTogether.hostBadge' => 'HÔTE',
			'watchTogether.nameYou' => ({required Object name}) => '${name} (Vous)',
			'watchTogether.playerIdle' => 'Inactif',
			'watchTogether.playerLoading' => 'Chargement',
			'watchTogether.playerReady' => 'Prêt',
			'watchTogether.playerBuffering' => 'Mise en mémoire tampon',
			'watchTogether.matchSearching' => 'Recherche',
			'watchTogether.matchMatched' => 'A la vidéo',
			'watchTogether.matchMismatched' => 'Longueur différente',
			'watchTogether.matchUnavailable' => 'Je n\'ai pas la vidéo',
			'watchTogether.participantOffset' => ({required Object offset}) => 'Décalage ${offset}',
			'watchTogether.makeHost' => 'Nommer hôte',
			'watchTogether.makeHostQuestion' => 'Transférer le rôle d’hôte ?',
			'watchTogether.makeHostConfirm' => ({required Object name}) => '${name} contrôlera la lecture et dirigera la session pour tout le monde.',
			'watchTogether.transfer' => 'Transférer',
			'watchTogether.removeParticipant' => 'Supprimer de la pièce',
			'watchTogether.removeParticipantQuestion' => ({required Object name}) => 'Supprimer ${name} ?',
			'watchTogether.removeParticipantConfirm' => ({required Object name}) => '${name} quitte la pièce. Ils peuvent se joindre à nouveau avec le code à moins que vous ne fermiez la salle à clé.',
			'watchTogether.remove' => 'Supprimer',
			'watchTogether.roomSettings' => 'Paramètres de la pièce',
			'watchTogether.letEveryoneControl' => 'Laissez tout le monde contrôler la lecture',
			'watchTogether.lockRoom' => 'Salle des vestiaires',
			'watchTogether.lockRoomDescription' => 'Personne de nouveau ne peut rejoindre',
			'watchTogether.leaveRoom' => 'Quitter la pièce',
			'watchTogether.leaveRoomQuestion' => 'Quitter la pièce ?',
			'watchTogether.leaveRoomConfirm' => 'Vous pouvez vous réinscrire avec le code de la chambre.',
			'watchTogether.leave' => 'Quitter',
			'watchTogether.endRoom' => 'Salle de fin',
			'watchTogether.endRoomQuestion' => 'Fin de la salle ?',
			'watchTogether.endRoomConfirm' => 'Cela met fin à la salle pour tout le monde.',
			'watchTogether.end' => 'Terminer',
			'watchTogether.playBlockedTitle' => 'La lecture n\'a pas démarré',
			'watchTogether.playBlockedDescription' => 'Appuyez sur play pour commencer à regarder avec la pièce.',
			'watchTogether.notices.pressedPlay' => ({required Object name}) => '${name} a appuyé sur la lecture',
			'watchTogether.notices.playbackStarted' => 'La lecture a commencé',
			'watchTogether.notices.paused' => ({required Object name}) => '${name} a mis en pause',
			'watchTogether.notices.playbackPaused' => 'Lecture interrompue',
			'watchTogether.notices.jumpedTo' => ({required Object name, required Object position}) => '${name} est passé à ${position}',
			'watchTogether.notices.roomJumpedTo' => ({required Object position}) => 'Passé à ${position}',
			'watchTogether.notices.changedSpeed' => ({required Object name, required Object speed}) => '${name} a réglé la vitesse sur ${speed}',
			'watchTogether.notices.speedChanged' => ({required Object speed}) => 'Vitesse réglée sur ${speed}',
			'watchTogether.notices.startedMedia' => ({required Object name, required Object title}) => '${name} a démarré ${title}',
			'watchTogether.notices.mediaStarted' => ({required Object title}) => 'Lecture en cours de ${title}',
			'watchTogether.notices.stoppedMedia' => ({required Object name}) => '${name} a arrêté la vidéo',
			'watchTogether.notices.mediaStopped' => 'La vidéo s\'est arrêtée',
			'watchTogether.notices.waitingFor' => ({required Object name}) => 'En attente de ${name}...',
			'watchTogether.notices.waitingForSomeone' => 'En attendant que quelqu\'un me rattrape...',
			'watchTogether.notices.finished' => 'Terminé',
			'watchTogether.notices.hostChangedTo' => ({required Object name}) => '${name} est maintenant l’hôte',
			'watchTogether.notices.youAreNowHost' => 'Vous êtes maintenant l’hôte',
			'watchTogether.notices.joined' => ({required Object name}) => '${name} a rejoint',
			'watchTogether.notices.left' => ({required Object name}) => '${name} est parti',
			'watchTogether.notices.controlRefused' => 'Seul l\'hôte peut contrôler la lecture',
			'watchTogether.notices.searchFailed' => 'Certains serveurs n\'ont pas pu être recherchés pour la vidéo de la salle',
			'watchTogether.notices.playBlocked' => 'Appuyez sur play pour commencer',
			'watchTogether.notices.shareFailed' => 'Impossible de partager cette vidéo avec le salon',
			'watchTogether.notices.notShared' => 'Les vidéos téléchargées ne sont pas partagées avec le salon',
			'watchTogether.notices.openFailed' => 'Impossible d\'ouvrir la vidéo de la salle',
			'watchTogether.ended.ended' => 'L\'hôte a fermé la salle',
			'watchTogether.ended.kicked' => 'Vous avez été expulsé de la pièce',
			'watchTogether.ended.expired' => 'La chambre a expiré',
			'watchTogether.ended.replaced' => 'Vous avez rejoint cette salle sur un autre appareil',
			'watchTogether.ended.lost' => 'Perdu la connexion avec la pièce',
			'watchTogether.errors.invalidCode' => 'Ce n\'est pas un code de chambre. Les codes comportent 6 lettres et chiffres, sans 0, 1, I, L ou O.',
			'watchTogether.errors.roomNotFound' => 'Aucune pièce n\'a ce code. C’est peut-être terminé.',
			'watchTogether.errors.roomFull' => 'Cette salle est pleine.',
			'watchTogether.errors.roomLocked' => 'L\'hôte a verrouillé cette pièce.',
			'watchTogether.errors.relayFull' => 'Watch Together est occupé en ce moment. Réessayez plus tard.',
			'watchTogether.errors.unreachable' => 'Impossible d\'atteindre le relais Watch Together. Vérifiez votre connexion.',
			'watchTogether.errors.rateLimited' => 'Trop de tentatives. Attendez un moment et réessayez.',
			'watchTogether.errors.clientBlocked' => 'Cette version de Luroka ne peut pas utiliser le relais. Mettez à jour l\'application.',
			'watchTogether.errors.forbidden' => 'Seul l\'hôte peut le faire.',
			'watchTogether.errors.notInRoom' => 'Vous n\'êtes pas dans une pièce.',
			'watchTogether.errors.alreadyInRoom' => 'Vous êtes déjà dans une pièce.',
			'watchTogether.errors.resumeFailed' => 'Impossible de rejoindre la salle.',
			'watchTogether.errors.unsupported' => 'Le relais ne prend pas en charge cela.',
			'watchTogether.errors.generic' => 'Quelque chose s\'est mal passé. Essayer à nouveau.',
			'watchTogether.untitledEpisode' => ({required Object number}) => 'Épisode ${number}',
			'downloads.title' => 'Téléchargements',
			'downloads.manage' => 'Gérer',
			'downloads.tvShows' => 'Séries TV',
			'downloads.movies' => 'Films',
			'downloads.music' => 'Musique',
			'downloads.tracksQueued' => ({required Object count}) => '${count} titres en file d\'attente de téléchargement',
			'downloads.noDownloads' => 'Aucun téléchargement pour le moment',
			'downloads.noDownloadsDescription' => 'Le contenu téléchargé apparaîtra ici pour être consulté hors ligne.',
			'downloads.downloadNow' => 'Télécharger',
			'downloads.deleteDownload' => 'Supprimer le téléchargement',
			'downloads.retryDownload' => 'Réessayer le téléchargement',
			'downloads.downloadQueued' => 'Téléchargement en attente',
			'downloads.downloadResumed' => 'Téléchargement repris',
			'downloads.serverErrorBitrate' => 'Erreur du serveur : le fichier peut dépasser la limite de débit distant',
			'downloads.storageFull' => 'Les téléchargements ont été arrêtés pour préserver l’espace de stockage disponible. Libérez de l’espace ou choisissez un autre emplacement de téléchargement, puis réessayez.',
			'downloads.storageUnavailable' => 'Les téléchargements ont été arrêtés car l’espace de stockage disponible n’a pas pu être vérifié. Vérifiez l’emplacement de téléchargement, puis réessayez.',
			'downloads.episodesQueued' => ({required Object count}) => '${count} épisodes en attente de téléchargement',
			'downloads.downloadDeleted' => 'Téléchargement supprimé',
			'downloads.deleteConfirm' => ({required Object title}) => 'Supprimer « ${title} » de cet appareil ?',
			'downloads.deleteCollectionDownloads' => 'Supprimer les téléchargements',
			'downloads.deleteCollectionDownloadsConfirm' => ({required Object title}) => 'Supprimer tous les téléchargements dans « ${title} » de cet appareil ?',
			'downloads.collectionDownloadsDeleted' => 'Téléchargements supprimés',
			'downloads.cancelledDownloadTitle' => 'Téléchargement annulé',
			'downloads.cancelledDownloadMessage' => 'Ce téléchargement a été annulé. Que voulez-vous faire ?',
			'downloads.allEpisodesAlreadyDownloaded' => 'Tous les épisodes sont déjà téléchargés',
			'downloads.resumeDownload' => 'Reprendre le téléchargement',
			'downloads.cancelledDownload' => 'Téléchargement annulé',
			'downloads.syncingFile' => ({required Object file, required Object status}) => '${file} (synchronisation ${status})',
			'downloads.downloadedFileClickToComplete' => ({required Object file}) => '${file} téléchargé — cliquez pour terminer',
			'downloads.partialDownloadClickToComplete' => 'Téléchargement partiel — cliquez pour terminer',
			'downloads.deleting' => 'Suppression...',
			'downloads.deletingWithProgress' => ({required Object title, required Object current, required Object total}) => 'Suppression de ${title}... (${current} sur ${total})',
			'downloads.queuedTooltip' => 'En attente',
			'downloads.queuedFilesTooltip' => ({required Object files}) => 'En attente : ${files}',
			'downloads.downloadingTooltip' => 'Téléchargement...',
			'downloads.downloadingFilesTooltip' => ({required Object files}) => 'Téléchargement de ${files}',
			'downloads.noDownloadsTree' => 'Aucun téléchargement',
			'downloads.pauseAll' => 'Tout mettre en pause',
			'downloads.resumeAll' => 'Tout reprendre',
			'downloads.retryAll' => 'Tout réessayer',
			'downloads.retryFailed' => 'Réessayez les téléchargements ayant échoué',
			'downloads.deleteAll' => 'Tout supprimer',
			'downloads.selectVersion' => 'Sélectionner la version',
			'downloads.allEpisodes' => 'Tous les épisodes',
			'downloads.unwatchedOnly' => 'Non vus uniquement',
			'downloads.nextNUnwatched' => ({required Object count}) => '${count} prochains non vus',
			'downloads.customAmount' => 'Quantité personnalisée...',
			'downloads.includeSpecials' => 'Inclure les spéciaux',
			'downloads.howManyEpisodes' => 'Combien d\'épisodes ?',
			'downloads.invalidEpisodeCount' => 'Saisissez un nombre d\'épisodes valide.',
			'downloads.keepSynced' => 'Garder synchronisé',
			'downloads.downloadOnce' => 'Télécharger une fois',
			'downloads.keepNUnwatched' => ({required Object count}) => 'Garder ${count} non vus',
			'downloads.editSyncRule' => 'Modifier la règle de synchronisation',
			'downloads.removeSyncRule' => 'Supprimer la règle de synchronisation',
			'downloads.removeSyncRuleConfirm' => ({required Object title}) => 'Arrêter la synchronisation de « ${title} » ? Les épisodes téléchargés seront conservés.',
			'downloads.removeListSyncRuleConfirm' => ({required Object title}) => 'Arrêter la synchronisation de « ${title} » ?',
			'downloads.deleteSyncRuleDownloads' => 'Supprimer aussi les téléchargements associés',
			'downloads.deleteSyncRuleDownloadsDescription' => 'Les téléchargements utilisés par une autre règle de synchronisation ou un autre profil seront conservés.',
			'downloads.syncRuleCreated' => ({required Object count}) => 'Règle de synchronisation créée — ${count} épisodes non vus conservés',
			'downloads.syncRuleUpdated' => 'Règle de synchronisation mise à jour',
			'downloads.syncRuleRemoved' => 'Règle de synchronisation supprimée',
			'downloads.syncRuleAndDownloadsRemoved' => 'Règle de synchronisation et téléchargements associés supprimés',
			'downloads.syncRuleCleanupBusy' => 'Les règles de synchronisation sont en cours de mise à jour. Réessayez dans un instant.',
			'downloads.syncRuleCleanupUnavailable' => 'Les téléchargements associés n\'ont pas pu être identifiés en toute sécurité. Reconnectez le serveur et réessayez, ou retirez la règle sans supprimer les téléchargements.',
			'downloads.syncedNewEpisodes' => ({required Object count, required Object title}) => '${count} nouveaux épisodes synchronisés pour ${title}',
			'downloads.activeSyncRules' => 'Règles de synchronisation',
			'downloads.noSyncRules' => 'Aucune règle de synchronisation',
			'downloads.manageSyncRule' => 'Gérer la synchronisation',
			'downloads.editEpisodeCount' => 'Nombre d’épisodes',
			'downloads.editSyncFilter' => 'Filtre de synchronisation',
			'downloads.syncAllItems' => 'Synchronisation de tous les éléments',
			'downloads.syncUnwatchedItems' => 'Synchronisation des éléments non vus',
			'downloads.syncRuleServerContext' => ({required Object server, required Object status}) => 'Serveur : ${server} • ${status}',
			'downloads.syncRuleAvailable' => 'Disponible',
			'downloads.syncRuleOffline' => 'Hors ligne',
			'downloads.syncRuleSignInRequired' => 'Connexion requise',
			'downloads.syncRuleAccessDenied' => 'Accès refusé',
			'downloads.syncRuleNotAvailableForProfile' => 'Non disponible pour le profil actuel',
			'downloads.syncRuleUnknownServer' => 'Serveur inconnu',
			'downloads.syncRuleListCreated' => 'Règle de synchronisation créée',
			'downloads.backgroundWarning.bannerBlocked' => 'Les téléchargements s’arrêteront lorsque vous quitterez l’application',
			'downloads.backgroundWarning.bannerDegraded' => 'Les téléchargements en arrière-plan peuvent être limités',
			'downloads.backgroundWarning.bannerAction' => 'Détails',
			'downloads.backgroundWarning.sheetTitle' => 'Les téléchargements en arrière-plan sont bloqués',
			'downloads.backgroundWarning.sheetTitleDegraded' => 'Les téléchargements en arrière-plan peuvent être limités',
			'downloads.backgroundWarning.sheetIntro' => 'Android empêche Luroka de télécharger de façon fiable en arrière-plan.',
			'downloads.backgroundWarning.sheetIntroDegraded' => 'Votre appareil limite les moments où Luroka peut télécharger en arrière-plan.',
			'downloads.backgroundWarning.reasonBackgroundRestricted' => 'L’utilisation de Luroka en arrière-plan est restreinte. Dans les paramètres de batterie ou d’utilisation en arrière-plan, sélectionnez « Sans restriction ».',
			'downloads.backgroundWarning.reasonStandbyRestricted' => 'Android a placé Luroka en veille restreinte. Réglez l’utilisation de la batterie sur « Sans restriction ».',
			'downloads.backgroundWarning.reasonDownloadChannelBlocked' => 'Les notifications de téléchargement sont désactivées. La progression et les commandes peuvent donc être indisponibles.',
			'downloads.backgroundWarning.reasonNotificationsDisabled' => 'Les notifications sont désactivées. Sur Android 13 ou version ultérieure, elles sont nécessaires pour les longs téléchargements en arrière-plan.',
			'downloads.backgroundWarning.reasonDataSaver' => 'L’Économiseur de données est activé et bloque les téléchargements en arrière-plan via les données mobiles. Ils devraient toujours fonctionner en Wi-Fi.',
			'downloads.backgroundWarning.reasonOemUnknown' => 'Les téléchargements se sont arrêtés plusieurs fois lorsque Luroka était en arrière-plan. Vérifiez les paramètres de batterie ou d’utilisation en arrière-plan de Luroka.',
			'downloads.backgroundWarning.openSettings' => 'Ouvrir les paramètres',
			'downloads.backgroundWarning.stillNotWorking' => 'Aide spécifique à l’appareil',
			'downloads.backgroundWarning.stillNotWorkingDescription' => 'Consultez les étapes adaptées à votre appareil ou, si le problème persiste, envoyez un journal depuis Paramètres › Voir les journaux.',
			'downloads.backgroundWarning.dialogTitle' => 'Les téléchargements risquent de ne pas aboutir',
			'downloads.backgroundWarning.dialogDownloadAnyway' => 'Télécharger quand même',
			'downloads.backgroundWarning.dialogFixFirst' => 'Corriger d’abord',
			'downloads.backgroundWarning.statusTile' => 'Téléchargements en arrière-plan',
			'downloads.backgroundWarning.statusOk' => 'Exécution en arrière-plan autorisée',
			'downloads.backgroundWarning.statusBlocked' => 'Bloqués par les paramètres système',
			'downloads.backgroundWarning.statusDegraded' => 'Limités par les paramètres système',
			'downloads.backgroundWarning.statusUnknown' => 'Pas encore vérifié',
			'downloads.backgroundWarning.settingsUnavailable' => 'Impossible d’ouvrir les paramètres système sur cet appareil',
			'downloads.backgroundWarning.linkUnavailable' => 'Impossible d’ouvrir dontkillmyapp.com sur cet appareil',
			'downloads.options' => 'Options de téléchargement',
			'downloads.groupings.library' => 'Bibliothèque',
			'downloads.groupings.collections' => 'Collections',
			'downloads.unknownLibrary' => 'Bibliothèque inconnue',
			'downloads.unknownShow' => 'Série inconnue',
			'downloads.unknownSeason' => 'Saison inconnue',
			'downloads.unknownAlbum' => 'Album inconnu',
			'downloads.completedOfTotal' => ({required Object completed, required Object total}) => '${completed}/${total} terminés',
			'downloads.errorFileNotFound' => 'Fichier introuvable (404)',
			'downloads.errorDownloadNotAllowed' => 'Téléchargement non autorisé par le serveur (403)',
			'downloads.errorDownloadFailed' => 'Échec du téléchargement',
			'downloads.errorDownloadFailedWithReason' => ({required Object reason}) => 'Échec du téléchargement : ${reason}',
			'downloads.errorHttpStatus' => ({required Object status}) => 'Échec du téléchargement (HTTP ${status})',
			'downloads.errorPostProcessing' => ({required Object reason}) => 'Échec du post-traitement : ${reason}',
			'downloads.reasonFileNotSaved' => 'le fichier n\'a pas pu être enregistré sur cet appareil',
			_ => null,
		} ?? switch (path) {
			'downloads.reasonCannotResume' => 'le téléchargement partiel n\'a pas pu être repris',
			'downloads.reasonDeviceStorageFull' => 'cet appareil n\'a plus d\'espace de stockage',
			'downloads.notificationDownloading' => 'Téléchargement...',
			'downloads.notificationComplete' => 'Téléchargement terminé',
			'downloads.notificationPaused' => 'Téléchargement en pause',
			'shaders.title' => 'Shaders',
			'shaders.noShaderDescription' => 'Aucune amélioration vidéo',
			'shaders.nvscalerDescription' => 'Mise à l\'échelle NVIDIA pour une vidéo plus nette',
			'shaders.artcnnVariantNeutral' => 'Neutre',
			'shaders.artcnnVariantDenoise' => 'Réduction du bruit',
			'shaders.artcnnVariantDenoiseSharpen' => 'Réduction du bruit + netteté',
			'shaders.qualityFast' => 'Rapide',
			'shaders.qualityHQ' => 'Haute qualité',
			'shaders.mode' => 'Mode',
			'shaders.importShader' => 'Importer un shader',
			'shaders.customShaderDescription' => 'Shader GLSL personnalisé',
			'shaders.shaderImported' => 'Shader importé',
			'shaders.shaderImportFailed' => 'Échec de l\'importation du shader',
			'shaders.deleteShader' => 'Supprimer le shader',
			'shaders.deleteShaderConfirm' => ({required Object name}) => 'Supprimer "${name}" ?',
			'companionRemote.title' => 'Télécommande compagnon',
			'companionRemote.connectedTo' => ({required Object name}) => 'Connecté à ${name}',
			'companionRemote.unknownDevice' => 'Appareil inconnu',
			'companionRemote.session.startingServer' => 'Démarrage du serveur de télécommande…',
			'companionRemote.session.hostAddress' => 'Adresse de l’hôte',
			'companionRemote.session.connected' => 'Connecté',
			'companionRemote.session.serverRunning' => 'Serveur de télécommande actif',
			'companionRemote.session.serverStopped' => 'Serveur de télécommande arrêté',
			'companionRemote.session.serverRunningDescription' => 'Les appareils mobiles de votre réseau peuvent se connecter à cette application',
			'companionRemote.session.serverStoppedDescription' => 'Démarrez le serveur pour permettre aux appareils mobiles de se connecter',
			'companionRemote.session.usePhoneToControl' => 'Utilisez votre appareil mobile pour contrôler cette application',
			'companionRemote.session.startServer' => 'Démarrer le serveur',
			'companionRemote.session.stopServer' => 'Arrêter le serveur',
			'companionRemote.session.minimize' => 'Réduire',
			'companionRemote.session.manualAddressHint' => 'Adresse de connexion manuelle :',
			'companionRemote.pairing.discoveryDescription' => 'Les appareils Luroka avec le même compte Plex apparaissent ici',
			'companionRemote.pairing.hostAddressHint' => '192.168.1.100:48632',
			'companionRemote.pairing.connecting' => 'Connexion...',
			'companionRemote.pairing.searchingForDevices' => 'Recherche d\'appareils...',
			'companionRemote.pairing.noDevicesFound' => 'Aucun appareil trouvé sur votre réseau',
			'companionRemote.pairing.noDevicesHint' => 'Ouvrez Luroka sur votre ordinateur et utilisez le même réseau Wi-Fi',
			'companionRemote.pairing.availableDevices' => 'Appareils disponibles',
			'companionRemote.pairing.manualConnection' => 'Connexion manuelle',
			'companionRemote.pairing.cryptoInitFailed' => 'Impossible de démarrer la connexion sécurisée. Connectez-vous d\'abord à Plex.',
			'companionRemote.pairing.validationHostRequired' => 'Veuillez saisir l’adresse de l’hôte',
			'companionRemote.pairing.validationHostFormat' => 'Le format doit être IP:port (p. ex. 192.168.1.100:48632)',
			'companionRemote.pairing.connectionTimedOut' => 'Délai de connexion dépassé. Utilisez le même réseau sur les deux appareils.',
			'companionRemote.pairing.sessionNotFound' => 'Appareil introuvable. Assurez-vous que Luroka fonctionne sur l\'hôte.',
			'companionRemote.pairing.authFailed' => 'Échec de l\'authentification. Les deux appareils doivent utiliser le même compte Plex.',
			'companionRemote.pairing.failedToConnect' => ({required Object error}) => 'Échec de la connexion : ${error}',
			'companionRemote.remote.disconnectConfirm' => 'Voulez-vous vous déconnecter de la session distante ?',
			'companionRemote.remote.reconnecting' => 'Reconnexion...',
			'companionRemote.remote.attemptOf' => ({required Object current}) => 'Tentative ${current} sur 5',
			'companionRemote.remote.retryNow' => 'Réessayer maintenant',
			'companionRemote.remote.tabRemote' => 'Télécommande',
			'companionRemote.remote.tabPlay' => 'Lecture',
			'companionRemote.remote.tabMore' => 'Plus',
			'companionRemote.remote.menu' => 'Menu',
			'companionRemote.remote.tabNavigation' => 'Navigation par onglets',
			'companionRemote.remote.tabDiscover' => 'Découvrir',
			'companionRemote.remote.tabLibraries' => 'Bibliothèques',
			'companionRemote.remote.tabSearch' => 'Rechercher',
			'companionRemote.remote.tabDownloads' => 'Téléchargements',
			'companionRemote.remote.tabSettings' => 'Paramètres',
			'companionRemote.remote.previous' => 'Précédent',
			'companionRemote.remote.playPause' => 'Lecture/Pause',
			'companionRemote.remote.next' => 'Suivant',
			'companionRemote.remote.seekBack' => 'Reculer',
			'companionRemote.remote.stop' => 'Arrêter',
			'companionRemote.remote.seekForward' => 'Avancer',
			'companionRemote.remote.volume' => 'Volume',
			'companionRemote.remote.volumeDown' => 'Baisser',
			'companionRemote.remote.volumeUp' => 'Augmenter',
			'companionRemote.remote.fullscreen' => 'Plein écran',
			'companionRemote.remote.subtitles' => 'Sous-titres',
			'companionRemote.remote.audio' => 'Audio',
			'companionRemote.remote.searchHint' => 'Rechercher sur l’ordinateur…',
			'companionRemote.errors.noNetworkInterface' => 'Aucune interface réseau trouvée',
			'companionRemote.errors.authenticationFailed' => 'Échec de l’authentification',
			'companionRemote.errors.serverStartFailed' => ({required Object error}) => 'Impossible de démarrer le serveur de télécommande : ${error}',
			'companionRemote.errors.commandFailed' => ({required Object error}) => 'Impossible d’envoyer la commande à distance : ${error}',
			'companionRemote.errors.joinTimedOut' => 'Délai dépassé lors de la connexion à la session',
			'companionRemote.errors.failedToConnectAnyAddress' => 'Impossible de se connecter à une adresse',
			'companionRemote.errors.connectionLostAfterAttempts' => ({required Object attempts}) => 'Connexion perdue après ${attempts} tentatives',
			'companionRemote.errors.connectionLost' => 'Connexion perdue',
			'companionRemote.closedBeforeAuth' => 'La connexion a été fermée avant l’authentification',
			'showDetailLayout.title' => 'Présentation des séries',
			'showDetailLayout.description' => 'Choisissez la présentation des séries et épisodes sur la télévision.',
			'showDetailLayout.cinematic' => 'Cinématique',
			'showDetailLayout.compact' => 'Liste compacte des épisodes',
			'showDetailLayout.seasons' => 'Choisir une saison',
			'showDetailLayout.episodes' => 'Épisodes',
			'showDetailLayout.details' => 'Détails',
			'showDetailLayout.cast' => 'Distribution',
			'showDetailLayout.related' => 'Titres similaires',
			'iconStyles.title' => 'Style des icônes',
			'iconStyles.description' => 'Choisissez l’apparence des commandes pour ce profil.',
			'iconStyles.current' => 'Luroka gras',
			'iconStyles.outline' => 'Material contour',
			'iconStyles.lucide' => 'Lucide',
			'iconStyles.lucideDescription' => 'Icônes linéaires avec remplacement Material si nécessaire.',
			'videoSettings.playbackSpeed' => 'Vitesse de lecture',
			'videoSettings.normalSpeed' => 'Normale',
			'videoSettings.sleepTimerActive' => ({required Object duration}) => 'Actif (${duration})',
			'videoSettings.zoom' => 'Zoom',
			'videoSettings.sleepTimer' => 'Minuterie de mise en veille',
			'videoSettings.audioSync' => 'Synchronisation audio',
			'videoSettings.resyncPlayback' => 'Resynchroniser la lecture',
			'videoSettings.resyncPlaybackDescription' => 'Actualiser l\'audio et la vidéo à la position actuelle',
			'videoSettings.resyncPlaybackDone' => 'Resynchronisation demandée',
			'videoSettings.resyncPlaybackFailed' => 'Impossible de resynchroniser la lecture',
			'videoSettings.subtitleSync' => 'Synchronisation des sous-titres',
			'videoSettings.hdr' => 'HDR',
			'videoSettings.hdrUnsupported' => 'Le HDR n’est pas disponible ici : ce compositeur de bureau ou cette sortie vidéo ne permet pas de le transmettre.',
			'videoSettings.hdrToneMapping' => 'Mappage tonal HDR',
			'videoSettings.hdrToneMappingCompositor' => 'Compositeur',
			'videoSettings.hdrToneMappingCompositorDescription' => 'Transmettre les métadonnées HDR de la source et laisser le compositeur de bureau effectuer le mappage.',
			'videoSettings.hdrToneMappingPlayer' => 'Lecteur',
			'videoSettings.hdrToneMappingPlayerDescription' => 'Effectuer dans le lecteur le mappage selon la luminosité maximale de l’écran, puis indiquer le résultat au compositeur.',
			'videoSettings.hdrToneMappingFailed' => 'Impossible de modifier le mappage tonal HDR : le mode précédent reste actif.',
			'videoSettings.audioOutput' => 'Sortie audio',
			'videoSettings.performanceOverlay' => 'Données de performance',
			'videoSettings.audioOutputDolbyAtmos' => 'Dolby Atmos',
			'videoSettings.audioOutputDolbyAudio' => 'Dolby Audio',
			'videoSettings.audioOutputSurround' => 'Surround',
			'videoSettings.audioOutputSpatial' => 'Audio spatial',
			'videoSettings.audioOutputStereo' => 'Stéréo',
			'videoSettings.audioNormalization' => 'Normaliser le volume',
			'videoSettings.audioNormalizationDisablesPassthrough' => 'Décode l’audio en PCM ; la transmission directe est désactivée tant que cette option est active',
			'performanceOverlay.color' => 'Couleur',
			'performanceOverlay.performance' => 'Performances',
			'performanceOverlay.buffer' => 'Tampon',
			'performanceOverlay.app' => 'Application',
			'performanceOverlay.decoder' => 'Décodeur',
			'performanceOverlay.rawDecoder' => 'Décodeur brut',
			'performanceOverlay.tunneling' => 'Tunnel',
			'performanceOverlay.passthrough' => 'Transmission directe',
			'performanceOverlay.aspect' => 'Format',
			'performanceOverlay.rotation' => 'Rotation',
			'performanceOverlay.dvSource' => 'Source DV',
			'performanceOverlay.dvPath' => 'Chemin DV',
			'performanceOverlay.dvRouteDecoder' => 'Décodeur Dolby Vision',
			'performanceOverlay.dvRouteDecoderP81' => 'Décodeur Dolby Vision (P7→8.1)',
			'performanceOverlay.dvRouteBaseLayer' => 'Couche de base',
			'performanceOverlay.dvRouteBaseLayerHdr10' => 'Couche de base HDR10',
			'performanceOverlay.dvRouteBaseLayerHlg' => 'Couche de base HLG',
			'performanceOverlay.dvRouteBaseLayerSdr' => 'Couche de base SDR',
			'performanceOverlay.dvRouteReshaped' => 'RPU remodelé (gpu-next)',
			'performanceOverlay.p7Conversion' => 'Conv. P7',
			'performanceOverlay.sampleRate' => 'Fréquence d’échantillonnage',
			'performanceOverlay.pixelFormat' => 'Fmt pixel',
			'performanceOverlay.hwFormat' => 'Fmt HW',
			'performanceOverlay.matrix' => 'Matrice',
			'performanceOverlay.primaries' => 'Primaires',
			'performanceOverlay.transfer' => 'Transfert',
			'performanceOverlay.renderFps' => 'FPS rendu',
			'performanceOverlay.displayFps' => 'FPS écran',
			'performanceOverlay.avSync' => 'Synchro A/V',
			'performanceOverlay.dropped' => 'Perdues',
			'performanceOverlay.dvRpus' => 'DV RPU',
			'performanceOverlay.dvRpuAverage' => 'Moy. DV RPU',
			'performanceOverlay.dvSampleAverage' => 'Moy. échant. DV',
			'performanceOverlay.maxLuma' => 'Luma max.',
			'performanceOverlay.minLuma' => 'Luma min.',
			'performanceOverlay.maxCll' => 'MaxCLL',
			'performanceOverlay.maxFall' => 'MaxFALL',
			'performanceOverlay.cacheUsed' => 'Cache utilisé',
			'performanceOverlay.cacheLimit' => 'Limite du cache',
			'performanceOverlay.speed' => 'Vitesse',
			'performanceOverlay.player' => 'Lecteur',
			'performanceOverlay.memory' => 'Mémoire',
			'performanceOverlay.uiFps' => 'FPS UI',
			'performanceOverlay.fps' => 'FPS',
			'performanceOverlay.decoderAndroidHw' => 'Matériel Android',
			'performanceOverlay.decoderNvidiaHw' => 'Matériel NVIDIA',
			'performanceOverlay.decoderQualcommHw' => 'Matériel Qualcomm',
			'performanceOverlay.decoderMediatekHw' => 'Matériel MediaTek',
			'performanceOverlay.decoderExynosHw' => 'Matériel Exynos',
			'performanceOverlay.decoderSoftware' => 'Logiciel',
			'performanceOverlay.decoderHardware' => 'Matériel',
			'performanceOverlay.tunnelingActive' => 'Actif',
			'performanceOverlay.dvRpuFailed' => ({required Object converted, required Object failures}) => '${converted} (${failures} échecs)',
			'externalPlayer.title' => 'Lecteur externe',
			'externalPlayer.useExternalPlayer' => 'Utiliser un lecteur externe',
			'externalPlayer.useExternalPlayerDescription' => 'Ouvrir les vidéos dans une autre application',
			'externalPlayer.selectPlayer' => 'Sélectionner le lecteur',
			'externalPlayer.customPlayers' => 'Lecteurs personnalisés',
			'externalPlayer.systemDefault' => 'Par défaut du système',
			'externalPlayer.addCustomPlayer' => 'Ajouter un lecteur personnalisé',
			'externalPlayer.playerName' => 'Nom du lecteur',
			'externalPlayer.playerNameHint' => 'Mon lecteur',
			'externalPlayer.playerCommand' => 'Commande',
			'externalPlayer.playerPackage' => 'Nom du paquet',
			'externalPlayer.playerUrlScheme' => 'Schéma URL',
			'externalPlayer.off' => 'Désactivé',
			'externalPlayer.launchFailed' => 'Impossible d\'ouvrir le lecteur externe',
			'externalPlayer.appNotInstalled' => ({required Object name}) => '${name} n\'est pas installé',
			'externalPlayer.playInExternalPlayer' => 'Lire dans un lecteur externe',
			'metadataEdit.editMetadata' => 'Modifier...',
			'metadataEdit.screenTitle' => 'Modifier les métadonnées',
			'metadataEdit.basicInfo' => 'Informations de base',
			'metadataEdit.artwork' => 'Illustrations',
			'metadataEdit.advancedSettings' => 'Paramètres avancés',
			'metadataEdit.title' => 'Titre',
			'metadataEdit.sortTitle' => 'Titre de tri',
			'metadataEdit.originalTitle' => 'Titre original',
			'metadataEdit.releaseDate' => 'Date de sortie',
			'metadataEdit.contentRating' => 'Classification',
			'metadataEdit.studio' => 'Studio',
			'metadataEdit.tagline' => 'Slogan',
			'metadataEdit.summary' => 'Résumé',
			'metadataEdit.poster' => 'Affiche',
			'metadataEdit.background' => 'Arrière-plan',
			'metadataEdit.logo' => 'Logo',
			'metadataEdit.squareArt' => 'Image carrée',
			'metadataEdit.selectPoster' => 'Sélectionner l\'affiche',
			'metadataEdit.selectBackground' => 'Sélectionner l\'arrière-plan',
			'metadataEdit.selectLogo' => 'Sélectionner le logo',
			'metadataEdit.selectSquareArt' => 'Sélectionner l\'image carrée',
			'metadataEdit.fromUrl' => 'Depuis une URL',
			'metadataEdit.uploadFile' => 'Importer un fichier',
			'metadataEdit.enterImageUrl' => 'Entrer l\'URL de l\'image',
			'metadataEdit.imageUrl' => 'URL de l\'image',
			'metadataEdit.metadataUpdated' => 'Métadonnées mises à jour',
			'metadataEdit.metadataUpdateFailed' => 'Échec de la mise à jour des métadonnées',
			'metadataEdit.artworkUpdated' => 'Illustrations mises à jour',
			'metadataEdit.artworkUpdateFailed' => 'Échec de la mise à jour des illustrations',
			'metadataEdit.noArtworkAvailable' => 'Aucune illustration disponible',
			'metadataEdit.artworkOption' => ({required Object index}) => 'Option d\'illustration ${index}',
			'metadataEdit.selectedArtworkOption' => ({required Object index}) => 'Option d\'illustration ${index}, sélectionnée',
			'metadataEdit.notSet' => 'Non défini',
			'metadataEdit.libraryDefault' => 'Par défaut de la bibliothèque',
			'metadataEdit.accountDefault' => 'Par défaut du compte',
			'metadataEdit.seriesDefault' => 'Par défaut de la série',
			'metadataEdit.episodeSorting' => 'Tri des épisodes',
			'metadataEdit.oldestFirst' => 'Plus anciens en premier',
			'metadataEdit.newestFirst' => 'Plus récents en premier',
			'metadataEdit.keep' => 'Conserver',
			'metadataEdit.allEpisodes' => 'Tous les épisodes',
			'metadataEdit.latestEpisodes' => ({required Object count}) => '${count} derniers épisodes',
			'metadataEdit.latestEpisode' => 'Dernier épisode',
			'metadataEdit.episodesAddedPastDays' => ({required Object count}) => 'Épisodes ajoutés ces ${count} derniers jours',
			'metadataEdit.deleteAfterPlaying' => 'Supprimer les épisodes après lecture',
			'metadataEdit.never' => 'Jamais',
			'metadataEdit.afterADay' => 'Après un jour',
			'metadataEdit.afterAWeek' => 'Après une semaine',
			'metadataEdit.afterAMonth' => 'Après un mois',
			'metadataEdit.onNextRefresh' => 'Au prochain rafraîchissement',
			'metadataEdit.seasons' => 'Saisons',
			'metadataEdit.show' => 'Afficher',
			'metadataEdit.hide' => 'Masquer',
			'metadataEdit.episodeOrdering' => 'Ordre des épisodes',
			'metadataEdit.tmdbAiring' => 'The Movie Database (Diffusion)',
			'metadataEdit.tvdbAiring' => 'TheTVDB (Diffusion)',
			'metadataEdit.tvdbAbsolute' => 'TheTVDB (Absolu)',
			'metadataEdit.metadataLanguage' => 'Langue des métadonnées',
			'metadataEdit.useOriginalTitle' => 'Utiliser le titre original',
			'metadataEdit.preferredAudioLanguage' => 'Langue audio préférée',
			'metadataEdit.preferredSubtitleLanguage' => 'Langue de sous-titres préférée',
			'metadataEdit.subtitleMode' => 'Sélection automatique des sous-titres',
			'metadataEdit.manuallySelected' => 'Sélectionné manuellement',
			'metadataEdit.shownWithForeignAudio' => 'Avec l’audio en langue étrangère',
			'metadataEdit.alwaysEnabled' => 'Toujours activé',
			'metadataEdit.tags' => 'Étiquettes',
			'metadataEdit.addTag' => 'Ajouter une étiquette',
			'metadataEdit.genre' => 'Genre',
			'metadataEdit.director' => 'Réalisateur',
			'metadataEdit.writer' => 'Scénariste',
			'metadataEdit.producer' => 'Producteur',
			'metadataEdit.country' => 'Pays',
			'metadataEdit.collection' => 'Collection',
			'metadataEdit.label' => 'Label',
			'metadataEdit.quickTag' => 'Tag rapide...',
			'matchScreen.match' => 'Associer...',
			'matchScreen.fixMatch' => 'Corriger l\'association...',
			'matchScreen.unmatch' => 'Dissocier',
			'matchScreen.unmatchConfirm' => 'Effacer cette correspondance ? Plex la traitera comme non associée jusqu\'à réassociation.',
			'matchScreen.unmatchSuccess' => 'Association supprimée',
			'matchScreen.unmatchFailed' => 'Échec de la dissociation',
			'matchScreen.matchApplied' => 'Association appliquée',
			'matchScreen.matchFailed' => 'Échec de l\'application',
			'matchScreen.titleHint' => 'Titre',
			'matchScreen.yearHint' => 'Année',
			'matchScreen.search' => 'Rechercher',
			'matchScreen.noMatchesFound' => 'Aucune correspondance',
			'serverTasks.title' => 'Tâches du serveur',
			'serverTasks.failedToLoad' => 'Échec du chargement des tâches',
			'serverTasks.noTasks' => 'Aucune tâche en cours',
			'trakt.title' => 'Trakt',
			'trakt.connected' => 'Connecté',
			'trakt.connectedAs' => ({required Object username}) => 'Connecté en tant que @${username}',
			'trakt.disconnectConfirm' => 'Déconnecter le compte Trakt ?',
			'trakt.disconnectConfirmBody' => 'Luroka cessera d’envoyer des événements à Trakt. Vous pourrez vous reconnecter à tout moment.',
			'trakt.scrobble' => 'Scrobbling en temps réel',
			'trakt.scrobbleDescription' => 'Envoyer les événements de lecture, pause et arrêt à Trakt pendant la lecture.',
			'trakt.watchedSync' => 'Synchroniser le statut « vu »',
			'trakt.watchedSyncDescription' => 'Lorsque vous marquez des éléments comme vus dans Luroka, ils sont également marqués comme vus sur Trakt.',
			'mdblistShelves.pasteFromPhone' => 'Coller depuis le téléphone',
			'mdblistShelves.pasteOnPhone' => 'Collez votre lien MDBList dans la télécommande sur votre téléphone.',
			'mdblistShelves.connectFromPhone' => 'Ouvrez la télécommande sur votre téléphone et sélectionnez ce téléviseur. Utilisez le même réseau Wi-Fi.',
			'mdblistShelves.scanFromPhone' => 'Ouvrez la télécommande sur votre téléphone et scannez ce code. Utilisez le même réseau Wi-Fi.',
			'mdblistShelves.scanTvCode' => 'Scanner le code du téléviseur',
			'mdblistShelves.invalidTvCode' => 'Ce code n’est pas destiné à la télécommande. Scannez le code affiché sur votre téléviseur.',
			'mdblistShelves.cameraUnavailable' => 'La caméra est indisponible. Autorisez son accès dans les réglages de votre téléphone.',
			'mdblistShelves.title' => 'Rangées MDBList',
			'mdblistShelves.addLink' => 'Ajouter un lien MDBList',
			'mdblistShelves.invalidLink' => 'Saisissez un lien de liste mdblist.com.',
			'mdblistShelves.loadFailed' => 'Impossible de charger la liste depuis MDBList.',
			'mdblistShelves.imdb' => 'Utiliser une liste IMDb',
			'mdblistShelves.imdbHelp' => 'Pour garder votre liste de suivi IMDb privée, exportez-la en CSV et importez-la dans les préférences MDBList, sous Imports tiers. Pour des mises à jour régulières, ajoutez une liste IMDb publique dans Mes listes → Listes externes. Revenez ici et actualisez.',
			'mdblistShelves.importCsv' => 'Guide d’importation CSV',
			'mdblistShelves.external' => 'Listes externes',
			'seerr.yourRequest' => 'Votre demande',
			'seerr.statusApproved' => 'Approuvée',
			'seerr.editSeasons' => 'Modifier les saisons',
			'seerr.cancelRequest' => 'Annuler la demande',
			'seerr.cancelRequestConfirm' => 'Annuler cette demande dans Seerr ?',
			'seerr.retryRequest' => 'Réessayer la demande',
			'seerr.openInSeerr' => 'Ouvrir dans Seerr',
			'seerr.copySeerrLink' => 'Copier le lien',
			'seerr.checkLibrariesAgain' => 'Revérifier mes bibliothèques',
			'seerr.cantReachSeerr' => 'Impossible de joindre Seerr',
			'seerr.requestDeclined' => 'Refusée',
			'seerr.requestFailedStatus' => 'Échec de la demande',
			'seerr.requestChanged' => 'Cette demande a changé dans Seerr. Vérifiez son état et réessayez.',
			'seerr.requestChangeFailed' => 'Impossible de mettre à jour la demande',
			'seerr.myRequests' => 'Mes demandes',
			'seerr.readyToWatch' => 'Prêt à regarder',
			'seerr.newReadyRequests' => ({required Object count}) => '${count} nouveaux',
			'seerr.clearReady' => 'Vider la liste Prêt à regarder',
			'seerr.showCleared' => 'Afficher les éléments retirés',
			'seerr.restoreCleared' => 'Rétablir les éléments retirés',
			'seerr.showArchived' => 'Afficher les demandes archivées',
			'seerr.archiveRequest' => 'Archiver',
			'seerr.archiveCompleted' => 'Archiver les demandes terminées',
			'seerr.archiveCompletedConfirm' => 'Archiver les demandes prêtes à regarder, refusées ou en échec ? Vous pourrez les rétablir à tout moment.',
			'seerr.restoreRequest' => 'Rétablir',
			'seerr.awaitingApproval' => 'En attente d’approbation',
			'seerr.needsAttention' => 'À vérifier',
			'seerr.searchAndRequest' => 'Rechercher et demander sur Seerr',
			'seerr.availableInSeerr' => 'Disponible selon Seerr',
			'seerr.notInYourLibraries' => 'Seerr indique que ce titre est disponible, mais il est introuvable dans vos bibliothèques. Le statut peut être obsolète.',
			'seerr.requestHistoryFailed' => 'Impossible de charger vos demandes',
			'seerr.noMyRequests' => 'Aucune demande à afficher',
			'seerr.readyNotifications' => 'Notifications de disponibilité',
			'seerr.readyNotificationsDenied' => 'Autorisez les notifications de Luroka dans les réglages de votre téléphone.',
			'seerr.watchNow' => 'Regarder maintenant',
			'seerr.requestIsReady' => ({required Object title}) => 'Votre demande est prête : ${title}',
			'seerr.title' => 'Seerr',
			'seerr.connectTitle' => 'Se connecter à Seerr',
			'seerr.serverUrl' => 'URL du serveur',
			'seerr.serverUrlHelper' => 'L\'adresse de votre instance Seerr',
			'seerr.checkServer' => 'Continuer',
			'seerr.signInWithJellyfin' => 'Se connecter avec Jellyfin',
			'seerr.signInWithEmby' => 'Se connecter avec Emby',
			'seerr.signInWithLocal' => 'Utiliser un compte local',
			'seerr.email' => 'E-mail',
			'seerr.noSignInMethods' => 'Cette instance Seerr ne propose aucune méthode de connexion prise en charge par Luroka.',
			'seerr.instance' => 'Instance',
			'seerr.disconnectConfirm' => 'Déconnecter Seerr ?',
			'seerr.disconnectConfirmBody' => 'Luroka oubliera cette instance Seerr. Vous pourrez vous reconnecter à tout moment.',
			'seerr.request' => 'Demander',
			'seerr.request4k' => 'Demander en 4K',
			'seerr.seasons' => 'Saisons',
			'seerr.allSeasons' => 'Toutes les saisons',
			'seerr.chooseEpisodes' => 'Choisir des épisodes',
			'seerr.nextEpisode' => 'Prochain épisode manquant',
			'seerr.nextFiveEpisodes' => '5 prochains épisodes manquants',
			'seerr.episodeSelectionCount' => ({required Object episodes}) => 'Sélection : ${episodes}',
			'seerr.episodeSelectionEstimate' => ({required Object episodes}) => 'Sélection : environ ${episodes}',
			'seerr.largeEpisodeRequest' => ({required Object limit}) => 'Cette demande contient plus de ${limit} épisodes. Vous pouvez continuer ou en sélectionner moins.',
			'seerr.episodesSelected' => ({required Object episodes}) => 'Épisodes sélectionnés : ${episodes}',
			'seerr.requestEpisodes' => 'Demander des épisodes',
			'seerr.episodeListFailed' => 'Impossible de charger les épisodes de cette saison.',
			'seerr.episodeRequestsUnavailable' => 'Ce serveur ne permet pas de demander des épisodes individuels.',
			'seerr.episodeTitleNotMatched' => 'Cette série n’a pas d’identifiant TMDB. Essayez de la trouver avec la recherche Seerr.',
			'seerr.seasonEpisode' => ({required Object season, required Object episode}) => 'Saison ${season}, épisode ${episode}',
			'seerr.advancedOptions' => 'Avancé',
			'seerr.destinationServer' => 'Serveur de destination',
			'seerr.qualityProfile' => 'Profil de qualité',
			'seerr.rootFolder' => 'Dossier racine',
			'seerr.languageProfile' => 'Profil de langue',
			'seerr.tags' => 'Étiquettes',
			'seerr.noTags' => 'Aucune étiquette',
			'seerr.defaultOption' => ({required Object name}) => '${name} (par défaut)',
			'seerr.animeNote' => 'Cette série est un anime.',
			'seerr.requestSubmitted' => 'Demande envoyée',
			'seerr.requestFailed' => ({required Object error}) => 'Échec de la demande : ${error}',
			'seerr.requestsLoadFailed' => 'Impossible de charger les options de demande',
			'seerr.nothingToRequest' => 'Tout est déjà disponible ou demandé.',
			'seerr.statusAvailable' => 'Disponible',
			'seerr.statusPartiallyAvailable' => 'Partiellement disponible',
			'seerr.notifyMe' => 'Me prévenir dès que disponible',
			'seerr.notificationsOn' => 'Notifications activées',
			'seerr.alreadyRequested' => 'Déjà demandé',
			'seerr.monitoring' => 'Ce titre est suivi. Luroka vous préviendra dès qu’il apparaîtra dans votre bibliothèque.',
			'seerr.watchingAvailability' => 'En attente de disponibilité',
			'seerr.stopWatching' => 'Désactiver les notifications',
			'seerr.requestMissing' => 'Demander les saisons manquantes',
			'seerr.requestAgain' => 'Redemander',
			'seerr.watchFailed' => 'Impossible de mettre à jour les notifications.',
			'seerr.statusRequested' => 'Demandé',
			'seerr.statusProcessing' => 'En cours de traitement',
			'seerr.statusBlocklisted' => 'Sur la liste de blocage',
			'seerr.couldNotReach' => ({required Object url, required Object error}) => 'Impossible de joindre ${url} : ${error}',
			'seerr.noInstanceAtUrl' => ({required Object url, required Object status}) => 'Aucune instance Seerr à l’adresse ${url} (HTTP ${status})',
			'seerr.behindAuthProxy' => 'Un proxy inverse avec authentification (SSO ou authentification HTTP) a répondu à la place de Seerr. Luroka ne peut pas se connecter à travers lui : laissez le chemin /api/v1 de Seerr contourner le proxy pour cette application, ou utilisez une adresse qui atteint Seerr directement.',
			'seerr.invalidUrl' => 'Saisissez une adresse de serveur comme https://seerr.example.com',
			'seerr.quickConnectUnsupported' => 'Cette instance Seerr ne prend pas en charge Quick Connect. Elle nécessite Seerr 3.4 ou version ultérieure.',
			'seerr.notInitialized' => 'La configuration initiale de cette instance Seerr n’est pas terminée',
			'seerr.noPlexTokenForReauth' => 'Aucun jeton Plex n’est disponible pour se reconnecter',
			'seerr.noStoredCredentials' => 'Aucun identifiant enregistré n’est disponible pour se reconnecter',
			'seerr.signInRejected' => 'La connexion a été refusée',
			'seerr.noSessionCookie' => 'Seerr n’a pas fourni de cookie de session',
			'seerr.freshCookieRejected' => 'Seerr a refusé le nouveau cookie de session',
			'seerr.noUserInformation' => 'Seerr n’a renvoyé aucune information sur l’utilisateur',
			'seerr.sessionRejectedAfterReauth' => 'La session a été refusée après la reconnexion',
			'seerr.permissionDenied' => 'Seerr a refusé cette action : votre compte ne dispose plus de la permission requise',
			'seerr.permissionRevoked' => 'Vous n’avez plus la permission de faire cette demande',
			'services.title' => 'Services',
			'services.hubSubtitle' => 'Synchronisez votre progression et demandez de nouveaux titres.',
			'services.discoverySection' => 'Découverte et demandes',
			'services.trackingSection' => 'Suivi et listes',
			'services.seerrDescription' => 'Recherchez des films et des séries et envoyez des demandes depuis votre serveur Seerr.',
			'services.tmdbDescription' => 'Découvrez des films et des séries, leurs affiches, leurs notes et leurs détails.',
			'services.traktDescription' => 'Suivez les films et les séries, synchronisez le statut de visionnage et gérez votre liste.',
			'services.malDescription' => 'Gardez votre liste d’anime et votre progression de visionnage synchronisées.',
			'services.anilistDescription' => 'Suivez des anime et synchronisez votre progression avec AniList.',
			'services.simklDescription' => 'Suivez vos films, séries et anime avec Simkl.',
			'services.mdblistDescription' => 'Connectez vos listes MDBList et vos notes de films.',
			'services.connectionIntro' => ({required Object service}) => 'Connectez ${service} à votre profil Luroka actuel. Vous pourrez gérer cette connexion et ses options ici à tout moment.',
			'services.connectService' => ({required Object service}) => 'Connecter ${service}',
			'services.seerrConnectDescription' => 'Connectez votre serveur Seerr pour découvrir et demander des films et des séries depuis Luroka.',
			'services.seerrServerStep' => 'Saisissez l’adresse que vous utilisez pour ouvrir Seerr. Nous vérifierons les méthodes de connexion prises en charge par votre serveur.',
			'services.seerrSignInStep' => 'Choisissez une méthode de connexion prise en charge par votre serveur.',
			'services.integrations' => 'Intégrations',
			'services.notConnected' => 'Non connecté',
			'services.connectedAs' => ({required Object username}) => 'Connecté en tant que @${username}',
			'services.scrobble' => 'Suivre la progression automatiquement',
			'services.scrobbleDescription' => 'Mettre à jour votre liste lorsque vous terminez un épisode ou un film.',
			'services.disconnectConfirm' => ({required Object service}) => 'Déconnecter ${service} ?',
			'services.disconnectConfirmBody' => ({required Object service}) => 'Luroka cessera de mettre à jour ${service}. Vous pourrez vous reconnecter à tout moment.',
			'services.connectFailed' => ({required Object service}) => 'Échec de la connexion à ${service}. Réessayez.',
			'services.names.mal' => 'MyAnimeList',
			'services.names.anilist' => 'AniList',
			'services.names.simkl' => 'Simkl',
			'services.names.seerr' => 'Seerr',
			'services.names.mdblist' => 'MDBList',
			'services.simklReconnect.title' => 'Reconnecter Simkl',
			'services.simklReconnect.subtitle' => 'Simkl supprime la méthode de connexion utilisée par cette connexion. La reconnexion ouvre simkl.com pour approuver Luroka — Luroka ne voit jamais votre mot de passe. L\'historique de vos vidéos regardées reste sur Simkl.',
			'services.deviceCode.title' => ({required Object service}) => 'Activer Luroka sur ${service}',
			'services.deviceCode.instructions' => 'Scannez le code QR ou accédez à l’adresse ci-dessous et saisissez ce code :',
			'services.deviceCode.openToActivate' => ({required Object service}) => 'Ouvrir ${service} pour activer',
			'services.deviceCode.copyCode' => 'Copier le code d\'activation',
			'services.deviceCode.waitingForAuthorization' => 'En attente d\'autorisation…',
			'services.deviceCode.codeCopied' => 'Code copié',
			'services.oauthProxy.title' => ({required Object service}) => 'Se connecter à ${service}',
			'services.oauthProxy.body' => 'Scannez ce code QR ou ouvrez l\'URL sur n\'importe quel appareil.',
			'services.oauthProxy.openToSignIn' => ({required Object service}) => 'Ouvrir ${service} pour se connecter',
			'services.pendingAuth.copyUrl' => 'Copier l\'URL de connexion',
			'services.pendingAuth.urlCopied' => 'URL copiée',
			'services.libraryFilter.title' => 'Filtre de bibliothèques',
			'services.libraryFilter.subtitleAllSyncing' => 'Synchronisation de toutes les bibliothèques',
			'services.libraryFilter.subtitleNoneSyncing' => 'Aucune synchronisation',
			'services.libraryFilter.subtitleBlocked' => ({required Object count}) => '${count} bloquées',
			'services.libraryFilter.subtitleAllowed' => ({required Object count}) => '${count} autorisées',
			'services.libraryFilter.mode' => 'Mode de filtrage',
			'services.libraryFilter.modeBlacklist' => 'Liste d’exclusion',
			'services.libraryFilter.modeWhitelist' => 'Liste d’inclusion',
			'services.libraryFilter.modeHintBlacklist' => 'Synchroniser toutes les bibliothèques sauf celles cochées ci-dessous.',
			'services.libraryFilter.modeHintWhitelist' => 'Synchroniser uniquement les bibliothèques cochées ci-dessous.',
			'services.libraryFilter.libraries' => 'Bibliothèques',
			'services.libraryFilter.noLibraries' => 'Aucune bibliothèque disponible',
			'offlineRecovery.title' => 'Vos serveurs sont hors ligne',
			'offlineRecovery.description' => 'Vos téléchargements sont toujours disponibles. Essayez de vous reconnecter lorsque votre serveur est de retour ou ajoutez un autre serveur.',
			'offlineRecovery.appleTvDescription' => 'Luroka n\'a pas pu atteindre vos serveurs multimédias. Essayez de vous reconnecter lorsqu\'ils sont disponibles ou ajoutez un autre serveur pour continuer à regarder.',
			'offlineRecovery.kidsDescription' => 'Nous n\'avons pas pu accéder à votre serveur multimédia. Essayez de vous reconnecter ou demandez de l\'aide à un parent.',
			'offlineRecovery.retrying' => 'Connexion…',
			'offlineRecovery.addServer' => 'Ajouter un serveur',
			'releaseUpdates.manualInstructions' => 'Téléchargez l\'archive de version de GitHub, extrayez le APK et installez-le sur votre appareil Android.',
			'releaseUpdates.tvInstructions' => 'Ouvrez cette adresse sur votre téléphone ou votre ordinateur, ou scannez le code QR pour télécharger le communiqué.',
			'releaseUpdates.pressBackAgain' => 'Appuyez à nouveau sur Retour pour quitter la lecture',
			'profileIntegrations.title' => 'Personnalisez Luroka',
			'profileIntegrations.description' => 'Connectez vos services préférés pour suivre ce que vous regardez et demander de nouveaux films et émissions. Chaque profil Luroka possède ses propres connexions.',
			'profileIntegrations.step' => 'Intégrations facultatives',
			'profileIntegrations.examples' => 'Trakt · Simkl · AniList · MyAnimeList · Seerr',
			'profileIntegrations.connect' => 'Explorer les intégrations',
			'profileIntegrations.later' => 'Configurer plus tard',
			'profileIntegrations.manage' => 'Gérer les intégrations',
			'profileIntegrations.forProfile' => ({required Object name}) => 'Connexions pour ${name}',
			'profileSetupGuide.useDefaults' => 'Utiliser les réglages par défaut',
			'profileSetupGuide.tabletSpotlightStyle' => 'Style de la sélection sur tablette',
			'profileSetupGuide.spotlightClassic' => 'Classique',
			'profileSetupGuide.spotlightMarquee' => 'Marquee',
			'profileSetupGuide.spotlightTonight' => 'Les choix de ce soir',
			'profileSetupGuide.phoneSpotlight' => 'Sélection cinéma sur téléphone',
			'profileSetupGuide.phoneSpotlightCinematic' => 'Image horizontale avec le titre superposé',
			'profileSetupGuide.phoneSpotlightClassic' => 'Carte d’affiche classique',
			'profileSetupGuide.title' => 'Configuration du profil',
			'profileSetupGuide.description' => 'Choisissez l\'apparence de Luroka pour ce profil sur cet appareil. Vous pourrez tout modifier plus tard dans Paramètres.',
			'profileSetupGuide.appearanceStep' => 'Apparence',
			'profileSetupGuide.homeStep' => 'Votre écran d\'accueil',
			'profileSetupGuide.preview' => 'Aperçu',
			'profileSetupGuide.previewTitle' => 'Votre maison',
			'profileSetupGuide.previewPoster' => 'Affiche',
			'profileSetupGuide.posterArtwork' => 'Oeuvre uniquement',
			'profileSetupGuide.posterWithDetails' => 'Afficher les détails de l\'affiche',
			'profileSetupGuide.musicDescription' => 'Lisez le thème d\'un film ou d\'une émission pendant que sa page de détails est ouverte, lorsqu\'elle est disponible.',
			'profileSetupGuide.moreThemes' => 'Plus de thèmes',
			'profileSetupGuide.fewerThemes' => 'Moins de thèmes',
			'profileSetupGuide.spotlightHeading' => 'Que doit apparaître dans Spotlight ?',
			'profileSetupGuide.progressHeading' => 'Continuez à regarder et ensuite',
			_ => null,
		} ?? switch (path) {
			'profileSetupGuide.skip' => 'Utilisez les paramètres par défaut et commencez à regarder',
			'profileSetupGuide.finish' => 'Commencez à regarder',
			'profileSetupGuide.back' => 'Retour',
			'profileSetupGuide.kContinue' => 'Continuer',
			'profileSetupGuide.chooseLater' => 'Choisissez les bibliothèques plus tard',
			'profileSetupGuide.libraryScope' => 'Cela modifie ce qui apparaît dans Luroka pour ce profil ; cela ne modifie pas les autorisations du serveur.',
			'profileSetupGuide.createdTitle' => 'Profil créé',
			'profileSetupGuide.createdDescription' => 'Votre nouveau profil est prêt. Son propriétaire peut le personnaliser dès la première ouverture.',
			'profileSetupGuide.switchProfile' => 'Passer à ce profil',
			'profileSetupGuide.stayHere' => 'Rester sur le profil actuel',
			'animeFavorites.filter' => 'Anime',
			'animeFavorites.manage' => 'Gérer les animes',
			'animeFavorites.description' => 'La détection automatique utilise les noms de bibliothèques d\'anime et les balises ou identifiants d\'anime disponibles. Choisissez les bibliothèques et corrigez les favoris individuels. Les choix sont enregistrés sur cet appareil pour votre profil.',
			'animeFavorites.libraries' => 'Bibliothèques d\'anime',
			'animeFavorites.libraryHint' => 'Les bibliothèques nommées Anime sont reconnues automatiquement. Sélectionnez une bibliothèque pour modifier sa classification.',
			'animeFavorites.titles' => 'Titres favoris',
			'animeFavorites.titleHint' => 'Sélectionnez un titre pour le marquer comme anime ou corrigez une correspondance automatique.',
			'animeFavorites.automatic' => 'Automatique',
			'animeFavorites.include' => 'Anime',
			'animeFavorites.exclude' => 'Pas d\'anime',
			'animeFavorites.automaticIncluded' => 'Automatique · Anime',
			'animeFavorites.automaticExcluded' => 'Automatique · Pas d\'anime',
			'animeFavorites.noLibraries' => 'Aucune bibliothèque connectée disponible.',
			'animeFavorites.noTitles' => 'Aucun film ou émission préféré disponible.',
			'animeFavorites.empty' => 'Aucun favori d\'anime trouvé. Vérifiez vos bibliothèques d\'anime ou marquez un titre comme anime.',
			'animeFavorites.saveFailed' => 'Impossible d\'enregistrer vos paramètres d\'anime. Veuillez réessayer.',
			'addServer.addMediaBrowserTitle' => ({required Object product}) => 'Ajouter un serveur ${product}',
			'addServer.serverUrls' => 'URL du serveur',
			'addServer.serverUrlsHelper' => 'Plusieurs URL possibles, séparées par des virgules.',
			'addServer.findServer' => 'Rechercher un serveur',
			'addServer.searchingLocalMediaBrowserServers' => ({required Object product}) => 'Recherche de serveurs ${product} locaux...',
			'addServer.localMediaBrowserServers' => ({required Object product}) => 'Serveurs ${product} enregistrés et à proximité',
			'addServer.username' => 'Nom d\'utilisateur',
			'addServer.password' => 'Mot de passe',
			'addServer.signIn' => 'Se connecter',
			'addServer.change' => 'Modifier',
			'addServer.required' => 'Requis',
			'addServer.couldNotReachServer' => ({required Object error}) => 'Impossible de joindre le serveur : ${error}',
			'addServer.signInFailed' => ({required Object error}) => 'Échec de la connexion : ${error}',
			'addServer.quickConnectFailed' => ({required Object error}) => 'Échec de Quick Connect : ${error}',
			'addServer.addPlexTitle' => 'Se connecter avec Plex',
			'addServer.pinExpired' => 'Le PIN a expiré avant la connexion. Veuillez réessayer.',
			'addServer.failedToRegisterAccount' => ({required Object error}) => 'Échec de l\'enregistrement du compte : ${error}',
			'addServer.enterMediaBrowserUrlError' => ({required Object product}) => 'Saisissez l\'URL de votre serveur ${product}',
			'addServer.addConnectionTitle' => 'Ajouter une connexion',
			'addServer.addConnectionTitleScoped' => ({required Object name}) => 'Ajouter à ${name}',
			'addServer.signInWithPlexCard' => 'Se connecter avec Plex',
			'addServer.signInWithPlexCardSubtitle' => 'Autorisez cet appareil. Les serveurs partagés sont ajoutés.',
			'addServer.signInWithPlexCardSubtitleScoped' => 'Autorisez un compte Plex. Les utilisateurs Accueil deviennent des profils.',
			'addServer.connectToMediaBrowserCard' => ({required Object product}) => 'Se connecter à ${product}',
			'addServer.connectToMediaBrowserCardSubtitle' => 'Saisissez l\'URL de votre serveur, votre nom d\'utilisateur et votre mot de passe.',
			'addServer.connectToMediaBrowserCardSubtitleScoped' => ({required Object product, required Object name}) => 'Connectez-vous à votre serveur ${product}. Sera associé à ${name}.',
			'addServer.borrowFromAnotherProfile' => 'Emprunter à un autre profil',
			'addServer.borrowFromAnotherProfileSubtitle' => 'Réutiliser la connexion d\'un autre profil. Les profils protégés par PIN exigent un PIN.',
			'addServer.invalidCredentials' => 'Nom d’utilisateur ou mot de passe incorrect',
			'addServer.authResponseNotJson' => 'La réponse d’authentification n’était pas au format JSON valide',
			'addServer.authResponseIncomplete' => 'La réponse de connexion du serveur était incomplète',
			'addServer.quickConnectRejected' => 'Quick Connect a été refusé par le serveur',
			'addServer.quickConnectNotJson' => 'La réponse de Quick Connect n’était pas au format JSON valide',
			'addServer.quickConnectMissingFields' => 'Il manque un code ou un secret dans la réponse de Quick Connect',
			'addServer.quickConnectPollRejected' => 'L’interrogation de Quick Connect a été refusée par le serveur',
			'addServer.serverTimedOut' => 'Le serveur n’a pas répondu à temps',
			'addServer.responseNotJson' => 'La réponse du serveur n’était pas au format JSON valide',
			'addServer.responseMissingIdentity' => ({required Object product}) => 'Il manque un identifiant ou un nom de serveur dans la réponse : s’agit-il d’un serveur ${product} ?',
			'addServer.probeFailed' => ({required Object error}) => 'Impossible de joindre le serveur : ${error}',
			'addServer.enterAtLeastOneUrl' => ({required Object product}) => 'Saisissez l’URL d’au moins un serveur ${product}',
			'addServer.noReachableServer' => ({required Object product}) => 'Aucun serveur ${product} joignable n’a été trouvé',
			'addServer.urlsPointToDifferentServers' => ({required Object product}) => 'Ces URL renvoient vers différents serveurs ${product}',
			'addServer.urlDoesNotMatchServer' => ({required Object product}) => 'Cette URL ne correspond pas au serveur ${product}',
			'addServer.redirectUnsupported' => 'Le serveur a redirigé vers une URL non prise en charge',
			'addServer.redirectDifferentHost' => ({required Object product}) => 'Le serveur a redirigé vers un hôte différent. Saisissez directement l’URL finale du serveur ${product}.',
			'addServer.redirectInsecure' => 'Le serveur a redirigé de HTTPS vers une URL non sécurisée',
			'addServer.redirectUnsupportedEnterFinal' => ({required Object product}) => 'Le serveur a redirigé vers une URL non prise en charge. Saisissez directement l’URL finale du serveur ${product}.',
			'episodeDetails.previous' => 'Épisode précédent',
			'episodeDetails.next' => 'Épisode suivant',
			'tvEdgeMenu.title' => 'Navigation TV',
			'tvEdgeMenu.top' => 'Barre supérieure',
			'tvEdgeMenu.both' => 'Barre supérieure + menu latéral',
			'tvEdgeMenu.hint' => 'Appuyez sur Gauche à partir du premier élément d\'une ligne pour ouvrir le menu latéral. Appuyez sur Droite ou Retour pour revenir en arrière.',
			'tvEdgeMenu.browse' => 'Parcourir',
			'tvEdgeMenu.more' => 'Plus',
			'tvEdgeMenu.closeHint' => 'Droite ou Retour pour fermer',
			'tvEdgeMenu.tryMenu' => 'Essayer la navigation',
			'tvEdgeMenu.allLibraries' => 'Toutes les bibliothèques',
			'kidsUi.labelMoonlight' => 'Clair de lune',
			'kidsUi.labelGalaxy' => 'Galaxie',
			'kidsUi.labelRedCarpet' => 'Tapis rouge',
			'kidsUi.labelTreehouse' => 'Cabane dans les arbres',
			'kidsUi.labelBeach' => 'Plage',
			'kidsUi.labelCastle' => 'Château',
			'kidsUi.labelCamping' => 'Camping',
			'kidsUi.labelWinter' => 'Hiver',
			'kidsUi.labelUnderwater' => 'Sous l\'eau',
			'kidsUi.labelTapYourFavourite' => 'Appuyez sur votre favori',
			'kidsUi.labelDecideLater' => 'Décidez plus tard',
			'kidsUi.labelGettingYourMovieReady' => 'Préparez votre film…',
			'kidsUi.labelSkipIntro' => 'Passer l\'introduction',
			'kidsUi.labelWatchLater' => 'À voir plus tard',
			'kidsUi.labelSavedToWatchLater' => 'Enregistré pour être visionné plus tard',
			'kidsUi.labelRemovedFromWatchLater' => 'Supprimé de Watch plus tard',
			'kidsUi.labelCarousel' => 'Carrousel',
			'kidsUi.labelBeforeBed' => 'Avant de se coucher',
			'kidsUi.labelNewForYou' => 'Nouveau pour vous',
			'kidsUi.labelLittleKids' => 'Petits enfants',
			'kidsUi.labelWorlds' => 'Mondes',
			'kidsUi.labelExploreWorlds' => 'Explorer les mondes',
			'kidsUi.labelCharacters' => 'Personnages',
			'kidsUi.labelDinosaurs' => 'Dinosaures',
			'kidsUi.labelDinos' => 'Dinosaures',
			'kidsUi.labelLibraryListUnavailableCheckYourServerConnection' => 'Liste des bibliothèques indisponible. Vérifiez votre connexion au serveur.',
			'kidsUi.labelServerLibraryListIncompleteCheckServerAvailability' => 'Liste des bibliothèques de serveurs incomplète. Vérifiez la disponibilité du serveur.',
			'kidsUi.labelNoLibrariesReturnedByTheConnectedServers' => 'Aucune bibliothèque renvoyée par les serveurs connectés.',
			'kidsUi.labelTravel' => 'Voyage',
			'kidsUi.labelWatchAgain' => 'Revoir',
			'kidsUi.labelChooseATitle' => 'Choisissez un titre',
			'kidsUi.labelAllTitles' => 'Tous les titres',
			'kidsUi.labelQuickWatch' => 'Formats courts',
			'kidsUi.labelAddedToMyFavourites' => 'Ajouté à Mes favoris',
			'kidsUi.labelRemovedFromMyFavourites' => 'Supprimé de Mes favoris',
			'kidsUi.labelPickAStory' => 'Choisir une histoire',
			'kidsUi.labelNotTonight' => 'Pas ce soir',
			'kidsUi.labelIdWatchIt' => 'Je le regarderais',
			'kidsUi.labelLoveIt' => 'J\'adore ça !',
			'kidsUi.labelAnything' => 'N\'importe quoi',
			'kidsUi.labelViewer' => 'Visionneuse',
			'kidsUi.labelNewToUs' => 'Nouveau pour nous',
			'kidsUi.labelFavourites' => 'Favoris',
			'kidsUi.labelNoTakersThisTimeTryShufflingTheMovies' => 'Pas de preneur cette fois. Essayez de mélanger les films.',
			'kidsUi.labelThisMovieIsNoLongerAvailableForEveryone' => 'Ce film n\'est plus disponible pour tout le monde.',
			'kidsUi.labelOff' => 'Désactivé',
			'kidsUi.labelShuffle' => 'Mélanger',
			'kidsUi.labelGuest' => 'Invité',
			'kidsUi.labelAddSomeone' => 'Ajouter quelqu\'un',
			'kidsUi.labelMum' => 'Maman',
			'kidsUi.labelDad' => 'Papa',
			'kidsUi.labelFriend' => 'Ami',
			'kidsUi.labelEnterAName' => 'Entrez un nom',
			'kidsUi.labelChooseADifferentName' => 'Choisissez un autre nom.',
			'kidsUi.labelCancel' => 'Annuler',
			'kidsUi.labelAdd' => 'Ajouter',
			'kidsUi.labelFamilyNight' => 'Soirée en famille',
			'kidsUi.labelJustMe' => 'Moi uniquement',
			'kidsUi.labelWatchTogether' => 'Regarder ensemble',
			'kidsUi.labelPastNights' => 'Soirées passées',
			'kidsUi.labelEveryoneVotesGuestsFollowTheChildrensViewingLimits' => 'Tout le monde vote. Les invités respectent les limites de visualisation des enfants.',
			'kidsUi.labelContinue' => 'Continuer',
			'kidsUi.labelFunny' => 'Drôle',
			'kidsUi.labelMagic' => 'Magie',
			'kidsUi.labelAdventure' => 'Aventure',
			'kidsUi.labelAnimals' => 'Animaux',
			'kidsUi.labelSleepy' => 'Somnolent',
			'kidsUi.labelAnyLength' => 'N\'importe quelle longueur',
			'kidsUi.labelUpTo30Min' => 'Jusqu\'à 30 minutes',
			'kidsUi.labelUpTo1Hour' => 'Jusqu\'à 1 heure',
			'kidsUi.labelFullMovie' => 'Film complet',
			'kidsUi.labelSkipAndSurpriseUs' => 'Sautez et surprenez-nous',
			'kidsUi.labelFindMovies' => 'Rechercher des films',
			'kidsUi.labelPickForUs' => 'Choisissez pour nous',
			'kidsUi.labelAllMatchingMoviesAreAlreadyHere' => 'Tous les films correspondants sont déjà là.',
			'kidsUi.labelChooseAnotherMovie' => 'Choisissez un autre film',
			'kidsUi.labelNoMatchesYetTryAnotherMoodOrLength' => 'Aucun match pour l\'instant. Essayez une autre ambiance ou durée.',
			'kidsUi.labelStartVoting' => 'Commencez à voter',
			'kidsUi.labelPickForMe' => 'Choisissez pour moi',
			'kidsUi.labelBrowseAll' => 'Parcourir tout',
			'kidsUi.labelReplaceLast' => 'Remplacer en dernier',
			'kidsUi.labelAddMovie' => 'Ajouter un film',
			'kidsUi.labelChooseYourMovie' => 'Choisissez votre film',
			'kidsUi.label01Or2Points' => '0, 1 ou 2 points',
			'kidsUi.labelStillTiedARandomDrawPickedThisMovie' => 'Toujours à égalité ! Un tirage au sort a sélectionné ce film.',
			'kidsUi.labelStartMovie' => 'Démarrer le film',
			'kidsUi.labelHideResults' => 'Masquer les résultats',
			'kidsUi.labelSeeResults' => 'Voir les résultats',
			'kidsUi.labelVoteAgain' => 'Votez à nouveau',
			'kidsUi.labelMoviesYouStartHereWillAppearOnThis' => 'Les films que vous démarrez ici apparaîtront sur cette étagère.',
			'kidsUi.labelCouldNotSaveYourCinema' => 'Impossible de sauvegarder votre cinéma.',
			'kidsUi.labelDidYouEnjoyIt' => 'Avez-vous apprécié ?',
			'kidsUi.labelLovedIt' => 'J\'ai adoré',
			'kidsUi.labelItWasGood' => 'C\'était bien',
			'kidsUi.labelNotForMe' => 'Pas pour moi',
			'kidsUi.labelCouldNotSaveYourRating' => 'Impossible d\'enregistrer votre note.',
			'kidsUi.labelMovieNight' => 'Soirée cinéma',
			'kidsUi.labelWhosWatching' => 'Qui regarde ?',
			'kidsUi.labelWhatsTheMood' => 'Quelle est l’ambiance ?',
			'kidsUi.labelChooseAMoodAndALength' => 'Choisissez une ambiance et une durée.',
			'kidsUi.labelTonightsNominees' => 'Les nominés de ce soir',
			'kidsUi.labelChooseAMovieOrBrowseAll' => 'Choisissez un film ou parcourez-le tous.',
			'kidsUi.labelChooseAPosterToReplaceIt' => 'Choisissez une affiche pour la remplacer.',
			'kidsUi.labelYourVotesArePrivate' => 'Vos votes sont privés.',
			'kidsUi.labelReady' => 'Prêt',
			'kidsUi.labelItsATie' => 'C\'est une égalité !',
			'kidsUi.labelRateTheFinalistsAgainAnotherTieGoesTo' => 'Évaluez à nouveau les finalistes. Une autre égalité revient à un tirage au sort.',
			'kidsUi.labelFinalVote' => 'Vote final',
			'kidsUi.labelStillTied' => 'Toujours à égalité !',
			'kidsUi.labelLetTheWheelDecide' => 'Laissez la roue décider.',
			'kidsUi.labelTonightsMovie' => 'Le film de ce soir',
			'kidsUi.labelTonightsWinner' => 'Le gagnant de ce soir !',
			'kidsUi.labelChosenByDraw' => 'Choisi par tirage au sort',
			'kidsUi.labelChooseAMovieToRateIt' => 'Choisissez un film pour le noter.',
			'kidsUi.labelYourCinema' => 'Votre cinéma',
			'kidsUi.labelRememberedForYourNextMovieNight' => 'À retenir pour votre prochaine soirée cinéma.',
			'kidsUi.labelNoIntro' => 'Pas d\'introduction',
			'kidsUi.labelOriginal' => 'Originale',
			'kidsUi.labelLagoon' => 'Lagon',
			'kidsUi.labelPeach' => 'Pêche',
			'kidsUi.labelLilac' => 'Lilas',
			'kidsUi.labelSailor' => 'Marin',
			'kidsUi.labelExplorer' => 'Explorateur',
			'kidsUi.labelBest' => 'Meilleur',
			'kidsUi.labelMovies' => 'Films',
			'kidsUi.labelLibraryUnavailable' => 'Bibliothèque indisponible',
			'kidsUi.labelNoMorePermittedEpisodesAvailable' => 'Plus d\'épisodes autorisés disponibles',
			'kidsUi.labelWholeSeason' => 'Toute la saison',
			'kidsUi.labelSaveSelection' => 'Enregistrer la sélection',
			'kidsUi.labelCouldNotLoadEpisodesTryAgain' => 'Impossible de charger les épisodes. Essayer à nouveau.',
			'kidsUi.labelNoMoviesFitThisTripTryMoreTime' => 'Aucun film ne correspond à ce voyage. Essayez plus de temps ou d\'espace libre.',
			'kidsUi.labelSelected' => 'Sélectionné',
			'kidsUi.labelDownloaded' => 'Téléchargé',
			'kidsUi.labelSmallest' => 'Le plus petit',
			'kidsUi.labelPackForMyTrip' => 'Pack pour mon voyage',
			'kidsUi.labelPickYourTripLengthAndFilePreferencePack' => 'Choisissez la durée de votre voyage et vos préférences de fichier. Pack pour mon voyage remplace la sélection par des films adaptés. La qualité dépend des versions disponibles.',
			'kidsUi.labelSearchTitles' => 'Rechercher des titres',
			'kidsUi.labelJumpToLetter' => 'Aller à la lettre',
			'kidsUi.labelAll' => 'Tout',
			'kidsUi.labelShows' => 'Séries TV',
			'kidsUi.labelNoTitlesHereYet' => 'Pas de titres ici pour l\'instant',
			'kidsUi.labelCouldNotCancelDownload' => 'Impossible d\'annuler le téléchargement',
			'kidsUi.labelShow' => 'Série TV',
			'kidsUi.labelContinueWatching' => 'Continuer à regarder',
			'kidsUi.labelShortAdventures' => 'De courtes aventures',
			'kidsUi.labelMiniMovies' => 'Mini-films',
			'kidsUi.labelSomethingNew' => 'Quelque chose de nouveau',
			'kidsUi.labelFindMoreShows' => 'Trouver plus de spectacles',
			'kidsUi.labelResume' => 'Reprendre',
			'kidsUi.labelPlay' => 'Lire',
			'kidsUi.labelStartWatching' => 'Commencez à regarder',
			'kidsUi.labelPreviousTitle' => 'Titre précédent',
			'kidsUi.labelNextTitle' => 'Titre suivant',
			'kidsUi.labelDetails' => 'Détails',
			'kidsUi.labelRemoveFavourite' => 'Supprimer le favori',
			'kidsUi.labelAddFavourite' => 'Ajouter un favori',
			'kidsUi.labelRemoveFromWatchLater' => 'Supprimer de la liste Watch plus tard',
			'kidsUi.labelAddToWatchLater' => 'Ajouter à Regarder plus tard',
			'kidsUi.labelPlayAgain' => 'Rejouer',
			'kidsUi.labelMoreEpisodes' => 'Plus d\'épisodes',
			'kidsUi.labelJustOneEpisode' => 'Juste un épisode',
			'kidsUi.labelFinishAMovieOrEpisodeAndItWill' => 'Terminez un film ou un épisode et il apparaîtra ici.',
			'kidsUi.labelYourFinishedStoriesArentAvailableRightNow' => 'Vos histoires terminées ne sont pas disponibles pour le moment.',
			'kidsUi.labelChooseYourFirstStoryForThisCollection' => 'Choisissez votre première histoire pour cette collection.',
			'kidsUi.labelNoStoriesFitThisTimeTryALonger' => 'Aucune histoire ne convient cette fois. Essayez un choix plus long.',
			'kidsUi.labelPickAnotherStory' => 'Choisissez une autre histoire',
			'kidsUi.labelAddTitles' => 'Ajouter des titres',
			'kidsUi.labelKidsRadio' => 'Radio pour enfants',
			'kidsUi.labelMyFavourites' => 'Mes favoris',
			'kidsUi.labelSomeStoriesAreUnavailable' => 'Certaines histoires ne sont pas disponibles',
			'kidsUi.labelSeeAll' => 'Voir tout',
			'kidsUi.labelMyCollections' => 'Mes collections',
			'kidsUi.labelEditCollections' => 'Modifier les collections',
			'kidsUi.labelPrepareForTravelParentPin' => 'Préparer le voyage · Code PIN parent',
			'kidsUi.labelWaitingForAnAvailableCopy' => 'En attente d\'une copie disponible',
			'kidsUi.labelWaitingForTheHostToPickAMovie' => 'En attendant que l\'hôte choisisse un film',
			'kidsUi.labelThemeColour' => 'Couleur du thème',
			'kidsUi.labelDefault' => 'Par défaut',
			'kidsUi.labelSaved' => 'Enregistré',
			'kidsUi.labelCouldNotPlayThisTrack' => 'Impossible de lire ce morceau.',
			'kidsUi.labelNoApprovedTracksAvailableRightNow' => 'Aucune piste approuvée disponible pour le moment.',
			'kidsUi.labelSleepTimer' => 'Minuterie de mise en veille',
			'kidsUi.labelMusicAndStoriesPickedByAParent' => 'Musique et histoires choisies par un parent',
			'kidsUi.labelTravelMyDownloads' => 'Voyages • Mes téléchargements',
			'kidsUi.labelWaitingForAParent' => 'En attendant un parent',
			'kidsUi.labelAskAParent' => 'Demandez à un parent',
			'kidsUi.labelHomeStyle' => 'Style de maison',
			'kidsUi.labelAuto' => 'Automatique',
			'kidsUi.labelKids' => 'Enfants',
			'kidsUi.labelOlderKids' => 'Enfants plus âgés',
			'kidsUi.labelMyCompanion' => 'Mon compagnon',
			'kidsUi.labelReadFocusedTitlesAloud' => 'Lire à haute voix des titres ciblés',
			'kidsUi.labelHomeAvatarAccessory' => 'Accessoire avatar maison',
			'kidsUi.labelOutfit' => 'Tenue',
			'kidsUi.labelColour' => 'Couleur',
			'kidsUi.labelFamilyIntelligence' => 'Renseignement familial',
			'kidsUi.labelCheckAgeRatingsReviewTitlesAndSetContent' => 'Vérifiez les catégories d\'âge, examinez les titres et définissez les limites de contenu',
			'kidsUi.labelSensitiveContent' => 'Contenu sensible',
			'kidsUi.labelHidesMatchesInEnglishDescriptionsGenresAndAdvisories' => 'Masque les correspondances dans les descriptions, genres et avis en anglais. Des étiquettes manquantes ou incomplètes peuvent manquer des scènes.',
			'kidsUi.labelTravelDownloadAllowance' => 'Indemnité de téléchargement de voyage',
			'kidsUi.labelUsesReportedMediaSizesExistingDownloadsAreKept' => 'Utilise les tailles de support signalées. Les téléchargements existants sont conservés.',
			'kidsUi.labelNoLimit' => 'Aucune limite',
			'kidsUi.labelPlayTheNextEpisodeAutomatically' => 'Lire automatiquement l\'épisode suivant',
			'kidsUi.labelAlwaysOffInTheLast30MinutesBefore' => 'Toujours éteint dans les 30 dernières minutes avant le coucher.',
			'kidsUi.labelOnlyStartMoviesThatFitBeforeBedtime' => 'Ne démarrez les films qui vous conviennent qu\'avant le coucher',
			'kidsUi.labelUsesTheFullRuntimeMoviesWithoutARuntime' => 'Utilise le runtime complet. Les films sans durée d\'exécution doivent être désactivés.',
			'kidsUi.labelSaturdayAndSunday' => 'Samedi et dimanche',
			'kidsUi.labelUseDailyLimit' => 'Utiliser la limite quotidienne',
			'kidsUi.labelLearningHours' => 'Heures d\'apprentissage',
			'kidsUi.labelOnlyTitlesMarkedByAParentInKids' => 'Seuls les titres marqués par un parent dans les profils Enfants peuvent être lus pendant ces heures. Sans aucun titre marqué, la lecture est bloquée.',
			'kidsUi.labelLearningStarts' => 'L\'apprentissage commence',
			'kidsUi.labelLearningEnds' => 'L\'apprentissage se termine',
			'kidsUi.labelLearning' => 'Apprentissage',
			'kidsUi.labelReviewOnThisDevice' => 'Avis sur cet appareil',
			'kidsUi.labelAllowOnePlaybackStart' => 'Autoriser un démarrage de lecture',
			'kidsUi.labelApproveThisEpisode' => 'Approuver cet épisode',
			'kidsUi.labelAlwaysApproveAgeAndLibraryRulesStillApply' => 'Toujours approuver • Les règles d\'âge et de bibliothèque s\'appliquent toujours',
			'kidsUi.labelDeny' => 'Refuser',
			'kidsUi.labelNoLibraryTitlesOnHomeOpenAMovie' => 'Aucun titre de bibliothèque sur Accueil. Ouvrez un film ou une émission et choisissez Profils enfants.',
			'kidsUi.labelAParentRatingCanFillAMissingRating' => 'Une note parentale peut combler une note manquante. Des règles plus strictes en matière d\'âge et de bibliothèque s\'appliquent toujours.',
			'kidsUi.labelParentMinimumAge' => 'Âge minimum des parents',
			'kidsUi.labelNotSet' => 'Non défini',
			'kidsUi.labelNotAssessed' => 'Non évalué',
			'kidsUi.labelBlockThisTitle' => 'Bloquer ce titre',
			'kidsUi.labelConflictingTitleIdsCheckYourServerMatch' => 'ID de titre en conflit · vérifiez la correspondance de votre serveur',
			'kidsUi.labelBlocked' => 'Bloqué',
			'kidsUi.labelFamilyGuide' => 'Guide famille',
			'kidsUi.labelMovieNightCinemaIntro' => 'Introduction au cinéma pour la soirée cinéma',
			'kidsUi.labelShowTheTheatreWhileTheMovieLoads' => 'Montrez le cinéma pendant le chargement du film.',
			'kidsUi.labelWorldsLibraryCheck' => 'Vérification de la bibliothèque du monde',
			'kidsUi.labelAllAvailableLibrariesLoaded' => 'Toutes les bibliothèques disponibles chargées.',
			'kidsUi.labelCheckUsUkAndGermanCertificationsThroughTmdb' => 'Vérifiez les certifications américaines, britanniques et allemandes via TMDB et recherchez des indices de contenu dans les descriptions Cinemeta. Vérifie les identifiants de titre de partage, pas les détails des enfants. Les avis sont enregistrés sur cet appareil.',
			'kidsUi.labelCheckMoviesAndShowsOnHome' => 'Vérifier des films et des émissions sur la page d\'accueil',
			'kidsUi.labelCheckThisTitle' => 'Vérifiez ce titre',
			'kidsUi.labelOnlyVerifiedTitles' => 'Uniquement les titres vérifiés',
			'kidsUi.labelHideUncheckedTitlesAndConflictingRatingsUntilReviewed' => 'Masquez les titres non cochés et les notes contradictoires jusqu\'à leur révision. Un âge connu est requis.',
			'kidsUi.labelContentLimits' => 'Limites de contenu',
			'kidsUi.labelMaximumIntensityAllowed' => 'Intensité maximale autorisée',
			'kidsUi.labelUsesYourAssessmentsAndEnglishMetadataCluesUnlabelled' => 'Utilise vos évaluations et les indices de métadonnées en anglais. Des scènes sans étiquette peuvent être manquées.',
			'kidsUi.labelNeedsReview' => 'Besoin d\'un examen',
			'kidsUi.labelCheckedTitles' => 'Titres vérifiés',
			'kidsUi.labelPyjamas' => 'Pyjamas',
			'kidsUi.labelGoodnight' => 'Bonne nuit',
			'kidsUi.labelFinishThisEpisode' => 'Terminez cet épisode',
			'kidsUi.labelRemoveFromKidsRadio' => 'Supprimer de la radio pour enfants',
			'kidsUi.labelAddToKidsRadioRatingAndLibraryRules' => 'Ajouter à Kids Radio • Les règles de classification et de bibliothèque s\'appliquent',
			'kidsUi.labelRemoveFromAskAParent' => 'Supprimer de Demander à un parent',
			'kidsUi.labelShowTitleInAskAParent' => 'Afficher le titre dans Demander à un parent',
			'kidsUi.labelRemoveFromLearningHours' => 'Supprimer des heures d\'apprentissage',
			'kidsUi.labelAllowDuringLearningHours' => 'Autoriser pendant les heures d\'apprentissage',
			'kidsUi.labelRemoveFromParentPicks' => 'Supprimer des sélections parentales',
			'kidsUi.labelSendToParentPicks' => 'Envoyer aux parents les choix',
			'kidsUi.labelUnhide' => 'Afficher',
			'kidsUi.labelHide' => 'Masquer',
			'kidsUi.labelRemoveApproval' => 'Supprimer l\'approbation',
			'kidsUi.labelApprove' => 'Approuver',
			'kidsUi.labelApproveForAllLinkedKids' => 'Approuver pour tous les enfants liés',
			'kidsUi.labelParentPicks' => 'Choix des parents',
			'kidsUi.labelSpace' => 'Espace',
			'kidsUi.labelBecauseYouLove' => 'Parce que tu aimes…',
			'kidsUi.labelNewAdventures' => 'Nouvelles aventures',
			'kidsUi.labelCosyStories' => 'Des histoires douillettes',
			'kidsUi.labelMadeForYou' => 'Fait pour vous',
			'kidsUi.labelFastFun' => 'Rapide et amusant',
			'kidsUi.labelHeroes' => 'Héros',
			'kidsUi.labelFairyTales' => 'Contes de fées',
			'kidsUi.labelSingAlong' => 'Chantez avec vous',
			'kidsUi.labelRobots' => 'Robots',
			'kidsUi.labelDragons' => 'Dragons',
			'kidsUi.labelMysteries' => 'Mystères',
			'kidsUi.labelSports' => 'Sport',
			'kidsUi.labelPirates' => 'Pirates',
			'kidsUi.labelBedtime' => 'L\'heure du coucher',
			'kidsUi.labelTogether' => 'Ensemble',
			'kidsUi.labelCrown' => 'Couronne',
			'kidsUi.labelFlower' => 'Fleur',
			'kidsUi.labelStar' => 'Étoile',
			'kidsUi.labelHeadphones' => 'Écouteurs',
			'kidsUi.labelNone' => 'Aucun',
			'kidsUi.labelFox' => 'Renard',
			'kidsUi.labelBear' => 'Ours',
			'kidsUi.labelOwl' => 'Chouette',
			'kidsUi.labelPanda' => 'Panda',
			'kidsUi.labelCat' => 'Chat',
			'kidsUi.labelDog' => 'Chien',
			'kidsUi.labelScaryScenes' => 'Scènes effrayantes',
			'kidsUi.labelViolence' => 'Violences',
			'kidsUi.labelStrongLanguage' => 'Langage fort',
			'kidsUi.labelMatureThemes' => 'Thèmes matures',
			'kidsUi.labelFlashingLights' => 'Feux clignotants',
			'kidsUi.labelIntenseScenes' => 'Scènes intenses',
			'kidsUi.labelSexualContent' => 'Contenu sexuel',
			'kidsUi.labelAlcoholAndDrugs' => 'Alcool et drogues',
			'kidsUi.labelMild' => 'Doux',
			'kidsUi.labelModerate' => 'Modéré',
			'kidsUi.labelStrong' => 'Fort',
			'kidsUi.labelWatchRequest' => 'Demande de visionnage',
			'kidsUi.labelIncludingShortEpisodes' => 'Y compris des épisodes courts',
			'kidsUi.labelSpaceUnknown' => 'Espace inconnu',
			'kidsUi.labelUnrated' => 'Non classé',
			'kidsUi.labelConnectTmdbInDiscoverForCertifications' => 'Connectez TMDB dans Discover pour les certifications.',
			'kidsUi.labelMovie' => 'Film',
			'kidsUi.welcomeName' => ({required Object name}) => 'Bienvenue, ${name}',
			'kidsUi.turnName' => ({required Object name}) => 'Le tour de ${name}',
			'kidsUi.passName' => ({required Object name}) => 'Passer au ${name}',
			'kidsUi.chooseDevice' => ({required Object name}) => 'Laissez ${name} choisir',
			'kidsUi.voteDevice' => ({required Object name}) => 'Votez sur ${name}',
			'kidsUi.seatCount' => ({required Object count}) => '${count} sièges sur 8 pourvus',
			'kidsUi.voterCount' => ({required Object number, required Object total}) => 'Électeur ${number} sur ${total}',
			'kidsUi.movieCount' => ({required Object number, required Object total}) => '${number} sur ${total}',
			'kidsUi.pointTotal' => ({required Object score}) => '${score} points',
			'kidsUi.availableTime' => ({required Object count}) => '${count} minutes disponibles',
			'kidsUi.minutesShort' => ({required Object count}) => '${count} minutes',
			'kidsUi.minutesLeft' => ({required Object count}) => '${count} minutes restantes',
			'kidsUi.hoursShort' => ({required Object count}) => '${count} heures',
			'kidsUi.cinemaName' => ({required Object name}) => 'Cinéma : ${name}',
			'kidsUi.becauseTitle' => ({required Object name}) => 'Parce que tu as regardé ${name}',
			'kidsUi.addCollection' => ({required Object name}) => 'Ajouter à ${name}',
			'kidsUi.removeCollection' => ({required Object name}) => 'Supprimer du ${name}',
			'kidsUi.travelTitle' => ({required Object count}) => 'Télécharger sélectionné (${count})',
			'kidsUi.travelQueue' => ({required Object count}) => '${count} en file d\'attente',
			'kidsUi.travelMissing' => ({required Object count}) => '${count} non mis en file d\'attente. Vérifiez les paramètres de connexion, de stockage et de téléchargement.',
			'kidsUi.spaceFree' => ({required Object size}) => '${size} disponible',
			'kidsUi.spaceSelected' => ({required Object size}) => '${size} sélectionnés',
			'kidsUi.checkingTitles' => ({required Object number, required Object total}) => 'Vérification de ${number} sur ${total}',
			'kidsUi.checkedTitles' => ({required Object count}) => '${count} vérifié',
			'kidsUi.failedTitles' => ({required Object count}) => '${count} indisponible',
			'kidsUi.cannotOpen' => ({required Object name}) => 'Impossible d\'ouvrir le ${name}.',
			'kidsUi.serverRating' => ({required Object name}) => 'Serveur : ${name}',
			'kidsUi.parentRating' => ({required Object name}) => 'Parent : ${name}',
			'kidsUi.contentClues' => ({required Object name}) => 'Indices Cinemeta : ${name}',
			'kidsUi.titlesLoaded' => ({required Object count}) => '${count} titres chargés',
			'kidsUi.continueShow' => ({required Object season, required Object episode}) => 'Continuer S${season} E${episode}',
			'kidsUi.episodeNumber' => ({required Object episode}) => 'E${episode}',
			'kidsUi.seasonEpisode' => ({required Object season, required Object episode}) => 'S${season} E${episode}',
			'kidsUi.labelEmotionalDistress' => 'Détresse émotionnelle',
			'kidsUi.labelRooftops' => 'Toits',
			'kidsUi.labelMoonrise' => 'Lever de lune',
			'kidsUi.labelSunlitCoast' => 'Côte ensoleillée',
			'kidsUi.labelAfterglow' => 'Rémanence',
			_ => null,
		};
	}
}
