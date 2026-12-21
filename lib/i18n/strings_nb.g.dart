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
class TranslationsNb extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsNb({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.nb,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <nb>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	late final TranslationsNb _root = this; // ignore: unused_field

	@override 
	TranslationsNb $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsNb(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$tonight$nb tonight = _Translations$tonight$nb._(_root);
	@override late final _Translations$mobileLibrary$nb mobileLibrary = _Translations$mobileLibrary$nb._(_root);
	@override late final _Translations$profileStartup$nb profileStartup = _Translations$profileStartup$nb._(_root);
	@override late final _Translations$subtitleUpload$nb subtitleUpload = _Translations$subtitleUpload$nb._(_root);
	@override late final _Translations$personSpotlight$nb personSpotlight = _Translations$personSpotlight$nb._(_root);
	@override late final _Translations$detailExtras$nb detailExtras = _Translations$detailExtras$nb._(_root);
	@override late final _Translations$favoriteAvailability$nb favoriteAvailability = _Translations$favoriteAvailability$nb._(_root);
	@override late final _Translations$mobileUi$nb mobileUi = _Translations$mobileUi$nb._(_root);
	@override late final _Translations$family$nb family = _Translations$family$nb._(_root);
	@override late final _Translations$posterDetails$nb posterDetails = _Translations$posterDetails$nb._(_root);
	@override late final _Translations$libraryPolish$nb libraryPolish = _Translations$libraryPolish$nb._(_root);
	@override late final _Translations$showSchedule$nb showSchedule = _Translations$showSchedule$nb._(_root);
	@override late final _Translations$awardsCatalog$nb awardsCatalog = _Translations$awardsCatalog$nb._(_root);
	@override late final _Translations$searchDiscovery$nb searchDiscovery = _Translations$searchDiscovery$nb._(_root);
	@override late final _Translations$lurokaPlayerDesign$nb lurokaPlayerDesign = _Translations$lurokaPlayerDesign$nb._(_root);
	@override late final _Translations$lurokaWorkspace$nb lurokaWorkspace = _Translations$lurokaWorkspace$nb._(_root);
	@override late final _Translations$mobileFixes$nb mobileFixes = _Translations$mobileFixes$nb._(_root);
	@override late final _Translations$downloadsRedesign$nb downloadsRedesign = _Translations$downloadsRedesign$nb._(_root);
	@override late final _Translations$kidsShelf$nb kidsShelf = _Translations$kidsShelf$nb._(_root);
	@override late final _Translations$kidsHome$nb kidsHome = _Translations$kidsHome$nb._(_root);
	@override late final _Translations$tvSettingsV2$nb tvSettingsV2 = _Translations$tvSettingsV2$nb._(_root);
	@override late final _Translations$settingsRedesign$nb settingsRedesign = _Translations$settingsRedesign$nb._(_root);
	@override late final _Translations$onboarding$nb onboarding = _Translations$onboarding$nb._(_root);
	@override late final _Translations$household$nb household = _Translations$household$nb._(_root);
	@override late final _Translations$detailComposition$nb detailComposition = _Translations$detailComposition$nb._(_root);
	@override late final _Translations$kids$nb kids = _Translations$kids$nb._(_root);
	@override late final _Translations$lurokaDiscovery$nb lurokaDiscovery = _Translations$lurokaDiscovery$nb._(_root);
	@override late final _Translations$app$nb app = _Translations$app$nb._(_root);
	@override late final _Translations$appIcon$nb appIcon = _Translations$appIcon$nb._(_root);
	@override late final _Translations$auth$nb auth = _Translations$auth$nb._(_root);
	@override late final _Translations$common$nb common = _Translations$common$nb._(_root);
	@override late final _Translations$tvHints$nb tvHints = _Translations$tvHints$nb._(_root);
	@override late final _Translations$screens$nb screens = _Translations$screens$nb._(_root);
	@override late final _Translations$mediaExtras$nb mediaExtras = _Translations$mediaExtras$nb._(_root);
	@override late final _Translations$update$nb update = _Translations$update$nb._(_root);
	@override late final _Translations$supporter$nb supporter = _Translations$supporter$nb._(_root);
	@override late final _Translations$settings$nb settings = _Translations$settings$nb._(_root);
	@override late final _Translations$themeEditor$nb themeEditor = _Translations$themeEditor$nb._(_root);
	@override late final _Translations$seriesBrowser$nb seriesBrowser = _Translations$seriesBrowser$nb._(_root);
	@override late final _Translations$titlePage$nb titlePage = _Translations$titlePage$nb._(_root);
	@override late final _Translations$tvMenus$nb tvMenus = _Translations$tvMenus$nb._(_root);
	@override late final _Translations$lurokaPlayer$nb lurokaPlayer = _Translations$lurokaPlayer$nb._(_root);
	@override late final _Translations$lurokaSettings$nb lurokaSettings = _Translations$lurokaSettings$nb._(_root);
	@override late final _Translations$playerChrome$nb playerChrome = _Translations$playerChrome$nb._(_root);
	@override late final _Translations$tvLayout$nb tvLayout = _Translations$tvLayout$nb._(_root);
	@override late final _Translations$studios$nb studios = _Translations$studios$nb._(_root);
	@override late final _Translations$dashboard$nb dashboard = _Translations$dashboard$nb._(_root);
	@override late final _Translations$lurokaCatalog$nb lurokaCatalog = _Translations$lurokaCatalog$nb._(_root);
	@override late final _Translations$referenceDetails$nb referenceDetails = _Translations$referenceDetails$nb._(_root);
	@override late final _Translations$lurokaThemes$nb lurokaThemes = _Translations$lurokaThemes$nb._(_root);
	@override late final _Translations$customPerformance$nb customPerformance = _Translations$customPerformance$nb._(_root);
	@override late final _Translations$homeLayout$nb homeLayout = _Translations$homeLayout$nb._(_root);
	@override late final _Translations$screenTime$nb screenTime = _Translations$screenTime$nb._(_root);
	@override late final _Translations$activityStats$nb activityStats = _Translations$activityStats$nb._(_root);
	@override late final _Translations$search$nb search = _Translations$search$nb._(_root);
	@override late final _Translations$hotkeys$nb hotkeys = _Translations$hotkeys$nb._(_root);
	@override late final _Translations$fileInfo$nb fileInfo = _Translations$fileInfo$nb._(_root);
	@override late final _Translations$mediaMenu$nb mediaMenu = _Translations$mediaMenu$nb._(_root);
	@override late final _Translations$rateSheet$nb rateSheet = _Translations$rateSheet$nb._(_root);
	@override late final _Translations$accessibility$nb accessibility = _Translations$accessibility$nb._(_root);
	@override late final _Translations$tooltips$nb tooltips = _Translations$tooltips$nb._(_root);
	@override late final _Translations$audioTracks$nb audioTracks = _Translations$audioTracks$nb._(_root);
	@override late final _Translations$videoControls$nb videoControls = _Translations$videoControls$nb._(_root);
	@override late final _Translations$messages$nb messages = _Translations$messages$nb._(_root);
	@override late final _Translations$sourceLibraries$nb sourceLibraries = _Translations$sourceLibraries$nb._(_root);
	@override late final _Translations$subtitlingStyling$nb subtitlingStyling = _Translations$subtitlingStyling$nb._(_root);
	@override late final _Translations$mpvConfig$nb mpvConfig = _Translations$mpvConfig$nb._(_root);
	@override late final _Translations$dialog$nb dialog = _Translations$dialog$nb._(_root);
	@override late final _Translations$profiles$nb profiles = _Translations$profiles$nb._(_root);
	@override late final _Translations$connections$nb connections = _Translations$connections$nb._(_root);
	@override late final _Translations$serversAccounts$nb serversAccounts = _Translations$serversAccounts$nb._(_root);
	@override late final _Translations$accountPreferences$nb accountPreferences = _Translations$accountPreferences$nb._(_root);
	@override late final _Translations$discover$nb discover = _Translations$discover$nb._(_root);
	@override late final _Translations$errors$nb errors = _Translations$errors$nb._(_root);
	@override late final _Translations$libraries$nb libraries = _Translations$libraries$nb._(_root);
	@override late final _Translations$about$nb about = _Translations$about$nb._(_root);
	@override late final _Translations$serverSelection$nb serverSelection = _Translations$serverSelection$nb._(_root);
	@override late final _Translations$hubDetail$nb hubDetail = _Translations$hubDetail$nb._(_root);
	@override late final _Translations$logs$nb logs = _Translations$logs$nb._(_root);
	@override late final _Translations$startup$nb startup = _Translations$startup$nb._(_root);
	@override late final _Translations$licenses$nb licenses = _Translations$licenses$nb._(_root);
	@override late final _Translations$navigation$nb navigation = _Translations$navigation$nb._(_root);
	@override late final _Translations$explore$nb explore = _Translations$explore$nb._(_root);
	@override late final _Translations$liveTv$nb liveTv = _Translations$liveTv$nb._(_root);
	@override late final _Translations$collections$nb collections = _Translations$collections$nb._(_root);
	@override late final _Translations$playlists$nb playlists = _Translations$playlists$nb._(_root);
	@override late final _Translations$music$nb music = _Translations$music$nb._(_root);
	@override late final _Translations$watchTogether$nb watchTogether = _Translations$watchTogether$nb._(_root);
	@override late final _Translations$downloads$nb downloads = _Translations$downloads$nb._(_root);
	@override late final _Translations$shaders$nb shaders = _Translations$shaders$nb._(_root);
	@override late final _Translations$companionRemote$nb companionRemote = _Translations$companionRemote$nb._(_root);
	@override late final _Translations$videoSettings$nb videoSettings = _Translations$videoSettings$nb._(_root);
	@override late final _Translations$performanceOverlay$nb performanceOverlay = _Translations$performanceOverlay$nb._(_root);
	@override late final _Translations$externalPlayer$nb externalPlayer = _Translations$externalPlayer$nb._(_root);
	@override late final _Translations$metadataEdit$nb metadataEdit = _Translations$metadataEdit$nb._(_root);
	@override late final _Translations$matchScreen$nb matchScreen = _Translations$matchScreen$nb._(_root);
	@override late final _Translations$serverTasks$nb serverTasks = _Translations$serverTasks$nb._(_root);
	@override late final _Translations$trakt$nb trakt = _Translations$trakt$nb._(_root);
	@override late final _Translations$mdblistShelves$nb mdblistShelves = _Translations$mdblistShelves$nb._(_root);
	@override late final _Translations$seerr$nb seerr = _Translations$seerr$nb._(_root);
	@override late final _Translations$services$nb services = _Translations$services$nb._(_root);
	@override late final _Translations$offlineRecovery$nb offlineRecovery = _Translations$offlineRecovery$nb._(_root);
	@override late final _Translations$releaseUpdates$nb releaseUpdates = _Translations$releaseUpdates$nb._(_root);
	@override late final _Translations$profileIntegrations$nb profileIntegrations = _Translations$profileIntegrations$nb._(_root);
	@override late final _Translations$profileSetupGuide$nb profileSetupGuide = _Translations$profileSetupGuide$nb._(_root);
	@override late final _Translations$animeFavorites$nb animeFavorites = _Translations$animeFavorites$nb._(_root);
	@override late final _Translations$addServer$nb addServer = _Translations$addServer$nb._(_root);
	@override late final _Translations$episodeDetails$nb episodeDetails = _Translations$episodeDetails$nb._(_root);
	@override late final _Translations$tvEdgeMenu$nb tvEdgeMenu = _Translations$tvEdgeMenu$nb._(_root);
	@override late final _Translations$showDetailLayout$nb showDetailLayout = _Translations$showDetailLayout$nb._(_root);
	@override late final _Translations$iconStyles$nb iconStyles = _Translations$iconStyles$nb._(_root);
	@override late final _Translations$kidsUi$nb kidsUi = _Translations$kidsUi$nb._(_root);
}

// Path: tonight
class _Translations$tonight$nb extends Translations$tonight$en {
	_Translations$tonight$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Hva skal vi se i kveld?';
	@override String get shortcut => 'Opptil tre filmer du ikke har sett, fra bibliotekene dine.';
	@override String get length => 'Tilgjengelig tid';
	@override String get anyLength => 'Alle lengder';
	@override String minutes({required Object value}) => '${value} min';
	@override String upTo({required Object value}) => 'Opptil ${value}';
	@override String get genres => 'Sjangre';
	@override String get anyGenre => 'Alle sjangre';
	@override String get matchAnyGenre => 'En film trenger bare å passe til én av de valgte sjangrene.';
	@override String get noGenres => 'De valgte bibliotekene har ingen sjangre oppført.';
	@override String get genreFailed => 'Kunne ikke laste inn sjangre. Lukk menyen og prøv igjen.';
	@override String get animation => 'Animasjon';
	@override String get includeAnimation => 'Med animasjonsfilm';
	@override String get noAnimation => 'Uten animasjonsfilm';
	@override String get animationOnly => 'Kun animasjonsfilm';
	@override String get shortlist => 'Kveldens utvalg';
	@override String get more => 'Vis tre til';
	@override String get newSample => 'Se etter flere';
	@override String get noMore => 'Ingen flere treff';
	@override String get noMatches => 'Ingen usette filmer passer. Bytt sjangre eller velg mer tid.';
	@override String get noSampleMatches => 'Ingen treff i dette utvalget. Endre filtrene eller søk igjen.';
	@override String get unavailable => 'Disse forslagene er ikke lenger tilgjengelige for denne profilen.';
	@override String timeToSpare({required Object duration}) => '${duration} til overs';
	@override String get details => 'Detaljer';
	@override String get swap => 'Bytt ut denne filmen';
}

// Path: mobileLibrary
class _Translations$mobileLibrary$nb extends Translations$mobileLibrary$en {
	_Translations$mobileLibrary$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get pickerSubtitle => 'Velg en samling å utforske';
	@override String get searchLibraries => 'Søk i biblioteker';
	@override String get noLibraries => 'Ingen samsvarende biblioteker';
	@override String get ascending => 'Stigende';
	@override String get descending => 'Synkende';
	@override String get sort => 'Sorter';
	@override String unwatchedCount({required Object count}) => '${count} usette episoder';
	@override String get latestEpisode => 'Siste episode';
}

// Path: profileStartup
class _Translations$profileStartup$nb extends Translations$profileStartup$en {
	_Translations$profileStartup$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get autoLogin => 'Åpne den sist brukte profilen';
	@override String get autoLoginHint => 'Åpne den siste profilen automatisk når den ikke krever en PIN.';
	@override String get allowKidsExit => 'Tillat å forlate barneprofilen uten foreldre-PIN';
	@override String get allowKidsExitHint => 'Barnet kan bytte til en annen profil uten foreldre-PIN. Profil-PIN gjelder fortsatt.';
	@override String get chooseKidsConnection => 'Velg en annen konto eller server';
	@override String get chooseKidsConnectionHint => 'Etter å ha lagret, koble til en egen konto eller velg en tilkobling fra en annen profil.';
}

// Path: subtitleUpload
class _Translations$subtitleUpload$nb extends Translations$subtitleUpload$en {
	_Translations$subtitleUpload$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get fromPhone => 'Send SRT fra telefonen (QR)';
	@override String get deviceHint => 'For Emby lagres undertekster bare på denne enheten.';
	@override String get deviceSaved => 'Underteksten er lagret på denne enheten. Åpne videoen på nytt og velg den under Undertekster.';
	@override String get phoneFile => 'Velg en SRT-fil (maks. 5 MB).';
	@override String get phoneReceived => 'TV-en har mottatt filen. Se resultatet på TV-en.';
	@override String get phoneFailed => 'Kunne ikke sende. Sjekk filen, Wi-Fi-tilkoblingen og QR-koden på TV-en.';
	@override String get chooseFile => 'Last opp undertekstfil';
	@override String language({required Object name}) => 'Language: ${name}';
	@override String get localFile => 'Choose file';
	@override String get qrInstructions => 'Scan with your phone’s camera. Keep both devices on the same local network and choose an .srt file up to 5 MB.';
	@override String get qrExpired => 'This QR code has expired. Get a new code to try again.';
	@override String get qrNetworkError => 'Couldn’t open a transfer on this network. Check your TV’s connection and try again.';
	@override String get newQrCode => 'Get a new code';
	@override String get applied => 'Subtitle uploaded and selected.';
	@override String get notApplied => 'Subtitle uploaded, but couldn’t activate it yet. Check Subtitles after the server refreshes.';
	@override String get hint => 'Fra denne enheten: SRT, ASS, SSA eller VTT, opptil 5 MB.';
	@override String get success => 'Undertekst lastet opp til serveren. Det vises når serveren oppdaterer elementet.';
	@override String get failed => 'Kunne ikke laste opp underteksten. Sjekk fil- og servertillatelsene.';
}

// Path: personSpotlight
class _Translations$personSpotlight$nb extends Translations$personSpotlight$en {
	_Translations$personSpotlight$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get inYourLibraries => 'i bibliotekene dine';
	@override String libraryTitles({required Object n}) => 'I bibliotekene dine · ${n} titler';
	@override String get readBiography => 'Les biografi';
	@override String get newestFirst => 'Nyeste først';
	@override String get oldestFirst => 'Eldste først';
	@override String get titleAscending => 'Tittel A–Å';
	@override String get sortTitles => 'Sorter filmografi';
	@override String unwatchedEpisodes({required Object n}) => '${n} usette episoder';
	@override String copies({required Object n}) => '${n} bibliotekkopier';
	@override String versions({required Object n}) => '${n} filversjoner';
	@override String get retryTitles => 'Kunne ikke laste inn alle titlene. Prøv på nytt';
}

// Path: detailExtras
class _Translations$detailExtras$nb extends Translations$detailExtras$en {
	_Translations$detailExtras$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get onlineVideos => 'Tilhengere og ekstrautstyr';
	@override String get reviews => 'Anmeldelser';
	@override String get readReview => 'Les hele anmeldelsen';
	@override String directedBy({required Object name}) => 'Mer regissert av ${name}';
	@override String get startingPlayback => 'Starter avspilling…';
	@override String get switchingPlayer => 'Bytter avspiller…';
	@override String get exitTrailer => 'Er du sikker på at du vil avslutte traileren?';
	@override String get tryingAlternate => 'Prøver en annen video…';
	@override String get previewUnavailable => 'Denne forhåndsvisningen kunne ikke spilles av. Du kan åpne den i den originale appen i stedet.';
	@override String get openExternally => 'Åpne den originale videoen';
}

// Path: favoriteAvailability
class _Translations$favoriteAvailability$nb extends Translations$favoriteAvailability$en {
	_Translations$favoriteAvailability$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String availableCount({required Object count}) => '${count} favoritter er nå tilgjengelige';
	@override String get viewFavorites => 'Vis favoritter';
	@override String get available => 'Denne favoritten er nå tilgjengelig i de valgte bibliotekene.';
	@override String newEpisodes({required Object count}) => 'Nye tilgjengelige episoder: ${count}';
}

// Path: mobileUi
class _Translations$mobileUi$nb extends Translations$mobileUi$en {
	_Translations$mobileUi$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get readMore => 'Les mer';
	@override String get readLess => 'Vis mindre';
	@override String get playbackTools => 'Avspillingsalternativer';
	@override String get streamingQuality => 'Streaming kvalitet';
	@override String get fileVersions => 'Filversjoner';
	@override String get qualityAndVersions => 'Strømmekvalitet og filversjoner';
	@override String get hidePlaybackTools => 'Skjul avspillingsverktøy';
	@override String remaining({required Object time}) => '${time} venstre';
	@override String endsAt({required Object time}) => 'Slutter ved ${time}';
	@override String get collection => 'Samlingen din';
	@override String get nowPlaying => 'SPILLER NÅ';
	@override String get popularLibrary => 'Populært i biblioteket ditt';
	@override String get weeklyLibrary => 'Populært i biblioteket ditt denne uken';
}

// Path: family
class _Translations$family$nb extends Translations$family$en {
	_Translations$family$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Profiler og familie';
	@override String get yourPeople => 'Folket ditt';
	@override String get manageHint => 'Administrer personer, barnas sikkerhet og seeraktivitet på denne enheten.';
	@override String get people => 'Folk';
	@override String peopleCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n,
		one: '${n} person',
		other: '${n} mennesker',
	);
	@override String kidsCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n,
		one: '${n} barn',
		other: '${n} barn',
	);
	@override String get you => 'Du';
	@override String get adult => 'Voksen';
	@override String get child => 'Barn';
	@override String get adultTeen => 'Voksen eller tenåring';
	@override String get adultHint => 'Deres egen profil, valgfri profil PIN og deres egne servertilkoblinger.';
	@override String get childHint => 'Aldersgrenser, trygge biblioteker og et barnevennlig utseende. En foreldre-PIN beskytter disse innstillingene.';
	@override String upToAge({required Object age}) => 'Opp til alder ${age}';
	@override String get allAges => 'Alle aldre';
	@override String get switchProfile => 'Bytt profil';
	@override String get switchHint => 'Velg hvem som ser på. Å administrere en person bytter ikke profil.';
	@override String get addPerson => 'Legg til person';
	@override String get addChild => 'Legg til barn';
	@override String get addHint => 'Opprett en voksen-, tenårings- eller barneprofil på denne enheten.';
	@override String get emptyPeople => 'Gjør plass til alle som ser på med deg.';
	@override String get emptyKids => 'Ingen barneprofiler ennå. Legg til et barn for å velge aldersgrenser og trygge biblioteker.';
	@override String get safety => 'Barn og sikkerhet';
	@override String get safetyHint => 'Foreldre-PIN, barneprofiler og aldersgrenser.';
	@override String get protection => 'Beskyttelse';
	@override String get kidsProfiles => 'Barneprofiler';
	@override String get backupHistory => 'Sikkerhetskopiering og historikk';
	@override String get parentPinOn => 'Foreldre-PIN er aktivert';
	@override String get profilePin => 'Profil-PIN';
	@override String get confirmParentPin => 'Bekreft foreldre-PIN';
	@override String get parentPinOff => 'Foreldre-PIN er ikke angitt';
	@override String get missingPin => 'Legg til en foreldre-PIN for å beskytte disse innstillingene.';
	@override String get hideScope => 'Skjul barnas aktivitet fra Fortsett å se i denne Luroka-profilen. Dette endrer ikke delt serverovervåkingslogg.';
	@override String get localScope => 'Barneprofiler og begrensninger lagres på denne enheten. Profiler som bruker samme serverkonto deler fortsatt kontoens overvåkingsfremgang.';
	@override String get clearHistoryConfirm => 'Vil du tillate at titler som er sett av barn vises i Fortsett å se igjen? Barneprofiler, restriksjoner, seertidsstatistikk og servervisningshistorikk vil bli oppbevart.';
	@override String get editRestrictions => 'Rediger begrensninger for barn';
	@override String get activity => 'Viser aktivitet';
	@override String namedActivity({required Object name}) => '${name}s visningsaktivitet';
	@override String get thisProfile => 'Denne profilen';
	@override String get activityScope => 'Avspillingstid registrert av Luroka på denne enheten for den aktive profilen. Dette er statistikk, ikke visningsgrenser eller fullstendig serverhistorikk.';
	@override String get activityUnavailable => 'Visningsaktivitet er ikke tilgjengelig for denne profilen ennå.';
	@override String get finished => 'Ferdig';
}

// Path: posterDetails
class _Translations$posterDetails$nb extends Translations$posterDetails$en {
	_Translations$posterDetails$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get showThemeMusic => 'Spill temamusikk';
	@override String get showThemeMusicDescription => 'Spill av en film eller et programs tema mens detaljsiden er åpen, når den er tilgjengelig på serveren.';
	@override String get catalogEpisodeInfo => 'Vis antall episoder og kjøretid på katalogkort';
	@override String get catalogEpisodeInfoDescription => 'Vis antall episoder og gjennomsnittlig varighet på Oppdag-plakater.';
	@override String get title => 'Plakatdetaljer';
	@override String get description => 'Vis tittelen, året og IMDb-vurderingen under plakater på tvers av Studio, Search, Oppdag og Libraries. Manglende IMDb-rangeringer forblir skjult. Slå av for plakater kun for kunstverk.';
}

// Path: libraryPolish
class _Translations$libraryPolish$nb extends Translations$libraryPolish$en {
	_Translations$libraryPolish$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get compactTvNavigation => 'Kompakt biblioteknavigasjon';
	@override String get compactTvNavigationDescription => 'Vis bibliotekseksjoner og bla gjennom alternativer i en uttrekkbar meny, slik at det blir mer plass til plakater.';
	@override String get openLibraryMenu => 'Åpne bibliotekmenyen';
	@override String get posterDetails => 'Plakatdetaljer';
	@override String get showPosterDetails => 'Vis plakatdetaljer · navn, år og IMDb';
	@override String get hidePosterDetails => 'Skjul plakatdetaljer';
	@override String get overview => 'Oversikt';
	@override String get refreshing => 'Oppdaterer biblioteket …';
	@override String get serverCollections => 'Alle samlinger på denne serveren';
	@override String get serverPlaylists => 'Alle videospillelister på denne serveren';
	@override String get libraryCollections => 'Samlinger i dette biblioteket';
	@override String get searchCollections => 'Søk i samlinger';
	@override String get searchPlaylists => 'Søk i spillelister';
	@override String get searchHint => 'Søk etter navn';
	@override String get titleAscending => 'Tittel A–Å';
	@override String get titleDescending => 'Tittel Z–A';
	@override String get clearFilters => 'Tøm filtre';
	@override String get playlistEmptyTitle => 'Dine filmkvelder, i din rekkefølge';
	@override String get playlistEmptyHint => 'Åpne en tittels Mer-meny og velg Legg til i spilleliste for å lage din første spilleliste.';
	@override String get noMatches => 'Ingen samsvarende navn';
	@override String get indexing => 'Søker i hele katalogen...';
}

// Path: showSchedule
class _Translations$showSchedule$nb extends Translations$showSchedule$en {
	_Translations$showSchedule$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get today => 'I dag';
	@override String get tomorrow => 'I morgen';
	@override String get latestUpcoming => 'Siste og kommende';
	@override String get latestEpisode => 'Siste episode';
	@override String get upcoming => 'Kommende';
	@override String get inLibrary => 'I biblioteket ditt';
	@override String get notInLibrary => 'Ikke på biblioteket ditt';
	@override String get notYetAired => 'Ikke sendt ennå';
	@override String episode({required Object number}) => 'Episode ${number}';
	@override String get caughtUp => 'Dere er alle fanget opp';
	@override String get finished => 'Du har fullført denne serien';
	@override String nextAirs({required Object date}) => 'Neste episode sendes ${date}';
	@override String get watchBeginning => 'Se fra begynnelsen';
	@override String get replay => 'Replay';
	@override String get playNext => 'Spill neste';
}

// Path: awardsCatalog
class _Translations$awardsCatalog$nb extends Translations$awardsCatalog$en {
	_Translations$awardsCatalog$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get awards => 'Priser';
	@override String get customize => 'Tilpass';
	@override String get chooseShelves => 'Tilpass Oppdag';
	@override String get shelvesDescription => 'Velg radene du vil ha på Oppdag. Prisrader viser vinnere fra bibliotekene dine. Valgene dine lagres for denne profilen.';
	@override String get restoreShelves => 'Gjenopprett standardinnstillinger';
	@override String get charts => 'IMDb-diagrammer';
	@override String get generalShelves => 'Populær og trending';
	@override String get saveShelvesFailed => 'Kunne ikke lagre Oppdag-valgene dine. Vennligst prøv igjen.';
	@override String get comedyActress => 'Hovedrolleinnehaver · Komedie';
	@override String get leadDramaActor => 'Hovedrolleinnehaver · Drama';
	@override String get leadDramaActress => 'Hovedrolleinnehaver · Drama';
	@override String get comedySupportingActor => 'Birolle · Komedie';
	@override String get comedySupportingActress => 'Birolle · Komedie';
	@override String get leadingPerformance => 'Sølvbjørn · Beste ledende ytelse';
	@override String get globesComedySeries => 'Beste TV-serie · Musikal eller komedie';
	@override String get limitedSupportingActor => 'Birolle · Begrenset serie eller film';
	@override String get limitedSupportingActress => 'Birolle · Begrenset serie eller film';
	@override String get berlinDocumentary => 'Berlinale dokumentarpris';
	@override String get title => 'Priser og festivaler';
	@override String get chooseCategory => 'Velg en priskategori';
	@override String get winners => 'Vinnere';
	@override String get nominees => 'Nominerte';
	@override String get releaseDecade => 'Utgivelses tiår';
	@override String get allYears => 'Alle år';
	@override String get loading => 'Laster inn pristitler …';
	@override String get matching => 'Finner disse titlene i bibliotekene dine …';
	@override String get unavailable => 'Prisdata er ikke tilgjengelig akkurat nå. Prøv igjen.';
	@override String get empty => 'Ingen samsvarende titler i de synlige bibliotekene dine for denne kategorien.';
	@override String get coverage => 'Medlemskap kommer fra Wikidata og kan være ufullstendig. Skuespiller- og regissørkategorier viser filmene eller showene de ble premiert for. År refererer til tittelutgivelsen, ikke seremonien.';
	@override String get picture => 'Beste bilde';
	@override String get film => 'Beste film';
	@override String get international => 'Beste internasjonale funksjon';
	@override String get internationalFilm => 'Beste internasjonale film';
	@override String get nonEnglishFilm => 'Beste film ikke på engelsk';
	@override String get animated => 'Beste animerte funksjon';
	@override String get animatedFilm => 'Beste animasjonsfilm';
	@override String get documentary => 'Beste dokumentarfilm';
	@override String get director => 'Beste regissør';
	@override String get actor => 'Beste skuespiller';
	@override String get actress => 'Beste skuespillerinne';
	@override String get supportingActor => 'Beste mannlige birolle';
	@override String get supportingActress => 'Beste kvinnelige birolle';
	@override String get originalScreenplay => 'Beste originale manus';
	@override String get adaptedScreenplay => 'Beste tilpassede manus';
	@override String get screenplay => 'Beste manus';
	@override String get cinematography => 'Beste kinematografi';
	@override String get editing => 'Beste redigering';
	@override String get score => 'Beste originale partitur';
	@override String get song => 'Beste originale sang';
	@override String get sound => 'Beste lyd';
	@override String get effects => 'Beste visuelle effekter';
	@override String get productionDesign => 'Beste produksjonsdesign';
	@override String get costume => 'Beste kostymedesign';
	@override String get makeup => 'Beste sminke og hårstyling';
	@override String get dramaSeries => 'Enestående dramaserie';
	@override String get comedySeries => 'Fremragende komedieserie';
	@override String get limitedSeries => 'Enestående begrenset serie';
	@override String get animatedProgram => 'Enestående animert program';
	@override String get comedyActor => 'Hovedrolleinnehaver · Komedie';
	@override String get limitedActor => 'Hovedrolleinnehaver · Begrenset serie eller film';
	@override String get limitedActress => 'Hovedrolleinnehaver · Begrenset serie eller film';
	@override String get limitedDirecting => 'Regi · Begrenset serie eller film';
	@override String get britishFilm => 'Beste britiske film';
	@override String get goldenBear => 'Gullbjørn';
	@override String get grandJury => 'Den store juryens pris';
	@override String get jury => 'Juryens pris';
	@override String get teddy => 'Teddy Award';
	@override String get goldenLion => 'Gullløve';
	@override String get volpiActor => 'Volpi Cup · Beste skuespiller';
	@override String get volpiActress => 'Volpi Cup · Beste skuespillerinne';
	@override String get queerLion => 'Queer Lion';
	@override String get dramaFilm => 'Beste film · Drama';
	@override String get comedyFilm => 'Beste film · Musikal eller komedie';
	@override String get dramaActor => 'Beste skuespiller · Drama';
	@override String get dramaActress => 'Beste skuespillerinne · Drama';
	@override String get usDramatic => 'Grand Jury-prisen for amerikansk drama';
	@override String get documentaryJury => 'Dokumentar Grand Jury Prize';
	@override String get worldCinema => 'Grand Jury-prisen for verdensfilm';
	@override String get dramaticAudience => 'Publikumsprisen for amerikansk drama';
	@override String get usDirecting => 'USAs regipris';
	@override String get peopleChoice => 'People\'s Choice Award';
	@override String get canadianFilm => 'Beste kanadiske film';
	@override String get firstFeature => 'Beste første funksjon';
	@override String get cassavetes => 'John Cassavetes-prisen';
	@override String get scienceFiction => 'Beste science fiction-film';
	@override String get fantasy => 'Beste fantasyfilm';
	@override String get horror => 'Beste skrekkfilm';
	@override String get action => 'Beste action- eller eventyrfilm';
	@override String get thriller => 'Beste thrillerfilm';
}

// Path: searchDiscovery
class _Translations$searchDiscovery$nb extends Translations$searchDiscovery$en {
	_Translations$searchDiscovery$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get suggestions => 'Noe å se på';
	@override String get collections => 'Priser og samlinger';
	@override String get collectionsHint => 'Prisvinnere og kuraterte diagrammer fra bibliotekene dine';
	@override String get all => 'Alle funn';
	@override String get awards => 'Priser og hitlister';
}

// Path: lurokaPlayerDesign
class _Translations$lurokaPlayerDesign$nb extends Translations$lurokaPlayerDesign$en {
	_Translations$lurokaPlayerDesign$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get seeking => 'Søk forhåndsvisning';
	@override String get keepWatching => 'Fortsett å se';
	@override String get upNext => 'Neste';
	@override String playingIn({required Object seconds}) => 'Spiller i ${seconds} s';
}

// Path: lurokaWorkspace
class _Translations$lurokaWorkspace$nb extends Translations$lurokaWorkspace$en {
	_Translations$lurokaWorkspace$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get everyday => 'Hver dag';
	@override String get homeDiscovery => 'Hjem og oppdagelse';
	@override String get librariesAccounts => 'Biblioteker og kontoer';
	@override String get profilesFamily => 'Profiler og familie';
	@override String get thisDevice => 'Denne enheten';
	@override String get thisProfile => 'Denne profilen';
	@override String get searchSettings => 'Søkeinnstillinger';
	@override String get savedAutomatically => 'Endringer lagres automatisk. Everyday og Advanced endrer bare hvilke kontroller som vises.';
	@override String get audioSubtitles => 'Lyd og undertekster';
	@override String get audioDescription => 'Lydeffekt, volum og undertekstutseende. Foretrukne språk angis per serverkonto ved hjelp av kontopreferanser når du er tilkoblet.';
	@override String get pictureSound => 'Bilde og lyd';
	@override String get pictureDescription => 'Tilpasning av bildefrekvens, oppløsning, HDR og Dolby Vision-innstilling for denne enheten.';
	@override String get engineDescription => 'Spillermotor, dekoding, tilpasset konfigurasjon og avanserte avspillingsregler.';
	@override String get networkStreaming => 'Nettverk og strømming';
	@override String get networkDescription => 'Strømmekvalitet, kodek-preferanser for direkte avspilling og båndbreddevalg.';
	@override String get homeOptions => 'Hjem alternativer';
	@override String get refreshHome => 'Oppdater Hjem og populær nå';
	@override String get customizeHome => 'Tilpass Hjem';
	@override String get spotlight => 'Hjemme spotlight';
	@override String get rotateSpotlight => 'Roter fremhevede titler automatisk';
	@override String get rotateDescription => 'Roter mens Hjem er inaktiv. Interaksjon stopper rotasjon; bla gjennom hyller, åpne en side eller forlate appen stopper den fullstendig.';
	@override String get rotationInterval => 'Tid mellom fremhevede titler';
}

// Path: mobileFixes
class _Translations$mobileFixes$nb extends Translations$mobileFixes$en {
	_Translations$mobileFixes$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get connectionRecoveryHint => 'Server utilgjengelig? Administrer kontoene dine eller koble til en annen server.';
}

// Path: downloadsRedesign
class _Translations$downloadsRedesign$nb extends Translations$downloadsRedesign$en {
	_Translations$downloadsRedesign$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get shelfSize => 'Varer per hylle';
	@override String get shelfSizeHint => 'Vis 16, 32 eller 48 elementer i Fortsett å se og anbefalingshyllene. Servere kan returnere færre tilgjengelige titler.';
	@override String get subtitle => 'Dine favoritter, klare for reisen.';
	@override String get transfers => 'Overføringer';
	@override String get ready => 'Klar offline';
	@override String get active => 'Laster ned';
	@override String get waiting => 'Venter';
	@override String get downloaded => 'Lastet ned';
	@override String get speed => 'Nedlastingshastighet';
	@override String get notificationProgress => '{progress} · {networkSpeed} · {timeRemaining} gjenstår';
}

// Path: kidsShelf
class _Translations$kidsShelf$nb extends Translations$kidsShelf$en {
	_Translations$kidsShelf$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get quietScenery => 'Rolig nattlandskap';
	@override String get movieShelf => 'Filmtid';
	@override String get showShelf => 'TV-serier';
	@override String get aurora => 'Aurora';
	@override String get marquee => 'Marquee';
	@override String get electric => 'Elektrisk';
	@override String get midnight => 'Midnatt';
	@override String get yourShelf => 'Din filmhylle';
	@override String get all => 'Alt';
	@override String get pickSomething => 'Hva vil du se?';
	@override String get atmosphere => 'Stemning på hjemskjermen';
	@override String get atmosphereHint => 'Velg fargene på barnas hjemskjerm. Trehytta forblir den samme.';
	@override String get sunshine => 'Solskinn';
	@override String get berry => 'Bær';
	@override String get mint => 'Mynte';
	@override String get sky => 'Himmel';
	@override String get atmospherePreview => 'Forhåndsvisning av hjemskjermen';
}

// Path: kidsHome
class _Translations$kidsHome$nb extends Translations$kidsHome$en {
	_Translations$kidsHome$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get everything => 'For deg';
	@override String get keepWatching => 'Fortsett å se';
	@override String get emptyFilter => 'Ingenting her ennå. Prøv for deg, eller be den voksne om å legge til noe du liker.';
}

// Path: tvSettingsV2
class _Translations$tvSettingsV2$nb extends Translations$tvSettingsV2$en {
	_Translations$tvSettingsV2$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get watchingAppearance => 'Avspilling og utseende';
	@override String get accountsSystem => 'Kontoer og system';
	@override String get audioHint => 'Foretrukket lydspråk, lydutgang og volum';
	@override String get backupHint => 'Opprett eller gjenopprett en kryptert sikkerhetskopi';
	@override String get downloadsHint => 'Lagring og nedlastingsinnstillinger';
	@override String get moreThemes => 'Flere temaer og egendefinerte farger';
	@override String get moreThemesHint => 'Åpne alle tilgjengelige forhåndsinnstillinger og tilpassede temaalternativer.';
	@override String get previewLive => 'Live forhåndsvisning';
	@override String get previewIllustration => 'Eksempel på forhåndsvisning';
	@override String previewShelfCount({required Object count}) => 'Opptil ${count} varer per hylle';
	@override String get simple => 'Enkelt';
	@override String get homeNavigation => 'Hjem og navigasjon';
	@override String get libraryCards => 'Bibliotek og kort';
	@override String get accountsLibraries => 'Kontoer og biblioteker';
	@override String get profilesFamily => 'Profiler og familie';
	@override String get aboutSupport => 'Om og støtte';
	@override String get playback => 'Avspilling';
	@override String get homeHint => 'Velg hva som skal vises på Hjem og i navigasjon.';
	@override String get libraryHint => 'Juster plakatstørrelser, etiketter og overvåkede indikatorer.';
	@override String get advancedPlayback => 'Spillermotor og streaming';
	@override String get advancedPlaybackHint => 'Spiller, videoutgang, streaming og avanserte avspillingsvalg.';
	@override String get advancedTools => 'Diagnostikk og sikkerhetskopier';
	@override String get advancedToolsHint => 'Logger, feilsøking, sikkerhetskopiering og tilbakestilling av innstillinger.';
	@override String get themePreview => 'Forhåndsvisning av tema';
	@override String get libraryPreview => 'Forhåndsvisning av biblioteket';
	@override String get homePreview => 'Hjem forhåndsvisning';
	@override String get homePreviewStyle => 'Forhåndsvisningsstil på hjemskjermen';
	@override String get subtitlePreview => 'Forhåndsvisning av undertekst';
	@override String get subtitleSample => 'Dine undertekster vil se slik ut.';
	@override String get previewPlaceholder => 'Kunstverket ditt vises her';
	@override String get posterSize => 'Plakatstørrelse';
	@override String get serverRecommendations => 'Hjemanbefalinger fra serveren din';
	@override String get tvLayout => 'Bruk TV-layout';
	@override String get hardwareDecode => 'Bruk maskinvarevideodekoding';
	@override String get serverNames => 'Vis servernavn på Hjem-rader';
	@override String get settingsSaved => 'Endringer lagres automatisk.';
	@override String get morePlayback => 'Avansert avspilling';
	@override String get screenDisplay => 'Bilde og lyd';
	@override String get engine => 'Spillermotor';
	@override String get network => 'Streaming og nettverk';
	@override String get performance => 'Ytelse';
	@override String get simpleAudio => 'Språk og undertekst utseende';
}

// Path: settingsRedesign
class _Translations$settingsRedesign$nb extends Translations$settingsRedesign$en {
	_Translations$settingsRedesign$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get themeEffects => 'Tema og effekter';
	@override String get libraryLayout => 'Bibliotekets layout';
	@override String get posterInformation => 'Plakatinformasjon';
	@override String get libraryBehavior => 'Bibliotekatferd';
	@override String get appearanceHint => 'Tilpass utseendet, oppsettet og oppførselen til Luroka.';
	@override String get livePreview => 'Live forhåndsvisning';
	@override String get previewHint => 'Se hvordan biblioteket ditt vil se ut med gjeldende innstillinger.';
	@override String get showLiveTv => 'Vis direktesendt TV';
	@override String get showLiveTvHint => 'Vis Live TV i navigasjon når en tilkoblet server støtter det. Dette endrer ikke serveren din.';
	@override String get aboutTagline => 'Mediene dine. Din plass.';
	@override String get aboutDescription => 'Luroka samler bibliotekene dine Plex, Jellyfin og Emby i en kinospiller for telefoner, TV-er og stasjonære datamaskiner.';
	@override String get aboutFeatures => 'Bla gjennom bibliotekene dine, gjenoppta filmer og serier, tilpass profiler, nyt nedlastinger og se sammen. Direktesendt TV er tilgjengelig med en kompatibel server.';
	@override String get services => 'Koble sammen din verden';
	@override String get updateSource => 'Oppdater kilden';
	@override String get updateSourceHint => 'HTTPS-adressen til Luroka-utgivelsesfeeden. Din distributør kan forhåndskonfigurere dette i appen.';
	@override String get updateNotConfigured => 'Automatiske oppdateringer er ikke konfigurert for denne versjonen.';
	@override String get downloadInstall => 'Last ned og installer';
	@override String get installUpdate => 'Installer oppdatering';
	@override String get downloading => 'Laster ned oppdatering …';
	@override String get downloadFailed => 'Kunne ikke laste ned eller bekrefte oppdateringen. Vennligst prøv igjen.';
	@override String get installPermission => 'Tillat Luroka å installere oppdateringer i Android-innstillingene, gå deretter tilbake og velg Installer oppdatering.';
	@override String get updateReady => 'Last ned bekreftet. Klar til å installere.';
	@override String get releaseNotes => 'Utgivelsesnotater';
	@override String get invalidFeed => 'Skriv inn en gyldig HTTPS-oppdateringsfeedadresse.';
}

// Path: onboarding
class _Translations$onboarding$nb extends Translations$onboarding$en {
	_Translations$onboarding$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get privateQr => 'Privat QR-kode for Luroka';
	@override String get serverType => 'Servertype';
	@override String get signInAndSend => 'Logg inn og send';
	@override String get connectionSent => 'Tilkobling sendt. Fullfør oppsettet på TV-en.';
	@override String get usePhoneServer => 'Bruk en server fra denne telefonen';
	@override String get tvSession => 'Skriv inn passordet ditt for å opprette en egen TV-økt.';
	@override String get chooseLibraries => 'Velg biblioteker';
	@override String get deferAll => 'Hvis du velger senere, vises alle tilgjengelige biblioteker som ikke er skjult.';
	@override String get deferSelection => 'Hvis du velger senere, legges ikke nye biblioteker automatisk til i det lagrede utvalget.';
	@override String get scanHint => 'Skann en QR-kode med Luroka på telefonen.';
	@override String nearbyHint({required Object product}) => 'Søk etter ${product}-servere på nettverket ditt.';
	@override String get manualHint => 'Skriv inn en URL eller IP-adresse.';
	@override String get displaySound => 'Skjerm og lyd';
	@override String get sideMenu => 'Vis sidemeny';
	@override String progress({required Object step, required Object total}) => 'Trinn ${step} av ${total}';
	@override String get restoreBackup => 'Gjenopprett sikkerhetskopi';
	@override String get method => 'Hvordan vil du koble til?';
	@override String get nearby => 'Finn en lokal server';
	@override String get noNearby => 'Ingen servere funnet i nærheten.';
	@override String get removeServer => 'Fjern server';
	@override String get removeTitle => 'Fjerne server?';
	@override String removeMessage({required Object server, required Object profile}) => 'Fjerne ${server} fra ${profile}? Profilens nedlastinger fra denne serveren kan også bli fjernet. Andre profiler beholder tilgangen.';
	@override String get newServer => 'Nylig tilkoblet';
	@override String get connectStep => '01 · Koble til';
	@override String get connectTitle => 'Velkommen til Luroka';
	@override String get connectHint => 'Velg en medieserver for å komme i gang.';
	@override String get serverAddressHint => 'Skriv inn serveradressen din, eller velg en server som finnes på nettverket ditt.';
	@override String get serverSignInHint => 'Bruk serverbrukernavn og passord for å koble til bibliotekene dine.';
	@override String get serverAddressTitle => 'Serveradresse';
	@override String get serverAccountTitle => 'Serverkontoen din';
	@override String get plexHomeTitle => 'Velg din Plex hjemmebruker';
	@override String get plexHomeHint => 'Velg Plex-brukeren hvis biblioteker du vil bruke. Du konfigurerer Luroka-profilen din neste gang.';
	@override String get chooseService => 'Velg din tjeneste';
	@override String get profileStep => '02 · Din profil';
	@override String get profileTitle => 'Opprett profilen din';
	@override String get profileHint => 'Velg et navn og en avatar for Luroka-profilen din. Din tilkoblede konto forblir den samme.';
	@override String get readyStep => '03 · Klar til å se';
	@override String get readyTitle => 'Litt mer du.';
	@override String get readyHint => 'Samle tjenestene dine eller gi plass til noen andre. Du kan alltid gjøre dette senere.';
	@override String get addService => 'Koble til en annen tjeneste';
	@override String get editProfile => 'Rediger navn og avatar';
	@override String get connected => 'Tilkoblet og klar';
	@override String get backToProfile => 'Tilbake til profilen din';
	@override String get showOtherPlexHome => 'Vis andre Plex Home-medlemmer';
	@override String get showOtherPlexHomeHint => 'Av som standard. Dine Luroka-profiler og Plex-hjemmemedlemmer du har brukt forblir synlige. Slå på for å velge noen andre.';
}

// Path: household
class _Translations$household$nb extends Translations$household$en {
	_Translations$household$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Din Luroka-husstand';
	@override String get welcome => 'Gjør Luroka til din';
	@override String get welcomeHint => 'Din første konto er koblet til. Tilpass profilen din eller legg til noen andre før du begynner å se.';
	@override String get profiles => 'Profiler & husholdning';
	@override String get manageHint => 'Legg til personer, bytt bilder og administrer tilkoblingene til hver profil.';
	@override String get addProfile => 'Legg til Luroka-profil';
	@override String get addHint => 'Hver person kan koble til sin egen Plex, Emby eller Jellyfin pålogging. Bare tilkoblinger som er lagt til profilen deres, vises for dem.';
	@override String get sharedHint => 'Gjenbruk av en annen profils tilkobling deler serverbrukerens overvåkede status og avspillingsfremgang. Velg en egen pålogging for uavhengig visningshistorikk.';
	@override String get personalise => 'Tilpass profilen';
	@override String get changePicture => 'Bytt profilbilde';
	@override String get pictureHint => 'Velg en Luroka-avatar eller et bilde. Dette endrer bare bildet på denne enheten; serverkontoen din er uberørt.';
	@override String get serverPicture => 'Bruk serverbilde/initialer';
	@override String get choosePhoto => 'Velg et bilde';
	@override String get photoHint => 'JPEG, PNG eller et annet støttet bilde, opptil 10 MB. Bilder endres størrelse og lagres på denne enheten.';
	@override String get pictureSaved => 'Profilbildet er oppdatert';
	@override String get pictureFailed => 'Kunne ikke oppdatere profilbildet. Prøv et støttet bilde på opptil 10 MB.';
	@override String get saveFailed => 'Kunne ikke lagre profilinnstillingene. Vennligst prøv igjen.';
	@override String get startWatching => 'Begynn å se';
	@override String get manageProfiles => 'Administrer eller bytt profiler';
	@override String get addLater => 'Du kan legge til flere personer senere i Innstillinger → Profiler og husholdning.';
	@override String get connectionRequired => 'Legg til en servertilkobling for å fullføre konfigureringen av denne profilen.';
	@override String get mountain => 'Fjell';
	@override String get orbit => 'Utforsker';
	@override String get waves => 'Ocean';
	@override String get blossom => 'Blossom';
	@override String get lightning => 'Lyn';
	@override String get moon => 'Måne';
	@override String get avatarGallery => 'Velg en avatar';
	@override String get avatarIllustrationHint => 'Originale illustrerte portretter, barn og dyrevenner';
	@override String get avatarPortraitSunrise => 'Soloppgang portrett';
	@override String get avatarPortraitMeadow => 'Eng-portrett';
	@override String get avatarPortraitBerry => 'Bærportrett';
	@override String get avatarPortraitGolden => 'Gyldent portrett';
	@override String get avatarPortraitIndigo => 'Indigo portrett';
	@override String get avatarPortraitOcean => 'Havportrett';
	@override String get avatarKidArtist => 'Liten kunstner';
	@override String get avatarKidSkater => 'Lille skøyteløper';
	@override String get avatarCat => 'Nysgjerrig katt';
	@override String get avatarDog => 'Glad hund';
	@override String get avatarPanda => 'Panda';
	@override String get avatarOwl => 'Ugle';
	@override String get avatarFox => 'Fox';
	@override String get avatarDinosaur => 'Dinosaur';
	@override String get avatarRobot => 'Robot';
}

// Path: detailComposition
class _Translations$detailComposition$nb extends Translations$detailComposition$en {
	_Translations$detailComposition$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get startOver => 'Start på nytt';
	@override String get seriesCast => 'Seriebesetning';
	@override String get streamingQuality => 'Strømmekvalitet...';
	@override String get trailer => 'Trailer';
	@override String get manageMedia => 'Administrer media...';
	@override String get playbackOptions => 'Avspillingsalternativer...';
	@override String get moreActions => 'Flere handlinger';
	@override String get watched => 'Så på';
	@override String get unwatched => 'Usett';
	@override String endsAt({required Object time}) => 'Slutter ved ${time}';
	@override String get automatic => 'Automatisk';
	@override String get usePreferences => 'Bruk avspillingspreferansene dine';
	@override String get mediaInformation => 'Medieinformasjon';
	@override String get fullFileInformation => 'Full filinformasjon';
	@override String get castAndCrew => 'Medvirkende';
}

// Path: kids
class _Translations$kids$nb extends Translations$kids$en {
	_Translations$kids$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get serverAccount => 'Server og konto';
	@override String get serverAccountHint => 'Velg hvor denne profilen skal hente filmer og serier fra.';
	@override String get useCurrentAccount => 'Bruk min nåværende konto';
	@override String get currentAccountHint => 'Visningsfremdriften kan deles med profilen din.';
	@override String get differentAccountHint => 'Logg inn eller velg en lagret tilkobling i neste trinn.';
	@override String get continueToConnection => 'Fortsett til tilkobling';
	@override String get createProfile => 'Opprett profil';
	@override String get manageConnections => 'Administrer tilkoblinger';
	@override String get approvedOnly => 'Bare godkjente titler';
	@override String get approvedOnlyHint => 'Åpne en film eller serie og velg Mer → Godkjenn for barn. Regler for alder og biblioteker gjelder fortsatt. Nye listerader godkjennes ikke automatisk.';
	@override String get approvedTitles => 'Godkjente titler';
	@override String get approveForKids => 'Godkjenn for barn';
	@override String get watchAgain => 'Se igjen';
	@override String get myFavorites => 'Mine favoritter';
	@override String get newEpisodesOfMyShows => 'Nye episoder av seriene mine';
	@override String get parentList => 'MDBList valgt av foreldre';
	@override String get parentListHint => 'Velg en liste til barnas startside. Bare titler som er tillatt for denne profilen, vises.';
	@override String get allLibrariesHint => 'Nye film- og seriebiblioteker blir også inkludert. Slå av dette for å velge bestemte biblioteker.';
	@override String get appearanceSection => 'Utseende';
	@override String get disableParentPin => 'Slå av foreldre-PIN';
	@override String get disableParentPinConfirm => 'Slå av foreldre-PIN for alle barneprofiler? Barn kan bytte til ubeskyttede profiler og omgå skjermtidsgrenser. Profil-PIN-koder gjelder fortsatt.';
	@override String get discardAction => 'Forkast endringer';
	@override String get discardMessage => 'Endringene dine er ikke lagret.';
	@override String get discardTitle => 'Forkaste endringer?';
	@override String get editorTitle => 'Innstillinger for barneprofil';
	@override String libraryCount({required Object count}) => 'Valgte biblioteker: ${count}';
	@override String get moreSection => 'Mer';
	@override String get pinChoice => 'Bruk en foreldre-PIN';
	@override String get pinChoiceHint => 'Anbefalt. Uten foreldre-PIN kan barn bytte til ubeskyttede profiler og endre barneinnstillinger. Skjermtidsgrenser kan omgås ved å bytte profil.';
	@override String get pinDifference => 'En foreldre-PIN beskytter barneinnstillinger. En profil-PIN beskytter én profil. Om foreldre-PIN kreves for å forlate barneprofilen, bestemmes separat.';
	@override String get pinDisabledWarning => 'Uten foreldre-PIN kan barn forlate barneprofilen og åpne ubeskyttede profiler. Skjermtidsgrenser kan omgås ved å bytte profil. Individuelle profil-PIN-koder gjelder fortsatt.';
	@override String get profileSection => 'Profil';
	@override String get timeLimitNoPinHint => 'Bytt profil for å administrere skjermtid. Uten foreldre-PIN kan alle bytte til en ubeskyttet profil.';
	@override String get watchSection => 'Hva de kan se';
	@override String get timeLimits => 'Skjermtidsbegrensninger';
	@override String get dailyWatchLimit => 'Daglig seertid';
	@override String get dailyWatchLimitHint => 'Begrenser videoavspilling på denne enheten hver dag.';
	@override String get noTimeLimit => 'Ingen grense';
	@override String minutesLimit({required Object minutes}) => '${minutes} minutter';
	@override String get bedtime => 'Sengetid';
	@override String get bedtimeHint => 'En foreldres PIN-kode kreves for å bruke denne profilen i dette tidsrommet.';
	@override String get bedtimeStart => 'Sengetiden starter';
	@override String get bedtimeEnd => 'Sengetiden slutter';
	@override String get timeLimitReached => 'Visningstiden er over for i dag';
	@override String get bedtimeReached => 'Det er sengetid';
	@override String get timeLimitParentHint => 'Be en forelder om å skrive inn PIN for å fortsette denne økten.';
	@override String get parentUnlock => 'Lås opp foreldre';
	@override String get backupProfile => 'Sikkerhetskopier barneprofilen';
	@override String get backupExplain => 'Sikkerhetskopier denne profilens lagrede navn, karakter, begrensninger, utseende og lokale visningsekskluderinger. Foreldre-PIN-er, serverpålogginger, nedlastinger og serveravspillingsfremgang er ikke inkludert.';
	@override String get saveBackupFile => 'Lagre sikkerhetskopifilen';
	@override String get copyBackup => 'Kopier sikkerhetskopitekst';
	@override String backupSaved({required Object path}) => 'Sikkerhetskopiering av barneprofilen er lagret i ${path}';
	@override String get backupCopied => 'Sikkerhetskopiering av barneprofilen er kopiert';
	@override String get backupFailed => 'Kunne ikke lagre sikkerhetskopi av barneprofilen. Vennligst prøv igjen.';
	@override String get restoreProfile => 'Gjenopprett barneprofilen';
	@override String get chooseBackupFile => 'Velg sikkerhetskopifil';
	@override String get pasteBackup => 'Lim inn sikkerhetskopitekst';
	@override String get backupText => 'Barneprofil backup JSON';
	@override String get pasteFromClipboard => 'Lim inn fra utklippstavlen';
	@override String get restoreReview => 'Se gjennom disse gjenopprettede innstillingene, og deretter Lagre for å opprette en ny barneprofil ved å bruke dine nåværende servertilkoblinger. Eksisterende profiler overskrives ikke. Bibliotekvalg og visningsekskluderinger samsvarer bare med de samme server-/bibliotek-ID-ene.';
	@override String get restoreInvalid => 'Dette er ikke en gyldig støttet sikkerhetskopi av barneprofiler. Velg en Luroka barneprofil JSON-sikkerhetskopi.';
	@override String get deleteProfile => 'Slett barneprofilen';
	@override String deleteExplain({required Object name}) => 'Vil du slette ${name} fra Luroka? Deres lokale innstillinger, nedlastinger og visningsekskluderinger vil bli fjernet. Serverkontoen din og historikken på serversiden forblir. Lag en sikkerhetskopi først hvis du vil gjenopprette profilen senere.';
	@override String get profileDeleted => 'Barneprofilen er slettet';
	@override String get allowedLibraries => 'Tillatte biblioteker';
	@override String get unavailableLibrary => 'Tidligere valgt bibliotek (utilgjengelig for øyeblikket)';
	@override String get allLibraries => 'Tillat alle tilkoblede film- og TV-biblioteker';
	@override String get librariesExplain => 'Slå denne av for å velge spesifikke biblioteker. Alder og animasjonsregler gjelder fortsatt i de valgte bibliotekene. Nye biblioteker legges ikke til automatisk når du bruker et utvalg.';
	@override String get librariesUnavailable => 'Ingen film- eller TV-biblioteker er lastet inn. Koble til serveren og åpne Biblioteker, og gå tilbake hit for å velge.';
	@override String get noLibrariesSelected => 'Ingen biblioteker er valgt: dette barnet vil ikke se noen titler.';
	@override String get animationOnly => 'Kun animasjon';
	@override String get animationExplain => 'Vis kun titler merket med animasjonssjangeren på serveren din. Dette erstatter ikke aldersgrensen: animasjon kan også være beregnet på voksne. Manglende sjangermetadata er skjult.';
	@override String get allowUnrated => 'Tillat titler uten aldersgrense';
	@override String get unratedExplain => 'Av som standard. Når den er aktivert, kan manglende eller uklassifiserte klassifikasjoner vises hvis bibliotek- og animasjonsreglene tillater det. Deres egnethet kan ikke kontrolleres etter alder. Kjente rangeringer over aldersgrensen og ukjente klassifiseringer forblir skjult.';
	@override String get whoIsWatching => 'Hvem ser på?';
	@override String get chooseAdventure => 'En liten verden full av store eventyr.';
	@override String get chooseProfile => 'Velg din plass. Gjør det til en filmkveld.';
	@override String welcome({required Object name}) => 'Hei ${name}!';
	@override String welcomeOlder({required Object name}) => 'Din neste flotte historie, ${name}.';
	@override String get homeSubtitle => 'Store eventyr. Små funn. Alt for deg.';
	@override String get homeSubtitleOlder => 'Finn en ny favoritt. Fortsett der du slapp.';
	@override String get featured => 'Dagens store eventyr';
	@override String get featuredOlder => 'I søkelyset';
	@override String get moreInfo => 'Mer info';
	@override String get movies => 'Filmer';
	@override String get shows => 'TV-serier';
	@override String get profiles => 'Profiler';
	@override String get adultBadge => 'Voksne';
	@override String get avatar => 'Velg din karakter';
	@override String get avatarExplorer => 'Romfarer';
	@override String get avatarFox => 'Fox';
	@override String get avatarDinosaur => 'Dinosaur';
	@override String get avatarRobot => 'Robot';
	@override String get avatarChildArtist => 'Liten kunstner';
	@override String get avatarChildSkater => 'Lille skøyteløper';
	@override String get avatarSunrisePerson => 'Soloppgang portrett';
	@override String get avatarOceanPerson => 'Havportrett';
	@override String get avatarCat => 'Nysgjerrig katt';
	@override String get avatarDog => 'Glad hund';
	@override String get avatarPanda => 'Panda';
	@override String get avatarOwl => 'Ugle';
	@override String get avatarBear => 'Bjørn';
	@override String get continueAdventure => 'Fortsett eventyret';
	@override String get freshStories => 'Nye historier å oppdage';
	@override String get yourMovies => 'Favoritter på filmtid';
	@override String get yourShows => 'En episode til';
	@override String get emptyHint => 'Nye eventyr vil dukke opp her når serveren din har titler med tillatt aldersklassifisering.';
	@override String get title => 'Luroka for barn';
	@override String get addProfile => 'Legg til barneprofil';
	@override String get parentalControls => 'Foreldrekontroll';
	@override String get parentPin => 'Foreldre-PIN';
	@override String get setParentPin => 'Angi foreldre-PIN';
	@override String get changeParentPin => 'Endre foreldre-PIN';
	@override String get pinExplain => 'Denne PIN-koden beskytter voksenprofiler og foreldrekontroll på denne enheten.';
	@override String get name => 'Barnets navn';
	@override String get ageGroup => 'Tillatt aldersklassifisering';
	@override String get allAges => 'Alle aldre · G, TV-Y, TV-G, U';
	@override String get age7 => 'Opptil 7 · også PG, TV-PG, TV-Y7';
	@override String get age12 => 'Opptil 12 · også 12 og 12A';
	@override String get age16 => 'Opptil 16 · også PG-13, TV-14, 15 og 16';
	@override String get ratingExplain => 'Titler over aldersgrensen og ukjente klassifiseringer er skjult. Titler uten vurdering er skjult med mindre du tillater dem nedenfor. Uklassifiserte episoder kan arve en godkjent serieklassifisering. Vurderinger avhenger av serverens metadata.';
	@override String get theme => 'Barnas utseende';
	@override String get themeExplain => 'Bruk et fargerikt tema når denne profilen er aktiv.';
	@override String get sharedLogin => 'Bruker din eksisterende serverpålogging. Plex/Emby fremgang og overvåket status forblir delt. Restriksjoner og barneprofiler lagres på denne enheten.';
	@override String get hideWatched => 'Skjul barnas visning fra min Continue Watching';
	@override String get hideExplain => 'Skjul filmer og hele serier som spilles av barneprofiler på denne enheten. Dette fjerner dem ikke fra biblioteket ditt eller endrer serverhistorikk.';
	@override String get clearHistory => 'Tilbakestill barnas visningsekskluderinger';
	@override String get historyReset => 'Barns visningsekskluderinger er tilbakestilt';
	@override String get blocked => 'Denne tittelen er ikke tilgjengelig i denne barneprofilen.';
	@override String get switchProfile => 'Bytt profil';
	@override String get manageFromAdult => 'Bytt til en voksenprofil for å administrere innstillinger.';
	@override String get noConnections => 'Koble en server til voksenprofilen din før du legger til en barneprofil.';
	@override String get created => 'Barneprofil opprettet';
	@override String get updated => 'Barneprofilen er oppdatert';
	@override String get saveFailed => 'Kunne ikke lagre foreldrekontroll. Vennligst prøv igjen.';
	@override String get kidsBadge => 'Barn';
}

// Path: lurokaDiscovery
class _Translations$lurokaDiscovery$nb extends Translations$lurokaDiscovery$en {
	_Translations$lurokaDiscovery$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get setupIntro => 'Utforsk fungerer uten konto. Koble til TMDb for å se ukens trender.';
	@override String get enterKeyManually => 'Skriv inn nøkkelen manuelt';
	@override String get keyHelp => 'Bruk en API-nøkkel eller et lesetilgangstoken fra themoviedb.org/settings/api. Det lagres på denne enheten.';
	@override String get title => 'Oppdag';
	@override String get chooseLibraryHint => 'Velg et bibliotek å utforske';
	@override String get chooseCopyHint => 'Tilgjengelig i flere biblioteker. Velg din foretrukne kopi.';
	@override String get weeklyMovies => 'Populære filmer denne uken · TMDb';
	@override String get weeklyShows => 'Populære programmer denne uken · TMDb';
	@override String get weeklyLibrary => 'Populært denne uken · I biblioteket ditt';
	@override String get popularLibrary => 'Populært nå · I biblioteket ditt · Cinemeta';
	@override String get publicFeedError => 'Cinemeta-oppdagelse er utilgjengelig. Vennligst prøv igjen.';
	@override String get oscars => 'Oscars · Vinnere av beste film';
	@override String get imdb100 => 'IMDb Topp 100 filmer · Sep 2026 øyeblikksbilde';
	@override String get imdbTv100 => 'IMDb Topp 100-show · Sep 2026 øyeblikksbilde';
	@override String get emmyComedy => 'Emmys · Vinnere av komedieserier · 1971–2026';
	@override String get emmys => 'Emmys · Dramaserievinnere · 1966–2026';
	@override String get bafta => 'BAFTA · Vinnere av beste film';
	@override String get cannes => 'Cannes · Gullpalme-vinnere';
	@override String get awardsNote => 'Prissamlingene inkluderer Oscar Best Picture-historie, Emmy-drama/komedievinnere og utvidede BAFTA/Cannes-utvalg. Gjentatte vinnertitler vises én gang. Medlemskap bruker historier i priskategorier og Wikidata-fakta. IMDb Topp 100 film-/serielister beholder øyeblikksbilder fra september 2026 fra mmdju/imdb-top250-api. Bare treff i dine synlige nettbiblioteker vises; samlingens størrelse avhenger av bibliotekets tilgjengelighet.';
	@override String get attribution => 'Offentlige popularitetslister, metadata og IMDb-vurderinger er levert av Cinemeta; dens populære lister er ikke ukentlige visningsdiagrammer. Dette produktet bruker TMDB API, men er ikke godkjent eller sertifisert av TMDB. Valgfrie TMDb ukentlige trender reflekterer TMDb interesse, ikke seertall. Poeng beholder kildeetikettene.';
	@override String get tmdbSettings => 'Oppdagelseskilder';
	@override String get setupDescription => 'Cinemeta-oppdagelsen fungerer umiddelbart uten en konto: populære filmer og serier, IMDb-rangeringer og prisvinnere. Koble eventuelt til TMDb for ukentlige trender ved å bruke en API-nøkkel eller API lesetilgangstoken fra themoviedb.org/settings/api. Påloggingsinformasjonen din er lagret på denne enheten.';
	@override String get apiKey => 'TMDb API nøkkel / lesetilgangstoken';
	@override String get connect => 'Koble til TMDb';
	@override String get connecting => 'Kobler til …';
	@override String get connected => 'TMDb tilkoblet · Ukentlige trender og utmerkelser aktivert';
	@override String get builtInKeyNote => 'Kjører på Lurokas innebygde delte TMDb-nøkkel. Legg til din egen gratisnøkkel nedenfor for dedikerte satsgrenser og full kontroll.';
	@override String get disconnect => 'Koble fra TMDb';
	@override String get invalidKey => 'Kunne ikke validere TMDb. Sjekk legitimasjonen og internettforbindelsen din.';
	@override String get feedError => 'TMDb oppdagelse er utilgjengelig. Vennligst prøv igjen.';
	@override String get allTitles => 'Alle titler';
	@override String get available => 'I biblioteket ditt';
	@override String get checking => 'Sjekker bibliotekene dine …';
	@override String get availabilityUnknown => 'Noen biblioteker kunne ikke sjekkes. Prøv å oppdatere.';
	@override String get noAvailable => 'Ingen samsvarende titler funnet i bibliotekene som er sjekket.';
	@override String get sourceInfo => 'Ukentlige trender og utvalgte prisvinnere · TMDb';
	@override String get configure => 'Oppdagingsinnstillinger';
	@override String get filterOwned => 'I mine biblioteker';
	@override String get statusRetry => 'Kunne ikke sjekke Seerr · Prøv igjen';
}

// Path: app
class _Translations$app$nb extends Translations$app$en {
	_Translations$app$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Luroka';
}

// Path: appIcon
class _Translations$appIcon$nb extends Translations$appIcon$en {
	_Translations$appIcon$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'App-ikon';
	@override String get defaultIcon => 'Standard';
	@override String get current => 'Gjeldende ikon';
	@override String get locked => 'Supporterfordeler';
	@override String get lockedHint => 'Alternative ikoner er en støttefordeler.';
	@override String get changeFailed => 'Kunne ikke endre appikonet';
	@override String get launcherHint => 'Det nye ikonet vises på startskjermen når du forlater Luroka.';
	@override String get tvLauncherHint => 'Det nye banneret vises når du forlater Luroka. Android TV kan fortsette å vise den gamle til TV-en starter på nytt.';
	@override late final _Translations$appIcon$names$nb names = _Translations$appIcon$names$nb._(_root);
}

// Path: auth
class _Translations$auth$nb extends Translations$auth$en {
	_Translations$auth$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get plexQrSignIn => 'Logg inn på Plex med QR-kode';
	@override String get setUpWithPhone => 'Konfigurer med telefon';
	@override String get loadingRestoredData => 'Laster inn gjenopprettede profiler og tilkoblinger…';
	@override String get loadingRestoredDataFailed => 'Kunne ikke laste inn de gjenopprettede dataene. Prøv igjen eller åpne Luroka på nytt.';
	@override String get connectTv => 'Koble til en TV';
	@override String get restoreEncryptedBackup => 'Gjenopprett kryptert sikkerhetskopi';
	@override String get restoreCloudBackup => 'Gjenopprett sikkerhetskopi fra skyen';
	@override String get saveEncryptedBackup => 'Lagre kryptert sikkerhetskopi';
	@override String get backupSaved => 'Sikkerhetskopi lagret';
	@override String get createEncryptedBackup => 'Opprett kryptert sikkerhetskopi';
	@override String get confirmBackupPassword => 'Bekreft passord';
	@override String get enterBackupPassword => 'Skriv inn et passord.';
	@override String get confirmBackupPasswordError => 'Skriv inn et passord og bekreft det.';
	@override String get restoreBackupAction => 'Gjenopprett';
	@override String get backupCreateInstructions => 'Inneholder profiler, serverpålogginger og lokale seerdata. Oppbevar passordet trygt; det kreves for å gjenopprette.';
	@override String get backupRestoreInstructions => 'Skriv inn passordet eller gjenopprettingskoden for skyen som ble brukt til å opprette sikkerhetskopien. Gjenoppretting krever en tom profildatabase.';
	@override String get backupCreateFailed => 'Kunne ikke opprette den krypterte sikkerhetskopien.';
	@override String get backupRestoreFailed => 'Kunne ikke gjenopprette sikkerhetskopien. Kontroller passordet og bruk en tom installasjon.';
	@override String get recoveryCodeStep => 'Trinn 2 av 3: Lagre gjenopprettingskoden';
	@override String get backupNotUploaded => 'Ikke lastet opp ennå. Fullfør trinn 3 og vent på bekreftelsen på at skysikkerhetskopien er opprettet før du gjenoppretter.';
	@override String get recoveryCodeSavedContinue => 'Jeg har lagret koden — fortsett';
	@override String get recoveryCodeSaveFile => 'Lagre koden i en fil';
	@override String get recoveryCodeShowQr => 'Vis QR-kode';
	@override String get recoveryCodeHideQr => 'Skjul QR-kode';
	@override String get recoveryCopied => 'Gjenopprettingskoden er kopiert. Lagre den på et privat sted.';
	@override String get recoveryCopyFailed => 'Kunne ikke kopiere gjenopprettingskoden.';
	@override String get recoverySaveDialog => 'Lagre gjenopprettingskoden privat';
	@override String get recoverySaved => 'Gjenopprettingskoden er lagret. Oppbevar filen privat.';
	@override String get recoverySaveFailed => 'Kunne ikke lagre gjenopprettingskoden. Prøv å kopiere den i stedet.';
	@override String get cloudRestoreApplyFailed => 'Sikkerhetskopien ble lastet ned, men kunne ikke gjenopprettes på denne enheten. Prøv igjen eller kontakt brukerstøtte.';
	@override String get cloudBackupNotFound => 'Ingen skysikkerhetskopi ble funnet for denne koden. Fullfør trinn 3 på den opprinnelige enheten og vent på bekreftelsen på at kopien er opprettet. Kontroller at du bruker koden som ble lagret for kopien; den kan også ha utløpt eller blitt slettet.';
	@override String get cloudBackupConnectionFailed => 'Kunne ikke koble til sikkerhetskopitjenesten. Kontroller internettforbindelsen og prøv igjen.';
	@override String get cloudBackupInvalidFormat => 'Gjenopprettingskoden eller sikkerhetskopiens format kunne ikke leses. Kontroller hele koden og prøv igjen.';
	@override String get cloudClockError => 'Utløpstiden stemmer ikke med enhetens klokke. Sjekk automatisk dato og klokkeslett, og prøv igjen.';
	@override String get cloudServiceResponseError => 'Sikkerhetskopitjenesten ga et ugyldig svar. Prøv igjen senere.';
	@override String get cloudCodeInvalid => 'Gjenopprettingskoden er ufullstendig eller ugyldig. Skriv inn hele koden, inkludert lrb1-.';
	@override String get cloudContentsInvalid => 'Sikkerhetskopien ble funnet, men denne versjonen av Luroka kan ikke lese den.';
	@override String get recoveryQrPhoto => 'Velg et lagret bilde av QR-koden';
	@override String get recoverySent => 'Koden er sendt. Se gjennom sikkerhetskopien på TV-en.';
	@override String get recoveryUseBrowser => 'Gjenopprett i nettleseren';
	@override String get cloudReview => 'Se gjennom sikkerhetskopien';
	@override String get cloudIncludesConnections => 'Inneholder lagrede tilkoblinger.';
	@override String get cloudEmptyTitle => 'Gjenopprett på en tom installasjon';
	@override String get cloudEmptyBody => 'Sikkerhetskopier i skyen kan ikke slås sammen med eksisterende profiler eller tilkoblinger. Velg «Gjenopprett skysikkerhetskopi» på velkomstskjermen i en tom installasjon og skriv inn gjenopprettingskoden.';
	@override String get cloudServiceBusy => 'Sikkerhetskopitjenesten er opptatt. Vent litt og prøv igjen.';
	@override String get cloudStepChoose => 'Trinn 1 av 3: Velg profiler';
	@override String get cloudStepUpload => 'Trinn 3 av 3: Last opp sikkerhetskopi';
	@override String get cloudUploadUncertainTitle => 'Opplastingsstatus ukjent';
	@override String get cloudUploadUncertain => 'Opplastingen kunne ikke bekreftes og kan være fullført. Ta vare på gjenopprettingskoden og prøv igjen fra dette skjermbildet for å kontrollere samme sikkerhetskopi.';
	@override String get cloudUploadFailedTitle => 'Sikkerhetskopien ble ikke lastet opp';
	@override String get cloudUploadFailed => 'Sikkerhetskopien ble ikke lastet opp. Kontroller valget og prøv igjen.';
	@override String get cloudBackupOpenFailed => 'Sikkerhetskopien kunne ikke åpnes. Kontroller gjenopprettingskoden og prøv igjen.';
	@override String get cloudBackupSelectProfiles => 'Velg profilene som skal tas med. Sikkerhetskopien krypteres før opplasting og er tilgjengelig i 90 dager.';
	@override String get cloudBackupIncludeLogins => 'Ta med lagrede server- og integrasjonspålogginger';
	@override String get cloudBackupLoginsWarning => 'Inkluderer tilknyttede Plex-kontoer og andre lagrede pålogginger for enklere tilkobling. Alle med gjenopprettingskoden kan muligens bruke dem.';
	@override String get cloudBackupNoLogins => 'Uten lagrede pålogginger må du koble til serverne på nytt etter gjenoppretting.';
	@override String get pairingHttpPhoneTitle => 'Bruk HTTP for denne serveren?';
	@override String get pairingHttpPhoneWarning => 'Serverpåloggingen og medietrafikken din blir ikke kryptert. Andre på nettverket kan muligens lese dem. HTTPS anbefales. Luroka-overføringen forblir kryptert.';
	@override String get pairingHttpTvTitle => 'Bruk en ukryptert server?';
	@override String get pairingHttpTvWarning => 'Telefonen valgte HTTP. Andre på nettverket kan muligens lese tilgangstokenet til TV-en og medietrafikken. Bruk bare et nettverk du stoler på. HTTPS anbefales.';
	@override String get pairingUseHttp => 'Bruk HTTP';
	@override String get pairingTvTitle => 'Koble til Jellyfin eller Emby med telefonen';
	@override String pairingIntegrationTitle({required Object name}) => 'Konfigurer ${name} med telefonen';
	@override String pairingScanIntegration({required Object section, required Object scan}) => 'Åpne Luroka-innstillingene på telefonen → ${section} → ${scan}. Koden utløper om fem minutter.';
	@override String get pairingPhoneIntro => 'Sett opp en medieserver eller integrasjon uten å skrive med fjernkontrollen. Skann koden på TV-en og sammenlign tallene.';
	@override String get pairingIntegrationHint => 'Disse innstillingene er kryptert for TV-en din. Se gjennom dem og fullfør oppsettet der.';
	@override String get pairingFinishOnTv => 'Tilkobling sendt. Fullfør oppsettet på TV-en.';
	@override String get pairingUsernameOrEmail => 'Brukernavn eller e-post';
	@override String get pairingSeerrOptional => 'La begge påloggingsfeltene stå tomme for å sende bare nettadressen.';
	@override String get pairingIntegrationInvalid => 'Kontroller feltene og prøv igjen.';
	@override String get pairingSeerrHttpWarning => 'TV-en sender Seerr-passordet ditt over en ukryptert tilkobling. Fortsett bare på et nettverk du stoler på.';
	@override String get pairingScanInvitation => 'Skann med telefonen. Invitasjonen utløper om fem minutter.';
	@override String get pairingWaitForPhone => 'Venter på at telefonen kobler til…';
	@override String get pairingComparePhone => 'Sammenlign denne koden med telefonen:';
	@override String get pairingConfirmOnPhone => 'Hvis kodene stemmer, bekrefter du på telefonen.';
	@override String get pairingAdultOnly => 'Paring er bare tilgjengelig fra en voksenprofil.';
	@override String get pairingProfileChanged => 'Profiltilgangen ble endret. Paringen ble avbrutt.';
	@override String get pairingServiceUnavailable => 'Paringstjenesten er utilgjengelig. Prøv igjen eller skriv inn serveren manuelt.';
	@override String get pairingExpired => 'Paringen utløp eller ble avbrutt. Start på nytt.';
	@override String get pairingVerifyFailed => 'Kunne ikke bekrefte serveren og kontoen. Start paringen på nytt.';
	@override String get pairingScanOrPaste => 'Skann TV-koden eller lim inn invitasjonen.';
	@override String get pairingScanTv => 'Skann TV-kode';
	@override String get pairingTvInvitation => 'TV-invitasjon';
	@override String pairingCheckTvCode({required Object code}) => 'Kontroller at TV-en viser samme kode: ${code}';
	@override String get pairingCodesMatch => 'Kodene stemmer';
	@override String get recoveryCodeLabel => 'Gjenopprettingskode';
	@override String get recoveryCodeScan => 'Skann gjenopprettingskode';
	@override String get pairingRecoveryInstructions => 'Skann eller lim inn den lagrede gjenopprettingskoden. Den krypteres for TV-en.';
	@override String get pairingSendTv => 'Send til TV';
	@override String get pairingServerLoginHint => 'Logg inn på serveren din. Passordet sendes til serveren, ikke til Luroka.';
	@override String get recoveryCodeWarning => 'Du trenger koden for å gjenopprette eller slette sikkerhetskopien. Alle som har koden, kan få tilgang til kopien. Hvis du mister den, kan ikke Luroka gjenopprette den.';
	@override String get recoveryCodePrivateFile => 'Kopier eller lagre koden bare på et privat sted. En lagret kodefil er ikke kryptert.';
	@override String get recoveryCodePhoneInstructions => 'Oppbevar en privat kopi av koden. For å gjenopprette på telefonen åpner du gjenoppretting av skysikkerhetskopi i Luroka og velger å skanne gjenopprettingskoden.';
	@override String get signInWithPlex => 'Logg inn med Plex';
	@override String get showQRCode => 'Vis QR-kode';
	@override String get authenticate => 'Autentiser';
	@override String get authenticationTimeout => 'Autentiseringen tok for lang tid. Prøv igjen.';
	@override String get scanQRToSignIn => 'Skann denne QR-koden for å logge inn';
	@override String get waitingForAuth => 'Venter på autentisering...\nLogg inn fra nettleseren.';
	@override String get useBrowser => 'Bruk nettleser';
	@override String get or => 'eller';
	@override String connectToMediaBrowser({required Object product}) => 'Koble til ${product}';
	@override String get quickConnect => 'Quick Connect';
	@override String get useQuickConnect => 'Bruk Quick Connect';
	@override String get quickConnectInstructions => 'Åpne Quick Connect i Jellyfin og skriv inn denne koden.';
	@override String get quickConnectWaiting => 'Venter på godkjenning…';
	@override String get quickConnectCancel => 'Avbryt';
	@override String get quickConnectExpired => 'Quick Connect er utløpt. Prøv igjen.';
	@override String get localDataRecoveryRequired => 'Luroka kunne ikke gjenopprette lokale innloggingsdata og ventende avspillingsdata på en sikker måte. Logg inn på nytt.';
	@override String get pinCheckRejected => 'Kontrollen av Plex-PIN-koden ble avvist';
}

// Path: common
class _Translations$common$nb extends Translations$common$en {
	_Translations$common$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Avbryt';
	@override String get save => 'Lagre';
	@override String get close => 'Lukk';
	@override String get clear => 'Tøm';
	@override String get reset => 'Tilbakestill';
	@override String get later => 'Senere';
	@override String get submit => 'Send inn';
	@override String get confirm => 'Bekreft';
	@override String get retry => 'Prøv igjen';
	@override String get logout => 'Logg ut';
	@override String get unknown => 'Ukjent';
	@override String get refresh => 'Oppdater';
	@override String get yes => 'Ja';
	@override String get no => 'Nei';
	@override String get delete => 'Slett';
	@override String get edit => 'Rediger';
	@override String get shuffle => 'Tilfeldig';
	@override String get addTo => 'Legg til i...';
	@override String get createNew => 'Opprett ny';
	@override String get connect => 'Koble til';
	@override String get disconnect => 'Koble fra';
	@override String get play => 'Spill av';
	@override String get pause => 'Pause';
	@override String get resume => 'Gjenoppta';
	@override String get error => 'Feil';
	@override String get search => 'Søk';
	@override String get home => 'Hjem';
	@override String get back => 'Tilbake';
	@override String get settings => 'Innstillinger';
	@override String get mute => 'Demp';
	@override String get ok => 'OK';
	@override String get off => 'Av';
	@override String get options => 'Valg';
	@override String seasonNumber({required Object number}) => 'Sesong ${number}';
	@override String episodeNumberTitle({required Object number, required Object title}) => 'Episode ${number} - ${title}';
	@override String chapterNumber({required Object number}) => 'Kapittel ${number}';
	@override String get reconnect => 'Koble til på nytt';
	@override String get viewAll => 'Vis alle';
	@override String get serversUnreachable => 'Servere utilgjengelige';
	@override String get loading => 'Laster...';
	@override String get fullscreen => 'Fullskjerm';
	@override String get exitFullscreen => 'Avslutt fullskjerm';
	@override late final _Translations$common$ratingSource$nb ratingSource = _Translations$common$ratingSource$nb._(_root);
	@override String get notAvailable => 'I/T';
	@override String get url => 'URL';
	@override String get letterKeys => 'ABC';
	@override late final _Translations$common$mediaKind$nb mediaKind = _Translations$common$mediaKind$nb._(_root);
	@override String get stay => 'Bli';
	@override String get exitApp => 'Avslutt';
	@override String get exitAppBody => 'Er du sikker på at du vil avslutte Luroka?';
}

// Path: tvHints
class _Translations$tvHints$nb extends Translations$tvHints$en {
	_Translations$tvHints$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get select => 'Velg';
	@override String get browse => 'Bla gjennom';
	@override String get back => 'Tilbake';
}

// Path: screens
class _Translations$screens$nb extends Translations$screens$en {
	_Translations$screens$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get licenses => 'Lisenser';
	@override String get switchProfile => 'Bytt profil';
	@override String get subtitleStyling => 'Undertekststil';
	@override String get mpvConfig => 'mpv.conf';
	@override String get logs => 'Logger';
}

// Path: mediaExtras
class _Translations$mediaExtras$nb extends Translations$mediaExtras$en {
	_Translations$mediaExtras$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get trailers => 'Tilhengere';
	@override String get featurettes => 'Featurettes';
	@override String get interviews => 'Intervjuer';
	@override String get deletedScenes => 'Slettede scener';
	@override String get behindTheScenes => 'Bak kulissene';
	@override String get scenesAndClips => 'Scener og klipp';
	@override String get other => 'Andre tillegg';
}

// Path: update
class _Translations$update$nb extends Translations$update$en {
	_Translations$update$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get available => 'Oppdatering tilgjengelig';
	@override String versionAvailable({required Object version}) => 'Versjon ${version} er tilgjengelig';
	@override String currentVersion({required Object version}) => 'Gjeldende: ${version}';
	@override String get skipVersion => 'Hopp over denne versjonen';
	@override String get viewRelease => 'Vis utgivelse';
	@override String get latestVersion => 'Du har den nyeste versjonen';
	@override String get checkFailed => 'Kunne ikke se etter oppdateringer';
}

// Path: supporter
class _Translations$supporter$nb extends Translations$supporter$en {
	_Translations$supporter$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Luroka Supporter';
	@override String get intro => 'Et engangskjøp som støtter Lurokas utvikling og låser opp kosmetisk tilleggsutstyr:';
	@override String get presetThemes => 'Forhåndsinnstilte temaer';
	@override String get presetThemesDescription => 'Glør, isbre, skog, plomme og papir';
	@override String get customTheme => 'Egendefinert tema';
	@override String get customThemeDescription => 'Velg hver farge selv';
	@override String get appIcons => 'App-ikoner';
	@override String get appIconsDescription => 'Velg et alternativt Luroka-ikon';
	@override String buy({required Object price}) => 'Kjøp for ${price}';
	@override String get loadingPrice => 'Laster inn pris...';
	@override String get restore => 'Gjenopprett kjøp';
	@override String get pending => 'Kjøpet ditt venter på betaling eller godkjenning. Ekstrautstyret låses opp så snart butikken fullfører den.';
	@override String get thankYouTitle => 'Takk for at du støtter Luroka';
	@override String get thankYouBody => 'Dine støttespillere er låst opp.';
	@override String get tileSubtitle => 'Lås opp temaer og appikoner med et engangskjøp';
	@override String get tileSubtitleThemesOnly => 'Lås opp temaer med et engangskjøp';
	@override String get tileUnlocked => 'Takk for støtten';
	@override late final _Translations$supporter$errors$nb errors = _Translations$supporter$errors$nb._(_root);
}

// Path: settings
class _Translations$settings$nb extends Translations$settings$en {
	_Translations$settings$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Innstillinger';
	@override String get supportDeveloper => 'Støtt Luroka';
	@override String get supportDeveloperDescription => 'Doner via Liberapay for å finansiere utviklingen';
	@override String get language => 'Språk';
	@override String get theme => 'Tema';
	@override String get appearance => 'Utseende';
	@override String get videoPlayback => 'Videoavspilling';
	@override String get videoPlaybackDescription => 'Tilpass avspillingen';
	@override String get advanced => 'Avansert';
	@override String get episodePosterMode => 'Type episodeplakat';
	@override String get seriesPoster => 'Serieplakat';
	@override String get seasonPoster => 'Sesongplakat';
	@override String get episodeThumbnail => 'Miniatyrbilde';
	@override String get homeHeroSize => 'Karusellstørrelse';
	@override String get homeHeroSizeSmall => 'Liten';
	@override String get homeHeroSizeMedium => 'Middels';
	@override String get homeHeroSizeLarge => 'Stor';
	@override String get secondsLabel => 'Sekunder';
	@override String get minutesLabel => 'Minutter';
	@override String get secondsShort => 's';
	@override String get minutesShort => 'm';
	@override String durationHint({required Object min, required Object max}) => 'Angi varighet (${min}-${max})';
	@override String get systemTheme => 'System';
	@override String get lightTheme => 'Frost';
	@override String get darkTheme => 'Grafitt';
	@override String get oledTheme => 'OLED';
	@override String get libraryDensity => 'Innholdstetthet i biblioteket';
	@override String get desktopTextSize => 'Text size';
	@override String get displayScale => 'Skalering';
	@override String get compact => 'Kompakt';
	@override String get comfortable => 'Komfortabel';
	@override String get gridSpacing => 'Rutenettavstand';
	@override String get gridSpacingTight => 'Tett';
	@override String get gridSpacingNormal => 'Normal';
	@override String get gridSpacingSpacious => 'Rommelig';
	@override String get tvCornerSpotlightBackdrop => 'Fremhevet bakgrunn i hjørnet';
	@override String get tvCornerSpotlightBackdropDescription => 'Vis fremhevet grafikk øverst til høyre i stedet for å fylle skjermen';
	@override String get viewMode => 'Visningsmodus';
	@override String get gridView => 'Rutenett';
	@override String get listView => 'Liste';
	@override String get continueWatchingAction => 'Handling for «Fortsett å se»';
	@override String get continueWatchingPlay => 'Spill av';
	@override String get continueWatchingDetails => 'Åpne detaljer';
	@override String get episodeAction => 'Handling for episoder';
	@override String get episodePlay => 'Spill av';
	@override String get episodeDetails => 'Åpne detaljer';
	@override String get useGlobalHubs => 'Bruk startoppsett';
	@override String get useGlobalHubsDescription => 'Vis samlet startinnhold. Ellers brukes bibliotekanbefalinger.';
	@override String get showServerNameOnHubs => 'Vis servernavn på huber';
	@override String get showServerNameOnHubsDescription => 'Vis alltid servernavn i hubtitler.';
	@override String get groupLibrariesByServer => 'Grupper biblioteker etter server';
	@override String get groupLibrariesByServerDescription => 'Grupper sidepanelbiblioteker under hver medieserver.';
	@override String get alwaysKeepSidebarOpen => 'Hold sidefeltet alltid åpent';
	@override String get alwaysKeepSidebarOpenDescription => 'Sidefeltet forblir utvidet og innholdsområdet tilpasser seg';
	@override String get showUnwatchedCount => 'Vis antall usette';
	@override String get showUnwatchedCountDescription => 'Vis antall usette episoder på serier og sesonger';
	@override String get showWatchedIndicators => 'Vis sett-indikatorer';
	@override String get showWatchedIndicatorsDescription => 'Vis et hakemerke på sette filmer, serier og episoder';
	@override String get showEpisodeNumberOnCards => 'Vis episodenummer på kort';
	@override String get showEpisodeNumberOnCardsDescription => 'Vis sesong- og episodenummer på episodekort';
	@override String get showSeasonPostersOnTabs => 'Vis sesongplakater på faner';
	@override String get showSeasonPostersOnTabsDescription => 'Vis hver sesongs plakat over fanen';
	@override String get tvFullCardLayout => 'Heldekkende TV-kort';
	@override String get tvFullCardLayoutDescription => 'Bruk TV-kort med bare bilder og skuespillernavn lagt over';
	@override String get focusGlow => 'Fokusglød';
	@override String get focusGlowDescription => 'Vis en myk glød rundt kortet i fokus';
	@override String get visualEffects => 'Visuelle effekter';
	@override String get visualEffectsAuto => 'Automatisk';
	@override String get visualEffectsAutoDescription => 'Reduser effekter automatisk på enheter med lavt strømforbruk';
	@override String get visualEffectsFull => 'Full';
	@override String get visualEffectsReduced => 'Redusert';
	@override String get visualEffectsReducedDescription => 'Færre animasjoner og grafikk med lavere oppløsning';
	@override String get hideSpoilers => 'Skjul spoilere for usette episoder';
	@override String get hideSpoilersDescription => 'Slør miniatyrbilder og beskrivelser for usette episoder';
	@override String get playerBackend => 'Avspillingsmotor';
	@override String get playerBackendDescription => 'mpv spiller flere formater og aktiverer flere funksjoner – anbefales. ExoPlayer hjelper hvis avspillingen mislykkes eller hakker på denne enheten.';
	@override String get exoPlayer => 'ExoPlayer';
	@override String get mpv => 'mpv';
	@override String get hardwareDecoding => 'Maskinvaredekoding';
	@override String get hardwareDecodingDescription => 'Bruk maskinvareakselerasjon når tilgjengelig';
	@override String get playbackBuffer => 'Avspillingsbuffer';
	@override String get playbackBufferAuto => 'Auto (anbefalt)';
	@override String get playbackBufferLarge => 'Stor';
	@override String get playbackBufferExtraLarge => 'Ekstra stor';
	@override String get playbackBufferDescription => 'Bufrer mer mot ustabile tilkoblinger. Begrenses også av bufferstørrelsen.';
	@override String get defaultQualityTitle => 'Standardkvalitet';
	@override String get streamingQualityOriginalHint => 'Spiller av filen nøyaktig slik den er lagret - best kvalitet, bruker mest båndbredde';
	@override String get cellularQualityTitle => 'Standardkvalitet på mobilnett';
	@override String get cellularQualitySameAsDefault => 'Samme som standardkvalitet';
	@override String get directPlayCoveredQuality => 'Spill mindre videoer i original kvalitet';
	@override String get directPlayCoveredQualityDescription => 'Spill av videoer som allerede er innenfor kvalitetsgrensen med Direct Play i stedet for å transkode dem';
	@override String get videoCodecs => 'Videokodeker';
	@override String get videoCodecsDescription => 'Kodeker uten hake transkodes av serveren';
	@override String get videoCodecsAlwaysAccepted => 'Godtas alltid';
	@override String get musicQualityTitle => 'Musikkvalitet';
	@override String get subtitleStyling => 'Undertekststil';
	@override String get subtitleStylingDescription => 'Tilpass utseendet på undertekster';
	@override String get smallSkipDuration => 'Kort hoppvarighet';
	@override String get largeSkipDuration => 'Lang hoppvarighet';
	@override String get rewindOnResume => 'Spol tilbake ved gjenopptakelse';
	@override String secondsUnit({required Object seconds}) => '${seconds} sekunder';
	@override String get defaultSleepTimer => 'Standard innsovningstimer';
	@override String get automaticPauseScreen => 'Automatisk pauseskjerm';
	@override String get pauseAdaptive => 'Adaptiv';
	@override String get pauseMinimal => 'Minimal';
	@override String get cinematicPauseScreen => 'Filmaktig pauseskjerm';
	@override String get cinematicPauseScreenDescription => 'Vis titteldetaljer etter pause på TV';
	@override String minutesUnit({required Object minutes}) => '${minutes} minutter';
	@override String get rememberTrackSelections => 'Husk sporvalg per serie/film';
	@override String get rememberTrackSelectionsDescription => 'Husk lyd- og undertekstvalg per tittel';
	@override String get rememberTrackSelectionsBackendRule => 'Plex lagrer hvert valg på serveren per fil; Jellyfin slår også på kontoinnstillingen «Husk valg»; Emby støttes ikke';
	@override String get followServerTrackSelections => 'Bruk serverens sporvalg per episode';
	@override String get followServerTrackSelectionsDescription => 'Ved episodebytte brukes lyden og undertekstene som er valgt på serveren, i stedet for å videreføre gjeldende valg';
	@override String get resumeMusicOnLaunch => 'Husk musikkøkt';
	@override String get resumeMusicOnLaunchDescription => 'Åpne den siste sangen på pause der den slapp når appen starter';
	@override String get showChapterMarkersOnTimeline => 'Vis kapittelmarkører på tidslinjen';
	@override String get showChapterMarkersOnTimelineDescription => 'Del tidslinjen ved kapittelgrenser';
	@override String get specialsOrdering => 'Spesialepisoder i episoderekkefølge';
	@override String get specialsOrderingDescription => 'Hvor spesialepisoder spilles av i seriens visningsrekkefølge';
	@override String get specialsOrderingServer => 'Følg serverrekkefølgen';
	@override String get specialsOrderingAirDate => 'Flett inn etter premieredato';
	@override String get specialsOrderingLast => 'Etter vanlige sesonger';
	@override String get clickVideoTogglesPlayback => 'Klikk på video for å veksle avspilling';
	@override String get clickVideoTogglesPlaybackDescription => 'Klikk på video for å spille av/pause i stedet for å vise kontroller.';
	@override String get videoPlayerControls => 'Videospillerkontroller';
	@override String get keyboardShortcuts => 'Tastatursnarveier';
	@override String get keyboardShortcutsDescription => 'Tilpass tastatursnarveier';
	@override String get videoPlayerNavigation => 'Videospillernavigering';
	@override String get videoPlayerNavigationDescription => 'Bruk piltaster for å navigere videospillerkontroller';
	@override String get watchTogetherRelay => 'Reléserver for Se sammen';
	@override String get watchTogetherRelayDescription => 'Offentlige Open Watch Party-reléer med mindre du stiller inn dine egne';
	@override String get watchTogetherRelayHint => 'https://min-relay.eksempel.no';
	@override String get watchTogetherRelayInvalid => 'Angi en gyldig HTTP- eller HTTPS-adresse til reléserveren.';
	@override String get crashReporting => 'Krasjrapportering';
	@override String get crashReportingDescription => 'Send krasjrapporter for å hjelpe med å forbedre appen';
	@override String get debugLogging => 'Feilsøkingslogging';
	@override String get debugLoggingDescription => 'Aktiver detaljert logging for feilsøking';
	@override String get viewLogs => 'Vis logger';
	@override String get viewLogsDescription => 'Vis applikasjonslogger';
	@override String get clearImageCache => 'Tøm bildebufferen';
	@override String get clearImageCacheDescription => 'Tømmer bufret kunstverk og miniatyrbilder. Bilder kan lastes langsommere til de er lastet ned på nytt.';
	@override String get clearImageCacheSuccess => 'Bildebufferen ble tømt';
	@override String get resetSettings => 'Tilbakestill innstillinger';
	@override String get resetSettingsDescription => 'Gjenopprett standardinnstillinger. Dette kan ikke angres.';
	@override String get resetSettingsSuccess => 'Innstillinger tilbakestilt';
	@override String get backup => 'Sikkerhetskopi';
	@override String get exportSettings => 'Eksporter innstillinger';
	@override String get exportSettingsDescription => 'Lagre innstillingene i en fil';
	@override String get exportSettingsSuccess => 'Innstillinger eksportert';
	@override String get importSettings => 'Importer innstillinger';
	@override String get importSettingsDescription => 'Gjenopprett innstillinger fra en fil';
	@override String get importSettingsConfirm => 'Dette vil erstatte nåværende innstillinger. Fortsette?';
	@override String get importSettingsSuccess => 'Innstillinger importert';
	@override String get importSettingsInvalidFile => 'Denne filen er ikke en gyldig Luroka-innstillingseksport';
	@override String get importSettingsNoUser => 'Logg inn før import av innstillinger';
	@override String get shortcutsReset => 'Snarveier tilbakestilt til standard';
	@override String get resetShortcutsConfirm => 'Dette vil erstatte dine egendefinerte snarveier med standardinnstillingene. Fortsette?';
	@override String get about => 'Om';
	@override String get aboutDescription => 'Appinformasjon og lisenser';
	@override String get updates => 'Oppdateringer';
	@override String get updateAvailable => 'Oppdatering tilgjengelig';
	@override String get checkForUpdates => 'Se etter oppdateringer';
	@override String get autoCheckUpdatesOnStartup => 'Se automatisk etter oppdateringer ved oppstart';
	@override String get autoCheckUpdatesOnStartupDescription => 'Varsle når en oppdatering er tilgjengelig ved oppstart';
	@override String get validationErrorEnterNumber => 'Vennligst skriv inn et gyldig tall';
	@override String validationErrorDuration({required Object min, required Object max, required Object unit}) => 'Varigheten må være mellom ${min} og ${max} ${unit}';
	@override String shortcutAlreadyAssigned({required Object action}) => 'Snarvei allerede tilordnet til ${action}';
	@override String shortcutUpdated({required Object action}) => 'Snarvei oppdatert for ${action}';
	@override String get saveFailed => 'Kunne ikke lagre endringene. Prøv igjen.';
	@override String get autoPlayAndSkip => 'Autospill og hopp';
	@override String get autoPlayNextEpisode => 'Spill neste episode automatisk';
	@override String get autoPlayNextEpisodeDescription => 'Start neste episode automatisk når en episode er ferdig';
	@override String get shuffleStartsFromBeginning => 'Tilfeldig avspilling starter fra begynnelsen';
	@override String get shuffleStartsFromBeginningDescription => 'Start hver episode fra begynnelsen ved tilfeldig avspilling i stedet for å fortsette';
	@override String get playNextCountdown => 'Nedtelling for neste episode';
	@override String get playNextCountdownImmediate => 'Spill umiddelbart';
	@override String get skipIntroMode => 'Hopp over intro';
	@override String get skipIntroModeOffDescription => 'Spill av introer normalt uten en hopp over-knapp';
	@override String get skipIntroModeButtonDescription => 'Vis en hopp over-knapp når en intro starter';
	@override String get skipIntroModeAutoDescription => 'Hopp over introer automatisk etter forsinkelsen nedenfor';
	@override String get skipCreditsMode => 'Hopp over rulletekst';
	@override String get skipCreditsModeOffDescription => 'Spill av rulleteksten normalt uten en hopp over-knapp';
	@override String get skipCreditsModeButtonDescription => 'Vis en hopp over-knapp når rulleteksten starter';
	@override String get skipCreditsModeAutoDescription => 'Hopp over rulleteksten automatisk, og spill neste episode';
	@override String get skipMarkerModeOff => 'Av';
	@override String get skipMarkerModeButton => 'Vis knapp';
	@override String get skipMarkerModeAuto => 'Automatisk';
	@override String get forceSkipMarkerFallback => 'Tving reservemarkører';
	@override String get forceSkipMarkerFallbackDescription => 'Bruk mønstre i kapiteltitler selv når Plex har markører';
	@override String get autoSkipDelay => 'Forsinkelse for automatisk hopp';
	@override String autoSkipDelayDescription({required Object seconds}) => 'Vent ${seconds} sekunder før automatisk hopping';
	@override String get introPattern => 'Intromarkørmønster';
	@override String get introPatternDescription => 'Regulært uttrykk for å gjenkjenne intromarkører i kapitteltitler';
	@override String get creditsPattern => 'Rulletekstmarkørmønster';
	@override String get creditsPatternDescription => 'Regulært uttrykk for å gjenkjenne rulletekstmarkører i kapitteltitler';
	@override String get invalidRegex => 'Ugyldig regulært uttrykk';
	@override String get regex => 'Regulært uttrykk';
	@override String get downloads => 'Nedlastinger';
	@override String get downloadLocationDescription => 'Velg hvor nedlastet innhold skal lagres';
	@override String get downloadLocationDefault => 'Standard (App-lagring)';
	@override String get downloadLocationCustom => 'Egendefinert plassering';
	@override String get selectFolder => 'Velg mappe';
	@override String get resetToDefault => 'Tilbakestill til standard';
	@override String currentPath({required Object path}) => 'Gjeldende: ${path}';
	@override String get downloadLocationChanged => 'Nedlastingsplassering endret';
	@override String get downloadLocationReset => 'Nedlastingsplassering tilbakestilt til standard';
	@override String get downloadLocationInvalid => 'Valgt mappe er ikke skrivbar';
	@override String get downloadLocationPickerUnavailable => 'Mappevalg er ikke tilgjengelig på denne enheten';
	@override String get downloadOnWifiOnly => 'Last bare ned via Wi-Fi';
	@override String get downloadOnWifiOnlyDescription => 'Forhindre nedlasting via mobildata';
	@override String get downloadWifiScope => 'Gjelder alle profiler og nedlastinger på denne enheten.';
	@override String get autoRemoveWatchedDownloads => 'Fjern avspilte nedlastinger automatisk';
	@override String get autoRemoveWatchedDownloadsDescription => 'Slett avspilte nedlastinger automatisk';
	@override String get cellularDownloadBlocked => 'Nedlastinger er blokkert på mobilnett. Bruk Wi-Fi eller endre innstillingen.';
	@override String get maxVolume => 'Maksvolum';
	@override String get maxVolumeDescription => 'Tillat volumforsterkning over 100 % for medier med lavt lydnivå';
	@override String maxVolumePercent({required Object percent}) => '${percent} %';
	@override String get discordRichPresence => 'Discord-aktivitet';
	@override String get discordRichPresenceDescription => 'Vis hva du ser på Discord';
	@override String get services => 'Tjenester';
	@override String get servicesDescription => 'Koble til Trakt, MyAnimeList, Seerr og mer';
	@override String get manageLibrariesDescription => 'Omorganiser og skjul biblioteker';
	@override String get companionRemoteServer => 'Fjernkontrollserver';
	@override String get companionRemoteServerDescription => 'La mobilenheter på nettverket styre denne appen';
	@override String get companionRemoteServerStartFailed => 'Kunne ikke starte fjernkontrollserveren';
	@override String get companionRemoteServerStopFailed => 'Kunne ikke stoppe fjernkontrollserveren';
	@override String get autoPip => 'Automatisk bilde-i-bilde';
	@override String get autoPipDescription => 'Åpne bilde-i-bilde når du forlater appen under avspilling';
	@override String get matchContentFrameRate => 'Tilpass innholdets bildefrekvens';
	@override String get matchContentFrameRateDescription => 'Tilpass skjermens oppdateringsfrekvens til videoinnhold';
	@override String get matchContentResolution => 'Tilpass til innholdets oppløsning';
	@override String get matchContentResolutionDescription => 'Bytter skjermen til videoens opprinnelige oppløsning, slik at TV-en tar seg av oppskaleringen. Menyer og undertekster skaleres også opp under avspilling';
	@override String get matchRefreshRate => 'Tilpass oppdateringsfrekvens';
	@override String get matchRefreshRateDescription => 'Tilpass skjermens oppdateringsfrekvens i fullskjerm';
	@override String get matchDynamicRange => 'Tilpass dynamikkområde';
	@override String get matchDynamicRangeDescription => 'Slå på HDR for HDR-innhold, og deretter tilbake til SDR';
	@override String get displaySwitchDelay => 'Forsinkelse ved skjermbytte';
	@override String get tunneledPlayback => 'Tunnelert avspilling';
	@override String get tunneledPlaybackDescription => 'Bruk videotunneling. Slå av hvis HDR-avspilling viser svart video eller bevegelser hakker.';
	@override String get audioPassthrough => 'Direkte lydutgang';
	@override String get audioPassthroughDescription => 'Send Dolby/DTS-lyd til mottakeren eller TV-en uten omkoding, slik at surroundlyd bevares. Slå av hvis du ikke har lyd.';
	@override String get audioPassthroughDescriptionApple => 'Bruk Apples innebygde Dolby-dekoder for Dolby Digital Plus, inkludert Atmos. DTS og TrueHD spilles fortsatt av som flerkanals PCM. Slå av hvis du ikke har lyd.';
	@override String get audioPassthroughDescriptionAppleSpatial => 'Bruk Apples opprinnelige Dolby-dekoder for Dolby Digital Plus, inkludert Atmos. På iOS, iPadOS og tvOS 26 eller nyere spiller TrueHD Atmos og DTS:X av som romlig lyd. Andre DTS- og TrueHD-spor spilles av som flerkanals PCM. Slå av hvis du ikke har lyd.';
	@override String get audioPassthroughOverriddenByNormalization => 'Av mens lydstyrkenormalisering er på';
	@override String get audioChannelLimit => 'Lydkanaler';
	@override String get audioChannelLimitDescription => 'Bland dekodet lyd ned for høyttalere, hodetelefoner eller HDMI-oppsett som ikke kan spille av alle kanaler';
	@override String get audioChannelLimitOriginal => 'Original';
	@override String get audioChannelLimitOriginalDescription => 'Spill av hver kanal i sporet';
	@override String get audioChannelLimitSurround51 => 'Opp til 5.1';
	@override String get audioChannelLimitSurround51Description => 'Bland 7.1 ned til 5.1 for TV-er og mottakere som bare tar 5,1 PCM. Passthrough er upåvirket.';
	@override String get audioChannelLimitStereo => 'Stereo';
	@override String get audioChannelLimitStereoDescription => 'Miks ned til to kanaler for stereohøyttalere eller hodetelefoner. Slår av gjennomføring.';
	@override String get downmixCenterBoost => 'Forsterkning av senterkanal';
	@override String downmixCenterBoostValue({required Object db}) => '${db} dB';
	@override String get downmixCenterBoostLabel => 'Forsterkning (dB)';
	@override String get downmixCenterBoostShort => 'dB';
	@override String get audioDownmixNormalize => 'Normaliser lydstyrke ved nedmiks';
	@override String get audioDownmixNormalizeDescription => 'Senker miksen for å unngå klipping. Slå av for å beholde originalvolumet (høye scener kan forvrenges).';
	@override String get dvConversionMode => 'Dolby Vision-konvertering';
	@override String get dvConversionModeDescription => 'Velg hvordan filer med Dolby Vision-profil 7 håndteres.';
	@override String get dvConversionAuto => 'Automatisk';
	@override String get dvConversionNative => 'Nativ / deaktivert';
	@override String get dvConversionDv81 => 'P7 → P8.1';
	@override String get dvConversionHevcStrip => 'P7 → HEVC';
	@override String get dvConversionAutoDescription => 'Oppdag enhetens egenskaper og bruk vanlig reserveoppførsel';
	@override String get dvConversionNativeDescription => 'Tving opprinnelig DV7-avspilling og ikke prøv DV-konvertering på nytt';
	@override String get dvConversionDv81Description => 'Tving direkte RPU-konvertering til Dolby Vision-profil 8.1';
	@override String get dvConversionHevcStripDescription => 'Fjern Dolby Vision RPU/EL-lag og lever som vanlig HEVC';
	@override String get disableDolbyVision => 'Deaktiver Dolby Vision';
	@override String get disableDolbyVisionDescription => 'Spill av filens HDR10- eller HLG-lag i stedet for Dolby Vision når det finnes';
	@override String get hdrSdrConversion => 'HDR til SDR-konvertering';
	@override String get hdrSdrConversionDescription => 'Velg hva som konverterer HDR-video når skjermen ikke kan vise HDR.';
	@override String get hdrSdrConversionAuto => 'Automatisk';
	@override String get hdrSdrConversionAutoDescription => 'Enhet på Android 9 og nyere, spiller på eldre versjoner';
	@override String get hdrSdrConversionDevice => 'Enhet';
	@override String get hdrSdrConversionDeviceDescription => 'Enhetens videomaskinvare konverterer. Raskest, men fargene avhenger av enheten';
	@override String get hdrSdrConversionPlayer => 'Spiller';
	@override String get hdrSdrConversionPlayerDescription => 'Spilleren konverterer. Jevne farger, men 4K kan hakke på enkle TV-bokser';
	@override String get deinterlace => 'Deinterlacing';
	@override String get deinterlaceDescription => 'Fjern combing-artefakter fra interlaced video (kun mpv-spiller)';
	@override String get deinterlaceOff => 'Av';
	@override String get deinterlaceOffDescription => 'Vis interlaced video slik den er dekodet';
	@override String get deinterlaceVideo => 'Video';
	@override String get deinterlaceVideoDescription => 'Gjør hvert felt til en hel ramme. For videoopptak for TV, som sport, nyheter og konserter';
	@override String get deinterlaceFilm => 'Film';
	@override String get deinterlaceFilmDescription => 'Gjenopprett de originale rammene av film og animasjon telecined til 29,97 fps, vanlig på NTSC DVDer. Videoopptak for TV-stamming. Live TV bruker video';
	@override String get requireProfileSelectionOnOpen => 'Spør om profil ved appåpning';
	@override String get requireProfileSelectionOnOpenDescription => 'Vis profilvalg hver gang appen åpnes';
	@override String get forceTvMode => 'Tving TV-modus';
	@override String get forceTvModeKeepTitle => 'Beholde TV-layout?';
	@override String forceTvModeKeepBody({required Object seconds}) => 'TV-layout er designet for fjernkontroller. Gå tilbake til normal layout i ${seconds} s.';
	@override String get forceTvModeKeepConfirm => 'Behold TV-layout';
	@override String get forceTvModeReverted => 'TV-layout tilbakestilt';
	@override String get forceTvModeDescription => 'Tving TV-oppsett. For enheter som ikke oppdages automatisk. Krever omstart.';
	@override String get classicDesktopLayout => 'Klassisk skrivebordslayout';
	@override String get classicDesktopLayoutDescription => 'Bruk skrivebordsoppsettet med sidenavigasjon i stedet for TV-oppsettet';
	@override String get startInFullscreen => 'Start i fullskjerm';
	@override String get startInFullscreenDescription => 'Åpne Luroka i fullskjermmodus ved oppstart';
	@override String get exitFullscreenOnPlayerClose => 'Avslutt fullskjerm ved lukking av avspiller';
	@override String get exitFullscreenOnPlayerCloseDescription => 'Avslutt fullskjerm automatisk når videospilleren lukkes';
	@override String get autoHidePerformanceOverlay => 'Skjul ytelsesoverlegg automatisk';
	@override String get autoHidePerformanceOverlayDescription => 'Ton ytelsesoverlegget ut sammen med avspillingskontrollene';
	@override String get showNavBarLabels => 'Vis etiketter i navigasjonsfeltet';
	@override String get showNavBarLabelsDescription => 'Vis tekstetiketter under ikonene i navigasjonsfeltet';
	@override String get startupSection => 'Startseksjon';
	@override String get showExploreTab => 'Vis Oppdag-fanen';
	@override String get showExploreTabDescription => 'Vis Oppdag-fanen med innhold fra Plex Discover og tilkoblede sporingstjenester';
	@override String get liveTvDefaultFavorites => 'Vis favorittkanaler som standard';
	@override String get liveTvDefaultFavoritesDescription => 'Vis bare favorittkanaler når du åpner Direkte-TV';
	@override String get general => 'Generelt';
	@override String get generalDescription => 'Språk, oppstart og vindusatferd';
	@override String get languageAndRegion => 'Språk og region';
	@override String get startup => 'Oppstart';
	@override String get display => 'Skjerm';
	@override String get libraryAndCards => 'Bibliotek og kort';
	@override String get homeScreen => 'Hjemmeskjerm';
	@override String get navigation => 'Navigering';
	@override String get window => 'Vindu';
	@override String get liveTv => 'Direkte-TV';
	@override String get player => 'Spiller';
	@override String get videoAndDisplay => 'Video og skjerm';
	@override String get audio => 'Lyd';
	@override String get quality => 'Kvalitet';
	@override String get subtitles => 'Undertekster';
	@override String get seekAndTiming => 'Spoling og tidsinnstillinger';
	@override String get behavior => 'Oppførsel';
	@override String get gestures => 'Bevegelser';
	@override String get gestureBrightnessSwipe => 'Lysstyrke-sveip';
	@override String get gestureBrightnessSwipeDescription => 'Sveip opp eller ned på venstre kant for å justere lysstyrken';
	@override String get gestureVolumeSwipe => 'Volum-sveip';
	@override String get gestureVolumeSwipeDescription => 'Sveip opp eller ned på høyre kant for å justere volumet';
	@override String get gesturePinchToZoom => 'Klyp for å zoome';
	@override String get gesturePinchToZoomDescription => 'Klyp på videoen for å zoome inn eller ut';
	@override String get rememberBrightnessLevel => 'Husk lysstyrkenivå';
	@override String get rememberBrightnessLevelDescription => 'Start avspilling med lysstyrken som ble satt med det siste sveipet';
	@override String get controls => 'Kontroller';
	@override String get rememberPlayerChanges => 'Husk endringer i spilleren';
	@override String get rememberPlayerChangesDescription => 'Hvor en endring under avspilling lagres og brukes på nytt';
	@override String get scopePlaybackSpeed => 'Avspillingshastighet';
	@override String get scopeShaderPreset => 'Forhåndsinnstilling for skyggelegging';
	@override String get scopeAspectRatio => 'Sideforhold';
	@override String get scopeSyncOffsets => 'Synkronisering av lyd og undertekster';
	@override String get playerScopeOff => 'Ikke lagre';
	@override String get playerScopeGlobal => 'Overalt';
	@override String get playerScopeLibrary => 'Per bibliotek';
	@override String get playerScopeTitle => 'Per serie eller film';
	@override String get exportDialogTitle => 'Eksporter Luroka-innstillinger';
	@override String get velvetHourTheme => 'Velvet Hour';
	@override String get backdropBrightness => 'Lysstyrke for bakgrunn';
	@override String get backdropBrightnessDescription => 'Juster skyggeleggingen over bilder på hjem- og tittelsider. Standard er 100 %.';
	@override String get showEarlyNextEpisode => 'Vis neste episode før den nåværende er ferdig';
	@override String get showEarlyNextEpisodeDescription => 'Vis neste episode under rulleteksten eller i de siste 30 sekundene.';
}

// Path: themeEditor
class _Translations$themeEditor$nb extends Translations$themeEditor$en {
	_Translations$themeEditor$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get builtIn => 'Innebygd';
	@override String get presets => 'Forhåndsinnstillinger';
	@override String get custom => 'Egendefinert';
	@override String get customEmpty => 'Ikke opprettet ennå';
	@override String get editCustom => 'Rediger tilpasset tema';
	@override String get editCustomDescription => 'Velg hver farge selv';
	@override String get locked => 'Lås opp med Supporter';
	@override String get savedLocked => 'Lagret — låses opp med Supporter';
	@override String get title => 'Egendefinert tema';
	@override String get startFrom => 'Start fra';
	@override String get startFromDescription => 'Kopier alle farger fra et annet tema';
	@override String get colors => 'Farger';
	@override String get preview => 'Forhåndsvisning';
	@override late final _Translations$themeEditor$slots$nb slots = _Translations$themeEditor$slots$nb._(_root);
	@override String get opacity => 'Opasitet';
	@override String get hexHint => '#RRGGBB eller #AARRGGBB';
	@override String get fromOtherThemes => 'Fra andre temaer';
	@override String swatchLabel({required Object theme, required Object color}) => '${theme} ${color}';
	@override late final _Translations$themeEditor$contrast$nb contrast = _Translations$themeEditor$contrast$nb._(_root);
	@override String lowContrast({required Object pair, required Object ratio, required Object minimum}) => '${pair}: ${ratio}:1, under anbefalt ${minimum}:1';
	@override String get discardTitle => 'Vil du forkaste endringer?';
	@override String get discardMessage => 'Ulagrede fargeendringer vil gå tapt.';
	@override String get discard => 'Kast';
	@override String previewCardTitle({required Object number}) => 'Episode ${number}';
	@override String previewCardSubtitle({required Object minutes}) => '${minutes} min igjen';
	@override String get previewSwitch => 'Automatisk avspilling';
	@override String get previewMutedText => 'Sekundærtekst lyder slik';
}

// Path: seriesBrowser
class _Translations$seriesBrowser$nb extends Translations$seriesBrowser$en {
	_Translations$seriesBrowser$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get oneEpisode => '1 episode';
	@override String watchedCount({required Object count}) => '${count} sett';
	@override String episodeCount({required Object count}) => '${count} episoder';
	@override String episodesFor({required Object season}) => '${season} · Episoder';
	@override String get enterHint => 'Velg: åpen sesong · ↓: episoder';
}

// Path: titlePage
class _Translations$titlePage$nb extends Translations$titlePage$en {
	_Translations$titlePage$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get genre => 'Sjanger';
	@override String remaining({required Object time}) => '${time} gjenstår';
	@override String continueEpisode({required Object season, required Object episode}) => 'Fortsett S${season} E${episode}';
	@override String get watchlist => 'Overvåkningsliste';
	@override String get more => 'Mer';
}

// Path: tvMenus
class _Translations$tvMenus$nb extends Translations$tvMenus$en {
	_Translations$tvMenus$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get appearanceDescription => 'Tema, skjermmarger og plakater';
}

// Path: lurokaPlayer
class _Translations$lurokaPlayer$nb extends Translations$lurokaPlayer$en {
	_Translations$lurokaPlayer$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Spillerinnstillinger';
	@override String get watch => 'Se på';
	@override String get watchDescription => 'Sett tempoet, slapp av og bestem hva som skal spilles videre.';
	@override String get picture => 'Bildeinnstillinger';
	@override String get pictureDescription => 'Zoom, HDR og videobehandling';
	@override String get sound => 'Lyd og undertekster';
	@override String get audioSettings => 'Lydinnstillinger';
	@override String get soundDescription => 'Timing, volum og lydutgang';
	@override String get chooseTracks => 'Velg språk og undertekstspor';
	@override String get tools => 'Avansert';
	@override String get toolsDescription => 'Avspillingsinformasjon og diagnostikk';
	@override String get preferences => 'Avspillingspreferanser';
	@override String get preferencesDescription => 'Din kino, dine standarder. Start med lyd og bildetekster, finjuster deretter strømming og skjermen.';
	@override String get streamPreferences => 'Streaming kvalitet';
	@override String get displayPreferences => 'Skjerm';
	@override String get enginePreferences => 'Avanserte spilleralternativer';
	@override String get seekPreferences => 'Søker';
	@override String get watchPreferences => 'Autoavspilling og hopping';
	@override String get rememberPreferences => 'Husk preferanser';
}

// Path: lurokaSettings
class _Translations$lurokaSettings$nb extends Translations$lurokaSettings$en {
	_Translations$lurokaSettings$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get quickSetup => 'Rask oppsett';
	@override String get quickSetupDescription => 'Begynn med det viktigste: jevnere TV-surfing, komfortabel skjermtilpasning, hjemmeoppsett og avspillingspreferanser.';
	@override String get experience => 'Din erfaring';
	@override String get experienceDescription => 'Få Luroka til å føles riktig: utseende, språk, avspilling, biblioteker og skjermtid.';
	@override String get remoteHint => '↑ ↓ Bla gjennom kategorier · → / Velg Åpne alternativer · ← Gå tilbake til kategorier';
}

// Path: playerChrome
class _Translations$playerChrome$nb extends Translations$playerChrome$en {
	_Translations$playerChrome$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get browse => 'Kapitler og kø';
	@override String get backToPlayback => 'Tilbake til avspilling';
	@override String get nowPlaying => 'SPILLER NÅ';
	@override String get options => 'SPILLERALTERNATIVER';
}

// Path: tvLayout
class _Translations$tvLayout$nb extends Translations$tvLayout$en {
	_Translations$tvLayout$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get screenMargins => 'TV-skjermmarger';
	@override String get screenMarginsDescription => 'Krymp appens kanter hvis TV-en din kutter av en del av bildet';
	@override String get screenMarginsDefault => '0 % (standard)';
}

// Path: studios
class _Translations$studios$nb extends Translations$studios$en {
	_Translations$studios$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String exploreStudio({required Object name}) => 'Utforsk ${name}';
	@override String get browseStudio => 'Bla gjennom studioet';
	@override String get checkingCopies => 'Sjekker andre biblioteker... Velg en kjent kopi når som helst.';
	@override String get incompleteCopies => 'Noen biblioteker kunne ikke sjekkes. Velg en kjent kopi eller avbryt og prøv på nytt.';
	@override String get partialFavorites => 'Noen favoritter kunne ikke lastes inn. Velg Oppdater for å prøve på nytt.';
	@override String get copyLookupFailedTitle => 'Kunne ikke sjekke alle kopier';
	@override String get copyLookupFailedMessage => 'Noen biblioteker svarte ikke. Du kan åpne en av kopiene som allerede er funnet eller avbryte og prøve på nytt.';
	@override String get openKnownCopies => 'Vis kjente kopier';
	@override String get browseAll => 'Bla gjennom alle';
	@override String titleCount({required Object count}) => '${count} titler';
	@override String get topRated => 'Topp karakter';
	@override String get mostWatched => 'Mest sett i biblioteket ditt';
	@override String get collection => 'STUDIO SAMLING';
	@override String loadedTitles({required Object count}) => '${count}-titler lastet';
	@override String get sort => 'Sorter titler';
	@override String get sortTitleAscending => 'Tittel A–Å';
	@override String get sortTitleDescending => 'Tittel Z–A';
	@override String get sortNewest => 'Nyeste utgivelse';
	@override String get sortOldest => 'Eldste utgivelse';
	@override String get sortAdded => 'Nylig lagt til';
	@override String get sortEpisodeAdded => 'Nylig lagt til episode';
	@override String get sortRating => 'Høyest rangert';
	@override String get title => 'Bla etter Studio';
	@override String get all => 'Alle';
	@override String get movies => 'Filmer';
	@override String get shows => 'TV-programmer';
	@override String get loadMore => 'Last inn flere titler';
	@override String get empty => 'Ingen samsvarende titler i de for øyeblikket synlige bibliotekene dine.';
	@override String get retry => 'Kunne ikke laste inn flere titler – velg for å prøve på nytt';
	@override String get description => 'Utforsk filmer og serier fra dette studioet i bibliotekene dine.';
}

// Path: dashboard
class _Translations$dashboard$nb extends Translations$dashboard$en {
	_Translations$dashboard$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get previousFeature => 'Tidligere omtalt tittel';
	@override String get nextFeature => 'Neste omtalte tittel';
	@override String get cinemaHome => 'HJEM';
	@override String get episodeFallback => 'TV-episode';
	@override String timeLeft({required Object minutes}) => '${minutes} min igjen';
	@override String timeLeftHours({required Object hours, required Object minutes}) => '${hours}h ${minutes}m igjen';
	@override String get spoilerHidden => 'Episodedetaljer skjult av spoilerpreferansen din.';
	@override String get synopsisUnavailable => 'Åpne Detaljer for å se mer om denne tittelen.';
	@override String get yourSpace => 'DIN PLASS';
	@override String get title => 'Din kino.';
	@override String get subtitle => 'Fortsett en historie, eller finn den neste.';
	@override String get featured => 'UTVALGT AV LUROKA';
	@override String get jumpBackIn => 'Fortsett å se';
	@override String episodeLabel({required Object season, required Object episode}) => 'S${season} · E${episode}';
	@override String get anotherPick => 'Et annet valg';
	@override String get exploreSeries => 'Utforsk serier';
	@override String get showFeatured => 'Fremhevet på Hjem';
	@override String get showFeaturedDescription => 'Vis fremhevede filmer og serier øverst på Hjem.';
}

// Path: lurokaCatalog
class _Translations$lurokaCatalog$nb extends Translations$lurokaCatalog$en {
	_Translations$lurokaCatalog$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get aboutPerson => 'I SPYLELYSET';
	@override String get biographyUnavailable => 'En biografi er ikke tilgjengelig fra denne serveren.';
	@override String get filmography => 'Filmer og serier i bibliotekene dine';
	@override String get recommended => 'Oppdag';
	@override String get browse => 'Alle titler';
	@override String get collections => 'Samlinger';
	@override String get browseHint => 'Utforsk katalogen din. Form utvalget med filtre og sortering.';
	@override String get recommendedHint => 'Finn din neste historie';
	@override String get details => 'Bak historien';
}

// Path: referenceDetails
class _Translations$referenceDetails$nb extends Translations$referenceDetails$en {
	_Translations$referenceDetails$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get oneEpisodeLeft => '1 episode igjen';
	@override String get playAll => 'Spill alle';
	@override String get present => 'Tilstede';
	@override String get continuing => 'Fortsetter';
	@override String get upNext => 'Neste';
	@override String episodesLeft({required Object count}) => '${count} episoder igjen';
}

// Path: lurokaThemes
class _Translations$lurokaThemes$nb extends Translations$lurokaThemes$en {
	_Translations$lurokaThemes$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get patina => 'Patina';
	@override String get afterimage => 'Etterbilde';
	@override String get letterpress => 'Boktrykk';
	@override String get title => 'Luroka kinopaletter';
	@override String get coral => 'Korall';
	@override String get ocean => 'Hav';
	@override String get jade => 'Jade';
	@override String get amethyst => 'Ametyst';
	@override String get silverScreen => 'Sølvlerret';
	@override String get blackCherry => 'Svart kirsebær';
	@override String get darkThemes => 'Etter mørkets frembrudd';
	@override String get lightThemes => 'Dagslys';
	@override String get moreThemes => 'Flere temaer';
	@override String get moreThemesDescription => 'Bla gjennom flere paletter og egendefinerte farger';
	@override String get obsidian => 'Obsidian';
	@override String get nocturne => 'Nocturne';
	@override String get burgundy => 'Burgund';
	@override String get slate => 'Skifer';
	@override String get espresso => 'Espresso';
	@override String get pearl => 'Perle';
	@override String get linen => 'Lin';
	@override String get sunrise => 'Soloppgang';
	@override String get coastal => 'Kystnære';
	@override String get latte => 'Latte';
	@override String get sage => 'Salvie';
	@override String get lavender => 'Lavendel';
}

// Path: customPerformance
class _Translations$customPerformance$nb extends Translations$customPerformance$en {
	_Translations$customPerformance$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ytelse og effekter';
	@override String get fireStickMode => 'Lavstrøms enhetsmodus';
	@override String get description => 'Bruk reduserte effekter, statiske bakgrunner, kunstverk begrenset til 720p og en 40 MiB bildebuffer. Mens aktivert, overstyrer dette visuelle effekter; Hvis du slår den av, gjenoppretter du preferansen for visuelle effekter.';
	@override String get detailsTitle => 'Ytelsesdetaljer';
	@override String get details => 'Aktive effekter, bildebuffergrense og målinger av nettlesingsytelse';
	@override String get effectsTier => 'Aktive effekter nivå';
	@override String get imageCache => 'Bildebuffergrense';
	@override String get measurement => 'Nettlesermåling';
	@override String get measureInstructions => 'Start en 20-sekunders prøve, gå tilbake til Hjem, og bla gjennom med fjernkontrollen. Gå tilbake hit for å se resultatene. Gjenta de samme handlingene med modusen på og av for å sammenligne. Dette måler Flutter UI-arbeid, ikke videodekoderytelse.';
	@override String get startSample => 'Start 20-sekunders prøve';
	@override String get stopSample => 'Fullfør prøven nå';
	@override String get sampling => 'Prøvetaking — gå tilbake til Hjem og bla. Resultatene vil bli oppbevart her.';
	@override String get frames => 'Rammer samplet';
	@override String get slowFrames => 'Rammer over budsjett';
	@override String get buildP95 => 'Byggetid for brukergrensesnitt (95. persentil)';
	@override String get rasterP95 => 'Rastertid (95. persentil)';
	@override String get frameBudget => 'Budsjett per ramme';
	@override String get processMemory => 'App prosessminne ved prøveenden';
	@override String get noFrames => 'Ingen gjengitte rammer ble fanget. Start en annen prøve og bla gjennom appen.';
}

// Path: homeLayout
class _Translations$homeLayout$nb extends Translations$homeLayout$en {
	_Translations$homeLayout$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get upcomingRestoreHint => 'Du kan gjenopprette serien senere under Tilpass hjem.';
	@override String get hideUpcoming => 'Skjul fra kommende episoder';
	@override String get hiddenUpcoming => 'Serier skjult fra kommende episoder';
	@override String get noHiddenUpcoming => 'Ingen skjulte serier';
	@override String get manageStudios => 'Velg og bestill studioer';
	@override String get manageStudiosDescription => 'Velg hvilke studioer som skal vises for denne profilen, og ordne rekkefølgen deres.';
	@override String get studioUnavailable => 'Bare studioer som finnes i de valgte bibliotekene dine vises på Home.';
	@override String get showAllStudios => 'Vis alle studioene';
	@override String get hideAllStudios => 'Skjul alle studioene';
	@override String get reorderStudio => 'Endre studiorekkefølge';
	@override String get tvSpotlightStyle => 'Spotlight-stil';
	@override String get immersiveCinema => 'Kinoopplevelse';
	@override String get livingSpotlight => 'Levende Spotlight';
	@override String get landscapeCards => 'Liggende';
	@override String get posterCards => 'Plakater';
	@override String get episodeThumbnails => 'Episodebilder i Fortsett å se';
	@override String get episodeThumbnailsDescription => 'Vis episodebilder i stedet for serie- eller sesongplakater i Fortsett å se og Neste opp.';
	@override String get spotlightSource => 'Kilde for fremhevet innhold';
	@override String get spotlightSourceDescription => 'For You bruker denne profilens visningsaktivitet på denne enheten, sammen med favoritter og bibliotektitler.';
	@override String get spotlightForYou => 'For deg';
	@override String get spotlightForYouDescription => 'En blanding av det du ser på, favoritter, nye tillegg og trender, ved å bruke denne profilens seeraktivitet på denne enheten.';
	@override String get spotlightTrending => 'På vei opp';
	@override String get spotlightTrendingDescription => 'Populære filmer og serier i bibliotekene dine.';
	@override String get spotlightContinue => 'Fortsett å se';
	@override String get spotlightContinueDescription => 'Titler du har startet og episoder du kan fortsette.';
	@override String get spotlightFavorites => 'Fra dine favoritter';
	@override String get spotlightInspired => 'Inspirert av visningen din';
	@override String get spotlightNextUp => 'Neste opp';
	@override String get title => 'Tilpass hjemmet';
	@override String get description => 'Velg rekkefølge og synlighet for denne profilen. Velg en rad for å flytte eller skjule den.';
	@override String get rows => 'Hjem-rader';
	@override String get progressLayout => 'Fortsett å se og neste opp';
	@override String get progressCombined => 'Kombinert i en rad';
	@override String get progressSeparate => 'Separate rader';
	@override String get progressDescription => 'Separat Next Up når det støttes av serveren. Andre servere forblir kombinert.';
	@override String get visible => 'Synlig';
	@override String get hidden => 'Skjult';
	@override String get showRow => 'Vis rad';
	@override String get hideRow => 'Skjul rad';
	@override String get moveUp => 'Flytt opp';
	@override String get moveRow => 'Flytt rad';
	@override String get moveToTop => 'Flytt øverst';
	@override String get moveToBottom => 'Flytt nederst';
	@override String get undo => 'Angre';
	@override String get serverArt => 'Foretrekk bilder fra serveren';
	@override String get minimal => 'Minimal';
	@override String get addRow => 'Legg til rad';
	@override String get cardStyle => 'Kortstil';
	@override String get rowSearch => 'Finn en rad';
	@override String get progressHelp => 'Fortsett med filmer og episoder du ikke har sett ferdig. Neste viser neste episode i en serie. Vis dem samlet eller på hver sin rad.';
	@override String windowDays({required Object count}) => '${count} dager';
	@override String get moveDown => 'Flytt ned';
	@override String get pinnedCollections => 'Festede samlinger';
	@override String get pinInstructions => 'Åpne en samlings meny og velg Pin til Hjem. Velg en festet samling her for å fjerne snarveien.';
	@override String get pinCollection => 'Pin hjem';
	@override String get unpinCollection => 'Løsne fra hjemmet';
	@override String get reset => 'Gjenopprett standardrader';
	@override String get resetDescription => 'Vil du gjenopprette den opprinnelige rekkefølgen og vise alle radene for denne profilen? De festede samlingene dine beholdes.';
	@override String get saveFailed => 'Kunne ikke lagre hjemmeoppsettet. Vennligst prøv igjen.';
	@override String get emptyHint => 'Rader kan være skjult. Åpne Tilpass Hjem for å vise dem igjen.';
	@override String get upcomingEpisodes => 'Kommende episoder';
	@override String get upcomingFavorites => 'Favoritter';
	@override String get upcomingWatched => 'Tidligere sett';
	@override String get upcomingBoth => 'Favoritter og tidligere sett';
	@override String get upcomingWatchedFavorites => 'Favoritter med seerhistorikk';
	@override String get upcomingAll => 'Alle serier';
	@override String get upcomingOff => 'Av';
	@override String airDate({required Object date}) => 'Sendes: ${date}';
	@override String get upcomingHint => 'Kommende sendetider sjekkes bare i bakgrunnen når denne raden er aktivert. Resultatene er begrenset og er kanskje ikke tilgjengelige på serveren ennå.';
}

// Path: screenTime
class _Translations$screenTime$nb extends Translations$screenTime$en {
	_Translations$screenTime$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Skjermtid';
	@override String get description => 'Se tiden brukt på å se video på denne profilen';
	@override String get today => 'I dag';
	@override String get thisWeek => 'Denne uken';
	@override String get thisMonth => 'Denne måneden';
	@override String get lessThanMinute => '< 1 min';
	@override String minutes({required Object count}) => '${count} min';
	@override String hours({required Object count}) => '${count} hr';
	@override String hoursMinutes({required Object hours, required Object minutes}) => '${hours} t ${minutes} min';
}

// Path: activityStats
class _Translations$activityStats$nb extends Translations$activityStats$en {
	_Translations$activityStats$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Viser statistikk';
	@override String get period => 'Periode';
	@override String get last7Days => '7 dager';
	@override String get last30Days => '30 dager';
	@override String get last90Days => '90 dager';
	@override String get thisYear => 'år';
	@override String get allTime => 'Alle';
	@override String get heroAllTime => 'Hele tiden';
	@override String get heroDailyAverage => 'Daglig gjennomsnitt';
	@override String get consistency => 'Konsistens';
	@override String get currentStreak => 'Nåværende rekke';
	@override String dayCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n,
		one: '${n} dag',
		other: '${n} dager',
	);
	@override String get longestStreak => 'Lengste rekke';
	@override String get bestDay => 'Beste dagen';
	@override String get bestWeek => 'Beste uke';
	@override String get trendTitle => 'Se tid';
	@override String get trendToday => 'I dag';
	@override String gapDetail({required Object stat, required Object range}) => '${stat} på ${range}';
	@override String get patternsTitle => 'Mønstrene dine';
	@override String mostlyKind({required Object kind}) => 'For det meste ${kind}';
	@override String get weekdayTitle => 'Etter ukedag';
	@override String get hoursTitle => 'Etter tid på døgnet';
	@override String get amLabel => 'AM';
	@override String get pmLabel => 'PM';
	@override String get kindsTitle => 'Etter kategori';
	@override String get kindMovie => 'Filmer';
	@override String get kindTv => 'TV';
	@override String get kindLiveTv => 'Direktesendt TV';
	@override String get kindMusic => 'Musikk';
	@override String get kindOther => 'Annet';
	@override String get topTitlesTitle => 'Mest sett';
	@override String get sessionsTitle => 'Nylige økter';
	@override String get recentViewingTitle => 'Nylig visning';
	@override String get recentViewingHint => 'Total tid sett i den valgte perioden. Datoer viser siste visning.';
	@override String get showMore => 'Vis mer';
	@override String get sessionNoTitle => 'Uidentifisert avspilling';
	@override String get emptyTitle => 'Ingenting her ennå';
	@override String get emptyBody => 'Se på noe, og statistikken din vil bygge seg opp her.';
	@override String get noDataInPeriod => 'Ingen avspilling tatt opp i denne perioden.';
	@override String get patternsTab => 'Mønstre';
	@override String get moviesFilter => 'Filmer';
	@override String get episodesFilter => 'Episoder';
	@override String get datesFilter => 'Datoer';
	@override String titlesPlayed({required Object count}) => '${count} titler spilt av · episoder telles separat';
	@override String get previousPeriod => 'Forrige periode';
	@override String lifetimeSummary({required Object total, required Object average}) => 'Totalt: ${total} · Daglig gjennomsnitt: ${average}';
	@override String get dailyAverage => 'Daglig gjennomsnitt';
	@override String get allKinds => 'Alle';
	@override String get titlesPlayedLabel => 'Titler spilt av';
	@override String get ledgerScope => 'Aktiviteten kommer fra denne profilens lokale avspillingslogg i Luroka. Serverens seerhistorikk og avspilling i andre apper er ikke inkludert.';
	@override String chartScale({required Object duration}) => 'Skala: 0 – ${duration}';
	@override String get gettingStarted => 'Aktiviteten har så vidt begynt. Seermønstre vises etter noen aktive dager.';
	@override String get history => 'Historikk';
	@override String get insufficientHistory => 'Ikke nok historikk';
	@override String get monthlyRecap => 'Månedsoversikt';
	@override String get noMatches => 'Ingen visninger samsvarer med disse filtrene.';
	@override String get activeDays => 'Aktive dager';
	@override String get measurementHint => 'Tiden viser registrert avspilling, ikke fullførte titler.';
	@override String get historyError => 'Kunne ikke laste historikken. Prøv igjen.';
	@override String get watchedPeriod => 'Sett i denne perioden';
	@override String monthWatched({required Object duration}) => '${duration} sett denne måneden';
	@override String get drillDown => 'Se aktivitet for disse datoene';
	@override String get searchHistory => 'Søk i seerhistorikken';
	@override String get clearDates => 'Fjern datoer';
	@override String get playedHint => 'Episoder telles separat. Avspillingstid angir ikke om en tittel er fullført.';
	@override String get allHistory => 'Se hele historikken';
	@override String get overview => 'Oversikt';
}

// Path: search
class _Translations$search$nb extends Translations$search$en {
	_Translations$search$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get bestMatch => 'Beste treff';
	@override String get voice => 'Talesøk';
	@override String get hint => 'Søk i filmer, serier, musikk...';
	@override String get tryDifferentTerm => 'Prøv et annet søkeord';
	@override String get searchYourMedia => 'Søk i mediene dine';
	@override String get enterTitleActorOrKeyword => 'Skriv inn tittel, skuespiller eller nøkkelord';
	@override String get people => 'Folk';
	@override String get recentSearches => 'Nylige søk';
	@override String get clearHistory => 'Tøm historikk';
}

// Path: hotkeys
class _Translations$hotkeys$nb extends Translations$hotkeys$en {
	_Translations$hotkeys$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String setShortcutFor({required Object actionName}) => 'Angi snarvei for ${actionName}';
	@override String get clearShortcut => 'Fjern snarvei';
	@override String get noShortcutSet => 'Ingen snarvei satt';
	@override String get currentShortcut => 'Gjeldende snarvei:';
	@override String get pressToRecord => 'Velg for å registrere en snarvei';
	@override String get recordingShortcut => 'Trykk på snarveien nå';
	@override late final _Translations$hotkeys$actions$nb actions = _Translations$hotkeys$actions$nb._(_root);
}

// Path: fileInfo
class _Translations$fileInfo$nb extends Translations$fileInfo$en {
	_Translations$fileInfo$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Filinformasjon';
	@override String get overview => 'Oversikt';
	@override String get video => 'Video';
	@override String get audio => 'Lyd';
	@override String get subtitles => 'Undertekster';
	@override String get images => 'Innebygde bilder';
	@override String get dataStreams => 'Datastrømmer';
	@override String get lyrics => 'Sangtekster';
	@override String get file => 'Fil';
	@override String get attachments => 'Vedlegg';
	@override String get delivery => 'Levering';
	@override String versionCounter({required Object index, required Object count}) => 'Versjon ${index} av ${count}';
	@override String fileCounter({required Object index, required Object count}) => 'Fil ${index} av ${count}';
	@override String get noStreams => 'Serveren rapporterte ingen strømmer for denne filen.';
	@override String get copyPath => 'Kopier bane';
	@override String get pathCopied => 'Filbane kopiert';
	@override String get codec => 'Kodek';
	@override String get codecTag => 'Codec-tagg';
	@override String get resolution => 'Oppløsning';
	@override String get codedResolution => 'Kodet oppløsning';
	@override String get bitrate => 'Bitrate';
	@override String get frameRate => 'Bildefrekvens';
	@override String get rotation => 'Rotasjon';
	@override String get comment => 'Kommentar';
	@override String get audioDescription => 'Lydbeskrivelse';
	@override String get headerCompression => 'Overskriftkomprimering';
	@override String get sidecarFile => 'Sidecar-fil';
	@override String get transportTimestamp => 'Transporttidsstempel';
	@override String get displayOffset => 'Visningsforskyvning';
	@override String get previewFailureCode => 'Forhåndsvisningsfeilkode';
	@override String get previewRetries => 'Nye forhåndsvisningsforsøk';
	@override String get aspectRatio => 'Sideforhold';
	@override String get pixelAspectRatio => 'Piksel-aspektforhold';
	@override String get profile => 'Profil';
	@override String get level => 'Nivå';
	@override String get bitDepth => 'Bitdybde';
	@override String get pixelFormat => 'Pikselformat';
	@override String get colorSpace => 'Fargerom';
	@override String get colorRange => 'Fargeområde';
	@override String get colorPrimaries => 'Fargeprimærer';
	@override String get colorTransfer => 'Fargeoverføring';
	@override String get chromaSubsampling => 'Krominansnedsampling';
	@override String get chromaLocation => 'Kroma-plassering';
	@override String get scanType => 'Skanningstype';
	@override String get interlaced => 'Interlaced';
	@override String get anamorphic => 'Anamorfisk';
	@override String get referenceFrames => 'Referanserammer';
	@override String get dynamicRange => 'Dynamisk omfang';
	@override String get dolbyVision => 'Dolby Vision';
	@override String get dolbyVisionLevel => 'Dolby Vision-nivå';
	@override String get dolbyVisionVersion => 'Dolby Vision-versjon';
	@override String get dolbyVisionLayers => 'Dolby Vision-lag';
	@override String get baseLayerCompatibility => 'Kompatibilitet for basislag';
	@override String get avcBitstream => 'AVC-bitstrøm';
	@override String get nalLengthSize => 'NAL-lengdestørrelse';
	@override String get scalingMatrix => 'Egendefinert skaleringsmatrise';
	@override String get streamIdentifier => 'Strømidentifikator';
	@override String get streamIndex => 'Strømindeks';
	@override String get streamId => 'Strøm-ID';
	@override String get language => 'Språk';
	@override String get languageCode => 'Språkkode';
	@override String get streamTitle => 'Spor-tittel';
	@override String get channels => 'Kanaler';
	@override String get sampleRate => 'Samplingsfrekvens';
	@override String get spatialAudio => 'Romlig lyd';
	@override String get textBased => 'Tekstbasert';
	@override String get subtitleFormat => 'Sidecar-format';
	@override String get provider => 'Tilbyder';
	@override String get matchScore => 'Match-poengsum';
	@override String get externalDelivery => 'Kan leveres separat';
	@override String get sidecarPath => 'Sidecar-bane';
	@override String get sourceStream => 'Kopiert fra';
	@override String get temporary => 'Midlertidig';
	@override String get timeBase => 'Tidsbase';
	@override String get overallBitrate => 'Total bitrate';
	@override String get path => 'Sti';
	@override String get fileName => 'Filnavn';
	@override String get size => 'Størrelse';
	@override String get totalSize => 'Total størrelse';
	@override String get container => 'Format';
	@override String get duration => 'Varighet';
	@override String get previewThumbnails => 'Forhåndsvisningsminiatyrer';
	@override String get previewIndex => 'Forhåndsvisningsindeks';
	@override String get packetLength => 'Pakkelengde';
	@override String get filePresent => 'Fil til stede';
	@override String get fileReadable => 'Lesbar for serveren';
	@override String get streamPath => 'Strømbane';
	@override String get optimizedForStreaming => 'Optimalisert for strømming';
	@override String get has64bitOffsets => '64-biters forskyvninger';
	@override String get protocol => 'Protokoll';
	@override String get mediaType => 'Mediatype';
	@override String get sourceKind => 'Kildetype';
	@override String get optimizedVersion => 'Optimalisert versjon';
	@override String get optimizationTarget => 'Optimaliseringsmål';
	@override String get deletedAt => 'Slettet';
	@override String get remoteSource => 'Ekstern kilde';
	@override String get infiniteStream => 'Uendelig strøm';
	@override String get directPlay => 'Direkte avspilling';
	@override String get directStream => 'Direkte strømming';
	@override String get transcoding => 'Transkoding';
	@override String get etag => 'ETag';
	@override String get versionId => 'Versjons-ID';
	@override String get fileId => 'Fil-ID';
	@override String get defaultAudioTrack => 'Standard lydspor';
	@override String get defaultSubtitleTrack => 'Standard tekstspor';
	@override String get subtitlesOff => 'Av';
	@override String get flagDefault => 'Standard';
	@override String get flagForced => 'Tvunget';
	@override String get flagSelected => 'Valgt';
	@override String get flagExternal => 'Ekstern';
	@override String get flagHearingImpaired => 'Hørselshemmet';
	@override String get flagDub => 'Dub';
	@override String get flagOriginal => 'Original';
	@override String get channelsMono => 'Mono';
	@override String dolbyVisionProfile({required Object profile}) => 'Profil ${profile}';
}

// Path: mediaMenu
class _Translations$mediaMenu$nb extends Translations$mediaMenu$en {
	_Translations$mediaMenu$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get markAsWatched => 'Merk som sett';
	@override String get markAsUnwatched => 'Merk som usett';
	@override String get clearProgress => 'Klar fremgang';
	@override String get removeFromContinueWatching => 'Fjern fra Fortsett å se';
	@override String get viewDetails => 'Vis detaljer';
	@override String get goToSeries => 'Gå til serie';
	@override String get shufflePlay => 'Tilfeldig avspilling';
	@override String get shuffleNotAvailableOffline => 'Tilfeldig avspilling er ikke tilgjengelig uten nett';
	@override String get fileInfo => 'Filinformasjon';
	@override String get deleteEpisodeFromServer => 'Slett episode fra serveren';
	@override String get deleteSeasonFromServer => 'Slett sesong fra serveren';
	@override String get deleteShowFromServer => 'Slett serie fra serveren';
	@override String get deleteMovieFromServer => 'Slett film fra serveren';
	@override String get deleteEpisodeTitle => 'Slette denne episoden?';
	@override String get deleteSeasonTitle => 'Slette denne sesongen?';
	@override String get deleteShowTitle => 'Slette denne serien?';
	@override String get deleteMovieTitle => 'Slette denne filmen?';
	@override String get deleteEpisodeConfirm => 'Slett episode';
	@override String get deleteSeasonConfirm => 'Slett sesong';
	@override String get deleteShowConfirm => 'Slett serie';
	@override String get deleteMovieConfirm => 'Slett film';
	@override String get deleteAnyway => 'Slett likevel';
	@override String confirmDeleteTarget({required Object title}) => 'Slette ${title} permanent fra serveren din?';
	@override String get deleteMultipleWarning => 'Dette inkluderer alle episoder og deres filer.';
	@override String deleteEpisodeCountWarning({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n,
		one: 'Dette sletter ${n} episode i den, og filen.',
		other: 'Dette sletter alle ${n} episodene i den, og filene deres.',
	);
	@override String deleteMultiPartWarning({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n,
		one: 'Dette elementet er lagret som ${n} fil, som vil bli slettet.',
		other: 'Dette elementet er lagret på tvers av ${n} filer, og alle vil bli slettet.',
	);
	@override String deleteSharedFileHeading({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n,
		one: '${n} annen episode er lagret i samme fil og vil også bli slettet:',
		other: '${n} andre episoder er lagret i samme fil og vil også bli slettet:',
	);
	@override String get deleteScopeUnverifiedProbeFailed => 'Luroka kunne ikke sjekke hvilke filer dette vil fjerne, så det kan slette mer enn elementet som er nevnt ovenfor. Avbryt og prøv igjen, eller slett likevel.';
	@override String get deleteScopeUnverifiedNoFileInfo => 'Serveren din ga ikke fildetaljer for dette elementet, så Luroka kan ikke sjekke hvilke filer dette vil fjerne. Det kan slette mer enn elementet som er nevnt ovenfor.';
	@override String get mediaDeletedSuccessfully => 'Medieelement slettet';
	@override String get mediaFailedToDelete => 'Kunne ikke slette medieelement';
	@override String get rate => 'Vurder';
	@override String get playFromBeginning => 'Spill fra begynnelsen';
	@override String get playVersion => 'Spill av versjon...';
	@override String get removeFromNextUp => 'Fjern fra Neste';
}

// Path: rateSheet
class _Translations$rateSheet$nb extends Translations$rateSheet$en {
	_Translations$rateSheet$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vurder';
	@override String get server => 'Server';
	@override String get favorite => 'Favoritt';
	@override String get favorited => 'Lagt til i favoritter';
	@override String get saved => 'Lagret';
	@override String get notAvailable => 'Ingen treff';
	@override String get noConnectedServices => 'Koble til en tjeneste i Innstillinger for å vurdere her.';
	@override String get addFavorite => 'Legg til i favoritter';
	@override String get removeFavorite => 'Fjern fra favoritter';
}

// Path: accessibility
class _Translations$accessibility$nb extends Translations$accessibility$en {
	_Translations$accessibility$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String mediaCardMovie({required Object title}) => '${title}, film';
	@override String mediaCardShow({required Object title}) => '${title}, TV-serie';
	@override String mediaCardEpisode({required Object title, required Object episodeInfo}) => '${title}, ${episodeInfo}';
	@override String mediaCardSeason({required Object title, required Object seasonInfo}) => '${title}, ${seasonInfo}';
	@override String get mediaCardWatched => 'sett';
	@override String mediaCardPartiallyWatched({required Object percent}) => '${percent} prosent sett';
	@override String get mediaCardUnwatched => 'usett';
	@override String get tapToPlay => 'Trykk for å spille';
	@override String get decrease => 'Reduser';
	@override String get increase => 'Øk';
	@override String decreaseValue({required Object label}) => 'Reduser ${label}';
	@override String increaseValue({required Object label}) => 'Øk ${label}';
	@override String get hue => 'Fargetone';
	@override String get saturation => 'Metning';
	@override String get brightness => 'Lysstyrke';
	@override String get hexColor => 'Heksadesimal farge';
	@override String get expandText => 'Utvid tekst';
	@override String get collapseText => 'Fold sammen tekst';
	@override String get alphabetNavigation => 'Alfabetisk navigasjon';
	@override String get alphabetScrollHint => 'Sveip opp eller ned for å gå én bokstav om gangen';
	@override String rowColumnPosition({required Object row, required Object rowCount, required Object column, required Object columnCount}) => 'Rad ${row} av ${rowCount}, kolonne ${column} av ${columnCount}';
	@override String rowPosition({required Object row, required Object rowCount}) => 'Rad ${row} av ${rowCount}';
	@override String get autoScrollPlay => 'Start automatisk rulling';
	@override String get autoScrollPause => 'Sett automatisk rulling på pause';
	@override String get hueShort => 'H';
	@override String get saturationShort => 'S';
	@override String get valueShort => 'V';
}

// Path: tooltips
class _Translations$tooltips$nb extends Translations$tooltips$en {
	_Translations$tooltips$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get shufflePlay => 'Tilfeldig avspilling';
	@override String get playTrailer => 'Spill trailer';
	@override String get markAsWatched => 'Merk som sett';
	@override String get markAsUnwatched => 'Merk som usett';
}

// Path: audioTracks
class _Translations$audioTracks$nb extends Translations$audioTracks$en {
	_Translations$audioTracks$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String track({required Object n}) => 'Lydspor ${n}';
}

// Path: videoControls
class _Translations$videoControls$nb extends Translations$videoControls$en {
	_Translations$videoControls$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get audioLabel => 'Lyd';
	@override String get subtitlesLabel => 'Undertekster';
	@override String addTime({required Object amount, required Object unit}) => '+${amount}${unit}';
	@override String get letterbox => 'Letterbox';
	@override String get fillScreen => 'Fyll skjerm';
	@override String get stretch => 'Strekk';
	@override String get lockRotation => 'Lås rotasjon';
	@override String get unlockRotation => 'Lås opp rotasjon';
	@override String get timerActive => 'Timer aktiv';
	@override String playbackWillPauseIn({required Object duration}) => 'Avspillingen settes på pause om ${duration}';
	@override String get sleepTimerEndOfVideo => 'Slutten av gjeldende video';
	@override String get sleepTimerStopAtHeader => 'Stopp ved';
	@override String get sleepTimerDurationHeader => 'Timer';
	@override String get playbackWillPauseAtEnd => 'Avspilling vil pause på slutten av denne videoen';
	@override String get stillWatching => 'Ser du fortsatt?';
	@override String pausingIn({required Object seconds}) => 'Pauser om ${seconds}s';
	@override String get continueWatching => 'Fortsett';
	@override String get autoPlayNext => 'Spill av neste automatisk';
	@override String get playNext => 'Spill neste';
	@override String get playButton => 'Spill av';
	@override String get pauseButton => 'Pause';
	@override String get playbackPaused => 'Pauset';
	@override String get playbackResumed => 'Spiller';
	@override String get loadingVideo => 'Laster video';
	@override String get showPlaybackControls => 'Vis avspillingskontroller';
	@override String get hidePlaybackControls => 'Skjul avspillingskontroller';
	@override String seekBackwardButton({required Object seconds}) => 'Spol tilbake ${seconds} sekunder';
	@override String seekForwardButton({required Object seconds}) => 'Spol fremover ${seconds} sekunder';
	@override String get previousButton => 'Forrige episode';
	@override String get nextButton => 'Neste episode';
	@override String get previousChapterButton => 'Forrige kapittel';
	@override String get nextChapterButton => 'Neste kapittel';
	@override String get muteButton => 'Demp';
	@override String get unmuteButton => 'Opphev demping';
	@override String get settingsButton => 'Avspillingsinnstillinger';
	@override String get infoButton => 'Info';
	@override String get tracksButton => 'Lyd og undertekster';
	@override String get chaptersButton => 'Kapitler';
	@override String get versionQualityButton => 'Versjon og kvalitet';
	@override String get versionColumnHeader => 'Versjon';
	@override String get qualityColumnHeader => 'Kvalitet';
	@override String get qualityOriginal => 'Original';
	@override String qualityPresetLabel({required Object resolution, required Object bitrate}) => '${resolution}p ${bitrate} Mbps';
	@override String qualityBitrateLabel({required Object bitrate}) => '${bitrate} Mbit/s';
	@override String get subtitleOptions => 'Undertekstalternativer';
	@override String get transcodeUnavailableFallback => 'Transkoding utilgjengelig — spiller av i original kvalitet';
	@override String get subtitleUnavailableFallback => 'De valgte undertekstene kunne ikke lastes inn — avspillingen fortsetter uten undertekster';
	@override String get pipButton => 'Bilde-i-bilde-modus';
	@override String get aspectRatioButton => 'Sideforhold';
	@override String get ambientLighting => 'Omgivelseslys';
	@override String get fullscreenButton => 'Gå til fullskjerm';
	@override String get exitFullscreenButton => 'Avslutt fullskjerm';
	@override String get alwaysOnTopButton => 'Alltid øverst';
	@override String get rotationLockButton => 'Rotasjonslås';
	@override String get lockScreen => 'Lås skjerm';
	@override String get screenLockButton => 'Skjermlås';
	@override String get longPressToUnlock => 'Trykk og hold for å låse opp';
	@override String get timelineSlider => 'Videotidslinje';
	@override String get volumeSlider => 'Volumnivå';
	@override String endsAt({required Object time}) => 'Slutter kl. ${time}';
	@override String get pipActive => 'Spiller i bilde-i-bilde';
	@override String get pipFailed => 'Bilde-i-bilde kunne ikke starte';
	@override String get screenshotSaved => 'Skjermbilde lagret';
	@override String get screenshotFailed => 'Kunne ikke ta et skjermbilde';
	@override String zoomPercent({required Object percent}) => 'Zoom ${percent} %';
	@override String volumePercent({required Object percent}) => 'Volum ${percent} %';
	@override late final _Translations$videoControls$pipErrors$nb pipErrors = _Translations$videoControls$pipErrors$nb._(_root);
	@override String get chapters => 'Kapitler';
	@override String get noChaptersAvailable => 'Ingen kapitler tilgjengelig';
	@override String get queue => 'Kø';
	@override String get noQueueItems => 'Ingen elementer i kø';
	@override String get noAudioDevicesAvailable => 'Ingen lydenheter tilgjengelig';
	@override String get searchSubtitles => 'Søk etter undertekster';
	@override String get language => 'Språk';
	@override String get noSubtitlesFound => 'Ingen undertekster funnet';
	@override String get subtitleDownloaded => 'Undertekst lastet ned';
	@override String get subtitleDownloadedNotApplied => 'Underteksten ble lastet ned, men kunne ikke velges';
	@override String get subtitleDownloadFailed => 'Kunne ikke laste ned undertekst';
	@override String get searchLanguages => 'Søk etter språk...';
	@override String get skipIntro => 'Hopp over intro';
	@override String get skipCredits => 'Hopp over rulletekst';
	@override String get nextEpisode => 'Neste episode';
	@override String subtitleTrack({required Object n}) => 'Spor ${n}';
	@override String subtitleFile({required Object name}) => 'Undertekst ${name}';
	@override String forcedTrack({required Object label}) => '${label} (tvunget)';
	@override String get osdSubtitlesOff => 'Undertekster: Av';
	@override String osdSubtitles({required Object track}) => 'Undertekster: ${track}';
	@override String osdAudio({required Object track}) => 'Lyd: ${track}';
}

// Path: messages
class _Translations$messages$nb extends Translations$messages$en {
	_Translations$messages$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get markedAsWatched => 'Merket som sett';
	@override String get markedAsUnwatched => 'Merket som usett';
	@override String get markedAsWatchedOffline => 'Merket som sett (synkroniseres når tilkoblet)';
	@override String get markedAsUnwatchedOffline => 'Merket som usett (synkroniseres når tilkoblet)';
	@override String autoRemovedWatchedDownload({required Object title}) => 'Automatisk fjernet: ${title}';
	@override String autoRemovedWatchedDownloads({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n,
		one: 'Fjernet automatisk ${n} avspilt nedlasting',
		other: 'Fjernet automatisk ${n} avspilte nedlastinger',
	);
	@override String get removedFromContinueWatching => 'Fjernet fra Fortsett å se';
	@override String errorLoading({required Object error}) => 'Feil: ${error}';
	@override String get searchPartialResults => 'Noen medieservere kunne ikke søkes i. Viser tilgjengelige resultater.';
	@override String get streamInterrupted => 'Avspillingen ble avbrutt. Trykk på Spill av eller spol for å prøve på nytt.';
	@override String get liveStreamInterrupted => 'Direktesendingen ble avbrutt. Trykk på Spill av for å prøve på nytt.';
	@override String get fileInfoNotAvailable => 'Filinformasjon ikke tilgjengelig';
	@override String get playbackAuthenticationRequired => 'Logg inn på medieserveren på nytt for å spille av dette elementet.';
	@override String get playbackServerUnavailable => 'Medieserveren er utilgjengelig. Prøv igjen senere.';
	@override String get playbackDataInvalid => 'Serveren returnerte ugyldig avspillingsinformasjon.';
	@override String get playbackCancelled => 'Avspillingen ble avbrutt.';
	@override String get playbackFailed => 'Kunne ikke starte avspillingen.';
	@override String playbackFailedDetail({required Object error}) => 'Kunne ikke starte avspillingen: ${error}';
	@override String get audioOutputFailed => 'Lydutgangen svarer ikke lenger. Sjekk lydtilkoblingen til TV-en eller mottakeren; hvis andre apper heller ikke har lyd, må du starte enheten på nytt.';
	@override String get mediaUnavailable => 'Dette innholdet er ikke lenger tilgjengelig.';
	@override String errorLoadingFileInfo({required Object error}) => 'Feil ved lasting av filinformasjon: ${error}';
	@override String get errorLoadingSeries => 'Feil ved lasting av serie';
	@override String get musicNotSupported => 'Musikkavspilling støttes ikke ennå';
	@override String get noDescriptionAvailable => 'Ingen beskrivelse tilgjengelig';
	@override String get noProfilesAvailable => 'Ingen profiler tilgjengelige';
	@override String get contactAdminForProfiles => 'Kontakt serveradministratoren din for å legge til profiler';
	@override String get unableToDetermineLibrarySection => 'Kan ikke fastslå bibliotekseksjonen for dette elementet';
	@override String get logsCleared => 'Logger tømt';
	@override String get logsCopied => 'Logger kopiert til utklippstavle';
	@override String get noLogsAvailable => 'Ingen logger tilgjengelig';
	@override String libraryScanning({required Object title}) => 'Skanner "${title}"...';
	@override String libraryScanStarted({required Object title}) => 'Bibliotekkanning startet for "${title}"';
	@override String libraryScanFailed({required Object error}) => 'Kunne ikke skanne bibliotek: ${error}';
	@override String metadataRefreshing({required Object title}) => 'Oppdaterer metadata for "${title}"...';
	@override String metadataRefreshStarted({required Object title}) => 'Metadataoppdatering startet for "${title}"';
	@override String metadataRefreshFailed({required Object error}) => 'Kunne ikke oppdatere metadata: ${error}';
	@override String get logoutConfirm => 'Er du sikker på at du vil logge ut?';
	@override String get logoutDeviceConfirm => 'Logge ut av Luroka på denne enheten? Alle profiler, inkludert barneprofiler, serverkontoer og nedlastede medier vil bli fjernet fra denne enheten. Du kan logge på igjen senere.';
	@override String get noSeasonsFound => 'Ingen sesonger funnet';
	@override String get seasonsLoadFailed => 'Kunne ikke laste sesonger';
	@override String get noEpisodesFound => 'Ingen episoder funnet i første sesong';
	@override String get noEpisodesFoundGeneral => 'Ingen episoder funnet';
	@override String get episodesLoadFailed => 'Kunne ikke laste episoder';
	@override String get noResultsFound => 'Ingen resultater funnet';
	@override String sleepTimerSet({required Object label}) => 'Innsovningstimer satt til ${label}';
	@override String get noItemsAvailable => 'Ingen elementer tilgjengelig';
	@override String get failedToCreatePlayQueueNoItems => 'Kunne ikke opprette avspillingskø – ingen elementer';
	@override String failedPlayback({required Object action, required Object error}) => 'Kunne ikke ${action}: ${error}';
	@override String get switchingToCompatiblePlayer => 'Bytter til kompatibel spiller...';
	@override String get serverLimitTitle => 'Avspilling mislyktes';
	@override String get serverLimitBody => 'Serverfeil (HTTP 500). En båndbredde-/transkodingsgrense avviste trolig økten. Be eieren justere den.';
	@override String get mediaUnreadableTitle => 'Fil utilgjengelig';
	@override String get mediaUnreadableBody => 'Serveren fant dette elementet, men kunne ikke lese filen (HTTP 404). Filen er sannsynligvis flyttet, slettet, eller lagringen er frakoblet. Be serverens eier om å sjekke filen og skanne biblioteket på nytt.';
	@override String get serverBusyTitle => 'Strømmen er utilgjengelig';
	@override String get serverBusyBody => 'Serveren fortsatte å nekte å strømme denne filen (HTTP 503). Den kan være i ferd med å starte på nytt eller være opptatt, eller lagringsstedet til filen kan være frakoblet. Prøv igjen om litt – hvis det fortsetter å skje, kan du be eieren av serveren om å kontrollere serveren og lagringsstedet til filen.';
	@override String get playbackNotAllowedTitle => 'Avspilling er ikke tillatt';
	@override String get playbackNotAllowedBody => 'Serveren nektet å strømme dette elementet (HTTP 403). Kontoen din har kanskje ikke tillatelse til å spille det av, eller serveren tillater kanskje bare avspilling på sitt lokale nettverk.';
	@override String get logsUploaded => 'Logger lastet opp';
	@override String get logsUploadFailed => 'Kunne ikke laste opp logger';
	@override String get logId => 'Logg-ID';
	@override String get burnedSubtitlesUseMenu => 'Undertekstene er brent inn i denne strømmen. Endre dem fra undertekstmenyen.';
	@override String get noVideoUrl => 'Ingen video-URL er tilgjengelig';
	@override String get playbackNoMediaSources => 'Serveren returnerte ingen avspillbare mediekilder';
	@override String get playbackDataNotPrepared => 'Avspillingen ble startet før dataene var klare';
	@override String get streamSelectionUnavailable => 'Valg av strømmer er ikke tilgjengelig for denne kilden';
	@override String get streamSelectionFailed => 'Kunne ikke bruke de valgte strømmene';
	@override String get trackSelectionNotRemembered => 'Dette sporvalget gjelder bare for gjeldende avspilling.';
	@override String get serverUnavailableForProfile => 'Ingen server er tilgjengelig for den aktive profilen';
	@override String get logSupportReference => 'Supportreferanse';
	@override String get copyFullLogId => 'Kopier full logg-ID';
}

// Path: sourceLibraries
class _Translations$sourceLibraries$nb extends Translations$sourceLibraries$en {
	_Translations$sourceLibraries$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Dine servere og biblioteker';
	@override String get description => 'Velg bibliotekene Luroka bruker for Hjem, søk, Oppdag tilgjengelighet og Studios. Rekkefølgen på hjemmeradene tilpasses separat.';
	@override String get partial => 'Noen servere kunne ikke sjekkes. De lagrede valgene dine for disse bibliotekene beholdes. Last inn på nytt for å prøve igjen.';
	@override String get loadFailed => 'Kunne ikke laste inn bibliotekene dine. Sjekk tilkoblingen og prøv igjen.';
	@override String get notSelected => 'Ikke tilgjengelig i de valgte bibliotekene.';
	@override String get checkOthers => 'Sjekk andre tilkoblede kilder';
	@override String get otherSources => 'Tilgjengelig på andre tilkoblede kilder';
	@override String get playOnce => 'Spill en gang';
	@override String get includeLibrary => 'Inkluder dette biblioteket';
	@override String get noOthers => 'Ingen kopier funnet på andre tilkoblede kilder.';
	@override String get chooseOne => 'Velg minst ett bibliotek for å fortsette.';
}

// Path: subtitlingStyling
class _Translations$subtitlingStyling$nb extends Translations$subtitlingStyling$en {
	_Translations$subtitlingStyling$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get text => 'Tekst';
	@override String get border => 'Kantlinje';
	@override String get background => 'Bakgrunn';
	@override String get fontSize => 'Skriftstørrelse';
	@override String get textColor => 'Tekstfarge';
	@override String get borderSize => 'Kantstørrelse';
	@override String get borderColor => 'Kantfarge';
	@override String get backgroundOpacity => 'Bakgrunnsopasitet';
	@override String get backgroundColor => 'Bakgrunnsfarge';
	@override String get position => 'Posisjon';
	@override String get assOverride => 'ASS-overstyring';
	@override String get overrideScale => 'Skaler';
	@override String get overrideForce => 'Tving';
	@override String get overrideStrip => 'Fjern formatering';
	@override String get positionTop => 'Øverst';
	@override String get positionBottom => 'Nederst';
	@override String get useMargins => 'Bruk marger';
	@override String get useMarginsDescription => 'Tillat tekstundertekster i området utenfor videoen. Stilundertekster kan beholde sin opprinnelige plassering.';
	@override String get anchorToScreen => 'Forankre til skjermen';
	@override String get anchorToScreenDescription => 'Vis tekstundertekster i de svarte feltene under video i bredformat';
	@override String get bold => 'Fet';
	@override String get italic => 'Kursiv';
	@override String get renderResolution => 'Gjengivelsesoppløsning';
	@override String get renderResolutionScreen => 'Skjermoppløsning';
	@override String get renderResolutionVideo => 'Videooppløsning';
}

// Path: mpvConfig
class _Translations$mpvConfig$nb extends Translations$mpvConfig$en {
	_Translations$mpvConfig$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'mpv.conf';
	@override String get description => 'Avanserte videospillerinnstillinger';
	@override String get presets => 'Forhåndsinnstillinger';
	@override String get noPresets => 'Ingen lagrede forhåndsinnstillinger';
	@override String get saveAsPreset => 'Lagre som forhåndsinnstilling...';
	@override String get presetName => 'Forhåndsinnstillingsnavn';
	@override String get presetNameHint => 'Skriv inn et navn for denne forhåndsinnstillingen';
	@override String get loadPreset => 'Last inn';
	@override String get deletePreset => 'Slett';
	@override String get presetSaved => 'Forhåndsinnstilling lagret';
	@override String get presetLoaded => 'Forhåndsinnstilling lastet inn';
	@override String get presetDeleted => 'Forhåndsinnstilling slettet';
	@override String get confirmDeletePreset => 'Er du sikker på at du vil slette denne forhåndsinnstillingen?';
	@override String get configPlaceholder => 'gpu-api=vulkan\nhwdec=auto\n# kommentar';
	@override String get lineHint => 'option=value';
	@override String get addLine => 'Legg til linje';
	@override String get removeLine => 'Fjern linje';
	@override String get embeddedVoHint => 'vo, gpu-context og gpu-api ignoreres på Linux: innebygd video renderes alltid via vo=libmpv på videoplanet, og gpu-next (som compute-shadere som ArtCNN trenger) kan ikke kjøre innebygd.';
}

// Path: dialog
class _Translations$dialog$nb extends Translations$dialog$en {
	_Translations$dialog$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get confirmAction => 'Bekreft handling';
}

// Path: profiles
class _Translations$profiles$nb extends Translations$profiles$en {
	_Translations$profiles$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get manageProfiles => 'Administrer profiler';
	@override String get quickAccess => 'Rask tilgang';
	@override String get signOutDevice => 'Logg av denne enheten';
	@override String get addLurokaProfile => 'Legg til Luroka-profil';
	@override String get switchingProfile => 'Bytter profil…';
	@override String get deleteThisProfileTitle => 'Slett denne profilen?';
	@override String deleteThisProfileMessage({required Object displayName}) => 'Fjern ${displayName}. Tilkoblinger påvirkes ikke.';
	@override String get active => 'Aktiv';
	@override String get manage => 'Administrer';
	@override String get delete => 'Slett';
	@override String get signOut => 'Logg ut';
	@override String get signOutPlexTitle => 'Logge ut av Plex?';
	@override String signOutPlexMessage({required Object displayName}) => 'Fjerne ${displayName} og alle Plex Home-brukere? Du kan logge inn igjen når som helst.';
	@override String get signOutPlexDeleteDownloads => 'Slett også nedlastinger';
	@override String get signOutPlexDeleteDownloadsDescription => 'Ellers forblir de på denne enheten og kommer tilbake når du logger på denne kontoen igjen.';
	@override String get signedOutPlex => 'Logget ut av Plex.';
	@override String get signOutFailed => 'Utlogging mislyktes.';
	@override String get sectionTitle => 'Profiler';
	@override String get summarySingle => 'Legg til profiler for å blande administrerte brukere og lokale identiteter';
	@override String summaryMultipleWithActive({required Object count, required Object activeName}) => '${count} profiler · aktiv: ${activeName}';
	@override String summaryMultiple({required Object count}) => '${count} profiler';
	@override String get removeConnectionTitle => 'Fjerne tilkobling?';
	@override String removeConnectionMessage({required Object displayName, required Object connectionLabel}) => 'Fjern ${displayName}s tilgang til ${connectionLabel}. Andre profiler beholder den.';
	@override String get deleteProfileTitle => 'Slette profil?';
	@override String deleteProfileMessage({required Object displayName}) => 'Fjern ${displayName} og tilkoblingene. Servere forblir tilgjengelige.';
	@override String get profileNameLabel => 'Profilnavn';
	@override String get pinProtectionLabel => 'PIN-beskyttelse';
	@override String get pinManagedByPlex => 'PIN administreres av Plex. Rediger på plex.tv.';
	@override String get noPinSetEditOnPlex => 'Ingen PIN er satt. For å kreve én, rediger Hjem-brukeren på plex.tv.';
	@override String get setPin => 'Sett PIN';
	@override String get setPinTitle => 'Sett PIN';
	@override String get confirmPinTitle => 'Bekreft PIN';
	@override String get pinSet => 'PIN satt';
	@override String get changePin => 'Endre';
	@override String get removePin => 'Fjern';
	@override String get connectionsLabel => 'Tilkoblinger';
	@override String get add => 'Legg til';
	@override String get deleteProfileButton => 'Slett profil';
	@override String get noConnectionsHint => 'Ingen tilkoblinger — legg til én for å bruke denne profilen.';
	@override String get noConnections => 'Ingen tilkoblinger';
	@override String get plexHomeAccount => 'Plex Home-konto';
	@override String plexAccountChip({required Object account}) => 'Plex-konto: ${account}';
	@override String plexAccountUserChip({required Object user, required Object account}) => 'Bruker ${user} · konto ${account}';
	@override String get connectionDefault => 'Standard';
	@override String connectionAs({required Object displayName}) => 'som ${displayName}';
	@override String get makeDefault => 'Gjør til standard';
	@override String get removeConnection => 'Fjern';
	@override String get profileRenamed => 'Profilen er omdøpt.';
	@override String borrowAddTo({required Object displayName}) => 'Legg til ${displayName}';
	@override String get borrowExplain => 'Lån en annen profils tilkobling. PIN-beskyttede profiler krever PIN.';
	@override String get borrowEmpty => 'Ingenting å låne enda.';
	@override String get borrowEmptySubtitle => 'Koble Plex, Jellyfin eller Emby til en annen profil først.';
	@override String get borrowLoadFailed => 'Kunne ikke laste inn tilgjengelige tilkoblinger. Prøv igjen.';
	@override String borrowFromProfile({required Object displayName}) => 'Fra ${displayName}';
	@override String get borrowConnectionBorrowed => 'Tilkobling lånt.';
	@override String get borrowFailed => 'Kunne ikke låne tilkoblingen.';
	@override String get incorrectPin => 'Feil PIN.';
	@override String get incorrectPinTryAgain => 'Feil PIN. Prøv igjen.';
	@override String get sourceProfileMissingParentAccount => 'Kildeprofilen mangler foreldrekontoen sin.';
	@override String get failedToLoadHomeUsers => 'Kunne ikke laste inn Plex Home-brukerne dine. Sjekk tilkoblingen og prøv igjen.';
	@override String get failedToVerifyPin => 'Kunne ikke bekrefte PIN.';
	@override String get newProfile => 'Ny profil';
	@override String get profileNameHint => 'f.eks. Gjester, Barn, Familierom';
	@override String get pinProtectionOptional => 'PIN-beskyttelse (valgfri)';
	@override String get pinExplain => '4-sifret PIN kreves for å bytte profiler.';
	@override String get continueButton => 'Fortsett';
	@override String get pinsDontMatch => 'PIN-ene samsvarer ikke';
	@override String get tokenIdentityMismatch => 'Plex-profiltokenet ble knyttet til en uventet server';
}

// Path: connections
class _Translations$connections$nb extends Translations$connections$en {
	_Translations$connections$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get sectionTitle => 'Tilkoblinger';
	@override String get addConnection => 'Legg til tilkobling';
	@override String get addConnectionSubtitleNoProfile => 'Logg inn med Plex eller koble til en Jellyfin- eller Emby-server';
	@override String addConnectionSubtitleScoped({required Object displayName}) => 'Legg til for ${displayName}: Plex, Jellyfin, Emby eller en annen profiltilkobling';
	@override String sessionExpiredOne({required Object name}) => 'Økten er utløpt for ${name}';
	@override String sessionExpiredMany({required Object count}) => 'Økten er utløpt for ${count} servere';
	@override String accessDeniedOne({required Object name}) => '${name} nektet tilgang for denne kontoen';
	@override String accessDeniedMany({required Object count}) => '${count} servere nektet tilgang for denne kontoen';
	@override String get signInAgain => 'Logg inn igjen';
	@override String editMediaBrowserTitle({required Object product}) => 'Rediger ${product}-tilkobling';
	@override String editMediaBrowserIntro({required Object serverName}) => 'Legg til eller fjern URL-er for ${serverName}. Luroka vil bruke den nåbare URL-en med lavest ventetid.';
}

// Path: serversAccounts
class _Translations$serversAccounts$nb extends Translations$serversAccounts$en {
	_Translations$serversAccounts$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Servere og kontoer';
	@override String get subtitle => 'Påloggingsstatus for dine Plex-, Jellyfin- og Emby-servere';
	@override String get online => 'Online';
	@override String get offline => 'Frakoblet';
	@override String get unknown => 'Ikke pålogget her';
	@override String get usedByNone => 'Ikke brukt av noen profil';
	@override String usedByOne({required Object name}) => 'Brukt av ${name}';
	@override String usedByMany({required Object name, required Object count}) => 'Brukt av ${name} og ${count} mer';
	@override String serversOnline({required Object online, required Object total}) => '${online} av ${total}-servere online';
	@override String get noServers => 'Ingenting koblet til ennå. Legg til din Plex-konto eller en Jellyfin- eller Emby-server.';
	@override String get editUrls => 'Rediger server-URL-er';
}

// Path: accountPreferences
class _Translations$accountPreferences$nb extends Translations$accountPreferences$en {
	_Translations$accountPreferences$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get sectionTitle => 'Kontoinnstillinger';
	@override String hubSubtitleSingle({required Object account}) => 'Lyd-, undertekst- og bibliotekalternativer lagret på ${account}';
	@override String hubSubtitleMultiple({required Object count}) => 'Lyd-, undertekst- og bibliotekalternativer lagret på ${count} kontoer';
	@override String get pickAccount => 'Hver konto lagrer sine egne innstillinger. Velg hvilken du vil redigere.';
	@override String get storedOnAccount => 'Disse alternativene lagres på serverkontoen og deles av hver Luroka-profil og app som bruker den kontoen, inkludert på andre enheter.';
	@override String get noAccounts => 'Ingen kontoer å konfigurere';
	@override String get noAccountsHint => 'Logg inn på Plex, eller koble til en Jellyfin- eller Emby-server, så vises innstillingene som er lagret på den kontoen, her.';
	@override String get unavailable => 'Kan ikke nå denne kontoen';
	@override String get loadFailed => 'Kunne ikke laste inn disse innstillingene';
	@override String get noPreference => 'Ingen preferanse';
	@override String get notSet => 'Ikke angitt';
	@override late final _Translations$accountPreferences$groups$nb groups = _Translations$accountPreferences$groups$nb._(_root);
	@override String get preferredAudioLanguage => 'Foretrukket lydspråk';
	@override String get autoSelectAudio => 'Velg lyd etter språk';
	@override String get autoSelectAudioDescription => 'Av beholder det lydsporet filen markerer som standard.';
	@override String get preferredSubtitleLanguage => 'Foretrukket undertekstspråk';
	@override String get subtitleMode => 'Slå på undertekster';
	@override late final _Translations$accountPreferences$subtitleModes$nb subtitleModes = _Translations$accountPreferences$subtitleModes$nb._(_root);
	@override String get subtitleAccessibility => 'SDH-undertekster';
	@override late final _Translations$accountPreferences$subtitleAccessibilityOptions$nb subtitleAccessibilityOptions = _Translations$accountPreferences$subtitleAccessibilityOptions$nb._(_root);
	@override String get forcedSubtitles => 'Tvungne undertekster';
	@override late final _Translations$accountPreferences$forcedSubtitleOptions$nb forcedSubtitleOptions = _Translations$accountPreferences$forcedSubtitleOptions$nb._(_root);
	@override String get displayMissingEpisodes => 'Vis manglende episoder';
	@override String get displayMissingEpisodesDescription => 'Vis episoder serveren kjenner til, men som ikke har noen fil.';
	@override String get hidePlayedInLatest => 'Skjul sette elementer i Siste';
	@override String get hidePlayedInLatestDescription => 'Hold elementer du allerede har sett utenfor serverens Siste-rader.';
	@override String get displayCollectionsView => 'Vis samlingsvisningen';
	@override String get displayCollectionsViewDescription => 'Vis serverens samlingsvisning sammen med bibliotekene dine.';
	@override String get rewatchingInNextUp => 'Behold serier du ser på nytt i Neste opp';
	@override String get rewatchingInNextUpDescription => 'Når du er ferdig med en serie og starter den på nytt, følger Neste opp den nye avspillingen i stedet for å fjerne serien.';
	@override String get watchedIndicator => 'Sett-indikatorer';
	@override late final _Translations$accountPreferences$watchedIndicatorOptions$nb watchedIndicatorOptions = _Translations$accountPreferences$watchedIndicatorOptions$nb._(_root);
	@override String get mediaReviewsVisibility => 'Vurderinger og anmeldelser';
	@override late final _Translations$accountPreferences$mediaReviewsOptions$nb mediaReviewsOptions = _Translations$accountPreferences$mediaReviewsOptions$nb._(_root);
}

// Path: discover
class _Translations$discover$nb extends Translations$discover$en {
	_Translations$discover$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Oppdag';
	@override String get noContentAvailable => 'Ikke noe innhold tilgjengelig';
	@override String get addMediaToLibraries => 'Legg til medier i bibliotekene dine';
	@override String get continueWatching => 'Fortsett å se';
	@override String continueWatchingIn({required Object library}) => 'Fortsett å se i ${library}';
	@override String get nextUp => 'Neste opp';
	@override String nextUpIn({required Object library}) => 'Neste opp i ${library}';
	@override String get recentlyAdded => 'Nylig lagt til';
	@override String recentlyAddedIn({required Object library}) => 'Nylig lagt til i ${library}';
	@override String latestAlbumsIn({required Object library}) => 'Nyeste album i ${library}';
	@override String recentlyPlayedIn({required Object library}) => 'Nylig spilt i ${library}';
	@override String mostPlayedIn({required Object library}) => 'Mest spilt i ${library}';
	@override String playEpisode({required Object season, required Object episode}) => 'S${season}E${episode}';
	@override String get overview => 'Oversikt';
	@override String get cast => 'Skuespillere';
	@override String get extras => 'Trailere og ekstramateriale';
	@override String get studio => 'Studio';
	@override String get rating => 'Vurdering';
	@override String get director => 'Regissør';
	@override String get directors => 'Regissører';
	@override String get movie => 'Film';
	@override String get tvShow => 'TV-serie';
	@override String minutesLeft({required Object minutes}) => '${minutes} min igjen';
	@override String get moreLikeThis => 'Mer som dette';
	@override String titleCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n,
		one: '${n} tittel',
		other: '${n} titler',
	);
	@override late final _Translations$discover$person$nb person = _Translations$discover$person$nb._(_root);
}

// Path: errors
class _Translations$errors$nb extends Translations$errors$en {
	_Translations$errors$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String searchFailed({required Object error}) => 'Søk mislyktes: ${error}';
	@override String get searchUnavailable => 'Søket kunne ikke nå noen medieserver.';
	@override String connectionTimeout({required Object context}) => 'Tidsavbrudd ved lasting av ${context}';
	@override String get connectionFailed => 'Kan ikke koble til medieserver';
	@override String unableToLoad({required Object context}) => 'Kunne ikke laste ${context}. Prøv igjen.';
	@override String get noClientAvailable => 'Ingen klient tilgjengelig';
	@override String get pleaseEnterToken => 'Vennligst skriv inn et token';
	@override String get invalidToken => 'Ugyldig token';
	@override String failedToVerifyToken({required Object error}) => 'Kunne ikke verifisere token: ${error}';
	@override String failedToSwitchProfile({required Object displayName}) => 'Kunne ikke bytte til ${displayName}';
	@override String failedToDeleteProfile({required Object displayName}) => 'Kunne ikke slette ${displayName}';
	@override String get failedToRate => 'Kunne ikke oppdatere vurderingen';
	@override String get reasonTimedOut => 'tidsavbrudd på tilkoblingen';
	@override String get reasonUnreachable => 'medieserveren kunne ikke nås';
	@override String get reasonRefused => 'medieserveren avviste forespørselen';
	@override String get reasonNotFound => 'elementet finnes ikke lenger på medieserveren';
	@override String get reasonServerError => 'medieserveren rapporterte en feil';
	@override String get reasonCancelled => 'forespørselen ble avbrutt';
	@override String get reasonUnexpected => 'det oppsto en uventet feil';
}

// Path: libraries
class _Translations$libraries$nb extends Translations$libraries$en {
	_Translations$libraries$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get tvLayoutTitle => 'Bibliotekvalg på TV';
	@override String get tvQuickMenu => 'Hurtigmeny';
	@override String get tvCinemaShelf => 'Kinohylle';
	@override String get tvPosterGallery => 'Plakatgalleri';
	@override String get tvOpenLibrary => 'Åpne bibliotek';
	@override String tvLibraryPosition({required Object index, required Object total}) => '${index} av ${total}';
	@override String get title => 'Biblioteker';
	@override String get fallbackTitle => 'Bibliotek';
	@override String get scanLibraryFiles => 'Skann bibliotekfiler';
	@override String get scanLibrary => 'Skann bibliotek';
	@override String get analyze => 'Analyser';
	@override String get analyzeLibrary => 'Analyser bibliotek';
	@override String get refreshMetadata => 'Oppdater metadata';
	@override String get emptyTrash => 'Tøm papirkurv';
	@override String emptyingTrash({required Object title}) => 'Tømmer papirkurv for "${title}"...';
	@override String trashEmptied({required Object title}) => 'Papirkurv tømt for "${title}"';
	@override String failedToEmptyTrash({required Object error}) => 'Kunne ikke tømme papirkurv: ${error}';
	@override String analyzing({required Object title}) => 'Analyserer "${title}"...';
	@override String analysisStarted({required Object title}) => 'Analyse startet for "${title}"';
	@override String failedToAnalyze({required Object error}) => 'Kunne ikke analysere bibliotek: ${error}';
	@override String get noLibrariesFound => 'Ingen biblioteker funnet';
	@override String get allLibrariesHidden => 'Alle biblioteker er skjult';
	@override String hiddenLibrariesCount({required Object count}) => 'Skjulte biblioteker (${count})';
	@override String get thisLibraryIsEmpty => 'Dette biblioteket er tomt';
	@override String get noItemsMatchFilters => 'Ingen elementer samsvarer med de aktive filtrene';
	@override String get resetFilters => 'Tilbakestill filtre';
	@override String get all => 'Alle';
	@override String get clearAll => 'Tøm alle';
	@override String scanLibraryConfirm({required Object title}) => 'Er du sikker på at du vil skanne "${title}"?';
	@override String analyzeLibraryConfirm({required Object title}) => 'Er du sikker på at du vil analysere "${title}"?';
	@override String refreshMetadataConfirm({required Object title}) => 'Er du sikker på at du vil oppdatere metadata for "${title}"?';
	@override String emptyTrashConfirm({required Object title}) => 'Er du sikker på at du vil tømme papirkurven for "${title}"?';
	@override String get manageLibraries => 'Administrer biblioteker';
	@override String get sort => 'Sorter';
	@override String get sortBy => 'Sorter etter';
	@override String get filters => 'Filtre';
	@override String get confirmActionMessage => 'Er du sikker på at du vil utføre denne handlingen?';
	@override String get showLibrary => 'Vis bibliotek';
	@override String get hideLibrary => 'Skjul bibliotek';
	@override String get libraryOptions => 'Bibliotekalternativer';
	@override String get content => 'bibliotekinnhold';
	@override String get selectLibrary => 'Velg bibliotek';
	@override String filtersWithCount({required Object count}) => 'Filtre (${count})';
	@override String get noRecommendations => 'Ingen anbefalinger tilgjengelig';
	@override String get noCollections => 'Ingen samlinger i dette biblioteket';
	@override String get noFoldersFound => 'Ingen mapper funnet';
	@override String get folders => 'mapper';
	@override late final _Translations$libraries$tabs$nb tabs = _Translations$libraries$tabs$nb._(_root);
	@override late final _Translations$libraries$groupings$nb groupings = _Translations$libraries$groupings$nb._(_root);
	@override late final _Translations$libraries$filterCategories$nb filterCategories = _Translations$libraries$filterCategories$nb._(_root);
	@override late final _Translations$libraries$sortLabels$nb sortLabels = _Translations$libraries$sortLabels$nb._(_root);
	@override late final _Translations$libraries$advancedFilters$nb advancedFilters = _Translations$libraries$advancedFilters$nb._(_root);
}

// Path: about
class _Translations$about$nb extends Translations$about$en {
	_Translations$about$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Om';
	@override String get openSourceLicenses => 'Lisenser for åpen kildekode';
	@override String versionLabel({required Object version}) => 'Versjon ${version}';
	@override String get appDescription => 'En vakker Plex-, Jellyfin- og Emby-klient for Flutter';
	@override String get customSource => 'Kildekode';
	@override String get basedOnLuroka => 'Bygget på Plezy kodebase';
	@override String get viewLicensesDescription => 'Vis lisenser for tredjepartsbiblioteker';
	@override String get appSection => 'App';
	@override String get communitySection => 'Fellesskap';
	@override String get creditsSection => 'Studiepoeng';
	@override String get legalSection => 'Lovlig';
	@override String versionMeta({required Object version, required Object build, required Object platform}) => 'v${version} (${build}) · ${platform}';
	@override String versionMetaNoBuild({required Object version, required Object platform}) => 'v${version} · ${platform}';
	@override String get versionUnavailable => 'Versjon utilgjengelig';
	@override String get versionDetails => 'Versjonsdetaljer';
	@override String versionDetailsTitle({required Object version, required Object build}) => 'Luroka ${version} (${build})';
	@override String platformLine({required Object platform}) => 'Plattform: ${platform}';
	@override String deviceLine({required Object model}) => 'Enhet: ${model}';
	@override String packageLine({required Object package}) => 'Pakke: ${package}';
	@override String localeLine({required Object locale}) => 'Språk: ${locale}';
	@override String get copyDetails => 'Kopier detaljer';
	@override String get detailsCopied => 'Appdetaljene er kopiert';
	@override String get detailsCopyFailed => 'Kunne ikke kopiere appdetaljer';
	@override String get checkForUpdatesDescription => 'Sjekk GitHub for en nyere utgivelse';
	@override String get checkingForUpdates => 'Ser etter oppdateringer …';
	@override String get whatsNew => 'Hva er nytt';
	@override String get releaseNotesUnavailable => 'Ingen utgivelsesnotater er tilgjengelige.';
	@override String get sourceCodeDescription => 'Luroka på GitHub';
	@override String get reportIssue => 'Rapporter et problem';
	@override String get reportIssueDescription => 'Fortell oss hva som gikk galt';
	@override String get documentation => 'Dokumentasjon';
	@override String get documentationDescription => 'Oppsett, funksjoner og byggenotater';
	@override String get upstreamProjectDescription => 'Åpen kildekode-prosjekt av edde746 og bidragsytere';
	@override String get upstreamWebsite => 'Oppstrøms nettsted';
	@override String get attribution => 'Data og attribusjon';
	@override String get attributionDescription => 'Metadata, vurderinger og varemerker';
	@override String get attributionBody => 'Dette produktet bruker TMDB API, men er ikke godkjent eller sertifisert av TMDB. Popularitetslister, metadata og IMDb-vurderinger er levert av Cinemeta. Poeng beholder kildeetikettene.';
	@override String get trademarkNotices => 'Plex, Jellyfin, Emby, Trakt, Simkl, MyAnimeList, AniList, Trakt, Simkl, MyAnimeList, AniList, Trakt, deres respekterer varemerker for deres respekt, eiere. Luroka er ikke tilknyttet eller godkjent av dem.';
	@override String get privacyPolicy => 'Personvernerklæring';
	@override String get privacyPolicyDescription => 'Hvordan dataene dine håndteres';
	@override String get gplLicense => 'GNU GPL-3.0-lisens';
	@override String get gplLicenseDescription => 'Luroka er gratis programvare';
	@override String get linkOpenFailed => 'Kunne ikke åpne denne linken';
	@override String get opensInBrowser => 'Åpnes i nettleseren din';
	@override String get footer => 'Luroka er gratis programvare under GPL-3.0.';
	@override String copyright({required Object year}) => '© ${year} Luroka bidragsytere';
}

// Path: serverSelection
class _Translations$serverSelection$nb extends Translations$serverSelection$en {
	_Translations$serverSelection$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String noServersFoundForAccount({required Object username, required Object email}) => 'Ingen servere funnet for ${username} (${email})';
	@override String failedToLoadServers({required Object error}) => 'Kunne ikke laste servere: ${error}';
	@override String get noValidServers => 'Fant ingen brukbare servere på denne kontoen';
}

// Path: hubDetail
class _Translations$hubDetail$nb extends Translations$hubDetail$en {
	_Translations$hubDetail$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tittel';
	@override String get releaseYear => 'Utgivelsesår';
	@override String get dateAdded => 'Dato lagt til';
	@override String get rating => 'Vurdering';
	@override String get noItemsFound => 'Ingen elementer funnet';
}

// Path: logs
class _Translations$logs$nb extends Translations$logs$en {
	_Translations$logs$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get previousSession => 'Forrige økt';
	@override String get currentSession => 'Gjeldende økt';
	@override String get clearLogs => 'Tøm logger';
	@override String get copyLogs => 'Kopier logger';
	@override String get uploadLogs => 'Last opp logger';
}

// Path: startup
class _Translations$startup$nb extends Translations$startup$en {
	_Translations$startup$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get failedTitle => 'Luroka kunne ikke starte';
	@override String get failedBody => 'Noe gikk galt under oppstart. Detaljene nedenfor viser hva som feilet.';
	@override String get failedBodyRepairable => 'Luroka\'s lagrede innstillingsfil er skadet og må bygges på nytt før Luroka kan starte. Å prøve igjen hjelper ikke – velg Reparer lagring.';
	@override String get phaseLabel => 'Trinn';
	@override String get showDetails => 'Vis detaljer';
	@override String get hideDetails => 'Skjul detaljer';
	@override String get copyDetails => 'Kopier detaljer';
	@override String get detailsCopied => 'Detaljer kopiert til utklippstavlen';
	@override String get uploadDetails => 'Last opp detaljer';
	@override String get repairStorage => 'Reparer lagring';
	@override String get repairTitle => 'Reparere lagrede data?';
	@override String get repairBodyCommon => 'Luroka\'s innstillingsfil er skadet og kan ikke leses. Reparasjon tilbakestiller alle innstillinger til standard.';
	@override String get repairBodyOneCredential => 'Én lagret pålogging er skadet og kan ikke leses. Reparasjon fjerner bare den; de andre innstillingene dine blir urørt.';
	@override String get repairBodySignInsKept => 'Serverne og profilene dine skal forbli pålogget.';
	@override String get repairBodySignInsLost => 'Nøkkelen som beskytter de lagrede påloggingene dine kan ikke gjenvinnes fra denne filen, så du må logge på alle servere og profiler på nytt. Ingenting på medieserveren din påvirkes.';
	@override String get repairBodySessionsUncertain => 'Trackere (MAL, AniList, Simkl, Trakt) og Seerr lagres separat og kan overleve eller ikke. Luroka vil fortelle deg nøyaktig hva det beholdt.';
	@override String get repairConfirm => 'Reparer';
	@override String get repairSucceeded => 'Lagring reparert';
	@override String get repairNeedsRestart => 'Lagring reparert – omstart kreves';
	@override String get restartRequiredBody => 'Dataene dine ble reparert, men Luroka må starte på nytt før det kan bruke dem. Lukk Luroka og åpne det igjen.';
	@override String get quitLuroka => 'Avslutt Luroka';
	@override String get repairFailed => 'Reparasjon mislyktes';
	@override String get repairKeptSignIns => 'Serverne og profilene dine er fortsatt pålogget.';
	@override String get repairLostSignIns => 'Nøkkelen som beskytter de lagrede påloggingene dine kunne ikke gjenvinnes. Du må logge på alle servere og profiler på nytt.';
	@override String get repairLostSessions => 'Minst én tracker- eller Seerr-tilkobling gikk tapt og må kobles til på nytt.';
	@override String get backupTitle => 'En kopi av den skadede filen ble beholdt';
	@override String get backupWarning => 'Den inneholder påloggingsinformasjonen din. Ikke last den opp eller del den.';
	@override String get deleteBackup => 'Slett kopi';
	@override String get backupDeleted => 'Kopi slettet.';
	@override String get previousFailureTitle => 'Luroka mislyktes i å starte forrige gang';
}

// Path: licenses
class _Translations$licenses$nb extends Translations$licenses$en {
	_Translations$licenses$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get relatedPackages => 'Relaterte pakker';
	@override String get license => 'Lisens';
	@override String licenseNumber({required Object number}) => 'Lisens ${number}';
	@override String licensesCount({required Object count}) => '${count} lisenser';
	@override String get searchHint => 'Søk i pakker';
	@override String noResults({required Object query}) => 'Ingen pakker samsvarer med "${query}"';
	@override String get clearSearch => 'Tøm søk';
}

// Path: navigation
class _Translations$navigation$nb extends Translations$navigation$en {
	_Translations$navigation$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get libraries => 'Biblioteker';
	@override String get downloads => 'Nedlastinger';
	@override String get liveTv => 'Direkte-TV';
	@override String get explore => 'Utforsk';
}

// Path: explore
class _Translations$explore$nb extends Translations$explore$en {
	_Translations$explore$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Utforsk';
	@override String get selectSource => 'Velg kilde';
	@override late final _Translations$explore$rows$nb rows = _Translations$explore$rows$nb._(_root);
	@override late final _Translations$explore$status$nb status = _Translations$explore$status$nb._(_root);
	@override String episodeCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n,
		one: '${n} episode',
		other: '${n} episoder',
	);
	@override String get cast => 'Skuespillere';
	@override String get characters => 'Figurer';
	@override String get addToWatchlist => 'Legg til i ønskeliste';
	@override String get removeFromWatchlist => 'Fjern fra ønskeliste';
	@override String get addedToWatchlist => 'Lagt til i overvåkningslisten';
	@override String get removedFromWatchlist => 'Fjernet fra overvåkningslisten';
	@override String get watchlistUpdateFailed => 'Kunne ikke oppdatere ønskelisten';
	@override String get watchlistNoMatch => 'Kunne ikke koble dette elementet til en overvåkningsliste';
	@override String get notInLibrary => 'Ikke i biblioteket ditt';
	@override String get inTheseLibraries => 'I disse bibliotekene';
	@override String get checkingLibrary => 'Sjekker biblioteket ditt...';
	@override String libraryCheckFailed({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n,
		one: 'Kunne ikke sjekke ${n} server',
		other: 'Kunne ikke sjekke ${n} servere',
	);
	@override String get emptyTitle => 'Ingenting her ennå';
	@override String emptyMessage({required Object source}) => 'Rader fra ${source} vises her når de har innhold.';
	@override String searchHint({required Object source}) => 'Søk i ${source}';
	@override String searchEmpty({required Object query}) => 'Ingen treff for "${query}"';
	@override String searchPrompt({required Object source}) => 'Søk etter filmer og serier på ${source}.';
	@override String get searchFailed => 'Søk mislyktes. Sjekk tilkoblingen og prøv igjen.';
	@override late final _Translations$explore$badge$nb badge = _Translations$explore$badge$nb._(_root);
	@override late final _Translations$explore$stats$nb stats = _Translations$explore$stats$nb._(_root);
	@override late final _Translations$explore$season$nb season = _Translations$explore$season$nb._(_root);
	@override late final _Translations$explore$format$nb format = _Translations$explore$format$nb._(_root);
	@override late final _Translations$explore$sourceMaterial$nb sourceMaterial = _Translations$explore$sourceMaterial$nb._(_root);
	@override late final _Translations$explore$creditRole$nb creditRole = _Translations$explore$creditRole$nb._(_root);
	@override late final _Translations$explore$relation$nb relation = _Translations$explore$relation$nb._(_root);
	@override String broadcast({required Object day, required Object time}) => 'Sendes ${day} kl. ${time}';
	@override String broadcastWithZone({required Object day, required Object time, required Object timezone}) => 'Sendes ${day} kl. ${time} ${timezone}';
	@override late final _Translations$explore$detail$nb detail = _Translations$explore$detail$nb._(_root);
	@override String totalResults({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n,
		one: '${n} resultat',
		other: '${n} resultater',
	);
}

// Path: liveTv
class _Translations$liveTv$nb extends Translations$liveTv$en {
	_Translations$liveTv$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Direkte-TV';
	@override String get guide => 'Programguide';
	@override String get noChannels => 'Ingen kanaler tilgjengelig';
	@override String get noDvr => 'Ingen DVR konfigurert på noen server';
	@override String get serverUnavailable => 'Direkte-TV-serveren er ikke tilgjengelig.';
	@override String get serverNotConnected => 'Direkte-TV-serveren er ikke tilkoblet.';
	@override String get noPrograms => 'Ingen programdata tilgjengelig';
	@override String get liveStreamFailed => 'Direktesending mislyktes';
	@override String get unknownProgram => 'Ukjent program';
	@override String get unknownHub => 'Ukjent';
	@override String get unknownError => 'Ukjent feil';
	@override String channelNumber({required Object number}) => 'Kanal ${number}';
	@override String get unknownChannel => 'Ukjent kanal';
	@override String get live => 'DIREKTE';
	@override String get reloadGuide => 'Last inn programguide på nytt';
	@override String get searchGuide => 'Søk i programguiden';
	@override String get searchHint => 'Søk etter kanaler og programmer';
	@override String searchNoResults({required Object query}) => 'Ingen treff for "${query}"';
	@override String get channelsSection => 'Kanaler';
	@override String get programsSection => 'Programmer';
	@override String get now => 'Nå';
	@override String get today => 'I dag';
	@override String get tomorrow => 'I morgen';
	@override String get midnight => 'Midnatt';
	@override String get overnight => 'Natt';
	@override String get morning => 'Morgen';
	@override String get daytime => 'Dagtid';
	@override String get evening => 'Kveld';
	@override String get lateNight => 'Sen kveld';
	@override String get whatsOn => 'På TV nå';
	@override String get watchChannel => 'Se kanal';
	@override String get favorites => 'Favoritter';
	@override String get reorderFavorites => 'Endre rekkefølge på favoritter';
	@override String get noFavoriteChannels => 'Ingen favorittkanaler';
	@override String get noFavoriteChannelsHint => 'Vis alle kanaler, og trykk deretter lenge på en kanal for å legge den til i favorittene dine.';
	@override String get showAllChannels => 'Vis alle kanaler';
	@override String get favoritesLoadFailed => 'Kunne ikke laste inn favoritter. Kontroller tilkoblingen og prøv på nytt.';
	@override String get favoritesUpdateFailed => 'Kunne ikke oppdatere favorittene. Kontroller tilkoblingen og prøv på nytt.';
	@override String get joinSession => 'Bli med i pågående økt';
	@override String watchFromStart({required Object minutes}) => 'Se fra starten (${minutes} min siden)';
	@override String get watchLive => 'Se direkte';
	@override String get goToLive => 'Gå til direkte';
	@override String get record => 'Ta opp';
	@override String get recordEpisode => 'Ta opp episode';
	@override String get recordSeries => 'Ta opp serie';
	@override String get recordOptions => 'Opptaksvalg';
	@override String get saveTo => 'Lagre i';
	@override String get recordings => 'Opptak';
	@override String get scheduledRecordings => 'Planlagt';
	@override String get recordingRules => 'Opptaksregler';
	@override String get noScheduledRecordings => 'Ingen planlagte opptak';
	@override String get manageRecording => 'Administrer opptak';
	@override String get cancelRecording => 'Avbryt opptak';
	@override String get cancelRecordingTitle => 'Avbryte dette opptaket?';
	@override String cancelRecordingMessage({required Object title}) => '${title} blir ikke lenger tatt opp.';
	@override String get deleteRule => 'Slett regel';
	@override String get deleteRuleTitle => 'Slette opptaksregel?';
	@override String deleteRuleMessage({required Object title}) => 'Fremtidige episoder av ${title} blir ikke tatt opp.';
	@override String get recordingScheduled => 'Opptak planlagt';
	@override String get alreadyScheduled => 'Dette programmet er allerede planlagt';
	@override String get dvrAdminRequired => 'DVR-innstillinger krever en administratorkonto';
	@override String get recordingFailed => 'Kunne ikke planlegge opptak';
	@override String get recordingTargetMissing => 'Kunne ikke finne opptaksbibliotek';
	@override String get recordNotAvailable => 'Opptak er ikke tilgjengelig for dette programmet';
	@override String get recordingCancelled => 'Opptak avbrutt';
	@override String get recordingRuleDeleted => 'Opptaksregel slettet';
	@override String get processRecordingRules => 'Vurder regler på nytt';
	@override String get recordingInProgress => 'Tar opp nå';
	@override String recordingsCount({required Object count}) => '${count} planlagt';
	@override String get editRule => 'Rediger regel';
	@override String get editRuleAction => 'Rediger';
	@override String get recordingRuleUpdated => 'Opptaksregel oppdatert';
	@override String get guideReloadRequested => 'Oppdatering av programguiden er forespurt';
	@override String get guideReloadFailed => 'Kunne ikke oppdatere programguiden';
	@override String get rulesProcessRequested => 'Ny vurdering av reglene er forespurt';
	@override String get rulesProcessFailed => 'Kunne ikke kjøre opptaksreglene på nytt';
	@override String get recordShow => 'Ta opp program';
	@override late final _Translations$liveTv$recordSettings$nb recordSettings = _Translations$liveTv$recordSettings$nb._(_root);
	@override String startingInMinutes({required Object minutes}) => 'Starter om ${minutes} min';
	@override String dayAtTime({required Object day, required Object time}) => '${day} kl. ${time}';
	@override String invalidPlaybackData({required Object product}) => '${product} returnerte ugyldige avspillingsdata for direkte-TV';
	@override String get failedToStartChannel => 'Kunne ikke starte direktekanalen';
	@override String get failedToBuildStreamUrl => 'Kunne ikke opprette strømme-URL-en';
	@override String playbackStartFailed({required Object reason}) => 'Kunne ikke starte kanalen: ${reason}';
	@override String channelSwitchFailed({required Object reason}) => 'Kunne ikke bytte kanal: ${reason}';
}

// Path: collections
class _Translations$collections$nb extends Translations$collections$en {
	_Translations$collections$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Samlinger';
	@override String get collection => 'Samling';
	@override String get empty => 'Samlingen er tom';
	@override String get deleteCollection => 'Slett samling';
	@override String deleteConfirm({required Object title}) => 'Slette "${title}"? Dette kan ikke angres.';
	@override String get deleted => 'Samling slettet';
	@override String get deleteFailed => 'Kunne ikke slette samling';
	@override String deleteFailedWithError({required Object error}) => 'Kunne ikke slette samling: ${error}';
	@override String get selectCollection => 'Velg samling';
	@override String get collectionName => 'Samlingsnavn';
	@override String get enterCollectionName => 'Skriv inn samlingsnavn';
	@override String get addedToCollection => 'Lagt til i samling';
	@override String get errorAddingToCollection => 'Kunne ikke legge til i samling';
	@override String get created => 'Samling opprettet';
	@override String get removeFromCollection => 'Fjern fra samling';
	@override String removeFromCollectionConfirm({required Object title}) => 'Fjerne "${title}" fra denne samlingen?';
	@override String get removedFromCollection => 'Fjernet fra samling';
	@override String get removeFromCollectionFailed => 'Kunne ikke fjerne fra samling';
	@override String removeFromCollectionError({required Object error}) => 'Feil ved fjerning fra samling: ${error}';
	@override String get searchCollections => 'Søk i samlinger...';
}

// Path: playlists
class _Translations$playlists$nb extends Translations$playlists$en {
	_Translations$playlists$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Spillelister';
	@override String get playlist => 'Spilleliste';
	@override String get noPlaylists => 'Ingen spillelister funnet';
	@override String get create => 'Opprett spilleliste';
	@override String get playlistName => 'Spillelistenavn';
	@override String get enterPlaylistName => 'Skriv inn spillelistenavn';
	@override String get delete => 'Slett spilleliste';
	@override String get removeItem => 'Fjern fra spilleliste';
	@override String get smartPlaylist => 'Smart spilleliste';
	@override String itemCount({required Object count}) => '${count} elementer';
	@override String get oneItem => '1 element';
	@override String get emptyPlaylist => 'Denne spillelisten er tom';
	@override String get deleteConfirm => 'Slett spilleliste?';
	@override String deleteMessage({required Object name}) => 'Er du sikker på at du vil slette "${name}"?';
	@override String get created => 'Spilleliste opprettet';
	@override String get deleted => 'Spilleliste slettet';
	@override String get itemAdded => 'Lagt til i spilleliste';
	@override String get itemRemoved => 'Fjernet fra spilleliste';
	@override String get selectPlaylist => 'Velg spilleliste';
	@override String get searchPlaylists => 'Søk i spillelister...';
	@override String get errorCreating => 'Kunne ikke opprette spilleliste';
	@override String get errorDeleting => 'Kunne ikke slette spilleliste';
	@override String get errorLoading => 'Kunne ikke laste spillelister';
	@override String get errorAdding => 'Kunne ikke legge til i spilleliste';
	@override String get errorReordering => 'Kunne ikke omorganisere spillelisteelement';
	@override String get errorRemoving => 'Kunne ikke fjerne fra spilleliste';
}

// Path: music
class _Translations$music$nb extends Translations$music$en {
	_Translations$music$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get classicView => 'Klassisk';
	@override String get vinylView => 'Vinyl';
	@override String get goToAlbum => 'Gå til album';
	@override String get goToArtist => 'Gå til artist';
	@override String get instantMix => 'Direktemiks';
	@override String get playNext => 'Spill neste';
	@override String get addToQueue => 'Legg til i kø';
	@override String discNumber({required Object n}) => 'Plate ${n}';
	@override String trackCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n,
		one: '${n} spor',
		other: '${n} spor',
	);
	@override String get nowPlaying => 'Spilles nå';
	@override String playingFrom({required Object title}) => 'Spiller fra ${title}';
	@override String get queue => 'Kø';
	@override String get clearQueue => 'Tøm kø';
	@override String get lyrics => 'Sangtekst';
	@override String get noLyrics => 'Ingen sangtekst tilgjengelig';
	@override String get sleepTimer => 'Innsovningstimer';
	@override String get sleepTimerEndOfTrack => 'Slutten av sporet';
	@override String sleepTimerMinutes({required Object n}) => '${n} minutter';
	@override String get stopPlayback => 'Stopp avspilling';
	@override String get previousTrack => 'Forrige spor';
	@override String get nextTrack => 'Neste spor';
	@override String get repeat => 'Gjenta';
	@override String get repeatAll => 'Gjenta alle';
	@override String get repeatOne => 'Gjenta ett spor';
	@override String get instantMixNoServer => 'Ingen server er tilgjengelig for en hurtigmiks';
	@override String get instantMixFailed => 'Kunne ikke laste inn direktemiksen';
	@override String get instantMixEmpty => 'Direktemiksen ga ingen spor';
	@override String noAudioUrl({required Object track}) => 'Ingen lyd-URL er tilgjengelig for ${track}';
	@override late final _Translations$music$discography$nb discography = _Translations$music$discography$nb._(_root);
}

// Path: watchTogether
class _Translations$watchTogether$nb extends Translations$watchTogether$en {
	_Translations$watchTogether$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Se sammen';
	@override String get description => 'Se innhold synkronisert med venner og familie';
	@override String get createRoom => 'Lag rom';
	@override String get creatingRoom => 'Oppretter rom ...';
	@override String get joinRoom => 'Bli med i rommet';
	@override String get joiningRoom => 'Blir med i rommet...';
	@override String get connecting => 'Kobler til...';
	@override String get relayPublic => 'Rommene bruker de offentlige Open Watch Party-reléene.';
	@override String relayCustom({required Object url}) => 'Rom bruker reléet ditt på ${url}.';
	@override String get recentRooms => 'Nylige rom';
	@override String get roomActions => 'Romhandlinger';
	@override String get renameRoom => 'Gi nytt navn til rom';
	@override String get removeRoom => 'Fjern';
	@override String get enterRoomCode => 'Skriv inn koden på 6 tegn fra verten.';
	@override String get roomCode => 'Romkode';
	@override String get paste => 'Lim inn';
	@override String get noCodeInClipboard => 'Utklippstavlen inneholder ingen romkode';
	@override String get copyCode => 'Kopier kode';
	@override String get codeCopied => 'Romkode kopiert';
	@override String get shareInvite => 'Del Invitasjon';
	@override String get qrShare => 'Del QR-kode';
	@override String get qrHint => 'Skann med Luroka-appen for å bli med i dette rommet.';
	@override String get phasePlaying => 'Spiller';
	@override String get phasePaused => 'Pause';
	@override String get phaseWaiting => 'Venter på alle';
	@override String get inviteCopied => 'Invitasjonen er kopiert. Lim den inn i en melding.';
	@override String inviteMessage({required Object code}) => 'Bli med i Watch Together-rommet mitt i Luroka: luroka://watch?code=${code} — eller åpne Watch Together og skriv inn ${code}.';
	@override String get openSessionControls => 'Åpne øktkontroller for Se sammen';
	@override String get reconnecting => 'Kobler på nytt ...';
	@override String get reconnectingDescription => 'Forbindelsen falt. Du blir automatisk med i rommet igjen.';
	@override String get connected => 'Tilkoblet';
	@override String get disconnected => 'Koblet fra';
	@override String get youAreHost => 'Du er verten';
	@override String hostedBy({required Object name}) => 'Verten er ${name}';
	@override String get hostControlsPlayback => 'Verten kontrollerer avspilling';
	@override String get anyoneCanControl => 'Alle kan kontrollere avspilling';
	@override String get roomLocked => 'Rommet er låst';
	@override String get nowPlaying => 'Spiller nå';
	@override String get nothingPlaying => 'Ingenting som spiller';
	@override String get nothingPlayingHost => 'Spill noe fra et hvilket som helst bibliotek for å dele det med rommet.';
	@override String get nothingPlayingGuest => 'Når verten spiller noe, åpnes det her.';
	@override String get notShareable => 'Denne videoen har ingen katalogtreff, så bare personer med tilgang til samme server kan spille den.';
	@override String get searching => 'Ser etter denne videoen i bibliotekene dine...';
	@override String get yourCopy => 'Din kopi';
	@override String get sharingYourCopy => 'Du deler din kopi';
	@override String playingOtherLength({required Object difference}) => 'Spiller av kopien din, ${difference}';
	@override String get mismatchTitle => 'Ditt eksemplar har en annen lengde';
	@override String mismatchDescription({required Object difference}) => 'Din nærmeste kopi er ${difference} enn rommets video. Det kan være et annet kutt eller versjon.';
	@override String get playAnyway => 'Spill uansett';
	@override String get chooseAnotherCopy => 'Velg en annen kopi';
	@override String get dontPlay => 'Ikke spill';
	@override String get unavailableTitle => 'Du har ikke denne videoen';
	@override String get unavailableDescription => 'Luroka kunne ikke finne den i bibliotekene dine. Velg en kopi selv eller søk på nytt.';
	@override String get chooseCopy => 'Velg en kopi';
	@override String get searchAgain => 'Søk på nytt';
	@override String get noCandidates => 'Finner ingen kopier i bibliotekene dine.';
	@override String get choiceFailed => 'Kunne ikke spille av denne kopien for rommet';
	@override String lengthLonger({required Object duration}) => '${duration} lengre';
	@override String lengthShorter({required Object duration}) => '${duration} kortere';
	@override String get lengthSame => 'Samme lengde';
	@override String get lengthUnknown => 'Lengde ukjent';
	@override String get joinCurrentPlayback => 'Bli med i gjeldende avspilling';
	@override String get joinCurrentPlaybackDescription => 'Hopp tilbake til det verten ser på nå';
	@override String get stopMedia => 'Stopp video for alle';
	@override String get syncOffset => 'Synkroniseringsforskyvning';
	@override String get syncOffsetDescription => 'Skift videoen din hvis den går foran eller bak rommet.';
	@override String offsetHint({required Object difference}) => 'Din kopi er ${difference} enn rommets video.';
	@override String applyDifference({required Object offset}) => 'Bruk ${offset}';
	@override String get offsetMinusSecond => '-1 s';
	@override String get offsetMinusTenth => '-100 ms';
	@override String get offsetPlusTenth => '+100 ms';
	@override String get offsetPlusSecond => '+1 s';
	@override String get participants => 'Deltakere';
	@override String participantCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n,
		one: '${n} deltaker',
		other: '${n} deltakere',
	);
	@override String get hostBadge => 'VERT';
	@override String nameYou({required Object name}) => '${name} (du)';
	@override String get playerIdle => 'Inaktiv';
	@override String get playerLoading => 'Laster';
	@override String get playerReady => 'Klar';
	@override String get playerBuffering => 'Bufring';
	@override String get matchSearching => 'Søker';
	@override String get matchMatched => 'Har videoen';
	@override String get matchMismatched => 'Ulik lengde';
	@override String get matchUnavailable => 'Har ikke videoen';
	@override String participantOffset({required Object offset}) => 'Tidsforskyvning ${offset}';
	@override String get makeHost => 'Gjør til vert';
	@override String get makeHostQuestion => 'Overfør vert?';
	@override String makeHostConfirm({required Object name}) => '${name} vil kontrollere avspillingen og styre økten for alle.';
	@override String get transfer => 'Overfør';
	@override String get removeParticipant => 'Fjern fra rommet';
	@override String removeParticipantQuestion({required Object name}) => 'Vil du fjerne ${name}?';
	@override String removeParticipantConfirm({required Object name}) => '${name} forlater rommet. De kan bli med igjen med koden med mindre du låser rommet.';
	@override String get remove => 'Fjern';
	@override String get roomSettings => 'Rominnstillinger';
	@override String get letEveryoneControl => 'La alle styre avspillingen';
	@override String get lockRoom => 'Låserom';
	@override String get lockRoomDescription => 'Ingen nye kan bli med';
	@override String get leaveRoom => 'Forlat rommet';
	@override String get leaveRoomQuestion => 'Forlate rommet?';
	@override String get leaveRoomConfirm => 'Du kan bli med igjen med romkoden.';
	@override String get leave => 'Forlat';
	@override String get endRoom => 'Sluttrom';
	@override String get endRoomQuestion => 'Sluttrom?';
	@override String get endRoomConfirm => 'Dette avslutter rommet for alle.';
	@override String get end => 'Avslutt';
	@override String get playBlockedTitle => 'Avspillingen startet ikke';
	@override String get playBlockedDescription => 'Trykk på play for å begynne å se med rommet.';
	@override late final _Translations$watchTogether$notices$nb notices = _Translations$watchTogether$notices$nb._(_root);
	@override late final _Translations$watchTogether$ended$nb ended = _Translations$watchTogether$ended$nb._(_root);
	@override late final _Translations$watchTogether$errors$nb errors = _Translations$watchTogether$errors$nb._(_root);
	@override String untitledEpisode({required Object number}) => 'Episode ${number}';
}

// Path: downloads
class _Translations$downloads$nb extends Translations$downloads$en {
	_Translations$downloads$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Nedlastinger';
	@override String get manage => 'Administrer';
	@override String get tvShows => 'TV-serier';
	@override String get movies => 'Filmer';
	@override String get music => 'Musikk';
	@override String tracksQueued({required Object count}) => '${count} spor i nedlastingskø';
	@override String get noDownloads => 'Ingen nedlastinger ennå';
	@override String get noDownloadsDescription => 'Nedlastet innhold vil vises her for frakoblet visning';
	@override String get downloadNow => 'Last ned';
	@override String get deleteDownload => 'Slett nedlasting';
	@override String get retryDownload => 'Prøv nedlasting på nytt';
	@override String get downloadQueued => 'Nedlasting i kø';
	@override String get downloadResumed => 'Nedlasting gjenopptatt';
	@override String get serverErrorBitrate => 'Serverfeil: filen kan overskride grensen for ekstern bitrate';
	@override String get storageFull => 'Nedlastingene ble stoppet for å beskytte ledig lagringsplass. Frigjør plass eller velg en annen nedlastingsplassering, og prøv igjen.';
	@override String get storageUnavailable => 'Nedlastingene ble stoppet fordi tilgjengelig lagringsplass ikke kunne sjekkes. Sjekk nedlastingsstedet, og prøv igjen.';
	@override String episodesQueued({required Object count}) => '${count} episoder i nedlastingskø';
	@override String get downloadDeleted => 'Nedlasting slettet';
	@override String deleteConfirm({required Object title}) => 'Slette "${title}" fra denne enheten?';
	@override String get deleteCollectionDownloads => 'Slett nedlastinger';
	@override String deleteCollectionDownloadsConfirm({required Object title}) => 'Vil du slette hver nedlasting i "${title}" fra denne enheten?';
	@override String get collectionDownloadsDeleted => 'Nedlastinger slettet';
	@override String get cancelledDownloadTitle => 'Avbrutt nedlasting';
	@override String get cancelledDownloadMessage => 'Denne nedlastingen ble avbrutt. Hva vil du gjøre?';
	@override String get allEpisodesAlreadyDownloaded => 'Alle episoder er allerede lastet ned';
	@override String get resumeDownload => 'Gjenoppta nedlasting';
	@override String get cancelledDownload => 'Avbrutt nedlasting';
	@override String syncingFile({required Object file, required Object status}) => '${file} (synkroniserer ${status})';
	@override String downloadedFileClickToComplete({required Object file}) => '${file} lastet ned – klikk for å fullføre';
	@override String get partialDownloadClickToComplete => 'Delvis lastet ned – klikk for å fullføre';
	@override String get deleting => 'Sletter...';
	@override String deletingWithProgress({required Object title, required Object current, required Object total}) => 'Sletter ${title}... (${current} av ${total})';
	@override String get queuedTooltip => 'I kø';
	@override String queuedFilesTooltip({required Object files}) => 'I kø: ${files}';
	@override String get downloadingTooltip => 'Laster ned...';
	@override String downloadingFilesTooltip({required Object files}) => 'Laster ned ${files}';
	@override String get noDownloadsTree => 'Ingen nedlastinger';
	@override String get pauseAll => 'Pause alle';
	@override String get resumeAll => 'Gjenoppta alle';
	@override String get retryAll => 'Prøv alle på nytt';
	@override String get retryFailed => 'Prøv mislykkede nedlastinger på nytt';
	@override String get deleteAll => 'Slett alle';
	@override String get selectVersion => 'Velg versjon';
	@override String get allEpisodes => 'Alle episoder';
	@override String get unwatchedOnly => 'Kun usette';
	@override String nextNUnwatched({required Object count}) => 'Neste ${count} usette';
	@override String get customAmount => 'Egendefinert antall...';
	@override String get includeSpecials => 'Inkluder spesialepisoder';
	@override String get howManyEpisodes => 'Hvor mange episoder?';
	@override String get invalidEpisodeCount => 'Angi et gyldig antall episoder.';
	@override String get keepSynced => 'Hold synkronisert';
	@override String get downloadOnce => 'Last ned én gang';
	@override String keepNUnwatched({required Object count}) => 'Behold ${count} usette';
	@override String get editSyncRule => 'Rediger synkroniseringsregel';
	@override String get removeSyncRule => 'Fjern synkroniseringsregel';
	@override String removeSyncRuleConfirm({required Object title}) => 'Slutte å synkronisere "${title}"? Nedlastede episoder beholdes.';
	@override String removeListSyncRuleConfirm({required Object title}) => 'Slutte å synkronisere «${title}»?';
	@override String get deleteSyncRuleDownloads => 'Slett også tilknyttede nedlastinger';
	@override String get deleteSyncRuleDownloadsDescription => 'Nedlastinger som brukes av en annen synkroniseringsregel eller profil, beholdes.';
	@override String syncRuleCreated({required Object count}) => 'Synkroniseringsregel opprettet — beholder ${count} usette episoder';
	@override String get syncRuleUpdated => 'Synkroniseringsregel oppdatert';
	@override String get syncRuleRemoved => 'Synkroniseringsregel fjernet';
	@override String get syncRuleAndDownloadsRemoved => 'Synkroniseringsregel og tilknyttede nedlastinger fjernet';
	@override String get syncRuleCleanupBusy => 'Synkroniseringsreglene oppdateres for øyeblikket. Prøv igjen om et øyeblikk.';
	@override String get syncRuleCleanupUnavailable => 'Tilknyttede nedlastinger kunne ikke identifiseres på en trygg måte. Koble til serveren på nytt og prøv igjen, eller fjern regelen uten å slette nedlastingene.';
	@override String syncedNewEpisodes({required Object count, required Object title}) => 'Synkroniserte ${count} nye episoder for ${title}';
	@override String get activeSyncRules => 'Synkroniseringsregler';
	@override String get noSyncRules => 'Ingen synkroniseringsregler';
	@override String get manageSyncRule => 'Administrer synkronisering';
	@override String get editEpisodeCount => 'Antall episoder';
	@override String get editSyncFilter => 'Synkroniseringsfilter';
	@override String get syncAllItems => 'Synkroniserer alle elementer';
	@override String get syncUnwatchedItems => 'Synkroniserer usette elementer';
	@override String syncRuleServerContext({required Object server, required Object status}) => 'Server: ${server} • ${status}';
	@override String get syncRuleAvailable => 'Tilgjengelig';
	@override String get syncRuleOffline => 'Frakoblet';
	@override String get syncRuleSignInRequired => 'Innlogging kreves';
	@override String get syncRuleAccessDenied => 'Tilgang nektet';
	@override String get syncRuleNotAvailableForProfile => 'Ikke tilgjengelig for gjeldende profil';
	@override String get syncRuleUnknownServer => 'Ukjent server';
	@override String get syncRuleListCreated => 'Synkroniseringsregel opprettet';
	@override late final _Translations$downloads$backgroundWarning$nb backgroundWarning = _Translations$downloads$backgroundWarning$nb._(_root);
	@override String get options => 'Valg for nedlastinger';
	@override late final _Translations$downloads$groupings$nb groupings = _Translations$downloads$groupings$nb._(_root);
	@override String get unknownLibrary => 'Ukjent bibliotek';
	@override String get unknownShow => 'Ukjent serie';
	@override String get unknownSeason => 'Ukjent sesong';
	@override String get unknownAlbum => 'Ukjent album';
	@override String completedOfTotal({required Object completed, required Object total}) => '${completed}/${total} fullført';
	@override String get errorFileNotFound => 'Filen ble ikke funnet (404)';
	@override String get errorDownloadNotAllowed => 'Serveren tillater ikke nedlasting (403)';
	@override String get errorDownloadFailed => 'Nedlastingen mislyktes';
	@override String errorDownloadFailedWithReason({required Object reason}) => 'Nedlastingen mislyktes: ${reason}';
	@override String errorHttpStatus({required Object status}) => 'Nedlastingen mislyktes (HTTP ${status})';
	@override String errorPostProcessing({required Object reason}) => 'Etterbehandlingen mislyktes: ${reason}';
	@override String get reasonFileNotSaved => 'filen kunne ikke lagres på denne enheten';
	@override String get reasonCannotResume => 'den delvise nedlastingen kunne ikke gjenopptas';
	@override String get reasonDeviceStorageFull => 'denne enheten er tom for lagringsplass';
	@override String get notificationDownloading => 'Laster ned...';
	@override String get notificationComplete => 'Nedlastingen er fullført';
	@override String get notificationPaused => 'Nedlastingen er satt på pause';
}

// Path: shaders
class _Translations$shaders$nb extends Translations$shaders$en {
	_Translations$shaders$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Shadere';
	@override String get noShaderDescription => 'Ingen videoforbedring';
	@override String get nvscalerDescription => 'NVIDIA bildeskalering for skarpere video';
	@override String get artcnnVariantNeutral => 'Nøytral';
	@override String get artcnnVariantDenoise => 'Støyreduksjon';
	@override String get artcnnVariantDenoiseSharpen => 'Støyreduksjon + skarphet';
	@override String get qualityFast => 'Rask';
	@override String get qualityHQ => 'Høy kvalitet';
	@override String get mode => 'Modus';
	@override String get importShader => 'Importer shader';
	@override String get customShaderDescription => 'Egendefinert GLSL-shader';
	@override String get shaderImported => 'Shader importert';
	@override String get shaderImportFailed => 'Kunne ikke importere shader';
	@override String get deleteShader => 'Slett shader';
	@override String deleteShaderConfirm({required Object name}) => 'Slette "${name}"?';
}

// Path: companionRemote
class _Translations$companionRemote$nb extends Translations$companionRemote$en {
	_Translations$companionRemote$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Fjernkontroll';
	@override String connectedTo({required Object name}) => 'Tilkoblet ${name}';
	@override String get unknownDevice => 'Ukjent enhet';
	@override late final _Translations$companionRemote$session$nb session = _Translations$companionRemote$session$nb._(_root);
	@override late final _Translations$companionRemote$pairing$nb pairing = _Translations$companionRemote$pairing$nb._(_root);
	@override late final _Translations$companionRemote$remote$nb remote = _Translations$companionRemote$remote$nb._(_root);
	@override late final _Translations$companionRemote$errors$nb errors = _Translations$companionRemote$errors$nb._(_root);
	@override String get closedBeforeAuth => 'Tilkoblingen ble lukket før autentisering';
}

// Path: videoSettings
class _Translations$videoSettings$nb extends Translations$videoSettings$en {
	_Translations$videoSettings$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get playbackSpeed => 'Avspillingshastighet';
	@override String get normalSpeed => 'Normal';
	@override String sleepTimerActive({required Object duration}) => 'Aktiv (${duration})';
	@override String get zoom => 'Zoom';
	@override String get sleepTimer => 'Innsovningstimer';
	@override String get audioSync => 'Lydsynkronisering';
	@override String get resyncPlayback => 'Synkroniser avspilling på nytt';
	@override String get resyncPlaybackDescription => 'Oppdater lyd og video ved gjeldende posisjon';
	@override String get resyncPlaybackDone => 'Ny synkronisering forespurt';
	@override String get resyncPlaybackFailed => 'Kunne ikke synkronisere avspillingen';
	@override String get subtitleSync => 'Undertekstsynkronisering';
	@override String get hdr => 'HDR';
	@override String get hdrUnsupported => 'HDR er ikke tilgjengelig her – denne skrivebordskompositoren eller videoutgangen kan ikke overføre HDR.';
	@override String get hdrToneMapping => 'HDR-tonekartlegging';
	@override String get hdrToneMappingCompositor => 'Kompositor';
	@override String get hdrToneMappingCompositorDescription => 'Send kildens HDR-metadata videre, og la skrivebordskompositoren utføre tonekartleggingen.';
	@override String get hdrToneMappingPlayer => 'Spiller';
	@override String get hdrToneMappingPlayerDescription => 'Tilpass til skjermens maksimale lysstyrke i spilleren, og send deretter resultatet til kompositoren.';
	@override String get hdrToneMappingFailed => 'Kunne ikke endre HDR-tonekartleggingen – den forrige modusen er fortsatt aktiv.';
	@override String get audioOutput => 'Lydutgang';
	@override String get performanceOverlay => 'Ytelsesoverlegg';
	@override String get audioOutputDolbyAtmos => 'Dolby Atmos';
	@override String get audioOutputDolbyAudio => 'Dolby Audio';
	@override String get audioOutputSurround => 'Surround';
	@override String get audioOutputSpatial => 'Romlig lyd';
	@override String get audioOutputStereo => 'Stereo';
	@override String get audioNormalization => 'Normaliser lydstyrke';
	@override String get audioNormalizationDisablesPassthrough => 'Dekoder lyd til PCM; direkte lydutgang er av mens dette er på';
}

// Path: performanceOverlay
class _Translations$performanceOverlay$nb extends Translations$performanceOverlay$en {
	_Translations$performanceOverlay$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get color => 'Farge';
	@override String get performance => 'Ytelse';
	@override String get buffer => 'Buffer';
	@override String get app => 'App';
	@override String get decoder => 'Dekoder';
	@override String get rawDecoder => 'Rå dekoder';
	@override String get tunneling => 'Tunneling';
	@override String get passthrough => 'Direkte utgang';
	@override String get aspect => 'Format';
	@override String get rotation => 'Rotasjon';
	@override String get dvSource => 'DV-kilde';
	@override String get dvPath => 'DV-sti';
	@override String get dvRouteDecoder => 'Dolby Vision dekoder';
	@override String get dvRouteDecoderP81 => 'Dolby Vision-dekoder (P7→8.1)';
	@override String get dvRouteBaseLayer => 'Grunnlag';
	@override String get dvRouteBaseLayerHdr10 => 'HDR10 basislag';
	@override String get dvRouteBaseLayerHlg => 'HLG basislag';
	@override String get dvRouteBaseLayerSdr => 'SDR basislag';
	@override String get dvRouteReshaped => 'RPU omformet (gpu-neste)';
	@override String get p7Conversion => 'P7-konv.';
	@override String get sampleRate => 'Samplingsrate';
	@override String get pixelFormat => 'Pikselformat';
	@override String get hwFormat => 'HW-format';
	@override String get matrix => 'Matrise';
	@override String get primaries => 'Primærfarger';
	@override String get transfer => 'Overføring';
	@override String get renderFps => 'Gjengivelses-FPS';
	@override String get displayFps => 'Skjerm-FPS';
	@override String get avSync => 'A/V-synk';
	@override String get dropped => 'Tapte';
	@override String get dvRpus => 'DV RPU-er';
	@override String get dvRpuAverage => 'DV RPU snitt';
	@override String get dvSampleAverage => 'DV-sample snitt';
	@override String get maxLuma => 'Maks luma';
	@override String get minLuma => 'Min luma';
	@override String get maxCll => 'MaxCLL';
	@override String get maxFall => 'MaxFALL';
	@override String get cacheUsed => 'Brukt hurtigbuffer';
	@override String get cacheLimit => 'Grense for hurtigbuffer';
	@override String get speed => 'Hastighet';
	@override String get player => 'Spiller';
	@override String get memory => 'Minne';
	@override String get uiFps => 'UI FPS';
	@override String get fps => 'FPS';
	@override String get decoderAndroidHw => 'Android-maskinvare';
	@override String get decoderNvidiaHw => 'NVIDIA-maskinvare';
	@override String get decoderQualcommHw => 'Qualcomm-maskinvare';
	@override String get decoderMediatekHw => 'MediaTek-maskinvare';
	@override String get decoderExynosHw => 'Exynos-maskinvare';
	@override String get decoderSoftware => 'Programvare';
	@override String get decoderHardware => 'Maskinvare';
	@override String get tunnelingActive => 'Aktiv';
	@override String dvRpuFailed({required Object converted, required Object failures}) => '${converted} (${failures} mislyktes)';
}

// Path: externalPlayer
class _Translations$externalPlayer$nb extends Translations$externalPlayer$en {
	_Translations$externalPlayer$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ekstern spiller';
	@override String get useExternalPlayer => 'Bruk ekstern spiller';
	@override String get useExternalPlayerDescription => 'Åpne videoer i en annen app';
	@override String get selectPlayer => 'Velg spiller';
	@override String get customPlayers => 'Egendefinerte spillere';
	@override String get systemDefault => 'Systemstandard';
	@override String get addCustomPlayer => 'Legg til egendefinert spiller';
	@override String get playerName => 'Spillernavn';
	@override String get playerNameHint => 'Min spiller';
	@override String get playerCommand => 'Kommando';
	@override String get playerPackage => 'Pakkenavn';
	@override String get playerUrlScheme => 'URL-skjema';
	@override String get off => 'Av';
	@override String get launchFailed => 'Kunne ikke åpne ekstern spiller';
	@override String appNotInstalled({required Object name}) => '${name} er ikke installert';
	@override String get playInExternalPlayer => 'Spill av i ekstern spiller';
}

// Path: metadataEdit
class _Translations$metadataEdit$nb extends Translations$metadataEdit$en {
	_Translations$metadataEdit$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get editMetadata => 'Rediger...';
	@override String get screenTitle => 'Rediger metadata';
	@override String get basicInfo => 'Grunnleggende informasjon';
	@override String get artwork => 'Grafikk';
	@override String get advancedSettings => 'Avanserte innstillinger';
	@override String get title => 'Tittel';
	@override String get sortTitle => 'Sorteringstittel';
	@override String get originalTitle => 'Originaltittel';
	@override String get releaseDate => 'Utgivelsesdato';
	@override String get contentRating => 'Aldersgrense';
	@override String get studio => 'Studio';
	@override String get tagline => 'Slagord';
	@override String get summary => 'Sammendrag';
	@override String get poster => 'Plakat';
	@override String get background => 'Bakgrunn';
	@override String get logo => 'Logo';
	@override String get squareArt => 'Kvadratisk bilde';
	@override String get selectPoster => 'Velg plakat';
	@override String get selectBackground => 'Velg bakgrunn';
	@override String get selectLogo => 'Velg logo';
	@override String get selectSquareArt => 'Velg kvadratisk bilde';
	@override String get fromUrl => 'Fra URL';
	@override String get uploadFile => 'Last opp fil';
	@override String get enterImageUrl => 'Skriv inn bilde-URL';
	@override String get imageUrl => 'Bilde-URL';
	@override String get metadataUpdated => 'Metadata oppdatert';
	@override String get metadataUpdateFailed => 'Kunne ikke oppdatere metadata';
	@override String get artworkUpdated => 'Grafikk oppdatert';
	@override String get artworkUpdateFailed => 'Kunne ikke oppdatere grafikken';
	@override String get noArtworkAvailable => 'Ingen grafikk tilgjengelig';
	@override String artworkOption({required Object index}) => 'Grafikkalternativ ${index}';
	@override String selectedArtworkOption({required Object index}) => 'Grafikkalternativ ${index}, valgt';
	@override String get notSet => 'Ikke angitt';
	@override String get libraryDefault => 'Bibliotekstandard';
	@override String get accountDefault => 'Kontostandard';
	@override String get seriesDefault => 'Seriestandard';
	@override String get episodeSorting => 'Episodesortering';
	@override String get oldestFirst => 'Eldste først';
	@override String get newestFirst => 'Nyeste først';
	@override String get keep => 'Behold';
	@override String get allEpisodes => 'Alle episoder';
	@override String latestEpisodes({required Object count}) => '${count} nyeste episoder';
	@override String get latestEpisode => 'Nyeste episode';
	@override String episodesAddedPastDays({required Object count}) => 'Episoder lagt til de siste ${count} dagene';
	@override String get deleteAfterPlaying => 'Slett episoder etter avspilling';
	@override String get never => 'Aldri';
	@override String get afterADay => 'Etter en dag';
	@override String get afterAWeek => 'Etter en uke';
	@override String get afterAMonth => 'Etter en måned';
	@override String get onNextRefresh => 'Ved neste oppdatering';
	@override String get seasons => 'Sesonger';
	@override String get show => 'Vis';
	@override String get hide => 'Skjul';
	@override String get episodeOrdering => 'Episoderekkefølge';
	@override String get tmdbAiring => 'The Movie Database (Sendt)';
	@override String get tvdbAiring => 'TheTVDB (Sendt)';
	@override String get tvdbAbsolute => 'TheTVDB (Absolutt)';
	@override String get metadataLanguage => 'Metadataspråk';
	@override String get useOriginalTitle => 'Bruk originaltittel';
	@override String get preferredAudioLanguage => 'Foretrukket lydspråk';
	@override String get preferredSubtitleLanguage => 'Foretrukket undertekstspråk';
	@override String get subtitleMode => 'Automatisk valg av undertekstmodus';
	@override String get manuallySelected => 'Manuelt valgt';
	@override String get shownWithForeignAudio => 'Vist med fremmedspråklig lyd';
	@override String get alwaysEnabled => 'Alltid aktivert';
	@override String get tags => 'Tagger';
	@override String get addTag => 'Legg til tagg';
	@override String get genre => 'Sjanger';
	@override String get director => 'Regissør';
	@override String get writer => 'Forfatter';
	@override String get producer => 'Produsent';
	@override String get country => 'Land';
	@override String get collection => 'Samling';
	@override String get label => 'Etikett';
	@override String get quickTag => 'Hurtigtagg...';
}

// Path: matchScreen
class _Translations$matchScreen$nb extends Translations$matchScreen$en {
	_Translations$matchScreen$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get match => 'Finn treff...';
	@override String get fixMatch => 'Korriger treff...';
	@override String get unmatch => 'Fjern treff';
	@override String get unmatchConfirm => 'Fjerne dette treffet? Plex behandler elementet som uten treff til det matches på nytt.';
	@override String get unmatchSuccess => 'Treff fjernet';
	@override String get unmatchFailed => 'Kunne ikke fjerne treff';
	@override String get matchApplied => 'Treff valgt';
	@override String get matchFailed => 'Kunne ikke velge treff';
	@override String get titleHint => 'Tittel';
	@override String get yearHint => 'År';
	@override String get search => 'Søk';
	@override String get noMatchesFound => 'Ingen treff funnet';
}

// Path: serverTasks
class _Translations$serverTasks$nb extends Translations$serverTasks$en {
	_Translations$serverTasks$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Serveroppgaver';
	@override String get failedToLoad => 'Kunne ikke laste oppgaver';
	@override String get noTasks => 'Ingen oppgaver kjører';
}

// Path: trakt
class _Translations$trakt$nb extends Translations$trakt$en {
	_Translations$trakt$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Trakt';
	@override String get connected => 'Tilkoblet';
	@override String connectedAs({required Object username}) => 'Tilkoblet som @${username}';
	@override String get disconnectConfirm => 'Koble fra Trakt-konto?';
	@override String get disconnectConfirmBody => 'Luroka slutter å sende hendelser til Trakt. Du kan koble til igjen når som helst.';
	@override String get scrobble => 'Sanntids-scrobbling';
	@override String get scrobbleDescription => 'Send avspillings-, pause- og stopphendelser til Trakt under avspilling.';
	@override String get watchedSync => 'Synkroniser settstatus';
	@override String get watchedSyncDescription => 'Når du markerer elementer som sett i Luroka, markeres de også som sett på Trakt.';
}

// Path: mdblistShelves
class _Translations$mdblistShelves$nb extends Translations$mdblistShelves$en {
	_Translations$mdblistShelves$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get pasteFromPhone => 'Lim inn fra telefonen';
	@override String get pasteOnPhone => 'Lim inn MDBList-lenken i fjernkontrollen på telefonen.';
	@override String get connectFromPhone => 'Åpne fjernkontrollen på telefonen og velg denne TV-en. Bruk samme Wi-Fi-nettverk.';
	@override String get scanFromPhone => 'Åpne fjernkontrollen på telefonen og skann denne koden. Bruk samme Wi-Fi-nettverk.';
	@override String get scanTvCode => 'Skann TV-koden';
	@override String get invalidTvCode => 'Dette er ikke en kode for fjernkontrollen. Skann koden som vises på TV-en.';
	@override String get cameraUnavailable => 'Kameraet er utilgjengelig. Gi kameratilgang i telefonens innstillinger.';
	@override String get title => 'MDBList-rader';
	@override String get addLink => 'Legg til MDBList-lenke';
	@override String get invalidLink => 'Skriv inn en listelenke fra mdblist.com.';
	@override String get loadFailed => 'Kunne ikke laste listen fra MDBList.';
	@override String get imdb => 'Bruk en IMDb-liste';
	@override String get imdbHelp => 'Eksporter den private IMDb-seerlisten som CSV og importer den under Innstillinger → Tredjepartsimport i MDBList. For jevnlige oppdateringer legger du til en offentlig IMDb-liste under Mine lister → Eksterne lister. Oppdater deretter denne siden.';
	@override String get importCsv => 'Veiledning for CSV-import';
	@override String get external => 'Eksterne lister';
}

// Path: seerr
class _Translations$seerr$nb extends Translations$seerr$en {
	_Translations$seerr$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get yourRequest => 'Din forespørsel';
	@override String get statusApproved => 'Godkjent';
	@override String get editSeasons => 'Rediger sesonger';
	@override String get cancelRequest => 'Avbryt forespørsel';
	@override String get cancelRequestConfirm => 'Avbryte denne forespørselen i Seerr?';
	@override String get retryRequest => 'Prøv forespørselen på nytt';
	@override String get openInSeerr => 'Åpne i Seerr';
	@override String get copySeerrLink => 'Kopier lenke';
	@override String get checkLibrariesAgain => 'Sjekk bibliotekene mine på nytt';
	@override String get cantReachSeerr => 'Kan ikke nå Seerr';
	@override String get requestDeclined => 'Avslått';
	@override String get requestFailedStatus => 'Forespørselen mislyktes';
	@override String get requestChanged => 'Forespørselen er endret i Seerr. Sjekk statusen og prøv igjen.';
	@override String get requestChangeFailed => 'Kunne ikke oppdatere forespørselen';
	@override String get myRequests => 'Mine forespørsler';
	@override String get readyToWatch => 'Klar til å se';
	@override String newReadyRequests({required Object count}) => '${count} nye';
	@override String get clearReady => 'Tøm listen Klar til å se';
	@override String get showCleared => 'Vis fjernede';
	@override String get restoreCleared => 'Gjenopprett fjernede';
	@override String get showArchived => 'Vis arkiverte';
	@override String get archiveRequest => 'Arkiver';
	@override String get archiveCompleted => 'Arkiver avsluttede forespørsler';
	@override String get archiveCompletedConfirm => 'Flytte ferdige, avslåtte og mislykkede forespørsler til arkivet? Du kan gjenopprette dem når som helst.';
	@override String get restoreRequest => 'Gjenopprett';
	@override String get awaitingApproval => 'Venter på godkjenning';
	@override String get needsAttention => 'Krever oppmerksomhet';
	@override String get searchAndRequest => 'Søk og be om via Seerr';
	@override String get availableInSeerr => 'Tilgjengelig ifølge Seerr';
	@override String get notInYourLibraries => 'Seerr viser tittelen som tilgjengelig, men den ble ikke funnet i bibliotekene dine. Statusen kan være utdatert.';
	@override String get requestHistoryFailed => 'Kunne ikke laste inn forespørslene dine';
	@override String get noMyRequests => 'Ingen forespørsler å vise';
	@override String get readyNotifications => 'Varsler når titler er klare til å se';
	@override String get readyNotificationsDenied => 'Tillat varsler fra Luroka i telefonens innstillinger.';
	@override String get watchNow => 'Se nå';
	@override String requestIsReady({required Object title}) => 'Forespørselen din er klar: ${title}';
	@override String get title => 'Seerr';
	@override String get connectTitle => 'Koble til Seerr';
	@override String get serverUrl => 'Server-URL';
	@override String get serverUrlHelper => 'Adressen til Seerr-instansen din';
	@override String get checkServer => 'Fortsett';
	@override String get signInWithJellyfin => 'Logg inn med Jellyfin';
	@override String get signInWithEmby => 'Logg inn med Emby';
	@override String get signInWithLocal => 'Bruk en lokal konto';
	@override String get email => 'E-post';
	@override String get noSignInMethods => 'Denne Seerr-instansen tilbyr ingen innloggingsmetode som Luroka støtter.';
	@override String get instance => 'Instans';
	@override String get disconnectConfirm => 'Koble fra Seerr?';
	@override String get disconnectConfirmBody => 'Luroka glemmer denne Seerr-instansen. Koble til igjen når som helst.';
	@override String get request => 'Be om';
	@override String get request4k => 'Be om i 4K';
	@override String get seasons => 'Sesonger';
	@override String get allSeasons => 'Alle sesonger';
	@override String get chooseEpisodes => 'Velg episoder';
	@override String get nextEpisode => 'Neste manglende episode';
	@override String get nextFiveEpisodes => 'Neste 5 manglende episoder';
	@override String episodeSelectionCount({required Object episodes}) => 'Valgt: ${episodes}';
	@override String episodeSelectionEstimate({required Object episodes}) => 'Valgt: omtrent ${episodes}';
	@override String largeEpisodeRequest({required Object limit}) => 'Forespørselen omfatter mer enn ${limit} episoder. Du kan fortsette eller velge færre.';
	@override String episodesSelected({required Object episodes}) => 'Valgte episoder: ${episodes}';
	@override String get requestEpisodes => 'Be om episoder';
	@override String get episodeListFailed => 'Kunne ikke laste inn episodene for denne sesongen.';
	@override String get episodeRequestsUnavailable => 'Denne serveren tillater ikke forespørsler om enkeltepisoder.';
	@override String get episodeTitleNotMatched => 'Denne serien har ingen TMDB-ID. Prøv å finne den med Seerr-søket.';
	@override String seasonEpisode({required Object season, required Object episode}) => 'Sesong ${season}, episode ${episode}';
	@override String get advancedOptions => 'Avansert';
	@override String get destinationServer => 'Målserver';
	@override String get qualityProfile => 'Kvalitetsprofil';
	@override String get rootFolder => 'Rotmappe';
	@override String get languageProfile => 'Språkprofil';
	@override String get tags => 'Tagger';
	@override String get noTags => 'Ingen tagger';
	@override String defaultOption({required Object name}) => '${name} (standard)';
	@override String get animeNote => 'Denne serien er en anime.';
	@override String get requestSubmitted => 'Forespørsel sendt';
	@override String requestFailed({required Object error}) => 'Forespørsel mislyktes: ${error}';
	@override String get requestsLoadFailed => 'Kunne ikke laste forespørselsalternativer';
	@override String get nothingToRequest => 'Alt er allerede tilgjengelig eller forespurt.';
	@override String get statusAvailable => 'Tilgjengelig';
	@override String get statusPartiallyAvailable => 'Delvis tilgjengelig';
	@override String get notifyMe => 'Varsle meg når den er tilgjengelig';
	@override String get notificationsOn => 'Varsler på';
	@override String get alreadyRequested => 'Allerede forespurt';
	@override String get monitoring => 'Denne tittelen følges. Du får et varsel i Luroka når den dukker opp i biblioteket ditt.';
	@override String get watchingAvailability => 'Venter på tilgjengelighet';
	@override String get stopWatching => 'Slå av varsler';
	@override String get requestMissing => 'Be om manglende sesonger';
	@override String get requestAgain => 'Be om på nytt';
	@override String get watchFailed => 'Kunne ikke oppdatere varsler.';
	@override String get statusRequested => 'Forespurt';
	@override String get statusProcessing => 'Behandler';
	@override String get statusBlocklisted => 'På blokkeringslisten';
	@override String couldNotReach({required Object url, required Object error}) => 'Kunne ikke nå ${url}: ${error}';
	@override String noInstanceAtUrl({required Object url, required Object status}) => 'Ingen Seerr-instans på ${url} (HTTP ${status})';
	@override String get behindAuthProxy => 'En autentiserende omvendt proxy (SSO eller HTTP-autentisering) svarte i stedet for Seerr. Luroka kan ikke logge inn gjennom den: La Seerrs /api/v1-sti omgå proxyen for denne appen, eller bruk en adresse som når Seerr direkte.';
	@override String get invalidUrl => 'Skriv inn en serveradresse som https://seerr.example.com';
	@override String get quickConnectUnsupported => 'Denne Seerr-instansen støtter ikke Quick Connect. Den krever Seerr 3.4 eller nyere.';
	@override String get notInitialized => 'Denne Seerr-instansen har ikke fullført førstegangsoppsettet';
	@override String get noPlexTokenForReauth => 'Ingen Plex-token er tilgjengelig for å logge inn på nytt';
	@override String get noStoredCredentials => 'Ingen lagret påloggingsinformasjon er tilgjengelig for å logge inn på nytt';
	@override String get signInRejected => 'Innloggingen ble avvist';
	@override String get noSessionCookie => 'Seerr utstedte ingen øktinformasjonskapsel';
	@override String get freshCookieRejected => 'Seerr avviste den nye øktinformasjonskapselen';
	@override String get noUserInformation => 'Seerr returnerte ingen brukerinformasjon';
	@override String get sessionRejectedAfterReauth => 'Økten ble avvist etter ny innlogging';
	@override String get permissionDenied => 'Seerr avviste denne handlingen: kontoen din har ikke lenger den nødvendige tillatelsen';
	@override String get permissionRevoked => 'Du har ikke lenger tillatelse til å be om dette';
}

// Path: services
class _Translations$services$nb extends Translations$services$en {
	_Translations$services$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tjenester';
	@override String get hubSubtitle => 'Synkroniser fremdrift og forespør nye titler.';
	@override String get discoverySection => 'Oppdagelse og forespørsler';
	@override String get trackingSection => 'Sporing og lister';
	@override String get seerrDescription => 'Finn filmer og serier, og send forespørsler fra Seerr-serveren din.';
	@override String get tmdbDescription => 'Oppdag filmer og serier, plakater, vurderinger og detaljer.';
	@override String get traktDescription => 'Følg filmer og serier, synkroniser sett-status og administrer listen din.';
	@override String get malDescription => 'Hold anime-listen og avspillingsframdriften synkronisert.';
	@override String get anilistDescription => 'Følg anime og synkroniser framdriften din med AniList.';
	@override String get simklDescription => 'Følg filmene, seriene og anime-innholdet ditt med Simkl.';
	@override String get mdblistDescription => 'Koble til MDBList-listene og filmvurderingene dine.';
	@override String connectionIntro({required Object service}) => 'Koble ${service} til den aktive Luroka-profilen. Du kan når som helst administrere tilkoblingen og alternativene her.';
	@override String connectService({required Object service}) => 'Koble til ${service}';
	@override String get seerrConnectDescription => 'Koble til Seerr-serveren din for å oppdage og be om filmer og serier fra Luroka.';
	@override String get seerrServerStep => 'Skriv inn adressen du bruker for å åpne Seerr. Vi sjekker hvilke innloggingsmetoder serveren støtter.';
	@override String get seerrSignInStep => 'Velg en innloggingsmetode som støttes av serveren.';
	@override String get integrations => 'Integrasjoner';
	@override String get notConnected => 'Ikke tilkoblet';
	@override String connectedAs({required Object username}) => 'Tilkoblet som @${username}';
	@override String get scrobble => 'Registrer fremdrift automatisk';
	@override String get scrobbleDescription => 'Oppdater listen din når du er ferdig med en episode eller film.';
	@override String disconnectConfirm({required Object service}) => 'Koble fra ${service}?';
	@override String disconnectConfirmBody({required Object service}) => 'Luroka slutter å oppdatere ${service}. Koble til igjen når som helst.';
	@override String connectFailed({required Object service}) => 'Kunne ikke koble til ${service}. Prøv igjen.';
	@override late final _Translations$services$names$nb names = _Translations$services$names$nb._(_root);
	@override late final _Translations$services$simklReconnect$nb simklReconnect = _Translations$services$simklReconnect$nb._(_root);
	@override late final _Translations$services$deviceCode$nb deviceCode = _Translations$services$deviceCode$nb._(_root);
	@override late final _Translations$services$oauthProxy$nb oauthProxy = _Translations$services$oauthProxy$nb._(_root);
	@override late final _Translations$services$pendingAuth$nb pendingAuth = _Translations$services$pendingAuth$nb._(_root);
	@override late final _Translations$services$libraryFilter$nb libraryFilter = _Translations$services$libraryFilter$nb._(_root);
}

// Path: offlineRecovery
class _Translations$offlineRecovery$nb extends Translations$offlineRecovery$en {
	_Translations$offlineRecovery$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Serverne dine er frakoblet';
	@override String get description => 'Nedlastingene dine er fortsatt tilgjengelige. Prøv å koble til på nytt når serveren er tilbake, eller legg til en annen server.';
	@override String get appleTvDescription => 'Luroka kunne ikke nå medieserverne dine. Prøv å koble til på nytt når de er tilgjengelige, eller legg til en annen server for å fortsette å se.';
	@override String get kidsDescription => 'Vi kunne ikke nå medieserveren din. Prøv å koble til igjen, eller be en forelder om hjelp.';
	@override String get retrying => 'Kobler til …';
	@override String get addServer => 'Legg til en server';
}

// Path: releaseUpdates
class _Translations$releaseUpdates$nb extends Translations$releaseUpdates$en {
	_Translations$releaseUpdates$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get manualInstructions => 'Last ned utgivelsesarkivet fra GitHub, pakk ut APK og installer det på Android-enheten.';
	@override String get tvInstructions => 'Åpne denne adressen på telefonen eller datamaskinen din, eller skann QR-koden for å laste ned utgivelsen.';
	@override String get pressBackAgain => 'Trykk på Tilbake igjen for å avslutte avspillingen';
}

// Path: profileIntegrations
class _Translations$profileIntegrations$nb extends Translations$profileIntegrations$en {
	_Translations$profileIntegrations$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gjør Luroka til din';
	@override String get description => 'Koble til favoritttjenestene dine for å spore hva du ser og be om nye filmer og serier. Hver Luroka-profil har sine egne tilkoblinger.';
	@override String get step => 'Valgfrie integrasjoner';
	@override String get examples => 'Trakt · Simkl · AniList · MyAnimeList · Seerr';
	@override String get connect => 'Utforsk integrasjoner';
	@override String get later => 'Sett opp senere';
	@override String get manage => 'Administrer integrasjoner';
	@override String forProfile({required Object name}) => 'Tilkoblinger for ${name}';
}

// Path: profileSetupGuide
class _Translations$profileSetupGuide$nb extends Translations$profileSetupGuide$en {
	_Translations$profileSetupGuide$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get useDefaults => 'Bruk standardinnstillingene';
	@override String get tabletSpotlightStyle => 'Spotlight-stil på nettbrett';
	@override String get spotlightClassic => 'Klassisk';
	@override String get spotlightMarquee => 'Marquee';
	@override String get spotlightTonight => 'Kveldens utvalg';
	@override String get phoneSpotlight => 'Filmisk spotlight på telefon';
	@override String get phoneSpotlightCinematic => 'Liggende bilde med tittelen over';
	@override String get phoneSpotlightClassic => 'Klassisk plakatkort';
	@override String get title => 'Profiloppsett';
	@override String get description => 'Velg hvordan Luroka ser ut og føles for denne profilen på denne enheten. Du kan endre alt senere i Innstillinger.';
	@override String get appearanceStep => 'Utseende';
	@override String get homeStep => 'Startskjermen';
	@override String get preview => 'Forhåndsvisning';
	@override String get previewTitle => 'Ditt hjem';
	@override String get previewPoster => 'Plakat';
	@override String get posterArtwork => 'Kun kunstverk';
	@override String get posterWithDetails => 'Vis plakatdetaljer';
	@override String get musicDescription => 'Spill av en film eller series tema mens detaljsiden er åpen, når tilgjengelig.';
	@override String get moreThemes => 'Flere temaer';
	@override String get fewerThemes => 'Færre temaer';
	@override String get spotlightHeading => 'Hva skal vises i Spotlight?';
	@override String get progressHeading => 'Fortsett å se og neste opp';
	@override String get skip => 'Bruk standardinnstillinger og begynn å se';
	@override String get finish => 'Begynn å se';
	@override String get back => 'Tilbake';
	@override String get kContinue => 'Fortsett';
	@override String get chooseLater => 'Velg bibliotek senere';
	@override String get libraryScope => 'Dette endrer det som vises i Luroka for denne profilen; det endrer ikke servertillatelser.';
	@override String get createdTitle => 'Profil opprettet';
	@override String get createdDescription => 'Din nye profil er klar. Eieren kan tilpasse den første gang de åpner den.';
	@override String get switchProfile => 'Bytt til denne profilen';
	@override String get stayHere => 'Hold deg på gjeldende profil';
}

// Path: animeFavorites
class _Translations$animeFavorites$nb extends Translations$animeFavorites$en {
	_Translations$animeFavorites$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get filter => 'Anime';
	@override String get manage => 'Administrer anime';
	@override String get description => 'Automatisk gjenkjenning bruker anime-biblioteknavn og tilgjengelige anime-tagger eller ID-er. Velg biblioteker og rett individuelle favoritter. Valg lagres på denne enheten for profilen din.';
	@override String get libraries => 'Anime biblioteker';
	@override String get libraryHint => 'Biblioteker kalt Anime gjenkjennes automatisk. Velg et bibliotek for å endre klassifiseringen.';
	@override String get titles => 'Favoritttitler';
	@override String get titleHint => 'Velg en tittel for å merke den som anime eller korriger en automatisk match.';
	@override String get automatic => 'Automatisk';
	@override String get include => 'Anime';
	@override String get exclude => 'Ikke anime';
	@override String get automaticIncluded => 'Automatisk · Anime';
	@override String get automaticExcluded => 'Automatisk · Ikke anime';
	@override String get noLibraries => 'Ingen tilkoblede biblioteker tilgjengelig.';
	@override String get noTitles => 'Ingen favorittfilmer eller -serier tilgjengelig.';
	@override String get empty => 'Ingen anime-favoritter funnet. Sjekk anime-bibliotekene dine eller merk en tittel som anime.';
	@override String get saveFailed => 'Kunne ikke lagre anime-innstillingene dine. Vennligst prøv igjen.';
}

// Path: addServer
class _Translations$addServer$nb extends Translations$addServer$en {
	_Translations$addServer$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String addMediaBrowserTitle({required Object product}) => 'Legg til ${product}-server';
	@override String get serverUrls => 'Server-URL-er';
	@override String get serverUrlsHelper => 'Flere URL-er er tillatt, atskilt med komma.';
	@override String get findServer => 'Finn server';
	@override String searchingLocalMediaBrowserServers({required Object product}) => 'Leter etter lokale ${product}-servere...';
	@override String localMediaBrowserServers({required Object product}) => 'Lagrede og nærliggende ${product}-servere';
	@override String get username => 'Brukernavn';
	@override String get password => 'Passord';
	@override String get signIn => 'Logg inn';
	@override String get change => 'Endre';
	@override String get required => 'Påkrevd';
	@override String couldNotReachServer({required Object error}) => 'Kunne ikke nå serveren: ${error}';
	@override String signInFailed({required Object error}) => 'Innlogging mislyktes: ${error}';
	@override String quickConnectFailed({required Object error}) => 'Quick Connect mislyktes: ${error}';
	@override String get addPlexTitle => 'Logg inn med Plex';
	@override String get pinExpired => 'PIN-koden utløp før innloggingen var fullført. Prøv igjen.';
	@override String failedToRegisterAccount({required Object error}) => 'Kunne ikke registrere kontoen: ${error}';
	@override String enterMediaBrowserUrlError({required Object product}) => 'Skriv inn URL-en til ${product}-serveren din';
	@override String get addConnectionTitle => 'Legg til tilkobling';
	@override String addConnectionTitleScoped({required Object name}) => 'Legg til for ${name}';
	@override String get signInWithPlexCard => 'Logg inn med Plex';
	@override String get signInWithPlexCardSubtitle => 'Autoriser denne enheten. Delte servere legges til.';
	@override String get signInWithPlexCardSubtitleScoped => 'Autoriser en Plex-konto. Hjem-brukere blir profiler.';
	@override String connectToMediaBrowserCard({required Object product}) => 'Koble til ${product}';
	@override String get connectToMediaBrowserCardSubtitle => 'Skriv inn server-URL-en, brukernavnet og passordet ditt.';
	@override String connectToMediaBrowserCardSubtitleScoped({required Object product, required Object name}) => 'Logg på ${product}-serveren din. Knyttes til ${name}.';
	@override String get borrowFromAnotherProfile => 'Lån fra en annen profil';
	@override String get borrowFromAnotherProfileSubtitle => 'Gjenbruk en annen profils tilkobling. PIN-beskyttede profiler krever PIN.';
	@override String get invalidCredentials => 'Ugyldig brukernavn eller passord';
	@override String get authResponseNotJson => 'Autentiseringssvaret var ikke gyldig JSON';
	@override String get authResponseIncomplete => 'Påloggingssvaret fra serveren var ufullstendig';
	@override String get quickConnectRejected => 'Quick Connect ble avvist av serveren';
	@override String get quickConnectNotJson => 'Quick Connect-svaret var ikke gyldig JSON';
	@override String get quickConnectMissingFields => 'Quick Connect-svaret mangler en kode eller hemmelighet';
	@override String get quickConnectPollRejected => 'Quick Connect-spørringen ble avvist av serveren';
	@override String get serverTimedOut => 'Serveren svarte ikke i tide';
	@override String get responseNotJson => 'Serversvaret var ikke gyldig JSON';
	@override String responseMissingIdentity({required Object product}) => 'Svaret mangler en ID eller et servernavn – er dette en ${product}-server?';
	@override String probeFailed({required Object error}) => 'Kunne ikke nå serveren: ${error}';
	@override String enterAtLeastOneUrl({required Object product}) => 'Angi minst én URL til en ${product}-server';
	@override String noReachableServer({required Object product}) => 'Fant ingen tilgjengelig ${product}-server';
	@override String urlsPointToDifferentServers({required Object product}) => 'Disse URL-ene peker til forskjellige ${product}-servere';
	@override String urlDoesNotMatchServer({required Object product}) => 'Denne URL-en samsvarer ikke med ${product}-serveren';
	@override String get redirectUnsupported => 'Serveren omdirigerte til en URL som ikke støttes';
	@override String redirectDifferentHost({required Object product}) => 'Serveren omdirigerte til en annen vert. Angi den endelige ${product}-URL-en direkte.';
	@override String get redirectInsecure => 'Serveren omdirigerte fra HTTPS til en usikker URL';
	@override String redirectUnsupportedEnterFinal({required Object product}) => 'Serveren omdirigerte til en URL som ikke støttes. Angi den endelige ${product}-URL-en direkte.';
}

// Path: episodeDetails
class _Translations$episodeDetails$nb extends Translations$episodeDetails$en {
	_Translations$episodeDetails$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get previous => 'Forrige episode';
	@override String get next => 'Neste episode';
}

// Path: tvEdgeMenu
class _Translations$tvEdgeMenu$nb extends Translations$tvEdgeMenu$en {
	_Translations$tvEdgeMenu$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'TV-navigering';
	@override String get top => 'Topplinje';
	@override String get both => 'Topplinje og sidemeny';
	@override String get hint => 'Trykk til venstre fra det første elementet i en rad for å åpne sidemenyen. Trykk til høyre eller Tilbake for å gå tilbake.';
	@override String get tryMenu => 'Prøv navigering';
	@override String get allLibraries => 'Alle biblioteker';
	@override String get browse => 'Bla gjennom';
	@override String get more => 'Mer';
	@override String get closeHint => 'Trykk til høyre eller Tilbake for å lukke';
}

// Path: showDetailLayout
class _Translations$showDetailLayout$nb extends Translations$showDetailLayout$en {
	_Translations$showDetailLayout$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Oppsett for seriedetaljer';
	@override String get description => 'Velg hvordan serier og episoder vises på TV.';
	@override String get compact => 'Kompakt episodeliste';
	@override String get cinematic => 'Filmaktig';
	@override String get seasons => 'Velg en sesong';
	@override String get episodes => 'Episoder';
	@override String get details => 'Detaljer';
	@override String get cast => 'Medvirkende';
	@override String get related => 'Lignende titler';
}

// Path: iconStyles
class _Translations$iconStyles$nb extends Translations$iconStyles$en {
	_Translations$iconStyles$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ikonstil';
	@override String get description => 'Velg hvordan appens kontroller ser ut. Endringene gjelder denne profilen.';
	@override String get current => 'Luroka Bold';
	@override String get lucide => 'Lucide';
	@override String get lucideDescription => 'Rene linjeikoner med Material-ikoner som reserve.';
	@override String get outline => 'Material Outline';
}

// Path: kidsUi
class _Translations$kidsUi$nb extends Translations$kidsUi$en {
	_Translations$kidsUi$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get labelMoonlight => 'Måneskinn';
	@override String get labelGalaxy => 'Galakse';
	@override String get labelRedCarpet => 'Rød løper';
	@override String get labelTreehouse => 'Trehytte';
	@override String get labelBeach => 'Strand';
	@override String get labelCastle => 'Slott';
	@override String get labelCamping => 'Camping';
	@override String get labelWinter => 'Vinter';
	@override String get labelUnderwater => 'Under vann';
	@override String get labelTapYourFavourite => 'Trykk på favoritten din';
	@override String get labelDecideLater => 'Bestem deg senere';
	@override String get labelGettingYourMovieReady => 'Klargjør filmen din …';
	@override String get labelSkipIntro => 'Hopp over introen';
	@override String get labelWatchLater => 'Se senere';
	@override String get labelSavedToWatchLater => 'Lagret i Se senere';
	@override String get labelRemovedFromWatchLater => 'Fjernet fra Se senere';
	@override String get labelCarousel => 'Karusell';
	@override String get labelBeforeBed => 'Før leggetid';
	@override String get labelNewForYou => 'Nytt for deg';
	@override String get labelLittleKids => 'Små barn';
	@override String get labelWorlds => 'Verdener';
	@override String get labelExploreWorlds => 'Utforsk verdener';
	@override String get labelCharacters => 'Karakterer';
	@override String get labelDinosaurs => 'Dinosaurer';
	@override String get labelDinos => 'Dinoer';
	@override String get labelLibraryListUnavailableCheckYourServerConnection => 'Biblioteklisten er utilgjengelig. Sjekk servertilkoblingen din.';
	@override String get labelServerLibraryListIncompleteCheckServerAvailability => 'Listen over serverbiblioteket er ufullstendig. Sjekk servertilgjengelighet.';
	@override String get labelNoLibrariesReturnedByTheConnectedServers => 'Ingen biblioteker returnert av de tilkoblede serverne.';
	@override String get labelTravel => 'Reise';
	@override String get labelWatchAgain => 'Se igjen';
	@override String get labelChooseATitle => 'Velg en tittel';
	@override String get labelAllTitles => 'Alle titler';
	@override String get labelQuickWatch => 'Korte innslag';
	@override String get labelAddedToMyFavourites => 'Lagt til i Mine favoritter';
	@override String get labelRemovedFromMyFavourites => 'Fjernet fra Mine favoritter';
	@override String get labelPickAStory => 'Velg en historie';
	@override String get labelNotTonight => 'Ikke i kveld';
	@override String get labelIdWatchIt => 'Jeg ville sett den';
	@override String get labelLoveIt => 'Elsker det!';
	@override String get labelAnything => 'Hva som helst';
	@override String get labelViewer => 'Seer';
	@override String get labelNewToUs => 'Ny for oss';
	@override String get labelFavourites => 'Favoritter';
	@override String get labelNoTakersThisTimeTryShufflingTheMovies => 'No takers this time. Prøv å blande filmene.';
	@override String get labelThisMovieIsNoLongerAvailableForEveryone => 'Denne filmen er ikke lenger tilgjengelig for alle.';
	@override String get labelOff => 'Av';
	@override String get labelShuffle => 'Bland';
	@override String get labelGuest => 'Gjest';
	@override String get labelAddSomeone => 'Legg til noen';
	@override String get labelMum => 'Mamma';
	@override String get labelDad => 'Pappa';
	@override String get labelFriend => 'Venn';
	@override String get labelEnterAName => 'Skriv inn et navn';
	@override String get labelChooseADifferentName => 'Velg et annet navn.';
	@override String get labelCancel => 'Avbryt';
	@override String get labelAdd => 'Legg til';
	@override String get labelFamilyNight => 'Familiekveld';
	@override String get labelJustMe => 'Bare meg';
	@override String get labelWatchTogether => 'Se sammen';
	@override String get labelPastNights => 'Tidligere kvelder';
	@override String get labelEveryoneVotesGuestsFollowTheChildrensViewingLimits => 'Alle stemmer. Gjestene følger barnas visningsgrenser.';
	@override String get labelContinue => 'Fortsett';
	@override String get labelFunny => 'Morsomt';
	@override String get labelMagic => 'Magi';
	@override String get labelAdventure => 'Eventyr';
	@override String get labelAnimals => 'Dyr';
	@override String get labelSleepy => 'Søvnig';
	@override String get labelAnyLength => 'Enhver lengde';
	@override String get labelUpTo30Min => 'Opptil 30 min';
	@override String get labelUpTo1Hour => 'Opptil 1 time';
	@override String get labelFullMovie => 'Full film';
	@override String get labelSkipAndSurpriseUs => 'Hopp over og overrask oss';
	@override String get labelFindMovies => 'Finn filmer';
	@override String get labelPickForUs => 'Velg for oss';
	@override String get labelAllMatchingMoviesAreAlreadyHere => 'Alle matchende filmer er allerede her.';
	@override String get labelChooseAnotherMovie => 'Velg en annen film';
	@override String get labelNoMatchesYetTryAnotherMoodOrLength => 'Ingen treff ennå. Prøv en annen stemning eller lengde.';
	@override String get labelStartVoting => 'Begynn å stemme';
	@override String get labelPickForMe => 'Velg for meg';
	@override String get labelBrowseAll => 'Bla gjennom alle';
	@override String get labelReplaceLast => 'Bytt sist';
	@override String get labelAddMovie => 'Legg til film';
	@override String get labelChooseYourMovie => 'Velg filmen din';
	@override String get label01Or2Points => '0, 1 eller 2 poeng';
	@override String get labelStillTiedARandomDrawPickedThisMovie => 'Fortsatt uavgjort! En tilfeldig trekning valgte denne filmen.';
	@override String get labelStartMovie => 'Start filmen';
	@override String get labelHideResults => 'Skjul resultater';
	@override String get labelSeeResults => 'Se resultater';
	@override String get labelVoteAgain => 'Stem igjen';
	@override String get labelMoviesYouStartHereWillAppearOnThis => 'Filmer du starter her, vises på denne hyllen.';
	@override String get labelCouldNotSaveYourCinema => 'Kunne ikke lagre kinoen din.';
	@override String get labelDidYouEnjoyIt => 'Likte du det?';
	@override String get labelLovedIt => 'Elsket det';
	@override String get labelItWasGood => 'Det var bra';
	@override String get labelNotForMe => 'Ikke for meg';
	@override String get labelCouldNotSaveYourRating => 'Kunne ikke lagre vurderingen din.';
	@override String get labelMovieNight => 'Filmkveld';
	@override String get labelWhosWatching => 'Hvem ser på?';
	@override String get labelWhatsTheMood => 'Hva er stemningen?';
	@override String get labelChooseAMoodAndALength => 'Velg en stemning og en lengde.';
	@override String get labelTonightsNominees => 'Kveldens nominerte';
	@override String get labelChooseAMovieOrBrowseAll => 'Velg en film eller bla gjennom alle.';
	@override String get labelChooseAPosterToReplaceIt => 'Velg en plakat for å erstatte den.';
	@override String get labelYourVotesArePrivate => 'Stemmene dine er private.';
	@override String get labelReady => 'Klar';
	@override String get labelItsATie => 'Det er et slips!';
	@override String get labelRateTheFinalistsAgainAnotherTieGoesTo => 'Ranger finalistene igjen. En annen uavgjort går til en tilfeldig trekning.';
	@override String get labelFinalVote => 'Endelig avstemning';
	@override String get labelStillTied => 'Fortsatt uavgjort!';
	@override String get labelLetTheWheelDecide => 'La hjulet bestemme.';
	@override String get labelTonightsMovie => 'Kveldens film';
	@override String get labelTonightsWinner => 'Kveldens vinner!';
	@override String get labelChosenByDraw => 'Valgt ved loddtrekning';
	@override String get labelChooseAMovieToRateIt => 'Velg en film for å vurdere den.';
	@override String get labelYourCinema => 'Din kino';
	@override String get labelRememberedForYourNextMovieNight => 'Huskes for din neste filmkveld.';
	@override String get labelNoIntro => 'Ingen intro';
	@override String get labelOriginal => 'Original';
	@override String get labelLagoon => 'Lagune';
	@override String get labelPeach => 'Fersken';
	@override String get labelLilac => 'Syrin';
	@override String get labelSailor => 'Sjømann';
	@override String get labelExplorer => 'Utforsker';
	@override String get labelBest => 'Best';
	@override String get labelMovies => 'Filmer';
	@override String get labelLibraryUnavailable => 'Biblioteket er utilgjengelig';
	@override String get labelNoMorePermittedEpisodesAvailable => 'Ingen flere tillatte episoder tilgjengelig';
	@override String get labelWholeSeason => 'Hele sesongen';
	@override String get labelSaveSelection => 'Lagre utvalg';
	@override String get labelCouldNotLoadEpisodesTryAgain => 'Kunne ikke laste inn episoder. Prøv igjen.';
	@override String get labelNoMoviesFitThisTripTryMoreTime => 'No movies fit this trip. Prøv mer tid eller ledig plass.';
	@override String get labelSelected => 'Valgt';
	@override String get labelDownloaded => 'Lastet ned';
	@override String get labelSmallest => 'Minste';
	@override String get labelPackForMyTrip => 'Pakk til turen';
	@override String get labelPickYourTripLengthAndFilePreferencePack => 'Velg reiselengde og filpreferanse. Pakke til turen min erstatter utvalget med filmer som passer. Kvaliteten avhenger av tilgjengelige versjoner.';
	@override String get labelSearchTitles => 'Søk etter titler';
	@override String get labelJumpToLetter => 'Gå til bokstav';
	@override String get labelAll => 'Alle';
	@override String get labelShows => 'TV-serier';
	@override String get labelNoTitlesHereYet => 'Ingen titler her ennå';
	@override String get labelCouldNotCancelDownload => 'Kunne ikke avbryte nedlastingen';
	@override String get labelShow => 'TV-serie';
	@override String get labelContinueWatching => 'Fortsett å se';
	@override String get labelShortAdventures => 'Korte eventyr';
	@override String get labelMiniMovies => 'Minifilmer';
	@override String get labelSomethingNew => 'Noe nytt';
	@override String get labelFindMoreShows => 'Finn flere serier';
	@override String get labelResume => 'Gjenoppta';
	@override String get labelPlay => 'Spill av';
	@override String get labelStartWatching => 'Begynn å se';
	@override String get labelPreviousTitle => 'Forrige tittel';
	@override String get labelNextTitle => 'Neste tittel';
	@override String get labelDetails => 'Detaljer';
	@override String get labelRemoveFavourite => 'Fjern favoritt';
	@override String get labelAddFavourite => 'Legg til favoritt';
	@override String get labelRemoveFromWatchLater => 'Fjern fra Se senere';
	@override String get labelAddToWatchLater => 'Legg til i Se senere';
	@override String get labelPlayAgain => 'Spill igjen';
	@override String get labelMoreEpisodes => 'Flere episoder';
	@override String get labelJustOneEpisode => 'Bare én episode';
	@override String get labelFinishAMovieOrEpisodeAndItWill => 'Fullfør en film eller episode, så vises den her.';
	@override String get labelYourFinishedStoriesArentAvailableRightNow => 'De ferdige historiene dine er ikke tilgjengelige akkurat nå.';
	@override String get labelChooseYourFirstStoryForThisCollection => 'Velg din første historie for denne samlingen.';
	@override String get labelNoStoriesFitThisTimeTryALonger => 'Ingen historier passer denne gangen. Try a longer choice.';
	@override String get labelPickAnotherStory => 'Velg en annen historie';
	@override String get labelAddTitles => 'Legg til titler';
	@override String get labelKidsRadio => 'Barneradio';
	@override String get labelMyFavourites => 'Mine favoritter';
	@override String get labelSomeStoriesAreUnavailable => 'Noen historier er utilgjengelige';
	@override String get labelSeeAll => 'Se alle';
	@override String get labelMyCollections => 'Mine samlinger';
	@override String get labelEditCollections => 'Rediger samlinger';
	@override String get labelPrepareForTravelParentPin => 'Forbered deg på reise · Foreldre-PIN';
	@override String get labelWaitingForAnAvailableCopy => 'Venter på et tilgjengelig eksemplar';
	@override String get labelWaitingForTheHostToPickAMovie => 'Venter på at verten skal velge en film';
	@override String get labelThemeColour => 'Tema farge';
	@override String get labelDefault => 'Standard';
	@override String get labelSaved => 'Lagret';
	@override String get labelCouldNotPlayThisTrack => 'Kunne ikke spille av dette sporet.';
	@override String get labelNoApprovedTracksAvailableRightNow => 'Ingen godkjente spor tilgjengelig akkurat nå.';
	@override String get labelSleepTimer => 'Innsovningstimer';
	@override String get labelMusicAndStoriesPickedByAParent => 'Musikk og historier valgt av en forelder';
	@override String get labelTravelMyDownloads => 'Reise • Mine nedlastinger';
	@override String get labelWaitingForAParent => 'Venter på en forelder';
	@override String get labelAskAParent => 'Spør en forelder';
	@override String get labelHomeStyle => 'Stil på startsiden';
	@override String get labelAuto => 'Automatisk';
	@override String get labelKids => 'Barn';
	@override String get labelOlderKids => 'Eldre barn';
	@override String get labelMyCompanion => 'Min følgesvenn';
	@override String get labelReadFocusedTitlesAloud => 'Les fokuserte titler høyt';
	@override String get labelHomeAvatarAccessory => 'Tilbehør til avataren';
	@override String get labelOutfit => 'Antrekk';
	@override String get labelColour => 'Farge';
	@override String get labelFamilyIntelligence => 'Familie etterretning';
	@override String get labelCheckAgeRatingsReviewTitlesAndSetContent => 'Sjekk aldersgrenser, anmeld titler og sett innholdsgrenser';
	@override String get labelSensitiveContent => 'Sensitivt innhold';
	@override String get labelHidesMatchesInEnglishDescriptionsGenresAndAdvisories => 'Skjuler treff i engelske beskrivelser, sjangere og råd. Manglende eller ufullstendige etiketter kan gå glipp av scener.';
	@override String get labelTravelDownloadAllowance => 'Godtgjørelse for nedlasting av reise';
	@override String get labelUsesReportedMediaSizesExistingDownloadsAreKept => 'Bruker rapporterte mediestørrelser. Eksisterende nedlastinger beholdes.';
	@override String get labelNoLimit => 'Ingen grense';
	@override String get labelPlayTheNextEpisodeAutomatically => 'Spill av neste episode automatisk';
	@override String get labelAlwaysOffInTheLast30MinutesBefore => 'Alltid av de siste 30 minuttene før leggetid.';
	@override String get labelOnlyStartMoviesThatFitBeforeBedtime => 'Start kun filmer som passer før leggetid';
	@override String get labelUsesTheFullRuntimeMoviesWithoutARuntime => 'Bruker hele kjøretiden. Filmer uten kjøretid trenger dette slått av.';
	@override String get labelSaturdayAndSunday => 'Lørdag og søndag';
	@override String get labelUseDailyLimit => 'Bruk daglig grense';
	@override String get labelLearningHours => 'Læretimer';
	@override String get labelOnlyTitlesMarkedByAParentInKids => 'Bare titler merket av en forelder i barneprofiler kan spilles i løpet av disse tidene. Uten noen merkede titler er avspilling blokkert.';
	@override String get labelLearningStarts => 'Læring starter';
	@override String get labelLearningEnds => 'Læringen tar slutt';
	@override String get labelLearning => 'Læring';
	@override String get labelReviewOnThisDevice => 'Gjennomgå på denne enheten';
	@override String get labelAllowOnePlaybackStart => 'Tillat én avspillingsstart';
	@override String get labelApproveThisEpisode => 'Godkjenne denne episoden';
	@override String get labelAlwaysApproveAgeAndLibraryRulesStillApply => 'Godkjenn alltid • alder og bibliotekregler gjelder fortsatt';
	@override String get labelDeny => 'Nekter';
	@override String get labelNoLibraryTitlesOnHomeOpenAMovie => 'Ingen bibliotektitler på Home. Åpne en film eller et program og velg Barneprofiler.';
	@override String get labelAParentRatingCanFillAMissingRating => 'En foreldrevurdering kan fylle en manglende vurdering. Strengere alders- og biblioteksregler gjelder fortsatt.';
	@override String get labelParentMinimumAge => 'Foreldres minstealder';
	@override String get labelNotSet => 'Ikke satt';
	@override String get labelNotAssessed => 'Ikke vurdert';
	@override String get labelBlockThisTitle => 'Blokker denne tittelen';
	@override String get labelConflictingTitleIdsCheckYourServerMatch => 'Motstridende tittel-IDer · sjekk serveren din';
	@override String get labelBlocked => 'Blokkert';
	@override String get labelFamilyGuide => 'Familieguide';
	@override String get labelMovieNightCinemaIntro => 'Movie Night kino intro';
	@override String get labelShowTheTheatreWhileTheMovieLoads => 'Vis kinoen mens filmen lastes inn.';
	@override String get labelWorldsLibraryCheck => 'Verdens biblioteksjekk';
	@override String get labelAllAvailableLibrariesLoaded => 'Alle tilgjengelige biblioteker er lastet.';
	@override String get labelCheckUsUkAndGermanCertificationsThroughTmdb => 'Sjekk amerikanske, britiske og tyske sertifiseringer gjennom TMDB og se etter innholdstips i Cinemeta-beskrivelser. Sjekker deler tittel-ID-er, ikke underordnede detaljer. Anmeldelser er lagret på denne enheten.';
	@override String get labelCheckMoviesAndShowsOnHome => 'Sjekk filmer og serier på Home';
	@override String get labelCheckThisTitle => 'Sjekk denne tittelen';
	@override String get labelOnlyVerifiedTitles => 'Bare bekreftede titler';
	@override String get labelHideUncheckedTitlesAndConflictingRatingsUntilReviewed => 'Skjul uavmerkede titler og motstridende vurderinger til de er gjennomgått. En kjent alder kreves.';
	@override String get labelContentLimits => 'Innholdsbegrensninger';
	@override String get labelMaximumIntensityAllowed => 'Maksimal intensitet tillatt';
	@override String get labelUsesYourAssessmentsAndEnglishMetadataCluesUnlabelled => 'Bruker dine vurderinger og engelsk metadata ledetråder. Umerkede scener kan gå glipp av.';
	@override String get labelNeedsReview => 'Må vurderes';
	@override String get labelCheckedTitles => 'Sjekket titler';
	@override String get labelPyjamas => 'Pysjamas';
	@override String get labelGoodnight => 'God natt';
	@override String get labelFinishThisEpisode => 'Se ferdig episoden';
	@override String get labelRemoveFromKidsRadio => 'Fjern fra Kids Radio';
	@override String get labelAddToKidsRadioRatingAndLibraryRules => 'Legg til Kids Radio • vurdering og bibliotekregler gjelder';
	@override String get labelRemoveFromAskAParent => 'Fjern fra Spør en forelder';
	@override String get labelShowTitleInAskAParent => 'Vis tittel i Spør en forelder';
	@override String get labelRemoveFromLearningHours => 'Fjern fra læringstimer';
	@override String get labelAllowDuringLearningHours => 'Tillat i læretiden';
	@override String get labelRemoveFromParentPicks => 'Fjern fra foreldrevalg';
	@override String get labelSendToParentPicks => 'Send til foreldrevalg';
	@override String get labelUnhide => 'Vis frem';
	@override String get labelHide => 'Skjul';
	@override String get labelRemoveApproval => 'Fjern godkjenning';
	@override String get labelApprove => 'Godkjenne';
	@override String get labelApproveForAllLinkedKids => 'Godkjenn for alle tilknyttede barn';
	@override String get labelParentPicks => 'Foreldre velger';
	@override String get labelSpace => 'Verdensrommet';
	@override String get labelBecauseYouLove => 'Fordi du liker…';
	@override String get labelNewAdventures => 'Nye eventyr';
	@override String get labelCosyStories => 'Koselige historier';
	@override String get labelMadeForYou => 'Laget for deg';
	@override String get labelFastFun => 'Rask og morsom';
	@override String get labelHeroes => 'Helter';
	@override String get labelFairyTales => 'Eventyr';
	@override String get labelSingAlong => 'Syng med';
	@override String get labelRobots => 'Roboter';
	@override String get labelDragons => 'Drager';
	@override String get labelMysteries => 'Mysterier';
	@override String get labelSports => 'Sport';
	@override String get labelPirates => 'Pirater';
	@override String get labelBedtime => 'Sengetid';
	@override String get labelTogether => 'Sammen';
	@override String get labelCrown => 'Krone';
	@override String get labelFlower => 'Blomst';
	@override String get labelStar => 'Stjerne';
	@override String get labelHeadphones => 'Hodetelefoner';
	@override String get labelNone => 'Ingen';
	@override String get labelFox => 'Rev';
	@override String get labelBear => 'Bjørn';
	@override String get labelOwl => 'Ugle';
	@override String get labelPanda => 'Panda';
	@override String get labelCat => 'Katt';
	@override String get labelDog => 'Hund';
	@override String get labelScaryScenes => 'Skumle scener';
	@override String get labelViolence => 'Vold';
	@override String get labelStrongLanguage => 'Sterkt språk';
	@override String get labelMatureThemes => 'Voksne temaer';
	@override String get labelFlashingLights => 'Blinkende lys';
	@override String get labelIntenseScenes => 'Intense scener';
	@override String get labelSexualContent => 'Seksuelt innhold';
	@override String get labelAlcoholAndDrugs => 'Alkohol og narkotika';
	@override String get labelMild => 'Mild';
	@override String get labelModerate => 'Moderat';
	@override String get labelStrong => 'Sterk';
	@override String get labelWatchRequest => 'Forespørsel om å se en tittel';
	@override String get labelIncludingShortEpisodes => 'Inkludert korte episoder';
	@override String get labelSpaceUnknown => 'Plass ukjent';
	@override String get labelUnrated => 'Ikke vurdert';
	@override String get labelConnectTmdbInDiscoverForCertifications => 'Koble til TMDB i Discover for sertifiseringer.';
	@override String get labelMovie => 'Film';
	@override String welcomeName({required Object name}) => 'Velkommen, ${name}';
	@override String turnName({required Object name}) => '${name} sin tur';
	@override String passName({required Object name}) => 'Pass til ${name}';
	@override String chooseDevice({required Object name}) => 'La ${name} velge';
	@override String voteDevice({required Object name}) => 'Stem på ${name}';
	@override String seatCount({required Object count}) => '${count} av 8 seter fylt';
	@override String voterCount({required Object number, required Object total}) => 'Velger ${number} av ${total}';
	@override String movieCount({required Object number, required Object total}) => '${number} av ${total}';
	@override String pointTotal({required Object score}) => '${score} poeng';
	@override String availableTime({required Object count}) => '${count} minutter tilgjengelig';
	@override String minutesShort({required Object count}) => '${count} min';
	@override String minutesLeft({required Object count}) => '${count} min igjen';
	@override String hoursShort({required Object count}) => '${count} t';
	@override String cinemaName({required Object name}) => 'Kino: ${name}';
	@override String becauseTitle({required Object name}) => 'Fordi du så på ${name}';
	@override String addCollection({required Object name}) => 'Legg til ${name}';
	@override String removeCollection({required Object name}) => 'Fjern fra ${name}';
	@override String travelTitle({required Object count}) => 'Last ned valgt (${count})';
	@override String travelQueue({required Object count}) => '${count} i kø';
	@override String travelMissing({required Object count}) => '${count} står ikke i kø. Sjekk innstillingene for tilkobling, lagring og nedlasting.';
	@override String spaceFree({required Object size}) => '${size} tilgjengelig';
	@override String spaceSelected({required Object size}) => '${size} valgt';
	@override String checkingTitles({required Object number, required Object total}) => 'Sjekker ${number} av ${total}';
	@override String checkedTitles({required Object count}) => '${count} sjekket';
	@override String failedTitles({required Object count}) => '${count} utilgjengelig';
	@override String cannotOpen({required Object name}) => 'Kunne ikke åpne ${name}.';
	@override String serverRating({required Object name}) => 'Server: ${name}';
	@override String parentRating({required Object name}) => 'Foreldre: ${name}';
	@override String contentClues({required Object name}) => 'Cinemeta ledetråder: ${name}';
	@override String titlesLoaded({required Object count}) => '${count} titler lastet';
	@override String continueShow({required Object season, required Object episode}) => 'Fortsett S${season} E${episode}';
	@override String episodeNumber({required Object episode}) => 'E${episode}';
	@override String seasonEpisode({required Object season, required Object episode}) => 'S${season} E${episode}';
	@override String get labelEmotionalDistress => 'Emosjonell nød';
	@override String get labelRooftops => 'Tak';
	@override String get labelMoonrise => 'Måneoppgang';
	@override String get labelSunlitCoast => 'Solkysten';
	@override String get labelAfterglow => 'Etterglød';
}

// Path: appIcon.names
class _Translations$appIcon$names$nb extends Translations$appIcon$names$en {
	_Translations$appIcon$names$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get midnight => 'Midnatt';
	@override String get ember => 'Glør';
	@override String get paper => 'Papir';
	@override String get oled => 'OLED';
	@override String get line => 'Linje';
	@override String get ocean => 'Ocean';
	@override String get ultraviolet => 'Ultrafiolett';
	@override String get matcha => 'Matcha';
	@override String get sunset => 'Solnedgang';
	@override String get gold => 'Gull';
	@override String get titanium => 'Titanium';
	@override String get glass => 'Glass';
	@override String get crt => 'CRT';
	@override String get vhs => 'VHS';
	@override String get synthwave => 'Synthwave';
	@override String get pixel => 'Pixel';
	@override String get neon => 'Neon';
	@override String get sticker => 'Klistremerke';
	@override String get ticket => 'Billett';
	@override String get pop => 'Pop';
	@override String get strata => 'Strata';
	@override String get facet => 'Fasett';
	@override String get tilde => 'Tilde';
}

// Path: common.ratingSource
class _Translations$common$ratingSource$nb extends Translations$common$ratingSource$en {
	_Translations$common$ratingSource$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get critic => 'Kritikere';
	@override String get audience => 'Publikum';
	@override String get imdb => 'IMDb';
	@override String get tmdb => 'TMDB';
	@override String get rottenTomatoes => 'Rotten Tomatoes';
	@override String get simkl => 'Simkl';
	@override String get mal => 'MyAnimeList';
	@override String get anilist => 'AniList';
	@override String get trakt => 'Trakt';
	@override String get rottenTomatoesCritic => 'Rotten Tomatoes-kritikere';
	@override String get rottenTomatoesAudience => 'Rotten Tomatoes-publikum';
	@override String get metacritic => 'Metacritic';
	@override String get letterboxd => 'Letterboxd';
}

// Path: common.mediaKind
class _Translations$common$mediaKind$nb extends Translations$common$mediaKind$en {
	_Translations$common$mediaKind$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get movie => 'Film';
	@override String get show => 'Serie';
	@override String get season => 'Sesong';
	@override String get episode => 'Episode';
	@override String get artist => 'Artist';
	@override String get album => 'Album';
	@override String get track => 'Spor';
	@override String get collection => 'Samling';
	@override String get playlist => 'Spilleliste';
	@override String get clip => 'Klipp';
	@override String get photo => 'Bilde';
	@override String get folder => 'Mappe';
}

// Path: supporter.errors
class _Translations$supporter$errors$nb extends Translations$supporter$errors$en {
	_Translations$supporter$errors$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get storeUnavailable => 'Kjøp er ikke tilgjengelig. Sjekk at du er logget på butikken og at kjøp er tillatt på denne enheten.';
	@override String get productNotFound => 'Supporterkjøpet er ikke tilgjengelig i butikken din akkurat nå.';
	@override String get productQueryFailed => 'Kunne ikke laste inn prisen. Sjekk tilkoblingen og prøv igjen.';
	@override String get purchaseFailed => 'Kjøpet gikk ikke igjennom. Prøv igjen.';
	@override String get restoreFailed => 'Kunne ikke nå butikken for å gjenopprette kjøpet. Prøv igjen.';
	@override String get nothingToRestore => 'Ingen supporterkjøp ble funnet for denne butikkkontoen.';
}

// Path: themeEditor.slots
class _Translations$themeEditor$slots$nb extends Translations$themeEditor$slots$en {
	_Translations$themeEditor$slots$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get bg => 'Bakgrunn';
	@override String get surface => 'Overflate';
	@override String get outline => 'Disposisjon';
	@override String get text => 'Tekst';
	@override String get textMuted => 'Sekundær tekst';
	@override String get accent => 'Aksent';
}

// Path: themeEditor.contrast
class _Translations$themeEditor$contrast$nb extends Translations$themeEditor$contrast$en {
	_Translations$themeEditor$contrast$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get textOnBg => 'Tekst på bakgrunn';
	@override String get textOnSurface => 'Tekst på overflaten';
	@override String get textMutedOnBg => 'Sekundær tekst på bakgrunn';
	@override String get textMutedOnSurface => 'Sekundærtekst på overflaten';
	@override String get accentOnBg => 'Aksent på bakgrunn';
	@override String get accentOnSurface => 'Aksent på overflaten';
	@override String get labelOnAccent => 'Knappeetikett på aksent';
}

// Path: hotkeys.actions
class _Translations$hotkeys$actions$nb extends Translations$hotkeys$actions$en {
	_Translations$hotkeys$actions$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get playPause => 'Spill av/Pause';
	@override String get volumeUp => 'Volum opp';
	@override String get volumeDown => 'Volum ned';
	@override String seekForward({required Object seconds}) => 'Spol fremover (${seconds}s)';
	@override String seekBackward({required Object seconds}) => 'Spol bakover (${seconds}s)';
	@override String get fullscreenToggle => 'Slå fullskjerm av/på';
	@override String get muteToggle => 'Slå lyddemping av/på';
	@override String get subtitleToggle => 'Slå undertekster av/på';
	@override String get audioTrackNext => 'Neste lydspor';
	@override String get subtitleTrackNext => 'Neste undertekstspor';
	@override String get chapterNext => 'Neste kapittel';
	@override String get chapterPrevious => 'Forrige kapittel';
	@override String get episodeNext => 'Neste episode';
	@override String get episodePrevious => 'Forrige episode';
	@override String get speedIncrease => 'Øk hastighet';
	@override String get speedDecrease => 'Reduser hastighet';
	@override String get speedReset => 'Tilbakestill hastighet';
	@override String get zoomIn => 'Zoom inn';
	@override String get zoomOut => 'Zoom ut';
	@override String get zoomReset => 'Tilbakestill zoom';
	@override String get subSeekNext => 'Spol til neste undertekst';
	@override String get subSeekPrev => 'Spol til forrige undertekst';
	@override String get shaderToggle => 'Slå shadere av/på';
	@override String get skipMarker => 'Hopp over intro/rulletekst';
	@override String get screenshot => 'Ta skjermbilde';
}

// Path: videoControls.pipErrors
class _Translations$videoControls$pipErrors$nb extends Translations$videoControls$pipErrors$en {
	_Translations$videoControls$pipErrors$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get androidVersion => 'Krever Android 8.0 eller nyere';
	@override String get iosVersion => 'Krever iOS 15.0 eller nyere';
	@override String get permissionDisabled => 'Bilde-i-bilde er deaktivert. Slå det på i systeminnstillinger.';
	@override String get notSupported => 'Enheten støtter ikke bilde-i-bilde-modus';
	@override String get voSwitchFailed => 'Kunne ikke bytte videoutgang for bilde-i-bilde';
	@override String get failed => 'Bilde-i-bilde kunne ikke starte';
	@override String get prepareFailed => 'Bilde-i-bilde kunne ikke forberedes';
	@override String unknown({required Object error}) => 'En feil oppstod: ${error}';
}

// Path: accountPreferences.groups
class _Translations$accountPreferences$groups$nb extends Translations$accountPreferences$groups$en {
	_Translations$accountPreferences$groups$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get audioAndSubtitles => 'Lyd og undertekster';
	@override String get libraryDisplay => 'Bibliotek';
	@override String get personalMedia => 'Personlige medier';
}

// Path: accountPreferences.subtitleModes
class _Translations$accountPreferences$subtitleModes$nb extends Translations$accountPreferences$subtitleModes$en {
	_Translations$accountPreferences$subtitleModes$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get none => 'Manuelt valgt';
	@override String get noneDescription => 'Slå aldri på undertekster av seg selv.';
	@override String get defaultMode => 'Følg sporflaggene';
	@override String get defaultModeDescription => 'Bruk standard- og tvunget-flaggene som er lagret på hvert undertekstspor.';
	@override String get always => 'Alltid aktivert';
	@override String get alwaysDescription => 'Slå på et undertekstspor på foretrukket språk når det finnes et.';
	@override String get onlyForced => 'Kun tvungne undertekster';
	@override String get onlyForcedDescription => 'Last inn bare sporene som er merket som tvungne.';
	@override String get smart => 'Vist med fremmedspråklig lyd';
	@override String get smartDescription => 'Slå på undertekster bare når lyden er på et annet språk.';
}

// Path: accountPreferences.subtitleAccessibilityOptions
class _Translations$accountPreferences$subtitleAccessibilityOptions$nb extends Translations$accountPreferences$subtitleAccessibilityOptions$en {
	_Translations$accountPreferences$subtitleAccessibilityOptions$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get preferNonSdh => 'Foretrekk ikke-SDH-undertekster';
	@override String get preferSdh => 'Foretrekk SDH-undertekster';
	@override String get onlySdh => 'Kun SDH-undertekster';
	@override String get onlyNonSdh => 'Kun ikke-SDH-undertekster';
}

// Path: accountPreferences.forcedSubtitleOptions
class _Translations$accountPreferences$forcedSubtitleOptions$nb extends Translations$accountPreferences$forcedSubtitleOptions$en {
	_Translations$accountPreferences$forcedSubtitleOptions$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get preferNonForced => 'Foretrekk ikke-tvungne undertekster';
	@override String get preferForced => 'Foretrekk tvungne undertekster';
	@override String get onlyForced => 'Kun tvungne undertekster';
	@override String get onlyNonForced => 'Kun ikke-tvungne undertekster';
}

// Path: accountPreferences.watchedIndicatorOptions
class _Translations$accountPreferences$watchedIndicatorOptions$nb extends Translations$accountPreferences$watchedIndicatorOptions$en {
	_Translations$accountPreferences$watchedIndicatorOptions$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get none => 'Aldri';
	@override String get moviesAndShows => 'Filmer og TV-serier';
	@override String get movies => 'Kun filmer';
	@override String get shows => 'Kun TV-serier';
}

// Path: accountPreferences.mediaReviewsOptions
class _Translations$accountPreferences$mediaReviewsOptions$nb extends Translations$accountPreferences$mediaReviewsOptions$en {
	_Translations$accountPreferences$mediaReviewsOptions$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get usersAndCritics => 'Brukere og kritikere';
	@override String get usersOnly => 'Kun brukere';
	@override String get criticsOnly => 'Kun kritikere';
	@override String get nobody => 'Skjult';
}

// Path: discover.person
class _Translations$discover$person$nb extends Translations$discover$person$en {
	_Translations$discover$person$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get born => 'Født';
	@override String get died => 'Døde';
	@override String get birthplace => 'Fødested';
	@override String dateWithAge({required Object date, required Object age}) => '${date} (alder ${age})';
	@override String dateWithAgeAtDeath({required Object date, required Object age}) => '${date} (alderen ${age})';
}

// Path: libraries.tabs
class _Translations$libraries$tabs$nb extends Translations$libraries$tabs$en {
	_Translations$libraries$tabs$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get recommended => 'Anbefalt';
	@override String get browse => 'Bla gjennom';
	@override String get collections => 'Samlinger';
	@override String get playlists => 'Spillelister';
}

// Path: libraries.groupings
class _Translations$libraries$groupings$nb extends Translations$libraries$groupings$en {
	_Translations$libraries$groupings$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gruppering';
	@override String get all => 'Alle';
	@override String get movies => 'Filmer';
	@override String get shows => 'TV-serier';
	@override String get seasons => 'Sesonger';
	@override String get episodes => 'Episoder';
	@override String get artists => 'Artister';
	@override String get albums => 'Album';
	@override String get tracks => 'Spor';
	@override String get folders => 'Mapper';
}

// Path: libraries.filterCategories
class _Translations$libraries$filterCategories$nb extends Translations$libraries$filterCategories$en {
	_Translations$libraries$filterCategories$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get genre => 'Sjanger';
	@override String get year => 'År';
	@override String get contentRating => 'Aldersgrense';
	@override String get tag => 'Tagg';
	@override String get unwatched => 'Usette';
	@override String get unplayed => 'Ikke avspilt';
	@override String get favorites => 'Favoritter';
	@override String get filePath => 'Filbane';
}

// Path: libraries.sortLabels
class _Translations$libraries$sortLabels$nb extends Translations$libraries$sortLabels$en {
	_Translations$libraries$sortLabels$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tittel';
	@override String get dateAdded => 'Dato lagt til';
	@override String get releaseDate => 'Utgivelsesdato';
	@override String get rating => 'Vurdering';
	@override String get communityRating => 'Fellesskapsvurdering';
	@override String get criticRating => 'Kritikervurdering';
	@override String get userRating => 'Brukervurdering';
	@override String get datePlayed => 'Avspillingsdato';
	@override String get playCount => 'Avspillinger';
	@override String get productionYear => 'Produksjonsår';
	@override String get runtime => 'Varighet';
	@override String get officialRating => 'Offisiell vurdering';
	@override String get premiereDate => 'Premieredato';
	@override String get startDate => 'Startdato';
	@override String get airTime => 'Sendetid';
	@override String get studio => 'Studio';
	@override String get random => 'Tilfeldig';
	@override String get dateShared => 'Delingsdato';
	@override String get latestEpisodeAirDate => 'Siste episodes sendedato';
	@override String get lastEpisodeDateAdded => 'Dato for sist lagt til episode';
	@override String get dateDownloaded => 'Dato lastet ned';
	@override String get size => 'Størrelse';
	@override String get library => 'Bibliotek';
}

// Path: libraries.advancedFilters
class _Translations$libraries$advancedFilters$nb extends Translations$libraries$advancedFilters$en {
	_Translations$libraries$advancedFilters$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get include => 'Inkluder';
	@override String get exclude => 'Ekskluder';
	@override String get any => 'Hvilken som helst';
	@override String get yes => 'Ja';
	@override String get no => 'Nei';
	@override String not({required Object value}) => 'Ikke ${value}';
	@override String valueCount({required Object count}) => '${count} valgt';
	@override String valueCountExcluded({required Object count}) => '${count} ekskludert';
	@override String get searchValues => 'Søk verdier';
	@override String get noValues => 'Ingen verdier';
	@override String get matchContains => 'Inneholder';
	@override String get matchNotContains => 'Inneholder ikke';
	@override String get matchIs => 'er';
	@override String get matchIsNot => 'er ikke';
	@override String get matchBeginsWith => 'Begynner med';
	@override String get matchEndsWith => 'Ender med';
	@override String get textHint => 'Skriv for å matche';
	@override String get from => 'Fra';
	@override String get to => 'Til';
	@override String range({required Object from, required Object to}) => '${from} til ${to}';
	@override String atLeast({required Object value}) => '${value} og oppover';
	@override String atMost({required Object value}) => 'Opptil ${value}';
	@override String dateLastDays({required Object count}) => 'Siste ${count} dager';
	@override String get dateLastYear => 'Det siste året';
	@override String dateOlderThanDays({required Object count}) => 'Eldre enn ${count} dager';
	@override String get dateOlderThanYear => 'Eldre enn ett år';
}

// Path: explore.rows
class _Translations$explore$rows$nb extends Translations$explore$rows$en {
	_Translations$explore$rows$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get watchlist => 'Ønskeliste';
	@override String get recommendedMovies => 'Anbefalte filmer';
	@override String get recommendedShows => 'Anbefalte serier';
	@override String get trendingMovies => 'Populære filmer nå';
	@override String get trendingShows => 'Populære serier nå';
	@override String get popularMovies => 'Populære filmer';
	@override String get popularShows => 'Populære serier';
	@override String get trendingAnime => 'Populær anime nå';
	@override String get suggestedAnime => 'Foreslått anime';
	@override String get airingAnime => 'Topp pågående anime';
	@override String get popularAnime => 'Mest populær anime';
	@override String get trending => 'Populært nå';
	@override String get comingSoon => 'Kommer snart';
	@override String get upcomingMovies => 'Kommende filmer';
	@override String get upcomingShows => 'Kommende serier';
}

// Path: explore.status
class _Translations$explore$status$nb extends Translations$explore$status$en {
	_Translations$explore$status$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get airing => 'Sendes';
	@override String get ended => 'Avsluttet';
	@override String get canceled => 'Avlyst';
	@override String get upcoming => 'Kommende';
}

// Path: explore.badge
class _Translations$explore$badge$nb extends Translations$explore$badge$en {
	_Translations$explore$badge$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String rankPopular({required Object n}) => '#${n} populær';
	@override String rankAiring({required Object n}) => '#${n} på lufta';
	@override String rankRated({required Object n}) => '#${n} vurdert';
	@override String rankTrending({required Object n}) => '#${n} populær nå';
	@override String rankSeasonal({required Object n, required Object season}) => '#${n} i ${season}';
	@override String watchingNow({required Object n}) => '${n} ser på';
	@override String get available => 'Tilgjengelig';
	@override String get partiallyAvailable => 'Delvis tilgjengelig';
	@override String get availableIn4k => '4K tilgjengelig';
	@override String get requested => 'Forespurt';
	@override String get pendingApproval => 'Venter på godkjenning';
	@override String get processing => 'Behandler';
	@override String get declined => 'Avslått';
	@override String get requestFailed => 'Forespørsel mislyktes';
	@override String get requested4k => '4K forespurt';
	@override String seasonsAvailable({required Object available, required Object total}) => '${available}/${total} sesonger';
	@override String nextEpisodeIn({required Object episode, required Object duration}) => 'Ep ${episode} om ${duration}';
	@override String nextAiringIn({required Object duration}) => 'Neste om ${duration}';
	@override String episodesShort({required Object n}) => '${n} ep.';
	@override String minutesPerEpisode({required Object n}) => '${n} min/ep';
	@override String get adult => '18+';
}

// Path: explore.stats
class _Translations$explore$stats$nb extends Translations$explore$stats$en {
	_Translations$explore$stats$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String listed({required Object n}) => '${n} oppført';
	@override String viewersDay({required Object n}) => '${n} så på i dag';
	@override String viewersWeek({required Object n}) => '${n} så på denne uken';
	@override String viewersMonth({required Object n}) => '${n} så på denne måneden';
	@override String viewersYear({required Object n}) => '${n} så på i år';
	@override String viewersAllTime({required Object n}) => '${n} seere';
	@override String planning({required Object n}) => '${n} planlegger å se';
	@override String favorited({required Object n}) => '${n} favoritter';
	@override String dropRate({required Object percent}) => '${percent} droppet den';
	@override String comments({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n,
		one: '${n} kommentar',
		other: '${n} kommentarer',
	);
	@override String votes({required Object n}) => '${n} stemmer';
	@override String watching({required Object n}) => '${n} ser på den';
	@override String completed({required Object n}) => '${n} fullførte';
	@override String onHold({required Object n}) => '${n} på pause';
	@override String dropped({required Object n}) => '${n} droppet';
}

// Path: explore.season
class _Translations$explore$season$nb extends Translations$explore$season$en {
	_Translations$explore$season$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get winter => 'Vinter';
	@override String get spring => 'Vår';
	@override String get summer => 'Sommer';
	@override String get fall => 'Høst';
	@override String withYear({required Object season, required Object year}) => '${season} ${year}';
}

// Path: explore.format
class _Translations$explore$format$nb extends Translations$explore$format$en {
	_Translations$explore$format$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get tv => 'TV';
	@override String get tvShort => 'TV-kortfilm';
	@override String get movie => 'Film';
	@override String get special => 'Spesial';
	@override String get ova => 'OVA';
	@override String get ona => 'ONA';
	@override String get music => 'Musikk';
	@override String get other => 'Annet';
}

// Path: explore.sourceMaterial
class _Translations$explore$sourceMaterial$nb extends Translations$explore$sourceMaterial$en {
	_Translations$explore$sourceMaterial$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get original => 'Original';
	@override String get manga => 'Manga';
	@override String get lightNovel => 'Light novel';
	@override String get novel => 'Roman';
	@override String get visualNovel => 'Visual novel';
	@override String get game => 'Spill';
	@override String get webComic => 'Nettserie';
	@override String get musicRelease => 'Musikk';
	@override String get otherMedia => 'Annet';
}

// Path: explore.creditRole
class _Translations$explore$creditRole$nb extends Translations$explore$creditRole$en {
	_Translations$explore$creditRole$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get actor => 'Skuespiller';
	@override String get director => 'Regissør';
	@override String get writer => 'Forfatter';
	@override String get producer => 'Produsent';
	@override String get creator => 'Skaper';
	@override String get composer => 'Komponist';
}

// Path: explore.relation
class _Translations$explore$relation$nb extends Translations$explore$relation$en {
	_Translations$explore$relation$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get prequel => 'Prequel';
	@override String get sequel => 'Sequel';
	@override String get sideStory => 'Bihistorie';
	@override String get spinOff => 'Spin-off';
	@override String get alternativeVersion => 'Alternativ versjon';
	@override String get summary => 'Sammendrag';
	@override String get parentStory => 'Hovedhistorie';
	@override String get adaptation => 'Adaptasjon';
	@override String get other => 'Relatert';
}

// Path: explore.detail
class _Translations$explore$detail$nb extends Translations$explore$detail$en {
	_Translations$explore$detail$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get originalTitle => 'Originaltittel';
	@override String get alsoKnownAs => 'Også kjent som';
	@override String get studios => 'Studioer';
	@override String get country => 'Land';
	@override String get language => 'Språk';
	@override String get released => 'Utgitt';
	@override String get physicalRelease => 'På disk';
	@override String get ended => 'Avsluttet';
	@override String addedOn({required Object date}) => 'Lagt til ${date}';
	@override String get yourRating => 'Din vurdering';
	@override String get budget => 'Budsjett';
	@override String get revenue => 'Billettinntekter';
	@override String get contentAdvisory => 'Aldersveiledning';
	@override String get tags => 'Tagger';
	@override String get revealSpoilerTags => 'Vis spoilertagger';
	@override String get links => 'Lenker';
	@override String get watchOn => 'Se på';
	@override String get watchTrailer => 'Se trailer';
	@override String openOn({required Object site}) => 'Åpne på ${site}';
	@override String get crew => 'Mannskap';
	@override String get ratings => 'Vurderinger';
	@override String get schedule => 'Sendeskjema';
	@override String recommendedByUsers({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n,
		one: 'Anbefalt av ${n} bruker',
		other: 'Anbefalt av ${n} brukere',
	);
	@override String recommendedBy({required Object who}) => 'Anbefalt av ${who}';
	@override String favoritedBy({required Object who}) => 'Favorisert av ${who}';
	@override String unairedEpisodes({required Object n}) => '${n} har ikke blitt sendt ennå';
	@override String recommendedByPercent({required Object percent}) => 'Anbefalt av ${percent} av seerne';
	@override String get relatedTitles => 'Relaterte titler';
	@override String get background => 'Bakgrunn';
}

// Path: liveTv.recordSettings
class _Translations$liveTv$recordSettings$nb extends Translations$liveTv$recordSettings$en {
	_Translations$liveTv$recordSettings$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get startEarly => 'Start tidligere (sekunder)';
	@override String get endLate => 'Slutt senere (sekunder)';
	@override String get newOnly => 'Bare nye episoder';
	@override String get anyChannel => 'Ta opp på alle kanaler';
	@override String get anyTime => 'Ta opp når som helst';
	@override String get skipInLibrary => 'Hopp over episoder som allerede finnes i biblioteket';
	@override String get keepUpTo => 'Episoder som skal beholdes';
	@override String get keepUpToHint => '0 beholder alle episoder';
}

// Path: music.discography
class _Translations$music$discography$nb extends Translations$music$discography$en {
	_Translations$music$discography$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get singlesAndEps => 'Singler og EP-er';
	@override String get live => 'Live';
	@override String get compilations => 'Samlealbum';
}

// Path: watchTogether.notices
class _Translations$watchTogether$notices$nb extends Translations$watchTogether$notices$en {
	_Translations$watchTogether$notices$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String pressedPlay({required Object name}) => '${name} trykket på play';
	@override String get playbackStarted => 'Avspillingen startet';
	@override String paused({required Object name}) => '${name} satte avspillingen på pause';
	@override String get playbackPaused => 'Avspillingen er satt på pause';
	@override String jumpedTo({required Object name, required Object position}) => '${name} hoppet til ${position}';
	@override String roomJumpedTo({required Object position}) => 'Hoppet til ${position}';
	@override String changedSpeed({required Object name, required Object speed}) => '${name} satte hastigheten til ${speed}';
	@override String speedChanged({required Object speed}) => 'Hastighet satt til ${speed}';
	@override String startedMedia({required Object name, required Object title}) => '${name} startet ${title}';
	@override String mediaStarted({required Object title}) => 'Spiller nå ${title}';
	@override String stoppedMedia({required Object name}) => '${name} stoppet videoen';
	@override String get mediaStopped => 'Videoen stoppet';
	@override String waitingFor({required Object name}) => 'Venter på ${name}...';
	@override String get waitingForSomeone => 'Venter på at noen skal ta igjen...';
	@override String get finished => 'Ferdig';
	@override String hostChangedTo({required Object name}) => '${name} er nå verten';
	@override String get youAreNowHost => 'Du er nå verten';
	@override String joined({required Object name}) => '${name} ble med';
	@override String left({required Object name}) => '${name} forlot';
	@override String get controlRefused => 'Bare verten kan kontrollere avspillingen';
	@override String get searchFailed => 'Noen servere kunne ikke søkes etter rommets video';
	@override String get playBlocked => 'Trykk på play for å starte';
	@override String get shareFailed => 'Kunne ikke dele denne videoen med rommet';
	@override String get notShared => 'Nedlastede videoer deles ikke med rommet';
	@override String get openFailed => 'Kunne ikke åpne rommets video';
}

// Path: watchTogether.ended
class _Translations$watchTogether$ended$nb extends Translations$watchTogether$ended$en {
	_Translations$watchTogether$ended$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get ended => 'Verten avsluttet rommet';
	@override String get kicked => 'Du ble fjernet fra rommet';
	@override String get expired => 'Rommet gikk ut på dato';
	@override String get replaced => 'Du ble med i dette rommet på en annen enhet';
	@override String get lost => 'Mistet forbindelsen til rommet';
}

// Path: watchTogether.errors
class _Translations$watchTogether$errors$nb extends Translations$watchTogether$errors$en {
	_Translations$watchTogether$errors$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get invalidCode => 'Det er ikke en romkode. Koder har 6 bokstaver og sifre, uten 0, 1, I, L eller O.';
	@override String get roomNotFound => 'Ingen rom har den koden. Det kan ha tatt slutt.';
	@override String get roomFull => 'Det rommet er fullt.';
	@override String get roomLocked => 'Verten låste det rommet.';
	@override String get relayFull => 'Watch Together er opptatt akkurat nå. Prøv igjen senere.';
	@override String get unreachable => 'Kunne ikke nå Watch Together-reléet. Sjekk tilkoblingen din.';
	@override String get rateLimited => 'For mange forsøk. Vent et øyeblikk og prøv igjen.';
	@override String get clientBlocked => 'Denne versjonen av Luroka kan ikke bruke reléet. Oppdater appen.';
	@override String get forbidden => 'Bare verten kan gjøre det.';
	@override String get notInRoom => 'Du er ikke i et rom.';
	@override String get alreadyInRoom => 'Du er allerede i et rom.';
	@override String get resumeFailed => 'Kunne ikke bli med i rommet igjen.';
	@override String get unsupported => 'Reléet støtter ikke dette.';
	@override String get generic => 'Noe gikk galt. Prøv igjen.';
}

// Path: downloads.backgroundWarning
class _Translations$downloads$backgroundWarning$nb extends Translations$downloads$backgroundWarning$en {
	_Translations$downloads$backgroundWarning$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get bannerBlocked => 'Nedlastinger stopper når du forlater appen';
	@override String get bannerDegraded => 'Bakgrunnsnedlastinger kan være begrenset';
	@override String get bannerAction => 'Detaljer';
	@override String get sheetTitle => 'Bakgrunnsnedlastinger er blokkert';
	@override String get sheetTitleDegraded => 'Bakgrunnsnedlastinger kan være begrenset';
	@override String get sheetIntro => 'Android hindrer Luroka i å laste ned pålitelig i bakgrunnen.';
	@override String get sheetIntroDegraded => 'Enheten din begrenser når Luroka kan laste ned i bakgrunnen.';
	@override String get reasonBackgroundRestricted => 'Bakgrunnsbruken til Luroka er begrenset. Sett batteribruk eller bakgrunnsbruk til «Ubegrenset».';
	@override String get reasonStandbyRestricted => 'Android har satt Luroka i begrenset hvilemodus. Sett batteribruken til «Ubegrenset».';
	@override String get reasonDownloadChannelBlocked => 'Varsler om nedlastinger er slått av, så fremdrift og kontroller kan være utilgjengelige.';
	@override String get reasonNotificationsDisabled => 'Varsler er slått av. På Android 13 eller nyere kreves de for lange bakgrunnsnedlastinger.';
	@override String get reasonDataSaver => 'Datasparing er slått på og blokkerer bakgrunnsnedlastinger via mobildata. Nedlastinger skal fortsatt fungere på Wi-Fi.';
	@override String get reasonOemUnknown => 'Nedlastinger har stoppet gjentatte ganger mens Luroka var i bakgrunnen. Sjekk innstillingene for batteribruk eller bakgrunnsbruk for Luroka.';
	@override String get openSettings => 'Åpne innstillinger';
	@override String get stillNotWorking => 'Enhetsspesifikk hjelp';
	@override String get stillNotWorkingDescription => 'Se fremgangsmåten for enheten din, eller send en logg fra Innstillinger › Vis logger hvis problemet vedvarer.';
	@override String get dialogTitle => 'Nedlastinger blir kanskje ikke fullført';
	@override String get dialogDownloadAnyway => 'Last ned likevel';
	@override String get dialogFixFirst => 'Løs dette først';
	@override String get statusTile => 'Bakgrunnsnedlastinger';
	@override String get statusOk => 'Kan kjøre i bakgrunnen';
	@override String get statusBlocked => 'Blokkert av systeminnstillinger';
	@override String get statusDegraded => 'Begrenset av systeminnstillinger';
	@override String get statusUnknown => 'Ikke sjekket ennå';
	@override String get settingsUnavailable => 'Kunne ikke åpne systeminnstillingene på denne enheten';
	@override String get linkUnavailable => 'Kunne ikke åpne dontkillmyapp.com på denne enheten';
}

// Path: downloads.groupings
class _Translations$downloads$groupings$nb extends Translations$downloads$groupings$en {
	_Translations$downloads$groupings$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get library => 'Bibliotek';
	@override String get collections => 'Samlinger';
}

// Path: companionRemote.session
class _Translations$companionRemote$session$nb extends Translations$companionRemote$session$en {
	_Translations$companionRemote$session$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get startingServer => 'Starter fjernserver...';
	@override String get hostAddress => 'Vertsadresse';
	@override String get connected => 'Tilkoblet';
	@override String get serverRunning => 'Fjernserver aktiv';
	@override String get serverStopped => 'Fjernserver stoppet';
	@override String get serverRunningDescription => 'Mobilenheter på nettverket ditt kan koble til denne appen';
	@override String get serverStoppedDescription => 'Start serveren for å la mobilenheter koble til';
	@override String get usePhoneToControl => 'Bruk mobilenheten din til å styre denne appen';
	@override String get startServer => 'Start server';
	@override String get stopServer => 'Stopp server';
	@override String get minimize => 'Minimer';
	@override String get manualAddressHint => 'Manuell tilkoblingsadresse:';
}

// Path: companionRemote.pairing
class _Translations$companionRemote$pairing$nb extends Translations$companionRemote$pairing$en {
	_Translations$companionRemote$pairing$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get discoveryDescription => 'Luroka-enheter med samme Plex-konto vises her';
	@override String get hostAddressHint => '192.168.1.100:48632';
	@override String get connecting => 'Kobler til...';
	@override String get searchingForDevices => 'Søker etter enheter...';
	@override String get noDevicesFound => 'Ingen enheter funnet på nettverket ditt';
	@override String get noDevicesHint => 'Åpne Luroka på datamaskinen, og bruk samme Wi-Fi';
	@override String get availableDevices => 'Tilgjengelige enheter';
	@override String get manualConnection => 'Manuell tilkobling';
	@override String get cryptoInitFailed => 'Kunne ikke starte sikker tilkobling. Logg inn på Plex først.';
	@override String get validationHostRequired => 'Vennligst oppgi vertsadresse';
	@override String get validationHostFormat => 'Format må være IP:port (f.eks. 192.168.1.100:48632)';
	@override String get connectionTimedOut => 'Tilkoblingen fikk tidsavbrudd. Bruk samme nettverk på begge enheter.';
	@override String get sessionNotFound => 'Enhet ikke funnet. Sørg for at Luroka kjører på verten.';
	@override String get authFailed => 'Autentisering mislyktes. Begge enheter må bruke samme Plex-konto.';
	@override String failedToConnect({required Object error}) => 'Kunne ikke koble til: ${error}';
}

// Path: companionRemote.remote
class _Translations$companionRemote$remote$nb extends Translations$companionRemote$remote$en {
	_Translations$companionRemote$remote$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get disconnectConfirm => 'Vil du koble fra fjernøkten?';
	@override String get reconnecting => 'Kobler til på nytt...';
	@override String attemptOf({required Object current}) => 'Forsøk ${current} av 5';
	@override String get retryNow => 'Prøv nå';
	@override String get tabRemote => 'Fjernkontroll';
	@override String get tabPlay => 'Spill av';
	@override String get tabMore => 'Mer';
	@override String get menu => 'Meny';
	@override String get tabNavigation => 'Fanenavigering';
	@override String get tabDiscover => 'Oppdag';
	@override String get tabLibraries => 'Biblioteker';
	@override String get tabSearch => 'Søk';
	@override String get tabDownloads => 'Nedlastinger';
	@override String get tabSettings => 'Innstillinger';
	@override String get previous => 'Forrige';
	@override String get playPause => 'Spill av/Pause';
	@override String get next => 'Neste';
	@override String get seekBack => 'Spol tilbake';
	@override String get stop => 'Stopp';
	@override String get seekForward => 'Spol fremover';
	@override String get volume => 'Volum';
	@override String get volumeDown => 'Ned';
	@override String get volumeUp => 'Opp';
	@override String get fullscreen => 'Fullskjerm';
	@override String get subtitles => 'Undertekster';
	@override String get audio => 'Lyd';
	@override String get searchHint => 'Søk på datamaskinen...';
}

// Path: companionRemote.errors
class _Translations$companionRemote$errors$nb extends Translations$companionRemote$errors$en {
	_Translations$companionRemote$errors$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get noNetworkInterface => 'Fant ingen nettverksgrensesnitt';
	@override String get authenticationFailed => 'Autentisering mislyktes';
	@override String serverStartFailed({required Object error}) => 'Kunne ikke starte fjernserveren: ${error}';
	@override String commandFailed({required Object error}) => 'Kunne ikke sende fjernkommando: ${error}';
	@override String get joinTimedOut => 'Tidsavbrudd ved tilkobling til økt';
	@override String get failedToConnectAnyAddress => 'Kunne ikke koble til noen adresse';
	@override String connectionLostAfterAttempts({required Object attempts}) => 'Tilkobling mistet etter ${attempts} forsøk';
	@override String get connectionLost => 'Tilkobling mistet';
}

// Path: services.names
class _Translations$services$names$nb extends Translations$services$names$en {
	_Translations$services$names$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get mal => 'MyAnimeList';
	@override String get anilist => 'AniList';
	@override String get simkl => 'Simkl';
	@override String get seerr => 'Seerr';
	@override String get mdblist => 'MDBList';
}

// Path: services.simklReconnect
class _Translations$services$simklReconnect$nb extends Translations$services$simklReconnect$en {
	_Translations$services$simklReconnect$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Koble til Simkl igjen';
	@override String get subtitle => 'Simkl trekker tilbake påloggingsmetoden denne tilkoblingen bruker. Å koble til igjen åpner simkl.com for å godkjenne Luroka — Luroka ser aldri passordet ditt. Seerloggen din forblir på Simkl.';
}

// Path: services.deviceCode
class _Translations$services$deviceCode$nb extends Translations$services$deviceCode$en {
	_Translations$services$deviceCode$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String title({required Object service}) => 'Aktiver Luroka på ${service}';
	@override String get instructions => 'Skann QR-koden, eller gå til adressen nedenfor og skriv inn denne koden:';
	@override String openToActivate({required Object service}) => 'Åpne ${service} for å aktivere';
	@override String get copyCode => 'Kopier aktiveringskode';
	@override String get waitingForAuthorization => 'Venter på godkjenning…';
	@override String get codeCopied => 'Kode kopiert';
}

// Path: services.oauthProxy
class _Translations$services$oauthProxy$nb extends Translations$services$oauthProxy$en {
	_Translations$services$oauthProxy$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String title({required Object service}) => 'Logg inn på ${service}';
	@override String get body => 'Skann denne QR-koden eller åpne URL-en på en enhet.';
	@override String openToSignIn({required Object service}) => 'Åpne ${service} for å logge inn';
}

// Path: services.pendingAuth
class _Translations$services$pendingAuth$nb extends Translations$services$pendingAuth$en {
	_Translations$services$pendingAuth$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get copyUrl => 'Kopier URL for pålogging';
	@override String get urlCopied => 'URL kopiert';
}

// Path: services.libraryFilter
class _Translations$services$libraryFilter$nb extends Translations$services$libraryFilter$en {
	_Translations$services$libraryFilter$nb._(TranslationsNb root) : this._root = root, super.internal(root);

	final TranslationsNb _root; // ignore: unused_field

	// Translations
	@override String get title => 'Biblioteksfilter';
	@override String get subtitleAllSyncing => 'Synkroniserer alle biblioteker';
	@override String get subtitleNoneSyncing => 'Ingenting synkroniseres';
	@override String subtitleBlocked({required Object count}) => '${count} blokkert';
	@override String subtitleAllowed({required Object count}) => '${count} tillatt';
	@override String get mode => 'Filtermodus';
	@override String get modeBlacklist => 'Blokkeringsliste';
	@override String get modeWhitelist => 'Tillatelsesliste';
	@override String get modeHintBlacklist => 'Synkroniser alle biblioteker bortsett fra dem du markerer nedenfor.';
	@override String get modeHintWhitelist => 'Synkroniser kun bibliotekene du markerer nedenfor.';
	@override String get libraries => 'Biblioteker';
	@override String get noLibraries => 'Ingen biblioteker tilgjengelige';
}

/// The flat map containing all translations for locale <nb>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsNb {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'tonight.title' => 'Hva skal vi se i kveld?',
			'tonight.shortcut' => 'Opptil tre filmer du ikke har sett, fra bibliotekene dine.',
			'tonight.length' => 'Tilgjengelig tid',
			'tonight.anyLength' => 'Alle lengder',
			'tonight.minutes' => ({required Object value}) => '${value} min',
			'tonight.upTo' => ({required Object value}) => 'Opptil ${value}',
			'tonight.genres' => 'Sjangre',
			'tonight.anyGenre' => 'Alle sjangre',
			'tonight.matchAnyGenre' => 'En film trenger bare å passe til én av de valgte sjangrene.',
			'tonight.noGenres' => 'De valgte bibliotekene har ingen sjangre oppført.',
			'tonight.genreFailed' => 'Kunne ikke laste inn sjangre. Lukk menyen og prøv igjen.',
			'tonight.animation' => 'Animasjon',
			'tonight.includeAnimation' => 'Med animasjonsfilm',
			'tonight.noAnimation' => 'Uten animasjonsfilm',
			'tonight.animationOnly' => 'Kun animasjonsfilm',
			'tonight.shortlist' => 'Kveldens utvalg',
			'tonight.more' => 'Vis tre til',
			'tonight.newSample' => 'Se etter flere',
			'tonight.noMore' => 'Ingen flere treff',
			'tonight.noMatches' => 'Ingen usette filmer passer. Bytt sjangre eller velg mer tid.',
			'tonight.noSampleMatches' => 'Ingen treff i dette utvalget. Endre filtrene eller søk igjen.',
			'tonight.unavailable' => 'Disse forslagene er ikke lenger tilgjengelige for denne profilen.',
			'tonight.timeToSpare' => ({required Object duration}) => '${duration} til overs',
			'tonight.details' => 'Detaljer',
			'tonight.swap' => 'Bytt ut denne filmen',
			'mobileLibrary.pickerSubtitle' => 'Velg en samling å utforske',
			'mobileLibrary.searchLibraries' => 'Søk i biblioteker',
			'mobileLibrary.noLibraries' => 'Ingen samsvarende biblioteker',
			'mobileLibrary.ascending' => 'Stigende',
			'mobileLibrary.descending' => 'Synkende',
			'mobileLibrary.sort' => 'Sorter',
			'mobileLibrary.unwatchedCount' => ({required Object count}) => '${count} usette episoder',
			'mobileLibrary.latestEpisode' => 'Siste episode',
			'profileStartup.autoLogin' => 'Åpne den sist brukte profilen',
			'profileStartup.autoLoginHint' => 'Åpne den siste profilen automatisk når den ikke krever en PIN.',
			'profileStartup.allowKidsExit' => 'Tillat å forlate barneprofilen uten foreldre-PIN',
			'profileStartup.allowKidsExitHint' => 'Barnet kan bytte til en annen profil uten foreldre-PIN. Profil-PIN gjelder fortsatt.',
			'profileStartup.chooseKidsConnection' => 'Velg en annen konto eller server',
			'profileStartup.chooseKidsConnectionHint' => 'Etter å ha lagret, koble til en egen konto eller velg en tilkobling fra en annen profil.',
			'subtitleUpload.fromPhone' => 'Send SRT fra telefonen (QR)',
			'subtitleUpload.deviceHint' => 'For Emby lagres undertekster bare på denne enheten.',
			'subtitleUpload.deviceSaved' => 'Underteksten er lagret på denne enheten. Åpne videoen på nytt og velg den under Undertekster.',
			'subtitleUpload.phoneFile' => 'Velg en SRT-fil (maks. 5 MB).',
			'subtitleUpload.phoneReceived' => 'TV-en har mottatt filen. Se resultatet på TV-en.',
			'subtitleUpload.phoneFailed' => 'Kunne ikke sende. Sjekk filen, Wi-Fi-tilkoblingen og QR-koden på TV-en.',
			'subtitleUpload.chooseFile' => 'Last opp undertekstfil',
			'subtitleUpload.language' => ({required Object name}) => 'Language: ${name}',
			'subtitleUpload.localFile' => 'Choose file',
			'subtitleUpload.qrInstructions' => 'Scan with your phone’s camera. Keep both devices on the same local network and choose an .srt file up to 5 MB.',
			'subtitleUpload.qrExpired' => 'This QR code has expired. Get a new code to try again.',
			'subtitleUpload.qrNetworkError' => 'Couldn’t open a transfer on this network. Check your TV’s connection and try again.',
			'subtitleUpload.newQrCode' => 'Get a new code',
			'subtitleUpload.applied' => 'Subtitle uploaded and selected.',
			'subtitleUpload.notApplied' => 'Subtitle uploaded, but couldn’t activate it yet. Check Subtitles after the server refreshes.',
			'subtitleUpload.hint' => 'Fra denne enheten: SRT, ASS, SSA eller VTT, opptil 5 MB.',
			'subtitleUpload.success' => 'Undertekst lastet opp til serveren. Det vises når serveren oppdaterer elementet.',
			'subtitleUpload.failed' => 'Kunne ikke laste opp underteksten. Sjekk fil- og servertillatelsene.',
			'personSpotlight.inYourLibraries' => 'i bibliotekene dine',
			'personSpotlight.libraryTitles' => ({required Object n}) => 'I bibliotekene dine · ${n} titler',
			'personSpotlight.readBiography' => 'Les biografi',
			'personSpotlight.newestFirst' => 'Nyeste først',
			'personSpotlight.oldestFirst' => 'Eldste først',
			'personSpotlight.titleAscending' => 'Tittel A–Å',
			'personSpotlight.sortTitles' => 'Sorter filmografi',
			'personSpotlight.unwatchedEpisodes' => ({required Object n}) => '${n} usette episoder',
			'personSpotlight.copies' => ({required Object n}) => '${n} bibliotekkopier',
			'personSpotlight.versions' => ({required Object n}) => '${n} filversjoner',
			'personSpotlight.retryTitles' => 'Kunne ikke laste inn alle titlene. Prøv på nytt',
			'detailExtras.onlineVideos' => 'Tilhengere og ekstrautstyr',
			'detailExtras.reviews' => 'Anmeldelser',
			'detailExtras.readReview' => 'Les hele anmeldelsen',
			'detailExtras.directedBy' => ({required Object name}) => 'Mer regissert av ${name}',
			'detailExtras.startingPlayback' => 'Starter avspilling…',
			'detailExtras.switchingPlayer' => 'Bytter avspiller…',
			'detailExtras.exitTrailer' => 'Er du sikker på at du vil avslutte traileren?',
			'detailExtras.tryingAlternate' => 'Prøver en annen video…',
			'detailExtras.previewUnavailable' => 'Denne forhåndsvisningen kunne ikke spilles av. Du kan åpne den i den originale appen i stedet.',
			'detailExtras.openExternally' => 'Åpne den originale videoen',
			'favoriteAvailability.availableCount' => ({required Object count}) => '${count} favoritter er nå tilgjengelige',
			'favoriteAvailability.viewFavorites' => 'Vis favoritter',
			'favoriteAvailability.available' => 'Denne favoritten er nå tilgjengelig i de valgte bibliotekene.',
			'favoriteAvailability.newEpisodes' => ({required Object count}) => 'Nye tilgjengelige episoder: ${count}',
			'mobileUi.readMore' => 'Les mer',
			'mobileUi.readLess' => 'Vis mindre',
			'mobileUi.playbackTools' => 'Avspillingsalternativer',
			'mobileUi.streamingQuality' => 'Streaming kvalitet',
			'mobileUi.fileVersions' => 'Filversjoner',
			'mobileUi.qualityAndVersions' => 'Strømmekvalitet og filversjoner',
			'mobileUi.hidePlaybackTools' => 'Skjul avspillingsverktøy',
			'mobileUi.remaining' => ({required Object time}) => '${time} venstre',
			'mobileUi.endsAt' => ({required Object time}) => 'Slutter ved ${time}',
			'mobileUi.collection' => 'Samlingen din',
			'mobileUi.nowPlaying' => 'SPILLER NÅ',
			'mobileUi.popularLibrary' => 'Populært i biblioteket ditt',
			'mobileUi.weeklyLibrary' => 'Populært i biblioteket ditt denne uken',
			'family.title' => 'Profiler og familie',
			'family.yourPeople' => 'Folket ditt',
			'family.manageHint' => 'Administrer personer, barnas sikkerhet og seeraktivitet på denne enheten.',
			'family.people' => 'Folk',
			'family.peopleCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n, one: '${n} person', other: '${n} mennesker', ), 
			'family.kidsCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n, one: '${n} barn', other: '${n} barn', ), 
			'family.you' => 'Du',
			'family.adult' => 'Voksen',
			'family.child' => 'Barn',
			'family.adultTeen' => 'Voksen eller tenåring',
			'family.adultHint' => 'Deres egen profil, valgfri profil PIN og deres egne servertilkoblinger.',
			'family.childHint' => 'Aldersgrenser, trygge biblioteker og et barnevennlig utseende. En foreldre-PIN beskytter disse innstillingene.',
			'family.upToAge' => ({required Object age}) => 'Opp til alder ${age}',
			'family.allAges' => 'Alle aldre',
			'family.switchProfile' => 'Bytt profil',
			'family.switchHint' => 'Velg hvem som ser på. Å administrere en person bytter ikke profil.',
			'family.addPerson' => 'Legg til person',
			'family.addChild' => 'Legg til barn',
			'family.addHint' => 'Opprett en voksen-, tenårings- eller barneprofil på denne enheten.',
			'family.emptyPeople' => 'Gjør plass til alle som ser på med deg.',
			'family.emptyKids' => 'Ingen barneprofiler ennå. Legg til et barn for å velge aldersgrenser og trygge biblioteker.',
			'family.safety' => 'Barn og sikkerhet',
			'family.safetyHint' => 'Foreldre-PIN, barneprofiler og aldersgrenser.',
			'family.protection' => 'Beskyttelse',
			'family.kidsProfiles' => 'Barneprofiler',
			'family.backupHistory' => 'Sikkerhetskopiering og historikk',
			'family.parentPinOn' => 'Foreldre-PIN er aktivert',
			'family.profilePin' => 'Profil-PIN',
			'family.confirmParentPin' => 'Bekreft foreldre-PIN',
			'family.parentPinOff' => 'Foreldre-PIN er ikke angitt',
			'family.missingPin' => 'Legg til en foreldre-PIN for å beskytte disse innstillingene.',
			'family.hideScope' => 'Skjul barnas aktivitet fra Fortsett å se i denne Luroka-profilen. Dette endrer ikke delt serverovervåkingslogg.',
			'family.localScope' => 'Barneprofiler og begrensninger lagres på denne enheten. Profiler som bruker samme serverkonto deler fortsatt kontoens overvåkingsfremgang.',
			'family.clearHistoryConfirm' => 'Vil du tillate at titler som er sett av barn vises i Fortsett å se igjen? Barneprofiler, restriksjoner, seertidsstatistikk og servervisningshistorikk vil bli oppbevart.',
			'family.editRestrictions' => 'Rediger begrensninger for barn',
			'family.activity' => 'Viser aktivitet',
			'family.namedActivity' => ({required Object name}) => '${name}s visningsaktivitet',
			'family.thisProfile' => 'Denne profilen',
			'family.activityScope' => 'Avspillingstid registrert av Luroka på denne enheten for den aktive profilen. Dette er statistikk, ikke visningsgrenser eller fullstendig serverhistorikk.',
			'family.activityUnavailable' => 'Visningsaktivitet er ikke tilgjengelig for denne profilen ennå.',
			'family.finished' => 'Ferdig',
			'posterDetails.showThemeMusic' => 'Spill temamusikk',
			'posterDetails.showThemeMusicDescription' => 'Spill av en film eller et programs tema mens detaljsiden er åpen, når den er tilgjengelig på serveren.',
			'posterDetails.catalogEpisodeInfo' => 'Vis antall episoder og kjøretid på katalogkort',
			'posterDetails.catalogEpisodeInfoDescription' => 'Vis antall episoder og gjennomsnittlig varighet på Oppdag-plakater.',
			'posterDetails.title' => 'Plakatdetaljer',
			'posterDetails.description' => 'Vis tittelen, året og IMDb-vurderingen under plakater på tvers av Studio, Search, Oppdag og Libraries. Manglende IMDb-rangeringer forblir skjult. Slå av for plakater kun for kunstverk.',
			'libraryPolish.compactTvNavigation' => 'Kompakt biblioteknavigasjon',
			'libraryPolish.compactTvNavigationDescription' => 'Vis bibliotekseksjoner og bla gjennom alternativer i en uttrekkbar meny, slik at det blir mer plass til plakater.',
			'libraryPolish.openLibraryMenu' => 'Åpne bibliotekmenyen',
			'libraryPolish.posterDetails' => 'Plakatdetaljer',
			'libraryPolish.showPosterDetails' => 'Vis plakatdetaljer · navn, år og IMDb',
			'libraryPolish.hidePosterDetails' => 'Skjul plakatdetaljer',
			'libraryPolish.overview' => 'Oversikt',
			'libraryPolish.refreshing' => 'Oppdaterer biblioteket …',
			'libraryPolish.serverCollections' => 'Alle samlinger på denne serveren',
			'libraryPolish.serverPlaylists' => 'Alle videospillelister på denne serveren',
			'libraryPolish.libraryCollections' => 'Samlinger i dette biblioteket',
			'libraryPolish.searchCollections' => 'Søk i samlinger',
			'libraryPolish.searchPlaylists' => 'Søk i spillelister',
			'libraryPolish.searchHint' => 'Søk etter navn',
			'libraryPolish.titleAscending' => 'Tittel A–Å',
			'libraryPolish.titleDescending' => 'Tittel Z–A',
			'libraryPolish.clearFilters' => 'Tøm filtre',
			'libraryPolish.playlistEmptyTitle' => 'Dine filmkvelder, i din rekkefølge',
			'libraryPolish.playlistEmptyHint' => 'Åpne en tittels Mer-meny og velg Legg til i spilleliste for å lage din første spilleliste.',
			'libraryPolish.noMatches' => 'Ingen samsvarende navn',
			'libraryPolish.indexing' => 'Søker i hele katalogen...',
			'showSchedule.today' => 'I dag',
			'showSchedule.tomorrow' => 'I morgen',
			'showSchedule.latestUpcoming' => 'Siste og kommende',
			'showSchedule.latestEpisode' => 'Siste episode',
			'showSchedule.upcoming' => 'Kommende',
			'showSchedule.inLibrary' => 'I biblioteket ditt',
			'showSchedule.notInLibrary' => 'Ikke på biblioteket ditt',
			'showSchedule.notYetAired' => 'Ikke sendt ennå',
			'showSchedule.episode' => ({required Object number}) => 'Episode ${number}',
			'showSchedule.caughtUp' => 'Dere er alle fanget opp',
			'showSchedule.finished' => 'Du har fullført denne serien',
			'showSchedule.nextAirs' => ({required Object date}) => 'Neste episode sendes ${date}',
			'showSchedule.watchBeginning' => 'Se fra begynnelsen',
			'showSchedule.replay' => 'Replay',
			'showSchedule.playNext' => 'Spill neste',
			'awardsCatalog.awards' => 'Priser',
			'awardsCatalog.customize' => 'Tilpass',
			'awardsCatalog.chooseShelves' => 'Tilpass Oppdag',
			'awardsCatalog.shelvesDescription' => 'Velg radene du vil ha på Oppdag. Prisrader viser vinnere fra bibliotekene dine. Valgene dine lagres for denne profilen.',
			'awardsCatalog.restoreShelves' => 'Gjenopprett standardinnstillinger',
			'awardsCatalog.charts' => 'IMDb-diagrammer',
			'awardsCatalog.generalShelves' => 'Populær og trending',
			'awardsCatalog.saveShelvesFailed' => 'Kunne ikke lagre Oppdag-valgene dine. Vennligst prøv igjen.',
			'awardsCatalog.comedyActress' => 'Hovedrolleinnehaver · Komedie',
			'awardsCatalog.leadDramaActor' => 'Hovedrolleinnehaver · Drama',
			'awardsCatalog.leadDramaActress' => 'Hovedrolleinnehaver · Drama',
			'awardsCatalog.comedySupportingActor' => 'Birolle · Komedie',
			'awardsCatalog.comedySupportingActress' => 'Birolle · Komedie',
			'awardsCatalog.leadingPerformance' => 'Sølvbjørn · Beste ledende ytelse',
			'awardsCatalog.globesComedySeries' => 'Beste TV-serie · Musikal eller komedie',
			'awardsCatalog.limitedSupportingActor' => 'Birolle · Begrenset serie eller film',
			'awardsCatalog.limitedSupportingActress' => 'Birolle · Begrenset serie eller film',
			'awardsCatalog.berlinDocumentary' => 'Berlinale dokumentarpris',
			'awardsCatalog.title' => 'Priser og festivaler',
			'awardsCatalog.chooseCategory' => 'Velg en priskategori',
			'awardsCatalog.winners' => 'Vinnere',
			'awardsCatalog.nominees' => 'Nominerte',
			'awardsCatalog.releaseDecade' => 'Utgivelses tiår',
			'awardsCatalog.allYears' => 'Alle år',
			'awardsCatalog.loading' => 'Laster inn pristitler …',
			'awardsCatalog.matching' => 'Finner disse titlene i bibliotekene dine …',
			'awardsCatalog.unavailable' => 'Prisdata er ikke tilgjengelig akkurat nå. Prøv igjen.',
			'awardsCatalog.empty' => 'Ingen samsvarende titler i de synlige bibliotekene dine for denne kategorien.',
			'awardsCatalog.coverage' => 'Medlemskap kommer fra Wikidata og kan være ufullstendig. Skuespiller- og regissørkategorier viser filmene eller showene de ble premiert for. År refererer til tittelutgivelsen, ikke seremonien.',
			'awardsCatalog.picture' => 'Beste bilde',
			'awardsCatalog.film' => 'Beste film',
			'awardsCatalog.international' => 'Beste internasjonale funksjon',
			'awardsCatalog.internationalFilm' => 'Beste internasjonale film',
			'awardsCatalog.nonEnglishFilm' => 'Beste film ikke på engelsk',
			'awardsCatalog.animated' => 'Beste animerte funksjon',
			'awardsCatalog.animatedFilm' => 'Beste animasjonsfilm',
			'awardsCatalog.documentary' => 'Beste dokumentarfilm',
			'awardsCatalog.director' => 'Beste regissør',
			'awardsCatalog.actor' => 'Beste skuespiller',
			'awardsCatalog.actress' => 'Beste skuespillerinne',
			'awardsCatalog.supportingActor' => 'Beste mannlige birolle',
			'awardsCatalog.supportingActress' => 'Beste kvinnelige birolle',
			'awardsCatalog.originalScreenplay' => 'Beste originale manus',
			'awardsCatalog.adaptedScreenplay' => 'Beste tilpassede manus',
			'awardsCatalog.screenplay' => 'Beste manus',
			'awardsCatalog.cinematography' => 'Beste kinematografi',
			'awardsCatalog.editing' => 'Beste redigering',
			'awardsCatalog.score' => 'Beste originale partitur',
			'awardsCatalog.song' => 'Beste originale sang',
			'awardsCatalog.sound' => 'Beste lyd',
			'awardsCatalog.effects' => 'Beste visuelle effekter',
			'awardsCatalog.productionDesign' => 'Beste produksjonsdesign',
			'awardsCatalog.costume' => 'Beste kostymedesign',
			'awardsCatalog.makeup' => 'Beste sminke og hårstyling',
			'awardsCatalog.dramaSeries' => 'Enestående dramaserie',
			'awardsCatalog.comedySeries' => 'Fremragende komedieserie',
			'awardsCatalog.limitedSeries' => 'Enestående begrenset serie',
			'awardsCatalog.animatedProgram' => 'Enestående animert program',
			'awardsCatalog.comedyActor' => 'Hovedrolleinnehaver · Komedie',
			'awardsCatalog.limitedActor' => 'Hovedrolleinnehaver · Begrenset serie eller film',
			'awardsCatalog.limitedActress' => 'Hovedrolleinnehaver · Begrenset serie eller film',
			'awardsCatalog.limitedDirecting' => 'Regi · Begrenset serie eller film',
			'awardsCatalog.britishFilm' => 'Beste britiske film',
			'awardsCatalog.goldenBear' => 'Gullbjørn',
			'awardsCatalog.grandJury' => 'Den store juryens pris',
			'awardsCatalog.jury' => 'Juryens pris',
			'awardsCatalog.teddy' => 'Teddy Award',
			'awardsCatalog.goldenLion' => 'Gullløve',
			'awardsCatalog.volpiActor' => 'Volpi Cup · Beste skuespiller',
			'awardsCatalog.volpiActress' => 'Volpi Cup · Beste skuespillerinne',
			'awardsCatalog.queerLion' => 'Queer Lion',
			'awardsCatalog.dramaFilm' => 'Beste film · Drama',
			'awardsCatalog.comedyFilm' => 'Beste film · Musikal eller komedie',
			'awardsCatalog.dramaActor' => 'Beste skuespiller · Drama',
			'awardsCatalog.dramaActress' => 'Beste skuespillerinne · Drama',
			'awardsCatalog.usDramatic' => 'Grand Jury-prisen for amerikansk drama',
			'awardsCatalog.documentaryJury' => 'Dokumentar Grand Jury Prize',
			'awardsCatalog.worldCinema' => 'Grand Jury-prisen for verdensfilm',
			'awardsCatalog.dramaticAudience' => 'Publikumsprisen for amerikansk drama',
			'awardsCatalog.usDirecting' => 'USAs regipris',
			'awardsCatalog.peopleChoice' => 'People\'s Choice Award',
			'awardsCatalog.canadianFilm' => 'Beste kanadiske film',
			'awardsCatalog.firstFeature' => 'Beste første funksjon',
			'awardsCatalog.cassavetes' => 'John Cassavetes-prisen',
			'awardsCatalog.scienceFiction' => 'Beste science fiction-film',
			'awardsCatalog.fantasy' => 'Beste fantasyfilm',
			'awardsCatalog.horror' => 'Beste skrekkfilm',
			'awardsCatalog.action' => 'Beste action- eller eventyrfilm',
			'awardsCatalog.thriller' => 'Beste thrillerfilm',
			'searchDiscovery.suggestions' => 'Noe å se på',
			'searchDiscovery.collections' => 'Priser og samlinger',
			'searchDiscovery.collectionsHint' => 'Prisvinnere og kuraterte diagrammer fra bibliotekene dine',
			'searchDiscovery.all' => 'Alle funn',
			'searchDiscovery.awards' => 'Priser og hitlister',
			'lurokaPlayerDesign.seeking' => 'Søk forhåndsvisning',
			'lurokaPlayerDesign.keepWatching' => 'Fortsett å se',
			'lurokaPlayerDesign.upNext' => 'Neste',
			'lurokaPlayerDesign.playingIn' => ({required Object seconds}) => 'Spiller i ${seconds} s',
			'lurokaWorkspace.everyday' => 'Hver dag',
			'lurokaWorkspace.homeDiscovery' => 'Hjem og oppdagelse',
			'lurokaWorkspace.librariesAccounts' => 'Biblioteker og kontoer',
			'lurokaWorkspace.profilesFamily' => 'Profiler og familie',
			'lurokaWorkspace.thisDevice' => 'Denne enheten',
			'lurokaWorkspace.thisProfile' => 'Denne profilen',
			'lurokaWorkspace.searchSettings' => 'Søkeinnstillinger',
			'lurokaWorkspace.savedAutomatically' => 'Endringer lagres automatisk. Everyday og Advanced endrer bare hvilke kontroller som vises.',
			'lurokaWorkspace.audioSubtitles' => 'Lyd og undertekster',
			'lurokaWorkspace.audioDescription' => 'Lydeffekt, volum og undertekstutseende. Foretrukne språk angis per serverkonto ved hjelp av kontopreferanser når du er tilkoblet.',
			'lurokaWorkspace.pictureSound' => 'Bilde og lyd',
			'lurokaWorkspace.pictureDescription' => 'Tilpasning av bildefrekvens, oppløsning, HDR og Dolby Vision-innstilling for denne enheten.',
			'lurokaWorkspace.engineDescription' => 'Spillermotor, dekoding, tilpasset konfigurasjon og avanserte avspillingsregler.',
			'lurokaWorkspace.networkStreaming' => 'Nettverk og strømming',
			'lurokaWorkspace.networkDescription' => 'Strømmekvalitet, kodek-preferanser for direkte avspilling og båndbreddevalg.',
			'lurokaWorkspace.homeOptions' => 'Hjem alternativer',
			'lurokaWorkspace.refreshHome' => 'Oppdater Hjem og populær nå',
			'lurokaWorkspace.customizeHome' => 'Tilpass Hjem',
			'lurokaWorkspace.spotlight' => 'Hjemme spotlight',
			'lurokaWorkspace.rotateSpotlight' => 'Roter fremhevede titler automatisk',
			'lurokaWorkspace.rotateDescription' => 'Roter mens Hjem er inaktiv. Interaksjon stopper rotasjon; bla gjennom hyller, åpne en side eller forlate appen stopper den fullstendig.',
			'lurokaWorkspace.rotationInterval' => 'Tid mellom fremhevede titler',
			'mobileFixes.connectionRecoveryHint' => 'Server utilgjengelig? Administrer kontoene dine eller koble til en annen server.',
			'downloadsRedesign.shelfSize' => 'Varer per hylle',
			'downloadsRedesign.shelfSizeHint' => 'Vis 16, 32 eller 48 elementer i Fortsett å se og anbefalingshyllene. Servere kan returnere færre tilgjengelige titler.',
			'downloadsRedesign.subtitle' => 'Dine favoritter, klare for reisen.',
			'downloadsRedesign.transfers' => 'Overføringer',
			'downloadsRedesign.ready' => 'Klar offline',
			'downloadsRedesign.active' => 'Laster ned',
			'downloadsRedesign.waiting' => 'Venter',
			'downloadsRedesign.downloaded' => 'Lastet ned',
			'downloadsRedesign.speed' => 'Nedlastingshastighet',
			'downloadsRedesign.notificationProgress' => '{progress} · {networkSpeed} · {timeRemaining} gjenstår',
			'kidsShelf.quietScenery' => 'Rolig nattlandskap',
			'kidsShelf.movieShelf' => 'Filmtid',
			'kidsShelf.showShelf' => 'TV-serier',
			'kidsShelf.aurora' => 'Aurora',
			'kidsShelf.marquee' => 'Marquee',
			'kidsShelf.electric' => 'Elektrisk',
			'kidsShelf.midnight' => 'Midnatt',
			'kidsShelf.yourShelf' => 'Din filmhylle',
			'kidsShelf.all' => 'Alt',
			'kidsShelf.pickSomething' => 'Hva vil du se?',
			'kidsShelf.atmosphere' => 'Stemning på hjemskjermen',
			'kidsShelf.atmosphereHint' => 'Velg fargene på barnas hjemskjerm. Trehytta forblir den samme.',
			'kidsShelf.sunshine' => 'Solskinn',
			'kidsShelf.berry' => 'Bær',
			'kidsShelf.mint' => 'Mynte',
			'kidsShelf.sky' => 'Himmel',
			'kidsShelf.atmospherePreview' => 'Forhåndsvisning av hjemskjermen',
			'kidsHome.everything' => 'For deg',
			'kidsHome.keepWatching' => 'Fortsett å se',
			'kidsHome.emptyFilter' => 'Ingenting her ennå. Prøv for deg, eller be den voksne om å legge til noe du liker.',
			'tvSettingsV2.watchingAppearance' => 'Avspilling og utseende',
			'tvSettingsV2.accountsSystem' => 'Kontoer og system',
			'tvSettingsV2.audioHint' => 'Foretrukket lydspråk, lydutgang og volum',
			'tvSettingsV2.backupHint' => 'Opprett eller gjenopprett en kryptert sikkerhetskopi',
			'tvSettingsV2.downloadsHint' => 'Lagring og nedlastingsinnstillinger',
			'tvSettingsV2.moreThemes' => 'Flere temaer og egendefinerte farger',
			'tvSettingsV2.moreThemesHint' => 'Åpne alle tilgjengelige forhåndsinnstillinger og tilpassede temaalternativer.',
			'tvSettingsV2.previewLive' => 'Live forhåndsvisning',
			'tvSettingsV2.previewIllustration' => 'Eksempel på forhåndsvisning',
			'tvSettingsV2.previewShelfCount' => ({required Object count}) => 'Opptil ${count} varer per hylle',
			'tvSettingsV2.simple' => 'Enkelt',
			'tvSettingsV2.homeNavigation' => 'Hjem og navigasjon',
			'tvSettingsV2.libraryCards' => 'Bibliotek og kort',
			'tvSettingsV2.accountsLibraries' => 'Kontoer og biblioteker',
			'tvSettingsV2.profilesFamily' => 'Profiler og familie',
			'tvSettingsV2.aboutSupport' => 'Om og støtte',
			'tvSettingsV2.playback' => 'Avspilling',
			'tvSettingsV2.homeHint' => 'Velg hva som skal vises på Hjem og i navigasjon.',
			'tvSettingsV2.libraryHint' => 'Juster plakatstørrelser, etiketter og overvåkede indikatorer.',
			'tvSettingsV2.advancedPlayback' => 'Spillermotor og streaming',
			'tvSettingsV2.advancedPlaybackHint' => 'Spiller, videoutgang, streaming og avanserte avspillingsvalg.',
			'tvSettingsV2.advancedTools' => 'Diagnostikk og sikkerhetskopier',
			'tvSettingsV2.advancedToolsHint' => 'Logger, feilsøking, sikkerhetskopiering og tilbakestilling av innstillinger.',
			'tvSettingsV2.themePreview' => 'Forhåndsvisning av tema',
			'tvSettingsV2.libraryPreview' => 'Forhåndsvisning av biblioteket',
			'tvSettingsV2.homePreview' => 'Hjem forhåndsvisning',
			'tvSettingsV2.homePreviewStyle' => 'Forhåndsvisningsstil på hjemskjermen',
			'tvSettingsV2.subtitlePreview' => 'Forhåndsvisning av undertekst',
			'tvSettingsV2.subtitleSample' => 'Dine undertekster vil se slik ut.',
			'tvSettingsV2.previewPlaceholder' => 'Kunstverket ditt vises her',
			'tvSettingsV2.posterSize' => 'Plakatstørrelse',
			'tvSettingsV2.serverRecommendations' => 'Hjemanbefalinger fra serveren din',
			'tvSettingsV2.tvLayout' => 'Bruk TV-layout',
			'tvSettingsV2.hardwareDecode' => 'Bruk maskinvarevideodekoding',
			'tvSettingsV2.serverNames' => 'Vis servernavn på Hjem-rader',
			'tvSettingsV2.settingsSaved' => 'Endringer lagres automatisk.',
			'tvSettingsV2.morePlayback' => 'Avansert avspilling',
			'tvSettingsV2.screenDisplay' => 'Bilde og lyd',
			'tvSettingsV2.engine' => 'Spillermotor',
			'tvSettingsV2.network' => 'Streaming og nettverk',
			'tvSettingsV2.performance' => 'Ytelse',
			'tvSettingsV2.simpleAudio' => 'Språk og undertekst utseende',
			'settingsRedesign.themeEffects' => 'Tema og effekter',
			'settingsRedesign.libraryLayout' => 'Bibliotekets layout',
			'settingsRedesign.posterInformation' => 'Plakatinformasjon',
			'settingsRedesign.libraryBehavior' => 'Bibliotekatferd',
			'settingsRedesign.appearanceHint' => 'Tilpass utseendet, oppsettet og oppførselen til Luroka.',
			'settingsRedesign.livePreview' => 'Live forhåndsvisning',
			'settingsRedesign.previewHint' => 'Se hvordan biblioteket ditt vil se ut med gjeldende innstillinger.',
			'settingsRedesign.showLiveTv' => 'Vis direktesendt TV',
			'settingsRedesign.showLiveTvHint' => 'Vis Live TV i navigasjon når en tilkoblet server støtter det. Dette endrer ikke serveren din.',
			'settingsRedesign.aboutTagline' => 'Mediene dine. Din plass.',
			'settingsRedesign.aboutDescription' => 'Luroka samler bibliotekene dine Plex, Jellyfin og Emby i en kinospiller for telefoner, TV-er og stasjonære datamaskiner.',
			'settingsRedesign.aboutFeatures' => 'Bla gjennom bibliotekene dine, gjenoppta filmer og serier, tilpass profiler, nyt nedlastinger og se sammen. Direktesendt TV er tilgjengelig med en kompatibel server.',
			'settingsRedesign.services' => 'Koble sammen din verden',
			'settingsRedesign.updateSource' => 'Oppdater kilden',
			'settingsRedesign.updateSourceHint' => 'HTTPS-adressen til Luroka-utgivelsesfeeden. Din distributør kan forhåndskonfigurere dette i appen.',
			'settingsRedesign.updateNotConfigured' => 'Automatiske oppdateringer er ikke konfigurert for denne versjonen.',
			'settingsRedesign.downloadInstall' => 'Last ned og installer',
			'settingsRedesign.installUpdate' => 'Installer oppdatering',
			'settingsRedesign.downloading' => 'Laster ned oppdatering …',
			'settingsRedesign.downloadFailed' => 'Kunne ikke laste ned eller bekrefte oppdateringen. Vennligst prøv igjen.',
			'settingsRedesign.installPermission' => 'Tillat Luroka å installere oppdateringer i Android-innstillingene, gå deretter tilbake og velg Installer oppdatering.',
			'settingsRedesign.updateReady' => 'Last ned bekreftet. Klar til å installere.',
			'settingsRedesign.releaseNotes' => 'Utgivelsesnotater',
			'settingsRedesign.invalidFeed' => 'Skriv inn en gyldig HTTPS-oppdateringsfeedadresse.',
			'onboarding.privateQr' => 'Privat QR-kode for Luroka',
			'onboarding.serverType' => 'Servertype',
			'onboarding.signInAndSend' => 'Logg inn og send',
			'onboarding.connectionSent' => 'Tilkobling sendt. Fullfør oppsettet på TV-en.',
			'onboarding.usePhoneServer' => 'Bruk en server fra denne telefonen',
			'onboarding.tvSession' => 'Skriv inn passordet ditt for å opprette en egen TV-økt.',
			'onboarding.chooseLibraries' => 'Velg biblioteker',
			'onboarding.deferAll' => 'Hvis du velger senere, vises alle tilgjengelige biblioteker som ikke er skjult.',
			'onboarding.deferSelection' => 'Hvis du velger senere, legges ikke nye biblioteker automatisk til i det lagrede utvalget.',
			'onboarding.scanHint' => 'Skann en QR-kode med Luroka på telefonen.',
			'onboarding.nearbyHint' => ({required Object product}) => 'Søk etter ${product}-servere på nettverket ditt.',
			'onboarding.manualHint' => 'Skriv inn en URL eller IP-adresse.',
			'onboarding.displaySound' => 'Skjerm og lyd',
			'onboarding.sideMenu' => 'Vis sidemeny',
			'onboarding.progress' => ({required Object step, required Object total}) => 'Trinn ${step} av ${total}',
			'onboarding.restoreBackup' => 'Gjenopprett sikkerhetskopi',
			'onboarding.method' => 'Hvordan vil du koble til?',
			'onboarding.nearby' => 'Finn en lokal server',
			'onboarding.noNearby' => 'Ingen servere funnet i nærheten.',
			'onboarding.removeServer' => 'Fjern server',
			'onboarding.removeTitle' => 'Fjerne server?',
			'onboarding.removeMessage' => ({required Object server, required Object profile}) => 'Fjerne ${server} fra ${profile}? Profilens nedlastinger fra denne serveren kan også bli fjernet. Andre profiler beholder tilgangen.',
			'onboarding.newServer' => 'Nylig tilkoblet',
			'onboarding.connectStep' => '01 · Koble til',
			'onboarding.connectTitle' => 'Velkommen til Luroka',
			'onboarding.connectHint' => 'Velg en medieserver for å komme i gang.',
			'onboarding.serverAddressHint' => 'Skriv inn serveradressen din, eller velg en server som finnes på nettverket ditt.',
			'onboarding.serverSignInHint' => 'Bruk serverbrukernavn og passord for å koble til bibliotekene dine.',
			'onboarding.serverAddressTitle' => 'Serveradresse',
			'onboarding.serverAccountTitle' => 'Serverkontoen din',
			'onboarding.plexHomeTitle' => 'Velg din Plex hjemmebruker',
			'onboarding.plexHomeHint' => 'Velg Plex-brukeren hvis biblioteker du vil bruke. Du konfigurerer Luroka-profilen din neste gang.',
			'onboarding.chooseService' => 'Velg din tjeneste',
			'onboarding.profileStep' => '02 · Din profil',
			'onboarding.profileTitle' => 'Opprett profilen din',
			'onboarding.profileHint' => 'Velg et navn og en avatar for Luroka-profilen din. Din tilkoblede konto forblir den samme.',
			'onboarding.readyStep' => '03 · Klar til å se',
			'onboarding.readyTitle' => 'Litt mer du.',
			'onboarding.readyHint' => 'Samle tjenestene dine eller gi plass til noen andre. Du kan alltid gjøre dette senere.',
			'onboarding.addService' => 'Koble til en annen tjeneste',
			'onboarding.editProfile' => 'Rediger navn og avatar',
			'onboarding.connected' => 'Tilkoblet og klar',
			'onboarding.backToProfile' => 'Tilbake til profilen din',
			'onboarding.showOtherPlexHome' => 'Vis andre Plex Home-medlemmer',
			'onboarding.showOtherPlexHomeHint' => 'Av som standard. Dine Luroka-profiler og Plex-hjemmemedlemmer du har brukt forblir synlige. Slå på for å velge noen andre.',
			'household.title' => 'Din Luroka-husstand',
			'household.welcome' => 'Gjør Luroka til din',
			'household.welcomeHint' => 'Din første konto er koblet til. Tilpass profilen din eller legg til noen andre før du begynner å se.',
			'household.profiles' => 'Profiler & husholdning',
			'household.manageHint' => 'Legg til personer, bytt bilder og administrer tilkoblingene til hver profil.',
			'household.addProfile' => 'Legg til Luroka-profil',
			'household.addHint' => 'Hver person kan koble til sin egen Plex, Emby eller Jellyfin pålogging. Bare tilkoblinger som er lagt til profilen deres, vises for dem.',
			'household.sharedHint' => 'Gjenbruk av en annen profils tilkobling deler serverbrukerens overvåkede status og avspillingsfremgang. Velg en egen pålogging for uavhengig visningshistorikk.',
			'household.personalise' => 'Tilpass profilen',
			'household.changePicture' => 'Bytt profilbilde',
			'household.pictureHint' => 'Velg en Luroka-avatar eller et bilde. Dette endrer bare bildet på denne enheten; serverkontoen din er uberørt.',
			'household.serverPicture' => 'Bruk serverbilde/initialer',
			'household.choosePhoto' => 'Velg et bilde',
			'household.photoHint' => 'JPEG, PNG eller et annet støttet bilde, opptil 10 MB. Bilder endres størrelse og lagres på denne enheten.',
			'household.pictureSaved' => 'Profilbildet er oppdatert',
			'household.pictureFailed' => 'Kunne ikke oppdatere profilbildet. Prøv et støttet bilde på opptil 10 MB.',
			'household.saveFailed' => 'Kunne ikke lagre profilinnstillingene. Vennligst prøv igjen.',
			'household.startWatching' => 'Begynn å se',
			'household.manageProfiles' => 'Administrer eller bytt profiler',
			'household.addLater' => 'Du kan legge til flere personer senere i Innstillinger → Profiler og husholdning.',
			'household.connectionRequired' => 'Legg til en servertilkobling for å fullføre konfigureringen av denne profilen.',
			'household.mountain' => 'Fjell',
			'household.orbit' => 'Utforsker',
			'household.waves' => 'Ocean',
			'household.blossom' => 'Blossom',
			'household.lightning' => 'Lyn',
			'household.moon' => 'Måne',
			'household.avatarGallery' => 'Velg en avatar',
			'household.avatarIllustrationHint' => 'Originale illustrerte portretter, barn og dyrevenner',
			'household.avatarPortraitSunrise' => 'Soloppgang portrett',
			'household.avatarPortraitMeadow' => 'Eng-portrett',
			'household.avatarPortraitBerry' => 'Bærportrett',
			'household.avatarPortraitGolden' => 'Gyldent portrett',
			'household.avatarPortraitIndigo' => 'Indigo portrett',
			'household.avatarPortraitOcean' => 'Havportrett',
			'household.avatarKidArtist' => 'Liten kunstner',
			'household.avatarKidSkater' => 'Lille skøyteløper',
			'household.avatarCat' => 'Nysgjerrig katt',
			'household.avatarDog' => 'Glad hund',
			'household.avatarPanda' => 'Panda',
			'household.avatarOwl' => 'Ugle',
			'household.avatarFox' => 'Fox',
			'household.avatarDinosaur' => 'Dinosaur',
			'household.avatarRobot' => 'Robot',
			'detailComposition.startOver' => 'Start på nytt',
			'detailComposition.seriesCast' => 'Seriebesetning',
			'detailComposition.streamingQuality' => 'Strømmekvalitet...',
			'detailComposition.trailer' => 'Trailer',
			'detailComposition.manageMedia' => 'Administrer media...',
			'detailComposition.playbackOptions' => 'Avspillingsalternativer...',
			'detailComposition.moreActions' => 'Flere handlinger',
			'detailComposition.watched' => 'Så på',
			'detailComposition.unwatched' => 'Usett',
			'detailComposition.endsAt' => ({required Object time}) => 'Slutter ved ${time}',
			'detailComposition.automatic' => 'Automatisk',
			'detailComposition.usePreferences' => 'Bruk avspillingspreferansene dine',
			'detailComposition.mediaInformation' => 'Medieinformasjon',
			'detailComposition.fullFileInformation' => 'Full filinformasjon',
			'detailComposition.castAndCrew' => 'Medvirkende',
			'kids.serverAccount' => 'Server og konto',
			'kids.serverAccountHint' => 'Velg hvor denne profilen skal hente filmer og serier fra.',
			'kids.useCurrentAccount' => 'Bruk min nåværende konto',
			'kids.currentAccountHint' => 'Visningsfremdriften kan deles med profilen din.',
			'kids.differentAccountHint' => 'Logg inn eller velg en lagret tilkobling i neste trinn.',
			'kids.continueToConnection' => 'Fortsett til tilkobling',
			'kids.createProfile' => 'Opprett profil',
			'kids.manageConnections' => 'Administrer tilkoblinger',
			'kids.approvedOnly' => 'Bare godkjente titler',
			'kids.approvedOnlyHint' => 'Åpne en film eller serie og velg Mer → Godkjenn for barn. Regler for alder og biblioteker gjelder fortsatt. Nye listerader godkjennes ikke automatisk.',
			'kids.approvedTitles' => 'Godkjente titler',
			'kids.approveForKids' => 'Godkjenn for barn',
			'kids.watchAgain' => 'Se igjen',
			_ => null,
		} ?? switch (path) {
			'kids.myFavorites' => 'Mine favoritter',
			'kids.newEpisodesOfMyShows' => 'Nye episoder av seriene mine',
			'kids.parentList' => 'MDBList valgt av foreldre',
			'kids.parentListHint' => 'Velg en liste til barnas startside. Bare titler som er tillatt for denne profilen, vises.',
			'kids.allLibrariesHint' => 'Nye film- og seriebiblioteker blir også inkludert. Slå av dette for å velge bestemte biblioteker.',
			'kids.appearanceSection' => 'Utseende',
			'kids.disableParentPin' => 'Slå av foreldre-PIN',
			'kids.disableParentPinConfirm' => 'Slå av foreldre-PIN for alle barneprofiler? Barn kan bytte til ubeskyttede profiler og omgå skjermtidsgrenser. Profil-PIN-koder gjelder fortsatt.',
			'kids.discardAction' => 'Forkast endringer',
			'kids.discardMessage' => 'Endringene dine er ikke lagret.',
			'kids.discardTitle' => 'Forkaste endringer?',
			'kids.editorTitle' => 'Innstillinger for barneprofil',
			'kids.libraryCount' => ({required Object count}) => 'Valgte biblioteker: ${count}',
			'kids.moreSection' => 'Mer',
			'kids.pinChoice' => 'Bruk en foreldre-PIN',
			'kids.pinChoiceHint' => 'Anbefalt. Uten foreldre-PIN kan barn bytte til ubeskyttede profiler og endre barneinnstillinger. Skjermtidsgrenser kan omgås ved å bytte profil.',
			'kids.pinDifference' => 'En foreldre-PIN beskytter barneinnstillinger. En profil-PIN beskytter én profil. Om foreldre-PIN kreves for å forlate barneprofilen, bestemmes separat.',
			'kids.pinDisabledWarning' => 'Uten foreldre-PIN kan barn forlate barneprofilen og åpne ubeskyttede profiler. Skjermtidsgrenser kan omgås ved å bytte profil. Individuelle profil-PIN-koder gjelder fortsatt.',
			'kids.profileSection' => 'Profil',
			'kids.timeLimitNoPinHint' => 'Bytt profil for å administrere skjermtid. Uten foreldre-PIN kan alle bytte til en ubeskyttet profil.',
			'kids.watchSection' => 'Hva de kan se',
			'kids.timeLimits' => 'Skjermtidsbegrensninger',
			'kids.dailyWatchLimit' => 'Daglig seertid',
			'kids.dailyWatchLimitHint' => 'Begrenser videoavspilling på denne enheten hver dag.',
			'kids.noTimeLimit' => 'Ingen grense',
			'kids.minutesLimit' => ({required Object minutes}) => '${minutes} minutter',
			'kids.bedtime' => 'Sengetid',
			'kids.bedtimeHint' => 'En foreldres PIN-kode kreves for å bruke denne profilen i dette tidsrommet.',
			'kids.bedtimeStart' => 'Sengetiden starter',
			'kids.bedtimeEnd' => 'Sengetiden slutter',
			'kids.timeLimitReached' => 'Visningstiden er over for i dag',
			'kids.bedtimeReached' => 'Det er sengetid',
			'kids.timeLimitParentHint' => 'Be en forelder om å skrive inn PIN for å fortsette denne økten.',
			'kids.parentUnlock' => 'Lås opp foreldre',
			'kids.backupProfile' => 'Sikkerhetskopier barneprofilen',
			'kids.backupExplain' => 'Sikkerhetskopier denne profilens lagrede navn, karakter, begrensninger, utseende og lokale visningsekskluderinger. Foreldre-PIN-er, serverpålogginger, nedlastinger og serveravspillingsfremgang er ikke inkludert.',
			'kids.saveBackupFile' => 'Lagre sikkerhetskopifilen',
			'kids.copyBackup' => 'Kopier sikkerhetskopitekst',
			'kids.backupSaved' => ({required Object path}) => 'Sikkerhetskopiering av barneprofilen er lagret i ${path}',
			'kids.backupCopied' => 'Sikkerhetskopiering av barneprofilen er kopiert',
			'kids.backupFailed' => 'Kunne ikke lagre sikkerhetskopi av barneprofilen. Vennligst prøv igjen.',
			'kids.restoreProfile' => 'Gjenopprett barneprofilen',
			'kids.chooseBackupFile' => 'Velg sikkerhetskopifil',
			'kids.pasteBackup' => 'Lim inn sikkerhetskopitekst',
			'kids.backupText' => 'Barneprofil backup JSON',
			'kids.pasteFromClipboard' => 'Lim inn fra utklippstavlen',
			'kids.restoreReview' => 'Se gjennom disse gjenopprettede innstillingene, og deretter Lagre for å opprette en ny barneprofil ved å bruke dine nåværende servertilkoblinger. Eksisterende profiler overskrives ikke. Bibliotekvalg og visningsekskluderinger samsvarer bare med de samme server-/bibliotek-ID-ene.',
			'kids.restoreInvalid' => 'Dette er ikke en gyldig støttet sikkerhetskopi av barneprofiler. Velg en Luroka barneprofil JSON-sikkerhetskopi.',
			'kids.deleteProfile' => 'Slett barneprofilen',
			'kids.deleteExplain' => ({required Object name}) => 'Vil du slette ${name} fra Luroka? Deres lokale innstillinger, nedlastinger og visningsekskluderinger vil bli fjernet. Serverkontoen din og historikken på serversiden forblir. Lag en sikkerhetskopi først hvis du vil gjenopprette profilen senere.',
			'kids.profileDeleted' => 'Barneprofilen er slettet',
			'kids.allowedLibraries' => 'Tillatte biblioteker',
			'kids.unavailableLibrary' => 'Tidligere valgt bibliotek (utilgjengelig for øyeblikket)',
			'kids.allLibraries' => 'Tillat alle tilkoblede film- og TV-biblioteker',
			'kids.librariesExplain' => 'Slå denne av for å velge spesifikke biblioteker. Alder og animasjonsregler gjelder fortsatt i de valgte bibliotekene. Nye biblioteker legges ikke til automatisk når du bruker et utvalg.',
			'kids.librariesUnavailable' => 'Ingen film- eller TV-biblioteker er lastet inn. Koble til serveren og åpne Biblioteker, og gå tilbake hit for å velge.',
			'kids.noLibrariesSelected' => 'Ingen biblioteker er valgt: dette barnet vil ikke se noen titler.',
			'kids.animationOnly' => 'Kun animasjon',
			'kids.animationExplain' => 'Vis kun titler merket med animasjonssjangeren på serveren din. Dette erstatter ikke aldersgrensen: animasjon kan også være beregnet på voksne. Manglende sjangermetadata er skjult.',
			'kids.allowUnrated' => 'Tillat titler uten aldersgrense',
			'kids.unratedExplain' => 'Av som standard. Når den er aktivert, kan manglende eller uklassifiserte klassifikasjoner vises hvis bibliotek- og animasjonsreglene tillater det. Deres egnethet kan ikke kontrolleres etter alder. Kjente rangeringer over aldersgrensen og ukjente klassifiseringer forblir skjult.',
			'kids.whoIsWatching' => 'Hvem ser på?',
			'kids.chooseAdventure' => 'En liten verden full av store eventyr.',
			'kids.chooseProfile' => 'Velg din plass. Gjør det til en filmkveld.',
			'kids.welcome' => ({required Object name}) => 'Hei ${name}!',
			'kids.welcomeOlder' => ({required Object name}) => 'Din neste flotte historie, ${name}.',
			'kids.homeSubtitle' => 'Store eventyr. Små funn. Alt for deg.',
			'kids.homeSubtitleOlder' => 'Finn en ny favoritt. Fortsett der du slapp.',
			'kids.featured' => 'Dagens store eventyr',
			'kids.featuredOlder' => 'I søkelyset',
			'kids.moreInfo' => 'Mer info',
			'kids.movies' => 'Filmer',
			'kids.shows' => 'TV-serier',
			'kids.profiles' => 'Profiler',
			'kids.adultBadge' => 'Voksne',
			'kids.avatar' => 'Velg din karakter',
			'kids.avatarExplorer' => 'Romfarer',
			'kids.avatarFox' => 'Fox',
			'kids.avatarDinosaur' => 'Dinosaur',
			'kids.avatarRobot' => 'Robot',
			'kids.avatarChildArtist' => 'Liten kunstner',
			'kids.avatarChildSkater' => 'Lille skøyteløper',
			'kids.avatarSunrisePerson' => 'Soloppgang portrett',
			'kids.avatarOceanPerson' => 'Havportrett',
			'kids.avatarCat' => 'Nysgjerrig katt',
			'kids.avatarDog' => 'Glad hund',
			'kids.avatarPanda' => 'Panda',
			'kids.avatarOwl' => 'Ugle',
			'kids.avatarBear' => 'Bjørn',
			'kids.continueAdventure' => 'Fortsett eventyret',
			'kids.freshStories' => 'Nye historier å oppdage',
			'kids.yourMovies' => 'Favoritter på filmtid',
			'kids.yourShows' => 'En episode til',
			'kids.emptyHint' => 'Nye eventyr vil dukke opp her når serveren din har titler med tillatt aldersklassifisering.',
			'kids.title' => 'Luroka for barn',
			'kids.addProfile' => 'Legg til barneprofil',
			'kids.parentalControls' => 'Foreldrekontroll',
			'kids.parentPin' => 'Foreldre-PIN',
			'kids.setParentPin' => 'Angi foreldre-PIN',
			'kids.changeParentPin' => 'Endre foreldre-PIN',
			'kids.pinExplain' => 'Denne PIN-koden beskytter voksenprofiler og foreldrekontroll på denne enheten.',
			'kids.name' => 'Barnets navn',
			'kids.ageGroup' => 'Tillatt aldersklassifisering',
			'kids.allAges' => 'Alle aldre · G, TV-Y, TV-G, U',
			'kids.age7' => 'Opptil 7 · også PG, TV-PG, TV-Y7',
			'kids.age12' => 'Opptil 12 · også 12 og 12A',
			'kids.age16' => 'Opptil 16 · også PG-13, TV-14, 15 og 16',
			'kids.ratingExplain' => 'Titler over aldersgrensen og ukjente klassifiseringer er skjult. Titler uten vurdering er skjult med mindre du tillater dem nedenfor. Uklassifiserte episoder kan arve en godkjent serieklassifisering. Vurderinger avhenger av serverens metadata.',
			'kids.theme' => 'Barnas utseende',
			'kids.themeExplain' => 'Bruk et fargerikt tema når denne profilen er aktiv.',
			'kids.sharedLogin' => 'Bruker din eksisterende serverpålogging. Plex/Emby fremgang og overvåket status forblir delt. Restriksjoner og barneprofiler lagres på denne enheten.',
			'kids.hideWatched' => 'Skjul barnas visning fra min Continue Watching',
			'kids.hideExplain' => 'Skjul filmer og hele serier som spilles av barneprofiler på denne enheten. Dette fjerner dem ikke fra biblioteket ditt eller endrer serverhistorikk.',
			'kids.clearHistory' => 'Tilbakestill barnas visningsekskluderinger',
			'kids.historyReset' => 'Barns visningsekskluderinger er tilbakestilt',
			'kids.blocked' => 'Denne tittelen er ikke tilgjengelig i denne barneprofilen.',
			'kids.switchProfile' => 'Bytt profil',
			'kids.manageFromAdult' => 'Bytt til en voksenprofil for å administrere innstillinger.',
			'kids.noConnections' => 'Koble en server til voksenprofilen din før du legger til en barneprofil.',
			'kids.created' => 'Barneprofil opprettet',
			'kids.updated' => 'Barneprofilen er oppdatert',
			'kids.saveFailed' => 'Kunne ikke lagre foreldrekontroll. Vennligst prøv igjen.',
			'kids.kidsBadge' => 'Barn',
			'lurokaDiscovery.setupIntro' => 'Utforsk fungerer uten konto. Koble til TMDb for å se ukens trender.',
			'lurokaDiscovery.enterKeyManually' => 'Skriv inn nøkkelen manuelt',
			'lurokaDiscovery.keyHelp' => 'Bruk en API-nøkkel eller et lesetilgangstoken fra themoviedb.org/settings/api. Det lagres på denne enheten.',
			'lurokaDiscovery.title' => 'Oppdag',
			'lurokaDiscovery.chooseLibraryHint' => 'Velg et bibliotek å utforske',
			'lurokaDiscovery.chooseCopyHint' => 'Tilgjengelig i flere biblioteker. Velg din foretrukne kopi.',
			'lurokaDiscovery.weeklyMovies' => 'Populære filmer denne uken · TMDb',
			'lurokaDiscovery.weeklyShows' => 'Populære programmer denne uken · TMDb',
			'lurokaDiscovery.weeklyLibrary' => 'Populært denne uken · I biblioteket ditt',
			'lurokaDiscovery.popularLibrary' => 'Populært nå · I biblioteket ditt · Cinemeta',
			'lurokaDiscovery.publicFeedError' => 'Cinemeta-oppdagelse er utilgjengelig. Vennligst prøv igjen.',
			'lurokaDiscovery.oscars' => 'Oscars · Vinnere av beste film',
			'lurokaDiscovery.imdb100' => 'IMDb Topp 100 filmer · Sep 2026 øyeblikksbilde',
			'lurokaDiscovery.imdbTv100' => 'IMDb Topp 100-show · Sep 2026 øyeblikksbilde',
			'lurokaDiscovery.emmyComedy' => 'Emmys · Vinnere av komedieserier · 1971–2026',
			'lurokaDiscovery.emmys' => 'Emmys · Dramaserievinnere · 1966–2026',
			'lurokaDiscovery.bafta' => 'BAFTA · Vinnere av beste film',
			'lurokaDiscovery.cannes' => 'Cannes · Gullpalme-vinnere',
			'lurokaDiscovery.awardsNote' => 'Prissamlingene inkluderer Oscar Best Picture-historie, Emmy-drama/komedievinnere og utvidede BAFTA/Cannes-utvalg. Gjentatte vinnertitler vises én gang. Medlemskap bruker historier i priskategorier og Wikidata-fakta. IMDb Topp 100 film-/serielister beholder øyeblikksbilder fra september 2026 fra mmdju/imdb-top250-api. Bare treff i dine synlige nettbiblioteker vises; samlingens størrelse avhenger av bibliotekets tilgjengelighet.',
			'lurokaDiscovery.attribution' => 'Offentlige popularitetslister, metadata og IMDb-vurderinger er levert av Cinemeta; dens populære lister er ikke ukentlige visningsdiagrammer. Dette produktet bruker TMDB API, men er ikke godkjent eller sertifisert av TMDB. Valgfrie TMDb ukentlige trender reflekterer TMDb interesse, ikke seertall. Poeng beholder kildeetikettene.',
			'lurokaDiscovery.tmdbSettings' => 'Oppdagelseskilder',
			'lurokaDiscovery.setupDescription' => 'Cinemeta-oppdagelsen fungerer umiddelbart uten en konto: populære filmer og serier, IMDb-rangeringer og prisvinnere. Koble eventuelt til TMDb for ukentlige trender ved å bruke en API-nøkkel eller API lesetilgangstoken fra themoviedb.org/settings/api. Påloggingsinformasjonen din er lagret på denne enheten.',
			'lurokaDiscovery.apiKey' => 'TMDb API nøkkel / lesetilgangstoken',
			'lurokaDiscovery.connect' => 'Koble til TMDb',
			'lurokaDiscovery.connecting' => 'Kobler til …',
			'lurokaDiscovery.connected' => 'TMDb tilkoblet · Ukentlige trender og utmerkelser aktivert',
			'lurokaDiscovery.builtInKeyNote' => 'Kjører på Lurokas innebygde delte TMDb-nøkkel. Legg til din egen gratisnøkkel nedenfor for dedikerte satsgrenser og full kontroll.',
			'lurokaDiscovery.disconnect' => 'Koble fra TMDb',
			'lurokaDiscovery.invalidKey' => 'Kunne ikke validere TMDb. Sjekk legitimasjonen og internettforbindelsen din.',
			'lurokaDiscovery.feedError' => 'TMDb oppdagelse er utilgjengelig. Vennligst prøv igjen.',
			'lurokaDiscovery.allTitles' => 'Alle titler',
			'lurokaDiscovery.available' => 'I biblioteket ditt',
			'lurokaDiscovery.checking' => 'Sjekker bibliotekene dine …',
			'lurokaDiscovery.availabilityUnknown' => 'Noen biblioteker kunne ikke sjekkes. Prøv å oppdatere.',
			'lurokaDiscovery.noAvailable' => 'Ingen samsvarende titler funnet i bibliotekene som er sjekket.',
			'lurokaDiscovery.sourceInfo' => 'Ukentlige trender og utvalgte prisvinnere · TMDb',
			'lurokaDiscovery.configure' => 'Oppdagingsinnstillinger',
			'lurokaDiscovery.filterOwned' => 'I mine biblioteker',
			'lurokaDiscovery.statusRetry' => 'Kunne ikke sjekke Seerr · Prøv igjen',
			'app.title' => 'Luroka',
			'appIcon.title' => 'App-ikon',
			'appIcon.defaultIcon' => 'Standard',
			'appIcon.current' => 'Gjeldende ikon',
			'appIcon.locked' => 'Supporterfordeler',
			'appIcon.lockedHint' => 'Alternative ikoner er en støttefordeler.',
			'appIcon.changeFailed' => 'Kunne ikke endre appikonet',
			'appIcon.launcherHint' => 'Det nye ikonet vises på startskjermen når du forlater Luroka.',
			'appIcon.tvLauncherHint' => 'Det nye banneret vises når du forlater Luroka. Android TV kan fortsette å vise den gamle til TV-en starter på nytt.',
			'appIcon.names.midnight' => 'Midnatt',
			'appIcon.names.ember' => 'Glør',
			'appIcon.names.paper' => 'Papir',
			'appIcon.names.oled' => 'OLED',
			'appIcon.names.line' => 'Linje',
			'appIcon.names.ocean' => 'Ocean',
			'appIcon.names.ultraviolet' => 'Ultrafiolett',
			'appIcon.names.matcha' => 'Matcha',
			'appIcon.names.sunset' => 'Solnedgang',
			'appIcon.names.gold' => 'Gull',
			'appIcon.names.titanium' => 'Titanium',
			'appIcon.names.glass' => 'Glass',
			'appIcon.names.crt' => 'CRT',
			'appIcon.names.vhs' => 'VHS',
			'appIcon.names.synthwave' => 'Synthwave',
			'appIcon.names.pixel' => 'Pixel',
			'appIcon.names.neon' => 'Neon',
			'appIcon.names.sticker' => 'Klistremerke',
			'appIcon.names.ticket' => 'Billett',
			'appIcon.names.pop' => 'Pop',
			'appIcon.names.strata' => 'Strata',
			'appIcon.names.facet' => 'Fasett',
			'appIcon.names.tilde' => 'Tilde',
			'auth.plexQrSignIn' => 'Logg inn på Plex med QR-kode',
			'auth.setUpWithPhone' => 'Konfigurer med telefon',
			'auth.loadingRestoredData' => 'Laster inn gjenopprettede profiler og tilkoblinger…',
			'auth.loadingRestoredDataFailed' => 'Kunne ikke laste inn de gjenopprettede dataene. Prøv igjen eller åpne Luroka på nytt.',
			'auth.connectTv' => 'Koble til en TV',
			'auth.restoreEncryptedBackup' => 'Gjenopprett kryptert sikkerhetskopi',
			'auth.restoreCloudBackup' => 'Gjenopprett sikkerhetskopi fra skyen',
			'auth.saveEncryptedBackup' => 'Lagre kryptert sikkerhetskopi',
			'auth.backupSaved' => 'Sikkerhetskopi lagret',
			'auth.createEncryptedBackup' => 'Opprett kryptert sikkerhetskopi',
			'auth.confirmBackupPassword' => 'Bekreft passord',
			'auth.enterBackupPassword' => 'Skriv inn et passord.',
			'auth.confirmBackupPasswordError' => 'Skriv inn et passord og bekreft det.',
			'auth.restoreBackupAction' => 'Gjenopprett',
			'auth.backupCreateInstructions' => 'Inneholder profiler, serverpålogginger og lokale seerdata. Oppbevar passordet trygt; det kreves for å gjenopprette.',
			'auth.backupRestoreInstructions' => 'Skriv inn passordet eller gjenopprettingskoden for skyen som ble brukt til å opprette sikkerhetskopien. Gjenoppretting krever en tom profildatabase.',
			'auth.backupCreateFailed' => 'Kunne ikke opprette den krypterte sikkerhetskopien.',
			'auth.backupRestoreFailed' => 'Kunne ikke gjenopprette sikkerhetskopien. Kontroller passordet og bruk en tom installasjon.',
			'auth.recoveryCodeStep' => 'Trinn 2 av 3: Lagre gjenopprettingskoden',
			'auth.backupNotUploaded' => 'Ikke lastet opp ennå. Fullfør trinn 3 og vent på bekreftelsen på at skysikkerhetskopien er opprettet før du gjenoppretter.',
			'auth.recoveryCodeSavedContinue' => 'Jeg har lagret koden — fortsett',
			'auth.recoveryCodeSaveFile' => 'Lagre koden i en fil',
			'auth.recoveryCodeShowQr' => 'Vis QR-kode',
			'auth.recoveryCodeHideQr' => 'Skjul QR-kode',
			'auth.recoveryCopied' => 'Gjenopprettingskoden er kopiert. Lagre den på et privat sted.',
			'auth.recoveryCopyFailed' => 'Kunne ikke kopiere gjenopprettingskoden.',
			'auth.recoverySaveDialog' => 'Lagre gjenopprettingskoden privat',
			'auth.recoverySaved' => 'Gjenopprettingskoden er lagret. Oppbevar filen privat.',
			'auth.recoverySaveFailed' => 'Kunne ikke lagre gjenopprettingskoden. Prøv å kopiere den i stedet.',
			'auth.cloudRestoreApplyFailed' => 'Sikkerhetskopien ble lastet ned, men kunne ikke gjenopprettes på denne enheten. Prøv igjen eller kontakt brukerstøtte.',
			'auth.cloudBackupNotFound' => 'Ingen skysikkerhetskopi ble funnet for denne koden. Fullfør trinn 3 på den opprinnelige enheten og vent på bekreftelsen på at kopien er opprettet. Kontroller at du bruker koden som ble lagret for kopien; den kan også ha utløpt eller blitt slettet.',
			'auth.cloudBackupConnectionFailed' => 'Kunne ikke koble til sikkerhetskopitjenesten. Kontroller internettforbindelsen og prøv igjen.',
			'auth.cloudBackupInvalidFormat' => 'Gjenopprettingskoden eller sikkerhetskopiens format kunne ikke leses. Kontroller hele koden og prøv igjen.',
			'auth.cloudClockError' => 'Utløpstiden stemmer ikke med enhetens klokke. Sjekk automatisk dato og klokkeslett, og prøv igjen.',
			'auth.cloudServiceResponseError' => 'Sikkerhetskopitjenesten ga et ugyldig svar. Prøv igjen senere.',
			'auth.cloudCodeInvalid' => 'Gjenopprettingskoden er ufullstendig eller ugyldig. Skriv inn hele koden, inkludert lrb1-.',
			'auth.cloudContentsInvalid' => 'Sikkerhetskopien ble funnet, men denne versjonen av Luroka kan ikke lese den.',
			'auth.recoveryQrPhoto' => 'Velg et lagret bilde av QR-koden',
			'auth.recoverySent' => 'Koden er sendt. Se gjennom sikkerhetskopien på TV-en.',
			'auth.recoveryUseBrowser' => 'Gjenopprett i nettleseren',
			'auth.cloudReview' => 'Se gjennom sikkerhetskopien',
			'auth.cloudIncludesConnections' => 'Inneholder lagrede tilkoblinger.',
			'auth.cloudEmptyTitle' => 'Gjenopprett på en tom installasjon',
			'auth.cloudEmptyBody' => 'Sikkerhetskopier i skyen kan ikke slås sammen med eksisterende profiler eller tilkoblinger. Velg «Gjenopprett skysikkerhetskopi» på velkomstskjermen i en tom installasjon og skriv inn gjenopprettingskoden.',
			'auth.cloudServiceBusy' => 'Sikkerhetskopitjenesten er opptatt. Vent litt og prøv igjen.',
			'auth.cloudStepChoose' => 'Trinn 1 av 3: Velg profiler',
			'auth.cloudStepUpload' => 'Trinn 3 av 3: Last opp sikkerhetskopi',
			'auth.cloudUploadUncertainTitle' => 'Opplastingsstatus ukjent',
			'auth.cloudUploadUncertain' => 'Opplastingen kunne ikke bekreftes og kan være fullført. Ta vare på gjenopprettingskoden og prøv igjen fra dette skjermbildet for å kontrollere samme sikkerhetskopi.',
			'auth.cloudUploadFailedTitle' => 'Sikkerhetskopien ble ikke lastet opp',
			'auth.cloudUploadFailed' => 'Sikkerhetskopien ble ikke lastet opp. Kontroller valget og prøv igjen.',
			'auth.cloudBackupOpenFailed' => 'Sikkerhetskopien kunne ikke åpnes. Kontroller gjenopprettingskoden og prøv igjen.',
			'auth.cloudBackupSelectProfiles' => 'Velg profilene som skal tas med. Sikkerhetskopien krypteres før opplasting og er tilgjengelig i 90 dager.',
			'auth.cloudBackupIncludeLogins' => 'Ta med lagrede server- og integrasjonspålogginger',
			'auth.cloudBackupLoginsWarning' => 'Inkluderer tilknyttede Plex-kontoer og andre lagrede pålogginger for enklere tilkobling. Alle med gjenopprettingskoden kan muligens bruke dem.',
			'auth.cloudBackupNoLogins' => 'Uten lagrede pålogginger må du koble til serverne på nytt etter gjenoppretting.',
			'auth.pairingHttpPhoneTitle' => 'Bruk HTTP for denne serveren?',
			'auth.pairingHttpPhoneWarning' => 'Serverpåloggingen og medietrafikken din blir ikke kryptert. Andre på nettverket kan muligens lese dem. HTTPS anbefales. Luroka-overføringen forblir kryptert.',
			'auth.pairingHttpTvTitle' => 'Bruk en ukryptert server?',
			'auth.pairingHttpTvWarning' => 'Telefonen valgte HTTP. Andre på nettverket kan muligens lese tilgangstokenet til TV-en og medietrafikken. Bruk bare et nettverk du stoler på. HTTPS anbefales.',
			'auth.pairingUseHttp' => 'Bruk HTTP',
			'auth.pairingTvTitle' => 'Koble til Jellyfin eller Emby med telefonen',
			'auth.pairingIntegrationTitle' => ({required Object name}) => 'Konfigurer ${name} med telefonen',
			'auth.pairingScanIntegration' => ({required Object section, required Object scan}) => 'Åpne Luroka-innstillingene på telefonen → ${section} → ${scan}. Koden utløper om fem minutter.',
			'auth.pairingPhoneIntro' => 'Sett opp en medieserver eller integrasjon uten å skrive med fjernkontrollen. Skann koden på TV-en og sammenlign tallene.',
			'auth.pairingIntegrationHint' => 'Disse innstillingene er kryptert for TV-en din. Se gjennom dem og fullfør oppsettet der.',
			'auth.pairingFinishOnTv' => 'Tilkobling sendt. Fullfør oppsettet på TV-en.',
			'auth.pairingUsernameOrEmail' => 'Brukernavn eller e-post',
			'auth.pairingSeerrOptional' => 'La begge påloggingsfeltene stå tomme for å sende bare nettadressen.',
			'auth.pairingIntegrationInvalid' => 'Kontroller feltene og prøv igjen.',
			'auth.pairingSeerrHttpWarning' => 'TV-en sender Seerr-passordet ditt over en ukryptert tilkobling. Fortsett bare på et nettverk du stoler på.',
			'auth.pairingScanInvitation' => 'Skann med telefonen. Invitasjonen utløper om fem minutter.',
			'auth.pairingWaitForPhone' => 'Venter på at telefonen kobler til…',
			'auth.pairingComparePhone' => 'Sammenlign denne koden med telefonen:',
			'auth.pairingConfirmOnPhone' => 'Hvis kodene stemmer, bekrefter du på telefonen.',
			'auth.pairingAdultOnly' => 'Paring er bare tilgjengelig fra en voksenprofil.',
			'auth.pairingProfileChanged' => 'Profiltilgangen ble endret. Paringen ble avbrutt.',
			'auth.pairingServiceUnavailable' => 'Paringstjenesten er utilgjengelig. Prøv igjen eller skriv inn serveren manuelt.',
			'auth.pairingExpired' => 'Paringen utløp eller ble avbrutt. Start på nytt.',
			'auth.pairingVerifyFailed' => 'Kunne ikke bekrefte serveren og kontoen. Start paringen på nytt.',
			'auth.pairingScanOrPaste' => 'Skann TV-koden eller lim inn invitasjonen.',
			'auth.pairingScanTv' => 'Skann TV-kode',
			'auth.pairingTvInvitation' => 'TV-invitasjon',
			'auth.pairingCheckTvCode' => ({required Object code}) => 'Kontroller at TV-en viser samme kode: ${code}',
			'auth.pairingCodesMatch' => 'Kodene stemmer',
			'auth.recoveryCodeLabel' => 'Gjenopprettingskode',
			'auth.recoveryCodeScan' => 'Skann gjenopprettingskode',
			'auth.pairingRecoveryInstructions' => 'Skann eller lim inn den lagrede gjenopprettingskoden. Den krypteres for TV-en.',
			'auth.pairingSendTv' => 'Send til TV',
			'auth.pairingServerLoginHint' => 'Logg inn på serveren din. Passordet sendes til serveren, ikke til Luroka.',
			'auth.recoveryCodeWarning' => 'Du trenger koden for å gjenopprette eller slette sikkerhetskopien. Alle som har koden, kan få tilgang til kopien. Hvis du mister den, kan ikke Luroka gjenopprette den.',
			'auth.recoveryCodePrivateFile' => 'Kopier eller lagre koden bare på et privat sted. En lagret kodefil er ikke kryptert.',
			'auth.recoveryCodePhoneInstructions' => 'Oppbevar en privat kopi av koden. For å gjenopprette på telefonen åpner du gjenoppretting av skysikkerhetskopi i Luroka og velger å skanne gjenopprettingskoden.',
			'auth.signInWithPlex' => 'Logg inn med Plex',
			'auth.showQRCode' => 'Vis QR-kode',
			'auth.authenticate' => 'Autentiser',
			'auth.authenticationTimeout' => 'Autentiseringen tok for lang tid. Prøv igjen.',
			'auth.scanQRToSignIn' => 'Skann denne QR-koden for å logge inn',
			'auth.waitingForAuth' => 'Venter på autentisering...\nLogg inn fra nettleseren.',
			'auth.useBrowser' => 'Bruk nettleser',
			'auth.or' => 'eller',
			'auth.connectToMediaBrowser' => ({required Object product}) => 'Koble til ${product}',
			'auth.quickConnect' => 'Quick Connect',
			'auth.useQuickConnect' => 'Bruk Quick Connect',
			'auth.quickConnectInstructions' => 'Åpne Quick Connect i Jellyfin og skriv inn denne koden.',
			'auth.quickConnectWaiting' => 'Venter på godkjenning…',
			'auth.quickConnectCancel' => 'Avbryt',
			'auth.quickConnectExpired' => 'Quick Connect er utløpt. Prøv igjen.',
			'auth.localDataRecoveryRequired' => 'Luroka kunne ikke gjenopprette lokale innloggingsdata og ventende avspillingsdata på en sikker måte. Logg inn på nytt.',
			'auth.pinCheckRejected' => 'Kontrollen av Plex-PIN-koden ble avvist',
			'common.cancel' => 'Avbryt',
			'common.save' => 'Lagre',
			'common.close' => 'Lukk',
			'common.clear' => 'Tøm',
			'common.reset' => 'Tilbakestill',
			'common.later' => 'Senere',
			'common.submit' => 'Send inn',
			'common.confirm' => 'Bekreft',
			'common.retry' => 'Prøv igjen',
			'common.logout' => 'Logg ut',
			'common.unknown' => 'Ukjent',
			'common.refresh' => 'Oppdater',
			'common.yes' => 'Ja',
			'common.no' => 'Nei',
			'common.delete' => 'Slett',
			'common.edit' => 'Rediger',
			'common.shuffle' => 'Tilfeldig',
			'common.addTo' => 'Legg til i...',
			'common.createNew' => 'Opprett ny',
			'common.connect' => 'Koble til',
			'common.disconnect' => 'Koble fra',
			'common.play' => 'Spill av',
			'common.pause' => 'Pause',
			'common.resume' => 'Gjenoppta',
			'common.error' => 'Feil',
			'common.search' => 'Søk',
			'common.home' => 'Hjem',
			'common.back' => 'Tilbake',
			'common.settings' => 'Innstillinger',
			'common.mute' => 'Demp',
			'common.ok' => 'OK',
			'common.off' => 'Av',
			'common.options' => 'Valg',
			'common.seasonNumber' => ({required Object number}) => 'Sesong ${number}',
			'common.episodeNumberTitle' => ({required Object number, required Object title}) => 'Episode ${number} - ${title}',
			'common.chapterNumber' => ({required Object number}) => 'Kapittel ${number}',
			'common.reconnect' => 'Koble til på nytt',
			'common.viewAll' => 'Vis alle',
			'common.serversUnreachable' => 'Servere utilgjengelige',
			'common.loading' => 'Laster...',
			'common.fullscreen' => 'Fullskjerm',
			'common.exitFullscreen' => 'Avslutt fullskjerm',
			'common.ratingSource.critic' => 'Kritikere',
			'common.ratingSource.audience' => 'Publikum',
			'common.ratingSource.imdb' => 'IMDb',
			'common.ratingSource.tmdb' => 'TMDB',
			'common.ratingSource.rottenTomatoes' => 'Rotten Tomatoes',
			'common.ratingSource.simkl' => 'Simkl',
			'common.ratingSource.mal' => 'MyAnimeList',
			'common.ratingSource.anilist' => 'AniList',
			'common.ratingSource.trakt' => 'Trakt',
			'common.ratingSource.rottenTomatoesCritic' => 'Rotten Tomatoes-kritikere',
			'common.ratingSource.rottenTomatoesAudience' => 'Rotten Tomatoes-publikum',
			'common.ratingSource.metacritic' => 'Metacritic',
			'common.ratingSource.letterboxd' => 'Letterboxd',
			'common.notAvailable' => 'I/T',
			'common.url' => 'URL',
			'common.letterKeys' => 'ABC',
			'common.mediaKind.movie' => 'Film',
			'common.mediaKind.show' => 'Serie',
			'common.mediaKind.season' => 'Sesong',
			'common.mediaKind.episode' => 'Episode',
			'common.mediaKind.artist' => 'Artist',
			'common.mediaKind.album' => 'Album',
			'common.mediaKind.track' => 'Spor',
			'common.mediaKind.collection' => 'Samling',
			'common.mediaKind.playlist' => 'Spilleliste',
			'common.mediaKind.clip' => 'Klipp',
			'common.mediaKind.photo' => 'Bilde',
			'common.mediaKind.folder' => 'Mappe',
			'common.stay' => 'Bli',
			'common.exitApp' => 'Avslutt',
			'common.exitAppBody' => 'Er du sikker på at du vil avslutte Luroka?',
			'tvHints.select' => 'Velg',
			'tvHints.browse' => 'Bla gjennom',
			'tvHints.back' => 'Tilbake',
			'screens.licenses' => 'Lisenser',
			'screens.switchProfile' => 'Bytt profil',
			'screens.subtitleStyling' => 'Undertekststil',
			'screens.mpvConfig' => 'mpv.conf',
			'screens.logs' => 'Logger',
			'mediaExtras.trailers' => 'Tilhengere',
			'mediaExtras.featurettes' => 'Featurettes',
			'mediaExtras.interviews' => 'Intervjuer',
			'mediaExtras.deletedScenes' => 'Slettede scener',
			'mediaExtras.behindTheScenes' => 'Bak kulissene',
			'mediaExtras.scenesAndClips' => 'Scener og klipp',
			'mediaExtras.other' => 'Andre tillegg',
			'update.available' => 'Oppdatering tilgjengelig',
			'update.versionAvailable' => ({required Object version}) => 'Versjon ${version} er tilgjengelig',
			'update.currentVersion' => ({required Object version}) => 'Gjeldende: ${version}',
			'update.skipVersion' => 'Hopp over denne versjonen',
			'update.viewRelease' => 'Vis utgivelse',
			'update.latestVersion' => 'Du har den nyeste versjonen',
			'update.checkFailed' => 'Kunne ikke se etter oppdateringer',
			'supporter.title' => 'Luroka Supporter',
			'supporter.intro' => 'Et engangskjøp som støtter Lurokas utvikling og låser opp kosmetisk tilleggsutstyr:',
			'supporter.presetThemes' => 'Forhåndsinnstilte temaer',
			'supporter.presetThemesDescription' => 'Glør, isbre, skog, plomme og papir',
			'supporter.customTheme' => 'Egendefinert tema',
			'supporter.customThemeDescription' => 'Velg hver farge selv',
			'supporter.appIcons' => 'App-ikoner',
			'supporter.appIconsDescription' => 'Velg et alternativt Luroka-ikon',
			'supporter.buy' => ({required Object price}) => 'Kjøp for ${price}',
			'supporter.loadingPrice' => 'Laster inn pris...',
			'supporter.restore' => 'Gjenopprett kjøp',
			'supporter.pending' => 'Kjøpet ditt venter på betaling eller godkjenning. Ekstrautstyret låses opp så snart butikken fullfører den.',
			'supporter.thankYouTitle' => 'Takk for at du støtter Luroka',
			'supporter.thankYouBody' => 'Dine støttespillere er låst opp.',
			'supporter.tileSubtitle' => 'Lås opp temaer og appikoner med et engangskjøp',
			'supporter.tileSubtitleThemesOnly' => 'Lås opp temaer med et engangskjøp',
			'supporter.tileUnlocked' => 'Takk for støtten',
			'supporter.errors.storeUnavailable' => 'Kjøp er ikke tilgjengelig. Sjekk at du er logget på butikken og at kjøp er tillatt på denne enheten.',
			'supporter.errors.productNotFound' => 'Supporterkjøpet er ikke tilgjengelig i butikken din akkurat nå.',
			'supporter.errors.productQueryFailed' => 'Kunne ikke laste inn prisen. Sjekk tilkoblingen og prøv igjen.',
			'supporter.errors.purchaseFailed' => 'Kjøpet gikk ikke igjennom. Prøv igjen.',
			'supporter.errors.restoreFailed' => 'Kunne ikke nå butikken for å gjenopprette kjøpet. Prøv igjen.',
			'supporter.errors.nothingToRestore' => 'Ingen supporterkjøp ble funnet for denne butikkkontoen.',
			'settings.title' => 'Innstillinger',
			'settings.supportDeveloper' => 'Støtt Luroka',
			'settings.supportDeveloperDescription' => 'Doner via Liberapay for å finansiere utviklingen',
			'settings.language' => 'Språk',
			'settings.theme' => 'Tema',
			'settings.appearance' => 'Utseende',
			'settings.videoPlayback' => 'Videoavspilling',
			'settings.videoPlaybackDescription' => 'Tilpass avspillingen',
			'settings.advanced' => 'Avansert',
			'settings.episodePosterMode' => 'Type episodeplakat',
			'settings.seriesPoster' => 'Serieplakat',
			'settings.seasonPoster' => 'Sesongplakat',
			'settings.episodeThumbnail' => 'Miniatyrbilde',
			'settings.homeHeroSize' => 'Karusellstørrelse',
			'settings.homeHeroSizeSmall' => 'Liten',
			'settings.homeHeroSizeMedium' => 'Middels',
			'settings.homeHeroSizeLarge' => 'Stor',
			'settings.secondsLabel' => 'Sekunder',
			'settings.minutesLabel' => 'Minutter',
			'settings.secondsShort' => 's',
			'settings.minutesShort' => 'm',
			'settings.durationHint' => ({required Object min, required Object max}) => 'Angi varighet (${min}-${max})',
			'settings.systemTheme' => 'System',
			'settings.lightTheme' => 'Frost',
			'settings.darkTheme' => 'Grafitt',
			'settings.oledTheme' => 'OLED',
			'settings.libraryDensity' => 'Innholdstetthet i biblioteket',
			'settings.desktopTextSize' => 'Text size',
			'settings.displayScale' => 'Skalering',
			'settings.compact' => 'Kompakt',
			'settings.comfortable' => 'Komfortabel',
			'settings.gridSpacing' => 'Rutenettavstand',
			'settings.gridSpacingTight' => 'Tett',
			'settings.gridSpacingNormal' => 'Normal',
			'settings.gridSpacingSpacious' => 'Rommelig',
			'settings.tvCornerSpotlightBackdrop' => 'Fremhevet bakgrunn i hjørnet',
			'settings.tvCornerSpotlightBackdropDescription' => 'Vis fremhevet grafikk øverst til høyre i stedet for å fylle skjermen',
			'settings.viewMode' => 'Visningsmodus',
			'settings.gridView' => 'Rutenett',
			'settings.listView' => 'Liste',
			'settings.continueWatchingAction' => 'Handling for «Fortsett å se»',
			'settings.continueWatchingPlay' => 'Spill av',
			'settings.continueWatchingDetails' => 'Åpne detaljer',
			'settings.episodeAction' => 'Handling for episoder',
			'settings.episodePlay' => 'Spill av',
			'settings.episodeDetails' => 'Åpne detaljer',
			'settings.useGlobalHubs' => 'Bruk startoppsett',
			'settings.useGlobalHubsDescription' => 'Vis samlet startinnhold. Ellers brukes bibliotekanbefalinger.',
			'settings.showServerNameOnHubs' => 'Vis servernavn på huber',
			'settings.showServerNameOnHubsDescription' => 'Vis alltid servernavn i hubtitler.',
			'settings.groupLibrariesByServer' => 'Grupper biblioteker etter server',
			'settings.groupLibrariesByServerDescription' => 'Grupper sidepanelbiblioteker under hver medieserver.',
			'settings.alwaysKeepSidebarOpen' => 'Hold sidefeltet alltid åpent',
			'settings.alwaysKeepSidebarOpenDescription' => 'Sidefeltet forblir utvidet og innholdsområdet tilpasser seg',
			'settings.showUnwatchedCount' => 'Vis antall usette',
			'settings.showUnwatchedCountDescription' => 'Vis antall usette episoder på serier og sesonger',
			'settings.showWatchedIndicators' => 'Vis sett-indikatorer',
			'settings.showWatchedIndicatorsDescription' => 'Vis et hakemerke på sette filmer, serier og episoder',
			'settings.showEpisodeNumberOnCards' => 'Vis episodenummer på kort',
			'settings.showEpisodeNumberOnCardsDescription' => 'Vis sesong- og episodenummer på episodekort',
			'settings.showSeasonPostersOnTabs' => 'Vis sesongplakater på faner',
			'settings.showSeasonPostersOnTabsDescription' => 'Vis hver sesongs plakat over fanen',
			'settings.tvFullCardLayout' => 'Heldekkende TV-kort',
			'settings.tvFullCardLayoutDescription' => 'Bruk TV-kort med bare bilder og skuespillernavn lagt over',
			'settings.focusGlow' => 'Fokusglød',
			'settings.focusGlowDescription' => 'Vis en myk glød rundt kortet i fokus',
			'settings.visualEffects' => 'Visuelle effekter',
			'settings.visualEffectsAuto' => 'Automatisk',
			'settings.visualEffectsAutoDescription' => 'Reduser effekter automatisk på enheter med lavt strømforbruk',
			'settings.visualEffectsFull' => 'Full',
			'settings.visualEffectsReduced' => 'Redusert',
			'settings.visualEffectsReducedDescription' => 'Færre animasjoner og grafikk med lavere oppløsning',
			'settings.hideSpoilers' => 'Skjul spoilere for usette episoder',
			'settings.hideSpoilersDescription' => 'Slør miniatyrbilder og beskrivelser for usette episoder',
			'settings.playerBackend' => 'Avspillingsmotor',
			'settings.playerBackendDescription' => 'mpv spiller flere formater og aktiverer flere funksjoner – anbefales. ExoPlayer hjelper hvis avspillingen mislykkes eller hakker på denne enheten.',
			'settings.exoPlayer' => 'ExoPlayer',
			'settings.mpv' => 'mpv',
			'settings.hardwareDecoding' => 'Maskinvaredekoding',
			'settings.hardwareDecodingDescription' => 'Bruk maskinvareakselerasjon når tilgjengelig',
			'settings.playbackBuffer' => 'Avspillingsbuffer',
			'settings.playbackBufferAuto' => 'Auto (anbefalt)',
			'settings.playbackBufferLarge' => 'Stor',
			'settings.playbackBufferExtraLarge' => 'Ekstra stor',
			'settings.playbackBufferDescription' => 'Bufrer mer mot ustabile tilkoblinger. Begrenses også av bufferstørrelsen.',
			'settings.defaultQualityTitle' => 'Standardkvalitet',
			'settings.streamingQualityOriginalHint' => 'Spiller av filen nøyaktig slik den er lagret - best kvalitet, bruker mest båndbredde',
			'settings.cellularQualityTitle' => 'Standardkvalitet på mobilnett',
			'settings.cellularQualitySameAsDefault' => 'Samme som standardkvalitet',
			'settings.directPlayCoveredQuality' => 'Spill mindre videoer i original kvalitet',
			_ => null,
		} ?? switch (path) {
			'settings.directPlayCoveredQualityDescription' => 'Spill av videoer som allerede er innenfor kvalitetsgrensen med Direct Play i stedet for å transkode dem',
			'settings.videoCodecs' => 'Videokodeker',
			'settings.videoCodecsDescription' => 'Kodeker uten hake transkodes av serveren',
			'settings.videoCodecsAlwaysAccepted' => 'Godtas alltid',
			'settings.musicQualityTitle' => 'Musikkvalitet',
			'settings.subtitleStyling' => 'Undertekststil',
			'settings.subtitleStylingDescription' => 'Tilpass utseendet på undertekster',
			'settings.smallSkipDuration' => 'Kort hoppvarighet',
			'settings.largeSkipDuration' => 'Lang hoppvarighet',
			'settings.rewindOnResume' => 'Spol tilbake ved gjenopptakelse',
			'settings.secondsUnit' => ({required Object seconds}) => '${seconds} sekunder',
			'settings.defaultSleepTimer' => 'Standard innsovningstimer',
			'settings.automaticPauseScreen' => 'Automatisk pauseskjerm',
			'settings.pauseAdaptive' => 'Adaptiv',
			'settings.pauseMinimal' => 'Minimal',
			'settings.cinematicPauseScreen' => 'Filmaktig pauseskjerm',
			'settings.cinematicPauseScreenDescription' => 'Vis titteldetaljer etter pause på TV',
			'settings.minutesUnit' => ({required Object minutes}) => '${minutes} minutter',
			'settings.rememberTrackSelections' => 'Husk sporvalg per serie/film',
			'settings.rememberTrackSelectionsDescription' => 'Husk lyd- og undertekstvalg per tittel',
			'settings.rememberTrackSelectionsBackendRule' => 'Plex lagrer hvert valg på serveren per fil; Jellyfin slår også på kontoinnstillingen «Husk valg»; Emby støttes ikke',
			'settings.followServerTrackSelections' => 'Bruk serverens sporvalg per episode',
			'settings.followServerTrackSelectionsDescription' => 'Ved episodebytte brukes lyden og undertekstene som er valgt på serveren, i stedet for å videreføre gjeldende valg',
			'settings.resumeMusicOnLaunch' => 'Husk musikkøkt',
			'settings.resumeMusicOnLaunchDescription' => 'Åpne den siste sangen på pause der den slapp når appen starter',
			'settings.showChapterMarkersOnTimeline' => 'Vis kapittelmarkører på tidslinjen',
			'settings.showChapterMarkersOnTimelineDescription' => 'Del tidslinjen ved kapittelgrenser',
			'settings.specialsOrdering' => 'Spesialepisoder i episoderekkefølge',
			'settings.specialsOrderingDescription' => 'Hvor spesialepisoder spilles av i seriens visningsrekkefølge',
			'settings.specialsOrderingServer' => 'Følg serverrekkefølgen',
			'settings.specialsOrderingAirDate' => 'Flett inn etter premieredato',
			'settings.specialsOrderingLast' => 'Etter vanlige sesonger',
			'settings.clickVideoTogglesPlayback' => 'Klikk på video for å veksle avspilling',
			'settings.clickVideoTogglesPlaybackDescription' => 'Klikk på video for å spille av/pause i stedet for å vise kontroller.',
			'settings.videoPlayerControls' => 'Videospillerkontroller',
			'settings.keyboardShortcuts' => 'Tastatursnarveier',
			'settings.keyboardShortcutsDescription' => 'Tilpass tastatursnarveier',
			'settings.videoPlayerNavigation' => 'Videospillernavigering',
			'settings.videoPlayerNavigationDescription' => 'Bruk piltaster for å navigere videospillerkontroller',
			'settings.watchTogetherRelay' => 'Reléserver for Se sammen',
			'settings.watchTogetherRelayDescription' => 'Offentlige Open Watch Party-reléer med mindre du stiller inn dine egne',
			'settings.watchTogetherRelayHint' => 'https://min-relay.eksempel.no',
			'settings.watchTogetherRelayInvalid' => 'Angi en gyldig HTTP- eller HTTPS-adresse til reléserveren.',
			'settings.crashReporting' => 'Krasjrapportering',
			'settings.crashReportingDescription' => 'Send krasjrapporter for å hjelpe med å forbedre appen',
			'settings.debugLogging' => 'Feilsøkingslogging',
			'settings.debugLoggingDescription' => 'Aktiver detaljert logging for feilsøking',
			'settings.viewLogs' => 'Vis logger',
			'settings.viewLogsDescription' => 'Vis applikasjonslogger',
			'settings.clearImageCache' => 'Tøm bildebufferen',
			'settings.clearImageCacheDescription' => 'Tømmer bufret kunstverk og miniatyrbilder. Bilder kan lastes langsommere til de er lastet ned på nytt.',
			'settings.clearImageCacheSuccess' => 'Bildebufferen ble tømt',
			'settings.resetSettings' => 'Tilbakestill innstillinger',
			'settings.resetSettingsDescription' => 'Gjenopprett standardinnstillinger. Dette kan ikke angres.',
			'settings.resetSettingsSuccess' => 'Innstillinger tilbakestilt',
			'settings.backup' => 'Sikkerhetskopi',
			'settings.exportSettings' => 'Eksporter innstillinger',
			'settings.exportSettingsDescription' => 'Lagre innstillingene i en fil',
			'settings.exportSettingsSuccess' => 'Innstillinger eksportert',
			'settings.importSettings' => 'Importer innstillinger',
			'settings.importSettingsDescription' => 'Gjenopprett innstillinger fra en fil',
			'settings.importSettingsConfirm' => 'Dette vil erstatte nåværende innstillinger. Fortsette?',
			'settings.importSettingsSuccess' => 'Innstillinger importert',
			'settings.importSettingsInvalidFile' => 'Denne filen er ikke en gyldig Luroka-innstillingseksport',
			'settings.importSettingsNoUser' => 'Logg inn før import av innstillinger',
			'settings.shortcutsReset' => 'Snarveier tilbakestilt til standard',
			'settings.resetShortcutsConfirm' => 'Dette vil erstatte dine egendefinerte snarveier med standardinnstillingene. Fortsette?',
			'settings.about' => 'Om',
			'settings.aboutDescription' => 'Appinformasjon og lisenser',
			'settings.updates' => 'Oppdateringer',
			'settings.updateAvailable' => 'Oppdatering tilgjengelig',
			'settings.checkForUpdates' => 'Se etter oppdateringer',
			'settings.autoCheckUpdatesOnStartup' => 'Se automatisk etter oppdateringer ved oppstart',
			'settings.autoCheckUpdatesOnStartupDescription' => 'Varsle når en oppdatering er tilgjengelig ved oppstart',
			'settings.validationErrorEnterNumber' => 'Vennligst skriv inn et gyldig tall',
			'settings.validationErrorDuration' => ({required Object min, required Object max, required Object unit}) => 'Varigheten må være mellom ${min} og ${max} ${unit}',
			'settings.shortcutAlreadyAssigned' => ({required Object action}) => 'Snarvei allerede tilordnet til ${action}',
			'settings.shortcutUpdated' => ({required Object action}) => 'Snarvei oppdatert for ${action}',
			'settings.saveFailed' => 'Kunne ikke lagre endringene. Prøv igjen.',
			'settings.autoPlayAndSkip' => 'Autospill og hopp',
			'settings.autoPlayNextEpisode' => 'Spill neste episode automatisk',
			'settings.autoPlayNextEpisodeDescription' => 'Start neste episode automatisk når en episode er ferdig',
			'settings.shuffleStartsFromBeginning' => 'Tilfeldig avspilling starter fra begynnelsen',
			'settings.shuffleStartsFromBeginningDescription' => 'Start hver episode fra begynnelsen ved tilfeldig avspilling i stedet for å fortsette',
			'settings.playNextCountdown' => 'Nedtelling for neste episode',
			'settings.playNextCountdownImmediate' => 'Spill umiddelbart',
			'settings.skipIntroMode' => 'Hopp over intro',
			'settings.skipIntroModeOffDescription' => 'Spill av introer normalt uten en hopp over-knapp',
			'settings.skipIntroModeButtonDescription' => 'Vis en hopp over-knapp når en intro starter',
			'settings.skipIntroModeAutoDescription' => 'Hopp over introer automatisk etter forsinkelsen nedenfor',
			'settings.skipCreditsMode' => 'Hopp over rulletekst',
			'settings.skipCreditsModeOffDescription' => 'Spill av rulleteksten normalt uten en hopp over-knapp',
			'settings.skipCreditsModeButtonDescription' => 'Vis en hopp over-knapp når rulleteksten starter',
			'settings.skipCreditsModeAutoDescription' => 'Hopp over rulleteksten automatisk, og spill neste episode',
			'settings.skipMarkerModeOff' => 'Av',
			'settings.skipMarkerModeButton' => 'Vis knapp',
			'settings.skipMarkerModeAuto' => 'Automatisk',
			'settings.forceSkipMarkerFallback' => 'Tving reservemarkører',
			'settings.forceSkipMarkerFallbackDescription' => 'Bruk mønstre i kapiteltitler selv når Plex har markører',
			'settings.autoSkipDelay' => 'Forsinkelse for automatisk hopp',
			'settings.autoSkipDelayDescription' => ({required Object seconds}) => 'Vent ${seconds} sekunder før automatisk hopping',
			'settings.introPattern' => 'Intromarkørmønster',
			'settings.introPatternDescription' => 'Regulært uttrykk for å gjenkjenne intromarkører i kapitteltitler',
			'settings.creditsPattern' => 'Rulletekstmarkørmønster',
			'settings.creditsPatternDescription' => 'Regulært uttrykk for å gjenkjenne rulletekstmarkører i kapitteltitler',
			'settings.invalidRegex' => 'Ugyldig regulært uttrykk',
			'settings.regex' => 'Regulært uttrykk',
			'settings.downloads' => 'Nedlastinger',
			'settings.downloadLocationDescription' => 'Velg hvor nedlastet innhold skal lagres',
			'settings.downloadLocationDefault' => 'Standard (App-lagring)',
			'settings.downloadLocationCustom' => 'Egendefinert plassering',
			'settings.selectFolder' => 'Velg mappe',
			'settings.resetToDefault' => 'Tilbakestill til standard',
			'settings.currentPath' => ({required Object path}) => 'Gjeldende: ${path}',
			'settings.downloadLocationChanged' => 'Nedlastingsplassering endret',
			'settings.downloadLocationReset' => 'Nedlastingsplassering tilbakestilt til standard',
			'settings.downloadLocationInvalid' => 'Valgt mappe er ikke skrivbar',
			'settings.downloadLocationPickerUnavailable' => 'Mappevalg er ikke tilgjengelig på denne enheten',
			'settings.downloadOnWifiOnly' => 'Last bare ned via Wi-Fi',
			'settings.downloadOnWifiOnlyDescription' => 'Forhindre nedlasting via mobildata',
			'settings.downloadWifiScope' => 'Gjelder alle profiler og nedlastinger på denne enheten.',
			'settings.autoRemoveWatchedDownloads' => 'Fjern avspilte nedlastinger automatisk',
			'settings.autoRemoveWatchedDownloadsDescription' => 'Slett avspilte nedlastinger automatisk',
			'settings.cellularDownloadBlocked' => 'Nedlastinger er blokkert på mobilnett. Bruk Wi-Fi eller endre innstillingen.',
			'settings.maxVolume' => 'Maksvolum',
			'settings.maxVolumeDescription' => 'Tillat volumforsterkning over 100 % for medier med lavt lydnivå',
			'settings.maxVolumePercent' => ({required Object percent}) => '${percent} %',
			'settings.discordRichPresence' => 'Discord-aktivitet',
			'settings.discordRichPresenceDescription' => 'Vis hva du ser på Discord',
			'settings.services' => 'Tjenester',
			'settings.servicesDescription' => 'Koble til Trakt, MyAnimeList, Seerr og mer',
			'settings.manageLibrariesDescription' => 'Omorganiser og skjul biblioteker',
			'settings.companionRemoteServer' => 'Fjernkontrollserver',
			'settings.companionRemoteServerDescription' => 'La mobilenheter på nettverket styre denne appen',
			'settings.companionRemoteServerStartFailed' => 'Kunne ikke starte fjernkontrollserveren',
			'settings.companionRemoteServerStopFailed' => 'Kunne ikke stoppe fjernkontrollserveren',
			'settings.autoPip' => 'Automatisk bilde-i-bilde',
			'settings.autoPipDescription' => 'Åpne bilde-i-bilde når du forlater appen under avspilling',
			'settings.matchContentFrameRate' => 'Tilpass innholdets bildefrekvens',
			'settings.matchContentFrameRateDescription' => 'Tilpass skjermens oppdateringsfrekvens til videoinnhold',
			'settings.matchContentResolution' => 'Tilpass til innholdets oppløsning',
			'settings.matchContentResolutionDescription' => 'Bytter skjermen til videoens opprinnelige oppløsning, slik at TV-en tar seg av oppskaleringen. Menyer og undertekster skaleres også opp under avspilling',
			'settings.matchRefreshRate' => 'Tilpass oppdateringsfrekvens',
			'settings.matchRefreshRateDescription' => 'Tilpass skjermens oppdateringsfrekvens i fullskjerm',
			'settings.matchDynamicRange' => 'Tilpass dynamikkområde',
			'settings.matchDynamicRangeDescription' => 'Slå på HDR for HDR-innhold, og deretter tilbake til SDR',
			'settings.displaySwitchDelay' => 'Forsinkelse ved skjermbytte',
			'settings.tunneledPlayback' => 'Tunnelert avspilling',
			'settings.tunneledPlaybackDescription' => 'Bruk videotunneling. Slå av hvis HDR-avspilling viser svart video eller bevegelser hakker.',
			'settings.audioPassthrough' => 'Direkte lydutgang',
			'settings.audioPassthroughDescription' => 'Send Dolby/DTS-lyd til mottakeren eller TV-en uten omkoding, slik at surroundlyd bevares. Slå av hvis du ikke har lyd.',
			'settings.audioPassthroughDescriptionApple' => 'Bruk Apples innebygde Dolby-dekoder for Dolby Digital Plus, inkludert Atmos. DTS og TrueHD spilles fortsatt av som flerkanals PCM. Slå av hvis du ikke har lyd.',
			'settings.audioPassthroughDescriptionAppleSpatial' => 'Bruk Apples opprinnelige Dolby-dekoder for Dolby Digital Plus, inkludert Atmos. På iOS, iPadOS og tvOS 26 eller nyere spiller TrueHD Atmos og DTS:X av som romlig lyd. Andre DTS- og TrueHD-spor spilles av som flerkanals PCM. Slå av hvis du ikke har lyd.',
			'settings.audioPassthroughOverriddenByNormalization' => 'Av mens lydstyrkenormalisering er på',
			'settings.audioChannelLimit' => 'Lydkanaler',
			'settings.audioChannelLimitDescription' => 'Bland dekodet lyd ned for høyttalere, hodetelefoner eller HDMI-oppsett som ikke kan spille av alle kanaler',
			'settings.audioChannelLimitOriginal' => 'Original',
			'settings.audioChannelLimitOriginalDescription' => 'Spill av hver kanal i sporet',
			'settings.audioChannelLimitSurround51' => 'Opp til 5.1',
			'settings.audioChannelLimitSurround51Description' => 'Bland 7.1 ned til 5.1 for TV-er og mottakere som bare tar 5,1 PCM. Passthrough er upåvirket.',
			'settings.audioChannelLimitStereo' => 'Stereo',
			'settings.audioChannelLimitStereoDescription' => 'Miks ned til to kanaler for stereohøyttalere eller hodetelefoner. Slår av gjennomføring.',
			'settings.downmixCenterBoost' => 'Forsterkning av senterkanal',
			'settings.downmixCenterBoostValue' => ({required Object db}) => '${db} dB',
			'settings.downmixCenterBoostLabel' => 'Forsterkning (dB)',
			'settings.downmixCenterBoostShort' => 'dB',
			'settings.audioDownmixNormalize' => 'Normaliser lydstyrke ved nedmiks',
			'settings.audioDownmixNormalizeDescription' => 'Senker miksen for å unngå klipping. Slå av for å beholde originalvolumet (høye scener kan forvrenges).',
			'settings.dvConversionMode' => 'Dolby Vision-konvertering',
			'settings.dvConversionModeDescription' => 'Velg hvordan filer med Dolby Vision-profil 7 håndteres.',
			'settings.dvConversionAuto' => 'Automatisk',
			'settings.dvConversionNative' => 'Nativ / deaktivert',
			'settings.dvConversionDv81' => 'P7 → P8.1',
			'settings.dvConversionHevcStrip' => 'P7 → HEVC',
			'settings.dvConversionAutoDescription' => 'Oppdag enhetens egenskaper og bruk vanlig reserveoppførsel',
			'settings.dvConversionNativeDescription' => 'Tving opprinnelig DV7-avspilling og ikke prøv DV-konvertering på nytt',
			'settings.dvConversionDv81Description' => 'Tving direkte RPU-konvertering til Dolby Vision-profil 8.1',
			'settings.dvConversionHevcStripDescription' => 'Fjern Dolby Vision RPU/EL-lag og lever som vanlig HEVC',
			'settings.disableDolbyVision' => 'Deaktiver Dolby Vision',
			'settings.disableDolbyVisionDescription' => 'Spill av filens HDR10- eller HLG-lag i stedet for Dolby Vision når det finnes',
			'settings.hdrSdrConversion' => 'HDR til SDR-konvertering',
			'settings.hdrSdrConversionDescription' => 'Velg hva som konverterer HDR-video når skjermen ikke kan vise HDR.',
			'settings.hdrSdrConversionAuto' => 'Automatisk',
			'settings.hdrSdrConversionAutoDescription' => 'Enhet på Android 9 og nyere, spiller på eldre versjoner',
			'settings.hdrSdrConversionDevice' => 'Enhet',
			'settings.hdrSdrConversionDeviceDescription' => 'Enhetens videomaskinvare konverterer. Raskest, men fargene avhenger av enheten',
			'settings.hdrSdrConversionPlayer' => 'Spiller',
			'settings.hdrSdrConversionPlayerDescription' => 'Spilleren konverterer. Jevne farger, men 4K kan hakke på enkle TV-bokser',
			'settings.deinterlace' => 'Deinterlacing',
			'settings.deinterlaceDescription' => 'Fjern combing-artefakter fra interlaced video (kun mpv-spiller)',
			'settings.deinterlaceOff' => 'Av',
			'settings.deinterlaceOffDescription' => 'Vis interlaced video slik den er dekodet',
			'settings.deinterlaceVideo' => 'Video',
			'settings.deinterlaceVideoDescription' => 'Gjør hvert felt til en hel ramme. For videoopptak for TV, som sport, nyheter og konserter',
			'settings.deinterlaceFilm' => 'Film',
			'settings.deinterlaceFilmDescription' => 'Gjenopprett de originale rammene av film og animasjon telecined til 29,97 fps, vanlig på NTSC DVDer. Videoopptak for TV-stamming. Live TV bruker video',
			'settings.requireProfileSelectionOnOpen' => 'Spør om profil ved appåpning',
			'settings.requireProfileSelectionOnOpenDescription' => 'Vis profilvalg hver gang appen åpnes',
			'settings.forceTvMode' => 'Tving TV-modus',
			'settings.forceTvModeKeepTitle' => 'Beholde TV-layout?',
			'settings.forceTvModeKeepBody' => ({required Object seconds}) => 'TV-layout er designet for fjernkontroller. Gå tilbake til normal layout i ${seconds} s.',
			'settings.forceTvModeKeepConfirm' => 'Behold TV-layout',
			'settings.forceTvModeReverted' => 'TV-layout tilbakestilt',
			'settings.forceTvModeDescription' => 'Tving TV-oppsett. For enheter som ikke oppdages automatisk. Krever omstart.',
			'settings.classicDesktopLayout' => 'Klassisk skrivebordslayout',
			'settings.classicDesktopLayoutDescription' => 'Bruk skrivebordsoppsettet med sidenavigasjon i stedet for TV-oppsettet',
			'settings.startInFullscreen' => 'Start i fullskjerm',
			'settings.startInFullscreenDescription' => 'Åpne Luroka i fullskjermmodus ved oppstart',
			'settings.exitFullscreenOnPlayerClose' => 'Avslutt fullskjerm ved lukking av avspiller',
			'settings.exitFullscreenOnPlayerCloseDescription' => 'Avslutt fullskjerm automatisk når videospilleren lukkes',
			'settings.autoHidePerformanceOverlay' => 'Skjul ytelsesoverlegg automatisk',
			'settings.autoHidePerformanceOverlayDescription' => 'Ton ytelsesoverlegget ut sammen med avspillingskontrollene',
			'settings.showNavBarLabels' => 'Vis etiketter i navigasjonsfeltet',
			'settings.showNavBarLabelsDescription' => 'Vis tekstetiketter under ikonene i navigasjonsfeltet',
			'settings.startupSection' => 'Startseksjon',
			'settings.showExploreTab' => 'Vis Oppdag-fanen',
			'settings.showExploreTabDescription' => 'Vis Oppdag-fanen med innhold fra Plex Discover og tilkoblede sporingstjenester',
			'settings.liveTvDefaultFavorites' => 'Vis favorittkanaler som standard',
			'settings.liveTvDefaultFavoritesDescription' => 'Vis bare favorittkanaler når du åpner Direkte-TV',
			'settings.general' => 'Generelt',
			'settings.generalDescription' => 'Språk, oppstart og vindusatferd',
			'settings.languageAndRegion' => 'Språk og region',
			'settings.startup' => 'Oppstart',
			'settings.display' => 'Skjerm',
			'settings.libraryAndCards' => 'Bibliotek og kort',
			'settings.homeScreen' => 'Hjemmeskjerm',
			'settings.navigation' => 'Navigering',
			'settings.window' => 'Vindu',
			'settings.liveTv' => 'Direkte-TV',
			'settings.player' => 'Spiller',
			'settings.videoAndDisplay' => 'Video og skjerm',
			'settings.audio' => 'Lyd',
			'settings.quality' => 'Kvalitet',
			'settings.subtitles' => 'Undertekster',
			'settings.seekAndTiming' => 'Spoling og tidsinnstillinger',
			'settings.behavior' => 'Oppførsel',
			'settings.gestures' => 'Bevegelser',
			'settings.gestureBrightnessSwipe' => 'Lysstyrke-sveip',
			'settings.gestureBrightnessSwipeDescription' => 'Sveip opp eller ned på venstre kant for å justere lysstyrken',
			'settings.gestureVolumeSwipe' => 'Volum-sveip',
			'settings.gestureVolumeSwipeDescription' => 'Sveip opp eller ned på høyre kant for å justere volumet',
			'settings.gesturePinchToZoom' => 'Klyp for å zoome',
			'settings.gesturePinchToZoomDescription' => 'Klyp på videoen for å zoome inn eller ut',
			'settings.rememberBrightnessLevel' => 'Husk lysstyrkenivå',
			'settings.rememberBrightnessLevelDescription' => 'Start avspilling med lysstyrken som ble satt med det siste sveipet',
			'settings.controls' => 'Kontroller',
			'settings.rememberPlayerChanges' => 'Husk endringer i spilleren',
			'settings.rememberPlayerChangesDescription' => 'Hvor en endring under avspilling lagres og brukes på nytt',
			'settings.scopePlaybackSpeed' => 'Avspillingshastighet',
			'settings.scopeShaderPreset' => 'Forhåndsinnstilling for skyggelegging',
			'settings.scopeAspectRatio' => 'Sideforhold',
			'settings.scopeSyncOffsets' => 'Synkronisering av lyd og undertekster',
			'settings.playerScopeOff' => 'Ikke lagre',
			'settings.playerScopeGlobal' => 'Overalt',
			'settings.playerScopeLibrary' => 'Per bibliotek',
			'settings.playerScopeTitle' => 'Per serie eller film',
			'settings.exportDialogTitle' => 'Eksporter Luroka-innstillinger',
			'settings.velvetHourTheme' => 'Velvet Hour',
			'settings.backdropBrightness' => 'Lysstyrke for bakgrunn',
			'settings.backdropBrightnessDescription' => 'Juster skyggeleggingen over bilder på hjem- og tittelsider. Standard er 100 %.',
			'settings.showEarlyNextEpisode' => 'Vis neste episode før den nåværende er ferdig',
			'settings.showEarlyNextEpisodeDescription' => 'Vis neste episode under rulleteksten eller i de siste 30 sekundene.',
			'themeEditor.builtIn' => 'Innebygd',
			'themeEditor.presets' => 'Forhåndsinnstillinger',
			'themeEditor.custom' => 'Egendefinert',
			'themeEditor.customEmpty' => 'Ikke opprettet ennå',
			'themeEditor.editCustom' => 'Rediger tilpasset tema',
			'themeEditor.editCustomDescription' => 'Velg hver farge selv',
			'themeEditor.locked' => 'Lås opp med Supporter',
			'themeEditor.savedLocked' => 'Lagret — låses opp med Supporter',
			'themeEditor.title' => 'Egendefinert tema',
			'themeEditor.startFrom' => 'Start fra',
			'themeEditor.startFromDescription' => 'Kopier alle farger fra et annet tema',
			'themeEditor.colors' => 'Farger',
			'themeEditor.preview' => 'Forhåndsvisning',
			'themeEditor.slots.bg' => 'Bakgrunn',
			'themeEditor.slots.surface' => 'Overflate',
			'themeEditor.slots.outline' => 'Disposisjon',
			'themeEditor.slots.text' => 'Tekst',
			'themeEditor.slots.textMuted' => 'Sekundær tekst',
			'themeEditor.slots.accent' => 'Aksent',
			'themeEditor.opacity' => 'Opasitet',
			'themeEditor.hexHint' => '#RRGGBB eller #AARRGGBB',
			'themeEditor.fromOtherThemes' => 'Fra andre temaer',
			'themeEditor.swatchLabel' => ({required Object theme, required Object color}) => '${theme} ${color}',
			'themeEditor.contrast.textOnBg' => 'Tekst på bakgrunn',
			'themeEditor.contrast.textOnSurface' => 'Tekst på overflaten',
			'themeEditor.contrast.textMutedOnBg' => 'Sekundær tekst på bakgrunn',
			'themeEditor.contrast.textMutedOnSurface' => 'Sekundærtekst på overflaten',
			'themeEditor.contrast.accentOnBg' => 'Aksent på bakgrunn',
			'themeEditor.contrast.accentOnSurface' => 'Aksent på overflaten',
			'themeEditor.contrast.labelOnAccent' => 'Knappeetikett på aksent',
			'themeEditor.lowContrast' => ({required Object pair, required Object ratio, required Object minimum}) => '${pair}: ${ratio}:1, under anbefalt ${minimum}:1',
			'themeEditor.discardTitle' => 'Vil du forkaste endringer?',
			'themeEditor.discardMessage' => 'Ulagrede fargeendringer vil gå tapt.',
			'themeEditor.discard' => 'Kast',
			'themeEditor.previewCardTitle' => ({required Object number}) => 'Episode ${number}',
			'themeEditor.previewCardSubtitle' => ({required Object minutes}) => '${minutes} min igjen',
			'themeEditor.previewSwitch' => 'Automatisk avspilling',
			'themeEditor.previewMutedText' => 'Sekundærtekst lyder slik',
			'seriesBrowser.oneEpisode' => '1 episode',
			'seriesBrowser.watchedCount' => ({required Object count}) => '${count} sett',
			'seriesBrowser.episodeCount' => ({required Object count}) => '${count} episoder',
			'seriesBrowser.episodesFor' => ({required Object season}) => '${season} · Episoder',
			'seriesBrowser.enterHint' => 'Velg: åpen sesong · ↓: episoder',
			'titlePage.genre' => 'Sjanger',
			'titlePage.remaining' => ({required Object time}) => '${time} gjenstår',
			'titlePage.continueEpisode' => ({required Object season, required Object episode}) => 'Fortsett S${season} E${episode}',
			'titlePage.watchlist' => 'Overvåkningsliste',
			'titlePage.more' => 'Mer',
			'tvMenus.appearanceDescription' => 'Tema, skjermmarger og plakater',
			'lurokaPlayer.title' => 'Spillerinnstillinger',
			'lurokaPlayer.watch' => 'Se på',
			'lurokaPlayer.watchDescription' => 'Sett tempoet, slapp av og bestem hva som skal spilles videre.',
			'lurokaPlayer.picture' => 'Bildeinnstillinger',
			'lurokaPlayer.pictureDescription' => 'Zoom, HDR og videobehandling',
			'lurokaPlayer.sound' => 'Lyd og undertekster',
			'lurokaPlayer.audioSettings' => 'Lydinnstillinger',
			'lurokaPlayer.soundDescription' => 'Timing, volum og lydutgang',
			'lurokaPlayer.chooseTracks' => 'Velg språk og undertekstspor',
			'lurokaPlayer.tools' => 'Avansert',
			'lurokaPlayer.toolsDescription' => 'Avspillingsinformasjon og diagnostikk',
			'lurokaPlayer.preferences' => 'Avspillingspreferanser',
			'lurokaPlayer.preferencesDescription' => 'Din kino, dine standarder. Start med lyd og bildetekster, finjuster deretter strømming og skjermen.',
			'lurokaPlayer.streamPreferences' => 'Streaming kvalitet',
			'lurokaPlayer.displayPreferences' => 'Skjerm',
			'lurokaPlayer.enginePreferences' => 'Avanserte spilleralternativer',
			'lurokaPlayer.seekPreferences' => 'Søker',
			'lurokaPlayer.watchPreferences' => 'Autoavspilling og hopping',
			'lurokaPlayer.rememberPreferences' => 'Husk preferanser',
			'lurokaSettings.quickSetup' => 'Rask oppsett',
			'lurokaSettings.quickSetupDescription' => 'Begynn med det viktigste: jevnere TV-surfing, komfortabel skjermtilpasning, hjemmeoppsett og avspillingspreferanser.',
			'lurokaSettings.experience' => 'Din erfaring',
			'lurokaSettings.experienceDescription' => 'Få Luroka til å føles riktig: utseende, språk, avspilling, biblioteker og skjermtid.',
			'lurokaSettings.remoteHint' => '↑ ↓ Bla gjennom kategorier · → / Velg Åpne alternativer · ← Gå tilbake til kategorier',
			'playerChrome.browse' => 'Kapitler og kø',
			'playerChrome.backToPlayback' => 'Tilbake til avspilling',
			'playerChrome.nowPlaying' => 'SPILLER NÅ',
			'playerChrome.options' => 'SPILLERALTERNATIVER',
			'tvLayout.screenMargins' => 'TV-skjermmarger',
			'tvLayout.screenMarginsDescription' => 'Krymp appens kanter hvis TV-en din kutter av en del av bildet',
			'tvLayout.screenMarginsDefault' => '0 % (standard)',
			'studios.exploreStudio' => ({required Object name}) => 'Utforsk ${name}',
			'studios.browseStudio' => 'Bla gjennom studioet',
			'studios.checkingCopies' => 'Sjekker andre biblioteker... Velg en kjent kopi når som helst.',
			'studios.incompleteCopies' => 'Noen biblioteker kunne ikke sjekkes. Velg en kjent kopi eller avbryt og prøv på nytt.',
			'studios.partialFavorites' => 'Noen favoritter kunne ikke lastes inn. Velg Oppdater for å prøve på nytt.',
			'studios.copyLookupFailedTitle' => 'Kunne ikke sjekke alle kopier',
			'studios.copyLookupFailedMessage' => 'Noen biblioteker svarte ikke. Du kan åpne en av kopiene som allerede er funnet eller avbryte og prøve på nytt.',
			'studios.openKnownCopies' => 'Vis kjente kopier',
			'studios.browseAll' => 'Bla gjennom alle',
			'studios.titleCount' => ({required Object count}) => '${count} titler',
			'studios.topRated' => 'Topp karakter',
			'studios.mostWatched' => 'Mest sett i biblioteket ditt',
			'studios.collection' => 'STUDIO SAMLING',
			'studios.loadedTitles' => ({required Object count}) => '${count}-titler lastet',
			'studios.sort' => 'Sorter titler',
			'studios.sortTitleAscending' => 'Tittel A–Å',
			'studios.sortTitleDescending' => 'Tittel Z–A',
			'studios.sortNewest' => 'Nyeste utgivelse',
			'studios.sortOldest' => 'Eldste utgivelse',
			'studios.sortAdded' => 'Nylig lagt til',
			'studios.sortEpisodeAdded' => 'Nylig lagt til episode',
			'studios.sortRating' => 'Høyest rangert',
			'studios.title' => 'Bla etter Studio',
			'studios.all' => 'Alle',
			'studios.movies' => 'Filmer',
			'studios.shows' => 'TV-programmer',
			'studios.loadMore' => 'Last inn flere titler',
			'studios.empty' => 'Ingen samsvarende titler i de for øyeblikket synlige bibliotekene dine.',
			'studios.retry' => 'Kunne ikke laste inn flere titler – velg for å prøve på nytt',
			'studios.description' => 'Utforsk filmer og serier fra dette studioet i bibliotekene dine.',
			'dashboard.previousFeature' => 'Tidligere omtalt tittel',
			'dashboard.nextFeature' => 'Neste omtalte tittel',
			'dashboard.cinemaHome' => 'HJEM',
			'dashboard.episodeFallback' => 'TV-episode',
			'dashboard.timeLeft' => ({required Object minutes}) => '${minutes} min igjen',
			'dashboard.timeLeftHours' => ({required Object hours, required Object minutes}) => '${hours}h ${minutes}m igjen',
			'dashboard.spoilerHidden' => 'Episodedetaljer skjult av spoilerpreferansen din.',
			'dashboard.synopsisUnavailable' => 'Åpne Detaljer for å se mer om denne tittelen.',
			'dashboard.yourSpace' => 'DIN PLASS',
			'dashboard.title' => 'Din kino.',
			'dashboard.subtitle' => 'Fortsett en historie, eller finn den neste.',
			'dashboard.featured' => 'UTVALGT AV LUROKA',
			'dashboard.jumpBackIn' => 'Fortsett å se',
			'dashboard.episodeLabel' => ({required Object season, required Object episode}) => 'S${season} · E${episode}',
			'dashboard.anotherPick' => 'Et annet valg',
			'dashboard.exploreSeries' => 'Utforsk serier',
			'dashboard.showFeatured' => 'Fremhevet på Hjem',
			'dashboard.showFeaturedDescription' => 'Vis fremhevede filmer og serier øverst på Hjem.',
			'lurokaCatalog.aboutPerson' => 'I SPYLELYSET',
			'lurokaCatalog.biographyUnavailable' => 'En biografi er ikke tilgjengelig fra denne serveren.',
			'lurokaCatalog.filmography' => 'Filmer og serier i bibliotekene dine',
			'lurokaCatalog.recommended' => 'Oppdag',
			'lurokaCatalog.browse' => 'Alle titler',
			'lurokaCatalog.collections' => 'Samlinger',
			'lurokaCatalog.browseHint' => 'Utforsk katalogen din. Form utvalget med filtre og sortering.',
			'lurokaCatalog.recommendedHint' => 'Finn din neste historie',
			'lurokaCatalog.details' => 'Bak historien',
			'referenceDetails.oneEpisodeLeft' => '1 episode igjen',
			'referenceDetails.playAll' => 'Spill alle',
			'referenceDetails.present' => 'Tilstede',
			'referenceDetails.continuing' => 'Fortsetter',
			'referenceDetails.upNext' => 'Neste',
			'referenceDetails.episodesLeft' => ({required Object count}) => '${count} episoder igjen',
			'lurokaThemes.patina' => 'Patina',
			'lurokaThemes.afterimage' => 'Etterbilde',
			'lurokaThemes.letterpress' => 'Boktrykk',
			'lurokaThemes.title' => 'Luroka kinopaletter',
			'lurokaThemes.coral' => 'Korall',
			'lurokaThemes.ocean' => 'Hav',
			'lurokaThemes.jade' => 'Jade',
			'lurokaThemes.amethyst' => 'Ametyst',
			'lurokaThemes.silverScreen' => 'Sølvlerret',
			'lurokaThemes.blackCherry' => 'Svart kirsebær',
			'lurokaThemes.darkThemes' => 'Etter mørkets frembrudd',
			'lurokaThemes.lightThemes' => 'Dagslys',
			'lurokaThemes.moreThemes' => 'Flere temaer',
			'lurokaThemes.moreThemesDescription' => 'Bla gjennom flere paletter og egendefinerte farger',
			'lurokaThemes.obsidian' => 'Obsidian',
			'lurokaThemes.nocturne' => 'Nocturne',
			'lurokaThemes.burgundy' => 'Burgund',
			'lurokaThemes.slate' => 'Skifer',
			'lurokaThemes.espresso' => 'Espresso',
			'lurokaThemes.pearl' => 'Perle',
			'lurokaThemes.linen' => 'Lin',
			'lurokaThemes.sunrise' => 'Soloppgang',
			'lurokaThemes.coastal' => 'Kystnære',
			'lurokaThemes.latte' => 'Latte',
			'lurokaThemes.sage' => 'Salvie',
			'lurokaThemes.lavender' => 'Lavendel',
			'customPerformance.title' => 'Ytelse og effekter',
			'customPerformance.fireStickMode' => 'Lavstrøms enhetsmodus',
			'customPerformance.description' => 'Bruk reduserte effekter, statiske bakgrunner, kunstverk begrenset til 720p og en 40 MiB bildebuffer. Mens aktivert, overstyrer dette visuelle effekter; Hvis du slår den av, gjenoppretter du preferansen for visuelle effekter.',
			'customPerformance.detailsTitle' => 'Ytelsesdetaljer',
			'customPerformance.details' => 'Aktive effekter, bildebuffergrense og målinger av nettlesingsytelse',
			'customPerformance.effectsTier' => 'Aktive effekter nivå',
			'customPerformance.imageCache' => 'Bildebuffergrense',
			'customPerformance.measurement' => 'Nettlesermåling',
			'customPerformance.measureInstructions' => 'Start en 20-sekunders prøve, gå tilbake til Hjem, og bla gjennom med fjernkontrollen. Gå tilbake hit for å se resultatene. Gjenta de samme handlingene med modusen på og av for å sammenligne. Dette måler Flutter UI-arbeid, ikke videodekoderytelse.',
			'customPerformance.startSample' => 'Start 20-sekunders prøve',
			'customPerformance.stopSample' => 'Fullfør prøven nå',
			'customPerformance.sampling' => 'Prøvetaking — gå tilbake til Hjem og bla. Resultatene vil bli oppbevart her.',
			'customPerformance.frames' => 'Rammer samplet',
			'customPerformance.slowFrames' => 'Rammer over budsjett',
			'customPerformance.buildP95' => 'Byggetid for brukergrensesnitt (95. persentil)',
			'customPerformance.rasterP95' => 'Rastertid (95. persentil)',
			'customPerformance.frameBudget' => 'Budsjett per ramme',
			'customPerformance.processMemory' => 'App prosessminne ved prøveenden',
			'customPerformance.noFrames' => 'Ingen gjengitte rammer ble fanget. Start en annen prøve og bla gjennom appen.',
			'homeLayout.upcomingRestoreHint' => 'Du kan gjenopprette serien senere under Tilpass hjem.',
			'homeLayout.hideUpcoming' => 'Skjul fra kommende episoder',
			'homeLayout.hiddenUpcoming' => 'Serier skjult fra kommende episoder',
			'homeLayout.noHiddenUpcoming' => 'Ingen skjulte serier',
			'homeLayout.manageStudios' => 'Velg og bestill studioer',
			'homeLayout.manageStudiosDescription' => 'Velg hvilke studioer som skal vises for denne profilen, og ordne rekkefølgen deres.',
			'homeLayout.studioUnavailable' => 'Bare studioer som finnes i de valgte bibliotekene dine vises på Home.',
			'homeLayout.showAllStudios' => 'Vis alle studioene',
			'homeLayout.hideAllStudios' => 'Skjul alle studioene',
			'homeLayout.reorderStudio' => 'Endre studiorekkefølge',
			'homeLayout.tvSpotlightStyle' => 'Spotlight-stil',
			'homeLayout.immersiveCinema' => 'Kinoopplevelse',
			'homeLayout.livingSpotlight' => 'Levende Spotlight',
			'homeLayout.landscapeCards' => 'Liggende',
			'homeLayout.posterCards' => 'Plakater',
			'homeLayout.episodeThumbnails' => 'Episodebilder i Fortsett å se',
			'homeLayout.episodeThumbnailsDescription' => 'Vis episodebilder i stedet for serie- eller sesongplakater i Fortsett å se og Neste opp.',
			'homeLayout.spotlightSource' => 'Kilde for fremhevet innhold',
			'homeLayout.spotlightSourceDescription' => 'For You bruker denne profilens visningsaktivitet på denne enheten, sammen med favoritter og bibliotektitler.',
			'homeLayout.spotlightForYou' => 'For deg',
			'homeLayout.spotlightForYouDescription' => 'En blanding av det du ser på, favoritter, nye tillegg og trender, ved å bruke denne profilens seeraktivitet på denne enheten.',
			'homeLayout.spotlightTrending' => 'På vei opp',
			'homeLayout.spotlightTrendingDescription' => 'Populære filmer og serier i bibliotekene dine.',
			'homeLayout.spotlightContinue' => 'Fortsett å se',
			'homeLayout.spotlightContinueDescription' => 'Titler du har startet og episoder du kan fortsette.',
			'homeLayout.spotlightFavorites' => 'Fra dine favoritter',
			'homeLayout.spotlightInspired' => 'Inspirert av visningen din',
			'homeLayout.spotlightNextUp' => 'Neste opp',
			'homeLayout.title' => 'Tilpass hjemmet',
			'homeLayout.description' => 'Velg rekkefølge og synlighet for denne profilen. Velg en rad for å flytte eller skjule den.',
			'homeLayout.rows' => 'Hjem-rader',
			'homeLayout.progressLayout' => 'Fortsett å se og neste opp',
			'homeLayout.progressCombined' => 'Kombinert i en rad',
			'homeLayout.progressSeparate' => 'Separate rader',
			'homeLayout.progressDescription' => 'Separat Next Up når det støttes av serveren. Andre servere forblir kombinert.',
			'homeLayout.visible' => 'Synlig',
			'homeLayout.hidden' => 'Skjult',
			'homeLayout.showRow' => 'Vis rad',
			'homeLayout.hideRow' => 'Skjul rad',
			'homeLayout.moveUp' => 'Flytt opp',
			'homeLayout.moveRow' => 'Flytt rad',
			'homeLayout.moveToTop' => 'Flytt øverst',
			'homeLayout.moveToBottom' => 'Flytt nederst',
			'homeLayout.undo' => 'Angre',
			'homeLayout.serverArt' => 'Foretrekk bilder fra serveren',
			'homeLayout.minimal' => 'Minimal',
			'homeLayout.addRow' => 'Legg til rad',
			'homeLayout.cardStyle' => 'Kortstil',
			'homeLayout.rowSearch' => 'Finn en rad',
			'homeLayout.progressHelp' => 'Fortsett med filmer og episoder du ikke har sett ferdig. Neste viser neste episode i en serie. Vis dem samlet eller på hver sin rad.',
			'homeLayout.windowDays' => ({required Object count}) => '${count} dager',
			'homeLayout.moveDown' => 'Flytt ned',
			'homeLayout.pinnedCollections' => 'Festede samlinger',
			'homeLayout.pinInstructions' => 'Åpne en samlings meny og velg Pin til Hjem. Velg en festet samling her for å fjerne snarveien.',
			'homeLayout.pinCollection' => 'Pin hjem',
			'homeLayout.unpinCollection' => 'Løsne fra hjemmet',
			'homeLayout.reset' => 'Gjenopprett standardrader',
			'homeLayout.resetDescription' => 'Vil du gjenopprette den opprinnelige rekkefølgen og vise alle radene for denne profilen? De festede samlingene dine beholdes.',
			'homeLayout.saveFailed' => 'Kunne ikke lagre hjemmeoppsettet. Vennligst prøv igjen.',
			'homeLayout.emptyHint' => 'Rader kan være skjult. Åpne Tilpass Hjem for å vise dem igjen.',
			'homeLayout.upcomingEpisodes' => 'Kommende episoder',
			'homeLayout.upcomingFavorites' => 'Favoritter',
			_ => null,
		} ?? switch (path) {
			'homeLayout.upcomingWatched' => 'Tidligere sett',
			'homeLayout.upcomingBoth' => 'Favoritter og tidligere sett',
			'homeLayout.upcomingWatchedFavorites' => 'Favoritter med seerhistorikk',
			'homeLayout.upcomingAll' => 'Alle serier',
			'homeLayout.upcomingOff' => 'Av',
			'homeLayout.airDate' => ({required Object date}) => 'Sendes: ${date}',
			'homeLayout.upcomingHint' => 'Kommende sendetider sjekkes bare i bakgrunnen når denne raden er aktivert. Resultatene er begrenset og er kanskje ikke tilgjengelige på serveren ennå.',
			'screenTime.title' => 'Skjermtid',
			'screenTime.description' => 'Se tiden brukt på å se video på denne profilen',
			'screenTime.today' => 'I dag',
			'screenTime.thisWeek' => 'Denne uken',
			'screenTime.thisMonth' => 'Denne måneden',
			'screenTime.lessThanMinute' => '< 1 min',
			'screenTime.minutes' => ({required Object count}) => '${count} min',
			'screenTime.hours' => ({required Object count}) => '${count} hr',
			'screenTime.hoursMinutes' => ({required Object hours, required Object minutes}) => '${hours} t ${minutes} min',
			'activityStats.title' => 'Viser statistikk',
			'activityStats.period' => 'Periode',
			'activityStats.last7Days' => '7 dager',
			'activityStats.last30Days' => '30 dager',
			'activityStats.last90Days' => '90 dager',
			'activityStats.thisYear' => 'år',
			'activityStats.allTime' => 'Alle',
			'activityStats.heroAllTime' => 'Hele tiden',
			'activityStats.heroDailyAverage' => 'Daglig gjennomsnitt',
			'activityStats.consistency' => 'Konsistens',
			'activityStats.currentStreak' => 'Nåværende rekke',
			'activityStats.dayCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n, one: '${n} dag', other: '${n} dager', ), 
			'activityStats.longestStreak' => 'Lengste rekke',
			'activityStats.bestDay' => 'Beste dagen',
			'activityStats.bestWeek' => 'Beste uke',
			'activityStats.trendTitle' => 'Se tid',
			'activityStats.trendToday' => 'I dag',
			'activityStats.gapDetail' => ({required Object stat, required Object range}) => '${stat} på ${range}',
			'activityStats.patternsTitle' => 'Mønstrene dine',
			'activityStats.mostlyKind' => ({required Object kind}) => 'For det meste ${kind}',
			'activityStats.weekdayTitle' => 'Etter ukedag',
			'activityStats.hoursTitle' => 'Etter tid på døgnet',
			'activityStats.amLabel' => 'AM',
			'activityStats.pmLabel' => 'PM',
			'activityStats.kindsTitle' => 'Etter kategori',
			'activityStats.kindMovie' => 'Filmer',
			'activityStats.kindTv' => 'TV',
			'activityStats.kindLiveTv' => 'Direktesendt TV',
			'activityStats.kindMusic' => 'Musikk',
			'activityStats.kindOther' => 'Annet',
			'activityStats.topTitlesTitle' => 'Mest sett',
			'activityStats.sessionsTitle' => 'Nylige økter',
			'activityStats.recentViewingTitle' => 'Nylig visning',
			'activityStats.recentViewingHint' => 'Total tid sett i den valgte perioden. Datoer viser siste visning.',
			'activityStats.showMore' => 'Vis mer',
			'activityStats.sessionNoTitle' => 'Uidentifisert avspilling',
			'activityStats.emptyTitle' => 'Ingenting her ennå',
			'activityStats.emptyBody' => 'Se på noe, og statistikken din vil bygge seg opp her.',
			'activityStats.noDataInPeriod' => 'Ingen avspilling tatt opp i denne perioden.',
			'activityStats.patternsTab' => 'Mønstre',
			'activityStats.moviesFilter' => 'Filmer',
			'activityStats.episodesFilter' => 'Episoder',
			'activityStats.datesFilter' => 'Datoer',
			'activityStats.titlesPlayed' => ({required Object count}) => '${count} titler spilt av · episoder telles separat',
			'activityStats.previousPeriod' => 'Forrige periode',
			'activityStats.lifetimeSummary' => ({required Object total, required Object average}) => 'Totalt: ${total} · Daglig gjennomsnitt: ${average}',
			'activityStats.dailyAverage' => 'Daglig gjennomsnitt',
			'activityStats.allKinds' => 'Alle',
			'activityStats.titlesPlayedLabel' => 'Titler spilt av',
			'activityStats.ledgerScope' => 'Aktiviteten kommer fra denne profilens lokale avspillingslogg i Luroka. Serverens seerhistorikk og avspilling i andre apper er ikke inkludert.',
			'activityStats.chartScale' => ({required Object duration}) => 'Skala: 0 – ${duration}',
			'activityStats.gettingStarted' => 'Aktiviteten har så vidt begynt. Seermønstre vises etter noen aktive dager.',
			'activityStats.history' => 'Historikk',
			'activityStats.insufficientHistory' => 'Ikke nok historikk',
			'activityStats.monthlyRecap' => 'Månedsoversikt',
			'activityStats.noMatches' => 'Ingen visninger samsvarer med disse filtrene.',
			'activityStats.activeDays' => 'Aktive dager',
			'activityStats.measurementHint' => 'Tiden viser registrert avspilling, ikke fullførte titler.',
			'activityStats.historyError' => 'Kunne ikke laste historikken. Prøv igjen.',
			'activityStats.watchedPeriod' => 'Sett i denne perioden',
			'activityStats.monthWatched' => ({required Object duration}) => '${duration} sett denne måneden',
			'activityStats.drillDown' => 'Se aktivitet for disse datoene',
			'activityStats.searchHistory' => 'Søk i seerhistorikken',
			'activityStats.clearDates' => 'Fjern datoer',
			'activityStats.playedHint' => 'Episoder telles separat. Avspillingstid angir ikke om en tittel er fullført.',
			'activityStats.allHistory' => 'Se hele historikken',
			'activityStats.overview' => 'Oversikt',
			'search.bestMatch' => 'Beste treff',
			'search.voice' => 'Talesøk',
			'search.hint' => 'Søk i filmer, serier, musikk...',
			'search.tryDifferentTerm' => 'Prøv et annet søkeord',
			'search.searchYourMedia' => 'Søk i mediene dine',
			'search.enterTitleActorOrKeyword' => 'Skriv inn tittel, skuespiller eller nøkkelord',
			'search.people' => 'Folk',
			'search.recentSearches' => 'Nylige søk',
			'search.clearHistory' => 'Tøm historikk',
			'hotkeys.setShortcutFor' => ({required Object actionName}) => 'Angi snarvei for ${actionName}',
			'hotkeys.clearShortcut' => 'Fjern snarvei',
			'hotkeys.noShortcutSet' => 'Ingen snarvei satt',
			'hotkeys.currentShortcut' => 'Gjeldende snarvei:',
			'hotkeys.pressToRecord' => 'Velg for å registrere en snarvei',
			'hotkeys.recordingShortcut' => 'Trykk på snarveien nå',
			'hotkeys.actions.playPause' => 'Spill av/Pause',
			'hotkeys.actions.volumeUp' => 'Volum opp',
			'hotkeys.actions.volumeDown' => 'Volum ned',
			'hotkeys.actions.seekForward' => ({required Object seconds}) => 'Spol fremover (${seconds}s)',
			'hotkeys.actions.seekBackward' => ({required Object seconds}) => 'Spol bakover (${seconds}s)',
			'hotkeys.actions.fullscreenToggle' => 'Slå fullskjerm av/på',
			'hotkeys.actions.muteToggle' => 'Slå lyddemping av/på',
			'hotkeys.actions.subtitleToggle' => 'Slå undertekster av/på',
			'hotkeys.actions.audioTrackNext' => 'Neste lydspor',
			'hotkeys.actions.subtitleTrackNext' => 'Neste undertekstspor',
			'hotkeys.actions.chapterNext' => 'Neste kapittel',
			'hotkeys.actions.chapterPrevious' => 'Forrige kapittel',
			'hotkeys.actions.episodeNext' => 'Neste episode',
			'hotkeys.actions.episodePrevious' => 'Forrige episode',
			'hotkeys.actions.speedIncrease' => 'Øk hastighet',
			'hotkeys.actions.speedDecrease' => 'Reduser hastighet',
			'hotkeys.actions.speedReset' => 'Tilbakestill hastighet',
			'hotkeys.actions.zoomIn' => 'Zoom inn',
			'hotkeys.actions.zoomOut' => 'Zoom ut',
			'hotkeys.actions.zoomReset' => 'Tilbakestill zoom',
			'hotkeys.actions.subSeekNext' => 'Spol til neste undertekst',
			'hotkeys.actions.subSeekPrev' => 'Spol til forrige undertekst',
			'hotkeys.actions.shaderToggle' => 'Slå shadere av/på',
			'hotkeys.actions.skipMarker' => 'Hopp over intro/rulletekst',
			'hotkeys.actions.screenshot' => 'Ta skjermbilde',
			'fileInfo.title' => 'Filinformasjon',
			'fileInfo.overview' => 'Oversikt',
			'fileInfo.video' => 'Video',
			'fileInfo.audio' => 'Lyd',
			'fileInfo.subtitles' => 'Undertekster',
			'fileInfo.images' => 'Innebygde bilder',
			'fileInfo.dataStreams' => 'Datastrømmer',
			'fileInfo.lyrics' => 'Sangtekster',
			'fileInfo.file' => 'Fil',
			'fileInfo.attachments' => 'Vedlegg',
			'fileInfo.delivery' => 'Levering',
			'fileInfo.versionCounter' => ({required Object index, required Object count}) => 'Versjon ${index} av ${count}',
			'fileInfo.fileCounter' => ({required Object index, required Object count}) => 'Fil ${index} av ${count}',
			'fileInfo.noStreams' => 'Serveren rapporterte ingen strømmer for denne filen.',
			'fileInfo.copyPath' => 'Kopier bane',
			'fileInfo.pathCopied' => 'Filbane kopiert',
			'fileInfo.codec' => 'Kodek',
			'fileInfo.codecTag' => 'Codec-tagg',
			'fileInfo.resolution' => 'Oppløsning',
			'fileInfo.codedResolution' => 'Kodet oppløsning',
			'fileInfo.bitrate' => 'Bitrate',
			'fileInfo.frameRate' => 'Bildefrekvens',
			'fileInfo.rotation' => 'Rotasjon',
			'fileInfo.comment' => 'Kommentar',
			'fileInfo.audioDescription' => 'Lydbeskrivelse',
			'fileInfo.headerCompression' => 'Overskriftkomprimering',
			'fileInfo.sidecarFile' => 'Sidecar-fil',
			'fileInfo.transportTimestamp' => 'Transporttidsstempel',
			'fileInfo.displayOffset' => 'Visningsforskyvning',
			'fileInfo.previewFailureCode' => 'Forhåndsvisningsfeilkode',
			'fileInfo.previewRetries' => 'Nye forhåndsvisningsforsøk',
			'fileInfo.aspectRatio' => 'Sideforhold',
			'fileInfo.pixelAspectRatio' => 'Piksel-aspektforhold',
			'fileInfo.profile' => 'Profil',
			'fileInfo.level' => 'Nivå',
			'fileInfo.bitDepth' => 'Bitdybde',
			'fileInfo.pixelFormat' => 'Pikselformat',
			'fileInfo.colorSpace' => 'Fargerom',
			'fileInfo.colorRange' => 'Fargeområde',
			'fileInfo.colorPrimaries' => 'Fargeprimærer',
			'fileInfo.colorTransfer' => 'Fargeoverføring',
			'fileInfo.chromaSubsampling' => 'Krominansnedsampling',
			'fileInfo.chromaLocation' => 'Kroma-plassering',
			'fileInfo.scanType' => 'Skanningstype',
			'fileInfo.interlaced' => 'Interlaced',
			'fileInfo.anamorphic' => 'Anamorfisk',
			'fileInfo.referenceFrames' => 'Referanserammer',
			'fileInfo.dynamicRange' => 'Dynamisk omfang',
			'fileInfo.dolbyVision' => 'Dolby Vision',
			'fileInfo.dolbyVisionLevel' => 'Dolby Vision-nivå',
			'fileInfo.dolbyVisionVersion' => 'Dolby Vision-versjon',
			'fileInfo.dolbyVisionLayers' => 'Dolby Vision-lag',
			'fileInfo.baseLayerCompatibility' => 'Kompatibilitet for basislag',
			'fileInfo.avcBitstream' => 'AVC-bitstrøm',
			'fileInfo.nalLengthSize' => 'NAL-lengdestørrelse',
			'fileInfo.scalingMatrix' => 'Egendefinert skaleringsmatrise',
			'fileInfo.streamIdentifier' => 'Strømidentifikator',
			'fileInfo.streamIndex' => 'Strømindeks',
			'fileInfo.streamId' => 'Strøm-ID',
			'fileInfo.language' => 'Språk',
			'fileInfo.languageCode' => 'Språkkode',
			'fileInfo.streamTitle' => 'Spor-tittel',
			'fileInfo.channels' => 'Kanaler',
			'fileInfo.sampleRate' => 'Samplingsfrekvens',
			'fileInfo.spatialAudio' => 'Romlig lyd',
			'fileInfo.textBased' => 'Tekstbasert',
			'fileInfo.subtitleFormat' => 'Sidecar-format',
			'fileInfo.provider' => 'Tilbyder',
			'fileInfo.matchScore' => 'Match-poengsum',
			'fileInfo.externalDelivery' => 'Kan leveres separat',
			'fileInfo.sidecarPath' => 'Sidecar-bane',
			'fileInfo.sourceStream' => 'Kopiert fra',
			'fileInfo.temporary' => 'Midlertidig',
			'fileInfo.timeBase' => 'Tidsbase',
			'fileInfo.overallBitrate' => 'Total bitrate',
			'fileInfo.path' => 'Sti',
			'fileInfo.fileName' => 'Filnavn',
			'fileInfo.size' => 'Størrelse',
			'fileInfo.totalSize' => 'Total størrelse',
			'fileInfo.container' => 'Format',
			'fileInfo.duration' => 'Varighet',
			'fileInfo.previewThumbnails' => 'Forhåndsvisningsminiatyrer',
			'fileInfo.previewIndex' => 'Forhåndsvisningsindeks',
			'fileInfo.packetLength' => 'Pakkelengde',
			'fileInfo.filePresent' => 'Fil til stede',
			'fileInfo.fileReadable' => 'Lesbar for serveren',
			'fileInfo.streamPath' => 'Strømbane',
			'fileInfo.optimizedForStreaming' => 'Optimalisert for strømming',
			'fileInfo.has64bitOffsets' => '64-biters forskyvninger',
			'fileInfo.protocol' => 'Protokoll',
			'fileInfo.mediaType' => 'Mediatype',
			'fileInfo.sourceKind' => 'Kildetype',
			'fileInfo.optimizedVersion' => 'Optimalisert versjon',
			'fileInfo.optimizationTarget' => 'Optimaliseringsmål',
			'fileInfo.deletedAt' => 'Slettet',
			'fileInfo.remoteSource' => 'Ekstern kilde',
			'fileInfo.infiniteStream' => 'Uendelig strøm',
			'fileInfo.directPlay' => 'Direkte avspilling',
			'fileInfo.directStream' => 'Direkte strømming',
			'fileInfo.transcoding' => 'Transkoding',
			'fileInfo.etag' => 'ETag',
			'fileInfo.versionId' => 'Versjons-ID',
			'fileInfo.fileId' => 'Fil-ID',
			'fileInfo.defaultAudioTrack' => 'Standard lydspor',
			'fileInfo.defaultSubtitleTrack' => 'Standard tekstspor',
			'fileInfo.subtitlesOff' => 'Av',
			'fileInfo.flagDefault' => 'Standard',
			'fileInfo.flagForced' => 'Tvunget',
			'fileInfo.flagSelected' => 'Valgt',
			'fileInfo.flagExternal' => 'Ekstern',
			'fileInfo.flagHearingImpaired' => 'Hørselshemmet',
			'fileInfo.flagDub' => 'Dub',
			'fileInfo.flagOriginal' => 'Original',
			'fileInfo.channelsMono' => 'Mono',
			'fileInfo.dolbyVisionProfile' => ({required Object profile}) => 'Profil ${profile}',
			'mediaMenu.markAsWatched' => 'Merk som sett',
			'mediaMenu.markAsUnwatched' => 'Merk som usett',
			'mediaMenu.clearProgress' => 'Klar fremgang',
			'mediaMenu.removeFromContinueWatching' => 'Fjern fra Fortsett å se',
			'mediaMenu.viewDetails' => 'Vis detaljer',
			'mediaMenu.goToSeries' => 'Gå til serie',
			'mediaMenu.shufflePlay' => 'Tilfeldig avspilling',
			'mediaMenu.shuffleNotAvailableOffline' => 'Tilfeldig avspilling er ikke tilgjengelig uten nett',
			'mediaMenu.fileInfo' => 'Filinformasjon',
			'mediaMenu.deleteEpisodeFromServer' => 'Slett episode fra serveren',
			'mediaMenu.deleteSeasonFromServer' => 'Slett sesong fra serveren',
			'mediaMenu.deleteShowFromServer' => 'Slett serie fra serveren',
			'mediaMenu.deleteMovieFromServer' => 'Slett film fra serveren',
			'mediaMenu.deleteEpisodeTitle' => 'Slette denne episoden?',
			'mediaMenu.deleteSeasonTitle' => 'Slette denne sesongen?',
			'mediaMenu.deleteShowTitle' => 'Slette denne serien?',
			'mediaMenu.deleteMovieTitle' => 'Slette denne filmen?',
			'mediaMenu.deleteEpisodeConfirm' => 'Slett episode',
			'mediaMenu.deleteSeasonConfirm' => 'Slett sesong',
			'mediaMenu.deleteShowConfirm' => 'Slett serie',
			'mediaMenu.deleteMovieConfirm' => 'Slett film',
			'mediaMenu.deleteAnyway' => 'Slett likevel',
			'mediaMenu.confirmDeleteTarget' => ({required Object title}) => 'Slette ${title} permanent fra serveren din?',
			'mediaMenu.deleteMultipleWarning' => 'Dette inkluderer alle episoder og deres filer.',
			'mediaMenu.deleteEpisodeCountWarning' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n, one: 'Dette sletter ${n} episode i den, og filen.', other: 'Dette sletter alle ${n} episodene i den, og filene deres.', ), 
			'mediaMenu.deleteMultiPartWarning' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n, one: 'Dette elementet er lagret som ${n} fil, som vil bli slettet.', other: 'Dette elementet er lagret på tvers av ${n} filer, og alle vil bli slettet.', ), 
			'mediaMenu.deleteSharedFileHeading' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n, one: '${n} annen episode er lagret i samme fil og vil også bli slettet:', other: '${n} andre episoder er lagret i samme fil og vil også bli slettet:', ), 
			'mediaMenu.deleteScopeUnverifiedProbeFailed' => 'Luroka kunne ikke sjekke hvilke filer dette vil fjerne, så det kan slette mer enn elementet som er nevnt ovenfor. Avbryt og prøv igjen, eller slett likevel.',
			'mediaMenu.deleteScopeUnverifiedNoFileInfo' => 'Serveren din ga ikke fildetaljer for dette elementet, så Luroka kan ikke sjekke hvilke filer dette vil fjerne. Det kan slette mer enn elementet som er nevnt ovenfor.',
			'mediaMenu.mediaDeletedSuccessfully' => 'Medieelement slettet',
			'mediaMenu.mediaFailedToDelete' => 'Kunne ikke slette medieelement',
			'mediaMenu.rate' => 'Vurder',
			'mediaMenu.playFromBeginning' => 'Spill fra begynnelsen',
			'mediaMenu.playVersion' => 'Spill av versjon...',
			'mediaMenu.removeFromNextUp' => 'Fjern fra Neste',
			'rateSheet.title' => 'Vurder',
			'rateSheet.server' => 'Server',
			'rateSheet.favorite' => 'Favoritt',
			'rateSheet.favorited' => 'Lagt til i favoritter',
			'rateSheet.saved' => 'Lagret',
			'rateSheet.notAvailable' => 'Ingen treff',
			'rateSheet.noConnectedServices' => 'Koble til en tjeneste i Innstillinger for å vurdere her.',
			'rateSheet.addFavorite' => 'Legg til i favoritter',
			'rateSheet.removeFavorite' => 'Fjern fra favoritter',
			'accessibility.mediaCardMovie' => ({required Object title}) => '${title}, film',
			'accessibility.mediaCardShow' => ({required Object title}) => '${title}, TV-serie',
			'accessibility.mediaCardEpisode' => ({required Object title, required Object episodeInfo}) => '${title}, ${episodeInfo}',
			'accessibility.mediaCardSeason' => ({required Object title, required Object seasonInfo}) => '${title}, ${seasonInfo}',
			'accessibility.mediaCardWatched' => 'sett',
			'accessibility.mediaCardPartiallyWatched' => ({required Object percent}) => '${percent} prosent sett',
			'accessibility.mediaCardUnwatched' => 'usett',
			'accessibility.tapToPlay' => 'Trykk for å spille',
			'accessibility.decrease' => 'Reduser',
			'accessibility.increase' => 'Øk',
			'accessibility.decreaseValue' => ({required Object label}) => 'Reduser ${label}',
			'accessibility.increaseValue' => ({required Object label}) => 'Øk ${label}',
			'accessibility.hue' => 'Fargetone',
			'accessibility.saturation' => 'Metning',
			'accessibility.brightness' => 'Lysstyrke',
			'accessibility.hexColor' => 'Heksadesimal farge',
			'accessibility.expandText' => 'Utvid tekst',
			'accessibility.collapseText' => 'Fold sammen tekst',
			'accessibility.alphabetNavigation' => 'Alfabetisk navigasjon',
			'accessibility.alphabetScrollHint' => 'Sveip opp eller ned for å gå én bokstav om gangen',
			'accessibility.rowColumnPosition' => ({required Object row, required Object rowCount, required Object column, required Object columnCount}) => 'Rad ${row} av ${rowCount}, kolonne ${column} av ${columnCount}',
			'accessibility.rowPosition' => ({required Object row, required Object rowCount}) => 'Rad ${row} av ${rowCount}',
			'accessibility.autoScrollPlay' => 'Start automatisk rulling',
			'accessibility.autoScrollPause' => 'Sett automatisk rulling på pause',
			'accessibility.hueShort' => 'H',
			'accessibility.saturationShort' => 'S',
			'accessibility.valueShort' => 'V',
			'tooltips.shufflePlay' => 'Tilfeldig avspilling',
			'tooltips.playTrailer' => 'Spill trailer',
			'tooltips.markAsWatched' => 'Merk som sett',
			'tooltips.markAsUnwatched' => 'Merk som usett',
			'audioTracks.track' => ({required Object n}) => 'Lydspor ${n}',
			'videoControls.audioLabel' => 'Lyd',
			'videoControls.subtitlesLabel' => 'Undertekster',
			'videoControls.addTime' => ({required Object amount, required Object unit}) => '+${amount}${unit}',
			'videoControls.letterbox' => 'Letterbox',
			'videoControls.fillScreen' => 'Fyll skjerm',
			'videoControls.stretch' => 'Strekk',
			'videoControls.lockRotation' => 'Lås rotasjon',
			'videoControls.unlockRotation' => 'Lås opp rotasjon',
			'videoControls.timerActive' => 'Timer aktiv',
			'videoControls.playbackWillPauseIn' => ({required Object duration}) => 'Avspillingen settes på pause om ${duration}',
			'videoControls.sleepTimerEndOfVideo' => 'Slutten av gjeldende video',
			'videoControls.sleepTimerStopAtHeader' => 'Stopp ved',
			'videoControls.sleepTimerDurationHeader' => 'Timer',
			'videoControls.playbackWillPauseAtEnd' => 'Avspilling vil pause på slutten av denne videoen',
			'videoControls.stillWatching' => 'Ser du fortsatt?',
			'videoControls.pausingIn' => ({required Object seconds}) => 'Pauser om ${seconds}s',
			'videoControls.continueWatching' => 'Fortsett',
			'videoControls.autoPlayNext' => 'Spill av neste automatisk',
			'videoControls.playNext' => 'Spill neste',
			'videoControls.playButton' => 'Spill av',
			'videoControls.pauseButton' => 'Pause',
			'videoControls.playbackPaused' => 'Pauset',
			'videoControls.playbackResumed' => 'Spiller',
			'videoControls.loadingVideo' => 'Laster video',
			'videoControls.showPlaybackControls' => 'Vis avspillingskontroller',
			'videoControls.hidePlaybackControls' => 'Skjul avspillingskontroller',
			'videoControls.seekBackwardButton' => ({required Object seconds}) => 'Spol tilbake ${seconds} sekunder',
			'videoControls.seekForwardButton' => ({required Object seconds}) => 'Spol fremover ${seconds} sekunder',
			'videoControls.previousButton' => 'Forrige episode',
			'videoControls.nextButton' => 'Neste episode',
			'videoControls.previousChapterButton' => 'Forrige kapittel',
			'videoControls.nextChapterButton' => 'Neste kapittel',
			'videoControls.muteButton' => 'Demp',
			'videoControls.unmuteButton' => 'Opphev demping',
			'videoControls.settingsButton' => 'Avspillingsinnstillinger',
			'videoControls.infoButton' => 'Info',
			'videoControls.tracksButton' => 'Lyd og undertekster',
			'videoControls.chaptersButton' => 'Kapitler',
			'videoControls.versionQualityButton' => 'Versjon og kvalitet',
			'videoControls.versionColumnHeader' => 'Versjon',
			'videoControls.qualityColumnHeader' => 'Kvalitet',
			'videoControls.qualityOriginal' => 'Original',
			'videoControls.qualityPresetLabel' => ({required Object resolution, required Object bitrate}) => '${resolution}p ${bitrate} Mbps',
			'videoControls.qualityBitrateLabel' => ({required Object bitrate}) => '${bitrate} Mbit/s',
			'videoControls.subtitleOptions' => 'Undertekstalternativer',
			'videoControls.transcodeUnavailableFallback' => 'Transkoding utilgjengelig — spiller av i original kvalitet',
			'videoControls.subtitleUnavailableFallback' => 'De valgte undertekstene kunne ikke lastes inn — avspillingen fortsetter uten undertekster',
			'videoControls.pipButton' => 'Bilde-i-bilde-modus',
			'videoControls.aspectRatioButton' => 'Sideforhold',
			'videoControls.ambientLighting' => 'Omgivelseslys',
			'videoControls.fullscreenButton' => 'Gå til fullskjerm',
			'videoControls.exitFullscreenButton' => 'Avslutt fullskjerm',
			'videoControls.alwaysOnTopButton' => 'Alltid øverst',
			'videoControls.rotationLockButton' => 'Rotasjonslås',
			'videoControls.lockScreen' => 'Lås skjerm',
			'videoControls.screenLockButton' => 'Skjermlås',
			'videoControls.longPressToUnlock' => 'Trykk og hold for å låse opp',
			'videoControls.timelineSlider' => 'Videotidslinje',
			'videoControls.volumeSlider' => 'Volumnivå',
			'videoControls.endsAt' => ({required Object time}) => 'Slutter kl. ${time}',
			'videoControls.pipActive' => 'Spiller i bilde-i-bilde',
			'videoControls.pipFailed' => 'Bilde-i-bilde kunne ikke starte',
			'videoControls.screenshotSaved' => 'Skjermbilde lagret',
			'videoControls.screenshotFailed' => 'Kunne ikke ta et skjermbilde',
			'videoControls.zoomPercent' => ({required Object percent}) => 'Zoom ${percent} %',
			'videoControls.volumePercent' => ({required Object percent}) => 'Volum ${percent} %',
			'videoControls.pipErrors.androidVersion' => 'Krever Android 8.0 eller nyere',
			'videoControls.pipErrors.iosVersion' => 'Krever iOS 15.0 eller nyere',
			'videoControls.pipErrors.permissionDisabled' => 'Bilde-i-bilde er deaktivert. Slå det på i systeminnstillinger.',
			'videoControls.pipErrors.notSupported' => 'Enheten støtter ikke bilde-i-bilde-modus',
			'videoControls.pipErrors.voSwitchFailed' => 'Kunne ikke bytte videoutgang for bilde-i-bilde',
			'videoControls.pipErrors.failed' => 'Bilde-i-bilde kunne ikke starte',
			'videoControls.pipErrors.prepareFailed' => 'Bilde-i-bilde kunne ikke forberedes',
			'videoControls.pipErrors.unknown' => ({required Object error}) => 'En feil oppstod: ${error}',
			'videoControls.chapters' => 'Kapitler',
			'videoControls.noChaptersAvailable' => 'Ingen kapitler tilgjengelig',
			'videoControls.queue' => 'Kø',
			'videoControls.noQueueItems' => 'Ingen elementer i kø',
			'videoControls.noAudioDevicesAvailable' => 'Ingen lydenheter tilgjengelig',
			'videoControls.searchSubtitles' => 'Søk etter undertekster',
			'videoControls.language' => 'Språk',
			'videoControls.noSubtitlesFound' => 'Ingen undertekster funnet',
			'videoControls.subtitleDownloaded' => 'Undertekst lastet ned',
			'videoControls.subtitleDownloadedNotApplied' => 'Underteksten ble lastet ned, men kunne ikke velges',
			'videoControls.subtitleDownloadFailed' => 'Kunne ikke laste ned undertekst',
			'videoControls.searchLanguages' => 'Søk etter språk...',
			'videoControls.skipIntro' => 'Hopp over intro',
			'videoControls.skipCredits' => 'Hopp over rulletekst',
			'videoControls.nextEpisode' => 'Neste episode',
			'videoControls.subtitleTrack' => ({required Object n}) => 'Spor ${n}',
			'videoControls.subtitleFile' => ({required Object name}) => 'Undertekst ${name}',
			'videoControls.forcedTrack' => ({required Object label}) => '${label} (tvunget)',
			'videoControls.osdSubtitlesOff' => 'Undertekster: Av',
			'videoControls.osdSubtitles' => ({required Object track}) => 'Undertekster: ${track}',
			'videoControls.osdAudio' => ({required Object track}) => 'Lyd: ${track}',
			'messages.markedAsWatched' => 'Merket som sett',
			'messages.markedAsUnwatched' => 'Merket som usett',
			'messages.markedAsWatchedOffline' => 'Merket som sett (synkroniseres når tilkoblet)',
			'messages.markedAsUnwatchedOffline' => 'Merket som usett (synkroniseres når tilkoblet)',
			'messages.autoRemovedWatchedDownload' => ({required Object title}) => 'Automatisk fjernet: ${title}',
			'messages.autoRemovedWatchedDownloads' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n, one: 'Fjernet automatisk ${n} avspilt nedlasting', other: 'Fjernet automatisk ${n} avspilte nedlastinger', ), 
			'messages.removedFromContinueWatching' => 'Fjernet fra Fortsett å se',
			'messages.errorLoading' => ({required Object error}) => 'Feil: ${error}',
			'messages.searchPartialResults' => 'Noen medieservere kunne ikke søkes i. Viser tilgjengelige resultater.',
			'messages.streamInterrupted' => 'Avspillingen ble avbrutt. Trykk på Spill av eller spol for å prøve på nytt.',
			'messages.liveStreamInterrupted' => 'Direktesendingen ble avbrutt. Trykk på Spill av for å prøve på nytt.',
			'messages.fileInfoNotAvailable' => 'Filinformasjon ikke tilgjengelig',
			'messages.playbackAuthenticationRequired' => 'Logg inn på medieserveren på nytt for å spille av dette elementet.',
			'messages.playbackServerUnavailable' => 'Medieserveren er utilgjengelig. Prøv igjen senere.',
			'messages.playbackDataInvalid' => 'Serveren returnerte ugyldig avspillingsinformasjon.',
			'messages.playbackCancelled' => 'Avspillingen ble avbrutt.',
			'messages.playbackFailed' => 'Kunne ikke starte avspillingen.',
			'messages.playbackFailedDetail' => ({required Object error}) => 'Kunne ikke starte avspillingen: ${error}',
			'messages.audioOutputFailed' => 'Lydutgangen svarer ikke lenger. Sjekk lydtilkoblingen til TV-en eller mottakeren; hvis andre apper heller ikke har lyd, må du starte enheten på nytt.',
			'messages.mediaUnavailable' => 'Dette innholdet er ikke lenger tilgjengelig.',
			'messages.errorLoadingFileInfo' => ({required Object error}) => 'Feil ved lasting av filinformasjon: ${error}',
			'messages.errorLoadingSeries' => 'Feil ved lasting av serie',
			'messages.musicNotSupported' => 'Musikkavspilling støttes ikke ennå',
			'messages.noDescriptionAvailable' => 'Ingen beskrivelse tilgjengelig',
			'messages.noProfilesAvailable' => 'Ingen profiler tilgjengelige',
			'messages.contactAdminForProfiles' => 'Kontakt serveradministratoren din for å legge til profiler',
			'messages.unableToDetermineLibrarySection' => 'Kan ikke fastslå bibliotekseksjonen for dette elementet',
			'messages.logsCleared' => 'Logger tømt',
			'messages.logsCopied' => 'Logger kopiert til utklippstavle',
			'messages.noLogsAvailable' => 'Ingen logger tilgjengelig',
			'messages.libraryScanning' => ({required Object title}) => 'Skanner "${title}"...',
			'messages.libraryScanStarted' => ({required Object title}) => 'Bibliotekkanning startet for "${title}"',
			'messages.libraryScanFailed' => ({required Object error}) => 'Kunne ikke skanne bibliotek: ${error}',
			'messages.metadataRefreshing' => ({required Object title}) => 'Oppdaterer metadata for "${title}"...',
			'messages.metadataRefreshStarted' => ({required Object title}) => 'Metadataoppdatering startet for "${title}"',
			'messages.metadataRefreshFailed' => ({required Object error}) => 'Kunne ikke oppdatere metadata: ${error}',
			'messages.logoutConfirm' => 'Er du sikker på at du vil logge ut?',
			'messages.logoutDeviceConfirm' => 'Logge ut av Luroka på denne enheten? Alle profiler, inkludert barneprofiler, serverkontoer og nedlastede medier vil bli fjernet fra denne enheten. Du kan logge på igjen senere.',
			'messages.noSeasonsFound' => 'Ingen sesonger funnet',
			'messages.seasonsLoadFailed' => 'Kunne ikke laste sesonger',
			'messages.noEpisodesFound' => 'Ingen episoder funnet i første sesong',
			'messages.noEpisodesFoundGeneral' => 'Ingen episoder funnet',
			'messages.episodesLoadFailed' => 'Kunne ikke laste episoder',
			'messages.noResultsFound' => 'Ingen resultater funnet',
			'messages.sleepTimerSet' => ({required Object label}) => 'Innsovningstimer satt til ${label}',
			'messages.noItemsAvailable' => 'Ingen elementer tilgjengelig',
			'messages.failedToCreatePlayQueueNoItems' => 'Kunne ikke opprette avspillingskø – ingen elementer',
			'messages.failedPlayback' => ({required Object action, required Object error}) => 'Kunne ikke ${action}: ${error}',
			'messages.switchingToCompatiblePlayer' => 'Bytter til kompatibel spiller...',
			'messages.serverLimitTitle' => 'Avspilling mislyktes',
			'messages.serverLimitBody' => 'Serverfeil (HTTP 500). En båndbredde-/transkodingsgrense avviste trolig økten. Be eieren justere den.',
			'messages.mediaUnreadableTitle' => 'Fil utilgjengelig',
			'messages.mediaUnreadableBody' => 'Serveren fant dette elementet, men kunne ikke lese filen (HTTP 404). Filen er sannsynligvis flyttet, slettet, eller lagringen er frakoblet. Be serverens eier om å sjekke filen og skanne biblioteket på nytt.',
			'messages.serverBusyTitle' => 'Strømmen er utilgjengelig',
			'messages.serverBusyBody' => 'Serveren fortsatte å nekte å strømme denne filen (HTTP 503). Den kan være i ferd med å starte på nytt eller være opptatt, eller lagringsstedet til filen kan være frakoblet. Prøv igjen om litt – hvis det fortsetter å skje, kan du be eieren av serveren om å kontrollere serveren og lagringsstedet til filen.',
			'messages.playbackNotAllowedTitle' => 'Avspilling er ikke tillatt',
			'messages.playbackNotAllowedBody' => 'Serveren nektet å strømme dette elementet (HTTP 403). Kontoen din har kanskje ikke tillatelse til å spille det av, eller serveren tillater kanskje bare avspilling på sitt lokale nettverk.',
			'messages.logsUploaded' => 'Logger lastet opp',
			'messages.logsUploadFailed' => 'Kunne ikke laste opp logger',
			'messages.logId' => 'Logg-ID',
			'messages.burnedSubtitlesUseMenu' => 'Undertekstene er brent inn i denne strømmen. Endre dem fra undertekstmenyen.',
			'messages.noVideoUrl' => 'Ingen video-URL er tilgjengelig',
			'messages.playbackNoMediaSources' => 'Serveren returnerte ingen avspillbare mediekilder',
			'messages.playbackDataNotPrepared' => 'Avspillingen ble startet før dataene var klare',
			'messages.streamSelectionUnavailable' => 'Valg av strømmer er ikke tilgjengelig for denne kilden',
			'messages.streamSelectionFailed' => 'Kunne ikke bruke de valgte strømmene',
			'messages.trackSelectionNotRemembered' => 'Dette sporvalget gjelder bare for gjeldende avspilling.',
			'messages.serverUnavailableForProfile' => 'Ingen server er tilgjengelig for den aktive profilen',
			'messages.logSupportReference' => 'Supportreferanse',
			'messages.copyFullLogId' => 'Kopier full logg-ID',
			'sourceLibraries.title' => 'Dine servere og biblioteker',
			'sourceLibraries.description' => 'Velg bibliotekene Luroka bruker for Hjem, søk, Oppdag tilgjengelighet og Studios. Rekkefølgen på hjemmeradene tilpasses separat.',
			'sourceLibraries.partial' => 'Noen servere kunne ikke sjekkes. De lagrede valgene dine for disse bibliotekene beholdes. Last inn på nytt for å prøve igjen.',
			'sourceLibraries.loadFailed' => 'Kunne ikke laste inn bibliotekene dine. Sjekk tilkoblingen og prøv igjen.',
			'sourceLibraries.notSelected' => 'Ikke tilgjengelig i de valgte bibliotekene.',
			'sourceLibraries.checkOthers' => 'Sjekk andre tilkoblede kilder',
			'sourceLibraries.otherSources' => 'Tilgjengelig på andre tilkoblede kilder',
			'sourceLibraries.playOnce' => 'Spill en gang',
			'sourceLibraries.includeLibrary' => 'Inkluder dette biblioteket',
			'sourceLibraries.noOthers' => 'Ingen kopier funnet på andre tilkoblede kilder.',
			'sourceLibraries.chooseOne' => 'Velg minst ett bibliotek for å fortsette.',
			'subtitlingStyling.text' => 'Tekst',
			'subtitlingStyling.border' => 'Kantlinje',
			'subtitlingStyling.background' => 'Bakgrunn',
			'subtitlingStyling.fontSize' => 'Skriftstørrelse',
			'subtitlingStyling.textColor' => 'Tekstfarge',
			'subtitlingStyling.borderSize' => 'Kantstørrelse',
			'subtitlingStyling.borderColor' => 'Kantfarge',
			'subtitlingStyling.backgroundOpacity' => 'Bakgrunnsopasitet',
			'subtitlingStyling.backgroundColor' => 'Bakgrunnsfarge',
			'subtitlingStyling.position' => 'Posisjon',
			'subtitlingStyling.assOverride' => 'ASS-overstyring',
			'subtitlingStyling.overrideScale' => 'Skaler',
			'subtitlingStyling.overrideForce' => 'Tving',
			'subtitlingStyling.overrideStrip' => 'Fjern formatering',
			'subtitlingStyling.positionTop' => 'Øverst',
			'subtitlingStyling.positionBottom' => 'Nederst',
			'subtitlingStyling.useMargins' => 'Bruk marger',
			'subtitlingStyling.useMarginsDescription' => 'Tillat tekstundertekster i området utenfor videoen. Stilundertekster kan beholde sin opprinnelige plassering.',
			'subtitlingStyling.anchorToScreen' => 'Forankre til skjermen',
			'subtitlingStyling.anchorToScreenDescription' => 'Vis tekstundertekster i de svarte feltene under video i bredformat',
			'subtitlingStyling.bold' => 'Fet',
			'subtitlingStyling.italic' => 'Kursiv',
			_ => null,
		} ?? switch (path) {
			'subtitlingStyling.renderResolution' => 'Gjengivelsesoppløsning',
			'subtitlingStyling.renderResolutionScreen' => 'Skjermoppløsning',
			'subtitlingStyling.renderResolutionVideo' => 'Videooppløsning',
			'mpvConfig.title' => 'mpv.conf',
			'mpvConfig.description' => 'Avanserte videospillerinnstillinger',
			'mpvConfig.presets' => 'Forhåndsinnstillinger',
			'mpvConfig.noPresets' => 'Ingen lagrede forhåndsinnstillinger',
			'mpvConfig.saveAsPreset' => 'Lagre som forhåndsinnstilling...',
			'mpvConfig.presetName' => 'Forhåndsinnstillingsnavn',
			'mpvConfig.presetNameHint' => 'Skriv inn et navn for denne forhåndsinnstillingen',
			'mpvConfig.loadPreset' => 'Last inn',
			'mpvConfig.deletePreset' => 'Slett',
			'mpvConfig.presetSaved' => 'Forhåndsinnstilling lagret',
			'mpvConfig.presetLoaded' => 'Forhåndsinnstilling lastet inn',
			'mpvConfig.presetDeleted' => 'Forhåndsinnstilling slettet',
			'mpvConfig.confirmDeletePreset' => 'Er du sikker på at du vil slette denne forhåndsinnstillingen?',
			'mpvConfig.configPlaceholder' => 'gpu-api=vulkan\nhwdec=auto\n# kommentar',
			'mpvConfig.lineHint' => 'option=value',
			'mpvConfig.addLine' => 'Legg til linje',
			'mpvConfig.removeLine' => 'Fjern linje',
			'mpvConfig.embeddedVoHint' => 'vo, gpu-context og gpu-api ignoreres på Linux: innebygd video renderes alltid via vo=libmpv på videoplanet, og gpu-next (som compute-shadere som ArtCNN trenger) kan ikke kjøre innebygd.',
			'dialog.confirmAction' => 'Bekreft handling',
			'profiles.manageProfiles' => 'Administrer profiler',
			'profiles.quickAccess' => 'Rask tilgang',
			'profiles.signOutDevice' => 'Logg av denne enheten',
			'profiles.addLurokaProfile' => 'Legg til Luroka-profil',
			'profiles.switchingProfile' => 'Bytter profil…',
			'profiles.deleteThisProfileTitle' => 'Slett denne profilen?',
			'profiles.deleteThisProfileMessage' => ({required Object displayName}) => 'Fjern ${displayName}. Tilkoblinger påvirkes ikke.',
			'profiles.active' => 'Aktiv',
			'profiles.manage' => 'Administrer',
			'profiles.delete' => 'Slett',
			'profiles.signOut' => 'Logg ut',
			'profiles.signOutPlexTitle' => 'Logge ut av Plex?',
			'profiles.signOutPlexMessage' => ({required Object displayName}) => 'Fjerne ${displayName} og alle Plex Home-brukere? Du kan logge inn igjen når som helst.',
			'profiles.signOutPlexDeleteDownloads' => 'Slett også nedlastinger',
			'profiles.signOutPlexDeleteDownloadsDescription' => 'Ellers forblir de på denne enheten og kommer tilbake når du logger på denne kontoen igjen.',
			'profiles.signedOutPlex' => 'Logget ut av Plex.',
			'profiles.signOutFailed' => 'Utlogging mislyktes.',
			'profiles.sectionTitle' => 'Profiler',
			'profiles.summarySingle' => 'Legg til profiler for å blande administrerte brukere og lokale identiteter',
			'profiles.summaryMultipleWithActive' => ({required Object count, required Object activeName}) => '${count} profiler · aktiv: ${activeName}',
			'profiles.summaryMultiple' => ({required Object count}) => '${count} profiler',
			'profiles.removeConnectionTitle' => 'Fjerne tilkobling?',
			'profiles.removeConnectionMessage' => ({required Object displayName, required Object connectionLabel}) => 'Fjern ${displayName}s tilgang til ${connectionLabel}. Andre profiler beholder den.',
			'profiles.deleteProfileTitle' => 'Slette profil?',
			'profiles.deleteProfileMessage' => ({required Object displayName}) => 'Fjern ${displayName} og tilkoblingene. Servere forblir tilgjengelige.',
			'profiles.profileNameLabel' => 'Profilnavn',
			'profiles.pinProtectionLabel' => 'PIN-beskyttelse',
			'profiles.pinManagedByPlex' => 'PIN administreres av Plex. Rediger på plex.tv.',
			'profiles.noPinSetEditOnPlex' => 'Ingen PIN er satt. For å kreve én, rediger Hjem-brukeren på plex.tv.',
			'profiles.setPin' => 'Sett PIN',
			'profiles.setPinTitle' => 'Sett PIN',
			'profiles.confirmPinTitle' => 'Bekreft PIN',
			'profiles.pinSet' => 'PIN satt',
			'profiles.changePin' => 'Endre',
			'profiles.removePin' => 'Fjern',
			'profiles.connectionsLabel' => 'Tilkoblinger',
			'profiles.add' => 'Legg til',
			'profiles.deleteProfileButton' => 'Slett profil',
			'profiles.noConnectionsHint' => 'Ingen tilkoblinger — legg til én for å bruke denne profilen.',
			'profiles.noConnections' => 'Ingen tilkoblinger',
			'profiles.plexHomeAccount' => 'Plex Home-konto',
			'profiles.plexAccountChip' => ({required Object account}) => 'Plex-konto: ${account}',
			'profiles.plexAccountUserChip' => ({required Object user, required Object account}) => 'Bruker ${user} · konto ${account}',
			'profiles.connectionDefault' => 'Standard',
			'profiles.connectionAs' => ({required Object displayName}) => 'som ${displayName}',
			'profiles.makeDefault' => 'Gjør til standard',
			'profiles.removeConnection' => 'Fjern',
			'profiles.profileRenamed' => 'Profilen er omdøpt.',
			'profiles.borrowAddTo' => ({required Object displayName}) => 'Legg til ${displayName}',
			'profiles.borrowExplain' => 'Lån en annen profils tilkobling. PIN-beskyttede profiler krever PIN.',
			'profiles.borrowEmpty' => 'Ingenting å låne enda.',
			'profiles.borrowEmptySubtitle' => 'Koble Plex, Jellyfin eller Emby til en annen profil først.',
			'profiles.borrowLoadFailed' => 'Kunne ikke laste inn tilgjengelige tilkoblinger. Prøv igjen.',
			'profiles.borrowFromProfile' => ({required Object displayName}) => 'Fra ${displayName}',
			'profiles.borrowConnectionBorrowed' => 'Tilkobling lånt.',
			'profiles.borrowFailed' => 'Kunne ikke låne tilkoblingen.',
			'profiles.incorrectPin' => 'Feil PIN.',
			'profiles.incorrectPinTryAgain' => 'Feil PIN. Prøv igjen.',
			'profiles.sourceProfileMissingParentAccount' => 'Kildeprofilen mangler foreldrekontoen sin.',
			'profiles.failedToLoadHomeUsers' => 'Kunne ikke laste inn Plex Home-brukerne dine. Sjekk tilkoblingen og prøv igjen.',
			'profiles.failedToVerifyPin' => 'Kunne ikke bekrefte PIN.',
			'profiles.newProfile' => 'Ny profil',
			'profiles.profileNameHint' => 'f.eks. Gjester, Barn, Familierom',
			'profiles.pinProtectionOptional' => 'PIN-beskyttelse (valgfri)',
			'profiles.pinExplain' => '4-sifret PIN kreves for å bytte profiler.',
			'profiles.continueButton' => 'Fortsett',
			'profiles.pinsDontMatch' => 'PIN-ene samsvarer ikke',
			'profiles.tokenIdentityMismatch' => 'Plex-profiltokenet ble knyttet til en uventet server',
			'connections.sectionTitle' => 'Tilkoblinger',
			'connections.addConnection' => 'Legg til tilkobling',
			'connections.addConnectionSubtitleNoProfile' => 'Logg inn med Plex eller koble til en Jellyfin- eller Emby-server',
			'connections.addConnectionSubtitleScoped' => ({required Object displayName}) => 'Legg til for ${displayName}: Plex, Jellyfin, Emby eller en annen profiltilkobling',
			'connections.sessionExpiredOne' => ({required Object name}) => 'Økten er utløpt for ${name}',
			'connections.sessionExpiredMany' => ({required Object count}) => 'Økten er utløpt for ${count} servere',
			'connections.accessDeniedOne' => ({required Object name}) => '${name} nektet tilgang for denne kontoen',
			'connections.accessDeniedMany' => ({required Object count}) => '${count} servere nektet tilgang for denne kontoen',
			'connections.signInAgain' => 'Logg inn igjen',
			'connections.editMediaBrowserTitle' => ({required Object product}) => 'Rediger ${product}-tilkobling',
			'connections.editMediaBrowserIntro' => ({required Object serverName}) => 'Legg til eller fjern URL-er for ${serverName}. Luroka vil bruke den nåbare URL-en med lavest ventetid.',
			'serversAccounts.title' => 'Servere og kontoer',
			'serversAccounts.subtitle' => 'Påloggingsstatus for dine Plex-, Jellyfin- og Emby-servere',
			'serversAccounts.online' => 'Online',
			'serversAccounts.offline' => 'Frakoblet',
			'serversAccounts.unknown' => 'Ikke pålogget her',
			'serversAccounts.usedByNone' => 'Ikke brukt av noen profil',
			'serversAccounts.usedByOne' => ({required Object name}) => 'Brukt av ${name}',
			'serversAccounts.usedByMany' => ({required Object name, required Object count}) => 'Brukt av ${name} og ${count} mer',
			'serversAccounts.serversOnline' => ({required Object online, required Object total}) => '${online} av ${total}-servere online',
			'serversAccounts.noServers' => 'Ingenting koblet til ennå. Legg til din Plex-konto eller en Jellyfin- eller Emby-server.',
			'serversAccounts.editUrls' => 'Rediger server-URL-er',
			'accountPreferences.sectionTitle' => 'Kontoinnstillinger',
			'accountPreferences.hubSubtitleSingle' => ({required Object account}) => 'Lyd-, undertekst- og bibliotekalternativer lagret på ${account}',
			'accountPreferences.hubSubtitleMultiple' => ({required Object count}) => 'Lyd-, undertekst- og bibliotekalternativer lagret på ${count} kontoer',
			'accountPreferences.pickAccount' => 'Hver konto lagrer sine egne innstillinger. Velg hvilken du vil redigere.',
			'accountPreferences.storedOnAccount' => 'Disse alternativene lagres på serverkontoen og deles av hver Luroka-profil og app som bruker den kontoen, inkludert på andre enheter.',
			'accountPreferences.noAccounts' => 'Ingen kontoer å konfigurere',
			'accountPreferences.noAccountsHint' => 'Logg inn på Plex, eller koble til en Jellyfin- eller Emby-server, så vises innstillingene som er lagret på den kontoen, her.',
			'accountPreferences.unavailable' => 'Kan ikke nå denne kontoen',
			'accountPreferences.loadFailed' => 'Kunne ikke laste inn disse innstillingene',
			'accountPreferences.noPreference' => 'Ingen preferanse',
			'accountPreferences.notSet' => 'Ikke angitt',
			'accountPreferences.groups.audioAndSubtitles' => 'Lyd og undertekster',
			'accountPreferences.groups.libraryDisplay' => 'Bibliotek',
			'accountPreferences.groups.personalMedia' => 'Personlige medier',
			'accountPreferences.preferredAudioLanguage' => 'Foretrukket lydspråk',
			'accountPreferences.autoSelectAudio' => 'Velg lyd etter språk',
			'accountPreferences.autoSelectAudioDescription' => 'Av beholder det lydsporet filen markerer som standard.',
			'accountPreferences.preferredSubtitleLanguage' => 'Foretrukket undertekstspråk',
			'accountPreferences.subtitleMode' => 'Slå på undertekster',
			'accountPreferences.subtitleModes.none' => 'Manuelt valgt',
			'accountPreferences.subtitleModes.noneDescription' => 'Slå aldri på undertekster av seg selv.',
			'accountPreferences.subtitleModes.defaultMode' => 'Følg sporflaggene',
			'accountPreferences.subtitleModes.defaultModeDescription' => 'Bruk standard- og tvunget-flaggene som er lagret på hvert undertekstspor.',
			'accountPreferences.subtitleModes.always' => 'Alltid aktivert',
			'accountPreferences.subtitleModes.alwaysDescription' => 'Slå på et undertekstspor på foretrukket språk når det finnes et.',
			'accountPreferences.subtitleModes.onlyForced' => 'Kun tvungne undertekster',
			'accountPreferences.subtitleModes.onlyForcedDescription' => 'Last inn bare sporene som er merket som tvungne.',
			'accountPreferences.subtitleModes.smart' => 'Vist med fremmedspråklig lyd',
			'accountPreferences.subtitleModes.smartDescription' => 'Slå på undertekster bare når lyden er på et annet språk.',
			'accountPreferences.subtitleAccessibility' => 'SDH-undertekster',
			'accountPreferences.subtitleAccessibilityOptions.preferNonSdh' => 'Foretrekk ikke-SDH-undertekster',
			'accountPreferences.subtitleAccessibilityOptions.preferSdh' => 'Foretrekk SDH-undertekster',
			'accountPreferences.subtitleAccessibilityOptions.onlySdh' => 'Kun SDH-undertekster',
			'accountPreferences.subtitleAccessibilityOptions.onlyNonSdh' => 'Kun ikke-SDH-undertekster',
			'accountPreferences.forcedSubtitles' => 'Tvungne undertekster',
			'accountPreferences.forcedSubtitleOptions.preferNonForced' => 'Foretrekk ikke-tvungne undertekster',
			'accountPreferences.forcedSubtitleOptions.preferForced' => 'Foretrekk tvungne undertekster',
			'accountPreferences.forcedSubtitleOptions.onlyForced' => 'Kun tvungne undertekster',
			'accountPreferences.forcedSubtitleOptions.onlyNonForced' => 'Kun ikke-tvungne undertekster',
			'accountPreferences.displayMissingEpisodes' => 'Vis manglende episoder',
			'accountPreferences.displayMissingEpisodesDescription' => 'Vis episoder serveren kjenner til, men som ikke har noen fil.',
			'accountPreferences.hidePlayedInLatest' => 'Skjul sette elementer i Siste',
			'accountPreferences.hidePlayedInLatestDescription' => 'Hold elementer du allerede har sett utenfor serverens Siste-rader.',
			'accountPreferences.displayCollectionsView' => 'Vis samlingsvisningen',
			'accountPreferences.displayCollectionsViewDescription' => 'Vis serverens samlingsvisning sammen med bibliotekene dine.',
			'accountPreferences.rewatchingInNextUp' => 'Behold serier du ser på nytt i Neste opp',
			'accountPreferences.rewatchingInNextUpDescription' => 'Når du er ferdig med en serie og starter den på nytt, følger Neste opp den nye avspillingen i stedet for å fjerne serien.',
			'accountPreferences.watchedIndicator' => 'Sett-indikatorer',
			'accountPreferences.watchedIndicatorOptions.none' => 'Aldri',
			'accountPreferences.watchedIndicatorOptions.moviesAndShows' => 'Filmer og TV-serier',
			'accountPreferences.watchedIndicatorOptions.movies' => 'Kun filmer',
			'accountPreferences.watchedIndicatorOptions.shows' => 'Kun TV-serier',
			'accountPreferences.mediaReviewsVisibility' => 'Vurderinger og anmeldelser',
			'accountPreferences.mediaReviewsOptions.usersAndCritics' => 'Brukere og kritikere',
			'accountPreferences.mediaReviewsOptions.usersOnly' => 'Kun brukere',
			'accountPreferences.mediaReviewsOptions.criticsOnly' => 'Kun kritikere',
			'accountPreferences.mediaReviewsOptions.nobody' => 'Skjult',
			'discover.title' => 'Oppdag',
			'discover.noContentAvailable' => 'Ikke noe innhold tilgjengelig',
			'discover.addMediaToLibraries' => 'Legg til medier i bibliotekene dine',
			'discover.continueWatching' => 'Fortsett å se',
			'discover.continueWatchingIn' => ({required Object library}) => 'Fortsett å se i ${library}',
			'discover.nextUp' => 'Neste opp',
			'discover.nextUpIn' => ({required Object library}) => 'Neste opp i ${library}',
			'discover.recentlyAdded' => 'Nylig lagt til',
			'discover.recentlyAddedIn' => ({required Object library}) => 'Nylig lagt til i ${library}',
			'discover.latestAlbumsIn' => ({required Object library}) => 'Nyeste album i ${library}',
			'discover.recentlyPlayedIn' => ({required Object library}) => 'Nylig spilt i ${library}',
			'discover.mostPlayedIn' => ({required Object library}) => 'Mest spilt i ${library}',
			'discover.playEpisode' => ({required Object season, required Object episode}) => 'S${season}E${episode}',
			'discover.overview' => 'Oversikt',
			'discover.cast' => 'Skuespillere',
			'discover.extras' => 'Trailere og ekstramateriale',
			'discover.studio' => 'Studio',
			'discover.rating' => 'Vurdering',
			'discover.director' => 'Regissør',
			'discover.directors' => 'Regissører',
			'discover.movie' => 'Film',
			'discover.tvShow' => 'TV-serie',
			'discover.minutesLeft' => ({required Object minutes}) => '${minutes} min igjen',
			'discover.moreLikeThis' => 'Mer som dette',
			'discover.titleCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n, one: '${n} tittel', other: '${n} titler', ), 
			'discover.person.born' => 'Født',
			'discover.person.died' => 'Døde',
			'discover.person.birthplace' => 'Fødested',
			'discover.person.dateWithAge' => ({required Object date, required Object age}) => '${date} (alder ${age})',
			'discover.person.dateWithAgeAtDeath' => ({required Object date, required Object age}) => '${date} (alderen ${age})',
			'errors.searchFailed' => ({required Object error}) => 'Søk mislyktes: ${error}',
			'errors.searchUnavailable' => 'Søket kunne ikke nå noen medieserver.',
			'errors.connectionTimeout' => ({required Object context}) => 'Tidsavbrudd ved lasting av ${context}',
			'errors.connectionFailed' => 'Kan ikke koble til medieserver',
			'errors.unableToLoad' => ({required Object context}) => 'Kunne ikke laste ${context}. Prøv igjen.',
			'errors.noClientAvailable' => 'Ingen klient tilgjengelig',
			'errors.pleaseEnterToken' => 'Vennligst skriv inn et token',
			'errors.invalidToken' => 'Ugyldig token',
			'errors.failedToVerifyToken' => ({required Object error}) => 'Kunne ikke verifisere token: ${error}',
			'errors.failedToSwitchProfile' => ({required Object displayName}) => 'Kunne ikke bytte til ${displayName}',
			'errors.failedToDeleteProfile' => ({required Object displayName}) => 'Kunne ikke slette ${displayName}',
			'errors.failedToRate' => 'Kunne ikke oppdatere vurderingen',
			'errors.reasonTimedOut' => 'tidsavbrudd på tilkoblingen',
			'errors.reasonUnreachable' => 'medieserveren kunne ikke nås',
			'errors.reasonRefused' => 'medieserveren avviste forespørselen',
			'errors.reasonNotFound' => 'elementet finnes ikke lenger på medieserveren',
			'errors.reasonServerError' => 'medieserveren rapporterte en feil',
			'errors.reasonCancelled' => 'forespørselen ble avbrutt',
			'errors.reasonUnexpected' => 'det oppsto en uventet feil',
			'libraries.tvLayoutTitle' => 'Bibliotekvalg på TV',
			'libraries.tvQuickMenu' => 'Hurtigmeny',
			'libraries.tvCinemaShelf' => 'Kinohylle',
			'libraries.tvPosterGallery' => 'Plakatgalleri',
			'libraries.tvOpenLibrary' => 'Åpne bibliotek',
			'libraries.tvLibraryPosition' => ({required Object index, required Object total}) => '${index} av ${total}',
			'libraries.title' => 'Biblioteker',
			'libraries.fallbackTitle' => 'Bibliotek',
			'libraries.scanLibraryFiles' => 'Skann bibliotekfiler',
			'libraries.scanLibrary' => 'Skann bibliotek',
			'libraries.analyze' => 'Analyser',
			'libraries.analyzeLibrary' => 'Analyser bibliotek',
			'libraries.refreshMetadata' => 'Oppdater metadata',
			'libraries.emptyTrash' => 'Tøm papirkurv',
			'libraries.emptyingTrash' => ({required Object title}) => 'Tømmer papirkurv for "${title}"...',
			'libraries.trashEmptied' => ({required Object title}) => 'Papirkurv tømt for "${title}"',
			'libraries.failedToEmptyTrash' => ({required Object error}) => 'Kunne ikke tømme papirkurv: ${error}',
			'libraries.analyzing' => ({required Object title}) => 'Analyserer "${title}"...',
			'libraries.analysisStarted' => ({required Object title}) => 'Analyse startet for "${title}"',
			'libraries.failedToAnalyze' => ({required Object error}) => 'Kunne ikke analysere bibliotek: ${error}',
			'libraries.noLibrariesFound' => 'Ingen biblioteker funnet',
			'libraries.allLibrariesHidden' => 'Alle biblioteker er skjult',
			'libraries.hiddenLibrariesCount' => ({required Object count}) => 'Skjulte biblioteker (${count})',
			'libraries.thisLibraryIsEmpty' => 'Dette biblioteket er tomt',
			'libraries.noItemsMatchFilters' => 'Ingen elementer samsvarer med de aktive filtrene',
			'libraries.resetFilters' => 'Tilbakestill filtre',
			'libraries.all' => 'Alle',
			'libraries.clearAll' => 'Tøm alle',
			'libraries.scanLibraryConfirm' => ({required Object title}) => 'Er du sikker på at du vil skanne "${title}"?',
			'libraries.analyzeLibraryConfirm' => ({required Object title}) => 'Er du sikker på at du vil analysere "${title}"?',
			'libraries.refreshMetadataConfirm' => ({required Object title}) => 'Er du sikker på at du vil oppdatere metadata for "${title}"?',
			'libraries.emptyTrashConfirm' => ({required Object title}) => 'Er du sikker på at du vil tømme papirkurven for "${title}"?',
			'libraries.manageLibraries' => 'Administrer biblioteker',
			'libraries.sort' => 'Sorter',
			'libraries.sortBy' => 'Sorter etter',
			'libraries.filters' => 'Filtre',
			'libraries.confirmActionMessage' => 'Er du sikker på at du vil utføre denne handlingen?',
			'libraries.showLibrary' => 'Vis bibliotek',
			'libraries.hideLibrary' => 'Skjul bibliotek',
			'libraries.libraryOptions' => 'Bibliotekalternativer',
			'libraries.content' => 'bibliotekinnhold',
			'libraries.selectLibrary' => 'Velg bibliotek',
			'libraries.filtersWithCount' => ({required Object count}) => 'Filtre (${count})',
			'libraries.noRecommendations' => 'Ingen anbefalinger tilgjengelig',
			'libraries.noCollections' => 'Ingen samlinger i dette biblioteket',
			'libraries.noFoldersFound' => 'Ingen mapper funnet',
			'libraries.folders' => 'mapper',
			'libraries.tabs.recommended' => 'Anbefalt',
			'libraries.tabs.browse' => 'Bla gjennom',
			'libraries.tabs.collections' => 'Samlinger',
			'libraries.tabs.playlists' => 'Spillelister',
			'libraries.groupings.title' => 'Gruppering',
			'libraries.groupings.all' => 'Alle',
			'libraries.groupings.movies' => 'Filmer',
			'libraries.groupings.shows' => 'TV-serier',
			'libraries.groupings.seasons' => 'Sesonger',
			'libraries.groupings.episodes' => 'Episoder',
			'libraries.groupings.artists' => 'Artister',
			'libraries.groupings.albums' => 'Album',
			'libraries.groupings.tracks' => 'Spor',
			'libraries.groupings.folders' => 'Mapper',
			'libraries.filterCategories.genre' => 'Sjanger',
			'libraries.filterCategories.year' => 'År',
			'libraries.filterCategories.contentRating' => 'Aldersgrense',
			'libraries.filterCategories.tag' => 'Tagg',
			'libraries.filterCategories.unwatched' => 'Usette',
			'libraries.filterCategories.unplayed' => 'Ikke avspilt',
			'libraries.filterCategories.favorites' => 'Favoritter',
			'libraries.filterCategories.filePath' => 'Filbane',
			'libraries.sortLabels.title' => 'Tittel',
			'libraries.sortLabels.dateAdded' => 'Dato lagt til',
			'libraries.sortLabels.releaseDate' => 'Utgivelsesdato',
			'libraries.sortLabels.rating' => 'Vurdering',
			'libraries.sortLabels.communityRating' => 'Fellesskapsvurdering',
			'libraries.sortLabels.criticRating' => 'Kritikervurdering',
			'libraries.sortLabels.userRating' => 'Brukervurdering',
			'libraries.sortLabels.datePlayed' => 'Avspillingsdato',
			'libraries.sortLabels.playCount' => 'Avspillinger',
			'libraries.sortLabels.productionYear' => 'Produksjonsår',
			'libraries.sortLabels.runtime' => 'Varighet',
			'libraries.sortLabels.officialRating' => 'Offisiell vurdering',
			'libraries.sortLabels.premiereDate' => 'Premieredato',
			'libraries.sortLabels.startDate' => 'Startdato',
			'libraries.sortLabels.airTime' => 'Sendetid',
			'libraries.sortLabels.studio' => 'Studio',
			'libraries.sortLabels.random' => 'Tilfeldig',
			'libraries.sortLabels.dateShared' => 'Delingsdato',
			'libraries.sortLabels.latestEpisodeAirDate' => 'Siste episodes sendedato',
			'libraries.sortLabels.lastEpisodeDateAdded' => 'Dato for sist lagt til episode',
			'libraries.sortLabels.dateDownloaded' => 'Dato lastet ned',
			'libraries.sortLabels.size' => 'Størrelse',
			'libraries.sortLabels.library' => 'Bibliotek',
			'libraries.advancedFilters.include' => 'Inkluder',
			'libraries.advancedFilters.exclude' => 'Ekskluder',
			'libraries.advancedFilters.any' => 'Hvilken som helst',
			'libraries.advancedFilters.yes' => 'Ja',
			'libraries.advancedFilters.no' => 'Nei',
			'libraries.advancedFilters.not' => ({required Object value}) => 'Ikke ${value}',
			'libraries.advancedFilters.valueCount' => ({required Object count}) => '${count} valgt',
			'libraries.advancedFilters.valueCountExcluded' => ({required Object count}) => '${count} ekskludert',
			'libraries.advancedFilters.searchValues' => 'Søk verdier',
			'libraries.advancedFilters.noValues' => 'Ingen verdier',
			'libraries.advancedFilters.matchContains' => 'Inneholder',
			'libraries.advancedFilters.matchNotContains' => 'Inneholder ikke',
			'libraries.advancedFilters.matchIs' => 'er',
			'libraries.advancedFilters.matchIsNot' => 'er ikke',
			'libraries.advancedFilters.matchBeginsWith' => 'Begynner med',
			'libraries.advancedFilters.matchEndsWith' => 'Ender med',
			'libraries.advancedFilters.textHint' => 'Skriv for å matche',
			'libraries.advancedFilters.from' => 'Fra',
			'libraries.advancedFilters.to' => 'Til',
			'libraries.advancedFilters.range' => ({required Object from, required Object to}) => '${from} til ${to}',
			'libraries.advancedFilters.atLeast' => ({required Object value}) => '${value} og oppover',
			'libraries.advancedFilters.atMost' => ({required Object value}) => 'Opptil ${value}',
			'libraries.advancedFilters.dateLastDays' => ({required Object count}) => 'Siste ${count} dager',
			'libraries.advancedFilters.dateLastYear' => 'Det siste året',
			'libraries.advancedFilters.dateOlderThanDays' => ({required Object count}) => 'Eldre enn ${count} dager',
			'libraries.advancedFilters.dateOlderThanYear' => 'Eldre enn ett år',
			'about.title' => 'Om',
			'about.openSourceLicenses' => 'Lisenser for åpen kildekode',
			'about.versionLabel' => ({required Object version}) => 'Versjon ${version}',
			'about.appDescription' => 'En vakker Plex-, Jellyfin- og Emby-klient for Flutter',
			'about.customSource' => 'Kildekode',
			'about.basedOnLuroka' => 'Bygget på Plezy kodebase',
			'about.viewLicensesDescription' => 'Vis lisenser for tredjepartsbiblioteker',
			'about.appSection' => 'App',
			'about.communitySection' => 'Fellesskap',
			'about.creditsSection' => 'Studiepoeng',
			'about.legalSection' => 'Lovlig',
			'about.versionMeta' => ({required Object version, required Object build, required Object platform}) => 'v${version} (${build}) · ${platform}',
			'about.versionMetaNoBuild' => ({required Object version, required Object platform}) => 'v${version} · ${platform}',
			'about.versionUnavailable' => 'Versjon utilgjengelig',
			'about.versionDetails' => 'Versjonsdetaljer',
			'about.versionDetailsTitle' => ({required Object version, required Object build}) => 'Luroka ${version} (${build})',
			'about.platformLine' => ({required Object platform}) => 'Plattform: ${platform}',
			'about.deviceLine' => ({required Object model}) => 'Enhet: ${model}',
			'about.packageLine' => ({required Object package}) => 'Pakke: ${package}',
			'about.localeLine' => ({required Object locale}) => 'Språk: ${locale}',
			'about.copyDetails' => 'Kopier detaljer',
			'about.detailsCopied' => 'Appdetaljene er kopiert',
			'about.detailsCopyFailed' => 'Kunne ikke kopiere appdetaljer',
			'about.checkForUpdatesDescription' => 'Sjekk GitHub for en nyere utgivelse',
			'about.checkingForUpdates' => 'Ser etter oppdateringer …',
			'about.whatsNew' => 'Hva er nytt',
			'about.releaseNotesUnavailable' => 'Ingen utgivelsesnotater er tilgjengelige.',
			'about.sourceCodeDescription' => 'Luroka på GitHub',
			'about.reportIssue' => 'Rapporter et problem',
			'about.reportIssueDescription' => 'Fortell oss hva som gikk galt',
			'about.documentation' => 'Dokumentasjon',
			'about.documentationDescription' => 'Oppsett, funksjoner og byggenotater',
			'about.upstreamProjectDescription' => 'Åpen kildekode-prosjekt av edde746 og bidragsytere',
			'about.upstreamWebsite' => 'Oppstrøms nettsted',
			'about.attribution' => 'Data og attribusjon',
			'about.attributionDescription' => 'Metadata, vurderinger og varemerker',
			'about.attributionBody' => 'Dette produktet bruker TMDB API, men er ikke godkjent eller sertifisert av TMDB. Popularitetslister, metadata og IMDb-vurderinger er levert av Cinemeta. Poeng beholder kildeetikettene.',
			'about.trademarkNotices' => 'Plex, Jellyfin, Emby, Trakt, Simkl, MyAnimeList, AniList, Trakt, Simkl, MyAnimeList, AniList, Trakt, deres respekterer varemerker for deres respekt, eiere. Luroka er ikke tilknyttet eller godkjent av dem.',
			'about.privacyPolicy' => 'Personvernerklæring',
			'about.privacyPolicyDescription' => 'Hvordan dataene dine håndteres',
			'about.gplLicense' => 'GNU GPL-3.0-lisens',
			'about.gplLicenseDescription' => 'Luroka er gratis programvare',
			'about.linkOpenFailed' => 'Kunne ikke åpne denne linken',
			'about.opensInBrowser' => 'Åpnes i nettleseren din',
			'about.footer' => 'Luroka er gratis programvare under GPL-3.0.',
			'about.copyright' => ({required Object year}) => '© ${year} Luroka bidragsytere',
			'serverSelection.noServersFoundForAccount' => ({required Object username, required Object email}) => 'Ingen servere funnet for ${username} (${email})',
			'serverSelection.failedToLoadServers' => ({required Object error}) => 'Kunne ikke laste servere: ${error}',
			'serverSelection.noValidServers' => 'Fant ingen brukbare servere på denne kontoen',
			'hubDetail.title' => 'Tittel',
			'hubDetail.releaseYear' => 'Utgivelsesår',
			'hubDetail.dateAdded' => 'Dato lagt til',
			'hubDetail.rating' => 'Vurdering',
			'hubDetail.noItemsFound' => 'Ingen elementer funnet',
			'logs.previousSession' => 'Forrige økt',
			'logs.currentSession' => 'Gjeldende økt',
			'logs.clearLogs' => 'Tøm logger',
			'logs.copyLogs' => 'Kopier logger',
			'logs.uploadLogs' => 'Last opp logger',
			'startup.failedTitle' => 'Luroka kunne ikke starte',
			'startup.failedBody' => 'Noe gikk galt under oppstart. Detaljene nedenfor viser hva som feilet.',
			'startup.failedBodyRepairable' => 'Luroka\'s lagrede innstillingsfil er skadet og må bygges på nytt før Luroka kan starte. Å prøve igjen hjelper ikke – velg Reparer lagring.',
			'startup.phaseLabel' => 'Trinn',
			'startup.showDetails' => 'Vis detaljer',
			'startup.hideDetails' => 'Skjul detaljer',
			'startup.copyDetails' => 'Kopier detaljer',
			'startup.detailsCopied' => 'Detaljer kopiert til utklippstavlen',
			'startup.uploadDetails' => 'Last opp detaljer',
			'startup.repairStorage' => 'Reparer lagring',
			'startup.repairTitle' => 'Reparere lagrede data?',
			'startup.repairBodyCommon' => 'Luroka\'s innstillingsfil er skadet og kan ikke leses. Reparasjon tilbakestiller alle innstillinger til standard.',
			'startup.repairBodyOneCredential' => 'Én lagret pålogging er skadet og kan ikke leses. Reparasjon fjerner bare den; de andre innstillingene dine blir urørt.',
			'startup.repairBodySignInsKept' => 'Serverne og profilene dine skal forbli pålogget.',
			'startup.repairBodySignInsLost' => 'Nøkkelen som beskytter de lagrede påloggingene dine kan ikke gjenvinnes fra denne filen, så du må logge på alle servere og profiler på nytt. Ingenting på medieserveren din påvirkes.',
			'startup.repairBodySessionsUncertain' => 'Trackere (MAL, AniList, Simkl, Trakt) og Seerr lagres separat og kan overleve eller ikke. Luroka vil fortelle deg nøyaktig hva det beholdt.',
			'startup.repairConfirm' => 'Reparer',
			'startup.repairSucceeded' => 'Lagring reparert',
			'startup.repairNeedsRestart' => 'Lagring reparert – omstart kreves',
			'startup.restartRequiredBody' => 'Dataene dine ble reparert, men Luroka må starte på nytt før det kan bruke dem. Lukk Luroka og åpne det igjen.',
			'startup.quitLuroka' => 'Avslutt Luroka',
			'startup.repairFailed' => 'Reparasjon mislyktes',
			'startup.repairKeptSignIns' => 'Serverne og profilene dine er fortsatt pålogget.',
			'startup.repairLostSignIns' => 'Nøkkelen som beskytter de lagrede påloggingene dine kunne ikke gjenvinnes. Du må logge på alle servere og profiler på nytt.',
			'startup.repairLostSessions' => 'Minst én tracker- eller Seerr-tilkobling gikk tapt og må kobles til på nytt.',
			'startup.backupTitle' => 'En kopi av den skadede filen ble beholdt',
			'startup.backupWarning' => 'Den inneholder påloggingsinformasjonen din. Ikke last den opp eller del den.',
			'startup.deleteBackup' => 'Slett kopi',
			'startup.backupDeleted' => 'Kopi slettet.',
			'startup.previousFailureTitle' => 'Luroka mislyktes i å starte forrige gang',
			'licenses.relatedPackages' => 'Relaterte pakker',
			'licenses.license' => 'Lisens',
			'licenses.licenseNumber' => ({required Object number}) => 'Lisens ${number}',
			'licenses.licensesCount' => ({required Object count}) => '${count} lisenser',
			'licenses.searchHint' => 'Søk i pakker',
			'licenses.noResults' => ({required Object query}) => 'Ingen pakker samsvarer med "${query}"',
			'licenses.clearSearch' => 'Tøm søk',
			'navigation.libraries' => 'Biblioteker',
			'navigation.downloads' => 'Nedlastinger',
			'navigation.liveTv' => 'Direkte-TV',
			'navigation.explore' => 'Utforsk',
			'explore.title' => 'Utforsk',
			'explore.selectSource' => 'Velg kilde',
			'explore.rows.watchlist' => 'Ønskeliste',
			'explore.rows.recommendedMovies' => 'Anbefalte filmer',
			'explore.rows.recommendedShows' => 'Anbefalte serier',
			'explore.rows.trendingMovies' => 'Populære filmer nå',
			'explore.rows.trendingShows' => 'Populære serier nå',
			'explore.rows.popularMovies' => 'Populære filmer',
			'explore.rows.popularShows' => 'Populære serier',
			'explore.rows.trendingAnime' => 'Populær anime nå',
			'explore.rows.suggestedAnime' => 'Foreslått anime',
			'explore.rows.airingAnime' => 'Topp pågående anime',
			'explore.rows.popularAnime' => 'Mest populær anime',
			'explore.rows.trending' => 'Populært nå',
			'explore.rows.comingSoon' => 'Kommer snart',
			'explore.rows.upcomingMovies' => 'Kommende filmer',
			'explore.rows.upcomingShows' => 'Kommende serier',
			'explore.status.airing' => 'Sendes',
			'explore.status.ended' => 'Avsluttet',
			'explore.status.canceled' => 'Avlyst',
			'explore.status.upcoming' => 'Kommende',
			'explore.episodeCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n, one: '${n} episode', other: '${n} episoder', ), 
			'explore.cast' => 'Skuespillere',
			'explore.characters' => 'Figurer',
			'explore.addToWatchlist' => 'Legg til i ønskeliste',
			'explore.removeFromWatchlist' => 'Fjern fra ønskeliste',
			'explore.addedToWatchlist' => 'Lagt til i overvåkningslisten',
			'explore.removedFromWatchlist' => 'Fjernet fra overvåkningslisten',
			'explore.watchlistUpdateFailed' => 'Kunne ikke oppdatere ønskelisten',
			'explore.watchlistNoMatch' => 'Kunne ikke koble dette elementet til en overvåkningsliste',
			'explore.notInLibrary' => 'Ikke i biblioteket ditt',
			'explore.inTheseLibraries' => 'I disse bibliotekene',
			'explore.checkingLibrary' => 'Sjekker biblioteket ditt...',
			'explore.libraryCheckFailed' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n, one: 'Kunne ikke sjekke ${n} server', other: 'Kunne ikke sjekke ${n} servere', ), 
			'explore.emptyTitle' => 'Ingenting her ennå',
			'explore.emptyMessage' => ({required Object source}) => 'Rader fra ${source} vises her når de har innhold.',
			'explore.searchHint' => ({required Object source}) => 'Søk i ${source}',
			'explore.searchEmpty' => ({required Object query}) => 'Ingen treff for "${query}"',
			'explore.searchPrompt' => ({required Object source}) => 'Søk etter filmer og serier på ${source}.',
			'explore.searchFailed' => 'Søk mislyktes. Sjekk tilkoblingen og prøv igjen.',
			'explore.badge.rankPopular' => ({required Object n}) => '#${n} populær',
			'explore.badge.rankAiring' => ({required Object n}) => '#${n} på lufta',
			'explore.badge.rankRated' => ({required Object n}) => '#${n} vurdert',
			'explore.badge.rankTrending' => ({required Object n}) => '#${n} populær nå',
			'explore.badge.rankSeasonal' => ({required Object n, required Object season}) => '#${n} i ${season}',
			'explore.badge.watchingNow' => ({required Object n}) => '${n} ser på',
			'explore.badge.available' => 'Tilgjengelig',
			'explore.badge.partiallyAvailable' => 'Delvis tilgjengelig',
			'explore.badge.availableIn4k' => '4K tilgjengelig',
			'explore.badge.requested' => 'Forespurt',
			'explore.badge.pendingApproval' => 'Venter på godkjenning',
			'explore.badge.processing' => 'Behandler',
			'explore.badge.declined' => 'Avslått',
			'explore.badge.requestFailed' => 'Forespørsel mislyktes',
			'explore.badge.requested4k' => '4K forespurt',
			'explore.badge.seasonsAvailable' => ({required Object available, required Object total}) => '${available}/${total} sesonger',
			'explore.badge.nextEpisodeIn' => ({required Object episode, required Object duration}) => 'Ep ${episode} om ${duration}',
			'explore.badge.nextAiringIn' => ({required Object duration}) => 'Neste om ${duration}',
			'explore.badge.episodesShort' => ({required Object n}) => '${n} ep.',
			'explore.badge.minutesPerEpisode' => ({required Object n}) => '${n} min/ep',
			'explore.badge.adult' => '18+',
			'explore.stats.listed' => ({required Object n}) => '${n} oppført',
			'explore.stats.viewersDay' => ({required Object n}) => '${n} så på i dag',
			'explore.stats.viewersWeek' => ({required Object n}) => '${n} så på denne uken',
			'explore.stats.viewersMonth' => ({required Object n}) => '${n} så på denne måneden',
			'explore.stats.viewersYear' => ({required Object n}) => '${n} så på i år',
			'explore.stats.viewersAllTime' => ({required Object n}) => '${n} seere',
			'explore.stats.planning' => ({required Object n}) => '${n} planlegger å se',
			'explore.stats.favorited' => ({required Object n}) => '${n} favoritter',
			'explore.stats.dropRate' => ({required Object percent}) => '${percent} droppet den',
			'explore.stats.comments' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n, one: '${n} kommentar', other: '${n} kommentarer', ), 
			'explore.stats.votes' => ({required Object n}) => '${n} stemmer',
			'explore.stats.watching' => ({required Object n}) => '${n} ser på den',
			'explore.stats.completed' => ({required Object n}) => '${n} fullførte',
			'explore.stats.onHold' => ({required Object n}) => '${n} på pause',
			'explore.stats.dropped' => ({required Object n}) => '${n} droppet',
			_ => null,
		} ?? switch (path) {
			'explore.season.winter' => 'Vinter',
			'explore.season.spring' => 'Vår',
			'explore.season.summer' => 'Sommer',
			'explore.season.fall' => 'Høst',
			'explore.season.withYear' => ({required Object season, required Object year}) => '${season} ${year}',
			'explore.format.tv' => 'TV',
			'explore.format.tvShort' => 'TV-kortfilm',
			'explore.format.movie' => 'Film',
			'explore.format.special' => 'Spesial',
			'explore.format.ova' => 'OVA',
			'explore.format.ona' => 'ONA',
			'explore.format.music' => 'Musikk',
			'explore.format.other' => 'Annet',
			'explore.sourceMaterial.original' => 'Original',
			'explore.sourceMaterial.manga' => 'Manga',
			'explore.sourceMaterial.lightNovel' => 'Light novel',
			'explore.sourceMaterial.novel' => 'Roman',
			'explore.sourceMaterial.visualNovel' => 'Visual novel',
			'explore.sourceMaterial.game' => 'Spill',
			'explore.sourceMaterial.webComic' => 'Nettserie',
			'explore.sourceMaterial.musicRelease' => 'Musikk',
			'explore.sourceMaterial.otherMedia' => 'Annet',
			'explore.creditRole.actor' => 'Skuespiller',
			'explore.creditRole.director' => 'Regissør',
			'explore.creditRole.writer' => 'Forfatter',
			'explore.creditRole.producer' => 'Produsent',
			'explore.creditRole.creator' => 'Skaper',
			'explore.creditRole.composer' => 'Komponist',
			'explore.relation.prequel' => 'Prequel',
			'explore.relation.sequel' => 'Sequel',
			'explore.relation.sideStory' => 'Bihistorie',
			'explore.relation.spinOff' => 'Spin-off',
			'explore.relation.alternativeVersion' => 'Alternativ versjon',
			'explore.relation.summary' => 'Sammendrag',
			'explore.relation.parentStory' => 'Hovedhistorie',
			'explore.relation.adaptation' => 'Adaptasjon',
			'explore.relation.other' => 'Relatert',
			'explore.broadcast' => ({required Object day, required Object time}) => 'Sendes ${day} kl. ${time}',
			'explore.broadcastWithZone' => ({required Object day, required Object time, required Object timezone}) => 'Sendes ${day} kl. ${time} ${timezone}',
			'explore.detail.originalTitle' => 'Originaltittel',
			'explore.detail.alsoKnownAs' => 'Også kjent som',
			'explore.detail.studios' => 'Studioer',
			'explore.detail.country' => 'Land',
			'explore.detail.language' => 'Språk',
			'explore.detail.released' => 'Utgitt',
			'explore.detail.physicalRelease' => 'På disk',
			'explore.detail.ended' => 'Avsluttet',
			'explore.detail.addedOn' => ({required Object date}) => 'Lagt til ${date}',
			'explore.detail.yourRating' => 'Din vurdering',
			'explore.detail.budget' => 'Budsjett',
			'explore.detail.revenue' => 'Billettinntekter',
			'explore.detail.contentAdvisory' => 'Aldersveiledning',
			'explore.detail.tags' => 'Tagger',
			'explore.detail.revealSpoilerTags' => 'Vis spoilertagger',
			'explore.detail.links' => 'Lenker',
			'explore.detail.watchOn' => 'Se på',
			'explore.detail.watchTrailer' => 'Se trailer',
			'explore.detail.openOn' => ({required Object site}) => 'Åpne på ${site}',
			'explore.detail.crew' => 'Mannskap',
			'explore.detail.ratings' => 'Vurderinger',
			'explore.detail.schedule' => 'Sendeskjema',
			'explore.detail.recommendedByUsers' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n, one: 'Anbefalt av ${n} bruker', other: 'Anbefalt av ${n} brukere', ), 
			'explore.detail.recommendedBy' => ({required Object who}) => 'Anbefalt av ${who}',
			'explore.detail.favoritedBy' => ({required Object who}) => 'Favorisert av ${who}',
			'explore.detail.unairedEpisodes' => ({required Object n}) => '${n} har ikke blitt sendt ennå',
			'explore.detail.recommendedByPercent' => ({required Object percent}) => 'Anbefalt av ${percent} av seerne',
			'explore.detail.relatedTitles' => 'Relaterte titler',
			'explore.detail.background' => 'Bakgrunn',
			'explore.totalResults' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n, one: '${n} resultat', other: '${n} resultater', ), 
			'liveTv.title' => 'Direkte-TV',
			'liveTv.guide' => 'Programguide',
			'liveTv.noChannels' => 'Ingen kanaler tilgjengelig',
			'liveTv.noDvr' => 'Ingen DVR konfigurert på noen server',
			'liveTv.serverUnavailable' => 'Direkte-TV-serveren er ikke tilgjengelig.',
			'liveTv.serverNotConnected' => 'Direkte-TV-serveren er ikke tilkoblet.',
			'liveTv.noPrograms' => 'Ingen programdata tilgjengelig',
			'liveTv.liveStreamFailed' => 'Direktesending mislyktes',
			'liveTv.unknownProgram' => 'Ukjent program',
			'liveTv.unknownHub' => 'Ukjent',
			'liveTv.unknownError' => 'Ukjent feil',
			'liveTv.channelNumber' => ({required Object number}) => 'Kanal ${number}',
			'liveTv.unknownChannel' => 'Ukjent kanal',
			'liveTv.live' => 'DIREKTE',
			'liveTv.reloadGuide' => 'Last inn programguide på nytt',
			'liveTv.searchGuide' => 'Søk i programguiden',
			'liveTv.searchHint' => 'Søk etter kanaler og programmer',
			'liveTv.searchNoResults' => ({required Object query}) => 'Ingen treff for "${query}"',
			'liveTv.channelsSection' => 'Kanaler',
			'liveTv.programsSection' => 'Programmer',
			'liveTv.now' => 'Nå',
			'liveTv.today' => 'I dag',
			'liveTv.tomorrow' => 'I morgen',
			'liveTv.midnight' => 'Midnatt',
			'liveTv.overnight' => 'Natt',
			'liveTv.morning' => 'Morgen',
			'liveTv.daytime' => 'Dagtid',
			'liveTv.evening' => 'Kveld',
			'liveTv.lateNight' => 'Sen kveld',
			'liveTv.whatsOn' => 'På TV nå',
			'liveTv.watchChannel' => 'Se kanal',
			'liveTv.favorites' => 'Favoritter',
			'liveTv.reorderFavorites' => 'Endre rekkefølge på favoritter',
			'liveTv.noFavoriteChannels' => 'Ingen favorittkanaler',
			'liveTv.noFavoriteChannelsHint' => 'Vis alle kanaler, og trykk deretter lenge på en kanal for å legge den til i favorittene dine.',
			'liveTv.showAllChannels' => 'Vis alle kanaler',
			'liveTv.favoritesLoadFailed' => 'Kunne ikke laste inn favoritter. Kontroller tilkoblingen og prøv på nytt.',
			'liveTv.favoritesUpdateFailed' => 'Kunne ikke oppdatere favorittene. Kontroller tilkoblingen og prøv på nytt.',
			'liveTv.joinSession' => 'Bli med i pågående økt',
			'liveTv.watchFromStart' => ({required Object minutes}) => 'Se fra starten (${minutes} min siden)',
			'liveTv.watchLive' => 'Se direkte',
			'liveTv.goToLive' => 'Gå til direkte',
			'liveTv.record' => 'Ta opp',
			'liveTv.recordEpisode' => 'Ta opp episode',
			'liveTv.recordSeries' => 'Ta opp serie',
			'liveTv.recordOptions' => 'Opptaksvalg',
			'liveTv.saveTo' => 'Lagre i',
			'liveTv.recordings' => 'Opptak',
			'liveTv.scheduledRecordings' => 'Planlagt',
			'liveTv.recordingRules' => 'Opptaksregler',
			'liveTv.noScheduledRecordings' => 'Ingen planlagte opptak',
			'liveTv.manageRecording' => 'Administrer opptak',
			'liveTv.cancelRecording' => 'Avbryt opptak',
			'liveTv.cancelRecordingTitle' => 'Avbryte dette opptaket?',
			'liveTv.cancelRecordingMessage' => ({required Object title}) => '${title} blir ikke lenger tatt opp.',
			'liveTv.deleteRule' => 'Slett regel',
			'liveTv.deleteRuleTitle' => 'Slette opptaksregel?',
			'liveTv.deleteRuleMessage' => ({required Object title}) => 'Fremtidige episoder av ${title} blir ikke tatt opp.',
			'liveTv.recordingScheduled' => 'Opptak planlagt',
			'liveTv.alreadyScheduled' => 'Dette programmet er allerede planlagt',
			'liveTv.dvrAdminRequired' => 'DVR-innstillinger krever en administratorkonto',
			'liveTv.recordingFailed' => 'Kunne ikke planlegge opptak',
			'liveTv.recordingTargetMissing' => 'Kunne ikke finne opptaksbibliotek',
			'liveTv.recordNotAvailable' => 'Opptak er ikke tilgjengelig for dette programmet',
			'liveTv.recordingCancelled' => 'Opptak avbrutt',
			'liveTv.recordingRuleDeleted' => 'Opptaksregel slettet',
			'liveTv.processRecordingRules' => 'Vurder regler på nytt',
			'liveTv.recordingInProgress' => 'Tar opp nå',
			'liveTv.recordingsCount' => ({required Object count}) => '${count} planlagt',
			'liveTv.editRule' => 'Rediger regel',
			'liveTv.editRuleAction' => 'Rediger',
			'liveTv.recordingRuleUpdated' => 'Opptaksregel oppdatert',
			'liveTv.guideReloadRequested' => 'Oppdatering av programguiden er forespurt',
			'liveTv.guideReloadFailed' => 'Kunne ikke oppdatere programguiden',
			'liveTv.rulesProcessRequested' => 'Ny vurdering av reglene er forespurt',
			'liveTv.rulesProcessFailed' => 'Kunne ikke kjøre opptaksreglene på nytt',
			'liveTv.recordShow' => 'Ta opp program',
			'liveTv.recordSettings.startEarly' => 'Start tidligere (sekunder)',
			'liveTv.recordSettings.endLate' => 'Slutt senere (sekunder)',
			'liveTv.recordSettings.newOnly' => 'Bare nye episoder',
			'liveTv.recordSettings.anyChannel' => 'Ta opp på alle kanaler',
			'liveTv.recordSettings.anyTime' => 'Ta opp når som helst',
			'liveTv.recordSettings.skipInLibrary' => 'Hopp over episoder som allerede finnes i biblioteket',
			'liveTv.recordSettings.keepUpTo' => 'Episoder som skal beholdes',
			'liveTv.recordSettings.keepUpToHint' => '0 beholder alle episoder',
			'liveTv.startingInMinutes' => ({required Object minutes}) => 'Starter om ${minutes} min',
			'liveTv.dayAtTime' => ({required Object day, required Object time}) => '${day} kl. ${time}',
			'liveTv.invalidPlaybackData' => ({required Object product}) => '${product} returnerte ugyldige avspillingsdata for direkte-TV',
			'liveTv.failedToStartChannel' => 'Kunne ikke starte direktekanalen',
			'liveTv.failedToBuildStreamUrl' => 'Kunne ikke opprette strømme-URL-en',
			'liveTv.playbackStartFailed' => ({required Object reason}) => 'Kunne ikke starte kanalen: ${reason}',
			'liveTv.channelSwitchFailed' => ({required Object reason}) => 'Kunne ikke bytte kanal: ${reason}',
			'collections.title' => 'Samlinger',
			'collections.collection' => 'Samling',
			'collections.empty' => 'Samlingen er tom',
			'collections.deleteCollection' => 'Slett samling',
			'collections.deleteConfirm' => ({required Object title}) => 'Slette "${title}"? Dette kan ikke angres.',
			'collections.deleted' => 'Samling slettet',
			'collections.deleteFailed' => 'Kunne ikke slette samling',
			'collections.deleteFailedWithError' => ({required Object error}) => 'Kunne ikke slette samling: ${error}',
			'collections.selectCollection' => 'Velg samling',
			'collections.collectionName' => 'Samlingsnavn',
			'collections.enterCollectionName' => 'Skriv inn samlingsnavn',
			'collections.addedToCollection' => 'Lagt til i samling',
			'collections.errorAddingToCollection' => 'Kunne ikke legge til i samling',
			'collections.created' => 'Samling opprettet',
			'collections.removeFromCollection' => 'Fjern fra samling',
			'collections.removeFromCollectionConfirm' => ({required Object title}) => 'Fjerne "${title}" fra denne samlingen?',
			'collections.removedFromCollection' => 'Fjernet fra samling',
			'collections.removeFromCollectionFailed' => 'Kunne ikke fjerne fra samling',
			'collections.removeFromCollectionError' => ({required Object error}) => 'Feil ved fjerning fra samling: ${error}',
			'collections.searchCollections' => 'Søk i samlinger...',
			'playlists.title' => 'Spillelister',
			'playlists.playlist' => 'Spilleliste',
			'playlists.noPlaylists' => 'Ingen spillelister funnet',
			'playlists.create' => 'Opprett spilleliste',
			'playlists.playlistName' => 'Spillelistenavn',
			'playlists.enterPlaylistName' => 'Skriv inn spillelistenavn',
			'playlists.delete' => 'Slett spilleliste',
			'playlists.removeItem' => 'Fjern fra spilleliste',
			'playlists.smartPlaylist' => 'Smart spilleliste',
			'playlists.itemCount' => ({required Object count}) => '${count} elementer',
			'playlists.oneItem' => '1 element',
			'playlists.emptyPlaylist' => 'Denne spillelisten er tom',
			'playlists.deleteConfirm' => 'Slett spilleliste?',
			'playlists.deleteMessage' => ({required Object name}) => 'Er du sikker på at du vil slette "${name}"?',
			'playlists.created' => 'Spilleliste opprettet',
			'playlists.deleted' => 'Spilleliste slettet',
			'playlists.itemAdded' => 'Lagt til i spilleliste',
			'playlists.itemRemoved' => 'Fjernet fra spilleliste',
			'playlists.selectPlaylist' => 'Velg spilleliste',
			'playlists.searchPlaylists' => 'Søk i spillelister...',
			'playlists.errorCreating' => 'Kunne ikke opprette spilleliste',
			'playlists.errorDeleting' => 'Kunne ikke slette spilleliste',
			'playlists.errorLoading' => 'Kunne ikke laste spillelister',
			'playlists.errorAdding' => 'Kunne ikke legge til i spilleliste',
			'playlists.errorReordering' => 'Kunne ikke omorganisere spillelisteelement',
			'playlists.errorRemoving' => 'Kunne ikke fjerne fra spilleliste',
			'music.classicView' => 'Klassisk',
			'music.vinylView' => 'Vinyl',
			'music.goToAlbum' => 'Gå til album',
			'music.goToArtist' => 'Gå til artist',
			'music.instantMix' => 'Direktemiks',
			'music.playNext' => 'Spill neste',
			'music.addToQueue' => 'Legg til i kø',
			'music.discNumber' => ({required Object n}) => 'Plate ${n}',
			'music.trackCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n, one: '${n} spor', other: '${n} spor', ), 
			'music.nowPlaying' => 'Spilles nå',
			'music.playingFrom' => ({required Object title}) => 'Spiller fra ${title}',
			'music.queue' => 'Kø',
			'music.clearQueue' => 'Tøm kø',
			'music.lyrics' => 'Sangtekst',
			'music.noLyrics' => 'Ingen sangtekst tilgjengelig',
			'music.sleepTimer' => 'Innsovningstimer',
			'music.sleepTimerEndOfTrack' => 'Slutten av sporet',
			'music.sleepTimerMinutes' => ({required Object n}) => '${n} minutter',
			'music.stopPlayback' => 'Stopp avspilling',
			'music.previousTrack' => 'Forrige spor',
			'music.nextTrack' => 'Neste spor',
			'music.repeat' => 'Gjenta',
			'music.repeatAll' => 'Gjenta alle',
			'music.repeatOne' => 'Gjenta ett spor',
			'music.instantMixNoServer' => 'Ingen server er tilgjengelig for en hurtigmiks',
			'music.instantMixFailed' => 'Kunne ikke laste inn direktemiksen',
			'music.instantMixEmpty' => 'Direktemiksen ga ingen spor',
			'music.noAudioUrl' => ({required Object track}) => 'Ingen lyd-URL er tilgjengelig for ${track}',
			'music.discography.singlesAndEps' => 'Singler og EP-er',
			'music.discography.live' => 'Live',
			'music.discography.compilations' => 'Samlealbum',
			'watchTogether.title' => 'Se sammen',
			'watchTogether.description' => 'Se innhold synkronisert med venner og familie',
			'watchTogether.createRoom' => 'Lag rom',
			'watchTogether.creatingRoom' => 'Oppretter rom ...',
			'watchTogether.joinRoom' => 'Bli med i rommet',
			'watchTogether.joiningRoom' => 'Blir med i rommet...',
			'watchTogether.connecting' => 'Kobler til...',
			'watchTogether.relayPublic' => 'Rommene bruker de offentlige Open Watch Party-reléene.',
			'watchTogether.relayCustom' => ({required Object url}) => 'Rom bruker reléet ditt på ${url}.',
			'watchTogether.recentRooms' => 'Nylige rom',
			'watchTogether.roomActions' => 'Romhandlinger',
			'watchTogether.renameRoom' => 'Gi nytt navn til rom',
			'watchTogether.removeRoom' => 'Fjern',
			'watchTogether.enterRoomCode' => 'Skriv inn koden på 6 tegn fra verten.',
			'watchTogether.roomCode' => 'Romkode',
			'watchTogether.paste' => 'Lim inn',
			'watchTogether.noCodeInClipboard' => 'Utklippstavlen inneholder ingen romkode',
			'watchTogether.copyCode' => 'Kopier kode',
			'watchTogether.codeCopied' => 'Romkode kopiert',
			'watchTogether.shareInvite' => 'Del Invitasjon',
			'watchTogether.qrShare' => 'Del QR-kode',
			'watchTogether.qrHint' => 'Skann med Luroka-appen for å bli med i dette rommet.',
			'watchTogether.phasePlaying' => 'Spiller',
			'watchTogether.phasePaused' => 'Pause',
			'watchTogether.phaseWaiting' => 'Venter på alle',
			'watchTogether.inviteCopied' => 'Invitasjonen er kopiert. Lim den inn i en melding.',
			'watchTogether.inviteMessage' => ({required Object code}) => 'Bli med i Watch Together-rommet mitt i Luroka: luroka://watch?code=${code} — eller åpne Watch Together og skriv inn ${code}.',
			'watchTogether.openSessionControls' => 'Åpne øktkontroller for Se sammen',
			'watchTogether.reconnecting' => 'Kobler på nytt ...',
			'watchTogether.reconnectingDescription' => 'Forbindelsen falt. Du blir automatisk med i rommet igjen.',
			'watchTogether.connected' => 'Tilkoblet',
			'watchTogether.disconnected' => 'Koblet fra',
			'watchTogether.youAreHost' => 'Du er verten',
			'watchTogether.hostedBy' => ({required Object name}) => 'Verten er ${name}',
			'watchTogether.hostControlsPlayback' => 'Verten kontrollerer avspilling',
			'watchTogether.anyoneCanControl' => 'Alle kan kontrollere avspilling',
			'watchTogether.roomLocked' => 'Rommet er låst',
			'watchTogether.nowPlaying' => 'Spiller nå',
			'watchTogether.nothingPlaying' => 'Ingenting som spiller',
			'watchTogether.nothingPlayingHost' => 'Spill noe fra et hvilket som helst bibliotek for å dele det med rommet.',
			'watchTogether.nothingPlayingGuest' => 'Når verten spiller noe, åpnes det her.',
			'watchTogether.notShareable' => 'Denne videoen har ingen katalogtreff, så bare personer med tilgang til samme server kan spille den.',
			'watchTogether.searching' => 'Ser etter denne videoen i bibliotekene dine...',
			'watchTogether.yourCopy' => 'Din kopi',
			'watchTogether.sharingYourCopy' => 'Du deler din kopi',
			'watchTogether.playingOtherLength' => ({required Object difference}) => 'Spiller av kopien din, ${difference}',
			'watchTogether.mismatchTitle' => 'Ditt eksemplar har en annen lengde',
			'watchTogether.mismatchDescription' => ({required Object difference}) => 'Din nærmeste kopi er ${difference} enn rommets video. Det kan være et annet kutt eller versjon.',
			'watchTogether.playAnyway' => 'Spill uansett',
			'watchTogether.chooseAnotherCopy' => 'Velg en annen kopi',
			'watchTogether.dontPlay' => 'Ikke spill',
			'watchTogether.unavailableTitle' => 'Du har ikke denne videoen',
			'watchTogether.unavailableDescription' => 'Luroka kunne ikke finne den i bibliotekene dine. Velg en kopi selv eller søk på nytt.',
			'watchTogether.chooseCopy' => 'Velg en kopi',
			'watchTogether.searchAgain' => 'Søk på nytt',
			'watchTogether.noCandidates' => 'Finner ingen kopier i bibliotekene dine.',
			'watchTogether.choiceFailed' => 'Kunne ikke spille av denne kopien for rommet',
			'watchTogether.lengthLonger' => ({required Object duration}) => '${duration} lengre',
			'watchTogether.lengthShorter' => ({required Object duration}) => '${duration} kortere',
			'watchTogether.lengthSame' => 'Samme lengde',
			'watchTogether.lengthUnknown' => 'Lengde ukjent',
			'watchTogether.joinCurrentPlayback' => 'Bli med i gjeldende avspilling',
			'watchTogether.joinCurrentPlaybackDescription' => 'Hopp tilbake til det verten ser på nå',
			'watchTogether.stopMedia' => 'Stopp video for alle',
			'watchTogether.syncOffset' => 'Synkroniseringsforskyvning',
			'watchTogether.syncOffsetDescription' => 'Skift videoen din hvis den går foran eller bak rommet.',
			'watchTogether.offsetHint' => ({required Object difference}) => 'Din kopi er ${difference} enn rommets video.',
			'watchTogether.applyDifference' => ({required Object offset}) => 'Bruk ${offset}',
			'watchTogether.offsetMinusSecond' => '-1 s',
			'watchTogether.offsetMinusTenth' => '-100 ms',
			'watchTogether.offsetPlusTenth' => '+100 ms',
			'watchTogether.offsetPlusSecond' => '+1 s',
			'watchTogether.participants' => 'Deltakere',
			'watchTogether.participantCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nb'))(n, one: '${n} deltaker', other: '${n} deltakere', ), 
			'watchTogether.hostBadge' => 'VERT',
			'watchTogether.nameYou' => ({required Object name}) => '${name} (du)',
			'watchTogether.playerIdle' => 'Inaktiv',
			'watchTogether.playerLoading' => 'Laster',
			'watchTogether.playerReady' => 'Klar',
			'watchTogether.playerBuffering' => 'Bufring',
			'watchTogether.matchSearching' => 'Søker',
			'watchTogether.matchMatched' => 'Har videoen',
			'watchTogether.matchMismatched' => 'Ulik lengde',
			'watchTogether.matchUnavailable' => 'Har ikke videoen',
			'watchTogether.participantOffset' => ({required Object offset}) => 'Tidsforskyvning ${offset}',
			'watchTogether.makeHost' => 'Gjør til vert',
			'watchTogether.makeHostQuestion' => 'Overfør vert?',
			'watchTogether.makeHostConfirm' => ({required Object name}) => '${name} vil kontrollere avspillingen og styre økten for alle.',
			'watchTogether.transfer' => 'Overfør',
			'watchTogether.removeParticipant' => 'Fjern fra rommet',
			'watchTogether.removeParticipantQuestion' => ({required Object name}) => 'Vil du fjerne ${name}?',
			'watchTogether.removeParticipantConfirm' => ({required Object name}) => '${name} forlater rommet. De kan bli med igjen med koden med mindre du låser rommet.',
			'watchTogether.remove' => 'Fjern',
			'watchTogether.roomSettings' => 'Rominnstillinger',
			'watchTogether.letEveryoneControl' => 'La alle styre avspillingen',
			'watchTogether.lockRoom' => 'Låserom',
			'watchTogether.lockRoomDescription' => 'Ingen nye kan bli med',
			'watchTogether.leaveRoom' => 'Forlat rommet',
			'watchTogether.leaveRoomQuestion' => 'Forlate rommet?',
			'watchTogether.leaveRoomConfirm' => 'Du kan bli med igjen med romkoden.',
			'watchTogether.leave' => 'Forlat',
			'watchTogether.endRoom' => 'Sluttrom',
			'watchTogether.endRoomQuestion' => 'Sluttrom?',
			'watchTogether.endRoomConfirm' => 'Dette avslutter rommet for alle.',
			'watchTogether.end' => 'Avslutt',
			'watchTogether.playBlockedTitle' => 'Avspillingen startet ikke',
			'watchTogether.playBlockedDescription' => 'Trykk på play for å begynne å se med rommet.',
			'watchTogether.notices.pressedPlay' => ({required Object name}) => '${name} trykket på play',
			'watchTogether.notices.playbackStarted' => 'Avspillingen startet',
			'watchTogether.notices.paused' => ({required Object name}) => '${name} satte avspillingen på pause',
			'watchTogether.notices.playbackPaused' => 'Avspillingen er satt på pause',
			'watchTogether.notices.jumpedTo' => ({required Object name, required Object position}) => '${name} hoppet til ${position}',
			'watchTogether.notices.roomJumpedTo' => ({required Object position}) => 'Hoppet til ${position}',
			'watchTogether.notices.changedSpeed' => ({required Object name, required Object speed}) => '${name} satte hastigheten til ${speed}',
			'watchTogether.notices.speedChanged' => ({required Object speed}) => 'Hastighet satt til ${speed}',
			'watchTogether.notices.startedMedia' => ({required Object name, required Object title}) => '${name} startet ${title}',
			'watchTogether.notices.mediaStarted' => ({required Object title}) => 'Spiller nå ${title}',
			'watchTogether.notices.stoppedMedia' => ({required Object name}) => '${name} stoppet videoen',
			'watchTogether.notices.mediaStopped' => 'Videoen stoppet',
			'watchTogether.notices.waitingFor' => ({required Object name}) => 'Venter på ${name}...',
			'watchTogether.notices.waitingForSomeone' => 'Venter på at noen skal ta igjen...',
			'watchTogether.notices.finished' => 'Ferdig',
			'watchTogether.notices.hostChangedTo' => ({required Object name}) => '${name} er nå verten',
			'watchTogether.notices.youAreNowHost' => 'Du er nå verten',
			'watchTogether.notices.joined' => ({required Object name}) => '${name} ble med',
			'watchTogether.notices.left' => ({required Object name}) => '${name} forlot',
			'watchTogether.notices.controlRefused' => 'Bare verten kan kontrollere avspillingen',
			'watchTogether.notices.searchFailed' => 'Noen servere kunne ikke søkes etter rommets video',
			'watchTogether.notices.playBlocked' => 'Trykk på play for å starte',
			'watchTogether.notices.shareFailed' => 'Kunne ikke dele denne videoen med rommet',
			'watchTogether.notices.notShared' => 'Nedlastede videoer deles ikke med rommet',
			'watchTogether.notices.openFailed' => 'Kunne ikke åpne rommets video',
			'watchTogether.ended.ended' => 'Verten avsluttet rommet',
			'watchTogether.ended.kicked' => 'Du ble fjernet fra rommet',
			'watchTogether.ended.expired' => 'Rommet gikk ut på dato',
			'watchTogether.ended.replaced' => 'Du ble med i dette rommet på en annen enhet',
			'watchTogether.ended.lost' => 'Mistet forbindelsen til rommet',
			'watchTogether.errors.invalidCode' => 'Det er ikke en romkode. Koder har 6 bokstaver og sifre, uten 0, 1, I, L eller O.',
			'watchTogether.errors.roomNotFound' => 'Ingen rom har den koden. Det kan ha tatt slutt.',
			'watchTogether.errors.roomFull' => 'Det rommet er fullt.',
			'watchTogether.errors.roomLocked' => 'Verten låste det rommet.',
			'watchTogether.errors.relayFull' => 'Watch Together er opptatt akkurat nå. Prøv igjen senere.',
			'watchTogether.errors.unreachable' => 'Kunne ikke nå Watch Together-reléet. Sjekk tilkoblingen din.',
			'watchTogether.errors.rateLimited' => 'For mange forsøk. Vent et øyeblikk og prøv igjen.',
			'watchTogether.errors.clientBlocked' => 'Denne versjonen av Luroka kan ikke bruke reléet. Oppdater appen.',
			'watchTogether.errors.forbidden' => 'Bare verten kan gjøre det.',
			'watchTogether.errors.notInRoom' => 'Du er ikke i et rom.',
			'watchTogether.errors.alreadyInRoom' => 'Du er allerede i et rom.',
			'watchTogether.errors.resumeFailed' => 'Kunne ikke bli med i rommet igjen.',
			'watchTogether.errors.unsupported' => 'Reléet støtter ikke dette.',
			'watchTogether.errors.generic' => 'Noe gikk galt. Prøv igjen.',
			'watchTogether.untitledEpisode' => ({required Object number}) => 'Episode ${number}',
			'downloads.title' => 'Nedlastinger',
			'downloads.manage' => 'Administrer',
			'downloads.tvShows' => 'TV-serier',
			'downloads.movies' => 'Filmer',
			'downloads.music' => 'Musikk',
			'downloads.tracksQueued' => ({required Object count}) => '${count} spor i nedlastingskø',
			'downloads.noDownloads' => 'Ingen nedlastinger ennå',
			'downloads.noDownloadsDescription' => 'Nedlastet innhold vil vises her for frakoblet visning',
			'downloads.downloadNow' => 'Last ned',
			'downloads.deleteDownload' => 'Slett nedlasting',
			'downloads.retryDownload' => 'Prøv nedlasting på nytt',
			'downloads.downloadQueued' => 'Nedlasting i kø',
			'downloads.downloadResumed' => 'Nedlasting gjenopptatt',
			'downloads.serverErrorBitrate' => 'Serverfeil: filen kan overskride grensen for ekstern bitrate',
			'downloads.storageFull' => 'Nedlastingene ble stoppet for å beskytte ledig lagringsplass. Frigjør plass eller velg en annen nedlastingsplassering, og prøv igjen.',
			'downloads.storageUnavailable' => 'Nedlastingene ble stoppet fordi tilgjengelig lagringsplass ikke kunne sjekkes. Sjekk nedlastingsstedet, og prøv igjen.',
			'downloads.episodesQueued' => ({required Object count}) => '${count} episoder i nedlastingskø',
			'downloads.downloadDeleted' => 'Nedlasting slettet',
			'downloads.deleteConfirm' => ({required Object title}) => 'Slette "${title}" fra denne enheten?',
			'downloads.deleteCollectionDownloads' => 'Slett nedlastinger',
			'downloads.deleteCollectionDownloadsConfirm' => ({required Object title}) => 'Vil du slette hver nedlasting i "${title}" fra denne enheten?',
			'downloads.collectionDownloadsDeleted' => 'Nedlastinger slettet',
			'downloads.cancelledDownloadTitle' => 'Avbrutt nedlasting',
			'downloads.cancelledDownloadMessage' => 'Denne nedlastingen ble avbrutt. Hva vil du gjøre?',
			'downloads.allEpisodesAlreadyDownloaded' => 'Alle episoder er allerede lastet ned',
			'downloads.resumeDownload' => 'Gjenoppta nedlasting',
			'downloads.cancelledDownload' => 'Avbrutt nedlasting',
			'downloads.syncingFile' => ({required Object file, required Object status}) => '${file} (synkroniserer ${status})',
			'downloads.downloadedFileClickToComplete' => ({required Object file}) => '${file} lastet ned – klikk for å fullføre',
			'downloads.partialDownloadClickToComplete' => 'Delvis lastet ned – klikk for å fullføre',
			'downloads.deleting' => 'Sletter...',
			'downloads.deletingWithProgress' => ({required Object title, required Object current, required Object total}) => 'Sletter ${title}... (${current} av ${total})',
			'downloads.queuedTooltip' => 'I kø',
			'downloads.queuedFilesTooltip' => ({required Object files}) => 'I kø: ${files}',
			'downloads.downloadingTooltip' => 'Laster ned...',
			'downloads.downloadingFilesTooltip' => ({required Object files}) => 'Laster ned ${files}',
			'downloads.noDownloadsTree' => 'Ingen nedlastinger',
			'downloads.pauseAll' => 'Pause alle',
			'downloads.resumeAll' => 'Gjenoppta alle',
			'downloads.retryAll' => 'Prøv alle på nytt',
			'downloads.retryFailed' => 'Prøv mislykkede nedlastinger på nytt',
			'downloads.deleteAll' => 'Slett alle',
			'downloads.selectVersion' => 'Velg versjon',
			'downloads.allEpisodes' => 'Alle episoder',
			'downloads.unwatchedOnly' => 'Kun usette',
			'downloads.nextNUnwatched' => ({required Object count}) => 'Neste ${count} usette',
			'downloads.customAmount' => 'Egendefinert antall...',
			'downloads.includeSpecials' => 'Inkluder spesialepisoder',
			'downloads.howManyEpisodes' => 'Hvor mange episoder?',
			'downloads.invalidEpisodeCount' => 'Angi et gyldig antall episoder.',
			'downloads.keepSynced' => 'Hold synkronisert',
			'downloads.downloadOnce' => 'Last ned én gang',
			'downloads.keepNUnwatched' => ({required Object count}) => 'Behold ${count} usette',
			'downloads.editSyncRule' => 'Rediger synkroniseringsregel',
			'downloads.removeSyncRule' => 'Fjern synkroniseringsregel',
			'downloads.removeSyncRuleConfirm' => ({required Object title}) => 'Slutte å synkronisere "${title}"? Nedlastede episoder beholdes.',
			'downloads.removeListSyncRuleConfirm' => ({required Object title}) => 'Slutte å synkronisere «${title}»?',
			'downloads.deleteSyncRuleDownloads' => 'Slett også tilknyttede nedlastinger',
			'downloads.deleteSyncRuleDownloadsDescription' => 'Nedlastinger som brukes av en annen synkroniseringsregel eller profil, beholdes.',
			'downloads.syncRuleCreated' => ({required Object count}) => 'Synkroniseringsregel opprettet — beholder ${count} usette episoder',
			'downloads.syncRuleUpdated' => 'Synkroniseringsregel oppdatert',
			'downloads.syncRuleRemoved' => 'Synkroniseringsregel fjernet',
			'downloads.syncRuleAndDownloadsRemoved' => 'Synkroniseringsregel og tilknyttede nedlastinger fjernet',
			'downloads.syncRuleCleanupBusy' => 'Synkroniseringsreglene oppdateres for øyeblikket. Prøv igjen om et øyeblikk.',
			'downloads.syncRuleCleanupUnavailable' => 'Tilknyttede nedlastinger kunne ikke identifiseres på en trygg måte. Koble til serveren på nytt og prøv igjen, eller fjern regelen uten å slette nedlastingene.',
			'downloads.syncedNewEpisodes' => ({required Object count, required Object title}) => 'Synkroniserte ${count} nye episoder for ${title}',
			'downloads.activeSyncRules' => 'Synkroniseringsregler',
			'downloads.noSyncRules' => 'Ingen synkroniseringsregler',
			'downloads.manageSyncRule' => 'Administrer synkronisering',
			'downloads.editEpisodeCount' => 'Antall episoder',
			'downloads.editSyncFilter' => 'Synkroniseringsfilter',
			'downloads.syncAllItems' => 'Synkroniserer alle elementer',
			'downloads.syncUnwatchedItems' => 'Synkroniserer usette elementer',
			'downloads.syncRuleServerContext' => ({required Object server, required Object status}) => 'Server: ${server} • ${status}',
			'downloads.syncRuleAvailable' => 'Tilgjengelig',
			'downloads.syncRuleOffline' => 'Frakoblet',
			'downloads.syncRuleSignInRequired' => 'Innlogging kreves',
			'downloads.syncRuleAccessDenied' => 'Tilgang nektet',
			'downloads.syncRuleNotAvailableForProfile' => 'Ikke tilgjengelig for gjeldende profil',
			'downloads.syncRuleUnknownServer' => 'Ukjent server',
			'downloads.syncRuleListCreated' => 'Synkroniseringsregel opprettet',
			'downloads.backgroundWarning.bannerBlocked' => 'Nedlastinger stopper når du forlater appen',
			'downloads.backgroundWarning.bannerDegraded' => 'Bakgrunnsnedlastinger kan være begrenset',
			'downloads.backgroundWarning.bannerAction' => 'Detaljer',
			'downloads.backgroundWarning.sheetTitle' => 'Bakgrunnsnedlastinger er blokkert',
			'downloads.backgroundWarning.sheetTitleDegraded' => 'Bakgrunnsnedlastinger kan være begrenset',
			'downloads.backgroundWarning.sheetIntro' => 'Android hindrer Luroka i å laste ned pålitelig i bakgrunnen.',
			'downloads.backgroundWarning.sheetIntroDegraded' => 'Enheten din begrenser når Luroka kan laste ned i bakgrunnen.',
			'downloads.backgroundWarning.reasonBackgroundRestricted' => 'Bakgrunnsbruken til Luroka er begrenset. Sett batteribruk eller bakgrunnsbruk til «Ubegrenset».',
			'downloads.backgroundWarning.reasonStandbyRestricted' => 'Android har satt Luroka i begrenset hvilemodus. Sett batteribruken til «Ubegrenset».',
			'downloads.backgroundWarning.reasonDownloadChannelBlocked' => 'Varsler om nedlastinger er slått av, så fremdrift og kontroller kan være utilgjengelige.',
			'downloads.backgroundWarning.reasonNotificationsDisabled' => 'Varsler er slått av. På Android 13 eller nyere kreves de for lange bakgrunnsnedlastinger.',
			'downloads.backgroundWarning.reasonDataSaver' => 'Datasparing er slått på og blokkerer bakgrunnsnedlastinger via mobildata. Nedlastinger skal fortsatt fungere på Wi-Fi.',
			'downloads.backgroundWarning.reasonOemUnknown' => 'Nedlastinger har stoppet gjentatte ganger mens Luroka var i bakgrunnen. Sjekk innstillingene for batteribruk eller bakgrunnsbruk for Luroka.',
			'downloads.backgroundWarning.openSettings' => 'Åpne innstillinger',
			'downloads.backgroundWarning.stillNotWorking' => 'Enhetsspesifikk hjelp',
			'downloads.backgroundWarning.stillNotWorkingDescription' => 'Se fremgangsmåten for enheten din, eller send en logg fra Innstillinger › Vis logger hvis problemet vedvarer.',
			'downloads.backgroundWarning.dialogTitle' => 'Nedlastinger blir kanskje ikke fullført',
			'downloads.backgroundWarning.dialogDownloadAnyway' => 'Last ned likevel',
			'downloads.backgroundWarning.dialogFixFirst' => 'Løs dette først',
			'downloads.backgroundWarning.statusTile' => 'Bakgrunnsnedlastinger',
			'downloads.backgroundWarning.statusOk' => 'Kan kjøre i bakgrunnen',
			'downloads.backgroundWarning.statusBlocked' => 'Blokkert av systeminnstillinger',
			'downloads.backgroundWarning.statusDegraded' => 'Begrenset av systeminnstillinger',
			'downloads.backgroundWarning.statusUnknown' => 'Ikke sjekket ennå',
			'downloads.backgroundWarning.settingsUnavailable' => 'Kunne ikke åpne systeminnstillingene på denne enheten',
			'downloads.backgroundWarning.linkUnavailable' => 'Kunne ikke åpne dontkillmyapp.com på denne enheten',
			'downloads.options' => 'Valg for nedlastinger',
			'downloads.groupings.library' => 'Bibliotek',
			'downloads.groupings.collections' => 'Samlinger',
			'downloads.unknownLibrary' => 'Ukjent bibliotek',
			'downloads.unknownShow' => 'Ukjent serie',
			'downloads.unknownSeason' => 'Ukjent sesong',
			'downloads.unknownAlbum' => 'Ukjent album',
			'downloads.completedOfTotal' => ({required Object completed, required Object total}) => '${completed}/${total} fullført',
			'downloads.errorFileNotFound' => 'Filen ble ikke funnet (404)',
			'downloads.errorDownloadNotAllowed' => 'Serveren tillater ikke nedlasting (403)',
			'downloads.errorDownloadFailed' => 'Nedlastingen mislyktes',
			'downloads.errorDownloadFailedWithReason' => ({required Object reason}) => 'Nedlastingen mislyktes: ${reason}',
			'downloads.errorHttpStatus' => ({required Object status}) => 'Nedlastingen mislyktes (HTTP ${status})',
			'downloads.errorPostProcessing' => ({required Object reason}) => 'Etterbehandlingen mislyktes: ${reason}',
			'downloads.reasonFileNotSaved' => 'filen kunne ikke lagres på denne enheten',
			_ => null,
		} ?? switch (path) {
			'downloads.reasonCannotResume' => 'den delvise nedlastingen kunne ikke gjenopptas',
			'downloads.reasonDeviceStorageFull' => 'denne enheten er tom for lagringsplass',
			'downloads.notificationDownloading' => 'Laster ned...',
			'downloads.notificationComplete' => 'Nedlastingen er fullført',
			'downloads.notificationPaused' => 'Nedlastingen er satt på pause',
			'shaders.title' => 'Shadere',
			'shaders.noShaderDescription' => 'Ingen videoforbedring',
			'shaders.nvscalerDescription' => 'NVIDIA bildeskalering for skarpere video',
			'shaders.artcnnVariantNeutral' => 'Nøytral',
			'shaders.artcnnVariantDenoise' => 'Støyreduksjon',
			'shaders.artcnnVariantDenoiseSharpen' => 'Støyreduksjon + skarphet',
			'shaders.qualityFast' => 'Rask',
			'shaders.qualityHQ' => 'Høy kvalitet',
			'shaders.mode' => 'Modus',
			'shaders.importShader' => 'Importer shader',
			'shaders.customShaderDescription' => 'Egendefinert GLSL-shader',
			'shaders.shaderImported' => 'Shader importert',
			'shaders.shaderImportFailed' => 'Kunne ikke importere shader',
			'shaders.deleteShader' => 'Slett shader',
			'shaders.deleteShaderConfirm' => ({required Object name}) => 'Slette "${name}"?',
			'companionRemote.title' => 'Fjernkontroll',
			'companionRemote.connectedTo' => ({required Object name}) => 'Tilkoblet ${name}',
			'companionRemote.unknownDevice' => 'Ukjent enhet',
			'companionRemote.session.startingServer' => 'Starter fjernserver...',
			'companionRemote.session.hostAddress' => 'Vertsadresse',
			'companionRemote.session.connected' => 'Tilkoblet',
			'companionRemote.session.serverRunning' => 'Fjernserver aktiv',
			'companionRemote.session.serverStopped' => 'Fjernserver stoppet',
			'companionRemote.session.serverRunningDescription' => 'Mobilenheter på nettverket ditt kan koble til denne appen',
			'companionRemote.session.serverStoppedDescription' => 'Start serveren for å la mobilenheter koble til',
			'companionRemote.session.usePhoneToControl' => 'Bruk mobilenheten din til å styre denne appen',
			'companionRemote.session.startServer' => 'Start server',
			'companionRemote.session.stopServer' => 'Stopp server',
			'companionRemote.session.minimize' => 'Minimer',
			'companionRemote.session.manualAddressHint' => 'Manuell tilkoblingsadresse:',
			'companionRemote.pairing.discoveryDescription' => 'Luroka-enheter med samme Plex-konto vises her',
			'companionRemote.pairing.hostAddressHint' => '192.168.1.100:48632',
			'companionRemote.pairing.connecting' => 'Kobler til...',
			'companionRemote.pairing.searchingForDevices' => 'Søker etter enheter...',
			'companionRemote.pairing.noDevicesFound' => 'Ingen enheter funnet på nettverket ditt',
			'companionRemote.pairing.noDevicesHint' => 'Åpne Luroka på datamaskinen, og bruk samme Wi-Fi',
			'companionRemote.pairing.availableDevices' => 'Tilgjengelige enheter',
			'companionRemote.pairing.manualConnection' => 'Manuell tilkobling',
			'companionRemote.pairing.cryptoInitFailed' => 'Kunne ikke starte sikker tilkobling. Logg inn på Plex først.',
			'companionRemote.pairing.validationHostRequired' => 'Vennligst oppgi vertsadresse',
			'companionRemote.pairing.validationHostFormat' => 'Format må være IP:port (f.eks. 192.168.1.100:48632)',
			'companionRemote.pairing.connectionTimedOut' => 'Tilkoblingen fikk tidsavbrudd. Bruk samme nettverk på begge enheter.',
			'companionRemote.pairing.sessionNotFound' => 'Enhet ikke funnet. Sørg for at Luroka kjører på verten.',
			'companionRemote.pairing.authFailed' => 'Autentisering mislyktes. Begge enheter må bruke samme Plex-konto.',
			'companionRemote.pairing.failedToConnect' => ({required Object error}) => 'Kunne ikke koble til: ${error}',
			'companionRemote.remote.disconnectConfirm' => 'Vil du koble fra fjernøkten?',
			'companionRemote.remote.reconnecting' => 'Kobler til på nytt...',
			'companionRemote.remote.attemptOf' => ({required Object current}) => 'Forsøk ${current} av 5',
			'companionRemote.remote.retryNow' => 'Prøv nå',
			'companionRemote.remote.tabRemote' => 'Fjernkontroll',
			'companionRemote.remote.tabPlay' => 'Spill av',
			'companionRemote.remote.tabMore' => 'Mer',
			'companionRemote.remote.menu' => 'Meny',
			'companionRemote.remote.tabNavigation' => 'Fanenavigering',
			'companionRemote.remote.tabDiscover' => 'Oppdag',
			'companionRemote.remote.tabLibraries' => 'Biblioteker',
			'companionRemote.remote.tabSearch' => 'Søk',
			'companionRemote.remote.tabDownloads' => 'Nedlastinger',
			'companionRemote.remote.tabSettings' => 'Innstillinger',
			'companionRemote.remote.previous' => 'Forrige',
			'companionRemote.remote.playPause' => 'Spill av/Pause',
			'companionRemote.remote.next' => 'Neste',
			'companionRemote.remote.seekBack' => 'Spol tilbake',
			'companionRemote.remote.stop' => 'Stopp',
			'companionRemote.remote.seekForward' => 'Spol fremover',
			'companionRemote.remote.volume' => 'Volum',
			'companionRemote.remote.volumeDown' => 'Ned',
			'companionRemote.remote.volumeUp' => 'Opp',
			'companionRemote.remote.fullscreen' => 'Fullskjerm',
			'companionRemote.remote.subtitles' => 'Undertekster',
			'companionRemote.remote.audio' => 'Lyd',
			'companionRemote.remote.searchHint' => 'Søk på datamaskinen...',
			'companionRemote.errors.noNetworkInterface' => 'Fant ingen nettverksgrensesnitt',
			'companionRemote.errors.authenticationFailed' => 'Autentisering mislyktes',
			'companionRemote.errors.serverStartFailed' => ({required Object error}) => 'Kunne ikke starte fjernserveren: ${error}',
			'companionRemote.errors.commandFailed' => ({required Object error}) => 'Kunne ikke sende fjernkommando: ${error}',
			'companionRemote.errors.joinTimedOut' => 'Tidsavbrudd ved tilkobling til økt',
			'companionRemote.errors.failedToConnectAnyAddress' => 'Kunne ikke koble til noen adresse',
			'companionRemote.errors.connectionLostAfterAttempts' => ({required Object attempts}) => 'Tilkobling mistet etter ${attempts} forsøk',
			'companionRemote.errors.connectionLost' => 'Tilkobling mistet',
			'companionRemote.closedBeforeAuth' => 'Tilkoblingen ble lukket før autentisering',
			'videoSettings.playbackSpeed' => 'Avspillingshastighet',
			'videoSettings.normalSpeed' => 'Normal',
			'videoSettings.sleepTimerActive' => ({required Object duration}) => 'Aktiv (${duration})',
			'videoSettings.zoom' => 'Zoom',
			'videoSettings.sleepTimer' => 'Innsovningstimer',
			'videoSettings.audioSync' => 'Lydsynkronisering',
			'videoSettings.resyncPlayback' => 'Synkroniser avspilling på nytt',
			'videoSettings.resyncPlaybackDescription' => 'Oppdater lyd og video ved gjeldende posisjon',
			'videoSettings.resyncPlaybackDone' => 'Ny synkronisering forespurt',
			'videoSettings.resyncPlaybackFailed' => 'Kunne ikke synkronisere avspillingen',
			'videoSettings.subtitleSync' => 'Undertekstsynkronisering',
			'videoSettings.hdr' => 'HDR',
			'videoSettings.hdrUnsupported' => 'HDR er ikke tilgjengelig her – denne skrivebordskompositoren eller videoutgangen kan ikke overføre HDR.',
			'videoSettings.hdrToneMapping' => 'HDR-tonekartlegging',
			'videoSettings.hdrToneMappingCompositor' => 'Kompositor',
			'videoSettings.hdrToneMappingCompositorDescription' => 'Send kildens HDR-metadata videre, og la skrivebordskompositoren utføre tonekartleggingen.',
			'videoSettings.hdrToneMappingPlayer' => 'Spiller',
			'videoSettings.hdrToneMappingPlayerDescription' => 'Tilpass til skjermens maksimale lysstyrke i spilleren, og send deretter resultatet til kompositoren.',
			'videoSettings.hdrToneMappingFailed' => 'Kunne ikke endre HDR-tonekartleggingen – den forrige modusen er fortsatt aktiv.',
			'videoSettings.audioOutput' => 'Lydutgang',
			'videoSettings.performanceOverlay' => 'Ytelsesoverlegg',
			'videoSettings.audioOutputDolbyAtmos' => 'Dolby Atmos',
			'videoSettings.audioOutputDolbyAudio' => 'Dolby Audio',
			'videoSettings.audioOutputSurround' => 'Surround',
			'videoSettings.audioOutputSpatial' => 'Romlig lyd',
			'videoSettings.audioOutputStereo' => 'Stereo',
			'videoSettings.audioNormalization' => 'Normaliser lydstyrke',
			'videoSettings.audioNormalizationDisablesPassthrough' => 'Dekoder lyd til PCM; direkte lydutgang er av mens dette er på',
			'performanceOverlay.color' => 'Farge',
			'performanceOverlay.performance' => 'Ytelse',
			'performanceOverlay.buffer' => 'Buffer',
			'performanceOverlay.app' => 'App',
			'performanceOverlay.decoder' => 'Dekoder',
			'performanceOverlay.rawDecoder' => 'Rå dekoder',
			'performanceOverlay.tunneling' => 'Tunneling',
			'performanceOverlay.passthrough' => 'Direkte utgang',
			'performanceOverlay.aspect' => 'Format',
			'performanceOverlay.rotation' => 'Rotasjon',
			'performanceOverlay.dvSource' => 'DV-kilde',
			'performanceOverlay.dvPath' => 'DV-sti',
			'performanceOverlay.dvRouteDecoder' => 'Dolby Vision dekoder',
			'performanceOverlay.dvRouteDecoderP81' => 'Dolby Vision-dekoder (P7→8.1)',
			'performanceOverlay.dvRouteBaseLayer' => 'Grunnlag',
			'performanceOverlay.dvRouteBaseLayerHdr10' => 'HDR10 basislag',
			'performanceOverlay.dvRouteBaseLayerHlg' => 'HLG basislag',
			'performanceOverlay.dvRouteBaseLayerSdr' => 'SDR basislag',
			'performanceOverlay.dvRouteReshaped' => 'RPU omformet (gpu-neste)',
			'performanceOverlay.p7Conversion' => 'P7-konv.',
			'performanceOverlay.sampleRate' => 'Samplingsrate',
			'performanceOverlay.pixelFormat' => 'Pikselformat',
			'performanceOverlay.hwFormat' => 'HW-format',
			'performanceOverlay.matrix' => 'Matrise',
			'performanceOverlay.primaries' => 'Primærfarger',
			'performanceOverlay.transfer' => 'Overføring',
			'performanceOverlay.renderFps' => 'Gjengivelses-FPS',
			'performanceOverlay.displayFps' => 'Skjerm-FPS',
			'performanceOverlay.avSync' => 'A/V-synk',
			'performanceOverlay.dropped' => 'Tapte',
			'performanceOverlay.dvRpus' => 'DV RPU-er',
			'performanceOverlay.dvRpuAverage' => 'DV RPU snitt',
			'performanceOverlay.dvSampleAverage' => 'DV-sample snitt',
			'performanceOverlay.maxLuma' => 'Maks luma',
			'performanceOverlay.minLuma' => 'Min luma',
			'performanceOverlay.maxCll' => 'MaxCLL',
			'performanceOverlay.maxFall' => 'MaxFALL',
			'performanceOverlay.cacheUsed' => 'Brukt hurtigbuffer',
			'performanceOverlay.cacheLimit' => 'Grense for hurtigbuffer',
			'performanceOverlay.speed' => 'Hastighet',
			'performanceOverlay.player' => 'Spiller',
			'performanceOverlay.memory' => 'Minne',
			'performanceOverlay.uiFps' => 'UI FPS',
			'performanceOverlay.fps' => 'FPS',
			'performanceOverlay.decoderAndroidHw' => 'Android-maskinvare',
			'performanceOverlay.decoderNvidiaHw' => 'NVIDIA-maskinvare',
			'performanceOverlay.decoderQualcommHw' => 'Qualcomm-maskinvare',
			'performanceOverlay.decoderMediatekHw' => 'MediaTek-maskinvare',
			'performanceOverlay.decoderExynosHw' => 'Exynos-maskinvare',
			'performanceOverlay.decoderSoftware' => 'Programvare',
			'performanceOverlay.decoderHardware' => 'Maskinvare',
			'performanceOverlay.tunnelingActive' => 'Aktiv',
			'performanceOverlay.dvRpuFailed' => ({required Object converted, required Object failures}) => '${converted} (${failures} mislyktes)',
			'externalPlayer.title' => 'Ekstern spiller',
			'externalPlayer.useExternalPlayer' => 'Bruk ekstern spiller',
			'externalPlayer.useExternalPlayerDescription' => 'Åpne videoer i en annen app',
			'externalPlayer.selectPlayer' => 'Velg spiller',
			'externalPlayer.customPlayers' => 'Egendefinerte spillere',
			'externalPlayer.systemDefault' => 'Systemstandard',
			'externalPlayer.addCustomPlayer' => 'Legg til egendefinert spiller',
			'externalPlayer.playerName' => 'Spillernavn',
			'externalPlayer.playerNameHint' => 'Min spiller',
			'externalPlayer.playerCommand' => 'Kommando',
			'externalPlayer.playerPackage' => 'Pakkenavn',
			'externalPlayer.playerUrlScheme' => 'URL-skjema',
			'externalPlayer.off' => 'Av',
			'externalPlayer.launchFailed' => 'Kunne ikke åpne ekstern spiller',
			'externalPlayer.appNotInstalled' => ({required Object name}) => '${name} er ikke installert',
			'externalPlayer.playInExternalPlayer' => 'Spill av i ekstern spiller',
			'metadataEdit.editMetadata' => 'Rediger...',
			'metadataEdit.screenTitle' => 'Rediger metadata',
			'metadataEdit.basicInfo' => 'Grunnleggende informasjon',
			'metadataEdit.artwork' => 'Grafikk',
			'metadataEdit.advancedSettings' => 'Avanserte innstillinger',
			'metadataEdit.title' => 'Tittel',
			'metadataEdit.sortTitle' => 'Sorteringstittel',
			'metadataEdit.originalTitle' => 'Originaltittel',
			'metadataEdit.releaseDate' => 'Utgivelsesdato',
			'metadataEdit.contentRating' => 'Aldersgrense',
			'metadataEdit.studio' => 'Studio',
			'metadataEdit.tagline' => 'Slagord',
			'metadataEdit.summary' => 'Sammendrag',
			'metadataEdit.poster' => 'Plakat',
			'metadataEdit.background' => 'Bakgrunn',
			'metadataEdit.logo' => 'Logo',
			'metadataEdit.squareArt' => 'Kvadratisk bilde',
			'metadataEdit.selectPoster' => 'Velg plakat',
			'metadataEdit.selectBackground' => 'Velg bakgrunn',
			'metadataEdit.selectLogo' => 'Velg logo',
			'metadataEdit.selectSquareArt' => 'Velg kvadratisk bilde',
			'metadataEdit.fromUrl' => 'Fra URL',
			'metadataEdit.uploadFile' => 'Last opp fil',
			'metadataEdit.enterImageUrl' => 'Skriv inn bilde-URL',
			'metadataEdit.imageUrl' => 'Bilde-URL',
			'metadataEdit.metadataUpdated' => 'Metadata oppdatert',
			'metadataEdit.metadataUpdateFailed' => 'Kunne ikke oppdatere metadata',
			'metadataEdit.artworkUpdated' => 'Grafikk oppdatert',
			'metadataEdit.artworkUpdateFailed' => 'Kunne ikke oppdatere grafikken',
			'metadataEdit.noArtworkAvailable' => 'Ingen grafikk tilgjengelig',
			'metadataEdit.artworkOption' => ({required Object index}) => 'Grafikkalternativ ${index}',
			'metadataEdit.selectedArtworkOption' => ({required Object index}) => 'Grafikkalternativ ${index}, valgt',
			'metadataEdit.notSet' => 'Ikke angitt',
			'metadataEdit.libraryDefault' => 'Bibliotekstandard',
			'metadataEdit.accountDefault' => 'Kontostandard',
			'metadataEdit.seriesDefault' => 'Seriestandard',
			'metadataEdit.episodeSorting' => 'Episodesortering',
			'metadataEdit.oldestFirst' => 'Eldste først',
			'metadataEdit.newestFirst' => 'Nyeste først',
			'metadataEdit.keep' => 'Behold',
			'metadataEdit.allEpisodes' => 'Alle episoder',
			'metadataEdit.latestEpisodes' => ({required Object count}) => '${count} nyeste episoder',
			'metadataEdit.latestEpisode' => 'Nyeste episode',
			'metadataEdit.episodesAddedPastDays' => ({required Object count}) => 'Episoder lagt til de siste ${count} dagene',
			'metadataEdit.deleteAfterPlaying' => 'Slett episoder etter avspilling',
			'metadataEdit.never' => 'Aldri',
			'metadataEdit.afterADay' => 'Etter en dag',
			'metadataEdit.afterAWeek' => 'Etter en uke',
			'metadataEdit.afterAMonth' => 'Etter en måned',
			'metadataEdit.onNextRefresh' => 'Ved neste oppdatering',
			'metadataEdit.seasons' => 'Sesonger',
			'metadataEdit.show' => 'Vis',
			'metadataEdit.hide' => 'Skjul',
			'metadataEdit.episodeOrdering' => 'Episoderekkefølge',
			'metadataEdit.tmdbAiring' => 'The Movie Database (Sendt)',
			'metadataEdit.tvdbAiring' => 'TheTVDB (Sendt)',
			'metadataEdit.tvdbAbsolute' => 'TheTVDB (Absolutt)',
			'metadataEdit.metadataLanguage' => 'Metadataspråk',
			'metadataEdit.useOriginalTitle' => 'Bruk originaltittel',
			'metadataEdit.preferredAudioLanguage' => 'Foretrukket lydspråk',
			'metadataEdit.preferredSubtitleLanguage' => 'Foretrukket undertekstspråk',
			'metadataEdit.subtitleMode' => 'Automatisk valg av undertekstmodus',
			'metadataEdit.manuallySelected' => 'Manuelt valgt',
			'metadataEdit.shownWithForeignAudio' => 'Vist med fremmedspråklig lyd',
			'metadataEdit.alwaysEnabled' => 'Alltid aktivert',
			'metadataEdit.tags' => 'Tagger',
			'metadataEdit.addTag' => 'Legg til tagg',
			'metadataEdit.genre' => 'Sjanger',
			'metadataEdit.director' => 'Regissør',
			'metadataEdit.writer' => 'Forfatter',
			'metadataEdit.producer' => 'Produsent',
			'metadataEdit.country' => 'Land',
			'metadataEdit.collection' => 'Samling',
			'metadataEdit.label' => 'Etikett',
			'metadataEdit.quickTag' => 'Hurtigtagg...',
			'matchScreen.match' => 'Finn treff...',
			'matchScreen.fixMatch' => 'Korriger treff...',
			'matchScreen.unmatch' => 'Fjern treff',
			'matchScreen.unmatchConfirm' => 'Fjerne dette treffet? Plex behandler elementet som uten treff til det matches på nytt.',
			'matchScreen.unmatchSuccess' => 'Treff fjernet',
			'matchScreen.unmatchFailed' => 'Kunne ikke fjerne treff',
			'matchScreen.matchApplied' => 'Treff valgt',
			'matchScreen.matchFailed' => 'Kunne ikke velge treff',
			'matchScreen.titleHint' => 'Tittel',
			'matchScreen.yearHint' => 'År',
			'matchScreen.search' => 'Søk',
			'matchScreen.noMatchesFound' => 'Ingen treff funnet',
			'serverTasks.title' => 'Serveroppgaver',
			'serverTasks.failedToLoad' => 'Kunne ikke laste oppgaver',
			'serverTasks.noTasks' => 'Ingen oppgaver kjører',
			'trakt.title' => 'Trakt',
			'trakt.connected' => 'Tilkoblet',
			'trakt.connectedAs' => ({required Object username}) => 'Tilkoblet som @${username}',
			'trakt.disconnectConfirm' => 'Koble fra Trakt-konto?',
			'trakt.disconnectConfirmBody' => 'Luroka slutter å sende hendelser til Trakt. Du kan koble til igjen når som helst.',
			'trakt.scrobble' => 'Sanntids-scrobbling',
			'trakt.scrobbleDescription' => 'Send avspillings-, pause- og stopphendelser til Trakt under avspilling.',
			'trakt.watchedSync' => 'Synkroniser settstatus',
			'trakt.watchedSyncDescription' => 'Når du markerer elementer som sett i Luroka, markeres de også som sett på Trakt.',
			'mdblistShelves.pasteFromPhone' => 'Lim inn fra telefonen',
			'mdblistShelves.pasteOnPhone' => 'Lim inn MDBList-lenken i fjernkontrollen på telefonen.',
			'mdblistShelves.connectFromPhone' => 'Åpne fjernkontrollen på telefonen og velg denne TV-en. Bruk samme Wi-Fi-nettverk.',
			'mdblistShelves.scanFromPhone' => 'Åpne fjernkontrollen på telefonen og skann denne koden. Bruk samme Wi-Fi-nettverk.',
			'mdblistShelves.scanTvCode' => 'Skann TV-koden',
			'mdblistShelves.invalidTvCode' => 'Dette er ikke en kode for fjernkontrollen. Skann koden som vises på TV-en.',
			'mdblistShelves.cameraUnavailable' => 'Kameraet er utilgjengelig. Gi kameratilgang i telefonens innstillinger.',
			'mdblistShelves.title' => 'MDBList-rader',
			'mdblistShelves.addLink' => 'Legg til MDBList-lenke',
			'mdblistShelves.invalidLink' => 'Skriv inn en listelenke fra mdblist.com.',
			'mdblistShelves.loadFailed' => 'Kunne ikke laste listen fra MDBList.',
			'mdblistShelves.imdb' => 'Bruk en IMDb-liste',
			'mdblistShelves.imdbHelp' => 'Eksporter den private IMDb-seerlisten som CSV og importer den under Innstillinger → Tredjepartsimport i MDBList. For jevnlige oppdateringer legger du til en offentlig IMDb-liste under Mine lister → Eksterne lister. Oppdater deretter denne siden.',
			'mdblistShelves.importCsv' => 'Veiledning for CSV-import',
			'mdblistShelves.external' => 'Eksterne lister',
			'seerr.yourRequest' => 'Din forespørsel',
			'seerr.statusApproved' => 'Godkjent',
			'seerr.editSeasons' => 'Rediger sesonger',
			'seerr.cancelRequest' => 'Avbryt forespørsel',
			'seerr.cancelRequestConfirm' => 'Avbryte denne forespørselen i Seerr?',
			'seerr.retryRequest' => 'Prøv forespørselen på nytt',
			'seerr.openInSeerr' => 'Åpne i Seerr',
			'seerr.copySeerrLink' => 'Kopier lenke',
			'seerr.checkLibrariesAgain' => 'Sjekk bibliotekene mine på nytt',
			'seerr.cantReachSeerr' => 'Kan ikke nå Seerr',
			'seerr.requestDeclined' => 'Avslått',
			'seerr.requestFailedStatus' => 'Forespørselen mislyktes',
			'seerr.requestChanged' => 'Forespørselen er endret i Seerr. Sjekk statusen og prøv igjen.',
			'seerr.requestChangeFailed' => 'Kunne ikke oppdatere forespørselen',
			'seerr.myRequests' => 'Mine forespørsler',
			'seerr.readyToWatch' => 'Klar til å se',
			'seerr.newReadyRequests' => ({required Object count}) => '${count} nye',
			'seerr.clearReady' => 'Tøm listen Klar til å se',
			'seerr.showCleared' => 'Vis fjernede',
			'seerr.restoreCleared' => 'Gjenopprett fjernede',
			'seerr.showArchived' => 'Vis arkiverte',
			'seerr.archiveRequest' => 'Arkiver',
			'seerr.archiveCompleted' => 'Arkiver avsluttede forespørsler',
			'seerr.archiveCompletedConfirm' => 'Flytte ferdige, avslåtte og mislykkede forespørsler til arkivet? Du kan gjenopprette dem når som helst.',
			'seerr.restoreRequest' => 'Gjenopprett',
			'seerr.awaitingApproval' => 'Venter på godkjenning',
			'seerr.needsAttention' => 'Krever oppmerksomhet',
			'seerr.searchAndRequest' => 'Søk og be om via Seerr',
			'seerr.availableInSeerr' => 'Tilgjengelig ifølge Seerr',
			'seerr.notInYourLibraries' => 'Seerr viser tittelen som tilgjengelig, men den ble ikke funnet i bibliotekene dine. Statusen kan være utdatert.',
			'seerr.requestHistoryFailed' => 'Kunne ikke laste inn forespørslene dine',
			'seerr.noMyRequests' => 'Ingen forespørsler å vise',
			'seerr.readyNotifications' => 'Varsler når titler er klare til å se',
			'seerr.readyNotificationsDenied' => 'Tillat varsler fra Luroka i telefonens innstillinger.',
			'seerr.watchNow' => 'Se nå',
			'seerr.requestIsReady' => ({required Object title}) => 'Forespørselen din er klar: ${title}',
			'seerr.title' => 'Seerr',
			'seerr.connectTitle' => 'Koble til Seerr',
			'seerr.serverUrl' => 'Server-URL',
			'seerr.serverUrlHelper' => 'Adressen til Seerr-instansen din',
			'seerr.checkServer' => 'Fortsett',
			'seerr.signInWithJellyfin' => 'Logg inn med Jellyfin',
			'seerr.signInWithEmby' => 'Logg inn med Emby',
			'seerr.signInWithLocal' => 'Bruk en lokal konto',
			'seerr.email' => 'E-post',
			'seerr.noSignInMethods' => 'Denne Seerr-instansen tilbyr ingen innloggingsmetode som Luroka støtter.',
			'seerr.instance' => 'Instans',
			'seerr.disconnectConfirm' => 'Koble fra Seerr?',
			'seerr.disconnectConfirmBody' => 'Luroka glemmer denne Seerr-instansen. Koble til igjen når som helst.',
			'seerr.request' => 'Be om',
			'seerr.request4k' => 'Be om i 4K',
			'seerr.seasons' => 'Sesonger',
			'seerr.allSeasons' => 'Alle sesonger',
			'seerr.chooseEpisodes' => 'Velg episoder',
			'seerr.nextEpisode' => 'Neste manglende episode',
			'seerr.nextFiveEpisodes' => 'Neste 5 manglende episoder',
			'seerr.episodeSelectionCount' => ({required Object episodes}) => 'Valgt: ${episodes}',
			'seerr.episodeSelectionEstimate' => ({required Object episodes}) => 'Valgt: omtrent ${episodes}',
			'seerr.largeEpisodeRequest' => ({required Object limit}) => 'Forespørselen omfatter mer enn ${limit} episoder. Du kan fortsette eller velge færre.',
			'seerr.episodesSelected' => ({required Object episodes}) => 'Valgte episoder: ${episodes}',
			'seerr.requestEpisodes' => 'Be om episoder',
			'seerr.episodeListFailed' => 'Kunne ikke laste inn episodene for denne sesongen.',
			'seerr.episodeRequestsUnavailable' => 'Denne serveren tillater ikke forespørsler om enkeltepisoder.',
			'seerr.episodeTitleNotMatched' => 'Denne serien har ingen TMDB-ID. Prøv å finne den med Seerr-søket.',
			'seerr.seasonEpisode' => ({required Object season, required Object episode}) => 'Sesong ${season}, episode ${episode}',
			'seerr.advancedOptions' => 'Avansert',
			'seerr.destinationServer' => 'Målserver',
			'seerr.qualityProfile' => 'Kvalitetsprofil',
			'seerr.rootFolder' => 'Rotmappe',
			'seerr.languageProfile' => 'Språkprofil',
			'seerr.tags' => 'Tagger',
			'seerr.noTags' => 'Ingen tagger',
			'seerr.defaultOption' => ({required Object name}) => '${name} (standard)',
			'seerr.animeNote' => 'Denne serien er en anime.',
			'seerr.requestSubmitted' => 'Forespørsel sendt',
			'seerr.requestFailed' => ({required Object error}) => 'Forespørsel mislyktes: ${error}',
			'seerr.requestsLoadFailed' => 'Kunne ikke laste forespørselsalternativer',
			'seerr.nothingToRequest' => 'Alt er allerede tilgjengelig eller forespurt.',
			'seerr.statusAvailable' => 'Tilgjengelig',
			'seerr.statusPartiallyAvailable' => 'Delvis tilgjengelig',
			'seerr.notifyMe' => 'Varsle meg når den er tilgjengelig',
			'seerr.notificationsOn' => 'Varsler på',
			'seerr.alreadyRequested' => 'Allerede forespurt',
			'seerr.monitoring' => 'Denne tittelen følges. Du får et varsel i Luroka når den dukker opp i biblioteket ditt.',
			'seerr.watchingAvailability' => 'Venter på tilgjengelighet',
			'seerr.stopWatching' => 'Slå av varsler',
			'seerr.requestMissing' => 'Be om manglende sesonger',
			'seerr.requestAgain' => 'Be om på nytt',
			'seerr.watchFailed' => 'Kunne ikke oppdatere varsler.',
			'seerr.statusRequested' => 'Forespurt',
			'seerr.statusProcessing' => 'Behandler',
			'seerr.statusBlocklisted' => 'På blokkeringslisten',
			'seerr.couldNotReach' => ({required Object url, required Object error}) => 'Kunne ikke nå ${url}: ${error}',
			'seerr.noInstanceAtUrl' => ({required Object url, required Object status}) => 'Ingen Seerr-instans på ${url} (HTTP ${status})',
			'seerr.behindAuthProxy' => 'En autentiserende omvendt proxy (SSO eller HTTP-autentisering) svarte i stedet for Seerr. Luroka kan ikke logge inn gjennom den: La Seerrs /api/v1-sti omgå proxyen for denne appen, eller bruk en adresse som når Seerr direkte.',
			'seerr.invalidUrl' => 'Skriv inn en serveradresse som https://seerr.example.com',
			'seerr.quickConnectUnsupported' => 'Denne Seerr-instansen støtter ikke Quick Connect. Den krever Seerr 3.4 eller nyere.',
			'seerr.notInitialized' => 'Denne Seerr-instansen har ikke fullført førstegangsoppsettet',
			'seerr.noPlexTokenForReauth' => 'Ingen Plex-token er tilgjengelig for å logge inn på nytt',
			'seerr.noStoredCredentials' => 'Ingen lagret påloggingsinformasjon er tilgjengelig for å logge inn på nytt',
			'seerr.signInRejected' => 'Innloggingen ble avvist',
			'seerr.noSessionCookie' => 'Seerr utstedte ingen øktinformasjonskapsel',
			'seerr.freshCookieRejected' => 'Seerr avviste den nye øktinformasjonskapselen',
			'seerr.noUserInformation' => 'Seerr returnerte ingen brukerinformasjon',
			'seerr.sessionRejectedAfterReauth' => 'Økten ble avvist etter ny innlogging',
			'seerr.permissionDenied' => 'Seerr avviste denne handlingen: kontoen din har ikke lenger den nødvendige tillatelsen',
			'seerr.permissionRevoked' => 'Du har ikke lenger tillatelse til å be om dette',
			'services.title' => 'Tjenester',
			'services.hubSubtitle' => 'Synkroniser fremdrift og forespør nye titler.',
			'services.discoverySection' => 'Oppdagelse og forespørsler',
			'services.trackingSection' => 'Sporing og lister',
			'services.seerrDescription' => 'Finn filmer og serier, og send forespørsler fra Seerr-serveren din.',
			'services.tmdbDescription' => 'Oppdag filmer og serier, plakater, vurderinger og detaljer.',
			'services.traktDescription' => 'Følg filmer og serier, synkroniser sett-status og administrer listen din.',
			'services.malDescription' => 'Hold anime-listen og avspillingsframdriften synkronisert.',
			'services.anilistDescription' => 'Følg anime og synkroniser framdriften din med AniList.',
			'services.simklDescription' => 'Følg filmene, seriene og anime-innholdet ditt med Simkl.',
			'services.mdblistDescription' => 'Koble til MDBList-listene og filmvurderingene dine.',
			'services.connectionIntro' => ({required Object service}) => 'Koble ${service} til den aktive Luroka-profilen. Du kan når som helst administrere tilkoblingen og alternativene her.',
			'services.connectService' => ({required Object service}) => 'Koble til ${service}',
			'services.seerrConnectDescription' => 'Koble til Seerr-serveren din for å oppdage og be om filmer og serier fra Luroka.',
			'services.seerrServerStep' => 'Skriv inn adressen du bruker for å åpne Seerr. Vi sjekker hvilke innloggingsmetoder serveren støtter.',
			'services.seerrSignInStep' => 'Velg en innloggingsmetode som støttes av serveren.',
			'services.integrations' => 'Integrasjoner',
			'services.notConnected' => 'Ikke tilkoblet',
			'services.connectedAs' => ({required Object username}) => 'Tilkoblet som @${username}',
			'services.scrobble' => 'Registrer fremdrift automatisk',
			'services.scrobbleDescription' => 'Oppdater listen din når du er ferdig med en episode eller film.',
			'services.disconnectConfirm' => ({required Object service}) => 'Koble fra ${service}?',
			'services.disconnectConfirmBody' => ({required Object service}) => 'Luroka slutter å oppdatere ${service}. Koble til igjen når som helst.',
			'services.connectFailed' => ({required Object service}) => 'Kunne ikke koble til ${service}. Prøv igjen.',
			'services.names.mal' => 'MyAnimeList',
			'services.names.anilist' => 'AniList',
			'services.names.simkl' => 'Simkl',
			'services.names.seerr' => 'Seerr',
			'services.names.mdblist' => 'MDBList',
			'services.simklReconnect.title' => 'Koble til Simkl igjen',
			'services.simklReconnect.subtitle' => 'Simkl trekker tilbake påloggingsmetoden denne tilkoblingen bruker. Å koble til igjen åpner simkl.com for å godkjenne Luroka — Luroka ser aldri passordet ditt. Seerloggen din forblir på Simkl.',
			'services.deviceCode.title' => ({required Object service}) => 'Aktiver Luroka på ${service}',
			'services.deviceCode.instructions' => 'Skann QR-koden, eller gå til adressen nedenfor og skriv inn denne koden:',
			'services.deviceCode.openToActivate' => ({required Object service}) => 'Åpne ${service} for å aktivere',
			'services.deviceCode.copyCode' => 'Kopier aktiveringskode',
			'services.deviceCode.waitingForAuthorization' => 'Venter på godkjenning…',
			'services.deviceCode.codeCopied' => 'Kode kopiert',
			'services.oauthProxy.title' => ({required Object service}) => 'Logg inn på ${service}',
			'services.oauthProxy.body' => 'Skann denne QR-koden eller åpne URL-en på en enhet.',
			'services.oauthProxy.openToSignIn' => ({required Object service}) => 'Åpne ${service} for å logge inn',
			'services.pendingAuth.copyUrl' => 'Kopier URL for pålogging',
			'services.pendingAuth.urlCopied' => 'URL kopiert',
			'services.libraryFilter.title' => 'Biblioteksfilter',
			'services.libraryFilter.subtitleAllSyncing' => 'Synkroniserer alle biblioteker',
			'services.libraryFilter.subtitleNoneSyncing' => 'Ingenting synkroniseres',
			'services.libraryFilter.subtitleBlocked' => ({required Object count}) => '${count} blokkert',
			'services.libraryFilter.subtitleAllowed' => ({required Object count}) => '${count} tillatt',
			'services.libraryFilter.mode' => 'Filtermodus',
			'services.libraryFilter.modeBlacklist' => 'Blokkeringsliste',
			'services.libraryFilter.modeWhitelist' => 'Tillatelsesliste',
			'services.libraryFilter.modeHintBlacklist' => 'Synkroniser alle biblioteker bortsett fra dem du markerer nedenfor.',
			'services.libraryFilter.modeHintWhitelist' => 'Synkroniser kun bibliotekene du markerer nedenfor.',
			'services.libraryFilter.libraries' => 'Biblioteker',
			'services.libraryFilter.noLibraries' => 'Ingen biblioteker tilgjengelige',
			'offlineRecovery.title' => 'Serverne dine er frakoblet',
			'offlineRecovery.description' => 'Nedlastingene dine er fortsatt tilgjengelige. Prøv å koble til på nytt når serveren er tilbake, eller legg til en annen server.',
			'offlineRecovery.appleTvDescription' => 'Luroka kunne ikke nå medieserverne dine. Prøv å koble til på nytt når de er tilgjengelige, eller legg til en annen server for å fortsette å se.',
			'offlineRecovery.kidsDescription' => 'Vi kunne ikke nå medieserveren din. Prøv å koble til igjen, eller be en forelder om hjelp.',
			'offlineRecovery.retrying' => 'Kobler til …',
			'offlineRecovery.addServer' => 'Legg til en server',
			'releaseUpdates.manualInstructions' => 'Last ned utgivelsesarkivet fra GitHub, pakk ut APK og installer det på Android-enheten.',
			'releaseUpdates.tvInstructions' => 'Åpne denne adressen på telefonen eller datamaskinen din, eller skann QR-koden for å laste ned utgivelsen.',
			'releaseUpdates.pressBackAgain' => 'Trykk på Tilbake igjen for å avslutte avspillingen',
			'profileIntegrations.title' => 'Gjør Luroka til din',
			'profileIntegrations.description' => 'Koble til favoritttjenestene dine for å spore hva du ser og be om nye filmer og serier. Hver Luroka-profil har sine egne tilkoblinger.',
			'profileIntegrations.step' => 'Valgfrie integrasjoner',
			'profileIntegrations.examples' => 'Trakt · Simkl · AniList · MyAnimeList · Seerr',
			'profileIntegrations.connect' => 'Utforsk integrasjoner',
			'profileIntegrations.later' => 'Sett opp senere',
			'profileIntegrations.manage' => 'Administrer integrasjoner',
			'profileIntegrations.forProfile' => ({required Object name}) => 'Tilkoblinger for ${name}',
			'profileSetupGuide.useDefaults' => 'Bruk standardinnstillingene',
			'profileSetupGuide.tabletSpotlightStyle' => 'Spotlight-stil på nettbrett',
			'profileSetupGuide.spotlightClassic' => 'Klassisk',
			'profileSetupGuide.spotlightMarquee' => 'Marquee',
			'profileSetupGuide.spotlightTonight' => 'Kveldens utvalg',
			'profileSetupGuide.phoneSpotlight' => 'Filmisk spotlight på telefon',
			'profileSetupGuide.phoneSpotlightCinematic' => 'Liggende bilde med tittelen over',
			'profileSetupGuide.phoneSpotlightClassic' => 'Klassisk plakatkort',
			'profileSetupGuide.title' => 'Profiloppsett',
			'profileSetupGuide.description' => 'Velg hvordan Luroka ser ut og føles for denne profilen på denne enheten. Du kan endre alt senere i Innstillinger.',
			'profileSetupGuide.appearanceStep' => 'Utseende',
			'profileSetupGuide.homeStep' => 'Startskjermen',
			'profileSetupGuide.preview' => 'Forhåndsvisning',
			'profileSetupGuide.previewTitle' => 'Ditt hjem',
			'profileSetupGuide.previewPoster' => 'Plakat',
			'profileSetupGuide.posterArtwork' => 'Kun kunstverk',
			'profileSetupGuide.posterWithDetails' => 'Vis plakatdetaljer',
			'profileSetupGuide.musicDescription' => 'Spill av en film eller series tema mens detaljsiden er åpen, når tilgjengelig.',
			'profileSetupGuide.moreThemes' => 'Flere temaer',
			'profileSetupGuide.fewerThemes' => 'Færre temaer',
			'profileSetupGuide.spotlightHeading' => 'Hva skal vises i Spotlight?',
			'profileSetupGuide.progressHeading' => 'Fortsett å se og neste opp',
			'profileSetupGuide.skip' => 'Bruk standardinnstillinger og begynn å se',
			'profileSetupGuide.finish' => 'Begynn å se',
			'profileSetupGuide.back' => 'Tilbake',
			'profileSetupGuide.kContinue' => 'Fortsett',
			'profileSetupGuide.chooseLater' => 'Velg bibliotek senere',
			'profileSetupGuide.libraryScope' => 'Dette endrer det som vises i Luroka for denne profilen; det endrer ikke servertillatelser.',
			'profileSetupGuide.createdTitle' => 'Profil opprettet',
			'profileSetupGuide.createdDescription' => 'Din nye profil er klar. Eieren kan tilpasse den første gang de åpner den.',
			'profileSetupGuide.switchProfile' => 'Bytt til denne profilen',
			'profileSetupGuide.stayHere' => 'Hold deg på gjeldende profil',
			'animeFavorites.filter' => 'Anime',
			'animeFavorites.manage' => 'Administrer anime',
			'animeFavorites.description' => 'Automatisk gjenkjenning bruker anime-biblioteknavn og tilgjengelige anime-tagger eller ID-er. Velg biblioteker og rett individuelle favoritter. Valg lagres på denne enheten for profilen din.',
			'animeFavorites.libraries' => 'Anime biblioteker',
			'animeFavorites.libraryHint' => 'Biblioteker kalt Anime gjenkjennes automatisk. Velg et bibliotek for å endre klassifiseringen.',
			_ => null,
		} ?? switch (path) {
			'animeFavorites.titles' => 'Favoritttitler',
			'animeFavorites.titleHint' => 'Velg en tittel for å merke den som anime eller korriger en automatisk match.',
			'animeFavorites.automatic' => 'Automatisk',
			'animeFavorites.include' => 'Anime',
			'animeFavorites.exclude' => 'Ikke anime',
			'animeFavorites.automaticIncluded' => 'Automatisk · Anime',
			'animeFavorites.automaticExcluded' => 'Automatisk · Ikke anime',
			'animeFavorites.noLibraries' => 'Ingen tilkoblede biblioteker tilgjengelig.',
			'animeFavorites.noTitles' => 'Ingen favorittfilmer eller -serier tilgjengelig.',
			'animeFavorites.empty' => 'Ingen anime-favoritter funnet. Sjekk anime-bibliotekene dine eller merk en tittel som anime.',
			'animeFavorites.saveFailed' => 'Kunne ikke lagre anime-innstillingene dine. Vennligst prøv igjen.',
			'addServer.addMediaBrowserTitle' => ({required Object product}) => 'Legg til ${product}-server',
			'addServer.serverUrls' => 'Server-URL-er',
			'addServer.serverUrlsHelper' => 'Flere URL-er er tillatt, atskilt med komma.',
			'addServer.findServer' => 'Finn server',
			'addServer.searchingLocalMediaBrowserServers' => ({required Object product}) => 'Leter etter lokale ${product}-servere...',
			'addServer.localMediaBrowserServers' => ({required Object product}) => 'Lagrede og nærliggende ${product}-servere',
			'addServer.username' => 'Brukernavn',
			'addServer.password' => 'Passord',
			'addServer.signIn' => 'Logg inn',
			'addServer.change' => 'Endre',
			'addServer.required' => 'Påkrevd',
			'addServer.couldNotReachServer' => ({required Object error}) => 'Kunne ikke nå serveren: ${error}',
			'addServer.signInFailed' => ({required Object error}) => 'Innlogging mislyktes: ${error}',
			'addServer.quickConnectFailed' => ({required Object error}) => 'Quick Connect mislyktes: ${error}',
			'addServer.addPlexTitle' => 'Logg inn med Plex',
			'addServer.pinExpired' => 'PIN-koden utløp før innloggingen var fullført. Prøv igjen.',
			'addServer.failedToRegisterAccount' => ({required Object error}) => 'Kunne ikke registrere kontoen: ${error}',
			'addServer.enterMediaBrowserUrlError' => ({required Object product}) => 'Skriv inn URL-en til ${product}-serveren din',
			'addServer.addConnectionTitle' => 'Legg til tilkobling',
			'addServer.addConnectionTitleScoped' => ({required Object name}) => 'Legg til for ${name}',
			'addServer.signInWithPlexCard' => 'Logg inn med Plex',
			'addServer.signInWithPlexCardSubtitle' => 'Autoriser denne enheten. Delte servere legges til.',
			'addServer.signInWithPlexCardSubtitleScoped' => 'Autoriser en Plex-konto. Hjem-brukere blir profiler.',
			'addServer.connectToMediaBrowserCard' => ({required Object product}) => 'Koble til ${product}',
			'addServer.connectToMediaBrowserCardSubtitle' => 'Skriv inn server-URL-en, brukernavnet og passordet ditt.',
			'addServer.connectToMediaBrowserCardSubtitleScoped' => ({required Object product, required Object name}) => 'Logg på ${product}-serveren din. Knyttes til ${name}.',
			'addServer.borrowFromAnotherProfile' => 'Lån fra en annen profil',
			'addServer.borrowFromAnotherProfileSubtitle' => 'Gjenbruk en annen profils tilkobling. PIN-beskyttede profiler krever PIN.',
			'addServer.invalidCredentials' => 'Ugyldig brukernavn eller passord',
			'addServer.authResponseNotJson' => 'Autentiseringssvaret var ikke gyldig JSON',
			'addServer.authResponseIncomplete' => 'Påloggingssvaret fra serveren var ufullstendig',
			'addServer.quickConnectRejected' => 'Quick Connect ble avvist av serveren',
			'addServer.quickConnectNotJson' => 'Quick Connect-svaret var ikke gyldig JSON',
			'addServer.quickConnectMissingFields' => 'Quick Connect-svaret mangler en kode eller hemmelighet',
			'addServer.quickConnectPollRejected' => 'Quick Connect-spørringen ble avvist av serveren',
			'addServer.serverTimedOut' => 'Serveren svarte ikke i tide',
			'addServer.responseNotJson' => 'Serversvaret var ikke gyldig JSON',
			'addServer.responseMissingIdentity' => ({required Object product}) => 'Svaret mangler en ID eller et servernavn – er dette en ${product}-server?',
			'addServer.probeFailed' => ({required Object error}) => 'Kunne ikke nå serveren: ${error}',
			'addServer.enterAtLeastOneUrl' => ({required Object product}) => 'Angi minst én URL til en ${product}-server',
			'addServer.noReachableServer' => ({required Object product}) => 'Fant ingen tilgjengelig ${product}-server',
			'addServer.urlsPointToDifferentServers' => ({required Object product}) => 'Disse URL-ene peker til forskjellige ${product}-servere',
			'addServer.urlDoesNotMatchServer' => ({required Object product}) => 'Denne URL-en samsvarer ikke med ${product}-serveren',
			'addServer.redirectUnsupported' => 'Serveren omdirigerte til en URL som ikke støttes',
			'addServer.redirectDifferentHost' => ({required Object product}) => 'Serveren omdirigerte til en annen vert. Angi den endelige ${product}-URL-en direkte.',
			'addServer.redirectInsecure' => 'Serveren omdirigerte fra HTTPS til en usikker URL',
			'addServer.redirectUnsupportedEnterFinal' => ({required Object product}) => 'Serveren omdirigerte til en URL som ikke støttes. Angi den endelige ${product}-URL-en direkte.',
			'episodeDetails.previous' => 'Forrige episode',
			'episodeDetails.next' => 'Neste episode',
			'tvEdgeMenu.title' => 'TV-navigering',
			'tvEdgeMenu.top' => 'Topplinje',
			'tvEdgeMenu.both' => 'Topplinje og sidemeny',
			'tvEdgeMenu.hint' => 'Trykk til venstre fra det første elementet i en rad for å åpne sidemenyen. Trykk til høyre eller Tilbake for å gå tilbake.',
			'tvEdgeMenu.tryMenu' => 'Prøv navigering',
			'tvEdgeMenu.allLibraries' => 'Alle biblioteker',
			'tvEdgeMenu.browse' => 'Bla gjennom',
			'tvEdgeMenu.more' => 'Mer',
			'tvEdgeMenu.closeHint' => 'Trykk til høyre eller Tilbake for å lukke',
			'showDetailLayout.title' => 'Oppsett for seriedetaljer',
			'showDetailLayout.description' => 'Velg hvordan serier og episoder vises på TV.',
			'showDetailLayout.compact' => 'Kompakt episodeliste',
			'showDetailLayout.cinematic' => 'Filmaktig',
			'showDetailLayout.seasons' => 'Velg en sesong',
			'showDetailLayout.episodes' => 'Episoder',
			'showDetailLayout.details' => 'Detaljer',
			'showDetailLayout.cast' => 'Medvirkende',
			'showDetailLayout.related' => 'Lignende titler',
			'iconStyles.title' => 'Ikonstil',
			'iconStyles.description' => 'Velg hvordan appens kontroller ser ut. Endringene gjelder denne profilen.',
			'iconStyles.current' => 'Luroka Bold',
			'iconStyles.lucide' => 'Lucide',
			'iconStyles.lucideDescription' => 'Rene linjeikoner med Material-ikoner som reserve.',
			'iconStyles.outline' => 'Material Outline',
			'kidsUi.labelMoonlight' => 'Måneskinn',
			'kidsUi.labelGalaxy' => 'Galakse',
			'kidsUi.labelRedCarpet' => 'Rød løper',
			'kidsUi.labelTreehouse' => 'Trehytte',
			'kidsUi.labelBeach' => 'Strand',
			'kidsUi.labelCastle' => 'Slott',
			'kidsUi.labelCamping' => 'Camping',
			'kidsUi.labelWinter' => 'Vinter',
			'kidsUi.labelUnderwater' => 'Under vann',
			'kidsUi.labelTapYourFavourite' => 'Trykk på favoritten din',
			'kidsUi.labelDecideLater' => 'Bestem deg senere',
			'kidsUi.labelGettingYourMovieReady' => 'Klargjør filmen din …',
			'kidsUi.labelSkipIntro' => 'Hopp over introen',
			'kidsUi.labelWatchLater' => 'Se senere',
			'kidsUi.labelSavedToWatchLater' => 'Lagret i Se senere',
			'kidsUi.labelRemovedFromWatchLater' => 'Fjernet fra Se senere',
			'kidsUi.labelCarousel' => 'Karusell',
			'kidsUi.labelBeforeBed' => 'Før leggetid',
			'kidsUi.labelNewForYou' => 'Nytt for deg',
			'kidsUi.labelLittleKids' => 'Små barn',
			'kidsUi.labelWorlds' => 'Verdener',
			'kidsUi.labelExploreWorlds' => 'Utforsk verdener',
			'kidsUi.labelCharacters' => 'Karakterer',
			'kidsUi.labelDinosaurs' => 'Dinosaurer',
			'kidsUi.labelDinos' => 'Dinoer',
			'kidsUi.labelLibraryListUnavailableCheckYourServerConnection' => 'Biblioteklisten er utilgjengelig. Sjekk servertilkoblingen din.',
			'kidsUi.labelServerLibraryListIncompleteCheckServerAvailability' => 'Listen over serverbiblioteket er ufullstendig. Sjekk servertilgjengelighet.',
			'kidsUi.labelNoLibrariesReturnedByTheConnectedServers' => 'Ingen biblioteker returnert av de tilkoblede serverne.',
			'kidsUi.labelTravel' => 'Reise',
			'kidsUi.labelWatchAgain' => 'Se igjen',
			'kidsUi.labelChooseATitle' => 'Velg en tittel',
			'kidsUi.labelAllTitles' => 'Alle titler',
			'kidsUi.labelQuickWatch' => 'Korte innslag',
			'kidsUi.labelAddedToMyFavourites' => 'Lagt til i Mine favoritter',
			'kidsUi.labelRemovedFromMyFavourites' => 'Fjernet fra Mine favoritter',
			'kidsUi.labelPickAStory' => 'Velg en historie',
			'kidsUi.labelNotTonight' => 'Ikke i kveld',
			'kidsUi.labelIdWatchIt' => 'Jeg ville sett den',
			'kidsUi.labelLoveIt' => 'Elsker det!',
			'kidsUi.labelAnything' => 'Hva som helst',
			'kidsUi.labelViewer' => 'Seer',
			'kidsUi.labelNewToUs' => 'Ny for oss',
			'kidsUi.labelFavourites' => 'Favoritter',
			'kidsUi.labelNoTakersThisTimeTryShufflingTheMovies' => 'No takers this time. Prøv å blande filmene.',
			'kidsUi.labelThisMovieIsNoLongerAvailableForEveryone' => 'Denne filmen er ikke lenger tilgjengelig for alle.',
			'kidsUi.labelOff' => 'Av',
			'kidsUi.labelShuffle' => 'Bland',
			'kidsUi.labelGuest' => 'Gjest',
			'kidsUi.labelAddSomeone' => 'Legg til noen',
			'kidsUi.labelMum' => 'Mamma',
			'kidsUi.labelDad' => 'Pappa',
			'kidsUi.labelFriend' => 'Venn',
			'kidsUi.labelEnterAName' => 'Skriv inn et navn',
			'kidsUi.labelChooseADifferentName' => 'Velg et annet navn.',
			'kidsUi.labelCancel' => 'Avbryt',
			'kidsUi.labelAdd' => 'Legg til',
			'kidsUi.labelFamilyNight' => 'Familiekveld',
			'kidsUi.labelJustMe' => 'Bare meg',
			'kidsUi.labelWatchTogether' => 'Se sammen',
			'kidsUi.labelPastNights' => 'Tidligere kvelder',
			'kidsUi.labelEveryoneVotesGuestsFollowTheChildrensViewingLimits' => 'Alle stemmer. Gjestene følger barnas visningsgrenser.',
			'kidsUi.labelContinue' => 'Fortsett',
			'kidsUi.labelFunny' => 'Morsomt',
			'kidsUi.labelMagic' => 'Magi',
			'kidsUi.labelAdventure' => 'Eventyr',
			'kidsUi.labelAnimals' => 'Dyr',
			'kidsUi.labelSleepy' => 'Søvnig',
			'kidsUi.labelAnyLength' => 'Enhver lengde',
			'kidsUi.labelUpTo30Min' => 'Opptil 30 min',
			'kidsUi.labelUpTo1Hour' => 'Opptil 1 time',
			'kidsUi.labelFullMovie' => 'Full film',
			'kidsUi.labelSkipAndSurpriseUs' => 'Hopp over og overrask oss',
			'kidsUi.labelFindMovies' => 'Finn filmer',
			'kidsUi.labelPickForUs' => 'Velg for oss',
			'kidsUi.labelAllMatchingMoviesAreAlreadyHere' => 'Alle matchende filmer er allerede her.',
			'kidsUi.labelChooseAnotherMovie' => 'Velg en annen film',
			'kidsUi.labelNoMatchesYetTryAnotherMoodOrLength' => 'Ingen treff ennå. Prøv en annen stemning eller lengde.',
			'kidsUi.labelStartVoting' => 'Begynn å stemme',
			'kidsUi.labelPickForMe' => 'Velg for meg',
			'kidsUi.labelBrowseAll' => 'Bla gjennom alle',
			'kidsUi.labelReplaceLast' => 'Bytt sist',
			'kidsUi.labelAddMovie' => 'Legg til film',
			'kidsUi.labelChooseYourMovie' => 'Velg filmen din',
			'kidsUi.label01Or2Points' => '0, 1 eller 2 poeng',
			'kidsUi.labelStillTiedARandomDrawPickedThisMovie' => 'Fortsatt uavgjort! En tilfeldig trekning valgte denne filmen.',
			'kidsUi.labelStartMovie' => 'Start filmen',
			'kidsUi.labelHideResults' => 'Skjul resultater',
			'kidsUi.labelSeeResults' => 'Se resultater',
			'kidsUi.labelVoteAgain' => 'Stem igjen',
			'kidsUi.labelMoviesYouStartHereWillAppearOnThis' => 'Filmer du starter her, vises på denne hyllen.',
			'kidsUi.labelCouldNotSaveYourCinema' => 'Kunne ikke lagre kinoen din.',
			'kidsUi.labelDidYouEnjoyIt' => 'Likte du det?',
			'kidsUi.labelLovedIt' => 'Elsket det',
			'kidsUi.labelItWasGood' => 'Det var bra',
			'kidsUi.labelNotForMe' => 'Ikke for meg',
			'kidsUi.labelCouldNotSaveYourRating' => 'Kunne ikke lagre vurderingen din.',
			'kidsUi.labelMovieNight' => 'Filmkveld',
			'kidsUi.labelWhosWatching' => 'Hvem ser på?',
			'kidsUi.labelWhatsTheMood' => 'Hva er stemningen?',
			'kidsUi.labelChooseAMoodAndALength' => 'Velg en stemning og en lengde.',
			'kidsUi.labelTonightsNominees' => 'Kveldens nominerte',
			'kidsUi.labelChooseAMovieOrBrowseAll' => 'Velg en film eller bla gjennom alle.',
			'kidsUi.labelChooseAPosterToReplaceIt' => 'Velg en plakat for å erstatte den.',
			'kidsUi.labelYourVotesArePrivate' => 'Stemmene dine er private.',
			'kidsUi.labelReady' => 'Klar',
			'kidsUi.labelItsATie' => 'Det er et slips!',
			'kidsUi.labelRateTheFinalistsAgainAnotherTieGoesTo' => 'Ranger finalistene igjen. En annen uavgjort går til en tilfeldig trekning.',
			'kidsUi.labelFinalVote' => 'Endelig avstemning',
			'kidsUi.labelStillTied' => 'Fortsatt uavgjort!',
			'kidsUi.labelLetTheWheelDecide' => 'La hjulet bestemme.',
			'kidsUi.labelTonightsMovie' => 'Kveldens film',
			'kidsUi.labelTonightsWinner' => 'Kveldens vinner!',
			'kidsUi.labelChosenByDraw' => 'Valgt ved loddtrekning',
			'kidsUi.labelChooseAMovieToRateIt' => 'Velg en film for å vurdere den.',
			'kidsUi.labelYourCinema' => 'Din kino',
			'kidsUi.labelRememberedForYourNextMovieNight' => 'Huskes for din neste filmkveld.',
			'kidsUi.labelNoIntro' => 'Ingen intro',
			'kidsUi.labelOriginal' => 'Original',
			'kidsUi.labelLagoon' => 'Lagune',
			'kidsUi.labelPeach' => 'Fersken',
			'kidsUi.labelLilac' => 'Syrin',
			'kidsUi.labelSailor' => 'Sjømann',
			'kidsUi.labelExplorer' => 'Utforsker',
			'kidsUi.labelBest' => 'Best',
			'kidsUi.labelMovies' => 'Filmer',
			'kidsUi.labelLibraryUnavailable' => 'Biblioteket er utilgjengelig',
			'kidsUi.labelNoMorePermittedEpisodesAvailable' => 'Ingen flere tillatte episoder tilgjengelig',
			'kidsUi.labelWholeSeason' => 'Hele sesongen',
			'kidsUi.labelSaveSelection' => 'Lagre utvalg',
			'kidsUi.labelCouldNotLoadEpisodesTryAgain' => 'Kunne ikke laste inn episoder. Prøv igjen.',
			'kidsUi.labelNoMoviesFitThisTripTryMoreTime' => 'No movies fit this trip. Prøv mer tid eller ledig plass.',
			'kidsUi.labelSelected' => 'Valgt',
			'kidsUi.labelDownloaded' => 'Lastet ned',
			'kidsUi.labelSmallest' => 'Minste',
			'kidsUi.labelPackForMyTrip' => 'Pakk til turen',
			'kidsUi.labelPickYourTripLengthAndFilePreferencePack' => 'Velg reiselengde og filpreferanse. Pakke til turen min erstatter utvalget med filmer som passer. Kvaliteten avhenger av tilgjengelige versjoner.',
			'kidsUi.labelSearchTitles' => 'Søk etter titler',
			'kidsUi.labelJumpToLetter' => 'Gå til bokstav',
			'kidsUi.labelAll' => 'Alle',
			'kidsUi.labelShows' => 'TV-serier',
			'kidsUi.labelNoTitlesHereYet' => 'Ingen titler her ennå',
			'kidsUi.labelCouldNotCancelDownload' => 'Kunne ikke avbryte nedlastingen',
			'kidsUi.labelShow' => 'TV-serie',
			'kidsUi.labelContinueWatching' => 'Fortsett å se',
			'kidsUi.labelShortAdventures' => 'Korte eventyr',
			'kidsUi.labelMiniMovies' => 'Minifilmer',
			'kidsUi.labelSomethingNew' => 'Noe nytt',
			'kidsUi.labelFindMoreShows' => 'Finn flere serier',
			'kidsUi.labelResume' => 'Gjenoppta',
			'kidsUi.labelPlay' => 'Spill av',
			'kidsUi.labelStartWatching' => 'Begynn å se',
			'kidsUi.labelPreviousTitle' => 'Forrige tittel',
			'kidsUi.labelNextTitle' => 'Neste tittel',
			'kidsUi.labelDetails' => 'Detaljer',
			'kidsUi.labelRemoveFavourite' => 'Fjern favoritt',
			'kidsUi.labelAddFavourite' => 'Legg til favoritt',
			'kidsUi.labelRemoveFromWatchLater' => 'Fjern fra Se senere',
			'kidsUi.labelAddToWatchLater' => 'Legg til i Se senere',
			'kidsUi.labelPlayAgain' => 'Spill igjen',
			'kidsUi.labelMoreEpisodes' => 'Flere episoder',
			'kidsUi.labelJustOneEpisode' => 'Bare én episode',
			'kidsUi.labelFinishAMovieOrEpisodeAndItWill' => 'Fullfør en film eller episode, så vises den her.',
			'kidsUi.labelYourFinishedStoriesArentAvailableRightNow' => 'De ferdige historiene dine er ikke tilgjengelige akkurat nå.',
			'kidsUi.labelChooseYourFirstStoryForThisCollection' => 'Velg din første historie for denne samlingen.',
			'kidsUi.labelNoStoriesFitThisTimeTryALonger' => 'Ingen historier passer denne gangen. Try a longer choice.',
			'kidsUi.labelPickAnotherStory' => 'Velg en annen historie',
			'kidsUi.labelAddTitles' => 'Legg til titler',
			'kidsUi.labelKidsRadio' => 'Barneradio',
			'kidsUi.labelMyFavourites' => 'Mine favoritter',
			'kidsUi.labelSomeStoriesAreUnavailable' => 'Noen historier er utilgjengelige',
			'kidsUi.labelSeeAll' => 'Se alle',
			'kidsUi.labelMyCollections' => 'Mine samlinger',
			'kidsUi.labelEditCollections' => 'Rediger samlinger',
			'kidsUi.labelPrepareForTravelParentPin' => 'Forbered deg på reise · Foreldre-PIN',
			'kidsUi.labelWaitingForAnAvailableCopy' => 'Venter på et tilgjengelig eksemplar',
			'kidsUi.labelWaitingForTheHostToPickAMovie' => 'Venter på at verten skal velge en film',
			'kidsUi.labelThemeColour' => 'Tema farge',
			'kidsUi.labelDefault' => 'Standard',
			'kidsUi.labelSaved' => 'Lagret',
			'kidsUi.labelCouldNotPlayThisTrack' => 'Kunne ikke spille av dette sporet.',
			'kidsUi.labelNoApprovedTracksAvailableRightNow' => 'Ingen godkjente spor tilgjengelig akkurat nå.',
			'kidsUi.labelSleepTimer' => 'Innsovningstimer',
			'kidsUi.labelMusicAndStoriesPickedByAParent' => 'Musikk og historier valgt av en forelder',
			'kidsUi.labelTravelMyDownloads' => 'Reise • Mine nedlastinger',
			'kidsUi.labelWaitingForAParent' => 'Venter på en forelder',
			'kidsUi.labelAskAParent' => 'Spør en forelder',
			'kidsUi.labelHomeStyle' => 'Stil på startsiden',
			'kidsUi.labelAuto' => 'Automatisk',
			'kidsUi.labelKids' => 'Barn',
			'kidsUi.labelOlderKids' => 'Eldre barn',
			'kidsUi.labelMyCompanion' => 'Min følgesvenn',
			'kidsUi.labelReadFocusedTitlesAloud' => 'Les fokuserte titler høyt',
			'kidsUi.labelHomeAvatarAccessory' => 'Tilbehør til avataren',
			'kidsUi.labelOutfit' => 'Antrekk',
			'kidsUi.labelColour' => 'Farge',
			'kidsUi.labelFamilyIntelligence' => 'Familie etterretning',
			'kidsUi.labelCheckAgeRatingsReviewTitlesAndSetContent' => 'Sjekk aldersgrenser, anmeld titler og sett innholdsgrenser',
			'kidsUi.labelSensitiveContent' => 'Sensitivt innhold',
			'kidsUi.labelHidesMatchesInEnglishDescriptionsGenresAndAdvisories' => 'Skjuler treff i engelske beskrivelser, sjangere og råd. Manglende eller ufullstendige etiketter kan gå glipp av scener.',
			'kidsUi.labelTravelDownloadAllowance' => 'Godtgjørelse for nedlasting av reise',
			'kidsUi.labelUsesReportedMediaSizesExistingDownloadsAreKept' => 'Bruker rapporterte mediestørrelser. Eksisterende nedlastinger beholdes.',
			'kidsUi.labelNoLimit' => 'Ingen grense',
			'kidsUi.labelPlayTheNextEpisodeAutomatically' => 'Spill av neste episode automatisk',
			'kidsUi.labelAlwaysOffInTheLast30MinutesBefore' => 'Alltid av de siste 30 minuttene før leggetid.',
			'kidsUi.labelOnlyStartMoviesThatFitBeforeBedtime' => 'Start kun filmer som passer før leggetid',
			'kidsUi.labelUsesTheFullRuntimeMoviesWithoutARuntime' => 'Bruker hele kjøretiden. Filmer uten kjøretid trenger dette slått av.',
			'kidsUi.labelSaturdayAndSunday' => 'Lørdag og søndag',
			'kidsUi.labelUseDailyLimit' => 'Bruk daglig grense',
			'kidsUi.labelLearningHours' => 'Læretimer',
			'kidsUi.labelOnlyTitlesMarkedByAParentInKids' => 'Bare titler merket av en forelder i barneprofiler kan spilles i løpet av disse tidene. Uten noen merkede titler er avspilling blokkert.',
			'kidsUi.labelLearningStarts' => 'Læring starter',
			'kidsUi.labelLearningEnds' => 'Læringen tar slutt',
			'kidsUi.labelLearning' => 'Læring',
			'kidsUi.labelReviewOnThisDevice' => 'Gjennomgå på denne enheten',
			'kidsUi.labelAllowOnePlaybackStart' => 'Tillat én avspillingsstart',
			'kidsUi.labelApproveThisEpisode' => 'Godkjenne denne episoden',
			'kidsUi.labelAlwaysApproveAgeAndLibraryRulesStillApply' => 'Godkjenn alltid • alder og bibliotekregler gjelder fortsatt',
			'kidsUi.labelDeny' => 'Nekter',
			'kidsUi.labelNoLibraryTitlesOnHomeOpenAMovie' => 'Ingen bibliotektitler på Home. Åpne en film eller et program og velg Barneprofiler.',
			'kidsUi.labelAParentRatingCanFillAMissingRating' => 'En foreldrevurdering kan fylle en manglende vurdering. Strengere alders- og biblioteksregler gjelder fortsatt.',
			'kidsUi.labelParentMinimumAge' => 'Foreldres minstealder',
			'kidsUi.labelNotSet' => 'Ikke satt',
			'kidsUi.labelNotAssessed' => 'Ikke vurdert',
			'kidsUi.labelBlockThisTitle' => 'Blokker denne tittelen',
			'kidsUi.labelConflictingTitleIdsCheckYourServerMatch' => 'Motstridende tittel-IDer · sjekk serveren din',
			'kidsUi.labelBlocked' => 'Blokkert',
			'kidsUi.labelFamilyGuide' => 'Familieguide',
			'kidsUi.labelMovieNightCinemaIntro' => 'Movie Night kino intro',
			'kidsUi.labelShowTheTheatreWhileTheMovieLoads' => 'Vis kinoen mens filmen lastes inn.',
			'kidsUi.labelWorldsLibraryCheck' => 'Verdens biblioteksjekk',
			'kidsUi.labelAllAvailableLibrariesLoaded' => 'Alle tilgjengelige biblioteker er lastet.',
			'kidsUi.labelCheckUsUkAndGermanCertificationsThroughTmdb' => 'Sjekk amerikanske, britiske og tyske sertifiseringer gjennom TMDB og se etter innholdstips i Cinemeta-beskrivelser. Sjekker deler tittel-ID-er, ikke underordnede detaljer. Anmeldelser er lagret på denne enheten.',
			'kidsUi.labelCheckMoviesAndShowsOnHome' => 'Sjekk filmer og serier på Home',
			'kidsUi.labelCheckThisTitle' => 'Sjekk denne tittelen',
			'kidsUi.labelOnlyVerifiedTitles' => 'Bare bekreftede titler',
			'kidsUi.labelHideUncheckedTitlesAndConflictingRatingsUntilReviewed' => 'Skjul uavmerkede titler og motstridende vurderinger til de er gjennomgått. En kjent alder kreves.',
			'kidsUi.labelContentLimits' => 'Innholdsbegrensninger',
			'kidsUi.labelMaximumIntensityAllowed' => 'Maksimal intensitet tillatt',
			'kidsUi.labelUsesYourAssessmentsAndEnglishMetadataCluesUnlabelled' => 'Bruker dine vurderinger og engelsk metadata ledetråder. Umerkede scener kan gå glipp av.',
			'kidsUi.labelNeedsReview' => 'Må vurderes',
			'kidsUi.labelCheckedTitles' => 'Sjekket titler',
			'kidsUi.labelPyjamas' => 'Pysjamas',
			'kidsUi.labelGoodnight' => 'God natt',
			'kidsUi.labelFinishThisEpisode' => 'Se ferdig episoden',
			'kidsUi.labelRemoveFromKidsRadio' => 'Fjern fra Kids Radio',
			'kidsUi.labelAddToKidsRadioRatingAndLibraryRules' => 'Legg til Kids Radio • vurdering og bibliotekregler gjelder',
			'kidsUi.labelRemoveFromAskAParent' => 'Fjern fra Spør en forelder',
			'kidsUi.labelShowTitleInAskAParent' => 'Vis tittel i Spør en forelder',
			'kidsUi.labelRemoveFromLearningHours' => 'Fjern fra læringstimer',
			'kidsUi.labelAllowDuringLearningHours' => 'Tillat i læretiden',
			'kidsUi.labelRemoveFromParentPicks' => 'Fjern fra foreldrevalg',
			'kidsUi.labelSendToParentPicks' => 'Send til foreldrevalg',
			'kidsUi.labelUnhide' => 'Vis frem',
			'kidsUi.labelHide' => 'Skjul',
			'kidsUi.labelRemoveApproval' => 'Fjern godkjenning',
			'kidsUi.labelApprove' => 'Godkjenne',
			'kidsUi.labelApproveForAllLinkedKids' => 'Godkjenn for alle tilknyttede barn',
			'kidsUi.labelParentPicks' => 'Foreldre velger',
			'kidsUi.labelSpace' => 'Verdensrommet',
			'kidsUi.labelBecauseYouLove' => 'Fordi du liker…',
			'kidsUi.labelNewAdventures' => 'Nye eventyr',
			'kidsUi.labelCosyStories' => 'Koselige historier',
			'kidsUi.labelMadeForYou' => 'Laget for deg',
			'kidsUi.labelFastFun' => 'Rask og morsom',
			'kidsUi.labelHeroes' => 'Helter',
			'kidsUi.labelFairyTales' => 'Eventyr',
			'kidsUi.labelSingAlong' => 'Syng med',
			'kidsUi.labelRobots' => 'Roboter',
			'kidsUi.labelDragons' => 'Drager',
			'kidsUi.labelMysteries' => 'Mysterier',
			'kidsUi.labelSports' => 'Sport',
			'kidsUi.labelPirates' => 'Pirater',
			'kidsUi.labelBedtime' => 'Sengetid',
			'kidsUi.labelTogether' => 'Sammen',
			'kidsUi.labelCrown' => 'Krone',
			'kidsUi.labelFlower' => 'Blomst',
			'kidsUi.labelStar' => 'Stjerne',
			'kidsUi.labelHeadphones' => 'Hodetelefoner',
			'kidsUi.labelNone' => 'Ingen',
			'kidsUi.labelFox' => 'Rev',
			'kidsUi.labelBear' => 'Bjørn',
			'kidsUi.labelOwl' => 'Ugle',
			'kidsUi.labelPanda' => 'Panda',
			'kidsUi.labelCat' => 'Katt',
			'kidsUi.labelDog' => 'Hund',
			'kidsUi.labelScaryScenes' => 'Skumle scener',
			'kidsUi.labelViolence' => 'Vold',
			'kidsUi.labelStrongLanguage' => 'Sterkt språk',
			'kidsUi.labelMatureThemes' => 'Voksne temaer',
			'kidsUi.labelFlashingLights' => 'Blinkende lys',
			'kidsUi.labelIntenseScenes' => 'Intense scener',
			'kidsUi.labelSexualContent' => 'Seksuelt innhold',
			'kidsUi.labelAlcoholAndDrugs' => 'Alkohol og narkotika',
			'kidsUi.labelMild' => 'Mild',
			'kidsUi.labelModerate' => 'Moderat',
			'kidsUi.labelStrong' => 'Sterk',
			'kidsUi.labelWatchRequest' => 'Forespørsel om å se en tittel',
			'kidsUi.labelIncludingShortEpisodes' => 'Inkludert korte episoder',
			'kidsUi.labelSpaceUnknown' => 'Plass ukjent',
			'kidsUi.labelUnrated' => 'Ikke vurdert',
			'kidsUi.labelConnectTmdbInDiscoverForCertifications' => 'Koble til TMDB i Discover for sertifiseringer.',
			'kidsUi.labelMovie' => 'Film',
			'kidsUi.welcomeName' => ({required Object name}) => 'Velkommen, ${name}',
			'kidsUi.turnName' => ({required Object name}) => '${name} sin tur',
			'kidsUi.passName' => ({required Object name}) => 'Pass til ${name}',
			'kidsUi.chooseDevice' => ({required Object name}) => 'La ${name} velge',
			'kidsUi.voteDevice' => ({required Object name}) => 'Stem på ${name}',
			'kidsUi.seatCount' => ({required Object count}) => '${count} av 8 seter fylt',
			'kidsUi.voterCount' => ({required Object number, required Object total}) => 'Velger ${number} av ${total}',
			'kidsUi.movieCount' => ({required Object number, required Object total}) => '${number} av ${total}',
			'kidsUi.pointTotal' => ({required Object score}) => '${score} poeng',
			'kidsUi.availableTime' => ({required Object count}) => '${count} minutter tilgjengelig',
			'kidsUi.minutesShort' => ({required Object count}) => '${count} min',
			'kidsUi.minutesLeft' => ({required Object count}) => '${count} min igjen',
			'kidsUi.hoursShort' => ({required Object count}) => '${count} t',
			'kidsUi.cinemaName' => ({required Object name}) => 'Kino: ${name}',
			'kidsUi.becauseTitle' => ({required Object name}) => 'Fordi du så på ${name}',
			'kidsUi.addCollection' => ({required Object name}) => 'Legg til ${name}',
			'kidsUi.removeCollection' => ({required Object name}) => 'Fjern fra ${name}',
			'kidsUi.travelTitle' => ({required Object count}) => 'Last ned valgt (${count})',
			'kidsUi.travelQueue' => ({required Object count}) => '${count} i kø',
			'kidsUi.travelMissing' => ({required Object count}) => '${count} står ikke i kø. Sjekk innstillingene for tilkobling, lagring og nedlasting.',
			'kidsUi.spaceFree' => ({required Object size}) => '${size} tilgjengelig',
			'kidsUi.spaceSelected' => ({required Object size}) => '${size} valgt',
			'kidsUi.checkingTitles' => ({required Object number, required Object total}) => 'Sjekker ${number} av ${total}',
			'kidsUi.checkedTitles' => ({required Object count}) => '${count} sjekket',
			'kidsUi.failedTitles' => ({required Object count}) => '${count} utilgjengelig',
			'kidsUi.cannotOpen' => ({required Object name}) => 'Kunne ikke åpne ${name}.',
			'kidsUi.serverRating' => ({required Object name}) => 'Server: ${name}',
			'kidsUi.parentRating' => ({required Object name}) => 'Foreldre: ${name}',
			'kidsUi.contentClues' => ({required Object name}) => 'Cinemeta ledetråder: ${name}',
			'kidsUi.titlesLoaded' => ({required Object count}) => '${count} titler lastet',
			'kidsUi.continueShow' => ({required Object season, required Object episode}) => 'Fortsett S${season} E${episode}',
			'kidsUi.episodeNumber' => ({required Object episode}) => 'E${episode}',
			'kidsUi.seasonEpisode' => ({required Object season, required Object episode}) => 'S${season} E${episode}',
			'kidsUi.labelEmotionalDistress' => 'Emosjonell nød',
			'kidsUi.labelRooftops' => 'Tak',
			'kidsUi.labelMoonrise' => 'Måneoppgang',
			'kidsUi.labelSunlitCoast' => 'Solkysten',
			'kidsUi.labelAfterglow' => 'Etterglød',
			_ => null,
		};
	}
}
