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
class TranslationsPl extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsPl({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.pl,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <pl>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	late final TranslationsPl _root = this; // ignore: unused_field

	@override 
	TranslationsPl $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsPl(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$tonight$pl tonight = _Translations$tonight$pl._(_root);
	@override late final _Translations$mobileLibrary$pl mobileLibrary = _Translations$mobileLibrary$pl._(_root);
	@override late final _Translations$profileStartup$pl profileStartup = _Translations$profileStartup$pl._(_root);
	@override late final _Translations$subtitleUpload$pl subtitleUpload = _Translations$subtitleUpload$pl._(_root);
	@override late final _Translations$personSpotlight$pl personSpotlight = _Translations$personSpotlight$pl._(_root);
	@override late final _Translations$detailExtras$pl detailExtras = _Translations$detailExtras$pl._(_root);
	@override late final _Translations$favoriteAvailability$pl favoriteAvailability = _Translations$favoriteAvailability$pl._(_root);
	@override late final _Translations$mobileUi$pl mobileUi = _Translations$mobileUi$pl._(_root);
	@override late final _Translations$family$pl family = _Translations$family$pl._(_root);
	@override late final _Translations$posterDetails$pl posterDetails = _Translations$posterDetails$pl._(_root);
	@override late final _Translations$libraryPolish$pl libraryPolish = _Translations$libraryPolish$pl._(_root);
	@override late final _Translations$showSchedule$pl showSchedule = _Translations$showSchedule$pl._(_root);
	@override late final _Translations$awardsCatalog$pl awardsCatalog = _Translations$awardsCatalog$pl._(_root);
	@override late final _Translations$searchDiscovery$pl searchDiscovery = _Translations$searchDiscovery$pl._(_root);
	@override late final _Translations$lurokaPlayerDesign$pl lurokaPlayerDesign = _Translations$lurokaPlayerDesign$pl._(_root);
	@override late final _Translations$lurokaWorkspace$pl lurokaWorkspace = _Translations$lurokaWorkspace$pl._(_root);
	@override late final _Translations$mobileFixes$pl mobileFixes = _Translations$mobileFixes$pl._(_root);
	@override late final _Translations$downloadsRedesign$pl downloadsRedesign = _Translations$downloadsRedesign$pl._(_root);
	@override late final _Translations$kidsShelf$pl kidsShelf = _Translations$kidsShelf$pl._(_root);
	@override late final _Translations$kidsHome$pl kidsHome = _Translations$kidsHome$pl._(_root);
	@override late final _Translations$tvSettingsV2$pl tvSettingsV2 = _Translations$tvSettingsV2$pl._(_root);
	@override late final _Translations$settingsRedesign$pl settingsRedesign = _Translations$settingsRedesign$pl._(_root);
	@override late final _Translations$onboarding$pl onboarding = _Translations$onboarding$pl._(_root);
	@override late final _Translations$household$pl household = _Translations$household$pl._(_root);
	@override late final _Translations$detailComposition$pl detailComposition = _Translations$detailComposition$pl._(_root);
	@override late final _Translations$kids$pl kids = _Translations$kids$pl._(_root);
	@override late final _Translations$lurokaDiscovery$pl lurokaDiscovery = _Translations$lurokaDiscovery$pl._(_root);
	@override late final _Translations$app$pl app = _Translations$app$pl._(_root);
	@override late final _Translations$appIcon$pl appIcon = _Translations$appIcon$pl._(_root);
	@override late final _Translations$auth$pl auth = _Translations$auth$pl._(_root);
	@override late final _Translations$common$pl common = _Translations$common$pl._(_root);
	@override late final _Translations$tvHints$pl tvHints = _Translations$tvHints$pl._(_root);
	@override late final _Translations$screens$pl screens = _Translations$screens$pl._(_root);
	@override late final _Translations$mediaExtras$pl mediaExtras = _Translations$mediaExtras$pl._(_root);
	@override late final _Translations$update$pl update = _Translations$update$pl._(_root);
	@override late final _Translations$supporter$pl supporter = _Translations$supporter$pl._(_root);
	@override late final _Translations$settings$pl settings = _Translations$settings$pl._(_root);
	@override late final _Translations$themeEditor$pl themeEditor = _Translations$themeEditor$pl._(_root);
	@override late final _Translations$seriesBrowser$pl seriesBrowser = _Translations$seriesBrowser$pl._(_root);
	@override late final _Translations$titlePage$pl titlePage = _Translations$titlePage$pl._(_root);
	@override late final _Translations$tvMenus$pl tvMenus = _Translations$tvMenus$pl._(_root);
	@override late final _Translations$lurokaPlayer$pl lurokaPlayer = _Translations$lurokaPlayer$pl._(_root);
	@override late final _Translations$lurokaSettings$pl lurokaSettings = _Translations$lurokaSettings$pl._(_root);
	@override late final _Translations$playerChrome$pl playerChrome = _Translations$playerChrome$pl._(_root);
	@override late final _Translations$tvLayout$pl tvLayout = _Translations$tvLayout$pl._(_root);
	@override late final _Translations$studios$pl studios = _Translations$studios$pl._(_root);
	@override late final _Translations$dashboard$pl dashboard = _Translations$dashboard$pl._(_root);
	@override late final _Translations$lurokaCatalog$pl lurokaCatalog = _Translations$lurokaCatalog$pl._(_root);
	@override late final _Translations$referenceDetails$pl referenceDetails = _Translations$referenceDetails$pl._(_root);
	@override late final _Translations$lurokaThemes$pl lurokaThemes = _Translations$lurokaThemes$pl._(_root);
	@override late final _Translations$customPerformance$pl customPerformance = _Translations$customPerformance$pl._(_root);
	@override late final _Translations$homeLayout$pl homeLayout = _Translations$homeLayout$pl._(_root);
	@override late final _Translations$screenTime$pl screenTime = _Translations$screenTime$pl._(_root);
	@override late final _Translations$activityStats$pl activityStats = _Translations$activityStats$pl._(_root);
	@override late final _Translations$search$pl search = _Translations$search$pl._(_root);
	@override late final _Translations$hotkeys$pl hotkeys = _Translations$hotkeys$pl._(_root);
	@override late final _Translations$fileInfo$pl fileInfo = _Translations$fileInfo$pl._(_root);
	@override late final _Translations$mediaMenu$pl mediaMenu = _Translations$mediaMenu$pl._(_root);
	@override late final _Translations$rateSheet$pl rateSheet = _Translations$rateSheet$pl._(_root);
	@override late final _Translations$accessibility$pl accessibility = _Translations$accessibility$pl._(_root);
	@override late final _Translations$tooltips$pl tooltips = _Translations$tooltips$pl._(_root);
	@override late final _Translations$audioTracks$pl audioTracks = _Translations$audioTracks$pl._(_root);
	@override late final _Translations$videoControls$pl videoControls = _Translations$videoControls$pl._(_root);
	@override late final _Translations$messages$pl messages = _Translations$messages$pl._(_root);
	@override late final _Translations$sourceLibraries$pl sourceLibraries = _Translations$sourceLibraries$pl._(_root);
	@override late final _Translations$subtitlingStyling$pl subtitlingStyling = _Translations$subtitlingStyling$pl._(_root);
	@override late final _Translations$mpvConfig$pl mpvConfig = _Translations$mpvConfig$pl._(_root);
	@override late final _Translations$dialog$pl dialog = _Translations$dialog$pl._(_root);
	@override late final _Translations$profiles$pl profiles = _Translations$profiles$pl._(_root);
	@override late final _Translations$connections$pl connections = _Translations$connections$pl._(_root);
	@override late final _Translations$serversAccounts$pl serversAccounts = _Translations$serversAccounts$pl._(_root);
	@override late final _Translations$accountPreferences$pl accountPreferences = _Translations$accountPreferences$pl._(_root);
	@override late final _Translations$discover$pl discover = _Translations$discover$pl._(_root);
	@override late final _Translations$errors$pl errors = _Translations$errors$pl._(_root);
	@override late final _Translations$libraries$pl libraries = _Translations$libraries$pl._(_root);
	@override late final _Translations$about$pl about = _Translations$about$pl._(_root);
	@override late final _Translations$serverSelection$pl serverSelection = _Translations$serverSelection$pl._(_root);
	@override late final _Translations$hubDetail$pl hubDetail = _Translations$hubDetail$pl._(_root);
	@override late final _Translations$logs$pl logs = _Translations$logs$pl._(_root);
	@override late final _Translations$startup$pl startup = _Translations$startup$pl._(_root);
	@override late final _Translations$licenses$pl licenses = _Translations$licenses$pl._(_root);
	@override late final _Translations$navigation$pl navigation = _Translations$navigation$pl._(_root);
	@override late final _Translations$explore$pl explore = _Translations$explore$pl._(_root);
	@override late final _Translations$liveTv$pl liveTv = _Translations$liveTv$pl._(_root);
	@override late final _Translations$collections$pl collections = _Translations$collections$pl._(_root);
	@override late final _Translations$playlists$pl playlists = _Translations$playlists$pl._(_root);
	@override late final _Translations$music$pl music = _Translations$music$pl._(_root);
	@override late final _Translations$watchTogether$pl watchTogether = _Translations$watchTogether$pl._(_root);
	@override late final _Translations$downloads$pl downloads = _Translations$downloads$pl._(_root);
	@override late final _Translations$shaders$pl shaders = _Translations$shaders$pl._(_root);
	@override late final _Translations$companionRemote$pl companionRemote = _Translations$companionRemote$pl._(_root);
	@override late final _Translations$videoSettings$pl videoSettings = _Translations$videoSettings$pl._(_root);
	@override late final _Translations$performanceOverlay$pl performanceOverlay = _Translations$performanceOverlay$pl._(_root);
	@override late final _Translations$externalPlayer$pl externalPlayer = _Translations$externalPlayer$pl._(_root);
	@override late final _Translations$metadataEdit$pl metadataEdit = _Translations$metadataEdit$pl._(_root);
	@override late final _Translations$matchScreen$pl matchScreen = _Translations$matchScreen$pl._(_root);
	@override late final _Translations$serverTasks$pl serverTasks = _Translations$serverTasks$pl._(_root);
	@override late final _Translations$trakt$pl trakt = _Translations$trakt$pl._(_root);
	@override late final _Translations$mdblistShelves$pl mdblistShelves = _Translations$mdblistShelves$pl._(_root);
	@override late final _Translations$seerr$pl seerr = _Translations$seerr$pl._(_root);
	@override late final _Translations$services$pl services = _Translations$services$pl._(_root);
	@override late final _Translations$offlineRecovery$pl offlineRecovery = _Translations$offlineRecovery$pl._(_root);
	@override late final _Translations$releaseUpdates$pl releaseUpdates = _Translations$releaseUpdates$pl._(_root);
	@override late final _Translations$profileIntegrations$pl profileIntegrations = _Translations$profileIntegrations$pl._(_root);
	@override late final _Translations$profileSetupGuide$pl profileSetupGuide = _Translations$profileSetupGuide$pl._(_root);
	@override late final _Translations$animeFavorites$pl animeFavorites = _Translations$animeFavorites$pl._(_root);
	@override late final _Translations$addServer$pl addServer = _Translations$addServer$pl._(_root);
	@override late final _Translations$showDetailLayout$pl showDetailLayout = _Translations$showDetailLayout$pl._(_root);
	@override late final _Translations$tvEdgeMenu$pl tvEdgeMenu = _Translations$tvEdgeMenu$pl._(_root);
	@override late final _Translations$iconStyles$pl iconStyles = _Translations$iconStyles$pl._(_root);
	@override late final _Translations$episodeDetails$pl episodeDetails = _Translations$episodeDetails$pl._(_root);
	@override late final _Translations$kidsUi$pl kidsUi = _Translations$kidsUi$pl._(_root);
}

// Path: tonight
class _Translations$tonight$pl extends Translations$tonight$en {
	_Translations$tonight$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Co obejrzymy dziś wieczorem?';
	@override String get shortcut => 'Do trzech nieoglądanych filmów z Twoich bibliotek.';
	@override String get length => 'Dostępny czas';
	@override String get anyLength => 'Dowolny czas trwania';
	@override String minutes({required Object value}) => '${value} min';
	@override String upTo({required Object value}) => 'Do ${value}';
	@override String get genres => 'Gatunki';
	@override String get anyGenre => 'Dowolny gatunek';
	@override String get matchAnyGenre => 'Film może pasować do dowolnego z wybranych gatunków.';
	@override String get noGenres => 'Wybrane biblioteki nie zawierają listy gatunków.';
	@override String get genreFailed => 'Nie udało się wczytać gatunków. Zamknij menu i spróbuj ponownie.';
	@override String get animation => 'Animacja';
	@override String get includeAnimation => 'Uwzględnij animacje';
	@override String get noAnimation => 'Bez animacji';
	@override String get animationOnly => 'Tylko animacje';
	@override String get shortlist => 'Wybór na dziś wieczór';
	@override String get more => 'Pokaż trzy kolejne';
	@override String get newSample => 'Szukaj dalej';
	@override String get noMore => 'Brak dalszych wyników';
	@override String get noMatches => 'Brak pasujących nieoglądanych filmów. Zmień gatunki lub wybierz więcej czasu.';
	@override String get noSampleMatches => 'W tej próbce nie ma wyników. Zmień filtry lub poszukaj dalej.';
	@override String get unavailable => 'Te propozycje nie są już dostępne dla tego profilu.';
	@override String timeToSpare({required Object duration}) => 'Pozostanie ${duration}';
	@override String get details => 'Szczegóły';
	@override String get swap => 'Zamień ten film';
}

// Path: mobileLibrary
class _Translations$mobileLibrary$pl extends Translations$mobileLibrary$en {
	_Translations$mobileLibrary$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get pickerSubtitle => 'Wybierz kolekcję do odkrycia';
	@override String get searchLibraries => 'Przeszukaj biblioteki';
	@override String get noLibraries => 'Brak pasujących bibliotek';
	@override String get ascending => 'Rosnąco';
	@override String get descending => 'Malejąco';
	@override String get sort => 'Sortuj';
	@override String unwatchedCount({required Object count}) => '${count} nieobejrzane odcinki';
	@override String get latestEpisode => 'Najnowszy odcinek';
}

// Path: profileStartup
class _Translations$profileStartup$pl extends Translations$profileStartup$en {
	_Translations$profileStartup$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get autoLogin => 'Otwórz ostatnio używany profil';
	@override String get autoLoginHint => 'Automatycznie otwieraj ostatni profil, jeśli nie wymaga on PIN.';
	@override String get allowKidsExit => 'Zezwalaj na wyjście z profilu dziecięcego bez PIN-u rodzica';
	@override String get allowKidsExitHint => 'Dziecko może przejść do innego profilu bez PIN-u rodzica. PIN-y profili nadal obowiązują.';
	@override String get chooseKidsConnection => 'Wybierz inne konto lub serwer';
	@override String get chooseKidsConnectionHint => 'Po zapisaniu podłącz osobne konto lub wybierz połączenie z innego profilu.';
}

// Path: subtitleUpload
class _Translations$subtitleUpload$pl extends Translations$subtitleUpload$en {
	_Translations$subtitleUpload$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get fromPhone => 'Wyślij SRT z telefonu (QR)';
	@override String get deviceHint => 'W przypadku Emby napisy są zapisywane tylko na tym urządzeniu.';
	@override String get deviceSaved => 'Napisy zapisano na tym urządzeniu. Otwórz film ponownie i wybierz je w menu Napisy.';
	@override String get phoneFile => 'Wybierz plik SRT (do 5 MB).';
	@override String get phoneReceived => 'Telewizor odebrał plik. Sprawdź wynik na telewizorze.';
	@override String get phoneFailed => 'Nie udało się wysłać pliku. Sprawdź plik, połączenie Wi-Fi i kod QR na telewizorze.';
	@override String get chooseFile => 'Prześlij plik z napisami';
	@override String language({required Object name}) => 'Language: ${name}';
	@override String get localFile => 'Choose file';
	@override String get qrInstructions => 'Scan with your phone’s camera. Keep both devices on the same local network and choose an .srt file up to 5 MB.';
	@override String get qrExpired => 'This QR code has expired. Get a new code to try again.';
	@override String get qrNetworkError => 'Couldn’t open a transfer on this network. Check your TV’s connection and try again.';
	@override String get newQrCode => 'Get a new code';
	@override String get applied => 'Subtitle uploaded and selected.';
	@override String get notApplied => 'Subtitle uploaded, but couldn’t activate it yet. Check Subtitles after the server refreshes.';
	@override String get hint => 'Z tego urządzenia: SRT, ASS, SSA lub VTT, do 5 MB.';
	@override String get success => 'Napisy przesłane na serwer. Pojawi się, gdy serwer odświeży element.';
	@override String get failed => 'Nie udało się przesłać napisów. Sprawdź uprawnienia do plików i serwera.';
}

// Path: personSpotlight
class _Translations$personSpotlight$pl extends Translations$personSpotlight$en {
	_Translations$personSpotlight$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get inYourLibraries => 'w Waszych bibliotekach';
	@override String libraryTitles({required Object n}) => 'W twoich bibliotekach · Tytuły ${n}';
	@override String get readBiography => 'Przeczytaj biografię';
	@override String get newestFirst => 'Najpierw najnowsze';
	@override String get oldestFirst => 'Najpierw najstarszy';
	@override String get titleAscending => 'Tytuł A–Z';
	@override String get sortTitles => 'Sortuj filmografię';
	@override String unwatchedEpisodes({required Object n}) => '${n} nieobejrzane odcinki';
	@override String copies({required Object n}) => 'Kopie biblioteki ${n}';
	@override String versions({required Object n}) => 'Wersje pliku ${n}';
	@override String get retryTitles => 'Nie udało się wczytać wszystkich tytułów. Spróbuj ponownie';
}

// Path: detailExtras
class _Translations$detailExtras$pl extends Translations$detailExtras$en {
	_Translations$detailExtras$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get onlineVideos => 'Przyczepy i dodatki';
	@override String get reviews => 'Recenzje';
	@override String get readReview => 'Przeczytaj pełną recenzję';
	@override String directedBy({required Object name}) => 'Więcej wyreżyserowany przez ${name}';
	@override String get startingPlayback => 'Rozpoczynanie odtwarzania…';
	@override String get switchingPlayer => 'Zmiana odtwarzacza…';
	@override String get exitTrailer => 'Czy na pewno chcesz zamknąć zwiastun?';
	@override String get tryingAlternate => 'Próba odtworzenia innego filmu…';
	@override String get previewUnavailable => 'Nie można odtworzyć tego podglądu. Zamiast tego możesz otworzyć go w oryginalnej aplikacji.';
	@override String get openExternally => 'Otwórz oryginalne wideo';
}

// Path: favoriteAvailability
class _Translations$favoriteAvailability$pl extends Translations$favoriteAvailability$en {
	_Translations$favoriteAvailability$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String availableCount({required Object count}) => 'Nowo dostępne ulubione tytuły: ${count}';
	@override String get viewFavorites => 'Zobacz ulubione';
	@override String get available => 'Ten ulubiony tytuł jest już dostępny w wybranych bibliotekach.';
	@override String newEpisodes({required Object count}) => 'Nowe dostępne odcinki: ${count}';
}

// Path: mobileUi
class _Translations$mobileUi$pl extends Translations$mobileUi$en {
	_Translations$mobileUi$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get readMore => 'Przeczytaj więcej';
	@override String get readLess => 'Pokaż mniej';
	@override String get playbackTools => 'Opcje odtwarzania';
	@override String get streamingQuality => 'Jakość transmisji';
	@override String get fileVersions => 'Wersje plików';
	@override String get qualityAndVersions => 'Jakość przesyłania strumieniowego i wersje plików';
	@override String get hidePlaybackTools => 'Ukryj narzędzia odtwarzania';
	@override String remaining({required Object time}) => 'Pozostało ${time}';
	@override String endsAt({required Object time}) => 'Kończy się na ${time}';
	@override String get collection => 'Twoja kolekcja';
	@override String get nowPlaying => 'TERAZ GRA';
	@override String get popularLibrary => 'Popularne w Twojej bibliotece';
	@override String get weeklyLibrary => 'Trendy w Twojej bibliotece w tym tygodniu';
}

// Path: family
class _Translations$family$pl extends Translations$family$en {
	_Translations$family$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Profile i rodzina';
	@override String get yourPeople => 'Twoi ludzie';
	@override String get manageHint => 'Zarządzaj ludźmi, bezpieczeństwem dzieci i aktywnością przeglądania na tym urządzeniu.';
	@override String get people => 'Ludzie';
	@override String peopleCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n,
		one: 'Osoba ${n}',
		few: '${n} osoby',
		many: '${n} osób',
		other: '${n} osób',
	);
	@override String kidsCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n,
		one: 'Dziecko ${n}',
		few: '${n} dzieci',
		many: '${n} dzieci',
		other: '${n} dzieci',
	);
	@override String get you => 'Ty';
	@override String get adult => 'Dorosły';
	@override String get child => 'Dziecko';
	@override String get adultTeen => 'Dorosły lub nastolatek';
	@override String get adultHint => 'Własny profil, opcjonalny profil PIN i własne połączenia z serwerem.';
	@override String get childHint => 'Ograniczenia wiekowe, bezpieczne biblioteki i wygląd przyjazny dzieciom. PIN rodzica chroni te ustawienia.';
	@override String upToAge({required Object age}) => 'Do wieku ${age}';
	@override String get allAges => 'Wszystkie grupy wiekowe';
	@override String get switchProfile => 'Zmień profil';
	@override String get switchHint => 'Wybierz, kto ogląda. Zarządzanie osobą nie powoduje zmiany profili.';
	@override String get addPerson => 'Dodaj osobę';
	@override String get addChild => 'Dodaj dziecko';
	@override String get addHint => 'Utwórz profil osoby dorosłej, nastolatka lub dziecka na tym urządzeniu.';
	@override String get emptyPeople => 'Zrób miejsce dla wszystkich, którzy oglądają z Tobą.';
	@override String get emptyKids => 'Nie ma jeszcze profili dzieci. Dodaj dziecko, aby wybrać limity wiekowe i bezpieczne biblioteki.';
	@override String get safety => 'Dzieci i bezpieczeństwo';
	@override String get safetyHint => 'PIN rodzica, profile dzieci i ograniczenia wiekowe.';
	@override String get protection => 'Ochrona';
	@override String get kidsProfiles => 'Profile dzieci';
	@override String get backupHistory => 'Kopia zapasowa i historia';
	@override String get parentPinOn => 'PIN rodzica włączony';
	@override String get profilePin => 'PIN profilu';
	@override String get confirmParentPin => 'Potwierdź PIN rodzica';
	@override String get parentPinOff => 'PIN rodzica nie jest ustawiony';
	@override String get missingPin => 'Ustaw PIN rodzica, aby chronić te ustawienia.';
	@override String get hideScope => 'Ukryj aktywność dzieci przed Kontynuuj oglądanie w tym profilu Luroka. Nie zmienia to historii oglądania serwera współdzielonego.';
	@override String get localScope => 'Profile dzieci i ograniczenia są przechowywane na tym urządzeniu. Profile korzystające z tego samego konta serwera nadal udostępniają postęp oglądania na tym koncie.';
	@override String get clearHistoryConfirm => 'Zezwolić, aby tytuły oglądane przez dzieci ponownie pojawiały się w obszarze Kontynuuj oglądanie? Profile dzieci, ograniczenia, statystyki czasu oglądania i historia oglądania serwerów zostaną zachowane.';
	@override String get editRestrictions => 'Edytuj ograniczenia dla dzieci';
	@override String get activity => 'Przeglądanie aktywności';
	@override String namedActivity({required Object name}) => 'Aktywność przeglądania ${name}';
	@override String get thisProfile => 'Ten profil';
	@override String get activityScope => 'Czas odtwarzania zarejestrowany przez Luroka na tym urządzeniu dla aktywnego profilu. Są to statystyki, a nie limity przeglądania czy pełna historia serwera.';
	@override String get activityUnavailable => 'Aktywność przeglądania nie jest jeszcze dostępna dla tego profilu.';
	@override String get finished => 'Gotowe';
}

// Path: posterDetails
class _Translations$posterDetails$pl extends Translations$posterDetails$en {
	_Translations$posterDetails$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get showThemeMusic => 'Odtwórz muzykę tematyczną';
	@override String get showThemeMusicDescription => 'Odtwórz motyw filmu lub programu, gdy jego strona szczegółów jest otwarta, jeśli jest dostępna na serwerze.';
	@override String get catalogEpisodeInfo => 'Pokaż liczbę odcinków i czas trwania na kartach katalogowych';
	@override String get catalogEpisodeInfoDescription => 'Pokazuj liczbę odcinków i średni czas trwania na plakatach Odkryj.';
	@override String get title => 'Szczegóły plakatu';
	@override String get description => 'Pokaż tytuł, rok i ocenę IMDb pod plakatami w Studio, wyszukiwarce, Odkryj i bibliotekach. Brakujące oceny IMDb pozostają ukryte. Wyłącz dla plakatów zawierających wyłącznie grafikę.';
}

// Path: libraryPolish
class _Translations$libraryPolish$pl extends Translations$libraryPolish$en {
	_Translations$libraryPolish$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get compactTvNavigation => 'Kompaktowa nawigacja w bibliotece';
	@override String get compactTvNavigationDescription => 'Pokaż sekcje biblioteki i opcje przeglądania w wysuwanym menu, pozostawiając więcej miejsca na plakaty.';
	@override String get openLibraryMenu => 'Otwórz menu biblioteki';
	@override String get posterDetails => 'Szczegóły plakatu';
	@override String get showPosterDetails => 'Pokaż szczegóły plakatu · nazwa, rok i IMDb';
	@override String get hidePosterDetails => 'Ukryj szczegóły plakatu';
	@override String get overview => 'Przegląd';
	@override String get refreshing => 'Odświeżanie biblioteki…';
	@override String get serverCollections => 'Wszystkie kolekcje na tym serwerze';
	@override String get serverPlaylists => 'Wszystkie playlisty wideo na tym serwerze';
	@override String get libraryCollections => 'Zbiory w tej bibliotece';
	@override String get searchCollections => 'Przeszukaj kolekcje';
	@override String get searchPlaylists => 'Wyszukaj playlisty';
	@override String get searchHint => 'Szukaj według nazwy';
	@override String get titleAscending => 'Tytuł A–Z';
	@override String get titleDescending => 'Tytuł Z–A';
	@override String get clearFilters => 'Wyczyść filtry';
	@override String get playlistEmptyTitle => 'Twoje wieczory filmowe, w Twojej kolejności';
	@override String get playlistEmptyHint => 'Otwórz menu Więcej tytułu i wybierz opcję Dodaj do listy odtwarzania, aby utworzyć pierwszą listę odtwarzania.';
	@override String get noMatches => 'Brak pasujących nazw';
	@override String get indexing => 'Przeszukiwanie pełnego katalogu…';
}

// Path: showSchedule
class _Translations$showSchedule$pl extends Translations$showSchedule$en {
	_Translations$showSchedule$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get today => 'Dzisiaj';
	@override String get tomorrow => 'Jutro';
	@override String get latestUpcoming => 'Najnowsze i nadchodzące';
	@override String get latestEpisode => 'Najnowszy odcinek';
	@override String get upcoming => 'Nadchodzące';
	@override String get inLibrary => 'W Twojej bibliotece';
	@override String get notInLibrary => 'Nie w twojej bibliotece';
	@override String get notYetAired => 'Jeszcze nie wyemitowany';
	@override String episode({required Object number}) => 'Odcinek ${number}';
	@override String get caughtUp => 'Wszyscy jesteście zajęci';
	@override String get finished => 'Skończyłeś tę serię';
	@override String nextAirs({required Object date}) => 'Następny odcinek zostanie wyemitowany jako ${date}';
	@override String get watchBeginning => 'Oglądaj od początku';
	@override String get replay => 'Odtwórz ponownie';
	@override String get playNext => 'Zagraj dalej';
}

// Path: awardsCatalog
class _Translations$awardsCatalog$pl extends Translations$awardsCatalog$en {
	_Translations$awardsCatalog$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get awards => 'Nagrody';
	@override String get customize => 'Dostosuj';
	@override String get chooseShelves => 'Dostosuj Odkryj';
	@override String get shelvesDescription => 'Wybierz wiersze, które chcesz w Odkryj. Wiersze z nagrodami pokazują zwycięzców z Twoich bibliotek. Twoje wybory zostaną zapisane dla tego profilu.';
	@override String get restoreShelves => 'Przywróć ustawienia domyślne';
	@override String get charts => 'Wykresy IMDb';
	@override String get generalShelves => 'Popularne i popularne';
	@override String get saveShelvesFailed => 'Nie można zapisać wyborów w Odkryj. Spróbuj ponownie.';
	@override String get comedyActress => 'Aktorka główna · Komedia';
	@override String get leadDramaActor => 'Aktor główny · Dramat';
	@override String get leadDramaActress => 'Aktorka główna · Dramat';
	@override String get comedySupportingActor => 'Aktor drugoplanowy · Komedia';
	@override String get comedySupportingActress => 'Aktorka drugoplanowa · Komedia';
	@override String get leadingPerformance => 'Srebrny Niedźwiedź · Najlepszy wiodący występ';
	@override String get globesComedySeries => 'Najlepszy serial telewizyjny · Musical lub komedia';
	@override String get limitedSupportingActor => 'Aktor drugoplanowy · Serial limitowany lub film';
	@override String get limitedSupportingActress => 'Aktorka drugoplanowa · Serial limitowany lub film';
	@override String get berlinDocumentary => 'Nagroda Dokumentalna Berlinale';
	@override String get title => 'Nagrody i festiwale';
	@override String get chooseCategory => 'Wybierz kategorię nagrody';
	@override String get winners => 'Zwycięzcy';
	@override String get nominees => 'Nominowani';
	@override String get releaseDecade => 'Wydanie dekady';
	@override String get allYears => 'Wszystkie lata';
	@override String get loading => 'Ładowanie tytułów nagród…';
	@override String get matching => 'Znajdowanie tych tytułów w Twoich bibliotekach…';
	@override String get unavailable => 'Dane dotyczące nagród są obecnie niedostępne. Spróbuj ponownie.';
	@override String get empty => 'Brak pasujących tytułów w widocznych bibliotekach dla tej kategorii.';
	@override String get coverage => 'Członkostwo pochodzi z Wikidanych i może być niekompletne. Kategorie aktorów i reżyserów pokazują filmy lub programy, za które zostali nagrodzeni. Lata odnoszą się do wydania tytułu, a nie ceremonii.';
	@override String get picture => 'Najlepszy obraz';
	@override String get film => 'Najlepszy film';
	@override String get international => 'Najlepszy film międzynarodowy';
	@override String get internationalFilm => 'Najlepszy film międzynarodowy';
	@override String get nonEnglishFilm => 'Najlepszy film nie w języku angielskim';
	@override String get animated => 'Najlepszy film animowany';
	@override String get animatedFilm => 'Najlepszy film animowany';
	@override String get documentary => 'Najlepszy film dokumentalny';
	@override String get director => 'Najlepszy reżyser';
	@override String get actor => 'Najlepszy aktor';
	@override String get actress => 'Najlepsza aktorka';
	@override String get supportingActor => 'Najlepszy aktor drugoplanowy';
	@override String get supportingActress => 'Najlepsza aktorka drugoplanowa';
	@override String get originalScreenplay => 'Najlepszy scenariusz oryginalny';
	@override String get adaptedScreenplay => 'Najlepszy scenariusz adaptowany';
	@override String get screenplay => 'Najlepszy scenariusz';
	@override String get cinematography => 'Najlepsze zdjęcia';
	@override String get editing => 'Najlepsza edycja';
	@override String get score => 'Najlepsza oryginalna ścieżka dźwiękowa';
	@override String get song => 'Najlepsza oryginalna piosenka';
	@override String get sound => 'Najlepszy dźwięk';
	@override String get effects => 'Najlepsze efekty wizualne';
	@override String get productionDesign => 'Najlepszy projekt produkcyjny';
	@override String get costume => 'Najlepszy projekt kostiumów';
	@override String get makeup => 'Najlepszy makijaż i fryzura';
	@override String get dramaSeries => 'Znakomity serial dramatyczny';
	@override String get comedySeries => 'Wybitny serial komediowy';
	@override String get limitedSeries => 'Znakomita seria limitowana';
	@override String get animatedProgram => 'Znakomity program animowany';
	@override String get comedyActor => 'Aktor główny · Komedia';
	@override String get limitedActor => 'Główny aktor · Serial limitowany lub film';
	@override String get limitedActress => 'Aktorka główna · Serial limitowany lub film';
	@override String get limitedDirecting => 'Reżyseria · Limitowany serial lub film';
	@override String get britishFilm => 'Najlepszy film brytyjski';
	@override String get goldenBear => 'Złoty Niedźwiedź';
	@override String get grandJury => 'Wielka Nagroda Jury';
	@override String get jury => 'Nagroda Jury';
	@override String get teddy => 'Nagroda Teddy’ego';
	@override String get goldenLion => 'Złoty Lew';
	@override String get volpiActor => 'Puchar Volpi · Najlepszy aktor';
	@override String get volpiActress => 'Puchar Volpi · Najlepsza aktorka';
	@override String get queerLion => 'Dziwny lew';
	@override String get dramaFilm => 'Najlepszy film · Dramat';
	@override String get comedyFilm => 'Najlepszy film · Musical lub komedia';
	@override String get dramaActor => 'Najlepszy aktor · Dramat';
	@override String get dramaActress => 'Najlepsza aktorka · Dramat';
	@override String get usDramatic => 'Wielka Nagroda Jury Dramatycznego USA';
	@override String get documentaryJury => 'Wielka Nagroda Jury za film dokumentalny';
	@override String get worldCinema => 'Nagroda Główna Jury Kina Światowego';
	@override String get dramaticAudience => 'Nagroda Publiczności Dramatycznej USA';
	@override String get usDirecting => 'Nagroda za reżyserię USA';
	@override String get peopleChoice => 'Nagroda People’s Choice';
	@override String get canadianFilm => 'Najlepszy film kanadyjski';
	@override String get firstFeature => 'Najlepsza pierwsza funkcja';
	@override String get cassavetes => 'Nagroda Johna Cassavetesa';
	@override String get scienceFiction => 'Najlepszy film science fiction';
	@override String get fantasy => 'Najlepszy film fantasy';
	@override String get horror => 'Najlepszy horror';
	@override String get action => 'Najlepszy film akcji lub przygodowy';
	@override String get thriller => 'Najlepszy thriller';
}

// Path: searchDiscovery
class _Translations$searchDiscovery$pl extends Translations$searchDiscovery$en {
	_Translations$searchDiscovery$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get suggestions => 'Coś do obejrzenia';
	@override String get collections => 'Nagrody i kolekcje';
	@override String get collectionsHint => 'Zwycięzcy nagród i wyselekcjonowane wykresy z Twoich bibliotek';
	@override String get all => 'Całe odkrycie';
	@override String get awards => 'Nagrody i wykresy';
}

// Path: lurokaPlayerDesign
class _Translations$lurokaPlayerDesign$pl extends Translations$lurokaPlayerDesign$en {
	_Translations$lurokaPlayerDesign$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get seeking => 'Szukaj podglądu';
	@override String get keepWatching => 'Oglądaj dalej';
	@override String get upNext => 'Następny';
	@override String playingIn({required Object seconds}) => 'Gra w ${seconds} s';
}

// Path: lurokaWorkspace
class _Translations$lurokaWorkspace$pl extends Translations$lurokaWorkspace$en {
	_Translations$lurokaWorkspace$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get everyday => 'Codziennie';
	@override String get homeDiscovery => 'Dom i odkrycie';
	@override String get librariesAccounts => 'Biblioteki i konta';
	@override String get profilesFamily => 'Profile i rodzina';
	@override String get thisDevice => 'To urządzenie';
	@override String get thisProfile => 'Ten profil';
	@override String get searchSettings => 'Ustawienia wyszukiwania';
	@override String get savedAutomatically => 'Zmiany są zapisywane automatycznie. Tryb Codzienny i Zaawansowany zmienia tylko to, które elementy sterujące są wyświetlane.';
	@override String get audioSubtitles => 'Dźwięk i napisy';
	@override String get audioDescription => 'Moc dźwięku, głośność i wygląd napisów. Preferowane języki są ustawiane dla każdego konta serwera w preferencjach konta po podłączeniu.';
	@override String get pictureSound => 'Obraz i dźwięk';
	@override String get pictureDescription => 'Dopasowanie liczby klatek na sekundę, rozdzielczość, strojenie HDR i Dolby Vision dla tego urządzenia.';
	@override String get engineDescription => 'Silnik odtwarzacza, dekodowanie, konfiguracja niestandardowa i zaawansowane zasady odtwarzania.';
	@override String get networkStreaming => 'Sieć i przesyłanie strumieniowe';
	@override String get networkDescription => 'Jakość przesyłania strumieniowego, preferencje dotyczące kodeków odtwarzania bezpośredniego i wybór przepustowości.';
	@override String get homeOptions => 'Opcje domu';
	@override String get refreshHome => 'Odśwież stronę główną i popularne teraz';
	@override String get customizeHome => 'Dostosuj stronę główną';
	@override String get spotlight => 'Strona główna';
	@override String get rotateSpotlight => 'Automatycznie obracaj polecane tytuły';
	@override String get rotateDescription => 'Obróć, gdy ekran główny jest bezczynny. Interakcja wstrzymuje rotację; przeglądanie półek, otwarcie strony lub opuszczenie aplikacji całkowicie ją wstrzymuje.';
	@override String get rotationInterval => 'Czas pomiędzy polecanymi tytułami';
}

// Path: mobileFixes
class _Translations$mobileFixes$pl extends Translations$mobileFixes$en {
	_Translations$mobileFixes$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get connectionRecoveryHint => 'Serwer niedostępny? Zarządzaj swoimi kontami lub podłącz inny serwer.';
}

// Path: downloadsRedesign
class _Translations$downloadsRedesign$pl extends Translations$downloadsRedesign$en {
	_Translations$downloadsRedesign$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get shelfSize => 'Przedmioty na półkę';
	@override String get shelfSizeHint => 'Pokaż 16, 32 lub 48 pozycji na półkach Kontynuuj oglądanie i z rekomendacjami. Serwery mogą zwracać mniej dostępnych tytułów.';
	@override String get subtitle => 'Twoje ulubione, gotowe do podróży.';
	@override String get transfers => 'Transfery';
	@override String get ready => 'Gotowe w trybie offline';
	@override String get active => 'Pobieranie';
	@override String get waiting => 'Czekam';
	@override String get downloaded => 'Pobrano';
	@override String get speed => 'Prędkość pobierania';
	@override String get notificationProgress => 'Pozostało {progress} · {networkSpeed} · {timeRemaining}';
}

// Path: kidsShelf
class _Translations$kidsShelf$pl extends Translations$kidsShelf$en {
	_Translations$kidsShelf$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get quietScenery => 'Spokojny nocny krajobraz';
	@override String get movieShelf => 'Czas na film';
	@override String get showShelf => 'Seriale TV';
	@override String get aurora => 'Aurora';
	@override String get marquee => 'Namiot imprezowy';
	@override String get electric => 'Elektryczny';
	@override String get midnight => 'Północ';
	@override String get yourShelf => 'Twoja półka z filmami';
	@override String get all => 'Wszystko';
	@override String get pickSomething => 'Co chcesz obejrzeć?';
	@override String get atmosphere => 'Klimat ekranu głównego';
	@override String get atmosphereHint => 'Wybierz kolory dziecięcego ekranu głównego. Domek na drzewie pozostanie bez zmian.';
	@override String get sunshine => 'Słońce';
	@override String get berry => 'Jagoda';
	@override String get mint => 'Mięta';
	@override String get sky => 'Niebo';
	@override String get atmospherePreview => 'Podgląd ekranu głównego';
}

// Path: kidsHome
class _Translations$kidsHome$pl extends Translations$kidsHome$en {
	_Translations$kidsHome$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get everything => 'Dla ciebie';
	@override String get keepWatching => 'Oglądaj dalej';
	@override String get emptyFilter => 'Jeszcze nic tu nie ma. Wypróbuj dla siebie lub poproś osobę dorosłą, aby dodała coś, co lubisz.';
}

// Path: tvSettingsV2
class _Translations$tvSettingsV2$pl extends Translations$tvSettingsV2$en {
	_Translations$tvSettingsV2$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get watchingAppearance => 'Oglądanie i wygląd';
	@override String get accountsSystem => 'Konta i system';
	@override String get audioHint => 'Preferowany język dźwięku, wyjście audio i głośność';
	@override String get backupHint => 'Utwórz lub przywróć zaszyfrowaną kopię zapasową';
	@override String get downloadsHint => 'Pamięć i ustawienia pobierania';
	@override String get moreThemes => 'Więcej motywów i niestandardowych kolorów';
	@override String get moreThemesHint => 'Otwórz wszystkie dostępne ustawienia wstępne i niestandardowe opcje motywu.';
	@override String get previewLive => 'Podgląd na żywo';
	@override String get previewIllustration => 'Przykładowy podgląd';
	@override String previewShelfCount({required Object count}) => 'Do ${count} artykułów na półkę';
	@override String get simple => 'Proste';
	@override String get homeNavigation => 'Strona główna i nawigacja';
	@override String get libraryCards => 'Biblioteka i karty';
	@override String get accountsLibraries => 'Konta i biblioteki';
	@override String get profilesFamily => 'Profile i rodzina';
	@override String get aboutSupport => 'Informacje i wsparcie';
	@override String get playback => 'Odtwarzanie';
	@override String get homeHint => 'Wybierz, co będzie wyświetlane na stronie głównej i w nawigacji.';
	@override String get libraryHint => 'Dostosuj rozmiary plakatów, etykiety i obserwowane wskaźniki.';
	@override String get advancedPlayback => 'Silnik odtwarzacza i streaming';
	@override String get advancedPlaybackHint => 'Odtwarzacz, wyjście wideo, przesyłanie strumieniowe i zaawansowane opcje odtwarzania.';
	@override String get advancedTools => 'Diagnostyka i kopie zapasowe';
	@override String get advancedToolsHint => 'Dzienniki, rozwiązywanie problemów, tworzenie kopii zapasowych i resetowanie ustawień.';
	@override String get themePreview => 'Podgląd motywu';
	@override String get libraryPreview => 'Podgląd biblioteki';
	@override String get homePreview => 'Podgląd strony głównej';
	@override String get homePreviewStyle => 'Styl podglądu na ekranie głównym';
	@override String get subtitlePreview => 'Podgląd napisów';
	@override String get subtitleSample => 'Twoje napisy będą wyglądać tak.';
	@override String get previewPlaceholder => 'Tutaj pojawi się Twoja grafika';
	@override String get posterSize => 'Rozmiar plakatu';
	@override String get serverRecommendations => 'Rekomendacje domowe z Twojego serwera';
	@override String get tvLayout => 'Użyj układu telewizora';
	@override String get hardwareDecode => 'Użyj sprzętowego dekodowania wideo';
	@override String get serverNames => 'Pokaż nazwy serwerów w wierszach głównych';
	@override String get settingsSaved => 'Zmiany są zapisywane automatycznie.';
	@override String get morePlayback => 'Zaawansowane odtwarzanie';
	@override String get screenDisplay => 'Obraz i dźwięk';
	@override String get engine => 'Silnik odtwarzacza';
	@override String get network => 'Przesyłanie strumieniowe i sieć';
	@override String get performance => 'Wydajność';
	@override String get simpleAudio => 'Języki i wygląd napisów';
}

// Path: settingsRedesign
class _Translations$settingsRedesign$pl extends Translations$settingsRedesign$en {
	_Translations$settingsRedesign$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get themeEffects => 'Motyw i efekty';
	@override String get libraryLayout => 'Układ biblioteki';
	@override String get posterInformation => 'Informacje o plakacie';
	@override String get libraryBehavior => 'Zachowanie biblioteki';
	@override String get appearanceHint => 'Dostosuj wygląd, układ i zachowanie Luroka.';
	@override String get livePreview => 'Podgląd na żywo';
	@override String get previewHint => 'Zobacz, jak będzie wyglądać Twoja biblioteka przy bieżących ustawieniach.';
	@override String get showLiveTv => 'Pokaż telewizję na żywo';
	@override String get showLiveTvHint => 'Pokaż telewizję na żywo w nawigacji, jeśli obsługuje ją podłączony serwer. Nie zmienia to Twojego serwera.';
	@override String get aboutTagline => 'Twoje media. Twoja przestrzeń.';
	@override String get aboutDescription => 'Luroka łączy biblioteki Plex, Jellyfin i Emby w kinowym odtwarzaczu dla telefonów, telewizorów i komputerów stacjonarnych.';
	@override String get aboutFeatures => 'Przeglądaj swoje biblioteki, wznawiaj filmy i programy, personalizuj profile, ciesz się pobranymi plikami i oglądaj razem. Telewizja na żywo jest dostępna na kompatybilnym serwerze.';
	@override String get services => 'Połącz swój świat';
	@override String get updateSource => 'Aktualizuj źródło';
	@override String get updateSourceHint => 'Adres HTTPS kanału informacyjnego wersji Luroka. Twój dystrybutor może to wstępnie skonfigurować w aplikacji.';
	@override String get updateNotConfigured => 'Dla tej kompilacji nie skonfigurowano automatycznych aktualizacji.';
	@override String get downloadInstall => 'Pobierz i zainstaluj';
	@override String get installUpdate => 'Zainstaluj aktualizację';
	@override String get downloading => 'Pobieram aktualizację…';
	@override String get downloadFailed => 'Nie można pobrać lub zweryfikować aktualizacji. Spróbuj ponownie.';
	@override String get installPermission => 'Zezwól Luroka na instalowanie aktualizacji w ustawieniach Androida, a następnie wróć i wybierz Zainstaluj aktualizację.';
	@override String get updateReady => 'Pobierz zweryfikowane. Gotowy do montażu.';
	@override String get releaseNotes => 'Informacje o wydaniu';
	@override String get invalidFeed => 'Wprowadź prawidłowy adres źródła aktualizacji HTTPS.';
}

// Path: onboarding
class _Translations$onboarding$pl extends Translations$onboarding$en {
	_Translations$onboarding$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get privateQr => 'Prywatny kod QR Luroka';
	@override String get serverType => 'Typ serwera';
	@override String get signInAndSend => 'Zaloguj się i wyślij';
	@override String get connectionSent => 'Wysłano połączenie. Dokończ konfigurację na telewizorze.';
	@override String get usePhoneServer => 'Użyj serwera z tego telefonu';
	@override String get tvSession => 'Wpisz hasło, aby utworzyć osobną sesję na telewizorze.';
	@override String get chooseLibraries => 'Wybierz biblioteki';
	@override String get deferAll => 'Jeśli wybierzesz później, zobaczysz wszystkie dostępne biblioteki, które nie są ukryte.';
	@override String get deferSelection => 'Jeśli wybierzesz później, nowe biblioteki nie zostaną automatycznie dodane do zapisanego wyboru.';
	@override String get scanHint => 'Zeskanuj kod QR aplikacją Luroka na telefonie.';
	@override String nearbyHint({required Object product}) => 'Wyszukaj serwery ${product} w swojej sieci.';
	@override String get manualHint => 'Wpisz adres URL lub IP.';
	@override String get displaySound => 'Obraz i dźwięk';
	@override String get sideMenu => 'Pokaż menu boczne';
	@override String progress({required Object step, required Object total}) => 'Krok ${step} z ${total}';
	@override String get restoreBackup => 'Przywróć kopię zapasową';
	@override String get method => 'Jak chcesz się połączyć?';
	@override String get nearby => 'Znajdź serwer lokalny';
	@override String get noNearby => 'Nie znaleziono serwerów w pobliżu.';
	@override String get removeServer => 'Usuń serwer';
	@override String get removeTitle => 'Usunąć serwer?';
	@override String removeMessage({required Object server, required Object profile}) => 'Usunąć serwer ${server} z profilu ${profile}? Może to też usunąć pliki pobrane przez ten profil z tego serwera. Inne profile zachowają dostęp.';
	@override String get newServer => 'Nowe połączenie';
	@override String get connectStep => '01 · Połącz';
	@override String get connectTitle => 'Witamy w Luroka';
	@override String get connectHint => 'Wybierz serwer multimediów, aby rozpocząć.';
	@override String get serverAddressHint => 'Wpisz adres swojego serwera lub wybierz serwer znaleziony w Twojej sieci.';
	@override String get serverSignInHint => 'Użyj nazwy użytkownika i hasła serwera, aby połączyć swoje biblioteki.';
	@override String get serverAddressTitle => 'Adres serwera';
	@override String get serverAccountTitle => 'Twoje konto na serwerze';
	@override String get plexHomeTitle => 'Wybierz użytkownika domowego Plex';
	@override String get plexHomeHint => 'Wybierz użytkownika Plex, którego bibliotek chcesz używać. Następnie skonfigurujesz swój profil Luroka.';
	@override String get chooseService => 'Wybierz swoją usługę';
	@override String get profileStep => '02 · Twój profil';
	@override String get profileTitle => 'Utwórz swój profil';
	@override String get profileHint => 'Wybierz nazwę i awatar dla swojego profilu Luroka. Twoje połączone konto pozostaje takie samo.';
	@override String get readyStep => '03 · Gotowy do oglądania';
	@override String get readyTitle => 'Jeszcze trochę ciebie.';
	@override String get readyHint => 'Połącz swoje usługi lub zwolnij miejsce dla kogoś innego. Zawsze możesz to zrobić później.';
	@override String get addService => 'Podłącz inną usługę';
	@override String get editProfile => 'Edytuj swoje imię i awatar';
	@override String get connected => 'Podłączony i gotowy';
	@override String get backToProfile => 'Wróć do swojego profilu';
	@override String get showOtherPlexHome => 'Pokaż innych członków domu Plex';
	@override String get showOtherPlexHomeHint => 'Domyślnie wyłączone. Twoje profile Luroka i członkowie Plex Home, z których korzystałeś, pozostają widoczne. Włącz, aby wybrać kogoś innego.';
}

// Path: household
class _Translations$household$pl extends Translations$household$en {
	_Translations$household$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Twoje gospodarstwo domowe Luroka';
	@override String get welcome => 'Spraw, aby Luroka był Twój';
	@override String get welcomeHint => 'Twoje pierwsze konto jest połączone. Spersonalizuj swój profil lub dodaj kogoś jeszcze, zanim zaczniesz oglądać.';
	@override String get profiles => 'Profile i gospodarstwo domowe';
	@override String get manageHint => 'Dodawaj osoby, zmieniaj zdjęcia i zarządzaj połączeniami poszczególnych profili.';
	@override String get addProfile => 'Dodaj profil Luroka';
	@override String get addHint => 'Każda osoba może podłączyć swój własny login Plex, Emby lub Jellyfin. Wyświetlają się dla nich tylko połączenia dodane do ich profilu.';
	@override String get sharedHint => 'Ponowne użycie połączenia innego profilu udostępnia status oglądania i postęp odtwarzania tego użytkownika serwera. Wybierz osobny login, aby uzyskać niezależną historię przeglądania.';
	@override String get personalise => 'Spersonalizuj profil';
	@override String get changePicture => 'Zmień zdjęcie profilowe';
	@override String get pictureHint => 'Wybierz awatar lub zdjęcie Luroka. Spowoduje to zmianę obrazu tylko na tym urządzeniu; Twoje konto na serwerze pozostaje nietknięte.';
	@override String get serverPicture => 'Użyj zdjęcia/inicjałów serwera';
	@override String get choosePhoto => 'Wybierz zdjęcie';
	@override String get photoHint => 'JPEG, PNG lub inny obsługiwany obraz, do 10 MB. Zdjęcia są zmieniane i przechowywane na tym urządzeniu.';
	@override String get pictureSaved => 'Zdjęcie profilowe zaktualizowane';
	@override String get pictureFailed => 'Nie można zaktualizować zdjęcia profilowego. Wypróbuj obsługiwany obraz o rozmiarze do 10 MB.';
	@override String get saveFailed => 'Nie można zapisać ustawień profilu. Spróbuj ponownie.';
	@override String get startWatching => 'Zacznij oglądać';
	@override String get manageProfiles => 'Zarządzaj lub przełączaj profile';
	@override String get addLater => 'Możesz dodać więcej osób później w Ustawieniach → Profile i gospodarstwo domowe.';
	@override String get connectionRequired => 'Dodaj połączenie z serwerem, aby zakończyć konfigurowanie tego profilu.';
	@override String get mountain => 'Góra';
	@override String get orbit => 'Odkrywca';
	@override String get waves => 'Ocean';
	@override String get blossom => 'Kwiat';
	@override String get lightning => 'Błyskawica';
	@override String get moon => 'Księżyc';
	@override String get avatarGallery => 'Wybierz awatara';
	@override String get avatarIllustrationHint => 'Oryginalne ilustrowane portrety, dzieci i przyjaciele zwierząt';
	@override String get avatarPortraitSunrise => 'Portret wschodu słońca';
	@override String get avatarPortraitMeadow => 'Portret łąkowy';
	@override String get avatarPortraitBerry => 'Jagodowy portret';
	@override String get avatarPortraitGolden => 'Złoty portret';
	@override String get avatarPortraitIndigo => 'Portret w kolorze indygo';
	@override String get avatarPortraitOcean => 'Portret oceanu';
	@override String get avatarKidArtist => 'Mały artysta';
	@override String get avatarKidSkater => 'Mały łyżwiarz';
	@override String get avatarCat => 'Ciekawy kot';
	@override String get avatarDog => 'Szczęśliwy pies';
	@override String get avatarPanda => 'Panda';
	@override String get avatarOwl => 'Sowa';
	@override String get avatarFox => 'Lis';
	@override String get avatarDinosaur => 'Dinozaur';
	@override String get avatarRobot => 'Robota';
}

// Path: detailComposition
class _Translations$detailComposition$pl extends Translations$detailComposition$en {
	_Translations$detailComposition$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get startOver => 'Zacznij od nowa';
	@override String get seriesCast => 'Obsada serialu';
	@override String get streamingQuality => 'Jakość transmisji…';
	@override String get trailer => 'Przyczepa';
	@override String get manageMedia => 'Zarządzaj multimediami…';
	@override String get playbackOptions => 'Opcje odtwarzania…';
	@override String get moreActions => 'Więcej akcji';
	@override String get watched => 'Obejrzałem';
	@override String get unwatched => 'Nieobserwowane';
	@override String endsAt({required Object time}) => 'Kończy się na ${time}';
	@override String get automatic => 'Automatyczny';
	@override String get usePreferences => 'Skorzystaj ze swoich preferencji odtwarzania';
	@override String get mediaInformation => 'Informacje o mediach';
	@override String get fullFileInformation => 'Pełna informacja o pliku';
	@override String get castAndCrew => 'Obsada i ekipa';
}

// Path: kids
class _Translations$kids$pl extends Translations$kids$en {
	_Translations$kids$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get serverAccount => 'Serwer i konto';
	@override String get serverAccountHint => 'Wybierz, skąd ten profil ma pobierać filmy i seriale.';
	@override String get useCurrentAccount => 'Użyj mojego obecnego konta';
	@override String get currentAccountHint => 'Postęp oglądania może być współdzielony z Twoim profilem.';
	@override String get differentAccountHint => 'W następnym kroku zaloguj się lub wybierz zapisane połączenie.';
	@override String get continueToConnection => 'Przejdź do połączenia';
	@override String get createProfile => 'Utwórz profil';
	@override String get manageConnections => 'Zarządzaj połączeniami';
	@override String get approvedOnly => 'Tylko zatwierdzone tytuły';
	@override String get approvedOnlyHint => 'Otwórz film lub serial i wybierz Więcej → Zatwierdź dla dzieci. Nadal obowiązują limity wieku i bibliotek. Nowe pozycje na listach nie są zatwierdzane automatycznie.';
	@override String get approvedTitles => 'Zatwierdzone tytuły';
	@override String get approveForKids => 'Zatwierdź dla dzieci';
	@override String get watchAgain => 'Obejrzyj ponownie';
	@override String get myFavorites => 'Moje ulubione';
	@override String get newEpisodesOfMyShows => 'Nowe odcinki moich seriali';
	@override String get parentList => 'Lista MDBList wybrana przez rodzica';
	@override String get parentListHint => 'Wybierz listę na stronę główną dla dzieci. Wyświetlane są tylko tytuły dozwolone w tym profilu.';
	@override String get allLibrariesHint => 'Nowe biblioteki filmów i seriali również zostaną uwzględnione. Wyłącz tę opcję, aby wybrać konkretne biblioteki.';
	@override String get appearanceSection => 'Wygląd';
	@override String get disableParentPin => 'Wyłącz rodzicielski PIN';
	@override String get disableParentPinConfirm => 'Wyłączyć rodzicielski PIN dla wszystkich profili dziecięcych? Dzieci będą mogły przełączać się na niezabezpieczone profile i omijać limity czasu. Kody PIN profili nadal będą obowiązywać.';
	@override String get discardAction => 'Odrzuć zmiany';
	@override String get discardMessage => 'Zmiany nie zostały zapisane.';
	@override String get discardTitle => 'Odrzucić zmiany?';
	@override String get editorTitle => 'Ustawienia profilu dziecięcego';
	@override String libraryCount({required Object count}) => 'Wybrane biblioteki: ${count}';
	@override String get moreSection => 'Więcej';
	@override String get pinChoice => 'Używaj rodzicielskiego PIN-u';
	@override String get pinChoiceHint => 'Zalecane. Bez rodzicielskiego PIN-u dzieci mogą przełączać się na niezabezpieczone profile i zmieniać ustawienia dziecięce. Zmieniając profil, mogą też omijać limity czasu.';
	@override String get pinDifference => 'Rodzicielski PIN chroni ustawienia dziecięce. PIN profilu chroni pojedynczy profil. Wymóg podania rodzicielskiego PIN-u przy opuszczaniu profilu dziecięcego ustawia się osobno.';
	@override String get pinDisabledWarning => 'Bez rodzicielskiego PIN-u dzieci mogą opuścić profil dziecięcy i korzystać z niezabezpieczonych profili. Zmieniając profil, mogą omijać limity czasu. Indywidualne PIN-y profili nadal obowiązują.';
	@override String get profileSection => 'Profil';
	@override String get timeLimitNoPinHint => 'Zmień profil, aby zarządzać czasem przed ekranem. Bez rodzicielskiego PIN-u każdy może przełączyć się na niezabezpieczony profil.';
	@override String get watchSection => 'Co mogą oglądać';
	@override String get timeLimits => 'Limity czasu wyświetlania';
	@override String get dailyWatchLimit => 'Dzienny czas oglądania';
	@override String get dailyWatchLimitHint => 'Ogranicza codzienne odtwarzanie wideo na tym urządzeniu.';
	@override String get noTimeLimit => 'Bez limitu';
	@override String minutesLimit({required Object minutes}) => '${minutes} minut';
	@override String get bedtime => 'Pora snu';
	@override String get bedtimeHint => 'Aby korzystać z tego profilu w tych godzinach, wymagany jest rodzicielski kod PIN.';
	@override String get bedtimeStart => 'Zaczyna się pora snu';
	@override String get bedtimeEnd => 'Pora snu się kończy';
	@override String get timeLimitReached => 'Czas oglądania na dzisiaj dobiegł końca';
	@override String get bedtimeReached => 'Nadeszła pora snu';
	@override String get timeLimitParentHint => 'Poproś rodzica o wprowadzenie numeru PIN, aby kontynuować tę sesję.';
	@override String get parentUnlock => 'Odblokowanie rodzicielskie';
	@override String get backupProfile => 'Utwórz kopię zapasową profilu dziecka';
	@override String get backupExplain => 'Utwórz kopię zapasową zapisanej nazwy, charakteru, ograniczeń, wyglądu i wykluczeń z lokalnego oglądania tego profilu. PIN-y rodziców, loginy do serwerów, pobieranie i postęp odtwarzania z serwera nie są uwzględniane.';
	@override String get saveBackupFile => 'Zapisz plik kopii zapasowej';
	@override String get copyBackup => 'Skopiuj tekst kopii zapasowej';
	@override String backupSaved({required Object path}) => 'Kopia zapasowa profilu dziecka zapisana w pliku ${path}';
	@override String get backupCopied => 'Kopia zapasowa profilu dziecka została skopiowana';
	@override String get backupFailed => 'Nie można zapisać kopii zapasowej profilu dziecka. Spróbuj ponownie.';
	@override String get restoreProfile => 'Przywróć profil dziecka';
	@override String get chooseBackupFile => 'Wybierz plik kopii zapasowej';
	@override String get pasteBackup => 'Wklej tekst kopii zapasowej';
	@override String get backupText => 'Kopia zapasowa profilu dziecka w formacie JSON';
	@override String get pasteFromClipboard => 'Wklej ze schowka';
	@override String get restoreReview => 'Przejrzyj przywrócone ustawienia, a następnie Zapisz, aby utworzyć nowy profil dziecka przy użyciu bieżących połączeń z serwerem. Istniejące profile nie zostaną nadpisane. Wybrane biblioteki i wykluczenia przeglądania odpowiadają tylko tym samym identyfikatorom serwera/biblioteki.';
	@override String get restoreInvalid => 'To nie jest prawidłowa, obsługiwana kopia zapasowa profilu dziecka. Wybierz kopię zapasową JSON profilu dziecięcego Luroka.';
	@override String get deleteProfile => 'Usuń profil dziecka';
	@override String deleteExplain({required Object name}) => 'Usunąć ${name} z Luroka? Ich ustawienia lokalne, pliki do pobrania i wykluczenia z przeglądania zostaną usunięte. Twoje konto na serwerze i historia po stronie serwera pozostaną. Jeśli chcesz później przywrócić profil, utwórz najpierw kopię zapasową.';
	@override String get profileDeleted => 'Profil dziecka został usunięty';
	@override String get allowedLibraries => 'Dozwolone biblioteki';
	@override String get unavailableLibrary => 'Poprzednio wybrana biblioteka (obecnie niedostępna)';
	@override String get allLibraries => 'Zezwalaj na wszystkie połączone biblioteki filmów i programów telewizyjnych';
	@override String get librariesExplain => 'Wyłącz tę opcję, aby wybrać określone biblioteki. W wybranych bibliotekach nadal obowiązują zasady dotyczące wieku i animacji. Nowe biblioteki nie są dodawane automatycznie podczas korzystania z selekcji.';
	@override String get librariesUnavailable => 'Nie załadowano żadnych bibliotek filmów ani programów telewizyjnych. Połącz się z serwerem i otwórz Biblioteki, a następnie wróć tutaj, aby dokonać wyboru.';
	@override String get noLibrariesSelected => 'Nie wybrano bibliotek: to dziecko nie zobaczy żadnych tytułów.';
	@override String get animationOnly => 'Tylko animacja';
	@override String get animationExplain => 'Pokaż na swoim serwerze tylko tytuły oznaczone gatunkiem Animacja. Nie zastępuje to ograniczenia wiekowego: animacja może być przeznaczona także dla osób dorosłych. Brakujące metadane gatunku są ukryte.';
	@override String get allowUnrated => 'Zezwalaj na tytuły bez klasyfikacji wiekowej';
	@override String get unratedExplain => 'Domyślnie wyłączone. Po włączeniu tej opcji mogą pojawić się brakujące lub nieocenione klasyfikacje, jeśli pozwalają na to reguły biblioteki i animacji. Ich przydatności nie można sprawdzić na podstawie wieku. Znane oceny powyżej limitu wieku i nierozpoznane klasyfikacje pozostają ukryte.';
	@override String get whoIsWatching => 'Kto ogląda?';
	@override String get chooseAdventure => 'Mały świat wielkich przygód.';
	@override String get chooseProfile => 'Wybierz swoją przestrzeń. Niech to będzie wieczór filmowy.';
	@override String welcome({required Object name}) => 'Cześć, ${name}!';
	@override String welcomeOlder({required Object name}) => 'Twoja następna wspaniała historia, ${name}.';
	@override String get homeSubtitle => 'Wielkie przygody. Małe odkrycia. Wszystko dla ciebie.';
	@override String get homeSubtitleOlder => 'Znajdź nowego ulubieńca. Rozpocznij od miejsca, w którym skończyłeś.';
	@override String get featured => 'Dzisiejsza wielka przygoda';
	@override String get featuredOlder => 'W centrum uwagi';
	@override String get moreInfo => 'Więcej informacji';
	@override String get movies => 'Filmy';
	@override String get shows => 'Seriale TV';
	@override String get profiles => 'Profile';
	@override String get adultBadge => 'Dorośli';
	@override String get avatar => 'Wybierz swoją postać';
	@override String get avatarExplorer => 'Odkrywca kosmosu';
	@override String get avatarFox => 'Lis';
	@override String get avatarDinosaur => 'Dinozaur';
	@override String get avatarRobot => 'Robota';
	@override String get avatarChildArtist => 'Mały artysta';
	@override String get avatarChildSkater => 'Mały łyżwiarz';
	@override String get avatarSunrisePerson => 'Portret wschodu słońca';
	@override String get avatarOceanPerson => 'Portret oceanu';
	@override String get avatarCat => 'Ciekawy kot';
	@override String get avatarDog => 'Szczęśliwy pies';
	@override String get avatarPanda => 'Panda';
	@override String get avatarOwl => 'Sowa';
	@override String get avatarBear => 'Niedźwiedź';
	@override String get continueAdventure => 'Kontynuuj przygodę';
	@override String get freshStories => 'Nowe historie do odkrycia';
	@override String get yourMovies => 'Ulubione filmy';
	@override String get yourShows => 'Jeszcze jeden odcinek';
	@override String get emptyHint => 'Nowe przygody pojawią się tutaj, gdy na Twoim serwerze pojawią się tytuły z dozwoloną klasyfikacją wiekową.';
	@override String get title => 'Luroka dla dzieci';
	@override String get addProfile => 'Dodaj profil dziecka';
	@override String get parentalControls => 'Kontrola rodzicielska';
	@override String get parentPin => 'PIN rodzica';
	@override String get setParentPin => 'Ustaw PIN rodzica';
	@override String get changeParentPin => 'Zmień PIN rodzica';
	@override String get pinExplain => 'Ten PIN chroni profile dorosłych i kontrolę rodzicielską na tym urządzeniu.';
	@override String get name => 'Imię dziecka';
	@override String get ageGroup => 'Dozwolona klasyfikacja wiekowa';
	@override String get allAges => 'Wszystkie grupy wiekowe · G, TV-Y, TV-G, U';
	@override String get age7 => 'Do 7 · także PG, TV-PG, TV-Y7';
	@override String get age12 => 'Do 12 · także 12 i 12A';
	@override String get age16 => 'Do 16 · także PG-13, TV-14, 15 i 16';
	@override String get ratingExplain => 'Tytuły przekraczające limit wiekowy i nierozpoznane klasyfikacje są ukryte. Tytuły bez oceny są ukryte, chyba że zezwolisz na to poniżej. Odcinki bez oceny mogą odziedziczyć zatwierdzoną klasyfikację serialu. Oceny zależą od metadanych Twojego serwera.';
	@override String get theme => 'Wygląd dzieci';
	@override String get themeExplain => 'Użyj kolorowego motywu, gdy ten profil jest aktywny.';
	@override String get sharedLogin => 'Używa istniejącego loginu do serwera. Postęp i status oglądania Plex/Emby pozostają udostępniane. Ograniczenia i profile dzieci są przechowywane na tym urządzeniu.';
	@override String get hideWatched => 'Ukryj oglądanie przez dzieci w moim Kontynuuj oglądanie';
	@override String get hideExplain => 'Ukryj filmy i całe seriale odtwarzane przez profile dzieci na tym urządzeniu. Nie powoduje to usunięcia ich z Twojej biblioteki ani zmiany historii serwera.';
	@override String get clearHistory => 'Zresetuj wykluczenia oglądania przez dzieci';
	@override String get historyReset => 'Zresetowano wykluczenia oglądania przez dzieci';
	@override String get blocked => 'Ten tytuł nie jest dostępny w tym profilu dla dzieci.';
	@override String get switchProfile => 'Zmień profil';
	@override String get manageFromAdult => 'Aby zarządzać ustawieniami, przejdź na profil dla dorosłych.';
	@override String get noConnections => 'Przed dodaniem profilu dla dzieci połącz serwer z profilem osoby dorosłej.';
	@override String get created => 'Utworzono profil dziecka';
	@override String get updated => 'Zaktualizowano profil dziecka';
	@override String get saveFailed => 'Nie udało się zapisać kontroli rodzicielskiej. Spróbuj ponownie.';
	@override String get kidsBadge => 'Dzieci';
}

// Path: lurokaDiscovery
class _Translations$lurokaDiscovery$pl extends Translations$lurokaDiscovery$en {
	_Translations$lurokaDiscovery$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get setupIntro => 'Odkrywanie działa bez konta. Połącz TMDb, aby zobaczyć tygodniowe trendy.';
	@override String get enterKeyManually => 'Wpisz klucz ręcznie';
	@override String get keyHelp => 'Użyj klucza API lub tokena dostępu do odczytu z themoviedb.org/settings/api. Zostanie zapisany na tym urządzeniu.';
	@override String get title => 'Odkryj';
	@override String get chooseLibraryHint => 'Wybierz bibliotekę do eksploracji';
	@override String get chooseCopyHint => 'Dostępne w wielu bibliotekach. Wybierz preferowany egzemplarz.';
	@override String get weeklyMovies => 'Popularne filmy w tym tygodniu · TMDb';
	@override String get weeklyShows => 'Popularne programy w tym tygodniu · TMDb';
	@override String get weeklyLibrary => 'Trendy w tym tygodniu · W Twojej bibliotece';
	@override String get popularLibrary => 'Popularne teraz · W Twojej bibliotece · Kino';
	@override String get publicFeedError => 'Odkrywanie kin jest niedostępne. Spróbuj ponownie.';
	@override String get oscars => 'Oscary · Zwycięzcy najlepszego filmu';
	@override String get imdb100 => 'IMDb 100 najlepszych filmów · Migawka z września 2026 r.';
	@override String get imdbTv100 => 'IMDb 100 najpopularniejszych programów · Migawka z września 2026 r.';
	@override String get emmyComedy => 'Emmy · Zwycięzcy seriali komediowych · 1971–2026';
	@override String get emmys => 'Nagrody Emmy · Zwycięzcy seriali dramatycznych · 1966–2026';
	@override String get bafta => 'BAFTA · Zwycięzcy najlepszego filmu';
	@override String get cannes => 'Cannes · Zdobywcy Złotej Palmy';
	@override String get awardsNote => 'Kolekcje nagród obejmują historię Oscara dla najlepszego filmu, zwycięzców dramatów/komedii Emmy oraz rozszerzoną selekcję nagród BAFTA/Cannes. Powtarzające się zwycięskie tytuły pojawiają się raz. Członkostwo korzysta z historii kategorii nagród i faktów Wikidanych. IMDb Listy 100 najlepszych filmów/programów zawierają migawki wykresów z września 2026 r. z mmdju/imdb-top250-api. Wyświetlane są tylko dopasowania z Twoich widocznych bibliotek online; wielkość zbioru uzależniona jest od dostępności biblioteki.';
	@override String get attribution => 'Publiczne listy popularności, metadane i oceny IMDb są dostarczane przez Cinemeta; jej listy Popularne nie są tygodniowymi wykresami oglądalności. W tym produkcie zastosowano TMDB API, ale nie jest on zatwierdzony ani certyfikowany przez TMDB. Opcjonalne trendy tygodniowe TMDb odzwierciedlają zainteresowanie TMDb, a nie dane liczbowe. Partytury zachowują swoje etykiety źródłowe.';
	@override String get tmdbSettings => 'Źródła odkryć';
	@override String get setupDescription => 'Odkrywanie kin działa natychmiast bez konta: popularne filmy i programy, oceny IMDb i zwycięzcy nagród. Opcjonalnie podłącz TMDb do cotygodniowych trendów za pomocą klucza API lub API tokena dostępu do odczytu z themoviedb.org/settings/api. Twoje dane uwierzytelniające są przechowywane na tym urządzeniu.';
	@override String get apiKey => 'TMDb API klucz / token dostępu do odczytu';
	@override String get connect => 'Podłącz TMDb';
	@override String get connecting => 'Łączę…';
	@override String get connected => 'TMDb podłączony · Włączone cotygodniowe trendy i nagrody';
	@override String get builtInKeyNote => 'Działa na wbudowanym współdzielonym kluczu TMDb Luroka. Dodaj poniżej swój własny darmowy klucz, aby uzyskać dedykowane limity stawek i pełną kontrolę.';
	@override String get disconnect => 'Odłącz TMDb';
	@override String get invalidKey => 'Nie można sprawdzić poprawności TMDb. Sprawdź swoje dane uwierzytelniające i połączenie internetowe.';
	@override String get feedError => 'Wykrywanie TMDb jest niedostępne. Spróbuj ponownie.';
	@override String get allTitles => 'Wszystkie tytuły';
	@override String get available => 'W Twojej bibliotece';
	@override String get checking => 'Sprawdzam biblioteki…';
	@override String get availabilityUnknown => 'Niektórych bibliotek nie można było sprawdzić. Spróbuj odświeżenia.';
	@override String get noAvailable => 'W zaznaczonych bibliotekach nie znaleziono pasujących tytułów.';
	@override String get sourceInfo => 'Cotygodniowe trendy i wybrani zdobywcy nagród · TMDb';
	@override String get configure => 'Ustawienia wykrywania';
	@override String get filterOwned => 'W moich bibliotekach';
	@override String get statusRetry => 'Nie udało się sprawdzić Seerr · Ponów';
}

// Path: app
class _Translations$app$pl extends Translations$app$en {
	_Translations$app$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Luroka';
}

// Path: appIcon
class _Translations$appIcon$pl extends Translations$appIcon$en {
	_Translations$appIcon$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ikona aplikacji';
	@override String get defaultIcon => 'Domyślne';
	@override String get current => 'Aktualna ikona';
	@override String get locked => 'Korzyści dla kibica';
	@override String get lockedHint => 'Alternatywne ikony to cecha wspierającego.';
	@override String get changeFailed => 'Nie można zmienić ikony aplikacji';
	@override String get launcherHint => 'Nowa ikona pojawi się na ekranie głównym po opuszczeniu Luroka.';
	@override String get tvLauncherHint => 'Nowy baner pojawi się po opuszczeniu Luroka. Android TV może wyświetlać stary aż do ponownego uruchomienia telewizora.';
	@override late final _Translations$appIcon$names$pl names = _Translations$appIcon$names$pl._(_root);
}

// Path: auth
class _Translations$auth$pl extends Translations$auth$en {
	_Translations$auth$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get plexQrSignIn => 'Zaloguj się do Plex kodem QR';
	@override String get setUpWithPhone => 'Skonfiguruj za pomocą telefonu';
	@override String get loadingRestoredData => 'Wczytywanie przywróconych profili i połączeń…';
	@override String get loadingRestoredDataFailed => 'Nie udało się wczytać przywróconych danych. Spróbuj ponownie lub otwórz Lurokę ponownie.';
	@override String get connectTv => 'Połącz telewizor';
	@override String get restoreEncryptedBackup => 'Przywróć zaszyfrowaną kopię';
	@override String get restoreCloudBackup => 'Przywróć kopię z chmury';
	@override String get saveEncryptedBackup => 'Zapisz zaszyfrowaną kopię';
	@override String get backupSaved => 'Kopia zapisana';
	@override String get createEncryptedBackup => 'Utwórz zaszyfrowaną kopię';
	@override String get confirmBackupPassword => 'Potwierdź hasło';
	@override String get enterBackupPassword => 'Wprowadź hasło.';
	@override String get confirmBackupPasswordError => 'Wprowadź hasło i je potwierdź.';
	@override String get restoreBackupAction => 'Przywróć';
	@override String get backupCreateInstructions => 'Zawiera profile, dane logowania do serwerów i lokalne dane oglądania. Przechowuj hasło w bezpiecznym miejscu; jest potrzebne do przywrócenia.';
	@override String get backupRestoreInstructions => 'Wprowadź hasło lub kod odzyskiwania z chmury użyty do utworzenia kopii. Przywracanie wymaga pustej bazy profili.';
	@override String get backupCreateFailed => 'Nie udało się utworzyć zaszyfrowanej kopii.';
	@override String get backupRestoreFailed => 'Nie udało się przywrócić kopii. Sprawdź hasło i użyj pustej instalacji.';
	@override String get recoveryCodeStep => 'Krok 2 z 3: Zapisz kod odzyskiwania';
	@override String get backupNotUploaded => 'Jeszcze nie przesłano. Przed przywróceniem wykonaj krok 3 i poczekaj na potwierdzenie utworzenia kopii w chmurze.';
	@override String get recoveryCodeSavedContinue => 'Kod został zapisany — dalej';
	@override String get recoveryCodeSaveFile => 'Zapisz kod do pliku';
	@override String get recoveryCodeShowQr => 'Pokaż kod QR';
	@override String get recoveryCodeHideQr => 'Ukryj kod QR';
	@override String get recoveryCopied => 'Kod odzyskiwania skopiowano. Zapisz go w prywatnym miejscu.';
	@override String get recoveryCopyFailed => 'Nie udało się skopiować kodu odzyskiwania.';
	@override String get recoverySaveDialog => 'Zapisz kod odzyskiwania w prywatnym miejscu';
	@override String get recoverySaved => 'Kod odzyskiwania zapisano. Przechowuj plik w prywatnym miejscu.';
	@override String get recoverySaveFailed => 'Nie udało się zapisać kodu odzyskiwania. Spróbuj go skopiować.';
	@override String get cloudRestoreApplyFailed => 'Kopię pobrano, ale nie udało się jej przywrócić na tym urządzeniu. Spróbuj ponownie lub skontaktuj się z pomocą techniczną.';
	@override String get cloudBackupNotFound => 'Nie znaleziono kopii w chmurze dla tego kodu. Na pierwotnym urządzeniu wykonaj krok 3 i poczekaj na potwierdzenie utworzenia kopii. Sprawdź, czy używasz kodu zapisanego dla tej kopii; mogła też wygasnąć lub zostać usunięta.';
	@override String get cloudBackupConnectionFailed => 'Nie udało się połączyć z usługą kopii. Sprawdź połączenie internetowe i spróbuj ponownie.';
	@override String get cloudBackupInvalidFormat => 'Nie udało się odczytać kodu odzyskiwania lub formatu kopii. Sprawdź cały kod i spróbuj ponownie.';
	@override String get cloudClockError => 'Data wygaśnięcia nie pasuje do zegara urządzenia. Sprawdź automatyczną datę i godzinę i spróbuj ponownie.';
	@override String get cloudServiceResponseError => 'Usługa kopii zwróciła nieprawidłową odpowiedź. Spróbuj później.';
	@override String get cloudCodeInvalid => 'Kod odzyskiwania jest niepełny lub nieprawidłowy. Wpisz cały kod, łącznie z lrb1-.';
	@override String get cloudContentsInvalid => 'Znaleziono kopię, ale ta wersja Luroka nie może jej odczytać.';
	@override String get recoveryQrPhoto => 'Wybierz zdjęcie kodu QR kopii';
	@override String get recoverySent => 'Kod wysłany. Sprawdź kopię na telewizorze.';
	@override String get recoveryUseBrowser => 'Przywróć w tej przeglądarce';
	@override String get cloudReview => 'Sprawdź kopię';
	@override String get cloudIncludesConnections => 'Zawiera zapisane połączenia.';
	@override String get cloudEmptyTitle => 'Przywróć na pustej instalacji';
	@override String get cloudEmptyBody => 'Nie można połączyć kopii w chmurze z istniejącymi profilami ani połączeniami. Na pustej instalacji wybierz na ekranie powitalnym „Przywróć kopię z chmury” i wpisz kod odzyskiwania.';
	@override String get cloudServiceBusy => 'Usługa kopii jest zajęta. Poczekaj chwilę i spróbuj ponownie.';
	@override String get cloudStepChoose => 'Krok 1 z 3: Wybierz profile';
	@override String get cloudStepUpload => 'Krok 3 z 3: Prześlij kopię';
	@override String get cloudUploadUncertainTitle => 'Nieznany stan przesyłania';
	@override String get cloudUploadUncertain => 'Nie udało się potwierdzić przesyłania. Mogło się ono zakończyć. Zachowaj kod odzyskiwania i ponów próbę na tym ekranie, aby sprawdzić tę samą kopię.';
	@override String get cloudUploadFailedTitle => 'Kopia nie została przesłana';
	@override String get cloudUploadFailed => 'Nie przesłano kopii. Sprawdź wybór i spróbuj ponownie.';
	@override String get cloudBackupOpenFailed => 'Nie udało się otworzyć kopii. Sprawdź kod odzyskiwania i spróbuj ponownie.';
	@override String get cloudBackupSelectProfiles => 'Wybierz profile do uwzględnienia. Kopia jest szyfrowana przed przesłaniem i dostępna przez 90 dni.';
	@override String get cloudBackupIncludeLogins => 'Uwzględnij zapisane loginy do serwerów i integracji';
	@override String get cloudBackupLoginsWarning => 'Obejmuje powiązane konta Plex i inne zapisane dane logowania, aby ułatwić ponowne połączenie. Każdy, kto ma kod odzyskiwania, może mieć możliwość ich użycia.';
	@override String get cloudBackupNoLogins => 'Bez zapisanych danych logowania po przywróceniu trzeba ponownie połączyć serwery.';
	@override String get pairingHttpPhoneTitle => 'Użyć HTTP dla tego serwera?';
	@override String get pairingHttpPhoneWarning => 'Dane logowania do serwera i ruch multimedialny nie będą szyfrowane. Osoby w sieci mogą je odczytać. Zalecane jest HTTPS. Transfer Luroka pozostaje szyfrowany.';
	@override String get pairingHttpTvTitle => 'Użyć nieszyfrowanego serwera?';
	@override String get pairingHttpTvWarning => 'Telefon wybrał HTTP. Osoby w tej sieci mogą odczytać token dostępu telewizora i ruch multimedialny. Używaj tylko zaufanej sieci. Zalecane jest HTTPS.';
	@override String get pairingUseHttp => 'Użyj HTTP';
	@override String get pairingTvTitle => 'Połącz Jellyfin lub Emby za pomocą telefonu';
	@override String pairingIntegrationTitle({required Object name}) => 'Skonfiguruj ${name} za pomocą telefonu';
	@override String pairingScanIntegration({required Object section, required Object scan}) => 'Na telefonie otwórz ustawienia Luroka → ${section} → ${scan}. Kod wygaśnie za pięć minut.';
	@override String get pairingPhoneIntro => 'Skonfiguruj serwer multimediów lub integrację bez wpisywania tekstu pilotem. Zeskanuj kod z telewizora i porównaj liczby.';
	@override String get pairingIntegrationHint => 'Ustawienia są zaszyfrowane dla telewizora. Sprawdź je i dokończ konfigurację na telewizorze.';
	@override String get pairingFinishOnTv => 'Wysłano połączenie. Dokończ konfigurację na telewizorze.';
	@override String get pairingUsernameOrEmail => 'Nazwa użytkownika lub e-mail';
	@override String get pairingSeerrOptional => 'Aby wysłać tylko adres URL, pozostaw oba pola logowania puste.';
	@override String get pairingIntegrationInvalid => 'Sprawdź pola i spróbuj ponownie.';
	@override String get pairingSeerrHttpWarning => 'Telewizor wyśle hasło Seerr przez nieszyfrowane połączenie. Kontynuuj tylko w zaufanej sieci.';
	@override String get pairingScanInvitation => 'Zeskanuj telefonem. Zaproszenie wygasa za pięć minut.';
	@override String get pairingWaitForPhone => 'Oczekiwanie na połączenie telefonu…';
	@override String get pairingComparePhone => 'Porównaj ten kod z kodem na telefonie:';
	@override String get pairingConfirmOnPhone => 'Jeśli kody są zgodne, potwierdź na telefonie.';
	@override String get pairingAdultOnly => 'Parowanie jest dostępne tylko z profilu dorosłego.';
	@override String get pairingProfileChanged => 'Dostęp do profilu uległ zmianie. Parowanie anulowano.';
	@override String get pairingServiceUnavailable => 'Usługa parowania jest niedostępna. Spróbuj ponownie lub wpisz serwer ręcznie.';
	@override String get pairingExpired => 'Parowanie wygasło lub zostało przerwane. Zacznij ponownie.';
	@override String get pairingVerifyFailed => 'Nie udało się zweryfikować serwera i konta. Rozpocznij parowanie ponownie.';
	@override String get pairingScanOrPaste => 'Zeskanuj kod telewizora lub wklej zaproszenie.';
	@override String get pairingScanTv => 'Zeskanuj kod telewizora';
	@override String get pairingTvInvitation => 'Zaproszenie z telewizora';
	@override String pairingCheckTvCode({required Object code}) => 'Sprawdź, czy telewizor pokazuje ten sam kod: ${code}';
	@override String get pairingCodesMatch => 'Kody są zgodne';
	@override String get recoveryCodeLabel => 'Kod odzyskiwania';
	@override String get recoveryCodeScan => 'Zeskanuj kod odzyskiwania';
	@override String get pairingRecoveryInstructions => 'Zeskanuj lub wklej zapisany kod odzyskiwania. Zostanie zaszyfrowany dla telewizora.';
	@override String get pairingSendTv => 'Wyślij do telewizora';
	@override String get pairingServerLoginHint => 'Zaloguj się do serwera. Hasło zostanie wysłane do tego serwera, a nie do Luroki.';
	@override String get recoveryCodeWarning => 'Ten kod jest potrzebny do przywrócenia lub usunięcia kopii. Każdy, kto go posiada, może uzyskać dostęp do kopii. Jeśli go utracisz, Luroka nie może go odzyskać.';
	@override String get recoveryCodePrivateFile => 'Kopiuj lub zapisuj kod tylko w prywatnym miejscu. Zapisany plik z kodem nie jest szyfrowany.';
	@override String get recoveryCodePhoneInstructions => 'Przechowuj prywatną kopię kodu. Aby przywrócić dane na telefonie, otwórz przywracanie kopii z chmury w Luroce i wybierz skanowanie kodu odzyskiwania.';
	@override String get signInWithPlex => 'Zaloguj się przez Plex';
	@override String get showQRCode => 'Pokaż kod QR';
	@override String get authenticate => 'Uwierzytelnij';
	@override String get authenticationTimeout => 'Upłynął czas uwierzytelniania. Spróbuj ponownie.';
	@override String get scanQRToSignIn => 'Zeskanuj ten kod QR, aby się zalogować';
	@override String get waitingForAuth => 'Oczekiwanie na uwierzytelnienie...\nZaloguj się w przeglądarce.';
	@override String get useBrowser => 'Użyj przeglądarki';
	@override String get or => 'lub';
	@override String connectToMediaBrowser({required Object product}) => 'Połącz z ${product}';
	@override String get quickConnect => 'Quick Connect';
	@override String get useQuickConnect => 'Użyj Quick Connect';
	@override String get quickConnectInstructions => 'Otwórz Quick Connect w Jellyfin i wpisz ten kod.';
	@override String get quickConnectWaiting => 'Oczekiwanie na zatwierdzenie…';
	@override String get quickConnectCancel => 'Anuluj';
	@override String get quickConnectExpired => 'Quick Connect wygasł. Spróbuj ponownie.';
	@override String get localDataRecoveryRequired => 'Luroka nie mogło bezpiecznie odzyskać lokalnych danych logowania ani oczekujących danych odtwarzania. Zaloguj się ponownie.';
	@override String get pinCheckRejected => 'Sprawdzenie kodu PIN Plex zostało odrzucone';
}

// Path: common
class _Translations$common$pl extends Translations$common$en {
	_Translations$common$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Anuluj';
	@override String get save => 'Zapisz';
	@override String get close => 'Zamknij';
	@override String get clear => 'Wyczyść';
	@override String get reset => 'Resetuj';
	@override String get later => 'Później';
	@override String get submit => 'Wyślij';
	@override String get confirm => 'Potwierdź';
	@override String get retry => 'Ponów';
	@override String get logout => 'Wyloguj';
	@override String get unknown => 'Nieznane';
	@override String get refresh => 'Odśwież';
	@override String get yes => 'Tak';
	@override String get no => 'Nie';
	@override String get delete => 'Usuń';
	@override String get edit => 'Edytuj';
	@override String get shuffle => 'Losowo';
	@override String get addTo => 'Dodaj do...';
	@override String get createNew => 'Utwórz';
	@override String get connect => 'Połącz';
	@override String get disconnect => 'Rozłącz';
	@override String get play => 'Odtwórz';
	@override String get pause => 'Pauza';
	@override String get resume => 'Wznów';
	@override String get error => 'Błąd';
	@override String get search => 'Szukaj';
	@override String get home => 'Start';
	@override String get back => 'Wstecz';
	@override String get settings => 'Ustawienia';
	@override String get mute => 'Wycisz';
	@override String get ok => 'OK';
	@override String get off => 'Wył.';
	@override String get options => 'Opcje';
	@override String seasonNumber({required Object number}) => 'Sezon ${number}';
	@override String episodeNumberTitle({required Object number, required Object title}) => 'Odcinek ${number} - ${title}';
	@override String chapterNumber({required Object number}) => 'Rozdział ${number}';
	@override String get reconnect => 'Połącz ponownie';
	@override String get viewAll => 'Pokaż wszystko';
	@override String get serversUnreachable => 'Serwery nieosiągalne';
	@override String get loading => 'Ładowanie...';
	@override String get fullscreen => 'Pełny ekran';
	@override String get exitFullscreen => 'Wyjdź z pełnego ekranu';
	@override late final _Translations$common$ratingSource$pl ratingSource = _Translations$common$ratingSource$pl._(_root);
	@override String get notAvailable => 'N/D';
	@override String get url => 'URL';
	@override String get letterKeys => 'ABC';
	@override late final _Translations$common$mediaKind$pl mediaKind = _Translations$common$mediaKind$pl._(_root);
	@override String get stay => 'Zostań';
	@override String get exitApp => 'Wyjdź';
	@override String get exitAppBody => 'Czy na pewno chcesz wyjść z Luroka?';
}

// Path: tvHints
class _Translations$tvHints$pl extends Translations$tvHints$en {
	_Translations$tvHints$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get select => 'Wybierz';
	@override String get browse => 'Przeglądaj';
	@override String get back => 'Powrót';
}

// Path: screens
class _Translations$screens$pl extends Translations$screens$en {
	_Translations$screens$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get licenses => 'Licencje';
	@override String get switchProfile => 'Zmień profil';
	@override String get subtitleStyling => 'Styl napisów';
	@override String get mpvConfig => 'mpv.conf';
	@override String get logs => 'Logi';
}

// Path: mediaExtras
class _Translations$mediaExtras$pl extends Translations$mediaExtras$en {
	_Translations$mediaExtras$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get trailers => 'Przyczepy';
	@override String get featurettes => 'Artykuły';
	@override String get interviews => 'Wywiady';
	@override String get deletedScenes => 'Usunięte sceny';
	@override String get behindTheScenes => 'Za kulisami';
	@override String get scenesAndClips => 'Sceny i klipy';
	@override String get other => 'Inne dodatki';
}

// Path: update
class _Translations$update$pl extends Translations$update$en {
	_Translations$update$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get available => 'Dostępna aktualizacja';
	@override String versionAvailable({required Object version}) => 'Dostępna wersja ${version}';
	@override String currentVersion({required Object version}) => 'Bieżąca: ${version}';
	@override String get skipVersion => 'Pomiń tę wersję';
	@override String get viewRelease => 'Zobacz wydanie';
	@override String get latestVersion => 'Masz najnowszą wersję';
	@override String get checkFailed => 'Nie udało się sprawdzić aktualizacji';
}

// Path: supporter
class _Translations$supporter$pl extends Translations$supporter$en {
	_Translations$supporter$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Wsparcie Luroka';
	@override String get intro => 'Jednorazowy zakup wspierający rozwój Luroka i odblokowujący dodatki kosmetyczne:';
	@override String get presetThemes => 'Gotowe motywy';
	@override String get presetThemesDescription => 'Żar, lodowiec, las, śliwka i papier';
	@override String get customTheme => 'Motyw niestandardowy';
	@override String get customThemeDescription => 'Sam wybierz każdy kolor';
	@override String get appIcons => 'Ikony aplikacji';
	@override String get appIconsDescription => 'Wybierz alternatywną ikonę Luroka';
	@override String buy({required Object price}) => 'Kup za ${price}';
	@override String get loadingPrice => 'Ładuję cenę...';
	@override String get restore => 'Przywróć zakupy';
	@override String get pending => 'Twój zakup oczekuje na płatność lub zatwierdzenie. Dodatki odblokowują się, gdy tylko sklep je ukończy.';
	@override String get thankYouTitle => 'Dziękujemy za wsparcie Luroka';
	@override String get thankYouBody => 'Twoje dodatki wspierające są odblokowane.';
	@override String get tileSubtitle => 'Odblokuj motywy i ikony aplikacji za pomocą jednorazowego zakupu';
	@override String get tileSubtitleThemesOnly => 'Odblokuj motywy za pomocą jednorazowego zakupu';
	@override String get tileUnlocked => 'Dziękuję za wsparcie';
	@override late final _Translations$supporter$errors$pl errors = _Translations$supporter$errors$pl._(_root);
}

// Path: settings
class _Translations$settings$pl extends Translations$settings$en {
	_Translations$settings$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ustawienia';
	@override String get supportDeveloper => 'Wesprzyj Luroka';
	@override String get supportDeveloperDescription => 'Wspomóż rozwój darowizną na Liberapay';
	@override String get language => 'Język';
	@override String get theme => 'Motyw';
	@override String get appearance => 'Wygląd';
	@override String get videoPlayback => 'Odtwarzanie wideo';
	@override String get videoPlaybackDescription => 'Skonfiguruj zachowanie odtwarzania';
	@override String get advanced => 'Zaawansowane';
	@override String get episodePosterMode => 'Styl plakatu odcinka';
	@override String get seriesPoster => 'Plakat serialu';
	@override String get seasonPoster => 'Plakat sezonu';
	@override String get episodeThumbnail => 'Miniatura';
	@override String get homeHeroSize => 'Rozmiar karuzeli';
	@override String get homeHeroSizeSmall => 'Mały';
	@override String get homeHeroSizeMedium => 'Średni';
	@override String get homeHeroSizeLarge => 'Duży';
	@override String get secondsLabel => 'Sekundy';
	@override String get minutesLabel => 'Minuty';
	@override String get secondsShort => 's';
	@override String get minutesShort => 'm';
	@override String durationHint({required Object min, required Object max}) => 'Wprowadź czas (${min}-${max})';
	@override String get systemTheme => 'Systemowy';
	@override String get lightTheme => 'Szron';
	@override String get darkTheme => 'Grafit';
	@override String get oledTheme => 'OLED';
	@override String get libraryDensity => 'Gęstość biblioteki';
	@override String get desktopTextSize => 'Text size';
	@override String get displayScale => 'Skalowanie';
	@override String get compact => 'Kompaktowy';
	@override String get comfortable => 'Wygodny';
	@override String get gridSpacing => 'Odstępy siatki';
	@override String get gridSpacingTight => 'Ciasny';
	@override String get gridSpacingNormal => 'Normalny';
	@override String get gridSpacingSpacious => 'Przestronny';
	@override String get tvCornerSpotlightBackdrop => 'Tło wyróżnionej pozycji w rogu';
	@override String get tvCornerSpotlightBackdropDescription => 'Wyświetlaj grafikę wyróżnionej pozycji w prawym górnym rogu zamiast na całym ekranie';
	@override String get viewMode => 'Tryb widoku';
	@override String get gridView => 'Siatka';
	@override String get listView => 'Lista';
	@override String get continueWatchingAction => 'Działanie w sekcji „Kontynuuj oglądanie”';
	@override String get continueWatchingPlay => 'Odtwórz';
	@override String get continueWatchingDetails => 'Otwórz szczegóły';
	@override String get episodeAction => 'Akcja odcinka';
	@override String get episodePlay => 'Odtwórz';
	@override String get episodeDetails => 'Otwórz szczegóły';
	@override String get useGlobalHubs => 'Użyj układu strony głównej';
	@override String get useGlobalHubsDescription => 'Wyświetlaj ujednolicone sekcje ekranu głównego. W przeciwnym razie używaj rekomendacji bibliotek.';
	@override String get showServerNameOnHubs => 'Pokaż nazwę serwera w sekcjach';
	@override String get showServerNameOnHubsDescription => 'Zawsze pokazuj nazwy serwerów w tytułach sekcji.';
	@override String get groupLibrariesByServer => 'Grupuj biblioteki według serwera';
	@override String get groupLibrariesByServerDescription => 'Grupuj biblioteki paska bocznego pod każdym serwerem multimediów.';
	@override String get alwaysKeepSidebarOpen => 'Zawsze utrzymuj panel boczny otwarty';
	@override String get alwaysKeepSidebarOpenDescription => 'Panel boczny jest rozwinięty, a obszar treści dostosowuje się';
	@override String get showUnwatchedCount => 'Pokaż liczbę nieobejrzanych';
	@override String get showUnwatchedCountDescription => 'Wyświetl liczbę nieobejrzanych odcinków w serialach i sezonach';
	@override String get showWatchedIndicators => 'Pokaż wskaźniki obejrzenia';
	@override String get showWatchedIndicatorsDescription => 'Wyświetlaj znacznik na obejrzanych filmach, serialach i odcinkach';
	@override String get showEpisodeNumberOnCards => 'Pokaż numer odcinka na kartach';
	@override String get showEpisodeNumberOnCardsDescription => 'Pokazuj numer sezonu i odcinka na kartach odcinków';
	@override String get showSeasonPostersOnTabs => 'Pokaż plakaty sezonów na zakładkach';
	@override String get showSeasonPostersOnTabsDescription => 'Pokazuj plakat każdego sezonu nad jego zakładką';
	@override String get tvFullCardLayout => 'Pełne karty TV';
	@override String get tvFullCardLayoutDescription => 'Używaj kart TV tylko z obrazem i nałożonymi nazwiskami aktorów';
	@override String get focusGlow => 'Poświata zaznaczenia';
	@override String get focusGlowDescription => 'Wyświetlaj delikatną poświatę wokół zaznaczonej karty';
	@override String get visualEffects => 'Efekty wizualne';
	@override String get visualEffectsAuto => 'Automatycznie';
	@override String get visualEffectsAutoDescription => 'Automatycznie ograniczaj efekty na urządzeniach o niższej wydajności';
	@override String get visualEffectsFull => 'Pełne';
	@override String get visualEffectsReduced => 'Ograniczone';
	@override String get visualEffectsReducedDescription => 'Mniej animacji i grafiki o niższej rozdzielczości';
	@override String get hideSpoilers => 'Ukryj spoilery nieobejrzanych odcinków';
	@override String get hideSpoilersDescription => 'Rozmywaj miniatury i opisy nieobejrzanych odcinków';
	@override String get playerBackend => 'Mechanizm odtwarzania';
	@override String get playerBackendDescription => 'mpv odtwarza więcej formatów i udostępnia więcej funkcji — zalecane. ExoPlayer pomaga, jeśli odtwarzanie na tym urządzeniu nie powiedzie się lub zacina.';
	@override String get exoPlayer => 'ExoPlayer';
	@override String get mpv => 'mpv';
	@override String get hardwareDecoding => 'Dekodowanie sprzętowe';
	@override String get hardwareDecodingDescription => 'Użyj akceleracji sprzętowej, gdy dostępna';
	@override String get playbackBuffer => 'Bufor odtwarzania';
	@override String get playbackBufferAuto => 'Auto (zalecane)';
	@override String get playbackBufferLarge => 'Duży';
	@override String get playbackBufferExtraLarge => 'Bardzo duży';
	@override String get playbackBufferDescription => 'Buforuje więcej w przypadku niestabilnych połączeń. Ograniczony również przez rozmiar bufora.';
	@override String get defaultQualityTitle => 'Domyślna jakość';
	@override String get streamingQualityOriginalHint => 'Odtwarza plik dokładnie w takiej postaci, w jakiej został zapisany — w najlepszej jakości i zużywa najwięcej przepustowości';
	@override String get cellularQualityTitle => 'Domyślna jakość w sieci komórkowej';
	@override String get cellularQualitySameAsDefault => 'Taka sama jak domyślna jakość';
	@override String get directPlayCoveredQuality => 'Odtwarzaj mniejsze wideo w oryginalnej jakości';
	@override String get directPlayCoveredQualityDescription => 'Odtwarzaj bezpośrednio wideo mieszczące się już w limicie jakości zamiast je transkodować';
	@override String get videoCodecs => 'Kodeki wideo';
	@override String get videoCodecsDescription => 'Niezaznaczone kodeki są transkodowane przez serwer';
	@override String get videoCodecsAlwaysAccepted => 'Zawsze akceptowany';
	@override String get musicQualityTitle => 'Jakość muzyki';
	@override String get subtitleStyling => 'Styl napisów';
	@override String get subtitleStylingDescription => 'Dostosuj wygląd napisów';
	@override String get smallSkipDuration => 'Krótki skok';
	@override String get largeSkipDuration => 'Długi skok';
	@override String get rewindOnResume => 'Przewiń przy wznowieniu';
	@override String secondsUnit({required Object seconds}) => '${seconds} sekund';
	@override String get defaultSleepTimer => 'Domyślny wyłącznik czasowy';
	@override String get automaticPauseScreen => 'Automatyczny ekran pauzy';
	@override String get pauseAdaptive => 'Adaptacyjny';
	@override String get pauseMinimal => 'Minimalistyczny';
	@override String get cinematicPauseScreen => 'Filmowy ekran pauzy';
	@override String get cinematicPauseScreenDescription => 'Pokazuj szczegóły tytułu po wstrzymaniu na telewizorze';
	@override String minutesUnit({required Object minutes}) => '${minutes} minut';
	@override String get rememberTrackSelections => 'Zapamiętuj wybór ścieżek dla każdego serialu i filmu';
	@override String get rememberTrackSelectionsDescription => 'Zapamiętuj wybór ścieżki dźwiękowej i napisów dla każdego tytułu';
	@override String get rememberTrackSelectionsBackendRule => 'Plex zapisuje każdy wybór na serwerze dla danego pliku; Jellyfin dodatkowo włącza opcję „Zapamiętaj wybory” na koncie; Emby nie jest obsługiwany';
	@override String get followServerTrackSelections => 'Używaj wyboru ścieżek z serwera dla każdego odcinka';
	@override String get followServerTrackSelectionsDescription => 'Przy zmianie odcinka stosuj ścieżkę dźwiękową i napisy wybrane na serwerze zamiast przenosić bieżący wybór';
	@override String get resumeMusicOnLaunch => 'Zapamiętaj sesję muzyczną';
	@override String get resumeMusicOnLaunchDescription => 'Przy uruchomieniu aplikacji otwieraj ostatni utwór wstrzymany w miejscu, w którym przerwano';
	@override String get showChapterMarkersOnTimeline => 'Pokaż znaczniki rozdziałów na pasku przewijania';
	@override String get showChapterMarkersOnTimelineDescription => 'Podziel pasek przewijania na granicach rozdziałów';
	@override String get specialsOrdering => 'Specjale w kolejności odcinków';
	@override String get specialsOrderingDescription => 'Miejsce odcinków specjalnych w kolejności oglądania serialu';
	@override String get specialsOrderingServer => 'Zgodnie z kolejnością serwera';
	@override String get specialsOrderingAirDate => 'Przeplataj według daty emisji';
	@override String get specialsOrderingLast => 'Po regularnych sezonach';
	@override String get clickVideoTogglesPlayback => 'Kliknięcie wideo przełącza odtwarzanie/pauzę';
	@override String get clickVideoTogglesPlaybackDescription => 'Kliknięcie wideo odtwarza/wstrzymuje zamiast pokazywać sterowanie.';
	@override String get videoPlayerControls => 'Kontrolki odtwarzacza wideo';
	@override String get keyboardShortcuts => 'Skróty klawiszowe';
	@override String get keyboardShortcutsDescription => 'Dostosuj skróty klawiszowe';
	@override String get videoPlayerNavigation => 'Nawigacja odtwarzacza wideo';
	@override String get videoPlayerNavigationDescription => 'Użyj klawiszy strzałek do nawigacji kontrolkami odtwarzacza';
	@override String get watchTogetherRelay => 'Serwer pośredniczący funkcji „Oglądaj razem”';
	@override String get watchTogetherRelayDescription => 'Publiczne przekaźniki Open Watch Party, chyba że ustawisz własne';
	@override String get watchTogetherRelayHint => 'https://moj-relay.przyklad.pl';
	@override String get watchTogetherRelayInvalid => 'Wprowadź prawidłowy bazowy adres URL serwera pośredniczącego HTTP lub HTTPS.';
	@override String get crashReporting => 'Raportowanie błędów';
	@override String get crashReportingDescription => 'Wysyłaj raporty o błędach, aby pomóc ulepszyć aplikację';
	@override String get debugLogging => 'Rejestrowanie diagnostyczne';
	@override String get debugLoggingDescription => 'Włącz szczegółowe rejestrowanie, aby ułatwić rozwiązywanie problemów';
	@override String get viewLogs => 'Pokaż logi';
	@override String get viewLogsDescription => 'Pokaż logi aplikacji';
	@override String get clearImageCache => 'Wyczyść pamięć podręczną obrazów';
	@override String get clearImageCacheDescription => 'Wyczyść zapisane okładki i miniatury. Obrazy mogą ładować się wolniej, dopóki nie zostaną pobrane ponownie.';
	@override String get clearImageCacheSuccess => 'Pamięć podręczna obrazów została wyczyszczona';
	@override String get resetSettings => 'Zresetuj ustawienia';
	@override String get resetSettingsDescription => 'Przywróć ustawienia domyślne. Tego nie można cofnąć.';
	@override String get resetSettingsSuccess => 'Przywrócono ustawienia domyślne';
	@override String get backup => 'Kopia zapasowa';
	@override String get exportSettings => 'Eksportuj ustawienia';
	@override String get exportSettingsDescription => 'Zapisz swoje preferencje do pliku';
	@override String get exportSettingsSuccess => 'Ustawienia wyeksportowane';
	@override String get importSettings => 'Importuj ustawienia';
	@override String get importSettingsDescription => 'Przywróć preferencje z pliku';
	@override String get importSettingsConfirm => 'Bieżące ustawienia zostaną zastąpione. Kontynuować?';
	@override String get importSettingsSuccess => 'Ustawienia zaimportowane';
	@override String get importSettingsInvalidFile => 'Ten plik nie jest prawidłowym eksportem Luroka';
	@override String get importSettingsNoUser => 'Zaloguj się przed importem ustawień';
	@override String get shortcutsReset => 'Skróty przywrócone do domyślnych';
	@override String get resetShortcutsConfirm => 'Spowoduje to zastąpienie niestandardowych skrótów skrótami domyślnymi. Kontynuować?';
	@override String get about => 'O aplikacji';
	@override String get aboutDescription => 'Informacje o aplikacji i licencje';
	@override String get updates => 'Aktualizacje';
	@override String get updateAvailable => 'Dostępna aktualizacja';
	@override String get checkForUpdates => 'Sprawdź aktualizacje';
	@override String get autoCheckUpdatesOnStartup => 'Automatycznie sprawdzaj aktualizacje przy uruchomieniu';
	@override String get autoCheckUpdatesOnStartupDescription => 'Powiadamiaj o dostępnej aktualizacji przy uruchomieniu';
	@override String get validationErrorEnterNumber => 'Wprowadź prawidłową liczbę';
	@override String validationErrorDuration({required Object min, required Object max, required Object unit}) => 'Czas musi być między ${min} a ${max} ${unit}';
	@override String shortcutAlreadyAssigned({required Object action}) => 'Skrót jest już przypisany do ${action}';
	@override String shortcutUpdated({required Object action}) => 'Skrót zaktualizowany dla ${action}';
	@override String get saveFailed => 'Nie udało się zapisać zmian. Spróbuj ponownie.';
	@override String get autoPlayAndSkip => 'Auto-odtwarzanie i pomijanie';
	@override String get autoPlayNextEpisode => 'Automatycznie odtwarzaj następny odcinek';
	@override String get autoPlayNextEpisodeDescription => 'Automatycznie uruchamiaj następny odcinek, gdy bieżący się skończy';
	@override String get shuffleStartsFromBeginning => 'Odtwarzanie losowe od początku';
	@override String get shuffleStartsFromBeginningDescription => 'Rozpoczynaj każdy odcinek od początku przy odtwarzaniu losowym zamiast wznawiać';
	@override String get playNextCountdown => 'Odliczanie do następnego odcinka';
	@override String get playNextCountdownImmediate => 'Odtwarzaj natychmiast';
	@override String get skipIntroMode => 'Pomijanie czołówki';
	@override String get skipIntroModeOffDescription => 'Odtwarzaj czołówki normalnie, bez przycisku pomijania';
	@override String get skipIntroModeButtonDescription => 'Pokazuj przycisk pomijania, gdy zaczyna się czołówka';
	@override String get skipIntroModeAutoDescription => 'Pomijaj czołówki automatycznie po opóźnieniu poniżej';
	@override String get skipCreditsMode => 'Pomijanie napisów końcowych';
	@override String get skipCreditsModeOffDescription => 'Odtwarzaj napisy końcowe normalnie, bez przycisku pomijania';
	@override String get skipCreditsModeButtonDescription => 'Pokazuj przycisk pomijania, gdy zaczynają się napisy końcowe';
	@override String get skipCreditsModeAutoDescription => 'Pomijaj napisy końcowe automatycznie i odtwarzaj następny odcinek';
	@override String get skipMarkerModeOff => 'Wył.';
	@override String get skipMarkerModeButton => 'Pokaż przycisk';
	@override String get skipMarkerModeAuto => 'Automatycznie';
	@override String get forceSkipMarkerFallback => 'Wymuś znaczniki awaryjne';
	@override String get forceSkipMarkerFallbackDescription => 'Używaj wzorców tytułów rozdziałów, nawet gdy Plex ma znaczniki';
	@override String get autoSkipDelay => 'Opóźnienie automatycznego pomijania';
	@override String autoSkipDelayDescription({required Object seconds}) => 'Czekaj ${seconds} sekund przed automatycznym pominięciem';
	@override String get introPattern => 'Wzorzec znacznika intro';
	@override String get introPatternDescription => 'Wyrażenie regularne do rozpoznawania znaczników intro w tytułach rozdziałów';
	@override String get creditsPattern => 'Wzorzec znacznika napisów końcowych';
	@override String get creditsPatternDescription => 'Wyrażenie regularne do rozpoznawania znaczników napisów końcowych w tytułach rozdziałów';
	@override String get invalidRegex => 'Nieprawidłowe wyrażenie regularne';
	@override String get regex => 'Wyrażenie regularne';
	@override String get downloads => 'Pobrania';
	@override String get downloadLocationDescription => 'Wybierz miejsce przechowywania pobranych treści';
	@override String get downloadLocationDefault => 'Domyślne (pamięć aplikacji)';
	@override String get downloadLocationCustom => 'Niestandardowa lokalizacja';
	@override String get selectFolder => 'Wybierz folder';
	@override String get resetToDefault => 'Przywróć domyślne';
	@override String currentPath({required Object path}) => 'Bieżąca: ${path}';
	@override String get downloadLocationChanged => 'Lokalizacja pobierania zmieniona';
	@override String get downloadLocationReset => 'Lokalizacja pobierania przywrócona do domyślnej';
	@override String get downloadLocationInvalid => 'Nie można zapisywać w wybranym folderze';
	@override String get downloadLocationPickerUnavailable => 'Wybór folderu nie jest dostępny na tym urządzeniu';
	@override String get downloadOnWifiOnly => 'Pobieraj tylko przez Wi-Fi';
	@override String get downloadOnWifiOnlyDescription => 'Blokuj pobieranie na danych komórkowych';
	@override String get downloadWifiScope => 'Dotyczy wszystkich profili i plików do pobrania na tym urządzeniu.';
	@override String get autoRemoveWatchedDownloads => 'Automatycznie usuwaj obejrzane pobrania';
	@override String get autoRemoveWatchedDownloadsDescription => 'Automatycznie usuwaj obejrzane pobrania';
	@override String get cellularDownloadBlocked => 'Pobieranie przez sieć komórkową jest zablokowane. Użyj Wi-Fi lub zmień ustawienie.';
	@override String get maxVolume => 'Maksymalna głośność';
	@override String get maxVolumeDescription => 'Pozwól na wzmocnienie głośności powyżej 100% dla cichych multimediów';
	@override String maxVolumePercent({required Object percent}) => '${percent}%';
	@override String get discordRichPresence => 'Aktywność Discord';
	@override String get discordRichPresenceDescription => 'Pokaż, co oglądasz na Discordzie';
	@override String get services => 'Usługi';
	@override String get servicesDescription => 'Połącz Trakt, MyAnimeList, Seerr i inne';
	@override String get manageLibrariesDescription => 'Zmieniaj kolejność i ukrywaj biblioteki';
	@override String get companionRemoteServer => 'Serwer zdalnego sterowania';
	@override String get companionRemoteServerDescription => 'Pozwól urządzeniom mobilnym w sieci sterować tą aplikacją';
	@override String get companionRemoteServerStartFailed => 'Nie udało się uruchomić serwera zdalnego sterowania';
	@override String get companionRemoteServerStopFailed => 'Nie udało się zatrzymać serwera zdalnego sterowania';
	@override String get autoPip => 'Automatyczny obraz w obrazie';
	@override String get autoPipDescription => 'Automatycznie włączaj tryb obrazu w obrazie po opuszczeniu aplikacji podczas odtwarzania';
	@override String get matchContentFrameRate => 'Dopasuj częstotliwość klatek do treści';
	@override String get matchContentFrameRateDescription => 'Dopasuj częstotliwość odświeżania ekranu do wideo';
	@override String get matchContentResolution => 'Dopasuj do rozdzielczości materiału';
	@override String get matchContentResolutionDescription => 'Przełącza ekran na natywną rozdzielczość wideo, aby skalowaniem zajął się telewizor. Menu i napisy są podczas odtwarzania również skalowane';
	@override String get matchRefreshRate => 'Dopasuj częstotliwość odświeżania';
	@override String get matchRefreshRateDescription => 'Dopasuj częstotliwość odświeżania w trybie pełnoekranowym';
	@override String get matchDynamicRange => 'Dopasuj zakres dynamiki';
	@override String get matchDynamicRangeDescription => 'Włącz HDR dla treści HDR, potem wróć do SDR';
	@override String get displaySwitchDelay => 'Opóźnienie przełączania ekranu';
	@override String get tunneledPlayback => 'Tunelowane odtwarzanie';
	@override String get tunneledPlaybackDescription => 'Użyj tunelowania wideo. Wyłącz, jeśli HDR pokazuje czarny obraz lub ruch się zacina.';
	@override String get audioPassthrough => 'Przekazywanie dźwięku';
	@override String get audioPassthroughDescription => 'Przesyłaj dźwięk Dolby/DTS do amplitunera lub telewizora bez ponownego kodowania, zachowując dźwięk przestrzenny. Wyłącz tę opcję, jeśli nie słychać dźwięku.';
	@override String get audioPassthroughDescriptionApple => 'Używaj natywnego dekodera Dolby firmy Apple dla Dolby Digital Plus, w tym Atmos. DTS i TrueHD nadal będą odtwarzane jako wielokanałowy dźwięk PCM. Wyłącz tę opcję, jeśli nie słychać dźwięku.';
	@override String get audioPassthroughDescriptionAppleSpatial => 'Użyj natywnego dekodera Dolby firmy Apple dla Dolby Digital Plus, w tym Atmos. W systemach iOS, iPadOS i tvOS 26 lub nowszych TrueHD Atmos i DTS:X odtwarzają dźwięk przestrzenny. Inne ścieżki DTS i TrueHD są odtwarzane w formacie wielokanałowego PCM. Wyłącz, jeśli nie masz dźwięku.';
	@override String get audioPassthroughOverriddenByNormalization => 'Wyłączone, gdy włączona jest normalizacja głośności';
	@override String get audioChannelLimit => 'Kanały audio';
	@override String get audioChannelLimitDescription => 'Miksuj dekodowany dźwięk dla głośników, słuchawek lub konfiguracji HDMI, które nie mogą odtwarzać każdego kanału';
	@override String get audioChannelLimitOriginal => 'Oryginał';
	@override String get audioChannelLimitOriginalDescription => 'Odtwórz każdy kanał w ścieżce';
	@override String get audioChannelLimitSurround51 => 'Do 5.1';
	@override String get audioChannelLimitSurround51Description => 'Zmiksuj 7.1 do 5.1 dla telewizorów i odbiorników, które pobierają tylko 5.1 PCM. Przejście pozostaje niezmienione.';
	@override String get audioChannelLimitStereo => 'Stereofoniczne';
	@override String get audioChannelLimitStereoDescription => 'Miksuj do dwóch kanałów dla głośników stereo lub słuchawek. Wyłącza przekazywanie.';
	@override String get downmixCenterBoost => 'Wzmocnienie kanału centralnego';
	@override String downmixCenterBoostValue({required Object db}) => '${db} dB';
	@override String get downmixCenterBoostLabel => 'Wzmocnienie (dB)';
	@override String get downmixCenterBoostShort => 'dB';
	@override String get audioDownmixNormalize => 'Normalizacja głośności przy miksowaniu';
	@override String get audioDownmixNormalizeDescription => 'Obniża miks, aby zapobiec przesterowaniu. Wyłącz, aby zachować oryginalną głośność (głośne sceny mogą być zniekształcone).';
	@override String get dvConversionMode => 'Konwersja Dolby Vision';
	@override String get dvConversionModeDescription => 'Wybierz, jak mają być obsługiwane pliki Dolby Vision Profile 7.';
	@override String get dvConversionAuto => 'Automatycznie';
	@override String get dvConversionNative => 'Natywnie / wyłączone';
	@override String get dvConversionDv81 => 'P7 → P8.1';
	@override String get dvConversionHevcStrip => 'P7 → HEVC';
	@override String get dvConversionAutoDescription => 'Wykrywaj możliwości urządzenia i stosuj standardowy mechanizm awaryjny';
	@override String get dvConversionNativeDescription => 'Wymuś natywne DV7 i wyłącz ponowną próbę konwersji DV';
	@override String get dvConversionDv81Description => 'Wymuś wbudowaną konwersję RPU do profilu Dolby Vision 8.1';
	@override String get dvConversionHevcStripDescription => 'Usuń warstwy Dolby Vision RPU/EL i przedstaw zwykłe HEVC';
	@override String get disableDolbyVision => 'Wyłącz Dolby Vision';
	@override String get disableDolbyVisionDescription => 'Odtwarzaj warstwę HDR10 lub HLG pliku zamiast Dolby Vision, jeśli jest dostępna';
	@override String get hdrSdrConversion => 'Konwersja HDR do SDR';
	@override String get hdrSdrConversionDescription => 'Wybierz, co konwertuje wideo HDR, gdy wyświetlacz nie obsługuje HDR.';
	@override String get hdrSdrConversionAuto => 'Automatycznie';
	@override String get hdrSdrConversionAutoDescription => 'Urządzenie na Androidzie 9 i nowszym, odtwarzacz na starszych wersjach';
	@override String get hdrSdrConversionDevice => 'Urządzenie';
	@override String get hdrSdrConversionDeviceDescription => 'Konwersję wykonuje sprzęt wideo urządzenia. Najszybciej, ale kolory zależą od urządzenia';
	@override String get hdrSdrConversionPlayer => 'Odtwarzacz';
	@override String get hdrSdrConversionPlayerDescription => 'Konwersję wykonuje odtwarzacz. Spójne kolory, ale 4K może się zacinać na słabszych przystawkach TV';
	@override String get deinterlace => 'Usuwanie przeplotu';
	@override String get deinterlaceDescription => 'Usuwa artefakty grzebienia z wideo z przeplotem (tylko odtwarzacz mpv)';
	@override String get deinterlaceOff => 'Wyłączony';
	@override String get deinterlaceOffDescription => 'Pokaż wideo z przeplotem podczas dekodowania';
	@override String get deinterlaceVideo => 'Wideo';
	@override String get deinterlaceVideoDescription => 'Zamień każde pole w pełną klatkę. Do filmów nakręconych dla telewizji, np. wydarzeń sportowych, wiadomości i koncertów';
	@override String get deinterlaceFilm => 'Film';
	@override String get deinterlaceFilmDescription => 'Przywracanie oryginalnych klatek filmów i animacji z szybkością 29,97 kl./s, typową dla płyt DVD w systemie NTSC. Film nagrany dla zacinania się telewizora. Telewizja na żywo wykorzystuje wideo';
	@override String get requireProfileSelectionOnOpen => 'Pytaj o profil przy otwarciu aplikacji';
	@override String get requireProfileSelectionOnOpenDescription => 'Pokaż wybór profilu za każdym razem, gdy aplikacja jest otwierana';
	@override String get forceTvMode => 'Wymuś tryb TV';
	@override String get forceTvModeKeepTitle => 'Zachować układ telewizora?';
	@override String forceTvModeKeepBody({required Object seconds}) => 'Układ telewizora jest przystosowany do pilotów. Powrót do normalnego układu w ${seconds} s.';
	@override String get forceTvModeKeepConfirm => 'Zachowaj układ telewizora';
	@override String get forceTvModeReverted => 'Przywrócono układ telewizora';
	@override String get forceTvModeDescription => 'Wymuś układ telewizyjny na urządzeniach, które nie wykrywają go automatycznie. Wymaga ponownego uruchomienia.';
	@override String get classicDesktopLayout => 'Klasyczny układ pulpitu';
	@override String get classicDesktopLayoutDescription => 'Użyj układu pulpitu z nawigacją boczną zamiast układu TV';
	@override String get startInFullscreen => 'Uruchom na pełnym ekranie';
	@override String get startInFullscreenDescription => 'Otwiera Luroka w trybie pełnoekranowym przy uruchomieniu';
	@override String get exitFullscreenOnPlayerClose => 'Wyjdź z pełnego ekranu przy zamykaniu odtwarzacza';
	@override String get exitFullscreenOnPlayerCloseDescription => 'Automatycznie wychodzi z trybu pełnoekranowego po zamknięciu odtwarzacza wideo';
	@override String get autoHidePerformanceOverlay => 'Automatycznie ukrywaj nakładkę wydajności';
	@override String get autoHidePerformanceOverlayDescription => 'Wygaszaj nakładkę wydajności wraz z kontrolkami odtwarzania';
	@override String get showNavBarLabels => 'Pokaż etykiety paska nawigacji';
	@override String get showNavBarLabelsDescription => 'Wyświetl tekstowe etykiety pod ikonami paska nawigacji';
	@override String get startupSection => 'Sekcja startowa';
	@override String get showExploreTab => 'Pokaż kartę Odkryj';
	@override String get showExploreTabDescription => 'Wyświetlaj kartę Odkryj z treściami z Plex Discover i połączonych serwisów śledzących';
	@override String get liveTvDefaultFavorites => 'Domyślnie ulubione kanały';
	@override String get liveTvDefaultFavoritesDescription => 'Pokaż tylko ulubione kanały po otwarciu telewizji na żywo';
	@override String get general => 'Ogólne';
	@override String get generalDescription => 'Język, uruchamianie i zachowanie okna';
	@override String get languageAndRegion => 'Język i region';
	@override String get startup => 'Uruchamianie';
	@override String get display => 'Ekran';
	@override String get libraryAndCards => 'Biblioteka i karty';
	@override String get homeScreen => 'Ekran główny';
	@override String get navigation => 'Nawigacja';
	@override String get window => 'Okno';
	@override String get liveTv => 'TV na żywo';
	@override String get player => 'Odtwarzacz';
	@override String get videoAndDisplay => 'Wideo i ekran';
	@override String get audio => 'Audio';
	@override String get quality => 'Jakość';
	@override String get subtitles => 'Napisy';
	@override String get seekAndTiming => 'Przewijanie i czas';
	@override String get behavior => 'Zachowanie';
	@override String get gestures => 'Gesty';
	@override String get gestureBrightnessSwipe => 'Zmiana jasności przesunięciem';
	@override String get gestureBrightnessSwipeDescription => 'Przesuwaj palcem w górę lub w dół na lewej krawędzi, aby regulować jasność';
	@override String get gestureVolumeSwipe => 'Zmiana głośności przesunięciem';
	@override String get gestureVolumeSwipeDescription => 'Przesuwaj palcem w górę lub w dół na prawej krawędzi, aby regulować głośność';
	@override String get gesturePinchToZoom => 'Powiększanie ściskaniem';
	@override String get gesturePinchToZoomDescription => 'Ściśnij wideo palcami, aby powiększyć lub pomniejszyć';
	@override String get rememberBrightnessLevel => 'Zapamiętaj poziom jasności';
	@override String get rememberBrightnessLevelDescription => 'Rozpoczynaj odtwarzanie z jasnością ustawioną ostatnim przesunięciem';
	@override String get controls => 'Sterowanie';
	@override String get rememberPlayerChanges => 'Zapamiętuj zmiany odtwarzacza';
	@override String get rememberPlayerChangesDescription => 'Miejsce zapisywania i ponownego stosowania zmian dokonanych podczas odtwarzania';
	@override String get scopePlaybackSpeed => 'Prędkość odtwarzania';
	@override String get scopeShaderPreset => 'Ustawienie shadera';
	@override String get scopeAspectRatio => 'Proporcje obrazu';
	@override String get scopeSyncOffsets => 'Synchronizacja dźwięku i napisów';
	@override String get playerScopeOff => 'Nie zapisuj';
	@override String get playerScopeGlobal => 'Wszędzie';
	@override String get playerScopeLibrary => 'Na bibliotekę';
	@override String get playerScopeTitle => 'Na serial lub film';
	@override String get exportDialogTitle => 'Eksport ustawień Luroka';
	@override String get velvetHourTheme => 'Aksamitna godzina';
	@override String get backdropBrightness => 'Jasność tła';
	@override String get showEarlyNextEpisode => 'Pokaż następny odcinek przed końcem odtwarzania';
	@override String get backdropBrightnessDescription => 'Dostosuj przyciemnienie grafiki na ekranie głównym i stronach tytułów. Domyślnie: 100%.';
	@override String get showEarlyNextEpisodeDescription => 'Pokazuj następny odcinek podczas napisów końcowych lub w ostatnich 30 sekundach.';
}

// Path: themeEditor
class _Translations$themeEditor$pl extends Translations$themeEditor$en {
	_Translations$themeEditor$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get builtIn => 'Wbudowany';
	@override String get presets => 'Ustawienia wstępne';
	@override String get custom => 'Niestandardowe';
	@override String get customEmpty => 'Jeszcze nie utworzono';
	@override String get editCustom => 'Edytuj niestandardowy motyw';
	@override String get editCustomDescription => 'Sam wybierz każdy kolor';
	@override String get locked => 'Odblokuj ze Wsparciem';
	@override String get savedLocked => 'Zapisano — odblokowuje się wraz ze Wsparciem';
	@override String get title => 'Motyw niestandardowy';
	@override String get startFrom => 'Zacznij od';
	@override String get startFromDescription => 'Skopiuj wszystkie kolory z innego motywu';
	@override String get colors => 'Kolory';
	@override String get preview => 'Podgląd';
	@override late final _Translations$themeEditor$slots$pl slots = _Translations$themeEditor$slots$pl._(_root);
	@override String get opacity => 'Nieprzezroczystość';
	@override String get hexHint => '#RRGGBB lub #AARRGGBB';
	@override String get fromOtherThemes => 'Z innych tematów';
	@override String swatchLabel({required Object theme, required Object color}) => '${theme} ${color}';
	@override late final _Translations$themeEditor$contrast$pl contrast = _Translations$themeEditor$contrast$pl._(_root);
	@override String lowContrast({required Object pair, required Object ratio, required Object minimum}) => '${pair}: ${ratio}:1, poniżej zalecanego ${minimum}:1';
	@override String get discardTitle => 'Odrzucić zmiany?';
	@override String get discardMessage => 'Niezapisane zmiany kolorów zostaną utracone.';
	@override String get discard => 'Odrzuć';
	@override String previewCardTitle({required Object number}) => 'Odcinek ${number}';
	@override String previewCardSubtitle({required Object minutes}) => '${minutes} pozostała min';
	@override String get previewSwitch => 'Autoodtwarzanie';
	@override String get previewMutedText => 'Tekst drugorzędny brzmi tak';
}

// Path: seriesBrowser
class _Translations$seriesBrowser$pl extends Translations$seriesBrowser$en {
	_Translations$seriesBrowser$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get oneEpisode => '1 odcinek';
	@override String watchedCount({required Object count}) => '${count} oglądał';
	@override String episodeCount({required Object count}) => 'Odcinki ${count}';
	@override String episodesFor({required Object season}) => '${season} · Odcinki';
	@override String get enterHint => 'Wybierz: sezon otwarty · ↓: odcinki';
}

// Path: titlePage
class _Translations$titlePage$pl extends Translations$titlePage$en {
	_Translations$titlePage$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get genre => 'Gatunek';
	@override String remaining({required Object time}) => 'Pozostało ${time}';
	@override String continueEpisode({required Object season, required Object episode}) => 'Kontynuuj S${season} E${episode}';
	@override String get watchlist => 'Lista obserwowanych';
	@override String get more => 'Więcej';
}

// Path: tvMenus
class _Translations$tvMenus$pl extends Translations$tvMenus$en {
	_Translations$tvMenus$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get appearanceDescription => 'Motyw, marginesy ekranu i plakaty';
}

// Path: lurokaPlayer
class _Translations$lurokaPlayer$pl extends Translations$lurokaPlayer$en {
	_Translations$lurokaPlayer$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ustawienia gracza';
	@override String get watch => 'Oglądaj';
	@override String get watchDescription => 'Ustaw tempo, uspokój się i zdecyduj, co będzie dalej odtwarzane.';
	@override String get picture => 'Ustawienia obrazu';
	@override String get pictureDescription => 'Zoom, HDR i przetwarzanie wideo';
	@override String get sound => 'Dźwięk i napisy';
	@override String get audioSettings => 'Ustawienia dźwięku';
	@override String get soundDescription => 'Czas, głośność i wyjście audio';
	@override String get chooseTracks => 'Wybierz języki i ścieżki napisów';
	@override String get tools => 'Zaawansowane';
	@override String get toolsDescription => 'Informacje o odtwarzaniu i diagnostyka';
	@override String get preferences => 'Preferencje odtwarzania';
	@override String get preferencesDescription => 'Twoje kino, Twoje ustawienia domyślne. Zacznij od dźwięku i napisów, a następnie dostosuj transmisję strumieniową i ekran.';
	@override String get streamPreferences => 'Jakość transmisji';
	@override String get displayPreferences => 'Wyświetlacz';
	@override String get enginePreferences => 'Zaawansowane opcje gracza';
	@override String get seekPreferences => 'Szukam';
	@override String get watchPreferences => 'Automatyczne odtwarzanie i pomijanie';
	@override String get rememberPreferences => 'Zapamiętaj preferencje';
}

// Path: lurokaSettings
class _Translations$lurokaSettings$pl extends Translations$lurokaSettings$en {
	_Translations$lurokaSettings$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get quickSetup => 'Szybka konfiguracja';
	@override String get quickSetupDescription => 'Zacznij od najważniejszych rzeczy: płynniejszego przeglądania telewizji, wygodnego dopasowania ekranu, układu strony głównej i preferencji odtwarzania.';
	@override String get experience => 'Twoje doświadczenie';
	@override String get experienceDescription => 'Spraw, aby Luroka czuł się dobrze: wygląd, języki, odtwarzanie, biblioteki i czas wyświetlania.';
	@override String get remoteHint => '↑ ↓ Przeglądaj kategorie · → / Wybierz Otwórz opcje · ← Powrót do kategorii';
}

// Path: playerChrome
class _Translations$playerChrome$pl extends Translations$playerChrome$en {
	_Translations$playerChrome$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get browse => 'Rozdziały i kolejka';
	@override String get backToPlayback => 'Powrót do odtwarzania';
	@override String get nowPlaying => 'TERAZ GRA';
	@override String get options => 'OPCJE GRACZA';
}

// Path: tvLayout
class _Translations$tvLayout$pl extends Translations$tvLayout$en {
	_Translations$tvLayout$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get screenMargins => 'Marginesy ekranu telewizora';
	@override String get screenMarginsDescription => 'Zmniejsz krawędzie aplikacji, jeśli telewizor odcina część obrazu';
	@override String get screenMarginsDefault => '0% (domyślnie)';
}

// Path: studios
class _Translations$studios$pl extends Translations$studios$en {
	_Translations$studios$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String exploreStudio({required Object name}) => 'Odkryj ${name}';
	@override String get browseStudio => 'Przeglądaj studio';
	@override String get checkingCopies => 'Sprawdzanie innych bibliotek… W dowolnym momencie możesz wybrać znaną kopię.';
	@override String get incompleteCopies => 'Niektórych bibliotek nie można było sprawdzić. Wybierz znaną kopię lub anuluj i spróbuj ponownie.';
	@override String get partialFavorites => 'Nie udało się załadować niektórych ulubionych. Wybierz opcję Odśwież, aby spróbować ponownie.';
	@override String get copyLookupFailedTitle => 'Nie można sprawdzić wszystkich kopii';
	@override String get copyLookupFailedMessage => 'Niektóre biblioteki nie udzieliły odpowiedzi. Możesz otworzyć jedną z już znalezionych kopii lub anulować i spróbować ponownie.';
	@override String get openKnownCopies => 'Pokaż znane kopie';
	@override String get browseAll => 'Przeglądaj wszystko';
	@override String titleCount({required Object count}) => 'Tytuły ${count}';
	@override String get topRated => 'Najwyżej oceniane';
	@override String get mostWatched => 'Najczęściej oglądane w Twojej bibliotece';
	@override String get collection => 'KOLEKCJA STUDIO';
	@override String loadedTitles({required Object count}) => 'Załadowano tytuły ${count}';
	@override String get sort => 'Sortuj tytuły';
	@override String get sortTitleAscending => 'Tytuł A–Z';
	@override String get sortTitleDescending => 'Tytuł Z–A';
	@override String get sortNewest => 'Najnowsze wydanie';
	@override String get sortOldest => 'Najstarsze wydanie';
	@override String get sortAdded => 'Niedawno dodane';
	@override String get sortEpisodeAdded => 'Niedawno dodany odcinek';
	@override String get sortRating => 'Najwyżej oceniane';
	@override String get title => 'Przeglądaj według Studio';
	@override String get all => 'Wszystko';
	@override String get movies => 'Filmy';
	@override String get shows => 'Programy telewizyjne';
	@override String get loadMore => 'Załaduj więcej tytułów';
	@override String get empty => 'Brak pasujących tytułów w aktualnie widocznych bibliotekach.';
	@override String get retry => 'Nie można załadować więcej tytułów — wybierz, aby spróbować ponownie';
	@override String get description => 'Przeglądaj filmy i programy z tego studia w swoich bibliotekach.';
}

// Path: dashboard
class _Translations$dashboard$pl extends Translations$dashboard$en {
	_Translations$dashboard$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get previousFeature => 'Poprzedni polecany tytuł';
	@override String get nextFeature => 'Następny polecany tytuł';
	@override String get cinemaHome => 'DOM';
	@override String get episodeFallback => 'Odcinek telewizyjny';
	@override String timeLeft({required Object minutes}) => 'Pozostało ${minutes} min';
	@override String timeLeftHours({required Object hours, required Object minutes}) => 'Pozostało ${hours} godz. i ${minutes} min';
	@override String get spoilerHidden => 'Szczegóły odcinka ukryte według preferencji spoilera.';
	@override String get synopsisUnavailable => 'Otwórz Szczegóły, aby zobaczyć więcej na temat tego tytułu.';
	@override String get yourSpace => 'TWOJA PRZESTRZEŃ';
	@override String get title => 'Twoje kino.';
	@override String get subtitle => 'Wybierz historię lub znajdź następną.';
	@override String get featured => 'LUROKA POLECA';
	@override String get jumpBackIn => 'Kontynuuj oglądanie';
	@override String episodeLabel({required Object season, required Object episode}) => 'S${season} · E${episode}';
	@override String get anotherPick => 'Kolejny wybór';
	@override String get exploreSeries => 'Poznaj serię';
	@override String get showFeatured => 'Polecane na stronie głównej';
	@override String get showFeaturedDescription => 'Wyświetl polecane filmy i programy w górnej części strony głównej.';
}

// Path: lurokaCatalog
class _Translations$lurokaCatalog$pl extends Translations$lurokaCatalog$en {
	_Translations$lurokaCatalog$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get aboutPerson => 'W centrum uwagi';
	@override String get biographyUnavailable => 'Biografia nie jest dostępna na tym serwerze.';
	@override String get filmography => 'Filmy i programy w Twoich bibliotekach';
	@override String get recommended => 'Odkryj';
	@override String get browse => 'Wszystkie tytuły';
	@override String get collections => 'Kolekcje';
	@override String get browseHint => 'Przeglądaj swój katalog. Kształtuj wybór za pomocą filtrów i sortowania.';
	@override String get recommendedHint => 'Znajdź swoją następną historię';
	@override String get details => 'Za historią';
}

// Path: referenceDetails
class _Translations$referenceDetails$pl extends Translations$referenceDetails$en {
	_Translations$referenceDetails$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get oneEpisodeLeft => 'Pozostał 1 odcinek';
	@override String get playAll => 'Odtwórz wszystko';
	@override String get present => 'Obecny';
	@override String get continuing => 'Kontynuacja';
	@override String get upNext => 'Następny';
	@override String episodesLeft({required Object count}) => 'Pozostały odcinki ${count}';
}

// Path: lurokaThemes
class _Translations$lurokaThemes$pl extends Translations$lurokaThemes$en {
	_Translations$lurokaThemes$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get patina => 'Patyna';
	@override String get afterimage => 'Powidok';
	@override String get letterpress => 'Druk typograficzny';
	@override String get title => 'Palety kinowe Luroka';
	@override String get coral => 'Koral';
	@override String get ocean => 'Ocean';
	@override String get jade => 'Jadeit';
	@override String get amethyst => 'Ametyst';
	@override String get silverScreen => 'Srebrny ekran';
	@override String get blackCherry => 'Czarna czereśnia';
	@override String get darkThemes => 'Po zmroku';
	@override String get lightThemes => 'Światło dzienne';
	@override String get moreThemes => 'Więcej tematów';
	@override String get moreThemesDescription => 'Przeglądaj dodatkowe palety i niestandardowe kolory';
	@override String get obsidian => 'Obsydian';
	@override String get nocturne => 'Nokturn';
	@override String get burgundy => 'Burgund';
	@override String get slate => 'Łupek';
	@override String get espresso => 'Espresso';
	@override String get pearl => 'Perła';
	@override String get linen => 'Len';
	@override String get sunrise => 'Wschód słońca';
	@override String get coastal => 'Wybrzeże';
	@override String get latte => 'Latte';
	@override String get sage => 'Szałwia';
	@override String get lavender => 'Lawenda';
}

// Path: customPerformance
class _Translations$customPerformance$pl extends Translations$customPerformance$en {
	_Translations$customPerformance$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Wydajność i efekty';
	@override String get fireStickMode => 'Tryb urządzenia o niskim poborze mocy';
	@override String get description => 'Używaj ograniczonych efektów, statycznego tła, grafiki ograniczonej do 720p i pamięci podręcznej obrazów o wielkości 40 MiB. Po włączeniu zastępuje efekty wizualne; wyłączenie tej opcji przywraca preferencje dotyczące efektów wizualnych.';
	@override String get detailsTitle => 'Szczegóły wydajności';
	@override String get details => 'Aktywne efekty, limit pamięci podręcznej obrazów i pomiary wydajności przeglądania';
	@override String get effectsTier => 'Poziom aktywnych efektów';
	@override String get imageCache => 'Limit pamięci podręcznej obrazów';
	@override String get measurement => 'Przeglądanie pomiaru';
	@override String get measureInstructions => 'Rozpocznij 20-sekundową próbkę, wróć do ekranu głównego i przeglądaj za pomocą pilota. Wróć tutaj, aby zobaczyć wyniki. Aby porównać, powtórz te same czynności przy włączonym i wyłączonym trybie. Mierzy działanie interfejsu Flutter UI, a nie wydajność dekodera wideo.';
	@override String get startSample => 'Rozpocznij próbkę 20-sekundową';
	@override String get stopSample => 'Zakończ teraz próbkę';
	@override String get sampling => 'Próbkowanie — wróć do strony głównej i przeglądaj. Wyniki zostaną zapisane tutaj.';
	@override String get frames => 'Próbki klatek';
	@override String get slowFrames => 'Ramki przekraczające budżet';
	@override String get buildP95 => 'Czas tworzenia interfejsu użytkownika (95. percentyl)';
	@override String get rasterP95 => 'Czas rastrowy (95. percentyl)';
	@override String get frameBudget => 'Budżet na klatkę';
	@override String get processMemory => 'Pamięć procesu aplikacji na końcu próbki';
	@override String get noFrames => 'Nie przechwycono żadnych wyrenderowanych klatek. Rozpocznij kolejną próbkę i przeglądaj aplikację.';
}

// Path: homeLayout
class _Translations$homeLayout$pl extends Translations$homeLayout$en {
	_Translations$homeLayout$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get upcomingRestoreHint => 'Serial możesz później przywrócić w ustawieniach ekranu głównego.';
	@override String get hideUpcoming => 'Ukryj w nadchodzących odcinkach';
	@override String get hiddenUpcoming => 'Seriale ukryte w nadchodzących odcinkach';
	@override String get noHiddenUpcoming => 'Brak ukrytych seriali';
	@override String get manageStudios => 'Wybierz i zamów studia';
	@override String get manageStudiosDescription => 'Wybierz, które studia mają się pojawiać w tym profilu i zorganizuj ich zamówienie.';
	@override String get studioUnavailable => 'Na stronie głównej pojawiają się tylko studia znalezione w wybranych bibliotekach.';
	@override String get showAllStudios => 'Pokaż wszystkie studia';
	@override String get hideAllStudios => 'Ukryj wszystkie studia';
	@override String get reorderStudio => 'Zmień porządek studia';
	@override String get tvSpotlightStyle => 'Styl wyróżnień';
	@override String get immersiveCinema => 'Kinowe zanurzenie';
	@override String get livingSpotlight => 'Dynamiczne wyróżnienia';
	@override String get landscapeCards => 'Poziomo';
	@override String get posterCards => 'Plakaty';
	@override String get episodeThumbnails => 'Obrazy odcinków w Kontynuuj oglądanie';
	@override String get episodeThumbnailsDescription => 'Wyświetlaj obrazy odcinków zamiast plakatów seriali lub sezonów w opcjach Kontynuuj oglądanie i Następny w kolejce.';
	@override String get spotlightSource => 'Źródło wyróżnionych treści';
	@override String get spotlightSourceDescription => 'For You wykorzystuje aktywność przeglądania tego profilu na tym urządzeniu, a także ulubione i tytuły z biblioteki.';
	@override String get spotlightForYou => 'Dla Ciebie';
	@override String get spotlightForYouDescription => 'Zestawienie tego, co oglądasz, ulubionych, nowych dodatków i trendów, na podstawie aktywności związanej z przeglądaniem tego profilu na tym urządzeniu.';
	@override String get spotlightTrending => 'Trendy';
	@override String get spotlightTrendingDescription => 'Popularne filmy i programy w Twoich bibliotekach.';
	@override String get spotlightContinue => 'Kontynuuj oglądanie';
	@override String get spotlightContinueDescription => 'Rozpoczęte tytuły i odcinki, które możesz kontynuować.';
	@override String get spotlightFavorites => 'Z Twoich ulubionych';
	@override String get spotlightInspired => 'Zainspirowany twoim oglądaniem';
	@override String get spotlightNextUp => 'Następny w kolejce';
	@override String get title => 'Spersonalizuj dom';
	@override String get description => 'Wybierz kolejność wierszy i widoczność dla tego profilu. Wybierz wiersz, aby go przenieść lub ukryć.';
	@override String get rows => 'Rzędy domowe';
	@override String get progressLayout => 'Kontynuuj oglądanie i następny';
	@override String get progressCombined => 'Połączone w jednym rzędzie';
	@override String get progressSeparate => 'Oddzielne rzędy';
	@override String get progressDescription => 'Oddziel następny, jeśli jest obsługiwany przez serwer. Pozostałe serwery pozostają połączone.';
	@override String get visible => 'Widoczne';
	@override String get hidden => 'Ukryty';
	@override String get showRow => 'Pokaż wiersz';
	@override String get hideRow => 'Ukryj wiersz';
	@override String get moveUp => 'Przesuń się w górę';
	@override String get moveRow => 'Przenieś wiersz';
	@override String get moveToTop => 'Przenieś na początek';
	@override String get moveToBottom => 'Przenieś na koniec';
	@override String get undo => 'Cofnij';
	@override String get serverArt => 'Preferuj grafiki z serwera';
	@override String get minimal => 'Minimalny';
	@override String get addRow => 'Dodaj wiersz';
	@override String get cardStyle => 'Styl kart';
	@override String get rowSearch => 'Znajdź wiersz';
	@override String get progressHelp => 'Wznów niedokończone filmy i odcinki lub włącz kolejny odcinek serialu. Wyświetlaj je razem lub w dwóch osobnych wierszach.';
	@override String windowDays({required Object count}) => '${count} dni';
	@override String get moveDown => 'Przesuń w dół';
	@override String get pinnedCollections => 'Przypięte kolekcje';
	@override String get pinInstructions => 'Otwórz menu kolekcji i wybierz Pin do strony głównej. Wybierz tutaj przypiętą kolekcję, aby usunąć jej skrót.';
	@override String get pinCollection => 'Pin do domu';
	@override String get unpinCollection => 'Odepnij od strony głównej';
	@override String get reset => 'Przywróć domyślne wiersze';
	@override String get resetDescription => 'Przywrócić pierwotną kolejność wierszy i wyświetlić wszystkie wiersze dla tego profilu? Twoje przypięte kolekcje zostaną zachowane.';
	@override String get saveFailed => 'Nie można zapisać układu domu. Spróbuj ponownie.';
	@override String get emptyHint => 'Wiersze mogą być ukryte. Otwórz Personalizuj stronę główną, aby wyświetlić je ponownie.';
	@override String get upcomingEpisodes => 'Nadchodzące odcinki';
	@override String get upcomingFavorites => 'Ulubione';
	@override String get upcomingHint => 'Daty emisji są sprawdzane w tle tylko wtedy, gdy ten wiersz jest włączony. Wyniki są ograniczone i mogą nie być jeszcze dostępne na serwerze.';
	@override String get upcomingWatched => 'Obejrzane wcześniej';
	@override String get upcomingAll => 'Wszystkie seriale';
	@override String get upcomingBoth => 'Ulubione i obejrzane wcześniej';
	@override String get upcomingWatchedFavorites => 'Ulubione z postępem oglądania';
	@override String airDate({required Object date}) => 'Data emisji: ${date}';
	@override String get upcomingOff => 'Wyłączone';
}

// Path: screenTime
class _Translations$screenTime$pl extends Translations$screenTime$en {
	_Translations$screenTime$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Czas ekranowy';
	@override String get description => 'Zobacz czas spędzony na oglądaniu wideo na tym profilu';
	@override String get today => 'Dzisiaj';
	@override String get thisWeek => 'W tym tygodniu';
	@override String get thisMonth => 'W tym miesiącu';
	@override String get lessThanMinute => '< 1 min';
	@override String minutes({required Object count}) => '${count} min';
	@override String hours({required Object count}) => '${count} godz';
	@override String hoursMinutes({required Object hours, required Object minutes}) => '${hours} godz. ${minutes} min.';
}

// Path: activityStats
class _Translations$activityStats$pl extends Translations$activityStats$en {
	_Translations$activityStats$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Przeglądanie statystyk';
	@override String get period => 'Okres';
	@override String get last7Days => '7 dni';
	@override String get last30Days => '30 dni';
	@override String get last90Days => '90 dni';
	@override String get thisYear => 'Rok';
	@override String get allTime => 'Wszystko';
	@override String get heroAllTime => 'Cały czas';
	@override String get heroDailyAverage => 'Średnia dzienna';
	@override String get consistency => 'Spójność';
	@override String get currentStreak => 'Aktualna passa';
	@override String dayCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n,
		one: 'Dzień ${n}',
		few: '${n} dni',
		many: '${n} dni',
		other: '${n} dni',
	);
	@override String get longestStreak => 'Najdłuższa passa';
	@override String get bestDay => 'Najlepszy dzień';
	@override String get bestWeek => 'Najlepszy tydzień';
	@override String get trendTitle => 'Czas oglądania';
	@override String get trendToday => 'Dzisiaj';
	@override String gapDetail({required Object stat, required Object range}) => '${stat} na ${range}';
	@override String get patternsTitle => 'Twoje wzory';
	@override String mostlyKind({required Object kind}) => 'Głównie ${kind}';
	@override String get weekdayTitle => 'Do dnia powszedniego';
	@override String get hoursTitle => 'Według pory dnia';
	@override String get amLabel => 'AM';
	@override String get pmLabel => 'PM';
	@override String get kindsTitle => 'Według kategorii';
	@override String get kindMovie => 'Filmy';
	@override String get kindTv => 'Telewizor';
	@override String get kindLiveTv => 'Telewizja na żywo';
	@override String get kindMusic => 'Muzyka';
	@override String get kindOther => 'Inne';
	@override String get topTitlesTitle => 'Najczęściej oglądane';
	@override String get sessionsTitle => 'Ostatnie sesje';
	@override String get recentViewingTitle => 'Ostatnie oglądanie';
	@override String get recentViewingHint => 'Całkowity czas oglądania w wybranym okresie. Daty pokazują ostatnią oglądalność.';
	@override String get showMore => 'Pokaż więcej';
	@override String get sessionNoTitle => 'Niezidentyfikowane odtwarzanie';
	@override String get emptyTitle => 'Jeszcze nic tu nie ma';
	@override String get emptyBody => 'Obejrzyj coś, a Twoje statystyki będą się tutaj gromadzić.';
	@override String get noDataInPeriod => 'W tym okresie nie nagrano żadnego odtwarzania.';
	@override String get patternsTab => 'Statystyki';
	@override String get moviesFilter => 'Filmy';
	@override String get episodesFilter => 'Odcinki';
	@override String titlesPlayed({required Object count}) => 'Odtworzono ${count} tytułów · odcinki liczone osobno';
	@override String get previousPeriod => 'Poprzedni okres';
	@override String get datesFilter => 'Daty';
	@override String lifetimeSummary({required Object total, required Object average}) => 'Łącznie: ${total} · Średnia dzienna: ${average}';
	@override String get dailyAverage => 'Średnia dzienna';
	@override String get allKinds => 'Wszystkie';
	@override String get titlesPlayedLabel => 'Odtworzone tytuły';
	@override String get ledgerScope => 'Aktywność pochodzi z lokalnego rejestru odtwarzania tego profilu w Luroka. Historia serwera i odtwarzanie w innych aplikacjach nie są uwzględniane.';
	@override String chartScale({required Object duration}) => 'Skala: 0 – ${duration}';
	@override String get gettingStarted => 'Dane o aktywności są zbierane. Wzorce oglądania pojawią się po kilku aktywnych dniach.';
	@override String get history => 'Historia';
	@override String get insufficientHistory => 'Za mało danych';
	@override String get monthlyRecap => 'Podsumowanie miesiąca';
	@override String get noMatches => 'Brak aktywności pasującej do filtrów.';
	@override String get activeDays => 'Aktywne dni';
	@override String get measurementHint => 'Czas oznacza zarejestrowane odtwarzanie, a nie liczbę ukończonych tytułów.';
	@override String get historyError => 'Nie udało się wczytać historii. Spróbuj ponownie.';
	@override String get watchedPeriod => 'Obejrzano w tym okresie';
	@override String monthWatched({required Object duration}) => 'Obejrzano ${duration} w tym miesiącu';
	@override String get drillDown => 'Zobacz aktywność w tych dniach';
	@override String get searchHistory => 'Szukaj w historii oglądania';
	@override String get clearDates => 'Wyczyść daty';
	@override String get playedHint => 'Odcinki są liczone osobno. Czas odtwarzania nie oznacza ukończenia.';
	@override String get allHistory => 'Zobacz całą historię';
	@override String get overview => 'Przegląd';
}

// Path: search
class _Translations$search$pl extends Translations$search$en {
	_Translations$search$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get bestMatch => 'Najlepszy wynik';
	@override String get voice => 'Wyszukiwanie głosowe';
	@override String get hint => 'Szukaj filmów, seriali, muzyki...';
	@override String get tryDifferentTerm => 'Spróbuj innego wyszukiwania';
	@override String get searchYourMedia => 'Przeszukaj swoje media';
	@override String get enterTitleActorOrKeyword => 'Wprowadź tytuł, aktora lub słowo kluczowe';
	@override String get people => 'Ludzie';
	@override String get recentSearches => 'Ostatnie wyszukiwania';
	@override String get clearHistory => 'Wyczyść historię';
}

// Path: hotkeys
class _Translations$hotkeys$pl extends Translations$hotkeys$en {
	_Translations$hotkeys$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String setShortcutFor({required Object actionName}) => 'Ustaw skrót dla ${actionName}';
	@override String get clearShortcut => 'Wyczyść skrót';
	@override String get noShortcutSet => 'Brak ustawionego skrótu';
	@override String get currentShortcut => 'Bieżący skrót:';
	@override String get pressToRecord => 'Wybierz, aby zapisać skrót klawiszowy';
	@override String get recordingShortcut => 'Naciśnij teraz skrót klawiszowy';
	@override late final _Translations$hotkeys$actions$pl actions = _Translations$hotkeys$actions$pl._(_root);
}

// Path: fileInfo
class _Translations$fileInfo$pl extends Translations$fileInfo$en {
	_Translations$fileInfo$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Informacje o pliku';
	@override String get overview => 'Przegląd';
	@override String get video => 'Wideo';
	@override String get audio => 'Audio';
	@override String get subtitles => 'Napisy';
	@override String get images => 'Obrazy osadzone';
	@override String get dataStreams => 'Strumienie danych';
	@override String get lyrics => 'Teksty';
	@override String get file => 'Plik';
	@override String get attachments => 'Załączniki';
	@override String get delivery => 'Dostarczanie';
	@override String versionCounter({required Object index, required Object count}) => 'Wersja ${index} z ${count}';
	@override String fileCounter({required Object index, required Object count}) => 'Plik ${index} z ${count}';
	@override String get noStreams => 'Serwer nie zgłosił żadnych strumieni dla tego pliku.';
	@override String get copyPath => 'Kopiuj ścieżkę';
	@override String get pathCopied => 'Skopiowano ścieżkę pliku';
	@override String get codec => 'Kodek';
	@override String get codecTag => 'Tag kodeka';
	@override String get resolution => 'Rozdzielczość';
	@override String get codedResolution => 'Rozdzielczość kodowania';
	@override String get bitrate => 'Przepływność';
	@override String get frameRate => 'Klatki na sekundę';
	@override String get rotation => 'Rotacja';
	@override String get comment => 'Komentarz';
	@override String get audioDescription => 'Audiodeskrypcja';
	@override String get headerCompression => 'Kompresja nagłówka';
	@override String get sidecarFile => 'Plik towarzyszący';
	@override String get transportTimestamp => 'Znacznik czasu transportu';
	@override String get displayOffset => 'Przesunięcie wyświetlania';
	@override String get previewFailureCode => 'Kod błędu podglądu';
	@override String get previewRetries => 'Ponowne próby podglądu';
	@override String get aspectRatio => 'Proporcje';
	@override String get pixelAspectRatio => 'Współczynnik proporcji pikseli';
	@override String get profile => 'Profil';
	@override String get level => 'Poziom';
	@override String get bitDepth => 'Głębia bitowa';
	@override String get pixelFormat => 'Format pikseli';
	@override String get colorSpace => 'Przestrzeń kolorów';
	@override String get colorRange => 'Zakres kolorów';
	@override String get colorPrimaries => 'Kolory podstawowe';
	@override String get colorTransfer => 'Przenoszenie kolorów';
	@override String get chromaSubsampling => 'Podpróbkowanie chrominancji';
	@override String get chromaLocation => 'Położenie chrominancji';
	@override String get scanType => 'Typ skanowania';
	@override String get interlaced => 'Z przeplotem';
	@override String get anamorphic => 'Anamorficzny';
	@override String get referenceFrames => 'Klatki referencyjne';
	@override String get dynamicRange => 'Zakres dynamiczny';
	@override String get dolbyVision => 'Dolby Vision';
	@override String get dolbyVisionLevel => 'Poziom Dolby Vision';
	@override String get dolbyVisionVersion => 'Wersja Dolby Vision';
	@override String get dolbyVisionLayers => 'Warstwy Dolby Vision';
	@override String get baseLayerCompatibility => 'Zgodność warstwy bazowej';
	@override String get avcBitstream => 'Strumień bitowy AVC';
	@override String get nalLengthSize => 'Rozmiar długości NAL';
	@override String get scalingMatrix => 'Własna macierz skalowania';
	@override String get streamIdentifier => 'Identyfikator strumienia';
	@override String get streamIndex => 'Indeks strumienia';
	@override String get streamId => 'ID strumienia';
	@override String get language => 'Język';
	@override String get languageCode => 'Kod języka';
	@override String get streamTitle => 'Tytuł ścieżki';
	@override String get channels => 'Kanały';
	@override String get sampleRate => 'Częstotliwość próbkowania';
	@override String get spatialAudio => 'Dźwięk przestrzenny';
	@override String get textBased => 'Tekstowy';
	@override String get subtitleFormat => 'Format pliku towarzyszącego';
	@override String get provider => 'Dostawca';
	@override String get matchScore => 'Wynik dopasowania';
	@override String get externalDelivery => 'Może być dostarczany osobno';
	@override String get sidecarPath => 'Ścieżka pliku towarzyszącego';
	@override String get sourceStream => 'Skopiowano z';
	@override String get temporary => 'Tymczasowy';
	@override String get timeBase => 'Baza czasu';
	@override String get overallBitrate => 'Całkowita przepływność';
	@override String get path => 'Ścieżka';
	@override String get fileName => 'Nazwa pliku';
	@override String get size => 'Rozmiar';
	@override String get totalSize => 'Całkowity rozmiar';
	@override String get container => 'Kontener';
	@override String get duration => 'Czas trwania';
	@override String get previewThumbnails => 'Miniatury podglądu';
	@override String get previewIndex => 'Indeks podglądu';
	@override String get packetLength => 'Długość pakietu';
	@override String get filePresent => 'Plik obecny';
	@override String get fileReadable => 'Czytelny dla serwera';
	@override String get streamPath => 'Ścieżka strumienia';
	@override String get optimizedForStreaming => 'Zoptymalizowane do strumieniowania';
	@override String get has64bitOffsets => 'Przesunięcia 64-bitowe';
	@override String get protocol => 'Protokół';
	@override String get mediaType => 'Typ multimediów';
	@override String get sourceKind => 'Rodzaj źródła';
	@override String get optimizedVersion => 'Zoptymalizowana wersja';
	@override String get optimizationTarget => 'Cel optymalizacji';
	@override String get deletedAt => 'Usunięto';
	@override String get remoteSource => 'Źródło zdalne';
	@override String get infiniteStream => 'Nieskończony strumień';
	@override String get directPlay => 'Odtwarzanie bezpośrednie';
	@override String get directStream => 'Bezpośrednie strumieniowanie';
	@override String get transcoding => 'Transkodowanie';
	@override String get etag => 'ETag';
	@override String get versionId => 'ID wersji';
	@override String get fileId => 'ID pliku';
	@override String get defaultAudioTrack => 'Domyślna ścieżka audio';
	@override String get defaultSubtitleTrack => 'Domyślna ścieżka napisów';
	@override String get subtitlesOff => 'Wył.';
	@override String get flagDefault => 'Domyślna';
	@override String get flagForced => 'Wymuszone';
	@override String get flagSelected => 'Wybrana';
	@override String get flagExternal => 'Zewnętrzne';
	@override String get flagHearingImpaired => 'Dla niesłyszących';
	@override String get flagDub => 'Dubbing';
	@override String get flagOriginal => 'Oryginalna';
	@override String get channelsMono => 'Mono';
	@override String dolbyVisionProfile({required Object profile}) => 'Profil ${profile}';
}

// Path: mediaMenu
class _Translations$mediaMenu$pl extends Translations$mediaMenu$en {
	_Translations$mediaMenu$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get markAsWatched => 'Oznacz jako obejrzane';
	@override String get markAsUnwatched => 'Oznacz jako nieobejrzane';
	@override String get clearProgress => 'Wyraźny postęp';
	@override String get removeFromContinueWatching => 'Usuń z kontynuowania oglądania';
	@override String get viewDetails => 'Pokaż szczegóły';
	@override String get goToSeries => 'Przejdź do serialu';
	@override String get shufflePlay => 'Odtwarzanie losowe';
	@override String get shuffleNotAvailableOffline => 'Odtwarzanie losowe nie jest dostępne offline';
	@override String get fileInfo => 'Informacje o pliku';
	@override String get deleteEpisodeFromServer => 'Usuń odcinek z serwera';
	@override String get deleteSeasonFromServer => 'Usuń sezon z serwera';
	@override String get deleteShowFromServer => 'Usuń serial z serwera';
	@override String get deleteMovieFromServer => 'Usuń film z serwera';
	@override String get deleteEpisodeTitle => 'Usunąć ten odcinek?';
	@override String get deleteSeasonTitle => 'Usunąć ten sezon?';
	@override String get deleteShowTitle => 'Usunąć ten serial?';
	@override String get deleteMovieTitle => 'Usunąć ten film?';
	@override String get deleteEpisodeConfirm => 'Usuń odcinek';
	@override String get deleteSeasonConfirm => 'Usuń sezon';
	@override String get deleteShowConfirm => 'Usuń serial';
	@override String get deleteMovieConfirm => 'Usuń film';
	@override String get deleteAnyway => 'Usuń mimo to';
	@override String confirmDeleteTarget({required Object title}) => 'Trwale usunąć ${title} z Twojego serwera?';
	@override String get deleteMultipleWarning => 'Obejmuje to wszystkie odcinki i ich pliki.';
	@override String deleteEpisodeCountWarning({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n,
		one: 'Usunięty zostanie ${n} odcinek w nim oraz jego plik.',
		few: 'Usunięte zostaną ${n} odcinki w nim oraz ich pliki.',
		many: 'Usuniętych zostanie ${n} odcinków w nim oraz ich pliki.',
		other: 'Usuniętych zostanie ${n} odcinka w nim oraz ich pliki.',
	);
	@override String deleteMultiPartWarning({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n,
		one: 'Ten element jest przechowywany jako ${n} plik, który zostanie usunięty.',
		few: 'Ten element jest przechowywany w ${n} plikach, które wszystkie zostaną usunięte.',
		many: 'Ten element jest przechowywany w ${n} plikach, które wszystkie zostaną usunięte.',
		other: 'Ten element jest przechowywany w ${n} pliku, który zostanie usunięty.',
	);
	@override String deleteSharedFileHeading({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n,
		one: 'W tym samym pliku przechowywany jest jeszcze ${n} inny odcinek, który również zostanie usunięty:',
		few: 'W tym samym pliku przechowywane są jeszcze ${n} inne odcinki, które również zostaną usunięte:',
		many: 'W tym samym pliku przechowywanych jest jeszcze ${n} innych odcinków, które również zostaną usunięte:',
		other: 'W tym samym pliku przechowywany jest jeszcze ${n} innego odcinka, który również zostanie usunięty:',
	);
	@override String get deleteScopeUnverifiedProbeFailed => 'Luroka nie mogło sprawdzić, które pliki zostaną usunięte, więc może usunąć więcej niż element wymieniony powyżej. Anuluj i spróbuj ponownie albo usuń mimo to.';
	@override String get deleteScopeUnverifiedNoFileInfo => 'Twój serwer nie podał informacji o plikach tego elementu, więc Luroka nie może sprawdzić, które pliki zostaną usunięte. Może usunąć więcej niż element wymieniony powyżej.';
	@override String get mediaDeletedSuccessfully => 'Usunięto element multimedialny';
	@override String get mediaFailedToDelete => 'Nie udało się usunąć elementu multimedialnego';
	@override String get rate => 'Oceń';
	@override String get playFromBeginning => 'Odtwórz od początku';
	@override String get playVersion => 'Odtwórz wersję...';
	@override String get removeFromNextUp => 'Usuń z następnych';
}

// Path: rateSheet
class _Translations$rateSheet$pl extends Translations$rateSheet$en {
	_Translations$rateSheet$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Oceń';
	@override String get server => 'Serwer';
	@override String get favorite => 'Dodaj do ulubionych';
	@override String get favorited => 'Dodano do ulubionych';
	@override String get saved => 'Zapisano';
	@override String get notAvailable => 'Nie znaleziono dopasowania';
	@override String get noConnectedServices => 'Połącz usługę w Ustawieniach, aby tam oceniać.';
	@override String get addFavorite => 'Dodaj do ulubionych';
	@override String get removeFavorite => 'Usuń z ulubionych';
}

// Path: accessibility
class _Translations$accessibility$pl extends Translations$accessibility$en {
	_Translations$accessibility$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String mediaCardMovie({required Object title}) => '${title}, film';
	@override String mediaCardShow({required Object title}) => '${title}, serial TV';
	@override String mediaCardEpisode({required Object title, required Object episodeInfo}) => '${title}, ${episodeInfo}';
	@override String mediaCardSeason({required Object title, required Object seasonInfo}) => '${title}, ${seasonInfo}';
	@override String get mediaCardWatched => 'obejrzane';
	@override String mediaCardPartiallyWatched({required Object percent}) => 'obejrzano w ${percent} procentach';
	@override String get mediaCardUnwatched => 'nieobejrzane';
	@override String get tapToPlay => 'Dotknij, aby odtworzyć';
	@override String get decrease => 'Zmniejsz';
	@override String get increase => 'Zwiększ';
	@override String decreaseValue({required Object label}) => 'Zmniejsz ${label}';
	@override String increaseValue({required Object label}) => 'Zwiększ ${label}';
	@override String get hue => 'Odcień';
	@override String get saturation => 'Nasycenie';
	@override String get brightness => 'Jasność';
	@override String get hexColor => 'Kolor szesnastkowy';
	@override String get expandText => 'Rozwiń tekst';
	@override String get collapseText => 'Zwiń tekst';
	@override String get alphabetNavigation => 'Nawigacja alfabetyczna';
	@override String get alphabetScrollHint => 'Przesuń w górę lub w dół, aby przejść o literę';
	@override String rowColumnPosition({required Object row, required Object rowCount, required Object column, required Object columnCount}) => 'Wiersz ${row} z ${rowCount}, kolumna ${column} z ${columnCount}';
	@override String rowPosition({required Object row, required Object rowCount}) => 'Wiersz ${row} z ${rowCount}';
	@override String get autoScrollPlay => 'Uruchom automatyczne przewijanie';
	@override String get autoScrollPause => 'Wstrzymaj automatyczne przewijanie';
	@override String get hueShort => 'H';
	@override String get saturationShort => 'S';
	@override String get valueShort => 'V';
}

// Path: tooltips
class _Translations$tooltips$pl extends Translations$tooltips$en {
	_Translations$tooltips$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get shufflePlay => 'Odtwarzanie losowe';
	@override String get playTrailer => 'Odtwórz zwiastun';
	@override String get markAsWatched => 'Oznacz jako obejrzane';
	@override String get markAsUnwatched => 'Oznacz jako nieobejrzane';
}

// Path: audioTracks
class _Translations$audioTracks$pl extends Translations$audioTracks$en {
	_Translations$audioTracks$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String track({required Object n}) => 'Ścieżka audio ${n}';
}

// Path: videoControls
class _Translations$videoControls$pl extends Translations$videoControls$en {
	_Translations$videoControls$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get audioLabel => 'Audio';
	@override String get subtitlesLabel => 'Napisy';
	@override String addTime({required Object amount, required Object unit}) => '+${amount}${unit}';
	@override String get letterbox => 'Pasy wokół obrazu';
	@override String get fillScreen => 'Wypełnij ekran';
	@override String get stretch => 'Rozciągnij';
	@override String get lockRotation => 'Zablokuj obrót';
	@override String get unlockRotation => 'Odblokuj obrót';
	@override String get timerActive => 'Wyłącznik aktywny';
	@override String playbackWillPauseIn({required Object duration}) => 'Odtwarzanie zatrzyma się za ${duration}';
	@override String get sleepTimerEndOfVideo => 'Koniec bieżącego wideo';
	@override String get sleepTimerStopAtHeader => 'Zatrzymaj o';
	@override String get sleepTimerDurationHeader => 'Minutnik';
	@override String get playbackWillPauseAtEnd => 'Odtwarzanie zatrzyma się na końcu tego wideo';
	@override String get stillWatching => 'Nadal oglądasz?';
	@override String pausingIn({required Object seconds}) => 'Pauza za ${seconds}s';
	@override String get continueWatching => 'Kontynuuj';
	@override String get autoPlayNext => 'Automatycznie odtwórz następny';
	@override String get playNext => 'Odtwórz następny';
	@override String get playButton => 'Odtwórz';
	@override String get pauseButton => 'Pauza';
	@override String get playbackPaused => 'Wstrzymano';
	@override String get playbackResumed => 'Odtwarzanie';
	@override String get loadingVideo => 'Ładowanie wideo';
	@override String get showPlaybackControls => 'Pokaż elementy sterujące odtwarzaniem';
	@override String get hidePlaybackControls => 'Ukryj elementy sterujące odtwarzaniem';
	@override String seekBackwardButton({required Object seconds}) => 'Przewiń do tyłu o ${seconds} sekund';
	@override String seekForwardButton({required Object seconds}) => 'Przewiń do przodu o ${seconds} sekund';
	@override String get previousButton => 'Poprzedni odcinek';
	@override String get nextButton => 'Następny odcinek';
	@override String get previousChapterButton => 'Poprzedni rozdział';
	@override String get nextChapterButton => 'Następny rozdział';
	@override String get muteButton => 'Wycisz';
	@override String get unmuteButton => 'Wyłącz wyciszenie';
	@override String get settingsButton => 'Ustawienia odtwarzania';
	@override String get infoButton => 'Informacje';
	@override String get tracksButton => 'Audio i napisy';
	@override String get chaptersButton => 'Rozdziały';
	@override String get versionQualityButton => 'Wersja i jakość';
	@override String get versionColumnHeader => 'Wersja';
	@override String get qualityColumnHeader => 'Jakość';
	@override String get qualityOriginal => 'Oryginalna';
	@override String qualityPresetLabel({required Object resolution, required Object bitrate}) => '${resolution}p ${bitrate} Mbps';
	@override String qualityBitrateLabel({required Object bitrate}) => '${bitrate} Mb/s';
	@override String get subtitleOptions => 'Opcje napisów';
	@override String get transcodeUnavailableFallback => 'Transkodowanie niedostępne — odtwarzanie w oryginalnej jakości';
	@override String get subtitleUnavailableFallback => 'Nie udało się wczytać wybranych napisów — odtwarzanie jest kontynuowane bez napisów';
	@override String get pipButton => 'Tryb obraz w obrazie';
	@override String get aspectRatioButton => 'Proporcje';
	@override String get ambientLighting => 'Oświetlenie otoczenia';
	@override String get fullscreenButton => 'Wejdź w pełny ekran';
	@override String get exitFullscreenButton => 'Wyjdź z pełnego ekranu';
	@override String get alwaysOnTopButton => 'Zawsze na wierzchu';
	@override String get rotationLockButton => 'Blokada obrotu';
	@override String get lockScreen => 'Zablokuj ekran';
	@override String get screenLockButton => 'Blokada ekranu';
	@override String get longPressToUnlock => 'Przytrzymaj, aby odblokować';
	@override String get timelineSlider => 'Oś czasu wideo';
	@override String get volumeSlider => 'Poziom głośności';
	@override String endsAt({required Object time}) => 'Kończy się o ${time}';
	@override String get pipActive => 'Odtwarzanie w trybie obraz w obrazie';
	@override String get pipFailed => 'Nie udało się uruchomić trybu obraz w obrazie';
	@override String get screenshotSaved => 'Zrzut ekranu zapisany';
	@override String get screenshotFailed => 'Nie udało się zrobić zrzutu ekranu';
	@override String zoomPercent({required Object percent}) => 'Powiększenie ${percent}%';
	@override String volumePercent({required Object percent}) => 'Głośność ${percent}%';
	@override late final _Translations$videoControls$pipErrors$pl pipErrors = _Translations$videoControls$pipErrors$pl._(_root);
	@override String get chapters => 'Rozdziały';
	@override String get noChaptersAvailable => 'Brak dostępnych rozdziałów';
	@override String get queue => 'Kolejka';
	@override String get noQueueItems => 'Brak elementów w kolejce';
	@override String get noAudioDevicesAvailable => 'Brak dostępnych urządzeń audio';
	@override String get searchSubtitles => 'Szukaj napisów';
	@override String get language => 'Język';
	@override String get noSubtitlesFound => 'Nie znaleziono napisów';
	@override String get subtitleDownloaded => 'Napisy pobrane';
	@override String get subtitleDownloadedNotApplied => 'Napisy zostały pobrane, ale nie można ich było wybrać';
	@override String get subtitleDownloadFailed => 'Nie udało się pobrać napisów';
	@override String get searchLanguages => 'Szukaj języków...';
	@override String get skipIntro => 'Pomiń intro';
	@override String get skipCredits => 'Pomiń napisy końcowe';
	@override String get nextEpisode => 'Następny odcinek';
	@override String subtitleTrack({required Object n}) => 'Ścieżka ${n}';
	@override String subtitleFile({required Object name}) => 'Napisy ${name}';
	@override String forcedTrack({required Object label}) => '${label} (wymuszone)';
	@override String get osdSubtitlesOff => 'Napisy: wył.';
	@override String osdSubtitles({required Object track}) => 'Napisy: ${track}';
	@override String osdAudio({required Object track}) => 'Audio: ${track}';
}

// Path: messages
class _Translations$messages$pl extends Translations$messages$en {
	_Translations$messages$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get markedAsWatched => 'Oznaczono jako obejrzane';
	@override String get markedAsUnwatched => 'Oznaczono jako nieobejrzane';
	@override String get markedAsWatchedOffline => 'Oznaczono jako obejrzane (zsynchronizuje się po połączeniu)';
	@override String get markedAsUnwatchedOffline => 'Oznaczono jako nieobejrzane (zsynchronizuje się po połączeniu)';
	@override String autoRemovedWatchedDownload({required Object title}) => 'Automatycznie usunięto: ${title}';
	@override String autoRemovedWatchedDownloads({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n,
		one: 'Automatycznie usunięto ${n} obejrzane pobranie',
		few: 'Automatycznie usunięto ${n} obejrzane pobrania',
		many: 'Automatycznie usunięto ${n} obejrzanych pobrań',
		other: 'Automatycznie usunięto ${n} obejrzanego pobrania',
	);
	@override String get removedFromContinueWatching => 'Usunięto z kontynuowania oglądania';
	@override String errorLoading({required Object error}) => 'Błąd: ${error}';
	@override String get searchPartialResults => 'Niektórych serwerów multimediów nie udało się przeszukać. Wyświetlane są dostępne wyniki.';
	@override String get streamInterrupted => 'Strumień został przerwany. Naciśnij odtwarzanie lub przewiń, aby spróbować ponownie.';
	@override String get liveStreamInterrupted => 'Transmisja na żywo została przerwana. Naciśnij odtwarzanie, aby spróbować ponownie.';
	@override String get fileInfoNotAvailable => 'Informacje o pliku niedostępne';
	@override String get playbackAuthenticationRequired => 'Zaloguj się ponownie na serwerze multimediów, aby odtworzyć ten element.';
	@override String get playbackServerUnavailable => 'Serwer multimediów jest niedostępny. Spróbuj ponownie później.';
	@override String get playbackDataInvalid => 'Serwer zwrócił nieprawidłowe informacje o odtwarzaniu.';
	@override String get playbackCancelled => 'Odtwarzanie zostało anulowane.';
	@override String get playbackFailed => 'Nie udało się rozpocząć odtwarzania.';
	@override String playbackFailedDetail({required Object error}) => 'Nie udało się rozpocząć odtwarzania: ${error}';
	@override String get audioOutputFailed => 'Wyjście audio przestało odpowiadać. Sprawdź połączenie audio telewizora lub amplitunera; jeśli inne aplikacje też nie mają dźwięku, uruchom urządzenie ponownie.';
	@override String get mediaUnavailable => 'Ta treść nie jest już dostępna.';
	@override String errorLoadingFileInfo({required Object error}) => 'Błąd ładowania informacji o pliku: ${error}';
	@override String get errorLoadingSeries => 'Błąd ładowania serialu';
	@override String get musicNotSupported => 'Odtwarzanie muzyki nie jest jeszcze obsługiwane';
	@override String get noDescriptionAvailable => 'Brak dostępnego opisu';
	@override String get noProfilesAvailable => 'Brak dostępnych profili';
	@override String get contactAdminForProfiles => 'Skontaktuj się z administratorem serwera, aby dodać profile';
	@override String get unableToDetermineLibrarySection => 'Nie można określić sekcji biblioteki dla tego elementu';
	@override String get logsCleared => 'Logi wyczyszczone';
	@override String get logsCopied => 'Logi skopiowane do schowka';
	@override String get noLogsAvailable => 'Brak dostępnych logów';
	@override String libraryScanning({required Object title}) => 'Skanowanie "${title}"...';
	@override String libraryScanStarted({required Object title}) => 'Rozpoczęto skanowanie biblioteki "${title}"';
	@override String libraryScanFailed({required Object error}) => 'Nie udało się zeskanować biblioteki: ${error}';
	@override String metadataRefreshing({required Object title}) => 'Odświeżanie metadanych "${title}"...';
	@override String metadataRefreshStarted({required Object title}) => 'Rozpoczęto odświeżanie metadanych "${title}"';
	@override String metadataRefreshFailed({required Object error}) => 'Nie udało się odświeżyć metadanych: ${error}';
	@override String get logoutConfirm => 'Czy na pewno chcesz się wylogować?';
	@override String get logoutDeviceConfirm => 'Wylogować się z Luroka na tym urządzeniu? Wszystkie profile, w tym profile dzieci, konta serwerów i pobrane multimedia, zostaną usunięte z tego urządzenia. Możesz zalogować się ponownie później.';
	@override String get noSeasonsFound => 'Nie znaleziono sezonów';
	@override String get seasonsLoadFailed => 'Nie udało się załadować sezonów';
	@override String get noEpisodesFound => 'Nie znaleziono odcinków w pierwszym sezonie';
	@override String get noEpisodesFoundGeneral => 'Nie znaleziono odcinków';
	@override String get episodesLoadFailed => 'Nie udało się załadować odcinków';
	@override String get noResultsFound => 'Nie znaleziono wyników';
	@override String sleepTimerSet({required Object label}) => 'Wyłącznik czasowy ustawiony na ${label}';
	@override String get noItemsAvailable => 'Brak dostępnych elementów';
	@override String get failedToCreatePlayQueueNoItems => 'Nie udało się utworzyć kolejki odtwarzania — brak elementów';
	@override String failedPlayback({required Object action, required Object error}) => 'Nie udało się ${action}: ${error}';
	@override String get switchingToCompatiblePlayer => 'Przełączanie na kompatybilny odtwarzacz...';
	@override String get serverLimitTitle => 'Odtwarzanie nie powiodło się';
	@override String get serverLimitBody => 'Błąd serwera (HTTP 500). Limit przepustowości/transkodowania prawdopodobnie odrzucił tę sesję. Poproś właściciela o zmianę.';
	@override String get mediaUnreadableTitle => 'Plik niedostępny';
	@override String get mediaUnreadableBody => 'Serwer znalazł ten element, ale nie mógł odczytać jego pliku (HTTP 404). Plik został prawdopodobnie przeniesiony, usunięty albo jego pamięć masowa jest niedostępna. Poproś właściciela serwera o sprawdzenie pliku i ponowne przeskanowanie biblioteki.';
	@override String get serverBusyTitle => 'Strumień niedostępny';
	@override String get serverBusyBody => 'Serwer wielokrotnie odmawiał strumieniowania tego pliku (HTTP 503). Być może jest ponownie uruchamiany lub zajęty albo magazyn danych zawierający plik jest offline. Spróbuj ponownie za chwilę — jeśli problem będzie się powtarzać, poproś właściciela serwera o sprawdzenie serwera i magazynu danych zawierającego plik.';
	@override String get playbackNotAllowedTitle => 'Odtwarzanie niedozwolone';
	@override String get playbackNotAllowedBody => 'Serwer odmówił strumieniowania tego elementu (HTTP 403). Twoje konto może nie mieć uprawnień do jego odtwarzania albo serwer może zezwalać na odtwarzanie tylko w swojej sieci lokalnej.';
	@override String get logsUploaded => 'Logi przesłane';
	@override String get logsUploadFailed => 'Nie udało się przesłać logów';
	@override String get logId => 'ID logu';
	@override String get burnedSubtitlesUseMenu => 'Napisy są wtopione w ten strumień. Zmień je w menu napisów.';
	@override String get noVideoUrl => 'Brak dostępnego adresu URL wideo';
	@override String get playbackNoMediaSources => 'Serwer nie zwrócił żadnych możliwych do odtworzenia źródeł multimediów';
	@override String get playbackDataNotPrepared => 'Odtwarzanie rozpoczęło się, zanim dane były gotowe';
	@override String get streamSelectionUnavailable => 'Wybór strumieni nie jest dostępny dla tego źródła';
	@override String get streamSelectionFailed => 'Nie udało się zastosować wybranych strumieni';
	@override String get trackSelectionNotRemembered => 'Ten wybór ścieżki dotyczy tylko bieżącego odtwarzania.';
	@override String get serverUnavailableForProfile => 'Brak dostępnego serwera dla aktywnego profilu';
	@override String get logSupportReference => 'Numer zgłoszenia';
	@override String get copyFullLogId => 'Kopiuj pełny identyfikator dziennika';
}

// Path: sourceLibraries
class _Translations$sourceLibraries$pl extends Translations$sourceLibraries$en {
	_Translations$sourceLibraries$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Twoje serwery i biblioteki';
	@override String get description => 'Wybierz biblioteki, których Luroka używa do celów domowych, wyszukiwania, sprawdzania dostępności i studiów. Kolejność rzędu głównego jest dostosowywana osobno.';
	@override String get partial => 'Niektórych serwerów nie udało się sprawdzić. Zapisane przez Ciebie wybory dotyczące tych bibliotek zostaną zachowane. Odśwież, aby spróbować ponownie.';
	@override String get loadFailed => 'Nie można załadować bibliotek. Sprawdź połączenie i spróbuj ponownie.';
	@override String get notSelected => 'Niedostępne w wybranych bibliotekach.';
	@override String get checkOthers => 'Sprawdź inne podłączone źródła';
	@override String get otherSources => 'Dostępne w innych podłączonych źródłach';
	@override String get playOnce => 'Zagraj raz';
	@override String get includeLibrary => 'Dołącz tę bibliotekę';
	@override String get noOthers => 'Nie znaleziono żadnych kopii w innych podłączonych źródłach.';
	@override String get chooseOne => 'Aby kontynuować, wybierz co najmniej jedną bibliotekę.';
}

// Path: subtitlingStyling
class _Translations$subtitlingStyling$pl extends Translations$subtitlingStyling$en {
	_Translations$subtitlingStyling$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get text => 'Tekst';
	@override String get border => 'Obramowanie';
	@override String get background => 'Tło';
	@override String get fontSize => 'Rozmiar czcionki';
	@override String get textColor => 'Kolor tekstu';
	@override String get borderSize => 'Rozmiar obramowania';
	@override String get borderColor => 'Kolor obramowania';
	@override String get backgroundOpacity => 'Przezroczystość tła';
	@override String get backgroundColor => 'Kolor tła';
	@override String get position => 'Pozycja';
	@override String get assOverride => 'Nadpisywanie ASS';
	@override String get overrideScale => 'Skaluj';
	@override String get overrideForce => 'Wymuś';
	@override String get overrideStrip => 'Usuń style';
	@override String get positionTop => 'Góra';
	@override String get positionBottom => 'Dół';
	@override String get useMargins => 'Użyj marginesów';
	@override String get useMarginsDescription => 'Pozwól napisom tekstowym pojawiać się w przestrzeni poza wideo. Napisy stylizowane mogą zachować pierwotne położenie.';
	@override String get anchorToScreen => 'Zakotwicz na ekranie';
	@override String get anchorToScreenDescription => 'Wyświetlaj napisy tekstowe na czarnych pasach poniżej obrazu panoramicznego';
	@override String get bold => 'Pogrubienie';
	@override String get italic => 'Kursywa';
	@override String get renderResolution => 'Rozdzielczość renderowania';
	@override String get renderResolutionScreen => 'Rozdzielczość ekranu';
	@override String get renderResolutionVideo => 'Rozdzielczość wideo';
}

// Path: mpvConfig
class _Translations$mpvConfig$pl extends Translations$mpvConfig$en {
	_Translations$mpvConfig$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'mpv.conf';
	@override String get description => 'Zaawansowane ustawienia odtwarzacza wideo';
	@override String get presets => 'Ustawienia wstępne';
	@override String get noPresets => 'Brak zapisanych ustawień wstępnych';
	@override String get saveAsPreset => 'Zapisz jako ustawienie wstępne...';
	@override String get presetName => 'Nazwa ustawienia wstępnego';
	@override String get presetNameHint => 'Wprowadź nazwę tego ustawienia wstępnego';
	@override String get loadPreset => 'Wczytaj';
	@override String get deletePreset => 'Usuń';
	@override String get presetSaved => 'Zapisano ustawienie wstępne';
	@override String get presetLoaded => 'Wczytano ustawienie wstępne';
	@override String get presetDeleted => 'Usunięto ustawienie wstępne';
	@override String get confirmDeletePreset => 'Czy na pewno chcesz usunąć to ustawienie wstępne?';
	@override String get configPlaceholder => 'gpu-api=vulkan\nhwdec=auto\n# comment';
	@override String get lineHint => 'option=value';
	@override String get addLine => 'Dodaj wiersz';
	@override String get removeLine => 'Usuń wiersz';
	@override String get embeddedVoHint => 'vo, gpu-context i gpu-api są ignorowane w systemie Linux: wbudowane wideo jest zawsze renderowane przez vo=libmpv na płaszczyźnie wideo, a gpu-next (wymagany przez shadery obliczeniowe takie jak ArtCNN) nie może działać w trybie wbudowanym.';
}

// Path: dialog
class _Translations$dialog$pl extends Translations$dialog$en {
	_Translations$dialog$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get confirmAction => 'Potwierdź działanie';
}

// Path: profiles
class _Translations$profiles$pl extends Translations$profiles$en {
	_Translations$profiles$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get manageProfiles => 'Zarządzaj profilami';
	@override String get quickAccess => 'Szybki dostęp';
	@override String get signOutDevice => 'Wyloguj się z tego urządzenia';
	@override String get addLurokaProfile => 'Dodaj profil Luroka';
	@override String get switchingProfile => 'Przełączanie profilu…';
	@override String get deleteThisProfileTitle => 'Usunąć ten profil?';
	@override String deleteThisProfileMessage({required Object displayName}) => 'Usuń ${displayName}. Połączenia nie zostaną zmienione.';
	@override String get active => 'Aktywny';
	@override String get manage => 'Zarządzaj';
	@override String get delete => 'Usuń';
	@override String get signOut => 'Wyloguj się';
	@override String get signOutPlexTitle => 'Wylogować się z Plex?';
	@override String signOutPlexMessage({required Object displayName}) => 'Usunąć ${displayName} i wszystkich użytkowników Plex Home? Możesz zalogować się ponownie w każdej chwili.';
	@override String get signOutPlexDeleteDownloads => 'Usuń także pobrane pliki';
	@override String get signOutPlexDeleteDownloadsDescription => 'W przeciwnym razie pozostaną na tym urządzeniu i wrócą, gdy ponownie zalogujesz się na to konto.';
	@override String get signedOutPlex => 'Wylogowano z Plex.';
	@override String get signOutFailed => 'Wylogowanie nie powiodło się.';
	@override String get sectionTitle => 'Profile';
	@override String get summarySingle => 'Dodaj profile, aby łączyć użytkowników zarządzanych z profilami lokalnymi';
	@override String summaryMultipleWithActive({required Object count, required Object activeName}) => 'Liczba profili: ${count} · aktywny: ${activeName}';
	@override String summaryMultiple({required Object count}) => 'Liczba profili: ${count}';
	@override String get removeConnectionTitle => 'Usunąć połączenie?';
	@override String removeConnectionMessage({required Object displayName, required Object connectionLabel}) => 'Usuń dostęp ${displayName} do ${connectionLabel}. Inne profile go zachowają.';
	@override String get deleteProfileTitle => 'Usunąć profil?';
	@override String deleteProfileMessage({required Object displayName}) => 'Usuń ${displayName} i jego połączenia. Serwery pozostaną dostępne.';
	@override String get profileNameLabel => 'Nazwa profilu';
	@override String get pinProtectionLabel => 'Ochrona PIN-em';
	@override String get pinManagedByPlex => 'PIN zarządzany przez Plex. Edytuj na plex.tv.';
	@override String get noPinSetEditOnPlex => 'Nie ustawiono PIN-u. Aby go wymagać, edytuj użytkownika Strona główna na plex.tv.';
	@override String get setPin => 'Ustaw PIN';
	@override String get setPinTitle => 'Ustaw PIN';
	@override String get confirmPinTitle => 'Potwierdź PIN';
	@override String get pinSet => 'PIN ustawiony';
	@override String get changePin => 'Zmień';
	@override String get removePin => 'Usuń';
	@override String get connectionsLabel => 'Połączenia';
	@override String get add => 'Dodaj';
	@override String get deleteProfileButton => 'Usuń profil';
	@override String get noConnectionsHint => 'Brak połączeń — dodaj jedno, aby używać tego profilu.';
	@override String get noConnections => 'Brak połączeń';
	@override String get plexHomeAccount => 'Konto Plex Home';
	@override String plexAccountChip({required Object account}) => 'Konto Plex: ${account}';
	@override String plexAccountUserChip({required Object user, required Object account}) => '${user} przez ${account}';
	@override String get connectionDefault => 'Domyślne';
	@override String connectionAs({required Object displayName}) => 'jako ${displayName}';
	@override String get makeDefault => 'Ustaw jako domyślne';
	@override String get removeConnection => 'Usuń';
	@override String get profileRenamed => 'Zmieniono nazwę profilu.';
	@override String borrowAddTo({required Object displayName}) => 'Dodaj do ${displayName}';
	@override String get borrowExplain => 'Skorzystaj z połączenia innego profilu. Profile chronione PIN-em wymagają podania PIN-u.';
	@override String get borrowEmpty => 'Nie ma jeszcze żadnych dostępnych połączeń.';
	@override String get borrowEmptySubtitle => 'Najpierw połącz Plex, Jellyfin lub Emby z innym profilem.';
	@override String get borrowLoadFailed => 'Nie udało się wczytać dostępnych połączeń. Spróbuj ponownie.';
	@override String borrowFromProfile({required Object displayName}) => 'Z profilu ${displayName}';
	@override String get borrowConnectionBorrowed => 'Dodano połączenie z innego profilu.';
	@override String get borrowFailed => 'Nie udało się dodać połączenia z innego profilu.';
	@override String get incorrectPin => 'Nieprawidłowy PIN.';
	@override String get incorrectPinTryAgain => 'Nieprawidłowy PIN. Spróbuj ponownie.';
	@override String get sourceProfileMissingParentAccount => 'Profil źródłowy nie ma konta nadrzędnego.';
	@override String get failedToLoadHomeUsers => 'Nie udało się wczytać użytkowników Plex Home. Sprawdź połączenie i spróbuj ponownie.';
	@override String get failedToVerifyPin => 'Nie udało się zweryfikować PIN-u.';
	@override String get newProfile => 'Nowy profil';
	@override String get profileNameHint => 'np. Goście, Dzieci, Salon';
	@override String get pinProtectionOptional => 'Ochrona PIN-em (opcjonalnie)';
	@override String get pinExplain => 'Do przełączania profili wymagany jest 4-cyfrowy PIN.';
	@override String get continueButton => 'Kontynuuj';
	@override String get pinsDontMatch => 'PIN-y nie pasują';
	@override String get tokenIdentityMismatch => 'Token profilu Plex został powiązany z nieoczekiwanym serwerem';
}

// Path: connections
class _Translations$connections$pl extends Translations$connections$en {
	_Translations$connections$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get sectionTitle => 'Połączenia';
	@override String get addConnection => 'Dodaj połączenie';
	@override String get addConnectionSubtitleNoProfile => 'Zaloguj się przez Plex lub połącz serwer Jellyfin albo Emby';
	@override String addConnectionSubtitleScoped({required Object displayName}) => 'Dodaj do ${displayName}: Plex, Jellyfin, Emby lub połączenie innego profilu';
	@override String sessionExpiredOne({required Object name}) => 'Sesja wygasła dla ${name}';
	@override String sessionExpiredMany({required Object count}) => 'Sesja wygasła dla ${count} serwerów';
	@override String accessDeniedOne({required Object name}) => '${name} odmówił dostępu temu kontu';
	@override String accessDeniedMany({required Object count}) => 'Odmowa dostępu dla tego konta na ${count} serwerach';
	@override String get signInAgain => 'Zaloguj się ponownie';
	@override String editMediaBrowserTitle({required Object product}) => 'Edytuj połączenie z ${product}';
	@override String editMediaBrowserIntro({required Object serverName}) => 'Dodaj lub usuń adresy URL dla ${serverName}. Luroka będzie używać osiągalnego adresu URL o najniższym opóźnieniu.';
}

// Path: serversAccounts
class _Translations$serversAccounts$pl extends Translations$serversAccounts$en {
	_Translations$serversAccounts$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Serwery i konta';
	@override String get subtitle => 'Status logowania dla serwerów Plex, Jellyfin i Emby';
	@override String get online => 'W Internecie';
	@override String get offline => 'Nieaktywny';
	@override String get unknown => 'Nie zalogowałem się tutaj';
	@override String get usedByNone => 'Nie używany przez żaden profil';
	@override String usedByOne({required Object name}) => 'Używany przez ${name}';
	@override String usedByMany({required Object name, required Object count}) => 'Używany przez ${name} i ${count} więcej';
	@override String serversOnline({required Object online, required Object total}) => '${online} serwerów ${total} online';
	@override String get noServers => 'Jeszcze nic nie jest połączone. Dodaj swoje konto Plex lub serwer Jellyfin lub Emby.';
	@override String get editUrls => 'Edytuj adresy URL serwerów';
}

// Path: accountPreferences
class _Translations$accountPreferences$pl extends Translations$accountPreferences$en {
	_Translations$accountPreferences$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get sectionTitle => 'Preferencje konta';
	@override String hubSubtitleSingle({required Object account}) => 'Opcje audio, napisów i biblioteki zapisane na koncie ${account}';
	@override String hubSubtitleMultiple({required Object count}) => 'Opcje audio, napisów i biblioteki zapisane na ${count} kontach';
	@override String get pickAccount => 'Każde konto przechowuje własne preferencje. Wybierz to, które chcesz edytować.';
	@override String get storedOnAccount => 'Opcje te są zapisywane na koncie serwera i udostępniane przez każdy profil i aplikację Luroka korzystającą z tego konta, także na innych urządzeniach.';
	@override String get noAccounts => 'Brak kont do skonfigurowania';
	@override String get noAccountsHint => 'Zaloguj się do Plex albo połącz serwer Jellyfin lub Emby, a preferencje zapisane na tym koncie pojawią się tutaj.';
	@override String get unavailable => 'Nie można połączyć się z tym kontem';
	@override String get loadFailed => 'Nie udało się wczytać tych preferencji';
	@override String get noPreference => 'Brak preferencji';
	@override String get notSet => 'Nie ustawiono';
	@override late final _Translations$accountPreferences$groups$pl groups = _Translations$accountPreferences$groups$pl._(_root);
	@override String get preferredAudioLanguage => 'Preferowany język audio';
	@override String get autoSelectAudio => 'Wybieraj audio według języka';
	@override String get autoSelectAudioDescription => 'Ustawienie „Wył.” pozostawia ścieżkę audio, którą plik oznacza jako domyślną.';
	@override String get preferredSubtitleLanguage => 'Preferowany język napisów';
	@override String get subtitleMode => 'Włączanie napisów';
	@override late final _Translations$accountPreferences$subtitleModes$pl subtitleModes = _Translations$accountPreferences$subtitleModes$pl._(_root);
	@override String get subtitleAccessibility => 'Napisy SDH';
	@override late final _Translations$accountPreferences$subtitleAccessibilityOptions$pl subtitleAccessibilityOptions = _Translations$accountPreferences$subtitleAccessibilityOptions$pl._(_root);
	@override String get forcedSubtitles => 'Wymuszone napisy';
	@override late final _Translations$accountPreferences$forcedSubtitleOptions$pl forcedSubtitleOptions = _Translations$accountPreferences$forcedSubtitleOptions$pl._(_root);
	@override String get displayMissingEpisodes => 'Pokaż brakujące odcinki';
	@override String get displayMissingEpisodesDescription => 'Wyświetlaj odcinki, które serwer zna, ale dla których nie ma pliku.';
	@override String get hidePlayedInLatest => 'Ukrywaj obejrzane pozycje w sekcji Ostatnio dodane';
	@override String get hidePlayedInLatestDescription => 'Pomijaj pozycje, które już obejrzałeś, w wierszach „Ostatnio dodane” serwera.';
	@override String get displayCollectionsView => 'Pokaż widok „Kolekcje”';
	@override String get displayCollectionsViewDescription => 'Pokazuj widok kolekcji serwera obok Twoich bibliotek.';
	@override String get rewatchingInNextUp => 'Zachowuj ponownie oglądane seriale w sekcji „Następny odcinek”';
	@override String get rewatchingInNextUpDescription => 'Gdy skończysz serial i zaczniesz go oglądać ponownie, sekcja „Następny odcinek” podąży za ponownym oglądaniem zamiast usuwać serial.';
	@override String get watchedIndicator => 'Wskaźniki obejrzanych';
	@override late final _Translations$accountPreferences$watchedIndicatorOptions$pl watchedIndicatorOptions = _Translations$accountPreferences$watchedIndicatorOptions$pl._(_root);
	@override String get mediaReviewsVisibility => 'Oceny i recenzje';
	@override late final _Translations$accountPreferences$mediaReviewsOptions$pl mediaReviewsOptions = _Translations$accountPreferences$mediaReviewsOptions$pl._(_root);
}

// Path: discover
class _Translations$discover$pl extends Translations$discover$en {
	_Translations$discover$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Odkryj';
	@override String get noContentAvailable => 'Brak dostępnych treści';
	@override String get addMediaToLibraries => 'Dodaj multimedia do swoich bibliotek';
	@override String get continueWatching => 'Kontynuuj oglądanie';
	@override String continueWatchingIn({required Object library}) => 'Kontynuuj oglądanie w ${library}';
	@override String get nextUp => 'Następny odcinek';
	@override String nextUpIn({required Object library}) => 'Następny odcinek w ${library}';
	@override String get recentlyAdded => 'Ostatnio dodane';
	@override String recentlyAddedIn({required Object library}) => 'Ostatnio dodane w ${library}';
	@override String latestAlbumsIn({required Object library}) => 'Najnowsze albumy w ${library}';
	@override String recentlyPlayedIn({required Object library}) => 'Ostatnio odtwarzane w ${library}';
	@override String mostPlayedIn({required Object library}) => 'Najczęściej odtwarzane w ${library}';
	@override String playEpisode({required Object season, required Object episode}) => 'S${season}E${episode}';
	@override String get overview => 'Opis';
	@override String get cast => 'Obsada';
	@override String get extras => 'Zwiastuny i dodatki';
	@override String get studio => 'Studio';
	@override String get rating => 'Ocena';
	@override String get director => 'Reżyser';
	@override String get directors => 'Reżyserzy';
	@override String get movie => 'Film';
	@override String get tvShow => 'Serial TV';
	@override String minutesLeft({required Object minutes}) => 'Pozostało ${minutes} min';
	@override String get moreLikeThis => 'Więcej podobnych';
	@override String titleCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n,
		one: '${n} tytuł',
		few: '${n} tytuły',
		many: '${n} tytułów',
		other: '${n} tytułu',
	);
	@override late final _Translations$discover$person$pl person = _Translations$discover$person$pl._(_root);
}

// Path: errors
class _Translations$errors$pl extends Translations$errors$en {
	_Translations$errors$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String searchFailed({required Object error}) => 'Wyszukiwanie nie powiodło się: ${error}';
	@override String get searchUnavailable => 'Wyszukiwanie nie mogło połączyć się z żadnym serwerem multimediów.';
	@override String connectionTimeout({required Object context}) => 'Limit czasu połączenia przy ładowaniu ${context}';
	@override String get connectionFailed => 'Nie można połączyć się z serwerem multimediów';
	@override String unableToLoad({required Object context}) => 'Nie udało się załadować ${context}. Spróbuj ponownie.';
	@override String get noClientAvailable => 'Brak dostępnego klienta';
	@override String get pleaseEnterToken => 'Wprowadź token';
	@override String get invalidToken => 'Nieprawidłowy token';
	@override String failedToVerifyToken({required Object error}) => 'Nie udało się zweryfikować tokena: ${error}';
	@override String failedToSwitchProfile({required Object displayName}) => 'Nie udało się przełączyć na ${displayName}';
	@override String failedToDeleteProfile({required Object displayName}) => 'Nie udało się usunąć ${displayName}';
	@override String get failedToRate => 'Nie udało się zaktualizować oceny';
	@override String get reasonTimedOut => 'upłynął limit czasu połączenia';
	@override String get reasonUnreachable => 'nie można połączyć się z serwerem';
	@override String get reasonRefused => 'serwer odrzucił żądanie';
	@override String get reasonNotFound => 'elementu nie ma już na serwerze';
	@override String get reasonServerError => 'serwer zgłosił błąd';
	@override String get reasonCancelled => 'żądanie zostało anulowane';
	@override String get reasonUnexpected => 'wystąpił nieoczekiwany błąd';
}

// Path: libraries
class _Translations$libraries$pl extends Translations$libraries$en {
	_Translations$libraries$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get tvLayoutTitle => 'Wybór biblioteki na telewizorze';
	@override String get tvQuickMenu => 'Szybkie menu';
	@override String get tvCinemaShelf => 'Półka kinowa';
	@override String get tvPosterGallery => 'Galeria plakatów';
	@override String get tvOpenLibrary => 'Otwórz bibliotekę';
	@override String tvLibraryPosition({required Object index, required Object total}) => '${index} z ${total}';
	@override String get title => 'Biblioteki';
	@override String get fallbackTitle => 'Biblioteka';
	@override String get scanLibraryFiles => 'Skanuj pliki biblioteki';
	@override String get scanLibrary => 'Skanuj bibliotekę';
	@override String get analyze => 'Analizuj';
	@override String get analyzeLibrary => 'Analizuj bibliotekę';
	@override String get refreshMetadata => 'Odśwież metadane';
	@override String get emptyTrash => 'Opróżnij kosz';
	@override String emptyingTrash({required Object title}) => 'Opróżnianie kosza dla "${title}"...';
	@override String trashEmptied({required Object title}) => 'Kosz opróżniony dla "${title}"';
	@override String failedToEmptyTrash({required Object error}) => 'Nie udało się opróżnić kosza: ${error}';
	@override String analyzing({required Object title}) => 'Analizowanie "${title}"...';
	@override String analysisStarted({required Object title}) => 'Analiza rozpoczęta dla "${title}"';
	@override String failedToAnalyze({required Object error}) => 'Nie udało się przeanalizować biblioteki: ${error}';
	@override String get noLibrariesFound => 'Nie znaleziono bibliotek';
	@override String get allLibrariesHidden => 'Wszystkie biblioteki są ukryte';
	@override String hiddenLibrariesCount({required Object count}) => 'Ukryte biblioteki (${count})';
	@override String get thisLibraryIsEmpty => 'Ta biblioteka jest pusta';
	@override String get noItemsMatchFilters => 'Żaden element nie pasuje do aktywnych filtrów';
	@override String get resetFilters => 'Resetuj filtry';
	@override String get all => 'Wszystkie';
	@override String get clearAll => 'Wyczyść wszystko';
	@override String scanLibraryConfirm({required Object title}) => 'Czy na pewno chcesz zeskanować "${title}"?';
	@override String analyzeLibraryConfirm({required Object title}) => 'Czy na pewno chcesz przeanalizować "${title}"?';
	@override String refreshMetadataConfirm({required Object title}) => 'Czy na pewno chcesz odświeżyć metadane dla "${title}"?';
	@override String emptyTrashConfirm({required Object title}) => 'Czy na pewno chcesz opróżnić kosz dla "${title}"?';
	@override String get manageLibraries => 'Zarządzaj bibliotekami';
	@override String get sort => 'Sortuj';
	@override String get sortBy => 'Sortuj wg';
	@override String get filters => 'Filtry';
	@override String get confirmActionMessage => 'Czy na pewno chcesz wykonać tę operację?';
	@override String get showLibrary => 'Pokaż bibliotekę';
	@override String get hideLibrary => 'Ukryj bibliotekę';
	@override String get libraryOptions => 'Opcje biblioteki';
	@override String get content => 'zawartość biblioteki';
	@override String get selectLibrary => 'Wybierz bibliotekę';
	@override String filtersWithCount({required Object count}) => 'Filtry (${count})';
	@override String get noRecommendations => 'Brak dostępnych rekomendacji';
	@override String get noCollections => 'Brak kolekcji w tej bibliotece';
	@override String get noFoldersFound => 'Nie znaleziono folderów';
	@override String get folders => 'foldery';
	@override late final _Translations$libraries$tabs$pl tabs = _Translations$libraries$tabs$pl._(_root);
	@override late final _Translations$libraries$groupings$pl groupings = _Translations$libraries$groupings$pl._(_root);
	@override late final _Translations$libraries$filterCategories$pl filterCategories = _Translations$libraries$filterCategories$pl._(_root);
	@override late final _Translations$libraries$sortLabels$pl sortLabels = _Translations$libraries$sortLabels$pl._(_root);
	@override late final _Translations$libraries$advancedFilters$pl advancedFilters = _Translations$libraries$advancedFilters$pl._(_root);
}

// Path: about
class _Translations$about$pl extends Translations$about$en {
	_Translations$about$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'O aplikacji';
	@override String get openSourceLicenses => 'Licencje oprogramowania open source';
	@override String versionLabel({required Object version}) => 'Wersja ${version}';
	@override String get appDescription => 'Piękny klient Plex, Jellyfin i Emby stworzony we Flutterze';
	@override String get customSource => 'Kod źródłowy';
	@override String get basedOnLuroka => 'Zbudowany na bazie kodu Plezy';
	@override String get viewLicensesDescription => 'Wyświetl licencje bibliotek innych firm';
	@override String get appSection => 'Aplikacja';
	@override String get communitySection => 'Społeczność';
	@override String get creditsSection => 'Kredyty';
	@override String get legalSection => 'Legalne';
	@override String versionMeta({required Object version, required Object build, required Object platform}) => 'v${version} (${build}) · ${platform}';
	@override String versionMetaNoBuild({required Object version, required Object platform}) => 'v${version} · ${platform}';
	@override String get versionUnavailable => 'Wersja niedostępna';
	@override String get versionDetails => 'Szczegóły wersji';
	@override String versionDetailsTitle({required Object version, required Object build}) => 'Luroka ${version} (${build})';
	@override String platformLine({required Object platform}) => 'Platforma: ${platform}';
	@override String deviceLine({required Object model}) => 'Urządzenie: ${model}';
	@override String packageLine({required Object package}) => 'Opakowanie: ${package}';
	@override String localeLine({required Object locale}) => 'Język: ${locale}';
	@override String get copyDetails => 'Skopiuj szczegóły';
	@override String get detailsCopied => 'Skopiowano szczegóły aplikacji';
	@override String get detailsCopyFailed => 'Nie udało się skopiować szczegółów aplikacji';
	@override String get checkForUpdatesDescription => 'Sprawdź GitHub, aby uzyskać nowszą wersję';
	@override String get checkingForUpdates => 'Sprawdzam dostępność aktualizacji…';
	@override String get whatsNew => 'Co nowego';
	@override String get releaseNotesUnavailable => 'Brak dostępnych informacji o wersji.';
	@override String get sourceCodeDescription => 'Luroka w GitHubie';
	@override String get reportIssue => 'Zgłoś problem';
	@override String get reportIssueDescription => 'Powiedz nam, co poszło nie tak';
	@override String get documentation => 'Dokumentacja';
	@override String get documentationDescription => 'Informacje dotyczące konfiguracji, funkcji i kompilacji';
	@override String get upstreamProjectDescription => 'Projekt open source autorstwa edde746 i współpracowników';
	@override String get upstreamWebsite => 'Strona internetowa typu upstream';
	@override String get attribution => 'Dane i atrybucja';
	@override String get attributionDescription => 'Metadane, oceny i znaki towarowe';
	@override String get attributionBody => 'W tym produkcie zastosowano TMDB API, ale nie jest on zatwierdzony ani certyfikowany przez TMDB. Listy popularności, metadane i oceny IMDb są dostarczane przez Cinemeta. Partytury zachowują swoje etykiety źródłowe.';
	@override String get trademarkNotices => 'Plex, Jellyfin, Emby, Trakt, Simkl, MyAnimeList, AniList, TMDB i powiązane znaki są znakami towarowymi ich odpowiednich właścicieli. Luroka nie jest z nimi powiązany ani nie jest przez nich wspierany.';
	@override String get privacyPolicy => 'Polityka prywatności';
	@override String get privacyPolicyDescription => 'Jak przetwarzane są Twoje dane';
	@override String get gplLicense => 'Licencja GNU GPL-3.0';
	@override String get gplLicenseDescription => 'Luroka jest darmowym oprogramowaniem';
	@override String get linkOpenFailed => 'Nie udało się otworzyć tego linku';
	@override String get opensInBrowser => 'Otwiera się w przeglądarce';
	@override String get footer => 'Luroka jest darmowym oprogramowaniem na licencji GPL-3.0.';
	@override String copyright({required Object year}) => '© ${year} Luroka współtwórcy';
}

// Path: serverSelection
class _Translations$serverSelection$pl extends Translations$serverSelection$en {
	_Translations$serverSelection$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String noServersFoundForAccount({required Object username, required Object email}) => 'Nie znaleziono serwerów dla ${username} (${email})';
	@override String failedToLoadServers({required Object error}) => 'Nie udało się załadować serwerów: ${error}';
	@override String get noValidServers => 'Nie znaleziono żadnych zdatnych serwerów na tym koncie';
}

// Path: hubDetail
class _Translations$hubDetail$pl extends Translations$hubDetail$en {
	_Translations$hubDetail$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tytuł';
	@override String get releaseYear => 'Rok premiery';
	@override String get dateAdded => 'Data dodania';
	@override String get rating => 'Ocena';
	@override String get noItemsFound => 'Nie znaleziono elementów';
}

// Path: logs
class _Translations$logs$pl extends Translations$logs$en {
	_Translations$logs$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get previousSession => 'Poprzednia sesja';
	@override String get currentSession => 'Bieżąca sesja';
	@override String get clearLogs => 'Wyczyść logi';
	@override String get copyLogs => 'Kopiuj logi';
	@override String get uploadLogs => 'Prześlij logi';
}

// Path: startup
class _Translations$startup$pl extends Translations$startup$en {
	_Translations$startup$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get failedTitle => 'Nie udało się uruchomić Luroka';
	@override String get failedBody => 'Coś poszło nie tak podczas uruchamiania. Poniższe szczegóły wskazują, co zawiodło.';
	@override String get failedBodyRepairable => 'Zapisany plik ustawień Luroka jest uszkodzony i musi zostać odbudowany, zanim Luroka będzie mogło się uruchomić. Ponawianie nie pomoże — wybierz Napraw pamięć.';
	@override String get phaseLabel => 'Krok';
	@override String get showDetails => 'Pokaż szczegóły';
	@override String get hideDetails => 'Ukryj szczegóły';
	@override String get copyDetails => 'Kopiuj szczegóły';
	@override String get detailsCopied => 'Skopiowano szczegóły do schowka';
	@override String get uploadDetails => 'Prześlij szczegóły';
	@override String get repairStorage => 'Napraw pamięć';
	@override String get repairTitle => 'Naprawić zapisane dane?';
	@override String get repairBodyCommon => 'Plik ustawień Luroka jest uszkodzony i nie można go odczytać. Naprawa przywraca wszystkie ustawienia do wartości domyślnych.';
	@override String get repairBodyOneCredential => 'Jedno zapisane logowanie jest uszkodzone i nie można go odczytać. Naprawa usunie tylko je; pozostałe ustawienia pozostaną nietknięte.';
	@override String get repairBodySignInsKept => 'Twoje serwery i profile powinny pozostać zalogowane.';
	@override String get repairBodySignInsLost => 'Klucza chroniącego zapisane logowania nie można odzyskać z tego pliku, więc będziesz musiał zalogować się ponownie na każdym serwerze i profilu. Nic na Twoim serwerze multimediów nie zostanie zmienione.';
	@override String get repairBodySessionsUncertain => 'Usługi śledzenia (MAL, AniList, Simkl, Trakt) i Seerr są przechowywane osobno i mogą, ale nie muszą przetrwać. Luroka dokładnie poinformuje Cię, co zachowało.';
	@override String get repairConfirm => 'Napraw';
	@override String get repairSucceeded => 'Naprawiono pamięć';
	@override String get repairNeedsRestart => 'Naprawiono pamięć — wymagany restart';
	@override String get restartRequiredBody => 'Twoje dane zostały naprawione, ale Luroka musi uruchomić się od nowa, zanim będzie mogło z nich korzystać. Zamknij Luroka i otwórz je ponownie.';
	@override String get quitLuroka => 'Zamknij Luroka';
	@override String get repairFailed => 'Naprawa nie powiodła się';
	@override String get repairKeptSignIns => 'Twoje serwery i profile są nadal zalogowane.';
	@override String get repairLostSignIns => 'Nie udało się odzyskać klucza chroniącego zapisane logowania. Musisz zalogować się ponownie na każdym serwerze i profilu.';
	@override String get repairLostSessions => 'Utracono co najmniej jedno połączenie z usługą śledzenia lub Seerr i trzeba je ponownie połączyć.';
	@override String get backupTitle => 'Zachowano kopię uszkodzonego pliku';
	@override String get backupWarning => 'Zawiera Twoje dane logowania. Nie przesyłaj ani nie udostępniaj jej.';
	@override String get deleteBackup => 'Usuń kopię';
	@override String get backupDeleted => 'Usunięto kopię.';
	@override String get previousFailureTitle => 'Ostatnim razem nie udało się uruchomić Luroka';
}

// Path: licenses
class _Translations$licenses$pl extends Translations$licenses$en {
	_Translations$licenses$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get relatedPackages => 'Powiązane pakiety';
	@override String get license => 'Licencja';
	@override String licenseNumber({required Object number}) => 'Licencja ${number}';
	@override String licensesCount({required Object count}) => 'Liczba licencji: ${count}';
	@override String get searchHint => 'Wyszukaj pakiety';
	@override String noResults({required Object query}) => 'Żadne pakiety nie pasują do „${query}”';
	@override String get clearSearch => 'Wyczyść wyszukiwanie';
}

// Path: navigation
class _Translations$navigation$pl extends Translations$navigation$en {
	_Translations$navigation$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get libraries => 'Biblioteki';
	@override String get downloads => 'Pobrania';
	@override String get liveTv => 'TV na żywo';
	@override String get explore => 'Przeglądaj';
}

// Path: explore
class _Translations$explore$pl extends Translations$explore$en {
	_Translations$explore$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Przeglądaj';
	@override String get selectSource => 'Wybierz źródło';
	@override late final _Translations$explore$rows$pl rows = _Translations$explore$rows$pl._(_root);
	@override late final _Translations$explore$status$pl status = _Translations$explore$status$pl._(_root);
	@override String episodeCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n,
		one: '${n} odcinek',
		few: '${n} odcinki',
		many: '${n} odcinków',
		other: '${n} odcinka',
	);
	@override String get cast => 'Obsada';
	@override String get characters => 'Postacie';
	@override String get addToWatchlist => 'Dodaj do listy do obejrzenia';
	@override String get removeFromWatchlist => 'Usuń z listy do obejrzenia';
	@override String get addedToWatchlist => 'Dodano do listy do obejrzenia';
	@override String get removedFromWatchlist => 'Usunięto z listy do obejrzenia';
	@override String get watchlistUpdateFailed => 'Nie udało się zaktualizować listy do obejrzenia';
	@override String get watchlistNoMatch => 'Nie udało się dopasować tej pozycji do listy do obejrzenia';
	@override String get notInLibrary => 'Nie ma tego w Twojej bibliotece';
	@override String get inTheseLibraries => 'W tych bibliotekach';
	@override String get checkingLibrary => 'Sprawdzanie Twojej biblioteki...';
	@override String libraryCheckFailed({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n,
		one: 'Nie udało się sprawdzić ${n} serwera',
		few: 'Nie udało się sprawdzić ${n} serwerów',
		many: 'Nie udało się sprawdzić ${n} serwerów',
		other: 'Nie udało się sprawdzić ${n} serwerów',
	);
	@override String get emptyTitle => 'Jeszcze nic tu nie ma';
	@override String emptyMessage({required Object source}) => 'Wiersze z ${source} pojawią się tutaj, gdy będą zawierać treści.';
	@override String searchHint({required Object source}) => 'Szukaj w ${source}';
	@override String searchEmpty({required Object query}) => 'Brak wyników dla "${query}"';
	@override String searchPrompt({required Object source}) => 'Szukaj filmów i seriali w ${source}.';
	@override String get searchFailed => 'Wyszukiwanie nie powiodło się. Sprawdź połączenie i spróbuj ponownie.';
	@override late final _Translations$explore$badge$pl badge = _Translations$explore$badge$pl._(_root);
	@override late final _Translations$explore$stats$pl stats = _Translations$explore$stats$pl._(_root);
	@override late final _Translations$explore$season$pl season = _Translations$explore$season$pl._(_root);
	@override late final _Translations$explore$format$pl format = _Translations$explore$format$pl._(_root);
	@override late final _Translations$explore$sourceMaterial$pl sourceMaterial = _Translations$explore$sourceMaterial$pl._(_root);
	@override late final _Translations$explore$creditRole$pl creditRole = _Translations$explore$creditRole$pl._(_root);
	@override late final _Translations$explore$relation$pl relation = _Translations$explore$relation$pl._(_root);
	@override String broadcast({required Object day, required Object time}) => 'Emisja ${day} o ${time}';
	@override String broadcastWithZone({required Object day, required Object time, required Object timezone}) => 'Emisja ${day} o ${time} ${timezone}';
	@override late final _Translations$explore$detail$pl detail = _Translations$explore$detail$pl._(_root);
	@override String totalResults({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n,
		one: '${n} wynik',
		few: '${n} wyniki',
		many: '${n} wyników',
		other: '${n} wyniku',
	);
}

// Path: liveTv
class _Translations$liveTv$pl extends Translations$liveTv$en {
	_Translations$liveTv$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'TV na żywo';
	@override String get guide => 'Przewodnik';
	@override String get noChannels => 'Brak dostępnych kanałów';
	@override String get noDvr => 'Brak skonfigurowanego DVR na żadnym serwerze';
	@override String get serverUnavailable => 'Serwer telewizji na żywo jest niedostępny.';
	@override String get serverNotConnected => 'Serwer telewizji na żywo nie jest połączony.';
	@override String get noPrograms => 'Brak danych o programach';
	@override String get liveStreamFailed => 'Transmisja na żywo nie powiodła się';
	@override String get unknownProgram => 'Nieznany program';
	@override String get unknownHub => 'Nieznane';
	@override String get unknownError => 'Nieznany błąd';
	@override String channelNumber({required Object number}) => 'Kanał ${number}';
	@override String get unknownChannel => 'Nieznany kanał';
	@override String get live => 'NA ŻYWO';
	@override String get reloadGuide => 'Odśwież przewodnik';
	@override String get searchGuide => 'Szukaj w przewodniku';
	@override String get searchHint => 'Szukaj kanałów i programów';
	@override String searchNoResults({required Object query}) => 'Brak dopasowań dla "${query}"';
	@override String get channelsSection => 'Kanały';
	@override String get programsSection => 'Programy';
	@override String get now => 'Teraz';
	@override String get today => 'Dzisiaj';
	@override String get tomorrow => 'Jutro';
	@override String get midnight => 'Północ';
	@override String get overnight => 'Nocą';
	@override String get morning => 'Rano';
	@override String get daytime => 'W ciągu dnia';
	@override String get evening => 'Wieczorem';
	@override String get lateNight => 'Późna noc';
	@override String get whatsOn => 'Co leci';
	@override String get watchChannel => 'Oglądaj kanał';
	@override String get favorites => 'Ulubione';
	@override String get reorderFavorites => 'Zmień kolejność ulubionych';
	@override String get noFavoriteChannels => 'Brak ulubionych kanałów';
	@override String get noFavoriteChannelsHint => 'Pokaż wszystkie kanały, a następnie naciśnij i przytrzymaj kanał, aby dodać go do ulubionych.';
	@override String get showAllChannels => 'Pokaż wszystkie kanały';
	@override String get favoritesLoadFailed => 'Nie udało się wczytać ulubionych. Sprawdź połączenie i spróbuj ponownie.';
	@override String get favoritesUpdateFailed => 'Nie udało się zaktualizować ulubionych. Sprawdź połączenie i spróbuj ponownie.';
	@override String get joinSession => 'Dołącz do trwającej sesji';
	@override String watchFromStart({required Object minutes}) => 'Oglądaj od początku (${minutes} min temu)';
	@override String get watchLive => 'Oglądaj na żywo';
	@override String get goToLive => 'Przejdź do transmisji na żywo';
	@override String get record => 'Nagraj';
	@override String get recordEpisode => 'Nagraj odcinek';
	@override String get recordSeries => 'Nagraj serial';
	@override String get recordOptions => 'Opcje nagrywania';
	@override String get saveTo => 'Zapisz w';
	@override String get recordings => 'Nagrania';
	@override String get scheduledRecordings => 'Zaplanowane';
	@override String get recordingRules => 'Reguły nagrywania';
	@override String get noScheduledRecordings => 'Brak zaplanowanych nagrań';
	@override String get manageRecording => 'Zarządzaj nagraniem';
	@override String get cancelRecording => 'Anuluj nagrywanie';
	@override String get cancelRecordingTitle => 'Anulować to nagrywanie?';
	@override String cancelRecordingMessage({required Object title}) => '${title} nie będzie już nagrywane.';
	@override String get deleteRule => 'Usuń regułę';
	@override String get deleteRuleTitle => 'Usunąć regułę nagrywania?';
	@override String deleteRuleMessage({required Object title}) => 'Przyszłe odcinki ${title} nie będą nagrywane.';
	@override String get recordingScheduled => 'Nagrywanie zaplanowane';
	@override String get alreadyScheduled => 'Ten program jest już zaplanowany';
	@override String get dvrAdminRequired => 'Ustawienia DVR wymagają konta administratora';
	@override String get recordingFailed => 'Nie można zaplanować nagrywania';
	@override String get recordingTargetMissing => 'Nie można określić biblioteki nagrań';
	@override String get recordNotAvailable => 'Nagrywanie niedostępne dla tego programu';
	@override String get recordingCancelled => 'Nagrywanie anulowane';
	@override String get recordingRuleDeleted => 'Reguła nagrywania usunięta';
	@override String get processRecordingRules => 'Ponów ocenę reguł';
	@override String get recordingInProgress => 'Trwa nagrywanie';
	@override String recordingsCount({required Object count}) => '${count} zaplanowanych';
	@override String get editRule => 'Edytuj regułę';
	@override String get editRuleAction => 'Edytuj';
	@override String get recordingRuleUpdated => 'Reguła nagrywania zaktualizowana';
	@override String get guideReloadRequested => 'Zażądano odświeżenia przewodnika';
	@override String get guideReloadFailed => 'Nie udało się odświeżyć przewodnika';
	@override String get rulesProcessRequested => 'Zażądano ponownej oceny reguł';
	@override String get rulesProcessFailed => 'Nie udało się ponownie przetworzyć reguł nagrywania';
	@override String get recordShow => 'Nagraj program';
	@override late final _Translations$liveTv$recordSettings$pl recordSettings = _Translations$liveTv$recordSettings$pl._(_root);
	@override String startingInMinutes({required Object minutes}) => 'Rozpocznie się za ${minutes} min';
	@override String dayAtTime({required Object day, required Object time}) => '${day} o ${time}';
	@override String invalidPlaybackData({required Object product}) => '${product} zwrócił nieprawidłowe dane odtwarzania TV na żywo';
	@override String get failedToStartChannel => 'Nie udało się uruchomić kanału na żywo';
	@override String get failedToBuildStreamUrl => 'Nie udało się utworzyć adresu URL strumienia';
	@override String playbackStartFailed({required Object reason}) => 'Nie udało się uruchomić kanału: ${reason}';
	@override String channelSwitchFailed({required Object reason}) => 'Nie udało się przełączyć kanału: ${reason}';
}

// Path: collections
class _Translations$collections$pl extends Translations$collections$en {
	_Translations$collections$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kolekcje';
	@override String get collection => 'Kolekcja';
	@override String get empty => 'Kolekcja jest pusta';
	@override String get deleteCollection => 'Usuń kolekcję';
	@override String deleteConfirm({required Object title}) => 'Usunąć "${title}"? Tego nie można cofnąć.';
	@override String get deleted => 'Kolekcja usunięta';
	@override String get deleteFailed => 'Nie udało się usunąć kolekcji';
	@override String deleteFailedWithError({required Object error}) => 'Nie udało się usunąć kolekcji: ${error}';
	@override String get selectCollection => 'Wybierz kolekcję';
	@override String get collectionName => 'Nazwa kolekcji';
	@override String get enterCollectionName => 'Wprowadź nazwę kolekcji';
	@override String get addedToCollection => 'Dodano do kolekcji';
	@override String get errorAddingToCollection => 'Nie udało się dodać do kolekcji';
	@override String get created => 'Kolekcja utworzona';
	@override String get removeFromCollection => 'Usuń z kolekcji';
	@override String removeFromCollectionConfirm({required Object title}) => 'Usunąć "${title}" z tej kolekcji?';
	@override String get removedFromCollection => 'Usunięto z kolekcji';
	@override String get removeFromCollectionFailed => 'Nie udało się usunąć z kolekcji';
	@override String removeFromCollectionError({required Object error}) => 'Błąd usuwania z kolekcji: ${error}';
	@override String get searchCollections => 'Szukaj kolekcji...';
}

// Path: playlists
class _Translations$playlists$pl extends Translations$playlists$en {
	_Translations$playlists$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Playlisty';
	@override String get playlist => 'Playlista';
	@override String get noPlaylists => 'Nie znaleziono playlist';
	@override String get create => 'Utwórz playlistę';
	@override String get playlistName => 'Nazwa playlisty';
	@override String get enterPlaylistName => 'Wprowadź nazwę playlisty';
	@override String get delete => 'Usuń playlistę';
	@override String get removeItem => 'Usuń z playlisty';
	@override String get smartPlaylist => 'Inteligentna playlista';
	@override String itemCount({required Object count}) => '${count} elementów';
	@override String get oneItem => '1 element';
	@override String get emptyPlaylist => 'Ta playlista jest pusta';
	@override String get deleteConfirm => 'Usunąć playlistę?';
	@override String deleteMessage({required Object name}) => 'Czy na pewno chcesz usunąć "${name}"?';
	@override String get created => 'Playlista utworzona';
	@override String get deleted => 'Playlista usunięta';
	@override String get itemAdded => 'Dodano do playlisty';
	@override String get itemRemoved => 'Usunięto z playlisty';
	@override String get selectPlaylist => 'Wybierz playlistę';
	@override String get searchPlaylists => 'Szukaj playlist...';
	@override String get errorCreating => 'Nie udało się utworzyć playlisty';
	@override String get errorDeleting => 'Nie udało się usunąć playlisty';
	@override String get errorLoading => 'Nie udało się załadować playlist';
	@override String get errorAdding => 'Nie udało się dodać do playlisty';
	@override String get errorReordering => 'Nie udało się zmienić kolejności elementu playlisty';
	@override String get errorRemoving => 'Nie udało się usunąć z playlisty';
}

// Path: music
class _Translations$music$pl extends Translations$music$en {
	_Translations$music$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get classicView => 'Klasyczny';
	@override String get vinylView => 'Winyl';
	@override String get goToAlbum => 'Przejdź do albumu';
	@override String get goToArtist => 'Przejdź do wykonawcy';
	@override String get instantMix => 'Miks błyskawiczny';
	@override String get playNext => 'Odtwórz następny';
	@override String get addToQueue => 'Dodaj do kolejki';
	@override String discNumber({required Object n}) => 'Płyta ${n}';
	@override String trackCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n,
		one: '${n} utwór',
		few: '${n} utwory',
		many: '${n} utworów',
		other: '${n} utworu',
	);
	@override String get nowPlaying => 'Teraz odtwarzane';
	@override String playingFrom({required Object title}) => 'Odtwarzanie z ${title}';
	@override String get queue => 'Kolejka';
	@override String get clearQueue => 'Wyczyść kolejkę';
	@override String get lyrics => 'Tekst utworu';
	@override String get noLyrics => 'Brak tekstu utworu';
	@override String get sleepTimer => 'Wyłącznik czasowy';
	@override String get sleepTimerEndOfTrack => 'Koniec utworu';
	@override String sleepTimerMinutes({required Object n}) => '${n} minut';
	@override String get stopPlayback => 'Zatrzymaj odtwarzanie';
	@override String get previousTrack => 'Poprzedni utwór';
	@override String get nextTrack => 'Następny utwór';
	@override String get repeat => 'Powtarzaj';
	@override String get repeatAll => 'Powtarzaj wszystko';
	@override String get repeatOne => 'Powtarzaj jeden';
	@override String get instantMixNoServer => 'Brak dostępnego serwera dla szybkiego miksu';
	@override String get instantMixFailed => 'Nie udało się wczytać miksu błyskawicznego';
	@override String get instantMixEmpty => 'Miks błyskawiczny nie zwrócił żadnych utworów';
	@override String noAudioUrl({required Object track}) => 'Brak dostępnego adresu URL audio dla utworu ${track}';
	@override late final _Translations$music$discography$pl discography = _Translations$music$discography$pl._(_root);
}

// Path: watchTogether
class _Translations$watchTogether$pl extends Translations$watchTogether$en {
	_Translations$watchTogether$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Oglądaj razem';
	@override String get description => 'Oglądaj treści wspólnie z rodziną i znajomymi dzięki synchronizacji odtwarzania';
	@override String get createRoom => 'Utwórz pokój';
	@override String get creatingRoom => 'Tworzenie pokoju...';
	@override String get joinRoom => 'Dołącz do pokoju';
	@override String get joiningRoom => 'Łączenie pokoju...';
	@override String get connecting => 'Łączenie...';
	@override String get relayPublic => 'Pokoje korzystają z publicznych przekaźników Open Watch Party.';
	@override String relayCustom({required Object url}) => 'Pokoje korzystają z przekaźnika pod adresem ${url}.';
	@override String get recentRooms => 'Ostatnie pokoje';
	@override String get roomActions => 'Działania w pokoju';
	@override String get renameRoom => 'Zmień nazwę pokoju';
	@override String get removeRoom => 'Usuń';
	@override String get enterRoomCode => 'Wprowadź 6-znakowy kod otrzymany od hosta.';
	@override String get roomCode => 'Kod pokoju';
	@override String get paste => 'Wklej';
	@override String get noCodeInClipboard => 'Schowek nie zawiera kodu pokoju';
	@override String get copyCode => 'Skopiuj kod';
	@override String get codeCopied => 'Kod pokoju został skopiowany';
	@override String get shareInvite => 'Udostępnij zaproszenie';
	@override String get qrShare => 'Udostępnij kod QR';
	@override String get qrHint => 'Zeskanuj za pomocą aplikacji Luroka, aby dołączyć do tego pokoju.';
	@override String get phasePlaying => 'Gra';
	@override String get phasePaused => 'Wstrzymano';
	@override String get phaseWaiting => 'Czekam na wszystkich';
	@override String get inviteCopied => 'Zaproszenie skopiowane. Wklej go do wiadomości.';
	@override String inviteMessage({required Object code}) => 'Dołącz do mojego pokoju Watch Together w Luroka: luroka://watch?code=${code} — lub otwórz Watch Together i wpisz ${code}.';
	@override String get openSessionControls => 'Otwórz sterowanie sesją „Oglądaj razem”';
	@override String get reconnecting => 'Ponowne łączenie...';
	@override String get reconnectingDescription => 'Połączenie zostało zerwane. Automatycznie dołączasz ponownie do pokoju.';
	@override String get connected => 'Połączono';
	@override String get disconnected => 'Rozłączony';
	@override String get youAreHost => 'Jesteś gospodarzem';
	@override String hostedBy({required Object name}) => 'Gospodarzem jest ${name}';
	@override String get hostControlsPlayback => 'Gospodarz steruje odtwarzaniem';
	@override String get anyoneCanControl => 'Każdy może sterować odtwarzaniem';
	@override String get roomLocked => 'Pokój zamknięty';
	@override String get nowPlaying => 'Teraz odtwarzane';
	@override String get nothingPlaying => 'Nic nie gra';
	@override String get nothingPlayingHost => 'Odtwórz coś z dowolnej biblioteki i udostępnij to w pokoju.';
	@override String get nothingPlayingGuest => 'Kiedy gospodarz coś odtwarza, otwiera się to tutaj.';
	@override String get notShareable => 'Ten film wideo nie ma odpowiednika w katalogu, więc mogą go odtwarzać tylko osoby mające dostęp do tego samego serwera.';
	@override String get searching => 'Szukasz tego filmu w swoich bibliotekach...';
	@override String get yourCopy => 'Twój egzemplarz';
	@override String get sharingYourCopy => 'Udostępniasz swoją kopię';
	@override String playingOtherLength({required Object difference}) => 'Odtwarzam twoją kopię, ${difference}';
	@override String get mismatchTitle => 'Twój egzemplarz ma inną długość';
	@override String mismatchDescription({required Object difference}) => 'Twoja najbliższa kopia to ${difference} niż wideo z pokoju. Może to być inny krój lub wersja.';
	@override String get playAnyway => 'Zagraj mimo wszystko';
	@override String get chooseAnotherCopy => 'Wybierz inną kopię';
	@override String get dontPlay => 'Nie graj';
	@override String get unavailableTitle => 'Nie masz tego filmu';
	@override String get unavailableDescription => 'Luroka nie mógł znaleźć go w twoich bibliotekach. Wybierz kopię samodzielnie lub wyszukaj ponownie.';
	@override String get chooseCopy => 'Wybierz kopię';
	@override String get searchAgain => 'Wyszukaj ponownie';
	@override String get noCandidates => 'W Twoich bibliotekach nie znaleziono żadnych kopii.';
	@override String get choiceFailed => 'Nie udało się odtworzyć tej kopii w pokoju';
	@override String lengthLonger({required Object duration}) => '${duration} dłużej';
	@override String lengthShorter({required Object duration}) => '${duration} krótszy';
	@override String get lengthSame => 'Ta sama długość';
	@override String get lengthUnknown => 'Długość nieznana';
	@override String get joinCurrentPlayback => 'Dołącz do bieżącego odtwarzania';
	@override String get joinCurrentPlaybackDescription => 'Wróć do treści oglądanej obecnie przez gospodarza';
	@override String get stopMedia => 'Zatrzymaj wideo dla wszystkich';
	@override String get syncOffset => 'Przesunięcie synchronizacji';
	@override String get syncOffsetDescription => 'Przesuń wideo, jeśli biegnie przed lub za pokojem.';
	@override String offsetHint({required Object difference}) => 'Twoja kopia to ${difference} niż wideo pokoju.';
	@override String applyDifference({required Object offset}) => 'Użyj ${offset}';
	@override String get offsetMinusSecond => '-1 s';
	@override String get offsetMinusTenth => '-100 ms';
	@override String get offsetPlusTenth => '+100 ms';
	@override String get offsetPlusSecond => '+1 s';
	@override String get participants => 'Uczestnicy';
	@override String participantCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n,
		one: 'Uczestnik ${n}',
		few: '${n} uczestników',
		many: '${n} uczestników',
		other: '${n} uczestników',
	);
	@override String get hostBadge => 'GOSPODARZ';
	@override String nameYou({required Object name}) => '${name} (Ty)';
	@override String get playerIdle => 'Bezczynny';
	@override String get playerLoading => 'Ładowanie';
	@override String get playerReady => 'Gotowy';
	@override String get playerBuffering => 'Buforowanie';
	@override String get matchSearching => 'Wyszukiwanie';
	@override String get matchMatched => 'Ma wideo';
	@override String get matchMismatched => 'Różna długość';
	@override String get matchUnavailable => 'Nie ma wideo';
	@override String participantOffset({required Object offset}) => 'Przesunięcie ${offset}';
	@override String get makeHost => 'Uczyń gospodarzem';
	@override String get makeHostQuestion => 'Przekazać rolę gospodarza?';
	@override String makeHostConfirm({required Object name}) => '${name} będzie sterować odtwarzaniem i prowadzić sesję dla wszystkich.';
	@override String get transfer => 'Przekaż';
	@override String get removeParticipant => 'Usuń z pokoju';
	@override String removeParticipantQuestion({required Object name}) => 'Usunąć ${name}?';
	@override String removeParticipantConfirm({required Object name}) => '${name} opuszcza pokój. Mogą dołączyć ponownie za pomocą kodu, chyba że zamkniesz pokój.';
	@override String get remove => 'Usuń';
	@override String get roomSettings => 'Ustawienia pokoju';
	@override String get letEveryoneControl => 'Pozwól wszystkim kontrolować odtwarzanie';
	@override String get lockRoom => 'Pokój na zamek';
	@override String get lockRoomDescription => 'Nikt nowy nie może dołączyć';
	@override String get leaveRoom => 'Opuść pokój';
	@override String get leaveRoomQuestion => 'Opuścić pokój?';
	@override String get leaveRoomConfirm => 'Możesz dołączyć ponownie, podając kod pokoju.';
	@override String get leave => 'Opuść';
	@override String get endRoom => 'Pokój końcowy';
	@override String get endRoomQuestion => 'Pokój końcowy?';
	@override String get endRoomConfirm => 'To kończy pokój dla wszystkich.';
	@override String get end => 'Zakończ';
	@override String get playBlockedTitle => 'Odtwarzanie nie rozpoczęło się';
	@override String get playBlockedDescription => 'Naciśnij przycisk odtwarzania, aby rozpocząć oglądanie w pokoju.';
	@override late final _Translations$watchTogether$notices$pl notices = _Translations$watchTogether$notices$pl._(_root);
	@override late final _Translations$watchTogether$ended$pl ended = _Translations$watchTogether$ended$pl._(_root);
	@override late final _Translations$watchTogether$errors$pl errors = _Translations$watchTogether$errors$pl._(_root);
	@override String untitledEpisode({required Object number}) => 'Odcinek ${number}';
}

// Path: downloads
class _Translations$downloads$pl extends Translations$downloads$en {
	_Translations$downloads$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pobrania';
	@override String get manage => 'Zarządzaj';
	@override String get tvShows => 'Seriale TV';
	@override String get movies => 'Filmy';
	@override String get music => 'Muzyka';
	@override String tracksQueued({required Object count}) => '${count} utworów w kolejce do pobrania';
	@override String get noDownloads => 'Brak pobrań';
	@override String get noDownloadsDescription => 'Pobrane treści pojawią się tutaj do oglądania offline';
	@override String get downloadNow => 'Pobierz';
	@override String get deleteDownload => 'Usuń pobranie';
	@override String get retryDownload => 'Ponów pobieranie';
	@override String get downloadQueued => 'Pobranie w kolejce';
	@override String get downloadResumed => 'Pobieranie wznowione';
	@override String get serverErrorBitrate => 'Błąd serwera: plik może przekraczać zdalny limit bitrate';
	@override String get storageFull => 'Pobieranie zostało zatrzymane, aby chronić wolne miejsce. Zwolnij miejsce lub wybierz inną lokalizację pobierania, a następnie spróbuj ponownie.';
	@override String get storageUnavailable => 'Pobieranie zostało zatrzymane, ponieważ nie można sprawdzić dostępnego miejsca. Sprawdź lokalizację pobierania i spróbuj ponownie.';
	@override String episodesQueued({required Object count}) => '${count} odcinków w kolejce pobierania';
	@override String get downloadDeleted => 'Pobranie usunięte';
	@override String deleteConfirm({required Object title}) => 'Usunąć "${title}" z tego urządzenia?';
	@override String get deleteCollectionDownloads => 'Usuń pobrane pliki';
	@override String deleteCollectionDownloadsConfirm({required Object title}) => 'Usunąć wszystkie pliki pobrane w „${title}” z tego urządzenia?';
	@override String get collectionDownloadsDeleted => 'Pliki do pobrania usunięte';
	@override String get cancelledDownloadTitle => 'Anulowane pobieranie';
	@override String get cancelledDownloadMessage => 'To pobieranie zostało anulowane. Co chcesz zrobić?';
	@override String get allEpisodesAlreadyDownloaded => 'Wszystkie odcinki są już pobrane';
	@override String get resumeDownload => 'Wznów pobieranie';
	@override String get cancelledDownload => 'Anulowane pobieranie';
	@override String syncingFile({required Object file, required Object status}) => '${file} (synchronizowanie ${status})';
	@override String downloadedFileClickToComplete({required Object file}) => 'Pobrano ${file} — kliknij, aby dokończyć';
	@override String get partialDownloadClickToComplete => 'Pobrano częściowo — kliknij, aby dokończyć';
	@override String get deleting => 'Usuwanie...';
	@override String deletingWithProgress({required Object title, required Object current, required Object total}) => 'Usuwanie ${title}... (${current} z ${total})';
	@override String get queuedTooltip => 'W kolejce';
	@override String queuedFilesTooltip({required Object files}) => 'W kolejce: ${files}';
	@override String get downloadingTooltip => 'Pobieranie...';
	@override String downloadingFilesTooltip({required Object files}) => 'Pobieranie ${files}';
	@override String get noDownloadsTree => 'Brak pobrań';
	@override String get pauseAll => 'Wstrzymaj wszystko';
	@override String get resumeAll => 'Wznów wszystko';
	@override String get retryAll => 'Spróbuj ponownie';
	@override String get retryFailed => 'Ponów nieudane pobieranie';
	@override String get deleteAll => 'Usuń wszystko';
	@override String get selectVersion => 'Wybierz wersję';
	@override String get allEpisodes => 'Wszystkie odcinki';
	@override String get unwatchedOnly => 'Tylko nieobejrzane';
	@override String nextNUnwatched({required Object count}) => 'Następne ${count} nieobejrzanych';
	@override String get customAmount => 'Własna liczba...';
	@override String get includeSpecials => 'Uwzględnij odcinki specjalne';
	@override String get howManyEpisodes => 'Ile odcinków?';
	@override String get invalidEpisodeCount => 'Wprowadź prawidłową liczbę odcinków.';
	@override String get keepSynced => 'Synchronizuj na bieżąco';
	@override String get downloadOnce => 'Pobierz raz';
	@override String keepNUnwatched({required Object count}) => 'Zachowaj ${count} nieobejrzanych';
	@override String get editSyncRule => 'Edytuj regułę synchronizacji';
	@override String get removeSyncRule => 'Usuń regułę synchronizacji';
	@override String removeSyncRuleConfirm({required Object title}) => 'Zatrzymać synchronizację "${title}"? Pobrane odcinki zostaną zachowane.';
	@override String removeListSyncRuleConfirm({required Object title}) => 'Zatrzymać synchronizację "${title}"?';
	@override String get deleteSyncRuleDownloads => 'Usuń również powiązane pobrania';
	@override String get deleteSyncRuleDownloadsDescription => 'Pobrania używane przez inną regułę synchronizacji lub profil zostaną zachowane.';
	@override String syncRuleCreated({required Object count}) => 'Reguła synchronizacji utworzona — zachowywanie ${count} nieobejrzanych odcinków';
	@override String get syncRuleUpdated => 'Reguła synchronizacji zaktualizowana';
	@override String get syncRuleRemoved => 'Reguła synchronizacji usunięta';
	@override String get syncRuleAndDownloadsRemoved => 'Usunięto regułę synchronizacji i powiązane pobrania';
	@override String get syncRuleCleanupBusy => 'Reguły synchronizacji są aktualnie aktualizowane. Spróbuj ponownie za chwilę.';
	@override String get syncRuleCleanupUnavailable => 'Nie udało się bezpiecznie zidentyfikować powiązanych pobrań. Połącz się ponownie z serwerem i spróbuj ponownie albo usuń regułę bez usuwania pobrań.';
	@override String syncedNewEpisodes({required Object count, required Object title}) => 'Zsynchronizowano ${count} nowych odcinków dla ${title}';
	@override String get activeSyncRules => 'Reguły synchronizacji';
	@override String get noSyncRules => 'Brak reguł synchronizacji';
	@override String get manageSyncRule => 'Zarządzaj synchronizacją';
	@override String get editEpisodeCount => 'Liczba odcinków';
	@override String get editSyncFilter => 'Filtr synchronizacji';
	@override String get syncAllItems => 'Synchronizacja wszystkich elementów';
	@override String get syncUnwatchedItems => 'Synchronizacja nieobejrzanych elementów';
	@override String syncRuleServerContext({required Object server, required Object status}) => 'Serwer: ${server} • ${status}';
	@override String get syncRuleAvailable => 'Dostępne';
	@override String get syncRuleOffline => 'Brak połączenia';
	@override String get syncRuleSignInRequired => 'Wymagane logowanie';
	@override String get syncRuleAccessDenied => 'Odmowa dostępu';
	@override String get syncRuleNotAvailableForProfile => 'Niedostępne dla bieżącego profilu';
	@override String get syncRuleUnknownServer => 'Nieznany serwer';
	@override String get syncRuleListCreated => 'Utworzono regułę synchronizacji';
	@override late final _Translations$downloads$backgroundWarning$pl backgroundWarning = _Translations$downloads$backgroundWarning$pl._(_root);
	@override String get options => 'Opcje pobrań';
	@override late final _Translations$downloads$groupings$pl groupings = _Translations$downloads$groupings$pl._(_root);
	@override String get unknownLibrary => 'Nieznana biblioteka';
	@override String get unknownShow => 'Nieznany serial';
	@override String get unknownSeason => 'Nieznany sezon';
	@override String get unknownAlbum => 'Nieznany album';
	@override String completedOfTotal({required Object completed, required Object total}) => 'Ukończono ${completed}/${total}';
	@override String get errorFileNotFound => 'Nie znaleziono pliku (404)';
	@override String get errorDownloadNotAllowed => 'Serwer nie zezwala na pobieranie (403)';
	@override String get errorDownloadFailed => 'Pobieranie nie powiodło się';
	@override String errorDownloadFailedWithReason({required Object reason}) => 'Pobieranie nie powiodło się: ${reason}';
	@override String errorHttpStatus({required Object status}) => 'Pobieranie nie powiodło się (HTTP ${status})';
	@override String errorPostProcessing({required Object reason}) => 'Przetwarzanie końcowe nie powiodło się: ${reason}';
	@override String get reasonFileNotSaved => 'nie udało się zapisać pliku na tym urządzeniu';
	@override String get reasonCannotResume => 'nie udało się wznowić częściowego pobierania';
	@override String get reasonDeviceStorageFull => 'na tym urządzeniu zabrakło miejsca';
	@override String get notificationDownloading => 'Pobieranie...';
	@override String get notificationComplete => 'Pobieranie zakończone';
	@override String get notificationPaused => 'Pobieranie wstrzymane';
}

// Path: shaders
class _Translations$shaders$pl extends Translations$shaders$en {
	_Translations$shaders$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Shadery';
	@override String get noShaderDescription => 'Bez ulepszenia wideo';
	@override String get nvscalerDescription => 'Skalowanie obrazu NVIDIA dla ostrzejszego wideo';
	@override String get artcnnVariantNeutral => 'Neutralny';
	@override String get artcnnVariantDenoise => 'Odszumianie';
	@override String get artcnnVariantDenoiseSharpen => 'Odszumianie + wyostrzanie';
	@override String get qualityFast => 'Szybki';
	@override String get qualityHQ => 'Wysoka jakość';
	@override String get mode => 'Tryb';
	@override String get importShader => 'Importuj shader';
	@override String get customShaderDescription => 'Niestandardowy shader GLSL';
	@override String get shaderImported => 'Shader zaimportowany';
	@override String get shaderImportFailed => 'Nie udało się zaimportować shadera';
	@override String get deleteShader => 'Usuń shader';
	@override String deleteShaderConfirm({required Object name}) => 'Usunąć "${name}"?';
}

// Path: companionRemote
class _Translations$companionRemote$pl extends Translations$companionRemote$en {
	_Translations$companionRemote$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pilot';
	@override String connectedTo({required Object name}) => 'Połączono z ${name}';
	@override String get unknownDevice => 'Nieznane urządzenie';
	@override late final _Translations$companionRemote$session$pl session = _Translations$companionRemote$session$pl._(_root);
	@override late final _Translations$companionRemote$pairing$pl pairing = _Translations$companionRemote$pairing$pl._(_root);
	@override late final _Translations$companionRemote$remote$pl remote = _Translations$companionRemote$remote$pl._(_root);
	@override late final _Translations$companionRemote$errors$pl errors = _Translations$companionRemote$errors$pl._(_root);
	@override String get closedBeforeAuth => 'Połączenie zostało zamknięte przed uwierzytelnieniem';
}

// Path: videoSettings
class _Translations$videoSettings$pl extends Translations$videoSettings$en {
	_Translations$videoSettings$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get playbackSpeed => 'Prędkość odtwarzania';
	@override String get normalSpeed => 'Normalna';
	@override String sleepTimerActive({required Object duration}) => 'Aktywny (${duration})';
	@override String get zoom => 'Powiększenie';
	@override String get sleepTimer => 'Wyłącznik czasowy';
	@override String get audioSync => 'Synchronizacja audio';
	@override String get resyncPlayback => 'Ponownie zsynchronizuj odtwarzanie';
	@override String get resyncPlaybackDescription => 'Odśwież dźwięk i obraz w bieżącej pozycji';
	@override String get resyncPlaybackDone => 'Zażądano ponownej synchronizacji';
	@override String get resyncPlaybackFailed => 'Nie udało się zsynchronizować odtwarzania';
	@override String get subtitleSync => 'Synchronizacja napisów';
	@override String get hdr => 'HDR';
	@override String get hdrUnsupported => 'HDR nie jest tutaj dostępny — ten kompozytor pulpitu lub wyjście wideo nie może go przesyłać.';
	@override String get hdrToneMapping => 'Mapowanie tonów HDR';
	@override String get hdrToneMappingCompositor => 'Kompozytor';
	@override String get hdrToneMappingCompositorDescription => 'Przekazuj metadane HDR źródła bez zmian i pozwól kompozytorowi pulpitu je zmapować.';
	@override String get hdrToneMappingPlayer => 'Odtwarzacz';
	@override String get hdrToneMappingPlayerDescription => 'Mapuj w odtwarzaczu do szczytowej jasności wyświetlacza, a następnie przekaż kompozytorowi informację o wyniku.';
	@override String get hdrToneMappingFailed => 'Nie udało się zmienić mapowania tonów HDR — poprzedni tryb nadal jest aktywny.';
	@override String get audioOutput => 'Wyjście audio';
	@override String get performanceOverlay => 'Nakładka wydajności';
	@override String get audioOutputDolbyAtmos => 'Dolby Atmos';
	@override String get audioOutputDolbyAudio => 'Dolby Audio';
	@override String get audioOutputSurround => 'Przestrzenny';
	@override String get audioOutputSpatial => 'Dźwięk przestrzenny';
	@override String get audioOutputStereo => 'Stereo';
	@override String get audioNormalization => 'Normalizacja głośności';
	@override String get audioNormalizationDisablesPassthrough => 'Dekoduje dźwięk do PCM; przekazywanie jest wyłączone, gdy ta opcja jest włączona';
}

// Path: performanceOverlay
class _Translations$performanceOverlay$pl extends Translations$performanceOverlay$en {
	_Translations$performanceOverlay$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get color => 'Kolor';
	@override String get performance => 'Wydajność';
	@override String get buffer => 'Bufor';
	@override String get app => 'Aplikacja';
	@override String get decoder => 'Dekoder';
	@override String get rawDecoder => 'Surowy dekoder';
	@override String get tunneling => 'Tunelowanie';
	@override String get passthrough => 'Przekazywanie';
	@override String get aspect => 'Proporcje';
	@override String get rotation => 'Obrót';
	@override String get dvSource => 'Źródło DV';
	@override String get dvPath => 'Ścieżka DV';
	@override String get dvRouteDecoder => 'Dekoder Dolby Vision';
	@override String get dvRouteDecoderP81 => 'Dekoder Dolby Vision (P7 → 8.1)';
	@override String get dvRouteBaseLayer => 'Warstwa podstawowa';
	@override String get dvRouteBaseLayerHdr10 => 'Warstwa bazowa HDR10';
	@override String get dvRouteBaseLayerHlg => 'Warstwa bazowa HLG';
	@override String get dvRouteBaseLayerSdr => 'Warstwa bazowa SDR';
	@override String get dvRouteReshaped => 'Zmieniony kształt RPU (gpu-next)';
	@override String get p7Conversion => 'Konw. P7';
	@override String get sampleRate => 'Częstotliwość próbkowania';
	@override String get pixelFormat => 'Format pikseli';
	@override String get hwFormat => 'Format HW';
	@override String get matrix => 'Macierz';
	@override String get primaries => 'Barwy podstawowe';
	@override String get transfer => 'Charakterystyka przenoszenia';
	@override String get renderFps => 'FPS renderowania';
	@override String get displayFps => 'FPS ekranu';
	@override String get avSync => 'Synchronizacja A/V';
	@override String get dropped => 'Pominięte';
	@override String get dvRpus => 'DV RPU';
	@override String get dvRpuAverage => 'Śr. DV RPU';
	@override String get dvSampleAverage => 'Śr. próbki DV';
	@override String get maxLuma => 'Maks. luma';
	@override String get minLuma => 'Min. luma';
	@override String get maxCll => 'MaxCLL';
	@override String get maxFall => 'MaxFALL';
	@override String get cacheUsed => 'Użyta pamięć podręczna';
	@override String get cacheLimit => 'Limit pamięci podręcznej';
	@override String get speed => 'Szybkość';
	@override String get player => 'Odtwarzacz';
	@override String get memory => 'Pamięć';
	@override String get uiFps => 'UI FPS';
	@override String get fps => 'FPS';
	@override String get decoderAndroidHw => 'Android (sprzętowy)';
	@override String get decoderNvidiaHw => 'NVIDIA (sprzętowy)';
	@override String get decoderQualcommHw => 'Qualcomm (sprzętowy)';
	@override String get decoderMediatekHw => 'MediaTek (sprzętowy)';
	@override String get decoderExynosHw => 'Exynos (sprzętowy)';
	@override String get decoderSoftware => 'Programowy';
	@override String get decoderHardware => 'Sprzętowy';
	@override String get tunnelingActive => 'Aktywne';
	@override String dvRpuFailed({required Object converted, required Object failures}) => '${converted} (niepowodzenia: ${failures})';
}

// Path: externalPlayer
class _Translations$externalPlayer$pl extends Translations$externalPlayer$en {
	_Translations$externalPlayer$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zewnętrzny odtwarzacz';
	@override String get useExternalPlayer => 'Użyj zewnętrznego odtwarzacza';
	@override String get useExternalPlayerDescription => 'Otwieraj wideo w innej aplikacji';
	@override String get selectPlayer => 'Wybierz odtwarzacz';
	@override String get customPlayers => 'Niestandardowe odtwarzacze';
	@override String get systemDefault => 'Domyślny systemowy';
	@override String get addCustomPlayer => 'Dodaj niestandardowy odtwarzacz';
	@override String get playerName => 'Nazwa odtwarzacza';
	@override String get playerNameHint => 'Mój odtwarzacz';
	@override String get playerCommand => 'Polecenie';
	@override String get playerPackage => 'Nazwa pakietu';
	@override String get playerUrlScheme => 'Schemat URL';
	@override String get off => 'Wyłączony';
	@override String get launchFailed => 'Nie udało się otworzyć zewnętrznego odtwarzacza';
	@override String appNotInstalled({required Object name}) => '${name} nie jest zainstalowany';
	@override String get playInExternalPlayer => 'Odtwórz w zewnętrznym odtwarzaczu';
}

// Path: metadataEdit
class _Translations$metadataEdit$pl extends Translations$metadataEdit$en {
	_Translations$metadataEdit$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get editMetadata => 'Edytuj...';
	@override String get screenTitle => 'Edytuj metadane';
	@override String get basicInfo => 'Podstawowe informacje';
	@override String get artwork => 'Grafika';
	@override String get advancedSettings => 'Ustawienia zaawansowane';
	@override String get title => 'Tytuł';
	@override String get sortTitle => 'Tytuł do sortowania';
	@override String get originalTitle => 'Tytuł oryginalny';
	@override String get releaseDate => 'Data premiery';
	@override String get contentRating => 'Klasyfikacja wiekowa';
	@override String get studio => 'Studio';
	@override String get tagline => 'Slogan';
	@override String get summary => 'Opis';
	@override String get poster => 'Plakat';
	@override String get background => 'Tło';
	@override String get logo => 'Logo';
	@override String get squareArt => 'Kwadratowy obraz';
	@override String get selectPoster => 'Wybierz plakat';
	@override String get selectBackground => 'Wybierz tło';
	@override String get selectLogo => 'Wybierz logo';
	@override String get selectSquareArt => 'Wybierz kwadratowy obraz';
	@override String get fromUrl => 'Z URL';
	@override String get uploadFile => 'Prześlij plik';
	@override String get enterImageUrl => 'Wprowadź URL obrazu';
	@override String get imageUrl => 'URL obrazu';
	@override String get metadataUpdated => 'Metadane zaktualizowane';
	@override String get metadataUpdateFailed => 'Nie udało się zaktualizować metadanych';
	@override String get artworkUpdated => 'Grafika zaktualizowana';
	@override String get artworkUpdateFailed => 'Nie udało się zaktualizować grafiki';
	@override String get noArtworkAvailable => 'Brak dostępnej grafiki';
	@override String artworkOption({required Object index}) => 'Opcja grafiki ${index}';
	@override String selectedArtworkOption({required Object index}) => 'Opcja grafiki ${index}, wybrana';
	@override String get notSet => 'Nie ustawiono';
	@override String get libraryDefault => 'Domyślne dla biblioteki';
	@override String get accountDefault => 'Domyślne dla konta';
	@override String get seriesDefault => 'Domyślne dla serialu';
	@override String get episodeSorting => 'Sortowanie odcinków';
	@override String get oldestFirst => 'Najstarsze najpierw';
	@override String get newestFirst => 'Najnowsze najpierw';
	@override String get keep => 'Zachowaj';
	@override String get allEpisodes => 'Wszystkie odcinki';
	@override String latestEpisodes({required Object count}) => '${count} najnowszych odcinków';
	@override String get latestEpisode => 'Najnowszy odcinek';
	@override String episodesAddedPastDays({required Object count}) => 'Odcinki dodane w ciągu ostatnich ${count} dni';
	@override String get deleteAfterPlaying => 'Usuń odcinki po odtworzeniu';
	@override String get never => 'Nigdy';
	@override String get afterADay => 'Po jednym dniu';
	@override String get afterAWeek => 'Po tygodniu';
	@override String get afterAMonth => 'Po miesiącu';
	@override String get onNextRefresh => 'Przy następnym odświeżeniu';
	@override String get seasons => 'Sezony';
	@override String get show => 'Pokaż';
	@override String get hide => 'Ukryj';
	@override String get episodeOrdering => 'Kolejność odcinków';
	@override String get tmdbAiring => 'The Movie Database (kolejność emisji)';
	@override String get tvdbAiring => 'TheTVDB (kolejność emisji)';
	@override String get tvdbAbsolute => 'TheTVDB (numeracja bezwzględna)';
	@override String get metadataLanguage => 'Język metadanych';
	@override String get useOriginalTitle => 'Użyj oryginalnego tytułu';
	@override String get preferredAudioLanguage => 'Preferowany język audio';
	@override String get preferredSubtitleLanguage => 'Preferowany język napisów';
	@override String get subtitleMode => 'Tryb automatycznego wyboru napisów';
	@override String get manuallySelected => 'Wybrany ręcznie';
	@override String get shownWithForeignAudio => 'Wyświetlane przy dźwięku w obcym języku';
	@override String get alwaysEnabled => 'Zawsze włączone';
	@override String get tags => 'Tagi';
	@override String get addTag => 'Dodaj tag';
	@override String get genre => 'Gatunek';
	@override String get director => 'Reżyser';
	@override String get writer => 'Scenarzysta';
	@override String get producer => 'Producent';
	@override String get country => 'Kraj';
	@override String get collection => 'Kolekcja';
	@override String get label => 'Etykieta';
	@override String get quickTag => 'Szybki tag...';
}

// Path: matchScreen
class _Translations$matchScreen$pl extends Translations$matchScreen$en {
	_Translations$matchScreen$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get match => 'Dopasuj...';
	@override String get fixMatch => 'Popraw dopasowanie...';
	@override String get unmatch => 'Usuń dopasowanie';
	@override String get unmatchConfirm => 'Usunąć to dopasowanie? Plex będzie traktować element jako niedopasowany, dopóki nie zostanie dopasowany ponownie.';
	@override String get unmatchSuccess => 'Dopasowanie usunięte';
	@override String get unmatchFailed => 'Nie udało się usunąć dopasowania';
	@override String get matchApplied => 'Dopasowanie zastosowane';
	@override String get matchFailed => 'Nie udało się zastosować dopasowania';
	@override String get titleHint => 'Tytuł';
	@override String get yearHint => 'Rok';
	@override String get search => 'Szukaj';
	@override String get noMatchesFound => 'Nie znaleziono dopasowań';
}

// Path: serverTasks
class _Translations$serverTasks$pl extends Translations$serverTasks$en {
	_Translations$serverTasks$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zadania serwera';
	@override String get failedToLoad => 'Nie udało się załadować zadań';
	@override String get noTasks => 'Brak uruchomionych zadań';
}

// Path: trakt
class _Translations$trakt$pl extends Translations$trakt$en {
	_Translations$trakt$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Trakt';
	@override String get connected => 'Połączono';
	@override String connectedAs({required Object username}) => 'Połączono jako @${username}';
	@override String get disconnectConfirm => 'Rozłączyć konto Trakt?';
	@override String get disconnectConfirmBody => 'Luroka przestanie wysyłać zdarzenia do serwisu Trakt. Połączenie można przywrócić w dowolnym momencie.';
	@override String get scrobble => 'Śledzenie odtwarzania w czasie rzeczywistym';
	@override String get scrobbleDescription => 'Wysyłaj do serwisu Trakt zdarzenia odtwarzania, wstrzymania i zatrzymania.';
	@override String get watchedSync => 'Synchronizuj stan obejrzenia';
	@override String get watchedSyncDescription => 'Gdy oznaczysz element jako obejrzany w Luroka, zostanie on również oznaczony jako obejrzany w serwisie Trakt.';
}

// Path: mdblistShelves
class _Translations$mdblistShelves$pl extends Translations$mdblistShelves$en {
	_Translations$mdblistShelves$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get pasteFromPhone => 'Wklej z telefonu';
	@override String get pasteOnPhone => 'Wklej link MDBList w pilocie na telefonie.';
	@override String get connectFromPhone => 'Otwórz pilot na telefonie i wybierz ten telewizor. Użyj tej samej sieci Wi-Fi.';
	@override String get scanFromPhone => 'Otwórz pilot na telefonie i zeskanuj ten kod. Użyj tej samej sieci Wi-Fi.';
	@override String get scanTvCode => 'Zeskanuj kod telewizora';
	@override String get invalidTvCode => 'To nie jest kod pilota. Zeskanuj kod wyświetlony na telewizorze.';
	@override String get cameraUnavailable => 'Aparat jest niedostępny. Zezwól na dostęp do aparatu w ustawieniach telefonu.';
	@override String get title => 'Półki MDBList';
	@override String get addLink => 'Dodaj link MDBList';
	@override String get invalidLink => 'Wpisz link do listy z mdblist.com.';
	@override String get loadFailed => 'Nie udało się wczytać listy z MDBList.';
	@override String get imdb => 'Użyj listy IMDb';
	@override String get imdbHelp => 'Wyeksportuj prywatną listę obserwowanych IMDb do CSV i zaimportuj ją w ustawieniach MDBList w sekcji Import z innych usług. Aby lista była regularnie odświeżana, dodaj publiczną listę IMDb w Moje listy → Listy zewnętrzne. Następnie odśwież tę stronę.';
	@override String get importCsv => 'Instrukcja importu CSV';
	@override String get external => 'Listy zewnętrzne';
}

// Path: seerr
class _Translations$seerr$pl extends Translations$seerr$en {
	_Translations$seerr$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get yourRequest => 'Twoja prośba';
	@override String get statusApproved => 'Zatwierdzona';
	@override String get editSeasons => 'Edytuj sezony';
	@override String get cancelRequest => 'Anuluj zamówienie';
	@override String get cancelRequestConfirm => 'Anulować to zamówienie w Seerr?';
	@override String get retryRequest => 'Ponów zamówienie';
	@override String get openInSeerr => 'Otwórz w Seerr';
	@override String get copySeerrLink => 'Kopiuj link';
	@override String get checkLibrariesAgain => 'Sprawdź ponownie moje biblioteki';
	@override String get cantReachSeerr => 'Nie można połączyć się z Seerr';
	@override String get requestDeclined => 'Odrzucone';
	@override String get requestFailedStatus => 'Zamówienie nie powiodło się';
	@override String get requestChanged => 'Zamówienie zmieniło się w Seerr. Sprawdź jego stan i spróbuj ponownie.';
	@override String get requestChangeFailed => 'Nie udało się zaktualizować zamówienia';
	@override String get myRequests => 'Moje zamówienia';
	@override String get readyToWatch => 'Gotowe do oglądania';
	@override String newReadyRequests({required Object count}) => 'Nowe: ${count}';
	@override String get clearReady => 'Wyczyść listę Gotowe do oglądania';
	@override String get showCleared => 'Pokaż wyczyszczone';
	@override String get restoreCleared => 'Przywróć wyczyszczone';
	@override String get showArchived => 'Pokaż zarchiwizowane';
	@override String get archiveRequest => 'Archiwizuj';
	@override String get archiveCompleted => 'Archiwizuj zakończone prośby';
	@override String get archiveCompletedConfirm => 'Przenieść do archiwum prośby gotowe do oglądania, odrzucone i nieudane? Możesz je przywrócić w każdej chwili.';
	@override String get restoreRequest => 'Przywróć';
	@override String get awaitingApproval => 'Czeka na zatwierdzenie';
	@override String get needsAttention => 'Wymaga uwagi';
	@override String get searchAndRequest => 'Wyszukaj i zamów w Seerr';
	@override String get availableInSeerr => 'Dostępne według Seerr';
	@override String get notInYourLibraries => 'Według Seerr tytuł jest dostępny, ale nie znaleziono go w Twoich bibliotekach. Status może być nieaktualny.';
	@override String get requestHistoryFailed => 'Nie udało się wczytać Twoich zamówień';
	@override String get noMyRequests => 'Brak zamówień do wyświetlenia';
	@override String get readyNotifications => 'Powiadomienia o dostępnych tytułach';
	@override String get readyNotificationsDenied => 'Zezwól na powiadomienia Luroka w ustawieniach telefonu.';
	@override String get watchNow => 'Oglądaj teraz';
	@override String requestIsReady({required Object title}) => 'Twoje zamówienie jest gotowe: ${title}';
	@override String get title => 'Seerr';
	@override String get connectTitle => 'Połącz Seerr';
	@override String get serverUrl => 'Adres URL serwera';
	@override String get serverUrlHelper => 'Adres Twojej instancji Seerr';
	@override String get checkServer => 'Kontynuuj';
	@override String get signInWithJellyfin => 'Zaloguj się przez Jellyfin';
	@override String get signInWithEmby => 'Zaloguj się przez Emby';
	@override String get signInWithLocal => 'Użyj konta lokalnego';
	@override String get email => 'E-mail';
	@override String get noSignInMethods => 'Ta instancja Seerr nie oferuje metody logowania obsługiwanej przez Luroka.';
	@override String get instance => 'Instancja';
	@override String get disconnectConfirm => 'Odłączyć Seerr?';
	@override String get disconnectConfirmBody => 'Luroka zapomni tę instancję Seerr. Połącz ponownie w dowolnym momencie.';
	@override String get request => 'Zamów';
	@override String get request4k => 'Zamów w 4K';
	@override String get seasons => 'Sezony';
	@override String get allSeasons => 'Wszystkie sezony';
	@override String get chooseEpisodes => 'Wybierz odcinki';
	@override String get nextEpisode => 'Następny brakujący odcinek';
	@override String get nextFiveEpisodes => 'Następnych 5 brakujących odcinków';
	@override String episodeSelectionCount({required Object episodes}) => 'Wybrano: ${episodes}';
	@override String episodeSelectionEstimate({required Object episodes}) => 'Wybrano: około ${episodes}';
	@override String largeEpisodeRequest({required Object limit}) => 'To zgłoszenie obejmuje ponad ${limit} odcinków. Możesz kontynuować lub wybrać mniej.';
	@override String episodesSelected({required Object episodes}) => 'Wybrane odcinki: ${episodes}';
	@override String get requestEpisodes => 'Poproś o odcinki';
	@override String get episodeListFailed => 'Nie udało się wczytać odcinków tego sezonu.';
	@override String get episodeRequestsUnavailable => 'Ten serwer nie pozwala zgłaszać próśb o pojedyncze odcinki.';
	@override String get episodeTitleNotMatched => 'Ten serial nie ma identyfikatora TMDB. Spróbuj go znaleźć w wyszukiwarce Seerr.';
	@override String seasonEpisode({required Object season, required Object episode}) => 'Sezon ${season}, odcinek ${episode}';
	@override String get advancedOptions => 'Zaawansowane';
	@override String get destinationServer => 'Serwer docelowy';
	@override String get qualityProfile => 'Profil jakości';
	@override String get rootFolder => 'Folder główny';
	@override String get languageProfile => 'Profil językowy';
	@override String get tags => 'Tagi';
	@override String get noTags => 'Brak tagów';
	@override String defaultOption({required Object name}) => '${name} (domyślny)';
	@override String get animeNote => 'Ten serial jest anime.';
	@override String get requestSubmitted => 'Zamówienie wysłane';
	@override String requestFailed({required Object error}) => 'Zamówienie nie powiodło się: ${error}';
	@override String get requestsLoadFailed => 'Nie udało się wczytać opcji zamówienia';
	@override String get nothingToRequest => 'Wszystko jest już dostępne lub zamówione.';
	@override String get statusAvailable => 'Dostępne';
	@override String get statusPartiallyAvailable => 'Częściowo dostępne';
	@override String get notifyMe => 'Powiadom o dostępności';
	@override String get notificationsOn => 'Powiadomienia włączone';
	@override String get alreadyRequested => 'Już zgłoszono';
	@override String get monitoring => 'Ten tytuł jest obserwowany. Otrzymasz powiadomienie w Luroka, gdy pojawi się w twojej bibliotece.';
	@override String get watchingAvailability => 'Oczekiwanie na dostępność';
	@override String get stopWatching => 'Wyłącz powiadomienia';
	@override String get requestMissing => 'Poproś o brakujące sezony';
	@override String get requestAgain => 'Poproś ponownie';
	@override String get watchFailed => 'Nie udało się zaktualizować powiadomień.';
	@override String get statusRequested => 'Zamówione';
	@override String get statusProcessing => 'Przetwarzanie';
	@override String get statusBlocklisted => 'Na liście blokowanych';
	@override String couldNotReach({required Object url, required Object error}) => 'Nie udało się połączyć z ${url}: ${error}';
	@override String noInstanceAtUrl({required Object url, required Object status}) => 'Pod adresem ${url} nie ma instancji Seerr (HTTP ${status})';
	@override String get behindAuthProxy => 'Zamiast Seerr odpowiedział uwierzytelniający reverse proxy (SSO lub uwierzytelnianie HTTP). Luroka nie może się przez niego zalogować: pozwól, aby ścieżka /api/v1 Seerr omijała proxy dla tej aplikacji, albo użyj adresu, który dociera do Seerr bezpośrednio.';
	@override String get invalidUrl => 'Wprowadź adres serwera, np. https://seerr.example.com';
	@override String get quickConnectUnsupported => 'Ta instancja Seerr nie obsługuje Quick Connect. Wymagany jest Seerr 3.4 lub nowszy.';
	@override String get notInitialized => 'Ta instancja Seerr nie ukończyła konfiguracji początkowej';
	@override String get noPlexTokenForReauth => 'Brak tokenu Plex umożliwiającego ponowne zalogowanie';
	@override String get noStoredCredentials => 'Brak zapisanych danych logowania umożliwiających ponowne zalogowanie';
	@override String get signInRejected => 'Logowanie zostało odrzucone';
	@override String get noSessionCookie => 'Seerr nie utworzył pliku cookie sesji';
	@override String get freshCookieRejected => 'Seerr odrzucił nowy plik cookie sesji';
	@override String get noUserInformation => 'Seerr nie zwrócił informacji o użytkowniku';
	@override String get sessionRejectedAfterReauth => 'Sesja została odrzucona po ponownym zalogowaniu';
	@override String get permissionDenied => 'Seerr odrzucił tę akcję: Twoje konto nie ma już wymaganych uprawnień';
	@override String get permissionRevoked => 'Nie masz już uprawnień, aby to zamówić';
}

// Path: services
class _Translations$services$pl extends Translations$services$en {
	_Translations$services$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Usługi';
	@override String get hubSubtitle => 'Synchronizuj postęp oglądania i zamawiaj nowe tytuły.';
	@override String get discoverySection => 'Odkrywanie i prośby';
	@override String get trackingSection => 'Śledzenie i listy';
	@override String get seerrDescription => 'Wyszukuj filmy i seriale oraz wysyłaj prośby przez swój serwer Seerr.';
	@override String get tmdbDescription => 'Odkrywaj filmy i seriale, plakaty, oceny oraz szczegóły.';
	@override String get traktDescription => 'Śledź filmy i seriale, synchronizuj status obejrzenia i zarządzaj listą do obejrzenia.';
	@override String get malDescription => 'Synchronizuj listę anime i postęp oglądania.';
	@override String get anilistDescription => 'Śledź anime i synchronizuj postęp oglądania z AniList.';
	@override String get simklDescription => 'Śledź filmy, seriale i anime za pomocą Simkl.';
	@override String get mdblistDescription => 'Połącz listy MDBList i oceny filmów.';
	@override String connectionIntro({required Object service}) => 'Połącz ${service} z bieżącym profilem Luroka. W każdej chwili możesz tutaj zarządzać połączeniem i jego opcjami.';
	@override String connectService({required Object service}) => 'Połącz z ${service}';
	@override String get seerrConnectDescription => 'Połącz serwer Seerr, aby odkrywać i zamawiać filmy oraz seriale w Luroka.';
	@override String get seerrServerStep => 'Wpisz adres używany do otwierania Seerr. Sprawdzimy, które metody logowania obsługuje serwer.';
	@override String get seerrSignInStep => 'Wybierz metodę logowania obsługiwaną przez serwer.';
	@override String get integrations => 'Integracje';
	@override String get notConnected => 'Nie połączono';
	@override String connectedAs({required Object username}) => 'Połączono jako @${username}';
	@override String get scrobble => 'Automatycznie śledź postęp';
	@override String get scrobbleDescription => 'Aktualizuj swoją listę po ukończeniu odcinka lub filmu.';
	@override String disconnectConfirm({required Object service}) => 'Odłączyć ${service}?';
	@override String disconnectConfirmBody({required Object service}) => 'Luroka przestanie aktualizować ${service}. Połącz ponownie w dowolnym momencie.';
	@override String connectFailed({required Object service}) => 'Nie udało się połączyć z ${service}. Spróbuj ponownie.';
	@override late final _Translations$services$names$pl names = _Translations$services$names$pl._(_root);
	@override late final _Translations$services$simklReconnect$pl simklReconnect = _Translations$services$simklReconnect$pl._(_root);
	@override late final _Translations$services$deviceCode$pl deviceCode = _Translations$services$deviceCode$pl._(_root);
	@override late final _Translations$services$oauthProxy$pl oauthProxy = _Translations$services$oauthProxy$pl._(_root);
	@override late final _Translations$services$pendingAuth$pl pendingAuth = _Translations$services$pendingAuth$pl._(_root);
	@override late final _Translations$services$libraryFilter$pl libraryFilter = _Translations$services$libraryFilter$pl._(_root);
}

// Path: offlineRecovery
class _Translations$offlineRecovery$pl extends Translations$offlineRecovery$en {
	_Translations$offlineRecovery$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Twoje serwery są offline';
	@override String get description => 'Twoje pliki do pobrania są nadal dostępne. Spróbuj połączyć się ponownie, gdy serwer powróci, lub dodaj kolejny serwer.';
	@override String get appleTvDescription => 'Luroka nie może połączyć się z Twoimi serwerami multimediów. Spróbuj połączyć się ponownie, gdy będą dostępne, lub dodaj kolejny serwer, aby kontynuować oglądanie.';
	@override String get kidsDescription => 'Nie mogliśmy połączyć się z Twoim serwerem multimediów. Spróbuj połączyć się ponownie lub poproś rodzica o pomoc.';
	@override String get retrying => 'Łączę…';
	@override String get addServer => 'Dodaj serwer';
}

// Path: releaseUpdates
class _Translations$releaseUpdates$pl extends Translations$releaseUpdates$en {
	_Translations$releaseUpdates$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get manualInstructions => 'Pobierz archiwum wersji z GitHub, rozpakuj APK i zainstaluj je na swoim urządzeniu Android.';
	@override String get tvInstructions => 'Otwórz ten adres na telefonie lub komputerze albo zeskanuj kod QR, aby pobrać wersję.';
	@override String get pressBackAgain => 'Naciśnij ponownie przycisk Wstecz, aby zakończyć odtwarzanie';
}

// Path: profileIntegrations
class _Translations$profileIntegrations$pl extends Translations$profileIntegrations$en {
	_Translations$profileIntegrations$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Spraw, aby Luroka był Twój';
	@override String get description => 'Połącz swoje ulubione usługi, aby śledzić to, co oglądasz i zamawiać nowe filmy i programy. Każdy profil Luroka ma własne połączenia.';
	@override String get step => 'Opcjonalne integracje';
	@override String get examples => 'Trakt · Simkl · AniList · MyAnimeList · Seerr';
	@override String get connect => 'Poznaj integracje';
	@override String get later => 'Skonfiguruj później';
	@override String get manage => 'Zarządzaj integracjami';
	@override String forProfile({required Object name}) => 'Połączenia dla ${name}';
}

// Path: profileSetupGuide
class _Translations$profileSetupGuide$pl extends Translations$profileSetupGuide$en {
	_Translations$profileSetupGuide$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get useDefaults => 'Użyj ustawień domyślnych';
	@override String get tabletSpotlightStyle => 'Styl wyróżnienia na tablecie';
	@override String get spotlightClassic => 'Klasyczny';
	@override String get spotlightMarquee => 'Marquee';
	@override String get spotlightTonight => 'Propozycje na dziś';
	@override String get phoneSpotlight => 'Filmowe wyróżnienie na telefonie';
	@override String get phoneSpotlightCinematic => 'Pozioma grafika z nałożonym tytułem';
	@override String get phoneSpotlightClassic => 'Klasyczna karta z plakatem';
	@override String get title => 'Konfiguracja profilu';
	@override String get description => 'Wybierz sposób wyświetlania i działania Luroka dla tego profilu na tym urządzeniu. Wszystko możesz zmienić później w Ustawieniach.';
	@override String get appearanceStep => 'Wygląd';
	@override String get homeStep => 'Twój ekran główny';
	@override String get preview => 'Podgląd';
	@override String get previewTitle => 'Twój dom';
	@override String get previewPoster => 'Plakat';
	@override String get posterArtwork => 'Tylko grafika';
	@override String get posterWithDetails => 'Pokaż szczegóły plakatu';
	@override String get musicDescription => 'Odtwórz motyw filmu lub programu, gdy jego strona szczegółów jest otwarta, jeśli jest dostępna.';
	@override String get moreThemes => 'Więcej tematów';
	@override String get fewerThemes => 'Mniej tematów';
	@override String get spotlightHeading => 'Co powinno pojawić się w Spotlight?';
	@override String get progressHeading => 'Kontynuuj oglądanie i następny';
	@override String get skip => 'Użyj ustawień domyślnych i zacznij oglądać';
	@override String get finish => 'Zacznij oglądać';
	@override String get back => 'Powrót';
	@override String get kContinue => 'Kontynuuj';
	@override String get chooseLater => 'Wybierz biblioteki później';
	@override String get libraryScope => 'Zmienia to zawartość Luroka dla tego profilu; nie zmienia to uprawnień serwera.';
	@override String get createdTitle => 'Profil został utworzony';
	@override String get createdDescription => 'Twój nowy profil jest gotowy. Właściciel może go spersonalizować już przy pierwszym otwarciu.';
	@override String get switchProfile => 'Przełącz na ten profil';
	@override String get stayHere => 'Pozostań na bieżącym profilu';
}

// Path: animeFavorites
class _Translations$animeFavorites$pl extends Translations$animeFavorites$en {
	_Translations$animeFavorites$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get filter => 'Anime';
	@override String get manage => 'Zarządzaj anime';
	@override String get description => 'Automatyczne wykrywanie wykorzystuje nazwy bibliotek anime i dostępne tagi lub identyfikatory anime. Wybierz biblioteki i popraw poszczególne ulubione. Wybory dotyczące Twojego profilu są zapisywane na tym urządzeniu.';
	@override String get libraries => 'Biblioteki anime';
	@override String get libraryHint => 'Biblioteki o nazwie Anime są rozpoznawane automatycznie. Wybierz bibliotekę, aby zmienić jej klasyfikację.';
	@override String get titles => 'Ulubione tytuły';
	@override String get titleHint => 'Wybierz tytuł, aby oznaczyć go jako anime lub poprawić automatyczne dopasowanie.';
	@override String get automatic => 'Automatyczny';
	@override String get include => 'Anime';
	@override String get exclude => 'Nie anime';
	@override String get automaticIncluded => 'Automatyczny · Anime';
	@override String get automaticExcluded => 'Automatyczny · Nie anime';
	@override String get noLibraries => 'Brak dostępnych podłączonych bibliotek.';
	@override String get noTitles => 'Brak dostępnych ulubionych filmów i programów.';
	@override String get empty => 'Nie znaleziono ulubionych anime. Sprawdź swoje biblioteki anime lub oznacz tytuł jako anime.';
	@override String get saveFailed => 'Nie udało się zapisać ustawień anime. Spróbuj ponownie.';
}

// Path: addServer
class _Translations$addServer$pl extends Translations$addServer$en {
	_Translations$addServer$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String addMediaBrowserTitle({required Object product}) => 'Dodaj serwer ${product}';
	@override String get serverUrls => 'Adresy URL serwera';
	@override String get serverUrlsHelper => 'Można podać wiele adresów URL rozdzielonych przecinkami.';
	@override String get findServer => 'Znajdź serwer';
	@override String searchingLocalMediaBrowserServers({required Object product}) => 'Szukanie lokalnych serwerów ${product}...';
	@override String localMediaBrowserServers({required Object product}) => 'Zapisane i pobliskie serwery ${product}';
	@override String get username => 'Nazwa użytkownika';
	@override String get password => 'Hasło';
	@override String get signIn => 'Zaloguj się';
	@override String get change => 'Zmień';
	@override String get required => 'Wymagane';
	@override String couldNotReachServer({required Object error}) => 'Nie udało się połączyć z serwerem: ${error}';
	@override String signInFailed({required Object error}) => 'Logowanie nie powiodło się: ${error}';
	@override String quickConnectFailed({required Object error}) => 'Quick Connect nie powiodło się: ${error}';
	@override String get addPlexTitle => 'Zaloguj się przez Plex';
	@override String get pinExpired => 'PIN wygasł przed zalogowaniem. Spróbuj ponownie.';
	@override String failedToRegisterAccount({required Object error}) => 'Nie udało się zarejestrować konta: ${error}';
	@override String enterMediaBrowserUrlError({required Object product}) => 'Podaj adres URL serwera ${product}';
	@override String get addConnectionTitle => 'Dodaj połączenie';
	@override String addConnectionTitleScoped({required Object name}) => 'Dodaj do ${name}';
	@override String get signInWithPlexCard => 'Zaloguj się przez Plex';
	@override String get signInWithPlexCardSubtitle => 'Autoryzuj to urządzenie. Serwery udostępnione zostaną dodane.';
	@override String get signInWithPlexCardSubtitleScoped => 'Autoryzuj konto Plex. Użytkownicy Strona główna staną się profilami.';
	@override String connectToMediaBrowserCard({required Object product}) => 'Połącz z ${product}';
	@override String get connectToMediaBrowserCardSubtitle => 'Podaj adres URL serwera, nazwę użytkownika i hasło.';
	@override String connectToMediaBrowserCardSubtitleScoped({required Object product, required Object name}) => 'Zaloguj się do serwera ${product}. Powiązane z ${name}.';
	@override String get borrowFromAnotherProfile => 'Pożycz z innego profilu';
	@override String get borrowFromAnotherProfileSubtitle => 'Użyj połączenia innego profilu. Profile chronione PIN-em wymagają podania PIN-u.';
	@override String get invalidCredentials => 'Nieprawidłowa nazwa użytkownika lub hasło';
	@override String get authResponseNotJson => 'Odpowiedź uwierzytelniania ma nieprawidłowy format JSON';
	@override String get authResponseIncomplete => 'Odpowiedź logowania z serwera była niekompletna';
	@override String get quickConnectRejected => 'Quick Connect został odrzucony przez serwer';
	@override String get quickConnectNotJson => 'Odpowiedź Quick Connect ma nieprawidłowy format JSON';
	@override String get quickConnectMissingFields => 'W odpowiedzi Quick Connect brakuje kodu lub sekretu';
	@override String get quickConnectPollRejected => 'Odpytywanie Quick Connect zostało odrzucone przez serwer';
	@override String get serverTimedOut => 'Serwer nie odpowiedział w wymaganym czasie';
	@override String get responseNotJson => 'Odpowiedź serwera ma nieprawidłowy format JSON';
	@override String responseMissingIdentity({required Object product}) => 'W odpowiedzi brakuje identyfikatora lub nazwy serwera — czy to serwer ${product}?';
	@override String probeFailed({required Object error}) => 'Nie udało się połączyć z serwerem: ${error}';
	@override String enterAtLeastOneUrl({required Object product}) => 'Wprowadź co najmniej jeden adres URL serwera ${product}';
	@override String noReachableServer({required Object product}) => 'Nie znaleziono żadnego osiągalnego serwera ${product}';
	@override String urlsPointToDifferentServers({required Object product}) => 'Te adresy URL wskazują różne serwery ${product}';
	@override String urlDoesNotMatchServer({required Object product}) => 'Ten adres URL nie odpowiada serwerowi ${product}';
	@override String get redirectUnsupported => 'Serwer przekierował do nieobsługiwanego adresu URL';
	@override String redirectDifferentHost({required Object product}) => 'Serwer przekierował do innego hosta. Wprowadź bezpośrednio docelowy adres URL serwera ${product}.';
	@override String get redirectInsecure => 'Serwer przekierował z HTTPS do niezabezpieczonego adresu URL';
	@override String redirectUnsupportedEnterFinal({required Object product}) => 'Serwer przekierował do nieobsługiwanego adresu URL. Wprowadź bezpośrednio docelowy adres URL serwera ${product}.';
}

// Path: showDetailLayout
class _Translations$showDetailLayout$pl extends Translations$showDetailLayout$en {
	_Translations$showDetailLayout$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get related => 'Podobne tytuły';
	@override String get title => 'Układ szczegółów serialu';
	@override String get seasons => 'Wybierz sezon';
	@override String get details => 'Szczegóły';
	@override String get compact => 'Kompaktowa lista odcinków';
	@override String get cinematic => 'Kinowy';
	@override String get episodes => 'Odcinki';
	@override String get cast => 'Obsada';
	@override String get description => 'Wybierz sposób wyświetlania seriali i odcinków na telewizorze.';
}

// Path: tvEdgeMenu
class _Translations$tvEdgeMenu$pl extends Translations$tvEdgeMenu$en {
	_Translations$tvEdgeMenu$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get allLibraries => 'Wszystkie biblioteki';
	@override String get closeHint => 'W prawo lub Wstecz, aby zamknąć';
	@override String get top => 'Górny pasek';
	@override String get title => 'Nawigacja na telewizorze';
	@override String get browse => 'Przeglądaj';
	@override String get more => 'Więcej';
	@override String get hint => 'Naciśnij w lewo na pierwszej pozycji w wierszu, aby otworzyć menu boczne. Naciśnij w prawo lub Wstecz, aby wrócić.';
	@override String get tryMenu => 'Wypróbuj nawigację';
	@override String get both => 'Górny pasek i menu boczne';
}

// Path: iconStyles
class _Translations$iconStyles$pl extends Translations$iconStyles$en {
	_Translations$iconStyles$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get current => 'Luroka Bold';
	@override String get lucideDescription => 'Proste ikony liniowe z ikonami Material jako zamiennikami.';
	@override String get lucide => 'Lucide';
	@override String get outline => 'Material Outline';
	@override String get title => 'Styl ikon';
	@override String get description => 'Wybierz wygląd elementów sterujących. Zmiany dotyczą tego profilu.';
}

// Path: episodeDetails
class _Translations$episodeDetails$pl extends Translations$episodeDetails$en {
	_Translations$episodeDetails$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get previous => 'Poprzedni odcinek';
	@override String get next => 'Następny odcinek';
}

// Path: kidsUi
class _Translations$kidsUi$pl extends Translations$kidsUi$en {
	_Translations$kidsUi$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get labelMoonlight => 'Światło księżyca';
	@override String get labelGalaxy => 'Galaktyka';
	@override String get labelRedCarpet => 'Czerwony dywan';
	@override String get labelTreehouse => 'Domek na drzewie';
	@override String get labelBeach => 'Plaża';
	@override String get labelCastle => 'Zamek';
	@override String get labelCamping => 'Kemping';
	@override String get labelWinter => 'Zima';
	@override String get labelUnderwater => 'Pod wodą';
	@override String get labelTapYourFavourite => 'Kliknij swój ulubiony';
	@override String get labelDecideLater => 'Zdecyduj później';
	@override String get labelGettingYourMovieReady => 'Przygotowuję film…';
	@override String get labelSkipIntro => 'Pomiń wprowadzenie';
	@override String get labelWatchLater => 'Obejrzyj później';
	@override String get labelSavedToWatchLater => 'Zapisano do obejrzenia później';
	@override String get labelRemovedFromWatchLater => 'Usunięto z Obejrzyj później';
	@override String get labelCarousel => 'Karuzela';
	@override String get labelBeforeBed => 'Przed łóżkiem';
	@override String get labelNewForYou => 'Nowość dla Ciebie';
	@override String get labelLittleKids => 'Małe dzieci';
	@override String get labelWorlds => 'Światy';
	@override String get labelExploreWorlds => 'Odkrywaj światy';
	@override String get labelCharacters => 'Postacie';
	@override String get labelDinosaurs => 'Dinozaury';
	@override String get labelDinos => 'Dinozaury';
	@override String get labelLibraryListUnavailableCheckYourServerConnection => 'Lista bibliotek niedostępna. Sprawdź połączenie z serwerem.';
	@override String get labelServerLibraryListIncompleteCheckServerAvailability => 'Lista bibliotek serwera jest niekompletna. Sprawdź dostępność serwera.';
	@override String get labelNoLibrariesReturnedByTheConnectedServers => 'Podłączone serwery nie zwróciły żadnych bibliotek.';
	@override String get labelTravel => 'Podróż';
	@override String get labelWatchAgain => 'Obejrzyj ponownie';
	@override String get labelChooseATitle => 'Wybierz tytuł';
	@override String get labelAllTitles => 'Wszystkie tytuły';
	@override String get labelQuickWatch => 'Na chwilę';
	@override String get labelAddedToMyFavourites => 'Dodano do Moich ulubionych';
	@override String get labelRemovedFromMyFavourites => 'Usunięto z Moich ulubionych';
	@override String get labelPickAStory => 'Wybierz historię';
	@override String get labelNotTonight => 'Nie dzisiaj';
	@override String get labelIdWatchIt => 'Obejrzałbym to';
	@override String get labelLoveIt => 'Uwielbiam to!';
	@override String get labelAnything => 'Cokolwiek';
	@override String get labelViewer => 'Przeglądarka';
	@override String get labelNewToUs => 'Nowość dla nas';
	@override String get labelFavourites => 'Ulubione';
	@override String get labelNoTakersThisTimeTryShufflingTheMovies => 'Tym razem nie ma chętnych. Spróbuj pomieszać filmy.';
	@override String get labelThisMovieIsNoLongerAvailableForEveryone => 'Ten film nie jest już dostępny dla wszystkich.';
	@override String get labelOff => 'Wył.';
	@override String get labelShuffle => 'Przetasuj';
	@override String get labelGuest => 'Gość';
	@override String get labelAddSomeone => 'Dodaj kogoś';
	@override String get labelMum => 'Mamo';
	@override String get labelDad => 'Tata';
	@override String get labelFriend => 'Przyjaciel';
	@override String get labelEnterAName => 'Wpisz nazwę';
	@override String get labelChooseADifferentName => 'Wybierz inną nazwę.';
	@override String get labelCancel => 'Anuluj';
	@override String get labelAdd => 'Dodaj';
	@override String get labelFamilyNight => 'Rodzinny wieczór';
	@override String get labelJustMe => 'Tylko ja';
	@override String get labelWatchTogether => 'Oglądaj razem';
	@override String get labelPastNights => 'Poprzednie wieczory';
	@override String get labelEveryoneVotesGuestsFollowTheChildrensViewingLimits => 'Wszyscy głosują. Goście przestrzegają ograniczeń oglądania dla dzieci.';
	@override String get labelContinue => 'Kontynuuj';
	@override String get labelFunny => 'Śmieszne';
	@override String get labelMagic => 'Magia';
	@override String get labelAdventure => 'Przygoda';
	@override String get labelAnimals => 'Zwierzęta';
	@override String get labelSleepy => 'Śpiący';
	@override String get labelAnyLength => 'Dowolna długość';
	@override String get labelUpTo30Min => 'Do 30 minut';
	@override String get labelUpTo1Hour => 'Do 1 godziny';
	@override String get labelFullMovie => 'Pełny film';
	@override String get labelSkipAndSurpriseUs => 'Pomiń i zaskocz nas';
	@override String get labelFindMovies => 'Znajdź filmy';
	@override String get labelPickForUs => 'Wybierz dla nas';
	@override String get labelAllMatchingMoviesAreAlreadyHere => 'Wszystkie pasujące filmy są już tutaj.';
	@override String get labelChooseAnotherMovie => 'Wybierz inny film';
	@override String get labelNoMatchesYetTryAnotherMoodOrLength => 'Nie ma jeszcze żadnych meczów. Wypróbuj inny nastrój lub długość.';
	@override String get labelStartVoting => 'Zacznij głosować';
	@override String get labelPickForMe => 'Wybierz dla mnie';
	@override String get labelBrowseAll => 'Przeglądaj wszystko';
	@override String get labelReplaceLast => 'Wymień ostatni';
	@override String get labelAddMovie => 'Dodaj film';
	@override String get labelChooseYourMovie => 'Wybierz swój film';
	@override String get label01Or2Points => '0, 1 lub 2 punkty';
	@override String get labelStillTiedARandomDrawPickedThisMovie => 'Nadal związany! Ten film wybrało losowe losowanie.';
	@override String get labelStartMovie => 'Rozpocznij film';
	@override String get labelHideResults => 'Ukryj wyniki';
	@override String get labelSeeResults => 'Zobacz wyniki';
	@override String get labelVoteAgain => 'Zagłosuj ponownie';
	@override String get labelMoviesYouStartHereWillAppearOnThis => 'Filmy, które tu uruchomisz, pojawią się na tej półce.';
	@override String get labelCouldNotSaveYourCinema => 'Nie udało się zapisać Twojego kina.';
	@override String get labelDidYouEnjoyIt => 'Czy podobało ci się?';
	@override String get labelLovedIt => 'Bardzo mi się podobało';
	@override String get labelItWasGood => 'To było dobre';
	@override String get labelNotForMe => 'Nie dla mnie';
	@override String get labelCouldNotSaveYourRating => 'Nie można zapisać Twojej oceny.';
	@override String get labelMovieNight => 'Wieczór filmowy';
	@override String get labelWhosWatching => 'Kto ogląda?';
	@override String get labelWhatsTheMood => 'Jaki jest nastrój?';
	@override String get labelChooseAMoodAndALength => 'Wybierz nastrój i długość.';
	@override String get labelTonightsNominees => 'Nominowani dzisiejszego wieczoru';
	@override String get labelChooseAMovieOrBrowseAll => 'Wybierz film lub przejrzyj wszystkie.';
	@override String get labelChooseAPosterToReplaceIt => 'Wybierz plakat, który go zastąpi.';
	@override String get labelYourVotesArePrivate => 'Twoje głosy są prywatne.';
	@override String get labelReady => 'Gotowy';
	@override String get labelItsATie => 'To krawat!';
	@override String get labelRateTheFinalistsAgainAnotherTieGoesTo => 'Oceń finalistów jeszcze raz. Kolejny remis kończy się losowaniem.';
	@override String get labelFinalVote => 'Głosowanie końcowe';
	@override String get labelStillTied => 'Nadal związany!';
	@override String get labelLetTheWheelDecide => 'Niech koło zadecyduje.';
	@override String get labelTonightsMovie => 'Dzisiejszy film';
	@override String get labelTonightsWinner => 'Zwycięzca dzisiejszego wieczoru!';
	@override String get labelChosenByDraw => 'Wybrany w drodze losowania';
	@override String get labelChooseAMovieToRateIt => 'Wybierz film, aby go ocenić.';
	@override String get labelYourCinema => 'Twoje kino';
	@override String get labelRememberedForYourNextMovieNight => 'Zapamiętane na następny wieczór filmowy.';
	@override String get labelNoIntro => 'Brak wstępu';
	@override String get labelOriginal => 'Oryginał';
	@override String get labelLagoon => 'Laguna';
	@override String get labelPeach => 'Brzoskwinia';
	@override String get labelLilac => 'Liliowy';
	@override String get labelSailor => 'Żeglarz';
	@override String get labelExplorer => 'Odkrywca';
	@override String get labelBest => 'Najlepiej';
	@override String get labelMovies => 'Filmy';
	@override String get labelLibraryUnavailable => 'Biblioteka niedostępna';
	@override String get labelNoMorePermittedEpisodesAvailable => 'Nie ma już dostępnych dozwolonych odcinków';
	@override String get labelWholeSeason => 'Cały sezon';
	@override String get labelSaveSelection => 'Zapisz wybór';
	@override String get labelCouldNotLoadEpisodesTryAgain => 'Nie udało się wczytać odcinków. Spróbuj ponownie.';
	@override String get labelNoMoviesFitThisTripTryMoreTime => 'Żaden film nie pasuje do tej wycieczki. Wypróbuj więcej czasu lub wolnego miejsca.';
	@override String get labelSelected => 'Wybrane';
	@override String get labelDownloaded => 'Pobrano';
	@override String get labelSmallest => 'Najmniejszy';
	@override String get labelPackForMyTrip => 'Spakuj się na moją podróż';
	@override String get labelPickYourTripLengthAndFilePreferencePack => 'Wybierz długość podróży i preferencje pliku. Pakiet na moją podróż zastępuje selekcję filmami, które pasują. Jakość zależy od dostępnych wersji.';
	@override String get labelSearchTitles => 'Wyszukaj tytuły';
	@override String get labelJumpToLetter => 'Przejdź do litery';
	@override String get labelAll => 'Wszystko';
	@override String get labelShows => 'Seriale TV';
	@override String get labelNoTitlesHereYet => 'Nie ma tu jeszcze żadnych tytułów';
	@override String get labelCouldNotCancelDownload => 'Nie można anulować pobierania';
	@override String get labelShow => 'Serial TV';
	@override String get labelContinueWatching => 'Kontynuuj oglądanie';
	@override String get labelShortAdventures => 'Krótkie przygody';
	@override String get labelMiniMovies => 'Minifilmy';
	@override String get labelSomethingNew => 'Coś nowego';
	@override String get labelFindMoreShows => 'Znajdź więcej programów';
	@override String get labelResume => 'Wznów';
	@override String get labelPlay => 'Odtwórz';
	@override String get labelStartWatching => 'Zacznij oglądać';
	@override String get labelPreviousTitle => 'Poprzedni tytuł';
	@override String get labelNextTitle => 'Następny tytuł';
	@override String get labelDetails => 'Szczegóły';
	@override String get labelRemoveFavourite => 'Usuń ulubione';
	@override String get labelAddFavourite => 'Dodaj ulubione';
	@override String get labelRemoveFromWatchLater => 'Usuń z Obejrzyj później';
	@override String get labelAddToWatchLater => 'Dodaj do obejrzenia później';
	@override String get labelPlayAgain => 'Zagraj ponownie';
	@override String get labelMoreEpisodes => 'Więcej odcinków';
	@override String get labelJustOneEpisode => 'Tylko jeden odcinek';
	@override String get labelFinishAMovieOrEpisodeAndItWill => 'Zakończ film lub odcinek, a pojawi się on tutaj.';
	@override String get labelYourFinishedStoriesArentAvailableRightNow => 'Twoje ukończone historie nie są teraz dostępne.';
	@override String get labelChooseYourFirstStoryForThisCollection => 'Wybierz swoją pierwszą historię do tej kolekcji.';
	@override String get labelNoStoriesFitThisTimeTryALonger => 'Tym razem żadne historie nie pasują. Wypróbuj dłuższy wybór.';
	@override String get labelPickAnotherStory => 'Wybierz inną historię';
	@override String get labelAddTitles => 'Dodaj tytuły';
	@override String get labelKidsRadio => 'Radio dla dzieci';
	@override String get labelMyFavourites => 'Moje ulubione';
	@override String get labelSomeStoriesAreUnavailable => 'Niektóre historie są niedostępne';
	@override String get labelSeeAll => 'Zobacz wszystko';
	@override String get labelMyCollections => 'Moje zbiory';
	@override String get labelEditCollections => 'Edytuj kolekcje';
	@override String get labelPrepareForTravelParentPin => 'Przygotuj się do podróży · PIN rodzica';
	@override String get labelWaitingForAnAvailableCopy => 'Czekam na dostępny egzemplarz';
	@override String get labelWaitingForTheHostToPickAMovie => 'Czekam, aż gospodarz wybierze film';
	@override String get labelThemeColour => 'Kolor motywu';
	@override String get labelDefault => 'Domyślne';
	@override String get labelSaved => 'Zapisano';
	@override String get labelCouldNotPlayThisTrack => 'Nie można odtworzyć tego utworu.';
	@override String get labelNoApprovedTracksAvailableRightNow => 'W tej chwili nie są dostępne żadne zatwierdzone utwory.';
	@override String get labelSleepTimer => 'Timer uśpienia';
	@override String get labelMusicAndStoriesPickedByAParent => 'Muzyka i historie wybrane przez rodzica';
	@override String get labelTravelMyDownloads => 'Podróże • Moje pliki do pobrania';
	@override String get labelWaitingForAParent => 'Czekam na rodzica';
	@override String get labelAskAParent => 'Zapytaj rodzica';
	@override String get labelHomeStyle => 'Styl domowy';
	@override String get labelAuto => 'Automat';
	@override String get labelKids => 'Dzieci';
	@override String get labelOlderKids => 'Starsze dzieci';
	@override String get labelMyCompanion => 'Mój towarzysz';
	@override String get labelReadFocusedTitlesAloud => 'Przeczytaj na głos wybrane tytuły';
	@override String get labelHomeAvatarAccessory => 'Akcesorium do awatara domowego';
	@override String get labelOutfit => 'Strój';
	@override String get labelColour => 'Kolor';
	@override String get labelFamilyIntelligence => 'Inteligencja rodzinna';
	@override String get labelCheckAgeRatingsReviewTitlesAndSetContent => 'Sprawdź kategorie wiekowe, przeglądaj tytuły i ustalaj limity treści';
	@override String get labelSensitiveContent => 'Treści wrażliwe';
	@override String get labelHidesMatchesInEnglishDescriptionsGenresAndAdvisories => 'Ukrywa dopasowania w angielskich opisach, gatunkach i poradach. Brakujące lub niekompletne etykiety mogą powodować pominięcie scen.';
	@override String get labelTravelDownloadAllowance => 'Limit pobierania plików podróżnych';
	@override String get labelUsesReportedMediaSizesExistingDownloadsAreKept => 'Używa zgłoszonych rozmiarów multimediów. Istniejące pliki do pobrania zostaną zachowane.';
	@override String get labelNoLimit => 'Bez limitu';
	@override String get labelPlayTheNextEpisodeAutomatically => 'Odtwórz następny odcinek automatycznie';
	@override String get labelAlwaysOffInTheLast30MinutesBefore => 'Zawsze wyłączone w ciągu ostatnich 30 minut przed snem.';
	@override String get labelOnlyStartMoviesThatFitBeforeBedtime => 'Oglądaj tylko te filmy, które pasują przed snem';
	@override String get labelUsesTheFullRuntimeMoviesWithoutARuntime => 'Wykorzystuje cały czas działania. W przypadku filmów bez środowiska wykonawczego należy to wyłączyć.';
	@override String get labelSaturdayAndSunday => 'Sobota i niedziela';
	@override String get labelUseDailyLimit => 'Skorzystaj z dziennego limitu';
	@override String get labelLearningHours => 'Godziny nauki';
	@override String get labelOnlyTitlesMarkedByAParentInKids => 'W tych godzinach można odtwarzać tylko tytuły zaznaczone przez rodzica w profilach Dzieci. Bez zaznaczonych tytułów odtwarzanie jest blokowane.';
	@override String get labelLearningStarts => 'Rozpoczyna się nauka';
	@override String get labelLearningEnds => 'Nauka się kończy';
	@override String get labelLearning => 'Nauka';
	@override String get labelReviewOnThisDevice => 'Recenzja tego urządzenia';
	@override String get labelAllowOnePlaybackStart => 'Zezwalaj na jedno rozpoczęcie odtwarzania';
	@override String get labelApproveThisEpisode => 'Zatwierdź ten odcinek';
	@override String get labelAlwaysApproveAgeAndLibraryRulesStillApply => 'Zawsze zatwierdzaj • nadal obowiązują zasady dotyczące wieku i biblioteki';
	@override String get labelDeny => 'Odmów';
	@override String get labelNoLibraryTitlesOnHomeOpenAMovie => 'Brak tytułów bibliotecznych na stronie głównej. Otwórz film lub program i wybierz Profile dzieci.';
	@override String get labelAParentRatingCanFillAMissingRating => 'Ocena nadrzędna może wypełnić brakującą ocenę. Nadal obowiązują bardziej rygorystyczne zasady dotyczące wieku i bibliotek.';
	@override String get labelParentMinimumAge => 'Minimalny wiek rodzica';
	@override String get labelNotSet => 'Nie ustawiono';
	@override String get labelNotAssessed => 'Nie oceniane';
	@override String get labelBlockThisTitle => 'Zablokuj ten tytuł';
	@override String get labelConflictingTitleIdsCheckYourServerMatch => 'Sprzeczne identyfikatory tytułów · sprawdź dopasowanie serwera';
	@override String get labelBlocked => 'Zablokowany';
	@override String get labelFamilyGuide => 'Przewodnik rodzinny';
	@override String get labelMovieNightCinemaIntro => 'Wprowadzenie do kina na Noc Filmową';
	@override String get labelShowTheTheatreWhileTheMovieLoads => 'Pokaż kino podczas ładowania filmu.';
	@override String get labelWorldsLibraryCheck => 'Sprawdzanie biblioteki światów';
	@override String get labelAllAvailableLibrariesLoaded => 'Załadowano wszystkie dostępne biblioteki.';
	@override String get labelCheckUsUkAndGermanCertificationsThroughTmdb => 'Sprawdź certyfikaty w USA, Wielkiej Brytanii i Niemczech za pośrednictwem TMDB i poszukaj wskazówek dotyczących treści w opisach Cinemeta. Czeki udostępniają identyfikatory tytułów, a nie dane podrzędne. Recenzje są zapisywane na tym urządzeniu.';
	@override String get labelCheckMoviesAndShowsOnHome => 'Sprawdź filmy i programy na stronie głównej';
	@override String get labelCheckThisTitle => 'Sprawdź ten tytuł';
	@override String get labelOnlyVerifiedTitles => 'Tylko sprawdzone tytuły';
	@override String get labelHideUncheckedTitlesAndConflictingRatingsUntilReviewed => 'Ukryj niezaznaczone tytuły i sprzeczne oceny do czasu sprawdzenia. Wymagany jest znany wiek.';
	@override String get labelContentLimits => 'Limity treści';
	@override String get labelMaximumIntensityAllowed => 'Maksymalna dozwolona intensywność';
	@override String get labelUsesYourAssessmentsAndEnglishMetadataCluesUnlabelled => 'Wykorzystuje Twoje oceny i wskazówki dotyczące metadanych w języku angielskim. Sceny nieoznaczone można pominąć.';
	@override String get labelNeedsReview => 'Wymaga przeglądu';
	@override String get labelCheckedTitles => 'Sprawdzone tytuły';
	@override String get labelPyjamas => 'Piżama';
	@override String get labelGoodnight => 'Dobranoc';
	@override String get labelFinishThisEpisode => 'Zakończ ten odcinek';
	@override String get labelRemoveFromKidsRadio => 'Usuń z radia dla dzieci';
	@override String get labelAddToKidsRadioRatingAndLibraryRules => 'Dodaj do Radia dla dzieci • Obowiązują zasady dotyczące oceniania i biblioteki';
	@override String get labelRemoveFromAskAParent => 'Usuń z Zapytaj rodzica';
	@override String get labelShowTitleInAskAParent => 'Pokaż tytuł w Zapytaj rodzica';
	@override String get labelRemoveFromLearningHours => 'Usuń z godzin nauki';
	@override String get labelAllowDuringLearningHours => 'Zezwalaj w godzinach nauki';
	@override String get labelRemoveFromParentPicks => 'Usuń z wyborów nadrzędnych';
	@override String get labelSendToParentPicks => 'Wyślij do wybranych rodziców';
	@override String get labelUnhide => 'Odkryj';
	@override String get labelHide => 'Ukryj';
	@override String get labelRemoveApproval => 'Usuń zatwierdzenie';
	@override String get labelApprove => 'Zatwierdź';
	@override String get labelApproveForAllLinkedKids => 'Zatwierdź dla wszystkich połączonych dzieci';
	@override String get labelParentPicks => 'Wybiera rodzic';
	@override String get labelSpace => 'Kosmos';
	@override String get labelBecauseYouLove => 'Bo lubisz…';
	@override String get labelNewAdventures => 'Nowe przygody';
	@override String get labelCosyStories => 'Przytulne historie';
	@override String get labelMadeForYou => 'Stworzone dla Ciebie';
	@override String get labelFastFun => 'Szybko i przyjemnie';
	@override String get labelHeroes => 'Bohaterowie';
	@override String get labelFairyTales => 'Bajki';
	@override String get labelSingAlong => 'Śpiewaj razem';
	@override String get labelRobots => 'Roboty';
	@override String get labelDragons => 'Smoki';
	@override String get labelMysteries => 'Tajemnice';
	@override String get labelSports => 'Sport';
	@override String get labelPirates => 'Piraci';
	@override String get labelBedtime => 'Pora snu';
	@override String get labelTogether => 'Razem';
	@override String get labelCrown => 'Korona';
	@override String get labelFlower => 'Kwiat';
	@override String get labelStar => 'Gwiazda';
	@override String get labelHeadphones => 'Słuchawki';
	@override String get labelNone => 'Żadne';
	@override String get labelFox => 'Lis';
	@override String get labelBear => 'Niedźwiedź';
	@override String get labelOwl => 'Sowa';
	@override String get labelPanda => 'Panda';
	@override String get labelCat => 'Kot';
	@override String get labelDog => 'Pies';
	@override String get labelScaryScenes => 'Straszne sceny';
	@override String get labelViolence => 'Przemoc';
	@override String get labelStrongLanguage => 'Mocny język';
	@override String get labelMatureThemes => 'Dojrzałe tematy';
	@override String get labelFlashingLights => 'Migające światła';
	@override String get labelIntenseScenes => 'Intensywne sceny';
	@override String get labelSexualContent => 'Treść seksualna';
	@override String get labelAlcoholAndDrugs => 'Alkohol i narkotyki';
	@override String get labelMild => 'Łagodny';
	@override String get labelModerate => 'Umiarkowane';
	@override String get labelStrong => 'Silny';
	@override String get labelWatchRequest => 'Prośba o obejrzenie';
	@override String get labelIncludingShortEpisodes => 'Zawiera krótkie odcinki';
	@override String get labelSpaceUnknown => 'Przestrzeń nieznana';
	@override String get labelUnrated => 'Bez oceny';
	@override String get labelConnectTmdbInDiscoverForCertifications => 'Połącz się z TMDB w Discover, aby uzyskać certyfikaty.';
	@override String get labelMovie => 'Film';
	@override String welcomeName({required Object name}) => 'Witamy, ${name}';
	@override String turnName({required Object name}) => 'Kolej na ${name}';
	@override String passName({required Object name}) => 'Przejdź do ${name}';
	@override String chooseDevice({required Object name}) => 'Niech ${name} wybierze';
	@override String voteDevice({required Object name}) => 'Głosuj na ${name}';
	@override String seatCount({required Object count}) => '${count} z 8 miejsc zajętych';
	@override String voterCount({required Object number, required Object total}) => 'Wyborca ${number} z ${total}';
	@override String movieCount({required Object number, required Object total}) => '${number} z ${total}';
	@override String pointTotal({required Object score}) => '${score} punktów';
	@override String availableTime({required Object count}) => 'Dostępne ${count} minut';
	@override String minutesShort({required Object count}) => '${count} minut';
	@override String minutesLeft({required Object count}) => 'Pozostało ${count} minut';
	@override String hoursShort({required Object count}) => '${count} godz';
	@override String cinemaName({required Object name}) => 'Kino: ${name}';
	@override String becauseTitle({required Object name}) => 'Ponieważ oglądałeś ${name}';
	@override String addCollection({required Object name}) => 'Dodaj do ${name}';
	@override String removeCollection({required Object name}) => 'Usuń z ${name}';
	@override String travelTitle({required Object count}) => 'Pobierz wybrane (${count})';
	@override String travelQueue({required Object count}) => '${count} w kolejce';
	@override String travelMissing({required Object count}) => '${count} nie znajduje się w kolejce. Sprawdź ustawienia połączenia, przechowywania i pobierania.';
	@override String spaceFree({required Object size}) => 'Dostępne ${size}';
	@override String spaceSelected({required Object size}) => 'Wybrano ${size}';
	@override String checkingTitles({required Object number, required Object total}) => 'Sprawdzam ${number} z ${total}';
	@override String checkedTitles({required Object count}) => '${count} sprawdzone';
	@override String failedTitles({required Object count}) => '${count} niedostępny';
	@override String cannotOpen({required Object name}) => 'Nie można otworzyć ${name}.';
	@override String serverRating({required Object name}) => 'Serwer: ${name}';
	@override String parentRating({required Object name}) => 'Rodzic: ${name}';
	@override String contentClues({required Object name}) => 'Wskazówki do kina: ${name}';
	@override String titlesLoaded({required Object count}) => 'Załadowano ${count} tytułów';
	@override String continueShow({required Object season, required Object episode}) => 'Kontynuuj S${season} E${episode}';
	@override String episodeNumber({required Object episode}) => 'E${episode}';
	@override String seasonEpisode({required Object season, required Object episode}) => 'S${season} E${episode}';
	@override String get labelEmotionalDistress => 'Niepokój emocjonalny';
	@override String get labelRooftops => 'Dachy';
	@override String get labelMoonrise => 'Wschód Księżyca';
	@override String get labelSunlitCoast => 'Słoneczne wybrzeże';
	@override String get labelAfterglow => 'Poświata';
}

// Path: appIcon.names
class _Translations$appIcon$names$pl extends Translations$appIcon$names$en {
	_Translations$appIcon$names$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get midnight => 'Północ';
	@override String get ember => 'Żar';
	@override String get paper => 'Papier';
	@override String get oled => 'OLED-owe';
	@override String get line => 'Linia';
	@override String get ocean => 'Ocean';
	@override String get ultraviolet => 'Ultrafiolet';
	@override String get matcha => 'Matcha';
	@override String get sunset => 'Zachód słońca';
	@override String get gold => 'Złoto';
	@override String get titanium => 'Tytan';
	@override String get glass => 'Szkło';
	@override String get crt => 'CRT';
	@override String get vhs => 'VHS';
	@override String get synthwave => 'Synthwave';
	@override String get pixel => 'Piksel';
	@override String get neon => 'Neon';
	@override String get sticker => 'Naklejka';
	@override String get ticket => 'Bilet';
	@override String get pop => 'Pop';
	@override String get strata => 'Warstwy';
	@override String get facet => 'Aspekt';
	@override String get tilde => 'Tylda';
}

// Path: common.ratingSource
class _Translations$common$ratingSource$pl extends Translations$common$ratingSource$en {
	_Translations$common$ratingSource$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get critic => 'Krytycy';
	@override String get audience => 'Widzowie';
	@override String get imdb => 'IMDb';
	@override String get tmdb => 'TMDB';
	@override String get rottenTomatoes => 'Rotten Tomatoes';
	@override String get simkl => 'Simkl';
	@override String get mal => 'MyAnimeList';
	@override String get anilist => 'AniList';
	@override String get trakt => 'Trakt';
	@override String get rottenTomatoesCritic => 'Krytycy Rotten Tomatoes';
	@override String get rottenTomatoesAudience => 'Widzowie Rotten Tomatoes';
	@override String get metacritic => 'Metacritic';
	@override String get letterboxd => 'Letterboxd';
}

// Path: common.mediaKind
class _Translations$common$mediaKind$pl extends Translations$common$mediaKind$en {
	_Translations$common$mediaKind$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get movie => 'Film';
	@override String get show => 'Serial';
	@override String get season => 'Sezon';
	@override String get episode => 'Odcinek';
	@override String get artist => 'Wykonawca';
	@override String get album => 'Album';
	@override String get track => 'Utwór';
	@override String get collection => 'Kolekcja';
	@override String get playlist => 'Playlista';
	@override String get clip => 'Klip';
	@override String get photo => 'Zdjęcie';
	@override String get folder => 'Folder';
}

// Path: supporter.errors
class _Translations$supporter$errors$pl extends Translations$supporter$errors$en {
	_Translations$supporter$errors$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get storeUnavailable => 'Zakupy są niedostępne. Sprawdź, czy jesteś zalogowany w sklepie i czy zakupy są dozwolone na tym urządzeniu.';
	@override String get productNotFound => 'Zakup Supportera nie jest obecnie dostępny w Twoim sklepie.';
	@override String get productQueryFailed => 'Nie udało się wczytać ceny. Sprawdź połączenie i spróbuj ponownie.';
	@override String get purchaseFailed => 'Zakup nie powiódł się. Spróbuj ponownie.';
	@override String get restoreFailed => 'Nie udało się połączyć ze sklepem, aby przywrócić zakup. Spróbuj ponownie.';
	@override String get nothingToRestore => 'Nie znaleziono zakupu wspierającego dla tego konta sklepu.';
}

// Path: themeEditor.slots
class _Translations$themeEditor$slots$pl extends Translations$themeEditor$slots$en {
	_Translations$themeEditor$slots$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get bg => 'Tło';
	@override String get surface => 'Powierzchnia';
	@override String get outline => 'Zarys';
	@override String get text => 'Tekst';
	@override String get textMuted => 'Tekst wtórny';
	@override String get accent => 'Akcent';
}

// Path: themeEditor.contrast
class _Translations$themeEditor$contrast$pl extends Translations$themeEditor$contrast$en {
	_Translations$themeEditor$contrast$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get textOnBg => 'Tekst na tle';
	@override String get textOnSurface => 'Tekst na powierzchni';
	@override String get textMutedOnBg => 'Tekst dodatkowy w tle';
	@override String get textMutedOnSurface => 'Tekst wtórny na powierzchni';
	@override String get accentOnBg => 'Akcent na tle';
	@override String get accentOnSurface => 'Akcent na powierzchni';
	@override String get labelOnAccent => 'Etykieta na guziki w akcencie';
}

// Path: hotkeys.actions
class _Translations$hotkeys$actions$pl extends Translations$hotkeys$actions$en {
	_Translations$hotkeys$actions$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get playPause => 'Odtwórz/Pauza';
	@override String get volumeUp => 'Głośniej';
	@override String get volumeDown => 'Ciszej';
	@override String seekForward({required Object seconds}) => 'Przewiń do przodu (${seconds}s)';
	@override String seekBackward({required Object seconds}) => 'Przewiń do tyłu (${seconds}s)';
	@override String get fullscreenToggle => 'Pełny ekran';
	@override String get muteToggle => 'Wyciszenie';
	@override String get subtitleToggle => 'Napisy';
	@override String get audioTrackNext => 'Następna ścieżka audio';
	@override String get subtitleTrackNext => 'Następna ścieżka napisów';
	@override String get chapterNext => 'Następny rozdział';
	@override String get chapterPrevious => 'Poprzedni rozdział';
	@override String get episodeNext => 'Następny odcinek';
	@override String get episodePrevious => 'Poprzedni odcinek';
	@override String get speedIncrease => 'Zwiększ prędkość';
	@override String get speedDecrease => 'Zmniejsz prędkość';
	@override String get speedReset => 'Zresetuj prędkość';
	@override String get zoomIn => 'Powiększ';
	@override String get zoomOut => 'Pomniejsz';
	@override String get zoomReset => 'Zresetuj zoom';
	@override String get subSeekNext => 'Przewiń do następnego napisu';
	@override String get subSeekPrev => 'Przewiń do poprzedniego napisu';
	@override String get shaderToggle => 'Przełącz shadery';
	@override String get skipMarker => 'Pomiń intro/napisy końcowe';
	@override String get screenshot => 'Zrób zrzut ekranu';
}

// Path: videoControls.pipErrors
class _Translations$videoControls$pipErrors$pl extends Translations$videoControls$pipErrors$en {
	_Translations$videoControls$pipErrors$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get androidVersion => 'Wymaga Androida 8.0 lub nowszego';
	@override String get iosVersion => 'Wymaga iOS 15.0 lub nowszego';
	@override String get permissionDisabled => 'Obraz w obrazie jest wyłączony. Włącz go w ustawieniach systemu.';
	@override String get notSupported => 'Urządzenie nie obsługuje trybu obraz w obrazie';
	@override String get voSwitchFailed => 'Nie udało się przełączyć wyjścia wideo dla trybu obraz w obrazie';
	@override String get failed => 'Nie udało się uruchomić trybu obraz w obrazie';
	@override String get prepareFailed => 'Nie udało się przygotować trybu obraz w obrazie';
	@override String unknown({required Object error}) => 'Wystąpił błąd: ${error}';
}

// Path: accountPreferences.groups
class _Translations$accountPreferences$groups$pl extends Translations$accountPreferences$groups$en {
	_Translations$accountPreferences$groups$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get audioAndSubtitles => 'Audio i napisy';
	@override String get libraryDisplay => 'Biblioteka';
	@override String get personalMedia => 'Osobiste multimedia';
}

// Path: accountPreferences.subtitleModes
class _Translations$accountPreferences$subtitleModes$pl extends Translations$accountPreferences$subtitleModes$en {
	_Translations$accountPreferences$subtitleModes$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get none => 'Wybór ręczny';
	@override String get noneDescription => 'Nigdy nie włączaj napisów automatycznie.';
	@override String get defaultMode => 'Kieruj się flagami ścieżki';
	@override String get defaultModeDescription => 'Używaj flag domyślna i wymuszona zapisanych na każdej ścieżce napisów.';
	@override String get always => 'Zawsze włączone';
	@override String get alwaysDescription => 'Włączaj ścieżkę napisów w preferowanym języku, gdy tylko istnieje.';
	@override String get onlyForced => 'Tylko wymuszone napisy';
	@override String get onlyForcedDescription => 'Wczytuj tylko ścieżki oznaczone jako wymuszone.';
	@override String get smart => 'Wyświetlane przy dźwięku w obcym języku';
	@override String get smartDescription => 'Włączaj napisy tylko wtedy, gdy dźwięk jest w innym języku.';
}

// Path: accountPreferences.subtitleAccessibilityOptions
class _Translations$accountPreferences$subtitleAccessibilityOptions$pl extends Translations$accountPreferences$subtitleAccessibilityOptions$en {
	_Translations$accountPreferences$subtitleAccessibilityOptions$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get preferNonSdh => 'Preferuj napisy bez SDH';
	@override String get preferSdh => 'Preferuj napisy SDH';
	@override String get onlySdh => 'Tylko napisy SDH';
	@override String get onlyNonSdh => 'Tylko napisy bez SDH';
}

// Path: accountPreferences.forcedSubtitleOptions
class _Translations$accountPreferences$forcedSubtitleOptions$pl extends Translations$accountPreferences$forcedSubtitleOptions$en {
	_Translations$accountPreferences$forcedSubtitleOptions$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get preferNonForced => 'Preferuj niewymuszone napisy';
	@override String get preferForced => 'Preferuj wymuszone napisy';
	@override String get onlyForced => 'Tylko wymuszone napisy';
	@override String get onlyNonForced => 'Tylko niewymuszone napisy';
}

// Path: accountPreferences.watchedIndicatorOptions
class _Translations$accountPreferences$watchedIndicatorOptions$pl extends Translations$accountPreferences$watchedIndicatorOptions$en {
	_Translations$accountPreferences$watchedIndicatorOptions$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get none => 'Nigdy';
	@override String get moviesAndShows => 'Filmy i seriale TV';
	@override String get movies => 'Tylko filmy';
	@override String get shows => 'Tylko seriale TV';
}

// Path: accountPreferences.mediaReviewsOptions
class _Translations$accountPreferences$mediaReviewsOptions$pl extends Translations$accountPreferences$mediaReviewsOptions$en {
	_Translations$accountPreferences$mediaReviewsOptions$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get usersAndCritics => 'Użytkownicy i krytycy';
	@override String get usersOnly => 'Tylko użytkownicy';
	@override String get criticsOnly => 'Tylko krytycy';
	@override String get nobody => 'Ukryte';
}

// Path: discover.person
class _Translations$discover$person$pl extends Translations$discover$person$en {
	_Translations$discover$person$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get born => 'Urodzony';
	@override String get died => 'Zmarł';
	@override String get birthplace => 'Miejsce urodzenia';
	@override String dateWithAge({required Object date, required Object age}) => '${date} (wiek ${age})';
	@override String dateWithAgeAtDeath({required Object date, required Object age}) => '${date} (starszy ${age})';
}

// Path: libraries.tabs
class _Translations$libraries$tabs$pl extends Translations$libraries$tabs$en {
	_Translations$libraries$tabs$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get recommended => 'Polecane';
	@override String get browse => 'Przeglądaj';
	@override String get collections => 'Kolekcje';
	@override String get playlists => 'Playlisty';
}

// Path: libraries.groupings
class _Translations$libraries$groupings$pl extends Translations$libraries$groupings$en {
	_Translations$libraries$groupings$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Grupowanie';
	@override String get all => 'Wszystkie';
	@override String get movies => 'Filmy';
	@override String get shows => 'Seriale TV';
	@override String get seasons => 'Sezony';
	@override String get episodes => 'Odcinki';
	@override String get artists => 'Wykonawcy';
	@override String get albums => 'Albumy';
	@override String get tracks => 'Utwory';
	@override String get folders => 'Foldery';
}

// Path: libraries.filterCategories
class _Translations$libraries$filterCategories$pl extends Translations$libraries$filterCategories$en {
	_Translations$libraries$filterCategories$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get genre => 'Gatunek';
	@override String get year => 'Rok';
	@override String get contentRating => 'Klasyfikacja wiekowa';
	@override String get tag => 'Tag';
	@override String get unwatched => 'Nieobejrzane';
	@override String get unplayed => 'Nieodtworzone';
	@override String get favorites => 'Ulubione';
	@override String get filePath => 'Ścieżka pliku';
}

// Path: libraries.sortLabels
class _Translations$libraries$sortLabels$pl extends Translations$libraries$sortLabels$en {
	_Translations$libraries$sortLabels$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tytuł';
	@override String get dateAdded => 'Data dodania';
	@override String get releaseDate => 'Data premiery';
	@override String get rating => 'Ocena';
	@override String get communityRating => 'Ocena społeczności';
	@override String get criticRating => 'Ocena krytyków';
	@override String get userRating => 'Ocena użytkownika';
	@override String get datePlayed => 'Data odtworzenia';
	@override String get playCount => 'Liczba odtworzeń';
	@override String get productionYear => 'Rok produkcji';
	@override String get runtime => 'Czas trwania';
	@override String get officialRating => 'Oficjalna klasyfikacja';
	@override String get premiereDate => 'Data premiery';
	@override String get startDate => 'Data rozpoczęcia';
	@override String get airTime => 'Godzina emisji';
	@override String get studio => 'Studio';
	@override String get random => 'Losowo';
	@override String get dateShared => 'Data udostępnienia';
	@override String get latestEpisodeAirDate => 'Data emisji ostatniego odcinka';
	@override String get lastEpisodeDateAdded => 'Data dodania ostatniego odcinka';
	@override String get dateDownloaded => 'Data pobrania';
	@override String get size => 'Rozmiar';
	@override String get library => 'Biblioteka';
}

// Path: libraries.advancedFilters
class _Translations$libraries$advancedFilters$pl extends Translations$libraries$advancedFilters$en {
	_Translations$libraries$advancedFilters$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get include => 'Uwzględnij';
	@override String get exclude => 'Wyklucz';
	@override String get any => 'Dowolny';
	@override String get yes => 'Tak';
	@override String get no => 'Nie';
	@override String not({required Object value}) => 'Nie ${value}';
	@override String valueCount({required Object count}) => 'Wybrano ${count}';
	@override String valueCountExcluded({required Object count}) => '${count} wykluczone';
	@override String get searchValues => 'Wyszukaj wartości';
	@override String get noValues => 'Żadnych wartości';
	@override String get matchContains => 'Zawiera';
	@override String get matchNotContains => 'Nie zawiera';
	@override String get matchIs => 'jest';
	@override String get matchIsNot => 'nie jest';
	@override String get matchBeginsWith => 'Zaczyna się od';
	@override String get matchEndsWith => 'Kończy się z';
	@override String get textHint => 'Wpisz, aby dopasować';
	@override String get from => 'Od';
	@override String get to => 'Do';
	@override String range({required Object from, required Object to}) => '${from} do ${to}';
	@override String atLeast({required Object value}) => '${value} i nowsze';
	@override String atMost({required Object value}) => 'Do ${value}';
	@override String dateLastDays({required Object count}) => 'Ostatnie dni ${count}';
	@override String get dateLastYear => 'Miniony rok';
	@override String dateOlderThanDays({required Object count}) => 'Starsze niż ${count} dni';
	@override String get dateOlderThanYear => 'Starszy niż rok';
}

// Path: explore.rows
class _Translations$explore$rows$pl extends Translations$explore$rows$en {
	_Translations$explore$rows$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get watchlist => 'Lista do obejrzenia';
	@override String get recommendedMovies => 'Rekomendowane filmy';
	@override String get recommendedShows => 'Rekomendowane seriale';
	@override String get trendingMovies => 'Filmy na czasie';
	@override String get trendingShows => 'Seriale na czasie';
	@override String get popularMovies => 'Popularne filmy';
	@override String get popularShows => 'Popularne seriale';
	@override String get trendingAnime => 'Anime na czasie';
	@override String get suggestedAnime => 'Sugerowane anime';
	@override String get airingAnime => 'Najpopularniejsze emitowane anime';
	@override String get popularAnime => 'Najpopularniejsze anime';
	@override String get trending => 'Na czasie';
	@override String get comingSoon => 'Wkrótce';
	@override String get upcomingMovies => 'Nadchodzące filmy';
	@override String get upcomingShows => 'Nadchodzące seriale';
}

// Path: explore.status
class _Translations$explore$status$pl extends Translations$explore$status$en {
	_Translations$explore$status$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get airing => 'W emisji';
	@override String get ended => 'Zakończony';
	@override String get canceled => 'Anulowany';
	@override String get upcoming => 'Nadchodzący';
}

// Path: explore.badge
class _Translations$explore$badge$pl extends Translations$explore$badge$en {
	_Translations$explore$badge$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String rankPopular({required Object n}) => '#${n} popularne';
	@override String rankAiring({required Object n}) => '#${n} emitowane';
	@override String rankRated({required Object n}) => '#${n} najwyżej oceniane';
	@override String rankTrending({required Object n}) => '#${n} na czasie';
	@override String rankSeasonal({required Object n, required Object season}) => '#${n} w sezonie ${season}';
	@override String watchingNow({required Object n}) => '${n} ogląda teraz';
	@override String get available => 'Dostępne';
	@override String get partiallyAvailable => 'Częściowo dostępne';
	@override String get availableIn4k => 'Dostępne w 4K';
	@override String get requested => 'Zamówiono';
	@override String get pendingApproval => 'Oczekuje na zatwierdzenie';
	@override String get processing => 'Przetwarzanie';
	@override String get declined => 'Odrzucono';
	@override String get requestFailed => 'Żądanie nie powiodło się';
	@override String get requested4k => 'Zamówiono w 4K';
	@override String seasonsAvailable({required Object available, required Object total}) => '${available}/${total} sezonów';
	@override String nextEpisodeIn({required Object episode, required Object duration}) => 'Odc. ${episode} za ${duration}';
	@override String nextAiringIn({required Object duration}) => 'Następny za ${duration}';
	@override String episodesShort({required Object n}) => '${n} odc.';
	@override String minutesPerEpisode({required Object n}) => '${n} min/odc.';
	@override String get adult => '18+';
}

// Path: explore.stats
class _Translations$explore$stats$pl extends Translations$explore$stats$en {
	_Translations$explore$stats$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String listed({required Object n}) => '${n} na listach';
	@override String viewersDay({required Object n}) => '${n} obejrzało dziś';
	@override String viewersWeek({required Object n}) => '${n} obejrzało w tym tygodniu';
	@override String viewersMonth({required Object n}) => '${n} obejrzało w tym miesiącu';
	@override String viewersYear({required Object n}) => '${n} obejrzało w tym roku';
	@override String viewersAllTime({required Object n}) => '${n} widzów';
	@override String planning({required Object n}) => '${n} planuje obejrzeć';
	@override String favorited({required Object n}) => '${n} w ulubionych';
	@override String dropRate({required Object percent}) => '${percent} porzuciło';
	@override String comments({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n,
		one: '${n} komentarz',
		few: '${n} komentarze',
		many: '${n} komentarzy',
		other: '${n} komentarza',
	);
	@override String votes({required Object n}) => '${n} głosów';
	@override String watching({required Object n}) => '${n} ogląda';
	@override String completed({required Object n}) => '${n} ukończyło';
	@override String onHold({required Object n}) => '${n} wstrzymało';
	@override String dropped({required Object n}) => '${n} porzuciło';
}

// Path: explore.season
class _Translations$explore$season$pl extends Translations$explore$season$en {
	_Translations$explore$season$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get winter => 'Zima';
	@override String get spring => 'Wiosna';
	@override String get summer => 'Lato';
	@override String get fall => 'Jesień';
	@override String withYear({required Object season, required Object year}) => '${season} ${year}';
}

// Path: explore.format
class _Translations$explore$format$pl extends Translations$explore$format$en {
	_Translations$explore$format$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get tv => 'TV';
	@override String get tvShort => 'Krótkometrażowy film TV';
	@override String get movie => 'Film';
	@override String get special => 'Odcinek specjalny';
	@override String get ova => 'OVA';
	@override String get ona => 'ONA';
	@override String get music => 'Muzyka';
	@override String get other => 'Inne';
}

// Path: explore.sourceMaterial
class _Translations$explore$sourceMaterial$pl extends Translations$explore$sourceMaterial$en {
	_Translations$explore$sourceMaterial$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get original => 'Oryginał';
	@override String get manga => 'Manga';
	@override String get lightNovel => 'Light novel';
	@override String get novel => 'Powieść';
	@override String get visualNovel => 'Visual novel';
	@override String get game => 'Gra';
	@override String get webComic => 'Komiks internetowy';
	@override String get musicRelease => 'Muzyka';
	@override String get otherMedia => 'Inne';
}

// Path: explore.creditRole
class _Translations$explore$creditRole$pl extends Translations$explore$creditRole$en {
	_Translations$explore$creditRole$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get actor => 'Aktor';
	@override String get director => 'Reżyser';
	@override String get writer => 'Scenarzysta';
	@override String get producer => 'Producent';
	@override String get creator => 'Twórca';
	@override String get composer => 'Kompozytor';
}

// Path: explore.relation
class _Translations$explore$relation$pl extends Translations$explore$relation$en {
	_Translations$explore$relation$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get prequel => 'Prequel';
	@override String get sequel => 'Sequel';
	@override String get sideStory => 'Poboczna historia';
	@override String get spinOff => 'Spin-off';
	@override String get alternativeVersion => 'Wersja alternatywna';
	@override String get summary => 'Streszczenie';
	@override String get parentStory => 'Historia pierwotna';
	@override String get adaptation => 'Adaptacja';
	@override String get other => 'Powiązane';
}

// Path: explore.detail
class _Translations$explore$detail$pl extends Translations$explore$detail$en {
	_Translations$explore$detail$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get originalTitle => 'Tytuł oryginalny';
	@override String get alsoKnownAs => 'Znany również jako';
	@override String get studios => 'Studia';
	@override String get country => 'Kraj';
	@override String get language => 'Język';
	@override String get released => 'Premiera';
	@override String get physicalRelease => 'Na nośniku';
	@override String get ended => 'Zakończony';
	@override String addedOn({required Object date}) => 'Dodano ${date}';
	@override String get yourRating => 'Twoja ocena';
	@override String get budget => 'Budżet';
	@override String get revenue => 'Przychody z kin';
	@override String get contentAdvisory => 'Klasyfikacja wiekowa';
	@override String get tags => 'Tagi';
	@override String get revealSpoilerTags => 'Pokaż tagi zawierające spoilery';
	@override String get links => 'Linki';
	@override String get watchOn => 'Oglądaj na';
	@override String get watchTrailer => 'Obejrzyj zwiastun';
	@override String openOn({required Object site}) => 'Otwórz na ${site}';
	@override String get crew => 'Obsada i ekipa';
	@override String get ratings => 'Oceny';
	@override String get schedule => 'Harmonogram';
	@override String recommendedByUsers({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n,
		one: 'Polecany przez ${n} użytkownika',
		few: 'Polecany przez ${n} użytkowników',
		many: 'Polecany przez ${n} użytkowników',
		other: 'Polecany przez ${n} użytkownika',
	);
	@override String recommendedBy({required Object who}) => 'Polecany przez ${who}';
	@override String favoritedBy({required Object who}) => 'Dodany do ulubionych przez ${who}';
	@override String unairedEpisodes({required Object n}) => '${n} jeszcze nie wyemitowano';
	@override String recommendedByPercent({required Object percent}) => 'Polecany przez ${percent} widzów';
	@override String get relatedTitles => 'Powiązane tytuły';
	@override String get background => 'Tło';
}

// Path: liveTv.recordSettings
class _Translations$liveTv$recordSettings$pl extends Translations$liveTv$recordSettings$en {
	_Translations$liveTv$recordSettings$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get startEarly => 'Zacznij wcześniej (sekundy)';
	@override String get endLate => 'Zakończ później (sekundy)';
	@override String get newOnly => 'Tylko nowe odcinki';
	@override String get anyChannel => 'Nagrywaj na dowolnym kanale';
	@override String get anyTime => 'Nagrywaj o dowolnej porze';
	@override String get skipInLibrary => 'Pomijaj odcinki już obecne w bibliotece';
	@override String get keepUpTo => 'Odcinki do zachowania';
	@override String get keepUpToHint => '0 zachowuje wszystkie odcinki';
}

// Path: music.discography
class _Translations$music$discography$pl extends Translations$music$discography$en {
	_Translations$music$discography$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get singlesAndEps => 'Single i EP';
	@override String get live => 'Na żywo';
	@override String get compilations => 'Kompilacje';
}

// Path: watchTogether.notices
class _Translations$watchTogether$notices$pl extends Translations$watchTogether$notices$en {
	_Translations$watchTogether$notices$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String pressedPlay({required Object name}) => '${name} nacisnął przycisk odtwarzania';
	@override String get playbackStarted => 'Rozpoczęło się odtwarzanie';
	@override String paused({required Object name}) => '${name} wstrzymał';
	@override String get playbackPaused => 'Odtwarzanie wstrzymane';
	@override String jumpedTo({required Object name, required Object position}) => '${name} przeskoczył do ${position}';
	@override String roomJumpedTo({required Object position}) => 'Przeskoczyłem do ${position}';
	@override String changedSpeed({required Object name, required Object speed}) => '${name} ustawił prędkość na ${speed}';
	@override String speedChanged({required Object speed}) => 'Prędkość ustawiona na ${speed}';
	@override String startedMedia({required Object name, required Object title}) => '${name} uruchomiono ${title}';
	@override String mediaStarted({required Object title}) => 'Teraz gram w ${title}';
	@override String stoppedMedia({required Object name}) => '${name} zatrzymał wideo';
	@override String get mediaStopped => 'Film się zatrzymał';
	@override String waitingFor({required Object name}) => 'Oczekiwanie na ${name}...';
	@override String get waitingForSomeone => 'Czekam aż ktoś się zgłosi...';
	@override String get finished => 'Skończone';
	@override String hostChangedTo({required Object name}) => '${name} jest teraz gospodarzem';
	@override String get youAreNowHost => 'Jesteś teraz gospodarzem';
	@override String joined({required Object name}) => '${name} dołączył';
	@override String left({required Object name}) => '${name} opuścił';
	@override String get controlRefused => 'Tylko gospodarz może sterować odtwarzaniem';
	@override String get searchFailed => 'Nie można przeszukać niektórych serwerów pod kątem wideo pokoju';
	@override String get playBlocked => 'Naciśnij przycisk odtwarzania, aby rozpocząć';
	@override String get shareFailed => 'Nie udało się udostępnić tego filmu w pokoju';
	@override String get notShared => 'Pobrane filmy nie są udostępniane w pokoju';
	@override String get openFailed => 'Nie udało się otworzyć wideo z pokoju';
}

// Path: watchTogether.ended
class _Translations$watchTogether$ended$pl extends Translations$watchTogether$ended$en {
	_Translations$watchTogether$ended$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get ended => 'Gospodarz zakończył pokój';
	@override String get kicked => 'Zostałeś usunięty z pokoju';
	@override String get expired => 'Pokój wygasł';
	@override String get replaced => 'Dołączyłeś do tego pokoju na innym urządzeniu';
	@override String get lost => 'Straciłem połączenie z pokojem';
}

// Path: watchTogether.errors
class _Translations$watchTogether$errors$pl extends Translations$watchTogether$errors$en {
	_Translations$watchTogether$errors$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get invalidCode => 'To nie jest kod do pokoju. Kody składają się z 6 liter i cyfr, bez 0, 1, I, L i O.';
	@override String get roomNotFound => 'Żaden pokój nie ma tego kodu. Być może to się skończyło.';
	@override String get roomFull => 'Ten pokój jest pełny.';
	@override String get roomLocked => 'Gospodarz zamknął ten pokój.';
	@override String get relayFull => 'Oglądaj razem jest teraz zajęty. Spróbuj ponownie później.';
	@override String get unreachable => 'Nie udało się połączyć z przekaźnikiem Watch Together. Sprawdź swoje połączenie.';
	@override String get rateLimited => 'Zbyt wiele prób. Poczekaj chwilę i spróbuj ponownie.';
	@override String get clientBlocked => 'Ta wersja Luroka nie może korzystać z przekaźnika. Zaktualizuj aplikację.';
	@override String get forbidden => 'Może to zrobić tylko gospodarz.';
	@override String get notInRoom => 'Nie jesteś w pokoju.';
	@override String get alreadyInRoom => 'Jesteś już w pokoju.';
	@override String get resumeFailed => 'Nie udało się ponownie dołączyć do pokoju.';
	@override String get unsupported => 'Przekaźnik tego nie obsługuje.';
	@override String get generic => 'Coś poszło nie tak. Spróbuj ponownie.';
}

// Path: downloads.backgroundWarning
class _Translations$downloads$backgroundWarning$pl extends Translations$downloads$backgroundWarning$en {
	_Translations$downloads$backgroundWarning$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get bannerBlocked => 'Po opuszczeniu aplikacji pobieranie zostanie zatrzymane';
	@override String get bannerDegraded => 'Pobieranie w tle może być ograniczone';
	@override String get bannerAction => 'Szczegóły';
	@override String get sheetTitle => 'Pobieranie w tle jest zablokowane';
	@override String get sheetTitleDegraded => 'Pobieranie w tle może być ograniczone';
	@override String get sheetIntro => 'Android uniemożliwia Luroka niezawodne pobieranie plików w tle.';
	@override String get sheetIntroDegraded => 'Twoje urządzenie ogranicza możliwość pobierania w tle przez Luroka.';
	@override String get reasonBackgroundRestricted => 'Działanie Luroka w tle jest ograniczone. Ustaw użycie baterii lub działanie w tle na „Bez ograniczeń”.';
	@override String get reasonStandbyRestricted => 'Android umieścił Luroka w ograniczonym trybie gotowości. Ustaw użycie baterii na „Bez ograniczeń”.';
	@override String get reasonDownloadChannelBlocked => 'Powiadomienia o pobieraniu są wyłączone, więc postęp i opcje sterowania mogą być niedostępne.';
	@override String get reasonNotificationsDisabled => 'Powiadomienia są wyłączone. W Android 13 lub nowszym są wymagane przy długim pobieraniu w tle.';
	@override String get reasonDataSaver => 'Oszczędzanie danych jest włączone, co blokuje pobieranie w tle przez mobilną transmisję danych. Pobieranie powinno nadal działać przez Wi-Fi.';
	@override String get reasonOemUnknown => 'Pobieranie wielokrotnie przerywało się, gdy Luroka działało w tle. Sprawdź ustawienia baterii lub działania w tle dla Luroka.';
	@override String get openSettings => 'Otwórz ustawienia';
	@override String get stillNotWorking => 'Pomoc dla Twojego urządzenia';
	@override String get stillNotWorkingDescription => 'Zobacz instrukcje dla swojego urządzenia lub, jeśli problem nadal występuje, wyślij log przez Ustawienia › Pokaż logi.';
	@override String get dialogTitle => 'Pobieranie może się nie zakończyć';
	@override String get dialogDownloadAnyway => 'Pobierz mimo to';
	@override String get dialogFixFirst => 'Najpierw rozwiąż problem';
	@override String get statusTile => 'Pobieranie w tle';
	@override String get statusOk => 'Działanie w tle jest dozwolone';
	@override String get statusBlocked => 'Zablokowane przez ustawienia systemu';
	@override String get statusDegraded => 'Ograniczone przez ustawienia systemu';
	@override String get statusUnknown => 'Jeszcze nie sprawdzono';
	@override String get settingsUnavailable => 'Nie udało się otworzyć ustawień systemowych na tym urządzeniu';
	@override String get linkUnavailable => 'Nie udało się otworzyć dontkillmyapp.com na tym urządzeniu';
}

// Path: downloads.groupings
class _Translations$downloads$groupings$pl extends Translations$downloads$groupings$en {
	_Translations$downloads$groupings$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get library => 'Biblioteka';
	@override String get collections => 'Kolekcje';
}

// Path: companionRemote.session
class _Translations$companionRemote$session$pl extends Translations$companionRemote$session$en {
	_Translations$companionRemote$session$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get startingServer => 'Uruchamianie serwera zdalnego...';
	@override String get hostAddress => 'Adres hosta';
	@override String get connected => 'Połączono';
	@override String get serverRunning => 'Serwer zdalny aktywny';
	@override String get serverStopped => 'Serwer zdalny zatrzymany';
	@override String get serverRunningDescription => 'Urządzenia mobilne w Twojej sieci mogą łączyć się z tą aplikacją';
	@override String get serverStoppedDescription => 'Uruchom serwer, aby umożliwić połączenie urządzeń mobilnych';
	@override String get usePhoneToControl => 'Użyj urządzenia mobilnego, aby sterować tą aplikacją';
	@override String get startServer => 'Uruchom serwer';
	@override String get stopServer => 'Zatrzymaj serwer';
	@override String get minimize => 'Minimalizuj';
	@override String get manualAddressHint => 'Ręczny adres połączenia:';
}

// Path: companionRemote.pairing
class _Translations$companionRemote$pairing$pl extends Translations$companionRemote$pairing$en {
	_Translations$companionRemote$pairing$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get discoveryDescription => 'Urządzenia Luroka z tym samym kontem Plex pojawią się tutaj';
	@override String get hostAddressHint => '192.168.1.100:48632';
	@override String get connecting => 'Łączenie...';
	@override String get searchingForDevices => 'Szukanie urządzeń...';
	@override String get noDevicesFound => 'Nie znaleziono urządzeń w sieci';
	@override String get noDevicesHint => 'Otwórz Luroka na komputerze i połącz oba urządzenia z tą samą siecią Wi-Fi';
	@override String get availableDevices => 'Dostępne urządzenia';
	@override String get manualConnection => 'Połączenie ręczne';
	@override String get cryptoInitFailed => 'Nie udało się uruchomić bezpiecznego połączenia. Najpierw zaloguj się do Plex.';
	@override String get validationHostRequired => 'Wprowadź adres hosta';
	@override String get validationHostFormat => 'Format musi być IP:port (np. 192.168.1.100:48632)';
	@override String get connectionTimedOut => 'Limit czasu połączenia. Użyj tej samej sieci na obu urządzeniach.';
	@override String get sessionNotFound => 'Nie znaleziono urządzenia. Upewnij się, że Luroka działa na hoście.';
	@override String get authFailed => 'Uwierzytelnianie nie powiodło się. Oba urządzenia muszą używać tego samego konta Plex.';
	@override String failedToConnect({required Object error}) => 'Nie udało się połączyć: ${error}';
}

// Path: companionRemote.remote
class _Translations$companionRemote$remote$pl extends Translations$companionRemote$remote$en {
	_Translations$companionRemote$remote$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get disconnectConfirm => 'Czy chcesz się rozłączyć od sesji zdalnej?';
	@override String get reconnecting => 'Ponowne łączenie...';
	@override String attemptOf({required Object current}) => 'Próba ${current} z 5';
	@override String get retryNow => 'Ponów teraz';
	@override String get tabRemote => 'Pilot';
	@override String get tabPlay => 'Odtwórz';
	@override String get tabMore => 'Więcej';
	@override String get menu => 'Menu';
	@override String get tabNavigation => 'Nawigacja';
	@override String get tabDiscover => 'Odkryj';
	@override String get tabLibraries => 'Biblioteki';
	@override String get tabSearch => 'Szukaj';
	@override String get tabDownloads => 'Pobrania';
	@override String get tabSettings => 'Ustawienia';
	@override String get previous => 'Poprzedni';
	@override String get playPause => 'Odtwórz/wstrzymaj';
	@override String get next => 'Następny';
	@override String get seekBack => 'Przewiń wstecz';
	@override String get stop => 'Zatrzymaj';
	@override String get seekForward => 'Przewiń w przód';
	@override String get volume => 'Głośność';
	@override String get volumeDown => 'Ciszej';
	@override String get volumeUp => 'Głośniej';
	@override String get fullscreen => 'Pełny ekran';
	@override String get subtitles => 'Napisy';
	@override String get audio => 'Audio';
	@override String get searchHint => 'Szukaj na komputerze...';
}

// Path: companionRemote.errors
class _Translations$companionRemote$errors$pl extends Translations$companionRemote$errors$en {
	_Translations$companionRemote$errors$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get noNetworkInterface => 'Nie znaleziono interfejsu sieciowego';
	@override String get authenticationFailed => 'Uwierzytelnianie nie powiodło się';
	@override String serverStartFailed({required Object error}) => 'Nie udało się uruchomić serwera zdalnego: ${error}';
	@override String commandFailed({required Object error}) => 'Nie udało się wysłać polecenia zdalnego: ${error}';
	@override String get joinTimedOut => 'Upłynął limit czasu dołączania do sesji';
	@override String get failedToConnectAnyAddress => 'Nie udało się połączyć z żadnym adresem';
	@override String connectionLostAfterAttempts({required Object attempts}) => 'Połączenie utracone po ${attempts} próbach';
	@override String get connectionLost => 'Połączenie utracone';
}

// Path: services.names
class _Translations$services$names$pl extends Translations$services$names$en {
	_Translations$services$names$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get mal => 'MyAnimeList';
	@override String get anilist => 'AniList';
	@override String get simkl => 'Simkl';
	@override String get seerr => 'Seerr';
	@override String get mdblist => 'MDBList';
}

// Path: services.simklReconnect
class _Translations$services$simklReconnect$pl extends Translations$services$simklReconnect$en {
	_Translations$services$simklReconnect$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Podłącz ponownie Simkl';
	@override String get subtitle => 'Simkl wycofuje metodę logowania używaną przez to połączenie. Ponowne połączenie otwiera witrynę simkl.com w celu zatwierdzenia Luroka — Luroka nigdy nie widzi Twojego hasła. Twoja historia oglądania pozostaje na Simkl.';
}

// Path: services.deviceCode
class _Translations$services$deviceCode$pl extends Translations$services$deviceCode$en {
	_Translations$services$deviceCode$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String title({required Object service}) => 'Aktywuj Luroka w ${service}';
	@override String get instructions => 'Zeskanuj kod QR albo przejdź pod poniższy adres i wprowadź ten kod:';
	@override String openToActivate({required Object service}) => 'Otwórz ${service}, aby aktywować';
	@override String get copyCode => 'Skopiuj kod aktywacyjny';
	@override String get waitingForAuthorization => 'Oczekiwanie na autoryzację…';
	@override String get codeCopied => 'Kod skopiowany';
}

// Path: services.oauthProxy
class _Translations$services$oauthProxy$pl extends Translations$services$oauthProxy$en {
	_Translations$services$oauthProxy$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String title({required Object service}) => 'Zaloguj się do ${service}';
	@override String get body => 'Zeskanuj ten kod QR lub otwórz URL na dowolnym urządzeniu.';
	@override String openToSignIn({required Object service}) => 'Otwórz ${service}, aby się zalogować';
}

// Path: services.pendingAuth
class _Translations$services$pendingAuth$pl extends Translations$services$pendingAuth$en {
	_Translations$services$pendingAuth$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get copyUrl => 'Skopiuj adres URL logowania';
	@override String get urlCopied => 'URL skopiowany';
}

// Path: services.libraryFilter
class _Translations$services$libraryFilter$pl extends Translations$services$libraryFilter$en {
	_Translations$services$libraryFilter$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Filtr bibliotek';
	@override String get subtitleAllSyncing => 'Synchronizowanie wszystkich bibliotek';
	@override String get subtitleNoneSyncing => 'Brak synchronizowanych bibliotek';
	@override String subtitleBlocked({required Object count}) => '${count} zablokowanych';
	@override String subtitleAllowed({required Object count}) => '${count} dozwolonych';
	@override String get mode => 'Tryb filtra';
	@override String get modeBlacklist => 'Czarna lista';
	@override String get modeWhitelist => 'Biała lista';
	@override String get modeHintBlacklist => 'Synchronizuj wszystkie biblioteki oprócz zaznaczonych poniżej.';
	@override String get modeHintWhitelist => 'Synchronizuj tylko biblioteki zaznaczone poniżej.';
	@override String get libraries => 'Biblioteki';
	@override String get noLibraries => 'Brak dostępnych bibliotek';
}

/// The flat map containing all translations for locale <pl>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsPl {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'tonight.title' => 'Co obejrzymy dziś wieczorem?',
			'tonight.shortcut' => 'Do trzech nieoglądanych filmów z Twoich bibliotek.',
			'tonight.length' => 'Dostępny czas',
			'tonight.anyLength' => 'Dowolny czas trwania',
			'tonight.minutes' => ({required Object value}) => '${value} min',
			'tonight.upTo' => ({required Object value}) => 'Do ${value}',
			'tonight.genres' => 'Gatunki',
			'tonight.anyGenre' => 'Dowolny gatunek',
			'tonight.matchAnyGenre' => 'Film może pasować do dowolnego z wybranych gatunków.',
			'tonight.noGenres' => 'Wybrane biblioteki nie zawierają listy gatunków.',
			'tonight.genreFailed' => 'Nie udało się wczytać gatunków. Zamknij menu i spróbuj ponownie.',
			'tonight.animation' => 'Animacja',
			'tonight.includeAnimation' => 'Uwzględnij animacje',
			'tonight.noAnimation' => 'Bez animacji',
			'tonight.animationOnly' => 'Tylko animacje',
			'tonight.shortlist' => 'Wybór na dziś wieczór',
			'tonight.more' => 'Pokaż trzy kolejne',
			'tonight.newSample' => 'Szukaj dalej',
			'tonight.noMore' => 'Brak dalszych wyników',
			'tonight.noMatches' => 'Brak pasujących nieoglądanych filmów. Zmień gatunki lub wybierz więcej czasu.',
			'tonight.noSampleMatches' => 'W tej próbce nie ma wyników. Zmień filtry lub poszukaj dalej.',
			'tonight.unavailable' => 'Te propozycje nie są już dostępne dla tego profilu.',
			'tonight.timeToSpare' => ({required Object duration}) => 'Pozostanie ${duration}',
			'tonight.details' => 'Szczegóły',
			'tonight.swap' => 'Zamień ten film',
			'mobileLibrary.pickerSubtitle' => 'Wybierz kolekcję do odkrycia',
			'mobileLibrary.searchLibraries' => 'Przeszukaj biblioteki',
			'mobileLibrary.noLibraries' => 'Brak pasujących bibliotek',
			'mobileLibrary.ascending' => 'Rosnąco',
			'mobileLibrary.descending' => 'Malejąco',
			'mobileLibrary.sort' => 'Sortuj',
			'mobileLibrary.unwatchedCount' => ({required Object count}) => '${count} nieobejrzane odcinki',
			'mobileLibrary.latestEpisode' => 'Najnowszy odcinek',
			'profileStartup.autoLogin' => 'Otwórz ostatnio używany profil',
			'profileStartup.autoLoginHint' => 'Automatycznie otwieraj ostatni profil, jeśli nie wymaga on PIN.',
			'profileStartup.allowKidsExit' => 'Zezwalaj na wyjście z profilu dziecięcego bez PIN-u rodzica',
			'profileStartup.allowKidsExitHint' => 'Dziecko może przejść do innego profilu bez PIN-u rodzica. PIN-y profili nadal obowiązują.',
			'profileStartup.chooseKidsConnection' => 'Wybierz inne konto lub serwer',
			'profileStartup.chooseKidsConnectionHint' => 'Po zapisaniu podłącz osobne konto lub wybierz połączenie z innego profilu.',
			'subtitleUpload.fromPhone' => 'Wyślij SRT z telefonu (QR)',
			'subtitleUpload.deviceHint' => 'W przypadku Emby napisy są zapisywane tylko na tym urządzeniu.',
			'subtitleUpload.deviceSaved' => 'Napisy zapisano na tym urządzeniu. Otwórz film ponownie i wybierz je w menu Napisy.',
			'subtitleUpload.phoneFile' => 'Wybierz plik SRT (do 5 MB).',
			'subtitleUpload.phoneReceived' => 'Telewizor odebrał plik. Sprawdź wynik na telewizorze.',
			'subtitleUpload.phoneFailed' => 'Nie udało się wysłać pliku. Sprawdź plik, połączenie Wi-Fi i kod QR na telewizorze.',
			'subtitleUpload.chooseFile' => 'Prześlij plik z napisami',
			'subtitleUpload.language' => ({required Object name}) => 'Language: ${name}',
			'subtitleUpload.localFile' => 'Choose file',
			'subtitleUpload.qrInstructions' => 'Scan with your phone’s camera. Keep both devices on the same local network and choose an .srt file up to 5 MB.',
			'subtitleUpload.qrExpired' => 'This QR code has expired. Get a new code to try again.',
			'subtitleUpload.qrNetworkError' => 'Couldn’t open a transfer on this network. Check your TV’s connection and try again.',
			'subtitleUpload.newQrCode' => 'Get a new code',
			'subtitleUpload.applied' => 'Subtitle uploaded and selected.',
			'subtitleUpload.notApplied' => 'Subtitle uploaded, but couldn’t activate it yet. Check Subtitles after the server refreshes.',
			'subtitleUpload.hint' => 'Z tego urządzenia: SRT, ASS, SSA lub VTT, do 5 MB.',
			'subtitleUpload.success' => 'Napisy przesłane na serwer. Pojawi się, gdy serwer odświeży element.',
			'subtitleUpload.failed' => 'Nie udało się przesłać napisów. Sprawdź uprawnienia do plików i serwera.',
			'personSpotlight.inYourLibraries' => 'w Waszych bibliotekach',
			'personSpotlight.libraryTitles' => ({required Object n}) => 'W twoich bibliotekach · Tytuły ${n}',
			'personSpotlight.readBiography' => 'Przeczytaj biografię',
			'personSpotlight.newestFirst' => 'Najpierw najnowsze',
			'personSpotlight.oldestFirst' => 'Najpierw najstarszy',
			'personSpotlight.titleAscending' => 'Tytuł A–Z',
			'personSpotlight.sortTitles' => 'Sortuj filmografię',
			'personSpotlight.unwatchedEpisodes' => ({required Object n}) => '${n} nieobejrzane odcinki',
			'personSpotlight.copies' => ({required Object n}) => 'Kopie biblioteki ${n}',
			'personSpotlight.versions' => ({required Object n}) => 'Wersje pliku ${n}',
			'personSpotlight.retryTitles' => 'Nie udało się wczytać wszystkich tytułów. Spróbuj ponownie',
			'detailExtras.onlineVideos' => 'Przyczepy i dodatki',
			'detailExtras.reviews' => 'Recenzje',
			'detailExtras.readReview' => 'Przeczytaj pełną recenzję',
			'detailExtras.directedBy' => ({required Object name}) => 'Więcej wyreżyserowany przez ${name}',
			'detailExtras.startingPlayback' => 'Rozpoczynanie odtwarzania…',
			'detailExtras.switchingPlayer' => 'Zmiana odtwarzacza…',
			'detailExtras.exitTrailer' => 'Czy na pewno chcesz zamknąć zwiastun?',
			'detailExtras.tryingAlternate' => 'Próba odtworzenia innego filmu…',
			'detailExtras.previewUnavailable' => 'Nie można odtworzyć tego podglądu. Zamiast tego możesz otworzyć go w oryginalnej aplikacji.',
			'detailExtras.openExternally' => 'Otwórz oryginalne wideo',
			'favoriteAvailability.availableCount' => ({required Object count}) => 'Nowo dostępne ulubione tytuły: ${count}',
			'favoriteAvailability.viewFavorites' => 'Zobacz ulubione',
			'favoriteAvailability.available' => 'Ten ulubiony tytuł jest już dostępny w wybranych bibliotekach.',
			'favoriteAvailability.newEpisodes' => ({required Object count}) => 'Nowe dostępne odcinki: ${count}',
			'mobileUi.readMore' => 'Przeczytaj więcej',
			'mobileUi.readLess' => 'Pokaż mniej',
			'mobileUi.playbackTools' => 'Opcje odtwarzania',
			'mobileUi.streamingQuality' => 'Jakość transmisji',
			'mobileUi.fileVersions' => 'Wersje plików',
			'mobileUi.qualityAndVersions' => 'Jakość przesyłania strumieniowego i wersje plików',
			'mobileUi.hidePlaybackTools' => 'Ukryj narzędzia odtwarzania',
			'mobileUi.remaining' => ({required Object time}) => 'Pozostało ${time}',
			'mobileUi.endsAt' => ({required Object time}) => 'Kończy się na ${time}',
			'mobileUi.collection' => 'Twoja kolekcja',
			'mobileUi.nowPlaying' => 'TERAZ GRA',
			'mobileUi.popularLibrary' => 'Popularne w Twojej bibliotece',
			'mobileUi.weeklyLibrary' => 'Trendy w Twojej bibliotece w tym tygodniu',
			'family.title' => 'Profile i rodzina',
			'family.yourPeople' => 'Twoi ludzie',
			'family.manageHint' => 'Zarządzaj ludźmi, bezpieczeństwem dzieci i aktywnością przeglądania na tym urządzeniu.',
			'family.people' => 'Ludzie',
			'family.peopleCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n, one: 'Osoba ${n}', few: '${n} osoby', many: '${n} osób', other: '${n} osób', ), 
			'family.kidsCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n, one: 'Dziecko ${n}', few: '${n} dzieci', many: '${n} dzieci', other: '${n} dzieci', ), 
			'family.you' => 'Ty',
			'family.adult' => 'Dorosły',
			'family.child' => 'Dziecko',
			'family.adultTeen' => 'Dorosły lub nastolatek',
			'family.adultHint' => 'Własny profil, opcjonalny profil PIN i własne połączenia z serwerem.',
			'family.childHint' => 'Ograniczenia wiekowe, bezpieczne biblioteki i wygląd przyjazny dzieciom. PIN rodzica chroni te ustawienia.',
			'family.upToAge' => ({required Object age}) => 'Do wieku ${age}',
			'family.allAges' => 'Wszystkie grupy wiekowe',
			'family.switchProfile' => 'Zmień profil',
			'family.switchHint' => 'Wybierz, kto ogląda. Zarządzanie osobą nie powoduje zmiany profili.',
			'family.addPerson' => 'Dodaj osobę',
			'family.addChild' => 'Dodaj dziecko',
			'family.addHint' => 'Utwórz profil osoby dorosłej, nastolatka lub dziecka na tym urządzeniu.',
			'family.emptyPeople' => 'Zrób miejsce dla wszystkich, którzy oglądają z Tobą.',
			'family.emptyKids' => 'Nie ma jeszcze profili dzieci. Dodaj dziecko, aby wybrać limity wiekowe i bezpieczne biblioteki.',
			'family.safety' => 'Dzieci i bezpieczeństwo',
			'family.safetyHint' => 'PIN rodzica, profile dzieci i ograniczenia wiekowe.',
			'family.protection' => 'Ochrona',
			'family.kidsProfiles' => 'Profile dzieci',
			'family.backupHistory' => 'Kopia zapasowa i historia',
			'family.parentPinOn' => 'PIN rodzica włączony',
			'family.profilePin' => 'PIN profilu',
			'family.confirmParentPin' => 'Potwierdź PIN rodzica',
			'family.parentPinOff' => 'PIN rodzica nie jest ustawiony',
			'family.missingPin' => 'Ustaw PIN rodzica, aby chronić te ustawienia.',
			'family.hideScope' => 'Ukryj aktywność dzieci przed Kontynuuj oglądanie w tym profilu Luroka. Nie zmienia to historii oglądania serwera współdzielonego.',
			'family.localScope' => 'Profile dzieci i ograniczenia są przechowywane na tym urządzeniu. Profile korzystające z tego samego konta serwera nadal udostępniają postęp oglądania na tym koncie.',
			'family.clearHistoryConfirm' => 'Zezwolić, aby tytuły oglądane przez dzieci ponownie pojawiały się w obszarze Kontynuuj oglądanie? Profile dzieci, ograniczenia, statystyki czasu oglądania i historia oglądania serwerów zostaną zachowane.',
			'family.editRestrictions' => 'Edytuj ograniczenia dla dzieci',
			'family.activity' => 'Przeglądanie aktywności',
			'family.namedActivity' => ({required Object name}) => 'Aktywność przeglądania ${name}',
			'family.thisProfile' => 'Ten profil',
			'family.activityScope' => 'Czas odtwarzania zarejestrowany przez Luroka na tym urządzeniu dla aktywnego profilu. Są to statystyki, a nie limity przeglądania czy pełna historia serwera.',
			'family.activityUnavailable' => 'Aktywność przeglądania nie jest jeszcze dostępna dla tego profilu.',
			'family.finished' => 'Gotowe',
			'posterDetails.showThemeMusic' => 'Odtwórz muzykę tematyczną',
			'posterDetails.showThemeMusicDescription' => 'Odtwórz motyw filmu lub programu, gdy jego strona szczegółów jest otwarta, jeśli jest dostępna na serwerze.',
			'posterDetails.catalogEpisodeInfo' => 'Pokaż liczbę odcinków i czas trwania na kartach katalogowych',
			'posterDetails.catalogEpisodeInfoDescription' => 'Pokazuj liczbę odcinków i średni czas trwania na plakatach Odkryj.',
			'posterDetails.title' => 'Szczegóły plakatu',
			'posterDetails.description' => 'Pokaż tytuł, rok i ocenę IMDb pod plakatami w Studio, wyszukiwarce, Odkryj i bibliotekach. Brakujące oceny IMDb pozostają ukryte. Wyłącz dla plakatów zawierających wyłącznie grafikę.',
			'libraryPolish.compactTvNavigation' => 'Kompaktowa nawigacja w bibliotece',
			'libraryPolish.compactTvNavigationDescription' => 'Pokaż sekcje biblioteki i opcje przeglądania w wysuwanym menu, pozostawiając więcej miejsca na plakaty.',
			'libraryPolish.openLibraryMenu' => 'Otwórz menu biblioteki',
			'libraryPolish.posterDetails' => 'Szczegóły plakatu',
			'libraryPolish.showPosterDetails' => 'Pokaż szczegóły plakatu · nazwa, rok i IMDb',
			'libraryPolish.hidePosterDetails' => 'Ukryj szczegóły plakatu',
			'libraryPolish.overview' => 'Przegląd',
			'libraryPolish.refreshing' => 'Odświeżanie biblioteki…',
			'libraryPolish.serverCollections' => 'Wszystkie kolekcje na tym serwerze',
			'libraryPolish.serverPlaylists' => 'Wszystkie playlisty wideo na tym serwerze',
			'libraryPolish.libraryCollections' => 'Zbiory w tej bibliotece',
			'libraryPolish.searchCollections' => 'Przeszukaj kolekcje',
			'libraryPolish.searchPlaylists' => 'Wyszukaj playlisty',
			'libraryPolish.searchHint' => 'Szukaj według nazwy',
			'libraryPolish.titleAscending' => 'Tytuł A–Z',
			'libraryPolish.titleDescending' => 'Tytuł Z–A',
			'libraryPolish.clearFilters' => 'Wyczyść filtry',
			'libraryPolish.playlistEmptyTitle' => 'Twoje wieczory filmowe, w Twojej kolejności',
			'libraryPolish.playlistEmptyHint' => 'Otwórz menu Więcej tytułu i wybierz opcję Dodaj do listy odtwarzania, aby utworzyć pierwszą listę odtwarzania.',
			'libraryPolish.noMatches' => 'Brak pasujących nazw',
			'libraryPolish.indexing' => 'Przeszukiwanie pełnego katalogu…',
			'showSchedule.today' => 'Dzisiaj',
			'showSchedule.tomorrow' => 'Jutro',
			'showSchedule.latestUpcoming' => 'Najnowsze i nadchodzące',
			'showSchedule.latestEpisode' => 'Najnowszy odcinek',
			'showSchedule.upcoming' => 'Nadchodzące',
			'showSchedule.inLibrary' => 'W Twojej bibliotece',
			'showSchedule.notInLibrary' => 'Nie w twojej bibliotece',
			'showSchedule.notYetAired' => 'Jeszcze nie wyemitowany',
			'showSchedule.episode' => ({required Object number}) => 'Odcinek ${number}',
			'showSchedule.caughtUp' => 'Wszyscy jesteście zajęci',
			'showSchedule.finished' => 'Skończyłeś tę serię',
			'showSchedule.nextAirs' => ({required Object date}) => 'Następny odcinek zostanie wyemitowany jako ${date}',
			'showSchedule.watchBeginning' => 'Oglądaj od początku',
			'showSchedule.replay' => 'Odtwórz ponownie',
			'showSchedule.playNext' => 'Zagraj dalej',
			'awardsCatalog.awards' => 'Nagrody',
			'awardsCatalog.customize' => 'Dostosuj',
			'awardsCatalog.chooseShelves' => 'Dostosuj Odkryj',
			'awardsCatalog.shelvesDescription' => 'Wybierz wiersze, które chcesz w Odkryj. Wiersze z nagrodami pokazują zwycięzców z Twoich bibliotek. Twoje wybory zostaną zapisane dla tego profilu.',
			'awardsCatalog.restoreShelves' => 'Przywróć ustawienia domyślne',
			'awardsCatalog.charts' => 'Wykresy IMDb',
			'awardsCatalog.generalShelves' => 'Popularne i popularne',
			'awardsCatalog.saveShelvesFailed' => 'Nie można zapisać wyborów w Odkryj. Spróbuj ponownie.',
			'awardsCatalog.comedyActress' => 'Aktorka główna · Komedia',
			'awardsCatalog.leadDramaActor' => 'Aktor główny · Dramat',
			'awardsCatalog.leadDramaActress' => 'Aktorka główna · Dramat',
			'awardsCatalog.comedySupportingActor' => 'Aktor drugoplanowy · Komedia',
			'awardsCatalog.comedySupportingActress' => 'Aktorka drugoplanowa · Komedia',
			'awardsCatalog.leadingPerformance' => 'Srebrny Niedźwiedź · Najlepszy wiodący występ',
			'awardsCatalog.globesComedySeries' => 'Najlepszy serial telewizyjny · Musical lub komedia',
			'awardsCatalog.limitedSupportingActor' => 'Aktor drugoplanowy · Serial limitowany lub film',
			'awardsCatalog.limitedSupportingActress' => 'Aktorka drugoplanowa · Serial limitowany lub film',
			'awardsCatalog.berlinDocumentary' => 'Nagroda Dokumentalna Berlinale',
			'awardsCatalog.title' => 'Nagrody i festiwale',
			'awardsCatalog.chooseCategory' => 'Wybierz kategorię nagrody',
			'awardsCatalog.winners' => 'Zwycięzcy',
			'awardsCatalog.nominees' => 'Nominowani',
			'awardsCatalog.releaseDecade' => 'Wydanie dekady',
			'awardsCatalog.allYears' => 'Wszystkie lata',
			'awardsCatalog.loading' => 'Ładowanie tytułów nagród…',
			'awardsCatalog.matching' => 'Znajdowanie tych tytułów w Twoich bibliotekach…',
			'awardsCatalog.unavailable' => 'Dane dotyczące nagród są obecnie niedostępne. Spróbuj ponownie.',
			'awardsCatalog.empty' => 'Brak pasujących tytułów w widocznych bibliotekach dla tej kategorii.',
			'awardsCatalog.coverage' => 'Członkostwo pochodzi z Wikidanych i może być niekompletne. Kategorie aktorów i reżyserów pokazują filmy lub programy, za które zostali nagrodzeni. Lata odnoszą się do wydania tytułu, a nie ceremonii.',
			'awardsCatalog.picture' => 'Najlepszy obraz',
			'awardsCatalog.film' => 'Najlepszy film',
			'awardsCatalog.international' => 'Najlepszy film międzynarodowy',
			'awardsCatalog.internationalFilm' => 'Najlepszy film międzynarodowy',
			'awardsCatalog.nonEnglishFilm' => 'Najlepszy film nie w języku angielskim',
			'awardsCatalog.animated' => 'Najlepszy film animowany',
			'awardsCatalog.animatedFilm' => 'Najlepszy film animowany',
			'awardsCatalog.documentary' => 'Najlepszy film dokumentalny',
			'awardsCatalog.director' => 'Najlepszy reżyser',
			'awardsCatalog.actor' => 'Najlepszy aktor',
			'awardsCatalog.actress' => 'Najlepsza aktorka',
			'awardsCatalog.supportingActor' => 'Najlepszy aktor drugoplanowy',
			'awardsCatalog.supportingActress' => 'Najlepsza aktorka drugoplanowa',
			'awardsCatalog.originalScreenplay' => 'Najlepszy scenariusz oryginalny',
			'awardsCatalog.adaptedScreenplay' => 'Najlepszy scenariusz adaptowany',
			'awardsCatalog.screenplay' => 'Najlepszy scenariusz',
			'awardsCatalog.cinematography' => 'Najlepsze zdjęcia',
			'awardsCatalog.editing' => 'Najlepsza edycja',
			'awardsCatalog.score' => 'Najlepsza oryginalna ścieżka dźwiękowa',
			'awardsCatalog.song' => 'Najlepsza oryginalna piosenka',
			'awardsCatalog.sound' => 'Najlepszy dźwięk',
			'awardsCatalog.effects' => 'Najlepsze efekty wizualne',
			'awardsCatalog.productionDesign' => 'Najlepszy projekt produkcyjny',
			'awardsCatalog.costume' => 'Najlepszy projekt kostiumów',
			'awardsCatalog.makeup' => 'Najlepszy makijaż i fryzura',
			'awardsCatalog.dramaSeries' => 'Znakomity serial dramatyczny',
			'awardsCatalog.comedySeries' => 'Wybitny serial komediowy',
			'awardsCatalog.limitedSeries' => 'Znakomita seria limitowana',
			'awardsCatalog.animatedProgram' => 'Znakomity program animowany',
			'awardsCatalog.comedyActor' => 'Aktor główny · Komedia',
			'awardsCatalog.limitedActor' => 'Główny aktor · Serial limitowany lub film',
			'awardsCatalog.limitedActress' => 'Aktorka główna · Serial limitowany lub film',
			'awardsCatalog.limitedDirecting' => 'Reżyseria · Limitowany serial lub film',
			'awardsCatalog.britishFilm' => 'Najlepszy film brytyjski',
			'awardsCatalog.goldenBear' => 'Złoty Niedźwiedź',
			'awardsCatalog.grandJury' => 'Wielka Nagroda Jury',
			'awardsCatalog.jury' => 'Nagroda Jury',
			'awardsCatalog.teddy' => 'Nagroda Teddy’ego',
			'awardsCatalog.goldenLion' => 'Złoty Lew',
			'awardsCatalog.volpiActor' => 'Puchar Volpi · Najlepszy aktor',
			'awardsCatalog.volpiActress' => 'Puchar Volpi · Najlepsza aktorka',
			'awardsCatalog.queerLion' => 'Dziwny lew',
			'awardsCatalog.dramaFilm' => 'Najlepszy film · Dramat',
			'awardsCatalog.comedyFilm' => 'Najlepszy film · Musical lub komedia',
			'awardsCatalog.dramaActor' => 'Najlepszy aktor · Dramat',
			'awardsCatalog.dramaActress' => 'Najlepsza aktorka · Dramat',
			'awardsCatalog.usDramatic' => 'Wielka Nagroda Jury Dramatycznego USA',
			'awardsCatalog.documentaryJury' => 'Wielka Nagroda Jury za film dokumentalny',
			'awardsCatalog.worldCinema' => 'Nagroda Główna Jury Kina Światowego',
			'awardsCatalog.dramaticAudience' => 'Nagroda Publiczności Dramatycznej USA',
			'awardsCatalog.usDirecting' => 'Nagroda za reżyserię USA',
			'awardsCatalog.peopleChoice' => 'Nagroda People’s Choice',
			'awardsCatalog.canadianFilm' => 'Najlepszy film kanadyjski',
			'awardsCatalog.firstFeature' => 'Najlepsza pierwsza funkcja',
			'awardsCatalog.cassavetes' => 'Nagroda Johna Cassavetesa',
			'awardsCatalog.scienceFiction' => 'Najlepszy film science fiction',
			'awardsCatalog.fantasy' => 'Najlepszy film fantasy',
			'awardsCatalog.horror' => 'Najlepszy horror',
			'awardsCatalog.action' => 'Najlepszy film akcji lub przygodowy',
			'awardsCatalog.thriller' => 'Najlepszy thriller',
			'searchDiscovery.suggestions' => 'Coś do obejrzenia',
			'searchDiscovery.collections' => 'Nagrody i kolekcje',
			'searchDiscovery.collectionsHint' => 'Zwycięzcy nagród i wyselekcjonowane wykresy z Twoich bibliotek',
			'searchDiscovery.all' => 'Całe odkrycie',
			'searchDiscovery.awards' => 'Nagrody i wykresy',
			'lurokaPlayerDesign.seeking' => 'Szukaj podglądu',
			'lurokaPlayerDesign.keepWatching' => 'Oglądaj dalej',
			'lurokaPlayerDesign.upNext' => 'Następny',
			'lurokaPlayerDesign.playingIn' => ({required Object seconds}) => 'Gra w ${seconds} s',
			'lurokaWorkspace.everyday' => 'Codziennie',
			'lurokaWorkspace.homeDiscovery' => 'Dom i odkrycie',
			'lurokaWorkspace.librariesAccounts' => 'Biblioteki i konta',
			'lurokaWorkspace.profilesFamily' => 'Profile i rodzina',
			'lurokaWorkspace.thisDevice' => 'To urządzenie',
			'lurokaWorkspace.thisProfile' => 'Ten profil',
			'lurokaWorkspace.searchSettings' => 'Ustawienia wyszukiwania',
			'lurokaWorkspace.savedAutomatically' => 'Zmiany są zapisywane automatycznie. Tryb Codzienny i Zaawansowany zmienia tylko to, które elementy sterujące są wyświetlane.',
			'lurokaWorkspace.audioSubtitles' => 'Dźwięk i napisy',
			'lurokaWorkspace.audioDescription' => 'Moc dźwięku, głośność i wygląd napisów. Preferowane języki są ustawiane dla każdego konta serwera w preferencjach konta po podłączeniu.',
			'lurokaWorkspace.pictureSound' => 'Obraz i dźwięk',
			'lurokaWorkspace.pictureDescription' => 'Dopasowanie liczby klatek na sekundę, rozdzielczość, strojenie HDR i Dolby Vision dla tego urządzenia.',
			'lurokaWorkspace.engineDescription' => 'Silnik odtwarzacza, dekodowanie, konfiguracja niestandardowa i zaawansowane zasady odtwarzania.',
			'lurokaWorkspace.networkStreaming' => 'Sieć i przesyłanie strumieniowe',
			'lurokaWorkspace.networkDescription' => 'Jakość przesyłania strumieniowego, preferencje dotyczące kodeków odtwarzania bezpośredniego i wybór przepustowości.',
			'lurokaWorkspace.homeOptions' => 'Opcje domu',
			'lurokaWorkspace.refreshHome' => 'Odśwież stronę główną i popularne teraz',
			'lurokaWorkspace.customizeHome' => 'Dostosuj stronę główną',
			'lurokaWorkspace.spotlight' => 'Strona główna',
			'lurokaWorkspace.rotateSpotlight' => 'Automatycznie obracaj polecane tytuły',
			'lurokaWorkspace.rotateDescription' => 'Obróć, gdy ekran główny jest bezczynny. Interakcja wstrzymuje rotację; przeglądanie półek, otwarcie strony lub opuszczenie aplikacji całkowicie ją wstrzymuje.',
			'lurokaWorkspace.rotationInterval' => 'Czas pomiędzy polecanymi tytułami',
			'mobileFixes.connectionRecoveryHint' => 'Serwer niedostępny? Zarządzaj swoimi kontami lub podłącz inny serwer.',
			'downloadsRedesign.shelfSize' => 'Przedmioty na półkę',
			'downloadsRedesign.shelfSizeHint' => 'Pokaż 16, 32 lub 48 pozycji na półkach Kontynuuj oglądanie i z rekomendacjami. Serwery mogą zwracać mniej dostępnych tytułów.',
			'downloadsRedesign.subtitle' => 'Twoje ulubione, gotowe do podróży.',
			'downloadsRedesign.transfers' => 'Transfery',
			'downloadsRedesign.ready' => 'Gotowe w trybie offline',
			'downloadsRedesign.active' => 'Pobieranie',
			'downloadsRedesign.waiting' => 'Czekam',
			'downloadsRedesign.downloaded' => 'Pobrano',
			'downloadsRedesign.speed' => 'Prędkość pobierania',
			'downloadsRedesign.notificationProgress' => 'Pozostało {progress} · {networkSpeed} · {timeRemaining}',
			'kidsShelf.quietScenery' => 'Spokojny nocny krajobraz',
			'kidsShelf.movieShelf' => 'Czas na film',
			'kidsShelf.showShelf' => 'Seriale TV',
			'kidsShelf.aurora' => 'Aurora',
			'kidsShelf.marquee' => 'Namiot imprezowy',
			'kidsShelf.electric' => 'Elektryczny',
			'kidsShelf.midnight' => 'Północ',
			'kidsShelf.yourShelf' => 'Twoja półka z filmami',
			'kidsShelf.all' => 'Wszystko',
			'kidsShelf.pickSomething' => 'Co chcesz obejrzeć?',
			'kidsShelf.atmosphere' => 'Klimat ekranu głównego',
			'kidsShelf.atmosphereHint' => 'Wybierz kolory dziecięcego ekranu głównego. Domek na drzewie pozostanie bez zmian.',
			'kidsShelf.sunshine' => 'Słońce',
			'kidsShelf.berry' => 'Jagoda',
			'kidsShelf.mint' => 'Mięta',
			'kidsShelf.sky' => 'Niebo',
			'kidsShelf.atmospherePreview' => 'Podgląd ekranu głównego',
			'kidsHome.everything' => 'Dla ciebie',
			'kidsHome.keepWatching' => 'Oglądaj dalej',
			'kidsHome.emptyFilter' => 'Jeszcze nic tu nie ma. Wypróbuj dla siebie lub poproś osobę dorosłą, aby dodała coś, co lubisz.',
			'tvSettingsV2.watchingAppearance' => 'Oglądanie i wygląd',
			'tvSettingsV2.accountsSystem' => 'Konta i system',
			'tvSettingsV2.audioHint' => 'Preferowany język dźwięku, wyjście audio i głośność',
			'tvSettingsV2.backupHint' => 'Utwórz lub przywróć zaszyfrowaną kopię zapasową',
			'tvSettingsV2.downloadsHint' => 'Pamięć i ustawienia pobierania',
			'tvSettingsV2.moreThemes' => 'Więcej motywów i niestandardowych kolorów',
			'tvSettingsV2.moreThemesHint' => 'Otwórz wszystkie dostępne ustawienia wstępne i niestandardowe opcje motywu.',
			'tvSettingsV2.previewLive' => 'Podgląd na żywo',
			'tvSettingsV2.previewIllustration' => 'Przykładowy podgląd',
			'tvSettingsV2.previewShelfCount' => ({required Object count}) => 'Do ${count} artykułów na półkę',
			'tvSettingsV2.simple' => 'Proste',
			'tvSettingsV2.homeNavigation' => 'Strona główna i nawigacja',
			'tvSettingsV2.libraryCards' => 'Biblioteka i karty',
			'tvSettingsV2.accountsLibraries' => 'Konta i biblioteki',
			'tvSettingsV2.profilesFamily' => 'Profile i rodzina',
			'tvSettingsV2.aboutSupport' => 'Informacje i wsparcie',
			'tvSettingsV2.playback' => 'Odtwarzanie',
			'tvSettingsV2.homeHint' => 'Wybierz, co będzie wyświetlane na stronie głównej i w nawigacji.',
			'tvSettingsV2.libraryHint' => 'Dostosuj rozmiary plakatów, etykiety i obserwowane wskaźniki.',
			'tvSettingsV2.advancedPlayback' => 'Silnik odtwarzacza i streaming',
			'tvSettingsV2.advancedPlaybackHint' => 'Odtwarzacz, wyjście wideo, przesyłanie strumieniowe i zaawansowane opcje odtwarzania.',
			'tvSettingsV2.advancedTools' => 'Diagnostyka i kopie zapasowe',
			'tvSettingsV2.advancedToolsHint' => 'Dzienniki, rozwiązywanie problemów, tworzenie kopii zapasowych i resetowanie ustawień.',
			'tvSettingsV2.themePreview' => 'Podgląd motywu',
			'tvSettingsV2.libraryPreview' => 'Podgląd biblioteki',
			'tvSettingsV2.homePreview' => 'Podgląd strony głównej',
			'tvSettingsV2.homePreviewStyle' => 'Styl podglądu na ekranie głównym',
			'tvSettingsV2.subtitlePreview' => 'Podgląd napisów',
			'tvSettingsV2.subtitleSample' => 'Twoje napisy będą wyglądać tak.',
			'tvSettingsV2.previewPlaceholder' => 'Tutaj pojawi się Twoja grafika',
			'tvSettingsV2.posterSize' => 'Rozmiar plakatu',
			'tvSettingsV2.serverRecommendations' => 'Rekomendacje domowe z Twojego serwera',
			'tvSettingsV2.tvLayout' => 'Użyj układu telewizora',
			'tvSettingsV2.hardwareDecode' => 'Użyj sprzętowego dekodowania wideo',
			'tvSettingsV2.serverNames' => 'Pokaż nazwy serwerów w wierszach głównych',
			'tvSettingsV2.settingsSaved' => 'Zmiany są zapisywane automatycznie.',
			'tvSettingsV2.morePlayback' => 'Zaawansowane odtwarzanie',
			'tvSettingsV2.screenDisplay' => 'Obraz i dźwięk',
			'tvSettingsV2.engine' => 'Silnik odtwarzacza',
			'tvSettingsV2.network' => 'Przesyłanie strumieniowe i sieć',
			'tvSettingsV2.performance' => 'Wydajność',
			'tvSettingsV2.simpleAudio' => 'Języki i wygląd napisów',
			'settingsRedesign.themeEffects' => 'Motyw i efekty',
			'settingsRedesign.libraryLayout' => 'Układ biblioteki',
			'settingsRedesign.posterInformation' => 'Informacje o plakacie',
			'settingsRedesign.libraryBehavior' => 'Zachowanie biblioteki',
			'settingsRedesign.appearanceHint' => 'Dostosuj wygląd, układ i zachowanie Luroka.',
			'settingsRedesign.livePreview' => 'Podgląd na żywo',
			'settingsRedesign.previewHint' => 'Zobacz, jak będzie wyglądać Twoja biblioteka przy bieżących ustawieniach.',
			'settingsRedesign.showLiveTv' => 'Pokaż telewizję na żywo',
			'settingsRedesign.showLiveTvHint' => 'Pokaż telewizję na żywo w nawigacji, jeśli obsługuje ją podłączony serwer. Nie zmienia to Twojego serwera.',
			'settingsRedesign.aboutTagline' => 'Twoje media. Twoja przestrzeń.',
			'settingsRedesign.aboutDescription' => 'Luroka łączy biblioteki Plex, Jellyfin i Emby w kinowym odtwarzaczu dla telefonów, telewizorów i komputerów stacjonarnych.',
			'settingsRedesign.aboutFeatures' => 'Przeglądaj swoje biblioteki, wznawiaj filmy i programy, personalizuj profile, ciesz się pobranymi plikami i oglądaj razem. Telewizja na żywo jest dostępna na kompatybilnym serwerze.',
			'settingsRedesign.services' => 'Połącz swój świat',
			'settingsRedesign.updateSource' => 'Aktualizuj źródło',
			'settingsRedesign.updateSourceHint' => 'Adres HTTPS kanału informacyjnego wersji Luroka. Twój dystrybutor może to wstępnie skonfigurować w aplikacji.',
			'settingsRedesign.updateNotConfigured' => 'Dla tej kompilacji nie skonfigurowano automatycznych aktualizacji.',
			'settingsRedesign.downloadInstall' => 'Pobierz i zainstaluj',
			'settingsRedesign.installUpdate' => 'Zainstaluj aktualizację',
			'settingsRedesign.downloading' => 'Pobieram aktualizację…',
			'settingsRedesign.downloadFailed' => 'Nie można pobrać lub zweryfikować aktualizacji. Spróbuj ponownie.',
			'settingsRedesign.installPermission' => 'Zezwól Luroka na instalowanie aktualizacji w ustawieniach Androida, a następnie wróć i wybierz Zainstaluj aktualizację.',
			'settingsRedesign.updateReady' => 'Pobierz zweryfikowane. Gotowy do montażu.',
			'settingsRedesign.releaseNotes' => 'Informacje o wydaniu',
			'settingsRedesign.invalidFeed' => 'Wprowadź prawidłowy adres źródła aktualizacji HTTPS.',
			'onboarding.privateQr' => 'Prywatny kod QR Luroka',
			'onboarding.serverType' => 'Typ serwera',
			'onboarding.signInAndSend' => 'Zaloguj się i wyślij',
			'onboarding.connectionSent' => 'Wysłano połączenie. Dokończ konfigurację na telewizorze.',
			'onboarding.usePhoneServer' => 'Użyj serwera z tego telefonu',
			'onboarding.tvSession' => 'Wpisz hasło, aby utworzyć osobną sesję na telewizorze.',
			'onboarding.chooseLibraries' => 'Wybierz biblioteki',
			'onboarding.deferAll' => 'Jeśli wybierzesz później, zobaczysz wszystkie dostępne biblioteki, które nie są ukryte.',
			'onboarding.deferSelection' => 'Jeśli wybierzesz później, nowe biblioteki nie zostaną automatycznie dodane do zapisanego wyboru.',
			'onboarding.scanHint' => 'Zeskanuj kod QR aplikacją Luroka na telefonie.',
			'onboarding.nearbyHint' => ({required Object product}) => 'Wyszukaj serwery ${product} w swojej sieci.',
			'onboarding.manualHint' => 'Wpisz adres URL lub IP.',
			'onboarding.displaySound' => 'Obraz i dźwięk',
			'onboarding.sideMenu' => 'Pokaż menu boczne',
			'onboarding.progress' => ({required Object step, required Object total}) => 'Krok ${step} z ${total}',
			'onboarding.restoreBackup' => 'Przywróć kopię zapasową',
			'onboarding.method' => 'Jak chcesz się połączyć?',
			'onboarding.nearby' => 'Znajdź serwer lokalny',
			'onboarding.noNearby' => 'Nie znaleziono serwerów w pobliżu.',
			'onboarding.removeServer' => 'Usuń serwer',
			'onboarding.removeTitle' => 'Usunąć serwer?',
			'onboarding.removeMessage' => ({required Object server, required Object profile}) => 'Usunąć serwer ${server} z profilu ${profile}? Może to też usunąć pliki pobrane przez ten profil z tego serwera. Inne profile zachowają dostęp.',
			'onboarding.newServer' => 'Nowe połączenie',
			'onboarding.connectStep' => '01 · Połącz',
			'onboarding.connectTitle' => 'Witamy w Luroka',
			'onboarding.connectHint' => 'Wybierz serwer multimediów, aby rozpocząć.',
			'onboarding.serverAddressHint' => 'Wpisz adres swojego serwera lub wybierz serwer znaleziony w Twojej sieci.',
			'onboarding.serverSignInHint' => 'Użyj nazwy użytkownika i hasła serwera, aby połączyć swoje biblioteki.',
			'onboarding.serverAddressTitle' => 'Adres serwera',
			'onboarding.serverAccountTitle' => 'Twoje konto na serwerze',
			'onboarding.plexHomeTitle' => 'Wybierz użytkownika domowego Plex',
			'onboarding.plexHomeHint' => 'Wybierz użytkownika Plex, którego bibliotek chcesz używać. Następnie skonfigurujesz swój profil Luroka.',
			'onboarding.chooseService' => 'Wybierz swoją usługę',
			'onboarding.profileStep' => '02 · Twój profil',
			'onboarding.profileTitle' => 'Utwórz swój profil',
			'onboarding.profileHint' => 'Wybierz nazwę i awatar dla swojego profilu Luroka. Twoje połączone konto pozostaje takie samo.',
			'onboarding.readyStep' => '03 · Gotowy do oglądania',
			'onboarding.readyTitle' => 'Jeszcze trochę ciebie.',
			'onboarding.readyHint' => 'Połącz swoje usługi lub zwolnij miejsce dla kogoś innego. Zawsze możesz to zrobić później.',
			'onboarding.addService' => 'Podłącz inną usługę',
			'onboarding.editProfile' => 'Edytuj swoje imię i awatar',
			'onboarding.connected' => 'Podłączony i gotowy',
			'onboarding.backToProfile' => 'Wróć do swojego profilu',
			'onboarding.showOtherPlexHome' => 'Pokaż innych członków domu Plex',
			'onboarding.showOtherPlexHomeHint' => 'Domyślnie wyłączone. Twoje profile Luroka i członkowie Plex Home, z których korzystałeś, pozostają widoczne. Włącz, aby wybrać kogoś innego.',
			'household.title' => 'Twoje gospodarstwo domowe Luroka',
			'household.welcome' => 'Spraw, aby Luroka był Twój',
			'household.welcomeHint' => 'Twoje pierwsze konto jest połączone. Spersonalizuj swój profil lub dodaj kogoś jeszcze, zanim zaczniesz oglądać.',
			'household.profiles' => 'Profile i gospodarstwo domowe',
			'household.manageHint' => 'Dodawaj osoby, zmieniaj zdjęcia i zarządzaj połączeniami poszczególnych profili.',
			'household.addProfile' => 'Dodaj profil Luroka',
			'household.addHint' => 'Każda osoba może podłączyć swój własny login Plex, Emby lub Jellyfin. Wyświetlają się dla nich tylko połączenia dodane do ich profilu.',
			'household.sharedHint' => 'Ponowne użycie połączenia innego profilu udostępnia status oglądania i postęp odtwarzania tego użytkownika serwera. Wybierz osobny login, aby uzyskać niezależną historię przeglądania.',
			'household.personalise' => 'Spersonalizuj profil',
			'household.changePicture' => 'Zmień zdjęcie profilowe',
			'household.pictureHint' => 'Wybierz awatar lub zdjęcie Luroka. Spowoduje to zmianę obrazu tylko na tym urządzeniu; Twoje konto na serwerze pozostaje nietknięte.',
			'household.serverPicture' => 'Użyj zdjęcia/inicjałów serwera',
			'household.choosePhoto' => 'Wybierz zdjęcie',
			'household.photoHint' => 'JPEG, PNG lub inny obsługiwany obraz, do 10 MB. Zdjęcia są zmieniane i przechowywane na tym urządzeniu.',
			'household.pictureSaved' => 'Zdjęcie profilowe zaktualizowane',
			'household.pictureFailed' => 'Nie można zaktualizować zdjęcia profilowego. Wypróbuj obsługiwany obraz o rozmiarze do 10 MB.',
			'household.saveFailed' => 'Nie można zapisać ustawień profilu. Spróbuj ponownie.',
			'household.startWatching' => 'Zacznij oglądać',
			'household.manageProfiles' => 'Zarządzaj lub przełączaj profile',
			'household.addLater' => 'Możesz dodać więcej osób później w Ustawieniach → Profile i gospodarstwo domowe.',
			'household.connectionRequired' => 'Dodaj połączenie z serwerem, aby zakończyć konfigurowanie tego profilu.',
			'household.mountain' => 'Góra',
			'household.orbit' => 'Odkrywca',
			'household.waves' => 'Ocean',
			'household.blossom' => 'Kwiat',
			'household.lightning' => 'Błyskawica',
			'household.moon' => 'Księżyc',
			'household.avatarGallery' => 'Wybierz awatara',
			'household.avatarIllustrationHint' => 'Oryginalne ilustrowane portrety, dzieci i przyjaciele zwierząt',
			'household.avatarPortraitSunrise' => 'Portret wschodu słońca',
			'household.avatarPortraitMeadow' => 'Portret łąkowy',
			'household.avatarPortraitBerry' => 'Jagodowy portret',
			'household.avatarPortraitGolden' => 'Złoty portret',
			'household.avatarPortraitIndigo' => 'Portret w kolorze indygo',
			'household.avatarPortraitOcean' => 'Portret oceanu',
			'household.avatarKidArtist' => 'Mały artysta',
			'household.avatarKidSkater' => 'Mały łyżwiarz',
			'household.avatarCat' => 'Ciekawy kot',
			'household.avatarDog' => 'Szczęśliwy pies',
			'household.avatarPanda' => 'Panda',
			'household.avatarOwl' => 'Sowa',
			'household.avatarFox' => 'Lis',
			'household.avatarDinosaur' => 'Dinozaur',
			'household.avatarRobot' => 'Robota',
			'detailComposition.startOver' => 'Zacznij od nowa',
			'detailComposition.seriesCast' => 'Obsada serialu',
			'detailComposition.streamingQuality' => 'Jakość transmisji…',
			'detailComposition.trailer' => 'Przyczepa',
			'detailComposition.manageMedia' => 'Zarządzaj multimediami…',
			'detailComposition.playbackOptions' => 'Opcje odtwarzania…',
			'detailComposition.moreActions' => 'Więcej akcji',
			'detailComposition.watched' => 'Obejrzałem',
			'detailComposition.unwatched' => 'Nieobserwowane',
			'detailComposition.endsAt' => ({required Object time}) => 'Kończy się na ${time}',
			'detailComposition.automatic' => 'Automatyczny',
			'detailComposition.usePreferences' => 'Skorzystaj ze swoich preferencji odtwarzania',
			'detailComposition.mediaInformation' => 'Informacje o mediach',
			'detailComposition.fullFileInformation' => 'Pełna informacja o pliku',
			'detailComposition.castAndCrew' => 'Obsada i ekipa',
			'kids.serverAccount' => 'Serwer i konto',
			'kids.serverAccountHint' => 'Wybierz, skąd ten profil ma pobierać filmy i seriale.',
			'kids.useCurrentAccount' => 'Użyj mojego obecnego konta',
			'kids.currentAccountHint' => 'Postęp oglądania może być współdzielony z Twoim profilem.',
			'kids.differentAccountHint' => 'W następnym kroku zaloguj się lub wybierz zapisane połączenie.',
			'kids.continueToConnection' => 'Przejdź do połączenia',
			'kids.createProfile' => 'Utwórz profil',
			'kids.manageConnections' => 'Zarządzaj połączeniami',
			'kids.approvedOnly' => 'Tylko zatwierdzone tytuły',
			'kids.approvedOnlyHint' => 'Otwórz film lub serial i wybierz Więcej → Zatwierdź dla dzieci. Nadal obowiązują limity wieku i bibliotek. Nowe pozycje na listach nie są zatwierdzane automatycznie.',
			'kids.approvedTitles' => 'Zatwierdzone tytuły',
			'kids.approveForKids' => 'Zatwierdź dla dzieci',
			'kids.watchAgain' => 'Obejrzyj ponownie',
			_ => null,
		} ?? switch (path) {
			'kids.myFavorites' => 'Moje ulubione',
			'kids.newEpisodesOfMyShows' => 'Nowe odcinki moich seriali',
			'kids.parentList' => 'Lista MDBList wybrana przez rodzica',
			'kids.parentListHint' => 'Wybierz listę na stronę główną dla dzieci. Wyświetlane są tylko tytuły dozwolone w tym profilu.',
			'kids.allLibrariesHint' => 'Nowe biblioteki filmów i seriali również zostaną uwzględnione. Wyłącz tę opcję, aby wybrać konkretne biblioteki.',
			'kids.appearanceSection' => 'Wygląd',
			'kids.disableParentPin' => 'Wyłącz rodzicielski PIN',
			'kids.disableParentPinConfirm' => 'Wyłączyć rodzicielski PIN dla wszystkich profili dziecięcych? Dzieci będą mogły przełączać się na niezabezpieczone profile i omijać limity czasu. Kody PIN profili nadal będą obowiązywać.',
			'kids.discardAction' => 'Odrzuć zmiany',
			'kids.discardMessage' => 'Zmiany nie zostały zapisane.',
			'kids.discardTitle' => 'Odrzucić zmiany?',
			'kids.editorTitle' => 'Ustawienia profilu dziecięcego',
			'kids.libraryCount' => ({required Object count}) => 'Wybrane biblioteki: ${count}',
			'kids.moreSection' => 'Więcej',
			'kids.pinChoice' => 'Używaj rodzicielskiego PIN-u',
			'kids.pinChoiceHint' => 'Zalecane. Bez rodzicielskiego PIN-u dzieci mogą przełączać się na niezabezpieczone profile i zmieniać ustawienia dziecięce. Zmieniając profil, mogą też omijać limity czasu.',
			'kids.pinDifference' => 'Rodzicielski PIN chroni ustawienia dziecięce. PIN profilu chroni pojedynczy profil. Wymóg podania rodzicielskiego PIN-u przy opuszczaniu profilu dziecięcego ustawia się osobno.',
			'kids.pinDisabledWarning' => 'Bez rodzicielskiego PIN-u dzieci mogą opuścić profil dziecięcy i korzystać z niezabezpieczonych profili. Zmieniając profil, mogą omijać limity czasu. Indywidualne PIN-y profili nadal obowiązują.',
			'kids.profileSection' => 'Profil',
			'kids.timeLimitNoPinHint' => 'Zmień profil, aby zarządzać czasem przed ekranem. Bez rodzicielskiego PIN-u każdy może przełączyć się na niezabezpieczony profil.',
			'kids.watchSection' => 'Co mogą oglądać',
			'kids.timeLimits' => 'Limity czasu wyświetlania',
			'kids.dailyWatchLimit' => 'Dzienny czas oglądania',
			'kids.dailyWatchLimitHint' => 'Ogranicza codzienne odtwarzanie wideo na tym urządzeniu.',
			'kids.noTimeLimit' => 'Bez limitu',
			'kids.minutesLimit' => ({required Object minutes}) => '${minutes} minut',
			'kids.bedtime' => 'Pora snu',
			'kids.bedtimeHint' => 'Aby korzystać z tego profilu w tych godzinach, wymagany jest rodzicielski kod PIN.',
			'kids.bedtimeStart' => 'Zaczyna się pora snu',
			'kids.bedtimeEnd' => 'Pora snu się kończy',
			'kids.timeLimitReached' => 'Czas oglądania na dzisiaj dobiegł końca',
			'kids.bedtimeReached' => 'Nadeszła pora snu',
			'kids.timeLimitParentHint' => 'Poproś rodzica o wprowadzenie numeru PIN, aby kontynuować tę sesję.',
			'kids.parentUnlock' => 'Odblokowanie rodzicielskie',
			'kids.backupProfile' => 'Utwórz kopię zapasową profilu dziecka',
			'kids.backupExplain' => 'Utwórz kopię zapasową zapisanej nazwy, charakteru, ograniczeń, wyglądu i wykluczeń z lokalnego oglądania tego profilu. PIN-y rodziców, loginy do serwerów, pobieranie i postęp odtwarzania z serwera nie są uwzględniane.',
			'kids.saveBackupFile' => 'Zapisz plik kopii zapasowej',
			'kids.copyBackup' => 'Skopiuj tekst kopii zapasowej',
			'kids.backupSaved' => ({required Object path}) => 'Kopia zapasowa profilu dziecka zapisana w pliku ${path}',
			'kids.backupCopied' => 'Kopia zapasowa profilu dziecka została skopiowana',
			'kids.backupFailed' => 'Nie można zapisać kopii zapasowej profilu dziecka. Spróbuj ponownie.',
			'kids.restoreProfile' => 'Przywróć profil dziecka',
			'kids.chooseBackupFile' => 'Wybierz plik kopii zapasowej',
			'kids.pasteBackup' => 'Wklej tekst kopii zapasowej',
			'kids.backupText' => 'Kopia zapasowa profilu dziecka w formacie JSON',
			'kids.pasteFromClipboard' => 'Wklej ze schowka',
			'kids.restoreReview' => 'Przejrzyj przywrócone ustawienia, a następnie Zapisz, aby utworzyć nowy profil dziecka przy użyciu bieżących połączeń z serwerem. Istniejące profile nie zostaną nadpisane. Wybrane biblioteki i wykluczenia przeglądania odpowiadają tylko tym samym identyfikatorom serwera/biblioteki.',
			'kids.restoreInvalid' => 'To nie jest prawidłowa, obsługiwana kopia zapasowa profilu dziecka. Wybierz kopię zapasową JSON profilu dziecięcego Luroka.',
			'kids.deleteProfile' => 'Usuń profil dziecka',
			'kids.deleteExplain' => ({required Object name}) => 'Usunąć ${name} z Luroka? Ich ustawienia lokalne, pliki do pobrania i wykluczenia z przeglądania zostaną usunięte. Twoje konto na serwerze i historia po stronie serwera pozostaną. Jeśli chcesz później przywrócić profil, utwórz najpierw kopię zapasową.',
			'kids.profileDeleted' => 'Profil dziecka został usunięty',
			'kids.allowedLibraries' => 'Dozwolone biblioteki',
			'kids.unavailableLibrary' => 'Poprzednio wybrana biblioteka (obecnie niedostępna)',
			'kids.allLibraries' => 'Zezwalaj na wszystkie połączone biblioteki filmów i programów telewizyjnych',
			'kids.librariesExplain' => 'Wyłącz tę opcję, aby wybrać określone biblioteki. W wybranych bibliotekach nadal obowiązują zasady dotyczące wieku i animacji. Nowe biblioteki nie są dodawane automatycznie podczas korzystania z selekcji.',
			'kids.librariesUnavailable' => 'Nie załadowano żadnych bibliotek filmów ani programów telewizyjnych. Połącz się z serwerem i otwórz Biblioteki, a następnie wróć tutaj, aby dokonać wyboru.',
			'kids.noLibrariesSelected' => 'Nie wybrano bibliotek: to dziecko nie zobaczy żadnych tytułów.',
			'kids.animationOnly' => 'Tylko animacja',
			'kids.animationExplain' => 'Pokaż na swoim serwerze tylko tytuły oznaczone gatunkiem Animacja. Nie zastępuje to ograniczenia wiekowego: animacja może być przeznaczona także dla osób dorosłych. Brakujące metadane gatunku są ukryte.',
			'kids.allowUnrated' => 'Zezwalaj na tytuły bez klasyfikacji wiekowej',
			'kids.unratedExplain' => 'Domyślnie wyłączone. Po włączeniu tej opcji mogą pojawić się brakujące lub nieocenione klasyfikacje, jeśli pozwalają na to reguły biblioteki i animacji. Ich przydatności nie można sprawdzić na podstawie wieku. Znane oceny powyżej limitu wieku i nierozpoznane klasyfikacje pozostają ukryte.',
			'kids.whoIsWatching' => 'Kto ogląda?',
			'kids.chooseAdventure' => 'Mały świat wielkich przygód.',
			'kids.chooseProfile' => 'Wybierz swoją przestrzeń. Niech to będzie wieczór filmowy.',
			'kids.welcome' => ({required Object name}) => 'Cześć, ${name}!',
			'kids.welcomeOlder' => ({required Object name}) => 'Twoja następna wspaniała historia, ${name}.',
			'kids.homeSubtitle' => 'Wielkie przygody. Małe odkrycia. Wszystko dla ciebie.',
			'kids.homeSubtitleOlder' => 'Znajdź nowego ulubieńca. Rozpocznij od miejsca, w którym skończyłeś.',
			'kids.featured' => 'Dzisiejsza wielka przygoda',
			'kids.featuredOlder' => 'W centrum uwagi',
			'kids.moreInfo' => 'Więcej informacji',
			'kids.movies' => 'Filmy',
			'kids.shows' => 'Seriale TV',
			'kids.profiles' => 'Profile',
			'kids.adultBadge' => 'Dorośli',
			'kids.avatar' => 'Wybierz swoją postać',
			'kids.avatarExplorer' => 'Odkrywca kosmosu',
			'kids.avatarFox' => 'Lis',
			'kids.avatarDinosaur' => 'Dinozaur',
			'kids.avatarRobot' => 'Robota',
			'kids.avatarChildArtist' => 'Mały artysta',
			'kids.avatarChildSkater' => 'Mały łyżwiarz',
			'kids.avatarSunrisePerson' => 'Portret wschodu słońca',
			'kids.avatarOceanPerson' => 'Portret oceanu',
			'kids.avatarCat' => 'Ciekawy kot',
			'kids.avatarDog' => 'Szczęśliwy pies',
			'kids.avatarPanda' => 'Panda',
			'kids.avatarOwl' => 'Sowa',
			'kids.avatarBear' => 'Niedźwiedź',
			'kids.continueAdventure' => 'Kontynuuj przygodę',
			'kids.freshStories' => 'Nowe historie do odkrycia',
			'kids.yourMovies' => 'Ulubione filmy',
			'kids.yourShows' => 'Jeszcze jeden odcinek',
			'kids.emptyHint' => 'Nowe przygody pojawią się tutaj, gdy na Twoim serwerze pojawią się tytuły z dozwoloną klasyfikacją wiekową.',
			'kids.title' => 'Luroka dla dzieci',
			'kids.addProfile' => 'Dodaj profil dziecka',
			'kids.parentalControls' => 'Kontrola rodzicielska',
			'kids.parentPin' => 'PIN rodzica',
			'kids.setParentPin' => 'Ustaw PIN rodzica',
			'kids.changeParentPin' => 'Zmień PIN rodzica',
			'kids.pinExplain' => 'Ten PIN chroni profile dorosłych i kontrolę rodzicielską na tym urządzeniu.',
			'kids.name' => 'Imię dziecka',
			'kids.ageGroup' => 'Dozwolona klasyfikacja wiekowa',
			'kids.allAges' => 'Wszystkie grupy wiekowe · G, TV-Y, TV-G, U',
			'kids.age7' => 'Do 7 · także PG, TV-PG, TV-Y7',
			'kids.age12' => 'Do 12 · także 12 i 12A',
			'kids.age16' => 'Do 16 · także PG-13, TV-14, 15 i 16',
			'kids.ratingExplain' => 'Tytuły przekraczające limit wiekowy i nierozpoznane klasyfikacje są ukryte. Tytuły bez oceny są ukryte, chyba że zezwolisz na to poniżej. Odcinki bez oceny mogą odziedziczyć zatwierdzoną klasyfikację serialu. Oceny zależą od metadanych Twojego serwera.',
			'kids.theme' => 'Wygląd dzieci',
			'kids.themeExplain' => 'Użyj kolorowego motywu, gdy ten profil jest aktywny.',
			'kids.sharedLogin' => 'Używa istniejącego loginu do serwera. Postęp i status oglądania Plex/Emby pozostają udostępniane. Ograniczenia i profile dzieci są przechowywane na tym urządzeniu.',
			'kids.hideWatched' => 'Ukryj oglądanie przez dzieci w moim Kontynuuj oglądanie',
			'kids.hideExplain' => 'Ukryj filmy i całe seriale odtwarzane przez profile dzieci na tym urządzeniu. Nie powoduje to usunięcia ich z Twojej biblioteki ani zmiany historii serwera.',
			'kids.clearHistory' => 'Zresetuj wykluczenia oglądania przez dzieci',
			'kids.historyReset' => 'Zresetowano wykluczenia oglądania przez dzieci',
			'kids.blocked' => 'Ten tytuł nie jest dostępny w tym profilu dla dzieci.',
			'kids.switchProfile' => 'Zmień profil',
			'kids.manageFromAdult' => 'Aby zarządzać ustawieniami, przejdź na profil dla dorosłych.',
			'kids.noConnections' => 'Przed dodaniem profilu dla dzieci połącz serwer z profilem osoby dorosłej.',
			'kids.created' => 'Utworzono profil dziecka',
			'kids.updated' => 'Zaktualizowano profil dziecka',
			'kids.saveFailed' => 'Nie udało się zapisać kontroli rodzicielskiej. Spróbuj ponownie.',
			'kids.kidsBadge' => 'Dzieci',
			'lurokaDiscovery.setupIntro' => 'Odkrywanie działa bez konta. Połącz TMDb, aby zobaczyć tygodniowe trendy.',
			'lurokaDiscovery.enterKeyManually' => 'Wpisz klucz ręcznie',
			'lurokaDiscovery.keyHelp' => 'Użyj klucza API lub tokena dostępu do odczytu z themoviedb.org/settings/api. Zostanie zapisany na tym urządzeniu.',
			'lurokaDiscovery.title' => 'Odkryj',
			'lurokaDiscovery.chooseLibraryHint' => 'Wybierz bibliotekę do eksploracji',
			'lurokaDiscovery.chooseCopyHint' => 'Dostępne w wielu bibliotekach. Wybierz preferowany egzemplarz.',
			'lurokaDiscovery.weeklyMovies' => 'Popularne filmy w tym tygodniu · TMDb',
			'lurokaDiscovery.weeklyShows' => 'Popularne programy w tym tygodniu · TMDb',
			'lurokaDiscovery.weeklyLibrary' => 'Trendy w tym tygodniu · W Twojej bibliotece',
			'lurokaDiscovery.popularLibrary' => 'Popularne teraz · W Twojej bibliotece · Kino',
			'lurokaDiscovery.publicFeedError' => 'Odkrywanie kin jest niedostępne. Spróbuj ponownie.',
			'lurokaDiscovery.oscars' => 'Oscary · Zwycięzcy najlepszego filmu',
			'lurokaDiscovery.imdb100' => 'IMDb 100 najlepszych filmów · Migawka z września 2026 r.',
			'lurokaDiscovery.imdbTv100' => 'IMDb 100 najpopularniejszych programów · Migawka z września 2026 r.',
			'lurokaDiscovery.emmyComedy' => 'Emmy · Zwycięzcy seriali komediowych · 1971–2026',
			'lurokaDiscovery.emmys' => 'Nagrody Emmy · Zwycięzcy seriali dramatycznych · 1966–2026',
			'lurokaDiscovery.bafta' => 'BAFTA · Zwycięzcy najlepszego filmu',
			'lurokaDiscovery.cannes' => 'Cannes · Zdobywcy Złotej Palmy',
			'lurokaDiscovery.awardsNote' => 'Kolekcje nagród obejmują historię Oscara dla najlepszego filmu, zwycięzców dramatów/komedii Emmy oraz rozszerzoną selekcję nagród BAFTA/Cannes. Powtarzające się zwycięskie tytuły pojawiają się raz. Członkostwo korzysta z historii kategorii nagród i faktów Wikidanych. IMDb Listy 100 najlepszych filmów/programów zawierają migawki wykresów z września 2026 r. z mmdju/imdb-top250-api. Wyświetlane są tylko dopasowania z Twoich widocznych bibliotek online; wielkość zbioru uzależniona jest od dostępności biblioteki.',
			'lurokaDiscovery.attribution' => 'Publiczne listy popularności, metadane i oceny IMDb są dostarczane przez Cinemeta; jej listy Popularne nie są tygodniowymi wykresami oglądalności. W tym produkcie zastosowano TMDB API, ale nie jest on zatwierdzony ani certyfikowany przez TMDB. Opcjonalne trendy tygodniowe TMDb odzwierciedlają zainteresowanie TMDb, a nie dane liczbowe. Partytury zachowują swoje etykiety źródłowe.',
			'lurokaDiscovery.tmdbSettings' => 'Źródła odkryć',
			'lurokaDiscovery.setupDescription' => 'Odkrywanie kin działa natychmiast bez konta: popularne filmy i programy, oceny IMDb i zwycięzcy nagród. Opcjonalnie podłącz TMDb do cotygodniowych trendów za pomocą klucza API lub API tokena dostępu do odczytu z themoviedb.org/settings/api. Twoje dane uwierzytelniające są przechowywane na tym urządzeniu.',
			'lurokaDiscovery.apiKey' => 'TMDb API klucz / token dostępu do odczytu',
			'lurokaDiscovery.connect' => 'Podłącz TMDb',
			'lurokaDiscovery.connecting' => 'Łączę…',
			'lurokaDiscovery.connected' => 'TMDb podłączony · Włączone cotygodniowe trendy i nagrody',
			'lurokaDiscovery.builtInKeyNote' => 'Działa na wbudowanym współdzielonym kluczu TMDb Luroka. Dodaj poniżej swój własny darmowy klucz, aby uzyskać dedykowane limity stawek i pełną kontrolę.',
			'lurokaDiscovery.disconnect' => 'Odłącz TMDb',
			'lurokaDiscovery.invalidKey' => 'Nie można sprawdzić poprawności TMDb. Sprawdź swoje dane uwierzytelniające i połączenie internetowe.',
			'lurokaDiscovery.feedError' => 'Wykrywanie TMDb jest niedostępne. Spróbuj ponownie.',
			'lurokaDiscovery.allTitles' => 'Wszystkie tytuły',
			'lurokaDiscovery.available' => 'W Twojej bibliotece',
			'lurokaDiscovery.checking' => 'Sprawdzam biblioteki…',
			'lurokaDiscovery.availabilityUnknown' => 'Niektórych bibliotek nie można było sprawdzić. Spróbuj odświeżenia.',
			'lurokaDiscovery.noAvailable' => 'W zaznaczonych bibliotekach nie znaleziono pasujących tytułów.',
			'lurokaDiscovery.sourceInfo' => 'Cotygodniowe trendy i wybrani zdobywcy nagród · TMDb',
			'lurokaDiscovery.configure' => 'Ustawienia wykrywania',
			'lurokaDiscovery.filterOwned' => 'W moich bibliotekach',
			'lurokaDiscovery.statusRetry' => 'Nie udało się sprawdzić Seerr · Ponów',
			'app.title' => 'Luroka',
			'appIcon.title' => 'Ikona aplikacji',
			'appIcon.defaultIcon' => 'Domyślne',
			'appIcon.current' => 'Aktualna ikona',
			'appIcon.locked' => 'Korzyści dla kibica',
			'appIcon.lockedHint' => 'Alternatywne ikony to cecha wspierającego.',
			'appIcon.changeFailed' => 'Nie można zmienić ikony aplikacji',
			'appIcon.launcherHint' => 'Nowa ikona pojawi się na ekranie głównym po opuszczeniu Luroka.',
			'appIcon.tvLauncherHint' => 'Nowy baner pojawi się po opuszczeniu Luroka. Android TV może wyświetlać stary aż do ponownego uruchomienia telewizora.',
			'appIcon.names.midnight' => 'Północ',
			'appIcon.names.ember' => 'Żar',
			'appIcon.names.paper' => 'Papier',
			'appIcon.names.oled' => 'OLED-owe',
			'appIcon.names.line' => 'Linia',
			'appIcon.names.ocean' => 'Ocean',
			'appIcon.names.ultraviolet' => 'Ultrafiolet',
			'appIcon.names.matcha' => 'Matcha',
			'appIcon.names.sunset' => 'Zachód słońca',
			'appIcon.names.gold' => 'Złoto',
			'appIcon.names.titanium' => 'Tytan',
			'appIcon.names.glass' => 'Szkło',
			'appIcon.names.crt' => 'CRT',
			'appIcon.names.vhs' => 'VHS',
			'appIcon.names.synthwave' => 'Synthwave',
			'appIcon.names.pixel' => 'Piksel',
			'appIcon.names.neon' => 'Neon',
			'appIcon.names.sticker' => 'Naklejka',
			'appIcon.names.ticket' => 'Bilet',
			'appIcon.names.pop' => 'Pop',
			'appIcon.names.strata' => 'Warstwy',
			'appIcon.names.facet' => 'Aspekt',
			'appIcon.names.tilde' => 'Tylda',
			'auth.plexQrSignIn' => 'Zaloguj się do Plex kodem QR',
			'auth.setUpWithPhone' => 'Skonfiguruj za pomocą telefonu',
			'auth.loadingRestoredData' => 'Wczytywanie przywróconych profili i połączeń…',
			'auth.loadingRestoredDataFailed' => 'Nie udało się wczytać przywróconych danych. Spróbuj ponownie lub otwórz Lurokę ponownie.',
			'auth.connectTv' => 'Połącz telewizor',
			'auth.restoreEncryptedBackup' => 'Przywróć zaszyfrowaną kopię',
			'auth.restoreCloudBackup' => 'Przywróć kopię z chmury',
			'auth.saveEncryptedBackup' => 'Zapisz zaszyfrowaną kopię',
			'auth.backupSaved' => 'Kopia zapisana',
			'auth.createEncryptedBackup' => 'Utwórz zaszyfrowaną kopię',
			'auth.confirmBackupPassword' => 'Potwierdź hasło',
			'auth.enterBackupPassword' => 'Wprowadź hasło.',
			'auth.confirmBackupPasswordError' => 'Wprowadź hasło i je potwierdź.',
			'auth.restoreBackupAction' => 'Przywróć',
			'auth.backupCreateInstructions' => 'Zawiera profile, dane logowania do serwerów i lokalne dane oglądania. Przechowuj hasło w bezpiecznym miejscu; jest potrzebne do przywrócenia.',
			'auth.backupRestoreInstructions' => 'Wprowadź hasło lub kod odzyskiwania z chmury użyty do utworzenia kopii. Przywracanie wymaga pustej bazy profili.',
			'auth.backupCreateFailed' => 'Nie udało się utworzyć zaszyfrowanej kopii.',
			'auth.backupRestoreFailed' => 'Nie udało się przywrócić kopii. Sprawdź hasło i użyj pustej instalacji.',
			'auth.recoveryCodeStep' => 'Krok 2 z 3: Zapisz kod odzyskiwania',
			'auth.backupNotUploaded' => 'Jeszcze nie przesłano. Przed przywróceniem wykonaj krok 3 i poczekaj na potwierdzenie utworzenia kopii w chmurze.',
			'auth.recoveryCodeSavedContinue' => 'Kod został zapisany — dalej',
			'auth.recoveryCodeSaveFile' => 'Zapisz kod do pliku',
			'auth.recoveryCodeShowQr' => 'Pokaż kod QR',
			'auth.recoveryCodeHideQr' => 'Ukryj kod QR',
			'auth.recoveryCopied' => 'Kod odzyskiwania skopiowano. Zapisz go w prywatnym miejscu.',
			'auth.recoveryCopyFailed' => 'Nie udało się skopiować kodu odzyskiwania.',
			'auth.recoverySaveDialog' => 'Zapisz kod odzyskiwania w prywatnym miejscu',
			'auth.recoverySaved' => 'Kod odzyskiwania zapisano. Przechowuj plik w prywatnym miejscu.',
			'auth.recoverySaveFailed' => 'Nie udało się zapisać kodu odzyskiwania. Spróbuj go skopiować.',
			'auth.cloudRestoreApplyFailed' => 'Kopię pobrano, ale nie udało się jej przywrócić na tym urządzeniu. Spróbuj ponownie lub skontaktuj się z pomocą techniczną.',
			'auth.cloudBackupNotFound' => 'Nie znaleziono kopii w chmurze dla tego kodu. Na pierwotnym urządzeniu wykonaj krok 3 i poczekaj na potwierdzenie utworzenia kopii. Sprawdź, czy używasz kodu zapisanego dla tej kopii; mogła też wygasnąć lub zostać usunięta.',
			'auth.cloudBackupConnectionFailed' => 'Nie udało się połączyć z usługą kopii. Sprawdź połączenie internetowe i spróbuj ponownie.',
			'auth.cloudBackupInvalidFormat' => 'Nie udało się odczytać kodu odzyskiwania lub formatu kopii. Sprawdź cały kod i spróbuj ponownie.',
			'auth.cloudClockError' => 'Data wygaśnięcia nie pasuje do zegara urządzenia. Sprawdź automatyczną datę i godzinę i spróbuj ponownie.',
			'auth.cloudServiceResponseError' => 'Usługa kopii zwróciła nieprawidłową odpowiedź. Spróbuj później.',
			'auth.cloudCodeInvalid' => 'Kod odzyskiwania jest niepełny lub nieprawidłowy. Wpisz cały kod, łącznie z lrb1-.',
			'auth.cloudContentsInvalid' => 'Znaleziono kopię, ale ta wersja Luroka nie może jej odczytać.',
			'auth.recoveryQrPhoto' => 'Wybierz zdjęcie kodu QR kopii',
			'auth.recoverySent' => 'Kod wysłany. Sprawdź kopię na telewizorze.',
			'auth.recoveryUseBrowser' => 'Przywróć w tej przeglądarce',
			'auth.cloudReview' => 'Sprawdź kopię',
			'auth.cloudIncludesConnections' => 'Zawiera zapisane połączenia.',
			'auth.cloudEmptyTitle' => 'Przywróć na pustej instalacji',
			'auth.cloudEmptyBody' => 'Nie można połączyć kopii w chmurze z istniejącymi profilami ani połączeniami. Na pustej instalacji wybierz na ekranie powitalnym „Przywróć kopię z chmury” i wpisz kod odzyskiwania.',
			'auth.cloudServiceBusy' => 'Usługa kopii jest zajęta. Poczekaj chwilę i spróbuj ponownie.',
			'auth.cloudStepChoose' => 'Krok 1 z 3: Wybierz profile',
			'auth.cloudStepUpload' => 'Krok 3 z 3: Prześlij kopię',
			'auth.cloudUploadUncertainTitle' => 'Nieznany stan przesyłania',
			'auth.cloudUploadUncertain' => 'Nie udało się potwierdzić przesyłania. Mogło się ono zakończyć. Zachowaj kod odzyskiwania i ponów próbę na tym ekranie, aby sprawdzić tę samą kopię.',
			'auth.cloudUploadFailedTitle' => 'Kopia nie została przesłana',
			'auth.cloudUploadFailed' => 'Nie przesłano kopii. Sprawdź wybór i spróbuj ponownie.',
			'auth.cloudBackupOpenFailed' => 'Nie udało się otworzyć kopii. Sprawdź kod odzyskiwania i spróbuj ponownie.',
			'auth.cloudBackupSelectProfiles' => 'Wybierz profile do uwzględnienia. Kopia jest szyfrowana przed przesłaniem i dostępna przez 90 dni.',
			'auth.cloudBackupIncludeLogins' => 'Uwzględnij zapisane loginy do serwerów i integracji',
			'auth.cloudBackupLoginsWarning' => 'Obejmuje powiązane konta Plex i inne zapisane dane logowania, aby ułatwić ponowne połączenie. Każdy, kto ma kod odzyskiwania, może mieć możliwość ich użycia.',
			'auth.cloudBackupNoLogins' => 'Bez zapisanych danych logowania po przywróceniu trzeba ponownie połączyć serwery.',
			'auth.pairingHttpPhoneTitle' => 'Użyć HTTP dla tego serwera?',
			'auth.pairingHttpPhoneWarning' => 'Dane logowania do serwera i ruch multimedialny nie będą szyfrowane. Osoby w sieci mogą je odczytać. Zalecane jest HTTPS. Transfer Luroka pozostaje szyfrowany.',
			'auth.pairingHttpTvTitle' => 'Użyć nieszyfrowanego serwera?',
			'auth.pairingHttpTvWarning' => 'Telefon wybrał HTTP. Osoby w tej sieci mogą odczytać token dostępu telewizora i ruch multimedialny. Używaj tylko zaufanej sieci. Zalecane jest HTTPS.',
			'auth.pairingUseHttp' => 'Użyj HTTP',
			'auth.pairingTvTitle' => 'Połącz Jellyfin lub Emby za pomocą telefonu',
			'auth.pairingIntegrationTitle' => ({required Object name}) => 'Skonfiguruj ${name} za pomocą telefonu',
			'auth.pairingScanIntegration' => ({required Object section, required Object scan}) => 'Na telefonie otwórz ustawienia Luroka → ${section} → ${scan}. Kod wygaśnie za pięć minut.',
			'auth.pairingPhoneIntro' => 'Skonfiguruj serwer multimediów lub integrację bez wpisywania tekstu pilotem. Zeskanuj kod z telewizora i porównaj liczby.',
			'auth.pairingIntegrationHint' => 'Ustawienia są zaszyfrowane dla telewizora. Sprawdź je i dokończ konfigurację na telewizorze.',
			'auth.pairingFinishOnTv' => 'Wysłano połączenie. Dokończ konfigurację na telewizorze.',
			'auth.pairingUsernameOrEmail' => 'Nazwa użytkownika lub e-mail',
			'auth.pairingSeerrOptional' => 'Aby wysłać tylko adres URL, pozostaw oba pola logowania puste.',
			'auth.pairingIntegrationInvalid' => 'Sprawdź pola i spróbuj ponownie.',
			'auth.pairingSeerrHttpWarning' => 'Telewizor wyśle hasło Seerr przez nieszyfrowane połączenie. Kontynuuj tylko w zaufanej sieci.',
			'auth.pairingScanInvitation' => 'Zeskanuj telefonem. Zaproszenie wygasa za pięć minut.',
			'auth.pairingWaitForPhone' => 'Oczekiwanie na połączenie telefonu…',
			'auth.pairingComparePhone' => 'Porównaj ten kod z kodem na telefonie:',
			'auth.pairingConfirmOnPhone' => 'Jeśli kody są zgodne, potwierdź na telefonie.',
			'auth.pairingAdultOnly' => 'Parowanie jest dostępne tylko z profilu dorosłego.',
			'auth.pairingProfileChanged' => 'Dostęp do profilu uległ zmianie. Parowanie anulowano.',
			'auth.pairingServiceUnavailable' => 'Usługa parowania jest niedostępna. Spróbuj ponownie lub wpisz serwer ręcznie.',
			'auth.pairingExpired' => 'Parowanie wygasło lub zostało przerwane. Zacznij ponownie.',
			'auth.pairingVerifyFailed' => 'Nie udało się zweryfikować serwera i konta. Rozpocznij parowanie ponownie.',
			'auth.pairingScanOrPaste' => 'Zeskanuj kod telewizora lub wklej zaproszenie.',
			'auth.pairingScanTv' => 'Zeskanuj kod telewizora',
			'auth.pairingTvInvitation' => 'Zaproszenie z telewizora',
			'auth.pairingCheckTvCode' => ({required Object code}) => 'Sprawdź, czy telewizor pokazuje ten sam kod: ${code}',
			'auth.pairingCodesMatch' => 'Kody są zgodne',
			'auth.recoveryCodeLabel' => 'Kod odzyskiwania',
			'auth.recoveryCodeScan' => 'Zeskanuj kod odzyskiwania',
			'auth.pairingRecoveryInstructions' => 'Zeskanuj lub wklej zapisany kod odzyskiwania. Zostanie zaszyfrowany dla telewizora.',
			'auth.pairingSendTv' => 'Wyślij do telewizora',
			'auth.pairingServerLoginHint' => 'Zaloguj się do serwera. Hasło zostanie wysłane do tego serwera, a nie do Luroki.',
			'auth.recoveryCodeWarning' => 'Ten kod jest potrzebny do przywrócenia lub usunięcia kopii. Każdy, kto go posiada, może uzyskać dostęp do kopii. Jeśli go utracisz, Luroka nie może go odzyskać.',
			'auth.recoveryCodePrivateFile' => 'Kopiuj lub zapisuj kod tylko w prywatnym miejscu. Zapisany plik z kodem nie jest szyfrowany.',
			'auth.recoveryCodePhoneInstructions' => 'Przechowuj prywatną kopię kodu. Aby przywrócić dane na telefonie, otwórz przywracanie kopii z chmury w Luroce i wybierz skanowanie kodu odzyskiwania.',
			'auth.signInWithPlex' => 'Zaloguj się przez Plex',
			'auth.showQRCode' => 'Pokaż kod QR',
			'auth.authenticate' => 'Uwierzytelnij',
			'auth.authenticationTimeout' => 'Upłynął czas uwierzytelniania. Spróbuj ponownie.',
			'auth.scanQRToSignIn' => 'Zeskanuj ten kod QR, aby się zalogować',
			'auth.waitingForAuth' => 'Oczekiwanie na uwierzytelnienie...\nZaloguj się w przeglądarce.',
			'auth.useBrowser' => 'Użyj przeglądarki',
			'auth.or' => 'lub',
			'auth.connectToMediaBrowser' => ({required Object product}) => 'Połącz z ${product}',
			'auth.quickConnect' => 'Quick Connect',
			'auth.useQuickConnect' => 'Użyj Quick Connect',
			'auth.quickConnectInstructions' => 'Otwórz Quick Connect w Jellyfin i wpisz ten kod.',
			'auth.quickConnectWaiting' => 'Oczekiwanie na zatwierdzenie…',
			'auth.quickConnectCancel' => 'Anuluj',
			'auth.quickConnectExpired' => 'Quick Connect wygasł. Spróbuj ponownie.',
			'auth.localDataRecoveryRequired' => 'Luroka nie mogło bezpiecznie odzyskać lokalnych danych logowania ani oczekujących danych odtwarzania. Zaloguj się ponownie.',
			'auth.pinCheckRejected' => 'Sprawdzenie kodu PIN Plex zostało odrzucone',
			'common.cancel' => 'Anuluj',
			'common.save' => 'Zapisz',
			'common.close' => 'Zamknij',
			'common.clear' => 'Wyczyść',
			'common.reset' => 'Resetuj',
			'common.later' => 'Później',
			'common.submit' => 'Wyślij',
			'common.confirm' => 'Potwierdź',
			'common.retry' => 'Ponów',
			'common.logout' => 'Wyloguj',
			'common.unknown' => 'Nieznane',
			'common.refresh' => 'Odśwież',
			'common.yes' => 'Tak',
			'common.no' => 'Nie',
			'common.delete' => 'Usuń',
			'common.edit' => 'Edytuj',
			'common.shuffle' => 'Losowo',
			'common.addTo' => 'Dodaj do...',
			'common.createNew' => 'Utwórz',
			'common.connect' => 'Połącz',
			'common.disconnect' => 'Rozłącz',
			'common.play' => 'Odtwórz',
			'common.pause' => 'Pauza',
			'common.resume' => 'Wznów',
			'common.error' => 'Błąd',
			'common.search' => 'Szukaj',
			'common.home' => 'Start',
			'common.back' => 'Wstecz',
			'common.settings' => 'Ustawienia',
			'common.mute' => 'Wycisz',
			'common.ok' => 'OK',
			'common.off' => 'Wył.',
			'common.options' => 'Opcje',
			'common.seasonNumber' => ({required Object number}) => 'Sezon ${number}',
			'common.episodeNumberTitle' => ({required Object number, required Object title}) => 'Odcinek ${number} - ${title}',
			'common.chapterNumber' => ({required Object number}) => 'Rozdział ${number}',
			'common.reconnect' => 'Połącz ponownie',
			'common.viewAll' => 'Pokaż wszystko',
			'common.serversUnreachable' => 'Serwery nieosiągalne',
			'common.loading' => 'Ładowanie...',
			'common.fullscreen' => 'Pełny ekran',
			'common.exitFullscreen' => 'Wyjdź z pełnego ekranu',
			'common.ratingSource.critic' => 'Krytycy',
			'common.ratingSource.audience' => 'Widzowie',
			'common.ratingSource.imdb' => 'IMDb',
			'common.ratingSource.tmdb' => 'TMDB',
			'common.ratingSource.rottenTomatoes' => 'Rotten Tomatoes',
			'common.ratingSource.simkl' => 'Simkl',
			'common.ratingSource.mal' => 'MyAnimeList',
			'common.ratingSource.anilist' => 'AniList',
			'common.ratingSource.trakt' => 'Trakt',
			'common.ratingSource.rottenTomatoesCritic' => 'Krytycy Rotten Tomatoes',
			'common.ratingSource.rottenTomatoesAudience' => 'Widzowie Rotten Tomatoes',
			'common.ratingSource.metacritic' => 'Metacritic',
			'common.ratingSource.letterboxd' => 'Letterboxd',
			'common.notAvailable' => 'N/D',
			'common.url' => 'URL',
			'common.letterKeys' => 'ABC',
			'common.mediaKind.movie' => 'Film',
			'common.mediaKind.show' => 'Serial',
			'common.mediaKind.season' => 'Sezon',
			'common.mediaKind.episode' => 'Odcinek',
			'common.mediaKind.artist' => 'Wykonawca',
			'common.mediaKind.album' => 'Album',
			'common.mediaKind.track' => 'Utwór',
			'common.mediaKind.collection' => 'Kolekcja',
			'common.mediaKind.playlist' => 'Playlista',
			'common.mediaKind.clip' => 'Klip',
			'common.mediaKind.photo' => 'Zdjęcie',
			'common.mediaKind.folder' => 'Folder',
			'common.stay' => 'Zostań',
			'common.exitApp' => 'Wyjdź',
			'common.exitAppBody' => 'Czy na pewno chcesz wyjść z Luroka?',
			'tvHints.select' => 'Wybierz',
			'tvHints.browse' => 'Przeglądaj',
			'tvHints.back' => 'Powrót',
			'screens.licenses' => 'Licencje',
			'screens.switchProfile' => 'Zmień profil',
			'screens.subtitleStyling' => 'Styl napisów',
			'screens.mpvConfig' => 'mpv.conf',
			'screens.logs' => 'Logi',
			'mediaExtras.trailers' => 'Przyczepy',
			'mediaExtras.featurettes' => 'Artykuły',
			'mediaExtras.interviews' => 'Wywiady',
			'mediaExtras.deletedScenes' => 'Usunięte sceny',
			'mediaExtras.behindTheScenes' => 'Za kulisami',
			'mediaExtras.scenesAndClips' => 'Sceny i klipy',
			'mediaExtras.other' => 'Inne dodatki',
			'update.available' => 'Dostępna aktualizacja',
			'update.versionAvailable' => ({required Object version}) => 'Dostępna wersja ${version}',
			'update.currentVersion' => ({required Object version}) => 'Bieżąca: ${version}',
			'update.skipVersion' => 'Pomiń tę wersję',
			'update.viewRelease' => 'Zobacz wydanie',
			'update.latestVersion' => 'Masz najnowszą wersję',
			'update.checkFailed' => 'Nie udało się sprawdzić aktualizacji',
			'supporter.title' => 'Wsparcie Luroka',
			'supporter.intro' => 'Jednorazowy zakup wspierający rozwój Luroka i odblokowujący dodatki kosmetyczne:',
			'supporter.presetThemes' => 'Gotowe motywy',
			'supporter.presetThemesDescription' => 'Żar, lodowiec, las, śliwka i papier',
			'supporter.customTheme' => 'Motyw niestandardowy',
			'supporter.customThemeDescription' => 'Sam wybierz każdy kolor',
			'supporter.appIcons' => 'Ikony aplikacji',
			'supporter.appIconsDescription' => 'Wybierz alternatywną ikonę Luroka',
			'supporter.buy' => ({required Object price}) => 'Kup za ${price}',
			'supporter.loadingPrice' => 'Ładuję cenę...',
			'supporter.restore' => 'Przywróć zakupy',
			'supporter.pending' => 'Twój zakup oczekuje na płatność lub zatwierdzenie. Dodatki odblokowują się, gdy tylko sklep je ukończy.',
			'supporter.thankYouTitle' => 'Dziękujemy za wsparcie Luroka',
			'supporter.thankYouBody' => 'Twoje dodatki wspierające są odblokowane.',
			'supporter.tileSubtitle' => 'Odblokuj motywy i ikony aplikacji za pomocą jednorazowego zakupu',
			'supporter.tileSubtitleThemesOnly' => 'Odblokuj motywy za pomocą jednorazowego zakupu',
			'supporter.tileUnlocked' => 'Dziękuję za wsparcie',
			'supporter.errors.storeUnavailable' => 'Zakupy są niedostępne. Sprawdź, czy jesteś zalogowany w sklepie i czy zakupy są dozwolone na tym urządzeniu.',
			'supporter.errors.productNotFound' => 'Zakup Supportera nie jest obecnie dostępny w Twoim sklepie.',
			'supporter.errors.productQueryFailed' => 'Nie udało się wczytać ceny. Sprawdź połączenie i spróbuj ponownie.',
			'supporter.errors.purchaseFailed' => 'Zakup nie powiódł się. Spróbuj ponownie.',
			'supporter.errors.restoreFailed' => 'Nie udało się połączyć ze sklepem, aby przywrócić zakup. Spróbuj ponownie.',
			'supporter.errors.nothingToRestore' => 'Nie znaleziono zakupu wspierającego dla tego konta sklepu.',
			'settings.title' => 'Ustawienia',
			'settings.supportDeveloper' => 'Wesprzyj Luroka',
			'settings.supportDeveloperDescription' => 'Wspomóż rozwój darowizną na Liberapay',
			'settings.language' => 'Język',
			'settings.theme' => 'Motyw',
			'settings.appearance' => 'Wygląd',
			'settings.videoPlayback' => 'Odtwarzanie wideo',
			'settings.videoPlaybackDescription' => 'Skonfiguruj zachowanie odtwarzania',
			'settings.advanced' => 'Zaawansowane',
			'settings.episodePosterMode' => 'Styl plakatu odcinka',
			'settings.seriesPoster' => 'Plakat serialu',
			'settings.seasonPoster' => 'Plakat sezonu',
			'settings.episodeThumbnail' => 'Miniatura',
			'settings.homeHeroSize' => 'Rozmiar karuzeli',
			'settings.homeHeroSizeSmall' => 'Mały',
			'settings.homeHeroSizeMedium' => 'Średni',
			'settings.homeHeroSizeLarge' => 'Duży',
			'settings.secondsLabel' => 'Sekundy',
			'settings.minutesLabel' => 'Minuty',
			'settings.secondsShort' => 's',
			'settings.minutesShort' => 'm',
			'settings.durationHint' => ({required Object min, required Object max}) => 'Wprowadź czas (${min}-${max})',
			'settings.systemTheme' => 'Systemowy',
			'settings.lightTheme' => 'Szron',
			'settings.darkTheme' => 'Grafit',
			'settings.oledTheme' => 'OLED',
			'settings.libraryDensity' => 'Gęstość biblioteki',
			'settings.desktopTextSize' => 'Text size',
			'settings.displayScale' => 'Skalowanie',
			'settings.compact' => 'Kompaktowy',
			'settings.comfortable' => 'Wygodny',
			'settings.gridSpacing' => 'Odstępy siatki',
			'settings.gridSpacingTight' => 'Ciasny',
			'settings.gridSpacingNormal' => 'Normalny',
			'settings.gridSpacingSpacious' => 'Przestronny',
			'settings.tvCornerSpotlightBackdrop' => 'Tło wyróżnionej pozycji w rogu',
			'settings.tvCornerSpotlightBackdropDescription' => 'Wyświetlaj grafikę wyróżnionej pozycji w prawym górnym rogu zamiast na całym ekranie',
			'settings.viewMode' => 'Tryb widoku',
			'settings.gridView' => 'Siatka',
			'settings.listView' => 'Lista',
			'settings.continueWatchingAction' => 'Działanie w sekcji „Kontynuuj oglądanie”',
			'settings.continueWatchingPlay' => 'Odtwórz',
			'settings.continueWatchingDetails' => 'Otwórz szczegóły',
			'settings.episodeAction' => 'Akcja odcinka',
			'settings.episodePlay' => 'Odtwórz',
			'settings.episodeDetails' => 'Otwórz szczegóły',
			'settings.useGlobalHubs' => 'Użyj układu strony głównej',
			'settings.useGlobalHubsDescription' => 'Wyświetlaj ujednolicone sekcje ekranu głównego. W przeciwnym razie używaj rekomendacji bibliotek.',
			'settings.showServerNameOnHubs' => 'Pokaż nazwę serwera w sekcjach',
			'settings.showServerNameOnHubsDescription' => 'Zawsze pokazuj nazwy serwerów w tytułach sekcji.',
			'settings.groupLibrariesByServer' => 'Grupuj biblioteki według serwera',
			'settings.groupLibrariesByServerDescription' => 'Grupuj biblioteki paska bocznego pod każdym serwerem multimediów.',
			'settings.alwaysKeepSidebarOpen' => 'Zawsze utrzymuj panel boczny otwarty',
			'settings.alwaysKeepSidebarOpenDescription' => 'Panel boczny jest rozwinięty, a obszar treści dostosowuje się',
			'settings.showUnwatchedCount' => 'Pokaż liczbę nieobejrzanych',
			'settings.showUnwatchedCountDescription' => 'Wyświetl liczbę nieobejrzanych odcinków w serialach i sezonach',
			'settings.showWatchedIndicators' => 'Pokaż wskaźniki obejrzenia',
			'settings.showWatchedIndicatorsDescription' => 'Wyświetlaj znacznik na obejrzanych filmach, serialach i odcinkach',
			'settings.showEpisodeNumberOnCards' => 'Pokaż numer odcinka na kartach',
			'settings.showEpisodeNumberOnCardsDescription' => 'Pokazuj numer sezonu i odcinka na kartach odcinków',
			'settings.showSeasonPostersOnTabs' => 'Pokaż plakaty sezonów na zakładkach',
			'settings.showSeasonPostersOnTabsDescription' => 'Pokazuj plakat każdego sezonu nad jego zakładką',
			'settings.tvFullCardLayout' => 'Pełne karty TV',
			'settings.tvFullCardLayoutDescription' => 'Używaj kart TV tylko z obrazem i nałożonymi nazwiskami aktorów',
			'settings.focusGlow' => 'Poświata zaznaczenia',
			'settings.focusGlowDescription' => 'Wyświetlaj delikatną poświatę wokół zaznaczonej karty',
			'settings.visualEffects' => 'Efekty wizualne',
			'settings.visualEffectsAuto' => 'Automatycznie',
			'settings.visualEffectsAutoDescription' => 'Automatycznie ograniczaj efekty na urządzeniach o niższej wydajności',
			'settings.visualEffectsFull' => 'Pełne',
			'settings.visualEffectsReduced' => 'Ograniczone',
			'settings.visualEffectsReducedDescription' => 'Mniej animacji i grafiki o niższej rozdzielczości',
			'settings.hideSpoilers' => 'Ukryj spoilery nieobejrzanych odcinków',
			'settings.hideSpoilersDescription' => 'Rozmywaj miniatury i opisy nieobejrzanych odcinków',
			'settings.playerBackend' => 'Mechanizm odtwarzania',
			'settings.playerBackendDescription' => 'mpv odtwarza więcej formatów i udostępnia więcej funkcji — zalecane. ExoPlayer pomaga, jeśli odtwarzanie na tym urządzeniu nie powiedzie się lub zacina.',
			'settings.exoPlayer' => 'ExoPlayer',
			'settings.mpv' => 'mpv',
			'settings.hardwareDecoding' => 'Dekodowanie sprzętowe',
			'settings.hardwareDecodingDescription' => 'Użyj akceleracji sprzętowej, gdy dostępna',
			'settings.playbackBuffer' => 'Bufor odtwarzania',
			'settings.playbackBufferAuto' => 'Auto (zalecane)',
			'settings.playbackBufferLarge' => 'Duży',
			'settings.playbackBufferExtraLarge' => 'Bardzo duży',
			'settings.playbackBufferDescription' => 'Buforuje więcej w przypadku niestabilnych połączeń. Ograniczony również przez rozmiar bufora.',
			'settings.defaultQualityTitle' => 'Domyślna jakość',
			'settings.streamingQualityOriginalHint' => 'Odtwarza plik dokładnie w takiej postaci, w jakiej został zapisany — w najlepszej jakości i zużywa najwięcej przepustowości',
			'settings.cellularQualityTitle' => 'Domyślna jakość w sieci komórkowej',
			'settings.cellularQualitySameAsDefault' => 'Taka sama jak domyślna jakość',
			'settings.directPlayCoveredQuality' => 'Odtwarzaj mniejsze wideo w oryginalnej jakości',
			_ => null,
		} ?? switch (path) {
			'settings.directPlayCoveredQualityDescription' => 'Odtwarzaj bezpośrednio wideo mieszczące się już w limicie jakości zamiast je transkodować',
			'settings.videoCodecs' => 'Kodeki wideo',
			'settings.videoCodecsDescription' => 'Niezaznaczone kodeki są transkodowane przez serwer',
			'settings.videoCodecsAlwaysAccepted' => 'Zawsze akceptowany',
			'settings.musicQualityTitle' => 'Jakość muzyki',
			'settings.subtitleStyling' => 'Styl napisów',
			'settings.subtitleStylingDescription' => 'Dostosuj wygląd napisów',
			'settings.smallSkipDuration' => 'Krótki skok',
			'settings.largeSkipDuration' => 'Długi skok',
			'settings.rewindOnResume' => 'Przewiń przy wznowieniu',
			'settings.secondsUnit' => ({required Object seconds}) => '${seconds} sekund',
			'settings.defaultSleepTimer' => 'Domyślny wyłącznik czasowy',
			'settings.automaticPauseScreen' => 'Automatyczny ekran pauzy',
			'settings.pauseAdaptive' => 'Adaptacyjny',
			'settings.pauseMinimal' => 'Minimalistyczny',
			'settings.cinematicPauseScreen' => 'Filmowy ekran pauzy',
			'settings.cinematicPauseScreenDescription' => 'Pokazuj szczegóły tytułu po wstrzymaniu na telewizorze',
			'settings.minutesUnit' => ({required Object minutes}) => '${minutes} minut',
			'settings.rememberTrackSelections' => 'Zapamiętuj wybór ścieżek dla każdego serialu i filmu',
			'settings.rememberTrackSelectionsDescription' => 'Zapamiętuj wybór ścieżki dźwiękowej i napisów dla każdego tytułu',
			'settings.rememberTrackSelectionsBackendRule' => 'Plex zapisuje każdy wybór na serwerze dla danego pliku; Jellyfin dodatkowo włącza opcję „Zapamiętaj wybory” na koncie; Emby nie jest obsługiwany',
			'settings.followServerTrackSelections' => 'Używaj wyboru ścieżek z serwera dla każdego odcinka',
			'settings.followServerTrackSelectionsDescription' => 'Przy zmianie odcinka stosuj ścieżkę dźwiękową i napisy wybrane na serwerze zamiast przenosić bieżący wybór',
			'settings.resumeMusicOnLaunch' => 'Zapamiętaj sesję muzyczną',
			'settings.resumeMusicOnLaunchDescription' => 'Przy uruchomieniu aplikacji otwieraj ostatni utwór wstrzymany w miejscu, w którym przerwano',
			'settings.showChapterMarkersOnTimeline' => 'Pokaż znaczniki rozdziałów na pasku przewijania',
			'settings.showChapterMarkersOnTimelineDescription' => 'Podziel pasek przewijania na granicach rozdziałów',
			'settings.specialsOrdering' => 'Specjale w kolejności odcinków',
			'settings.specialsOrderingDescription' => 'Miejsce odcinków specjalnych w kolejności oglądania serialu',
			'settings.specialsOrderingServer' => 'Zgodnie z kolejnością serwera',
			'settings.specialsOrderingAirDate' => 'Przeplataj według daty emisji',
			'settings.specialsOrderingLast' => 'Po regularnych sezonach',
			'settings.clickVideoTogglesPlayback' => 'Kliknięcie wideo przełącza odtwarzanie/pauzę',
			'settings.clickVideoTogglesPlaybackDescription' => 'Kliknięcie wideo odtwarza/wstrzymuje zamiast pokazywać sterowanie.',
			'settings.videoPlayerControls' => 'Kontrolki odtwarzacza wideo',
			'settings.keyboardShortcuts' => 'Skróty klawiszowe',
			'settings.keyboardShortcutsDescription' => 'Dostosuj skróty klawiszowe',
			'settings.videoPlayerNavigation' => 'Nawigacja odtwarzacza wideo',
			'settings.videoPlayerNavigationDescription' => 'Użyj klawiszy strzałek do nawigacji kontrolkami odtwarzacza',
			'settings.watchTogetherRelay' => 'Serwer pośredniczący funkcji „Oglądaj razem”',
			'settings.watchTogetherRelayDescription' => 'Publiczne przekaźniki Open Watch Party, chyba że ustawisz własne',
			'settings.watchTogetherRelayHint' => 'https://moj-relay.przyklad.pl',
			'settings.watchTogetherRelayInvalid' => 'Wprowadź prawidłowy bazowy adres URL serwera pośredniczącego HTTP lub HTTPS.',
			'settings.crashReporting' => 'Raportowanie błędów',
			'settings.crashReportingDescription' => 'Wysyłaj raporty o błędach, aby pomóc ulepszyć aplikację',
			'settings.debugLogging' => 'Rejestrowanie diagnostyczne',
			'settings.debugLoggingDescription' => 'Włącz szczegółowe rejestrowanie, aby ułatwić rozwiązywanie problemów',
			'settings.viewLogs' => 'Pokaż logi',
			'settings.viewLogsDescription' => 'Pokaż logi aplikacji',
			'settings.clearImageCache' => 'Wyczyść pamięć podręczną obrazów',
			'settings.clearImageCacheDescription' => 'Wyczyść zapisane okładki i miniatury. Obrazy mogą ładować się wolniej, dopóki nie zostaną pobrane ponownie.',
			'settings.clearImageCacheSuccess' => 'Pamięć podręczna obrazów została wyczyszczona',
			'settings.resetSettings' => 'Zresetuj ustawienia',
			'settings.resetSettingsDescription' => 'Przywróć ustawienia domyślne. Tego nie można cofnąć.',
			'settings.resetSettingsSuccess' => 'Przywrócono ustawienia domyślne',
			'settings.backup' => 'Kopia zapasowa',
			'settings.exportSettings' => 'Eksportuj ustawienia',
			'settings.exportSettingsDescription' => 'Zapisz swoje preferencje do pliku',
			'settings.exportSettingsSuccess' => 'Ustawienia wyeksportowane',
			'settings.importSettings' => 'Importuj ustawienia',
			'settings.importSettingsDescription' => 'Przywróć preferencje z pliku',
			'settings.importSettingsConfirm' => 'Bieżące ustawienia zostaną zastąpione. Kontynuować?',
			'settings.importSettingsSuccess' => 'Ustawienia zaimportowane',
			'settings.importSettingsInvalidFile' => 'Ten plik nie jest prawidłowym eksportem Luroka',
			'settings.importSettingsNoUser' => 'Zaloguj się przed importem ustawień',
			'settings.shortcutsReset' => 'Skróty przywrócone do domyślnych',
			'settings.resetShortcutsConfirm' => 'Spowoduje to zastąpienie niestandardowych skrótów skrótami domyślnymi. Kontynuować?',
			'settings.about' => 'O aplikacji',
			'settings.aboutDescription' => 'Informacje o aplikacji i licencje',
			'settings.updates' => 'Aktualizacje',
			'settings.updateAvailable' => 'Dostępna aktualizacja',
			'settings.checkForUpdates' => 'Sprawdź aktualizacje',
			'settings.autoCheckUpdatesOnStartup' => 'Automatycznie sprawdzaj aktualizacje przy uruchomieniu',
			'settings.autoCheckUpdatesOnStartupDescription' => 'Powiadamiaj o dostępnej aktualizacji przy uruchomieniu',
			'settings.validationErrorEnterNumber' => 'Wprowadź prawidłową liczbę',
			'settings.validationErrorDuration' => ({required Object min, required Object max, required Object unit}) => 'Czas musi być między ${min} a ${max} ${unit}',
			'settings.shortcutAlreadyAssigned' => ({required Object action}) => 'Skrót jest już przypisany do ${action}',
			'settings.shortcutUpdated' => ({required Object action}) => 'Skrót zaktualizowany dla ${action}',
			'settings.saveFailed' => 'Nie udało się zapisać zmian. Spróbuj ponownie.',
			'settings.autoPlayAndSkip' => 'Auto-odtwarzanie i pomijanie',
			'settings.autoPlayNextEpisode' => 'Automatycznie odtwarzaj następny odcinek',
			'settings.autoPlayNextEpisodeDescription' => 'Automatycznie uruchamiaj następny odcinek, gdy bieżący się skończy',
			'settings.shuffleStartsFromBeginning' => 'Odtwarzanie losowe od początku',
			'settings.shuffleStartsFromBeginningDescription' => 'Rozpoczynaj każdy odcinek od początku przy odtwarzaniu losowym zamiast wznawiać',
			'settings.playNextCountdown' => 'Odliczanie do następnego odcinka',
			'settings.playNextCountdownImmediate' => 'Odtwarzaj natychmiast',
			'settings.skipIntroMode' => 'Pomijanie czołówki',
			'settings.skipIntroModeOffDescription' => 'Odtwarzaj czołówki normalnie, bez przycisku pomijania',
			'settings.skipIntroModeButtonDescription' => 'Pokazuj przycisk pomijania, gdy zaczyna się czołówka',
			'settings.skipIntroModeAutoDescription' => 'Pomijaj czołówki automatycznie po opóźnieniu poniżej',
			'settings.skipCreditsMode' => 'Pomijanie napisów końcowych',
			'settings.skipCreditsModeOffDescription' => 'Odtwarzaj napisy końcowe normalnie, bez przycisku pomijania',
			'settings.skipCreditsModeButtonDescription' => 'Pokazuj przycisk pomijania, gdy zaczynają się napisy końcowe',
			'settings.skipCreditsModeAutoDescription' => 'Pomijaj napisy końcowe automatycznie i odtwarzaj następny odcinek',
			'settings.skipMarkerModeOff' => 'Wył.',
			'settings.skipMarkerModeButton' => 'Pokaż przycisk',
			'settings.skipMarkerModeAuto' => 'Automatycznie',
			'settings.forceSkipMarkerFallback' => 'Wymuś znaczniki awaryjne',
			'settings.forceSkipMarkerFallbackDescription' => 'Używaj wzorców tytułów rozdziałów, nawet gdy Plex ma znaczniki',
			'settings.autoSkipDelay' => 'Opóźnienie automatycznego pomijania',
			'settings.autoSkipDelayDescription' => ({required Object seconds}) => 'Czekaj ${seconds} sekund przed automatycznym pominięciem',
			'settings.introPattern' => 'Wzorzec znacznika intro',
			'settings.introPatternDescription' => 'Wyrażenie regularne do rozpoznawania znaczników intro w tytułach rozdziałów',
			'settings.creditsPattern' => 'Wzorzec znacznika napisów końcowych',
			'settings.creditsPatternDescription' => 'Wyrażenie regularne do rozpoznawania znaczników napisów końcowych w tytułach rozdziałów',
			'settings.invalidRegex' => 'Nieprawidłowe wyrażenie regularne',
			'settings.regex' => 'Wyrażenie regularne',
			'settings.downloads' => 'Pobrania',
			'settings.downloadLocationDescription' => 'Wybierz miejsce przechowywania pobranych treści',
			'settings.downloadLocationDefault' => 'Domyślne (pamięć aplikacji)',
			'settings.downloadLocationCustom' => 'Niestandardowa lokalizacja',
			'settings.selectFolder' => 'Wybierz folder',
			'settings.resetToDefault' => 'Przywróć domyślne',
			'settings.currentPath' => ({required Object path}) => 'Bieżąca: ${path}',
			'settings.downloadLocationChanged' => 'Lokalizacja pobierania zmieniona',
			'settings.downloadLocationReset' => 'Lokalizacja pobierania przywrócona do domyślnej',
			'settings.downloadLocationInvalid' => 'Nie można zapisywać w wybranym folderze',
			'settings.downloadLocationPickerUnavailable' => 'Wybór folderu nie jest dostępny na tym urządzeniu',
			'settings.downloadOnWifiOnly' => 'Pobieraj tylko przez Wi-Fi',
			'settings.downloadOnWifiOnlyDescription' => 'Blokuj pobieranie na danych komórkowych',
			'settings.downloadWifiScope' => 'Dotyczy wszystkich profili i plików do pobrania na tym urządzeniu.',
			'settings.autoRemoveWatchedDownloads' => 'Automatycznie usuwaj obejrzane pobrania',
			'settings.autoRemoveWatchedDownloadsDescription' => 'Automatycznie usuwaj obejrzane pobrania',
			'settings.cellularDownloadBlocked' => 'Pobieranie przez sieć komórkową jest zablokowane. Użyj Wi-Fi lub zmień ustawienie.',
			'settings.maxVolume' => 'Maksymalna głośność',
			'settings.maxVolumeDescription' => 'Pozwól na wzmocnienie głośności powyżej 100% dla cichych multimediów',
			'settings.maxVolumePercent' => ({required Object percent}) => '${percent}%',
			'settings.discordRichPresence' => 'Aktywność Discord',
			'settings.discordRichPresenceDescription' => 'Pokaż, co oglądasz na Discordzie',
			'settings.services' => 'Usługi',
			'settings.servicesDescription' => 'Połącz Trakt, MyAnimeList, Seerr i inne',
			'settings.manageLibrariesDescription' => 'Zmieniaj kolejność i ukrywaj biblioteki',
			'settings.companionRemoteServer' => 'Serwer zdalnego sterowania',
			'settings.companionRemoteServerDescription' => 'Pozwól urządzeniom mobilnym w sieci sterować tą aplikacją',
			'settings.companionRemoteServerStartFailed' => 'Nie udało się uruchomić serwera zdalnego sterowania',
			'settings.companionRemoteServerStopFailed' => 'Nie udało się zatrzymać serwera zdalnego sterowania',
			'settings.autoPip' => 'Automatyczny obraz w obrazie',
			'settings.autoPipDescription' => 'Automatycznie włączaj tryb obrazu w obrazie po opuszczeniu aplikacji podczas odtwarzania',
			'settings.matchContentFrameRate' => 'Dopasuj częstotliwość klatek do treści',
			'settings.matchContentFrameRateDescription' => 'Dopasuj częstotliwość odświeżania ekranu do wideo',
			'settings.matchContentResolution' => 'Dopasuj do rozdzielczości materiału',
			'settings.matchContentResolutionDescription' => 'Przełącza ekran na natywną rozdzielczość wideo, aby skalowaniem zajął się telewizor. Menu i napisy są podczas odtwarzania również skalowane',
			'settings.matchRefreshRate' => 'Dopasuj częstotliwość odświeżania',
			'settings.matchRefreshRateDescription' => 'Dopasuj częstotliwość odświeżania w trybie pełnoekranowym',
			'settings.matchDynamicRange' => 'Dopasuj zakres dynamiki',
			'settings.matchDynamicRangeDescription' => 'Włącz HDR dla treści HDR, potem wróć do SDR',
			'settings.displaySwitchDelay' => 'Opóźnienie przełączania ekranu',
			'settings.tunneledPlayback' => 'Tunelowane odtwarzanie',
			'settings.tunneledPlaybackDescription' => 'Użyj tunelowania wideo. Wyłącz, jeśli HDR pokazuje czarny obraz lub ruch się zacina.',
			'settings.audioPassthrough' => 'Przekazywanie dźwięku',
			'settings.audioPassthroughDescription' => 'Przesyłaj dźwięk Dolby/DTS do amplitunera lub telewizora bez ponownego kodowania, zachowując dźwięk przestrzenny. Wyłącz tę opcję, jeśli nie słychać dźwięku.',
			'settings.audioPassthroughDescriptionApple' => 'Używaj natywnego dekodera Dolby firmy Apple dla Dolby Digital Plus, w tym Atmos. DTS i TrueHD nadal będą odtwarzane jako wielokanałowy dźwięk PCM. Wyłącz tę opcję, jeśli nie słychać dźwięku.',
			'settings.audioPassthroughDescriptionAppleSpatial' => 'Użyj natywnego dekodera Dolby firmy Apple dla Dolby Digital Plus, w tym Atmos. W systemach iOS, iPadOS i tvOS 26 lub nowszych TrueHD Atmos i DTS:X odtwarzają dźwięk przestrzenny. Inne ścieżki DTS i TrueHD są odtwarzane w formacie wielokanałowego PCM. Wyłącz, jeśli nie masz dźwięku.',
			'settings.audioPassthroughOverriddenByNormalization' => 'Wyłączone, gdy włączona jest normalizacja głośności',
			'settings.audioChannelLimit' => 'Kanały audio',
			'settings.audioChannelLimitDescription' => 'Miksuj dekodowany dźwięk dla głośników, słuchawek lub konfiguracji HDMI, które nie mogą odtwarzać każdego kanału',
			'settings.audioChannelLimitOriginal' => 'Oryginał',
			'settings.audioChannelLimitOriginalDescription' => 'Odtwórz każdy kanał w ścieżce',
			'settings.audioChannelLimitSurround51' => 'Do 5.1',
			'settings.audioChannelLimitSurround51Description' => 'Zmiksuj 7.1 do 5.1 dla telewizorów i odbiorników, które pobierają tylko 5.1 PCM. Przejście pozostaje niezmienione.',
			'settings.audioChannelLimitStereo' => 'Stereofoniczne',
			'settings.audioChannelLimitStereoDescription' => 'Miksuj do dwóch kanałów dla głośników stereo lub słuchawek. Wyłącza przekazywanie.',
			'settings.downmixCenterBoost' => 'Wzmocnienie kanału centralnego',
			'settings.downmixCenterBoostValue' => ({required Object db}) => '${db} dB',
			'settings.downmixCenterBoostLabel' => 'Wzmocnienie (dB)',
			'settings.downmixCenterBoostShort' => 'dB',
			'settings.audioDownmixNormalize' => 'Normalizacja głośności przy miksowaniu',
			'settings.audioDownmixNormalizeDescription' => 'Obniża miks, aby zapobiec przesterowaniu. Wyłącz, aby zachować oryginalną głośność (głośne sceny mogą być zniekształcone).',
			'settings.dvConversionMode' => 'Konwersja Dolby Vision',
			'settings.dvConversionModeDescription' => 'Wybierz, jak mają być obsługiwane pliki Dolby Vision Profile 7.',
			'settings.dvConversionAuto' => 'Automatycznie',
			'settings.dvConversionNative' => 'Natywnie / wyłączone',
			'settings.dvConversionDv81' => 'P7 → P8.1',
			'settings.dvConversionHevcStrip' => 'P7 → HEVC',
			'settings.dvConversionAutoDescription' => 'Wykrywaj możliwości urządzenia i stosuj standardowy mechanizm awaryjny',
			'settings.dvConversionNativeDescription' => 'Wymuś natywne DV7 i wyłącz ponowną próbę konwersji DV',
			'settings.dvConversionDv81Description' => 'Wymuś wbudowaną konwersję RPU do profilu Dolby Vision 8.1',
			'settings.dvConversionHevcStripDescription' => 'Usuń warstwy Dolby Vision RPU/EL i przedstaw zwykłe HEVC',
			'settings.disableDolbyVision' => 'Wyłącz Dolby Vision',
			'settings.disableDolbyVisionDescription' => 'Odtwarzaj warstwę HDR10 lub HLG pliku zamiast Dolby Vision, jeśli jest dostępna',
			'settings.hdrSdrConversion' => 'Konwersja HDR do SDR',
			'settings.hdrSdrConversionDescription' => 'Wybierz, co konwertuje wideo HDR, gdy wyświetlacz nie obsługuje HDR.',
			'settings.hdrSdrConversionAuto' => 'Automatycznie',
			'settings.hdrSdrConversionAutoDescription' => 'Urządzenie na Androidzie 9 i nowszym, odtwarzacz na starszych wersjach',
			'settings.hdrSdrConversionDevice' => 'Urządzenie',
			'settings.hdrSdrConversionDeviceDescription' => 'Konwersję wykonuje sprzęt wideo urządzenia. Najszybciej, ale kolory zależą od urządzenia',
			'settings.hdrSdrConversionPlayer' => 'Odtwarzacz',
			'settings.hdrSdrConversionPlayerDescription' => 'Konwersję wykonuje odtwarzacz. Spójne kolory, ale 4K może się zacinać na słabszych przystawkach TV',
			'settings.deinterlace' => 'Usuwanie przeplotu',
			'settings.deinterlaceDescription' => 'Usuwa artefakty grzebienia z wideo z przeplotem (tylko odtwarzacz mpv)',
			'settings.deinterlaceOff' => 'Wyłączony',
			'settings.deinterlaceOffDescription' => 'Pokaż wideo z przeplotem podczas dekodowania',
			'settings.deinterlaceVideo' => 'Wideo',
			'settings.deinterlaceVideoDescription' => 'Zamień każde pole w pełną klatkę. Do filmów nakręconych dla telewizji, np. wydarzeń sportowych, wiadomości i koncertów',
			'settings.deinterlaceFilm' => 'Film',
			'settings.deinterlaceFilmDescription' => 'Przywracanie oryginalnych klatek filmów i animacji z szybkością 29,97 kl./s, typową dla płyt DVD w systemie NTSC. Film nagrany dla zacinania się telewizora. Telewizja na żywo wykorzystuje wideo',
			'settings.requireProfileSelectionOnOpen' => 'Pytaj o profil przy otwarciu aplikacji',
			'settings.requireProfileSelectionOnOpenDescription' => 'Pokaż wybór profilu za każdym razem, gdy aplikacja jest otwierana',
			'settings.forceTvMode' => 'Wymuś tryb TV',
			'settings.forceTvModeKeepTitle' => 'Zachować układ telewizora?',
			'settings.forceTvModeKeepBody' => ({required Object seconds}) => 'Układ telewizora jest przystosowany do pilotów. Powrót do normalnego układu w ${seconds} s.',
			'settings.forceTvModeKeepConfirm' => 'Zachowaj układ telewizora',
			'settings.forceTvModeReverted' => 'Przywrócono układ telewizora',
			'settings.forceTvModeDescription' => 'Wymuś układ telewizyjny na urządzeniach, które nie wykrywają go automatycznie. Wymaga ponownego uruchomienia.',
			'settings.classicDesktopLayout' => 'Klasyczny układ pulpitu',
			'settings.classicDesktopLayoutDescription' => 'Użyj układu pulpitu z nawigacją boczną zamiast układu TV',
			'settings.startInFullscreen' => 'Uruchom na pełnym ekranie',
			'settings.startInFullscreenDescription' => 'Otwiera Luroka w trybie pełnoekranowym przy uruchomieniu',
			'settings.exitFullscreenOnPlayerClose' => 'Wyjdź z pełnego ekranu przy zamykaniu odtwarzacza',
			'settings.exitFullscreenOnPlayerCloseDescription' => 'Automatycznie wychodzi z trybu pełnoekranowego po zamknięciu odtwarzacza wideo',
			'settings.autoHidePerformanceOverlay' => 'Automatycznie ukrywaj nakładkę wydajności',
			'settings.autoHidePerformanceOverlayDescription' => 'Wygaszaj nakładkę wydajności wraz z kontrolkami odtwarzania',
			'settings.showNavBarLabels' => 'Pokaż etykiety paska nawigacji',
			'settings.showNavBarLabelsDescription' => 'Wyświetl tekstowe etykiety pod ikonami paska nawigacji',
			'settings.startupSection' => 'Sekcja startowa',
			'settings.showExploreTab' => 'Pokaż kartę Odkryj',
			'settings.showExploreTabDescription' => 'Wyświetlaj kartę Odkryj z treściami z Plex Discover i połączonych serwisów śledzących',
			'settings.liveTvDefaultFavorites' => 'Domyślnie ulubione kanały',
			'settings.liveTvDefaultFavoritesDescription' => 'Pokaż tylko ulubione kanały po otwarciu telewizji na żywo',
			'settings.general' => 'Ogólne',
			'settings.generalDescription' => 'Język, uruchamianie i zachowanie okna',
			'settings.languageAndRegion' => 'Język i region',
			'settings.startup' => 'Uruchamianie',
			'settings.display' => 'Ekran',
			'settings.libraryAndCards' => 'Biblioteka i karty',
			'settings.homeScreen' => 'Ekran główny',
			'settings.navigation' => 'Nawigacja',
			'settings.window' => 'Okno',
			'settings.liveTv' => 'TV na żywo',
			'settings.player' => 'Odtwarzacz',
			'settings.videoAndDisplay' => 'Wideo i ekran',
			'settings.audio' => 'Audio',
			'settings.quality' => 'Jakość',
			'settings.subtitles' => 'Napisy',
			'settings.seekAndTiming' => 'Przewijanie i czas',
			'settings.behavior' => 'Zachowanie',
			'settings.gestures' => 'Gesty',
			'settings.gestureBrightnessSwipe' => 'Zmiana jasności przesunięciem',
			'settings.gestureBrightnessSwipeDescription' => 'Przesuwaj palcem w górę lub w dół na lewej krawędzi, aby regulować jasność',
			'settings.gestureVolumeSwipe' => 'Zmiana głośności przesunięciem',
			'settings.gestureVolumeSwipeDescription' => 'Przesuwaj palcem w górę lub w dół na prawej krawędzi, aby regulować głośność',
			'settings.gesturePinchToZoom' => 'Powiększanie ściskaniem',
			'settings.gesturePinchToZoomDescription' => 'Ściśnij wideo palcami, aby powiększyć lub pomniejszyć',
			'settings.rememberBrightnessLevel' => 'Zapamiętaj poziom jasności',
			'settings.rememberBrightnessLevelDescription' => 'Rozpoczynaj odtwarzanie z jasnością ustawioną ostatnim przesunięciem',
			'settings.controls' => 'Sterowanie',
			'settings.rememberPlayerChanges' => 'Zapamiętuj zmiany odtwarzacza',
			'settings.rememberPlayerChangesDescription' => 'Miejsce zapisywania i ponownego stosowania zmian dokonanych podczas odtwarzania',
			'settings.scopePlaybackSpeed' => 'Prędkość odtwarzania',
			'settings.scopeShaderPreset' => 'Ustawienie shadera',
			'settings.scopeAspectRatio' => 'Proporcje obrazu',
			'settings.scopeSyncOffsets' => 'Synchronizacja dźwięku i napisów',
			'settings.playerScopeOff' => 'Nie zapisuj',
			'settings.playerScopeGlobal' => 'Wszędzie',
			'settings.playerScopeLibrary' => 'Na bibliotekę',
			'settings.playerScopeTitle' => 'Na serial lub film',
			'settings.exportDialogTitle' => 'Eksport ustawień Luroka',
			'settings.velvetHourTheme' => 'Aksamitna godzina',
			'settings.backdropBrightness' => 'Jasność tła',
			'settings.showEarlyNextEpisode' => 'Pokaż następny odcinek przed końcem odtwarzania',
			'settings.backdropBrightnessDescription' => 'Dostosuj przyciemnienie grafiki na ekranie głównym i stronach tytułów. Domyślnie: 100%.',
			'settings.showEarlyNextEpisodeDescription' => 'Pokazuj następny odcinek podczas napisów końcowych lub w ostatnich 30 sekundach.',
			'themeEditor.builtIn' => 'Wbudowany',
			'themeEditor.presets' => 'Ustawienia wstępne',
			'themeEditor.custom' => 'Niestandardowe',
			'themeEditor.customEmpty' => 'Jeszcze nie utworzono',
			'themeEditor.editCustom' => 'Edytuj niestandardowy motyw',
			'themeEditor.editCustomDescription' => 'Sam wybierz każdy kolor',
			'themeEditor.locked' => 'Odblokuj ze Wsparciem',
			'themeEditor.savedLocked' => 'Zapisano — odblokowuje się wraz ze Wsparciem',
			'themeEditor.title' => 'Motyw niestandardowy',
			'themeEditor.startFrom' => 'Zacznij od',
			'themeEditor.startFromDescription' => 'Skopiuj wszystkie kolory z innego motywu',
			'themeEditor.colors' => 'Kolory',
			'themeEditor.preview' => 'Podgląd',
			'themeEditor.slots.bg' => 'Tło',
			'themeEditor.slots.surface' => 'Powierzchnia',
			'themeEditor.slots.outline' => 'Zarys',
			'themeEditor.slots.text' => 'Tekst',
			'themeEditor.slots.textMuted' => 'Tekst wtórny',
			'themeEditor.slots.accent' => 'Akcent',
			'themeEditor.opacity' => 'Nieprzezroczystość',
			'themeEditor.hexHint' => '#RRGGBB lub #AARRGGBB',
			'themeEditor.fromOtherThemes' => 'Z innych tematów',
			'themeEditor.swatchLabel' => ({required Object theme, required Object color}) => '${theme} ${color}',
			'themeEditor.contrast.textOnBg' => 'Tekst na tle',
			'themeEditor.contrast.textOnSurface' => 'Tekst na powierzchni',
			'themeEditor.contrast.textMutedOnBg' => 'Tekst dodatkowy w tle',
			'themeEditor.contrast.textMutedOnSurface' => 'Tekst wtórny na powierzchni',
			'themeEditor.contrast.accentOnBg' => 'Akcent na tle',
			'themeEditor.contrast.accentOnSurface' => 'Akcent na powierzchni',
			'themeEditor.contrast.labelOnAccent' => 'Etykieta na guziki w akcencie',
			'themeEditor.lowContrast' => ({required Object pair, required Object ratio, required Object minimum}) => '${pair}: ${ratio}:1, poniżej zalecanego ${minimum}:1',
			'themeEditor.discardTitle' => 'Odrzucić zmiany?',
			'themeEditor.discardMessage' => 'Niezapisane zmiany kolorów zostaną utracone.',
			'themeEditor.discard' => 'Odrzuć',
			'themeEditor.previewCardTitle' => ({required Object number}) => 'Odcinek ${number}',
			'themeEditor.previewCardSubtitle' => ({required Object minutes}) => '${minutes} pozostała min',
			'themeEditor.previewSwitch' => 'Autoodtwarzanie',
			'themeEditor.previewMutedText' => 'Tekst drugorzędny brzmi tak',
			'seriesBrowser.oneEpisode' => '1 odcinek',
			'seriesBrowser.watchedCount' => ({required Object count}) => '${count} oglądał',
			'seriesBrowser.episodeCount' => ({required Object count}) => 'Odcinki ${count}',
			'seriesBrowser.episodesFor' => ({required Object season}) => '${season} · Odcinki',
			'seriesBrowser.enterHint' => 'Wybierz: sezon otwarty · ↓: odcinki',
			'titlePage.genre' => 'Gatunek',
			'titlePage.remaining' => ({required Object time}) => 'Pozostało ${time}',
			'titlePage.continueEpisode' => ({required Object season, required Object episode}) => 'Kontynuuj S${season} E${episode}',
			'titlePage.watchlist' => 'Lista obserwowanych',
			'titlePage.more' => 'Więcej',
			'tvMenus.appearanceDescription' => 'Motyw, marginesy ekranu i plakaty',
			'lurokaPlayer.title' => 'Ustawienia gracza',
			'lurokaPlayer.watch' => 'Oglądaj',
			'lurokaPlayer.watchDescription' => 'Ustaw tempo, uspokój się i zdecyduj, co będzie dalej odtwarzane.',
			'lurokaPlayer.picture' => 'Ustawienia obrazu',
			'lurokaPlayer.pictureDescription' => 'Zoom, HDR i przetwarzanie wideo',
			'lurokaPlayer.sound' => 'Dźwięk i napisy',
			'lurokaPlayer.audioSettings' => 'Ustawienia dźwięku',
			'lurokaPlayer.soundDescription' => 'Czas, głośność i wyjście audio',
			'lurokaPlayer.chooseTracks' => 'Wybierz języki i ścieżki napisów',
			'lurokaPlayer.tools' => 'Zaawansowane',
			'lurokaPlayer.toolsDescription' => 'Informacje o odtwarzaniu i diagnostyka',
			'lurokaPlayer.preferences' => 'Preferencje odtwarzania',
			'lurokaPlayer.preferencesDescription' => 'Twoje kino, Twoje ustawienia domyślne. Zacznij od dźwięku i napisów, a następnie dostosuj transmisję strumieniową i ekran.',
			'lurokaPlayer.streamPreferences' => 'Jakość transmisji',
			'lurokaPlayer.displayPreferences' => 'Wyświetlacz',
			'lurokaPlayer.enginePreferences' => 'Zaawansowane opcje gracza',
			'lurokaPlayer.seekPreferences' => 'Szukam',
			'lurokaPlayer.watchPreferences' => 'Automatyczne odtwarzanie i pomijanie',
			'lurokaPlayer.rememberPreferences' => 'Zapamiętaj preferencje',
			'lurokaSettings.quickSetup' => 'Szybka konfiguracja',
			'lurokaSettings.quickSetupDescription' => 'Zacznij od najważniejszych rzeczy: płynniejszego przeglądania telewizji, wygodnego dopasowania ekranu, układu strony głównej i preferencji odtwarzania.',
			'lurokaSettings.experience' => 'Twoje doświadczenie',
			'lurokaSettings.experienceDescription' => 'Spraw, aby Luroka czuł się dobrze: wygląd, języki, odtwarzanie, biblioteki i czas wyświetlania.',
			'lurokaSettings.remoteHint' => '↑ ↓ Przeglądaj kategorie · → / Wybierz Otwórz opcje · ← Powrót do kategorii',
			'playerChrome.browse' => 'Rozdziały i kolejka',
			'playerChrome.backToPlayback' => 'Powrót do odtwarzania',
			'playerChrome.nowPlaying' => 'TERAZ GRA',
			'playerChrome.options' => 'OPCJE GRACZA',
			'tvLayout.screenMargins' => 'Marginesy ekranu telewizora',
			'tvLayout.screenMarginsDescription' => 'Zmniejsz krawędzie aplikacji, jeśli telewizor odcina część obrazu',
			'tvLayout.screenMarginsDefault' => '0% (domyślnie)',
			'studios.exploreStudio' => ({required Object name}) => 'Odkryj ${name}',
			'studios.browseStudio' => 'Przeglądaj studio',
			'studios.checkingCopies' => 'Sprawdzanie innych bibliotek… W dowolnym momencie możesz wybrać znaną kopię.',
			'studios.incompleteCopies' => 'Niektórych bibliotek nie można było sprawdzić. Wybierz znaną kopię lub anuluj i spróbuj ponownie.',
			'studios.partialFavorites' => 'Nie udało się załadować niektórych ulubionych. Wybierz opcję Odśwież, aby spróbować ponownie.',
			'studios.copyLookupFailedTitle' => 'Nie można sprawdzić wszystkich kopii',
			'studios.copyLookupFailedMessage' => 'Niektóre biblioteki nie udzieliły odpowiedzi. Możesz otworzyć jedną z już znalezionych kopii lub anulować i spróbować ponownie.',
			'studios.openKnownCopies' => 'Pokaż znane kopie',
			'studios.browseAll' => 'Przeglądaj wszystko',
			'studios.titleCount' => ({required Object count}) => 'Tytuły ${count}',
			'studios.topRated' => 'Najwyżej oceniane',
			'studios.mostWatched' => 'Najczęściej oglądane w Twojej bibliotece',
			'studios.collection' => 'KOLEKCJA STUDIO',
			'studios.loadedTitles' => ({required Object count}) => 'Załadowano tytuły ${count}',
			'studios.sort' => 'Sortuj tytuły',
			'studios.sortTitleAscending' => 'Tytuł A–Z',
			'studios.sortTitleDescending' => 'Tytuł Z–A',
			'studios.sortNewest' => 'Najnowsze wydanie',
			'studios.sortOldest' => 'Najstarsze wydanie',
			'studios.sortAdded' => 'Niedawno dodane',
			'studios.sortEpisodeAdded' => 'Niedawno dodany odcinek',
			'studios.sortRating' => 'Najwyżej oceniane',
			'studios.title' => 'Przeglądaj według Studio',
			'studios.all' => 'Wszystko',
			'studios.movies' => 'Filmy',
			'studios.shows' => 'Programy telewizyjne',
			'studios.loadMore' => 'Załaduj więcej tytułów',
			'studios.empty' => 'Brak pasujących tytułów w aktualnie widocznych bibliotekach.',
			'studios.retry' => 'Nie można załadować więcej tytułów — wybierz, aby spróbować ponownie',
			'studios.description' => 'Przeglądaj filmy i programy z tego studia w swoich bibliotekach.',
			'dashboard.previousFeature' => 'Poprzedni polecany tytuł',
			'dashboard.nextFeature' => 'Następny polecany tytuł',
			'dashboard.cinemaHome' => 'DOM',
			'dashboard.episodeFallback' => 'Odcinek telewizyjny',
			'dashboard.timeLeft' => ({required Object minutes}) => 'Pozostało ${minutes} min',
			'dashboard.timeLeftHours' => ({required Object hours, required Object minutes}) => 'Pozostało ${hours} godz. i ${minutes} min',
			'dashboard.spoilerHidden' => 'Szczegóły odcinka ukryte według preferencji spoilera.',
			'dashboard.synopsisUnavailable' => 'Otwórz Szczegóły, aby zobaczyć więcej na temat tego tytułu.',
			'dashboard.yourSpace' => 'TWOJA PRZESTRZEŃ',
			'dashboard.title' => 'Twoje kino.',
			'dashboard.subtitle' => 'Wybierz historię lub znajdź następną.',
			'dashboard.featured' => 'LUROKA POLECA',
			'dashboard.jumpBackIn' => 'Kontynuuj oglądanie',
			'dashboard.episodeLabel' => ({required Object season, required Object episode}) => 'S${season} · E${episode}',
			'dashboard.anotherPick' => 'Kolejny wybór',
			'dashboard.exploreSeries' => 'Poznaj serię',
			'dashboard.showFeatured' => 'Polecane na stronie głównej',
			'dashboard.showFeaturedDescription' => 'Wyświetl polecane filmy i programy w górnej części strony głównej.',
			'lurokaCatalog.aboutPerson' => 'W centrum uwagi',
			'lurokaCatalog.biographyUnavailable' => 'Biografia nie jest dostępna na tym serwerze.',
			'lurokaCatalog.filmography' => 'Filmy i programy w Twoich bibliotekach',
			'lurokaCatalog.recommended' => 'Odkryj',
			'lurokaCatalog.browse' => 'Wszystkie tytuły',
			'lurokaCatalog.collections' => 'Kolekcje',
			'lurokaCatalog.browseHint' => 'Przeglądaj swój katalog. Kształtuj wybór za pomocą filtrów i sortowania.',
			'lurokaCatalog.recommendedHint' => 'Znajdź swoją następną historię',
			'lurokaCatalog.details' => 'Za historią',
			'referenceDetails.oneEpisodeLeft' => 'Pozostał 1 odcinek',
			'referenceDetails.playAll' => 'Odtwórz wszystko',
			'referenceDetails.present' => 'Obecny',
			'referenceDetails.continuing' => 'Kontynuacja',
			'referenceDetails.upNext' => 'Następny',
			'referenceDetails.episodesLeft' => ({required Object count}) => 'Pozostały odcinki ${count}',
			'lurokaThemes.patina' => 'Patyna',
			'lurokaThemes.afterimage' => 'Powidok',
			'lurokaThemes.letterpress' => 'Druk typograficzny',
			'lurokaThemes.title' => 'Palety kinowe Luroka',
			'lurokaThemes.coral' => 'Koral',
			'lurokaThemes.ocean' => 'Ocean',
			'lurokaThemes.jade' => 'Jadeit',
			'lurokaThemes.amethyst' => 'Ametyst',
			'lurokaThemes.silverScreen' => 'Srebrny ekran',
			'lurokaThemes.blackCherry' => 'Czarna czereśnia',
			'lurokaThemes.darkThemes' => 'Po zmroku',
			'lurokaThemes.lightThemes' => 'Światło dzienne',
			'lurokaThemes.moreThemes' => 'Więcej tematów',
			'lurokaThemes.moreThemesDescription' => 'Przeglądaj dodatkowe palety i niestandardowe kolory',
			'lurokaThemes.obsidian' => 'Obsydian',
			'lurokaThemes.nocturne' => 'Nokturn',
			'lurokaThemes.burgundy' => 'Burgund',
			'lurokaThemes.slate' => 'Łupek',
			'lurokaThemes.espresso' => 'Espresso',
			'lurokaThemes.pearl' => 'Perła',
			'lurokaThemes.linen' => 'Len',
			'lurokaThemes.sunrise' => 'Wschód słońca',
			'lurokaThemes.coastal' => 'Wybrzeże',
			'lurokaThemes.latte' => 'Latte',
			'lurokaThemes.sage' => 'Szałwia',
			'lurokaThemes.lavender' => 'Lawenda',
			'customPerformance.title' => 'Wydajność i efekty',
			'customPerformance.fireStickMode' => 'Tryb urządzenia o niskim poborze mocy',
			'customPerformance.description' => 'Używaj ograniczonych efektów, statycznego tła, grafiki ograniczonej do 720p i pamięci podręcznej obrazów o wielkości 40 MiB. Po włączeniu zastępuje efekty wizualne; wyłączenie tej opcji przywraca preferencje dotyczące efektów wizualnych.',
			'customPerformance.detailsTitle' => 'Szczegóły wydajności',
			'customPerformance.details' => 'Aktywne efekty, limit pamięci podręcznej obrazów i pomiary wydajności przeglądania',
			'customPerformance.effectsTier' => 'Poziom aktywnych efektów',
			'customPerformance.imageCache' => 'Limit pamięci podręcznej obrazów',
			'customPerformance.measurement' => 'Przeglądanie pomiaru',
			'customPerformance.measureInstructions' => 'Rozpocznij 20-sekundową próbkę, wróć do ekranu głównego i przeglądaj za pomocą pilota. Wróć tutaj, aby zobaczyć wyniki. Aby porównać, powtórz te same czynności przy włączonym i wyłączonym trybie. Mierzy działanie interfejsu Flutter UI, a nie wydajność dekodera wideo.',
			'customPerformance.startSample' => 'Rozpocznij próbkę 20-sekundową',
			'customPerformance.stopSample' => 'Zakończ teraz próbkę',
			'customPerformance.sampling' => 'Próbkowanie — wróć do strony głównej i przeglądaj. Wyniki zostaną zapisane tutaj.',
			'customPerformance.frames' => 'Próbki klatek',
			'customPerformance.slowFrames' => 'Ramki przekraczające budżet',
			'customPerformance.buildP95' => 'Czas tworzenia interfejsu użytkownika (95. percentyl)',
			'customPerformance.rasterP95' => 'Czas rastrowy (95. percentyl)',
			'customPerformance.frameBudget' => 'Budżet na klatkę',
			'customPerformance.processMemory' => 'Pamięć procesu aplikacji na końcu próbki',
			'customPerformance.noFrames' => 'Nie przechwycono żadnych wyrenderowanych klatek. Rozpocznij kolejną próbkę i przeglądaj aplikację.',
			'homeLayout.upcomingRestoreHint' => 'Serial możesz później przywrócić w ustawieniach ekranu głównego.',
			'homeLayout.hideUpcoming' => 'Ukryj w nadchodzących odcinkach',
			'homeLayout.hiddenUpcoming' => 'Seriale ukryte w nadchodzących odcinkach',
			'homeLayout.noHiddenUpcoming' => 'Brak ukrytych seriali',
			'homeLayout.manageStudios' => 'Wybierz i zamów studia',
			'homeLayout.manageStudiosDescription' => 'Wybierz, które studia mają się pojawiać w tym profilu i zorganizuj ich zamówienie.',
			'homeLayout.studioUnavailable' => 'Na stronie głównej pojawiają się tylko studia znalezione w wybranych bibliotekach.',
			'homeLayout.showAllStudios' => 'Pokaż wszystkie studia',
			'homeLayout.hideAllStudios' => 'Ukryj wszystkie studia',
			'homeLayout.reorderStudio' => 'Zmień porządek studia',
			'homeLayout.tvSpotlightStyle' => 'Styl wyróżnień',
			'homeLayout.immersiveCinema' => 'Kinowe zanurzenie',
			'homeLayout.livingSpotlight' => 'Dynamiczne wyróżnienia',
			'homeLayout.landscapeCards' => 'Poziomo',
			'homeLayout.posterCards' => 'Plakaty',
			'homeLayout.episodeThumbnails' => 'Obrazy odcinków w Kontynuuj oglądanie',
			'homeLayout.episodeThumbnailsDescription' => 'Wyświetlaj obrazy odcinków zamiast plakatów seriali lub sezonów w opcjach Kontynuuj oglądanie i Następny w kolejce.',
			'homeLayout.spotlightSource' => 'Źródło wyróżnionych treści',
			'homeLayout.spotlightSourceDescription' => 'For You wykorzystuje aktywność przeglądania tego profilu na tym urządzeniu, a także ulubione i tytuły z biblioteki.',
			'homeLayout.spotlightForYou' => 'Dla Ciebie',
			'homeLayout.spotlightForYouDescription' => 'Zestawienie tego, co oglądasz, ulubionych, nowych dodatków i trendów, na podstawie aktywności związanej z przeglądaniem tego profilu na tym urządzeniu.',
			'homeLayout.spotlightTrending' => 'Trendy',
			'homeLayout.spotlightTrendingDescription' => 'Popularne filmy i programy w Twoich bibliotekach.',
			'homeLayout.spotlightContinue' => 'Kontynuuj oglądanie',
			'homeLayout.spotlightContinueDescription' => 'Rozpoczęte tytuły i odcinki, które możesz kontynuować.',
			'homeLayout.spotlightFavorites' => 'Z Twoich ulubionych',
			'homeLayout.spotlightInspired' => 'Zainspirowany twoim oglądaniem',
			'homeLayout.spotlightNextUp' => 'Następny w kolejce',
			'homeLayout.title' => 'Spersonalizuj dom',
			'homeLayout.description' => 'Wybierz kolejność wierszy i widoczność dla tego profilu. Wybierz wiersz, aby go przenieść lub ukryć.',
			'homeLayout.rows' => 'Rzędy domowe',
			'homeLayout.progressLayout' => 'Kontynuuj oglądanie i następny',
			'homeLayout.progressCombined' => 'Połączone w jednym rzędzie',
			'homeLayout.progressSeparate' => 'Oddzielne rzędy',
			'homeLayout.progressDescription' => 'Oddziel następny, jeśli jest obsługiwany przez serwer. Pozostałe serwery pozostają połączone.',
			'homeLayout.visible' => 'Widoczne',
			'homeLayout.hidden' => 'Ukryty',
			'homeLayout.showRow' => 'Pokaż wiersz',
			'homeLayout.hideRow' => 'Ukryj wiersz',
			'homeLayout.moveUp' => 'Przesuń się w górę',
			'homeLayout.moveRow' => 'Przenieś wiersz',
			'homeLayout.moveToTop' => 'Przenieś na początek',
			'homeLayout.moveToBottom' => 'Przenieś na koniec',
			'homeLayout.undo' => 'Cofnij',
			'homeLayout.serverArt' => 'Preferuj grafiki z serwera',
			'homeLayout.minimal' => 'Minimalny',
			'homeLayout.addRow' => 'Dodaj wiersz',
			'homeLayout.cardStyle' => 'Styl kart',
			'homeLayout.rowSearch' => 'Znajdź wiersz',
			'homeLayout.progressHelp' => 'Wznów niedokończone filmy i odcinki lub włącz kolejny odcinek serialu. Wyświetlaj je razem lub w dwóch osobnych wierszach.',
			'homeLayout.windowDays' => ({required Object count}) => '${count} dni',
			'homeLayout.moveDown' => 'Przesuń w dół',
			'homeLayout.pinnedCollections' => 'Przypięte kolekcje',
			'homeLayout.pinInstructions' => 'Otwórz menu kolekcji i wybierz Pin do strony głównej. Wybierz tutaj przypiętą kolekcję, aby usunąć jej skrót.',
			'homeLayout.pinCollection' => 'Pin do domu',
			'homeLayout.unpinCollection' => 'Odepnij od strony głównej',
			'homeLayout.reset' => 'Przywróć domyślne wiersze',
			'homeLayout.resetDescription' => 'Przywrócić pierwotną kolejność wierszy i wyświetlić wszystkie wiersze dla tego profilu? Twoje przypięte kolekcje zostaną zachowane.',
			'homeLayout.saveFailed' => 'Nie można zapisać układu domu. Spróbuj ponownie.',
			'homeLayout.emptyHint' => 'Wiersze mogą być ukryte. Otwórz Personalizuj stronę główną, aby wyświetlić je ponownie.',
			'homeLayout.upcomingEpisodes' => 'Nadchodzące odcinki',
			'homeLayout.upcomingFavorites' => 'Ulubione',
			_ => null,
		} ?? switch (path) {
			'homeLayout.upcomingHint' => 'Daty emisji są sprawdzane w tle tylko wtedy, gdy ten wiersz jest włączony. Wyniki są ograniczone i mogą nie być jeszcze dostępne na serwerze.',
			'homeLayout.upcomingWatched' => 'Obejrzane wcześniej',
			'homeLayout.upcomingAll' => 'Wszystkie seriale',
			'homeLayout.upcomingBoth' => 'Ulubione i obejrzane wcześniej',
			'homeLayout.upcomingWatchedFavorites' => 'Ulubione z postępem oglądania',
			'homeLayout.airDate' => ({required Object date}) => 'Data emisji: ${date}',
			'homeLayout.upcomingOff' => 'Wyłączone',
			'screenTime.title' => 'Czas ekranowy',
			'screenTime.description' => 'Zobacz czas spędzony na oglądaniu wideo na tym profilu',
			'screenTime.today' => 'Dzisiaj',
			'screenTime.thisWeek' => 'W tym tygodniu',
			'screenTime.thisMonth' => 'W tym miesiącu',
			'screenTime.lessThanMinute' => '< 1 min',
			'screenTime.minutes' => ({required Object count}) => '${count} min',
			'screenTime.hours' => ({required Object count}) => '${count} godz',
			'screenTime.hoursMinutes' => ({required Object hours, required Object minutes}) => '${hours} godz. ${minutes} min.',
			'activityStats.title' => 'Przeglądanie statystyk',
			'activityStats.period' => 'Okres',
			'activityStats.last7Days' => '7 dni',
			'activityStats.last30Days' => '30 dni',
			'activityStats.last90Days' => '90 dni',
			'activityStats.thisYear' => 'Rok',
			'activityStats.allTime' => 'Wszystko',
			'activityStats.heroAllTime' => 'Cały czas',
			'activityStats.heroDailyAverage' => 'Średnia dzienna',
			'activityStats.consistency' => 'Spójność',
			'activityStats.currentStreak' => 'Aktualna passa',
			'activityStats.dayCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n, one: 'Dzień ${n}', few: '${n} dni', many: '${n} dni', other: '${n} dni', ), 
			'activityStats.longestStreak' => 'Najdłuższa passa',
			'activityStats.bestDay' => 'Najlepszy dzień',
			'activityStats.bestWeek' => 'Najlepszy tydzień',
			'activityStats.trendTitle' => 'Czas oglądania',
			'activityStats.trendToday' => 'Dzisiaj',
			'activityStats.gapDetail' => ({required Object stat, required Object range}) => '${stat} na ${range}',
			'activityStats.patternsTitle' => 'Twoje wzory',
			'activityStats.mostlyKind' => ({required Object kind}) => 'Głównie ${kind}',
			'activityStats.weekdayTitle' => 'Do dnia powszedniego',
			'activityStats.hoursTitle' => 'Według pory dnia',
			'activityStats.amLabel' => 'AM',
			'activityStats.pmLabel' => 'PM',
			'activityStats.kindsTitle' => 'Według kategorii',
			'activityStats.kindMovie' => 'Filmy',
			'activityStats.kindTv' => 'Telewizor',
			'activityStats.kindLiveTv' => 'Telewizja na żywo',
			'activityStats.kindMusic' => 'Muzyka',
			'activityStats.kindOther' => 'Inne',
			'activityStats.topTitlesTitle' => 'Najczęściej oglądane',
			'activityStats.sessionsTitle' => 'Ostatnie sesje',
			'activityStats.recentViewingTitle' => 'Ostatnie oglądanie',
			'activityStats.recentViewingHint' => 'Całkowity czas oglądania w wybranym okresie. Daty pokazują ostatnią oglądalność.',
			'activityStats.showMore' => 'Pokaż więcej',
			'activityStats.sessionNoTitle' => 'Niezidentyfikowane odtwarzanie',
			'activityStats.emptyTitle' => 'Jeszcze nic tu nie ma',
			'activityStats.emptyBody' => 'Obejrzyj coś, a Twoje statystyki będą się tutaj gromadzić.',
			'activityStats.noDataInPeriod' => 'W tym okresie nie nagrano żadnego odtwarzania.',
			'activityStats.patternsTab' => 'Statystyki',
			'activityStats.moviesFilter' => 'Filmy',
			'activityStats.episodesFilter' => 'Odcinki',
			'activityStats.titlesPlayed' => ({required Object count}) => 'Odtworzono ${count} tytułów · odcinki liczone osobno',
			'activityStats.previousPeriod' => 'Poprzedni okres',
			'activityStats.datesFilter' => 'Daty',
			'activityStats.lifetimeSummary' => ({required Object total, required Object average}) => 'Łącznie: ${total} · Średnia dzienna: ${average}',
			'activityStats.dailyAverage' => 'Średnia dzienna',
			'activityStats.allKinds' => 'Wszystkie',
			'activityStats.titlesPlayedLabel' => 'Odtworzone tytuły',
			'activityStats.ledgerScope' => 'Aktywność pochodzi z lokalnego rejestru odtwarzania tego profilu w Luroka. Historia serwera i odtwarzanie w innych aplikacjach nie są uwzględniane.',
			'activityStats.chartScale' => ({required Object duration}) => 'Skala: 0 – ${duration}',
			'activityStats.gettingStarted' => 'Dane o aktywności są zbierane. Wzorce oglądania pojawią się po kilku aktywnych dniach.',
			'activityStats.history' => 'Historia',
			'activityStats.insufficientHistory' => 'Za mało danych',
			'activityStats.monthlyRecap' => 'Podsumowanie miesiąca',
			'activityStats.noMatches' => 'Brak aktywności pasującej do filtrów.',
			'activityStats.activeDays' => 'Aktywne dni',
			'activityStats.measurementHint' => 'Czas oznacza zarejestrowane odtwarzanie, a nie liczbę ukończonych tytułów.',
			'activityStats.historyError' => 'Nie udało się wczytać historii. Spróbuj ponownie.',
			'activityStats.watchedPeriod' => 'Obejrzano w tym okresie',
			'activityStats.monthWatched' => ({required Object duration}) => 'Obejrzano ${duration} w tym miesiącu',
			'activityStats.drillDown' => 'Zobacz aktywność w tych dniach',
			'activityStats.searchHistory' => 'Szukaj w historii oglądania',
			'activityStats.clearDates' => 'Wyczyść daty',
			'activityStats.playedHint' => 'Odcinki są liczone osobno. Czas odtwarzania nie oznacza ukończenia.',
			'activityStats.allHistory' => 'Zobacz całą historię',
			'activityStats.overview' => 'Przegląd',
			'search.bestMatch' => 'Najlepszy wynik',
			'search.voice' => 'Wyszukiwanie głosowe',
			'search.hint' => 'Szukaj filmów, seriali, muzyki...',
			'search.tryDifferentTerm' => 'Spróbuj innego wyszukiwania',
			'search.searchYourMedia' => 'Przeszukaj swoje media',
			'search.enterTitleActorOrKeyword' => 'Wprowadź tytuł, aktora lub słowo kluczowe',
			'search.people' => 'Ludzie',
			'search.recentSearches' => 'Ostatnie wyszukiwania',
			'search.clearHistory' => 'Wyczyść historię',
			'hotkeys.setShortcutFor' => ({required Object actionName}) => 'Ustaw skrót dla ${actionName}',
			'hotkeys.clearShortcut' => 'Wyczyść skrót',
			'hotkeys.noShortcutSet' => 'Brak ustawionego skrótu',
			'hotkeys.currentShortcut' => 'Bieżący skrót:',
			'hotkeys.pressToRecord' => 'Wybierz, aby zapisać skrót klawiszowy',
			'hotkeys.recordingShortcut' => 'Naciśnij teraz skrót klawiszowy',
			'hotkeys.actions.playPause' => 'Odtwórz/Pauza',
			'hotkeys.actions.volumeUp' => 'Głośniej',
			'hotkeys.actions.volumeDown' => 'Ciszej',
			'hotkeys.actions.seekForward' => ({required Object seconds}) => 'Przewiń do przodu (${seconds}s)',
			'hotkeys.actions.seekBackward' => ({required Object seconds}) => 'Przewiń do tyłu (${seconds}s)',
			'hotkeys.actions.fullscreenToggle' => 'Pełny ekran',
			'hotkeys.actions.muteToggle' => 'Wyciszenie',
			'hotkeys.actions.subtitleToggle' => 'Napisy',
			'hotkeys.actions.audioTrackNext' => 'Następna ścieżka audio',
			'hotkeys.actions.subtitleTrackNext' => 'Następna ścieżka napisów',
			'hotkeys.actions.chapterNext' => 'Następny rozdział',
			'hotkeys.actions.chapterPrevious' => 'Poprzedni rozdział',
			'hotkeys.actions.episodeNext' => 'Następny odcinek',
			'hotkeys.actions.episodePrevious' => 'Poprzedni odcinek',
			'hotkeys.actions.speedIncrease' => 'Zwiększ prędkość',
			'hotkeys.actions.speedDecrease' => 'Zmniejsz prędkość',
			'hotkeys.actions.speedReset' => 'Zresetuj prędkość',
			'hotkeys.actions.zoomIn' => 'Powiększ',
			'hotkeys.actions.zoomOut' => 'Pomniejsz',
			'hotkeys.actions.zoomReset' => 'Zresetuj zoom',
			'hotkeys.actions.subSeekNext' => 'Przewiń do następnego napisu',
			'hotkeys.actions.subSeekPrev' => 'Przewiń do poprzedniego napisu',
			'hotkeys.actions.shaderToggle' => 'Przełącz shadery',
			'hotkeys.actions.skipMarker' => 'Pomiń intro/napisy końcowe',
			'hotkeys.actions.screenshot' => 'Zrób zrzut ekranu',
			'fileInfo.title' => 'Informacje o pliku',
			'fileInfo.overview' => 'Przegląd',
			'fileInfo.video' => 'Wideo',
			'fileInfo.audio' => 'Audio',
			'fileInfo.subtitles' => 'Napisy',
			'fileInfo.images' => 'Obrazy osadzone',
			'fileInfo.dataStreams' => 'Strumienie danych',
			'fileInfo.lyrics' => 'Teksty',
			'fileInfo.file' => 'Plik',
			'fileInfo.attachments' => 'Załączniki',
			'fileInfo.delivery' => 'Dostarczanie',
			'fileInfo.versionCounter' => ({required Object index, required Object count}) => 'Wersja ${index} z ${count}',
			'fileInfo.fileCounter' => ({required Object index, required Object count}) => 'Plik ${index} z ${count}',
			'fileInfo.noStreams' => 'Serwer nie zgłosił żadnych strumieni dla tego pliku.',
			'fileInfo.copyPath' => 'Kopiuj ścieżkę',
			'fileInfo.pathCopied' => 'Skopiowano ścieżkę pliku',
			'fileInfo.codec' => 'Kodek',
			'fileInfo.codecTag' => 'Tag kodeka',
			'fileInfo.resolution' => 'Rozdzielczość',
			'fileInfo.codedResolution' => 'Rozdzielczość kodowania',
			'fileInfo.bitrate' => 'Przepływność',
			'fileInfo.frameRate' => 'Klatki na sekundę',
			'fileInfo.rotation' => 'Rotacja',
			'fileInfo.comment' => 'Komentarz',
			'fileInfo.audioDescription' => 'Audiodeskrypcja',
			'fileInfo.headerCompression' => 'Kompresja nagłówka',
			'fileInfo.sidecarFile' => 'Plik towarzyszący',
			'fileInfo.transportTimestamp' => 'Znacznik czasu transportu',
			'fileInfo.displayOffset' => 'Przesunięcie wyświetlania',
			'fileInfo.previewFailureCode' => 'Kod błędu podglądu',
			'fileInfo.previewRetries' => 'Ponowne próby podglądu',
			'fileInfo.aspectRatio' => 'Proporcje',
			'fileInfo.pixelAspectRatio' => 'Współczynnik proporcji pikseli',
			'fileInfo.profile' => 'Profil',
			'fileInfo.level' => 'Poziom',
			'fileInfo.bitDepth' => 'Głębia bitowa',
			'fileInfo.pixelFormat' => 'Format pikseli',
			'fileInfo.colorSpace' => 'Przestrzeń kolorów',
			'fileInfo.colorRange' => 'Zakres kolorów',
			'fileInfo.colorPrimaries' => 'Kolory podstawowe',
			'fileInfo.colorTransfer' => 'Przenoszenie kolorów',
			'fileInfo.chromaSubsampling' => 'Podpróbkowanie chrominancji',
			'fileInfo.chromaLocation' => 'Położenie chrominancji',
			'fileInfo.scanType' => 'Typ skanowania',
			'fileInfo.interlaced' => 'Z przeplotem',
			'fileInfo.anamorphic' => 'Anamorficzny',
			'fileInfo.referenceFrames' => 'Klatki referencyjne',
			'fileInfo.dynamicRange' => 'Zakres dynamiczny',
			'fileInfo.dolbyVision' => 'Dolby Vision',
			'fileInfo.dolbyVisionLevel' => 'Poziom Dolby Vision',
			'fileInfo.dolbyVisionVersion' => 'Wersja Dolby Vision',
			'fileInfo.dolbyVisionLayers' => 'Warstwy Dolby Vision',
			'fileInfo.baseLayerCompatibility' => 'Zgodność warstwy bazowej',
			'fileInfo.avcBitstream' => 'Strumień bitowy AVC',
			'fileInfo.nalLengthSize' => 'Rozmiar długości NAL',
			'fileInfo.scalingMatrix' => 'Własna macierz skalowania',
			'fileInfo.streamIdentifier' => 'Identyfikator strumienia',
			'fileInfo.streamIndex' => 'Indeks strumienia',
			'fileInfo.streamId' => 'ID strumienia',
			'fileInfo.language' => 'Język',
			'fileInfo.languageCode' => 'Kod języka',
			'fileInfo.streamTitle' => 'Tytuł ścieżki',
			'fileInfo.channels' => 'Kanały',
			'fileInfo.sampleRate' => 'Częstotliwość próbkowania',
			'fileInfo.spatialAudio' => 'Dźwięk przestrzenny',
			'fileInfo.textBased' => 'Tekstowy',
			'fileInfo.subtitleFormat' => 'Format pliku towarzyszącego',
			'fileInfo.provider' => 'Dostawca',
			'fileInfo.matchScore' => 'Wynik dopasowania',
			'fileInfo.externalDelivery' => 'Może być dostarczany osobno',
			'fileInfo.sidecarPath' => 'Ścieżka pliku towarzyszącego',
			'fileInfo.sourceStream' => 'Skopiowano z',
			'fileInfo.temporary' => 'Tymczasowy',
			'fileInfo.timeBase' => 'Baza czasu',
			'fileInfo.overallBitrate' => 'Całkowita przepływność',
			'fileInfo.path' => 'Ścieżka',
			'fileInfo.fileName' => 'Nazwa pliku',
			'fileInfo.size' => 'Rozmiar',
			'fileInfo.totalSize' => 'Całkowity rozmiar',
			'fileInfo.container' => 'Kontener',
			'fileInfo.duration' => 'Czas trwania',
			'fileInfo.previewThumbnails' => 'Miniatury podglądu',
			'fileInfo.previewIndex' => 'Indeks podglądu',
			'fileInfo.packetLength' => 'Długość pakietu',
			'fileInfo.filePresent' => 'Plik obecny',
			'fileInfo.fileReadable' => 'Czytelny dla serwera',
			'fileInfo.streamPath' => 'Ścieżka strumienia',
			'fileInfo.optimizedForStreaming' => 'Zoptymalizowane do strumieniowania',
			'fileInfo.has64bitOffsets' => 'Przesunięcia 64-bitowe',
			'fileInfo.protocol' => 'Protokół',
			'fileInfo.mediaType' => 'Typ multimediów',
			'fileInfo.sourceKind' => 'Rodzaj źródła',
			'fileInfo.optimizedVersion' => 'Zoptymalizowana wersja',
			'fileInfo.optimizationTarget' => 'Cel optymalizacji',
			'fileInfo.deletedAt' => 'Usunięto',
			'fileInfo.remoteSource' => 'Źródło zdalne',
			'fileInfo.infiniteStream' => 'Nieskończony strumień',
			'fileInfo.directPlay' => 'Odtwarzanie bezpośrednie',
			'fileInfo.directStream' => 'Bezpośrednie strumieniowanie',
			'fileInfo.transcoding' => 'Transkodowanie',
			'fileInfo.etag' => 'ETag',
			'fileInfo.versionId' => 'ID wersji',
			'fileInfo.fileId' => 'ID pliku',
			'fileInfo.defaultAudioTrack' => 'Domyślna ścieżka audio',
			'fileInfo.defaultSubtitleTrack' => 'Domyślna ścieżka napisów',
			'fileInfo.subtitlesOff' => 'Wył.',
			'fileInfo.flagDefault' => 'Domyślna',
			'fileInfo.flagForced' => 'Wymuszone',
			'fileInfo.flagSelected' => 'Wybrana',
			'fileInfo.flagExternal' => 'Zewnętrzne',
			'fileInfo.flagHearingImpaired' => 'Dla niesłyszących',
			'fileInfo.flagDub' => 'Dubbing',
			'fileInfo.flagOriginal' => 'Oryginalna',
			'fileInfo.channelsMono' => 'Mono',
			'fileInfo.dolbyVisionProfile' => ({required Object profile}) => 'Profil ${profile}',
			'mediaMenu.markAsWatched' => 'Oznacz jako obejrzane',
			'mediaMenu.markAsUnwatched' => 'Oznacz jako nieobejrzane',
			'mediaMenu.clearProgress' => 'Wyraźny postęp',
			'mediaMenu.removeFromContinueWatching' => 'Usuń z kontynuowania oglądania',
			'mediaMenu.viewDetails' => 'Pokaż szczegóły',
			'mediaMenu.goToSeries' => 'Przejdź do serialu',
			'mediaMenu.shufflePlay' => 'Odtwarzanie losowe',
			'mediaMenu.shuffleNotAvailableOffline' => 'Odtwarzanie losowe nie jest dostępne offline',
			'mediaMenu.fileInfo' => 'Informacje o pliku',
			'mediaMenu.deleteEpisodeFromServer' => 'Usuń odcinek z serwera',
			'mediaMenu.deleteSeasonFromServer' => 'Usuń sezon z serwera',
			'mediaMenu.deleteShowFromServer' => 'Usuń serial z serwera',
			'mediaMenu.deleteMovieFromServer' => 'Usuń film z serwera',
			'mediaMenu.deleteEpisodeTitle' => 'Usunąć ten odcinek?',
			'mediaMenu.deleteSeasonTitle' => 'Usunąć ten sezon?',
			'mediaMenu.deleteShowTitle' => 'Usunąć ten serial?',
			'mediaMenu.deleteMovieTitle' => 'Usunąć ten film?',
			'mediaMenu.deleteEpisodeConfirm' => 'Usuń odcinek',
			'mediaMenu.deleteSeasonConfirm' => 'Usuń sezon',
			'mediaMenu.deleteShowConfirm' => 'Usuń serial',
			'mediaMenu.deleteMovieConfirm' => 'Usuń film',
			'mediaMenu.deleteAnyway' => 'Usuń mimo to',
			'mediaMenu.confirmDeleteTarget' => ({required Object title}) => 'Trwale usunąć ${title} z Twojego serwera?',
			'mediaMenu.deleteMultipleWarning' => 'Obejmuje to wszystkie odcinki i ich pliki.',
			'mediaMenu.deleteEpisodeCountWarning' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n, one: 'Usunięty zostanie ${n} odcinek w nim oraz jego plik.', few: 'Usunięte zostaną ${n} odcinki w nim oraz ich pliki.', many: 'Usuniętych zostanie ${n} odcinków w nim oraz ich pliki.', other: 'Usuniętych zostanie ${n} odcinka w nim oraz ich pliki.', ), 
			'mediaMenu.deleteMultiPartWarning' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n, one: 'Ten element jest przechowywany jako ${n} plik, który zostanie usunięty.', few: 'Ten element jest przechowywany w ${n} plikach, które wszystkie zostaną usunięte.', many: 'Ten element jest przechowywany w ${n} plikach, które wszystkie zostaną usunięte.', other: 'Ten element jest przechowywany w ${n} pliku, który zostanie usunięty.', ), 
			'mediaMenu.deleteSharedFileHeading' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n, one: 'W tym samym pliku przechowywany jest jeszcze ${n} inny odcinek, który również zostanie usunięty:', few: 'W tym samym pliku przechowywane są jeszcze ${n} inne odcinki, które również zostaną usunięte:', many: 'W tym samym pliku przechowywanych jest jeszcze ${n} innych odcinków, które również zostaną usunięte:', other: 'W tym samym pliku przechowywany jest jeszcze ${n} innego odcinka, który również zostanie usunięty:', ), 
			'mediaMenu.deleteScopeUnverifiedProbeFailed' => 'Luroka nie mogło sprawdzić, które pliki zostaną usunięte, więc może usunąć więcej niż element wymieniony powyżej. Anuluj i spróbuj ponownie albo usuń mimo to.',
			'mediaMenu.deleteScopeUnverifiedNoFileInfo' => 'Twój serwer nie podał informacji o plikach tego elementu, więc Luroka nie może sprawdzić, które pliki zostaną usunięte. Może usunąć więcej niż element wymieniony powyżej.',
			'mediaMenu.mediaDeletedSuccessfully' => 'Usunięto element multimedialny',
			'mediaMenu.mediaFailedToDelete' => 'Nie udało się usunąć elementu multimedialnego',
			'mediaMenu.rate' => 'Oceń',
			'mediaMenu.playFromBeginning' => 'Odtwórz od początku',
			'mediaMenu.playVersion' => 'Odtwórz wersję...',
			'mediaMenu.removeFromNextUp' => 'Usuń z następnych',
			'rateSheet.title' => 'Oceń',
			'rateSheet.server' => 'Serwer',
			'rateSheet.favorite' => 'Dodaj do ulubionych',
			'rateSheet.favorited' => 'Dodano do ulubionych',
			'rateSheet.saved' => 'Zapisano',
			'rateSheet.notAvailable' => 'Nie znaleziono dopasowania',
			'rateSheet.noConnectedServices' => 'Połącz usługę w Ustawieniach, aby tam oceniać.',
			'rateSheet.addFavorite' => 'Dodaj do ulubionych',
			'rateSheet.removeFavorite' => 'Usuń z ulubionych',
			'accessibility.mediaCardMovie' => ({required Object title}) => '${title}, film',
			'accessibility.mediaCardShow' => ({required Object title}) => '${title}, serial TV',
			'accessibility.mediaCardEpisode' => ({required Object title, required Object episodeInfo}) => '${title}, ${episodeInfo}',
			'accessibility.mediaCardSeason' => ({required Object title, required Object seasonInfo}) => '${title}, ${seasonInfo}',
			'accessibility.mediaCardWatched' => 'obejrzane',
			'accessibility.mediaCardPartiallyWatched' => ({required Object percent}) => 'obejrzano w ${percent} procentach',
			'accessibility.mediaCardUnwatched' => 'nieobejrzane',
			'accessibility.tapToPlay' => 'Dotknij, aby odtworzyć',
			'accessibility.decrease' => 'Zmniejsz',
			'accessibility.increase' => 'Zwiększ',
			'accessibility.decreaseValue' => ({required Object label}) => 'Zmniejsz ${label}',
			'accessibility.increaseValue' => ({required Object label}) => 'Zwiększ ${label}',
			'accessibility.hue' => 'Odcień',
			'accessibility.saturation' => 'Nasycenie',
			'accessibility.brightness' => 'Jasność',
			'accessibility.hexColor' => 'Kolor szesnastkowy',
			'accessibility.expandText' => 'Rozwiń tekst',
			'accessibility.collapseText' => 'Zwiń tekst',
			'accessibility.alphabetNavigation' => 'Nawigacja alfabetyczna',
			'accessibility.alphabetScrollHint' => 'Przesuń w górę lub w dół, aby przejść o literę',
			'accessibility.rowColumnPosition' => ({required Object row, required Object rowCount, required Object column, required Object columnCount}) => 'Wiersz ${row} z ${rowCount}, kolumna ${column} z ${columnCount}',
			'accessibility.rowPosition' => ({required Object row, required Object rowCount}) => 'Wiersz ${row} z ${rowCount}',
			'accessibility.autoScrollPlay' => 'Uruchom automatyczne przewijanie',
			'accessibility.autoScrollPause' => 'Wstrzymaj automatyczne przewijanie',
			'accessibility.hueShort' => 'H',
			'accessibility.saturationShort' => 'S',
			'accessibility.valueShort' => 'V',
			'tooltips.shufflePlay' => 'Odtwarzanie losowe',
			'tooltips.playTrailer' => 'Odtwórz zwiastun',
			'tooltips.markAsWatched' => 'Oznacz jako obejrzane',
			'tooltips.markAsUnwatched' => 'Oznacz jako nieobejrzane',
			'audioTracks.track' => ({required Object n}) => 'Ścieżka audio ${n}',
			'videoControls.audioLabel' => 'Audio',
			'videoControls.subtitlesLabel' => 'Napisy',
			'videoControls.addTime' => ({required Object amount, required Object unit}) => '+${amount}${unit}',
			'videoControls.letterbox' => 'Pasy wokół obrazu',
			'videoControls.fillScreen' => 'Wypełnij ekran',
			'videoControls.stretch' => 'Rozciągnij',
			'videoControls.lockRotation' => 'Zablokuj obrót',
			'videoControls.unlockRotation' => 'Odblokuj obrót',
			'videoControls.timerActive' => 'Wyłącznik aktywny',
			'videoControls.playbackWillPauseIn' => ({required Object duration}) => 'Odtwarzanie zatrzyma się za ${duration}',
			'videoControls.sleepTimerEndOfVideo' => 'Koniec bieżącego wideo',
			'videoControls.sleepTimerStopAtHeader' => 'Zatrzymaj o',
			'videoControls.sleepTimerDurationHeader' => 'Minutnik',
			'videoControls.playbackWillPauseAtEnd' => 'Odtwarzanie zatrzyma się na końcu tego wideo',
			'videoControls.stillWatching' => 'Nadal oglądasz?',
			'videoControls.pausingIn' => ({required Object seconds}) => 'Pauza za ${seconds}s',
			'videoControls.continueWatching' => 'Kontynuuj',
			'videoControls.autoPlayNext' => 'Automatycznie odtwórz następny',
			'videoControls.playNext' => 'Odtwórz następny',
			'videoControls.playButton' => 'Odtwórz',
			'videoControls.pauseButton' => 'Pauza',
			'videoControls.playbackPaused' => 'Wstrzymano',
			'videoControls.playbackResumed' => 'Odtwarzanie',
			'videoControls.loadingVideo' => 'Ładowanie wideo',
			'videoControls.showPlaybackControls' => 'Pokaż elementy sterujące odtwarzaniem',
			'videoControls.hidePlaybackControls' => 'Ukryj elementy sterujące odtwarzaniem',
			'videoControls.seekBackwardButton' => ({required Object seconds}) => 'Przewiń do tyłu o ${seconds} sekund',
			'videoControls.seekForwardButton' => ({required Object seconds}) => 'Przewiń do przodu o ${seconds} sekund',
			'videoControls.previousButton' => 'Poprzedni odcinek',
			'videoControls.nextButton' => 'Następny odcinek',
			'videoControls.previousChapterButton' => 'Poprzedni rozdział',
			'videoControls.nextChapterButton' => 'Następny rozdział',
			'videoControls.muteButton' => 'Wycisz',
			'videoControls.unmuteButton' => 'Wyłącz wyciszenie',
			'videoControls.settingsButton' => 'Ustawienia odtwarzania',
			'videoControls.infoButton' => 'Informacje',
			'videoControls.tracksButton' => 'Audio i napisy',
			'videoControls.chaptersButton' => 'Rozdziały',
			'videoControls.versionQualityButton' => 'Wersja i jakość',
			'videoControls.versionColumnHeader' => 'Wersja',
			'videoControls.qualityColumnHeader' => 'Jakość',
			'videoControls.qualityOriginal' => 'Oryginalna',
			'videoControls.qualityPresetLabel' => ({required Object resolution, required Object bitrate}) => '${resolution}p ${bitrate} Mbps',
			'videoControls.qualityBitrateLabel' => ({required Object bitrate}) => '${bitrate} Mb/s',
			'videoControls.subtitleOptions' => 'Opcje napisów',
			'videoControls.transcodeUnavailableFallback' => 'Transkodowanie niedostępne — odtwarzanie w oryginalnej jakości',
			'videoControls.subtitleUnavailableFallback' => 'Nie udało się wczytać wybranych napisów — odtwarzanie jest kontynuowane bez napisów',
			'videoControls.pipButton' => 'Tryb obraz w obrazie',
			'videoControls.aspectRatioButton' => 'Proporcje',
			'videoControls.ambientLighting' => 'Oświetlenie otoczenia',
			'videoControls.fullscreenButton' => 'Wejdź w pełny ekran',
			'videoControls.exitFullscreenButton' => 'Wyjdź z pełnego ekranu',
			'videoControls.alwaysOnTopButton' => 'Zawsze na wierzchu',
			'videoControls.rotationLockButton' => 'Blokada obrotu',
			'videoControls.lockScreen' => 'Zablokuj ekran',
			'videoControls.screenLockButton' => 'Blokada ekranu',
			'videoControls.longPressToUnlock' => 'Przytrzymaj, aby odblokować',
			'videoControls.timelineSlider' => 'Oś czasu wideo',
			'videoControls.volumeSlider' => 'Poziom głośności',
			'videoControls.endsAt' => ({required Object time}) => 'Kończy się o ${time}',
			'videoControls.pipActive' => 'Odtwarzanie w trybie obraz w obrazie',
			'videoControls.pipFailed' => 'Nie udało się uruchomić trybu obraz w obrazie',
			'videoControls.screenshotSaved' => 'Zrzut ekranu zapisany',
			'videoControls.screenshotFailed' => 'Nie udało się zrobić zrzutu ekranu',
			'videoControls.zoomPercent' => ({required Object percent}) => 'Powiększenie ${percent}%',
			'videoControls.volumePercent' => ({required Object percent}) => 'Głośność ${percent}%',
			'videoControls.pipErrors.androidVersion' => 'Wymaga Androida 8.0 lub nowszego',
			'videoControls.pipErrors.iosVersion' => 'Wymaga iOS 15.0 lub nowszego',
			'videoControls.pipErrors.permissionDisabled' => 'Obraz w obrazie jest wyłączony. Włącz go w ustawieniach systemu.',
			'videoControls.pipErrors.notSupported' => 'Urządzenie nie obsługuje trybu obraz w obrazie',
			'videoControls.pipErrors.voSwitchFailed' => 'Nie udało się przełączyć wyjścia wideo dla trybu obraz w obrazie',
			'videoControls.pipErrors.failed' => 'Nie udało się uruchomić trybu obraz w obrazie',
			'videoControls.pipErrors.prepareFailed' => 'Nie udało się przygotować trybu obraz w obrazie',
			'videoControls.pipErrors.unknown' => ({required Object error}) => 'Wystąpił błąd: ${error}',
			'videoControls.chapters' => 'Rozdziały',
			'videoControls.noChaptersAvailable' => 'Brak dostępnych rozdziałów',
			'videoControls.queue' => 'Kolejka',
			'videoControls.noQueueItems' => 'Brak elementów w kolejce',
			'videoControls.noAudioDevicesAvailable' => 'Brak dostępnych urządzeń audio',
			'videoControls.searchSubtitles' => 'Szukaj napisów',
			'videoControls.language' => 'Język',
			'videoControls.noSubtitlesFound' => 'Nie znaleziono napisów',
			'videoControls.subtitleDownloaded' => 'Napisy pobrane',
			'videoControls.subtitleDownloadedNotApplied' => 'Napisy zostały pobrane, ale nie można ich było wybrać',
			'videoControls.subtitleDownloadFailed' => 'Nie udało się pobrać napisów',
			'videoControls.searchLanguages' => 'Szukaj języków...',
			'videoControls.skipIntro' => 'Pomiń intro',
			'videoControls.skipCredits' => 'Pomiń napisy końcowe',
			'videoControls.nextEpisode' => 'Następny odcinek',
			'videoControls.subtitleTrack' => ({required Object n}) => 'Ścieżka ${n}',
			'videoControls.subtitleFile' => ({required Object name}) => 'Napisy ${name}',
			'videoControls.forcedTrack' => ({required Object label}) => '${label} (wymuszone)',
			'videoControls.osdSubtitlesOff' => 'Napisy: wył.',
			'videoControls.osdSubtitles' => ({required Object track}) => 'Napisy: ${track}',
			'videoControls.osdAudio' => ({required Object track}) => 'Audio: ${track}',
			'messages.markedAsWatched' => 'Oznaczono jako obejrzane',
			'messages.markedAsUnwatched' => 'Oznaczono jako nieobejrzane',
			'messages.markedAsWatchedOffline' => 'Oznaczono jako obejrzane (zsynchronizuje się po połączeniu)',
			'messages.markedAsUnwatchedOffline' => 'Oznaczono jako nieobejrzane (zsynchronizuje się po połączeniu)',
			'messages.autoRemovedWatchedDownload' => ({required Object title}) => 'Automatycznie usunięto: ${title}',
			'messages.autoRemovedWatchedDownloads' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n, one: 'Automatycznie usunięto ${n} obejrzane pobranie', few: 'Automatycznie usunięto ${n} obejrzane pobrania', many: 'Automatycznie usunięto ${n} obejrzanych pobrań', other: 'Automatycznie usunięto ${n} obejrzanego pobrania', ), 
			'messages.removedFromContinueWatching' => 'Usunięto z kontynuowania oglądania',
			'messages.errorLoading' => ({required Object error}) => 'Błąd: ${error}',
			'messages.searchPartialResults' => 'Niektórych serwerów multimediów nie udało się przeszukać. Wyświetlane są dostępne wyniki.',
			'messages.streamInterrupted' => 'Strumień został przerwany. Naciśnij odtwarzanie lub przewiń, aby spróbować ponownie.',
			'messages.liveStreamInterrupted' => 'Transmisja na żywo została przerwana. Naciśnij odtwarzanie, aby spróbować ponownie.',
			'messages.fileInfoNotAvailable' => 'Informacje o pliku niedostępne',
			'messages.playbackAuthenticationRequired' => 'Zaloguj się ponownie na serwerze multimediów, aby odtworzyć ten element.',
			'messages.playbackServerUnavailable' => 'Serwer multimediów jest niedostępny. Spróbuj ponownie później.',
			'messages.playbackDataInvalid' => 'Serwer zwrócił nieprawidłowe informacje o odtwarzaniu.',
			'messages.playbackCancelled' => 'Odtwarzanie zostało anulowane.',
			'messages.playbackFailed' => 'Nie udało się rozpocząć odtwarzania.',
			'messages.playbackFailedDetail' => ({required Object error}) => 'Nie udało się rozpocząć odtwarzania: ${error}',
			'messages.audioOutputFailed' => 'Wyjście audio przestało odpowiadać. Sprawdź połączenie audio telewizora lub amplitunera; jeśli inne aplikacje też nie mają dźwięku, uruchom urządzenie ponownie.',
			'messages.mediaUnavailable' => 'Ta treść nie jest już dostępna.',
			'messages.errorLoadingFileInfo' => ({required Object error}) => 'Błąd ładowania informacji o pliku: ${error}',
			'messages.errorLoadingSeries' => 'Błąd ładowania serialu',
			'messages.musicNotSupported' => 'Odtwarzanie muzyki nie jest jeszcze obsługiwane',
			'messages.noDescriptionAvailable' => 'Brak dostępnego opisu',
			'messages.noProfilesAvailable' => 'Brak dostępnych profili',
			'messages.contactAdminForProfiles' => 'Skontaktuj się z administratorem serwera, aby dodać profile',
			'messages.unableToDetermineLibrarySection' => 'Nie można określić sekcji biblioteki dla tego elementu',
			'messages.logsCleared' => 'Logi wyczyszczone',
			'messages.logsCopied' => 'Logi skopiowane do schowka',
			'messages.noLogsAvailable' => 'Brak dostępnych logów',
			'messages.libraryScanning' => ({required Object title}) => 'Skanowanie "${title}"...',
			'messages.libraryScanStarted' => ({required Object title}) => 'Rozpoczęto skanowanie biblioteki "${title}"',
			'messages.libraryScanFailed' => ({required Object error}) => 'Nie udało się zeskanować biblioteki: ${error}',
			'messages.metadataRefreshing' => ({required Object title}) => 'Odświeżanie metadanych "${title}"...',
			'messages.metadataRefreshStarted' => ({required Object title}) => 'Rozpoczęto odświeżanie metadanych "${title}"',
			'messages.metadataRefreshFailed' => ({required Object error}) => 'Nie udało się odświeżyć metadanych: ${error}',
			'messages.logoutConfirm' => 'Czy na pewno chcesz się wylogować?',
			'messages.logoutDeviceConfirm' => 'Wylogować się z Luroka na tym urządzeniu? Wszystkie profile, w tym profile dzieci, konta serwerów i pobrane multimedia, zostaną usunięte z tego urządzenia. Możesz zalogować się ponownie później.',
			'messages.noSeasonsFound' => 'Nie znaleziono sezonów',
			'messages.seasonsLoadFailed' => 'Nie udało się załadować sezonów',
			'messages.noEpisodesFound' => 'Nie znaleziono odcinków w pierwszym sezonie',
			'messages.noEpisodesFoundGeneral' => 'Nie znaleziono odcinków',
			'messages.episodesLoadFailed' => 'Nie udało się załadować odcinków',
			'messages.noResultsFound' => 'Nie znaleziono wyników',
			'messages.sleepTimerSet' => ({required Object label}) => 'Wyłącznik czasowy ustawiony na ${label}',
			'messages.noItemsAvailable' => 'Brak dostępnych elementów',
			'messages.failedToCreatePlayQueueNoItems' => 'Nie udało się utworzyć kolejki odtwarzania — brak elementów',
			'messages.failedPlayback' => ({required Object action, required Object error}) => 'Nie udało się ${action}: ${error}',
			'messages.switchingToCompatiblePlayer' => 'Przełączanie na kompatybilny odtwarzacz...',
			'messages.serverLimitTitle' => 'Odtwarzanie nie powiodło się',
			'messages.serverLimitBody' => 'Błąd serwera (HTTP 500). Limit przepustowości/transkodowania prawdopodobnie odrzucił tę sesję. Poproś właściciela o zmianę.',
			'messages.mediaUnreadableTitle' => 'Plik niedostępny',
			'messages.mediaUnreadableBody' => 'Serwer znalazł ten element, ale nie mógł odczytać jego pliku (HTTP 404). Plik został prawdopodobnie przeniesiony, usunięty albo jego pamięć masowa jest niedostępna. Poproś właściciela serwera o sprawdzenie pliku i ponowne przeskanowanie biblioteki.',
			'messages.serverBusyTitle' => 'Strumień niedostępny',
			'messages.serverBusyBody' => 'Serwer wielokrotnie odmawiał strumieniowania tego pliku (HTTP 503). Być może jest ponownie uruchamiany lub zajęty albo magazyn danych zawierający plik jest offline. Spróbuj ponownie za chwilę — jeśli problem będzie się powtarzać, poproś właściciela serwera o sprawdzenie serwera i magazynu danych zawierającego plik.',
			'messages.playbackNotAllowedTitle' => 'Odtwarzanie niedozwolone',
			'messages.playbackNotAllowedBody' => 'Serwer odmówił strumieniowania tego elementu (HTTP 403). Twoje konto może nie mieć uprawnień do jego odtwarzania albo serwer może zezwalać na odtwarzanie tylko w swojej sieci lokalnej.',
			'messages.logsUploaded' => 'Logi przesłane',
			'messages.logsUploadFailed' => 'Nie udało się przesłać logów',
			'messages.logId' => 'ID logu',
			'messages.burnedSubtitlesUseMenu' => 'Napisy są wtopione w ten strumień. Zmień je w menu napisów.',
			'messages.noVideoUrl' => 'Brak dostępnego adresu URL wideo',
			'messages.playbackNoMediaSources' => 'Serwer nie zwrócił żadnych możliwych do odtworzenia źródeł multimediów',
			'messages.playbackDataNotPrepared' => 'Odtwarzanie rozpoczęło się, zanim dane były gotowe',
			'messages.streamSelectionUnavailable' => 'Wybór strumieni nie jest dostępny dla tego źródła',
			'messages.streamSelectionFailed' => 'Nie udało się zastosować wybranych strumieni',
			'messages.trackSelectionNotRemembered' => 'Ten wybór ścieżki dotyczy tylko bieżącego odtwarzania.',
			'messages.serverUnavailableForProfile' => 'Brak dostępnego serwera dla aktywnego profilu',
			'messages.logSupportReference' => 'Numer zgłoszenia',
			'messages.copyFullLogId' => 'Kopiuj pełny identyfikator dziennika',
			'sourceLibraries.title' => 'Twoje serwery i biblioteki',
			'sourceLibraries.description' => 'Wybierz biblioteki, których Luroka używa do celów domowych, wyszukiwania, sprawdzania dostępności i studiów. Kolejność rzędu głównego jest dostosowywana osobno.',
			'sourceLibraries.partial' => 'Niektórych serwerów nie udało się sprawdzić. Zapisane przez Ciebie wybory dotyczące tych bibliotek zostaną zachowane. Odśwież, aby spróbować ponownie.',
			'sourceLibraries.loadFailed' => 'Nie można załadować bibliotek. Sprawdź połączenie i spróbuj ponownie.',
			'sourceLibraries.notSelected' => 'Niedostępne w wybranych bibliotekach.',
			'sourceLibraries.checkOthers' => 'Sprawdź inne podłączone źródła',
			'sourceLibraries.otherSources' => 'Dostępne w innych podłączonych źródłach',
			'sourceLibraries.playOnce' => 'Zagraj raz',
			'sourceLibraries.includeLibrary' => 'Dołącz tę bibliotekę',
			'sourceLibraries.noOthers' => 'Nie znaleziono żadnych kopii w innych podłączonych źródłach.',
			'sourceLibraries.chooseOne' => 'Aby kontynuować, wybierz co najmniej jedną bibliotekę.',
			'subtitlingStyling.text' => 'Tekst',
			'subtitlingStyling.border' => 'Obramowanie',
			'subtitlingStyling.background' => 'Tło',
			'subtitlingStyling.fontSize' => 'Rozmiar czcionki',
			'subtitlingStyling.textColor' => 'Kolor tekstu',
			'subtitlingStyling.borderSize' => 'Rozmiar obramowania',
			'subtitlingStyling.borderColor' => 'Kolor obramowania',
			'subtitlingStyling.backgroundOpacity' => 'Przezroczystość tła',
			'subtitlingStyling.backgroundColor' => 'Kolor tła',
			'subtitlingStyling.position' => 'Pozycja',
			'subtitlingStyling.assOverride' => 'Nadpisywanie ASS',
			'subtitlingStyling.overrideScale' => 'Skaluj',
			'subtitlingStyling.overrideForce' => 'Wymuś',
			'subtitlingStyling.overrideStrip' => 'Usuń style',
			'subtitlingStyling.positionTop' => 'Góra',
			'subtitlingStyling.positionBottom' => 'Dół',
			'subtitlingStyling.useMargins' => 'Użyj marginesów',
			'subtitlingStyling.useMarginsDescription' => 'Pozwól napisom tekstowym pojawiać się w przestrzeni poza wideo. Napisy stylizowane mogą zachować pierwotne położenie.',
			'subtitlingStyling.anchorToScreen' => 'Zakotwicz na ekranie',
			'subtitlingStyling.anchorToScreenDescription' => 'Wyświetlaj napisy tekstowe na czarnych pasach poniżej obrazu panoramicznego',
			'subtitlingStyling.bold' => 'Pogrubienie',
			'subtitlingStyling.italic' => 'Kursywa',
			_ => null,
		} ?? switch (path) {
			'subtitlingStyling.renderResolution' => 'Rozdzielczość renderowania',
			'subtitlingStyling.renderResolutionScreen' => 'Rozdzielczość ekranu',
			'subtitlingStyling.renderResolutionVideo' => 'Rozdzielczość wideo',
			'mpvConfig.title' => 'mpv.conf',
			'mpvConfig.description' => 'Zaawansowane ustawienia odtwarzacza wideo',
			'mpvConfig.presets' => 'Ustawienia wstępne',
			'mpvConfig.noPresets' => 'Brak zapisanych ustawień wstępnych',
			'mpvConfig.saveAsPreset' => 'Zapisz jako ustawienie wstępne...',
			'mpvConfig.presetName' => 'Nazwa ustawienia wstępnego',
			'mpvConfig.presetNameHint' => 'Wprowadź nazwę tego ustawienia wstępnego',
			'mpvConfig.loadPreset' => 'Wczytaj',
			'mpvConfig.deletePreset' => 'Usuń',
			'mpvConfig.presetSaved' => 'Zapisano ustawienie wstępne',
			'mpvConfig.presetLoaded' => 'Wczytano ustawienie wstępne',
			'mpvConfig.presetDeleted' => 'Usunięto ustawienie wstępne',
			'mpvConfig.confirmDeletePreset' => 'Czy na pewno chcesz usunąć to ustawienie wstępne?',
			'mpvConfig.configPlaceholder' => 'gpu-api=vulkan\nhwdec=auto\n# comment',
			'mpvConfig.lineHint' => 'option=value',
			'mpvConfig.addLine' => 'Dodaj wiersz',
			'mpvConfig.removeLine' => 'Usuń wiersz',
			'mpvConfig.embeddedVoHint' => 'vo, gpu-context i gpu-api są ignorowane w systemie Linux: wbudowane wideo jest zawsze renderowane przez vo=libmpv na płaszczyźnie wideo, a gpu-next (wymagany przez shadery obliczeniowe takie jak ArtCNN) nie może działać w trybie wbudowanym.',
			'dialog.confirmAction' => 'Potwierdź działanie',
			'profiles.manageProfiles' => 'Zarządzaj profilami',
			'profiles.quickAccess' => 'Szybki dostęp',
			'profiles.signOutDevice' => 'Wyloguj się z tego urządzenia',
			'profiles.addLurokaProfile' => 'Dodaj profil Luroka',
			'profiles.switchingProfile' => 'Przełączanie profilu…',
			'profiles.deleteThisProfileTitle' => 'Usunąć ten profil?',
			'profiles.deleteThisProfileMessage' => ({required Object displayName}) => 'Usuń ${displayName}. Połączenia nie zostaną zmienione.',
			'profiles.active' => 'Aktywny',
			'profiles.manage' => 'Zarządzaj',
			'profiles.delete' => 'Usuń',
			'profiles.signOut' => 'Wyloguj się',
			'profiles.signOutPlexTitle' => 'Wylogować się z Plex?',
			'profiles.signOutPlexMessage' => ({required Object displayName}) => 'Usunąć ${displayName} i wszystkich użytkowników Plex Home? Możesz zalogować się ponownie w każdej chwili.',
			'profiles.signOutPlexDeleteDownloads' => 'Usuń także pobrane pliki',
			'profiles.signOutPlexDeleteDownloadsDescription' => 'W przeciwnym razie pozostaną na tym urządzeniu i wrócą, gdy ponownie zalogujesz się na to konto.',
			'profiles.signedOutPlex' => 'Wylogowano z Plex.',
			'profiles.signOutFailed' => 'Wylogowanie nie powiodło się.',
			'profiles.sectionTitle' => 'Profile',
			'profiles.summarySingle' => 'Dodaj profile, aby łączyć użytkowników zarządzanych z profilami lokalnymi',
			'profiles.summaryMultipleWithActive' => ({required Object count, required Object activeName}) => 'Liczba profili: ${count} · aktywny: ${activeName}',
			'profiles.summaryMultiple' => ({required Object count}) => 'Liczba profili: ${count}',
			'profiles.removeConnectionTitle' => 'Usunąć połączenie?',
			'profiles.removeConnectionMessage' => ({required Object displayName, required Object connectionLabel}) => 'Usuń dostęp ${displayName} do ${connectionLabel}. Inne profile go zachowają.',
			'profiles.deleteProfileTitle' => 'Usunąć profil?',
			'profiles.deleteProfileMessage' => ({required Object displayName}) => 'Usuń ${displayName} i jego połączenia. Serwery pozostaną dostępne.',
			'profiles.profileNameLabel' => 'Nazwa profilu',
			'profiles.pinProtectionLabel' => 'Ochrona PIN-em',
			'profiles.pinManagedByPlex' => 'PIN zarządzany przez Plex. Edytuj na plex.tv.',
			'profiles.noPinSetEditOnPlex' => 'Nie ustawiono PIN-u. Aby go wymagać, edytuj użytkownika Strona główna na plex.tv.',
			'profiles.setPin' => 'Ustaw PIN',
			'profiles.setPinTitle' => 'Ustaw PIN',
			'profiles.confirmPinTitle' => 'Potwierdź PIN',
			'profiles.pinSet' => 'PIN ustawiony',
			'profiles.changePin' => 'Zmień',
			'profiles.removePin' => 'Usuń',
			'profiles.connectionsLabel' => 'Połączenia',
			'profiles.add' => 'Dodaj',
			'profiles.deleteProfileButton' => 'Usuń profil',
			'profiles.noConnectionsHint' => 'Brak połączeń — dodaj jedno, aby używać tego profilu.',
			'profiles.noConnections' => 'Brak połączeń',
			'profiles.plexHomeAccount' => 'Konto Plex Home',
			'profiles.plexAccountChip' => ({required Object account}) => 'Konto Plex: ${account}',
			'profiles.plexAccountUserChip' => ({required Object user, required Object account}) => '${user} przez ${account}',
			'profiles.connectionDefault' => 'Domyślne',
			'profiles.connectionAs' => ({required Object displayName}) => 'jako ${displayName}',
			'profiles.makeDefault' => 'Ustaw jako domyślne',
			'profiles.removeConnection' => 'Usuń',
			'profiles.profileRenamed' => 'Zmieniono nazwę profilu.',
			'profiles.borrowAddTo' => ({required Object displayName}) => 'Dodaj do ${displayName}',
			'profiles.borrowExplain' => 'Skorzystaj z połączenia innego profilu. Profile chronione PIN-em wymagają podania PIN-u.',
			'profiles.borrowEmpty' => 'Nie ma jeszcze żadnych dostępnych połączeń.',
			'profiles.borrowEmptySubtitle' => 'Najpierw połącz Plex, Jellyfin lub Emby z innym profilem.',
			'profiles.borrowLoadFailed' => 'Nie udało się wczytać dostępnych połączeń. Spróbuj ponownie.',
			'profiles.borrowFromProfile' => ({required Object displayName}) => 'Z profilu ${displayName}',
			'profiles.borrowConnectionBorrowed' => 'Dodano połączenie z innego profilu.',
			'profiles.borrowFailed' => 'Nie udało się dodać połączenia z innego profilu.',
			'profiles.incorrectPin' => 'Nieprawidłowy PIN.',
			'profiles.incorrectPinTryAgain' => 'Nieprawidłowy PIN. Spróbuj ponownie.',
			'profiles.sourceProfileMissingParentAccount' => 'Profil źródłowy nie ma konta nadrzędnego.',
			'profiles.failedToLoadHomeUsers' => 'Nie udało się wczytać użytkowników Plex Home. Sprawdź połączenie i spróbuj ponownie.',
			'profiles.failedToVerifyPin' => 'Nie udało się zweryfikować PIN-u.',
			'profiles.newProfile' => 'Nowy profil',
			'profiles.profileNameHint' => 'np. Goście, Dzieci, Salon',
			'profiles.pinProtectionOptional' => 'Ochrona PIN-em (opcjonalnie)',
			'profiles.pinExplain' => 'Do przełączania profili wymagany jest 4-cyfrowy PIN.',
			'profiles.continueButton' => 'Kontynuuj',
			'profiles.pinsDontMatch' => 'PIN-y nie pasują',
			'profiles.tokenIdentityMismatch' => 'Token profilu Plex został powiązany z nieoczekiwanym serwerem',
			'connections.sectionTitle' => 'Połączenia',
			'connections.addConnection' => 'Dodaj połączenie',
			'connections.addConnectionSubtitleNoProfile' => 'Zaloguj się przez Plex lub połącz serwer Jellyfin albo Emby',
			'connections.addConnectionSubtitleScoped' => ({required Object displayName}) => 'Dodaj do ${displayName}: Plex, Jellyfin, Emby lub połączenie innego profilu',
			'connections.sessionExpiredOne' => ({required Object name}) => 'Sesja wygasła dla ${name}',
			'connections.sessionExpiredMany' => ({required Object count}) => 'Sesja wygasła dla ${count} serwerów',
			'connections.accessDeniedOne' => ({required Object name}) => '${name} odmówił dostępu temu kontu',
			'connections.accessDeniedMany' => ({required Object count}) => 'Odmowa dostępu dla tego konta na ${count} serwerach',
			'connections.signInAgain' => 'Zaloguj się ponownie',
			'connections.editMediaBrowserTitle' => ({required Object product}) => 'Edytuj połączenie z ${product}',
			'connections.editMediaBrowserIntro' => ({required Object serverName}) => 'Dodaj lub usuń adresy URL dla ${serverName}. Luroka będzie używać osiągalnego adresu URL o najniższym opóźnieniu.',
			'serversAccounts.title' => 'Serwery i konta',
			'serversAccounts.subtitle' => 'Status logowania dla serwerów Plex, Jellyfin i Emby',
			'serversAccounts.online' => 'W Internecie',
			'serversAccounts.offline' => 'Nieaktywny',
			'serversAccounts.unknown' => 'Nie zalogowałem się tutaj',
			'serversAccounts.usedByNone' => 'Nie używany przez żaden profil',
			'serversAccounts.usedByOne' => ({required Object name}) => 'Używany przez ${name}',
			'serversAccounts.usedByMany' => ({required Object name, required Object count}) => 'Używany przez ${name} i ${count} więcej',
			'serversAccounts.serversOnline' => ({required Object online, required Object total}) => '${online} serwerów ${total} online',
			'serversAccounts.noServers' => 'Jeszcze nic nie jest połączone. Dodaj swoje konto Plex lub serwer Jellyfin lub Emby.',
			'serversAccounts.editUrls' => 'Edytuj adresy URL serwerów',
			'accountPreferences.sectionTitle' => 'Preferencje konta',
			'accountPreferences.hubSubtitleSingle' => ({required Object account}) => 'Opcje audio, napisów i biblioteki zapisane na koncie ${account}',
			'accountPreferences.hubSubtitleMultiple' => ({required Object count}) => 'Opcje audio, napisów i biblioteki zapisane na ${count} kontach',
			'accountPreferences.pickAccount' => 'Każde konto przechowuje własne preferencje. Wybierz to, które chcesz edytować.',
			'accountPreferences.storedOnAccount' => 'Opcje te są zapisywane na koncie serwera i udostępniane przez każdy profil i aplikację Luroka korzystającą z tego konta, także na innych urządzeniach.',
			'accountPreferences.noAccounts' => 'Brak kont do skonfigurowania',
			'accountPreferences.noAccountsHint' => 'Zaloguj się do Plex albo połącz serwer Jellyfin lub Emby, a preferencje zapisane na tym koncie pojawią się tutaj.',
			'accountPreferences.unavailable' => 'Nie można połączyć się z tym kontem',
			'accountPreferences.loadFailed' => 'Nie udało się wczytać tych preferencji',
			'accountPreferences.noPreference' => 'Brak preferencji',
			'accountPreferences.notSet' => 'Nie ustawiono',
			'accountPreferences.groups.audioAndSubtitles' => 'Audio i napisy',
			'accountPreferences.groups.libraryDisplay' => 'Biblioteka',
			'accountPreferences.groups.personalMedia' => 'Osobiste multimedia',
			'accountPreferences.preferredAudioLanguage' => 'Preferowany język audio',
			'accountPreferences.autoSelectAudio' => 'Wybieraj audio według języka',
			'accountPreferences.autoSelectAudioDescription' => 'Ustawienie „Wył.” pozostawia ścieżkę audio, którą plik oznacza jako domyślną.',
			'accountPreferences.preferredSubtitleLanguage' => 'Preferowany język napisów',
			'accountPreferences.subtitleMode' => 'Włączanie napisów',
			'accountPreferences.subtitleModes.none' => 'Wybór ręczny',
			'accountPreferences.subtitleModes.noneDescription' => 'Nigdy nie włączaj napisów automatycznie.',
			'accountPreferences.subtitleModes.defaultMode' => 'Kieruj się flagami ścieżki',
			'accountPreferences.subtitleModes.defaultModeDescription' => 'Używaj flag domyślna i wymuszona zapisanych na każdej ścieżce napisów.',
			'accountPreferences.subtitleModes.always' => 'Zawsze włączone',
			'accountPreferences.subtitleModes.alwaysDescription' => 'Włączaj ścieżkę napisów w preferowanym języku, gdy tylko istnieje.',
			'accountPreferences.subtitleModes.onlyForced' => 'Tylko wymuszone napisy',
			'accountPreferences.subtitleModes.onlyForcedDescription' => 'Wczytuj tylko ścieżki oznaczone jako wymuszone.',
			'accountPreferences.subtitleModes.smart' => 'Wyświetlane przy dźwięku w obcym języku',
			'accountPreferences.subtitleModes.smartDescription' => 'Włączaj napisy tylko wtedy, gdy dźwięk jest w innym języku.',
			'accountPreferences.subtitleAccessibility' => 'Napisy SDH',
			'accountPreferences.subtitleAccessibilityOptions.preferNonSdh' => 'Preferuj napisy bez SDH',
			'accountPreferences.subtitleAccessibilityOptions.preferSdh' => 'Preferuj napisy SDH',
			'accountPreferences.subtitleAccessibilityOptions.onlySdh' => 'Tylko napisy SDH',
			'accountPreferences.subtitleAccessibilityOptions.onlyNonSdh' => 'Tylko napisy bez SDH',
			'accountPreferences.forcedSubtitles' => 'Wymuszone napisy',
			'accountPreferences.forcedSubtitleOptions.preferNonForced' => 'Preferuj niewymuszone napisy',
			'accountPreferences.forcedSubtitleOptions.preferForced' => 'Preferuj wymuszone napisy',
			'accountPreferences.forcedSubtitleOptions.onlyForced' => 'Tylko wymuszone napisy',
			'accountPreferences.forcedSubtitleOptions.onlyNonForced' => 'Tylko niewymuszone napisy',
			'accountPreferences.displayMissingEpisodes' => 'Pokaż brakujące odcinki',
			'accountPreferences.displayMissingEpisodesDescription' => 'Wyświetlaj odcinki, które serwer zna, ale dla których nie ma pliku.',
			'accountPreferences.hidePlayedInLatest' => 'Ukrywaj obejrzane pozycje w sekcji Ostatnio dodane',
			'accountPreferences.hidePlayedInLatestDescription' => 'Pomijaj pozycje, które już obejrzałeś, w wierszach „Ostatnio dodane” serwera.',
			'accountPreferences.displayCollectionsView' => 'Pokaż widok „Kolekcje”',
			'accountPreferences.displayCollectionsViewDescription' => 'Pokazuj widok kolekcji serwera obok Twoich bibliotek.',
			'accountPreferences.rewatchingInNextUp' => 'Zachowuj ponownie oglądane seriale w sekcji „Następny odcinek”',
			'accountPreferences.rewatchingInNextUpDescription' => 'Gdy skończysz serial i zaczniesz go oglądać ponownie, sekcja „Następny odcinek” podąży za ponownym oglądaniem zamiast usuwać serial.',
			'accountPreferences.watchedIndicator' => 'Wskaźniki obejrzanych',
			'accountPreferences.watchedIndicatorOptions.none' => 'Nigdy',
			'accountPreferences.watchedIndicatorOptions.moviesAndShows' => 'Filmy i seriale TV',
			'accountPreferences.watchedIndicatorOptions.movies' => 'Tylko filmy',
			'accountPreferences.watchedIndicatorOptions.shows' => 'Tylko seriale TV',
			'accountPreferences.mediaReviewsVisibility' => 'Oceny i recenzje',
			'accountPreferences.mediaReviewsOptions.usersAndCritics' => 'Użytkownicy i krytycy',
			'accountPreferences.mediaReviewsOptions.usersOnly' => 'Tylko użytkownicy',
			'accountPreferences.mediaReviewsOptions.criticsOnly' => 'Tylko krytycy',
			'accountPreferences.mediaReviewsOptions.nobody' => 'Ukryte',
			'discover.title' => 'Odkryj',
			'discover.noContentAvailable' => 'Brak dostępnych treści',
			'discover.addMediaToLibraries' => 'Dodaj multimedia do swoich bibliotek',
			'discover.continueWatching' => 'Kontynuuj oglądanie',
			'discover.continueWatchingIn' => ({required Object library}) => 'Kontynuuj oglądanie w ${library}',
			'discover.nextUp' => 'Następny odcinek',
			'discover.nextUpIn' => ({required Object library}) => 'Następny odcinek w ${library}',
			'discover.recentlyAdded' => 'Ostatnio dodane',
			'discover.recentlyAddedIn' => ({required Object library}) => 'Ostatnio dodane w ${library}',
			'discover.latestAlbumsIn' => ({required Object library}) => 'Najnowsze albumy w ${library}',
			'discover.recentlyPlayedIn' => ({required Object library}) => 'Ostatnio odtwarzane w ${library}',
			'discover.mostPlayedIn' => ({required Object library}) => 'Najczęściej odtwarzane w ${library}',
			'discover.playEpisode' => ({required Object season, required Object episode}) => 'S${season}E${episode}',
			'discover.overview' => 'Opis',
			'discover.cast' => 'Obsada',
			'discover.extras' => 'Zwiastuny i dodatki',
			'discover.studio' => 'Studio',
			'discover.rating' => 'Ocena',
			'discover.director' => 'Reżyser',
			'discover.directors' => 'Reżyserzy',
			'discover.movie' => 'Film',
			'discover.tvShow' => 'Serial TV',
			'discover.minutesLeft' => ({required Object minutes}) => 'Pozostało ${minutes} min',
			'discover.moreLikeThis' => 'Więcej podobnych',
			'discover.titleCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n, one: '${n} tytuł', few: '${n} tytuły', many: '${n} tytułów', other: '${n} tytułu', ), 
			'discover.person.born' => 'Urodzony',
			'discover.person.died' => 'Zmarł',
			'discover.person.birthplace' => 'Miejsce urodzenia',
			'discover.person.dateWithAge' => ({required Object date, required Object age}) => '${date} (wiek ${age})',
			'discover.person.dateWithAgeAtDeath' => ({required Object date, required Object age}) => '${date} (starszy ${age})',
			'errors.searchFailed' => ({required Object error}) => 'Wyszukiwanie nie powiodło się: ${error}',
			'errors.searchUnavailable' => 'Wyszukiwanie nie mogło połączyć się z żadnym serwerem multimediów.',
			'errors.connectionTimeout' => ({required Object context}) => 'Limit czasu połączenia przy ładowaniu ${context}',
			'errors.connectionFailed' => 'Nie można połączyć się z serwerem multimediów',
			'errors.unableToLoad' => ({required Object context}) => 'Nie udało się załadować ${context}. Spróbuj ponownie.',
			'errors.noClientAvailable' => 'Brak dostępnego klienta',
			'errors.pleaseEnterToken' => 'Wprowadź token',
			'errors.invalidToken' => 'Nieprawidłowy token',
			'errors.failedToVerifyToken' => ({required Object error}) => 'Nie udało się zweryfikować tokena: ${error}',
			'errors.failedToSwitchProfile' => ({required Object displayName}) => 'Nie udało się przełączyć na ${displayName}',
			'errors.failedToDeleteProfile' => ({required Object displayName}) => 'Nie udało się usunąć ${displayName}',
			'errors.failedToRate' => 'Nie udało się zaktualizować oceny',
			'errors.reasonTimedOut' => 'upłynął limit czasu połączenia',
			'errors.reasonUnreachable' => 'nie można połączyć się z serwerem',
			'errors.reasonRefused' => 'serwer odrzucił żądanie',
			'errors.reasonNotFound' => 'elementu nie ma już na serwerze',
			'errors.reasonServerError' => 'serwer zgłosił błąd',
			'errors.reasonCancelled' => 'żądanie zostało anulowane',
			'errors.reasonUnexpected' => 'wystąpił nieoczekiwany błąd',
			'libraries.tvLayoutTitle' => 'Wybór biblioteki na telewizorze',
			'libraries.tvQuickMenu' => 'Szybkie menu',
			'libraries.tvCinemaShelf' => 'Półka kinowa',
			'libraries.tvPosterGallery' => 'Galeria plakatów',
			'libraries.tvOpenLibrary' => 'Otwórz bibliotekę',
			'libraries.tvLibraryPosition' => ({required Object index, required Object total}) => '${index} z ${total}',
			'libraries.title' => 'Biblioteki',
			'libraries.fallbackTitle' => 'Biblioteka',
			'libraries.scanLibraryFiles' => 'Skanuj pliki biblioteki',
			'libraries.scanLibrary' => 'Skanuj bibliotekę',
			'libraries.analyze' => 'Analizuj',
			'libraries.analyzeLibrary' => 'Analizuj bibliotekę',
			'libraries.refreshMetadata' => 'Odśwież metadane',
			'libraries.emptyTrash' => 'Opróżnij kosz',
			'libraries.emptyingTrash' => ({required Object title}) => 'Opróżnianie kosza dla "${title}"...',
			'libraries.trashEmptied' => ({required Object title}) => 'Kosz opróżniony dla "${title}"',
			'libraries.failedToEmptyTrash' => ({required Object error}) => 'Nie udało się opróżnić kosza: ${error}',
			'libraries.analyzing' => ({required Object title}) => 'Analizowanie "${title}"...',
			'libraries.analysisStarted' => ({required Object title}) => 'Analiza rozpoczęta dla "${title}"',
			'libraries.failedToAnalyze' => ({required Object error}) => 'Nie udało się przeanalizować biblioteki: ${error}',
			'libraries.noLibrariesFound' => 'Nie znaleziono bibliotek',
			'libraries.allLibrariesHidden' => 'Wszystkie biblioteki są ukryte',
			'libraries.hiddenLibrariesCount' => ({required Object count}) => 'Ukryte biblioteki (${count})',
			'libraries.thisLibraryIsEmpty' => 'Ta biblioteka jest pusta',
			'libraries.noItemsMatchFilters' => 'Żaden element nie pasuje do aktywnych filtrów',
			'libraries.resetFilters' => 'Resetuj filtry',
			'libraries.all' => 'Wszystkie',
			'libraries.clearAll' => 'Wyczyść wszystko',
			'libraries.scanLibraryConfirm' => ({required Object title}) => 'Czy na pewno chcesz zeskanować "${title}"?',
			'libraries.analyzeLibraryConfirm' => ({required Object title}) => 'Czy na pewno chcesz przeanalizować "${title}"?',
			'libraries.refreshMetadataConfirm' => ({required Object title}) => 'Czy na pewno chcesz odświeżyć metadane dla "${title}"?',
			'libraries.emptyTrashConfirm' => ({required Object title}) => 'Czy na pewno chcesz opróżnić kosz dla "${title}"?',
			'libraries.manageLibraries' => 'Zarządzaj bibliotekami',
			'libraries.sort' => 'Sortuj',
			'libraries.sortBy' => 'Sortuj wg',
			'libraries.filters' => 'Filtry',
			'libraries.confirmActionMessage' => 'Czy na pewno chcesz wykonać tę operację?',
			'libraries.showLibrary' => 'Pokaż bibliotekę',
			'libraries.hideLibrary' => 'Ukryj bibliotekę',
			'libraries.libraryOptions' => 'Opcje biblioteki',
			'libraries.content' => 'zawartość biblioteki',
			'libraries.selectLibrary' => 'Wybierz bibliotekę',
			'libraries.filtersWithCount' => ({required Object count}) => 'Filtry (${count})',
			'libraries.noRecommendations' => 'Brak dostępnych rekomendacji',
			'libraries.noCollections' => 'Brak kolekcji w tej bibliotece',
			'libraries.noFoldersFound' => 'Nie znaleziono folderów',
			'libraries.folders' => 'foldery',
			'libraries.tabs.recommended' => 'Polecane',
			'libraries.tabs.browse' => 'Przeglądaj',
			'libraries.tabs.collections' => 'Kolekcje',
			'libraries.tabs.playlists' => 'Playlisty',
			'libraries.groupings.title' => 'Grupowanie',
			'libraries.groupings.all' => 'Wszystkie',
			'libraries.groupings.movies' => 'Filmy',
			'libraries.groupings.shows' => 'Seriale TV',
			'libraries.groupings.seasons' => 'Sezony',
			'libraries.groupings.episodes' => 'Odcinki',
			'libraries.groupings.artists' => 'Wykonawcy',
			'libraries.groupings.albums' => 'Albumy',
			'libraries.groupings.tracks' => 'Utwory',
			'libraries.groupings.folders' => 'Foldery',
			'libraries.filterCategories.genre' => 'Gatunek',
			'libraries.filterCategories.year' => 'Rok',
			'libraries.filterCategories.contentRating' => 'Klasyfikacja wiekowa',
			'libraries.filterCategories.tag' => 'Tag',
			'libraries.filterCategories.unwatched' => 'Nieobejrzane',
			'libraries.filterCategories.unplayed' => 'Nieodtworzone',
			'libraries.filterCategories.favorites' => 'Ulubione',
			'libraries.filterCategories.filePath' => 'Ścieżka pliku',
			'libraries.sortLabels.title' => 'Tytuł',
			'libraries.sortLabels.dateAdded' => 'Data dodania',
			'libraries.sortLabels.releaseDate' => 'Data premiery',
			'libraries.sortLabels.rating' => 'Ocena',
			'libraries.sortLabels.communityRating' => 'Ocena społeczności',
			'libraries.sortLabels.criticRating' => 'Ocena krytyków',
			'libraries.sortLabels.userRating' => 'Ocena użytkownika',
			'libraries.sortLabels.datePlayed' => 'Data odtworzenia',
			'libraries.sortLabels.playCount' => 'Liczba odtworzeń',
			'libraries.sortLabels.productionYear' => 'Rok produkcji',
			'libraries.sortLabels.runtime' => 'Czas trwania',
			'libraries.sortLabels.officialRating' => 'Oficjalna klasyfikacja',
			'libraries.sortLabels.premiereDate' => 'Data premiery',
			'libraries.sortLabels.startDate' => 'Data rozpoczęcia',
			'libraries.sortLabels.airTime' => 'Godzina emisji',
			'libraries.sortLabels.studio' => 'Studio',
			'libraries.sortLabels.random' => 'Losowo',
			'libraries.sortLabels.dateShared' => 'Data udostępnienia',
			'libraries.sortLabels.latestEpisodeAirDate' => 'Data emisji ostatniego odcinka',
			'libraries.sortLabels.lastEpisodeDateAdded' => 'Data dodania ostatniego odcinka',
			'libraries.sortLabels.dateDownloaded' => 'Data pobrania',
			'libraries.sortLabels.size' => 'Rozmiar',
			'libraries.sortLabels.library' => 'Biblioteka',
			'libraries.advancedFilters.include' => 'Uwzględnij',
			'libraries.advancedFilters.exclude' => 'Wyklucz',
			'libraries.advancedFilters.any' => 'Dowolny',
			'libraries.advancedFilters.yes' => 'Tak',
			'libraries.advancedFilters.no' => 'Nie',
			'libraries.advancedFilters.not' => ({required Object value}) => 'Nie ${value}',
			'libraries.advancedFilters.valueCount' => ({required Object count}) => 'Wybrano ${count}',
			'libraries.advancedFilters.valueCountExcluded' => ({required Object count}) => '${count} wykluczone',
			'libraries.advancedFilters.searchValues' => 'Wyszukaj wartości',
			'libraries.advancedFilters.noValues' => 'Żadnych wartości',
			'libraries.advancedFilters.matchContains' => 'Zawiera',
			'libraries.advancedFilters.matchNotContains' => 'Nie zawiera',
			'libraries.advancedFilters.matchIs' => 'jest',
			'libraries.advancedFilters.matchIsNot' => 'nie jest',
			'libraries.advancedFilters.matchBeginsWith' => 'Zaczyna się od',
			'libraries.advancedFilters.matchEndsWith' => 'Kończy się z',
			'libraries.advancedFilters.textHint' => 'Wpisz, aby dopasować',
			'libraries.advancedFilters.from' => 'Od',
			'libraries.advancedFilters.to' => 'Do',
			'libraries.advancedFilters.range' => ({required Object from, required Object to}) => '${from} do ${to}',
			'libraries.advancedFilters.atLeast' => ({required Object value}) => '${value} i nowsze',
			'libraries.advancedFilters.atMost' => ({required Object value}) => 'Do ${value}',
			'libraries.advancedFilters.dateLastDays' => ({required Object count}) => 'Ostatnie dni ${count}',
			'libraries.advancedFilters.dateLastYear' => 'Miniony rok',
			'libraries.advancedFilters.dateOlderThanDays' => ({required Object count}) => 'Starsze niż ${count} dni',
			'libraries.advancedFilters.dateOlderThanYear' => 'Starszy niż rok',
			'about.title' => 'O aplikacji',
			'about.openSourceLicenses' => 'Licencje oprogramowania open source',
			'about.versionLabel' => ({required Object version}) => 'Wersja ${version}',
			'about.appDescription' => 'Piękny klient Plex, Jellyfin i Emby stworzony we Flutterze',
			'about.customSource' => 'Kod źródłowy',
			'about.basedOnLuroka' => 'Zbudowany na bazie kodu Plezy',
			'about.viewLicensesDescription' => 'Wyświetl licencje bibliotek innych firm',
			'about.appSection' => 'Aplikacja',
			'about.communitySection' => 'Społeczność',
			'about.creditsSection' => 'Kredyty',
			'about.legalSection' => 'Legalne',
			'about.versionMeta' => ({required Object version, required Object build, required Object platform}) => 'v${version} (${build}) · ${platform}',
			'about.versionMetaNoBuild' => ({required Object version, required Object platform}) => 'v${version} · ${platform}',
			'about.versionUnavailable' => 'Wersja niedostępna',
			'about.versionDetails' => 'Szczegóły wersji',
			'about.versionDetailsTitle' => ({required Object version, required Object build}) => 'Luroka ${version} (${build})',
			'about.platformLine' => ({required Object platform}) => 'Platforma: ${platform}',
			'about.deviceLine' => ({required Object model}) => 'Urządzenie: ${model}',
			'about.packageLine' => ({required Object package}) => 'Opakowanie: ${package}',
			'about.localeLine' => ({required Object locale}) => 'Język: ${locale}',
			'about.copyDetails' => 'Skopiuj szczegóły',
			'about.detailsCopied' => 'Skopiowano szczegóły aplikacji',
			'about.detailsCopyFailed' => 'Nie udało się skopiować szczegółów aplikacji',
			'about.checkForUpdatesDescription' => 'Sprawdź GitHub, aby uzyskać nowszą wersję',
			'about.checkingForUpdates' => 'Sprawdzam dostępność aktualizacji…',
			'about.whatsNew' => 'Co nowego',
			'about.releaseNotesUnavailable' => 'Brak dostępnych informacji o wersji.',
			'about.sourceCodeDescription' => 'Luroka w GitHubie',
			'about.reportIssue' => 'Zgłoś problem',
			'about.reportIssueDescription' => 'Powiedz nam, co poszło nie tak',
			'about.documentation' => 'Dokumentacja',
			'about.documentationDescription' => 'Informacje dotyczące konfiguracji, funkcji i kompilacji',
			'about.upstreamProjectDescription' => 'Projekt open source autorstwa edde746 i współpracowników',
			'about.upstreamWebsite' => 'Strona internetowa typu upstream',
			'about.attribution' => 'Dane i atrybucja',
			'about.attributionDescription' => 'Metadane, oceny i znaki towarowe',
			'about.attributionBody' => 'W tym produkcie zastosowano TMDB API, ale nie jest on zatwierdzony ani certyfikowany przez TMDB. Listy popularności, metadane i oceny IMDb są dostarczane przez Cinemeta. Partytury zachowują swoje etykiety źródłowe.',
			'about.trademarkNotices' => 'Plex, Jellyfin, Emby, Trakt, Simkl, MyAnimeList, AniList, TMDB i powiązane znaki są znakami towarowymi ich odpowiednich właścicieli. Luroka nie jest z nimi powiązany ani nie jest przez nich wspierany.',
			'about.privacyPolicy' => 'Polityka prywatności',
			'about.privacyPolicyDescription' => 'Jak przetwarzane są Twoje dane',
			'about.gplLicense' => 'Licencja GNU GPL-3.0',
			'about.gplLicenseDescription' => 'Luroka jest darmowym oprogramowaniem',
			'about.linkOpenFailed' => 'Nie udało się otworzyć tego linku',
			'about.opensInBrowser' => 'Otwiera się w przeglądarce',
			'about.footer' => 'Luroka jest darmowym oprogramowaniem na licencji GPL-3.0.',
			'about.copyright' => ({required Object year}) => '© ${year} Luroka współtwórcy',
			'serverSelection.noServersFoundForAccount' => ({required Object username, required Object email}) => 'Nie znaleziono serwerów dla ${username} (${email})',
			'serverSelection.failedToLoadServers' => ({required Object error}) => 'Nie udało się załadować serwerów: ${error}',
			'serverSelection.noValidServers' => 'Nie znaleziono żadnych zdatnych serwerów na tym koncie',
			'hubDetail.title' => 'Tytuł',
			'hubDetail.releaseYear' => 'Rok premiery',
			'hubDetail.dateAdded' => 'Data dodania',
			'hubDetail.rating' => 'Ocena',
			'hubDetail.noItemsFound' => 'Nie znaleziono elementów',
			'logs.previousSession' => 'Poprzednia sesja',
			'logs.currentSession' => 'Bieżąca sesja',
			'logs.clearLogs' => 'Wyczyść logi',
			'logs.copyLogs' => 'Kopiuj logi',
			'logs.uploadLogs' => 'Prześlij logi',
			'startup.failedTitle' => 'Nie udało się uruchomić Luroka',
			'startup.failedBody' => 'Coś poszło nie tak podczas uruchamiania. Poniższe szczegóły wskazują, co zawiodło.',
			'startup.failedBodyRepairable' => 'Zapisany plik ustawień Luroka jest uszkodzony i musi zostać odbudowany, zanim Luroka będzie mogło się uruchomić. Ponawianie nie pomoże — wybierz Napraw pamięć.',
			'startup.phaseLabel' => 'Krok',
			'startup.showDetails' => 'Pokaż szczegóły',
			'startup.hideDetails' => 'Ukryj szczegóły',
			'startup.copyDetails' => 'Kopiuj szczegóły',
			'startup.detailsCopied' => 'Skopiowano szczegóły do schowka',
			'startup.uploadDetails' => 'Prześlij szczegóły',
			'startup.repairStorage' => 'Napraw pamięć',
			'startup.repairTitle' => 'Naprawić zapisane dane?',
			'startup.repairBodyCommon' => 'Plik ustawień Luroka jest uszkodzony i nie można go odczytać. Naprawa przywraca wszystkie ustawienia do wartości domyślnych.',
			'startup.repairBodyOneCredential' => 'Jedno zapisane logowanie jest uszkodzone i nie można go odczytać. Naprawa usunie tylko je; pozostałe ustawienia pozostaną nietknięte.',
			'startup.repairBodySignInsKept' => 'Twoje serwery i profile powinny pozostać zalogowane.',
			'startup.repairBodySignInsLost' => 'Klucza chroniącego zapisane logowania nie można odzyskać z tego pliku, więc będziesz musiał zalogować się ponownie na każdym serwerze i profilu. Nic na Twoim serwerze multimediów nie zostanie zmienione.',
			'startup.repairBodySessionsUncertain' => 'Usługi śledzenia (MAL, AniList, Simkl, Trakt) i Seerr są przechowywane osobno i mogą, ale nie muszą przetrwać. Luroka dokładnie poinformuje Cię, co zachowało.',
			'startup.repairConfirm' => 'Napraw',
			'startup.repairSucceeded' => 'Naprawiono pamięć',
			'startup.repairNeedsRestart' => 'Naprawiono pamięć — wymagany restart',
			'startup.restartRequiredBody' => 'Twoje dane zostały naprawione, ale Luroka musi uruchomić się od nowa, zanim będzie mogło z nich korzystać. Zamknij Luroka i otwórz je ponownie.',
			'startup.quitLuroka' => 'Zamknij Luroka',
			'startup.repairFailed' => 'Naprawa nie powiodła się',
			'startup.repairKeptSignIns' => 'Twoje serwery i profile są nadal zalogowane.',
			'startup.repairLostSignIns' => 'Nie udało się odzyskać klucza chroniącego zapisane logowania. Musisz zalogować się ponownie na każdym serwerze i profilu.',
			'startup.repairLostSessions' => 'Utracono co najmniej jedno połączenie z usługą śledzenia lub Seerr i trzeba je ponownie połączyć.',
			'startup.backupTitle' => 'Zachowano kopię uszkodzonego pliku',
			'startup.backupWarning' => 'Zawiera Twoje dane logowania. Nie przesyłaj ani nie udostępniaj jej.',
			'startup.deleteBackup' => 'Usuń kopię',
			'startup.backupDeleted' => 'Usunięto kopię.',
			'startup.previousFailureTitle' => 'Ostatnim razem nie udało się uruchomić Luroka',
			'licenses.relatedPackages' => 'Powiązane pakiety',
			'licenses.license' => 'Licencja',
			'licenses.licenseNumber' => ({required Object number}) => 'Licencja ${number}',
			'licenses.licensesCount' => ({required Object count}) => 'Liczba licencji: ${count}',
			'licenses.searchHint' => 'Wyszukaj pakiety',
			'licenses.noResults' => ({required Object query}) => 'Żadne pakiety nie pasują do „${query}”',
			'licenses.clearSearch' => 'Wyczyść wyszukiwanie',
			'navigation.libraries' => 'Biblioteki',
			'navigation.downloads' => 'Pobrania',
			'navigation.liveTv' => 'TV na żywo',
			'navigation.explore' => 'Przeglądaj',
			'explore.title' => 'Przeglądaj',
			'explore.selectSource' => 'Wybierz źródło',
			'explore.rows.watchlist' => 'Lista do obejrzenia',
			'explore.rows.recommendedMovies' => 'Rekomendowane filmy',
			'explore.rows.recommendedShows' => 'Rekomendowane seriale',
			'explore.rows.trendingMovies' => 'Filmy na czasie',
			'explore.rows.trendingShows' => 'Seriale na czasie',
			'explore.rows.popularMovies' => 'Popularne filmy',
			'explore.rows.popularShows' => 'Popularne seriale',
			'explore.rows.trendingAnime' => 'Anime na czasie',
			'explore.rows.suggestedAnime' => 'Sugerowane anime',
			'explore.rows.airingAnime' => 'Najpopularniejsze emitowane anime',
			'explore.rows.popularAnime' => 'Najpopularniejsze anime',
			'explore.rows.trending' => 'Na czasie',
			'explore.rows.comingSoon' => 'Wkrótce',
			'explore.rows.upcomingMovies' => 'Nadchodzące filmy',
			'explore.rows.upcomingShows' => 'Nadchodzące seriale',
			'explore.status.airing' => 'W emisji',
			'explore.status.ended' => 'Zakończony',
			'explore.status.canceled' => 'Anulowany',
			'explore.status.upcoming' => 'Nadchodzący',
			'explore.episodeCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n, one: '${n} odcinek', few: '${n} odcinki', many: '${n} odcinków', other: '${n} odcinka', ), 
			'explore.cast' => 'Obsada',
			'explore.characters' => 'Postacie',
			'explore.addToWatchlist' => 'Dodaj do listy do obejrzenia',
			'explore.removeFromWatchlist' => 'Usuń z listy do obejrzenia',
			'explore.addedToWatchlist' => 'Dodano do listy do obejrzenia',
			'explore.removedFromWatchlist' => 'Usunięto z listy do obejrzenia',
			'explore.watchlistUpdateFailed' => 'Nie udało się zaktualizować listy do obejrzenia',
			'explore.watchlistNoMatch' => 'Nie udało się dopasować tej pozycji do listy do obejrzenia',
			'explore.notInLibrary' => 'Nie ma tego w Twojej bibliotece',
			'explore.inTheseLibraries' => 'W tych bibliotekach',
			'explore.checkingLibrary' => 'Sprawdzanie Twojej biblioteki...',
			'explore.libraryCheckFailed' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n, one: 'Nie udało się sprawdzić ${n} serwera', few: 'Nie udało się sprawdzić ${n} serwerów', many: 'Nie udało się sprawdzić ${n} serwerów', other: 'Nie udało się sprawdzić ${n} serwerów', ), 
			'explore.emptyTitle' => 'Jeszcze nic tu nie ma',
			'explore.emptyMessage' => ({required Object source}) => 'Wiersze z ${source} pojawią się tutaj, gdy będą zawierać treści.',
			'explore.searchHint' => ({required Object source}) => 'Szukaj w ${source}',
			'explore.searchEmpty' => ({required Object query}) => 'Brak wyników dla "${query}"',
			'explore.searchPrompt' => ({required Object source}) => 'Szukaj filmów i seriali w ${source}.',
			'explore.searchFailed' => 'Wyszukiwanie nie powiodło się. Sprawdź połączenie i spróbuj ponownie.',
			'explore.badge.rankPopular' => ({required Object n}) => '#${n} popularne',
			'explore.badge.rankAiring' => ({required Object n}) => '#${n} emitowane',
			'explore.badge.rankRated' => ({required Object n}) => '#${n} najwyżej oceniane',
			'explore.badge.rankTrending' => ({required Object n}) => '#${n} na czasie',
			'explore.badge.rankSeasonal' => ({required Object n, required Object season}) => '#${n} w sezonie ${season}',
			'explore.badge.watchingNow' => ({required Object n}) => '${n} ogląda teraz',
			'explore.badge.available' => 'Dostępne',
			'explore.badge.partiallyAvailable' => 'Częściowo dostępne',
			'explore.badge.availableIn4k' => 'Dostępne w 4K',
			'explore.badge.requested' => 'Zamówiono',
			'explore.badge.pendingApproval' => 'Oczekuje na zatwierdzenie',
			'explore.badge.processing' => 'Przetwarzanie',
			'explore.badge.declined' => 'Odrzucono',
			'explore.badge.requestFailed' => 'Żądanie nie powiodło się',
			'explore.badge.requested4k' => 'Zamówiono w 4K',
			'explore.badge.seasonsAvailable' => ({required Object available, required Object total}) => '${available}/${total} sezonów',
			'explore.badge.nextEpisodeIn' => ({required Object episode, required Object duration}) => 'Odc. ${episode} za ${duration}',
			'explore.badge.nextAiringIn' => ({required Object duration}) => 'Następny za ${duration}',
			'explore.badge.episodesShort' => ({required Object n}) => '${n} odc.',
			'explore.badge.minutesPerEpisode' => ({required Object n}) => '${n} min/odc.',
			'explore.badge.adult' => '18+',
			'explore.stats.listed' => ({required Object n}) => '${n} na listach',
			'explore.stats.viewersDay' => ({required Object n}) => '${n} obejrzało dziś',
			'explore.stats.viewersWeek' => ({required Object n}) => '${n} obejrzało w tym tygodniu',
			'explore.stats.viewersMonth' => ({required Object n}) => '${n} obejrzało w tym miesiącu',
			'explore.stats.viewersYear' => ({required Object n}) => '${n} obejrzało w tym roku',
			'explore.stats.viewersAllTime' => ({required Object n}) => '${n} widzów',
			'explore.stats.planning' => ({required Object n}) => '${n} planuje obejrzeć',
			'explore.stats.favorited' => ({required Object n}) => '${n} w ulubionych',
			'explore.stats.dropRate' => ({required Object percent}) => '${percent} porzuciło',
			'explore.stats.comments' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n, one: '${n} komentarz', few: '${n} komentarze', many: '${n} komentarzy', other: '${n} komentarza', ), 
			'explore.stats.votes' => ({required Object n}) => '${n} głosów',
			'explore.stats.watching' => ({required Object n}) => '${n} ogląda',
			'explore.stats.completed' => ({required Object n}) => '${n} ukończyło',
			'explore.stats.onHold' => ({required Object n}) => '${n} wstrzymało',
			'explore.stats.dropped' => ({required Object n}) => '${n} porzuciło',
			_ => null,
		} ?? switch (path) {
			'explore.season.winter' => 'Zima',
			'explore.season.spring' => 'Wiosna',
			'explore.season.summer' => 'Lato',
			'explore.season.fall' => 'Jesień',
			'explore.season.withYear' => ({required Object season, required Object year}) => '${season} ${year}',
			'explore.format.tv' => 'TV',
			'explore.format.tvShort' => 'Krótkometrażowy film TV',
			'explore.format.movie' => 'Film',
			'explore.format.special' => 'Odcinek specjalny',
			'explore.format.ova' => 'OVA',
			'explore.format.ona' => 'ONA',
			'explore.format.music' => 'Muzyka',
			'explore.format.other' => 'Inne',
			'explore.sourceMaterial.original' => 'Oryginał',
			'explore.sourceMaterial.manga' => 'Manga',
			'explore.sourceMaterial.lightNovel' => 'Light novel',
			'explore.sourceMaterial.novel' => 'Powieść',
			'explore.sourceMaterial.visualNovel' => 'Visual novel',
			'explore.sourceMaterial.game' => 'Gra',
			'explore.sourceMaterial.webComic' => 'Komiks internetowy',
			'explore.sourceMaterial.musicRelease' => 'Muzyka',
			'explore.sourceMaterial.otherMedia' => 'Inne',
			'explore.creditRole.actor' => 'Aktor',
			'explore.creditRole.director' => 'Reżyser',
			'explore.creditRole.writer' => 'Scenarzysta',
			'explore.creditRole.producer' => 'Producent',
			'explore.creditRole.creator' => 'Twórca',
			'explore.creditRole.composer' => 'Kompozytor',
			'explore.relation.prequel' => 'Prequel',
			'explore.relation.sequel' => 'Sequel',
			'explore.relation.sideStory' => 'Poboczna historia',
			'explore.relation.spinOff' => 'Spin-off',
			'explore.relation.alternativeVersion' => 'Wersja alternatywna',
			'explore.relation.summary' => 'Streszczenie',
			'explore.relation.parentStory' => 'Historia pierwotna',
			'explore.relation.adaptation' => 'Adaptacja',
			'explore.relation.other' => 'Powiązane',
			'explore.broadcast' => ({required Object day, required Object time}) => 'Emisja ${day} o ${time}',
			'explore.broadcastWithZone' => ({required Object day, required Object time, required Object timezone}) => 'Emisja ${day} o ${time} ${timezone}',
			'explore.detail.originalTitle' => 'Tytuł oryginalny',
			'explore.detail.alsoKnownAs' => 'Znany również jako',
			'explore.detail.studios' => 'Studia',
			'explore.detail.country' => 'Kraj',
			'explore.detail.language' => 'Język',
			'explore.detail.released' => 'Premiera',
			'explore.detail.physicalRelease' => 'Na nośniku',
			'explore.detail.ended' => 'Zakończony',
			'explore.detail.addedOn' => ({required Object date}) => 'Dodano ${date}',
			'explore.detail.yourRating' => 'Twoja ocena',
			'explore.detail.budget' => 'Budżet',
			'explore.detail.revenue' => 'Przychody z kin',
			'explore.detail.contentAdvisory' => 'Klasyfikacja wiekowa',
			'explore.detail.tags' => 'Tagi',
			'explore.detail.revealSpoilerTags' => 'Pokaż tagi zawierające spoilery',
			'explore.detail.links' => 'Linki',
			'explore.detail.watchOn' => 'Oglądaj na',
			'explore.detail.watchTrailer' => 'Obejrzyj zwiastun',
			'explore.detail.openOn' => ({required Object site}) => 'Otwórz na ${site}',
			'explore.detail.crew' => 'Obsada i ekipa',
			'explore.detail.ratings' => 'Oceny',
			'explore.detail.schedule' => 'Harmonogram',
			'explore.detail.recommendedByUsers' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n, one: 'Polecany przez ${n} użytkownika', few: 'Polecany przez ${n} użytkowników', many: 'Polecany przez ${n} użytkowników', other: 'Polecany przez ${n} użytkownika', ), 
			'explore.detail.recommendedBy' => ({required Object who}) => 'Polecany przez ${who}',
			'explore.detail.favoritedBy' => ({required Object who}) => 'Dodany do ulubionych przez ${who}',
			'explore.detail.unairedEpisodes' => ({required Object n}) => '${n} jeszcze nie wyemitowano',
			'explore.detail.recommendedByPercent' => ({required Object percent}) => 'Polecany przez ${percent} widzów',
			'explore.detail.relatedTitles' => 'Powiązane tytuły',
			'explore.detail.background' => 'Tło',
			'explore.totalResults' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n, one: '${n} wynik', few: '${n} wyniki', many: '${n} wyników', other: '${n} wyniku', ), 
			'liveTv.title' => 'TV na żywo',
			'liveTv.guide' => 'Przewodnik',
			'liveTv.noChannels' => 'Brak dostępnych kanałów',
			'liveTv.noDvr' => 'Brak skonfigurowanego DVR na żadnym serwerze',
			'liveTv.serverUnavailable' => 'Serwer telewizji na żywo jest niedostępny.',
			'liveTv.serverNotConnected' => 'Serwer telewizji na żywo nie jest połączony.',
			'liveTv.noPrograms' => 'Brak danych o programach',
			'liveTv.liveStreamFailed' => 'Transmisja na żywo nie powiodła się',
			'liveTv.unknownProgram' => 'Nieznany program',
			'liveTv.unknownHub' => 'Nieznane',
			'liveTv.unknownError' => 'Nieznany błąd',
			'liveTv.channelNumber' => ({required Object number}) => 'Kanał ${number}',
			'liveTv.unknownChannel' => 'Nieznany kanał',
			'liveTv.live' => 'NA ŻYWO',
			'liveTv.reloadGuide' => 'Odśwież przewodnik',
			'liveTv.searchGuide' => 'Szukaj w przewodniku',
			'liveTv.searchHint' => 'Szukaj kanałów i programów',
			'liveTv.searchNoResults' => ({required Object query}) => 'Brak dopasowań dla "${query}"',
			'liveTv.channelsSection' => 'Kanały',
			'liveTv.programsSection' => 'Programy',
			'liveTv.now' => 'Teraz',
			'liveTv.today' => 'Dzisiaj',
			'liveTv.tomorrow' => 'Jutro',
			'liveTv.midnight' => 'Północ',
			'liveTv.overnight' => 'Nocą',
			'liveTv.morning' => 'Rano',
			'liveTv.daytime' => 'W ciągu dnia',
			'liveTv.evening' => 'Wieczorem',
			'liveTv.lateNight' => 'Późna noc',
			'liveTv.whatsOn' => 'Co leci',
			'liveTv.watchChannel' => 'Oglądaj kanał',
			'liveTv.favorites' => 'Ulubione',
			'liveTv.reorderFavorites' => 'Zmień kolejność ulubionych',
			'liveTv.noFavoriteChannels' => 'Brak ulubionych kanałów',
			'liveTv.noFavoriteChannelsHint' => 'Pokaż wszystkie kanały, a następnie naciśnij i przytrzymaj kanał, aby dodać go do ulubionych.',
			'liveTv.showAllChannels' => 'Pokaż wszystkie kanały',
			'liveTv.favoritesLoadFailed' => 'Nie udało się wczytać ulubionych. Sprawdź połączenie i spróbuj ponownie.',
			'liveTv.favoritesUpdateFailed' => 'Nie udało się zaktualizować ulubionych. Sprawdź połączenie i spróbuj ponownie.',
			'liveTv.joinSession' => 'Dołącz do trwającej sesji',
			'liveTv.watchFromStart' => ({required Object minutes}) => 'Oglądaj od początku (${minutes} min temu)',
			'liveTv.watchLive' => 'Oglądaj na żywo',
			'liveTv.goToLive' => 'Przejdź do transmisji na żywo',
			'liveTv.record' => 'Nagraj',
			'liveTv.recordEpisode' => 'Nagraj odcinek',
			'liveTv.recordSeries' => 'Nagraj serial',
			'liveTv.recordOptions' => 'Opcje nagrywania',
			'liveTv.saveTo' => 'Zapisz w',
			'liveTv.recordings' => 'Nagrania',
			'liveTv.scheduledRecordings' => 'Zaplanowane',
			'liveTv.recordingRules' => 'Reguły nagrywania',
			'liveTv.noScheduledRecordings' => 'Brak zaplanowanych nagrań',
			'liveTv.manageRecording' => 'Zarządzaj nagraniem',
			'liveTv.cancelRecording' => 'Anuluj nagrywanie',
			'liveTv.cancelRecordingTitle' => 'Anulować to nagrywanie?',
			'liveTv.cancelRecordingMessage' => ({required Object title}) => '${title} nie będzie już nagrywane.',
			'liveTv.deleteRule' => 'Usuń regułę',
			'liveTv.deleteRuleTitle' => 'Usunąć regułę nagrywania?',
			'liveTv.deleteRuleMessage' => ({required Object title}) => 'Przyszłe odcinki ${title} nie będą nagrywane.',
			'liveTv.recordingScheduled' => 'Nagrywanie zaplanowane',
			'liveTv.alreadyScheduled' => 'Ten program jest już zaplanowany',
			'liveTv.dvrAdminRequired' => 'Ustawienia DVR wymagają konta administratora',
			'liveTv.recordingFailed' => 'Nie można zaplanować nagrywania',
			'liveTv.recordingTargetMissing' => 'Nie można określić biblioteki nagrań',
			'liveTv.recordNotAvailable' => 'Nagrywanie niedostępne dla tego programu',
			'liveTv.recordingCancelled' => 'Nagrywanie anulowane',
			'liveTv.recordingRuleDeleted' => 'Reguła nagrywania usunięta',
			'liveTv.processRecordingRules' => 'Ponów ocenę reguł',
			'liveTv.recordingInProgress' => 'Trwa nagrywanie',
			'liveTv.recordingsCount' => ({required Object count}) => '${count} zaplanowanych',
			'liveTv.editRule' => 'Edytuj regułę',
			'liveTv.editRuleAction' => 'Edytuj',
			'liveTv.recordingRuleUpdated' => 'Reguła nagrywania zaktualizowana',
			'liveTv.guideReloadRequested' => 'Zażądano odświeżenia przewodnika',
			'liveTv.guideReloadFailed' => 'Nie udało się odświeżyć przewodnika',
			'liveTv.rulesProcessRequested' => 'Zażądano ponownej oceny reguł',
			'liveTv.rulesProcessFailed' => 'Nie udało się ponownie przetworzyć reguł nagrywania',
			'liveTv.recordShow' => 'Nagraj program',
			'liveTv.recordSettings.startEarly' => 'Zacznij wcześniej (sekundy)',
			'liveTv.recordSettings.endLate' => 'Zakończ później (sekundy)',
			'liveTv.recordSettings.newOnly' => 'Tylko nowe odcinki',
			'liveTv.recordSettings.anyChannel' => 'Nagrywaj na dowolnym kanale',
			'liveTv.recordSettings.anyTime' => 'Nagrywaj o dowolnej porze',
			'liveTv.recordSettings.skipInLibrary' => 'Pomijaj odcinki już obecne w bibliotece',
			'liveTv.recordSettings.keepUpTo' => 'Odcinki do zachowania',
			'liveTv.recordSettings.keepUpToHint' => '0 zachowuje wszystkie odcinki',
			'liveTv.startingInMinutes' => ({required Object minutes}) => 'Rozpocznie się za ${minutes} min',
			'liveTv.dayAtTime' => ({required Object day, required Object time}) => '${day} o ${time}',
			'liveTv.invalidPlaybackData' => ({required Object product}) => '${product} zwrócił nieprawidłowe dane odtwarzania TV na żywo',
			'liveTv.failedToStartChannel' => 'Nie udało się uruchomić kanału na żywo',
			'liveTv.failedToBuildStreamUrl' => 'Nie udało się utworzyć adresu URL strumienia',
			'liveTv.playbackStartFailed' => ({required Object reason}) => 'Nie udało się uruchomić kanału: ${reason}',
			'liveTv.channelSwitchFailed' => ({required Object reason}) => 'Nie udało się przełączyć kanału: ${reason}',
			'collections.title' => 'Kolekcje',
			'collections.collection' => 'Kolekcja',
			'collections.empty' => 'Kolekcja jest pusta',
			'collections.deleteCollection' => 'Usuń kolekcję',
			'collections.deleteConfirm' => ({required Object title}) => 'Usunąć "${title}"? Tego nie można cofnąć.',
			'collections.deleted' => 'Kolekcja usunięta',
			'collections.deleteFailed' => 'Nie udało się usunąć kolekcji',
			'collections.deleteFailedWithError' => ({required Object error}) => 'Nie udało się usunąć kolekcji: ${error}',
			'collections.selectCollection' => 'Wybierz kolekcję',
			'collections.collectionName' => 'Nazwa kolekcji',
			'collections.enterCollectionName' => 'Wprowadź nazwę kolekcji',
			'collections.addedToCollection' => 'Dodano do kolekcji',
			'collections.errorAddingToCollection' => 'Nie udało się dodać do kolekcji',
			'collections.created' => 'Kolekcja utworzona',
			'collections.removeFromCollection' => 'Usuń z kolekcji',
			'collections.removeFromCollectionConfirm' => ({required Object title}) => 'Usunąć "${title}" z tej kolekcji?',
			'collections.removedFromCollection' => 'Usunięto z kolekcji',
			'collections.removeFromCollectionFailed' => 'Nie udało się usunąć z kolekcji',
			'collections.removeFromCollectionError' => ({required Object error}) => 'Błąd usuwania z kolekcji: ${error}',
			'collections.searchCollections' => 'Szukaj kolekcji...',
			'playlists.title' => 'Playlisty',
			'playlists.playlist' => 'Playlista',
			'playlists.noPlaylists' => 'Nie znaleziono playlist',
			'playlists.create' => 'Utwórz playlistę',
			'playlists.playlistName' => 'Nazwa playlisty',
			'playlists.enterPlaylistName' => 'Wprowadź nazwę playlisty',
			'playlists.delete' => 'Usuń playlistę',
			'playlists.removeItem' => 'Usuń z playlisty',
			'playlists.smartPlaylist' => 'Inteligentna playlista',
			'playlists.itemCount' => ({required Object count}) => '${count} elementów',
			'playlists.oneItem' => '1 element',
			'playlists.emptyPlaylist' => 'Ta playlista jest pusta',
			'playlists.deleteConfirm' => 'Usunąć playlistę?',
			'playlists.deleteMessage' => ({required Object name}) => 'Czy na pewno chcesz usunąć "${name}"?',
			'playlists.created' => 'Playlista utworzona',
			'playlists.deleted' => 'Playlista usunięta',
			'playlists.itemAdded' => 'Dodano do playlisty',
			'playlists.itemRemoved' => 'Usunięto z playlisty',
			'playlists.selectPlaylist' => 'Wybierz playlistę',
			'playlists.searchPlaylists' => 'Szukaj playlist...',
			'playlists.errorCreating' => 'Nie udało się utworzyć playlisty',
			'playlists.errorDeleting' => 'Nie udało się usunąć playlisty',
			'playlists.errorLoading' => 'Nie udało się załadować playlist',
			'playlists.errorAdding' => 'Nie udało się dodać do playlisty',
			'playlists.errorReordering' => 'Nie udało się zmienić kolejności elementu playlisty',
			'playlists.errorRemoving' => 'Nie udało się usunąć z playlisty',
			'music.classicView' => 'Klasyczny',
			'music.vinylView' => 'Winyl',
			'music.goToAlbum' => 'Przejdź do albumu',
			'music.goToArtist' => 'Przejdź do wykonawcy',
			'music.instantMix' => 'Miks błyskawiczny',
			'music.playNext' => 'Odtwórz następny',
			'music.addToQueue' => 'Dodaj do kolejki',
			'music.discNumber' => ({required Object n}) => 'Płyta ${n}',
			'music.trackCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n, one: '${n} utwór', few: '${n} utwory', many: '${n} utworów', other: '${n} utworu', ), 
			'music.nowPlaying' => 'Teraz odtwarzane',
			'music.playingFrom' => ({required Object title}) => 'Odtwarzanie z ${title}',
			'music.queue' => 'Kolejka',
			'music.clearQueue' => 'Wyczyść kolejkę',
			'music.lyrics' => 'Tekst utworu',
			'music.noLyrics' => 'Brak tekstu utworu',
			'music.sleepTimer' => 'Wyłącznik czasowy',
			'music.sleepTimerEndOfTrack' => 'Koniec utworu',
			'music.sleepTimerMinutes' => ({required Object n}) => '${n} minut',
			'music.stopPlayback' => 'Zatrzymaj odtwarzanie',
			'music.previousTrack' => 'Poprzedni utwór',
			'music.nextTrack' => 'Następny utwór',
			'music.repeat' => 'Powtarzaj',
			'music.repeatAll' => 'Powtarzaj wszystko',
			'music.repeatOne' => 'Powtarzaj jeden',
			'music.instantMixNoServer' => 'Brak dostępnego serwera dla szybkiego miksu',
			'music.instantMixFailed' => 'Nie udało się wczytać miksu błyskawicznego',
			'music.instantMixEmpty' => 'Miks błyskawiczny nie zwrócił żadnych utworów',
			'music.noAudioUrl' => ({required Object track}) => 'Brak dostępnego adresu URL audio dla utworu ${track}',
			'music.discography.singlesAndEps' => 'Single i EP',
			'music.discography.live' => 'Na żywo',
			'music.discography.compilations' => 'Kompilacje',
			'watchTogether.title' => 'Oglądaj razem',
			'watchTogether.description' => 'Oglądaj treści wspólnie z rodziną i znajomymi dzięki synchronizacji odtwarzania',
			'watchTogether.createRoom' => 'Utwórz pokój',
			'watchTogether.creatingRoom' => 'Tworzenie pokoju...',
			'watchTogether.joinRoom' => 'Dołącz do pokoju',
			'watchTogether.joiningRoom' => 'Łączenie pokoju...',
			'watchTogether.connecting' => 'Łączenie...',
			'watchTogether.relayPublic' => 'Pokoje korzystają z publicznych przekaźników Open Watch Party.',
			'watchTogether.relayCustom' => ({required Object url}) => 'Pokoje korzystają z przekaźnika pod adresem ${url}.',
			'watchTogether.recentRooms' => 'Ostatnie pokoje',
			'watchTogether.roomActions' => 'Działania w pokoju',
			'watchTogether.renameRoom' => 'Zmień nazwę pokoju',
			'watchTogether.removeRoom' => 'Usuń',
			'watchTogether.enterRoomCode' => 'Wprowadź 6-znakowy kod otrzymany od hosta.',
			'watchTogether.roomCode' => 'Kod pokoju',
			'watchTogether.paste' => 'Wklej',
			'watchTogether.noCodeInClipboard' => 'Schowek nie zawiera kodu pokoju',
			'watchTogether.copyCode' => 'Skopiuj kod',
			'watchTogether.codeCopied' => 'Kod pokoju został skopiowany',
			'watchTogether.shareInvite' => 'Udostępnij zaproszenie',
			'watchTogether.qrShare' => 'Udostępnij kod QR',
			'watchTogether.qrHint' => 'Zeskanuj za pomocą aplikacji Luroka, aby dołączyć do tego pokoju.',
			'watchTogether.phasePlaying' => 'Gra',
			'watchTogether.phasePaused' => 'Wstrzymano',
			'watchTogether.phaseWaiting' => 'Czekam na wszystkich',
			'watchTogether.inviteCopied' => 'Zaproszenie skopiowane. Wklej go do wiadomości.',
			'watchTogether.inviteMessage' => ({required Object code}) => 'Dołącz do mojego pokoju Watch Together w Luroka: luroka://watch?code=${code} — lub otwórz Watch Together i wpisz ${code}.',
			'watchTogether.openSessionControls' => 'Otwórz sterowanie sesją „Oglądaj razem”',
			'watchTogether.reconnecting' => 'Ponowne łączenie...',
			'watchTogether.reconnectingDescription' => 'Połączenie zostało zerwane. Automatycznie dołączasz ponownie do pokoju.',
			'watchTogether.connected' => 'Połączono',
			'watchTogether.disconnected' => 'Rozłączony',
			'watchTogether.youAreHost' => 'Jesteś gospodarzem',
			'watchTogether.hostedBy' => ({required Object name}) => 'Gospodarzem jest ${name}',
			'watchTogether.hostControlsPlayback' => 'Gospodarz steruje odtwarzaniem',
			'watchTogether.anyoneCanControl' => 'Każdy może sterować odtwarzaniem',
			'watchTogether.roomLocked' => 'Pokój zamknięty',
			'watchTogether.nowPlaying' => 'Teraz odtwarzane',
			'watchTogether.nothingPlaying' => 'Nic nie gra',
			'watchTogether.nothingPlayingHost' => 'Odtwórz coś z dowolnej biblioteki i udostępnij to w pokoju.',
			'watchTogether.nothingPlayingGuest' => 'Kiedy gospodarz coś odtwarza, otwiera się to tutaj.',
			'watchTogether.notShareable' => 'Ten film wideo nie ma odpowiednika w katalogu, więc mogą go odtwarzać tylko osoby mające dostęp do tego samego serwera.',
			'watchTogether.searching' => 'Szukasz tego filmu w swoich bibliotekach...',
			'watchTogether.yourCopy' => 'Twój egzemplarz',
			'watchTogether.sharingYourCopy' => 'Udostępniasz swoją kopię',
			'watchTogether.playingOtherLength' => ({required Object difference}) => 'Odtwarzam twoją kopię, ${difference}',
			'watchTogether.mismatchTitle' => 'Twój egzemplarz ma inną długość',
			'watchTogether.mismatchDescription' => ({required Object difference}) => 'Twoja najbliższa kopia to ${difference} niż wideo z pokoju. Może to być inny krój lub wersja.',
			'watchTogether.playAnyway' => 'Zagraj mimo wszystko',
			'watchTogether.chooseAnotherCopy' => 'Wybierz inną kopię',
			'watchTogether.dontPlay' => 'Nie graj',
			'watchTogether.unavailableTitle' => 'Nie masz tego filmu',
			'watchTogether.unavailableDescription' => 'Luroka nie mógł znaleźć go w twoich bibliotekach. Wybierz kopię samodzielnie lub wyszukaj ponownie.',
			'watchTogether.chooseCopy' => 'Wybierz kopię',
			'watchTogether.searchAgain' => 'Wyszukaj ponownie',
			'watchTogether.noCandidates' => 'W Twoich bibliotekach nie znaleziono żadnych kopii.',
			'watchTogether.choiceFailed' => 'Nie udało się odtworzyć tej kopii w pokoju',
			'watchTogether.lengthLonger' => ({required Object duration}) => '${duration} dłużej',
			'watchTogether.lengthShorter' => ({required Object duration}) => '${duration} krótszy',
			'watchTogether.lengthSame' => 'Ta sama długość',
			'watchTogether.lengthUnknown' => 'Długość nieznana',
			'watchTogether.joinCurrentPlayback' => 'Dołącz do bieżącego odtwarzania',
			'watchTogether.joinCurrentPlaybackDescription' => 'Wróć do treści oglądanej obecnie przez gospodarza',
			'watchTogether.stopMedia' => 'Zatrzymaj wideo dla wszystkich',
			'watchTogether.syncOffset' => 'Przesunięcie synchronizacji',
			'watchTogether.syncOffsetDescription' => 'Przesuń wideo, jeśli biegnie przed lub za pokojem.',
			'watchTogether.offsetHint' => ({required Object difference}) => 'Twoja kopia to ${difference} niż wideo pokoju.',
			'watchTogether.applyDifference' => ({required Object offset}) => 'Użyj ${offset}',
			'watchTogether.offsetMinusSecond' => '-1 s',
			'watchTogether.offsetMinusTenth' => '-100 ms',
			'watchTogether.offsetPlusTenth' => '+100 ms',
			'watchTogether.offsetPlusSecond' => '+1 s',
			'watchTogether.participants' => 'Uczestnicy',
			'watchTogether.participantCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(n, one: 'Uczestnik ${n}', few: '${n} uczestników', many: '${n} uczestników', other: '${n} uczestników', ), 
			'watchTogether.hostBadge' => 'GOSPODARZ',
			'watchTogether.nameYou' => ({required Object name}) => '${name} (Ty)',
			'watchTogether.playerIdle' => 'Bezczynny',
			'watchTogether.playerLoading' => 'Ładowanie',
			'watchTogether.playerReady' => 'Gotowy',
			'watchTogether.playerBuffering' => 'Buforowanie',
			'watchTogether.matchSearching' => 'Wyszukiwanie',
			'watchTogether.matchMatched' => 'Ma wideo',
			'watchTogether.matchMismatched' => 'Różna długość',
			'watchTogether.matchUnavailable' => 'Nie ma wideo',
			'watchTogether.participantOffset' => ({required Object offset}) => 'Przesunięcie ${offset}',
			'watchTogether.makeHost' => 'Uczyń gospodarzem',
			'watchTogether.makeHostQuestion' => 'Przekazać rolę gospodarza?',
			'watchTogether.makeHostConfirm' => ({required Object name}) => '${name} będzie sterować odtwarzaniem i prowadzić sesję dla wszystkich.',
			'watchTogether.transfer' => 'Przekaż',
			'watchTogether.removeParticipant' => 'Usuń z pokoju',
			'watchTogether.removeParticipantQuestion' => ({required Object name}) => 'Usunąć ${name}?',
			'watchTogether.removeParticipantConfirm' => ({required Object name}) => '${name} opuszcza pokój. Mogą dołączyć ponownie za pomocą kodu, chyba że zamkniesz pokój.',
			'watchTogether.remove' => 'Usuń',
			'watchTogether.roomSettings' => 'Ustawienia pokoju',
			'watchTogether.letEveryoneControl' => 'Pozwól wszystkim kontrolować odtwarzanie',
			'watchTogether.lockRoom' => 'Pokój na zamek',
			'watchTogether.lockRoomDescription' => 'Nikt nowy nie może dołączyć',
			'watchTogether.leaveRoom' => 'Opuść pokój',
			'watchTogether.leaveRoomQuestion' => 'Opuścić pokój?',
			'watchTogether.leaveRoomConfirm' => 'Możesz dołączyć ponownie, podając kod pokoju.',
			'watchTogether.leave' => 'Opuść',
			'watchTogether.endRoom' => 'Pokój końcowy',
			'watchTogether.endRoomQuestion' => 'Pokój końcowy?',
			'watchTogether.endRoomConfirm' => 'To kończy pokój dla wszystkich.',
			'watchTogether.end' => 'Zakończ',
			'watchTogether.playBlockedTitle' => 'Odtwarzanie nie rozpoczęło się',
			'watchTogether.playBlockedDescription' => 'Naciśnij przycisk odtwarzania, aby rozpocząć oglądanie w pokoju.',
			'watchTogether.notices.pressedPlay' => ({required Object name}) => '${name} nacisnął przycisk odtwarzania',
			'watchTogether.notices.playbackStarted' => 'Rozpoczęło się odtwarzanie',
			'watchTogether.notices.paused' => ({required Object name}) => '${name} wstrzymał',
			'watchTogether.notices.playbackPaused' => 'Odtwarzanie wstrzymane',
			'watchTogether.notices.jumpedTo' => ({required Object name, required Object position}) => '${name} przeskoczył do ${position}',
			'watchTogether.notices.roomJumpedTo' => ({required Object position}) => 'Przeskoczyłem do ${position}',
			'watchTogether.notices.changedSpeed' => ({required Object name, required Object speed}) => '${name} ustawił prędkość na ${speed}',
			'watchTogether.notices.speedChanged' => ({required Object speed}) => 'Prędkość ustawiona na ${speed}',
			'watchTogether.notices.startedMedia' => ({required Object name, required Object title}) => '${name} uruchomiono ${title}',
			'watchTogether.notices.mediaStarted' => ({required Object title}) => 'Teraz gram w ${title}',
			'watchTogether.notices.stoppedMedia' => ({required Object name}) => '${name} zatrzymał wideo',
			'watchTogether.notices.mediaStopped' => 'Film się zatrzymał',
			'watchTogether.notices.waitingFor' => ({required Object name}) => 'Oczekiwanie na ${name}...',
			'watchTogether.notices.waitingForSomeone' => 'Czekam aż ktoś się zgłosi...',
			'watchTogether.notices.finished' => 'Skończone',
			'watchTogether.notices.hostChangedTo' => ({required Object name}) => '${name} jest teraz gospodarzem',
			'watchTogether.notices.youAreNowHost' => 'Jesteś teraz gospodarzem',
			'watchTogether.notices.joined' => ({required Object name}) => '${name} dołączył',
			'watchTogether.notices.left' => ({required Object name}) => '${name} opuścił',
			'watchTogether.notices.controlRefused' => 'Tylko gospodarz może sterować odtwarzaniem',
			'watchTogether.notices.searchFailed' => 'Nie można przeszukać niektórych serwerów pod kątem wideo pokoju',
			'watchTogether.notices.playBlocked' => 'Naciśnij przycisk odtwarzania, aby rozpocząć',
			'watchTogether.notices.shareFailed' => 'Nie udało się udostępnić tego filmu w pokoju',
			'watchTogether.notices.notShared' => 'Pobrane filmy nie są udostępniane w pokoju',
			'watchTogether.notices.openFailed' => 'Nie udało się otworzyć wideo z pokoju',
			'watchTogether.ended.ended' => 'Gospodarz zakończył pokój',
			'watchTogether.ended.kicked' => 'Zostałeś usunięty z pokoju',
			'watchTogether.ended.expired' => 'Pokój wygasł',
			'watchTogether.ended.replaced' => 'Dołączyłeś do tego pokoju na innym urządzeniu',
			'watchTogether.ended.lost' => 'Straciłem połączenie z pokojem',
			'watchTogether.errors.invalidCode' => 'To nie jest kod do pokoju. Kody składają się z 6 liter i cyfr, bez 0, 1, I, L i O.',
			'watchTogether.errors.roomNotFound' => 'Żaden pokój nie ma tego kodu. Być może to się skończyło.',
			'watchTogether.errors.roomFull' => 'Ten pokój jest pełny.',
			'watchTogether.errors.roomLocked' => 'Gospodarz zamknął ten pokój.',
			'watchTogether.errors.relayFull' => 'Oglądaj razem jest teraz zajęty. Spróbuj ponownie później.',
			'watchTogether.errors.unreachable' => 'Nie udało się połączyć z przekaźnikiem Watch Together. Sprawdź swoje połączenie.',
			'watchTogether.errors.rateLimited' => 'Zbyt wiele prób. Poczekaj chwilę i spróbuj ponownie.',
			'watchTogether.errors.clientBlocked' => 'Ta wersja Luroka nie może korzystać z przekaźnika. Zaktualizuj aplikację.',
			'watchTogether.errors.forbidden' => 'Może to zrobić tylko gospodarz.',
			'watchTogether.errors.notInRoom' => 'Nie jesteś w pokoju.',
			'watchTogether.errors.alreadyInRoom' => 'Jesteś już w pokoju.',
			'watchTogether.errors.resumeFailed' => 'Nie udało się ponownie dołączyć do pokoju.',
			'watchTogether.errors.unsupported' => 'Przekaźnik tego nie obsługuje.',
			'watchTogether.errors.generic' => 'Coś poszło nie tak. Spróbuj ponownie.',
			'watchTogether.untitledEpisode' => ({required Object number}) => 'Odcinek ${number}',
			'downloads.title' => 'Pobrania',
			'downloads.manage' => 'Zarządzaj',
			'downloads.tvShows' => 'Seriale TV',
			'downloads.movies' => 'Filmy',
			'downloads.music' => 'Muzyka',
			'downloads.tracksQueued' => ({required Object count}) => '${count} utworów w kolejce do pobrania',
			'downloads.noDownloads' => 'Brak pobrań',
			'downloads.noDownloadsDescription' => 'Pobrane treści pojawią się tutaj do oglądania offline',
			'downloads.downloadNow' => 'Pobierz',
			'downloads.deleteDownload' => 'Usuń pobranie',
			'downloads.retryDownload' => 'Ponów pobieranie',
			'downloads.downloadQueued' => 'Pobranie w kolejce',
			'downloads.downloadResumed' => 'Pobieranie wznowione',
			'downloads.serverErrorBitrate' => 'Błąd serwera: plik może przekraczać zdalny limit bitrate',
			'downloads.storageFull' => 'Pobieranie zostało zatrzymane, aby chronić wolne miejsce. Zwolnij miejsce lub wybierz inną lokalizację pobierania, a następnie spróbuj ponownie.',
			'downloads.storageUnavailable' => 'Pobieranie zostało zatrzymane, ponieważ nie można sprawdzić dostępnego miejsca. Sprawdź lokalizację pobierania i spróbuj ponownie.',
			'downloads.episodesQueued' => ({required Object count}) => '${count} odcinków w kolejce pobierania',
			'downloads.downloadDeleted' => 'Pobranie usunięte',
			'downloads.deleteConfirm' => ({required Object title}) => 'Usunąć "${title}" z tego urządzenia?',
			'downloads.deleteCollectionDownloads' => 'Usuń pobrane pliki',
			'downloads.deleteCollectionDownloadsConfirm' => ({required Object title}) => 'Usunąć wszystkie pliki pobrane w „${title}” z tego urządzenia?',
			'downloads.collectionDownloadsDeleted' => 'Pliki do pobrania usunięte',
			'downloads.cancelledDownloadTitle' => 'Anulowane pobieranie',
			'downloads.cancelledDownloadMessage' => 'To pobieranie zostało anulowane. Co chcesz zrobić?',
			'downloads.allEpisodesAlreadyDownloaded' => 'Wszystkie odcinki są już pobrane',
			'downloads.resumeDownload' => 'Wznów pobieranie',
			'downloads.cancelledDownload' => 'Anulowane pobieranie',
			'downloads.syncingFile' => ({required Object file, required Object status}) => '${file} (synchronizowanie ${status})',
			'downloads.downloadedFileClickToComplete' => ({required Object file}) => 'Pobrano ${file} — kliknij, aby dokończyć',
			'downloads.partialDownloadClickToComplete' => 'Pobrano częściowo — kliknij, aby dokończyć',
			'downloads.deleting' => 'Usuwanie...',
			'downloads.deletingWithProgress' => ({required Object title, required Object current, required Object total}) => 'Usuwanie ${title}... (${current} z ${total})',
			'downloads.queuedTooltip' => 'W kolejce',
			'downloads.queuedFilesTooltip' => ({required Object files}) => 'W kolejce: ${files}',
			'downloads.downloadingTooltip' => 'Pobieranie...',
			'downloads.downloadingFilesTooltip' => ({required Object files}) => 'Pobieranie ${files}',
			'downloads.noDownloadsTree' => 'Brak pobrań',
			'downloads.pauseAll' => 'Wstrzymaj wszystko',
			'downloads.resumeAll' => 'Wznów wszystko',
			'downloads.retryAll' => 'Spróbuj ponownie',
			'downloads.retryFailed' => 'Ponów nieudane pobieranie',
			'downloads.deleteAll' => 'Usuń wszystko',
			'downloads.selectVersion' => 'Wybierz wersję',
			'downloads.allEpisodes' => 'Wszystkie odcinki',
			'downloads.unwatchedOnly' => 'Tylko nieobejrzane',
			'downloads.nextNUnwatched' => ({required Object count}) => 'Następne ${count} nieobejrzanych',
			'downloads.customAmount' => 'Własna liczba...',
			'downloads.includeSpecials' => 'Uwzględnij odcinki specjalne',
			'downloads.howManyEpisodes' => 'Ile odcinków?',
			'downloads.invalidEpisodeCount' => 'Wprowadź prawidłową liczbę odcinków.',
			'downloads.keepSynced' => 'Synchronizuj na bieżąco',
			'downloads.downloadOnce' => 'Pobierz raz',
			'downloads.keepNUnwatched' => ({required Object count}) => 'Zachowaj ${count} nieobejrzanych',
			'downloads.editSyncRule' => 'Edytuj regułę synchronizacji',
			'downloads.removeSyncRule' => 'Usuń regułę synchronizacji',
			'downloads.removeSyncRuleConfirm' => ({required Object title}) => 'Zatrzymać synchronizację "${title}"? Pobrane odcinki zostaną zachowane.',
			'downloads.removeListSyncRuleConfirm' => ({required Object title}) => 'Zatrzymać synchronizację "${title}"?',
			'downloads.deleteSyncRuleDownloads' => 'Usuń również powiązane pobrania',
			'downloads.deleteSyncRuleDownloadsDescription' => 'Pobrania używane przez inną regułę synchronizacji lub profil zostaną zachowane.',
			'downloads.syncRuleCreated' => ({required Object count}) => 'Reguła synchronizacji utworzona — zachowywanie ${count} nieobejrzanych odcinków',
			'downloads.syncRuleUpdated' => 'Reguła synchronizacji zaktualizowana',
			'downloads.syncRuleRemoved' => 'Reguła synchronizacji usunięta',
			'downloads.syncRuleAndDownloadsRemoved' => 'Usunięto regułę synchronizacji i powiązane pobrania',
			'downloads.syncRuleCleanupBusy' => 'Reguły synchronizacji są aktualnie aktualizowane. Spróbuj ponownie za chwilę.',
			'downloads.syncRuleCleanupUnavailable' => 'Nie udało się bezpiecznie zidentyfikować powiązanych pobrań. Połącz się ponownie z serwerem i spróbuj ponownie albo usuń regułę bez usuwania pobrań.',
			'downloads.syncedNewEpisodes' => ({required Object count, required Object title}) => 'Zsynchronizowano ${count} nowych odcinków dla ${title}',
			'downloads.activeSyncRules' => 'Reguły synchronizacji',
			'downloads.noSyncRules' => 'Brak reguł synchronizacji',
			'downloads.manageSyncRule' => 'Zarządzaj synchronizacją',
			'downloads.editEpisodeCount' => 'Liczba odcinków',
			'downloads.editSyncFilter' => 'Filtr synchronizacji',
			'downloads.syncAllItems' => 'Synchronizacja wszystkich elementów',
			'downloads.syncUnwatchedItems' => 'Synchronizacja nieobejrzanych elementów',
			'downloads.syncRuleServerContext' => ({required Object server, required Object status}) => 'Serwer: ${server} • ${status}',
			'downloads.syncRuleAvailable' => 'Dostępne',
			'downloads.syncRuleOffline' => 'Brak połączenia',
			'downloads.syncRuleSignInRequired' => 'Wymagane logowanie',
			'downloads.syncRuleAccessDenied' => 'Odmowa dostępu',
			'downloads.syncRuleNotAvailableForProfile' => 'Niedostępne dla bieżącego profilu',
			'downloads.syncRuleUnknownServer' => 'Nieznany serwer',
			'downloads.syncRuleListCreated' => 'Utworzono regułę synchronizacji',
			'downloads.backgroundWarning.bannerBlocked' => 'Po opuszczeniu aplikacji pobieranie zostanie zatrzymane',
			'downloads.backgroundWarning.bannerDegraded' => 'Pobieranie w tle może być ograniczone',
			'downloads.backgroundWarning.bannerAction' => 'Szczegóły',
			'downloads.backgroundWarning.sheetTitle' => 'Pobieranie w tle jest zablokowane',
			'downloads.backgroundWarning.sheetTitleDegraded' => 'Pobieranie w tle może być ograniczone',
			'downloads.backgroundWarning.sheetIntro' => 'Android uniemożliwia Luroka niezawodne pobieranie plików w tle.',
			'downloads.backgroundWarning.sheetIntroDegraded' => 'Twoje urządzenie ogranicza możliwość pobierania w tle przez Luroka.',
			'downloads.backgroundWarning.reasonBackgroundRestricted' => 'Działanie Luroka w tle jest ograniczone. Ustaw użycie baterii lub działanie w tle na „Bez ograniczeń”.',
			'downloads.backgroundWarning.reasonStandbyRestricted' => 'Android umieścił Luroka w ograniczonym trybie gotowości. Ustaw użycie baterii na „Bez ograniczeń”.',
			'downloads.backgroundWarning.reasonDownloadChannelBlocked' => 'Powiadomienia o pobieraniu są wyłączone, więc postęp i opcje sterowania mogą być niedostępne.',
			'downloads.backgroundWarning.reasonNotificationsDisabled' => 'Powiadomienia są wyłączone. W Android 13 lub nowszym są wymagane przy długim pobieraniu w tle.',
			'downloads.backgroundWarning.reasonDataSaver' => 'Oszczędzanie danych jest włączone, co blokuje pobieranie w tle przez mobilną transmisję danych. Pobieranie powinno nadal działać przez Wi-Fi.',
			'downloads.backgroundWarning.reasonOemUnknown' => 'Pobieranie wielokrotnie przerywało się, gdy Luroka działało w tle. Sprawdź ustawienia baterii lub działania w tle dla Luroka.',
			'downloads.backgroundWarning.openSettings' => 'Otwórz ustawienia',
			'downloads.backgroundWarning.stillNotWorking' => 'Pomoc dla Twojego urządzenia',
			'downloads.backgroundWarning.stillNotWorkingDescription' => 'Zobacz instrukcje dla swojego urządzenia lub, jeśli problem nadal występuje, wyślij log przez Ustawienia › Pokaż logi.',
			'downloads.backgroundWarning.dialogTitle' => 'Pobieranie może się nie zakończyć',
			'downloads.backgroundWarning.dialogDownloadAnyway' => 'Pobierz mimo to',
			'downloads.backgroundWarning.dialogFixFirst' => 'Najpierw rozwiąż problem',
			'downloads.backgroundWarning.statusTile' => 'Pobieranie w tle',
			'downloads.backgroundWarning.statusOk' => 'Działanie w tle jest dozwolone',
			'downloads.backgroundWarning.statusBlocked' => 'Zablokowane przez ustawienia systemu',
			'downloads.backgroundWarning.statusDegraded' => 'Ograniczone przez ustawienia systemu',
			'downloads.backgroundWarning.statusUnknown' => 'Jeszcze nie sprawdzono',
			'downloads.backgroundWarning.settingsUnavailable' => 'Nie udało się otworzyć ustawień systemowych na tym urządzeniu',
			'downloads.backgroundWarning.linkUnavailable' => 'Nie udało się otworzyć dontkillmyapp.com na tym urządzeniu',
			'downloads.options' => 'Opcje pobrań',
			'downloads.groupings.library' => 'Biblioteka',
			'downloads.groupings.collections' => 'Kolekcje',
			'downloads.unknownLibrary' => 'Nieznana biblioteka',
			'downloads.unknownShow' => 'Nieznany serial',
			'downloads.unknownSeason' => 'Nieznany sezon',
			'downloads.unknownAlbum' => 'Nieznany album',
			'downloads.completedOfTotal' => ({required Object completed, required Object total}) => 'Ukończono ${completed}/${total}',
			'downloads.errorFileNotFound' => 'Nie znaleziono pliku (404)',
			'downloads.errorDownloadNotAllowed' => 'Serwer nie zezwala na pobieranie (403)',
			'downloads.errorDownloadFailed' => 'Pobieranie nie powiodło się',
			'downloads.errorDownloadFailedWithReason' => ({required Object reason}) => 'Pobieranie nie powiodło się: ${reason}',
			'downloads.errorHttpStatus' => ({required Object status}) => 'Pobieranie nie powiodło się (HTTP ${status})',
			'downloads.errorPostProcessing' => ({required Object reason}) => 'Przetwarzanie końcowe nie powiodło się: ${reason}',
			'downloads.reasonFileNotSaved' => 'nie udało się zapisać pliku na tym urządzeniu',
			_ => null,
		} ?? switch (path) {
			'downloads.reasonCannotResume' => 'nie udało się wznowić częściowego pobierania',
			'downloads.reasonDeviceStorageFull' => 'na tym urządzeniu zabrakło miejsca',
			'downloads.notificationDownloading' => 'Pobieranie...',
			'downloads.notificationComplete' => 'Pobieranie zakończone',
			'downloads.notificationPaused' => 'Pobieranie wstrzymane',
			'shaders.title' => 'Shadery',
			'shaders.noShaderDescription' => 'Bez ulepszenia wideo',
			'shaders.nvscalerDescription' => 'Skalowanie obrazu NVIDIA dla ostrzejszego wideo',
			'shaders.artcnnVariantNeutral' => 'Neutralny',
			'shaders.artcnnVariantDenoise' => 'Odszumianie',
			'shaders.artcnnVariantDenoiseSharpen' => 'Odszumianie + wyostrzanie',
			'shaders.qualityFast' => 'Szybki',
			'shaders.qualityHQ' => 'Wysoka jakość',
			'shaders.mode' => 'Tryb',
			'shaders.importShader' => 'Importuj shader',
			'shaders.customShaderDescription' => 'Niestandardowy shader GLSL',
			'shaders.shaderImported' => 'Shader zaimportowany',
			'shaders.shaderImportFailed' => 'Nie udało się zaimportować shadera',
			'shaders.deleteShader' => 'Usuń shader',
			'shaders.deleteShaderConfirm' => ({required Object name}) => 'Usunąć "${name}"?',
			'companionRemote.title' => 'Pilot',
			'companionRemote.connectedTo' => ({required Object name}) => 'Połączono z ${name}',
			'companionRemote.unknownDevice' => 'Nieznane urządzenie',
			'companionRemote.session.startingServer' => 'Uruchamianie serwera zdalnego...',
			'companionRemote.session.hostAddress' => 'Adres hosta',
			'companionRemote.session.connected' => 'Połączono',
			'companionRemote.session.serverRunning' => 'Serwer zdalny aktywny',
			'companionRemote.session.serverStopped' => 'Serwer zdalny zatrzymany',
			'companionRemote.session.serverRunningDescription' => 'Urządzenia mobilne w Twojej sieci mogą łączyć się z tą aplikacją',
			'companionRemote.session.serverStoppedDescription' => 'Uruchom serwer, aby umożliwić połączenie urządzeń mobilnych',
			'companionRemote.session.usePhoneToControl' => 'Użyj urządzenia mobilnego, aby sterować tą aplikacją',
			'companionRemote.session.startServer' => 'Uruchom serwer',
			'companionRemote.session.stopServer' => 'Zatrzymaj serwer',
			'companionRemote.session.minimize' => 'Minimalizuj',
			'companionRemote.session.manualAddressHint' => 'Ręczny adres połączenia:',
			'companionRemote.pairing.discoveryDescription' => 'Urządzenia Luroka z tym samym kontem Plex pojawią się tutaj',
			'companionRemote.pairing.hostAddressHint' => '192.168.1.100:48632',
			'companionRemote.pairing.connecting' => 'Łączenie...',
			'companionRemote.pairing.searchingForDevices' => 'Szukanie urządzeń...',
			'companionRemote.pairing.noDevicesFound' => 'Nie znaleziono urządzeń w sieci',
			'companionRemote.pairing.noDevicesHint' => 'Otwórz Luroka na komputerze i połącz oba urządzenia z tą samą siecią Wi-Fi',
			'companionRemote.pairing.availableDevices' => 'Dostępne urządzenia',
			'companionRemote.pairing.manualConnection' => 'Połączenie ręczne',
			'companionRemote.pairing.cryptoInitFailed' => 'Nie udało się uruchomić bezpiecznego połączenia. Najpierw zaloguj się do Plex.',
			'companionRemote.pairing.validationHostRequired' => 'Wprowadź adres hosta',
			'companionRemote.pairing.validationHostFormat' => 'Format musi być IP:port (np. 192.168.1.100:48632)',
			'companionRemote.pairing.connectionTimedOut' => 'Limit czasu połączenia. Użyj tej samej sieci na obu urządzeniach.',
			'companionRemote.pairing.sessionNotFound' => 'Nie znaleziono urządzenia. Upewnij się, że Luroka działa na hoście.',
			'companionRemote.pairing.authFailed' => 'Uwierzytelnianie nie powiodło się. Oba urządzenia muszą używać tego samego konta Plex.',
			'companionRemote.pairing.failedToConnect' => ({required Object error}) => 'Nie udało się połączyć: ${error}',
			'companionRemote.remote.disconnectConfirm' => 'Czy chcesz się rozłączyć od sesji zdalnej?',
			'companionRemote.remote.reconnecting' => 'Ponowne łączenie...',
			'companionRemote.remote.attemptOf' => ({required Object current}) => 'Próba ${current} z 5',
			'companionRemote.remote.retryNow' => 'Ponów teraz',
			'companionRemote.remote.tabRemote' => 'Pilot',
			'companionRemote.remote.tabPlay' => 'Odtwórz',
			'companionRemote.remote.tabMore' => 'Więcej',
			'companionRemote.remote.menu' => 'Menu',
			'companionRemote.remote.tabNavigation' => 'Nawigacja',
			'companionRemote.remote.tabDiscover' => 'Odkryj',
			'companionRemote.remote.tabLibraries' => 'Biblioteki',
			'companionRemote.remote.tabSearch' => 'Szukaj',
			'companionRemote.remote.tabDownloads' => 'Pobrania',
			'companionRemote.remote.tabSettings' => 'Ustawienia',
			'companionRemote.remote.previous' => 'Poprzedni',
			'companionRemote.remote.playPause' => 'Odtwórz/wstrzymaj',
			'companionRemote.remote.next' => 'Następny',
			'companionRemote.remote.seekBack' => 'Przewiń wstecz',
			'companionRemote.remote.stop' => 'Zatrzymaj',
			'companionRemote.remote.seekForward' => 'Przewiń w przód',
			'companionRemote.remote.volume' => 'Głośność',
			'companionRemote.remote.volumeDown' => 'Ciszej',
			'companionRemote.remote.volumeUp' => 'Głośniej',
			'companionRemote.remote.fullscreen' => 'Pełny ekran',
			'companionRemote.remote.subtitles' => 'Napisy',
			'companionRemote.remote.audio' => 'Audio',
			'companionRemote.remote.searchHint' => 'Szukaj na komputerze...',
			'companionRemote.errors.noNetworkInterface' => 'Nie znaleziono interfejsu sieciowego',
			'companionRemote.errors.authenticationFailed' => 'Uwierzytelnianie nie powiodło się',
			'companionRemote.errors.serverStartFailed' => ({required Object error}) => 'Nie udało się uruchomić serwera zdalnego: ${error}',
			'companionRemote.errors.commandFailed' => ({required Object error}) => 'Nie udało się wysłać polecenia zdalnego: ${error}',
			'companionRemote.errors.joinTimedOut' => 'Upłynął limit czasu dołączania do sesji',
			'companionRemote.errors.failedToConnectAnyAddress' => 'Nie udało się połączyć z żadnym adresem',
			'companionRemote.errors.connectionLostAfterAttempts' => ({required Object attempts}) => 'Połączenie utracone po ${attempts} próbach',
			'companionRemote.errors.connectionLost' => 'Połączenie utracone',
			'companionRemote.closedBeforeAuth' => 'Połączenie zostało zamknięte przed uwierzytelnieniem',
			'videoSettings.playbackSpeed' => 'Prędkość odtwarzania',
			'videoSettings.normalSpeed' => 'Normalna',
			'videoSettings.sleepTimerActive' => ({required Object duration}) => 'Aktywny (${duration})',
			'videoSettings.zoom' => 'Powiększenie',
			'videoSettings.sleepTimer' => 'Wyłącznik czasowy',
			'videoSettings.audioSync' => 'Synchronizacja audio',
			'videoSettings.resyncPlayback' => 'Ponownie zsynchronizuj odtwarzanie',
			'videoSettings.resyncPlaybackDescription' => 'Odśwież dźwięk i obraz w bieżącej pozycji',
			'videoSettings.resyncPlaybackDone' => 'Zażądano ponownej synchronizacji',
			'videoSettings.resyncPlaybackFailed' => 'Nie udało się zsynchronizować odtwarzania',
			'videoSettings.subtitleSync' => 'Synchronizacja napisów',
			'videoSettings.hdr' => 'HDR',
			'videoSettings.hdrUnsupported' => 'HDR nie jest tutaj dostępny — ten kompozytor pulpitu lub wyjście wideo nie może go przesyłać.',
			'videoSettings.hdrToneMapping' => 'Mapowanie tonów HDR',
			'videoSettings.hdrToneMappingCompositor' => 'Kompozytor',
			'videoSettings.hdrToneMappingCompositorDescription' => 'Przekazuj metadane HDR źródła bez zmian i pozwól kompozytorowi pulpitu je zmapować.',
			'videoSettings.hdrToneMappingPlayer' => 'Odtwarzacz',
			'videoSettings.hdrToneMappingPlayerDescription' => 'Mapuj w odtwarzaczu do szczytowej jasności wyświetlacza, a następnie przekaż kompozytorowi informację o wyniku.',
			'videoSettings.hdrToneMappingFailed' => 'Nie udało się zmienić mapowania tonów HDR — poprzedni tryb nadal jest aktywny.',
			'videoSettings.audioOutput' => 'Wyjście audio',
			'videoSettings.performanceOverlay' => 'Nakładka wydajności',
			'videoSettings.audioOutputDolbyAtmos' => 'Dolby Atmos',
			'videoSettings.audioOutputDolbyAudio' => 'Dolby Audio',
			'videoSettings.audioOutputSurround' => 'Przestrzenny',
			'videoSettings.audioOutputSpatial' => 'Dźwięk przestrzenny',
			'videoSettings.audioOutputStereo' => 'Stereo',
			'videoSettings.audioNormalization' => 'Normalizacja głośności',
			'videoSettings.audioNormalizationDisablesPassthrough' => 'Dekoduje dźwięk do PCM; przekazywanie jest wyłączone, gdy ta opcja jest włączona',
			'performanceOverlay.color' => 'Kolor',
			'performanceOverlay.performance' => 'Wydajność',
			'performanceOverlay.buffer' => 'Bufor',
			'performanceOverlay.app' => 'Aplikacja',
			'performanceOverlay.decoder' => 'Dekoder',
			'performanceOverlay.rawDecoder' => 'Surowy dekoder',
			'performanceOverlay.tunneling' => 'Tunelowanie',
			'performanceOverlay.passthrough' => 'Przekazywanie',
			'performanceOverlay.aspect' => 'Proporcje',
			'performanceOverlay.rotation' => 'Obrót',
			'performanceOverlay.dvSource' => 'Źródło DV',
			'performanceOverlay.dvPath' => 'Ścieżka DV',
			'performanceOverlay.dvRouteDecoder' => 'Dekoder Dolby Vision',
			'performanceOverlay.dvRouteDecoderP81' => 'Dekoder Dolby Vision (P7 → 8.1)',
			'performanceOverlay.dvRouteBaseLayer' => 'Warstwa podstawowa',
			'performanceOverlay.dvRouteBaseLayerHdr10' => 'Warstwa bazowa HDR10',
			'performanceOverlay.dvRouteBaseLayerHlg' => 'Warstwa bazowa HLG',
			'performanceOverlay.dvRouteBaseLayerSdr' => 'Warstwa bazowa SDR',
			'performanceOverlay.dvRouteReshaped' => 'Zmieniony kształt RPU (gpu-next)',
			'performanceOverlay.p7Conversion' => 'Konw. P7',
			'performanceOverlay.sampleRate' => 'Częstotliwość próbkowania',
			'performanceOverlay.pixelFormat' => 'Format pikseli',
			'performanceOverlay.hwFormat' => 'Format HW',
			'performanceOverlay.matrix' => 'Macierz',
			'performanceOverlay.primaries' => 'Barwy podstawowe',
			'performanceOverlay.transfer' => 'Charakterystyka przenoszenia',
			'performanceOverlay.renderFps' => 'FPS renderowania',
			'performanceOverlay.displayFps' => 'FPS ekranu',
			'performanceOverlay.avSync' => 'Synchronizacja A/V',
			'performanceOverlay.dropped' => 'Pominięte',
			'performanceOverlay.dvRpus' => 'DV RPU',
			'performanceOverlay.dvRpuAverage' => 'Śr. DV RPU',
			'performanceOverlay.dvSampleAverage' => 'Śr. próbki DV',
			'performanceOverlay.maxLuma' => 'Maks. luma',
			'performanceOverlay.minLuma' => 'Min. luma',
			'performanceOverlay.maxCll' => 'MaxCLL',
			'performanceOverlay.maxFall' => 'MaxFALL',
			'performanceOverlay.cacheUsed' => 'Użyta pamięć podręczna',
			'performanceOverlay.cacheLimit' => 'Limit pamięci podręcznej',
			'performanceOverlay.speed' => 'Szybkość',
			'performanceOverlay.player' => 'Odtwarzacz',
			'performanceOverlay.memory' => 'Pamięć',
			'performanceOverlay.uiFps' => 'UI FPS',
			'performanceOverlay.fps' => 'FPS',
			'performanceOverlay.decoderAndroidHw' => 'Android (sprzętowy)',
			'performanceOverlay.decoderNvidiaHw' => 'NVIDIA (sprzętowy)',
			'performanceOverlay.decoderQualcommHw' => 'Qualcomm (sprzętowy)',
			'performanceOverlay.decoderMediatekHw' => 'MediaTek (sprzętowy)',
			'performanceOverlay.decoderExynosHw' => 'Exynos (sprzętowy)',
			'performanceOverlay.decoderSoftware' => 'Programowy',
			'performanceOverlay.decoderHardware' => 'Sprzętowy',
			'performanceOverlay.tunnelingActive' => 'Aktywne',
			'performanceOverlay.dvRpuFailed' => ({required Object converted, required Object failures}) => '${converted} (niepowodzenia: ${failures})',
			'externalPlayer.title' => 'Zewnętrzny odtwarzacz',
			'externalPlayer.useExternalPlayer' => 'Użyj zewnętrznego odtwarzacza',
			'externalPlayer.useExternalPlayerDescription' => 'Otwieraj wideo w innej aplikacji',
			'externalPlayer.selectPlayer' => 'Wybierz odtwarzacz',
			'externalPlayer.customPlayers' => 'Niestandardowe odtwarzacze',
			'externalPlayer.systemDefault' => 'Domyślny systemowy',
			'externalPlayer.addCustomPlayer' => 'Dodaj niestandardowy odtwarzacz',
			'externalPlayer.playerName' => 'Nazwa odtwarzacza',
			'externalPlayer.playerNameHint' => 'Mój odtwarzacz',
			'externalPlayer.playerCommand' => 'Polecenie',
			'externalPlayer.playerPackage' => 'Nazwa pakietu',
			'externalPlayer.playerUrlScheme' => 'Schemat URL',
			'externalPlayer.off' => 'Wyłączony',
			'externalPlayer.launchFailed' => 'Nie udało się otworzyć zewnętrznego odtwarzacza',
			'externalPlayer.appNotInstalled' => ({required Object name}) => '${name} nie jest zainstalowany',
			'externalPlayer.playInExternalPlayer' => 'Odtwórz w zewnętrznym odtwarzaczu',
			'metadataEdit.editMetadata' => 'Edytuj...',
			'metadataEdit.screenTitle' => 'Edytuj metadane',
			'metadataEdit.basicInfo' => 'Podstawowe informacje',
			'metadataEdit.artwork' => 'Grafika',
			'metadataEdit.advancedSettings' => 'Ustawienia zaawansowane',
			'metadataEdit.title' => 'Tytuł',
			'metadataEdit.sortTitle' => 'Tytuł do sortowania',
			'metadataEdit.originalTitle' => 'Tytuł oryginalny',
			'metadataEdit.releaseDate' => 'Data premiery',
			'metadataEdit.contentRating' => 'Klasyfikacja wiekowa',
			'metadataEdit.studio' => 'Studio',
			'metadataEdit.tagline' => 'Slogan',
			'metadataEdit.summary' => 'Opis',
			'metadataEdit.poster' => 'Plakat',
			'metadataEdit.background' => 'Tło',
			'metadataEdit.logo' => 'Logo',
			'metadataEdit.squareArt' => 'Kwadratowy obraz',
			'metadataEdit.selectPoster' => 'Wybierz plakat',
			'metadataEdit.selectBackground' => 'Wybierz tło',
			'metadataEdit.selectLogo' => 'Wybierz logo',
			'metadataEdit.selectSquareArt' => 'Wybierz kwadratowy obraz',
			'metadataEdit.fromUrl' => 'Z URL',
			'metadataEdit.uploadFile' => 'Prześlij plik',
			'metadataEdit.enterImageUrl' => 'Wprowadź URL obrazu',
			'metadataEdit.imageUrl' => 'URL obrazu',
			'metadataEdit.metadataUpdated' => 'Metadane zaktualizowane',
			'metadataEdit.metadataUpdateFailed' => 'Nie udało się zaktualizować metadanych',
			'metadataEdit.artworkUpdated' => 'Grafika zaktualizowana',
			'metadataEdit.artworkUpdateFailed' => 'Nie udało się zaktualizować grafiki',
			'metadataEdit.noArtworkAvailable' => 'Brak dostępnej grafiki',
			'metadataEdit.artworkOption' => ({required Object index}) => 'Opcja grafiki ${index}',
			'metadataEdit.selectedArtworkOption' => ({required Object index}) => 'Opcja grafiki ${index}, wybrana',
			'metadataEdit.notSet' => 'Nie ustawiono',
			'metadataEdit.libraryDefault' => 'Domyślne dla biblioteki',
			'metadataEdit.accountDefault' => 'Domyślne dla konta',
			'metadataEdit.seriesDefault' => 'Domyślne dla serialu',
			'metadataEdit.episodeSorting' => 'Sortowanie odcinków',
			'metadataEdit.oldestFirst' => 'Najstarsze najpierw',
			'metadataEdit.newestFirst' => 'Najnowsze najpierw',
			'metadataEdit.keep' => 'Zachowaj',
			'metadataEdit.allEpisodes' => 'Wszystkie odcinki',
			'metadataEdit.latestEpisodes' => ({required Object count}) => '${count} najnowszych odcinków',
			'metadataEdit.latestEpisode' => 'Najnowszy odcinek',
			'metadataEdit.episodesAddedPastDays' => ({required Object count}) => 'Odcinki dodane w ciągu ostatnich ${count} dni',
			'metadataEdit.deleteAfterPlaying' => 'Usuń odcinki po odtworzeniu',
			'metadataEdit.never' => 'Nigdy',
			'metadataEdit.afterADay' => 'Po jednym dniu',
			'metadataEdit.afterAWeek' => 'Po tygodniu',
			'metadataEdit.afterAMonth' => 'Po miesiącu',
			'metadataEdit.onNextRefresh' => 'Przy następnym odświeżeniu',
			'metadataEdit.seasons' => 'Sezony',
			'metadataEdit.show' => 'Pokaż',
			'metadataEdit.hide' => 'Ukryj',
			'metadataEdit.episodeOrdering' => 'Kolejność odcinków',
			'metadataEdit.tmdbAiring' => 'The Movie Database (kolejność emisji)',
			'metadataEdit.tvdbAiring' => 'TheTVDB (kolejność emisji)',
			'metadataEdit.tvdbAbsolute' => 'TheTVDB (numeracja bezwzględna)',
			'metadataEdit.metadataLanguage' => 'Język metadanych',
			'metadataEdit.useOriginalTitle' => 'Użyj oryginalnego tytułu',
			'metadataEdit.preferredAudioLanguage' => 'Preferowany język audio',
			'metadataEdit.preferredSubtitleLanguage' => 'Preferowany język napisów',
			'metadataEdit.subtitleMode' => 'Tryb automatycznego wyboru napisów',
			'metadataEdit.manuallySelected' => 'Wybrany ręcznie',
			'metadataEdit.shownWithForeignAudio' => 'Wyświetlane przy dźwięku w obcym języku',
			'metadataEdit.alwaysEnabled' => 'Zawsze włączone',
			'metadataEdit.tags' => 'Tagi',
			'metadataEdit.addTag' => 'Dodaj tag',
			'metadataEdit.genre' => 'Gatunek',
			'metadataEdit.director' => 'Reżyser',
			'metadataEdit.writer' => 'Scenarzysta',
			'metadataEdit.producer' => 'Producent',
			'metadataEdit.country' => 'Kraj',
			'metadataEdit.collection' => 'Kolekcja',
			'metadataEdit.label' => 'Etykieta',
			'metadataEdit.quickTag' => 'Szybki tag...',
			'matchScreen.match' => 'Dopasuj...',
			'matchScreen.fixMatch' => 'Popraw dopasowanie...',
			'matchScreen.unmatch' => 'Usuń dopasowanie',
			'matchScreen.unmatchConfirm' => 'Usunąć to dopasowanie? Plex będzie traktować element jako niedopasowany, dopóki nie zostanie dopasowany ponownie.',
			'matchScreen.unmatchSuccess' => 'Dopasowanie usunięte',
			'matchScreen.unmatchFailed' => 'Nie udało się usunąć dopasowania',
			'matchScreen.matchApplied' => 'Dopasowanie zastosowane',
			'matchScreen.matchFailed' => 'Nie udało się zastosować dopasowania',
			'matchScreen.titleHint' => 'Tytuł',
			'matchScreen.yearHint' => 'Rok',
			'matchScreen.search' => 'Szukaj',
			'matchScreen.noMatchesFound' => 'Nie znaleziono dopasowań',
			'serverTasks.title' => 'Zadania serwera',
			'serverTasks.failedToLoad' => 'Nie udało się załadować zadań',
			'serverTasks.noTasks' => 'Brak uruchomionych zadań',
			'trakt.title' => 'Trakt',
			'trakt.connected' => 'Połączono',
			'trakt.connectedAs' => ({required Object username}) => 'Połączono jako @${username}',
			'trakt.disconnectConfirm' => 'Rozłączyć konto Trakt?',
			'trakt.disconnectConfirmBody' => 'Luroka przestanie wysyłać zdarzenia do serwisu Trakt. Połączenie można przywrócić w dowolnym momencie.',
			'trakt.scrobble' => 'Śledzenie odtwarzania w czasie rzeczywistym',
			'trakt.scrobbleDescription' => 'Wysyłaj do serwisu Trakt zdarzenia odtwarzania, wstrzymania i zatrzymania.',
			'trakt.watchedSync' => 'Synchronizuj stan obejrzenia',
			'trakt.watchedSyncDescription' => 'Gdy oznaczysz element jako obejrzany w Luroka, zostanie on również oznaczony jako obejrzany w serwisie Trakt.',
			'mdblistShelves.pasteFromPhone' => 'Wklej z telefonu',
			'mdblistShelves.pasteOnPhone' => 'Wklej link MDBList w pilocie na telefonie.',
			'mdblistShelves.connectFromPhone' => 'Otwórz pilot na telefonie i wybierz ten telewizor. Użyj tej samej sieci Wi-Fi.',
			'mdblistShelves.scanFromPhone' => 'Otwórz pilot na telefonie i zeskanuj ten kod. Użyj tej samej sieci Wi-Fi.',
			'mdblistShelves.scanTvCode' => 'Zeskanuj kod telewizora',
			'mdblistShelves.invalidTvCode' => 'To nie jest kod pilota. Zeskanuj kod wyświetlony na telewizorze.',
			'mdblistShelves.cameraUnavailable' => 'Aparat jest niedostępny. Zezwól na dostęp do aparatu w ustawieniach telefonu.',
			'mdblistShelves.title' => 'Półki MDBList',
			'mdblistShelves.addLink' => 'Dodaj link MDBList',
			'mdblistShelves.invalidLink' => 'Wpisz link do listy z mdblist.com.',
			'mdblistShelves.loadFailed' => 'Nie udało się wczytać listy z MDBList.',
			'mdblistShelves.imdb' => 'Użyj listy IMDb',
			'mdblistShelves.imdbHelp' => 'Wyeksportuj prywatną listę obserwowanych IMDb do CSV i zaimportuj ją w ustawieniach MDBList w sekcji Import z innych usług. Aby lista była regularnie odświeżana, dodaj publiczną listę IMDb w Moje listy → Listy zewnętrzne. Następnie odśwież tę stronę.',
			'mdblistShelves.importCsv' => 'Instrukcja importu CSV',
			'mdblistShelves.external' => 'Listy zewnętrzne',
			'seerr.yourRequest' => 'Twoja prośba',
			'seerr.statusApproved' => 'Zatwierdzona',
			'seerr.editSeasons' => 'Edytuj sezony',
			'seerr.cancelRequest' => 'Anuluj zamówienie',
			'seerr.cancelRequestConfirm' => 'Anulować to zamówienie w Seerr?',
			'seerr.retryRequest' => 'Ponów zamówienie',
			'seerr.openInSeerr' => 'Otwórz w Seerr',
			'seerr.copySeerrLink' => 'Kopiuj link',
			'seerr.checkLibrariesAgain' => 'Sprawdź ponownie moje biblioteki',
			'seerr.cantReachSeerr' => 'Nie można połączyć się z Seerr',
			'seerr.requestDeclined' => 'Odrzucone',
			'seerr.requestFailedStatus' => 'Zamówienie nie powiodło się',
			'seerr.requestChanged' => 'Zamówienie zmieniło się w Seerr. Sprawdź jego stan i spróbuj ponownie.',
			'seerr.requestChangeFailed' => 'Nie udało się zaktualizować zamówienia',
			'seerr.myRequests' => 'Moje zamówienia',
			'seerr.readyToWatch' => 'Gotowe do oglądania',
			'seerr.newReadyRequests' => ({required Object count}) => 'Nowe: ${count}',
			'seerr.clearReady' => 'Wyczyść listę Gotowe do oglądania',
			'seerr.showCleared' => 'Pokaż wyczyszczone',
			'seerr.restoreCleared' => 'Przywróć wyczyszczone',
			'seerr.showArchived' => 'Pokaż zarchiwizowane',
			'seerr.archiveRequest' => 'Archiwizuj',
			'seerr.archiveCompleted' => 'Archiwizuj zakończone prośby',
			'seerr.archiveCompletedConfirm' => 'Przenieść do archiwum prośby gotowe do oglądania, odrzucone i nieudane? Możesz je przywrócić w każdej chwili.',
			'seerr.restoreRequest' => 'Przywróć',
			'seerr.awaitingApproval' => 'Czeka na zatwierdzenie',
			'seerr.needsAttention' => 'Wymaga uwagi',
			'seerr.searchAndRequest' => 'Wyszukaj i zamów w Seerr',
			'seerr.availableInSeerr' => 'Dostępne według Seerr',
			'seerr.notInYourLibraries' => 'Według Seerr tytuł jest dostępny, ale nie znaleziono go w Twoich bibliotekach. Status może być nieaktualny.',
			'seerr.requestHistoryFailed' => 'Nie udało się wczytać Twoich zamówień',
			'seerr.noMyRequests' => 'Brak zamówień do wyświetlenia',
			'seerr.readyNotifications' => 'Powiadomienia o dostępnych tytułach',
			'seerr.readyNotificationsDenied' => 'Zezwól na powiadomienia Luroka w ustawieniach telefonu.',
			'seerr.watchNow' => 'Oglądaj teraz',
			'seerr.requestIsReady' => ({required Object title}) => 'Twoje zamówienie jest gotowe: ${title}',
			'seerr.title' => 'Seerr',
			'seerr.connectTitle' => 'Połącz Seerr',
			'seerr.serverUrl' => 'Adres URL serwera',
			'seerr.serverUrlHelper' => 'Adres Twojej instancji Seerr',
			'seerr.checkServer' => 'Kontynuuj',
			'seerr.signInWithJellyfin' => 'Zaloguj się przez Jellyfin',
			'seerr.signInWithEmby' => 'Zaloguj się przez Emby',
			'seerr.signInWithLocal' => 'Użyj konta lokalnego',
			'seerr.email' => 'E-mail',
			'seerr.noSignInMethods' => 'Ta instancja Seerr nie oferuje metody logowania obsługiwanej przez Luroka.',
			'seerr.instance' => 'Instancja',
			'seerr.disconnectConfirm' => 'Odłączyć Seerr?',
			'seerr.disconnectConfirmBody' => 'Luroka zapomni tę instancję Seerr. Połącz ponownie w dowolnym momencie.',
			'seerr.request' => 'Zamów',
			'seerr.request4k' => 'Zamów w 4K',
			'seerr.seasons' => 'Sezony',
			'seerr.allSeasons' => 'Wszystkie sezony',
			'seerr.chooseEpisodes' => 'Wybierz odcinki',
			'seerr.nextEpisode' => 'Następny brakujący odcinek',
			'seerr.nextFiveEpisodes' => 'Następnych 5 brakujących odcinków',
			'seerr.episodeSelectionCount' => ({required Object episodes}) => 'Wybrano: ${episodes}',
			'seerr.episodeSelectionEstimate' => ({required Object episodes}) => 'Wybrano: około ${episodes}',
			'seerr.largeEpisodeRequest' => ({required Object limit}) => 'To zgłoszenie obejmuje ponad ${limit} odcinków. Możesz kontynuować lub wybrać mniej.',
			'seerr.episodesSelected' => ({required Object episodes}) => 'Wybrane odcinki: ${episodes}',
			'seerr.requestEpisodes' => 'Poproś o odcinki',
			'seerr.episodeListFailed' => 'Nie udało się wczytać odcinków tego sezonu.',
			'seerr.episodeRequestsUnavailable' => 'Ten serwer nie pozwala zgłaszać próśb o pojedyncze odcinki.',
			'seerr.episodeTitleNotMatched' => 'Ten serial nie ma identyfikatora TMDB. Spróbuj go znaleźć w wyszukiwarce Seerr.',
			'seerr.seasonEpisode' => ({required Object season, required Object episode}) => 'Sezon ${season}, odcinek ${episode}',
			'seerr.advancedOptions' => 'Zaawansowane',
			'seerr.destinationServer' => 'Serwer docelowy',
			'seerr.qualityProfile' => 'Profil jakości',
			'seerr.rootFolder' => 'Folder główny',
			'seerr.languageProfile' => 'Profil językowy',
			'seerr.tags' => 'Tagi',
			'seerr.noTags' => 'Brak tagów',
			'seerr.defaultOption' => ({required Object name}) => '${name} (domyślny)',
			'seerr.animeNote' => 'Ten serial jest anime.',
			'seerr.requestSubmitted' => 'Zamówienie wysłane',
			'seerr.requestFailed' => ({required Object error}) => 'Zamówienie nie powiodło się: ${error}',
			'seerr.requestsLoadFailed' => 'Nie udało się wczytać opcji zamówienia',
			'seerr.nothingToRequest' => 'Wszystko jest już dostępne lub zamówione.',
			'seerr.statusAvailable' => 'Dostępne',
			'seerr.statusPartiallyAvailable' => 'Częściowo dostępne',
			'seerr.notifyMe' => 'Powiadom o dostępności',
			'seerr.notificationsOn' => 'Powiadomienia włączone',
			'seerr.alreadyRequested' => 'Już zgłoszono',
			'seerr.monitoring' => 'Ten tytuł jest obserwowany. Otrzymasz powiadomienie w Luroka, gdy pojawi się w twojej bibliotece.',
			'seerr.watchingAvailability' => 'Oczekiwanie na dostępność',
			'seerr.stopWatching' => 'Wyłącz powiadomienia',
			'seerr.requestMissing' => 'Poproś o brakujące sezony',
			'seerr.requestAgain' => 'Poproś ponownie',
			'seerr.watchFailed' => 'Nie udało się zaktualizować powiadomień.',
			'seerr.statusRequested' => 'Zamówione',
			'seerr.statusProcessing' => 'Przetwarzanie',
			'seerr.statusBlocklisted' => 'Na liście blokowanych',
			'seerr.couldNotReach' => ({required Object url, required Object error}) => 'Nie udało się połączyć z ${url}: ${error}',
			'seerr.noInstanceAtUrl' => ({required Object url, required Object status}) => 'Pod adresem ${url} nie ma instancji Seerr (HTTP ${status})',
			'seerr.behindAuthProxy' => 'Zamiast Seerr odpowiedział uwierzytelniający reverse proxy (SSO lub uwierzytelnianie HTTP). Luroka nie może się przez niego zalogować: pozwól, aby ścieżka /api/v1 Seerr omijała proxy dla tej aplikacji, albo użyj adresu, który dociera do Seerr bezpośrednio.',
			'seerr.invalidUrl' => 'Wprowadź adres serwera, np. https://seerr.example.com',
			'seerr.quickConnectUnsupported' => 'Ta instancja Seerr nie obsługuje Quick Connect. Wymagany jest Seerr 3.4 lub nowszy.',
			'seerr.notInitialized' => 'Ta instancja Seerr nie ukończyła konfiguracji początkowej',
			'seerr.noPlexTokenForReauth' => 'Brak tokenu Plex umożliwiającego ponowne zalogowanie',
			'seerr.noStoredCredentials' => 'Brak zapisanych danych logowania umożliwiających ponowne zalogowanie',
			'seerr.signInRejected' => 'Logowanie zostało odrzucone',
			'seerr.noSessionCookie' => 'Seerr nie utworzył pliku cookie sesji',
			'seerr.freshCookieRejected' => 'Seerr odrzucił nowy plik cookie sesji',
			'seerr.noUserInformation' => 'Seerr nie zwrócił informacji o użytkowniku',
			'seerr.sessionRejectedAfterReauth' => 'Sesja została odrzucona po ponownym zalogowaniu',
			'seerr.permissionDenied' => 'Seerr odrzucił tę akcję: Twoje konto nie ma już wymaganych uprawnień',
			'seerr.permissionRevoked' => 'Nie masz już uprawnień, aby to zamówić',
			'services.title' => 'Usługi',
			'services.hubSubtitle' => 'Synchronizuj postęp oglądania i zamawiaj nowe tytuły.',
			'services.discoverySection' => 'Odkrywanie i prośby',
			'services.trackingSection' => 'Śledzenie i listy',
			'services.seerrDescription' => 'Wyszukuj filmy i seriale oraz wysyłaj prośby przez swój serwer Seerr.',
			'services.tmdbDescription' => 'Odkrywaj filmy i seriale, plakaty, oceny oraz szczegóły.',
			'services.traktDescription' => 'Śledź filmy i seriale, synchronizuj status obejrzenia i zarządzaj listą do obejrzenia.',
			'services.malDescription' => 'Synchronizuj listę anime i postęp oglądania.',
			'services.anilistDescription' => 'Śledź anime i synchronizuj postęp oglądania z AniList.',
			'services.simklDescription' => 'Śledź filmy, seriale i anime za pomocą Simkl.',
			'services.mdblistDescription' => 'Połącz listy MDBList i oceny filmów.',
			'services.connectionIntro' => ({required Object service}) => 'Połącz ${service} z bieżącym profilem Luroka. W każdej chwili możesz tutaj zarządzać połączeniem i jego opcjami.',
			'services.connectService' => ({required Object service}) => 'Połącz z ${service}',
			'services.seerrConnectDescription' => 'Połącz serwer Seerr, aby odkrywać i zamawiać filmy oraz seriale w Luroka.',
			'services.seerrServerStep' => 'Wpisz adres używany do otwierania Seerr. Sprawdzimy, które metody logowania obsługuje serwer.',
			'services.seerrSignInStep' => 'Wybierz metodę logowania obsługiwaną przez serwer.',
			'services.integrations' => 'Integracje',
			'services.notConnected' => 'Nie połączono',
			'services.connectedAs' => ({required Object username}) => 'Połączono jako @${username}',
			'services.scrobble' => 'Automatycznie śledź postęp',
			'services.scrobbleDescription' => 'Aktualizuj swoją listę po ukończeniu odcinka lub filmu.',
			'services.disconnectConfirm' => ({required Object service}) => 'Odłączyć ${service}?',
			'services.disconnectConfirmBody' => ({required Object service}) => 'Luroka przestanie aktualizować ${service}. Połącz ponownie w dowolnym momencie.',
			'services.connectFailed' => ({required Object service}) => 'Nie udało się połączyć z ${service}. Spróbuj ponownie.',
			'services.names.mal' => 'MyAnimeList',
			'services.names.anilist' => 'AniList',
			'services.names.simkl' => 'Simkl',
			'services.names.seerr' => 'Seerr',
			'services.names.mdblist' => 'MDBList',
			'services.simklReconnect.title' => 'Podłącz ponownie Simkl',
			'services.simklReconnect.subtitle' => 'Simkl wycofuje metodę logowania używaną przez to połączenie. Ponowne połączenie otwiera witrynę simkl.com w celu zatwierdzenia Luroka — Luroka nigdy nie widzi Twojego hasła. Twoja historia oglądania pozostaje na Simkl.',
			'services.deviceCode.title' => ({required Object service}) => 'Aktywuj Luroka w ${service}',
			'services.deviceCode.instructions' => 'Zeskanuj kod QR albo przejdź pod poniższy adres i wprowadź ten kod:',
			'services.deviceCode.openToActivate' => ({required Object service}) => 'Otwórz ${service}, aby aktywować',
			'services.deviceCode.copyCode' => 'Skopiuj kod aktywacyjny',
			'services.deviceCode.waitingForAuthorization' => 'Oczekiwanie na autoryzację…',
			'services.deviceCode.codeCopied' => 'Kod skopiowany',
			'services.oauthProxy.title' => ({required Object service}) => 'Zaloguj się do ${service}',
			'services.oauthProxy.body' => 'Zeskanuj ten kod QR lub otwórz URL na dowolnym urządzeniu.',
			'services.oauthProxy.openToSignIn' => ({required Object service}) => 'Otwórz ${service}, aby się zalogować',
			'services.pendingAuth.copyUrl' => 'Skopiuj adres URL logowania',
			'services.pendingAuth.urlCopied' => 'URL skopiowany',
			'services.libraryFilter.title' => 'Filtr bibliotek',
			'services.libraryFilter.subtitleAllSyncing' => 'Synchronizowanie wszystkich bibliotek',
			'services.libraryFilter.subtitleNoneSyncing' => 'Brak synchronizowanych bibliotek',
			'services.libraryFilter.subtitleBlocked' => ({required Object count}) => '${count} zablokowanych',
			'services.libraryFilter.subtitleAllowed' => ({required Object count}) => '${count} dozwolonych',
			'services.libraryFilter.mode' => 'Tryb filtra',
			'services.libraryFilter.modeBlacklist' => 'Czarna lista',
			'services.libraryFilter.modeWhitelist' => 'Biała lista',
			'services.libraryFilter.modeHintBlacklist' => 'Synchronizuj wszystkie biblioteki oprócz zaznaczonych poniżej.',
			'services.libraryFilter.modeHintWhitelist' => 'Synchronizuj tylko biblioteki zaznaczone poniżej.',
			'services.libraryFilter.libraries' => 'Biblioteki',
			'services.libraryFilter.noLibraries' => 'Brak dostępnych bibliotek',
			'offlineRecovery.title' => 'Twoje serwery są offline',
			'offlineRecovery.description' => 'Twoje pliki do pobrania są nadal dostępne. Spróbuj połączyć się ponownie, gdy serwer powróci, lub dodaj kolejny serwer.',
			'offlineRecovery.appleTvDescription' => 'Luroka nie może połączyć się z Twoimi serwerami multimediów. Spróbuj połączyć się ponownie, gdy będą dostępne, lub dodaj kolejny serwer, aby kontynuować oglądanie.',
			'offlineRecovery.kidsDescription' => 'Nie mogliśmy połączyć się z Twoim serwerem multimediów. Spróbuj połączyć się ponownie lub poproś rodzica o pomoc.',
			'offlineRecovery.retrying' => 'Łączę…',
			'offlineRecovery.addServer' => 'Dodaj serwer',
			'releaseUpdates.manualInstructions' => 'Pobierz archiwum wersji z GitHub, rozpakuj APK i zainstaluj je na swoim urządzeniu Android.',
			'releaseUpdates.tvInstructions' => 'Otwórz ten adres na telefonie lub komputerze albo zeskanuj kod QR, aby pobrać wersję.',
			'releaseUpdates.pressBackAgain' => 'Naciśnij ponownie przycisk Wstecz, aby zakończyć odtwarzanie',
			'profileIntegrations.title' => 'Spraw, aby Luroka był Twój',
			'profileIntegrations.description' => 'Połącz swoje ulubione usługi, aby śledzić to, co oglądasz i zamawiać nowe filmy i programy. Każdy profil Luroka ma własne połączenia.',
			'profileIntegrations.step' => 'Opcjonalne integracje',
			'profileIntegrations.examples' => 'Trakt · Simkl · AniList · MyAnimeList · Seerr',
			'profileIntegrations.connect' => 'Poznaj integracje',
			'profileIntegrations.later' => 'Skonfiguruj później',
			'profileIntegrations.manage' => 'Zarządzaj integracjami',
			'profileIntegrations.forProfile' => ({required Object name}) => 'Połączenia dla ${name}',
			'profileSetupGuide.useDefaults' => 'Użyj ustawień domyślnych',
			'profileSetupGuide.tabletSpotlightStyle' => 'Styl wyróżnienia na tablecie',
			'profileSetupGuide.spotlightClassic' => 'Klasyczny',
			'profileSetupGuide.spotlightMarquee' => 'Marquee',
			'profileSetupGuide.spotlightTonight' => 'Propozycje na dziś',
			'profileSetupGuide.phoneSpotlight' => 'Filmowe wyróżnienie na telefonie',
			'profileSetupGuide.phoneSpotlightCinematic' => 'Pozioma grafika z nałożonym tytułem',
			'profileSetupGuide.phoneSpotlightClassic' => 'Klasyczna karta z plakatem',
			'profileSetupGuide.title' => 'Konfiguracja profilu',
			'profileSetupGuide.description' => 'Wybierz sposób wyświetlania i działania Luroka dla tego profilu na tym urządzeniu. Wszystko możesz zmienić później w Ustawieniach.',
			'profileSetupGuide.appearanceStep' => 'Wygląd',
			'profileSetupGuide.homeStep' => 'Twój ekran główny',
			'profileSetupGuide.preview' => 'Podgląd',
			'profileSetupGuide.previewTitle' => 'Twój dom',
			'profileSetupGuide.previewPoster' => 'Plakat',
			'profileSetupGuide.posterArtwork' => 'Tylko grafika',
			'profileSetupGuide.posterWithDetails' => 'Pokaż szczegóły plakatu',
			'profileSetupGuide.musicDescription' => 'Odtwórz motyw filmu lub programu, gdy jego strona szczegółów jest otwarta, jeśli jest dostępna.',
			'profileSetupGuide.moreThemes' => 'Więcej tematów',
			'profileSetupGuide.fewerThemes' => 'Mniej tematów',
			'profileSetupGuide.spotlightHeading' => 'Co powinno pojawić się w Spotlight?',
			'profileSetupGuide.progressHeading' => 'Kontynuuj oglądanie i następny',
			'profileSetupGuide.skip' => 'Użyj ustawień domyślnych i zacznij oglądać',
			'profileSetupGuide.finish' => 'Zacznij oglądać',
			'profileSetupGuide.back' => 'Powrót',
			'profileSetupGuide.kContinue' => 'Kontynuuj',
			'profileSetupGuide.chooseLater' => 'Wybierz biblioteki później',
			'profileSetupGuide.libraryScope' => 'Zmienia to zawartość Luroka dla tego profilu; nie zmienia to uprawnień serwera.',
			'profileSetupGuide.createdTitle' => 'Profil został utworzony',
			'profileSetupGuide.createdDescription' => 'Twój nowy profil jest gotowy. Właściciel może go spersonalizować już przy pierwszym otwarciu.',
			'profileSetupGuide.switchProfile' => 'Przełącz na ten profil',
			'profileSetupGuide.stayHere' => 'Pozostań na bieżącym profilu',
			'animeFavorites.filter' => 'Anime',
			'animeFavorites.manage' => 'Zarządzaj anime',
			'animeFavorites.description' => 'Automatyczne wykrywanie wykorzystuje nazwy bibliotek anime i dostępne tagi lub identyfikatory anime. Wybierz biblioteki i popraw poszczególne ulubione. Wybory dotyczące Twojego profilu są zapisywane na tym urządzeniu.',
			'animeFavorites.libraries' => 'Biblioteki anime',
			'animeFavorites.libraryHint' => 'Biblioteki o nazwie Anime są rozpoznawane automatycznie. Wybierz bibliotekę, aby zmienić jej klasyfikację.',
			_ => null,
		} ?? switch (path) {
			'animeFavorites.titles' => 'Ulubione tytuły',
			'animeFavorites.titleHint' => 'Wybierz tytuł, aby oznaczyć go jako anime lub poprawić automatyczne dopasowanie.',
			'animeFavorites.automatic' => 'Automatyczny',
			'animeFavorites.include' => 'Anime',
			'animeFavorites.exclude' => 'Nie anime',
			'animeFavorites.automaticIncluded' => 'Automatyczny · Anime',
			'animeFavorites.automaticExcluded' => 'Automatyczny · Nie anime',
			'animeFavorites.noLibraries' => 'Brak dostępnych podłączonych bibliotek.',
			'animeFavorites.noTitles' => 'Brak dostępnych ulubionych filmów i programów.',
			'animeFavorites.empty' => 'Nie znaleziono ulubionych anime. Sprawdź swoje biblioteki anime lub oznacz tytuł jako anime.',
			'animeFavorites.saveFailed' => 'Nie udało się zapisać ustawień anime. Spróbuj ponownie.',
			'addServer.addMediaBrowserTitle' => ({required Object product}) => 'Dodaj serwer ${product}',
			'addServer.serverUrls' => 'Adresy URL serwera',
			'addServer.serverUrlsHelper' => 'Można podać wiele adresów URL rozdzielonych przecinkami.',
			'addServer.findServer' => 'Znajdź serwer',
			'addServer.searchingLocalMediaBrowserServers' => ({required Object product}) => 'Szukanie lokalnych serwerów ${product}...',
			'addServer.localMediaBrowserServers' => ({required Object product}) => 'Zapisane i pobliskie serwery ${product}',
			'addServer.username' => 'Nazwa użytkownika',
			'addServer.password' => 'Hasło',
			'addServer.signIn' => 'Zaloguj się',
			'addServer.change' => 'Zmień',
			'addServer.required' => 'Wymagane',
			'addServer.couldNotReachServer' => ({required Object error}) => 'Nie udało się połączyć z serwerem: ${error}',
			'addServer.signInFailed' => ({required Object error}) => 'Logowanie nie powiodło się: ${error}',
			'addServer.quickConnectFailed' => ({required Object error}) => 'Quick Connect nie powiodło się: ${error}',
			'addServer.addPlexTitle' => 'Zaloguj się przez Plex',
			'addServer.pinExpired' => 'PIN wygasł przed zalogowaniem. Spróbuj ponownie.',
			'addServer.failedToRegisterAccount' => ({required Object error}) => 'Nie udało się zarejestrować konta: ${error}',
			'addServer.enterMediaBrowserUrlError' => ({required Object product}) => 'Podaj adres URL serwera ${product}',
			'addServer.addConnectionTitle' => 'Dodaj połączenie',
			'addServer.addConnectionTitleScoped' => ({required Object name}) => 'Dodaj do ${name}',
			'addServer.signInWithPlexCard' => 'Zaloguj się przez Plex',
			'addServer.signInWithPlexCardSubtitle' => 'Autoryzuj to urządzenie. Serwery udostępnione zostaną dodane.',
			'addServer.signInWithPlexCardSubtitleScoped' => 'Autoryzuj konto Plex. Użytkownicy Strona główna staną się profilami.',
			'addServer.connectToMediaBrowserCard' => ({required Object product}) => 'Połącz z ${product}',
			'addServer.connectToMediaBrowserCardSubtitle' => 'Podaj adres URL serwera, nazwę użytkownika i hasło.',
			'addServer.connectToMediaBrowserCardSubtitleScoped' => ({required Object product, required Object name}) => 'Zaloguj się do serwera ${product}. Powiązane z ${name}.',
			'addServer.borrowFromAnotherProfile' => 'Pożycz z innego profilu',
			'addServer.borrowFromAnotherProfileSubtitle' => 'Użyj połączenia innego profilu. Profile chronione PIN-em wymagają podania PIN-u.',
			'addServer.invalidCredentials' => 'Nieprawidłowa nazwa użytkownika lub hasło',
			'addServer.authResponseNotJson' => 'Odpowiedź uwierzytelniania ma nieprawidłowy format JSON',
			'addServer.authResponseIncomplete' => 'Odpowiedź logowania z serwera była niekompletna',
			'addServer.quickConnectRejected' => 'Quick Connect został odrzucony przez serwer',
			'addServer.quickConnectNotJson' => 'Odpowiedź Quick Connect ma nieprawidłowy format JSON',
			'addServer.quickConnectMissingFields' => 'W odpowiedzi Quick Connect brakuje kodu lub sekretu',
			'addServer.quickConnectPollRejected' => 'Odpytywanie Quick Connect zostało odrzucone przez serwer',
			'addServer.serverTimedOut' => 'Serwer nie odpowiedział w wymaganym czasie',
			'addServer.responseNotJson' => 'Odpowiedź serwera ma nieprawidłowy format JSON',
			'addServer.responseMissingIdentity' => ({required Object product}) => 'W odpowiedzi brakuje identyfikatora lub nazwy serwera — czy to serwer ${product}?',
			'addServer.probeFailed' => ({required Object error}) => 'Nie udało się połączyć z serwerem: ${error}',
			'addServer.enterAtLeastOneUrl' => ({required Object product}) => 'Wprowadź co najmniej jeden adres URL serwera ${product}',
			'addServer.noReachableServer' => ({required Object product}) => 'Nie znaleziono żadnego osiągalnego serwera ${product}',
			'addServer.urlsPointToDifferentServers' => ({required Object product}) => 'Te adresy URL wskazują różne serwery ${product}',
			'addServer.urlDoesNotMatchServer' => ({required Object product}) => 'Ten adres URL nie odpowiada serwerowi ${product}',
			'addServer.redirectUnsupported' => 'Serwer przekierował do nieobsługiwanego adresu URL',
			'addServer.redirectDifferentHost' => ({required Object product}) => 'Serwer przekierował do innego hosta. Wprowadź bezpośrednio docelowy adres URL serwera ${product}.',
			'addServer.redirectInsecure' => 'Serwer przekierował z HTTPS do niezabezpieczonego adresu URL',
			'addServer.redirectUnsupportedEnterFinal' => ({required Object product}) => 'Serwer przekierował do nieobsługiwanego adresu URL. Wprowadź bezpośrednio docelowy adres URL serwera ${product}.',
			'showDetailLayout.related' => 'Podobne tytuły',
			'showDetailLayout.title' => 'Układ szczegółów serialu',
			'showDetailLayout.seasons' => 'Wybierz sezon',
			'showDetailLayout.details' => 'Szczegóły',
			'showDetailLayout.compact' => 'Kompaktowa lista odcinków',
			'showDetailLayout.cinematic' => 'Kinowy',
			'showDetailLayout.episodes' => 'Odcinki',
			'showDetailLayout.cast' => 'Obsada',
			'showDetailLayout.description' => 'Wybierz sposób wyświetlania seriali i odcinków na telewizorze.',
			'tvEdgeMenu.allLibraries' => 'Wszystkie biblioteki',
			'tvEdgeMenu.closeHint' => 'W prawo lub Wstecz, aby zamknąć',
			'tvEdgeMenu.top' => 'Górny pasek',
			'tvEdgeMenu.title' => 'Nawigacja na telewizorze',
			'tvEdgeMenu.browse' => 'Przeglądaj',
			'tvEdgeMenu.more' => 'Więcej',
			'tvEdgeMenu.hint' => 'Naciśnij w lewo na pierwszej pozycji w wierszu, aby otworzyć menu boczne. Naciśnij w prawo lub Wstecz, aby wrócić.',
			'tvEdgeMenu.tryMenu' => 'Wypróbuj nawigację',
			'tvEdgeMenu.both' => 'Górny pasek i menu boczne',
			'iconStyles.current' => 'Luroka Bold',
			'iconStyles.lucideDescription' => 'Proste ikony liniowe z ikonami Material jako zamiennikami.',
			'iconStyles.lucide' => 'Lucide',
			'iconStyles.outline' => 'Material Outline',
			'iconStyles.title' => 'Styl ikon',
			'iconStyles.description' => 'Wybierz wygląd elementów sterujących. Zmiany dotyczą tego profilu.',
			'episodeDetails.previous' => 'Poprzedni odcinek',
			'episodeDetails.next' => 'Następny odcinek',
			'kidsUi.labelMoonlight' => 'Światło księżyca',
			'kidsUi.labelGalaxy' => 'Galaktyka',
			'kidsUi.labelRedCarpet' => 'Czerwony dywan',
			'kidsUi.labelTreehouse' => 'Domek na drzewie',
			'kidsUi.labelBeach' => 'Plaża',
			'kidsUi.labelCastle' => 'Zamek',
			'kidsUi.labelCamping' => 'Kemping',
			'kidsUi.labelWinter' => 'Zima',
			'kidsUi.labelUnderwater' => 'Pod wodą',
			'kidsUi.labelTapYourFavourite' => 'Kliknij swój ulubiony',
			'kidsUi.labelDecideLater' => 'Zdecyduj później',
			'kidsUi.labelGettingYourMovieReady' => 'Przygotowuję film…',
			'kidsUi.labelSkipIntro' => 'Pomiń wprowadzenie',
			'kidsUi.labelWatchLater' => 'Obejrzyj później',
			'kidsUi.labelSavedToWatchLater' => 'Zapisano do obejrzenia później',
			'kidsUi.labelRemovedFromWatchLater' => 'Usunięto z Obejrzyj później',
			'kidsUi.labelCarousel' => 'Karuzela',
			'kidsUi.labelBeforeBed' => 'Przed łóżkiem',
			'kidsUi.labelNewForYou' => 'Nowość dla Ciebie',
			'kidsUi.labelLittleKids' => 'Małe dzieci',
			'kidsUi.labelWorlds' => 'Światy',
			'kidsUi.labelExploreWorlds' => 'Odkrywaj światy',
			'kidsUi.labelCharacters' => 'Postacie',
			'kidsUi.labelDinosaurs' => 'Dinozaury',
			'kidsUi.labelDinos' => 'Dinozaury',
			'kidsUi.labelLibraryListUnavailableCheckYourServerConnection' => 'Lista bibliotek niedostępna. Sprawdź połączenie z serwerem.',
			'kidsUi.labelServerLibraryListIncompleteCheckServerAvailability' => 'Lista bibliotek serwera jest niekompletna. Sprawdź dostępność serwera.',
			'kidsUi.labelNoLibrariesReturnedByTheConnectedServers' => 'Podłączone serwery nie zwróciły żadnych bibliotek.',
			'kidsUi.labelTravel' => 'Podróż',
			'kidsUi.labelWatchAgain' => 'Obejrzyj ponownie',
			'kidsUi.labelChooseATitle' => 'Wybierz tytuł',
			'kidsUi.labelAllTitles' => 'Wszystkie tytuły',
			'kidsUi.labelQuickWatch' => 'Na chwilę',
			'kidsUi.labelAddedToMyFavourites' => 'Dodano do Moich ulubionych',
			'kidsUi.labelRemovedFromMyFavourites' => 'Usunięto z Moich ulubionych',
			'kidsUi.labelPickAStory' => 'Wybierz historię',
			'kidsUi.labelNotTonight' => 'Nie dzisiaj',
			'kidsUi.labelIdWatchIt' => 'Obejrzałbym to',
			'kidsUi.labelLoveIt' => 'Uwielbiam to!',
			'kidsUi.labelAnything' => 'Cokolwiek',
			'kidsUi.labelViewer' => 'Przeglądarka',
			'kidsUi.labelNewToUs' => 'Nowość dla nas',
			'kidsUi.labelFavourites' => 'Ulubione',
			'kidsUi.labelNoTakersThisTimeTryShufflingTheMovies' => 'Tym razem nie ma chętnych. Spróbuj pomieszać filmy.',
			'kidsUi.labelThisMovieIsNoLongerAvailableForEveryone' => 'Ten film nie jest już dostępny dla wszystkich.',
			'kidsUi.labelOff' => 'Wył.',
			'kidsUi.labelShuffle' => 'Przetasuj',
			'kidsUi.labelGuest' => 'Gość',
			'kidsUi.labelAddSomeone' => 'Dodaj kogoś',
			'kidsUi.labelMum' => 'Mamo',
			'kidsUi.labelDad' => 'Tata',
			'kidsUi.labelFriend' => 'Przyjaciel',
			'kidsUi.labelEnterAName' => 'Wpisz nazwę',
			'kidsUi.labelChooseADifferentName' => 'Wybierz inną nazwę.',
			'kidsUi.labelCancel' => 'Anuluj',
			'kidsUi.labelAdd' => 'Dodaj',
			'kidsUi.labelFamilyNight' => 'Rodzinny wieczór',
			'kidsUi.labelJustMe' => 'Tylko ja',
			'kidsUi.labelWatchTogether' => 'Oglądaj razem',
			'kidsUi.labelPastNights' => 'Poprzednie wieczory',
			'kidsUi.labelEveryoneVotesGuestsFollowTheChildrensViewingLimits' => 'Wszyscy głosują. Goście przestrzegają ograniczeń oglądania dla dzieci.',
			'kidsUi.labelContinue' => 'Kontynuuj',
			'kidsUi.labelFunny' => 'Śmieszne',
			'kidsUi.labelMagic' => 'Magia',
			'kidsUi.labelAdventure' => 'Przygoda',
			'kidsUi.labelAnimals' => 'Zwierzęta',
			'kidsUi.labelSleepy' => 'Śpiący',
			'kidsUi.labelAnyLength' => 'Dowolna długość',
			'kidsUi.labelUpTo30Min' => 'Do 30 minut',
			'kidsUi.labelUpTo1Hour' => 'Do 1 godziny',
			'kidsUi.labelFullMovie' => 'Pełny film',
			'kidsUi.labelSkipAndSurpriseUs' => 'Pomiń i zaskocz nas',
			'kidsUi.labelFindMovies' => 'Znajdź filmy',
			'kidsUi.labelPickForUs' => 'Wybierz dla nas',
			'kidsUi.labelAllMatchingMoviesAreAlreadyHere' => 'Wszystkie pasujące filmy są już tutaj.',
			'kidsUi.labelChooseAnotherMovie' => 'Wybierz inny film',
			'kidsUi.labelNoMatchesYetTryAnotherMoodOrLength' => 'Nie ma jeszcze żadnych meczów. Wypróbuj inny nastrój lub długość.',
			'kidsUi.labelStartVoting' => 'Zacznij głosować',
			'kidsUi.labelPickForMe' => 'Wybierz dla mnie',
			'kidsUi.labelBrowseAll' => 'Przeglądaj wszystko',
			'kidsUi.labelReplaceLast' => 'Wymień ostatni',
			'kidsUi.labelAddMovie' => 'Dodaj film',
			'kidsUi.labelChooseYourMovie' => 'Wybierz swój film',
			'kidsUi.label01Or2Points' => '0, 1 lub 2 punkty',
			'kidsUi.labelStillTiedARandomDrawPickedThisMovie' => 'Nadal związany! Ten film wybrało losowe losowanie.',
			'kidsUi.labelStartMovie' => 'Rozpocznij film',
			'kidsUi.labelHideResults' => 'Ukryj wyniki',
			'kidsUi.labelSeeResults' => 'Zobacz wyniki',
			'kidsUi.labelVoteAgain' => 'Zagłosuj ponownie',
			'kidsUi.labelMoviesYouStartHereWillAppearOnThis' => 'Filmy, które tu uruchomisz, pojawią się na tej półce.',
			'kidsUi.labelCouldNotSaveYourCinema' => 'Nie udało się zapisać Twojego kina.',
			'kidsUi.labelDidYouEnjoyIt' => 'Czy podobało ci się?',
			'kidsUi.labelLovedIt' => 'Bardzo mi się podobało',
			'kidsUi.labelItWasGood' => 'To było dobre',
			'kidsUi.labelNotForMe' => 'Nie dla mnie',
			'kidsUi.labelCouldNotSaveYourRating' => 'Nie można zapisać Twojej oceny.',
			'kidsUi.labelMovieNight' => 'Wieczór filmowy',
			'kidsUi.labelWhosWatching' => 'Kto ogląda?',
			'kidsUi.labelWhatsTheMood' => 'Jaki jest nastrój?',
			'kidsUi.labelChooseAMoodAndALength' => 'Wybierz nastrój i długość.',
			'kidsUi.labelTonightsNominees' => 'Nominowani dzisiejszego wieczoru',
			'kidsUi.labelChooseAMovieOrBrowseAll' => 'Wybierz film lub przejrzyj wszystkie.',
			'kidsUi.labelChooseAPosterToReplaceIt' => 'Wybierz plakat, który go zastąpi.',
			'kidsUi.labelYourVotesArePrivate' => 'Twoje głosy są prywatne.',
			'kidsUi.labelReady' => 'Gotowy',
			'kidsUi.labelItsATie' => 'To krawat!',
			'kidsUi.labelRateTheFinalistsAgainAnotherTieGoesTo' => 'Oceń finalistów jeszcze raz. Kolejny remis kończy się losowaniem.',
			'kidsUi.labelFinalVote' => 'Głosowanie końcowe',
			'kidsUi.labelStillTied' => 'Nadal związany!',
			'kidsUi.labelLetTheWheelDecide' => 'Niech koło zadecyduje.',
			'kidsUi.labelTonightsMovie' => 'Dzisiejszy film',
			'kidsUi.labelTonightsWinner' => 'Zwycięzca dzisiejszego wieczoru!',
			'kidsUi.labelChosenByDraw' => 'Wybrany w drodze losowania',
			'kidsUi.labelChooseAMovieToRateIt' => 'Wybierz film, aby go ocenić.',
			'kidsUi.labelYourCinema' => 'Twoje kino',
			'kidsUi.labelRememberedForYourNextMovieNight' => 'Zapamiętane na następny wieczór filmowy.',
			'kidsUi.labelNoIntro' => 'Brak wstępu',
			'kidsUi.labelOriginal' => 'Oryginał',
			'kidsUi.labelLagoon' => 'Laguna',
			'kidsUi.labelPeach' => 'Brzoskwinia',
			'kidsUi.labelLilac' => 'Liliowy',
			'kidsUi.labelSailor' => 'Żeglarz',
			'kidsUi.labelExplorer' => 'Odkrywca',
			'kidsUi.labelBest' => 'Najlepiej',
			'kidsUi.labelMovies' => 'Filmy',
			'kidsUi.labelLibraryUnavailable' => 'Biblioteka niedostępna',
			'kidsUi.labelNoMorePermittedEpisodesAvailable' => 'Nie ma już dostępnych dozwolonych odcinków',
			'kidsUi.labelWholeSeason' => 'Cały sezon',
			'kidsUi.labelSaveSelection' => 'Zapisz wybór',
			'kidsUi.labelCouldNotLoadEpisodesTryAgain' => 'Nie udało się wczytać odcinków. Spróbuj ponownie.',
			'kidsUi.labelNoMoviesFitThisTripTryMoreTime' => 'Żaden film nie pasuje do tej wycieczki. Wypróbuj więcej czasu lub wolnego miejsca.',
			'kidsUi.labelSelected' => 'Wybrane',
			'kidsUi.labelDownloaded' => 'Pobrano',
			'kidsUi.labelSmallest' => 'Najmniejszy',
			'kidsUi.labelPackForMyTrip' => 'Spakuj się na moją podróż',
			'kidsUi.labelPickYourTripLengthAndFilePreferencePack' => 'Wybierz długość podróży i preferencje pliku. Pakiet na moją podróż zastępuje selekcję filmami, które pasują. Jakość zależy od dostępnych wersji.',
			'kidsUi.labelSearchTitles' => 'Wyszukaj tytuły',
			'kidsUi.labelJumpToLetter' => 'Przejdź do litery',
			'kidsUi.labelAll' => 'Wszystko',
			'kidsUi.labelShows' => 'Seriale TV',
			'kidsUi.labelNoTitlesHereYet' => 'Nie ma tu jeszcze żadnych tytułów',
			'kidsUi.labelCouldNotCancelDownload' => 'Nie można anulować pobierania',
			'kidsUi.labelShow' => 'Serial TV',
			'kidsUi.labelContinueWatching' => 'Kontynuuj oglądanie',
			'kidsUi.labelShortAdventures' => 'Krótkie przygody',
			'kidsUi.labelMiniMovies' => 'Minifilmy',
			'kidsUi.labelSomethingNew' => 'Coś nowego',
			'kidsUi.labelFindMoreShows' => 'Znajdź więcej programów',
			'kidsUi.labelResume' => 'Wznów',
			'kidsUi.labelPlay' => 'Odtwórz',
			'kidsUi.labelStartWatching' => 'Zacznij oglądać',
			'kidsUi.labelPreviousTitle' => 'Poprzedni tytuł',
			'kidsUi.labelNextTitle' => 'Następny tytuł',
			'kidsUi.labelDetails' => 'Szczegóły',
			'kidsUi.labelRemoveFavourite' => 'Usuń ulubione',
			'kidsUi.labelAddFavourite' => 'Dodaj ulubione',
			'kidsUi.labelRemoveFromWatchLater' => 'Usuń z Obejrzyj później',
			'kidsUi.labelAddToWatchLater' => 'Dodaj do obejrzenia później',
			'kidsUi.labelPlayAgain' => 'Zagraj ponownie',
			'kidsUi.labelMoreEpisodes' => 'Więcej odcinków',
			'kidsUi.labelJustOneEpisode' => 'Tylko jeden odcinek',
			'kidsUi.labelFinishAMovieOrEpisodeAndItWill' => 'Zakończ film lub odcinek, a pojawi się on tutaj.',
			'kidsUi.labelYourFinishedStoriesArentAvailableRightNow' => 'Twoje ukończone historie nie są teraz dostępne.',
			'kidsUi.labelChooseYourFirstStoryForThisCollection' => 'Wybierz swoją pierwszą historię do tej kolekcji.',
			'kidsUi.labelNoStoriesFitThisTimeTryALonger' => 'Tym razem żadne historie nie pasują. Wypróbuj dłuższy wybór.',
			'kidsUi.labelPickAnotherStory' => 'Wybierz inną historię',
			'kidsUi.labelAddTitles' => 'Dodaj tytuły',
			'kidsUi.labelKidsRadio' => 'Radio dla dzieci',
			'kidsUi.labelMyFavourites' => 'Moje ulubione',
			'kidsUi.labelSomeStoriesAreUnavailable' => 'Niektóre historie są niedostępne',
			'kidsUi.labelSeeAll' => 'Zobacz wszystko',
			'kidsUi.labelMyCollections' => 'Moje zbiory',
			'kidsUi.labelEditCollections' => 'Edytuj kolekcje',
			'kidsUi.labelPrepareForTravelParentPin' => 'Przygotuj się do podróży · PIN rodzica',
			'kidsUi.labelWaitingForAnAvailableCopy' => 'Czekam na dostępny egzemplarz',
			'kidsUi.labelWaitingForTheHostToPickAMovie' => 'Czekam, aż gospodarz wybierze film',
			'kidsUi.labelThemeColour' => 'Kolor motywu',
			'kidsUi.labelDefault' => 'Domyślne',
			'kidsUi.labelSaved' => 'Zapisano',
			'kidsUi.labelCouldNotPlayThisTrack' => 'Nie można odtworzyć tego utworu.',
			'kidsUi.labelNoApprovedTracksAvailableRightNow' => 'W tej chwili nie są dostępne żadne zatwierdzone utwory.',
			'kidsUi.labelSleepTimer' => 'Timer uśpienia',
			'kidsUi.labelMusicAndStoriesPickedByAParent' => 'Muzyka i historie wybrane przez rodzica',
			'kidsUi.labelTravelMyDownloads' => 'Podróże • Moje pliki do pobrania',
			'kidsUi.labelWaitingForAParent' => 'Czekam na rodzica',
			'kidsUi.labelAskAParent' => 'Zapytaj rodzica',
			'kidsUi.labelHomeStyle' => 'Styl domowy',
			'kidsUi.labelAuto' => 'Automat',
			'kidsUi.labelKids' => 'Dzieci',
			'kidsUi.labelOlderKids' => 'Starsze dzieci',
			'kidsUi.labelMyCompanion' => 'Mój towarzysz',
			'kidsUi.labelReadFocusedTitlesAloud' => 'Przeczytaj na głos wybrane tytuły',
			'kidsUi.labelHomeAvatarAccessory' => 'Akcesorium do awatara domowego',
			'kidsUi.labelOutfit' => 'Strój',
			'kidsUi.labelColour' => 'Kolor',
			'kidsUi.labelFamilyIntelligence' => 'Inteligencja rodzinna',
			'kidsUi.labelCheckAgeRatingsReviewTitlesAndSetContent' => 'Sprawdź kategorie wiekowe, przeglądaj tytuły i ustalaj limity treści',
			'kidsUi.labelSensitiveContent' => 'Treści wrażliwe',
			'kidsUi.labelHidesMatchesInEnglishDescriptionsGenresAndAdvisories' => 'Ukrywa dopasowania w angielskich opisach, gatunkach i poradach. Brakujące lub niekompletne etykiety mogą powodować pominięcie scen.',
			'kidsUi.labelTravelDownloadAllowance' => 'Limit pobierania plików podróżnych',
			'kidsUi.labelUsesReportedMediaSizesExistingDownloadsAreKept' => 'Używa zgłoszonych rozmiarów multimediów. Istniejące pliki do pobrania zostaną zachowane.',
			'kidsUi.labelNoLimit' => 'Bez limitu',
			'kidsUi.labelPlayTheNextEpisodeAutomatically' => 'Odtwórz następny odcinek automatycznie',
			'kidsUi.labelAlwaysOffInTheLast30MinutesBefore' => 'Zawsze wyłączone w ciągu ostatnich 30 minut przed snem.',
			'kidsUi.labelOnlyStartMoviesThatFitBeforeBedtime' => 'Oglądaj tylko te filmy, które pasują przed snem',
			'kidsUi.labelUsesTheFullRuntimeMoviesWithoutARuntime' => 'Wykorzystuje cały czas działania. W przypadku filmów bez środowiska wykonawczego należy to wyłączyć.',
			'kidsUi.labelSaturdayAndSunday' => 'Sobota i niedziela',
			'kidsUi.labelUseDailyLimit' => 'Skorzystaj z dziennego limitu',
			'kidsUi.labelLearningHours' => 'Godziny nauki',
			'kidsUi.labelOnlyTitlesMarkedByAParentInKids' => 'W tych godzinach można odtwarzać tylko tytuły zaznaczone przez rodzica w profilach Dzieci. Bez zaznaczonych tytułów odtwarzanie jest blokowane.',
			'kidsUi.labelLearningStarts' => 'Rozpoczyna się nauka',
			'kidsUi.labelLearningEnds' => 'Nauka się kończy',
			'kidsUi.labelLearning' => 'Nauka',
			'kidsUi.labelReviewOnThisDevice' => 'Recenzja tego urządzenia',
			'kidsUi.labelAllowOnePlaybackStart' => 'Zezwalaj na jedno rozpoczęcie odtwarzania',
			'kidsUi.labelApproveThisEpisode' => 'Zatwierdź ten odcinek',
			'kidsUi.labelAlwaysApproveAgeAndLibraryRulesStillApply' => 'Zawsze zatwierdzaj • nadal obowiązują zasady dotyczące wieku i biblioteki',
			'kidsUi.labelDeny' => 'Odmów',
			'kidsUi.labelNoLibraryTitlesOnHomeOpenAMovie' => 'Brak tytułów bibliotecznych na stronie głównej. Otwórz film lub program i wybierz Profile dzieci.',
			'kidsUi.labelAParentRatingCanFillAMissingRating' => 'Ocena nadrzędna może wypełnić brakującą ocenę. Nadal obowiązują bardziej rygorystyczne zasady dotyczące wieku i bibliotek.',
			'kidsUi.labelParentMinimumAge' => 'Minimalny wiek rodzica',
			'kidsUi.labelNotSet' => 'Nie ustawiono',
			'kidsUi.labelNotAssessed' => 'Nie oceniane',
			'kidsUi.labelBlockThisTitle' => 'Zablokuj ten tytuł',
			'kidsUi.labelConflictingTitleIdsCheckYourServerMatch' => 'Sprzeczne identyfikatory tytułów · sprawdź dopasowanie serwera',
			'kidsUi.labelBlocked' => 'Zablokowany',
			'kidsUi.labelFamilyGuide' => 'Przewodnik rodzinny',
			'kidsUi.labelMovieNightCinemaIntro' => 'Wprowadzenie do kina na Noc Filmową',
			'kidsUi.labelShowTheTheatreWhileTheMovieLoads' => 'Pokaż kino podczas ładowania filmu.',
			'kidsUi.labelWorldsLibraryCheck' => 'Sprawdzanie biblioteki światów',
			'kidsUi.labelAllAvailableLibrariesLoaded' => 'Załadowano wszystkie dostępne biblioteki.',
			'kidsUi.labelCheckUsUkAndGermanCertificationsThroughTmdb' => 'Sprawdź certyfikaty w USA, Wielkiej Brytanii i Niemczech za pośrednictwem TMDB i poszukaj wskazówek dotyczących treści w opisach Cinemeta. Czeki udostępniają identyfikatory tytułów, a nie dane podrzędne. Recenzje są zapisywane na tym urządzeniu.',
			'kidsUi.labelCheckMoviesAndShowsOnHome' => 'Sprawdź filmy i programy na stronie głównej',
			'kidsUi.labelCheckThisTitle' => 'Sprawdź ten tytuł',
			'kidsUi.labelOnlyVerifiedTitles' => 'Tylko sprawdzone tytuły',
			'kidsUi.labelHideUncheckedTitlesAndConflictingRatingsUntilReviewed' => 'Ukryj niezaznaczone tytuły i sprzeczne oceny do czasu sprawdzenia. Wymagany jest znany wiek.',
			'kidsUi.labelContentLimits' => 'Limity treści',
			'kidsUi.labelMaximumIntensityAllowed' => 'Maksymalna dozwolona intensywność',
			'kidsUi.labelUsesYourAssessmentsAndEnglishMetadataCluesUnlabelled' => 'Wykorzystuje Twoje oceny i wskazówki dotyczące metadanych w języku angielskim. Sceny nieoznaczone można pominąć.',
			'kidsUi.labelNeedsReview' => 'Wymaga przeglądu',
			'kidsUi.labelCheckedTitles' => 'Sprawdzone tytuły',
			'kidsUi.labelPyjamas' => 'Piżama',
			'kidsUi.labelGoodnight' => 'Dobranoc',
			'kidsUi.labelFinishThisEpisode' => 'Zakończ ten odcinek',
			'kidsUi.labelRemoveFromKidsRadio' => 'Usuń z radia dla dzieci',
			'kidsUi.labelAddToKidsRadioRatingAndLibraryRules' => 'Dodaj do Radia dla dzieci • Obowiązują zasady dotyczące oceniania i biblioteki',
			'kidsUi.labelRemoveFromAskAParent' => 'Usuń z Zapytaj rodzica',
			'kidsUi.labelShowTitleInAskAParent' => 'Pokaż tytuł w Zapytaj rodzica',
			'kidsUi.labelRemoveFromLearningHours' => 'Usuń z godzin nauki',
			'kidsUi.labelAllowDuringLearningHours' => 'Zezwalaj w godzinach nauki',
			'kidsUi.labelRemoveFromParentPicks' => 'Usuń z wyborów nadrzędnych',
			'kidsUi.labelSendToParentPicks' => 'Wyślij do wybranych rodziców',
			'kidsUi.labelUnhide' => 'Odkryj',
			'kidsUi.labelHide' => 'Ukryj',
			'kidsUi.labelRemoveApproval' => 'Usuń zatwierdzenie',
			'kidsUi.labelApprove' => 'Zatwierdź',
			'kidsUi.labelApproveForAllLinkedKids' => 'Zatwierdź dla wszystkich połączonych dzieci',
			'kidsUi.labelParentPicks' => 'Wybiera rodzic',
			'kidsUi.labelSpace' => 'Kosmos',
			'kidsUi.labelBecauseYouLove' => 'Bo lubisz…',
			'kidsUi.labelNewAdventures' => 'Nowe przygody',
			'kidsUi.labelCosyStories' => 'Przytulne historie',
			'kidsUi.labelMadeForYou' => 'Stworzone dla Ciebie',
			'kidsUi.labelFastFun' => 'Szybko i przyjemnie',
			'kidsUi.labelHeroes' => 'Bohaterowie',
			'kidsUi.labelFairyTales' => 'Bajki',
			'kidsUi.labelSingAlong' => 'Śpiewaj razem',
			'kidsUi.labelRobots' => 'Roboty',
			'kidsUi.labelDragons' => 'Smoki',
			'kidsUi.labelMysteries' => 'Tajemnice',
			'kidsUi.labelSports' => 'Sport',
			'kidsUi.labelPirates' => 'Piraci',
			'kidsUi.labelBedtime' => 'Pora snu',
			'kidsUi.labelTogether' => 'Razem',
			'kidsUi.labelCrown' => 'Korona',
			'kidsUi.labelFlower' => 'Kwiat',
			'kidsUi.labelStar' => 'Gwiazda',
			'kidsUi.labelHeadphones' => 'Słuchawki',
			'kidsUi.labelNone' => 'Żadne',
			'kidsUi.labelFox' => 'Lis',
			'kidsUi.labelBear' => 'Niedźwiedź',
			'kidsUi.labelOwl' => 'Sowa',
			'kidsUi.labelPanda' => 'Panda',
			'kidsUi.labelCat' => 'Kot',
			'kidsUi.labelDog' => 'Pies',
			'kidsUi.labelScaryScenes' => 'Straszne sceny',
			'kidsUi.labelViolence' => 'Przemoc',
			'kidsUi.labelStrongLanguage' => 'Mocny język',
			'kidsUi.labelMatureThemes' => 'Dojrzałe tematy',
			'kidsUi.labelFlashingLights' => 'Migające światła',
			'kidsUi.labelIntenseScenes' => 'Intensywne sceny',
			'kidsUi.labelSexualContent' => 'Treść seksualna',
			'kidsUi.labelAlcoholAndDrugs' => 'Alkohol i narkotyki',
			'kidsUi.labelMild' => 'Łagodny',
			'kidsUi.labelModerate' => 'Umiarkowane',
			'kidsUi.labelStrong' => 'Silny',
			'kidsUi.labelWatchRequest' => 'Prośba o obejrzenie',
			'kidsUi.labelIncludingShortEpisodes' => 'Zawiera krótkie odcinki',
			'kidsUi.labelSpaceUnknown' => 'Przestrzeń nieznana',
			'kidsUi.labelUnrated' => 'Bez oceny',
			'kidsUi.labelConnectTmdbInDiscoverForCertifications' => 'Połącz się z TMDB w Discover, aby uzyskać certyfikaty.',
			'kidsUi.labelMovie' => 'Film',
			'kidsUi.welcomeName' => ({required Object name}) => 'Witamy, ${name}',
			'kidsUi.turnName' => ({required Object name}) => 'Kolej na ${name}',
			'kidsUi.passName' => ({required Object name}) => 'Przejdź do ${name}',
			'kidsUi.chooseDevice' => ({required Object name}) => 'Niech ${name} wybierze',
			'kidsUi.voteDevice' => ({required Object name}) => 'Głosuj na ${name}',
			'kidsUi.seatCount' => ({required Object count}) => '${count} z 8 miejsc zajętych',
			'kidsUi.voterCount' => ({required Object number, required Object total}) => 'Wyborca ${number} z ${total}',
			'kidsUi.movieCount' => ({required Object number, required Object total}) => '${number} z ${total}',
			'kidsUi.pointTotal' => ({required Object score}) => '${score} punktów',
			'kidsUi.availableTime' => ({required Object count}) => 'Dostępne ${count} minut',
			'kidsUi.minutesShort' => ({required Object count}) => '${count} minut',
			'kidsUi.minutesLeft' => ({required Object count}) => 'Pozostało ${count} minut',
			'kidsUi.hoursShort' => ({required Object count}) => '${count} godz',
			'kidsUi.cinemaName' => ({required Object name}) => 'Kino: ${name}',
			'kidsUi.becauseTitle' => ({required Object name}) => 'Ponieważ oglądałeś ${name}',
			'kidsUi.addCollection' => ({required Object name}) => 'Dodaj do ${name}',
			'kidsUi.removeCollection' => ({required Object name}) => 'Usuń z ${name}',
			'kidsUi.travelTitle' => ({required Object count}) => 'Pobierz wybrane (${count})',
			'kidsUi.travelQueue' => ({required Object count}) => '${count} w kolejce',
			'kidsUi.travelMissing' => ({required Object count}) => '${count} nie znajduje się w kolejce. Sprawdź ustawienia połączenia, przechowywania i pobierania.',
			'kidsUi.spaceFree' => ({required Object size}) => 'Dostępne ${size}',
			'kidsUi.spaceSelected' => ({required Object size}) => 'Wybrano ${size}',
			'kidsUi.checkingTitles' => ({required Object number, required Object total}) => 'Sprawdzam ${number} z ${total}',
			'kidsUi.checkedTitles' => ({required Object count}) => '${count} sprawdzone',
			'kidsUi.failedTitles' => ({required Object count}) => '${count} niedostępny',
			'kidsUi.cannotOpen' => ({required Object name}) => 'Nie można otworzyć ${name}.',
			'kidsUi.serverRating' => ({required Object name}) => 'Serwer: ${name}',
			'kidsUi.parentRating' => ({required Object name}) => 'Rodzic: ${name}',
			'kidsUi.contentClues' => ({required Object name}) => 'Wskazówki do kina: ${name}',
			'kidsUi.titlesLoaded' => ({required Object count}) => 'Załadowano ${count} tytułów',
			'kidsUi.continueShow' => ({required Object season, required Object episode}) => 'Kontynuuj S${season} E${episode}',
			'kidsUi.episodeNumber' => ({required Object episode}) => 'E${episode}',
			'kidsUi.seasonEpisode' => ({required Object season, required Object episode}) => 'S${season} E${episode}',
			'kidsUi.labelEmotionalDistress' => 'Niepokój emocjonalny',
			'kidsUi.labelRooftops' => 'Dachy',
			'kidsUi.labelMoonrise' => 'Wschód Księżyca',
			'kidsUi.labelSunlitCoast' => 'Słoneczne wybrzeże',
			'kidsUi.labelAfterglow' => 'Poświata',
			_ => null,
		};
	}
}
