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
class TranslationsBg extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsBg({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.bg,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <bg>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	late final TranslationsBg _root = this; // ignore: unused_field

	@override 
	TranslationsBg $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsBg(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$tonight$bg tonight = _Translations$tonight$bg._(_root);
	@override late final _Translations$mobileLibrary$bg mobileLibrary = _Translations$mobileLibrary$bg._(_root);
	@override late final _Translations$profileStartup$bg profileStartup = _Translations$profileStartup$bg._(_root);
	@override late final _Translations$subtitleUpload$bg subtitleUpload = _Translations$subtitleUpload$bg._(_root);
	@override late final _Translations$personSpotlight$bg personSpotlight = _Translations$personSpotlight$bg._(_root);
	@override late final _Translations$detailExtras$bg detailExtras = _Translations$detailExtras$bg._(_root);
	@override late final _Translations$favoriteAvailability$bg favoriteAvailability = _Translations$favoriteAvailability$bg._(_root);
	@override late final _Translations$mobileUi$bg mobileUi = _Translations$mobileUi$bg._(_root);
	@override late final _Translations$family$bg family = _Translations$family$bg._(_root);
	@override late final _Translations$posterDetails$bg posterDetails = _Translations$posterDetails$bg._(_root);
	@override late final _Translations$libraryPolish$bg libraryPolish = _Translations$libraryPolish$bg._(_root);
	@override late final _Translations$showSchedule$bg showSchedule = _Translations$showSchedule$bg._(_root);
	@override late final _Translations$awardsCatalog$bg awardsCatalog = _Translations$awardsCatalog$bg._(_root);
	@override late final _Translations$searchDiscovery$bg searchDiscovery = _Translations$searchDiscovery$bg._(_root);
	@override late final _Translations$lurokaPlayerDesign$bg lurokaPlayerDesign = _Translations$lurokaPlayerDesign$bg._(_root);
	@override late final _Translations$lurokaWorkspace$bg lurokaWorkspace = _Translations$lurokaWorkspace$bg._(_root);
	@override late final _Translations$mobileFixes$bg mobileFixes = _Translations$mobileFixes$bg._(_root);
	@override late final _Translations$downloadsRedesign$bg downloadsRedesign = _Translations$downloadsRedesign$bg._(_root);
	@override late final _Translations$kidsShelf$bg kidsShelf = _Translations$kidsShelf$bg._(_root);
	@override late final _Translations$kidsHome$bg kidsHome = _Translations$kidsHome$bg._(_root);
	@override late final _Translations$tvSettingsV2$bg tvSettingsV2 = _Translations$tvSettingsV2$bg._(_root);
	@override late final _Translations$settingsRedesign$bg settingsRedesign = _Translations$settingsRedesign$bg._(_root);
	@override late final _Translations$onboarding$bg onboarding = _Translations$onboarding$bg._(_root);
	@override late final _Translations$household$bg household = _Translations$household$bg._(_root);
	@override late final _Translations$detailComposition$bg detailComposition = _Translations$detailComposition$bg._(_root);
	@override late final _Translations$kids$bg kids = _Translations$kids$bg._(_root);
	@override late final _Translations$lurokaDiscovery$bg lurokaDiscovery = _Translations$lurokaDiscovery$bg._(_root);
	@override late final _Translations$app$bg app = _Translations$app$bg._(_root);
	@override late final _Translations$appIcon$bg appIcon = _Translations$appIcon$bg._(_root);
	@override late final _Translations$auth$bg auth = _Translations$auth$bg._(_root);
	@override late final _Translations$common$bg common = _Translations$common$bg._(_root);
	@override late final _Translations$tvHints$bg tvHints = _Translations$tvHints$bg._(_root);
	@override late final _Translations$screens$bg screens = _Translations$screens$bg._(_root);
	@override late final _Translations$mediaExtras$bg mediaExtras = _Translations$mediaExtras$bg._(_root);
	@override late final _Translations$update$bg update = _Translations$update$bg._(_root);
	@override late final _Translations$supporter$bg supporter = _Translations$supporter$bg._(_root);
	@override late final _Translations$settings$bg settings = _Translations$settings$bg._(_root);
	@override late final _Translations$themeEditor$bg themeEditor = _Translations$themeEditor$bg._(_root);
	@override late final _Translations$seriesBrowser$bg seriesBrowser = _Translations$seriesBrowser$bg._(_root);
	@override late final _Translations$titlePage$bg titlePage = _Translations$titlePage$bg._(_root);
	@override late final _Translations$tvMenus$bg tvMenus = _Translations$tvMenus$bg._(_root);
	@override late final _Translations$lurokaPlayer$bg lurokaPlayer = _Translations$lurokaPlayer$bg._(_root);
	@override late final _Translations$lurokaSettings$bg lurokaSettings = _Translations$lurokaSettings$bg._(_root);
	@override late final _Translations$playerChrome$bg playerChrome = _Translations$playerChrome$bg._(_root);
	@override late final _Translations$tvLayout$bg tvLayout = _Translations$tvLayout$bg._(_root);
	@override late final _Translations$studios$bg studios = _Translations$studios$bg._(_root);
	@override late final _Translations$dashboard$bg dashboard = _Translations$dashboard$bg._(_root);
	@override late final _Translations$lurokaCatalog$bg lurokaCatalog = _Translations$lurokaCatalog$bg._(_root);
	@override late final _Translations$referenceDetails$bg referenceDetails = _Translations$referenceDetails$bg._(_root);
	@override late final _Translations$lurokaThemes$bg lurokaThemes = _Translations$lurokaThemes$bg._(_root);
	@override late final _Translations$customPerformance$bg customPerformance = _Translations$customPerformance$bg._(_root);
	@override late final _Translations$homeLayout$bg homeLayout = _Translations$homeLayout$bg._(_root);
	@override late final _Translations$screenTime$bg screenTime = _Translations$screenTime$bg._(_root);
	@override late final _Translations$activityStats$bg activityStats = _Translations$activityStats$bg._(_root);
	@override late final _Translations$search$bg search = _Translations$search$bg._(_root);
	@override late final _Translations$hotkeys$bg hotkeys = _Translations$hotkeys$bg._(_root);
	@override late final _Translations$fileInfo$bg fileInfo = _Translations$fileInfo$bg._(_root);
	@override late final _Translations$mediaMenu$bg mediaMenu = _Translations$mediaMenu$bg._(_root);
	@override late final _Translations$rateSheet$bg rateSheet = _Translations$rateSheet$bg._(_root);
	@override late final _Translations$accessibility$bg accessibility = _Translations$accessibility$bg._(_root);
	@override late final _Translations$tooltips$bg tooltips = _Translations$tooltips$bg._(_root);
	@override late final _Translations$audioTracks$bg audioTracks = _Translations$audioTracks$bg._(_root);
	@override late final _Translations$videoControls$bg videoControls = _Translations$videoControls$bg._(_root);
	@override late final _Translations$messages$bg messages = _Translations$messages$bg._(_root);
	@override late final _Translations$sourceLibraries$bg sourceLibraries = _Translations$sourceLibraries$bg._(_root);
	@override late final _Translations$subtitlingStyling$bg subtitlingStyling = _Translations$subtitlingStyling$bg._(_root);
	@override late final _Translations$mpvConfig$bg mpvConfig = _Translations$mpvConfig$bg._(_root);
	@override late final _Translations$dialog$bg dialog = _Translations$dialog$bg._(_root);
	@override late final _Translations$profiles$bg profiles = _Translations$profiles$bg._(_root);
	@override late final _Translations$connections$bg connections = _Translations$connections$bg._(_root);
	@override late final _Translations$serversAccounts$bg serversAccounts = _Translations$serversAccounts$bg._(_root);
	@override late final _Translations$accountPreferences$bg accountPreferences = _Translations$accountPreferences$bg._(_root);
	@override late final _Translations$discover$bg discover = _Translations$discover$bg._(_root);
	@override late final _Translations$errors$bg errors = _Translations$errors$bg._(_root);
	@override late final _Translations$libraries$bg libraries = _Translations$libraries$bg._(_root);
	@override late final _Translations$about$bg about = _Translations$about$bg._(_root);
	@override late final _Translations$serverSelection$bg serverSelection = _Translations$serverSelection$bg._(_root);
	@override late final _Translations$hubDetail$bg hubDetail = _Translations$hubDetail$bg._(_root);
	@override late final _Translations$logs$bg logs = _Translations$logs$bg._(_root);
	@override late final _Translations$startup$bg startup = _Translations$startup$bg._(_root);
	@override late final _Translations$licenses$bg licenses = _Translations$licenses$bg._(_root);
	@override late final _Translations$navigation$bg navigation = _Translations$navigation$bg._(_root);
	@override late final _Translations$explore$bg explore = _Translations$explore$bg._(_root);
	@override late final _Translations$liveTv$bg liveTv = _Translations$liveTv$bg._(_root);
	@override late final _Translations$collections$bg collections = _Translations$collections$bg._(_root);
	@override late final _Translations$playlists$bg playlists = _Translations$playlists$bg._(_root);
	@override late final _Translations$music$bg music = _Translations$music$bg._(_root);
	@override late final _Translations$watchTogether$bg watchTogether = _Translations$watchTogether$bg._(_root);
	@override late final _Translations$downloads$bg downloads = _Translations$downloads$bg._(_root);
	@override late final _Translations$shaders$bg shaders = _Translations$shaders$bg._(_root);
	@override late final _Translations$companionRemote$bg companionRemote = _Translations$companionRemote$bg._(_root);
	@override late final _Translations$videoSettings$bg videoSettings = _Translations$videoSettings$bg._(_root);
	@override late final _Translations$performanceOverlay$bg performanceOverlay = _Translations$performanceOverlay$bg._(_root);
	@override late final _Translations$externalPlayer$bg externalPlayer = _Translations$externalPlayer$bg._(_root);
	@override late final _Translations$metadataEdit$bg metadataEdit = _Translations$metadataEdit$bg._(_root);
	@override late final _Translations$matchScreen$bg matchScreen = _Translations$matchScreen$bg._(_root);
	@override late final _Translations$serverTasks$bg serverTasks = _Translations$serverTasks$bg._(_root);
	@override late final _Translations$trakt$bg trakt = _Translations$trakt$bg._(_root);
	@override late final _Translations$mdblistShelves$bg mdblistShelves = _Translations$mdblistShelves$bg._(_root);
	@override late final _Translations$seerr$bg seerr = _Translations$seerr$bg._(_root);
	@override late final _Translations$services$bg services = _Translations$services$bg._(_root);
	@override late final _Translations$offlineRecovery$bg offlineRecovery = _Translations$offlineRecovery$bg._(_root);
	@override late final _Translations$releaseUpdates$bg releaseUpdates = _Translations$releaseUpdates$bg._(_root);
	@override late final _Translations$profileIntegrations$bg profileIntegrations = _Translations$profileIntegrations$bg._(_root);
	@override late final _Translations$profileSetupGuide$bg profileSetupGuide = _Translations$profileSetupGuide$bg._(_root);
	@override late final _Translations$animeFavorites$bg animeFavorites = _Translations$animeFavorites$bg._(_root);
	@override late final _Translations$addServer$bg addServer = _Translations$addServer$bg._(_root);
	@override late final _Translations$episodeDetails$bg episodeDetails = _Translations$episodeDetails$bg._(_root);
	@override late final _Translations$tvEdgeMenu$bg tvEdgeMenu = _Translations$tvEdgeMenu$bg._(_root);
	@override late final _Translations$showDetailLayout$bg showDetailLayout = _Translations$showDetailLayout$bg._(_root);
	@override late final _Translations$iconStyles$bg iconStyles = _Translations$iconStyles$bg._(_root);
	@override late final _Translations$kidsUi$bg kidsUi = _Translations$kidsUi$bg._(_root);
}

// Path: tonight
class _Translations$tonight$bg extends Translations$tonight$en {
	_Translations$tonight$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Какво да гледаме тази вечер?';
	@override String get shortcut => 'До три негледани филма от твоите библиотеки.';
	@override String get length => 'Налично време';
	@override String get anyLength => 'Всякаква дължина';
	@override String minutes({required Object value}) => '${value} мин';
	@override String upTo({required Object value}) => 'До ${value}';
	@override String get genres => 'Жанрове';
	@override String get anyGenre => 'Всички жанрове';
	@override String get matchAnyGenre => 'Достатъчно е филмът да отговаря на един от избраните жанрове.';
	@override String get noGenres => 'В избраните библиотеки няма списък с жанрове.';
	@override String get genreFailed => 'Жанровете не се заредиха. Затвори менюто и опитай отново.';
	@override String get animation => 'Анимация';
	@override String get includeAnimation => 'С анимация';
	@override String get noAnimation => 'Без анимация';
	@override String get animationOnly => 'Само анимация';
	@override String get shortlist => 'Подбор за тази вечер';
	@override String get more => 'Покажи още три';
	@override String get newSample => 'Потърси още';
	@override String get noMore => 'Няма повече резултати';
	@override String get noMatches => 'Няма подходящи негледани филми. Смени жанровете или избери повече време.';
	@override String get noSampleMatches => 'В тази извадка няма подходящи филми. Смени филтрите или потърси още.';
	@override String get unavailable => 'Тези предложения вече не са достъпни за този профил.';
	@override String timeToSpare({required Object duration}) => 'Остават ${duration}';
	@override String get details => 'Подробности';
	@override String get swap => 'Смени този филм';
}

// Path: mobileLibrary
class _Translations$mobileLibrary$bg extends Translations$mobileLibrary$en {
	_Translations$mobileLibrary$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get pickerSubtitle => 'Изберете колекция, която да изследвате';
	@override String get searchLibraries => 'Търсете библиотеки';
	@override String get noLibraries => 'Няма съответстващи библиотеки';
	@override String get ascending => 'Възходящо';
	@override String get descending => 'Спускане';
	@override String get sort => 'Сортиране';
	@override String unwatchedCount({required Object count}) => '${count} негледани епизоди';
	@override String get latestEpisode => 'Последен епизод';
}

// Path: profileStartup
class _Translations$profileStartup$bg extends Translations$profileStartup$en {
	_Translations$profileStartup$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get autoLogin => 'Отворете последния използван профил';
	@override String get autoLoginHint => 'Автоматично отваряне на последния профил, когато не изисква PIN.';
	@override String get allowKidsExit => 'Разрешете излизането от детския профил без родителски PIN';
	@override String get allowKidsExitHint => 'Позволява на детето да премине към друг профил без родителски PIN. PIN кодовете на профилите продължават да важат.';
	@override String get chooseKidsConnection => 'Изберете друг акаунт или сървър';
	@override String get chooseKidsConnectionHint => 'След като запазите, свържете отделен акаунт или изберете връзка от друг профил.';
}

// Path: subtitleUpload
class _Translations$subtitleUpload$bg extends Translations$subtitleUpload$en {
	_Translations$subtitleUpload$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get fromPhone => 'Изпращане на SRT от телефон (QR)';
	@override String get deviceHint => 'За Emby субтитрите се запазват само на това устройство.';
	@override String get deviceSaved => 'Субтитрите са запазени на това устройство. Отворете видеото отново и ги изберете от „Субтитри“.';
	@override String get phoneFile => 'Изберете SRT файл (до 5 МБ).';
	@override String get phoneReceived => 'Телевизорът получи файла. Проверете резултата на телевизора.';
	@override String get phoneFailed => 'Изпращането не успя. Проверете файла, Wi-Fi връзката и QR кода на телевизора.';
	@override String get chooseFile => 'Качване на файл със субтитри';
	@override String language({required Object name}) => 'Language: ${name}';
	@override String get localFile => 'Choose file';
	@override String get qrInstructions => 'Scan with your phone’s camera. Keep both devices on the same local network and choose an .srt file up to 5 MB.';
	@override String get qrExpired => 'This QR code has expired. Get a new code to try again.';
	@override String get qrNetworkError => 'Couldn’t open a transfer on this network. Check your TV’s connection and try again.';
	@override String get newQrCode => 'Get a new code';
	@override String get applied => 'Subtitle uploaded and selected.';
	@override String get notApplied => 'Subtitle uploaded, but couldn’t activate it yet. Check Subtitles after the server refreshes.';
	@override String get hint => 'От това устройство: SRT, ASS, SSA или VTT, до 5 MB.';
	@override String get success => 'Субтитрите са качени на сървъра. Ще се появи, когато сървърът обнови елемента.';
	@override String get failed => 'Субтитрите не можаха да бъдат качени. Проверете разрешенията за файла и сървъра.';
}

// Path: personSpotlight
class _Translations$personSpotlight$bg extends Translations$personSpotlight$en {
	_Translations$personSpotlight$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get inYourLibraries => 'във вашите библиотеки';
	@override String libraryTitles({required Object n}) => 'Във вашите библиотеки · ${n} заглавия';
	@override String get readBiography => 'Прочетете биографията';
	@override String get newestFirst => 'Първо най-новите';
	@override String get oldestFirst => 'Първо най-старите';
	@override String get titleAscending => 'Заглавие A–Z';
	@override String get sortTitles => 'Сортиране на филмография';
	@override String unwatchedEpisodes({required Object n}) => '${n} негледани епизоди';
	@override String copies({required Object n}) => '${n} библиотечни копия';
	@override String versions({required Object n}) => '${n} файлови версии';
	@override String get retryTitles => 'Не можах да заредя всички заглавия. Опитайте отново';
}

// Path: detailExtras
class _Translations$detailExtras$bg extends Translations$detailExtras$en {
	_Translations$detailExtras$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get onlineVideos => 'Трейлъри и екстри';
	@override String get reviews => 'Отзиви';
	@override String get readReview => 'Прочетете пълния преглед';
	@override String directedBy({required Object name}) => 'Още режисиран от ${name}';
	@override String get startingPlayback => 'Стартиране на възпроизвеждането…';
	@override String get switchingPlayer => 'Смяна на плейъра…';
	@override String get exitTrailer => 'Сигурни ли сте, че искате да затворите трейлъра?';
	@override String get tryingAlternate => 'Опит с друго видео…';
	@override String get previewUnavailable => 'Тази визуализация не може да бъде възпроизведена. Вместо това можете да го отворите в оригиналното му приложение.';
	@override String get openExternally => 'Отворете оригиналния видеоклип';
}

// Path: favoriteAvailability
class _Translations$favoriteAvailability$bg extends Translations$favoriteAvailability$en {
	_Translations$favoriteAvailability$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String availableCount({required Object count}) => 'Вече налични любими заглавия: ${count}';
	@override String get viewFavorites => 'Виж любимите';
	@override String get available => 'Това любимо заглавие вече е налично в избраните библиотеки.';
	@override String newEpisodes({required Object count}) => 'Нови налични епизоди: ${count}';
}

// Path: mobileUi
class _Translations$mobileUi$bg extends Translations$mobileUi$en {
	_Translations$mobileUi$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get readMore => 'Прочетете повече';
	@override String get readLess => 'Покажи по-малко';
	@override String get playbackTools => 'Опции за възпроизвеждане';
	@override String get streamingQuality => 'Качество на стрийминг';
	@override String get fileVersions => 'Версии на файлове';
	@override String get qualityAndVersions => 'Качество на поточно предаване и файлови версии';
	@override String get hidePlaybackTools => 'Скриване на инструментите за възпроизвеждане';
	@override String remaining({required Object time}) => '${time} наляво';
	@override String endsAt({required Object time}) => 'Завършва на ${time}';
	@override String get collection => 'Вашата колекция';
	@override String get nowPlaying => 'СЕГА СЕ ИГРАЕ';
	@override String get popularLibrary => 'Популярно във вашата библиотека';
	@override String get weeklyLibrary => 'Набиращи популярност във вашата библиотека тази седмица';
}

// Path: family
class _Translations$family$bg extends Translations$family$en {
	_Translations$family$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Профили и семейство';
	@override String get yourPeople => 'Вашите хора';
	@override String get manageHint => 'Управлявайте хората, безопасността на децата и активността при гледане на това устройство.';
	@override String get people => 'хора';
	@override String peopleCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n,
		one: '${n} лице',
		other: '${n} хора',
	);
	@override String kidsCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n,
		one: '${n} дете',
		other: '${n} деца',
	);
	@override String get you => 'Вие';
	@override String get adult => 'Възрастен';
	@override String get child => 'дете';
	@override String get adultTeen => 'Възрастен или тийнейджър';
	@override String get adultHint => 'Техен собствен профил, незадължителен профил PIN и собствени връзки към сървъра.';
	@override String get childHint => 'Възрастови ограничения, безопасни библиотеки и изглед, подходящ за деца. Родителският PIN защитава тези настройки.';
	@override String upToAge({required Object age}) => 'До възраст ${age}';
	@override String get allAges => 'Всички възрасти';
	@override String get switchProfile => 'Превключване на профил';
	@override String get switchHint => 'Изберете кой да гледа. Управлението на лице не превключва профили.';
	@override String get addPerson => 'Добавяне на човек';
	@override String get addChild => 'Добавете дете';
	@override String get addHint => 'Създайте профил за възрастен, тийнейджър или дете на това устройство.';
	@override String get emptyPeople => 'Направете място за всички, които гледат с вас.';
	@override String get emptyKids => 'Все още няма детски профили. Добавете дете, за да изберете възрастови ограничения и безопасни библиотеки.';
	@override String get safety => 'Деца и безопасност';
	@override String get safetyHint => 'Родителски PIN, детски профили и възрастови ограничения.';
	@override String get protection => 'защита';
	@override String get kidsProfiles => 'Детски профили';
	@override String get backupHistory => 'Архивиране и история';
	@override String get parentPinOn => 'Родителският PIN е активен';
	@override String get profilePin => 'PIN на профила';
	@override String get confirmParentPin => 'Потвърдете родителския PIN';
	@override String get parentPinOff => 'Родителски PIN не е зададен';
	@override String get missingPin => 'Задайте родителски PIN, за да защитите тези настройки.';
	@override String get hideScope => 'Скрийте активността на децата от Продължете да гледате в този Luroka профил. Това не променя споделената хронология на гледане на сървъра.';
	@override String get localScope => 'Профилите и ограниченията за деца се съхраняват на това устройство. Профилите, използващи същия сървърен акаунт, все още споделят напредъка на гледане на този акаунт.';
	@override String get clearHistoryConfirm => 'Разрешаване на заглавия, гледани от деца, да се показват отново в Продължете да гледате? Детските профили, ограниченията, статистиката за времето на гледане и историята на гледане на сървъра ще бъдат запазени.';
	@override String get editRestrictions => 'Редактиране на ограниченията за деца';
	@override String get activity => 'Преглед на активност';
	@override String namedActivity({required Object name}) => 'Активността на гледане на ${name}';
	@override String get thisProfile => 'Този профил';
	@override String get activityScope => 'Време за възпроизвеждане, записано от Luroka на това устройство за активния профил. Това са статистически данни, а не ограничения за гледане или пълна история на сървъра.';
	@override String get activityUnavailable => 'Дейността за гледане все още не е налична за този профил.';
	@override String get finished => 'Готово';
}

// Path: posterDetails
class _Translations$posterDetails$bg extends Translations$posterDetails$en {
	_Translations$posterDetails$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get showThemeMusic => 'Пусни тематична музика';
	@override String get showThemeMusicDescription => 'Пуснете тема на филм или предаване, докато страницата с подробности е отворена, когато е налична на сървъра.';
	@override String get catalogEpisodeInfo => 'Показвайте броя на епизодите и времето на изпълнение на каталожните карти';
	@override String get catalogEpisodeInfoDescription => 'Показвайте броя на епизодите и средната продължителност на плакатите на Открий.';
	@override String get title => 'Подробности за плаката';
	@override String get description => 'Показвайте заглавието, годината и рейтинга IMDb под плакати в Studio, Search, Открий и Libraries. Липсващите IMDb оценки остават скрити. Изключете за плакати само с произведения на изкуството.';
}

// Path: libraryPolish
class _Translations$libraryPolish$bg extends Translations$libraryPolish$en {
	_Translations$libraryPolish$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get compactTvNavigation => 'Компактна библиотечна навигация';
	@override String get compactTvNavigationDescription => 'Показвайте секциите на библиотеката и опциите за разглеждане в плъзгащо се меню, оставяйки повече място за плакати.';
	@override String get openLibraryMenu => 'Отворете менюто на библиотеката';
	@override String get posterDetails => 'Подробности за плаката';
	@override String get showPosterDetails => 'Показване на подробности за плаката · име, година и IMDb';
	@override String get hidePosterDetails => 'Скриване на подробности за плаката';
	@override String get overview => 'Преглед';
	@override String get refreshing => 'Библиотеката се опреснява...';
	@override String get serverCollections => 'Всички колекции на този сървър';
	@override String get serverPlaylists => 'Всички видео плейлисти на този сървър';
	@override String get libraryCollections => 'Колекции в тази библиотека';
	@override String get searchCollections => 'Търсене в колекции';
	@override String get searchPlaylists => 'Търсете плейлисти';
	@override String get searchHint => 'Търсене по име';
	@override String get titleAscending => 'Заглавие A–Z';
	@override String get titleDescending => 'Заглавие Z–A';
	@override String get clearFilters => 'Изчистване на филтрите';
	@override String get playlistEmptyTitle => 'Вашите филмови вечери, по ваш ред';
	@override String get playlistEmptyHint => 'Отворете менюто Още за заглавие и изберете Добавяне към плейлист, за да създадете своя първи плейлист.';
	@override String get noMatches => 'Няма съответстващи имена';
	@override String get indexing => 'Търсене в пълния каталог...';
}

// Path: showSchedule
class _Translations$showSchedule$bg extends Translations$showSchedule$en {
	_Translations$showSchedule$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get today => 'Днес';
	@override String get tomorrow => 'утре';
	@override String get latestUpcoming => 'Най-нови и предстоящи';
	@override String get latestEpisode => 'Последен епизод';
	@override String get upcoming => 'Предстои';
	@override String get inLibrary => 'Във вашата библиотека';
	@override String get notInLibrary => 'Не е във вашата библиотека';
	@override String get notYetAired => 'Все още не е излъчен';
	@override String episode({required Object number}) => 'Епизод ${number}';
	@override String get caughtUp => 'Наваксате всичко';
	@override String get finished => 'Завършихте тази поредица';
	@override String nextAirs({required Object date}) => 'Следващият епизод излъчва ${date}';
	@override String get watchBeginning => 'Гледайте от началото';
	@override String get replay => 'Повторение';
	@override String get playNext => 'Играйте следващия';
}

// Path: awardsCatalog
class _Translations$awardsCatalog$bg extends Translations$awardsCatalog$en {
	_Translations$awardsCatalog$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get awards => 'Награди';
	@override String get customize => 'Персонализиране';
	@override String get chooseShelves => 'Персонализирайте Открий';
	@override String get shelvesDescription => 'Изберете редовете, които искате в Открий. Редовете за награди показват победители от вашите библиотеки. Вашият избор се запазва за този профил.';
	@override String get restoreShelves => 'Възстановяване на настройките по подразбиране';
	@override String get charts => 'IMDb графики';
	@override String get generalShelves => 'Популярни и актуални';
	@override String get saveShelvesFailed => 'Изборът ви в Открий не можа да бъде запазен. Моля, опитайте отново.';
	@override String get comedyActress => 'Главна актриса · Комедия';
	@override String get leadDramaActor => 'Главен актьор · Драма';
	@override String get leadDramaActress => 'Главна актриса · Драма';
	@override String get comedySupportingActor => 'Поддържащ актьор · Комедия';
	@override String get comedySupportingActress => 'Поддържаща актриса · Комедия';
	@override String get leadingPerformance => 'Сребърна мечка · Най-добра главна роля';
	@override String get globesComedySeries => 'Най-добър телевизионен сериал · Мюзикъл или комедия';
	@override String get limitedSupportingActor => 'Поддържащ актьор · Ограничен сериал или филм';
	@override String get limitedSupportingActress => 'Поддържаща актриса · Ограничен сериал или филм';
	@override String get berlinDocumentary => 'Награда за документален филм на Берлинале';
	@override String get title => 'Награди и фестивали';
	@override String get chooseCategory => 'Изберете категория награда';
	@override String get winners => 'Победители';
	@override String get nominees => 'Номинирани';
	@override String get releaseDecade => 'Десетилетие на издаване';
	@override String get allYears => 'Всички години';
	@override String get loading => 'Наградите се зареждат...';
	@override String get matching => 'Намиране на тези заглавия във вашите библиотеки...';
	@override String get unavailable => 'Данните за наградите не са налични в момента. Опитайте отново.';
	@override String get empty => 'Няма съответстващи заглавия във вашите видими библиотеки за тази категория.';
	@override String get coverage => 'Членството идва от Wikidata и може да бъде непълно. Категориите актьор и режисьор показват филмите или предаванията, за които са наградени. Годините се отнасят за издаването на титлата, а не за церемонията.';
	@override String get picture => 'Най-добра снимка';
	@override String get film => 'Най-добър филм';
	@override String get international => 'Най-добър международен филм';
	@override String get internationalFilm => 'Най-добър международен филм';
	@override String get nonEnglishFilm => 'Най-добър филм не на английски език';
	@override String get animated => 'Най-добър анимационен филм';
	@override String get animatedFilm => 'Най-добър анимационен филм';
	@override String get documentary => 'Най-добър документален филм';
	@override String get director => 'Най-добър режисьор';
	@override String get actor => 'Най-добър актьор';
	@override String get actress => 'Най-добра актриса';
	@override String get supportingActor => 'Най-добър поддържащ актьор';
	@override String get supportingActress => 'Най-добра актриса в поддържаща роля';
	@override String get originalScreenplay => 'Най-добър оригинален сценарий';
	@override String get adaptedScreenplay => 'Най-добър адаптиран сценарий';
	@override String get screenplay => 'Най-добър сценарий';
	@override String get cinematography => 'Най-добра кинематография';
	@override String get editing => 'Най-добра редакция';
	@override String get score => 'Най-добра оригинална музика';
	@override String get song => 'Най-добра оригинална песен';
	@override String get sound => 'Най-добър звук';
	@override String get effects => 'Най-добри визуални ефекти';
	@override String get productionDesign => 'Най-добър производствен дизайн';
	@override String get costume => 'Най-добър дизайн на костюми';
	@override String get makeup => 'Най-добър грим и прическа';
	@override String get dramaSeries => 'Изключителен драматичен сериал';
	@override String get comedySeries => 'Изключителен комедиен сериал';
	@override String get limitedSeries => 'Изключителна лимитирана серия';
	@override String get animatedProgram => 'Изключителна анимационна програма';
	@override String get comedyActor => 'Главен актьор · Комедия';
	@override String get limitedActor => 'Главен актьор · Ограничен сериал или филм';
	@override String get limitedActress => 'Главна актриса · Ограничен сериал или филм';
	@override String get limitedDirecting => 'Режисура · Лимитиран сериал или филм';
	@override String get britishFilm => 'Най-добър британски филм';
	@override String get goldenBear => 'Златна мечка';
	@override String get grandJury => 'Голямата награда на журито';
	@override String get jury => 'Награда на журито';
	@override String get teddy => 'Награда Теди';
	@override String get goldenLion => 'Златен лъв';
	@override String get volpiActor => 'Купа Волпи · Най-добър актьор';
	@override String get volpiActress => 'Купа Волпи · Най-добра актриса';
	@override String get queerLion => 'Странен лъв';
	@override String get dramaFilm => 'Най-добър филм · Драма';
	@override String get comedyFilm => 'Най-добър филм · Мюзикъл или комедия';
	@override String get dramaActor => 'Най-добър актьор · Драма';
	@override String get dramaActress => 'Най-добра актриса · Драма';
	@override String get usDramatic => 'Голямата награда на журито за драматични филми на САЩ';
	@override String get documentaryJury => 'Голямата награда на журито за документален филм';
	@override String get worldCinema => 'Голямата награда на журито в световното кино';
	@override String get dramaticAudience => 'Драматична награда на публиката в САЩ';
	@override String get usDirecting => 'Награда за режисура на САЩ';
	@override String get peopleChoice => 'Награда за избор на публиката';
	@override String get canadianFilm => 'Най-добър канадски филм';
	@override String get firstFeature => 'Най-добър първи филм';
	@override String get cassavetes => 'Награда Джон Касаветис';
	@override String get scienceFiction => 'Най-добър научнофантастичен филм';
	@override String get fantasy => 'Най-добър фентъзи филм';
	@override String get horror => 'Най-добър филм на ужасите';
	@override String get action => 'Най-добър екшън или приключенски филм';
	@override String get thriller => 'Най-добър филм трилър';
}

// Path: searchDiscovery
class _Translations$searchDiscovery$bg extends Translations$searchDiscovery$en {
	_Translations$searchDiscovery$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get suggestions => 'Нещо за гледане';
	@override String get collections => 'Награди и колекции';
	@override String get collectionsHint => 'Носители на награди и подбрани класации от вашите библиотеки';
	@override String get all => 'Всички открития';
	@override String get awards => 'Награди и класации';
}

// Path: lurokaPlayerDesign
class _Translations$lurokaPlayerDesign$bg extends Translations$lurokaPlayerDesign$en {
	_Translations$lurokaPlayerDesign$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get seeking => 'Търсене на предварителен преглед';
	@override String get keepWatching => 'Продължавайте да гледате';
	@override String get upNext => 'Следва';
	@override String playingIn({required Object seconds}) => 'Възпроизвеждане в ${seconds} s';
}

// Path: lurokaWorkspace
class _Translations$lurokaWorkspace$bg extends Translations$lurokaWorkspace$en {
	_Translations$lurokaWorkspace$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get everyday => 'Всеки ден';
	@override String get homeDiscovery => 'Начало и откритие';
	@override String get librariesAccounts => 'Библиотеки и сметки';
	@override String get profilesFamily => 'Профили и семейство';
	@override String get thisDevice => 'Това устройство';
	@override String get thisProfile => 'Този профил';
	@override String get searchSettings => 'Настройки за търсене';
	@override String get savedAutomatically => 'Промените се запазват автоматично. Ежедневно и Разширено променят само кои контроли се показват.';
	@override String get audioSubtitles => 'Аудио и субтитри';
	@override String get audioDescription => 'Звуков изход, сила на звука и външен вид на субтитрите. Предпочитаните езици се задават за акаунт на сървър с помощта на предпочитанията на акаунта, когато сте свързани.';
	@override String get pictureSound => 'Картина и звук';
	@override String get pictureDescription => 'Съвпадение на честота на кадрите, разделителна способност, HDR и Dolby Vision настройка за това устройство.';
	@override String get engineDescription => 'Двигател на плейъра, декодиране, персонализирана конфигурация и разширени правила за възпроизвеждане.';
	@override String get networkStreaming => 'Мрежа и поточно предаване';
	@override String get networkDescription => 'Качество на поточно предаване, предпочитания за кодек за директно възпроизвеждане и избор на честотна лента.';
	@override String get homeOptions => 'Домашни опции';
	@override String get refreshHome => 'Опресняване на дома и популярни сега';
	@override String get customizeHome => 'Персонализиране на дома';
	@override String get spotlight => 'Домашен прожектор';
	@override String get rotateSpotlight => 'Автоматично завъртане на представените заглавия';
	@override String get rotateDescription => 'Завъртете, докато Начало е неактивен. Взаимодействието спира въртенето; разглеждане на рафтове, отваряне на страница или напускане на приложението го спира напълно.';
	@override String get rotationInterval => 'Време между представените заглавия';
}

// Path: mobileFixes
class _Translations$mobileFixes$bg extends Translations$mobileFixes$en {
	_Translations$mobileFixes$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get connectionRecoveryHint => 'Сървърът е недостъпен? Управлявайте вашите акаунти или свържете друг сървър.';
}

// Path: downloadsRedesign
class _Translations$downloadsRedesign$bg extends Translations$downloadsRedesign$en {
	_Translations$downloadsRedesign$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get shelfSize => 'Артикули на рафт';
	@override String get shelfSizeHint => 'Покажете 16, 32 или 48 елемента в рафтовете за продължаване на гледането и препоръките. Сървърите може да върнат по-малко налични заглавия.';
	@override String get subtitle => 'Вашите любими, готови за пътуване.';
	@override String get transfers => 'Трансфери';
	@override String get ready => 'Готов офлайн';
	@override String get active => 'Изтегля се';
	@override String get waiting => 'Чакане';
	@override String get downloaded => 'Изтеглено';
	@override String get speed => 'Скорост на изтегляне';
	@override String get notificationProgress => '{progress} · {networkSpeed} · {timeRemaining} Остават';
}

// Path: kidsShelf
class _Translations$kidsShelf$bg extends Translations$kidsShelf$en {
	_Translations$kidsShelf$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get quietScenery => 'Спокоен нощен пейзаж';
	@override String get movieShelf => 'Време за филм';
	@override String get showShelf => 'ТВ сериали';
	@override String get aurora => 'Aurora';
	@override String get marquee => 'Шатра';
	@override String get electric => 'Електрически';
	@override String get midnight => 'Полунощ';
	@override String get yourShelf => 'Вашият рафт за филми';
	@override String get all => 'Всичко';
	@override String get pickSomething => 'какво искаш да гледаш';
	@override String get atmosphere => 'Атмосфера на началния екран';
	@override String get atmosphereHint => 'Изберете цветовете на детския начален екран. Къщичката на дървото остава същата.';
	@override String get sunshine => 'Слънце';
	@override String get berry => 'Горски плодове';
	@override String get mint => 'Мента';
	@override String get sky => 'Небе';
	@override String get atmospherePreview => 'Преглед на началния екран';
}

// Path: kidsHome
class _Translations$kidsHome$bg extends Translations$kidsHome$en {
	_Translations$kidsHome$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get everything => 'за вас';
	@override String get keepWatching => 'Продължавайте да гледате';
	@override String get emptyFilter => 'Тук още няма нищо. Опитайте за вас или помолете вашия възрастен да добави нещо, което обичате.';
}

// Path: tvSettingsV2
class _Translations$tvSettingsV2$bg extends Translations$tvSettingsV2$en {
	_Translations$tvSettingsV2$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get watchingAppearance => 'Гледане и облик';
	@override String get accountsSystem => 'Акаунти и система';
	@override String get audioHint => 'Предпочитан език на аудиото, изход и сила на звука';
	@override String get backupHint => 'Създай или възстанови шифровано резервно копие';
	@override String get downloadsHint => 'Хранилище и настройки за изтегляне';
	@override String get moreThemes => 'Още теми и персонализирани цветове';
	@override String get moreThemesHint => 'Отворете всички налични предварително зададени и персонализирани опции за тема.';
	@override String get previewLive => 'Преглед на живо';
	@override String get previewIllustration => 'Пример за визуализация';
	@override String previewShelfCount({required Object count}) => 'До ${count} артикули на рафт';
	@override String get simple => 'просто';
	@override String get homeNavigation => 'Начало и навигация';
	@override String get libraryCards => 'Библиотека и карти';
	@override String get accountsLibraries => 'Акаунти и библиотеки';
	@override String get profilesFamily => 'Профили и семейство';
	@override String get aboutSupport => 'Информация и поддръжка';
	@override String get playback => 'Възпроизвеждане';
	@override String get homeHint => 'Изберете какво да се показва на началната страница и в навигацията.';
	@override String get libraryHint => 'Коригирайте размерите на плакатите, етикетите и наблюдаваните индикатори.';
	@override String get advancedPlayback => 'Двигател на плейъра и стрийминг';
	@override String get advancedPlaybackHint => 'Плейър, видео изход, стрийминг и разширени възможности за възпроизвеждане.';
	@override String get advancedTools => 'Диагностика и архивиране';
	@override String get advancedToolsHint => 'Дневници, отстраняване на неизправности, архивиране и нулиране на настройките.';
	@override String get themePreview => 'Визуализация на темата';
	@override String get libraryPreview => 'Визуализация на библиотеката';
	@override String get homePreview => 'Визуализация на дома';
	@override String get homePreviewStyle => 'Стил на прегледа в началния екран';
	@override String get subtitlePreview => 'Преглед на субтитри';
	@override String get subtitleSample => 'Вашите субтитри ще изглеждат така.';
	@override String get previewPlaceholder => 'Вашето произведение на изкуството се появява тук';
	@override String get posterSize => 'Размер на плаката';
	@override String get serverRecommendations => 'Препоръки за дома от вашия сървър';
	@override String get tvLayout => 'Използвайте телевизионно оформление';
	@override String get hardwareDecode => 'Използвайте хардуерно видео декодиране';
	@override String get serverNames => 'Показване на имена на сървъри в началните редове';
	@override String get settingsSaved => 'Промените се запазват автоматично.';
	@override String get morePlayback => 'Разширено възпроизвеждане';
	@override String get screenDisplay => 'Картина и звук';
	@override String get engine => 'Играч двигател';
	@override String get network => 'Поточно предаване и мрежа';
	@override String get performance => 'Изпълнение';
	@override String get simpleAudio => 'Езици и външен вид на субтитрите';
}

// Path: settingsRedesign
class _Translations$settingsRedesign$bg extends Translations$settingsRedesign$en {
	_Translations$settingsRedesign$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get themeEffects => 'Тема и ефекти';
	@override String get libraryLayout => 'Оформление на библиотеката';
	@override String get posterInformation => 'Информация за плаката';
	@override String get libraryBehavior => 'Поведение на библиотеката';
	@override String get appearanceHint => 'Персонализирайте външния вид, оформлението и поведението на Luroka.';
	@override String get livePreview => 'Преглед на живо';
	@override String get previewHint => 'Вижте как ще изглежда вашата библиотека с текущите настройки.';
	@override String get showLiveTv => 'Показване на телевизия на живо';
	@override String get showLiveTvHint => 'Показвайте телевизия на живо в навигацията, когато свързан сървър го поддържа. Това не променя вашия сървър.';
	@override String get aboutTagline => 'Вашите медии. Вашето пространство.';
	@override String get aboutDescription => 'Luroka обединява вашите библиотеки Plex, Jellyfin и Emby в кинематографичен плейър за телефони, телевизори и настолни компютри.';
	@override String get aboutFeatures => 'Разглеждайте библиотеките си, възобновявайте филми и предавания, персонализирайте профили, наслаждавайте се на изтегляния и гледайте заедно. Телевизия на живо се предлага със съвместим сървър.';
	@override String get services => 'Свържете своя свят';
	@override String get updateSource => 'Актуализирайте източника';
	@override String get updateSourceHint => 'HTTPS адрес на вашия канал за издание на Luroka. Вашият дистрибутор може да конфигурира предварително това в приложението.';
	@override String get updateNotConfigured => 'Автоматичните актуализации не са конфигурирани за тази компилация.';
	@override String get downloadInstall => 'Изтеглете и инсталирайте';
	@override String get installUpdate => 'Инсталирайте актуализация';
	@override String get downloading => 'Актуализацията се изтегля...';
	@override String get downloadFailed => 'Актуализацията не можа да бъде изтеглена или проверена. Моля, опитайте отново.';
	@override String get installPermission => 'Разрешете на Luroka да инсталира актуализации в настройките на Android, след което се върнете и изберете Инсталиране на актуализация.';
	@override String get updateReady => 'Изтеглянето е потвърдено. Готов за монтаж.';
	@override String get releaseNotes => 'Бележки по изданието';
	@override String get invalidFeed => 'Въведете валиден адрес за актуализация на HTTPS.';
}

// Path: onboarding
class _Translations$onboarding$bg extends Translations$onboarding$en {
	_Translations$onboarding$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get privateQr => 'Поверителен QR код на Luroka';
	@override String get serverType => 'Тип сървър';
	@override String get signInAndSend => 'Вход и изпращане';
	@override String get connectionSent => 'Връзката е изпратена. Завършете настройката на телевизора.';
	@override String get usePhoneServer => 'Използване на сървър от този телефон';
	@override String get tvSession => 'Въведете паролата си, за да създадете отделна сесия за телевизора.';
	@override String get chooseLibraries => 'Избор на библиотеки';
	@override String get deferAll => 'Ако отложите избора, ще виждате всички достъпни библиотеки, които не са скрити.';
	@override String get deferSelection => 'Ако отложите избора, новите библиотеки няма да се добавят автоматично към запазения избор.';
	@override String get scanHint => 'Сканирайте QR код с Luroka на телефона си.';
	@override String nearbyHint({required Object product}) => 'Потърсете сървъри на ${product} в мрежата си.';
	@override String get manualHint => 'Въведете URL или IP адрес.';
	@override String get displaySound => 'Картина и звук';
	@override String get sideMenu => 'Показване на странично меню';
	@override String progress({required Object step, required Object total}) => 'Стъпка ${step} от ${total}';
	@override String get restoreBackup => 'Възстановяване от архив';
	@override String get method => 'Как искате да се свържете?';
	@override String get nearby => 'Търсене на локален сървър';
	@override String get noNearby => 'Няма открити сървъри наблизо.';
	@override String get removeServer => 'Премахване на сървър';
	@override String get removeTitle => 'Да се премахне ли сървърът?';
	@override String removeMessage({required Object server, required Object profile}) => 'Да се премахне ли ${server} от профила ${profile}? Изтеглените от този сървър файлове на профила също може да бъдат премахнати. Другите профили запазват достъпа си.';
	@override String get newServer => 'Новосвързан';
	@override String get connectStep => '01 · Свързване';
	@override String get connectTitle => 'Добре дошли в Luroka';
	@override String get connectHint => 'Изберете медиен сървър, за да започнете.';
	@override String get serverAddressHint => 'Въведете адреса на вашия сървър или изберете сървър, намерен във вашата мрежа.';
	@override String get serverSignInHint => 'Използвайте потребителското име и паролата на вашия сървър, за да свържете библиотеките си.';
	@override String get serverAddressTitle => 'Адрес на сървъра';
	@override String get serverAccountTitle => 'Вашият сървър акаунт';
	@override String get plexHomeTitle => 'Изберете своя домашен потребител Plex';
	@override String get plexHomeHint => 'Изберете Plex потребител, чиито библиотеки искате да използвате. След това ще настроите вашия Luroka профил.';
	@override String get chooseService => 'Изберете вашата услуга';
	@override String get profileStep => '02 · Вашият профил';
	@override String get profileTitle => 'Създайте своя профил';
	@override String get profileHint => 'Изберете име и аватар за вашия Luroka профил. Вашият свързан акаунт остава същият.';
	@override String get readyStep => '03 · Готови за гледане';
	@override String get readyTitle => 'Още малко ти.';
	@override String get readyHint => 'Обединете вашите услуги или направете място за някой друг. Винаги можете да направите това по-късно.';
	@override String get addService => 'Свържете друга услуга';
	@override String get editProfile => 'Редактирайте вашето име и аватар';
	@override String get connected => 'Свързан и готов';
	@override String get backToProfile => 'Назад към вашия профил';
	@override String get showOtherPlexHome => 'Покажете другите членове на дома на Plex';
	@override String get showOtherPlexHomeHint => 'Изключено по подразбиране. Вашите Luroka профили и Plex домашни членове, които сте използвали, остават видими. Включете, за да изберете някой друг.';
}

// Path: household
class _Translations$household$bg extends Translations$household$en {
	_Translations$household$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Вашето Luroka домакинство';
	@override String get welcome => 'Направете Luroka ваш';
	@override String get welcomeHint => 'Вашият първи акаунт е свързан. Персонализирайте своя профил или добавете някой друг, преди да започнете да гледате.';
	@override String get profiles => 'Профили и домакинство';
	@override String get manageHint => 'Добавяйте хора, променяйте снимки и управлявайте връзките на всеки профил.';
	@override String get addProfile => 'Добавете Luroka профил';
	@override String get addHint => 'Всеки човек може да свърже свой собствен Plex, Emby или Jellyfin вход. За тях се показват само връзките, добавени към техния профил.';
	@override String get sharedHint => 'Повторното използване на връзката на друг профил споделя състоянието на гледане на този потребител на сървъра и напредъка на възпроизвеждането. Изберете отделно влизане за независима хронология на гледане.';
	@override String get personalise => 'Персонализирайте профила';
	@override String get changePicture => 'Промяна на профилна снимка';
	@override String get pictureHint => 'Изберете Luroka аватар или снимка. Това променя картината само на това устройство; вашият сървър акаунт е недокоснат.';
	@override String get serverPicture => 'Използвайте снимка/инициали на сървъра';
	@override String get choosePhoto => 'Изберете снимка';
	@override String get photoHint => 'JPEG, PNG или друго поддържано изображение, до 10 MB. Снимките се преоразмеряват и се съхраняват на това устройство.';
	@override String get pictureSaved => 'Профилната снимка е актуализирана';
	@override String get pictureFailed => 'Не можа да се актуализира профилната снимка. Опитайте поддържано изображение до 10 MB.';
	@override String get saveFailed => 'Настройките на профила не можаха да бъдат запазени. Моля, опитайте отново.';
	@override String get startWatching => 'Започнете да гледате';
	@override String get manageProfiles => 'Управлявайте или превключвайте профили';
	@override String get addLater => 'Можете да добавите още хора по-късно в Настройки → Профили и домакинство.';
	@override String get connectionRequired => 'Добавете връзка със сървъра, за да завършите настройването на този профил.';
	@override String get mountain => 'планина';
	@override String get orbit => 'Изследовател';
	@override String get waves => 'океан';
	@override String get blossom => 'Blossom';
	@override String get lightning => 'Светкавица';
	@override String get moon => 'Луна';
	@override String get avatarGallery => 'Изберете аватар';
	@override String get avatarIllustrationHint => 'Оригинални илюстровани портрети, деца и приятели на животните';
	@override String get avatarPortraitSunrise => 'Портрет на изгрев';
	@override String get avatarPortraitMeadow => 'Ливаден портрет';
	@override String get avatarPortraitBerry => 'Бери портрет';
	@override String get avatarPortraitGolden => 'Златен портрет';
	@override String get avatarPortraitIndigo => 'Индиго портрет';
	@override String get avatarPortraitOcean => 'Океански портрет';
	@override String get avatarKidArtist => 'Малък артист';
	@override String get avatarKidSkater => 'Малък скейтър';
	@override String get avatarCat => 'Любопитна котка';
	@override String get avatarDog => 'Щастливо куче';
	@override String get avatarPanda => 'Панда';
	@override String get avatarOwl => 'Бухал';
	@override String get avatarFox => 'лисица';
	@override String get avatarDinosaur => 'динозавър';
	@override String get avatarRobot => 'робот';
}

// Path: detailComposition
class _Translations$detailComposition$bg extends Translations$detailComposition$en {
	_Translations$detailComposition$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get startOver => 'Започнете отначало';
	@override String get seriesCast => 'Актьорски състав на сериала';
	@override String get streamingQuality => 'Качество на поточно предаване...';
	@override String get trailer => 'Трейлър';
	@override String get manageMedia => 'Управление на медиите...';
	@override String get playbackOptions => 'Опции за възпроизвеждане...';
	@override String get moreActions => 'Още действия';
	@override String get watched => 'Гледах';
	@override String get unwatched => 'Негледан';
	@override String endsAt({required Object time}) => 'Завършва на ${time}';
	@override String get automatic => 'Автоматичен';
	@override String get usePreferences => 'Използвайте вашите предпочитания за възпроизвеждане';
	@override String get mediaInformation => 'Информация за медиите';
	@override String get fullFileInformation => 'Пълна информация за файла';
	@override String get castAndCrew => 'Актьори и екип';
}

// Path: kids
class _Translations$kids$bg extends Translations$kids$en {
	_Translations$kids$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get serverAccount => 'Сървър и акаунт';
	@override String get serverAccountHint => 'Изберете откъде този профил ще гледа филми и сериали.';
	@override String get useCurrentAccount => 'Използване на текущия ми акаунт';
	@override String get currentAccountHint => 'Напредъкът при гледане може да се споделя с вашия профил.';
	@override String get differentAccountHint => 'В следващата стъпка влезте или изберете запазена връзка.';
	@override String get continueToConnection => 'Продължаване към свързване';
	@override String get createProfile => 'Създаване на профил';
	@override String get manageConnections => 'Управление на връзките';
	@override String get approvedOnly => 'Само одобрени заглавия';
	@override String get approvedOnlyHint => 'Отворете филм или сериал и изберете Още → Одобряване за деца. Правилата за възраст и библиотеки остават в сила. Новите заглавия в списъците не се одобряват автоматично.';
	@override String get approvedTitles => 'Одобрени заглавия';
	@override String get approveForKids => 'Одобряване за деца';
	@override String get watchAgain => 'Гледай отново';
	@override String get myFavorites => 'Любими';
	@override String get newEpisodesOfMyShows => 'Нови епизоди на моите сериали';
	@override String get parentList => 'MDBList, избран от родител';
	@override String get parentListHint => 'Изберете списък за детския начален екран. Показват се само заглавията, разрешени за този профил.';
	@override String get allLibrariesHint => 'Новите библиотеки с филми и сериали също ще бъдат включени. Изключете тази опция, за да изберете конкретни библиотеки.';
	@override String get appearanceSection => 'Външен вид';
	@override String get disableParentPin => 'Изключване на родителския PIN';
	@override String get disableParentPinConfirm => 'Да се изключи ли родителският PIN за всички детски профили? Децата ще могат да преминават към незащитени профили и да заобикалят ограниченията за време пред екрана. PIN кодовете на профилите остават в сила.';
	@override String get discardAction => 'Отхвърляне на промените';
	@override String get discardMessage => 'Промените ви не са запазени.';
	@override String get discardTitle => 'Отхвърляне на промените?';
	@override String get editorTitle => 'Настройки на детския профил';
	@override String libraryCount({required Object count}) => 'Избрани библиотеки: ${count}';
	@override String get moreSection => 'Още';
	@override String get pinChoice => 'Използване на родителски PIN';
	@override String get pinChoiceHint => 'Препоръчително. Без родителски PIN децата могат да преминават към незащитени профили и да променят детските настройки. Смяната на профила може да заобиколи ограниченията за време пред екрана.';
	@override String get pinDifference => 'Родителският PIN защитава детските настройки. PIN кодът на профил защитава отделен профил. Дали се изисква родителски PIN при напускане на детския профил се настройва отделно.';
	@override String get pinDisabledWarning => 'Без родителски PIN децата могат да напуснат детския профил и да отворят незащитени профили. Чрез смяна на профила могат да заобиколят ограниченията за време пред екрана. Индивидуалните PIN кодове на профилите остават в сила.';
	@override String get profileSection => 'Профил';
	@override String get timeLimitNoPinHint => 'Сменете профила, за да управлявате времето пред екрана. Без родителски PIN всеки може да премине към незащитен профил.';
	@override String get watchSection => 'Какво могат да гледат';
	@override String get timeLimits => 'Ограничения на времето на екрана';
	@override String get dailyWatchLimit => 'Ежедневно време за гледане';
	@override String get dailyWatchLimitHint => 'Ограничава възпроизвеждането на видео на това устройство всеки ден.';
	@override String get noTimeLimit => 'Без ограничение';
	@override String minutesLimit({required Object minutes}) => '${minutes} минути';
	@override String get bedtime => 'Време за лягане';
	@override String get bedtimeHint => 'За използване на този профил през тези часове е необходим родителски PIN код.';
	@override String get bedtimeStart => 'Времето за лягане започва';
	@override String get bedtimeEnd => 'Времето за лягане свършва';
	@override String get timeLimitReached => 'Времето за гледане изтече за днес';
	@override String get bedtimeReached => 'Време е за лягане';
	@override String get timeLimitParentHint => 'Помолете родител да въведе своя PIN, за да продължи за тази сесия.';
	@override String get parentUnlock => 'Родителско отключване';
	@override String get backupProfile => 'Архивирайте профила на децата';
	@override String get backupExplain => 'Архивирайте запазеното име, характер, ограничения, външен вид и локални изключения за гледане на този профил. ПИН кодовете на родителите, влизанията в сървъра, изтеглянията и прогресът на възпроизвеждане на сървъра не са включени.';
	@override String get saveBackupFile => 'Запазете архивния файл';
	@override String get copyBackup => 'Копирайте резервния текст';
	@override String backupSaved({required Object path}) => 'Архивирането на детския профил е запазено в ${path}';
	@override String get backupCopied => 'Резервното копие на детския профил е копирано';
	@override String get backupFailed => 'Архивирането на детския профил не можа да бъде запазено. Моля, опитайте отново.';
	@override String get restoreProfile => 'Възстановете детския профил';
	@override String get chooseBackupFile => 'Изберете архивен файл';
	@override String get pasteBackup => 'Поставете резервен текст';
	@override String get backupText => 'Архивиране на детски профили в JSON';
	@override String get pasteFromClipboard => 'Поставяне от клипборда';
	@override String get restoreReview => 'Прегледайте тези възстановени настройки, след което Запазете, за да създадете нов детски профил, като използвате текущите си сървърни връзки. Съществуващите профили не се презаписват. Избраните библиотеки и изключенията за преглед съответстват само на едни и същи идентификатори на сървър/библиотека.';
	@override String get restoreInvalid => 'Това не е валидно резервно копие на поддържан детски профил. Изберете JSON резервно копие на Luroka детски профил.';
	@override String get deleteProfile => 'Изтриване на детски профил';
	@override String deleteExplain({required Object name}) => 'Изтриване на ${name} от Luroka? Техните локални настройки, изтегляния и изключения за гледане ще бъдат премахнати. Вашият акаунт в сървъра и хронологията от страна на сървъра ще останат. Първо създайте резервно копие, ако искате да възстановите профила по-късно.';
	@override String get profileDeleted => 'Детският профил е изтрит';
	@override String get allowedLibraries => 'Разрешени библиотеки';
	@override String get unavailableLibrary => 'Предишно избрана библиотека (в момента не е налична)';
	@override String get allLibraries => 'Разрешаване на всички свързани филмови и телевизионни библиотеки';
	@override String get librariesExplain => 'Изключете това, за да изберете конкретни библиотеки. Правилата за възраст и анимация все още се прилагат в избраните библиотеки. Нови библиотеки не се добавят автоматично при използване на селекция.';
	@override String get librariesUnavailable => 'Не се зареждат филмови или телевизионни библиотеки. Свържете се със сървъра и отворете Libraries, след което се върнете тук, за да изберете.';
	@override String get noLibrariesSelected => 'Няма избрани библиотеки: това дете няма да вижда никакви заглавия.';
	@override String get animationOnly => 'Само анимация';
	@override String get animationExplain => 'Показвайте само заглавия, маркирани с жанр анимация на вашия сървър. Това не замества възрастовата граница: анимацията може да бъде предназначена и за възрастни. Липсващите метаданни за жанра са скрити.';
	@override String get allowUnrated => 'Разрешете заглавия без възрастова оценка';
	@override String get unratedExplain => 'Изключено по подразбиране. Когато е активирано, може да се появят липсващи или неоценени класификации, ако библиотеката и правилата за анимация ги позволяват. Тяхната годност не може да се провери по възраст. Известните оценки над възрастовата граница и неразпознатите класификации остават скрити.';
	@override String get whoIsWatching => 'Кой гледа?';
	@override String get chooseAdventure => 'Един малък свят на големи приключения.';
	@override String get chooseProfile => 'Изберете вашето пространство. Направете го филмова вечер.';
	@override String welcome({required Object name}) => 'Здравей, ${name}!';
	@override String welcomeOlder({required Object name}) => 'Вашата следваща страхотна история, ${name}.';
	@override String get homeSubtitle => 'Големи приключения. Малки открития. Всичко за вас.';
	@override String get homeSubtitleOlder => 'Намерете нов фаворит. Продължете откъдето сте спрели.';
	@override String get featured => 'Днешното голямо приключение';
	@override String get featuredOlder => 'В светлината на прожекторите';
	@override String get moreInfo => 'Повече информация';
	@override String get movies => 'Филми';
	@override String get shows => 'ТВ сериали';
	@override String get profiles => 'Профили';
	@override String get adultBadge => 'Възрастни';
	@override String get avatar => 'Изберете своя герой';
	@override String get avatarExplorer => 'Космически изследовател';
	@override String get avatarFox => 'лисица';
	@override String get avatarDinosaur => 'динозавър';
	@override String get avatarRobot => 'робот';
	@override String get avatarChildArtist => 'Малък артист';
	@override String get avatarChildSkater => 'Малък скейтър';
	@override String get avatarSunrisePerson => 'Портрет на изгрев';
	@override String get avatarOceanPerson => 'Океански портрет';
	@override String get avatarCat => 'Любопитна котка';
	@override String get avatarDog => 'Щастливо куче';
	@override String get avatarPanda => 'Панда';
	@override String get avatarOwl => 'Бухал';
	@override String get avatarBear => 'мечка';
	@override String get continueAdventure => 'Продължете с приключението';
	@override String get freshStories => 'Нови истории за откриване';
	@override String get yourMovies => 'Любими филми';
	@override String get yourShows => 'Още един епизод';
	@override String get emptyHint => 'Новите приключения ще се появят тук, когато вашият сървър има заглавия с разрешена възрастова класификация.';
	@override String get title => 'Luroka за деца';
	@override String get addProfile => 'Добавяне на детски профил';
	@override String get parentalControls => 'Родителски контрол';
	@override String get parentPin => 'Родителски PIN';
	@override String get setParentPin => 'Задайте родителски PIN';
	@override String get changeParentPin => 'Променете родителския PIN';
	@override String get pinExplain => 'Този PIN защитава профилите за възрастни и родителския контрол на това устройство.';
	@override String get name => 'Име на детето';
	@override String get ageGroup => 'Позволена възрастова класификация';
	@override String get allAges => 'Всички възрасти · G, TV-Y, TV-G, U';
	@override String get age7 => 'До 7 · също PG, TV-PG, TV-Y7';
	@override String get age12 => 'До 12 · също 12 и 12А';
	@override String get age16 => 'До 16 · също PG-13, TV-14, 15 и 16';
	@override String get ratingExplain => 'Заглавията над възрастовата граница и неразпознатите класификации са скрити. Заглавия без оценка са скрити, освен ако не ги разрешите по-долу. Епизодите без класификация могат да наследят одобрена серийна класификация. Оценките зависят от метаданните на вашия сървър.';
	@override String get theme => 'Детски външен вид';
	@override String get themeExplain => 'Използвайте цветна тема, когато този профил е активен.';
	@override String get sharedLogin => 'Използва вашето съществуващо влизане в сървъра. Напредъкът на Plex/Emby и състоянието на гледане остават споделени. Ограниченията и детските профили се съхраняват на това устройство.';
	@override String get hideWatched => 'Скриване на гледането от деца от моята Продължете да гледате';
	@override String get hideExplain => 'Скриване на филми и цели серии, пускани от детски профили на това устройство. Това не ги премахва от вашата библиотека или променя хронологията на сървъра.';
	@override String get clearHistory => 'Нулиране на изключенията за гледане на деца';
	@override String get historyReset => 'Нулиране на изключенията за гледане на деца';
	@override String get blocked => 'Това заглавие не е налично в този детски профил.';
	@override String get switchProfile => 'Превключване на профил';
	@override String get manageFromAdult => 'Превключете към профил за възрастни, за да управлявате настройките.';
	@override String get noConnections => 'Свържете сървър към вашия профил за възрастни, преди да добавите профил за деца.';
	@override String get created => 'Създаден детски профил';
	@override String get updated => 'Детският профил е актуализиран';
	@override String get saveFailed => 'Родителският контрол не можа да бъде запазен. Моля, опитайте отново.';
	@override String get kidsBadge => 'деца';
}

// Path: lurokaDiscovery
class _Translations$lurokaDiscovery$bg extends Translations$lurokaDiscovery$en {
	_Translations$lurokaDiscovery$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get setupIntro => 'Откриването работи без акаунт. Свържете TMDb за седмичните тенденции.';
	@override String get enterKeyManually => 'Въведете ключа ръчно';
	@override String get keyHelp => 'Използвайте API ключ или токен за четене от themoviedb.org/settings/api. Той се запазва на това устройство.';
	@override String get title => 'Открий';
	@override String get chooseLibraryHint => 'Изберете библиотека, която да изследвате';
	@override String get chooseCopyHint => 'Предлага се в множество библиотеки. Изберете предпочитаното от вас копие.';
	@override String get weeklyMovies => 'Набиращи популярност филми тази седмица · TMDb';
	@override String get weeklyShows => 'Набиращи популярност предавания тази седмица · TMDb';
	@override String get weeklyLibrary => 'Набиращи популярност тази седмица · Във вашата библиотека';
	@override String get popularLibrary => 'Популярно сега · Във вашата библиотека · Cinemeta';
	@override String get publicFeedError => 'Откриването на Cinemeta не е налично. Моля, опитайте отново.';
	@override String get oscars => 'Оскар · Победители за най-добър филм';
	@override String get imdb100 => 'IMDb Топ 100 филма · моментна снимка от септември 2026 г.';
	@override String get imdbTv100 => 'IMDb Топ 100 предавания · Моментна снимка от септември 2026 г.';
	@override String get emmyComedy => 'Еми · Победители в комедиен сериал · 1971–2026';
	@override String get emmys => 'Еми · Победители в драматичен сериал · 1966–2026';
	@override String get bafta => 'BAFTA · Победители за най-добър филм';
	@override String get cannes => 'Кан · Носители на Златна палма';
	@override String get awardsNote => 'Колекциите от награди включват история на Оскар за най-добър филм, победители в драма/комедия на Еми и разширени селекции на BAFTA/Кан. Повтарящите се печеливши заглавия се появяват веднъж. Членството използва истории на награди и факти от Wikidata. IMDb Списъците с топ 100 филми/шоу запазват моментни снимки на класацията от септември 2026 г. от mmdju/imdb-top250-api. Появяват се само съвпадения във вашите видими онлайн библиотеки; размерът на колекцията зависи от наличността на библиотеката.';
	@override String get attribution => 'Публичните списъци с популярност, метаданните и IMDb рейтингите се предоставят от Cinemeta; неговите популярни списъци не са седмични класации за гледане. Този продукт използва TMDB API, но не е одобрен или сертифициран от TMDB. Опционалните TMDb седмични тенденции отразяват TMDb интереса, а не цифрите за гледане. Резултатите запазват своите етикети на източника.';
	@override String get tmdbSettings => 'Източници на открития';
	@override String get setupDescription => 'Cinemeta discovery работи незабавно без акаунт: популярни филми и предавания, IMDb оценки и носители на награди. По желание свържете TMDb за седмични тенденции, като използвате API ключ или API Read Access Token от themoviedb.org/settings/api. Вашите идентификационни данни се съхраняват на това устройство.';
	@override String get apiKey => 'TMDb API ключ / Четене на токен за достъп';
	@override String get connect => 'Свържете TMDb';
	@override String get connecting => 'Свързване...';
	@override String get connected => 'TMDb свързан · Седмичните тенденции и наградите са активирани';
	@override String get builtInKeyNote => 'Работи с вградения споделен TMDb ключ на Luroka. Добавете свой собствен безплатен ключ по-долу за специални ограничения на скоростта и пълен контрол.';
	@override String get disconnect => 'Изключете TMDb';
	@override String get invalidKey => 'Не можа да се потвърди TMDb. Проверете вашите идентификационни данни и интернет връзка.';
	@override String get feedError => 'Откриването на TMDb не е налично. Моля, опитайте отново.';
	@override String get allTitles => 'Всички заглавия';
	@override String get available => 'Във вашата библиотека';
	@override String get checking => 'Проверяват се вашите библиотеки...';
	@override String get availabilityUnknown => 'Някои библиотеки не можаха да бъдат проверени. Опитайте с освежаване.';
	@override String get noAvailable => 'Няма намерени съвпадащи заглавия в проверените библиотеки.';
	@override String get sourceInfo => 'Седмични тенденции и избрани победители · TMDb';
	@override String get configure => 'Настройки за откриване';
	@override String get filterOwned => 'В моите библиотеки';
	@override String get statusRetry => 'Неуспешна проверка на Seerr · Опитайте отново';
}

// Path: app
class _Translations$app$bg extends Translations$app$en {
	_Translations$app$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Luroka';
}

// Path: appIcon
class _Translations$appIcon$bg extends Translations$appIcon$en {
	_Translations$appIcon$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Икона на приложението';
	@override String get defaultIcon => 'По подразбиране';
	@override String get current => 'Текуща икона';
	@override String get locked => 'Привилегия за поддръжник';
	@override String get lockedHint => 'Алтернативните икони са предимство на Поддръжниците.';
	@override String get changeFailed => 'Иконата на приложението не можа да се промени';
	@override String get launcherHint => 'Новата икона се появява на вашия начален екран, след като напуснете Luroka.';
	@override String get tvLauncherHint => 'Новият банер се появява, след като напуснете Luroka. Android TV може да продължи да показва стария, докато телевизорът се рестартира.';
	@override late final _Translations$appIcon$names$bg names = _Translations$appIcon$names$bg._(_root);
}

// Path: auth
class _Translations$auth$bg extends Translations$auth$en {
	_Translations$auth$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get plexQrSignIn => 'Вход в Plex с QR код';
	@override String get setUpWithPhone => 'Настройване с телефон';
	@override String get loadingRestoredData => 'Зареждане на възстановените профили и връзки…';
	@override String get loadingRestoredDataFailed => 'Възстановените данни не можаха да се заредят. Опитайте отново или отворете Luroka отново.';
	@override String get connectTv => 'Свързване на телевизор';
	@override String get restoreEncryptedBackup => 'Възстановяване на шифровано копие';
	@override String get restoreCloudBackup => 'Възстановяване на облачно копие';
	@override String get saveEncryptedBackup => 'Запазване на шифровано копие';
	@override String get backupSaved => 'Копието е запазено';
	@override String get createEncryptedBackup => 'Създаване на шифровано копие';
	@override String get confirmBackupPassword => 'Потвърдете паролата';
	@override String get enterBackupPassword => 'Въведете парола.';
	@override String get confirmBackupPasswordError => 'Въведете парола и я потвърдете.';
	@override String get restoreBackupAction => 'Възстановяване';
	@override String get backupCreateInstructions => 'Включва профили, данни за вход в сървъри и локални данни за гледане. Пазете паролата; тя е необходима за възстановяване.';
	@override String get backupRestoreInstructions => 'Въведете паролата или облачния код за възстановяване, използван при създаването на копието. Възстановяването изисква празна база данни с профили.';
	@override String get backupCreateFailed => 'Шифрованото копие не можа да бъде създадено.';
	@override String get backupRestoreFailed => 'Копието не можа да бъде възстановено. Проверете паролата и използвайте празна инсталация.';
	@override String get recoveryCodeStep => 'Стъпка 2 от 3: Запазете кода за възстановяване';
	@override String get backupNotUploaded => 'Все още не е качено. Завършете стъпка 3 и изчакайте потвърждение, че облачното копие е създадено, преди да го възстановите.';
	@override String get recoveryCodeSavedContinue => 'Запазих кода — продължи';
	@override String get recoveryCodeSaveFile => 'Запазване на кода във файл';
	@override String get recoveryCodeShowQr => 'Покажи QR кода';
	@override String get recoveryCodeHideQr => 'Скрий QR кода';
	@override String get recoveryCopied => 'Кодът за възстановяване е копиран. Запазете го на защитено място.';
	@override String get recoveryCopyFailed => 'Кодът за възстановяване не можа да бъде копиран.';
	@override String get recoverySaveDialog => 'Запазете кода за възстановяване на защитено място';
	@override String get recoverySaved => 'Кодът за възстановяване е запазен. Пазете файла на защитено място.';
	@override String get recoverySaveFailed => 'Кодът за възстановяване не можа да бъде запазен. Опитайте да го копирате.';
	@override String get cloudRestoreApplyFailed => 'Копието е изтеглено, но не можа да бъде възстановено на това устройство. Опитайте отново или се свържете с поддръжката.';
	@override String get cloudBackupNotFound => 'Не е намерено облачно копие за този код. На първоначалното устройство завършете стъпка 3 и изчакайте потвърждение за създаване на копието. Проверете дали използвате запазения за него код; копието може да е изтекло или изтрито.';
	@override String get cloudBackupConnectionFailed => 'Няма връзка с услугата за копия. Проверете интернет връзката и опитайте отново.';
	@override String get cloudBackupInvalidFormat => 'Кодът за възстановяване или форматът на копието не може да бъде прочетен. Проверете целия код и опитайте отново.';
	@override String get cloudClockError => 'Срокът не съответства на часовника на устройството. Проверете автоматичните дата и час и опитайте отново.';
	@override String get cloudServiceResponseError => 'Услугата за архивиране върна невалиден отговор. Опитайте по-късно.';
	@override String get cloudCodeInvalid => 'Кодът за възстановяване е непълен или невалиден. Въведете целия код, включително lrb1-.';
	@override String get cloudContentsInvalid => 'Архивът е намерен, но тази версия на Luroka не може да го прочете.';
	@override String get recoveryQrPhoto => 'Изберете снимка на QR кода на архива';
	@override String get recoverySent => 'Кодът е изпратен. Прегледайте архива на телевизора.';
	@override String get recoveryUseBrowser => 'Възстановяване в този браузър';
	@override String get cloudReview => 'Преглед на архива';
	@override String get cloudIncludesConnections => 'Включва запазени връзки.';
	@override String get cloudEmptyTitle => 'Възстановяване на празна инсталация';
	@override String get cloudEmptyBody => 'Облачните архиви не могат да се обединят със съществуващи профили или връзки. На празна инсталация изберете възстановяване на облачен архив от началния екран и въведете кода за възстановяване.';
	@override String get cloudServiceBusy => 'Услугата за архивиране е заета. Изчакайте и опитайте отново.';
	@override String get cloudStepChoose => 'Стъпка 1 от 3: Изберете профили';
	@override String get cloudStepUpload => 'Стъпка 3 от 3: Качете архива';
	@override String get cloudUploadUncertainTitle => 'Неизвестно състояние на качването';
	@override String get cloudUploadUncertain => 'Качването не можа да бъде потвърдено, но може да е завършило. Запазете кода за възстановяване и опитайте отново от този екран, за да проверите същия архив.';
	@override String get cloudUploadFailedTitle => 'Архивът не е качен';
	@override String get cloudUploadFailed => 'Архивът не е качен. Проверете избора и опитайте отново.';
	@override String get cloudBackupOpenFailed => 'Копието не може да бъде отворено. Проверете кода за възстановяване и опитайте отново.';
	@override String get cloudBackupSelectProfiles => 'Изберете профилите за включване. Копието се шифрова преди качване и е достъпно 90 дни.';
	@override String get cloudBackupIncludeLogins => 'Включване на запазените данни за вход в сървъри и интеграции';
	@override String get cloudBackupLoginsWarning => 'Включва свързаните Plex акаунти и други запазени данни за вход за повторно свързване. Всеки с кода за възстановяване може да успее да ги използва.';
	@override String get cloudBackupNoLogins => 'Без запазени данни за вход ще трябва да свържете сървърите отново след възстановяване.';
	@override String get pairingHttpPhoneTitle => 'Да се използва ли HTTP за този сървър?';
	@override String get pairingHttpPhoneWarning => 'Данните за вход в сървъра и медийният трафик няма да бъдат шифровани. Хората в мрежата може да ги прочетат. Препоръчва се HTTPS. Прехвърлянето чрез Luroka остава шифровано.';
	@override String get pairingHttpTvTitle => 'Да се използва ли нешифрован сървър?';
	@override String get pairingHttpTvWarning => 'Телефонът ви избра HTTP. Хората в тази мрежа може да прочетат токена за достъп на телевизора и медийния трафик. Използвайте само доверена мрежа. Препоръчва се HTTPS.';
	@override String get pairingUseHttp => 'Използване на HTTP';
	@override String get pairingTvTitle => 'Свържете Jellyfin или Emby с телефона си';
	@override String pairingIntegrationTitle({required Object name}) => 'Настройте ${name} с телефона си';
	@override String pairingScanIntegration({required Object section, required Object scan}) => 'На телефона отворете настройките на Luroka → ${section} → ${scan}. Кодът изтича след пет минути.';
	@override String get pairingPhoneIntro => 'Настройте медиен сървър или интеграция, без да пишете с дистанционното. Сканирайте кода на телевизора и сравнете числата.';
	@override String get pairingIntegrationHint => 'Настройките са шифровани за телевизора ви. Прегледайте ги и завършете настройката там.';
	@override String get pairingFinishOnTv => 'Връзката е изпратена. Завършете настройката на телевизора.';
	@override String get pairingUsernameOrEmail => 'Потребителско име или имейл';
	@override String get pairingSeerrOptional => 'Оставете двете полета за вход празни, за да изпратите само URL адреса.';
	@override String get pairingIntegrationInvalid => 'Проверете полетата и опитайте отново.';
	@override String get pairingSeerrHttpWarning => 'Телевизорът ще изпрати паролата ви за Seerr по нешифрована връзка. Продължете само в мрежа, на която имате доверие.';
	@override String get pairingScanInvitation => 'Сканирайте с телефона си. Поканата изтича след пет минути.';
	@override String get pairingWaitForPhone => 'Изчакване на връзка с телефона…';
	@override String get pairingComparePhone => 'Сравнете този код с кода на телефона:';
	@override String get pairingConfirmOnPhone => 'Ако кодовете съвпадат, потвърдете на телефона.';
	@override String get pairingAdultOnly => 'Сдвояването е достъпно само от профил на възрастен.';
	@override String get pairingProfileChanged => 'Достъпът до профила се промени. Сдвояването е отменено.';
	@override String get pairingServiceUnavailable => 'Услугата за сдвояване не е достъпна. Опитайте отново или въведете сървъра ръчно.';
	@override String get pairingExpired => 'Сдвояването изтече или беше прекъснато. Започнете отново.';
	@override String get pairingVerifyFailed => 'Сървърът и акаунтът не можаха да бъдат проверени. Започнете сдвояването отново.';
	@override String get pairingScanOrPaste => 'Сканирайте кода на телевизора или поставете поканата.';
	@override String get pairingScanTv => 'Сканиране на кода на телевизора';
	@override String get pairingTvInvitation => 'Покана за телевизор';
	@override String pairingCheckTvCode({required Object code}) => 'Проверете дали телевизорът показва същия код: ${code}';
	@override String get pairingCodesMatch => 'Кодовете съвпадат';
	@override String get recoveryCodeLabel => 'Код за възстановяване';
	@override String get recoveryCodeScan => 'Сканиране на кода за възстановяване';
	@override String get pairingRecoveryInstructions => 'Сканирайте или поставете запазения код за възстановяване. Той ще бъде шифрован за телевизора.';
	@override String get pairingSendTv => 'Изпращане към телевизора';
	@override String get pairingServerLoginHint => 'Влезте в сървъра си. Паролата се изпраща на сървъра, а не на Luroka.';
	@override String get recoveryCodeWarning => 'Този код е необходим, за да възстановите или изтриете копието. Всеки, който го притежава, може да получи достъп до копието. Ако го загубите, Luroka не може да го възстанови.';
	@override String get recoveryCodePrivateFile => 'Копирайте или запазвайте кода само на защитено място. Запазеният файл с кода не е шифрован.';
	@override String get recoveryCodePhoneInstructions => 'Запазете кода на защитено място. За да възстановите на телефона, отворете възстановяването на облачно копие в Luroka и изберете сканиране на кода.';
	@override String get signInWithPlex => 'Вход с Plex';
	@override String get showQRCode => 'Покажи QR код';
	@override String get authenticate => 'Удостовери се';
	@override String get authenticationTimeout => 'Времето за удостоверяване изтече. Моля, опитайте отново.';
	@override String get scanQRToSignIn => 'Сканирайте този QR код, за да влезете';
	@override String get waitingForAuth => 'Изчакване на удостоверяване...\nВлезте от браузъра си.';
	@override String get useBrowser => 'Използвай браузър';
	@override String get or => 'или';
	@override String connectToMediaBrowser({required Object product}) => 'Свържи се с ${product}';
	@override String get quickConnect => 'Quick Connect';
	@override String get useQuickConnect => 'Използвай Quick Connect';
	@override String get quickConnectInstructions => 'Отворете Quick Connect в Jellyfin и въведете този код.';
	@override String get quickConnectWaiting => 'Изчакване на одобрение…';
	@override String get quickConnectCancel => 'Отказ';
	@override String get quickConnectExpired => 'Quick Connect изтече. Опитайте отново.';
	@override String get localDataRecoveryRequired => 'Luroka не успя безопасно да възстанови локалните данни за вход и несинхронизираните данни за възпроизвеждане. Моля, влезте отново.';
	@override String get pinCheckRejected => 'Проверката на PIN кода на Plex беше отхвърлена';
}

// Path: common
class _Translations$common$bg extends Translations$common$en {
	_Translations$common$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Отказ';
	@override String get save => 'Запази';
	@override String get close => 'Затвори';
	@override String get clear => 'Изчисти';
	@override String get reset => 'Нулирай';
	@override String get later => 'По-късно';
	@override String get submit => 'Изпрати';
	@override String get confirm => 'Потвърди';
	@override String get retry => 'Опитай отново';
	@override String get logout => 'Изход';
	@override String get unknown => 'Неизвестно';
	@override String get refresh => 'Опресни';
	@override String get yes => 'Да';
	@override String get no => 'Не';
	@override String get delete => 'Изтрий';
	@override String get edit => 'Редактирай';
	@override String get shuffle => 'Разбъркай';
	@override String get addTo => 'Добави към...';
	@override String get createNew => 'Създай нов';
	@override String get connect => 'Свържи';
	@override String get disconnect => 'Прекъсни връзката';
	@override String get play => 'Пусни';
	@override String get pause => 'Пауза';
	@override String get resume => 'Продължи';
	@override String get error => 'Грешка';
	@override String get search => 'Търсене';
	@override String get home => 'Начало';
	@override String get back => 'Назад';
	@override String get settings => 'Настройки';
	@override String get mute => 'Заглуши';
	@override String get ok => 'OK';
	@override String get off => 'Изкл.';
	@override String get options => 'Опции';
	@override String seasonNumber({required Object number}) => 'Сезон ${number}';
	@override String episodeNumberTitle({required Object number, required Object title}) => 'Епизод ${number} - ${title}';
	@override String chapterNumber({required Object number}) => 'Глава ${number}';
	@override String get reconnect => 'Свържи отново';
	@override String get viewAll => 'Виж всички';
	@override String get serversUnreachable => 'Сървърите са недостъпни';
	@override String get loading => 'Зареждане...';
	@override String get fullscreen => 'На цял екран';
	@override String get exitFullscreen => 'Изход от цял екран';
	@override late final _Translations$common$ratingSource$bg ratingSource = _Translations$common$ratingSource$bg._(_root);
	@override String get notAvailable => 'Н/Д';
	@override String get url => 'URL';
	@override String get letterKeys => 'АБВ';
	@override late final _Translations$common$mediaKind$bg mediaKind = _Translations$common$mediaKind$bg._(_root);
	@override String get stay => 'остани';
	@override String get exitApp => 'Изход';
	@override String get exitAppBody => 'Сигурни ли сте, че искате да излезете от Luroka?';
}

// Path: tvHints
class _Translations$tvHints$bg extends Translations$tvHints$en {
	_Translations$tvHints$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get select => 'Изберете';
	@override String get browse => 'Прегледайте';
	@override String get back => 'Назад';
}

// Path: screens
class _Translations$screens$bg extends Translations$screens$en {
	_Translations$screens$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get licenses => 'Лицензи';
	@override String get switchProfile => 'Смяна на профил';
	@override String get subtitleStyling => 'Стил на субтитрите';
	@override String get mpvConfig => 'mpv.conf';
	@override String get logs => 'Логове';
}

// Path: mediaExtras
class _Translations$mediaExtras$bg extends Translations$mediaExtras$en {
	_Translations$mediaExtras$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get trailers => 'Трейлъри';
	@override String get featurettes => 'Художествени филми';
	@override String get interviews => 'Интервюта';
	@override String get deletedScenes => 'Изтрити сцени';
	@override String get behindTheScenes => 'Зад кулисите';
	@override String get scenesAndClips => 'Сцени и клипове';
	@override String get other => 'Други екстри';
}

// Path: update
class _Translations$update$bg extends Translations$update$en {
	_Translations$update$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get available => 'Налична е актуализация';
	@override String versionAvailable({required Object version}) => 'Налична е версия ${version}';
	@override String currentVersion({required Object version}) => 'Текуща: ${version}';
	@override String get skipVersion => 'Пропусни тази версия';
	@override String get viewRelease => 'Виж версията';
	@override String get latestVersion => 'Използвате най-новата версия';
	@override String get checkFailed => 'Неуспешна проверка за актуализации';
}

// Path: supporter
class _Translations$supporter$bg extends Translations$supporter$en {
	_Translations$supporter$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Поддръжник на Luroka';
	@override String get intro => 'Еднократна покупка, която поддържа разработката на Luroka и отключва козметични екстри:';
	@override String get presetThemes => 'Предварително зададени теми';
	@override String get presetThemesDescription => 'Жара, ледник, гора, слива и хартия';
	@override String get customTheme => 'Персонализирана тема';
	@override String get customThemeDescription => 'Изберете всеки цвят сами';
	@override String get appIcons => 'Икони на приложения';
	@override String get appIconsDescription => 'Изберете алтернативна икона Luroka';
	@override String buy({required Object price}) => 'Купете за ${price}';
	@override String get loadingPrice => 'Цената се зарежда...';
	@override String get restore => 'Възстановяване на покупките';
	@override String get pending => 'Вашата покупка чака плащане или одобрение. Екстрите се отключват веднага щом магазинът ги завърши.';
	@override String get thankYouTitle => 'Благодарим ви, че подкрепяте Luroka';
	@override String get thankYouBody => 'Вашите Supporter екстри са отключени.';
	@override String get tileSubtitle => 'Отключете теми и икони на приложения с еднократна покупка';
	@override String get tileSubtitleThemesOnly => 'Отключете теми с еднократна покупка';
	@override String get tileUnlocked => 'Благодаря ви за подкрепата';
	@override late final _Translations$supporter$errors$bg errors = _Translations$supporter$errors$bg._(_root);
}

// Path: settings
class _Translations$settings$bg extends Translations$settings$en {
	_Translations$settings$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Настройки';
	@override String get supportDeveloper => 'Подкрепи Luroka';
	@override String get supportDeveloperDescription => 'Дарение чрез Liberapay за финансиране на разработката';
	@override String get language => 'Език';
	@override String get theme => 'Тема';
	@override String get appearance => 'Изглед';
	@override String get videoPlayback => 'Възпроизвеждане на видео';
	@override String get videoPlaybackDescription => 'Настройване на поведението при възпроизвеждане';
	@override String get advanced => 'Разширени';
	@override String get episodePosterMode => 'Стил на постера за епизод';
	@override String get seriesPoster => 'Постер на сериала';
	@override String get seasonPoster => 'Постер на сезона';
	@override String get episodeThumbnail => 'Миниатюра';
	@override String get homeHeroSize => 'Размер на въртележката';
	@override String get homeHeroSizeSmall => 'малък';
	@override String get homeHeroSizeMedium => 'Среден';
	@override String get homeHeroSizeLarge => 'Голям';
	@override String get secondsLabel => 'Секунди';
	@override String get minutesLabel => 'Минути';
	@override String get secondsShort => 'сек.';
	@override String get minutesShort => 'мин.';
	@override String durationHint({required Object min, required Object max}) => 'Въведете продължителност (${min}–${max})';
	@override String get systemTheme => 'Системна';
	@override String get lightTheme => 'Скреж';
	@override String get darkTheme => 'Графит';
	@override String get oledTheme => 'OLED';
	@override String get libraryDensity => 'Плътност на библиотеката';
	@override String get desktopTextSize => 'Text size';
	@override String get displayScale => 'Мащаб на дисплея';
	@override String get compact => 'Компактна';
	@override String get comfortable => 'Удобна';
	@override String get gridSpacing => 'Разстояние на мрежата';
	@override String get gridSpacingTight => 'Плътно';
	@override String get gridSpacingNormal => 'Нормално';
	@override String get gridSpacingSpacious => 'Просторно';
	@override String get tvCornerSpotlightBackdrop => 'Фон с акцент в ъгъла';
	@override String get tvCornerSpotlightBackdropDescription => 'Показвай акцентното изображение в горния десен ъгъл, вместо на целия екран';
	@override String get viewMode => 'Режим на изглед';
	@override String get gridView => 'Мрежа';
	@override String get listView => 'Списък';
	@override String get continueWatchingAction => 'Действие за продължаване на гледането';
	@override String get continueWatchingPlay => 'Пусни';
	@override String get continueWatchingDetails => 'Отвори подробности';
	@override String get episodeAction => 'Действие за епизод';
	@override String get episodePlay => 'Пусни';
	@override String get episodeDetails => 'Отвори подробности';
	@override String get useGlobalHubs => 'Използвай начално оформление';
	@override String get useGlobalHubsDescription => 'Показвай обединени начални хъбове. В противен случай използвай препоръките на библиотеката.';
	@override String get showServerNameOnHubs => 'Показвай името на сървъра в хъбовете';
	@override String get showServerNameOnHubsDescription => 'Винаги показвай имената на сървърите в заглавията на хъбовете.';
	@override String get groupLibrariesByServer => 'Групирай библиотеките по сървър';
	@override String get groupLibrariesByServerDescription => 'Групирай библиотеките в страничната лента под всеки медиен сървър.';
	@override String get alwaysKeepSidebarOpen => 'Винаги дръж страничната лента отворена';
	@override String get alwaysKeepSidebarOpenDescription => 'Страничната лента остава разгъната и зоната със съдържание се наглася да пасне';
	@override String get showUnwatchedCount => 'Показвай броя негледани';
	@override String get showUnwatchedCountDescription => 'Показвай броя негледани епизоди при сериали и сезони';
	@override String get showWatchedIndicators => 'Показвай индикатори за гледано';
	@override String get showWatchedIndicatorsDescription => 'Показвай отметка върху гледани филми, сериали и епизоди';
	@override String get showEpisodeNumberOnCards => 'Показвай номера на епизода върху картите';
	@override String get showEpisodeNumberOnCardsDescription => 'Показвай сезон и номер на епизод върху картите на епизодите';
	@override String get showSeasonPostersOnTabs => 'Показвай постери на сезоните в табовете';
	@override String get showSeasonPostersOnTabsDescription => 'Показвай постера на всеки сезон над неговия таб';
	@override String get tvFullCardLayout => 'Пълни телевизионни карти';
	@override String get tvFullCardLayoutDescription => 'Използвай телевизионни карти само с изображения и насложени имена на актьорите';
	@override String get focusGlow => 'Сияние при фокус';
	@override String get focusGlowDescription => 'Показвай меко сияние около фокусираната карта';
	@override String get visualEffects => 'Визуални ефекти';
	@override String get visualEffectsAuto => 'Автоматично';
	@override String get visualEffectsAutoDescription => 'Автоматично намалявай ефектите на по-слаби устройства';
	@override String get visualEffectsFull => 'Всички';
	@override String get visualEffectsReduced => 'Намалени';
	@override String get visualEffectsReducedDescription => 'По-малко анимации и изображения с по-ниска резолюция';
	@override String get hideSpoilers => 'Скривай спойлери за негледани епизоди';
	@override String get hideSpoilersDescription => 'Замазвай миниатюри и описания за негледани епизоди';
	@override String get playerBackend => 'Система за възпроизвеждане';
	@override String get playerBackendDescription => 'mpv възпроизвежда повече формати и позволява повече функции — препоръчително. ExoPlayer помага, ако възпроизвеждането е неуспешно или заеква на това устройство.';
	@override String get exoPlayer => 'ExoPlayer';
	@override String get mpv => 'mpv';
	@override String get hardwareDecoding => 'Хардуерно декодиране';
	@override String get hardwareDecodingDescription => 'Използвай хардуерно ускорение, когато е налично';
	@override String get playbackBuffer => 'Буфер за възпроизвеждане';
	@override String get playbackBufferAuto => 'Автоматично (препоръчително)';
	@override String get playbackBufferLarge => 'Голям';
	@override String get playbackBufferExtraLarge => 'Изключително голям';
	@override String get playbackBufferDescription => 'Буферира повече при нестабилни връзки. Също ограничен от размера на буфера.';
	@override String get defaultQualityTitle => 'Качество по подразбиране';
	@override String get streamingQualityOriginalHint => 'Възпроизвежда файла точно както е съхранен — най-добро качество, използва най-много честотна лента';
	@override String get cellularQualityTitle => 'Качество по подразбиране при мобилни данни';
	@override String get cellularQualitySameAsDefault => 'Същото като качеството по подразбиране';
	@override String get directPlayCoveredQuality => 'Пускай по-малките видеа в оригинално качество';
	@override String get directPlayCoveredQualityDescription => 'Възпроизвеждай директно видеата, които вече са в рамките на лимита за качество, вместо да ги транскодираш';
	@override String get videoCodecs => 'Видео кодеци';
	@override String get videoCodecsDescription => 'Сървърът транскодира кодеците без отметка';
	@override String get videoCodecsAlwaysAccepted => 'Винаги се приема';
	@override String get musicQualityTitle => 'Качество на музиката';
	@override String get subtitleStyling => 'Стил на субтитрите';
	@override String get subtitleStylingDescription => 'Настройване на вида на субтитрите';
	@override String get smallSkipDuration => 'Малко прескачане';
	@override String get largeSkipDuration => 'Голямо прескачане';
	@override String get rewindOnResume => 'Връщане назад при продължаване';
	@override String secondsUnit({required Object seconds}) => '${seconds} секунди';
	@override String get defaultSleepTimer => 'Таймер за заспиване по подразбиране';
	@override String get automaticPauseScreen => 'Автоматичен екран при пауза';
	@override String get pauseAdaptive => 'Адаптивен';
	@override String get pauseMinimal => 'Минимален';
	@override String get cinematicPauseScreen => 'Кинематографичен екран при пауза';
	@override String get cinematicPauseScreenDescription => 'Показване на информация за заглавието след пауза на телевизора';
	@override String minutesUnit({required Object minutes}) => '${minutes} минути';
	@override String get rememberTrackSelections => 'Запомняй избора на аудио и субтитри за всеки сериал или филм';
	@override String get rememberTrackSelectionsDescription => 'Запомняй избора на аудиопътечка и субтитри за всяко заглавие';
	@override String get rememberTrackSelectionsBackendRule => 'Plex записва всеки избор на сървъра за всеки файл; Jellyfin също включва „Запомняне на изборите“ за акаунта; Emby не се поддържа';
	@override String get followServerTrackSelections => 'Използвай избора на пътечки от сървъра за всеки епизод';
	@override String get followServerTrackSelectionsDescription => 'При смяна на епизода прилагай избраните на сървъра аудио и субтитри, вместо да се пренася текущият избор';
	@override String get resumeMusicOnLaunch => 'Запомняне на музикалната сесия';
	@override String get resumeMusicOnLaunchDescription => 'При стартиране на приложението отваряй последната песен на пауза от мястото, докъдето е стигнала';
	@override String get showChapterMarkersOnTimeline => 'Показвай маркери на глави върху времевата линия';
	@override String get showChapterMarkersOnTimelineDescription => 'Разделяй времевата линия на сегменти по границите на главите';
	@override String get specialsOrdering => 'Специални епизоди в реда на епизодите';
	@override String get specialsOrderingDescription => 'Къде се възпроизвеждат специалните епизоди в реда за гледане на сериала';
	@override String get specialsOrderingServer => 'Следвай реда на сървъра';
	@override String get specialsOrderingAirDate => 'Подреждай по дата на излъчване';
	@override String get specialsOrderingLast => 'След редовните сезони';
	@override String get clickVideoTogglesPlayback => 'Клик върху видеото превключва възпроизвеждане/пауза';
	@override String get clickVideoTogglesPlaybackDescription => 'Клик върху видеото пуска/паузира вместо да показва контролите.';
	@override String get videoPlayerControls => 'Контроли на видео плейъра';
	@override String get keyboardShortcuts => 'Клавишни комбинации';
	@override String get keyboardShortcutsDescription => 'Настройване на клавишните комбинации';
	@override String get videoPlayerNavigation => 'Навигация във видео плейъра';
	@override String get videoPlayerNavigationDescription => 'Използвай стрелките за навигация в контролите на видео плейъра';
	@override String get watchTogetherRelay => 'Релеен сървър за гледане заедно';
	@override String get watchTogetherRelayDescription => 'Public Open Watch Party релета, освен ако не зададете свое собствено';
	@override String get watchTogetherRelayHint => 'https://my-relay.example.com';
	@override String get watchTogetherRelayInvalid => 'Въведете валиден основен HTTP или HTTPS URL адрес на релейния сървър.';
	@override String get crashReporting => 'Докладване на сривове';
	@override String get crashReportingDescription => 'Изпращай доклади за сривове, за да помогнеш за подобряване на приложението';
	@override String get debugLogging => 'Логове за отстраняване на грешки';
	@override String get debugLoggingDescription => 'Включи подробни логове за диагностика';
	@override String get viewLogs => 'Виж логовете';
	@override String get viewLogsDescription => 'Преглед на логовете на приложението';
	@override String get clearImageCache => 'Изчисти кеша на изображенията';
	@override String get clearImageCacheDescription => 'Изчиства кешираните обложки и миниатюри. Изображенията може да се зареждат по-бавно, докато не бъдат изтеглени отново.';
	@override String get clearImageCacheSuccess => 'Кешът на изображенията е изчистен успешно';
	@override String get resetSettings => 'Нулирай настройките';
	@override String get resetSettingsDescription => 'Възстанови настройките по подразбиране. Това не може да бъде отменено.';
	@override String get resetSettingsSuccess => 'Настройките са нулирани успешно';
	@override String get backup => 'Резервно копие';
	@override String get exportSettings => 'Експортирай настройките';
	@override String get exportSettingsDescription => 'Запази предпочитанията си във файл';
	@override String get exportSettingsSuccess => 'Настройките са експортирани';
	@override String get importSettings => 'Импортирай настройки';
	@override String get importSettingsDescription => 'Възстанови предпочитания от файл';
	@override String get importSettingsConfirm => 'Това ще замени текущите ви настройки. Продължавате ли?';
	@override String get importSettingsSuccess => 'Настройките са импортирани';
	@override String get importSettingsInvalidFile => 'Този файл не е валиден експорт на настройки от Luroka';
	@override String get importSettingsNoUser => 'Влезте, преди да импортирате настройки';
	@override String get shortcutsReset => 'Клавишните комбинации са нулирани до подразбиране';
	@override String get resetShortcutsConfirm => 'Това ще замени вашите персонализирани преки пътища с тези по подразбиране. Продължаване?';
	@override String get about => 'Относно';
	@override String get aboutDescription => 'Информация за приложението и лицензи';
	@override String get updates => 'Актуализации';
	@override String get updateAvailable => 'Налична е актуализация';
	@override String get checkForUpdates => 'Провери за актуализации';
	@override String get autoCheckUpdatesOnStartup => 'Автоматично проверявай за актуализации при стартиране';
	@override String get autoCheckUpdatesOnStartupDescription => 'Уведомявай, когато има актуализация при стартиране';
	@override String get validationErrorEnterNumber => 'Моля, въведете валидно число';
	@override String validationErrorDuration({required Object min, required Object max, required Object unit}) => 'Продължителността трябва да е между ${min} и ${max} ${unit}';
	@override String shortcutAlreadyAssigned({required Object action}) => 'Клавишната комбинация вече е назначена за ${action}';
	@override String shortcutUpdated({required Object action}) => 'Клавишната комбинация е обновена за ${action}';
	@override String get saveFailed => 'Промените не можаха да бъдат запазени. Опитайте отново.';
	@override String get autoPlayAndSkip => 'Автоматично пускане и прескачане';
	@override String get autoPlayNextEpisode => 'Автоматично пускане на следващия епизод';
	@override String get autoPlayNextEpisodeDescription => 'Пускай следващия епизод автоматично, когато текущият свърши';
	@override String get shuffleStartsFromBeginning => 'Разбъркано възпроизвеждане отначало';
	@override String get shuffleStartsFromBeginningDescription => 'При разбъркано възпроизвеждане започвай всеки епизод отначало, вместо да продължаваш';
	@override String get playNextCountdown => 'Отброяване до следващия епизод';
	@override String get playNextCountdownImmediate => 'Пусни веднага';
	@override String get skipIntroMode => 'Прескачане на интрото';
	@override String get skipIntroModeOffDescription => 'Пускай интротата нормално, без бутон за прескачане';
	@override String get skipIntroModeButtonDescription => 'Показвай бутон за прескачане, когато започне интро';
	@override String get skipIntroModeAutoDescription => 'Прескачай интротата автоматично след забавянето по-долу';
	@override String get skipCreditsMode => 'Прескачане на финалните надписи';
	@override String get skipCreditsModeOffDescription => 'Пускай финалните надписи нормално, без бутон за прескачане';
	@override String get skipCreditsModeButtonDescription => 'Показвай бутон за прескачане, когато започнат финалните надписи';
	@override String get skipCreditsModeAutoDescription => 'Прескачай финалните надписи автоматично и пускай следващия епизод';
	@override String get skipMarkerModeOff => 'Изключено';
	@override String get skipMarkerModeButton => 'Показвай бутон';
	@override String get skipMarkerModeAuto => 'Автоматично';
	@override String get forceSkipMarkerFallback => 'Принуди резервни маркери';
	@override String get forceSkipMarkerFallbackDescription => 'Използвай шаблони в заглавията на главите дори когато Plex има маркери';
	@override String get autoSkipDelay => 'Забавяне за автоматично прескачане';
	@override String autoSkipDelayDescription({required Object seconds}) => 'Изчакай ${seconds} секунди преди автоматично прескачане';
	@override String get introPattern => 'Шаблон за интро маркер';
	@override String get introPatternDescription => 'Шаблон с регулярен израз за намиране на интро маркери в заглавия на глави';
	@override String get creditsPattern => 'Шаблон за маркер на финални надписи';
	@override String get creditsPatternDescription => 'Шаблон с регулярен израз за намиране на маркери за финални надписи в заглавия на глави';
	@override String get invalidRegex => 'Невалиден регулярен израз';
	@override String get regex => 'Регулярен израз';
	@override String get downloads => 'Изтегляния';
	@override String get downloadLocationDescription => 'Изберете къде да се съхранява изтегленото съдържание';
	@override String get downloadLocationDefault => 'По подразбиране (хранилище на приложението)';
	@override String get downloadLocationCustom => 'Потребителско местоположение';
	@override String get selectFolder => 'Избери папка';
	@override String get resetToDefault => 'Върни по подразбиране';
	@override String currentPath({required Object path}) => 'Текущ: ${path}';
	@override String get downloadLocationChanged => 'Местоположението за изтегляния е променено';
	@override String get downloadLocationReset => 'Местоположението за изтегляния е върнато по подразбиране';
	@override String get downloadLocationInvalid => 'Избраната папка не е записваема';
	@override String get downloadLocationPickerUnavailable => 'Изборът на папка не е наличен на това устройство';
	@override String get downloadOnWifiOnly => 'Изтегляне само през Wi-Fi';
	@override String get downloadOnWifiOnlyDescription => 'Предотвратявай изтегляния през мобилни данни';
	@override String get downloadWifiScope => 'Отнася се за всички профили и изтегляния на това устройство.';
	@override String get autoRemoveWatchedDownloads => 'Автоматично премахвай изгледаните изтегляния';
	@override String get autoRemoveWatchedDownloadsDescription => 'Изтривай изгледаните изтегляния автоматично';
	@override String get cellularDownloadBlocked => 'Изтеглянията през мобилни данни са блокирани. Използвайте Wi-Fi или променете настройката.';
	@override String get maxVolume => 'Максимална сила на звука';
	@override String get maxVolumeDescription => 'Позволи усилване на звука над 100% за тихи медии';
	@override String maxVolumePercent({required Object percent}) => '${percent}%';
	@override String get discordRichPresence => 'Активност в Discord';
	@override String get discordRichPresenceDescription => 'Показвай какво гледате в Discord';
	@override String get services => 'Услуги';
	@override String get servicesDescription => 'Свържи Trakt, MyAnimeList, Seerr и още';
	@override String get manageLibrariesDescription => 'Пренареждай и скривай библиотеки';
	@override String get companionRemoteServer => 'Сървър за дистанционно управление';
	@override String get companionRemoteServerDescription => 'Позволи на мобилни устройства във вашата мрежа да управляват това приложение';
	@override String get companionRemoteServerStartFailed => 'Сървърът за дистанционно управление не можа да бъде стартиран';
	@override String get companionRemoteServerStopFailed => 'Сървърът за дистанционно управление не можа да бъде спрян';
	@override String get autoPip => 'Автоматичен режим картина в картината';
	@override String get autoPipDescription => 'Автоматично включвай режима картина в картината при излизане от приложението по време на възпроизвеждане';
	@override String get matchContentFrameRate => 'Напасване към кадровата честота на съдържанието';
	@override String get matchContentFrameRateDescription => 'Напасни честотата на опресняване на дисплея към видео съдържанието';
	@override String get matchContentResolution => 'Съобразяване с разделителната способност на съдържанието';
	@override String get matchContentResolutionDescription => 'Превключва дисплея към собствената разделителна способност на видеото, за да се погрижи телевизорът за мащабирането. По време на възпроизвеждане менютата и субтитрите също се мащабират';
	@override String get matchRefreshRate => 'Напасване на честотата на опресняване';
	@override String get matchRefreshRateDescription => 'Напасни честотата на опресняване на дисплея при цял екран';
	@override String get matchDynamicRange => 'Напасване на динамичния диапазон';
	@override String get matchDynamicRangeDescription => 'Включи HDR за HDR съдържание, после върни към SDR';
	@override String get displaySwitchDelay => 'Забавяне при смяна на дисплея';
	@override String get tunneledPlayback => 'Тунелно възпроизвеждане';
	@override String get tunneledPlaybackDescription => 'Използвай видео тунелиране. Изключете, ако HDR възпроизвеждането показва черен екран или движението прекъсва.';
	@override String get audioPassthrough => 'Директно предаване на аудио';
	@override String get audioPassthroughDescription => 'Изпращай Dolby/DTS звук към приемника или телевизора без прекодиране, за да запазиш съраунд звука. Изключи настройката, ако няма звук.';
	@override String get audioPassthroughDescriptionApple => 'Използвай вградения декодер на Apple за Dolby Digital Plus, включително Atmos. DTS и TrueHD продължават да се възпроизвеждат като многоканален PCM. Изключи настройката, ако няма звук.';
	@override String get audioPassthroughDescriptionAppleSpatial => 'Използвайте собствения Dolby декодер на Apple за Dolby Digital Plus, включително Atmos. На iOS, iPadOS и tvOS 26 или по-нова версия, TrueHD Atmos и DTS:X се възпроизвеждат като пространствено аудио. Други DTS и TrueHD записи се възпроизвеждат като многоканален PCM. Изключете, ако нямате звук.';
	@override String get audioPassthroughOverriddenByNormalization => 'Изключено, докато е включено нормализирането на силата на звука';
	@override String get audioChannelLimit => 'Аудио канали';
	@override String get audioChannelLimitDescription => 'Смесете декодиран звук надолу за високоговорители, слушалки или HDMI настройки, които не могат да възпроизвеждат всеки канал';
	@override String get audioChannelLimitOriginal => 'Оригинален';
	@override String get audioChannelLimitOriginalDescription => 'Пуснете всеки канал в песента';
	@override String get audioChannelLimitSurround51 => 'До 5.1';
	@override String get audioChannelLimitSurround51Description => 'Смесете 7.1 до 5.1 за телевизори и приемници, които приемат само 5.1 PCM. Преминаването не е засегнато.';
	@override String get audioChannelLimitStereo => 'Стерео';
	@override String get audioChannelLimitStereoDescription => 'Смесете до два канала за стерео високоговорители или слушалки. Изключва преминаването.';
	@override String get downmixCenterBoost => 'Усилване на централния канал';
	@override String downmixCenterBoostValue({required Object db}) => '${db} дБ';
	@override String get downmixCenterBoostLabel => 'Усилване (дБ)';
	@override String get downmixCenterBoostShort => 'дБ';
	@override String get audioDownmixNormalize => 'Нормализиране на звука при смесване';
	@override String get audioDownmixNormalizeDescription => 'Понижава микса, за да се предотврати клипинг. Изключете, за да запазите оригиналната сила на звука (възможни изкривявания при силни сцени).';
	@override String get dvConversionMode => 'Преобразуване на Dolby Vision';
	@override String get dvConversionModeDescription => 'Изберете как да се обработват файлове с Dolby Vision Profile 7.';
	@override String get dvConversionAuto => 'Автоматично';
	@override String get dvConversionNative => 'Директно / изключено';
	@override String get dvConversionDv81 => 'P7 → P8.1';
	@override String get dvConversionHevcStrip => 'P7 → HEVC';
	@override String get dvConversionAutoDescription => 'Засича възможностите на устройството и използва обичайното резервно поведение';
	@override String get dvConversionNativeDescription => 'Принуждава директно възпроизвеждане на DV7 и изключва повторния опит за преобразуване';
	@override String get dvConversionDv81Description => 'Принуждава директно преобразуване на RPU към Dolby Vision Profile 8.1';
	@override String get dvConversionHevcStripDescription => 'Премахва слоевете Dolby Vision RPU/EL и подава обикновен HEVC поток';
	@override String get disableDolbyVision => 'Изключване на Dolby Vision';
	@override String get disableDolbyVisionDescription => 'Възпроизвежда слоя HDR10 или HLG на файла вместо Dolby Vision, когато има такъв';
	@override String get hdrSdrConversion => 'Преобразуване от HDR към SDR';
	@override String get hdrSdrConversionDescription => 'Изберете какво да преобразува HDR видеото, когато дисплеят не поддържа HDR.';
	@override String get hdrSdrConversionAuto => 'Автоматично';
	@override String get hdrSdrConversionAutoDescription => 'Устройство при Android 9 и по-нови, плейър при по-стари версии';
	@override String get hdrSdrConversionDevice => 'Устройство';
	@override String get hdrSdrConversionDeviceDescription => 'Видеохардуерът на устройството извършва преобразуването. Най-бързо, но цветовете зависят от устройството';
	@override String get hdrSdrConversionPlayer => 'Плейър';
	@override String get hdrSdrConversionPlayerDescription => 'Плейърът извършва преобразуването. Еднакви цветове, но 4K може да накъсва на слаби ТВ приставки';
	@override String get deinterlace => 'Деинтерлейсинг';
	@override String get deinterlaceDescription => 'Премахва гребеновидните артефакти от интерлейсирано видео (само за mpv плейъра)';
	@override String get deinterlaceOff => 'Изкл';
	@override String get deinterlaceOffDescription => 'Показване на презредово видео, докато се декодира';
	@override String get deinterlaceVideo => 'видео';
	@override String get deinterlaceVideoDescription => 'Превърнете всяко поле в пълен кадър. За видеоклипове, заснети за телевизия, като спорт, новини и концерти';
	@override String get deinterlaceFilm => 'филм';
	@override String get deinterlaceFilmDescription => 'Възстановете оригиналните кадри от филм и анимация, телекино до 29,97 кадъра в секунда, обичайно за NTSC DVD. Видео заснет за телевизионни заеквания. Телевизията на живо използва видео';
	@override String get requireProfileSelectionOnOpen => 'Питай за профил при отваряне на приложението';
	@override String get requireProfileSelectionOnOpenDescription => 'Показвай избор на профил всеки път при отваряне на приложението';
	@override String get forceTvMode => 'Принуди TV режим';
	@override String get forceTvModeKeepTitle => 'Да се запази телевизионното оформление?';
	@override String forceTvModeKeepBody({required Object seconds}) => 'Оформлението на телевизора е предназначено за дистанционни управления. Връщане към нормалното оформление в ${seconds} s.';
	@override String get forceTvModeKeepConfirm => 'Запазете оформлението на телевизора';
	@override String get forceTvModeReverted => 'Оформлението на телевизора е върнато';
	@override String get forceTvModeDescription => 'Принуди ТВ оформление. За устройства, които не се разпознават автоматично. Изисква рестарт.';
	@override String get classicDesktopLayout => 'Класическа настолна подредба';
	@override String get classicDesktopLayoutDescription => 'Използвайте настолната подредба със странична навигация вместо подредбата за ТВ';
	@override String get startInFullscreen => 'Стартирай на цял екран';
	@override String get startInFullscreenDescription => 'Отваряй Luroka в режим цял екран при стартиране';
	@override String get exitFullscreenOnPlayerClose => 'Изход от цял екран при затваряне на плейъра';
	@override String get exitFullscreenOnPlayerCloseDescription => 'Автоматично излиза от режим цял екран при затваряне на видео плейъра';
	@override String get autoHidePerformanceOverlay => 'Автоматично скриване на оверлея за производителност';
	@override String get autoHidePerformanceOverlayDescription => 'Скривай постепенно оверлея за производителност заедно с контролите за възпроизвеждане';
	@override String get showNavBarLabels => 'Показвай етикети в навигационната лента';
	@override String get showNavBarLabelsDescription => 'Показвай текстови етикети под иконите в навигационната лента';
	@override String get startupSection => 'Начален раздел';
	@override String get showExploreTab => 'Показване на раздела „Открий“';
	@override String get showExploreTabDescription => 'Показва раздела „Открий“ със съдържание от Plex Discover и свързаните тракери';
	@override String get liveTvDefaultFavorites => 'По подразбиране към любими канали';
	@override String get liveTvDefaultFavoritesDescription => 'Показвай само любими канали при отваряне на телевизия на живо';
	@override String get general => 'Общи';
	@override String get generalDescription => 'Език, стартиране и поведение на прозореца';
	@override String get languageAndRegion => 'Език и регион';
	@override String get startup => 'Стартиране';
	@override String get display => 'Дисплей';
	@override String get libraryAndCards => 'Библиотека и карти';
	@override String get homeScreen => 'Начален екран';
	@override String get navigation => 'Навигация';
	@override String get window => 'Прозорец';
	@override String get liveTv => 'Телевизия на живо';
	@override String get player => 'Плейър';
	@override String get videoAndDisplay => 'Видео и дисплей';
	@override String get audio => 'Аудио';
	@override String get quality => 'Качество';
	@override String get subtitles => 'Субтитри';
	@override String get seekAndTiming => 'Търсене и време';
	@override String get behavior => 'Поведение';
	@override String get gestures => 'Жестове';
	@override String get gestureBrightnessSwipe => 'Плъзгане за яркост';
	@override String get gestureBrightnessSwipeDescription => 'Плъзни нагоре или надолу по левия ръб, за да регулираш яркостта';
	@override String get gestureVolumeSwipe => 'Плъзгане за сила на звука';
	@override String get gestureVolumeSwipeDescription => 'Плъзни нагоре или надолу по десния ръб, за да регулираш силата на звука';
	@override String get gesturePinchToZoom => 'Стискане за мащабиране';
	@override String get gesturePinchToZoomDescription => 'Стисни видеото, за да увеличиш или намалиш мащаба';
	@override String get rememberBrightnessLevel => 'Запомняй нивото на яркостта';
	@override String get rememberBrightnessLevelDescription => 'Започвай възпроизвеждането с яркостта, зададена от последното плъзгане';
	@override String get controls => 'Контроли';
	@override String get rememberPlayerChanges => 'Запомняне на промените в плейъра';
	@override String get rememberPlayerChangesDescription => 'Къде се записва и откъде се прилага отново промяна, направена по време на възпроизвеждане';
	@override String get scopePlaybackSpeed => 'Скорост на възпроизвеждане';
	@override String get scopeShaderPreset => 'Предварителна настройка на шейдъра';
	@override String get scopeAspectRatio => 'Съотношение на страните';
	@override String get scopeSyncOffsets => 'Синхронизация на аудио и субтитри';
	@override String get playerScopeOff => 'Не запазвай';
	@override String get playerScopeGlobal => 'Навсякъде';
	@override String get playerScopeLibrary => 'По библиотека';
	@override String get playerScopeTitle => 'По сериал или филм';
	@override String get exportDialogTitle => 'Експортиране на настройките на Luroka';
	@override String get velvetHourTheme => 'Кадифен час';
	@override String get backdropBrightness => 'Яркост на фона';
	@override String get backdropBrightnessDescription => 'Настройте затъмняването върху изображенията на началния екран и страниците на заглавията. По подразбиране е 100%.';
	@override String get showEarlyNextEpisode => 'Показване на следващия епизод преди края';
	@override String get showEarlyNextEpisodeDescription => 'Показване на следващия епизод по време на надписите или през последните 30 секунди.';
}

// Path: themeEditor
class _Translations$themeEditor$bg extends Translations$themeEditor$en {
	_Translations$themeEditor$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get builtIn => 'Вградена';
	@override String get presets => 'Предварителни настройки';
	@override String get custom => 'По поръчка';
	@override String get customEmpty => 'Все още не е създаден';
	@override String get editCustom => 'Редактиране на персонализирана тема';
	@override String get editCustomDescription => 'Изберете всеки цвят сами';
	@override String get locked => 'Отключете с Supporter';
	@override String get savedLocked => 'Запазено — отключва се с Supporter';
	@override String get title => 'Персонализирана тема';
	@override String get startFrom => 'Започнете от';
	@override String get startFromDescription => 'Копирайте всички цветове от друга тема';
	@override String get colors => 'Цветове';
	@override String get preview => 'Преглед';
	@override late final _Translations$themeEditor$slots$bg slots = _Translations$themeEditor$slots$bg._(_root);
	@override String get opacity => 'Непрозрачност';
	@override String get hexHint => '#RRGGBB или #AARRGGBB';
	@override String get fromOtherThemes => 'От други теми';
	@override String swatchLabel({required Object theme, required Object color}) => '${theme} ${color}';
	@override late final _Translations$themeEditor$contrast$bg contrast = _Translations$themeEditor$contrast$bg._(_root);
	@override String lowContrast({required Object pair, required Object ratio, required Object minimum}) => '${pair}: ${ratio}:1, под препоръчителната ${minimum}:1';
	@override String get discardTitle => 'Отхвърляне на промените?';
	@override String get discardMessage => 'Вашите незапазени промени в цвета ще бъдат загубени.';
	@override String get discard => 'Изхвърлете';
	@override String previewCardTitle({required Object number}) => 'Епизод ${number}';
	@override String previewCardSubtitle({required Object minutes}) => '${minutes} остават мин';
	@override String get previewSwitch => 'Автоматично пускане';
	@override String get previewMutedText => 'Вторичният текст се чете така';
}

// Path: seriesBrowser
class _Translations$seriesBrowser$bg extends Translations$seriesBrowser$en {
	_Translations$seriesBrowser$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get oneEpisode => '1 епизод';
	@override String watchedCount({required Object count}) => '${count} гледах';
	@override String episodeCount({required Object count}) => '${count} епизоди';
	@override String episodesFor({required Object season}) => '${season} · Епизоди';
	@override String get enterHint => 'Изберете: отворен сезон · ↓: епизоди';
}

// Path: titlePage
class _Translations$titlePage$bg extends Translations$titlePage$en {
	_Translations$titlePage$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get genre => 'Жанр';
	@override String remaining({required Object time}) => 'Остава ${time}';
	@override String continueEpisode({required Object season, required Object episode}) => 'Продължи S${season} E${episode}';
	@override String get watchlist => 'Списък за наблюдение';
	@override String get more => 'повече';
}

// Path: tvMenus
class _Translations$tvMenus$bg extends Translations$tvMenus$en {
	_Translations$tvMenus$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get appearanceDescription => 'Тема, полета на екрана и постери';
}

// Path: lurokaPlayer
class _Translations$lurokaPlayer$bg extends Translations$lurokaPlayer$en {
	_Translations$lurokaPlayer$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Настройки на плейъра';
	@override String get watch => 'Гледай';
	@override String get watchDescription => 'Задайте темпото, отпуснете се и решете какво следва.';
	@override String get picture => 'Настройки на картината';
	@override String get pictureDescription => 'Zoom, HDR и обработка на видео';
	@override String get sound => 'Аудио и субтитри';
	@override String get audioSettings => 'Аудио настройки';
	@override String get soundDescription => 'Време, сила на звука и аудио изход';
	@override String get chooseTracks => 'Изберете езици и песни със субтитри';
	@override String get tools => 'Разширено';
	@override String get toolsDescription => 'Информация за възпроизвеждане и диагностика';
	@override String get preferences => 'Предпочитания за възпроизвеждане';
	@override String get preferencesDescription => 'Вашето кино, вашите настройки по подразбиране. Започнете със звук и надписи, след това прецизирайте стрийминг и екрана си.';
	@override String get streamPreferences => 'Качество на стрийминг';
	@override String get displayPreferences => 'Дисплей';
	@override String get enginePreferences => 'Разширени опции за играч';
	@override String get seekPreferences => 'Търсене';
	@override String get watchPreferences => 'Автоматично пускане и пропускане';
	@override String get rememberPreferences => 'Запомнете предпочитанията';
}

// Path: lurokaSettings
class _Translations$lurokaSettings$bg extends Translations$lurokaSettings$en {
	_Translations$lurokaSettings$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get quickSetup => 'Бърза настройка';
	@override String get quickSetupDescription => 'Започнете с най-важното: по-плавно сърфиране в телевизия, удобно прилягане на екрана, оформление на началната ви страница и предпочитания за възпроизвеждане.';
	@override String get experience => 'Вашият опит';
	@override String get experienceDescription => 'Накарайте Luroka да се чувства добре: външен вид, езици, възпроизвеждане, библиотеки и време на екрана.';
	@override String get remoteHint => '↑ ↓ Преглед на категории · → / Изберете Отваряне на опции · ← Назад към категориите';
}

// Path: playerChrome
class _Translations$playerChrome$bg extends Translations$playerChrome$en {
	_Translations$playerChrome$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get browse => 'Глави и опашка';
	@override String get backToPlayback => 'Назад към възпроизвеждане';
	@override String get nowPlaying => 'СЕГА СЕ ИГРАЕ';
	@override String get options => 'ОПЦИИ НА ИГРАЧА';
}

// Path: tvLayout
class _Translations$tvLayout$bg extends Translations$tvLayout$en {
	_Translations$tvLayout$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get screenMargins => 'Полета на телевизионния екран';
	@override String get screenMarginsDescription => 'Свийте краищата на приложението, ако вашият телевизор отрязва част от картината';
	@override String get screenMarginsDefault => '0% (по подразбиране)';
}

// Path: studios
class _Translations$studios$bg extends Translations$studios$en {
	_Translations$studios$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String exploreStudio({required Object name}) => 'Разгледайте ${name}';
	@override String get browseStudio => 'Разгледай студиото';
	@override String get checkingCopies => 'Проверка на други библиотеки… Изберете известно копие по всяко време.';
	@override String get incompleteCopies => 'Някои библиотеки не можаха да бъдат проверени. Изберете известно копие или отменете и опитайте отново.';
	@override String get partialFavorites => 'Някои любими не можаха да бъдат заредени. Изберете Обнови, за да опитате отново.';
	@override String get copyLookupFailedTitle => 'Не можах да проверя всички копия';
	@override String get copyLookupFailedMessage => 'Някои библиотеки не отговориха. Можете да отворите едно от вече намерените копия или да отмените и да опитате отново.';
	@override String get openKnownCopies => 'Показване на известни копия';
	@override String get browseAll => 'Прегледайте всички';
	@override String titleCount({required Object count}) => '${count} заглавия';
	@override String get topRated => 'Най-високо оценени';
	@override String get mostWatched => 'Най-гледано във вашата библиотека';
	@override String get collection => 'СТУДИО КОЛЕКЦИЯ';
	@override String loadedTitles({required Object count}) => '${count} заредени заглавия';
	@override String get sort => 'Сортиране на заглавия';
	@override String get sortTitleAscending => 'Заглавие A–Z';
	@override String get sortTitleDescending => 'Заглавие Z–A';
	@override String get sortNewest => 'Най-нова версия';
	@override String get sortOldest => 'Най-старата версия';
	@override String get sortAdded => 'Наскоро добавен';
	@override String get sortEpisodeAdded => 'Наскоро добавен епизод';
	@override String get sortRating => 'Най-висок рейтинг';
	@override String get title => 'Преглед по Studio';
	@override String get all => 'Всички';
	@override String get movies => 'Филми';
	@override String get shows => 'ТВ предавания';
	@override String get loadMore => 'Заредете още заглавия';
	@override String get empty => 'Няма съответстващи заглавия във вашите видими в момента библиотеки.';
	@override String get retry => 'Не може да се заредят повече заглавия — изберете за нов опит';
	@override String get description => 'Разгледайте филми и предавания от това студио във вашите библиотеки.';
}

// Path: dashboard
class _Translations$dashboard$bg extends Translations$dashboard$en {
	_Translations$dashboard$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get previousFeature => 'Предишно представено заглавие';
	@override String get nextFeature => 'Следващото представено заглавие';
	@override String get cinemaHome => 'НАЧАЛО';
	@override String get episodeFallback => 'ТВ епизод';
	@override String timeLeft({required Object minutes}) => '${minutes} мин остават';
	@override String timeLeftHours({required Object hours, required Object minutes}) => '${hours} ч ${minutes} мин остават';
	@override String get spoilerHidden => 'Подробности за епизода, скрити от вашите предпочитания за спойлер.';
	@override String get synopsisUnavailable => 'Отворете подробности, за да видите повече за това заглавие.';
	@override String get yourSpace => 'ВАШЕТО ПРОСТРАНСТВО';
	@override String get title => 'Вашето кино.';
	@override String get subtitle => 'Продължете история или открийте следващата.';
	@override String get featured => 'ИЗБРАНО ОТ LUROKA';
	@override String get jumpBackIn => 'Продължете гледането';
	@override String episodeLabel({required Object season, required Object episode}) => 'S${season} · E${episode}';
	@override String get anotherPick => 'Друг избор';
	@override String get exploreSeries => 'Разгледайте сериите';
	@override String get showFeatured => 'Акценти на началната страница';
	@override String get showFeaturedDescription => 'Показване на избрани филми и предавания в горната част на началната страница.';
}

// Path: lurokaCatalog
class _Translations$lurokaCatalog$bg extends Translations$lurokaCatalog$en {
	_Translations$lurokaCatalog$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get aboutPerson => 'В СВЕТЛИНАТА НА ПРОЖЕКТОРИТЕ';
	@override String get biographyUnavailable => 'Биографията не е достъпна от този сървър.';
	@override String get filmography => 'Филми и предавания във вашите библиотеки';
	@override String get recommended => 'Препоръчани';
	@override String get browse => 'Всички заглавия';
	@override String get collections => 'Колекции';
	@override String get browseHint => 'Разгледайте своя каталог. Оформете селекцията с филтри и сортиране.';
	@override String get recommendedHint => 'Намерете следващата си история';
	@override String get details => 'Зад историята';
}

// Path: referenceDetails
class _Translations$referenceDetails$bg extends Translations$referenceDetails$en {
	_Translations$referenceDetails$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get oneEpisodeLeft => 'Остава 1 епизод';
	@override String get playAll => 'Играйте всички';
	@override String get present => 'Настояще';
	@override String get continuing => 'Продължава';
	@override String get upNext => 'Следва';
	@override String episodesLeft({required Object count}) => '${count} остават епизоди';
}

// Path: lurokaThemes
class _Translations$lurokaThemes$bg extends Translations$lurokaThemes$en {
	_Translations$lurokaThemes$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get patina => 'Патина';
	@override String get afterimage => 'Остатъчен образ';
	@override String get letterpress => 'Висок печат';
	@override String get title => 'Luroka палитри за кино';
	@override String get coral => 'Корал';
	@override String get ocean => 'Океан';
	@override String get jade => 'Нефрит';
	@override String get amethyst => 'Аметист';
	@override String get silverScreen => 'Сребърен екран';
	@override String get blackCherry => 'Черна череша';
	@override String get darkThemes => 'След залез';
	@override String get lightThemes => 'Дневна светлина';
	@override String get moreThemes => 'Още теми';
	@override String get moreThemesDescription => 'Разгледайте допълнителни палитри и персонализирани цветове';
	@override String get obsidian => 'Обсидиан';
	@override String get nocturne => 'Ноктюрно';
	@override String get burgundy => 'Бургундия';
	@override String get slate => 'Шисти';
	@override String get espresso => 'Еспресо';
	@override String get pearl => 'Перла';
	@override String get linen => 'Лен';
	@override String get sunrise => 'Изгрев';
	@override String get coastal => 'Крайбрежна';
	@override String get latte => 'Лате';
	@override String get sage => 'Градински чай';
	@override String get lavender => 'Лавандула';
}

// Path: customPerformance
class _Translations$customPerformance$bg extends Translations$customPerformance$en {
	_Translations$customPerformance$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Изпълнение и ефекти';
	@override String get fireStickMode => 'Режим на устройство с ниска мощност';
	@override String get description => 'Използвайте намалени ефекти, статични фонове, произведения на изкуството, ограничени до 720p, и 40 MiB кеш за изображения. Докато е активирано, това отменя визуалните ефекти; изключването му възстановява вашите предпочитания за визуални ефекти.';
	@override String get detailsTitle => 'Подробности за изпълнението';
	@override String get details => 'Активни ефекти, лимит на кеша на изображения и измервания на ефективността на сърфиране';
	@override String get effectsTier => 'Ниво на активни ефекти';
	@override String get imageCache => 'Ограничение за кеша на изображенията';
	@override String get measurement => 'Измерване на сърфиране';
	@override String get measureInstructions => 'Стартирайте 20-секундна проба, върнете се в началната страница и сърфирайте с дистанционното. Върнете се тук, за да видите резултатите. Повторете същите действия с включен и изключен режим, за да сравните. Това измерва работата на потребителския интерфейс на Flutter, а не производителността на видео декодера.';
	@override String get startSample => 'Стартирайте 20-секундна проба';
	@override String get stopSample => 'Завършете пробата сега';
	@override String get sampling => 'Вземане на проби — върнете се в началната страница и прегледайте. Резултатите ще се съхраняват тук.';
	@override String get frames => 'Извадка от рамки';
	@override String get slowFrames => 'Рамки над бюджета';
	@override String get buildP95 => 'Време за изграждане на потребителския интерфейс (95-ти процентил)';
	@override String get rasterP95 => 'Растерно време (95-ти персентил)';
	@override String get frameBudget => 'Бюджет на кадър';
	@override String get processMemory => 'Паметта на процеса на приложението в края на пробата';
	@override String get noFrames => 'Не бяха заснети изобразени кадри. Стартирайте друга проба и прегледайте приложението.';
}

// Path: homeLayout
class _Translations$homeLayout$bg extends Translations$homeLayout$en {
	_Translations$homeLayout$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get upcomingRestoreHint => 'Можете да върнете сериала от настройките за персонализиране на началния екран.';
	@override String get hideUpcoming => 'Скрий от предстоящите';
	@override String get hiddenUpcoming => 'Сериали, скрити от предстоящите епизоди';
	@override String get noHiddenUpcoming => 'Няма скрити сериали';
	@override String get manageStudios => 'Изберете и поръчайте студия';
	@override String get manageStudiosDescription => 'Изберете кои студиа да се показват в този профил и подредете техния ред.';
	@override String get studioUnavailable => 'Само студия, намерени в избраните от вас библиотеки, се показват на началната страница.';
	@override String get showAllStudios => 'Покажи всички студия';
	@override String get hideAllStudios => 'Скриване на всички студия';
	@override String get reorderStudio => 'Променете реда на студиото';
	@override String get tvSpotlightStyle => 'Стил на акцента';
	@override String get immersiveCinema => 'Завладяващо кино';
	@override String get livingSpotlight => 'Жив акцент';
	@override String get landscapeCards => 'Хоризонтални';
	@override String get posterCards => 'Плакати';
	@override String get episodeThumbnails => 'Изображения от епизоди в Продължете да гледате';
	@override String get episodeThumbnailsDescription => 'Показвайте изображения на епизоди вместо плакати на сериали или сезони в Продължаване на гледането и Следващо.';
	@override String get spotlightSource => 'Източник на подбрано съдържание';
	@override String get spotlightSourceDescription => 'За вас използва активността на гледане на този профил на това устройство, заедно с любими и заглавия на библиотека.';
	@override String get spotlightForYou => 'За теб';
	@override String get spotlightForYouDescription => 'Комбинация от това, което гледате, любими, нови допълнения и тенденции, използвайки активността на гледане на този профил на това устройство.';
	@override String get spotlightTrending => 'Тенденция';
	@override String get spotlightTrendingDescription => 'Популярни филми и предавания във вашите библиотеки.';
	@override String get spotlightContinue => 'Продължете да гледате';
	@override String get spotlightContinueDescription => 'Заглавия, които сте започнали, и епизоди, които можете да продължите.';
	@override String get spotlightFavorites => 'От вашите любими';
	@override String get spotlightInspired => 'Вдъхновен от вашето гледане';
	@override String get spotlightNextUp => 'Следва';
	@override String get title => 'Персонализиране на дома';
	@override String get description => 'Изберете реда на редовете и видимостта за този профил. Изберете ред, за да го преместите или скриете.';
	@override String get rows => 'Домашни редове';
	@override String get progressLayout => 'Продължете да гледате и напред';
	@override String get progressCombined => 'Комбинирани в един ред';
	@override String get progressSeparate => 'Отделни редове';
	@override String get progressDescription => 'Отделете Next Up, когато се поддържа от сървъра. Други сървъри остават комбинирани.';
	@override String get visible => 'Видими';
	@override String get hidden => 'Скрити';
	@override String get showRow => 'Покажи ред';
	@override String get hideRow => 'Скриване на ред';
	@override String get moveUp => 'Придвижете се нагоре';
	@override String get moveRow => 'Преместване на ред';
	@override String get moveToTop => 'Премести най-отгоре';
	@override String get moveToBottom => 'Премести най-отдолу';
	@override String get undo => 'Отмяна';
	@override String get serverArt => 'Предпочитай изображенията от сървъра';
	@override String get minimal => 'Минимален';
	@override String get addRow => 'Добави ред';
	@override String get cardStyle => 'Стил на картите';
	@override String get rowSearch => 'Намери ред';
	@override String get progressHelp => 'Продължете недовършените филми и епизоди или започнете следващия епизод от сериал. Покажете ги заедно или в два отделни реда.';
	@override String windowDays({required Object count}) => '${count} дни';
	@override String get moveDown => 'Придвижете се надолу';
	@override String get pinnedCollections => 'Закачени колекции';
	@override String get pinInstructions => 'Отворете менюто на колекция и изберете Pin към дома. Изберете фиксирана колекция тук, за да премахнете нейния пряк път.';
	@override String get pinCollection => 'Pin към дома';
	@override String get unpinCollection => 'Откачване от дома';
	@override String get reset => 'Възстановете редовете по подразбиране';
	@override String get resetDescription => 'Възстановяване на оригиналния ред на редовете и показване на всички редове за този профил? Вашите фиксирани колекции ще бъдат запазени.';
	@override String get saveFailed => 'Оформлението на дома ви не можа да бъде запазено. Моля, опитайте отново.';
	@override String get emptyHint => 'Редовете може да са скрити. Отворете Personalize Начало, за да ги покажете отново.';
	@override String get upcomingEpisodes => 'Предстоящи епизоди';
	@override String get upcomingFavorites => 'Любими';
	@override String get upcomingWatched => 'Гледани преди';
	@override String get upcomingBoth => 'Любими и гледани преди';
	@override String get upcomingWatchedFavorites => 'Любими с напредък в гледането';
	@override String get upcomingAll => 'Всички сериали';
	@override String get upcomingOff => 'Изключено';
	@override String airDate({required Object date}) => 'Дата на излъчване: ${date}';
	@override String get upcomingHint => 'Предстоящите дати се проверяват във фонов режим само когато този ред е включен. Резултатите са ограничени и може още да не са налични на сървъра.';
}

// Path: screenTime
class _Translations$screenTime$bg extends Translations$screenTime$en {
	_Translations$screenTime$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Време на екрана';
	@override String get description => 'Вижте времето, прекарано в гледане на видео в този профил';
	@override String get today => 'Днес';
	@override String get thisWeek => 'Тази седмица';
	@override String get thisMonth => 'Този месец';
	@override String get lessThanMinute => '< 1 мин';
	@override String minutes({required Object count}) => '${count} мин';
	@override String hours({required Object count}) => '${count} ч';
	@override String hoursMinutes({required Object hours, required Object minutes}) => '${hours} ч ${minutes} мин';
}

// Path: activityStats
class _Translations$activityStats$bg extends Translations$activityStats$en {
	_Translations$activityStats$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Преглед на статистика';
	@override String get period => 'Точка';
	@override String get last7Days => '7 дни';
	@override String get last30Days => '30 дни';
	@override String get last90Days => '90 дни';
	@override String get thisYear => 'година';
	@override String get allTime => 'Всички';
	@override String get heroAllTime => 'През цялото време';
	@override String get heroDailyAverage => 'Средна дневна стойност';
	@override String get consistency => 'Последователност';
	@override String get currentStreak => 'Текуща серия';
	@override String dayCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n,
		one: '${n} ден',
		other: '${n} дни',
	);
	@override String get longestStreak => 'Най-дългата серия';
	@override String get bestDay => 'Най-добър ден';
	@override String get bestWeek => 'Най-добрата седмица';
	@override String get trendTitle => 'Време за гледане';
	@override String get trendToday => 'Днес';
	@override String gapDetail({required Object stat, required Object range}) => '${stat} на ${range}';
	@override String get patternsTitle => 'Вашите модели';
	@override String mostlyKind({required Object kind}) => 'Предимно ${kind}';
	@override String get weekdayTitle => 'По делничен ден';
	@override String get hoursTitle => 'По време на деня';
	@override String get amLabel => 'сутринта';
	@override String get pmLabel => 'PM';
	@override String get kindsTitle => 'По категория';
	@override String get kindMovie => 'Филми';
	@override String get kindTv => 'телевизор';
	@override String get kindLiveTv => 'Телевизия на живо';
	@override String get kindMusic => 'Музика';
	@override String get kindOther => 'други';
	@override String get topTitlesTitle => 'Най-гледан';
	@override String get sessionsTitle => 'Последни сесии';
	@override String get recentViewingTitle => 'Скорошно гледане';
	@override String get recentViewingHint => 'Общо гледано време в избрания период. Датите показват последното гледане.';
	@override String get showMore => 'Покажи повече';
	@override String get sessionNoTitle => 'Неидентифицирано възпроизвеждане';
	@override String get emptyTitle => 'Тук още няма нищо';
	@override String get emptyBody => 'Гледайте нещо и вашата статистика ще се натрупа тук.';
	@override String get noDataInPeriod => 'През този период не е записано възпроизвеждане.';
	@override String get patternsTab => 'Навици';
	@override String get moviesFilter => 'Филми';
	@override String get episodesFilter => 'Епизоди';
	@override String get datesFilter => 'Дати';
	@override String titlesPlayed({required Object count}) => 'Пуснати заглавия: ${count} · епизодите се броят отделно';
	@override String get previousPeriod => 'Предишен период';
	@override String lifetimeSummary({required Object total, required Object average}) => 'Общо: ${total} · Средно на ден: ${average}';
	@override String get dailyAverage => 'Средно на ден';
	@override String get allKinds => 'Всички';
	@override String get titlesPlayedLabel => 'Пуснати заглавия';
	@override String get ledgerScope => 'Активността се взема от локалния журнал за възпроизвеждане на този профил в Luroka. Историята на сървъра и възпроизвеждането в други приложения не са включени.';
	@override String chartScale({required Object duration}) => 'Скала: 0 – ${duration}';
	@override String get gettingStarted => 'Активността тепърва започва. Навиците за гледане ще се покажат след няколко активни дни.';
	@override String get history => 'История';
	@override String get insufficientHistory => 'Недостатъчно история';
	@override String get monthlyRecap => 'Месечен преглед';
	@override String get noMatches => 'Няма гледания, съответстващи на тези филтри.';
	@override String get activeDays => 'Активни дни';
	@override String get measurementHint => 'Времето отразява записаното възпроизвеждане, а не завършените заглавия.';
	@override String get historyError => 'Историята не можа да бъде заредена. Опитайте отново.';
	@override String get watchedPeriod => 'Гледано през периода';
	@override String monthWatched({required Object duration}) => 'Гледано този месец: ${duration}';
	@override String get drillDown => 'Преглед на активността за тези дати';
	@override String get searchHistory => 'Търсене в историята на гледане';
	@override String get clearDates => 'Изчистване на датите';
	@override String get playedHint => 'Епизодите се броят отделно. Времето на възпроизвеждане не показва дали заглавието е завършено.';
	@override String get allHistory => 'Преглед на цялата история';
	@override String get overview => 'Общ преглед';
}

// Path: search
class _Translations$search$bg extends Translations$search$en {
	_Translations$search$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get bestMatch => 'Най-добро съвпадение';
	@override String get voice => 'Гласово търсене';
	@override String get hint => 'Търсене на филми, сериали, музика...';
	@override String get tryDifferentTerm => 'Опитайте с различна дума за търсене';
	@override String get searchYourMedia => 'Търсете в медийното си съдържание';
	@override String get enterTitleActorOrKeyword => 'Въведете заглавие, актьор или ключова дума';
	@override String get people => 'хора';
	@override String get recentSearches => 'Последни търсения';
	@override String get clearHistory => 'Изчистване на историята';
}

// Path: hotkeys
class _Translations$hotkeys$bg extends Translations$hotkeys$en {
	_Translations$hotkeys$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String setShortcutFor({required Object actionName}) => 'Задай клавишна комбинация за ${actionName}';
	@override String get clearShortcut => 'Изчисти клавишната комбинация';
	@override String get noShortcutSet => 'Няма зададена клавишна комбинация';
	@override String get currentShortcut => 'Текуща комбинация:';
	@override String get pressToRecord => 'Избери, за да запишеш клавишна комбинация';
	@override String get recordingShortcut => 'Натисни клавишната комбинация сега';
	@override late final _Translations$hotkeys$actions$bg actions = _Translations$hotkeys$actions$bg._(_root);
}

// Path: fileInfo
class _Translations$fileInfo$bg extends Translations$fileInfo$en {
	_Translations$fileInfo$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Информация за файла';
	@override String get overview => 'Общ преглед';
	@override String get video => 'Видео';
	@override String get audio => 'Аудио';
	@override String get subtitles => 'Субтитри';
	@override String get images => 'Вградени изображения';
	@override String get dataStreams => 'Потоци от данни';
	@override String get lyrics => 'Текстове на песни';
	@override String get file => 'Файл';
	@override String get attachments => 'Прикачени файлове';
	@override String get delivery => 'Доставка';
	@override String versionCounter({required Object index, required Object count}) => 'Версия ${index} от ${count}';
	@override String fileCounter({required Object index, required Object count}) => 'Файл ${index} от ${count}';
	@override String get noStreams => 'Сървърът не е отчел потоци за този файл.';
	@override String get copyPath => 'Копирай пътя';
	@override String get pathCopied => 'Пътят на файла е копиран';
	@override String get codec => 'Кодек';
	@override String get codecTag => 'Етикет на кодека';
	@override String get resolution => 'Резолюция';
	@override String get codedResolution => 'Кодирана разделителна способност';
	@override String get bitrate => 'Битрейт';
	@override String get frameRate => 'Кадрова честота';
	@override String get rotation => 'Завъртане';
	@override String get comment => 'Коментар';
	@override String get audioDescription => 'Аудио описание';
	@override String get headerCompression => 'Компресия на заглавката';
	@override String get sidecarFile => 'Сайдкар файл';
	@override String get transportTimestamp => 'Времева отметка на транспорта';
	@override String get displayOffset => 'Отместване при показване';
	@override String get previewFailureCode => 'Код на грешка при прегледа';
	@override String get previewRetries => 'Опити при прегледа';
	@override String get aspectRatio => 'Съотношение на страните';
	@override String get pixelAspectRatio => 'Съотношение на пиксела';
	@override String get profile => 'Профил';
	@override String get level => 'Ниво';
	@override String get bitDepth => 'Битова дълбочина';
	@override String get pixelFormat => 'Формат на пикселите';
	@override String get colorSpace => 'Цветово пространство';
	@override String get colorRange => 'Цветови диапазон';
	@override String get colorPrimaries => 'Основни цветове';
	@override String get colorTransfer => 'Цветов трансфер';
	@override String get chromaSubsampling => 'Цветова субдискретизация';
	@override String get chromaLocation => 'Позиция на хрома';
	@override String get scanType => 'Тип на сканиране';
	@override String get interlaced => 'С преплетени редове';
	@override String get anamorphic => 'Анаморфен';
	@override String get referenceFrames => 'Референтни кадри';
	@override String get dynamicRange => 'Динамичен обхват';
	@override String get dolbyVision => 'Dolby Vision';
	@override String get dolbyVisionLevel => 'Ниво на Dolby Vision';
	@override String get dolbyVisionVersion => 'Версия на Dolby Vision';
	@override String get dolbyVisionLayers => 'Слоеве на Dolby Vision';
	@override String get baseLayerCompatibility => 'Съвместимост на базовия слой';
	@override String get avcBitstream => 'AVC битов поток';
	@override String get nalLengthSize => 'Размер на дължината на NAL';
	@override String get scalingMatrix => 'Персонализирана матрица за мащабиране';
	@override String get streamIdentifier => 'Идентификатор на потока';
	@override String get streamIndex => 'Индекс на потока';
	@override String get streamId => 'ID на потока';
	@override String get language => 'Език';
	@override String get languageCode => 'Код на езика';
	@override String get streamTitle => 'Заглавие на пистата';
	@override String get channels => 'Канали';
	@override String get sampleRate => 'Честота на дискретизация';
	@override String get spatialAudio => 'Пространствено аудио';
	@override String get textBased => 'Текстов';
	@override String get subtitleFormat => 'Сайдкар формат';
	@override String get provider => 'Доставчик';
	@override String get matchScore => 'Степен на съвпадение';
	@override String get externalDelivery => 'Може да се предоставя отделно';
	@override String get sidecarPath => 'Път на сайдкар файла';
	@override String get sourceStream => 'Копирано от';
	@override String get temporary => 'Временен';
	@override String get timeBase => 'Времева база';
	@override String get overallBitrate => 'Общ битрейт';
	@override String get path => 'Път';
	@override String get fileName => 'Име на файла';
	@override String get size => 'Размер';
	@override String get totalSize => 'Общ размер';
	@override String get container => 'Контейнер';
	@override String get duration => 'Продължителност';
	@override String get previewThumbnails => 'Миниатюри за преглед';
	@override String get previewIndex => 'Индекс на прегледа';
	@override String get packetLength => 'Дължина на пакета';
	@override String get filePresent => 'Файлът е наличен';
	@override String get fileReadable => 'Четим от сървъра';
	@override String get streamPath => 'Път на потока';
	@override String get optimizedForStreaming => 'Оптимизирано за стрийминг';
	@override String get has64bitOffsets => '64-битови отмествания';
	@override String get protocol => 'Протокол';
	@override String get mediaType => 'Тип медия';
	@override String get sourceKind => 'Вид източник';
	@override String get optimizedVersion => 'Оптимизирана версия';
	@override String get optimizationTarget => 'Цел на оптимизацията';
	@override String get deletedAt => 'Изтрит';
	@override String get remoteSource => 'Отдалечен източник';
	@override String get infiniteStream => 'Безкраен поток';
	@override String get directPlay => 'Директно възпроизвеждане';
	@override String get directStream => 'Директен поток';
	@override String get transcoding => 'Транскодиране';
	@override String get etag => 'ETag';
	@override String get versionId => 'ID на версията';
	@override String get fileId => 'ID на файла';
	@override String get defaultAudioTrack => 'Звукова пътека по подразбиране';
	@override String get defaultSubtitleTrack => 'Субтитри по подразбиране';
	@override String get subtitlesOff => 'Изкл.';
	@override String get flagDefault => 'По подразбиране';
	@override String get flagForced => 'Принудителни';
	@override String get flagSelected => 'Избран';
	@override String get flagExternal => 'Външен';
	@override String get flagHearingImpaired => 'За хора с увреден слух';
	@override String get flagDub => 'Дублаж';
	@override String get flagOriginal => 'Оригинал';
	@override String get channelsMono => 'Моно';
	@override String dolbyVisionProfile({required Object profile}) => 'Профил ${profile}';
}

// Path: mediaMenu
class _Translations$mediaMenu$bg extends Translations$mediaMenu$en {
	_Translations$mediaMenu$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get markAsWatched => 'Маркирай като гледано';
	@override String get markAsUnwatched => 'Маркирай като негледано';
	@override String get clearProgress => 'Ясен напредък';
	@override String get removeFromContinueWatching => 'Премахни от продължаване на гледането';
	@override String get viewDetails => 'Виж подробности';
	@override String get goToSeries => 'Към сериала';
	@override String get shufflePlay => 'Разбъркано възпроизвеждане';
	@override String get shuffleNotAvailableOffline => 'Разбърканото възпроизвеждане не е налично офлайн';
	@override String get fileInfo => 'Информация за файла';
	@override String get deleteEpisodeFromServer => 'Изтрий епизода от сървъра';
	@override String get deleteSeasonFromServer => 'Изтрий сезона от сървъра';
	@override String get deleteShowFromServer => 'Изтрий сериала от сървъра';
	@override String get deleteMovieFromServer => 'Изтрий филма от сървъра';
	@override String get deleteEpisodeTitle => 'Да изтрия ли този епизод?';
	@override String get deleteSeasonTitle => 'Да изтрия ли този сезон?';
	@override String get deleteShowTitle => 'Да изтрия ли този сериал?';
	@override String get deleteMovieTitle => 'Да изтрия ли този филм?';
	@override String get deleteEpisodeConfirm => 'Изтрий епизода';
	@override String get deleteSeasonConfirm => 'Изтрий сезона';
	@override String get deleteShowConfirm => 'Изтрий сериала';
	@override String get deleteMovieConfirm => 'Изтрий филма';
	@override String get deleteAnyway => 'Изтрий въпреки това';
	@override String confirmDeleteTarget({required Object title}) => 'Завинаги да изтрия ли ${title} от сървъра ви?';
	@override String get deleteMultipleWarning => 'Това включва всички епизоди и техните файлове.';
	@override String deleteEpisodeCountWarning({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n,
		one: 'Това изтрива целия ${n} епизод в него, както и файла му.',
		other: 'Това изтрива всичките ${n} епизода в него, както и техните файлове.',
	);
	@override String deleteMultiPartWarning({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n,
		one: 'Този елемент се съхранява като ${n} файл, който ще бъде изтрит.',
		other: 'Този елемент се съхранява в ${n} файла и всички те ще бъдат изтрити.',
	);
	@override String deleteSharedFileHeading({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n,
		one: '${n} друг епизод се съхранява в същия файл и също ще бъде изтрит:',
		other: '${n} други епизода се съхраняват в същия файл и също ще бъдат изтрити:',
	);
	@override String get deleteScopeUnverifiedProbeFailed => 'Luroka не успя да провери кои файлове ще бъдат премахнати, така че може да изтрие повече от посочения по-горе елемент. Откажете и опитайте отново, или изтрийте въпреки това.';
	@override String get deleteScopeUnverifiedNoFileInfo => 'Сървърът ви не предостави данни за файловете на този елемент, така че Luroka не може да провери кои файлове ще бъдат премахнати. Може да изтрие повече от посочения по-горе елемент.';
	@override String get mediaDeletedSuccessfully => 'Елементът е изтрит успешно';
	@override String get mediaFailedToDelete => 'Неуспешно изтриване на елемента';
	@override String get rate => 'Оцени';
	@override String get playFromBeginning => 'Пусни от началото';
	@override String get playVersion => 'Пусни версия...';
	@override String get removeFromNextUp => 'Премахване от следващите';
}

// Path: rateSheet
class _Translations$rateSheet$bg extends Translations$rateSheet$en {
	_Translations$rateSheet$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Оцени';
	@override String get server => 'Сървър';
	@override String get favorite => 'Добави в любими';
	@override String get favorited => 'Добавено в любими';
	@override String get saved => 'Запазено';
	@override String get notAvailable => 'Няма намерено съвпадение';
	@override String get noConnectedServices => 'Свържи услуга от настройките, за да оценяваш и в нея.';
	@override String get addFavorite => 'Добавяне в любими';
	@override String get removeFavorite => 'Премахване от любими';
}

// Path: accessibility
class _Translations$accessibility$bg extends Translations$accessibility$en {
	_Translations$accessibility$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String mediaCardMovie({required Object title}) => '${title}, филм';
	@override String mediaCardShow({required Object title}) => '${title}, ТВ сериал';
	@override String mediaCardEpisode({required Object title, required Object episodeInfo}) => '${title}, ${episodeInfo}';
	@override String mediaCardSeason({required Object title, required Object seasonInfo}) => '${title}, ${seasonInfo}';
	@override String get mediaCardWatched => 'гледано';
	@override String mediaCardPartiallyWatched({required Object percent}) => '${percent} процента изгледано';
	@override String get mediaCardUnwatched => 'негледано';
	@override String get tapToPlay => 'Докосни за възпроизвеждане';
	@override String get decrease => 'Намали';
	@override String get increase => 'Увеличи';
	@override String decreaseValue({required Object label}) => 'Намали ${label}';
	@override String increaseValue({required Object label}) => 'Увеличи ${label}';
	@override String get hue => 'Нюанс';
	@override String get saturation => 'Наситеност';
	@override String get brightness => 'Яркост';
	@override String get hexColor => 'Шестнадесетичен цвят';
	@override String get expandText => 'Разгъни текста';
	@override String get collapseText => 'Свий текста';
	@override String get alphabetNavigation => 'Навигация по азбуката';
	@override String get alphabetScrollHint => 'Плъзни нагоре или надолу, за да преминеш към друга буква';
	@override String rowColumnPosition({required Object row, required Object rowCount, required Object column, required Object columnCount}) => 'Ред ${row} от ${rowCount}, колона ${column} от ${columnCount}';
	@override String rowPosition({required Object row, required Object rowCount}) => 'Ред ${row} от ${rowCount}';
	@override String get autoScrollPlay => 'Пусни автоматичното превъртане';
	@override String get autoScrollPause => 'Пауза на автоматичното превъртане';
	@override String get hueShort => 'H';
	@override String get saturationShort => 'S';
	@override String get valueShort => 'V';
}

// Path: tooltips
class _Translations$tooltips$bg extends Translations$tooltips$en {
	_Translations$tooltips$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get shufflePlay => 'Разбъркано възпроизвеждане';
	@override String get playTrailer => 'Пусни трейлър';
	@override String get markAsWatched => 'Маркирай като гледано';
	@override String get markAsUnwatched => 'Маркирай като негледано';
}

// Path: audioTracks
class _Translations$audioTracks$bg extends Translations$audioTracks$en {
	_Translations$audioTracks$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String track({required Object n}) => 'Аудиопътечка ${n}';
}

// Path: videoControls
class _Translations$videoControls$bg extends Translations$videoControls$en {
	_Translations$videoControls$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get audioLabel => 'Аудио';
	@override String get subtitlesLabel => 'Субтитри';
	@override String addTime({required Object amount, required Object unit}) => '+${amount}${unit}';
	@override String get letterbox => 'Черни ленти';
	@override String get fillScreen => 'Запълни екрана';
	@override String get stretch => 'Разтегни';
	@override String get lockRotation => 'Заключи завъртането';
	@override String get unlockRotation => 'Отключи завъртането';
	@override String get timerActive => 'Таймерът е активен';
	@override String playbackWillPauseIn({required Object duration}) => 'Възпроизвеждането ще спре след ${duration}';
	@override String get sleepTimerEndOfVideo => 'Край на текущото видео';
	@override String get sleepTimerStopAtHeader => 'Спиране при';
	@override String get sleepTimerDurationHeader => 'Таймер';
	@override String get playbackWillPauseAtEnd => 'Възпроизвеждането ще спре в края на това видео';
	@override String get stillWatching => 'Още ли гледате?';
	@override String pausingIn({required Object seconds}) => 'Пауза след ${seconds} сек.';
	@override String get continueWatching => 'Продължи';
	@override String get autoPlayNext => 'Автоматично пусни следващото';
	@override String get playNext => 'Пусни следващото';
	@override String get playButton => 'Пусни';
	@override String get pauseButton => 'Пауза';
	@override String get playbackPaused => 'На пауза';
	@override String get playbackResumed => 'Възпроизвежда се';
	@override String get loadingVideo => 'Зареждане на видеото';
	@override String get showPlaybackControls => 'Покажи контролите за възпроизвеждане';
	@override String get hidePlaybackControls => 'Скрий контролите за възпроизвеждане';
	@override String seekBackwardButton({required Object seconds}) => 'Превърти назад ${seconds} секунди';
	@override String seekForwardButton({required Object seconds}) => 'Превърти напред ${seconds} секунди';
	@override String get previousButton => 'Предишен епизод';
	@override String get nextButton => 'Следващ епизод';
	@override String get previousChapterButton => 'Предишна глава';
	@override String get nextChapterButton => 'Следваща глава';
	@override String get muteButton => 'Заглуши';
	@override String get unmuteButton => 'Включи звука';
	@override String get settingsButton => 'Настройки на възпроизвеждането';
	@override String get infoButton => 'Информация';
	@override String get tracksButton => 'Аудио и субтитри';
	@override String get chaptersButton => 'Глави';
	@override String get versionQualityButton => 'Версия и качество';
	@override String get versionColumnHeader => 'Версия';
	@override String get qualityColumnHeader => 'Качество';
	@override String get qualityOriginal => 'Оригинал';
	@override String qualityPresetLabel({required Object resolution, required Object bitrate}) => '${resolution}p ${bitrate} Mbps';
	@override String qualityBitrateLabel({required Object bitrate}) => '${bitrate} Мбит/с';
	@override String get subtitleOptions => 'Опции за субтитри';
	@override String get transcodeUnavailableFallback => 'Транскодирането не е налично — пуска се оригиналното качество';
	@override String get subtitleUnavailableFallback => 'Избраните субтитри не можаха да се заредят — възпроизвеждането продължава без субтитри';
	@override String get pipButton => 'Режим картина в картината';
	@override String get aspectRatioButton => 'Съотношение на страните';
	@override String get ambientLighting => 'Амбиентно осветление';
	@override String get fullscreenButton => 'Влез на цял екран';
	@override String get exitFullscreenButton => 'Излез от цял екран';
	@override String get alwaysOnTopButton => 'Винаги отгоре';
	@override String get rotationLockButton => 'Заключване на завъртането';
	@override String get lockScreen => 'Заключи екрана';
	@override String get screenLockButton => 'Заключване на екрана';
	@override String get longPressToUnlock => 'Задръж продължително за отключване';
	@override String get timelineSlider => 'Видео времева линия';
	@override String get volumeSlider => 'Ниво на звука';
	@override String endsAt({required Object time}) => 'Свършва в ${time}';
	@override String get pipActive => 'Възпроизвеждане в режим картина в картината';
	@override String get pipFailed => 'Режимът картина в картината не успя да стартира';
	@override String get screenshotSaved => 'Екранната снимка е запазена';
	@override String get screenshotFailed => 'Не можах да направя екранна снимка';
	@override String zoomPercent({required Object percent}) => 'Мащаб ${percent}%';
	@override String volumePercent({required Object percent}) => 'Звук ${percent}%';
	@override late final _Translations$videoControls$pipErrors$bg pipErrors = _Translations$videoControls$pipErrors$bg._(_root);
	@override String get chapters => 'Глави';
	@override String get noChaptersAvailable => 'Няма налични глави';
	@override String get queue => 'Опашка';
	@override String get noQueueItems => 'Няма елементи в опашката';
	@override String get noAudioDevicesAvailable => 'Няма налични аудио устройства';
	@override String get searchSubtitles => 'Търсене на субтитри';
	@override String get language => 'Език';
	@override String get noSubtitlesFound => 'Не са намерени субтитри';
	@override String get subtitleDownloaded => 'Субтитърът е изтеглен';
	@override String get subtitleDownloadedNotApplied => 'Субтитрите са изтеглени, но не можаха да бъдат избрани';
	@override String get subtitleDownloadFailed => 'Неуспешно изтегляне на субтитър';
	@override String get searchLanguages => 'Търсене на езици...';
	@override String get skipIntro => 'Пропусни интрото';
	@override String get skipCredits => 'Пропусни надписите';
	@override String get nextEpisode => 'Следващ епизод';
	@override String subtitleTrack({required Object n}) => 'Пътечка ${n}';
	@override String subtitleFile({required Object name}) => 'Субтитри ${name}';
	@override String forcedTrack({required Object label}) => '${label} (Принудителни)';
	@override String get osdSubtitlesOff => 'Субтитри: изкл.';
	@override String osdSubtitles({required Object track}) => 'Субтитри: ${track}';
	@override String osdAudio({required Object track}) => 'Аудио: ${track}';
}

// Path: messages
class _Translations$messages$bg extends Translations$messages$en {
	_Translations$messages$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get markedAsWatched => 'Маркирано като гледано';
	@override String get markedAsUnwatched => 'Маркирано като негледано';
	@override String get markedAsWatchedOffline => 'Маркирано като гледано (ще се синхронизира, когато сте онлайн)';
	@override String get markedAsUnwatchedOffline => 'Маркирано като негледано (ще се синхронизира, когато сте онлайн)';
	@override String autoRemovedWatchedDownload({required Object title}) => 'Автоматично премахнато: ${title}';
	@override String autoRemovedWatchedDownloads({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n,
		one: 'Автоматично премахнато ${n} гледано изтегляне',
		other: 'Автоматично премахнати ${n} гледани изтегляния',
	);
	@override String get removedFromContinueWatching => 'Премахнато от продължаване на гледането';
	@override String errorLoading({required Object error}) => 'Грешка: ${error}';
	@override String get searchPartialResults => 'Някои медийни сървъри не можаха да бъдат претърсени. Показват се наличните резултати.';
	@override String get streamInterrupted => 'Потокът прекъсна. Натиснете „Пусни“ или превъртете, за да опитате отново.';
	@override String get liveStreamInterrupted => 'Потокът на живо прекъсна. Натиснете „Пусни“, за да опитате отново.';
	@override String get fileInfoNotAvailable => 'Информацията за файла не е налична';
	@override String get playbackAuthenticationRequired => 'Влезте отново в медийния сървър, за да възпроизведете този елемент.';
	@override String get playbackServerUnavailable => 'Медийният сървър не е достъпен. Опитайте отново по-късно.';
	@override String get playbackDataInvalid => 'Сървърът върна невалидна информация за възпроизвеждането.';
	@override String get playbackCancelled => 'Възпроизвеждането беше отменено.';
	@override String get playbackFailed => 'Възпроизвеждането не можа да бъде стартирано.';
	@override String playbackFailedDetail({required Object error}) => 'Възпроизвеждането не можа да бъде стартирано: ${error}';
	@override String get audioOutputFailed => 'Аудио изходът спря да отговаря. Проверете аудио връзката на телевизора или приемника; ако и други приложения нямат звук, рестартирайте устройството.';
	@override String get mediaUnavailable => 'Това съдържание вече не е налично.';
	@override String errorLoadingFileInfo({required Object error}) => 'Грешка при зареждане на информация за файла: ${error}';
	@override String get errorLoadingSeries => 'Грешка при зареждане на сериала';
	@override String get musicNotSupported => 'Възпроизвеждането на музика все още не се поддържа';
	@override String get noDescriptionAvailable => 'Няма налично описание';
	@override String get noProfilesAvailable => 'Няма налични профили';
	@override String get contactAdminForProfiles => 'Свържете се с администратора на сървъра, за да добави профили';
	@override String get unableToDetermineLibrarySection => 'Не може да се определи секцията на библиотеката за този елемент';
	@override String get logsCleared => 'Логовете са изчистени';
	@override String get logsCopied => 'Логовете са копирани в клипборда';
	@override String get noLogsAvailable => 'Няма налични логове';
	@override String libraryScanning({required Object title}) => 'Сканиране на "${title}"...';
	@override String libraryScanStarted({required Object title}) => 'Сканирането на библиотеката е стартирано за "${title}"';
	@override String libraryScanFailed({required Object error}) => 'Неуспешно сканиране на библиотеката: ${error}';
	@override String metadataRefreshing({required Object title}) => 'Опресняване на метаданни за "${title}"...';
	@override String metadataRefreshStarted({required Object title}) => 'Опресняването на метаданни е стартирано за "${title}"';
	@override String metadataRefreshFailed({required Object error}) => 'Неуспешно опресняване на метаданни: ${error}';
	@override String get logoutConfirm => 'Сигурни ли сте, че искате да излезете?';
	@override String get logoutDeviceConfirm => 'Излезте от Luroka на това устройство? Всички профили, включително профили за деца, сървърни акаунти и изтеглени медии ще бъдат премахнати от това устройство. Можете да влезете отново по-късно.';
	@override String get noSeasonsFound => 'Не са намерени сезони';
	@override String get seasonsLoadFailed => 'Неуспешно зареждане на сезони';
	@override String get noEpisodesFound => 'Не са намерени епизоди в първия сезон';
	@override String get noEpisodesFoundGeneral => 'Не са намерени епизоди';
	@override String get episodesLoadFailed => 'Неуспешно зареждане на епизоди';
	@override String get noResultsFound => 'Няма намерени резултати';
	@override String sleepTimerSet({required Object label}) => 'Таймерът за заспиване е зададен за ${label}';
	@override String get noItemsAvailable => 'Няма налични елементи';
	@override String get failedToCreatePlayQueueNoItems => 'Неуспешно създаване на опашка за възпроизвеждане - няма елементи';
	@override String failedPlayback({required Object action, required Object error}) => 'Неуспешно ${action}: ${error}';
	@override String get switchingToCompatiblePlayer => 'Превключване към съвместим плейър...';
	@override String get serverLimitTitle => 'Възпроизвеждането е неуспешно';
	@override String get serverLimitBody => 'Грешка на сървъра (HTTP 500). Вероятно лимит за пропускателна способност/транскодиране е отхвърлил тази сесия. Помолете собственика да го коригира.';
	@override String get mediaUnreadableTitle => 'Файлът е недостъпен';
	@override String get mediaUnreadableBody => 'Сървърът намери този елемент, но не можа да прочете файла му (HTTP 404). Файлът вероятно е бил преместен, изтрит или хранилището му е офлайн. Помолете собственика на сървъра да провери файла и да сканира отново библиотеката.';
	@override String get serverBusyTitle => 'Потокът не е наличен';
	@override String get serverBusyBody => 'Сървърът многократно отказа да предава този файл поточно (HTTP 503). Възможно е да се рестартира, да е зает или хранилището на файла да е офлайн. Опитайте отново след малко — ако проблемът продължи, помолете собственика на сървъра да провери сървъра и хранилището на файла.';
	@override String get playbackNotAllowedTitle => 'Възпроизвеждането не е разрешено';
	@override String get playbackNotAllowedBody => 'Сървърът отказа да предава този елемент поточно (HTTP 403). Възможно е профилът ви да няма разрешение да го възпроизвежда или сървърът да позволява възпроизвеждане само в локалната си мрежа.';
	@override String get logsUploaded => 'Логовете са качени';
	@override String get logsUploadFailed => 'Неуспешно качване на логовете';
	@override String get logId => 'ID на лога';
	@override String get burnedSubtitlesUseMenu => 'Субтитрите са вградени в този поток. Променете ги от менюто за субтитри.';
	@override String get noVideoUrl => 'Няма наличен URL за видеото';
	@override String get playbackNoMediaSources => 'Сървърът не върна медийни източници, годни за възпроизвеждане';
	@override String get playbackDataNotPrepared => 'Възпроизвеждането беше стартирано, преди данните за него да са готови';
	@override String get streamSelectionUnavailable => 'Изборът на потоци не е наличен за този източник';
	@override String get streamSelectionFailed => 'Избраните потоци не можаха да бъдат приложени';
	@override String get trackSelectionNotRemembered => 'Този избор на пътечка важи само за текущото възпроизвеждане.';
	@override String get serverUnavailableForProfile => 'Няма наличен сървър за активния профил';
	@override String get logSupportReference => 'Референтен номер за поддръжка';
	@override String get copyFullLogId => 'Копиране на пълния идентификатор на журнала';
}

// Path: sourceLibraries
class _Translations$sourceLibraries$bg extends Translations$sourceLibraries$en {
	_Translations$sourceLibraries$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Вашите сървъри и библиотеки';
	@override String get description => 'Изберете библиотеките, които Luroka използва за Начало, търсене, наличност на Открий и Studios. Редът на началния ред се персонализира отделно.';
	@override String get partial => 'Някои сървъри не можаха да бъдат проверени. Вашите запазени избори за тези библиотеки се запазват. Опреснете, за да опитате отново.';
	@override String get loadFailed => 'Вашите библиотеки не можаха да бъдат заредени. Проверете връзката и опитайте отново.';
	@override String get notSelected => 'Не е налично в избраните от вас библиотеки.';
	@override String get checkOthers => 'Проверете други свързани източници';
	@override String get otherSources => 'Налично на други свързани източници';
	@override String get playOnce => 'Играйте веднъж';
	@override String get includeLibrary => 'Включете тази библиотека';
	@override String get noOthers => 'Няма намерени копия на други свързани източници.';
	@override String get chooseOne => 'Изберете поне една библиотека, за да продължите.';
}

// Path: subtitlingStyling
class _Translations$subtitlingStyling$bg extends Translations$subtitlingStyling$en {
	_Translations$subtitlingStyling$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get text => 'Текст';
	@override String get border => 'Контур';
	@override String get background => 'Фон';
	@override String get fontSize => 'Размер на шрифта';
	@override String get textColor => 'Цвят на текста';
	@override String get borderSize => 'Дебелина на контура';
	@override String get borderColor => 'Цвят на контура';
	@override String get backgroundOpacity => 'Непрозрачност на фона';
	@override String get backgroundColor => 'Цвят на фона';
	@override String get position => 'Позиция';
	@override String get assOverride => 'Промяна на ASS стиловете';
	@override String get overrideScale => 'Мащабиране';
	@override String get overrideForce => 'Принудително';
	@override String get overrideStrip => 'Премахване на стиловете';
	@override String get positionTop => 'Горе';
	@override String get positionBottom => 'Долу';
	@override String get useMargins => 'Използвай полетата';
	@override String get useMarginsDescription => 'Позволява текстовите субтитри да се показват в пространството извън видеото. Стилизираните субтитри могат да запазят оригиналното си разположение.';
	@override String get anchorToScreen => 'Закрепване към екрана';
	@override String get anchorToScreenDescription => 'Показва текстовите субтитри в черните ленти под широкоекранното видео';
	@override String get bold => 'Получер';
	@override String get italic => 'Курсив';
	@override String get renderResolution => 'Резолюция на изобразяване';
	@override String get renderResolutionScreen => 'Резолюция на екрана';
	@override String get renderResolutionVideo => 'Резолюция на видеото';
}

// Path: mpvConfig
class _Translations$mpvConfig$bg extends Translations$mpvConfig$en {
	_Translations$mpvConfig$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'mpv.conf';
	@override String get description => 'Разширени настройки на видео плейъра';
	@override String get presets => 'Пресети';
	@override String get noPresets => 'Няма запазени пресети';
	@override String get saveAsPreset => 'Запази като пресет...';
	@override String get presetName => 'Име на пресет';
	@override String get presetNameHint => 'Въведете име за този пресет';
	@override String get loadPreset => 'Зареди';
	@override String get deletePreset => 'Изтрий';
	@override String get presetSaved => 'Пресетът е запазен';
	@override String get presetLoaded => 'Пресетът е зареден';
	@override String get presetDeleted => 'Пресетът е изтрит';
	@override String get confirmDeletePreset => 'Сигурни ли сте, че искате да изтриете този пресет?';
	@override String get configPlaceholder => 'gpu-api=vulkan\nhwdec=auto\n# comment';
	@override String get lineHint => 'option=value';
	@override String get addLine => 'Добави ред';
	@override String get removeLine => 'Премахни ред';
	@override String get embeddedVoHint => 'vo, gpu-context и gpu-api се игнорират на Linux: вграденото видео винаги се рендерира през vo=libmpv върху видео равнината, а gpu-next (който е нужен за compute шейдъри като ArtCNN) не може да работи вградено.';
}

// Path: dialog
class _Translations$dialog$bg extends Translations$dialog$en {
	_Translations$dialog$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get confirmAction => 'Потвърждение на действие';
}

// Path: profiles
class _Translations$profiles$bg extends Translations$profiles$en {
	_Translations$profiles$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get manageProfiles => 'Управление на профили';
	@override String get quickAccess => 'Бърз достъп';
	@override String get signOutDevice => 'Излезте от това устройство';
	@override String get addLurokaProfile => 'Добавете Luroka профил';
	@override String get switchingProfile => 'Смяна на профил…';
	@override String get deleteThisProfileTitle => 'Да се изтрие ли този профил?';
	@override String deleteThisProfileMessage({required Object displayName}) => 'Премахване на ${displayName}. Връзките не се засягат.';
	@override String get active => 'Активен';
	@override String get manage => 'Управление';
	@override String get delete => 'Изтрий';
	@override String get signOut => 'Изход';
	@override String get signOutPlexTitle => 'Изход от Plex?';
	@override String signOutPlexMessage({required Object displayName}) => 'Премахване на ${displayName} и всички Plex Home потребители? Можете да влезете отново по всяко време.';
	@override String get signOutPlexDeleteDownloads => 'Също така изтрийте изтеглянията';
	@override String get signOutPlexDeleteDownloadsDescription => 'В противен случай те остават на това устройство и се връщат, когато влезете отново в този акаунт.';
	@override String get signedOutPlex => 'Излязохте от Plex.';
	@override String get signOutFailed => 'Изходът е неуспешен.';
	@override String get sectionTitle => 'Профили';
	@override String get summarySingle => 'Добавете профили, за да комбинирате управлявани потребители и локални идентичности';
	@override String summaryMultipleWithActive({required Object count, required Object activeName}) => '${count} профила · активен: ${activeName}';
	@override String summaryMultiple({required Object count}) => '${count} профила';
	@override String get removeConnectionTitle => 'Да се премахне ли връзката?';
	@override String removeConnectionMessage({required Object displayName, required Object connectionLabel}) => 'Премахване на достъпа на ${displayName} до ${connectionLabel}. Другите профили го запазват.';
	@override String get deleteProfileTitle => 'Да се изтрие ли профилът?';
	@override String deleteProfileMessage({required Object displayName}) => 'Премахване на ${displayName} и неговите връзки. Сървърите остават налични.';
	@override String get profileNameLabel => 'Име на профила';
	@override String get pinProtectionLabel => 'PIN защита';
	@override String get pinManagedByPlex => 'PIN-ът се управлява от Plex. Редактирайте го в plex.tv.';
	@override String get noPinSetEditOnPlex => 'Няма зададен PIN. За да изисквате PIN, редактирайте домашния потребител в plex.tv.';
	@override String get setPin => 'Задай PIN';
	@override String get setPinTitle => 'Задай PIN';
	@override String get confirmPinTitle => 'Потвърди PIN';
	@override String get pinSet => 'PIN-ът е зададен';
	@override String get changePin => 'Промени';
	@override String get removePin => 'Премахни';
	@override String get connectionsLabel => 'Връзки';
	@override String get add => 'Добави';
	@override String get deleteProfileButton => 'Изтрий профил';
	@override String get noConnectionsHint => 'Няма връзки — добавете такава, за да използвате този профил.';
	@override String get noConnections => 'Няма връзки';
	@override String get plexHomeAccount => 'Plex Home акаунт';
	@override String plexAccountChip({required Object account}) => 'Plex акаунт: ${account}';
	@override String plexAccountUserChip({required Object user, required Object account}) => '${user} през ${account}';
	@override String get connectionDefault => 'По подразбиране';
	@override String connectionAs({required Object displayName}) => 'като ${displayName}';
	@override String get makeDefault => 'Направи по подразбиране';
	@override String get removeConnection => 'Премахни';
	@override String get profileRenamed => 'Профилът е преименуван.';
	@override String borrowAddTo({required Object displayName}) => 'Добави към ${displayName}';
	@override String get borrowExplain => 'Използвай връзка от друг профил. PIN-защитените профили изискват PIN.';
	@override String get borrowEmpty => 'Все още няма какво да се използва.';
	@override String get borrowEmptySubtitle => 'Първо свържете Plex, Jellyfin или Emby към друг профил.';
	@override String get borrowLoadFailed => 'Наличните връзки не можаха да бъдат заредени. Опитайте отново.';
	@override String borrowFromProfile({required Object displayName}) => 'От ${displayName}';
	@override String get borrowConnectionBorrowed => 'Връзката е използвана.';
	@override String get borrowFailed => 'Неуспешно използване на връзка.';
	@override String get incorrectPin => 'Неправилен PIN.';
	@override String get incorrectPinTryAgain => 'Неправилен PIN. Опитайте отново.';
	@override String get sourceProfileMissingParentAccount => 'Изходният профил няма родителски акаунт.';
	@override String get failedToLoadHomeUsers => 'Потребителите на Plex Home не можаха да бъдат заредени. Проверете връзката си и опитайте отново.';
	@override String get failedToVerifyPin => 'Неуспешна проверка на PIN.';
	@override String get newProfile => 'Нов профил';
	@override String get profileNameHint => 'напр. Гости, Деца, Семейна стая';
	@override String get pinProtectionOptional => 'PIN защита (по желание)';
	@override String get pinExplain => 'Изисква се 4-цифрен PIN за смяна на профили.';
	@override String get continueButton => 'Продължи';
	@override String get pinsDontMatch => 'PIN кодовете не съвпадат';
	@override String get tokenIdentityMismatch => 'Токенът на профила в Plex съответства на неочакван сървър';
}

// Path: connections
class _Translations$connections$bg extends Translations$connections$en {
	_Translations$connections$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get sectionTitle => 'Връзки';
	@override String get addConnection => 'Добави връзка';
	@override String get addConnectionSubtitleNoProfile => 'Влезте с Plex или свържете Jellyfin или Emby сървър';
	@override String addConnectionSubtitleScoped({required Object displayName}) => 'Добави към ${displayName}: Plex, Jellyfin, Emby или връзка от друг профил';
	@override String sessionExpiredOne({required Object name}) => 'Сесията за ${name} е изтекла';
	@override String sessionExpiredMany({required Object count}) => 'Сесиите за ${count} сървъра са изтекли';
	@override String accessDeniedOne({required Object name}) => '${name} отказа достъп за този профил';
	@override String accessDeniedMany({required Object count}) => '${count} сървъра отказаха достъп за този профил';
	@override String get signInAgain => 'Влез отново';
	@override String editMediaBrowserTitle({required Object product}) => 'Редактирай връзката с ${product}';
	@override String editMediaBrowserIntro({required Object serverName}) => 'Добавете или премахнете URL адреси за ${serverName}. Luroka ще използва достъпния URL адрес с най-ниска латентност.';
}

// Path: serversAccounts
class _Translations$serversAccounts$bg extends Translations$serversAccounts$en {
	_Translations$serversAccounts$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Сървъри и акаунти';
	@override String get subtitle => 'Състояние на влизане за вашите Plex, Jellyfin и Emby сървъри';
	@override String get online => 'Онлайн';
	@override String get offline => 'Офлайн';
	@override String get unknown => 'Не сте влезли тук';
	@override String get usedByNone => 'Не се използва от нито един профил';
	@override String usedByOne({required Object name}) => 'Използва се от ${name}';
	@override String usedByMany({required Object name, required Object count}) => 'Използва се от ${name} и ${count} повече';
	@override String serversOnline({required Object online, required Object total}) => '${online} от ${total} сървъри онлайн';
	@override String get noServers => 'Все още нищо не е свързано. Добавете вашия Plex акаунт или Jellyfin или Emby сървър.';
	@override String get editUrls => 'Редактирайте URL адресите на сървъра';
}

// Path: accountPreferences
class _Translations$accountPreferences$bg extends Translations$accountPreferences$en {
	_Translations$accountPreferences$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get sectionTitle => 'Предпочитания на акаунта';
	@override String hubSubtitleSingle({required Object account}) => 'Опции за аудио, субтитри и библиотека, запазени на ${account}';
	@override String hubSubtitleMultiple({required Object count}) => 'Опции за аудио, субтитри и библиотека, запазени на ${count} акаунта';
	@override String get pickAccount => 'Всеки акаунт съхранява собствени предпочитания. Изберете кой да редактирате.';
	@override String get storedOnAccount => 'Тези опции се записват в сървърния акаунт и се споделят от всеки Luroka профил и приложение, използващи този акаунт, включително на други устройства.';
	@override String get noAccounts => 'Няма акаунти за настройка';
	@override String get noAccountsHint => 'Влезте в Plex или свържете Jellyfin или Emby сървър и предпочитанията, запазени на този акаунт, ще се появят тук.';
	@override String get unavailable => 'Акаунтът не може да бъде достигнат';
	@override String get loadFailed => 'Предпочитанията не можаха да бъдат заредени';
	@override String get noPreference => 'Без предпочитание';
	@override String get notSet => 'Не е зададено';
	@override late final _Translations$accountPreferences$groups$bg groups = _Translations$accountPreferences$groups$bg._(_root);
	@override String get preferredAudioLanguage => 'Предпочитан аудио език';
	@override String get autoSelectAudio => 'Избирай аудио по език';
	@override String get autoSelectAudioDescription => 'При изключено се запазва аудиопътечката, която файлът маркира като подразбираща се.';
	@override String get preferredSubtitleLanguage => 'Предпочитан език за субтитри';
	@override String get subtitleMode => 'Включване на субтитри';
	@override late final _Translations$accountPreferences$subtitleModes$bg subtitleModes = _Translations$accountPreferences$subtitleModes$bg._(_root);
	@override String get subtitleAccessibility => 'SDH субтитри';
	@override late final _Translations$accountPreferences$subtitleAccessibilityOptions$bg subtitleAccessibilityOptions = _Translations$accountPreferences$subtitleAccessibilityOptions$bg._(_root);
	@override String get forcedSubtitles => 'Принудителни субтитри';
	@override late final _Translations$accountPreferences$forcedSubtitleOptions$bg forcedSubtitleOptions = _Translations$accountPreferences$forcedSubtitleOptions$bg._(_root);
	@override String get displayMissingEpisodes => 'Показвай липсващи епизоди';
	@override String get displayMissingEpisodesDescription => 'Изброявай епизоди, за които сървърът знае, но няма файл.';
	@override String get hidePlayedInLatest => 'Скривай изгледаните елементи в „Последни“';
	@override String get hidePlayedInLatestDescription => 'Не включвай вече изгледаните елементи в редовете „Последни“ на сървъра.';
	@override String get displayCollectionsView => 'Показвай изгледа „Колекции“';
	@override String get displayCollectionsViewDescription => 'Предлагай изгледа „Колекции“ на сървъра редом с библиотеките ви.';
	@override String get rewatchingInNextUp => 'Запазвай повторно гледаните сериали в „Следва“';
	@override String get rewatchingInNextUpDescription => 'Когато завършите сериал и го пуснете отново, „Следва“ проследява повторното гледане, вместо да премахва сериала.';
	@override String get watchedIndicator => 'Индикатори за изгледано';
	@override late final _Translations$accountPreferences$watchedIndicatorOptions$bg watchedIndicatorOptions = _Translations$accountPreferences$watchedIndicatorOptions$bg._(_root);
	@override String get mediaReviewsVisibility => 'Оценки и ревюта';
	@override late final _Translations$accountPreferences$mediaReviewsOptions$bg mediaReviewsOptions = _Translations$accountPreferences$mediaReviewsOptions$bg._(_root);
}

// Path: discover
class _Translations$discover$bg extends Translations$discover$en {
	_Translations$discover$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Открий';
	@override String get noContentAvailable => 'Няма налично съдържание';
	@override String get addMediaToLibraries => 'Добавете медия към библиотеките си';
	@override String get continueWatching => 'Продължи гледането';
	@override String continueWatchingIn({required Object library}) => 'Продължи гледането в ${library}';
	@override String get nextUp => 'Следва';
	@override String nextUpIn({required Object library}) => 'Следва в ${library}';
	@override String get recentlyAdded => 'Наскоро добавени';
	@override String recentlyAddedIn({required Object library}) => 'Наскоро добавени в ${library}';
	@override String latestAlbumsIn({required Object library}) => 'Последни албуми в ${library}';
	@override String recentlyPlayedIn({required Object library}) => 'Наскоро възпроизведени в ${library}';
	@override String mostPlayedIn({required Object library}) => 'Най-възпроизвеждани в ${library}';
	@override String playEpisode({required Object season, required Object episode}) => 'S${season}E${episode}';
	@override String get overview => 'Обзор';
	@override String get cast => 'Актьори';
	@override String get extras => 'Трейлъри и екстри';
	@override String get studio => 'Студио';
	@override String get rating => 'Рейтинг';
	@override String get director => 'Режисьор';
	@override String get directors => 'Режисьори';
	@override String get movie => 'Филм';
	@override String get tvShow => 'ТВ сериал';
	@override String minutesLeft({required Object minutes}) => 'Остават ${minutes} мин';
	@override String get moreLikeThis => 'Подобно на това';
	@override String titleCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n,
		one: '${n} заглавие',
		other: '${n} заглавия',
	);
	@override late final _Translations$discover$person$bg person = _Translations$discover$person$bg._(_root);
}

// Path: errors
class _Translations$errors$bg extends Translations$errors$en {
	_Translations$errors$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String searchFailed({required Object error}) => 'Търсенето е неуспешно: ${error}';
	@override String get searchUnavailable => 'Търсенето не можа да достигне до нито един медиен сървър.';
	@override String connectionTimeout({required Object context}) => 'Изтече времето за връзка при зареждане на ${context}';
	@override String get connectionFailed => 'Не може да се осъществи връзка с медиен сървър';
	@override String unableToLoad({required Object context}) => 'Не може да се зареди ${context}. Опитайте отново.';
	@override String get noClientAvailable => 'Няма наличен клиент';
	@override String get pleaseEnterToken => 'Моля, въведете токен';
	@override String get invalidToken => 'Невалиден токен';
	@override String failedToVerifyToken({required Object error}) => 'Неуспешна проверка на токена: ${error}';
	@override String failedToSwitchProfile({required Object displayName}) => 'Неуспешна смяна към ${displayName}';
	@override String failedToDeleteProfile({required Object displayName}) => 'Неуспешно изтриване на ${displayName}';
	@override String get failedToRate => 'Оценката не можа да бъде обновена';
	@override String get reasonTimedOut => 'времето за връзка изтече';
	@override String get reasonUnreachable => 'сървърът не може да бъде достигнат';
	@override String get reasonRefused => 'сървърът отхвърли заявката';
	@override String get reasonNotFound => 'елементът вече не е на сървъра';
	@override String get reasonServerError => 'сървърът докладва грешка';
	@override String get reasonCancelled => 'заявката беше отменена';
	@override String get reasonUnexpected => 'възникна неочаквана грешка';
}

// Path: libraries
class _Translations$libraries$bg extends Translations$libraries$en {
	_Translations$libraries$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get tvLayoutTitle => 'Избор на библиотека на телевизор';
	@override String get tvQuickMenu => 'Бързо меню';
	@override String get tvCinemaShelf => 'Кино рафт';
	@override String get tvPosterGallery => 'Галерия с плакати';
	@override String get tvOpenLibrary => 'Отвори библиотеката';
	@override String tvLibraryPosition({required Object index, required Object total}) => '${index} от ${total}';
	@override String get title => 'Библиотеки';
	@override String get fallbackTitle => 'Библиотека';
	@override String get scanLibraryFiles => 'Сканирай файловете на библиотеката';
	@override String get scanLibrary => 'Сканирай библиотеката';
	@override String get analyze => 'Анализирай';
	@override String get analyzeLibrary => 'Анализирай библиотеката';
	@override String get refreshMetadata => 'Опресни метаданни';
	@override String get emptyTrash => 'Изпразни кошчето';
	@override String emptyingTrash({required Object title}) => 'Изпразване на кошчето за "${title}"...';
	@override String trashEmptied({required Object title}) => 'Кошчето е изпразнено за "${title}"';
	@override String failedToEmptyTrash({required Object error}) => 'Неуспешно изпразване на кошчето: ${error}';
	@override String analyzing({required Object title}) => 'Анализиране на "${title}"...';
	@override String analysisStarted({required Object title}) => 'Анализът е стартиран за "${title}"';
	@override String failedToAnalyze({required Object error}) => 'Неуспешен анализ на библиотеката: ${error}';
	@override String get noLibrariesFound => 'Не са намерени библиотеки';
	@override String get allLibrariesHidden => 'Всички библиотеки са скрити';
	@override String hiddenLibrariesCount({required Object count}) => 'Скрити библиотеки (${count})';
	@override String get thisLibraryIsEmpty => 'Тази библиотека е празна';
	@override String get noItemsMatchFilters => 'Няма елементи, съответстващи на активните филтри';
	@override String get resetFilters => 'Нулирай филтрите';
	@override String get all => 'Всички';
	@override String get clearAll => 'Изчисти всички';
	@override String scanLibraryConfirm({required Object title}) => 'Сигурни ли сте, че искате да сканирате "${title}"?';
	@override String analyzeLibraryConfirm({required Object title}) => 'Сигурни ли сте, че искате да анализирате "${title}"?';
	@override String refreshMetadataConfirm({required Object title}) => 'Сигурни ли сте, че искате да опресните метаданните за "${title}"?';
	@override String emptyTrashConfirm({required Object title}) => 'Сигурни ли сте, че искате да изпразните кошчето за "${title}"?';
	@override String get manageLibraries => 'Управление на библиотеки';
	@override String get sort => 'Сортиране';
	@override String get sortBy => 'Сортирай по';
	@override String get filters => 'Филтри';
	@override String get confirmActionMessage => 'Сигурни ли сте, че искате да извършите това действие?';
	@override String get showLibrary => 'Покажи библиотеката';
	@override String get hideLibrary => 'Скрий библиотеката';
	@override String get libraryOptions => 'Опции на библиотеката';
	@override String get content => 'съдържание на библиотеката';
	@override String get selectLibrary => 'Избери библиотека';
	@override String filtersWithCount({required Object count}) => 'Филтри (${count})';
	@override String get noRecommendations => 'Няма налични препоръки';
	@override String get noCollections => 'Няма колекции в тази библиотека';
	@override String get noFoldersFound => 'Не са намерени папки';
	@override String get folders => 'папки';
	@override late final _Translations$libraries$tabs$bg tabs = _Translations$libraries$tabs$bg._(_root);
	@override late final _Translations$libraries$groupings$bg groupings = _Translations$libraries$groupings$bg._(_root);
	@override late final _Translations$libraries$filterCategories$bg filterCategories = _Translations$libraries$filterCategories$bg._(_root);
	@override late final _Translations$libraries$sortLabels$bg sortLabels = _Translations$libraries$sortLabels$bg._(_root);
	@override late final _Translations$libraries$advancedFilters$bg advancedFilters = _Translations$libraries$advancedFilters$bg._(_root);
}

// Path: about
class _Translations$about$bg extends Translations$about$en {
	_Translations$about$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Относно';
	@override String get openSourceLicenses => 'Лицензи с отворен код';
	@override String versionLabel({required Object version}) => 'Версия ${version}';
	@override String get appDescription => 'Красив клиент за Plex, Jellyfin и Emby, създаден с Flutter';
	@override String get customSource => 'Изходен код';
	@override String get basedOnLuroka => 'Изграден върху кодовата база Plezy';
	@override String get viewLicensesDescription => 'Виж лицензите на библиотеки на трети страни';
	@override String get appSection => 'Приложение';
	@override String get communitySection => 'Общност';
	@override String get creditsSection => 'Кредити';
	@override String get legalSection => 'Законни';
	@override String versionMeta({required Object version, required Object build, required Object platform}) => 'v${version} (${build}) · ${platform}';
	@override String versionMetaNoBuild({required Object version, required Object platform}) => 'v${version} · ${platform}';
	@override String get versionUnavailable => 'Версията не е налична';
	@override String get versionDetails => 'Подробности за версията';
	@override String versionDetailsTitle({required Object version, required Object build}) => 'Luroka ${version} (${build})';
	@override String platformLine({required Object platform}) => 'Платформа: ${platform}';
	@override String deviceLine({required Object model}) => 'Устройство: ${model}';
	@override String packageLine({required Object package}) => 'Опаковка: ${package}';
	@override String localeLine({required Object locale}) => 'Език: ${locale}';
	@override String get copyDetails => 'Копиране на подробности';
	@override String get detailsCopied => 'Подробностите за приложението са копирани';
	@override String get detailsCopyFailed => 'Подробностите за приложението не можаха да се копират';
	@override String get checkForUpdatesDescription => 'Проверете GitHub за по-нова версия';
	@override String get checkingForUpdates => 'Проверка за актуализации...';
	@override String get whatsNew => 'Какво ново';
	@override String get releaseNotesUnavailable => 'Няма налични бележки за изданието.';
	@override String get sourceCodeDescription => 'Luroka в GitHub';
	@override String get reportIssue => 'Докладвайте за проблем';
	@override String get reportIssueDescription => 'Кажете ни какво се обърка';
	@override String get documentation => 'Документация';
	@override String get documentationDescription => 'Бележки за настройка, функции и изграждане';
	@override String get upstreamProjectDescription => 'Проект с отворен код от edde746 и сътрудници';
	@override String get upstreamWebsite => 'Upstream уебсайт';
	@override String get attribution => 'Данни и приписване';
	@override String get attributionDescription => 'Метаданни, оценки и търговски марки';
	@override String get attributionBody => 'Този продукт използва TMDB API, но не е одобрен или сертифициран от TMDB. Списъците с популярност, метаданните и оценките на IMDb се предоставят от Cinemeta. Резултатите запазват своите етикети на източника.';
	@override String get trademarkNotices => 'Plex, Jellyfin, Emby, Trakt, Simkl, MyAnimeList, AniList, TMDB и свързаните марки са търговски марки на съответните им собственици. Luroka не е свързан или одобрен от тях.';
	@override String get privacyPolicy => 'Политика за поверителност';
	@override String get privacyPolicyDescription => 'Как се обработват вашите данни';
	@override String get gplLicense => 'GNU GPL-3.0 лиценз';
	@override String get gplLicenseDescription => 'Luroka е безплатен софтуер';
	@override String get linkOpenFailed => 'Тази връзка не можа да се отвори';
	@override String get opensInBrowser => 'Отваря се във вашия браузър';
	@override String get footer => 'Luroka е безплатен софтуер под GPL-3.0.';
	@override String copyright({required Object year}) => '© ${year} Luroka сътрудници';
}

// Path: serverSelection
class _Translations$serverSelection$bg extends Translations$serverSelection$en {
	_Translations$serverSelection$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String noServersFoundForAccount({required Object username, required Object email}) => 'Не са намерени сървъри за ${username} (${email})';
	@override String failedToLoadServers({required Object error}) => 'Неуспешно зареждане на сървъри: ${error}';
	@override String get noValidServers => 'Не бяха намерени използваеми сървъри в този акаунт';
}

// Path: hubDetail
class _Translations$hubDetail$bg extends Translations$hubDetail$en {
	_Translations$hubDetail$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Заглавие';
	@override String get releaseYear => 'Година на излизане';
	@override String get dateAdded => 'Дата на добавяне';
	@override String get rating => 'Рейтинг';
	@override String get noItemsFound => 'Няма намерени елементи';
}

// Path: logs
class _Translations$logs$bg extends Translations$logs$en {
	_Translations$logs$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get previousSession => 'Предишна сесия';
	@override String get currentSession => 'Текуща сесия';
	@override String get clearLogs => 'Изчисти логовете';
	@override String get copyLogs => 'Копирай логовете';
	@override String get uploadLogs => 'Качи логовете';
}

// Path: startup
class _Translations$startup$bg extends Translations$startup$en {
	_Translations$startup$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get failedTitle => 'Luroka не можа да стартира';
	@override String get failedBody => 'Нещо се обърка по време на стартирането. Детайлите по-долу показват какво е причинило грешката.';
	@override String get failedBodyRepairable => 'Запазеният файл с настройки на Luroka е повреден и трябва да бъде възстановен, преди Luroka да стартира. Повторните опити няма да помогнат — изберете „Ремонт на хранилището“.';
	@override String get phaseLabel => 'Стъпка';
	@override String get showDetails => 'Покажи детайлите';
	@override String get hideDetails => 'Скрий детайлите';
	@override String get copyDetails => 'Копирай детайлите';
	@override String get detailsCopied => 'Детайлите са копирани в клипборда';
	@override String get uploadDetails => 'Качи детайлите';
	@override String get repairStorage => 'Ремонт на хранилището';
	@override String get repairTitle => 'Да ремонтирам ли съхранените данни?';
	@override String get repairBodyCommon => 'Файлът с настройки на Luroka е повреден и не може да бъде прочетен. Ремонтът връща всяка настройка към стойността ѝ по подразбиране.';
	@override String get repairBodyOneCredential => 'Един запис за вход е повреден и не може да бъде прочетен. Ремонтът премахва само него; останалите ви настройки не се пипат.';
	@override String get repairBodySignInsKept => 'Сървърите и профилите ви трябва да останат вписани.';
	@override String get repairBodySignInsLost => 'Ключът, защитаващ запазените ви вписвания, не може да бъде възстановен от този файл, така че ще трябва да се впишете отново във всеки сървър и профил. Нищо на медийния ви сървър не се засяга.';
	@override String get repairBodySessionsUncertain => 'Трекърите (MAL, AniList, Simkl, Trakt) и Seerr се съхраняват отделно и може да оцелеят или не. Luroka ще ви каже точно какво е запазил.';
	@override String get repairConfirm => 'Ремонтирай';
	@override String get repairSucceeded => 'Хранилището е ремонтирано';
	@override String get repairNeedsRestart => 'Хранилището е ремонтирано — изисква се рестартиране';
	@override String get restartRequiredBody => 'Данните ви бяха ремонтирани, но Luroka трябва да стартира наново, преди да ги използва. Затворете Luroka и го отворете отново.';
	@override String get quitLuroka => 'Изход от Luroka';
	@override String get repairFailed => 'Ремонтът се провали';
	@override String get repairKeptSignIns => 'Сървърите и профилите ви са все още вписани.';
	@override String get repairLostSignIns => 'Ключът, защитаващ запазените ви вписвания, не можа да бъде възстановен. Ще трябва да се впишете отново във всеки сървър и профил.';
	@override String get repairLostSessions => 'Поне една връзка с трекър или Seerr беше загубена и трябва да бъде възстановена.';
	@override String get backupTitle => 'Запазено е копие на повредения файл';
	@override String get backupWarning => 'То съдържа вашите данни за вписване. Не го качвайте и не го споделяйте.';
	@override String get deleteBackup => 'Изтрий копието';
	@override String get backupDeleted => 'Копието е изтрито.';
	@override String get previousFailureTitle => 'Luroka не успя да стартира последния път';
}

// Path: licenses
class _Translations$licenses$bg extends Translations$licenses$en {
	_Translations$licenses$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get relatedPackages => 'Свързани пакети';
	@override String get license => 'Лиценз';
	@override String licenseNumber({required Object number}) => 'Лиценз ${number}';
	@override String licensesCount({required Object count}) => '${count} лиценза';
	@override String get searchHint => 'Търсене на пакети';
	@override String noResults({required Object query}) => 'Няма пакети, съответстващи на „${query}“';
	@override String get clearSearch => 'Изчистете търсенето';
}

// Path: navigation
class _Translations$navigation$bg extends Translations$navigation$en {
	_Translations$navigation$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get libraries => 'Библиотеки';
	@override String get downloads => 'Изтегляния';
	@override String get liveTv => 'TV на живо';
	@override String get explore => 'Разгледай';
}

// Path: explore
class _Translations$explore$bg extends Translations$explore$en {
	_Translations$explore$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Разгледай';
	@override String get selectSource => 'Избери източник';
	@override late final _Translations$explore$rows$bg rows = _Translations$explore$rows$bg._(_root);
	@override late final _Translations$explore$status$bg status = _Translations$explore$status$bg._(_root);
	@override String episodeCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n,
		one: '${n} епизод',
		other: '${n} епизода',
	);
	@override String get cast => 'Актьори';
	@override String get characters => 'Герои';
	@override String get addToWatchlist => 'Добави в списъка за гледане';
	@override String get removeFromWatchlist => 'Премахни от списъка за гледане';
	@override String get addedToWatchlist => 'Добавено към списъка за гледане';
	@override String get removedFromWatchlist => 'Премахнато от списъка за гледане';
	@override String get watchlistUpdateFailed => 'Неуспешно обновяване на списъка за гледане';
	@override String get watchlistNoMatch => 'Този елемент не можа да бъде съпоставен със списък за гледане';
	@override String get notInLibrary => 'Не е в твоята библиотека';
	@override String get inTheseLibraries => 'В тези библиотеки';
	@override String get checkingLibrary => 'Проверка на твоята библиотека...';
	@override String libraryCheckFailed({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n,
		one: 'Неуспешна проверка на ${n} сървър',
		other: 'Неуспешна проверка на ${n} сървъра',
	);
	@override String get emptyTitle => 'Тук все още няма нищо';
	@override String emptyMessage({required Object source}) => 'Редовете от ${source} ще се появят тук, когато има съдържание.';
	@override String searchHint({required Object source}) => 'Търсене в ${source}';
	@override String searchEmpty({required Object query}) => 'Няма резултати за "${query}"';
	@override String searchPrompt({required Object source}) => 'Търси филми и сериали в ${source}.';
	@override String get searchFailed => 'Търсенето се провали. Провери връзката си и опитай отново.';
	@override late final _Translations$explore$badge$bg badge = _Translations$explore$badge$bg._(_root);
	@override late final _Translations$explore$stats$bg stats = _Translations$explore$stats$bg._(_root);
	@override late final _Translations$explore$season$bg season = _Translations$explore$season$bg._(_root);
	@override late final _Translations$explore$format$bg format = _Translations$explore$format$bg._(_root);
	@override late final _Translations$explore$sourceMaterial$bg sourceMaterial = _Translations$explore$sourceMaterial$bg._(_root);
	@override late final _Translations$explore$creditRole$bg creditRole = _Translations$explore$creditRole$bg._(_root);
	@override late final _Translations$explore$relation$bg relation = _Translations$explore$relation$bg._(_root);
	@override String broadcast({required Object day, required Object time}) => 'Излъчва се в ${day} от ${time}';
	@override String broadcastWithZone({required Object day, required Object time, required Object timezone}) => 'Излъчва се в ${day} от ${time} ${timezone}';
	@override late final _Translations$explore$detail$bg detail = _Translations$explore$detail$bg._(_root);
	@override String totalResults({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n,
		one: '${n} резултат',
		other: '${n} резултата',
	);
}

// Path: liveTv
class _Translations$liveTv$bg extends Translations$liveTv$en {
	_Translations$liveTv$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Телевизия на живо';
	@override String get guide => 'ТВ програма';
	@override String get noChannels => 'Няма налични канали';
	@override String get noDvr => 'Няма конфигуриран DVR на нито един сървър';
	@override String get serverUnavailable => 'Сървърът за телевизия на живо не е наличен.';
	@override String get serverNotConnected => 'Сървърът за телевизия на живо не е свързан.';
	@override String get noPrograms => 'Няма налични програмни данни';
	@override String get liveStreamFailed => 'Потокът на живо не можа да бъде пуснат';
	@override String get unknownProgram => 'Неизвестна програма';
	@override String get unknownHub => 'Неизвестно';
	@override String get unknownError => 'Неизвестна грешка';
	@override String channelNumber({required Object number}) => 'Канал ${number}';
	@override String get unknownChannel => 'Неизвестен канал';
	@override String get live => 'НА ЖИВО';
	@override String get reloadGuide => 'Презареди ТВ програмата';
	@override String get searchGuide => 'Търсене в програмата';
	@override String get searchHint => 'Търсене на канали и предавания';
	@override String searchNoResults({required Object query}) => 'Няма съвпадения за "${query}"';
	@override String get channelsSection => 'Канали';
	@override String get programsSection => 'Предавания';
	@override String get now => 'Сега';
	@override String get today => 'Днес';
	@override String get tomorrow => 'Утре';
	@override String get midnight => 'Полунощ';
	@override String get overnight => 'През нощта';
	@override String get morning => 'Сутрин';
	@override String get daytime => 'През деня';
	@override String get evening => 'Вечер';
	@override String get lateNight => 'Късно вечер';
	@override String get whatsOn => 'Какво дават';
	@override String get watchChannel => 'Гледай канал';
	@override String get favorites => 'Любими';
	@override String get reorderFavorites => 'Пренареди любимите';
	@override String get noFavoriteChannels => 'Няма любими канали';
	@override String get noFavoriteChannelsHint => 'Покажете всички канали, след което натиснете и задръжте канал, за да го добавите към любимите си.';
	@override String get showAllChannels => 'Покажи всички канали';
	@override String get favoritesLoadFailed => 'Любимите не можаха да се заредят. Проверете връзката си и опитайте отново.';
	@override String get favoritesUpdateFailed => 'Любимите не можаха да бъдат обновени. Проверете връзката си и опитайте отново.';
	@override String get joinSession => 'Присъедини се към текуща сесия';
	@override String watchFromStart({required Object minutes}) => 'Гледай от началото (преди ${minutes} мин)';
	@override String get watchLive => 'Гледай на живо';
	@override String get goToLive => 'Към живото предаване';
	@override String get record => 'Запис';
	@override String get recordEpisode => 'Запиши епизод';
	@override String get recordSeries => 'Запиши сериал';
	@override String get recordOptions => 'Опции за запис';
	@override String get saveTo => 'Запази в';
	@override String get recordings => 'Записи';
	@override String get scheduledRecordings => 'Планирани';
	@override String get recordingRules => 'Правила за запис';
	@override String get noScheduledRecordings => 'Няма планирани записи';
	@override String get manageRecording => 'Управление на запис';
	@override String get cancelRecording => 'Отмени запис';
	@override String get cancelRecordingTitle => 'Да се отмени ли този запис?';
	@override String cancelRecordingMessage({required Object title}) => '${title} вече няма да се записва.';
	@override String get deleteRule => 'Изтрий правило';
	@override String get deleteRuleTitle => 'Да се изтрие ли правилото за запис?';
	@override String deleteRuleMessage({required Object title}) => 'Бъдещи епизоди на ${title} няма да се записват.';
	@override String get recordingScheduled => 'Записът е планиран';
	@override String get alreadyScheduled => 'Тази програма вече е планирана';
	@override String get dvrAdminRequired => 'DVR настройките изискват администраторски акаунт';
	@override String get recordingFailed => 'Записът не можа да бъде планиран';
	@override String get recordingTargetMissing => 'Не може да се определи библиотеката за запис';
	@override String get recordNotAvailable => 'Записът не е наличен за тази програма';
	@override String get recordingCancelled => 'Записът е отменен';
	@override String get recordingRuleDeleted => 'Правилото за запис е изтрито';
	@override String get processRecordingRules => 'Преоцени правилата';
	@override String get recordingInProgress => 'Записва се сега';
	@override String recordingsCount({required Object count}) => '${count} планирани';
	@override String get editRule => 'Редактирай правило';
	@override String get editRuleAction => 'Редактирай';
	@override String get recordingRuleUpdated => 'Правилото за запис е обновено';
	@override String get guideReloadRequested => 'Заявено е опресняване на ТВ програмата';
	@override String get guideReloadFailed => 'ТВ програмата не можа да бъде презаредена';
	@override String get rulesProcessRequested => 'Заявена е преоценка на правилата';
	@override String get rulesProcessFailed => 'Правилата за записване не можаха да бъдат обработени отново';
	@override String get recordShow => 'Запиши предаването';
	@override late final _Translations$liveTv$recordSettings$bg recordSettings = _Translations$liveTv$recordSettings$bg._(_root);
	@override String startingInMinutes({required Object minutes}) => 'Започва след ${minutes} мин';
	@override String dayAtTime({required Object day, required Object time}) => '${day} в ${time}';
	@override String invalidPlaybackData({required Object product}) => '${product} върна невалидни данни за възпроизвеждане на телевизия на живо';
	@override String get failedToStartChannel => 'Каналът на живо не можа да бъде пуснат';
	@override String get failedToBuildStreamUrl => 'URL за потока не можа да бъде създаден';
	@override String playbackStartFailed({required Object reason}) => 'Каналът не можа да бъде стартиран: ${reason}';
	@override String channelSwitchFailed({required Object reason}) => 'Каналът не можа да бъде сменен: ${reason}';
}

// Path: collections
class _Translations$collections$bg extends Translations$collections$en {
	_Translations$collections$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Колекции';
	@override String get collection => 'Колекция';
	@override String get empty => 'Колекцията е празна';
	@override String get deleteCollection => 'Изтрий колекция';
	@override String deleteConfirm({required Object title}) => 'Да се изтрие ли "${title}"? Това не може да бъде отменено.';
	@override String get deleted => 'Колекцията е изтрита';
	@override String get deleteFailed => 'Неуспешно изтриване на колекция';
	@override String deleteFailedWithError({required Object error}) => 'Неуспешно изтриване на колекция: ${error}';
	@override String get selectCollection => 'Избери колекция';
	@override String get collectionName => 'Име на колекция';
	@override String get enterCollectionName => 'Въведете име на колекция';
	@override String get addedToCollection => 'Добавено към колекция';
	@override String get errorAddingToCollection => 'Неуспешно добавяне към колекция';
	@override String get created => 'Колекцията е създадена';
	@override String get removeFromCollection => 'Премахни от колекция';
	@override String removeFromCollectionConfirm({required Object title}) => 'Да се премахне ли "${title}" от тази колекция?';
	@override String get removedFromCollection => 'Премахнато от колекция';
	@override String get removeFromCollectionFailed => 'Неуспешно премахване от колекция';
	@override String removeFromCollectionError({required Object error}) => 'Грешка при премахване от колекция: ${error}';
	@override String get searchCollections => 'Търсене на колекции...';
}

// Path: playlists
class _Translations$playlists$bg extends Translations$playlists$en {
	_Translations$playlists$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Плейлисти';
	@override String get playlist => 'Плейлист';
	@override String get noPlaylists => 'Не са намерени плейлисти';
	@override String get create => 'Създай плейлист';
	@override String get playlistName => 'Име на плейлист';
	@override String get enterPlaylistName => 'Въведете име на плейлист';
	@override String get delete => 'Изтрий плейлист';
	@override String get removeItem => 'Премахни от плейлист';
	@override String get smartPlaylist => 'Умен плейлист';
	@override String itemCount({required Object count}) => '${count} елемента';
	@override String get oneItem => '1 елемент';
	@override String get emptyPlaylist => 'Този плейлист е празен';
	@override String get deleteConfirm => 'Да се изтрие ли плейлистът?';
	@override String deleteMessage({required Object name}) => 'Сигурни ли сте, че искате да изтриете "${name}"?';
	@override String get created => 'Плейлистът е създаден';
	@override String get deleted => 'Плейлистът е изтрит';
	@override String get itemAdded => 'Добавено към плейлист';
	@override String get itemRemoved => 'Премахнато от плейлист';
	@override String get selectPlaylist => 'Избери плейлист';
	@override String get searchPlaylists => 'Търсене в плейлисти...';
	@override String get errorCreating => 'Неуспешно създаване на плейлист';
	@override String get errorDeleting => 'Неуспешно изтриване на плейлист';
	@override String get errorLoading => 'Неуспешно зареждане на плейлисти';
	@override String get errorAdding => 'Неуспешно добавяне към плейлист';
	@override String get errorReordering => 'Неуспешно пренареждане на елемент в плейлиста';
	@override String get errorRemoving => 'Неуспешно премахване от плейлист';
}

// Path: music
class _Translations$music$bg extends Translations$music$en {
	_Translations$music$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get classicView => 'Класически';
	@override String get vinylView => 'Винил';
	@override String get goToAlbum => 'Към албума';
	@override String get goToArtist => 'Към изпълнителя';
	@override String get instantMix => 'Мигновен микс';
	@override String get playNext => 'Пусни следващото';
	@override String get addToQueue => 'Добави към опашката';
	@override String discNumber({required Object n}) => 'Диск ${n}';
	@override String trackCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n,
		one: '${n} песен',
		other: '${n} песни',
	);
	@override String get nowPlaying => 'Сега се възпроизвежда';
	@override String playingFrom({required Object title}) => 'Възпроизвеждане от ${title}';
	@override String get queue => 'Опашка';
	@override String get clearQueue => 'Изчисти опашката';
	@override String get lyrics => 'Текст на песента';
	@override String get noLyrics => 'Няма наличен текст на песента';
	@override String get sleepTimer => 'Таймер за заспиване';
	@override String get sleepTimerEndOfTrack => 'Край на песента';
	@override String sleepTimerMinutes({required Object n}) => '${n} минути';
	@override String get stopPlayback => 'Спри възпроизвеждането';
	@override String get previousTrack => 'Предишна песен';
	@override String get nextTrack => 'Следваща песен';
	@override String get repeat => 'Повтаряне';
	@override String get repeatAll => 'Повтаряне на всички';
	@override String get repeatOne => 'Повтаряне на една';
	@override String get instantMixNoServer => 'Няма наличен сървър за незабавен микс';
	@override String get instantMixFailed => 'Мигновеният микс не можа да бъде зареден';
	@override String get instantMixEmpty => 'Мигновеният микс не върна песни';
	@override String noAudioUrl({required Object track}) => 'Няма наличен URL за аудиото на ${track}';
	@override late final _Translations$music$discography$bg discography = _Translations$music$discography$bg._(_root);
}

// Path: watchTogether
class _Translations$watchTogether$bg extends Translations$watchTogether$en {
	_Translations$watchTogether$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Гледане заедно';
	@override String get description => 'Гледайте съдържание синхронизирано с приятели и семейство';
	@override String get createRoom => 'Създаване на стая';
	@override String get creatingRoom => 'Създаване на стая...';
	@override String get joinRoom => 'Присъединете се към стаята';
	@override String get joiningRoom => 'Присъединявам се към стаята...';
	@override String get connecting => 'Свързване...';
	@override String get relayPublic => 'Стаите използват публичните релета Open Watch Party.';
	@override String relayCustom({required Object url}) => 'Стаите използват вашето реле на ${url}.';
	@override String get recentRooms => 'Скорошни стаи';
	@override String get roomActions => 'Действия в стаята';
	@override String get renameRoom => 'Преименувай стая';
	@override String get removeRoom => 'Премахни';
	@override String get enterRoomCode => 'Въведете 6-знаковия код от хоста.';
	@override String get roomCode => 'Код на стаята';
	@override String get paste => 'Залепете';
	@override String get noCodeInClipboard => 'Клипбордът не съдържа код на стая';
	@override String get copyCode => 'Копиране на код';
	@override String get codeCopied => 'Кодът на стаята е копиран';
	@override String get shareInvite => 'Споделете покана';
	@override String get qrShare => 'Споделяне на QR код';
	@override String get qrHint => 'Сканирайте с приложението Luroka, за да се присъедините към тази стая.';
	@override String get phasePlaying => 'Играя';
	@override String get phasePaused => 'На пауза';
	@override String get phaseWaiting => 'В очакване на всички';
	@override String get inviteCopied => 'Поканата е копирана. Поставете го в съобщение.';
	@override String inviteMessage({required Object code}) => 'Присъединете се към стаята ми Watch Together в Luroka: luroka://watch?code=${code} — или отворете Watch Together и въведете ${code}.';
	@override String get openSessionControls => 'Отвори контролите за сесията „Гледане заедно“';
	@override String get reconnecting => 'Повторно свързване...';
	@override String get reconnectingDescription => 'Връзката прекъсна. Присъединявате се отново към стаята автоматично.';
	@override String get connected => 'Свързан';
	@override String get disconnected => 'Прекъсната връзка';
	@override String get youAreHost => 'Вие сте организаторът';
	@override String hostedBy({required Object name}) => 'Домакин от ${name}';
	@override String get hostControlsPlayback => 'Организаторът управлява възпроизвеждането';
	@override String get anyoneCanControl => 'Всеки може да управлява възпроизвеждането';
	@override String get roomLocked => 'Стаята е заключена';
	@override String get nowPlaying => 'Сега се играе';
	@override String get nothingPlaying => 'Нищо не свири';
	@override String get nothingPlayingHost => 'Пуснете нещо от всяка библиотека, за да го споделите със стаята.';
	@override String get nothingPlayingGuest => 'Когато домакинът пусне нещо, то се отваря тук.';
	@override String get notShareable => 'Този видеоклип няма съответствие в каталога, така че само хора с достъп до същия сървър могат да го възпроизвеждат.';
	@override String get searching => 'Търся този видеоклип във вашите библиотеки...';
	@override String get yourCopy => 'Ваше копие';
	@override String get sharingYourCopy => 'Споделяте своето копие';
	@override String playingOtherLength({required Object difference}) => 'Възпроизвеждане на вашето копие, ${difference}';
	@override String get mismatchTitle => 'Вашето копие е с различна дължина';
	@override String mismatchDescription({required Object difference}) => 'Вашето най-близко копие е ${difference} от видеото на стаята. Може да е друга кройка или версия.';
	@override String get playAnyway => 'Играйте все пак';
	@override String get chooseAnotherCopy => 'Изберете друго копие';
	@override String get dontPlay => 'Не играй';
	@override String get unavailableTitle => 'Вие нямате това видео';
	@override String get unavailableDescription => 'Luroka не можа да го намери във вашите библиотеки. Изберете копие сами или потърсете отново.';
	@override String get chooseCopy => 'Изберете копие';
	@override String get searchAgain => 'Търсете отново';
	@override String get noCandidates => 'Няма намерени копия във вашите библиотеки.';
	@override String get choiceFailed => 'Това копие не можа да се възпроизведе за стаята';
	@override String lengthLonger({required Object duration}) => '${duration} по-дълго';
	@override String lengthShorter({required Object duration}) => '${duration} по-къс';
	@override String get lengthSame => 'Същата дължина';
	@override String get lengthUnknown => 'Неизвестна дължина';
	@override String get joinCurrentPlayback => 'Присъедини се към текущото възпроизвеждане';
	@override String get joinCurrentPlaybackDescription => 'Върнете се към това, което организаторът гледа в момента';
	@override String get stopMedia => 'Спрете видеото за всички';
	@override String get syncOffset => 'Синхронизирано отместване';
	@override String get syncOffsetDescription => 'Преместете видеоклипа си, ако се движи пред или зад стаята.';
	@override String offsetHint({required Object difference}) => 'Вашето копие е ${difference} от видеото на стаята.';
	@override String applyDifference({required Object offset}) => 'Използвайте ${offset}';
	@override String get offsetMinusSecond => '-1 с';
	@override String get offsetMinusTenth => '-100 ms';
	@override String get offsetPlusTenth => '+100 ms';
	@override String get offsetPlusSecond => '+1 сек';
	@override String get participants => 'Участници';
	@override String participantCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n,
		one: '${n} участник',
		other: '${n} участници',
	);
	@override String get hostBadge => 'ОРГАНИЗАТОР';
	@override String nameYou({required Object name}) => '${name} (Вие)';
	@override String get playerIdle => 'празен ход';
	@override String get playerLoading => 'Зарежда се';
	@override String get playerReady => 'Готови';
	@override String get playerBuffering => 'Буфериране';
	@override String get matchSearching => 'Търсене';
	@override String get matchMatched => 'Има видеото';
	@override String get matchMismatched => 'Различна дължина';
	@override String get matchUnavailable => 'Няма видеото';
	@override String participantOffset({required Object offset}) => 'Отместване ${offset}';
	@override String get makeHost => 'Направи организатор';
	@override String get makeHostQuestion => 'Предаване на ролята на организатор?';
	@override String makeHostConfirm({required Object name}) => '${name} ще управлява възпроизвеждането и ще води сесията за всички.';
	@override String get transfer => 'Предай';
	@override String get removeParticipant => 'Премахване от стаята';
	@override String removeParticipantQuestion({required Object name}) => 'Премахване на ${name}?';
	@override String removeParticipantConfirm({required Object name}) => '${name} напуска стаята. Те могат да се присъединят отново с кода, освен ако не заключите стаята.';
	@override String get remove => 'Премахнете';
	@override String get roomSettings => 'Настройки на стаята';
	@override String get letEveryoneControl => 'Нека всеки контролира възпроизвеждането';
	@override String get lockRoom => 'Стая за заключване';
	@override String get lockRoomDescription => 'Никой нов не може да се присъедини';
	@override String get leaveRoom => 'Напусни стаята';
	@override String get leaveRoomQuestion => 'Напускане на стаята?';
	@override String get leaveRoomConfirm => 'Можете да се присъедините отново с кода на стаята.';
	@override String get leave => 'Напусни';
	@override String get endRoom => 'Крайна стая';
	@override String get endRoomQuestion => 'Крайна стая?';
	@override String get endRoomConfirm => 'Това завършва стаята за всички.';
	@override String get end => 'Край';
	@override String get playBlockedTitle => 'Възпроизвеждането не стартира';
	@override String get playBlockedDescription => 'Натиснете възпроизвеждане, за да започнете да гледате със стаята.';
	@override late final _Translations$watchTogether$notices$bg notices = _Translations$watchTogether$notices$bg._(_root);
	@override late final _Translations$watchTogether$ended$bg ended = _Translations$watchTogether$ended$bg._(_root);
	@override late final _Translations$watchTogether$errors$bg errors = _Translations$watchTogether$errors$bg._(_root);
	@override String untitledEpisode({required Object number}) => 'Епизод ${number}';
}

// Path: downloads
class _Translations$downloads$bg extends Translations$downloads$en {
	_Translations$downloads$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Изтегляния';
	@override String get manage => 'Управление';
	@override String get tvShows => 'ТВ сериали';
	@override String get movies => 'Филми';
	@override String get music => 'Музика';
	@override String tracksQueued({required Object count}) => '${count} песни в опашката за изтегляне';
	@override String get noDownloads => 'Все още няма изтегляния';
	@override String get noDownloadsDescription => 'Изтегленото съдържание ще се показва тук за офлайн гледане';
	@override String get downloadNow => 'Изтегли';
	@override String get deleteDownload => 'Изтрий изтегляне';
	@override String get retryDownload => 'Опитай изтеглянето отново';
	@override String get downloadQueued => 'Изтеглянето е добавено в опашката';
	@override String get downloadResumed => 'Изтеглянето е възобновено';
	@override String get serverErrorBitrate => 'Грешка на сървъра: файлът може да надвишава лимита за отдалечен битрейт';
	@override String get storageFull => 'Изтеглянията бяха спрени, за да се запази свободното място. Освободете място или изберете друго място за изтегляне и опитайте отново.';
	@override String get storageUnavailable => 'Изтеглянията бяха спрени, защото наличното място не можа да бъде проверено. Проверете местоположението за изтегляне и опитайте отново.';
	@override String episodesQueued({required Object count}) => '${count} епизода са добавени в опашката за изтегляне';
	@override String get downloadDeleted => 'Изтеглянето е изтрито';
	@override String deleteConfirm({required Object title}) => 'Да се изтрие ли "${title}" от това устройство?';
	@override String get deleteCollectionDownloads => 'Изтриване на изтеглянията';
	@override String deleteCollectionDownloadsConfirm({required Object title}) => 'Да се изтрие ли всяко изтегляне в „${title}“ от това устройство?';
	@override String get collectionDownloadsDeleted => 'Изтеглянията са изтрити';
	@override String get cancelledDownloadTitle => 'Отменено изтегляне';
	@override String get cancelledDownloadMessage => 'Това изтегляне беше отменено. Какво искате да направите?';
	@override String get allEpisodesAlreadyDownloaded => 'Всички епизоди вече са изтеглени';
	@override String get resumeDownload => 'Възобнови изтеглянето';
	@override String get cancelledDownload => 'Отменено изтегляне';
	@override String syncingFile({required Object file, required Object status}) => '${file} (синхронизира се ${status})';
	@override String downloadedFileClickToComplete({required Object file}) => '${file} е изтеглен — щракнете, за да завършите';
	@override String get partialDownloadClickToComplete => 'Частично изтеглено — щракнете, за да завършите';
	@override String get deleting => 'Изтриване...';
	@override String deletingWithProgress({required Object title, required Object current, required Object total}) => 'Изтриване на ${title}... (${current} от ${total})';
	@override String get queuedTooltip => 'В опашката';
	@override String queuedFilesTooltip({required Object files}) => 'В опашката: ${files}';
	@override String get downloadingTooltip => 'Изтегляне...';
	@override String downloadingFilesTooltip({required Object files}) => 'Изтегляне на ${files}';
	@override String get noDownloadsTree => 'Няма изтегляния';
	@override String get pauseAll => 'Пауза на всички';
	@override String get resumeAll => 'Продължи всички';
	@override String get retryAll => 'Опитайте отново всички';
	@override String get retryFailed => 'Повторен опит за неуспешни изтегляния';
	@override String get deleteAll => 'Изтрий всички';
	@override String get selectVersion => 'Избери версия';
	@override String get allEpisodes => 'Всички епизоди';
	@override String get unwatchedOnly => 'Само негледани';
	@override String nextNUnwatched({required Object count}) => 'Следващите ${count} негледани';
	@override String get customAmount => 'Друг брой...';
	@override String get includeSpecials => 'Включи специалните';
	@override String get howManyEpisodes => 'Колко епизода?';
	@override String get invalidEpisodeCount => 'Въведете валиден брой епизоди.';
	@override String get keepSynced => 'Поддържай синхронизирано';
	@override String get downloadOnce => 'Изтегли еднократно';
	@override String keepNUnwatched({required Object count}) => 'Пази ${count} негледани';
	@override String get editSyncRule => 'Редактирай правило за синхронизация';
	@override String get removeSyncRule => 'Премахни правило за синхронизация';
	@override String removeSyncRuleConfirm({required Object title}) => 'Да се спре ли синхронизацията за "${title}"? Изтеглените епизоди ще останат.';
	@override String removeListSyncRuleConfirm({required Object title}) => 'Да спра ли синхронизирането на „${title}“?';
	@override String get deleteSyncRuleDownloads => 'Изтрий и свързаните изтегляния';
	@override String get deleteSyncRuleDownloadsDescription => 'Изтеглянията, използвани от друго правило за синхронизация или профил, ще бъдат запазени.';
	@override String syncRuleCreated({required Object count}) => 'Правилото за синхронизация е създадено — запазват се ${count} негледани епизода';
	@override String get syncRuleUpdated => 'Правилото за синхронизация е обновено';
	@override String get syncRuleRemoved => 'Правилото за синхронизация е премахнато';
	@override String get syncRuleAndDownloadsRemoved => 'Правилото за синхронизация и свързаните изтегляния са премахнати';
	@override String get syncRuleCleanupBusy => 'Правилата за синхронизация в момента се обновяват. Опитайте отново след малко.';
	@override String get syncRuleCleanupUnavailable => 'Свързаните изтегляния не можаха да бъдат идентифицирани безопасно. Свържете се отново със сървъра и опитайте отново, или премахнете правилото, без да изтривате изтеглянията.';
	@override String syncedNewEpisodes({required Object count, required Object title}) => 'Синхронизирани са ${count} нови епизода за ${title}';
	@override String get activeSyncRules => 'Правила за синхронизация';
	@override String get noSyncRules => 'Няма правила за синхронизация';
	@override String get manageSyncRule => 'Управление на синхронизацията';
	@override String get editEpisodeCount => 'Брой епизоди';
	@override String get editSyncFilter => 'Филтър за синхронизация';
	@override String get syncAllItems => 'Синхронизират се всички елементи';
	@override String get syncUnwatchedItems => 'Синхронизират се негледаните елементи';
	@override String syncRuleServerContext({required Object server, required Object status}) => 'Сървър: ${server} • ${status}';
	@override String get syncRuleAvailable => 'Налично';
	@override String get syncRuleOffline => 'Офлайн';
	@override String get syncRuleSignInRequired => 'Изисква се вход';
	@override String get syncRuleAccessDenied => 'Достъпът е отказан';
	@override String get syncRuleNotAvailableForProfile => 'Не е налично за текущия профил';
	@override String get syncRuleUnknownServer => 'Неизвестен сървър';
	@override String get syncRuleListCreated => 'Правилото за синхронизация е създадено';
	@override late final _Translations$downloads$backgroundWarning$bg backgroundWarning = _Translations$downloads$backgroundWarning$bg._(_root);
	@override String get options => 'Опции за изтеглянията';
	@override late final _Translations$downloads$groupings$bg groupings = _Translations$downloads$groupings$bg._(_root);
	@override String get unknownLibrary => 'Неизвестна библиотека';
	@override String get unknownShow => 'Неизвестен сериал';
	@override String get unknownSeason => 'Неизвестен сезон';
	@override String get unknownAlbum => 'Неизвестен албум';
	@override String completedOfTotal({required Object completed, required Object total}) => 'Завършени: ${completed}/${total}';
	@override String get errorFileNotFound => 'Файлът не е намерен (404)';
	@override String get errorDownloadNotAllowed => 'Сървърът не разрешава изтеглянето (403)';
	@override String get errorDownloadFailed => 'Изтеглянето е неуспешно';
	@override String errorDownloadFailedWithReason({required Object reason}) => 'Изтеглянето е неуспешно: ${reason}';
	@override String errorHttpStatus({required Object status}) => 'Изтеглянето е неуспешно (HTTP ${status})';
	@override String errorPostProcessing({required Object reason}) => 'Последващата обработка е неуспешна: ${reason}';
	@override String get reasonFileNotSaved => 'файлът не можа да бъде запазен на това устройство';
	@override String get reasonCannotResume => 'частичното изтегляне не можа да бъде продължено';
	@override String get reasonDeviceStorageFull => 'на това устройство няма свободно място';
	@override String get notificationDownloading => 'Изтегляне...';
	@override String get notificationComplete => 'Изтеглянето завърши';
	@override String get notificationPaused => 'Изтеглянето е на пауза';
}

// Path: shaders
class _Translations$shaders$bg extends Translations$shaders$en {
	_Translations$shaders$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Шейдъри';
	@override String get noShaderDescription => 'Без видео подобрение';
	@override String get nvscalerDescription => 'Мащабиране на изображението чрез NVIDIA за по-рязко видео';
	@override String get artcnnVariantNeutral => 'Неутрален';
	@override String get artcnnVariantDenoise => 'Премахване на шум';
	@override String get artcnnVariantDenoiseSharpen => 'Премахване на шум + изостряне';
	@override String get qualityFast => 'Бързо';
	@override String get qualityHQ => 'Високо качество';
	@override String get mode => 'Режим';
	@override String get importShader => 'Импортирай шейдър';
	@override String get customShaderDescription => 'Персонален GLSL шейдър';
	@override String get shaderImported => 'Шейдърът е импортиран';
	@override String get shaderImportFailed => 'Неуспешно импортиране на шейдър';
	@override String get deleteShader => 'Изтрий шейдър';
	@override String deleteShaderConfirm({required Object name}) => 'Да се изтрие ли "${name}"?';
}

// Path: companionRemote
class _Translations$companionRemote$bg extends Translations$companionRemote$en {
	_Translations$companionRemote$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Дистанционно управление';
	@override String connectedTo({required Object name}) => 'Връзка с ${name}';
	@override String get unknownDevice => 'Непознато устройство';
	@override late final _Translations$companionRemote$session$bg session = _Translations$companionRemote$session$bg._(_root);
	@override late final _Translations$companionRemote$pairing$bg pairing = _Translations$companionRemote$pairing$bg._(_root);
	@override late final _Translations$companionRemote$remote$bg remote = _Translations$companionRemote$remote$bg._(_root);
	@override late final _Translations$companionRemote$errors$bg errors = _Translations$companionRemote$errors$bg._(_root);
	@override String get closedBeforeAuth => 'Връзката беше затворена преди удостоверяването';
}

// Path: videoSettings
class _Translations$videoSettings$bg extends Translations$videoSettings$en {
	_Translations$videoSettings$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get playbackSpeed => 'Скорост на възпроизвеждане';
	@override String get normalSpeed => 'Нормална';
	@override String sleepTimerActive({required Object duration}) => 'Активен (${duration})';
	@override String get zoom => 'Мащаб';
	@override String get sleepTimer => 'Таймер за заспиване';
	@override String get audioSync => 'Синхронизация на аудио';
	@override String get resyncPlayback => 'Повторно синхронизиране';
	@override String get resyncPlaybackDescription => 'Обновяване на звука и видеото на текущата позиция';
	@override String get resyncPlaybackDone => 'Заявен е нов синхрон';
	@override String get resyncPlaybackFailed => 'Неуспешно синхронизиране';
	@override String get subtitleSync => 'Синхронизация на субтитри';
	@override String get hdr => 'HDR';
	@override String get hdrUnsupported => 'HDR не е наличен тук — този композитор на работния плот или видеоизходът не може да го предава.';
	@override String get hdrToneMapping => 'Тонално преобразуване на HDR';
	@override String get hdrToneMappingCompositor => 'Композитор';
	@override String get hdrToneMappingCompositorDescription => 'Предава HDR метаданните на източника без промяна и оставя композитора на работния плот да извърши тоналното преобразуване.';
	@override String get hdrToneMappingPlayer => 'Плейър';
	@override String get hdrToneMappingPlayerDescription => 'Извършва тоналното преобразуване в плейъра според пиковата яркост на дисплея, след което указва резултата на композитора.';
	@override String get hdrToneMappingFailed => 'Тоналното преобразуване на HDR не можа да бъде променено — предишният режим остава активен.';
	@override String get audioOutput => 'Аудио изход';
	@override String get performanceOverlay => 'Оверлей за производителност';
	@override String get audioOutputDolbyAtmos => 'Dolby Atmos';
	@override String get audioOutputDolbyAudio => 'Dolby Audio';
	@override String get audioOutputSurround => 'Съраунд';
	@override String get audioOutputSpatial => 'Пространствено аудио';
	@override String get audioOutputStereo => 'Стерео';
	@override String get audioNormalization => 'Нормализиране на силата на звука';
	@override String get audioNormalizationDisablesPassthrough => 'Декодира аудиото до PCM; директното предаване е изключено, докато това е включено';
}

// Path: performanceOverlay
class _Translations$performanceOverlay$bg extends Translations$performanceOverlay$en {
	_Translations$performanceOverlay$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get color => 'Цвят';
	@override String get performance => 'Производителност';
	@override String get buffer => 'Буфер';
	@override String get app => 'Приложение';
	@override String get decoder => 'Декодер';
	@override String get rawDecoder => 'Суров декодер';
	@override String get tunneling => 'Тунелиране';
	@override String get passthrough => 'Директно предаване';
	@override String get aspect => 'Съотношение';
	@override String get rotation => 'Завъртане';
	@override String get dvSource => 'DV източник';
	@override String get dvPath => 'DV път';
	@override String get dvRouteDecoder => 'Dolby Vision декодер';
	@override String get dvRouteDecoderP81 => 'Dolby Vision декодер (P7→8.1)';
	@override String get dvRouteBaseLayer => 'Основен слой';
	@override String get dvRouteBaseLayerHdr10 => 'HDR10 основен слой';
	@override String get dvRouteBaseLayerHlg => 'HLG основен слой';
	@override String get dvRouteBaseLayerSdr => 'SDR основен слой';
	@override String get dvRouteReshaped => 'RPU преоформен (gpu-next)';
	@override String get p7Conversion => 'P7 конв.';
	@override String get sampleRate => 'Честота';
	@override String get pixelFormat => 'Пикселен формат';
	@override String get hwFormat => 'HW формат';
	@override String get matrix => 'Матрица';
	@override String get primaries => 'Основни цветове';
	@override String get transfer => 'Трансфер';
	@override String get renderFps => 'FPS при изобразяване';
	@override String get displayFps => 'FPS на дисплея';
	@override String get avSync => 'A/V синхр.';
	@override String get dropped => 'Пропуснати кадри';
	@override String get dvRpus => 'DV RPU';
	@override String get dvRpuAverage => 'Средно DV RPU';
	@override String get dvSampleAverage => 'Средно DV семпл';
	@override String get maxLuma => 'Макс. яркост';
	@override String get minLuma => 'Мин. яркост';
	@override String get maxCll => 'MaxCLL';
	@override String get maxFall => 'MaxFALL';
	@override String get cacheUsed => 'Използван кеш';
	@override String get cacheLimit => 'Лимит на кеша';
	@override String get speed => 'Скорост';
	@override String get player => 'Плеър';
	@override String get memory => 'Памет';
	@override String get uiFps => 'FPS на интерфейса';
	@override String get fps => 'FPS';
	@override String get decoderAndroidHw => 'Android HW';
	@override String get decoderNvidiaHw => 'NVIDIA HW';
	@override String get decoderQualcommHw => 'Qualcomm HW';
	@override String get decoderMediatekHw => 'MediaTek HW';
	@override String get decoderExynosHw => 'Exynos HW';
	@override String get decoderSoftware => 'Софтуерен';
	@override String get decoderHardware => 'Хардуерен';
	@override String get tunnelingActive => 'Активно';
	@override String dvRpuFailed({required Object converted, required Object failures}) => '${converted} (неуспешни: ${failures})';
}

// Path: externalPlayer
class _Translations$externalPlayer$bg extends Translations$externalPlayer$en {
	_Translations$externalPlayer$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Външен плеър';
	@override String get useExternalPlayer => 'Използвай външен плеър';
	@override String get useExternalPlayerDescription => 'Отваряй видеата в друго приложение';
	@override String get selectPlayer => 'Избери плейър';
	@override String get customPlayers => 'Потребителски плейъри';
	@override String get systemDefault => 'Системен по подразбиране';
	@override String get addCustomPlayer => 'Добави потребителски плейър';
	@override String get playerName => 'Име на плейъра';
	@override String get playerNameHint => 'Моят плеър';
	@override String get playerCommand => 'Команда';
	@override String get playerPackage => 'Име на пакет';
	@override String get playerUrlScheme => 'URL схема';
	@override String get off => 'Изключено';
	@override String get launchFailed => 'Неуспешно отваряне на външен плеър';
	@override String appNotInstalled({required Object name}) => '${name} не е инсталиран';
	@override String get playInExternalPlayer => 'Пусни във външен плеър';
}

// Path: metadataEdit
class _Translations$metadataEdit$bg extends Translations$metadataEdit$en {
	_Translations$metadataEdit$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get editMetadata => 'Редактирай...';
	@override String get screenTitle => 'Редактиране на метаданни';
	@override String get basicInfo => 'Основна информация';
	@override String get artwork => 'Обложка';
	@override String get advancedSettings => 'Разширени настройки';
	@override String get title => 'Заглавие';
	@override String get sortTitle => 'Заглавие за сортиране';
	@override String get originalTitle => 'Оригинално заглавие';
	@override String get releaseDate => 'Дата на излизане';
	@override String get contentRating => 'Възрастов рейтинг';
	@override String get studio => 'Студио';
	@override String get tagline => 'Слоган';
	@override String get summary => 'Резюме';
	@override String get poster => 'Постер';
	@override String get background => 'Фон';
	@override String get logo => 'Лого';
	@override String get squareArt => 'Квадратно изображение';
	@override String get selectPoster => 'Избери постер';
	@override String get selectBackground => 'Избери фон';
	@override String get selectLogo => 'Избери лого';
	@override String get selectSquareArt => 'Избери квадратно изображение';
	@override String get fromUrl => 'От URL';
	@override String get uploadFile => 'Качи файл';
	@override String get enterImageUrl => 'Въведете URL на изображение';
	@override String get imageUrl => 'URL на изображение';
	@override String get metadataUpdated => 'Метаданните са обновени';
	@override String get metadataUpdateFailed => 'Неуспешно обновяване на метаданни';
	@override String get artworkUpdated => 'Обложката е обновена';
	@override String get artworkUpdateFailed => 'Неуспешно обновяване на обложката';
	@override String get noArtworkAvailable => 'Няма налична обложка';
	@override String artworkOption({required Object index}) => 'Вариант за обложка ${index}';
	@override String selectedArtworkOption({required Object index}) => 'Вариант за обложка ${index}, избран';
	@override String get notSet => 'Не е зададено';
	@override String get libraryDefault => 'По подразбиране за библиотеката';
	@override String get accountDefault => 'По подразбиране за акаунта';
	@override String get seriesDefault => 'По подразбиране за сериала';
	@override String get episodeSorting => 'Сортиране на епизоди';
	@override String get oldestFirst => 'Най-старите първо';
	@override String get newestFirst => 'Най-новите първо';
	@override String get keep => 'Запазвай';
	@override String get allEpisodes => 'Всички епизоди';
	@override String latestEpisodes({required Object count}) => '${count} последни епизода';
	@override String get latestEpisode => 'Последен епизод';
	@override String episodesAddedPastDays({required Object count}) => 'Епизоди, добавени през последните ${count} дни';
	@override String get deleteAfterPlaying => 'Изтрий епизодите след възпроизвеждане';
	@override String get never => 'Никога';
	@override String get afterADay => 'След един ден';
	@override String get afterAWeek => 'След една седмица';
	@override String get afterAMonth => 'След един месец';
	@override String get onNextRefresh => 'При следващо опресняване';
	@override String get seasons => 'Сезони';
	@override String get show => 'Покажи';
	@override String get hide => 'Скрий';
	@override String get episodeOrdering => 'Подредба на епизодите';
	@override String get tmdbAiring => 'The Movie Database (по излъчване)';
	@override String get tvdbAiring => 'TheTVDB (по излъчване)';
	@override String get tvdbAbsolute => 'TheTVDB (абсолютна подредба)';
	@override String get metadataLanguage => 'Език на метаданните';
	@override String get useOriginalTitle => 'Използвай оригиналното заглавие';
	@override String get preferredAudioLanguage => 'Предпочитан аудио език';
	@override String get preferredSubtitleLanguage => 'Предпочитан език за субтитри';
	@override String get subtitleMode => 'Режим за автоматичен избор на субтитри';
	@override String get manuallySelected => 'Ръчно избрани';
	@override String get shownWithForeignAudio => 'Показване при чуждоезично аудио';
	@override String get alwaysEnabled => 'Винаги включени';
	@override String get tags => 'Тагове';
	@override String get addTag => 'Добави таг';
	@override String get genre => 'Жанр';
	@override String get director => 'Режисьор';
	@override String get writer => 'Сценарист';
	@override String get producer => 'Продуцент';
	@override String get country => 'Държава';
	@override String get collection => 'Колекция';
	@override String get label => 'Етикет';
	@override String get quickTag => 'Бърз таг...';
}

// Path: matchScreen
class _Translations$matchScreen$bg extends Translations$matchScreen$en {
	_Translations$matchScreen$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get match => 'Съпостави...';
	@override String get fixMatch => 'Поправи съвпадение...';
	@override String get unmatch => 'Премахни съвпадение';
	@override String get unmatchConfirm => 'Да се изчисти ли това съвпадение? Plex ще го третира като несъпоставено, докато не бъде съпоставено отново.';
	@override String get unmatchSuccess => 'Съвпадението на елемента е премахнато';
	@override String get unmatchFailed => 'Неуспешно премахване на съвпадението на елемента';
	@override String get matchApplied => 'Съвпадението е приложено';
	@override String get matchFailed => 'Неуспешно прилагане на съвпадение';
	@override String get titleHint => 'Заглавие';
	@override String get yearHint => 'Година';
	@override String get search => 'Търсене';
	@override String get noMatchesFound => 'Няма намерени съвпадения';
}

// Path: serverTasks
class _Translations$serverTasks$bg extends Translations$serverTasks$en {
	_Translations$serverTasks$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Задачи на сървъра';
	@override String get failedToLoad => 'Неуспешно зареждане на задачи';
	@override String get noTasks => 'Няма изпълняващи се задачи';
}

// Path: trakt
class _Translations$trakt$bg extends Translations$trakt$en {
	_Translations$trakt$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Trakt';
	@override String get connected => 'Свързан';
	@override String connectedAs({required Object username}) => 'Свързан като @${username}';
	@override String get disconnectConfirm => 'Да се прекъсне ли Trakt акаунтът?';
	@override String get disconnectConfirmBody => 'Luroka ще спре да изпраща събития към Trakt. Можете да се свържете отново по всяко време.';
	@override String get scrobble => 'Скроблиране в реално време';
	@override String get scrobbleDescription => 'Изпращай събития за пускане, пауза и спиране към Trakt по време на възпроизвеждане.';
	@override String get watchedSync => 'Синхронизирай статус гледано';
	@override String get watchedSyncDescription => 'Когато маркирате елементи като гледани в Luroka, те се маркират и в Trakt.';
}

// Path: mdblistShelves
class _Translations$mdblistShelves$bg extends Translations$mdblistShelves$en {
	_Translations$mdblistShelves$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get pasteFromPhone => 'Поставяне от телефона';
	@override String get pasteOnPhone => 'Поставете връзката към MDBList в дистанционното управление на телефона.';
	@override String get connectFromPhone => 'Отворете дистанционното управление на телефона и изберете този телевизор. Използвайте същата Wi-Fi мрежа.';
	@override String get scanFromPhone => 'Отворете дистанционното управление на телефона и сканирайте този код. Използвайте същата Wi-Fi мрежа.';
	@override String get scanTvCode => 'Сканиране на кода на телевизора';
	@override String get invalidTvCode => 'Това не е код за дистанционното управление. Сканирайте кода на телевизора.';
	@override String get cameraUnavailable => 'Камерата не е достъпна. Разрешете достъп до нея в настройките на телефона.';
	@override String get title => 'Рафтове от MDBList';
	@override String get addLink => 'Добави връзка от MDBList';
	@override String get invalidLink => 'Въведи връзка към списък от mdblist.com.';
	@override String get loadFailed => 'Списъкът от MDBList не можа да се зареди.';
	@override String get imdb => 'Използвай списък от IMDb';
	@override String get imdbHelp => 'За да запазиш списъка си в IMDb личен, експортирай го като CSV и го импортирай в настройките на MDBList в секцията за импортиране от други услуги. За периодично обновяване добави публичен списък от IMDb в Моите списъци → Външни списъци. После обнови тази страница.';
	@override String get importCsv => 'Указания за импорт на CSV';
	@override String get external => 'Външни списъци';
}

// Path: seerr
class _Translations$seerr$bg extends Translations$seerr$en {
	_Translations$seerr$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get yourRequest => 'Вашата заявка';
	@override String get statusApproved => 'Одобрена';
	@override String get editSeasons => 'Редактиране на сезони';
	@override String get cancelRequest => 'Отказ на заявката';
	@override String get cancelRequestConfirm => 'Да се отмени ли тази заявка в Seerr?';
	@override String get retryRequest => 'Повтори заявката';
	@override String get openInSeerr => 'Отвори в Seerr';
	@override String get copySeerrLink => 'Копирай връзката';
	@override String get checkLibrariesAgain => 'Провери библиотеките ми отново';
	@override String get cantReachSeerr => 'Няма връзка със Seerr';
	@override String get requestDeclined => 'Отхвърлена';
	@override String get requestFailedStatus => 'Заявката е неуспешна';
	@override String get requestChanged => 'Заявката е променена в Seerr. Провери състоянието и опитай отново.';
	@override String get requestChangeFailed => 'Заявката не се обнови';
	@override String get myRequests => 'Моите заявки';
	@override String get readyToWatch => 'Готово за гледане';
	@override String newReadyRequests({required Object count}) => '${count} нови';
	@override String get clearReady => 'Изчисти списъка с готови';
	@override String get showCleared => 'Покажи изчистените';
	@override String get restoreCleared => 'Възстанови изчистените';
	@override String get showArchived => 'Покажи архивираните';
	@override String get archiveRequest => 'Архивирай';
	@override String get archiveCompleted => 'Архивирай приключените заявки';
	@override String get archiveCompletedConfirm => 'Да се преместят ли готовите, отказаните и неуспешните заявки в архива? Можеш да ги възстановиш по всяко време.';
	@override String get restoreRequest => 'Възстанови';
	@override String get awaitingApproval => 'Чака одобрение';
	@override String get needsAttention => 'Изисква внимание';
	@override String get searchAndRequest => 'Търси и заяви в Seerr';
	@override String get availableInSeerr => 'Налично според Seerr';
	@override String get notInYourLibraries => 'Според Seerr заглавието е налично, но не е намерено в библиотеките ви. Състоянието може да е остаряло.';
	@override String get requestHistoryFailed => 'Заявките ти не се заредиха';
	@override String get noMyRequests => 'Няма заявки за показване';
	@override String get readyNotifications => 'Известия за готови заглавия';
	@override String get readyNotificationsDenied => 'Разрешете известията за Luroka в настройките на телефона си.';
	@override String get watchNow => 'Гледай сега';
	@override String requestIsReady({required Object title}) => 'Заявката ти е готова: ${title}';
	@override String get title => 'Seerr';
	@override String get connectTitle => 'Свързване със Seerr';
	@override String get serverUrl => 'URL на сървъра';
	@override String get serverUrlHelper => 'Адресът на твоята Seerr инстанция';
	@override String get checkServer => 'Продължи';
	@override String get signInWithJellyfin => 'Вход с Jellyfin';
	@override String get signInWithEmby => 'Вход с Emby';
	@override String get signInWithLocal => 'Използвай локален акаунт';
	@override String get email => 'Имейл';
	@override String get noSignInMethods => 'Тази Seerr инстанция не предлага метод за вход, който Luroka поддържа.';
	@override String get instance => 'Инстанция';
	@override String get disconnectConfirm => 'Да се прекъсне ли Seerr?';
	@override String get disconnectConfirmBody => 'Luroka ще забрави тази Seerr инстанция. Можете да се свържете отново по всяко време.';
	@override String get request => 'Заяви';
	@override String get request4k => 'Заяви в 4K';
	@override String get seasons => 'Сезони';
	@override String get allSeasons => 'Всички сезони';
	@override String get chooseEpisodes => 'Избери епизоди';
	@override String get nextEpisode => 'Следващият липсващ епизод';
	@override String get nextFiveEpisodes => 'Следващите 5 липсващи епизода';
	@override String episodeSelectionCount({required Object episodes}) => 'Избрани: ${episodes}';
	@override String episodeSelectionEstimate({required Object episodes}) => 'Избрани: около ${episodes}';
	@override String largeEpisodeRequest({required Object limit}) => 'Заявката включва повече от ${limit} епизода. Можеш да продължиш или да избереш по-малко.';
	@override String episodesSelected({required Object episodes}) => 'Избрани епизоди: ${episodes}';
	@override String get requestEpisodes => 'Заяви епизоди';
	@override String get episodeListFailed => 'Епизодите за този сезон не можаха да се заредят.';
	@override String get episodeRequestsUnavailable => 'Този сървър не позволява заявки за отделни епизоди.';
	@override String get episodeTitleNotMatched => 'Сериалът няма TMDB идентификатор. Опитай да го намериш чрез търсенето в Seerr.';
	@override String seasonEpisode({required Object season, required Object episode}) => 'Сезон ${season}, епизод ${episode}';
	@override String get advancedOptions => 'Разширени';
	@override String get destinationServer => 'Целеви сървър';
	@override String get qualityProfile => 'Профил за качество';
	@override String get rootFolder => 'Основна папка';
	@override String get languageProfile => 'Езиков профил';
	@override String get tags => 'Етикети';
	@override String get noTags => 'Няма етикети';
	@override String defaultOption({required Object name}) => '${name} (по подразбиране)';
	@override String get animeNote => 'Този сериал е аниме.';
	@override String get requestSubmitted => 'Заявката е изпратена';
	@override String requestFailed({required Object error}) => 'Заявката се провали: ${error}';
	@override String get requestsLoadFailed => 'Неуспешно зареждане на опциите за заявка';
	@override String get nothingToRequest => 'Всичко вече е налично или заявено.';
	@override String get statusAvailable => 'Налично';
	@override String get statusPartiallyAvailable => 'Частично налично';
	@override String get notifyMe => 'Извести ме при наличност';
	@override String get notificationsOn => 'Известията са включени';
	@override String get alreadyRequested => 'Вече е заявено';
	@override String get monitoring => 'Това заглавие се следи. Ще ви известим в Luroka, когато се появи в библиотеката ви.';
	@override String get watchingAvailability => 'Следени за наличност';
	@override String get stopWatching => 'Спиране на известията';
	@override String get requestMissing => 'Заяви липсващите сезони';
	@override String get requestAgain => 'Заяви отново';
	@override String get watchFailed => 'Известията не бяха обновени.';
	@override String get statusRequested => 'Заявено';
	@override String get statusProcessing => 'Обработва се';
	@override String get statusBlocklisted => 'В списъка с блокирани';
	@override String couldNotReach({required Object url, required Object error}) => 'Неуспешна връзка с ${url}: ${error}';
	@override String noInstanceAtUrl({required Object url, required Object status}) => 'На ${url} няма инстанция на Seerr (HTTP ${status})';
	@override String get behindAuthProxy => 'Вместо Seerr отговори удостоверяващ обратен прокси (SSO или HTTP удостоверяване). Luroka не може да влезе през него: настройте пътя /api/v1 на Seerr да заобикаля проксито за това приложение или използвайте адрес, който достига Seerr директно.';
	@override String get invalidUrl => 'Въведете адрес на сървър като https://seerr.example.com';
	@override String get quickConnectUnsupported => 'Тази Seerr инстанция не поддържа Quick Connect. Изисква се Seerr 3.4 или по-нова версия.';
	@override String get notInitialized => 'Тази инстанция на Seerr не е завършила първоначалната настройка';
	@override String get noPlexTokenForReauth => 'Няма наличен Plex токен за повторен вход';
	@override String get noStoredCredentials => 'Няма запазени данни за повторен вход';
	@override String get signInRejected => 'Входът беше отхвърлен';
	@override String get noSessionCookie => 'Seerr не издаде бисквитка за сесията';
	@override String get freshCookieRejected => 'Seerr отхвърли новата бисквитка за сесията';
	@override String get noUserInformation => 'Seerr не върна информация за потребителя';
	@override String get sessionRejectedAfterReauth => 'Сесията беше отхвърлена след повторния вход';
	@override String get permissionDenied => 'Seerr отказа това действие: акаунтът ви вече няма необходимото разрешение';
	@override String get permissionRevoked => 'Вече нямате разрешение да заявявате това';
}

// Path: services
class _Translations$services$bg extends Translations$services$en {
	_Translations$services$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Услуги';
	@override String get hubSubtitle => 'Синхронизирай прогреса на гледане и заявявай нови заглавия.';
	@override String get discoverySection => 'Откриване и заявки';
	@override String get trackingSection => 'Проследяване и списъци';
	@override String get seerrDescription => 'Намирайте филми и сериали и изпращайте заявки от вашия Seerr сървър.';
	@override String get tmdbDescription => 'Откривайте филми и сериали, постери, оценки и подробности.';
	@override String get traktDescription => 'Проследявайте филми и сериали, синхронизирайте статуса на гледане и управлявайте списъка си за гледане.';
	@override String get malDescription => 'Поддържайте списъка си с аниме и напредъка на гледане синхронизирани.';
	@override String get anilistDescription => 'Следете аниме и синхронизирайте напредъка си с AniList.';
	@override String get simklDescription => 'Проследявайте филми, сериали и аниме със Simkl.';
	@override String get mdblistDescription => 'Свържете списъците и оценките си за филми в MDBList.';
	@override String connectionIntro({required Object service}) => 'Свържете ${service} с текущия си профил в Luroka. Можете да управлявате връзката и настройките ѝ тук по всяко време.';
	@override String connectService({required Object service}) => 'Свързване с ${service}';
	@override String get seerrConnectDescription => 'Свържете своя Seerr сървър, за да откривате и заявявате филми и сериали от Luroka.';
	@override String get seerrServerStep => 'Въведете адреса, с който отваряте Seerr. Ще проверим кои начини за вход поддържа сървърът ви.';
	@override String get seerrSignInStep => 'Изберете начин за вход, поддържан от сървъра ви.';
	@override String get integrations => 'Интеграции';
	@override String get notConnected => 'Няма връзка';
	@override String connectedAs({required Object username}) => 'Свързан като @${username}';
	@override String get scrobble => 'Проследявай прогреса автоматично';
	@override String get scrobbleDescription => 'Обновявай списъка си, когато завършиш епизод или филм.';
	@override String disconnectConfirm({required Object service}) => 'Да се прекъсне ли ${service}?';
	@override String disconnectConfirmBody({required Object service}) => 'Luroka ще спре да обновява ${service}. Можете да се свържете отново по всяко време.';
	@override String connectFailed({required Object service}) => 'Неуспешно свързване с ${service}. Опитайте отново.';
	@override late final _Translations$services$names$bg names = _Translations$services$names$bg._(_root);
	@override late final _Translations$services$simklReconnect$bg simklReconnect = _Translations$services$simklReconnect$bg._(_root);
	@override late final _Translations$services$deviceCode$bg deviceCode = _Translations$services$deviceCode$bg._(_root);
	@override late final _Translations$services$oauthProxy$bg oauthProxy = _Translations$services$oauthProxy$bg._(_root);
	@override late final _Translations$services$pendingAuth$bg pendingAuth = _Translations$services$pendingAuth$bg._(_root);
	@override late final _Translations$services$libraryFilter$bg libraryFilter = _Translations$services$libraryFilter$bg._(_root);
}

// Path: offlineRecovery
class _Translations$offlineRecovery$bg extends Translations$offlineRecovery$en {
	_Translations$offlineRecovery$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Вашите сървъри са офлайн';
	@override String get description => 'Вашите изтеглени файлове все още са налични. Опитайте да се свържете отново, когато сървърът ви се върне, или добавете друг сървър.';
	@override String get appleTvDescription => 'Luroka не можа да се свърже с медийните ви сървъри. Опитайте да се свържете отново, когато са налични, или добавете друг сървър, за да продължите да гледате.';
	@override String get kidsDescription => 'Не успяхме да се свържем с вашия медиен сървър. Опитайте да се свържете отново или помолете родител за помощ.';
	@override String get retrying => 'Свързване...';
	@override String get addServer => 'Добавяне на сървър';
}

// Path: releaseUpdates
class _Translations$releaseUpdates$bg extends Translations$releaseUpdates$en {
	_Translations$releaseUpdates$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get manualInstructions => 'Изтеглете архива на изданието от GitHub, разархивирайте APK и го инсталирайте на вашето Android устройство.';
	@override String get tvInstructions => 'Отворете този адрес на телефона или компютъра си или сканирайте QR кода, за да изтеглите изданието.';
	@override String get pressBackAgain => 'Натиснете Назад отново, за да излезете от възпроизвеждането';
}

// Path: profileIntegrations
class _Translations$profileIntegrations$bg extends Translations$profileIntegrations$en {
	_Translations$profileIntegrations$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Направете Luroka ваш';
	@override String get description => 'Свържете любимите си услуги, за да следите какво гледате и да поискате нови филми и предавания. Всеки Luroka профил има свои собствени връзки.';
	@override String get step => 'Интеграции по избор';
	@override String get examples => 'Trakt · Simkl · AniList · MyAnimeList · Seerr';
	@override String get connect => 'Разгледайте интеграциите';
	@override String get later => 'Настройте по-късно';
	@override String get manage => 'Управление на интеграции';
	@override String forProfile({required Object name}) => 'Връзки за ${name}';
}

// Path: profileSetupGuide
class _Translations$profileSetupGuide$bg extends Translations$profileSetupGuide$en {
	_Translations$profileSetupGuide$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get useDefaults => 'Използване на настройките по подразбиране';
	@override String get tabletSpotlightStyle => 'Стил на акцента за таблет';
	@override String get spotlightClassic => 'Класически';
	@override String get spotlightMarquee => 'Афиш';
	@override String get spotlightTonight => 'Избор за тази вечер';
	@override String get phoneSpotlight => 'Кино акцент за телефон';
	@override String get phoneSpotlightCinematic => 'Хоризонтално изображение със заглавие върху него';
	@override String get phoneSpotlightClassic => 'Класическа плакатна карта';
	@override String get title => 'Настройка на профила';
	@override String get description => 'Изберете как Luroka изглежда и се чувства за този профил на това устройство. Можете да промените всичко по-късно в Настройки.';
	@override String get appearanceStep => 'Външен вид';
	@override String get homeStep => 'Вашият начален екран';
	@override String get preview => 'Преглед';
	@override String get previewTitle => 'Вашият дом';
	@override String get previewPoster => 'Плакат';
	@override String get posterArtwork => 'Само произведения на изкуството';
	@override String get posterWithDetails => 'Показване на подробности за плаката';
	@override String get musicDescription => 'Пуснете филм или тема на предаване, докато страницата с подробности е отворена, когато е налична.';
	@override String get moreThemes => 'Още теми';
	@override String get fewerThemes => 'По-малко теми';
	@override String get spotlightHeading => 'Какво трябва да се появи в Spotlight?';
	@override String get progressHeading => 'Продължете да гледате и напред';
	@override String get skip => 'Използвайте настройките по подразбиране и започнете да гледате';
	@override String get finish => 'Започнете да гледате';
	@override String get back => 'Назад';
	@override String get kContinue => 'Продължи';
	@override String get chooseLater => 'Изберете библиотеки по-късно';
	@override String get libraryScope => 'Това променя това, което се появява в Luroka за този профил; не променя разрешенията на сървъра.';
	@override String get createdTitle => 'Профилът е създаден';
	@override String get createdDescription => 'Вашият нов профил е готов. Притежателят му може да го персонализира при първото отваряне.';
	@override String get switchProfile => 'Преминете към този профил';
	@override String get stayHere => 'Останете в текущия профил';
}

// Path: animeFavorites
class _Translations$animeFavorites$bg extends Translations$animeFavorites$en {
	_Translations$animeFavorites$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get filter => 'Аниме';
	@override String get manage => 'Управление на аниме';
	@override String get description => 'Автоматичното откриване използва имена на аниме библиотеки и налични аниме тагове или идентификатори. Изберете библиотеки и коригирайте отделни любими. Изборите се запазват на това устройство за вашия профил.';
	@override String get libraries => 'Аниме библиотеки';
	@override String get libraryHint => 'Библиотеките с име Anime се разпознават автоматично. Изберете библиотека, за да промените нейната класификация.';
	@override String get titles => 'Любими заглавия';
	@override String get titleHint => 'Изберете заглавие, за да го маркирате като аниме, или коригирайте автоматично съвпадение.';
	@override String get automatic => 'Автоматичен';
	@override String get include => 'Аниме';
	@override String get exclude => 'Не аниме';
	@override String get automaticIncluded => 'Автоматично · Аниме';
	@override String get automaticExcluded => 'Автоматично · Не е аниме';
	@override String get noLibraries => 'Няма налични свързани библиотеки.';
	@override String get noTitles => 'Няма налични любими филми или предавания.';
	@override String get empty => 'Няма намерени любими аниме. Проверете вашите аниме библиотеки или маркирайте заглавие като аниме.';
	@override String get saveFailed => 'Настройките ви за аниме не можаха да бъдат запазени. Моля, опитайте отново.';
}

// Path: addServer
class _Translations$addServer$bg extends Translations$addServer$en {
	_Translations$addServer$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String addMediaBrowserTitle({required Object product}) => 'Добави ${product} сървър';
	@override String get serverUrls => 'URL адреси на сървъра';
	@override String get serverUrlsHelper => 'Позволени са няколко URL адреса, разделени със запетаи.';
	@override String get findServer => 'Намери сървър';
	@override String searchingLocalMediaBrowserServers({required Object product}) => 'Търсене на локални ${product} сървъри...';
	@override String localMediaBrowserServers({required Object product}) => 'Запазени и близки ${product} сървъри';
	@override String get username => 'Потребителско име';
	@override String get password => 'Парола';
	@override String get signIn => 'Вход';
	@override String get change => 'Промени';
	@override String get required => 'Задължително';
	@override String couldNotReachServer({required Object error}) => 'Сървърът не може да бъде достигнат: ${error}';
	@override String signInFailed({required Object error}) => 'Входът е неуспешен: ${error}';
	@override String quickConnectFailed({required Object error}) => 'Quick Connect не бе успешно: ${error}';
	@override String get addPlexTitle => 'Вход с Plex';
	@override String get pinExpired => 'PIN-ът изтече преди вход. Моля, опитайте отново.';
	@override String failedToRegisterAccount({required Object error}) => 'Неуспешна регистрация на акаунт: ${error}';
	@override String enterMediaBrowserUrlError({required Object product}) => 'Въведете URL адреса на вашия ${product} сървър';
	@override String get addConnectionTitle => 'Добави връзка';
	@override String addConnectionTitleScoped({required Object name}) => 'Добави към ${name}';
	@override String get signInWithPlexCard => 'Вход с Plex';
	@override String get signInWithPlexCardSubtitle => 'Удостоверете това устройство. Споделените сървъри се добавят.';
	@override String get signInWithPlexCardSubtitleScoped => 'Удостоверете Plex акаунт. Домашните потребители стават профили.';
	@override String connectToMediaBrowserCard({required Object product}) => 'Свържи се с ${product}';
	@override String get connectToMediaBrowserCardSubtitle => 'Въведете URL адреса на сървъра, потребителското име и паролата.';
	@override String connectToMediaBrowserCardSubtitleScoped({required Object product, required Object name}) => 'Впишете се в своя ${product} сървър. Обвързва се с ${name}.';
	@override String get borrowFromAnotherProfile => 'Използвай от друг профил';
	@override String get borrowFromAnotherProfileSubtitle => 'Използвай връзка от друг профил. PIN-защитените профили изискват PIN.';
	@override String get invalidCredentials => 'Невалидно потребителско име или парола';
	@override String get authResponseNotJson => 'Отговорът при удостоверяване не беше валиден JSON';
	@override String get authResponseIncomplete => 'Отговорът за вход от сървъра беше непълен';
	@override String get quickConnectRejected => 'Quick Connect беше отхвърлен от сървъра';
	@override String get quickConnectNotJson => 'Отговорът на Quick Connect не беше валиден JSON';
	@override String get quickConnectMissingFields => 'В отговора на Quick Connect липсва код или таен ключ';
	@override String get quickConnectPollRejected => 'Запитването на Quick Connect беше отхвърлено от сървъра';
	@override String get serverTimedOut => 'Сървърът не отговори навреме';
	@override String get responseNotJson => 'Отговорът на сървъра не беше валиден JSON';
	@override String responseMissingIdentity({required Object product}) => 'В отговора липсва ID или име на сървъра — това сървър на ${product} ли е?';
	@override String probeFailed({required Object error}) => 'Сървърът не може да бъде достигнат: ${error}';
	@override String enterAtLeastOneUrl({required Object product}) => 'Въведете поне един URL на сървър на ${product}';
	@override String noReachableServer({required Object product}) => 'Не беше намерен достъпен сървър на ${product}';
	@override String urlsPointToDifferentServers({required Object product}) => 'Тези URL адреси сочат към различни сървъри на ${product}';
	@override String urlDoesNotMatchServer({required Object product}) => 'Този URL не съответства на сървъра на ${product}';
	@override String get redirectUnsupported => 'Сървърът пренасочи към неподдържан URL';
	@override String redirectDifferentHost({required Object product}) => 'Сървърът пренасочи към друг хост. Въведете директно крайния URL на ${product}.';
	@override String get redirectInsecure => 'Сървърът пренасочи от HTTPS към незащитен URL';
	@override String redirectUnsupportedEnterFinal({required Object product}) => 'Сървърът пренасочи към неподдържан URL. Въведете директно крайния URL на ${product}.';
}

// Path: episodeDetails
class _Translations$episodeDetails$bg extends Translations$episodeDetails$en {
	_Translations$episodeDetails$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get previous => 'Предишен епизод';
	@override String get next => 'Следващ епизод';
}

// Path: tvEdgeMenu
class _Translations$tvEdgeMenu$bg extends Translations$tvEdgeMenu$en {
	_Translations$tvEdgeMenu$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Навигация на телевизора';
	@override String get top => 'Горна лента';
	@override String get both => 'Горна лента и странично меню';
	@override String get hint => 'Натиснете наляво от първия елемент на реда, за да отворите страничното меню. Натиснете надясно или Назад, за да се върнете.';
	@override String get tryMenu => 'Изпробвайте навигацията';
	@override String get allLibraries => 'Всички библиотеки';
	@override String get browse => 'Разглеждане';
	@override String get more => 'Още';
	@override String get closeHint => 'Надясно или Назад за затваряне';
}

// Path: showDetailLayout
class _Translations$showDetailLayout$bg extends Translations$showDetailLayout$en {
	_Translations$showDetailLayout$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Оформление на подробностите за сериала';
	@override String get description => 'Изберете как да се показват сериалите и епизодите на телевизора.';
	@override String get compact => 'Компактен списък с епизоди';
	@override String get cinematic => 'Кино стил';
	@override String get seasons => 'Изберете сезон';
	@override String get episodes => 'Епизоди';
	@override String get details => 'Подробности';
	@override String get cast => 'Актьорски състав';
	@override String get related => 'Подобни заглавия';
}

// Path: iconStyles
class _Translations$iconStyles$bg extends Translations$iconStyles$en {
	_Translations$iconStyles$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Стил на иконите';
	@override String get description => 'Изберете изгледа на бутоните в приложението. Промените важат за този профил.';
	@override String get current => 'Luroka Bold';
	@override String get lucide => 'Lucide';
	@override String get lucideDescription => 'Изчистени линейни икони с резервни икони Material при липсващи символи.';
	@override String get outline => 'Material Outline';
}

// Path: kidsUi
class _Translations$kidsUi$bg extends Translations$kidsUi$en {
	_Translations$kidsUi$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get labelMoonlight => 'Лунна светлина';
	@override String get labelGalaxy => 'Галактика';
	@override String get labelRedCarpet => 'Червен килим';
	@override String get labelTreehouse => 'Къща на дърво';
	@override String get labelBeach => 'Плаж';
	@override String get labelCastle => 'Замък';
	@override String get labelCamping => 'Къмпинг';
	@override String get labelWinter => 'Зима';
	@override String get labelUnderwater => 'Под вода';
	@override String get labelTapYourFavourite => 'Докоснете любимия си';
	@override String get labelDecideLater => 'Решете по-късно';
	@override String get labelGettingYourMovieReady => 'Вашият филм се подготвя…';
	@override String get labelSkipIntro => 'Пропуснете въведението';
	@override String get labelWatchLater => 'За по-късно';
	@override String get labelSavedToWatchLater => 'Запазено за гледане по-късно';
	@override String get labelRemovedFromWatchLater => 'Премахнато от Гледайте по-късно';
	@override String get labelCarousel => 'Въртележка';
	@override String get labelBeforeBed => 'Преди лягане';
	@override String get labelNewForYou => 'Ново за вас';
	@override String get labelLittleKids => 'Малки деца';
	@override String get labelWorlds => 'Светове';
	@override String get labelExploreWorlds => 'Разгледай световете';
	@override String get labelCharacters => 'Герои';
	@override String get labelDinosaurs => 'Динозаври';
	@override String get labelDinos => 'Динос';
	@override String get labelLibraryListUnavailableCheckYourServerConnection => 'Списъкът на библиотеката не е наличен. Проверете връзката със сървъра.';
	@override String get labelServerLibraryListIncompleteCheckServerAvailability => 'Списъкът на сървърната библиотека е непълен. Проверете наличността на сървъра.';
	@override String get labelNoLibrariesReturnedByTheConnectedServers => 'Няма библиотеки, върнати от свързаните сървъри.';
	@override String get labelTravel => 'Пътуване';
	@override String get labelWatchAgain => 'Гледай отново';
	@override String get labelChooseATitle => 'Изберете заглавие';
	@override String get labelAllTitles => 'Всички заглавия';
	@override String get labelQuickWatch => 'Накратко';
	@override String get labelAddedToMyFavourites => 'Добавено към Моите любими';
	@override String get labelRemovedFromMyFavourites => 'Премахнато от Моите любими';
	@override String get labelPickAStory => 'Избери история';
	@override String get labelNotTonight => 'Не тази вечер';
	@override String get labelIdWatchIt => 'Бих го гледал';
	@override String get labelLoveIt => 'Обичам го!';
	@override String get labelAnything => 'Всичко';
	@override String get labelViewer => 'Зрител';
	@override String get labelNewToUs => 'Ново за нас';
	@override String get labelFavourites => 'Любими';
	@override String get labelNoTakersThisTimeTryShufflingTheMovies => 'Без хора този път. Опитайте да разбъркате филмите.';
	@override String get labelThisMovieIsNoLongerAvailableForEveryone => 'Този филм вече не е достъпен за всички.';
	@override String get labelOff => 'Изкл.';
	@override String get labelShuffle => 'Разбъркайте';
	@override String get labelGuest => 'Гост';
	@override String get labelAddSomeone => 'Добавете някого';
	@override String get labelMum => 'Мама';
	@override String get labelDad => 'Татко';
	@override String get labelFriend => 'Приятел';
	@override String get labelEnterAName => 'Въведете име';
	@override String get labelChooseADifferentName => 'Изберете друго име.';
	@override String get labelCancel => 'Отказ';
	@override String get labelAdd => 'Добавете';
	@override String get labelFamilyNight => 'Семейна вечер';
	@override String get labelJustMe => 'Само аз';
	@override String get labelWatchTogether => 'Гледайте заедно';
	@override String get labelPastNights => 'Минали вечери';
	@override String get labelEveryoneVotesGuestsFollowTheChildrensViewingLimits => 'Всички гласуват. Гостите спазват ограниченията за гледане от деца.';
	@override String get labelContinue => 'Продължи';
	@override String get labelFunny => 'Смешно';
	@override String get labelMagic => 'Магия';
	@override String get labelAdventure => 'Приключение';
	@override String get labelAnimals => 'Животни';
	@override String get labelSleepy => 'Сънлив';
	@override String get labelAnyLength => 'Всякаква дължина';
	@override String get labelUpTo30Min => 'До 30 мин';
	@override String get labelUpTo1Hour => 'До 1 час';
	@override String get labelFullMovie => 'Пълен филм';
	@override String get labelSkipAndSurpriseUs => 'Пропуснете и ни изненадайте';
	@override String get labelFindMovies => 'Намерете филми';
	@override String get labelPickForUs => 'Изберете за нас';
	@override String get labelAllMatchingMoviesAreAlreadyHere => 'Всички съвпадащи филми вече са тук.';
	@override String get labelChooseAnotherMovie => 'Изберете друг филм';
	@override String get labelNoMatchesYetTryAnotherMoodOrLength => 'Все още няма съвпадения. Опитайте с друго настроение или дължина.';
	@override String get labelStartVoting => 'Започнете да гласувате';
	@override String get labelPickForMe => 'Изберете за мен';
	@override String get labelBrowseAll => 'Прегледайте всички';
	@override String get labelReplaceLast => 'Сменете последно';
	@override String get labelAddMovie => 'Добавяне на филм';
	@override String get labelChooseYourMovie => 'Изберете своя филм';
	@override String get label01Or2Points => '0, 1 или 2 точки';
	@override String get labelStillTiedARandomDrawPickedThisMovie => 'Все още вързан! Случаен жребий избра този филм.';
	@override String get labelStartMovie => 'Стартиране на филм';
	@override String get labelHideResults => 'Скриване на резултатите';
	@override String get labelSeeResults => 'Вижте резултатите';
	@override String get labelVoteAgain => 'Гласувайте отново';
	@override String get labelMoviesYouStartHereWillAppearOnThis => 'Филмите, които започнете тук, ще се появят на този рафт.';
	@override String get labelCouldNotSaveYourCinema => 'Киното ви не можа да бъде запазено.';
	@override String get labelDidYouEnjoyIt => 'Хареса ли ти';
	@override String get labelLovedIt => 'Хареса ми';
	@override String get labelItWasGood => 'Беше добре';
	@override String get labelNotForMe => 'Не за мен';
	@override String get labelCouldNotSaveYourRating => 'Вашата оценка не можа да бъде запазена.';
	@override String get labelMovieNight => 'Филмова вечер';
	@override String get labelWhosWatching => 'Кой гледа?';
	@override String get labelWhatsTheMood => 'Какво е настроението';
	@override String get labelChooseAMoodAndALength => 'Изберете настроение и дължина.';
	@override String get labelTonightsNominees => 'Номинираните тази вечер';
	@override String get labelChooseAMovieOrBrowseAll => 'Изберете филм или прегледайте всички.';
	@override String get labelChooseAPosterToReplaceIt => 'Изберете плакат, който да го замените.';
	@override String get labelYourVotesArePrivate => 'Вашите гласове са лични.';
	@override String get labelReady => 'Готови';
	@override String get labelItsATie => 'Това е вратовръзка!';
	@override String get labelRateTheFinalistsAgainAnotherTieGoesTo => 'Оценете отново финалистите. Друго равенство отива при теглене на случаен принцип.';
	@override String get labelFinalVote => 'Окончателно гласуване';
	@override String get labelStillTied => 'Все още вързан!';
	@override String get labelLetTheWheelDecide => 'Нека колелото реши.';
	@override String get labelTonightsMovie => 'Филмът тази вечер';
	@override String get labelTonightsWinner => 'Победител тази вечер!';
	@override String get labelChosenByDraw => 'Избран чрез жребий';
	@override String get labelChooseAMovieToRateIt => 'Изберете филм, за да го оцените.';
	@override String get labelYourCinema => 'Вашето кино';
	@override String get labelRememberedForYourNextMovieNight => 'Запомня се за следващата ви филмова вечер.';
	@override String get labelNoIntro => 'Без въведение';
	@override String get labelOriginal => 'Оригинален';
	@override String get labelLagoon => 'Лагуна';
	@override String get labelPeach => 'Праскова';
	@override String get labelLilac => 'Люляк';
	@override String get labelSailor => 'Моряк';
	@override String get labelExplorer => 'Изследовател';
	@override String get labelBest => 'Най-доброто';
	@override String get labelMovies => 'Филми';
	@override String get labelLibraryUnavailable => 'Библиотеката е недостъпна';
	@override String get labelNoMorePermittedEpisodesAvailable => 'Няма налични повече разрешени епизоди';
	@override String get labelWholeSeason => 'Цял сезон';
	@override String get labelSaveSelection => 'Запазване на селекцията';
	@override String get labelCouldNotLoadEpisodesTryAgain => 'Епизодите не можаха да се заредят. Опитайте отново.';
	@override String get labelNoMoviesFitThisTripTryMoreTime => 'Няма филми, подходящи за това пътуване. Опитайте повече време или свободно пространство.';
	@override String get labelSelected => 'Избрано';
	@override String get labelDownloaded => 'Изтеглено';
	@override String get labelSmallest => 'Най-малък';
	@override String get labelPackForMyTrip => 'Опаковка за пътуването ми';
	@override String get labelPickYourTripLengthAndFilePreferencePack => 'Изберете дължината на пътуването и предпочитанията си за файлове. Пакетът за моето пътуване замества селекцията с подходящи филми. Качеството зависи от наличните версии.';
	@override String get labelSearchTitles => 'Търсете заглавия';
	@override String get labelJumpToLetter => 'Преминете към буквата';
	@override String get labelAll => 'Всички';
	@override String get labelShows => 'ТВ сериали';
	@override String get labelNoTitlesHereYet => 'Тук все още няма заглавия';
	@override String get labelCouldNotCancelDownload => 'Изтеглянето не можа да бъде отменено';
	@override String get labelShow => 'ТВ сериал';
	@override String get labelContinueWatching => 'Продължете да гледате';
	@override String get labelShortAdventures => 'Кратки приключения';
	@override String get labelMiniMovies => 'Мини филми';
	@override String get labelSomethingNew => 'Нещо ново';
	@override String get labelFindMoreShows => 'Намерете още предавания';
	@override String get labelResume => 'Продължи';
	@override String get labelPlay => 'Пусни';
	@override String get labelStartWatching => 'Започнете да гледате';
	@override String get labelPreviousTitle => 'Предишно заглавие';
	@override String get labelNextTitle => 'Следващото заглавие';
	@override String get labelDetails => 'Подробности';
	@override String get labelRemoveFavourite => 'Премахване на любимите';
	@override String get labelAddFavourite => 'Добавяне на любими';
	@override String get labelRemoveFromWatchLater => 'Премахване от Гледайте по-късно';
	@override String get labelAddToWatchLater => 'Добавете към Гледайте по-късно';
	@override String get labelPlayAgain => 'Играйте отново';
	@override String get labelMoreEpisodes => 'Още епизоди';
	@override String get labelJustOneEpisode => 'Само един епизод';
	@override String get labelFinishAMovieOrEpisodeAndItWill => 'Завършете филм или епизод и той ще се появи тук.';
	@override String get labelYourFinishedStoriesArentAvailableRightNow => 'Завършените ви истории не са налични в момента.';
	@override String get labelChooseYourFirstStoryForThisCollection => 'Изберете първата си история за тази колекция.';
	@override String get labelNoStoriesFitThisTimeTryALonger => 'Този път няма подходящи истории. Опитайте по-дълъг избор.';
	@override String get labelPickAnotherStory => 'Изберете друга история';
	@override String get labelAddTitles => 'Добавете заглавия';
	@override String get labelKidsRadio => 'Детско радио';
	@override String get labelMyFavourites => 'Любими';
	@override String get labelSomeStoriesAreUnavailable => 'Някои истории са недостъпни';
	@override String get labelSeeAll => 'Вижте всички';
	@override String get labelMyCollections => 'Моите колекции';
	@override String get labelEditCollections => 'Редактиране на колекции';
	@override String get labelPrepareForTravelParentPin => 'Подгответе се за пътуване · ПИН на родител';
	@override String get labelWaitingForAnAvailableCopy => 'В очакване на налично копие';
	@override String get labelWaitingForTheHostToPickAMovie => 'Изчаква се домакинът да избере филм';
	@override String get labelThemeColour => 'Цвят на темата';
	@override String get labelDefault => 'По подразбиране';
	@override String get labelSaved => 'Запазено';
	@override String get labelCouldNotPlayThisTrack => 'Този запис не можа да се възпроизведе.';
	@override String get labelNoApprovedTracksAvailableRightNow => 'В момента няма налични одобрени записи.';
	@override String get labelSleepTimer => 'Таймер за заспиване';
	@override String get labelMusicAndStoriesPickedByAParent => 'Музика и приказки, избрани от родител';
	@override String get labelTravelMyDownloads => 'Пътуване • Моите изтегляния';
	@override String get labelWaitingForAParent => 'В очакване на родител';
	@override String get labelAskAParent => 'Попитайте родител';
	@override String get labelHomeStyle => 'Домашен стил';
	@override String get labelAuto => 'Авто';
	@override String get labelKids => 'Деца';
	@override String get labelOlderKids => 'По-големи деца';
	@override String get labelMyCompanion => 'Моят спътник';
	@override String get labelReadFocusedTitlesAloud => 'Прочетете фокусираните заглавия на глас';
	@override String get labelHomeAvatarAccessory => 'Аксесоар за домашен аватар';
	@override String get labelOutfit => 'Облекло';
	@override String get labelColour => 'Цвят';
	@override String get labelFamilyIntelligence => 'Семейна интелигентност';
	@override String get labelCheckAgeRatingsReviewTitlesAndSetContent => 'Проверете възрастовите оценки, прегледайте заглавията и задайте ограничения за съдържанието';
	@override String get labelSensitiveContent => 'Чувствително съдържание';
	@override String get labelHidesMatchesInEnglishDescriptionsGenresAndAdvisories => 'Скрива съвпаденията в английски описания, жанрове и съвети. Липсващи или непълни етикети могат да пропуснат сцени.';
	@override String get labelTravelDownloadAllowance => 'Надбавка за изтегляне при пътуване';
	@override String get labelUsesReportedMediaSizesExistingDownloadsAreKept => 'Използва отчетени размери на медиите. Съществуващите изтегляния се запазват.';
	@override String get labelNoLimit => 'Без ограничение';
	@override String get labelPlayTheNextEpisodeAutomatically => 'Автоматично пускане на следващия епизод';
	@override String get labelAlwaysOffInTheLast30MinutesBefore => 'Винаги изключен през последните 30 минути преди лягане.';
	@override String get labelOnlyStartMoviesThatFitBeforeBedtime => 'Стартирайте само филми, които са подходящи преди лягане';
	@override String get labelUsesTheFullRuntimeMoviesWithoutARuntime => 'Използва пълното време на изпълнение. Филмите без време за изпълнение трябва да са изключени.';
	@override String get labelSaturdayAndSunday => 'Събота и неделя';
	@override String get labelUseDailyLimit => 'Използвайте дневен лимит';
	@override String get labelLearningHours => 'Учебни часове';
	@override String get labelOnlyTitlesMarkedByAParentInKids => 'Само заглавия, маркирани от родител в Детски профили, могат да се възпроизвеждат през тези часове. Без маркирани заглавия възпроизвеждането е блокирано.';
	@override String get labelLearningStarts => 'Ученето започва';
	@override String get labelLearningEnds => 'Ученето приключва';
	@override String get labelLearning => 'Учене';
	@override String get labelReviewOnThisDevice => 'Преглед на това устройство';
	@override String get labelAllowOnePlaybackStart => 'Разрешете едно стартиране на възпроизвеждане';
	@override String get labelApproveThisEpisode => 'Одобрете този епизод';
	@override String get labelAlwaysApproveAgeAndLibraryRulesStillApply => 'Винаги одобрявайте • правилата за възрастта и библиотеката все още се прилагат';
	@override String get labelDeny => 'Отказвам';
	@override String get labelNoLibraryTitlesOnHomeOpenAMovie => 'Няма библиотечни заглавия на началната страница. Отворете филм или шоу и изберете Детски профили.';
	@override String get labelAParentRatingCanFillAMissingRating => 'Една родителска оценка може да запълни липсваща оценка. Все още се прилагат по-строги правила за възрастта и библиотеката.';
	@override String get labelParentMinimumAge => 'Минимална възраст на родителите';
	@override String get labelNotSet => 'Не е зададено';
	@override String get labelNotAssessed => 'Не е оценено';
	@override String get labelBlockThisTitle => 'Блокирайте това заглавие';
	@override String get labelConflictingTitleIdsCheckYourServerMatch => 'Конфликтни идентификатори на заглавия · проверете съответствието на вашия сървър';
	@override String get labelBlocked => 'Блокиран';
	@override String get labelFamilyGuide => 'Семеен справочник';
	@override String get labelMovieNightCinemaIntro => 'Кино интро на филмовата нощ';
	@override String get labelShowTheTheatreWhileTheMovieLoads => 'Покажете театъра, докато филмът се зарежда.';
	@override String get labelWorldsLibraryCheck => 'Проверка на световната библиотека';
	@override String get labelAllAvailableLibrariesLoaded => 'Всички налични библиотеки са заредени.';
	@override String get labelCheckUsUkAndGermanCertificationsThroughTmdb => 'Проверете сертификати за САЩ, Обединеното кралство и Германия чрез TMDB и потърсете улики за съдържание в описанията на Cinemeta. Чековете споделят идентификатори на заглавия, а не подробности за дъщерни. Отзивите се запазват на това устройство.';
	@override String get labelCheckMoviesAndShowsOnHome => 'Проверете филми и предавания на началната страница';
	@override String get labelCheckThisTitle => 'Проверете това заглавие';
	@override String get labelOnlyVerifiedTitles => 'Само проверени заглавия';
	@override String get labelHideUncheckedTitlesAndConflictingRatingsUntilReviewed => 'Скрийте непроверените заглавия и противоречивите оценки, докато не бъдат прегледани. Изисква се известна възраст.';
	@override String get labelContentLimits => 'Ограничения на съдържанието';
	@override String get labelMaximumIntensityAllowed => 'Максимално разрешен интензитет';
	@override String get labelUsesYourAssessmentsAndEnglishMetadataCluesUnlabelled => 'Използва вашите оценки и улики за метаданни на английски език. Неозначените сцени могат да бъдат пропуснати.';
	@override String get labelNeedsReview => 'Има нужда от преглед';
	@override String get labelCheckedTitles => 'Проверени заглавия';
	@override String get labelPyjamas => 'Пижами';
	@override String get labelGoodnight => 'Лека нощ';
	@override String get labelFinishThisEpisode => 'Завършете този епизод';
	@override String get labelRemoveFromKidsRadio => 'Премахване от Детско радио';
	@override String get labelAddToKidsRadioRatingAndLibraryRules => 'Добавяне към Детско радио • Важат правилата за рейтинг и библиотека';
	@override String get labelRemoveFromAskAParent => 'Премахване от Попитайте родител';
	@override String get labelShowTitleInAskAParent => 'Показване на заглавието в Попитайте родител';
	@override String get labelRemoveFromLearningHours => 'Премахване от учебните часове';
	@override String get labelAllowDuringLearningHours => 'Разрешете по време на учебните часове';
	@override String get labelRemoveFromParentPicks => 'Премахване от избора на родител';
	@override String get labelSendToParentPicks => 'Изпратете до избора на родителите';
	@override String get labelUnhide => 'Показване';
	@override String get labelHide => 'Скрий се';
	@override String get labelRemoveApproval => 'Премахване на одобрението';
	@override String get labelApprove => 'Одобряване';
	@override String get labelApproveForAllLinkedKids => 'Одобряване за всички свързани деца';
	@override String get labelParentPicks => 'Избор на родител';
	@override String get labelSpace => 'Космос';
	@override String get labelBecauseYouLove => 'Защото харесваш…';
	@override String get labelNewAdventures => 'Нови приключения';
	@override String get labelCosyStories => 'Уютни истории';
	@override String get labelMadeForYou => 'Създаден за вас';
	@override String get labelFastFun => 'Бързо и забавно';
	@override String get labelHeroes => 'Герои';
	@override String get labelFairyTales => 'Приказки';
	@override String get labelSingAlong => 'Пейте заедно';
	@override String get labelRobots => 'Роботи';
	@override String get labelDragons => 'Дракони';
	@override String get labelMysteries => 'Мистерии';
	@override String get labelSports => 'Спорт';
	@override String get labelPirates => 'Пирати';
	@override String get labelBedtime => 'Време за лягане';
	@override String get labelTogether => 'Заедно';
	@override String get labelCrown => 'Корона';
	@override String get labelFlower => 'Цвете';
	@override String get labelStar => 'Звезда';
	@override String get labelHeadphones => 'Слушалки';
	@override String get labelNone => 'Няма';
	@override String get labelFox => 'Лисица';
	@override String get labelBear => 'Мечка';
	@override String get labelOwl => 'Бухал';
	@override String get labelPanda => 'Панда';
	@override String get labelCat => 'Котка';
	@override String get labelDog => 'Куче';
	@override String get labelScaryScenes => 'Страшни сцени';
	@override String get labelViolence => 'Насилие';
	@override String get labelStrongLanguage => 'Силен език';
	@override String get labelMatureThemes => 'Зрели теми';
	@override String get labelFlashingLights => 'Мигащи светлини';
	@override String get labelIntenseScenes => 'Напрегнати сцени';
	@override String get labelSexualContent => 'Сексуално съдържание';
	@override String get labelAlcoholAndDrugs => 'Алкохол и наркотици';
	@override String get labelMild => 'Лек';
	@override String get labelModerate => 'Умерен';
	@override String get labelStrong => 'Силен';
	@override String get labelWatchRequest => 'Заявка за гледане';
	@override String get labelIncludingShortEpisodes => 'Включително кратки епизоди';
	@override String get labelSpaceUnknown => 'Пространство неизвестно';
	@override String get labelUnrated => 'Без оценка';
	@override String get labelConnectTmdbInDiscoverForCertifications => 'Свържете TMDB в Discover за сертификати.';
	@override String get labelMovie => 'Филм';
	@override String welcomeName({required Object name}) => 'Добре дошъл, ${name}';
	@override String turnName({required Object name}) => 'Ред на ${name}';
	@override String passName({required Object name}) => 'Преминете към ${name}';
	@override String chooseDevice({required Object name}) => 'Нека ${name} избере';
	@override String voteDevice({required Object name}) => 'Гласувайте за ${name}';
	@override String seatCount({required Object count}) => '${count} от 8 заети места';
	@override String voterCount({required Object number, required Object total}) => 'Гласуващ ${number} от ${total}';
	@override String movieCount({required Object number, required Object total}) => '${number} от ${total}';
	@override String pointTotal({required Object score}) => '${score} точки';
	@override String availableTime({required Object count}) => 'Налични ${count} минути';
	@override String minutesShort({required Object count}) => '${count} мин';
	@override String minutesLeft({required Object count}) => 'Остават ${count} минути';
	@override String hoursShort({required Object count}) => '${count} ч';
	@override String cinemaName({required Object name}) => 'Кино: ${name}';
	@override String becauseTitle({required Object name}) => 'Защото сте гледали ${name}';
	@override String addCollection({required Object name}) => 'Добавете към ${name}';
	@override String removeCollection({required Object name}) => 'Премахване от ${name}';
	@override String travelTitle({required Object count}) => 'Изтегляне на избрани (${count})';
	@override String travelQueue({required Object count}) => '${count} на опашка';
	@override String travelMissing({required Object count}) => '${count} не е на опашка. Проверете настройките за връзка, съхранение и изтегляне.';
	@override String spaceFree({required Object size}) => '${size} налични';
	@override String spaceSelected({required Object size}) => '${size} избрани';
	@override String checkingTitles({required Object number, required Object total}) => 'Проверява се ${number} от ${total}';
	@override String checkedTitles({required Object count}) => '${count} проверени';
	@override String failedTitles({required Object count}) => '${count} не е наличен';
	@override String cannotOpen({required Object name}) => 'Не може да се отвори ${name}.';
	@override String serverRating({required Object name}) => 'Сървър: ${name}';
	@override String parentRating({required Object name}) => 'Родител: ${name}';
	@override String contentClues({required Object name}) => 'Cinemeta улики: ${name}';
	@override String titlesLoaded({required Object count}) => 'Заредени са ${count} заглавия';
	@override String continueShow({required Object season, required Object episode}) => 'Продължете S${season} E${episode}';
	@override String episodeNumber({required Object episode}) => 'E${episode}';
	@override String seasonEpisode({required Object season, required Object episode}) => 'S${season} E${episode}';
	@override String get labelEmotionalDistress => 'Емоционален дистрес';
	@override String get labelRooftops => 'Покриви';
	@override String get labelMoonrise => 'Изгрев на Луната';
	@override String get labelSunlitCoast => 'Слънчев бряг';
	@override String get labelAfterglow => 'Последно сияние';
}

// Path: appIcon.names
class _Translations$appIcon$names$bg extends Translations$appIcon$names$en {
	_Translations$appIcon$names$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get midnight => 'Полунощ';
	@override String get ember => 'жарава';
	@override String get paper => 'Хартия';
	@override String get oled => 'OLED';
	@override String get line => 'Линия';
	@override String get ocean => 'океан';
	@override String get ultraviolet => 'ултравиолетово';
	@override String get matcha => 'Матча';
	@override String get sunset => 'Залез';
	@override String get gold => 'злато';
	@override String get titanium => 'Титан';
	@override String get glass => 'Стъкло';
	@override String get crt => 'CRT';
	@override String get vhs => 'VHS';
	@override String get synthwave => 'Synthwave';
	@override String get pixel => 'пиксел';
	@override String get neon => 'Неон';
	@override String get sticker => 'Стикер';
	@override String get ticket => 'Билет';
	@override String get pop => 'Поп';
	@override String get strata => 'Страта';
	@override String get facet => 'Фасет';
	@override String get tilde => 'Тилда';
}

// Path: common.ratingSource
class _Translations$common$ratingSource$bg extends Translations$common$ratingSource$en {
	_Translations$common$ratingSource$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get critic => 'Критици';
	@override String get audience => 'Публика';
	@override String get imdb => 'IMDb';
	@override String get tmdb => 'TMDB';
	@override String get rottenTomatoes => 'Rotten Tomatoes';
	@override String get simkl => 'Simkl';
	@override String get mal => 'MyAnimeList';
	@override String get anilist => 'AniList';
	@override String get trakt => 'Trakt';
	@override String get rottenTomatoesCritic => 'Критиците на Rotten Tomatoes';
	@override String get rottenTomatoesAudience => 'Публиката на Rotten Tomatoes';
	@override String get metacritic => 'Metacritic';
	@override String get letterboxd => 'Letterboxd';
}

// Path: common.mediaKind
class _Translations$common$mediaKind$bg extends Translations$common$mediaKind$en {
	_Translations$common$mediaKind$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get movie => 'Филм';
	@override String get show => 'Сериал';
	@override String get season => 'Сезон';
	@override String get episode => 'Епизод';
	@override String get artist => 'Изпълнител';
	@override String get album => 'Албум';
	@override String get track => 'Песен';
	@override String get collection => 'Колекция';
	@override String get playlist => 'Плейлист';
	@override String get clip => 'Клип';
	@override String get photo => 'Снимка';
	@override String get folder => 'Папка';
}

// Path: supporter.errors
class _Translations$supporter$errors$bg extends Translations$supporter$errors$en {
	_Translations$supporter$errors$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get storeUnavailable => 'Покупките не са налични. Проверете дали сте влезли в магазина и покупките са разрешени на това устройство.';
	@override String get productNotFound => 'Покупката от Supporter не е налична във вашия магазин в момента.';
	@override String get productQueryFailed => 'Цената не можа да се зареди. Проверете връзката си и опитайте отново.';
	@override String get purchaseFailed => 'Покупката не се осъществи. Опитайте отново.';
	@override String get restoreFailed => 'Не можахте да се свържете с магазина, за да възстановите покупката си. Опитайте отново.';
	@override String get nothingToRestore => 'Не е намерена покупка от Поддръжник за този акаунт в магазина.';
}

// Path: themeEditor.slots
class _Translations$themeEditor$slots$bg extends Translations$themeEditor$slots$en {
	_Translations$themeEditor$slots$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get bg => 'Фон';
	@override String get surface => 'Повърхност';
	@override String get outline => 'Контур';
	@override String get text => 'Текст';
	@override String get textMuted => 'Вторичен текст';
	@override String get accent => 'Акцент';
}

// Path: themeEditor.contrast
class _Translations$themeEditor$contrast$bg extends Translations$themeEditor$contrast$en {
	_Translations$themeEditor$contrast$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get textOnBg => 'Текст на фона';
	@override String get textOnSurface => 'Текст на повърхността';
	@override String get textMutedOnBg => 'Вторичен текст на фона';
	@override String get textMutedOnSurface => 'Вторичен текст на повърхността';
	@override String get accentOnBg => 'Акцент върху фона';
	@override String get accentOnSurface => 'Акцент върху повърхността';
	@override String get labelOnAccent => 'Етикет на бутон върху акцент';
}

// Path: hotkeys.actions
class _Translations$hotkeys$actions$bg extends Translations$hotkeys$actions$en {
	_Translations$hotkeys$actions$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get playPause => 'Пускане/пауза';
	@override String get volumeUp => 'Увеличи звука';
	@override String get volumeDown => 'Намали звука';
	@override String seekForward({required Object seconds}) => 'Превърти напред (${seconds} сек.)';
	@override String seekBackward({required Object seconds}) => 'Превърти назад (${seconds} сек.)';
	@override String get fullscreenToggle => 'Превключи цял екран';
	@override String get muteToggle => 'Превключи заглушаване';
	@override String get subtitleToggle => 'Превключи субтитри';
	@override String get audioTrackNext => 'Следваща аудиопътечка';
	@override String get subtitleTrackNext => 'Следваща пътечка със субтитри';
	@override String get chapterNext => 'Следваща глава';
	@override String get chapterPrevious => 'Предишна глава';
	@override String get episodeNext => 'Следващ епизод';
	@override String get episodePrevious => 'Предишен епизод';
	@override String get speedIncrease => 'Увеличи скоростта';
	@override String get speedDecrease => 'Намали скоростта';
	@override String get speedReset => 'Нулирай скоростта';
	@override String get zoomIn => 'Увеличи мащаба';
	@override String get zoomOut => 'Намали мащаба';
	@override String get zoomReset => 'Нулирай мащаба';
	@override String get subSeekNext => 'Отиди до следващ субтитър';
	@override String get subSeekPrev => 'Отиди до предишен субтитър';
	@override String get shaderToggle => 'Превключи шейдъри';
	@override String get skipMarker => 'Прескочи интро/финални надписи';
	@override String get screenshot => 'Направи екранна снимка';
}

// Path: videoControls.pipErrors
class _Translations$videoControls$pipErrors$bg extends Translations$videoControls$pipErrors$en {
	_Translations$videoControls$pipErrors$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get androidVersion => 'Изисква Android 8.0 или по-нова версия';
	@override String get iosVersion => 'Изисква iOS 15.0 или по-нова версия';
	@override String get permissionDisabled => 'Режимът картина в картината е изключен. Включете го от системните настройки.';
	@override String get notSupported => 'Устройството не поддържа режим картина в картината';
	@override String get voSwitchFailed => 'Неуспешна смяна на видео изхода за режим картина в картината';
	@override String get failed => 'Режимът картина в картината не успя да стартира';
	@override String get prepareFailed => 'Режимът картина в картината не можа да бъде подготвен';
	@override String unknown({required Object error}) => 'Възникна грешка: ${error}';
}

// Path: accountPreferences.groups
class _Translations$accountPreferences$groups$bg extends Translations$accountPreferences$groups$en {
	_Translations$accountPreferences$groups$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get audioAndSubtitles => 'Аудио и субтитри';
	@override String get libraryDisplay => 'Библиотека';
	@override String get personalMedia => 'Лична медия';
}

// Path: accountPreferences.subtitleModes
class _Translations$accountPreferences$subtitleModes$bg extends Translations$accountPreferences$subtitleModes$en {
	_Translations$accountPreferences$subtitleModes$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get none => 'Ръчно избрани';
	@override String get noneDescription => 'Никога не включвай субтитри автоматично.';
	@override String get defaultMode => 'Следвай флаговете на пътечката';
	@override String get defaultModeDescription => 'Използвай флаговете по подразбиране и принудителните, съхранени на всяка пътечка със субтитри.';
	@override String get always => 'Винаги включени';
	@override String get alwaysDescription => 'Включвай пътечка със субтитри на предпочитания език, когато има такава.';
	@override String get onlyForced => 'Само принудителни субтитри';
	@override String get onlyForcedDescription => 'Зареждай само пътечките, маркирани като принудителни.';
	@override String get smart => 'Показване при чуждоезично аудио';
	@override String get smartDescription => 'Включвай субтитри само когато аудиото е на друг език.';
}

// Path: accountPreferences.subtitleAccessibilityOptions
class _Translations$accountPreferences$subtitleAccessibilityOptions$bg extends Translations$accountPreferences$subtitleAccessibilityOptions$en {
	_Translations$accountPreferences$subtitleAccessibilityOptions$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get preferNonSdh => 'Предпочитай субтитри без SDH';
	@override String get preferSdh => 'Предпочитай SDH субтитри';
	@override String get onlySdh => 'Само SDH субтитри';
	@override String get onlyNonSdh => 'Само субтитри без SDH';
}

// Path: accountPreferences.forcedSubtitleOptions
class _Translations$accountPreferences$forcedSubtitleOptions$bg extends Translations$accountPreferences$forcedSubtitleOptions$en {
	_Translations$accountPreferences$forcedSubtitleOptions$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get preferNonForced => 'Предпочитай субтитри без принудителни';
	@override String get preferForced => 'Предпочитай принудителни субтитри';
	@override String get onlyForced => 'Само принудителни субтитри';
	@override String get onlyNonForced => 'Само субтитри без принудителни';
}

// Path: accountPreferences.watchedIndicatorOptions
class _Translations$accountPreferences$watchedIndicatorOptions$bg extends Translations$accountPreferences$watchedIndicatorOptions$en {
	_Translations$accountPreferences$watchedIndicatorOptions$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get none => 'Никога';
	@override String get moviesAndShows => 'Филми и ТВ сериали';
	@override String get movies => 'Само филми';
	@override String get shows => 'Само ТВ сериали';
}

// Path: accountPreferences.mediaReviewsOptions
class _Translations$accountPreferences$mediaReviewsOptions$bg extends Translations$accountPreferences$mediaReviewsOptions$en {
	_Translations$accountPreferences$mediaReviewsOptions$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get usersAndCritics => 'Потребители и критици';
	@override String get usersOnly => 'Само потребители';
	@override String get criticsOnly => 'Само критици';
	@override String get nobody => 'Скрити';
}

// Path: discover.person
class _Translations$discover$person$bg extends Translations$discover$person$en {
	_Translations$discover$person$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get born => 'роден';
	@override String get died => 'Умрял';
	@override String get birthplace => 'Родно място';
	@override String dateWithAge({required Object date, required Object age}) => '${date} (възраст ${age})';
	@override String dateWithAgeAtDeath({required Object date, required Object age}) => '${date} (на възраст ${age})';
}

// Path: libraries.tabs
class _Translations$libraries$tabs$bg extends Translations$libraries$tabs$en {
	_Translations$libraries$tabs$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get recommended => 'Препоръчани';
	@override String get browse => 'Преглед';
	@override String get collections => 'Колекции';
	@override String get playlists => 'Плейлисти';
}

// Path: libraries.groupings
class _Translations$libraries$groupings$bg extends Translations$libraries$groupings$en {
	_Translations$libraries$groupings$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Групиране';
	@override String get all => 'Всички';
	@override String get movies => 'Филми';
	@override String get shows => 'ТВ сериали';
	@override String get seasons => 'Сезони';
	@override String get episodes => 'Епизоди';
	@override String get artists => 'Изпълнители';
	@override String get albums => 'Албуми';
	@override String get tracks => 'Песни';
	@override String get folders => 'Папки';
}

// Path: libraries.filterCategories
class _Translations$libraries$filterCategories$bg extends Translations$libraries$filterCategories$en {
	_Translations$libraries$filterCategories$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get genre => 'Жанр';
	@override String get year => 'Година';
	@override String get contentRating => 'Възрастов рейтинг';
	@override String get tag => 'Таг';
	@override String get unwatched => 'Негледани';
	@override String get unplayed => 'Непускани';
	@override String get favorites => 'Любими';
	@override String get filePath => 'Път на файла';
}

// Path: libraries.sortLabels
class _Translations$libraries$sortLabels$bg extends Translations$libraries$sortLabels$en {
	_Translations$libraries$sortLabels$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Заглавие';
	@override String get dateAdded => 'Дата на добавяне';
	@override String get releaseDate => 'Дата на излизане';
	@override String get rating => 'Рейтинг';
	@override String get communityRating => 'Оценка от общността';
	@override String get criticRating => 'Оценка от критиците';
	@override String get userRating => 'Потребителска оценка';
	@override String get datePlayed => 'Дата на възпроизвеждане';
	@override String get playCount => 'Брой възпроизвеждания';
	@override String get productionYear => 'Година на производство';
	@override String get runtime => 'Продължителност';
	@override String get officialRating => 'Официален рейтинг';
	@override String get premiereDate => 'Дата на премиера';
	@override String get startDate => 'Начална дата';
	@override String get airTime => 'Час на излъчване';
	@override String get studio => 'Студио';
	@override String get random => 'Случайно';
	@override String get dateShared => 'Дата на споделяне';
	@override String get latestEpisodeAirDate => 'Дата на излъчване на последния епизод';
	@override String get lastEpisodeDateAdded => 'Дата на добавяне на последния епизод';
	@override String get dateDownloaded => 'Дата на изтегляне';
	@override String get size => 'Размер';
	@override String get library => 'Библиотека';
}

// Path: libraries.advancedFilters
class _Translations$libraries$advancedFilters$bg extends Translations$libraries$advancedFilters$en {
	_Translations$libraries$advancedFilters$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get include => 'Включете';
	@override String get exclude => 'Изключете';
	@override String get any => 'Всякакви';
	@override String get yes => 'да';
	@override String get no => 'не';
	@override String not({required Object value}) => 'Не ${value}';
	@override String valueCount({required Object count}) => 'Избрано е ${count}';
	@override String valueCountExcluded({required Object count}) => '${count} е изключен';
	@override String get searchValues => 'Търсене на стойности';
	@override String get noValues => 'Без ценности';
	@override String get matchContains => 'Съдържа';
	@override String get matchNotContains => 'Не съдържа';
	@override String get matchIs => 'Е';
	@override String get matchIsNot => 'не е';
	@override String get matchBeginsWith => 'Започва с';
	@override String get matchEndsWith => 'Завършва с';
	@override String get textHint => 'Въведете за съответствие';
	@override String get from => 'от';
	@override String get to => 'до';
	@override String range({required Object from, required Object to}) => '${from} до ${to}';
	@override String atLeast({required Object value}) => '${value} и нагоре';
	@override String atMost({required Object value}) => 'До ${value}';
	@override String dateLastDays({required Object count}) => 'Последни ${count} дни';
	@override String get dateLastYear => 'Миналата година';
	@override String dateOlderThanDays({required Object count}) => 'По-стари от ${count} дни';
	@override String get dateOlderThanYear => 'По-стари от година';
}

// Path: explore.rows
class _Translations$explore$rows$bg extends Translations$explore$rows$en {
	_Translations$explore$rows$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get watchlist => 'Списък за гледане';
	@override String get recommendedMovies => 'Препоръчани филми';
	@override String get recommendedShows => 'Препоръчани сериали';
	@override String get trendingMovies => 'Набиращи популярност филми';
	@override String get trendingShows => 'Набиращи популярност сериали';
	@override String get popularMovies => 'Популярни филми';
	@override String get popularShows => 'Популярни сериали';
	@override String get trendingAnime => 'Набиращи популярност аниме';
	@override String get suggestedAnime => 'Препоръчани аниме';
	@override String get airingAnime => 'Топ излъчвани аниме';
	@override String get popularAnime => 'Най-популярни аниме';
	@override String get trending => 'Набиращи популярност';
	@override String get comingSoon => 'Очаквайте скоро';
	@override String get upcomingMovies => 'Предстоящи филми';
	@override String get upcomingShows => 'Предстоящи сериали';
}

// Path: explore.status
class _Translations$explore$status$bg extends Translations$explore$status$en {
	_Translations$explore$status$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get airing => 'Излъчва се';
	@override String get ended => 'Приключил';
	@override String get canceled => 'Отменен';
	@override String get upcoming => 'Предстоящ';
}

// Path: explore.badge
class _Translations$explore$badge$bg extends Translations$explore$badge$en {
	_Translations$explore$badge$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String rankPopular({required Object n}) => '#${n} популярен';
	@override String rankAiring({required Object n}) => '#${n} в ефир';
	@override String rankRated({required Object n}) => '#${n} оценен';
	@override String rankTrending({required Object n}) => '#${n} в тенденция';
	@override String rankSeasonal({required Object n, required Object season}) => '#${n} през ${season}';
	@override String watchingNow({required Object n}) => '${n} гледат';
	@override String get available => 'Наличен';
	@override String get partiallyAvailable => 'Частично наличен';
	@override String get availableIn4k => 'Наличен в 4K';
	@override String get requested => 'Заявен';
	@override String get pendingApproval => 'В очакване на одобрение';
	@override String get processing => 'Обработва се';
	@override String get declined => 'Отхвърлен';
	@override String get requestFailed => 'Заявката се провали';
	@override String get requested4k => 'Заявен в 4K';
	@override String seasonsAvailable({required Object available, required Object total}) => '${available}/${total} сезона';
	@override String nextEpisodeIn({required Object episode, required Object duration}) => 'Еп. ${episode} след ${duration}';
	@override String nextAiringIn({required Object duration}) => 'Следващ след ${duration}';
	@override String episodesShort({required Object n}) => '${n} еп.';
	@override String minutesPerEpisode({required Object n}) => '${n} мин/еп';
	@override String get adult => '18+';
}

// Path: explore.stats
class _Translations$explore$stats$bg extends Translations$explore$stats$en {
	_Translations$explore$stats$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String listed({required Object n}) => '${n} в списък';
	@override String viewersDay({required Object n}) => '${n} гледали днес';
	@override String viewersWeek({required Object n}) => '${n} гледали тази седмица';
	@override String viewersMonth({required Object n}) => '${n} гледали този месец';
	@override String viewersYear({required Object n}) => '${n} гледали тази година';
	@override String viewersAllTime({required Object n}) => '${n} зрители';
	@override String planning({required Object n}) => '${n} планират да гледат';
	@override String favorited({required Object n}) => '${n} в любими';
	@override String dropRate({required Object percent}) => '${percent} го изоставиха';
	@override String comments({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n,
		one: '${n} коментар',
		other: '${n} коментара',
	);
	@override String votes({required Object n}) => '${n} гласа';
	@override String watching({required Object n}) => '${n} го гледат';
	@override String completed({required Object n}) => '${n} завършили';
	@override String onHold({required Object n}) => '${n} на пауза';
	@override String dropped({required Object n}) => '${n} изоставили';
}

// Path: explore.season
class _Translations$explore$season$bg extends Translations$explore$season$en {
	_Translations$explore$season$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get winter => 'Зима';
	@override String get spring => 'Пролет';
	@override String get summer => 'Лято';
	@override String get fall => 'Есен';
	@override String withYear({required Object season, required Object year}) => '${season} ${year}';
}

// Path: explore.format
class _Translations$explore$format$bg extends Translations$explore$format$en {
	_Translations$explore$format$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get tv => 'ТВ';
	@override String get tvShort => 'ТВ късометражен';
	@override String get movie => 'Филм';
	@override String get special => 'Специален';
	@override String get ova => 'OVA';
	@override String get ona => 'ONA';
	@override String get music => 'Музика';
	@override String get other => 'Друго';
}

// Path: explore.sourceMaterial
class _Translations$explore$sourceMaterial$bg extends Translations$explore$sourceMaterial$en {
	_Translations$explore$sourceMaterial$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get original => 'Оригинал';
	@override String get manga => 'Манга';
	@override String get lightNovel => 'Лайт новела';
	@override String get novel => 'Роман';
	@override String get visualNovel => 'Визуална новела';
	@override String get game => 'Игра';
	@override String get webComic => 'Уеб комикс';
	@override String get musicRelease => 'Музика';
	@override String get otherMedia => 'Друго';
}

// Path: explore.creditRole
class _Translations$explore$creditRole$bg extends Translations$explore$creditRole$en {
	_Translations$explore$creditRole$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get actor => 'актьор';
	@override String get director => 'Режисьор';
	@override String get writer => 'Сценарист';
	@override String get producer => 'Продуцент';
	@override String get creator => 'Създател';
	@override String get composer => 'Композитор';
}

// Path: explore.relation
class _Translations$explore$relation$bg extends Translations$explore$relation$en {
	_Translations$explore$relation$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get prequel => 'Приквел';
	@override String get sequel => 'Сиквел';
	@override String get sideStory => 'Странична история';
	@override String get spinOff => 'Спин-оф';
	@override String get alternativeVersion => 'Алтернативна версия';
	@override String get summary => 'Резюме';
	@override String get parentStory => 'Основна история';
	@override String get adaptation => 'Адаптация';
	@override String get other => 'Свързано';
}

// Path: explore.detail
class _Translations$explore$detail$bg extends Translations$explore$detail$en {
	_Translations$explore$detail$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get originalTitle => 'Оригинално заглавие';
	@override String get alsoKnownAs => 'Известен също като';
	@override String get studios => 'Студия';
	@override String get country => 'Държава';
	@override String get language => 'Език';
	@override String get released => 'Излязъл';
	@override String get physicalRelease => 'На диск';
	@override String get ended => 'Приключил';
	@override String addedOn({required Object date}) => 'Добавен на ${date}';
	@override String get yourRating => 'Вашата оценка';
	@override String get budget => 'Бюджет';
	@override String get revenue => 'Боксофис';
	@override String get contentAdvisory => 'Възрастова препоръка';
	@override String get tags => 'Етикети';
	@override String get revealSpoilerTags => 'Покажи етикетите за спойлери';
	@override String get links => 'Връзки';
	@override String get watchOn => 'Гледай в';
	@override String get watchTrailer => 'Гледай трейлъра';
	@override String openOn({required Object site}) => 'Отвори в ${site}';
	@override String get crew => 'Екип';
	@override String get ratings => 'Оценки';
	@override String get schedule => 'Програма';
	@override String recommendedByUsers({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n,
		one: 'Препоръчан от ${n} потребител',
		other: 'Препоръчан от ${n} потребители',
	);
	@override String recommendedBy({required Object who}) => 'Препоръчан от ${who}';
	@override String favoritedBy({required Object who}) => 'В любими от ${who}';
	@override String unairedEpisodes({required Object n}) => '${n} все още не са излъчени';
	@override String recommendedByPercent({required Object percent}) => 'Препоръчан от ${percent} от зрителите';
	@override String get relatedTitles => 'Свързани заглавия';
	@override String get background => 'Фон';
}

// Path: liveTv.recordSettings
class _Translations$liveTv$recordSettings$bg extends Translations$liveTv$recordSettings$en {
	_Translations$liveTv$recordSettings$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get startEarly => 'Започване по-рано (секунди)';
	@override String get endLate => 'Приключване по-късно (секунди)';
	@override String get newOnly => 'Само нови епизоди';
	@override String get anyChannel => 'Записване от всеки канал';
	@override String get anyTime => 'Записване по всяко време';
	@override String get skipInLibrary => 'Пропускане на епизоди, които вече са в библиотеката';
	@override String get keepUpTo => 'Епизоди за запазване';
	@override String get keepUpToHint => '0 запазва всички епизоди';
}

// Path: music.discography
class _Translations$music$discography$bg extends Translations$music$discography$en {
	_Translations$music$discography$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get singlesAndEps => 'Сингли и EP';
	@override String get live => 'Концертни';
	@override String get compilations => 'Компилации';
}

// Path: watchTogether.notices
class _Translations$watchTogether$notices$bg extends Translations$watchTogether$notices$en {
	_Translations$watchTogether$notices$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String pressedPlay({required Object name}) => '${name} натисна възпроизвеждане';
	@override String get playbackStarted => 'Възпроизвеждането започна';
	@override String paused({required Object name}) => '${name} постави на пауза';
	@override String get playbackPaused => 'Възпроизвеждането е на пауза';
	@override String jumpedTo({required Object name, required Object position}) => '${name} скочи до ${position}';
	@override String roomJumpedTo({required Object position}) => 'Прескочи до ${position}';
	@override String changedSpeed({required Object name, required Object speed}) => '${name} промени скоростта на ${speed}';
	@override String speedChanged({required Object speed}) => 'Скоростта е зададена на ${speed}';
	@override String startedMedia({required Object name, required Object title}) => '${name} стартира ${title}';
	@override String mediaStarted({required Object title}) => 'Сега играе ${title}';
	@override String stoppedMedia({required Object name}) => '${name} спря видеото';
	@override String get mediaStopped => 'Видеото спря';
	@override String waitingFor({required Object name}) => 'Изчакване на ${name}...';
	@override String get waitingForSomeone => 'В очакване някой да настигне...';
	@override String get finished => 'Готово';
	@override String hostChangedTo({required Object name}) => '${name} вече е организатор';
	@override String get youAreNowHost => 'Вече сте организаторът';
	@override String joined({required Object name}) => '${name} се присъедини';
	@override String left({required Object name}) => '${name} напусна';
	@override String get controlRefused => 'Само домакинът може да контролира възпроизвеждането';
	@override String get searchFailed => 'Някои сървъри не можаха да бъдат търсени за видеото на стаята';
	@override String get playBlocked => 'Натиснете възпроизвеждане, за да започнете';
	@override String get shareFailed => 'Този видеоклип не можа да се сподели със стаята';
	@override String get notShared => 'Изтеглените видеоклипове не се споделят със стаята';
	@override String get openFailed => 'Видеото на стаята не можа да се отвори';
}

// Path: watchTogether.ended
class _Translations$watchTogether$ended$bg extends Translations$watchTogether$ended$en {
	_Translations$watchTogether$ended$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get ended => 'Домакинът сложи край на стаята';
	@override String get kicked => 'Бяхте премахнат от стаята';
	@override String get expired => 'Стаята изтече';
	@override String get replaced => 'Присъединихте се към тази стая на друго устройство';
	@override String get lost => 'Загубена е връзката със стаята';
}

// Path: watchTogether.errors
class _Translations$watchTogether$errors$bg extends Translations$watchTogether$errors$en {
	_Translations$watchTogether$errors$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get invalidCode => 'Това не е код на стаята. Кодовете имат 6 букви и цифри, без 0, 1, I, L или O.';
	@override String get roomNotFound => 'Никоя стая няма този код. Може и да е свършило.';
	@override String get roomFull => 'Тази стая е пълна.';
	@override String get roomLocked => 'Домакинът заключи тази стая.';
	@override String get relayFull => 'Watch Togement е заето в момента. Опитайте отново по-късно.';
	@override String get unreachable => 'Не може да се достигне до релето за гледане заедно. Проверете връзката си.';
	@override String get rateLimited => 'Твърде много опити. Изчакайте малко и опитайте отново.';
	@override String get clientBlocked => 'Тази версия на Luroka не може да използва релето. Актуализирайте приложението.';
	@override String get forbidden => 'Само домакинът може да направи това.';
	@override String get notInRoom => 'Не си в стая.';
	@override String get alreadyInRoom => 'Вече сте в стая.';
	@override String get resumeFailed => 'Не можах да се присъединя отново към стаята.';
	@override String get unsupported => 'Релето не поддържа това.';
	@override String get generic => 'Нещо се обърка. Опитайте отново.';
}

// Path: downloads.backgroundWarning
class _Translations$downloads$backgroundWarning$bg extends Translations$downloads$backgroundWarning$en {
	_Translations$downloads$backgroundWarning$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get bannerBlocked => 'Изтеглянията ще спрат, когато излезете от приложението';
	@override String get bannerDegraded => 'Изтеглянията във фонов режим може да бъдат ограничени';
	@override String get bannerAction => 'Подробности';
	@override String get sheetTitle => 'Изтеглянията във фонов режим са блокирани';
	@override String get sheetTitleDegraded => 'Изтеглянията във фонов режим може да бъдат ограничени';
	@override String get sheetIntro => 'Android не позволява на Luroka да изтегля надеждно във фонов режим.';
	@override String get sheetIntroDegraded => 'Устройството ви ограничава кога Luroka може да изтегля във фонов режим.';
	@override String get reasonBackgroundRestricted => 'Работата на Luroka във фонов режим е ограничена. Задайте използването на батерията или работата във фонов режим на „Без ограничения“.';
	@override String get reasonStandbyRestricted => 'Android е поставил Luroka в ограничено състояние на готовност. Задайте използването на батерията на „Без ограничения“.';
	@override String get reasonDownloadChannelBlocked => 'Известията за изтегляния са изключени, затова напредъкът и контролите може да не са достъпни.';
	@override String get reasonNotificationsDisabled => 'Известията са изключени. В Android 13 или по-нова версия те са необходими за продължителни изтегляния във фонов режим.';
	@override String get reasonDataSaver => '„Икономия на данни“ е включена и блокира изтеглянията във фонов режим през мобилни данни. Изтеглянията би трябвало да продължат през Wi-Fi.';
	@override String get reasonOemUnknown => 'Изтеглянията спираха многократно, докато Luroka беше във фонов режим. Проверете настройките за батерията или работата на Luroka във фонов режим.';
	@override String get openSettings => 'Отвори настройките';
	@override String get stillNotWorking => 'Помощ за конкретното устройство';
	@override String get stillNotWorkingDescription => 'Вижте стъпките за устройството си или изпратете лог от Настройки › Виж логовете, ако проблемът продължи.';
	@override String get dialogTitle => 'Изтеглянията може да не завършат';
	@override String get dialogDownloadAnyway => 'Изтегли въпреки това';
	@override String get dialogFixFirst => 'Първо отстрани проблема';
	@override String get statusTile => 'Изтегляния във фонов режим';
	@override String get statusOk => 'Разрешена е работа във фонов режим';
	@override String get statusBlocked => 'Блокирани от системните настройки';
	@override String get statusDegraded => 'Ограничени от системните настройки';
	@override String get statusUnknown => 'Все още не е проверено';
	@override String get settingsUnavailable => 'Системните настройки не можаха да се отворят на това устройство';
	@override String get linkUnavailable => 'dontkillmyapp.com не можа да се отвори на това устройство';
}

// Path: downloads.groupings
class _Translations$downloads$groupings$bg extends Translations$downloads$groupings$en {
	_Translations$downloads$groupings$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get library => 'Библиотека';
	@override String get collections => 'Колекции';
}

// Path: companionRemote.session
class _Translations$companionRemote$session$bg extends Translations$companionRemote$session$en {
	_Translations$companionRemote$session$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get startingServer => 'Стартиране на сървър за дистанционно управление...';
	@override String get hostAddress => 'Адрес на хоста';
	@override String get connected => 'Свързан';
	@override String get serverRunning => 'Сървърът за дистанционно управление е активен';
	@override String get serverStopped => 'Сървърът за дистанционно управление е спрян';
	@override String get serverRunningDescription => 'Мобилни устройства във вашата мрежа могат да се свързват с това приложение';
	@override String get serverStoppedDescription => 'Стартирайте сървъра, за да позволите на мобилни устройства да се свързват';
	@override String get usePhoneToControl => 'Използвайте мобилното си устройство, за да управлявате това приложение';
	@override String get startServer => 'Стартирай сървър';
	@override String get stopServer => 'Спри сървър';
	@override String get minimize => 'Минимизирай';
	@override String get manualAddressHint => 'Ръчен адрес за връзка:';
}

// Path: companionRemote.pairing
class _Translations$companionRemote$pairing$bg extends Translations$companionRemote$pairing$en {
	_Translations$companionRemote$pairing$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get discoveryDescription => 'Luroka устройства със същия Plex акаунт се показват тук';
	@override String get hostAddressHint => '192.168.1.100:48632';
	@override String get connecting => 'Свързване...';
	@override String get searchingForDevices => 'Търсене на устройства...';
	@override String get noDevicesFound => 'Не са намерени устройства във вашата мрежа';
	@override String get noDevicesHint => 'Отворете Luroka на настолен компютър и използвайте същата Wi-Fi мрежа';
	@override String get availableDevices => 'Налични устройства';
	@override String get manualConnection => 'Ръчно свързване';
	@override String get cryptoInitFailed => 'Не може да се стартира защитена връзка. Първо влезте в Plex.';
	@override String get validationHostRequired => 'Моля, въведете адрес на хоста';
	@override String get validationHostFormat => 'Форматът трябва да е IP:port (напр. 192.168.1.100:48632)';
	@override String get connectionTimedOut => 'Връзката изтече. Използвайте една и съща мрежа на двете устройства.';
	@override String get sessionNotFound => 'Устройството не е намерено. Уверете се, че Luroka работи на хоста.';
	@override String get authFailed => 'Удостоверяването е неуспешно. Двете устройства трябва да използват същия Plex акаунт.';
	@override String failedToConnect({required Object error}) => 'Неуспешно свързване: ${error}';
}

// Path: companionRemote.remote
class _Translations$companionRemote$remote$bg extends Translations$companionRemote$remote$en {
	_Translations$companionRemote$remote$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get disconnectConfirm => 'Искате ли да прекъснете връзката с дистанционната сесия?';
	@override String get reconnecting => 'Повторно свързване...';
	@override String attemptOf({required Object current}) => 'Опит ${current} от 5';
	@override String get retryNow => 'Опитай сега';
	@override String get tabRemote => 'Дистанционно';
	@override String get tabPlay => 'Пускане';
	@override String get tabMore => 'Още';
	@override String get menu => 'Меню';
	@override String get tabNavigation => 'Навигация с Tab';
	@override String get tabDiscover => 'Открий';
	@override String get tabLibraries => 'Библиотеки';
	@override String get tabSearch => 'Търсене';
	@override String get tabDownloads => 'Изтегляния';
	@override String get tabSettings => 'Настройки';
	@override String get previous => 'Предишен';
	@override String get playPause => 'Пускане/пауза';
	@override String get next => 'Следващ';
	@override String get seekBack => 'Назад';
	@override String get stop => 'Стоп';
	@override String get seekForward => 'Напред';
	@override String get volume => 'Звук';
	@override String get volumeDown => 'Надолу';
	@override String get volumeUp => 'Нагоре';
	@override String get fullscreen => 'Цял екран';
	@override String get subtitles => 'Субтитри';
	@override String get audio => 'Аудио';
	@override String get searchHint => 'Търсене на настолен компютър...';
}

// Path: companionRemote.errors
class _Translations$companionRemote$errors$bg extends Translations$companionRemote$errors$en {
	_Translations$companionRemote$errors$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get noNetworkInterface => 'Не е намерен мрежов интерфейс';
	@override String get authenticationFailed => 'Неуспешно удостоверяване';
	@override String serverStartFailed({required Object error}) => 'Неуспешно стартиране на сървъра за дистанционно управление: ${error}';
	@override String commandFailed({required Object error}) => 'Неуспешно изпращане на команда за дистанционно управление: ${error}';
	@override String get joinTimedOut => 'Времето за присъединяване към сесията изтече';
	@override String get failedToConnectAnyAddress => 'Неуспешно свързване към който и да е адрес';
	@override String connectionLostAfterAttempts({required Object attempts}) => 'Връзката е загубена след ${attempts} опита';
	@override String get connectionLost => 'Връзката е загубена';
}

// Path: services.names
class _Translations$services$names$bg extends Translations$services$names$en {
	_Translations$services$names$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get mal => 'MyAnimeList';
	@override String get anilist => 'AniList';
	@override String get simkl => 'Simkl';
	@override String get seerr => 'Seerr';
	@override String get mdblist => 'MDBList';
}

// Path: services.simklReconnect
class _Translations$services$simklReconnect$bg extends Translations$services$simklReconnect$en {
	_Translations$services$simklReconnect$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Свържете отново Simkl';
	@override String get subtitle => 'Simkl оттегля метода за влизане, използван от тази връзка. Повторното свързване отваря simkl.com за одобрение на Luroka — Luroka никога не вижда вашата парола. Вашата история на гледане остава на Simkl.';
}

// Path: services.deviceCode
class _Translations$services$deviceCode$bg extends Translations$services$deviceCode$en {
	_Translations$services$deviceCode$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String title({required Object service}) => 'Активиране на Luroka в ${service}';
	@override String get instructions => 'Сканирайте QR кода или посетете адреса по-долу и въведете този код:';
	@override String openToActivate({required Object service}) => 'Отворете ${service}, за да активирате';
	@override String get copyCode => 'Копирай кода за активиране';
	@override String get waitingForAuthorization => 'Изчакване на оторизация…';
	@override String get codeCopied => 'Кодът е копиран';
}

// Path: services.oauthProxy
class _Translations$services$oauthProxy$bg extends Translations$services$oauthProxy$en {
	_Translations$services$oauthProxy$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String title({required Object service}) => 'Вход в ${service}';
	@override String get body => 'Сканирайте този QR код или отворете URL-а на което и да е устройство.';
	@override String openToSignIn({required Object service}) => 'Отворете ${service}, за да влезете';
}

// Path: services.pendingAuth
class _Translations$services$pendingAuth$bg extends Translations$services$pendingAuth$en {
	_Translations$services$pendingAuth$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get copyUrl => 'Копирай URL адреса за вход';
	@override String get urlCopied => 'URL адресът е копиран';
}

// Path: services.libraryFilter
class _Translations$services$libraryFilter$bg extends Translations$services$libraryFilter$en {
	_Translations$services$libraryFilter$bg._(TranslationsBg root) : this._root = root, super.internal(root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Филтър на библиотеките';
	@override String get subtitleAllSyncing => 'Синхронизират се всички библиотеки';
	@override String get subtitleNoneSyncing => 'Нищо не се синхронизира';
	@override String subtitleBlocked({required Object count}) => '${count} блокирани';
	@override String subtitleAllowed({required Object count}) => '${count} разрешени';
	@override String get mode => 'Режим на филтъра';
	@override String get modeBlacklist => 'Списък за изключване';
	@override String get modeWhitelist => 'Списък за включване';
	@override String get modeHintBlacklist => 'Синхронизирай всички библиотеки освен отметнатите по-долу.';
	@override String get modeHintWhitelist => 'Синхронизирай само отметнатите по-долу библиотеки.';
	@override String get libraries => 'Библиотеки';
	@override String get noLibraries => 'Няма налични библиотеки';
}

/// The flat map containing all translations for locale <bg>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsBg {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'tonight.title' => 'Какво да гледаме тази вечер?',
			'tonight.shortcut' => 'До три негледани филма от твоите библиотеки.',
			'tonight.length' => 'Налично време',
			'tonight.anyLength' => 'Всякаква дължина',
			'tonight.minutes' => ({required Object value}) => '${value} мин',
			'tonight.upTo' => ({required Object value}) => 'До ${value}',
			'tonight.genres' => 'Жанрове',
			'tonight.anyGenre' => 'Всички жанрове',
			'tonight.matchAnyGenre' => 'Достатъчно е филмът да отговаря на един от избраните жанрове.',
			'tonight.noGenres' => 'В избраните библиотеки няма списък с жанрове.',
			'tonight.genreFailed' => 'Жанровете не се заредиха. Затвори менюто и опитай отново.',
			'tonight.animation' => 'Анимация',
			'tonight.includeAnimation' => 'С анимация',
			'tonight.noAnimation' => 'Без анимация',
			'tonight.animationOnly' => 'Само анимация',
			'tonight.shortlist' => 'Подбор за тази вечер',
			'tonight.more' => 'Покажи още три',
			'tonight.newSample' => 'Потърси още',
			'tonight.noMore' => 'Няма повече резултати',
			'tonight.noMatches' => 'Няма подходящи негледани филми. Смени жанровете или избери повече време.',
			'tonight.noSampleMatches' => 'В тази извадка няма подходящи филми. Смени филтрите или потърси още.',
			'tonight.unavailable' => 'Тези предложения вече не са достъпни за този профил.',
			'tonight.timeToSpare' => ({required Object duration}) => 'Остават ${duration}',
			'tonight.details' => 'Подробности',
			'tonight.swap' => 'Смени този филм',
			'mobileLibrary.pickerSubtitle' => 'Изберете колекция, която да изследвате',
			'mobileLibrary.searchLibraries' => 'Търсете библиотеки',
			'mobileLibrary.noLibraries' => 'Няма съответстващи библиотеки',
			'mobileLibrary.ascending' => 'Възходящо',
			'mobileLibrary.descending' => 'Спускане',
			'mobileLibrary.sort' => 'Сортиране',
			'mobileLibrary.unwatchedCount' => ({required Object count}) => '${count} негледани епизоди',
			'mobileLibrary.latestEpisode' => 'Последен епизод',
			'profileStartup.autoLogin' => 'Отворете последния използван профил',
			'profileStartup.autoLoginHint' => 'Автоматично отваряне на последния профил, когато не изисква PIN.',
			'profileStartup.allowKidsExit' => 'Разрешете излизането от детския профил без родителски PIN',
			'profileStartup.allowKidsExitHint' => 'Позволява на детето да премине към друг профил без родителски PIN. PIN кодовете на профилите продължават да важат.',
			'profileStartup.chooseKidsConnection' => 'Изберете друг акаунт или сървър',
			'profileStartup.chooseKidsConnectionHint' => 'След като запазите, свържете отделен акаунт или изберете връзка от друг профил.',
			'subtitleUpload.fromPhone' => 'Изпращане на SRT от телефон (QR)',
			'subtitleUpload.deviceHint' => 'За Emby субтитрите се запазват само на това устройство.',
			'subtitleUpload.deviceSaved' => 'Субтитрите са запазени на това устройство. Отворете видеото отново и ги изберете от „Субтитри“.',
			'subtitleUpload.phoneFile' => 'Изберете SRT файл (до 5 МБ).',
			'subtitleUpload.phoneReceived' => 'Телевизорът получи файла. Проверете резултата на телевизора.',
			'subtitleUpload.phoneFailed' => 'Изпращането не успя. Проверете файла, Wi-Fi връзката и QR кода на телевизора.',
			'subtitleUpload.chooseFile' => 'Качване на файл със субтитри',
			'subtitleUpload.language' => ({required Object name}) => 'Language: ${name}',
			'subtitleUpload.localFile' => 'Choose file',
			'subtitleUpload.qrInstructions' => 'Scan with your phone’s camera. Keep both devices on the same local network and choose an .srt file up to 5 MB.',
			'subtitleUpload.qrExpired' => 'This QR code has expired. Get a new code to try again.',
			'subtitleUpload.qrNetworkError' => 'Couldn’t open a transfer on this network. Check your TV’s connection and try again.',
			'subtitleUpload.newQrCode' => 'Get a new code',
			'subtitleUpload.applied' => 'Subtitle uploaded and selected.',
			'subtitleUpload.notApplied' => 'Subtitle uploaded, but couldn’t activate it yet. Check Subtitles after the server refreshes.',
			'subtitleUpload.hint' => 'От това устройство: SRT, ASS, SSA или VTT, до 5 MB.',
			'subtitleUpload.success' => 'Субтитрите са качени на сървъра. Ще се появи, когато сървърът обнови елемента.',
			'subtitleUpload.failed' => 'Субтитрите не можаха да бъдат качени. Проверете разрешенията за файла и сървъра.',
			'personSpotlight.inYourLibraries' => 'във вашите библиотеки',
			'personSpotlight.libraryTitles' => ({required Object n}) => 'Във вашите библиотеки · ${n} заглавия',
			'personSpotlight.readBiography' => 'Прочетете биографията',
			'personSpotlight.newestFirst' => 'Първо най-новите',
			'personSpotlight.oldestFirst' => 'Първо най-старите',
			'personSpotlight.titleAscending' => 'Заглавие A–Z',
			'personSpotlight.sortTitles' => 'Сортиране на филмография',
			'personSpotlight.unwatchedEpisodes' => ({required Object n}) => '${n} негледани епизоди',
			'personSpotlight.copies' => ({required Object n}) => '${n} библиотечни копия',
			'personSpotlight.versions' => ({required Object n}) => '${n} файлови версии',
			'personSpotlight.retryTitles' => 'Не можах да заредя всички заглавия. Опитайте отново',
			'detailExtras.onlineVideos' => 'Трейлъри и екстри',
			'detailExtras.reviews' => 'Отзиви',
			'detailExtras.readReview' => 'Прочетете пълния преглед',
			'detailExtras.directedBy' => ({required Object name}) => 'Още режисиран от ${name}',
			'detailExtras.startingPlayback' => 'Стартиране на възпроизвеждането…',
			'detailExtras.switchingPlayer' => 'Смяна на плейъра…',
			'detailExtras.exitTrailer' => 'Сигурни ли сте, че искате да затворите трейлъра?',
			'detailExtras.tryingAlternate' => 'Опит с друго видео…',
			'detailExtras.previewUnavailable' => 'Тази визуализация не може да бъде възпроизведена. Вместо това можете да го отворите в оригиналното му приложение.',
			'detailExtras.openExternally' => 'Отворете оригиналния видеоклип',
			'favoriteAvailability.availableCount' => ({required Object count}) => 'Вече налични любими заглавия: ${count}',
			'favoriteAvailability.viewFavorites' => 'Виж любимите',
			'favoriteAvailability.available' => 'Това любимо заглавие вече е налично в избраните библиотеки.',
			'favoriteAvailability.newEpisodes' => ({required Object count}) => 'Нови налични епизоди: ${count}',
			'mobileUi.readMore' => 'Прочетете повече',
			'mobileUi.readLess' => 'Покажи по-малко',
			'mobileUi.playbackTools' => 'Опции за възпроизвеждане',
			'mobileUi.streamingQuality' => 'Качество на стрийминг',
			'mobileUi.fileVersions' => 'Версии на файлове',
			'mobileUi.qualityAndVersions' => 'Качество на поточно предаване и файлови версии',
			'mobileUi.hidePlaybackTools' => 'Скриване на инструментите за възпроизвеждане',
			'mobileUi.remaining' => ({required Object time}) => '${time} наляво',
			'mobileUi.endsAt' => ({required Object time}) => 'Завършва на ${time}',
			'mobileUi.collection' => 'Вашата колекция',
			'mobileUi.nowPlaying' => 'СЕГА СЕ ИГРАЕ',
			'mobileUi.popularLibrary' => 'Популярно във вашата библиотека',
			'mobileUi.weeklyLibrary' => 'Набиращи популярност във вашата библиотека тази седмица',
			'family.title' => 'Профили и семейство',
			'family.yourPeople' => 'Вашите хора',
			'family.manageHint' => 'Управлявайте хората, безопасността на децата и активността при гледане на това устройство.',
			'family.people' => 'хора',
			'family.peopleCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n, one: '${n} лице', other: '${n} хора', ), 
			'family.kidsCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n, one: '${n} дете', other: '${n} деца', ), 
			'family.you' => 'Вие',
			'family.adult' => 'Възрастен',
			'family.child' => 'дете',
			'family.adultTeen' => 'Възрастен или тийнейджър',
			'family.adultHint' => 'Техен собствен профил, незадължителен профил PIN и собствени връзки към сървъра.',
			'family.childHint' => 'Възрастови ограничения, безопасни библиотеки и изглед, подходящ за деца. Родителският PIN защитава тези настройки.',
			'family.upToAge' => ({required Object age}) => 'До възраст ${age}',
			'family.allAges' => 'Всички възрасти',
			'family.switchProfile' => 'Превключване на профил',
			'family.switchHint' => 'Изберете кой да гледа. Управлението на лице не превключва профили.',
			'family.addPerson' => 'Добавяне на човек',
			'family.addChild' => 'Добавете дете',
			'family.addHint' => 'Създайте профил за възрастен, тийнейджър или дете на това устройство.',
			'family.emptyPeople' => 'Направете място за всички, които гледат с вас.',
			'family.emptyKids' => 'Все още няма детски профили. Добавете дете, за да изберете възрастови ограничения и безопасни библиотеки.',
			'family.safety' => 'Деца и безопасност',
			'family.safetyHint' => 'Родителски PIN, детски профили и възрастови ограничения.',
			'family.protection' => 'защита',
			'family.kidsProfiles' => 'Детски профили',
			'family.backupHistory' => 'Архивиране и история',
			'family.parentPinOn' => 'Родителският PIN е активен',
			'family.profilePin' => 'PIN на профила',
			'family.confirmParentPin' => 'Потвърдете родителския PIN',
			'family.parentPinOff' => 'Родителски PIN не е зададен',
			'family.missingPin' => 'Задайте родителски PIN, за да защитите тези настройки.',
			'family.hideScope' => 'Скрийте активността на децата от Продължете да гледате в този Luroka профил. Това не променя споделената хронология на гледане на сървъра.',
			'family.localScope' => 'Профилите и ограниченията за деца се съхраняват на това устройство. Профилите, използващи същия сървърен акаунт, все още споделят напредъка на гледане на този акаунт.',
			'family.clearHistoryConfirm' => 'Разрешаване на заглавия, гледани от деца, да се показват отново в Продължете да гледате? Детските профили, ограниченията, статистиката за времето на гледане и историята на гледане на сървъра ще бъдат запазени.',
			'family.editRestrictions' => 'Редактиране на ограниченията за деца',
			'family.activity' => 'Преглед на активност',
			'family.namedActivity' => ({required Object name}) => 'Активността на гледане на ${name}',
			'family.thisProfile' => 'Този профил',
			'family.activityScope' => 'Време за възпроизвеждане, записано от Luroka на това устройство за активния профил. Това са статистически данни, а не ограничения за гледане или пълна история на сървъра.',
			'family.activityUnavailable' => 'Дейността за гледане все още не е налична за този профил.',
			'family.finished' => 'Готово',
			'posterDetails.showThemeMusic' => 'Пусни тематична музика',
			'posterDetails.showThemeMusicDescription' => 'Пуснете тема на филм или предаване, докато страницата с подробности е отворена, когато е налична на сървъра.',
			'posterDetails.catalogEpisodeInfo' => 'Показвайте броя на епизодите и времето на изпълнение на каталожните карти',
			'posterDetails.catalogEpisodeInfoDescription' => 'Показвайте броя на епизодите и средната продължителност на плакатите на Открий.',
			'posterDetails.title' => 'Подробности за плаката',
			'posterDetails.description' => 'Показвайте заглавието, годината и рейтинга IMDb под плакати в Studio, Search, Открий и Libraries. Липсващите IMDb оценки остават скрити. Изключете за плакати само с произведения на изкуството.',
			'libraryPolish.compactTvNavigation' => 'Компактна библиотечна навигация',
			'libraryPolish.compactTvNavigationDescription' => 'Показвайте секциите на библиотеката и опциите за разглеждане в плъзгащо се меню, оставяйки повече място за плакати.',
			'libraryPolish.openLibraryMenu' => 'Отворете менюто на библиотеката',
			'libraryPolish.posterDetails' => 'Подробности за плаката',
			'libraryPolish.showPosterDetails' => 'Показване на подробности за плаката · име, година и IMDb',
			'libraryPolish.hidePosterDetails' => 'Скриване на подробности за плаката',
			'libraryPolish.overview' => 'Преглед',
			'libraryPolish.refreshing' => 'Библиотеката се опреснява...',
			'libraryPolish.serverCollections' => 'Всички колекции на този сървър',
			'libraryPolish.serverPlaylists' => 'Всички видео плейлисти на този сървър',
			'libraryPolish.libraryCollections' => 'Колекции в тази библиотека',
			'libraryPolish.searchCollections' => 'Търсене в колекции',
			'libraryPolish.searchPlaylists' => 'Търсете плейлисти',
			'libraryPolish.searchHint' => 'Търсене по име',
			'libraryPolish.titleAscending' => 'Заглавие A–Z',
			'libraryPolish.titleDescending' => 'Заглавие Z–A',
			'libraryPolish.clearFilters' => 'Изчистване на филтрите',
			'libraryPolish.playlistEmptyTitle' => 'Вашите филмови вечери, по ваш ред',
			'libraryPolish.playlistEmptyHint' => 'Отворете менюто Още за заглавие и изберете Добавяне към плейлист, за да създадете своя първи плейлист.',
			'libraryPolish.noMatches' => 'Няма съответстващи имена',
			'libraryPolish.indexing' => 'Търсене в пълния каталог...',
			'showSchedule.today' => 'Днес',
			'showSchedule.tomorrow' => 'утре',
			'showSchedule.latestUpcoming' => 'Най-нови и предстоящи',
			'showSchedule.latestEpisode' => 'Последен епизод',
			'showSchedule.upcoming' => 'Предстои',
			'showSchedule.inLibrary' => 'Във вашата библиотека',
			'showSchedule.notInLibrary' => 'Не е във вашата библиотека',
			'showSchedule.notYetAired' => 'Все още не е излъчен',
			'showSchedule.episode' => ({required Object number}) => 'Епизод ${number}',
			'showSchedule.caughtUp' => 'Наваксате всичко',
			'showSchedule.finished' => 'Завършихте тази поредица',
			'showSchedule.nextAirs' => ({required Object date}) => 'Следващият епизод излъчва ${date}',
			'showSchedule.watchBeginning' => 'Гледайте от началото',
			'showSchedule.replay' => 'Повторение',
			'showSchedule.playNext' => 'Играйте следващия',
			'awardsCatalog.awards' => 'Награди',
			'awardsCatalog.customize' => 'Персонализиране',
			'awardsCatalog.chooseShelves' => 'Персонализирайте Открий',
			'awardsCatalog.shelvesDescription' => 'Изберете редовете, които искате в Открий. Редовете за награди показват победители от вашите библиотеки. Вашият избор се запазва за този профил.',
			'awardsCatalog.restoreShelves' => 'Възстановяване на настройките по подразбиране',
			'awardsCatalog.charts' => 'IMDb графики',
			'awardsCatalog.generalShelves' => 'Популярни и актуални',
			'awardsCatalog.saveShelvesFailed' => 'Изборът ви в Открий не можа да бъде запазен. Моля, опитайте отново.',
			'awardsCatalog.comedyActress' => 'Главна актриса · Комедия',
			'awardsCatalog.leadDramaActor' => 'Главен актьор · Драма',
			'awardsCatalog.leadDramaActress' => 'Главна актриса · Драма',
			'awardsCatalog.comedySupportingActor' => 'Поддържащ актьор · Комедия',
			'awardsCatalog.comedySupportingActress' => 'Поддържаща актриса · Комедия',
			'awardsCatalog.leadingPerformance' => 'Сребърна мечка · Най-добра главна роля',
			'awardsCatalog.globesComedySeries' => 'Най-добър телевизионен сериал · Мюзикъл или комедия',
			'awardsCatalog.limitedSupportingActor' => 'Поддържащ актьор · Ограничен сериал или филм',
			'awardsCatalog.limitedSupportingActress' => 'Поддържаща актриса · Ограничен сериал или филм',
			'awardsCatalog.berlinDocumentary' => 'Награда за документален филм на Берлинале',
			'awardsCatalog.title' => 'Награди и фестивали',
			'awardsCatalog.chooseCategory' => 'Изберете категория награда',
			'awardsCatalog.winners' => 'Победители',
			'awardsCatalog.nominees' => 'Номинирани',
			'awardsCatalog.releaseDecade' => 'Десетилетие на издаване',
			'awardsCatalog.allYears' => 'Всички години',
			'awardsCatalog.loading' => 'Наградите се зареждат...',
			'awardsCatalog.matching' => 'Намиране на тези заглавия във вашите библиотеки...',
			'awardsCatalog.unavailable' => 'Данните за наградите не са налични в момента. Опитайте отново.',
			'awardsCatalog.empty' => 'Няма съответстващи заглавия във вашите видими библиотеки за тази категория.',
			'awardsCatalog.coverage' => 'Членството идва от Wikidata и може да бъде непълно. Категориите актьор и режисьор показват филмите или предаванията, за които са наградени. Годините се отнасят за издаването на титлата, а не за церемонията.',
			'awardsCatalog.picture' => 'Най-добра снимка',
			'awardsCatalog.film' => 'Най-добър филм',
			'awardsCatalog.international' => 'Най-добър международен филм',
			'awardsCatalog.internationalFilm' => 'Най-добър международен филм',
			'awardsCatalog.nonEnglishFilm' => 'Най-добър филм не на английски език',
			'awardsCatalog.animated' => 'Най-добър анимационен филм',
			'awardsCatalog.animatedFilm' => 'Най-добър анимационен филм',
			'awardsCatalog.documentary' => 'Най-добър документален филм',
			'awardsCatalog.director' => 'Най-добър режисьор',
			'awardsCatalog.actor' => 'Най-добър актьор',
			'awardsCatalog.actress' => 'Най-добра актриса',
			'awardsCatalog.supportingActor' => 'Най-добър поддържащ актьор',
			'awardsCatalog.supportingActress' => 'Най-добра актриса в поддържаща роля',
			'awardsCatalog.originalScreenplay' => 'Най-добър оригинален сценарий',
			'awardsCatalog.adaptedScreenplay' => 'Най-добър адаптиран сценарий',
			'awardsCatalog.screenplay' => 'Най-добър сценарий',
			'awardsCatalog.cinematography' => 'Най-добра кинематография',
			'awardsCatalog.editing' => 'Най-добра редакция',
			'awardsCatalog.score' => 'Най-добра оригинална музика',
			'awardsCatalog.song' => 'Най-добра оригинална песен',
			'awardsCatalog.sound' => 'Най-добър звук',
			'awardsCatalog.effects' => 'Най-добри визуални ефекти',
			'awardsCatalog.productionDesign' => 'Най-добър производствен дизайн',
			'awardsCatalog.costume' => 'Най-добър дизайн на костюми',
			'awardsCatalog.makeup' => 'Най-добър грим и прическа',
			'awardsCatalog.dramaSeries' => 'Изключителен драматичен сериал',
			'awardsCatalog.comedySeries' => 'Изключителен комедиен сериал',
			'awardsCatalog.limitedSeries' => 'Изключителна лимитирана серия',
			'awardsCatalog.animatedProgram' => 'Изключителна анимационна програма',
			'awardsCatalog.comedyActor' => 'Главен актьор · Комедия',
			'awardsCatalog.limitedActor' => 'Главен актьор · Ограничен сериал или филм',
			'awardsCatalog.limitedActress' => 'Главна актриса · Ограничен сериал или филм',
			'awardsCatalog.limitedDirecting' => 'Режисура · Лимитиран сериал или филм',
			'awardsCatalog.britishFilm' => 'Най-добър британски филм',
			'awardsCatalog.goldenBear' => 'Златна мечка',
			'awardsCatalog.grandJury' => 'Голямата награда на журито',
			'awardsCatalog.jury' => 'Награда на журито',
			'awardsCatalog.teddy' => 'Награда Теди',
			'awardsCatalog.goldenLion' => 'Златен лъв',
			'awardsCatalog.volpiActor' => 'Купа Волпи · Най-добър актьор',
			'awardsCatalog.volpiActress' => 'Купа Волпи · Най-добра актриса',
			'awardsCatalog.queerLion' => 'Странен лъв',
			'awardsCatalog.dramaFilm' => 'Най-добър филм · Драма',
			'awardsCatalog.comedyFilm' => 'Най-добър филм · Мюзикъл или комедия',
			'awardsCatalog.dramaActor' => 'Най-добър актьор · Драма',
			'awardsCatalog.dramaActress' => 'Най-добра актриса · Драма',
			'awardsCatalog.usDramatic' => 'Голямата награда на журито за драматични филми на САЩ',
			'awardsCatalog.documentaryJury' => 'Голямата награда на журито за документален филм',
			'awardsCatalog.worldCinema' => 'Голямата награда на журито в световното кино',
			'awardsCatalog.dramaticAudience' => 'Драматична награда на публиката в САЩ',
			'awardsCatalog.usDirecting' => 'Награда за режисура на САЩ',
			'awardsCatalog.peopleChoice' => 'Награда за избор на публиката',
			'awardsCatalog.canadianFilm' => 'Най-добър канадски филм',
			'awardsCatalog.firstFeature' => 'Най-добър първи филм',
			'awardsCatalog.cassavetes' => 'Награда Джон Касаветис',
			'awardsCatalog.scienceFiction' => 'Най-добър научнофантастичен филм',
			'awardsCatalog.fantasy' => 'Най-добър фентъзи филм',
			'awardsCatalog.horror' => 'Най-добър филм на ужасите',
			'awardsCatalog.action' => 'Най-добър екшън или приключенски филм',
			'awardsCatalog.thriller' => 'Най-добър филм трилър',
			'searchDiscovery.suggestions' => 'Нещо за гледане',
			'searchDiscovery.collections' => 'Награди и колекции',
			'searchDiscovery.collectionsHint' => 'Носители на награди и подбрани класации от вашите библиотеки',
			'searchDiscovery.all' => 'Всички открития',
			'searchDiscovery.awards' => 'Награди и класации',
			'lurokaPlayerDesign.seeking' => 'Търсене на предварителен преглед',
			'lurokaPlayerDesign.keepWatching' => 'Продължавайте да гледате',
			'lurokaPlayerDesign.upNext' => 'Следва',
			'lurokaPlayerDesign.playingIn' => ({required Object seconds}) => 'Възпроизвеждане в ${seconds} s',
			'lurokaWorkspace.everyday' => 'Всеки ден',
			'lurokaWorkspace.homeDiscovery' => 'Начало и откритие',
			'lurokaWorkspace.librariesAccounts' => 'Библиотеки и сметки',
			'lurokaWorkspace.profilesFamily' => 'Профили и семейство',
			'lurokaWorkspace.thisDevice' => 'Това устройство',
			'lurokaWorkspace.thisProfile' => 'Този профил',
			'lurokaWorkspace.searchSettings' => 'Настройки за търсене',
			'lurokaWorkspace.savedAutomatically' => 'Промените се запазват автоматично. Ежедневно и Разширено променят само кои контроли се показват.',
			'lurokaWorkspace.audioSubtitles' => 'Аудио и субтитри',
			'lurokaWorkspace.audioDescription' => 'Звуков изход, сила на звука и външен вид на субтитрите. Предпочитаните езици се задават за акаунт на сървър с помощта на предпочитанията на акаунта, когато сте свързани.',
			'lurokaWorkspace.pictureSound' => 'Картина и звук',
			'lurokaWorkspace.pictureDescription' => 'Съвпадение на честота на кадрите, разделителна способност, HDR и Dolby Vision настройка за това устройство.',
			'lurokaWorkspace.engineDescription' => 'Двигател на плейъра, декодиране, персонализирана конфигурация и разширени правила за възпроизвеждане.',
			'lurokaWorkspace.networkStreaming' => 'Мрежа и поточно предаване',
			'lurokaWorkspace.networkDescription' => 'Качество на поточно предаване, предпочитания за кодек за директно възпроизвеждане и избор на честотна лента.',
			'lurokaWorkspace.homeOptions' => 'Домашни опции',
			'lurokaWorkspace.refreshHome' => 'Опресняване на дома и популярни сега',
			'lurokaWorkspace.customizeHome' => 'Персонализиране на дома',
			'lurokaWorkspace.spotlight' => 'Домашен прожектор',
			'lurokaWorkspace.rotateSpotlight' => 'Автоматично завъртане на представените заглавия',
			'lurokaWorkspace.rotateDescription' => 'Завъртете, докато Начало е неактивен. Взаимодействието спира въртенето; разглеждане на рафтове, отваряне на страница или напускане на приложението го спира напълно.',
			'lurokaWorkspace.rotationInterval' => 'Време между представените заглавия',
			'mobileFixes.connectionRecoveryHint' => 'Сървърът е недостъпен? Управлявайте вашите акаунти или свържете друг сървър.',
			'downloadsRedesign.shelfSize' => 'Артикули на рафт',
			'downloadsRedesign.shelfSizeHint' => 'Покажете 16, 32 или 48 елемента в рафтовете за продължаване на гледането и препоръките. Сървърите може да върнат по-малко налични заглавия.',
			'downloadsRedesign.subtitle' => 'Вашите любими, готови за пътуване.',
			'downloadsRedesign.transfers' => 'Трансфери',
			'downloadsRedesign.ready' => 'Готов офлайн',
			'downloadsRedesign.active' => 'Изтегля се',
			'downloadsRedesign.waiting' => 'Чакане',
			'downloadsRedesign.downloaded' => 'Изтеглено',
			'downloadsRedesign.speed' => 'Скорост на изтегляне',
			'downloadsRedesign.notificationProgress' => '{progress} · {networkSpeed} · {timeRemaining} Остават',
			'kidsShelf.quietScenery' => 'Спокоен нощен пейзаж',
			'kidsShelf.movieShelf' => 'Време за филм',
			'kidsShelf.showShelf' => 'ТВ сериали',
			'kidsShelf.aurora' => 'Aurora',
			'kidsShelf.marquee' => 'Шатра',
			'kidsShelf.electric' => 'Електрически',
			'kidsShelf.midnight' => 'Полунощ',
			'kidsShelf.yourShelf' => 'Вашият рафт за филми',
			'kidsShelf.all' => 'Всичко',
			'kidsShelf.pickSomething' => 'какво искаш да гледаш',
			'kidsShelf.atmosphere' => 'Атмосфера на началния екран',
			'kidsShelf.atmosphereHint' => 'Изберете цветовете на детския начален екран. Къщичката на дървото остава същата.',
			'kidsShelf.sunshine' => 'Слънце',
			'kidsShelf.berry' => 'Горски плодове',
			'kidsShelf.mint' => 'Мента',
			'kidsShelf.sky' => 'Небе',
			'kidsShelf.atmospherePreview' => 'Преглед на началния екран',
			'kidsHome.everything' => 'за вас',
			'kidsHome.keepWatching' => 'Продължавайте да гледате',
			'kidsHome.emptyFilter' => 'Тук още няма нищо. Опитайте за вас или помолете вашия възрастен да добави нещо, което обичате.',
			'tvSettingsV2.watchingAppearance' => 'Гледане и облик',
			'tvSettingsV2.accountsSystem' => 'Акаунти и система',
			'tvSettingsV2.audioHint' => 'Предпочитан език на аудиото, изход и сила на звука',
			'tvSettingsV2.backupHint' => 'Създай или възстанови шифровано резервно копие',
			'tvSettingsV2.downloadsHint' => 'Хранилище и настройки за изтегляне',
			'tvSettingsV2.moreThemes' => 'Още теми и персонализирани цветове',
			'tvSettingsV2.moreThemesHint' => 'Отворете всички налични предварително зададени и персонализирани опции за тема.',
			'tvSettingsV2.previewLive' => 'Преглед на живо',
			'tvSettingsV2.previewIllustration' => 'Пример за визуализация',
			'tvSettingsV2.previewShelfCount' => ({required Object count}) => 'До ${count} артикули на рафт',
			'tvSettingsV2.simple' => 'просто',
			'tvSettingsV2.homeNavigation' => 'Начало и навигация',
			'tvSettingsV2.libraryCards' => 'Библиотека и карти',
			'tvSettingsV2.accountsLibraries' => 'Акаунти и библиотеки',
			'tvSettingsV2.profilesFamily' => 'Профили и семейство',
			'tvSettingsV2.aboutSupport' => 'Информация и поддръжка',
			'tvSettingsV2.playback' => 'Възпроизвеждане',
			'tvSettingsV2.homeHint' => 'Изберете какво да се показва на началната страница и в навигацията.',
			'tvSettingsV2.libraryHint' => 'Коригирайте размерите на плакатите, етикетите и наблюдаваните индикатори.',
			'tvSettingsV2.advancedPlayback' => 'Двигател на плейъра и стрийминг',
			'tvSettingsV2.advancedPlaybackHint' => 'Плейър, видео изход, стрийминг и разширени възможности за възпроизвеждане.',
			'tvSettingsV2.advancedTools' => 'Диагностика и архивиране',
			'tvSettingsV2.advancedToolsHint' => 'Дневници, отстраняване на неизправности, архивиране и нулиране на настройките.',
			'tvSettingsV2.themePreview' => 'Визуализация на темата',
			'tvSettingsV2.libraryPreview' => 'Визуализация на библиотеката',
			'tvSettingsV2.homePreview' => 'Визуализация на дома',
			'tvSettingsV2.homePreviewStyle' => 'Стил на прегледа в началния екран',
			'tvSettingsV2.subtitlePreview' => 'Преглед на субтитри',
			'tvSettingsV2.subtitleSample' => 'Вашите субтитри ще изглеждат така.',
			'tvSettingsV2.previewPlaceholder' => 'Вашето произведение на изкуството се появява тук',
			'tvSettingsV2.posterSize' => 'Размер на плаката',
			'tvSettingsV2.serverRecommendations' => 'Препоръки за дома от вашия сървър',
			'tvSettingsV2.tvLayout' => 'Използвайте телевизионно оформление',
			'tvSettingsV2.hardwareDecode' => 'Използвайте хардуерно видео декодиране',
			'tvSettingsV2.serverNames' => 'Показване на имена на сървъри в началните редове',
			'tvSettingsV2.settingsSaved' => 'Промените се запазват автоматично.',
			'tvSettingsV2.morePlayback' => 'Разширено възпроизвеждане',
			'tvSettingsV2.screenDisplay' => 'Картина и звук',
			'tvSettingsV2.engine' => 'Играч двигател',
			'tvSettingsV2.network' => 'Поточно предаване и мрежа',
			'tvSettingsV2.performance' => 'Изпълнение',
			'tvSettingsV2.simpleAudio' => 'Езици и външен вид на субтитрите',
			'settingsRedesign.themeEffects' => 'Тема и ефекти',
			'settingsRedesign.libraryLayout' => 'Оформление на библиотеката',
			'settingsRedesign.posterInformation' => 'Информация за плаката',
			'settingsRedesign.libraryBehavior' => 'Поведение на библиотеката',
			'settingsRedesign.appearanceHint' => 'Персонализирайте външния вид, оформлението и поведението на Luroka.',
			'settingsRedesign.livePreview' => 'Преглед на живо',
			'settingsRedesign.previewHint' => 'Вижте как ще изглежда вашата библиотека с текущите настройки.',
			'settingsRedesign.showLiveTv' => 'Показване на телевизия на живо',
			'settingsRedesign.showLiveTvHint' => 'Показвайте телевизия на живо в навигацията, когато свързан сървър го поддържа. Това не променя вашия сървър.',
			'settingsRedesign.aboutTagline' => 'Вашите медии. Вашето пространство.',
			'settingsRedesign.aboutDescription' => 'Luroka обединява вашите библиотеки Plex, Jellyfin и Emby в кинематографичен плейър за телефони, телевизори и настолни компютри.',
			'settingsRedesign.aboutFeatures' => 'Разглеждайте библиотеките си, възобновявайте филми и предавания, персонализирайте профили, наслаждавайте се на изтегляния и гледайте заедно. Телевизия на живо се предлага със съвместим сървър.',
			'settingsRedesign.services' => 'Свържете своя свят',
			'settingsRedesign.updateSource' => 'Актуализирайте източника',
			'settingsRedesign.updateSourceHint' => 'HTTPS адрес на вашия канал за издание на Luroka. Вашият дистрибутор може да конфигурира предварително това в приложението.',
			'settingsRedesign.updateNotConfigured' => 'Автоматичните актуализации не са конфигурирани за тази компилация.',
			'settingsRedesign.downloadInstall' => 'Изтеглете и инсталирайте',
			'settingsRedesign.installUpdate' => 'Инсталирайте актуализация',
			'settingsRedesign.downloading' => 'Актуализацията се изтегля...',
			'settingsRedesign.downloadFailed' => 'Актуализацията не можа да бъде изтеглена или проверена. Моля, опитайте отново.',
			'settingsRedesign.installPermission' => 'Разрешете на Luroka да инсталира актуализации в настройките на Android, след което се върнете и изберете Инсталиране на актуализация.',
			'settingsRedesign.updateReady' => 'Изтеглянето е потвърдено. Готов за монтаж.',
			'settingsRedesign.releaseNotes' => 'Бележки по изданието',
			'settingsRedesign.invalidFeed' => 'Въведете валиден адрес за актуализация на HTTPS.',
			'onboarding.privateQr' => 'Поверителен QR код на Luroka',
			'onboarding.serverType' => 'Тип сървър',
			'onboarding.signInAndSend' => 'Вход и изпращане',
			'onboarding.connectionSent' => 'Връзката е изпратена. Завършете настройката на телевизора.',
			'onboarding.usePhoneServer' => 'Използване на сървър от този телефон',
			'onboarding.tvSession' => 'Въведете паролата си, за да създадете отделна сесия за телевизора.',
			'onboarding.chooseLibraries' => 'Избор на библиотеки',
			'onboarding.deferAll' => 'Ако отложите избора, ще виждате всички достъпни библиотеки, които не са скрити.',
			'onboarding.deferSelection' => 'Ако отложите избора, новите библиотеки няма да се добавят автоматично към запазения избор.',
			'onboarding.scanHint' => 'Сканирайте QR код с Luroka на телефона си.',
			'onboarding.nearbyHint' => ({required Object product}) => 'Потърсете сървъри на ${product} в мрежата си.',
			'onboarding.manualHint' => 'Въведете URL или IP адрес.',
			'onboarding.displaySound' => 'Картина и звук',
			'onboarding.sideMenu' => 'Показване на странично меню',
			'onboarding.progress' => ({required Object step, required Object total}) => 'Стъпка ${step} от ${total}',
			'onboarding.restoreBackup' => 'Възстановяване от архив',
			'onboarding.method' => 'Как искате да се свържете?',
			'onboarding.nearby' => 'Търсене на локален сървър',
			'onboarding.noNearby' => 'Няма открити сървъри наблизо.',
			'onboarding.removeServer' => 'Премахване на сървър',
			'onboarding.removeTitle' => 'Да се премахне ли сървърът?',
			'onboarding.removeMessage' => ({required Object server, required Object profile}) => 'Да се премахне ли ${server} от профила ${profile}? Изтеглените от този сървър файлове на профила също може да бъдат премахнати. Другите профили запазват достъпа си.',
			'onboarding.newServer' => 'Новосвързан',
			'onboarding.connectStep' => '01 · Свързване',
			'onboarding.connectTitle' => 'Добре дошли в Luroka',
			'onboarding.connectHint' => 'Изберете медиен сървър, за да започнете.',
			'onboarding.serverAddressHint' => 'Въведете адреса на вашия сървър или изберете сървър, намерен във вашата мрежа.',
			'onboarding.serverSignInHint' => 'Използвайте потребителското име и паролата на вашия сървър, за да свържете библиотеките си.',
			'onboarding.serverAddressTitle' => 'Адрес на сървъра',
			'onboarding.serverAccountTitle' => 'Вашият сървър акаунт',
			'onboarding.plexHomeTitle' => 'Изберете своя домашен потребител Plex',
			'onboarding.plexHomeHint' => 'Изберете Plex потребител, чиито библиотеки искате да използвате. След това ще настроите вашия Luroka профил.',
			'onboarding.chooseService' => 'Изберете вашата услуга',
			'onboarding.profileStep' => '02 · Вашият профил',
			'onboarding.profileTitle' => 'Създайте своя профил',
			'onboarding.profileHint' => 'Изберете име и аватар за вашия Luroka профил. Вашият свързан акаунт остава същият.',
			'onboarding.readyStep' => '03 · Готови за гледане',
			'onboarding.readyTitle' => 'Още малко ти.',
			'onboarding.readyHint' => 'Обединете вашите услуги или направете място за някой друг. Винаги можете да направите това по-късно.',
			'onboarding.addService' => 'Свържете друга услуга',
			'onboarding.editProfile' => 'Редактирайте вашето име и аватар',
			'onboarding.connected' => 'Свързан и готов',
			'onboarding.backToProfile' => 'Назад към вашия профил',
			'onboarding.showOtherPlexHome' => 'Покажете другите членове на дома на Plex',
			'onboarding.showOtherPlexHomeHint' => 'Изключено по подразбиране. Вашите Luroka профили и Plex домашни членове, които сте използвали, остават видими. Включете, за да изберете някой друг.',
			'household.title' => 'Вашето Luroka домакинство',
			'household.welcome' => 'Направете Luroka ваш',
			'household.welcomeHint' => 'Вашият първи акаунт е свързан. Персонализирайте своя профил или добавете някой друг, преди да започнете да гледате.',
			'household.profiles' => 'Профили и домакинство',
			'household.manageHint' => 'Добавяйте хора, променяйте снимки и управлявайте връзките на всеки профил.',
			'household.addProfile' => 'Добавете Luroka профил',
			'household.addHint' => 'Всеки човек може да свърже свой собствен Plex, Emby или Jellyfin вход. За тях се показват само връзките, добавени към техния профил.',
			'household.sharedHint' => 'Повторното използване на връзката на друг профил споделя състоянието на гледане на този потребител на сървъра и напредъка на възпроизвеждането. Изберете отделно влизане за независима хронология на гледане.',
			'household.personalise' => 'Персонализирайте профила',
			'household.changePicture' => 'Промяна на профилна снимка',
			'household.pictureHint' => 'Изберете Luroka аватар или снимка. Това променя картината само на това устройство; вашият сървър акаунт е недокоснат.',
			'household.serverPicture' => 'Използвайте снимка/инициали на сървъра',
			'household.choosePhoto' => 'Изберете снимка',
			'household.photoHint' => 'JPEG, PNG или друго поддържано изображение, до 10 MB. Снимките се преоразмеряват и се съхраняват на това устройство.',
			'household.pictureSaved' => 'Профилната снимка е актуализирана',
			'household.pictureFailed' => 'Не можа да се актуализира профилната снимка. Опитайте поддържано изображение до 10 MB.',
			'household.saveFailed' => 'Настройките на профила не можаха да бъдат запазени. Моля, опитайте отново.',
			'household.startWatching' => 'Започнете да гледате',
			'household.manageProfiles' => 'Управлявайте или превключвайте профили',
			'household.addLater' => 'Можете да добавите още хора по-късно в Настройки → Профили и домакинство.',
			'household.connectionRequired' => 'Добавете връзка със сървъра, за да завършите настройването на този профил.',
			'household.mountain' => 'планина',
			'household.orbit' => 'Изследовател',
			'household.waves' => 'океан',
			'household.blossom' => 'Blossom',
			'household.lightning' => 'Светкавица',
			'household.moon' => 'Луна',
			'household.avatarGallery' => 'Изберете аватар',
			'household.avatarIllustrationHint' => 'Оригинални илюстровани портрети, деца и приятели на животните',
			'household.avatarPortraitSunrise' => 'Портрет на изгрев',
			'household.avatarPortraitMeadow' => 'Ливаден портрет',
			'household.avatarPortraitBerry' => 'Бери портрет',
			'household.avatarPortraitGolden' => 'Златен портрет',
			'household.avatarPortraitIndigo' => 'Индиго портрет',
			'household.avatarPortraitOcean' => 'Океански портрет',
			'household.avatarKidArtist' => 'Малък артист',
			'household.avatarKidSkater' => 'Малък скейтър',
			'household.avatarCat' => 'Любопитна котка',
			'household.avatarDog' => 'Щастливо куче',
			'household.avatarPanda' => 'Панда',
			'household.avatarOwl' => 'Бухал',
			'household.avatarFox' => 'лисица',
			'household.avatarDinosaur' => 'динозавър',
			'household.avatarRobot' => 'робот',
			'detailComposition.startOver' => 'Започнете отначало',
			'detailComposition.seriesCast' => 'Актьорски състав на сериала',
			'detailComposition.streamingQuality' => 'Качество на поточно предаване...',
			'detailComposition.trailer' => 'Трейлър',
			'detailComposition.manageMedia' => 'Управление на медиите...',
			'detailComposition.playbackOptions' => 'Опции за възпроизвеждане...',
			'detailComposition.moreActions' => 'Още действия',
			'detailComposition.watched' => 'Гледах',
			'detailComposition.unwatched' => 'Негледан',
			'detailComposition.endsAt' => ({required Object time}) => 'Завършва на ${time}',
			'detailComposition.automatic' => 'Автоматичен',
			'detailComposition.usePreferences' => 'Използвайте вашите предпочитания за възпроизвеждане',
			'detailComposition.mediaInformation' => 'Информация за медиите',
			'detailComposition.fullFileInformation' => 'Пълна информация за файла',
			'detailComposition.castAndCrew' => 'Актьори и екип',
			'kids.serverAccount' => 'Сървър и акаунт',
			'kids.serverAccountHint' => 'Изберете откъде този профил ще гледа филми и сериали.',
			'kids.useCurrentAccount' => 'Използване на текущия ми акаунт',
			'kids.currentAccountHint' => 'Напредъкът при гледане може да се споделя с вашия профил.',
			'kids.differentAccountHint' => 'В следващата стъпка влезте или изберете запазена връзка.',
			'kids.continueToConnection' => 'Продължаване към свързване',
			'kids.createProfile' => 'Създаване на профил',
			'kids.manageConnections' => 'Управление на връзките',
			'kids.approvedOnly' => 'Само одобрени заглавия',
			'kids.approvedOnlyHint' => 'Отворете филм или сериал и изберете Още → Одобряване за деца. Правилата за възраст и библиотеки остават в сила. Новите заглавия в списъците не се одобряват автоматично.',
			'kids.approvedTitles' => 'Одобрени заглавия',
			'kids.approveForKids' => 'Одобряване за деца',
			'kids.watchAgain' => 'Гледай отново',
			_ => null,
		} ?? switch (path) {
			'kids.myFavorites' => 'Любими',
			'kids.newEpisodesOfMyShows' => 'Нови епизоди на моите сериали',
			'kids.parentList' => 'MDBList, избран от родител',
			'kids.parentListHint' => 'Изберете списък за детския начален екран. Показват се само заглавията, разрешени за този профил.',
			'kids.allLibrariesHint' => 'Новите библиотеки с филми и сериали също ще бъдат включени. Изключете тази опция, за да изберете конкретни библиотеки.',
			'kids.appearanceSection' => 'Външен вид',
			'kids.disableParentPin' => 'Изключване на родителския PIN',
			'kids.disableParentPinConfirm' => 'Да се изключи ли родителският PIN за всички детски профили? Децата ще могат да преминават към незащитени профили и да заобикалят ограниченията за време пред екрана. PIN кодовете на профилите остават в сила.',
			'kids.discardAction' => 'Отхвърляне на промените',
			'kids.discardMessage' => 'Промените ви не са запазени.',
			'kids.discardTitle' => 'Отхвърляне на промените?',
			'kids.editorTitle' => 'Настройки на детския профил',
			'kids.libraryCount' => ({required Object count}) => 'Избрани библиотеки: ${count}',
			'kids.moreSection' => 'Още',
			'kids.pinChoice' => 'Използване на родителски PIN',
			'kids.pinChoiceHint' => 'Препоръчително. Без родителски PIN децата могат да преминават към незащитени профили и да променят детските настройки. Смяната на профила може да заобиколи ограниченията за време пред екрана.',
			'kids.pinDifference' => 'Родителският PIN защитава детските настройки. PIN кодът на профил защитава отделен профил. Дали се изисква родителски PIN при напускане на детския профил се настройва отделно.',
			'kids.pinDisabledWarning' => 'Без родителски PIN децата могат да напуснат детския профил и да отворят незащитени профили. Чрез смяна на профила могат да заобиколят ограниченията за време пред екрана. Индивидуалните PIN кодове на профилите остават в сила.',
			'kids.profileSection' => 'Профил',
			'kids.timeLimitNoPinHint' => 'Сменете профила, за да управлявате времето пред екрана. Без родителски PIN всеки може да премине към незащитен профил.',
			'kids.watchSection' => 'Какво могат да гледат',
			'kids.timeLimits' => 'Ограничения на времето на екрана',
			'kids.dailyWatchLimit' => 'Ежедневно време за гледане',
			'kids.dailyWatchLimitHint' => 'Ограничава възпроизвеждането на видео на това устройство всеки ден.',
			'kids.noTimeLimit' => 'Без ограничение',
			'kids.minutesLimit' => ({required Object minutes}) => '${minutes} минути',
			'kids.bedtime' => 'Време за лягане',
			'kids.bedtimeHint' => 'За използване на този профил през тези часове е необходим родителски PIN код.',
			'kids.bedtimeStart' => 'Времето за лягане започва',
			'kids.bedtimeEnd' => 'Времето за лягане свършва',
			'kids.timeLimitReached' => 'Времето за гледане изтече за днес',
			'kids.bedtimeReached' => 'Време е за лягане',
			'kids.timeLimitParentHint' => 'Помолете родител да въведе своя PIN, за да продължи за тази сесия.',
			'kids.parentUnlock' => 'Родителско отключване',
			'kids.backupProfile' => 'Архивирайте профила на децата',
			'kids.backupExplain' => 'Архивирайте запазеното име, характер, ограничения, външен вид и локални изключения за гледане на този профил. ПИН кодовете на родителите, влизанията в сървъра, изтеглянията и прогресът на възпроизвеждане на сървъра не са включени.',
			'kids.saveBackupFile' => 'Запазете архивния файл',
			'kids.copyBackup' => 'Копирайте резервния текст',
			'kids.backupSaved' => ({required Object path}) => 'Архивирането на детския профил е запазено в ${path}',
			'kids.backupCopied' => 'Резервното копие на детския профил е копирано',
			'kids.backupFailed' => 'Архивирането на детския профил не можа да бъде запазено. Моля, опитайте отново.',
			'kids.restoreProfile' => 'Възстановете детския профил',
			'kids.chooseBackupFile' => 'Изберете архивен файл',
			'kids.pasteBackup' => 'Поставете резервен текст',
			'kids.backupText' => 'Архивиране на детски профили в JSON',
			'kids.pasteFromClipboard' => 'Поставяне от клипборда',
			'kids.restoreReview' => 'Прегледайте тези възстановени настройки, след което Запазете, за да създадете нов детски профил, като използвате текущите си сървърни връзки. Съществуващите профили не се презаписват. Избраните библиотеки и изключенията за преглед съответстват само на едни и същи идентификатори на сървър/библиотека.',
			'kids.restoreInvalid' => 'Това не е валидно резервно копие на поддържан детски профил. Изберете JSON резервно копие на Luroka детски профил.',
			'kids.deleteProfile' => 'Изтриване на детски профил',
			'kids.deleteExplain' => ({required Object name}) => 'Изтриване на ${name} от Luroka? Техните локални настройки, изтегляния и изключения за гледане ще бъдат премахнати. Вашият акаунт в сървъра и хронологията от страна на сървъра ще останат. Първо създайте резервно копие, ако искате да възстановите профила по-късно.',
			'kids.profileDeleted' => 'Детският профил е изтрит',
			'kids.allowedLibraries' => 'Разрешени библиотеки',
			'kids.unavailableLibrary' => 'Предишно избрана библиотека (в момента не е налична)',
			'kids.allLibraries' => 'Разрешаване на всички свързани филмови и телевизионни библиотеки',
			'kids.librariesExplain' => 'Изключете това, за да изберете конкретни библиотеки. Правилата за възраст и анимация все още се прилагат в избраните библиотеки. Нови библиотеки не се добавят автоматично при използване на селекция.',
			'kids.librariesUnavailable' => 'Не се зареждат филмови или телевизионни библиотеки. Свържете се със сървъра и отворете Libraries, след което се върнете тук, за да изберете.',
			'kids.noLibrariesSelected' => 'Няма избрани библиотеки: това дете няма да вижда никакви заглавия.',
			'kids.animationOnly' => 'Само анимация',
			'kids.animationExplain' => 'Показвайте само заглавия, маркирани с жанр анимация на вашия сървър. Това не замества възрастовата граница: анимацията може да бъде предназначена и за възрастни. Липсващите метаданни за жанра са скрити.',
			'kids.allowUnrated' => 'Разрешете заглавия без възрастова оценка',
			'kids.unratedExplain' => 'Изключено по подразбиране. Когато е активирано, може да се появят липсващи или неоценени класификации, ако библиотеката и правилата за анимация ги позволяват. Тяхната годност не може да се провери по възраст. Известните оценки над възрастовата граница и неразпознатите класификации остават скрити.',
			'kids.whoIsWatching' => 'Кой гледа?',
			'kids.chooseAdventure' => 'Един малък свят на големи приключения.',
			'kids.chooseProfile' => 'Изберете вашето пространство. Направете го филмова вечер.',
			'kids.welcome' => ({required Object name}) => 'Здравей, ${name}!',
			'kids.welcomeOlder' => ({required Object name}) => 'Вашата следваща страхотна история, ${name}.',
			'kids.homeSubtitle' => 'Големи приключения. Малки открития. Всичко за вас.',
			'kids.homeSubtitleOlder' => 'Намерете нов фаворит. Продължете откъдето сте спрели.',
			'kids.featured' => 'Днешното голямо приключение',
			'kids.featuredOlder' => 'В светлината на прожекторите',
			'kids.moreInfo' => 'Повече информация',
			'kids.movies' => 'Филми',
			'kids.shows' => 'ТВ сериали',
			'kids.profiles' => 'Профили',
			'kids.adultBadge' => 'Възрастни',
			'kids.avatar' => 'Изберете своя герой',
			'kids.avatarExplorer' => 'Космически изследовател',
			'kids.avatarFox' => 'лисица',
			'kids.avatarDinosaur' => 'динозавър',
			'kids.avatarRobot' => 'робот',
			'kids.avatarChildArtist' => 'Малък артист',
			'kids.avatarChildSkater' => 'Малък скейтър',
			'kids.avatarSunrisePerson' => 'Портрет на изгрев',
			'kids.avatarOceanPerson' => 'Океански портрет',
			'kids.avatarCat' => 'Любопитна котка',
			'kids.avatarDog' => 'Щастливо куче',
			'kids.avatarPanda' => 'Панда',
			'kids.avatarOwl' => 'Бухал',
			'kids.avatarBear' => 'мечка',
			'kids.continueAdventure' => 'Продължете с приключението',
			'kids.freshStories' => 'Нови истории за откриване',
			'kids.yourMovies' => 'Любими филми',
			'kids.yourShows' => 'Още един епизод',
			'kids.emptyHint' => 'Новите приключения ще се появят тук, когато вашият сървър има заглавия с разрешена възрастова класификация.',
			'kids.title' => 'Luroka за деца',
			'kids.addProfile' => 'Добавяне на детски профил',
			'kids.parentalControls' => 'Родителски контрол',
			'kids.parentPin' => 'Родителски PIN',
			'kids.setParentPin' => 'Задайте родителски PIN',
			'kids.changeParentPin' => 'Променете родителския PIN',
			'kids.pinExplain' => 'Този PIN защитава профилите за възрастни и родителския контрол на това устройство.',
			'kids.name' => 'Име на детето',
			'kids.ageGroup' => 'Позволена възрастова класификация',
			'kids.allAges' => 'Всички възрасти · G, TV-Y, TV-G, U',
			'kids.age7' => 'До 7 · също PG, TV-PG, TV-Y7',
			'kids.age12' => 'До 12 · също 12 и 12А',
			'kids.age16' => 'До 16 · също PG-13, TV-14, 15 и 16',
			'kids.ratingExplain' => 'Заглавията над възрастовата граница и неразпознатите класификации са скрити. Заглавия без оценка са скрити, освен ако не ги разрешите по-долу. Епизодите без класификация могат да наследят одобрена серийна класификация. Оценките зависят от метаданните на вашия сървър.',
			'kids.theme' => 'Детски външен вид',
			'kids.themeExplain' => 'Използвайте цветна тема, когато този профил е активен.',
			'kids.sharedLogin' => 'Използва вашето съществуващо влизане в сървъра. Напредъкът на Plex/Emby и състоянието на гледане остават споделени. Ограниченията и детските профили се съхраняват на това устройство.',
			'kids.hideWatched' => 'Скриване на гледането от деца от моята Продължете да гледате',
			'kids.hideExplain' => 'Скриване на филми и цели серии, пускани от детски профили на това устройство. Това не ги премахва от вашата библиотека или променя хронологията на сървъра.',
			'kids.clearHistory' => 'Нулиране на изключенията за гледане на деца',
			'kids.historyReset' => 'Нулиране на изключенията за гледане на деца',
			'kids.blocked' => 'Това заглавие не е налично в този детски профил.',
			'kids.switchProfile' => 'Превключване на профил',
			'kids.manageFromAdult' => 'Превключете към профил за възрастни, за да управлявате настройките.',
			'kids.noConnections' => 'Свържете сървър към вашия профил за възрастни, преди да добавите профил за деца.',
			'kids.created' => 'Създаден детски профил',
			'kids.updated' => 'Детският профил е актуализиран',
			'kids.saveFailed' => 'Родителският контрол не можа да бъде запазен. Моля, опитайте отново.',
			'kids.kidsBadge' => 'деца',
			'lurokaDiscovery.setupIntro' => 'Откриването работи без акаунт. Свържете TMDb за седмичните тенденции.',
			'lurokaDiscovery.enterKeyManually' => 'Въведете ключа ръчно',
			'lurokaDiscovery.keyHelp' => 'Използвайте API ключ или токен за четене от themoviedb.org/settings/api. Той се запазва на това устройство.',
			'lurokaDiscovery.title' => 'Открий',
			'lurokaDiscovery.chooseLibraryHint' => 'Изберете библиотека, която да изследвате',
			'lurokaDiscovery.chooseCopyHint' => 'Предлага се в множество библиотеки. Изберете предпочитаното от вас копие.',
			'lurokaDiscovery.weeklyMovies' => 'Набиращи популярност филми тази седмица · TMDb',
			'lurokaDiscovery.weeklyShows' => 'Набиращи популярност предавания тази седмица · TMDb',
			'lurokaDiscovery.weeklyLibrary' => 'Набиращи популярност тази седмица · Във вашата библиотека',
			'lurokaDiscovery.popularLibrary' => 'Популярно сега · Във вашата библиотека · Cinemeta',
			'lurokaDiscovery.publicFeedError' => 'Откриването на Cinemeta не е налично. Моля, опитайте отново.',
			'lurokaDiscovery.oscars' => 'Оскар · Победители за най-добър филм',
			'lurokaDiscovery.imdb100' => 'IMDb Топ 100 филма · моментна снимка от септември 2026 г.',
			'lurokaDiscovery.imdbTv100' => 'IMDb Топ 100 предавания · Моментна снимка от септември 2026 г.',
			'lurokaDiscovery.emmyComedy' => 'Еми · Победители в комедиен сериал · 1971–2026',
			'lurokaDiscovery.emmys' => 'Еми · Победители в драматичен сериал · 1966–2026',
			'lurokaDiscovery.bafta' => 'BAFTA · Победители за най-добър филм',
			'lurokaDiscovery.cannes' => 'Кан · Носители на Златна палма',
			'lurokaDiscovery.awardsNote' => 'Колекциите от награди включват история на Оскар за най-добър филм, победители в драма/комедия на Еми и разширени селекции на BAFTA/Кан. Повтарящите се печеливши заглавия се появяват веднъж. Членството използва истории на награди и факти от Wikidata. IMDb Списъците с топ 100 филми/шоу запазват моментни снимки на класацията от септември 2026 г. от mmdju/imdb-top250-api. Появяват се само съвпадения във вашите видими онлайн библиотеки; размерът на колекцията зависи от наличността на библиотеката.',
			'lurokaDiscovery.attribution' => 'Публичните списъци с популярност, метаданните и IMDb рейтингите се предоставят от Cinemeta; неговите популярни списъци не са седмични класации за гледане. Този продукт използва TMDB API, но не е одобрен или сертифициран от TMDB. Опционалните TMDb седмични тенденции отразяват TMDb интереса, а не цифрите за гледане. Резултатите запазват своите етикети на източника.',
			'lurokaDiscovery.tmdbSettings' => 'Източници на открития',
			'lurokaDiscovery.setupDescription' => 'Cinemeta discovery работи незабавно без акаунт: популярни филми и предавания, IMDb оценки и носители на награди. По желание свържете TMDb за седмични тенденции, като използвате API ключ или API Read Access Token от themoviedb.org/settings/api. Вашите идентификационни данни се съхраняват на това устройство.',
			'lurokaDiscovery.apiKey' => 'TMDb API ключ / Четене на токен за достъп',
			'lurokaDiscovery.connect' => 'Свържете TMDb',
			'lurokaDiscovery.connecting' => 'Свързване...',
			'lurokaDiscovery.connected' => 'TMDb свързан · Седмичните тенденции и наградите са активирани',
			'lurokaDiscovery.builtInKeyNote' => 'Работи с вградения споделен TMDb ключ на Luroka. Добавете свой собствен безплатен ключ по-долу за специални ограничения на скоростта и пълен контрол.',
			'lurokaDiscovery.disconnect' => 'Изключете TMDb',
			'lurokaDiscovery.invalidKey' => 'Не можа да се потвърди TMDb. Проверете вашите идентификационни данни и интернет връзка.',
			'lurokaDiscovery.feedError' => 'Откриването на TMDb не е налично. Моля, опитайте отново.',
			'lurokaDiscovery.allTitles' => 'Всички заглавия',
			'lurokaDiscovery.available' => 'Във вашата библиотека',
			'lurokaDiscovery.checking' => 'Проверяват се вашите библиотеки...',
			'lurokaDiscovery.availabilityUnknown' => 'Някои библиотеки не можаха да бъдат проверени. Опитайте с освежаване.',
			'lurokaDiscovery.noAvailable' => 'Няма намерени съвпадащи заглавия в проверените библиотеки.',
			'lurokaDiscovery.sourceInfo' => 'Седмични тенденции и избрани победители · TMDb',
			'lurokaDiscovery.configure' => 'Настройки за откриване',
			'lurokaDiscovery.filterOwned' => 'В моите библиотеки',
			'lurokaDiscovery.statusRetry' => 'Неуспешна проверка на Seerr · Опитайте отново',
			'app.title' => 'Luroka',
			'appIcon.title' => 'Икона на приложението',
			'appIcon.defaultIcon' => 'По подразбиране',
			'appIcon.current' => 'Текуща икона',
			'appIcon.locked' => 'Привилегия за поддръжник',
			'appIcon.lockedHint' => 'Алтернативните икони са предимство на Поддръжниците.',
			'appIcon.changeFailed' => 'Иконата на приложението не можа да се промени',
			'appIcon.launcherHint' => 'Новата икона се появява на вашия начален екран, след като напуснете Luroka.',
			'appIcon.tvLauncherHint' => 'Новият банер се появява, след като напуснете Luroka. Android TV може да продължи да показва стария, докато телевизорът се рестартира.',
			'appIcon.names.midnight' => 'Полунощ',
			'appIcon.names.ember' => 'жарава',
			'appIcon.names.paper' => 'Хартия',
			'appIcon.names.oled' => 'OLED',
			'appIcon.names.line' => 'Линия',
			'appIcon.names.ocean' => 'океан',
			'appIcon.names.ultraviolet' => 'ултравиолетово',
			'appIcon.names.matcha' => 'Матча',
			'appIcon.names.sunset' => 'Залез',
			'appIcon.names.gold' => 'злато',
			'appIcon.names.titanium' => 'Титан',
			'appIcon.names.glass' => 'Стъкло',
			'appIcon.names.crt' => 'CRT',
			'appIcon.names.vhs' => 'VHS',
			'appIcon.names.synthwave' => 'Synthwave',
			'appIcon.names.pixel' => 'пиксел',
			'appIcon.names.neon' => 'Неон',
			'appIcon.names.sticker' => 'Стикер',
			'appIcon.names.ticket' => 'Билет',
			'appIcon.names.pop' => 'Поп',
			'appIcon.names.strata' => 'Страта',
			'appIcon.names.facet' => 'Фасет',
			'appIcon.names.tilde' => 'Тилда',
			'auth.plexQrSignIn' => 'Вход в Plex с QR код',
			'auth.setUpWithPhone' => 'Настройване с телефон',
			'auth.loadingRestoredData' => 'Зареждане на възстановените профили и връзки…',
			'auth.loadingRestoredDataFailed' => 'Възстановените данни не можаха да се заредят. Опитайте отново или отворете Luroka отново.',
			'auth.connectTv' => 'Свързване на телевизор',
			'auth.restoreEncryptedBackup' => 'Възстановяване на шифровано копие',
			'auth.restoreCloudBackup' => 'Възстановяване на облачно копие',
			'auth.saveEncryptedBackup' => 'Запазване на шифровано копие',
			'auth.backupSaved' => 'Копието е запазено',
			'auth.createEncryptedBackup' => 'Създаване на шифровано копие',
			'auth.confirmBackupPassword' => 'Потвърдете паролата',
			'auth.enterBackupPassword' => 'Въведете парола.',
			'auth.confirmBackupPasswordError' => 'Въведете парола и я потвърдете.',
			'auth.restoreBackupAction' => 'Възстановяване',
			'auth.backupCreateInstructions' => 'Включва профили, данни за вход в сървъри и локални данни за гледане. Пазете паролата; тя е необходима за възстановяване.',
			'auth.backupRestoreInstructions' => 'Въведете паролата или облачния код за възстановяване, използван при създаването на копието. Възстановяването изисква празна база данни с профили.',
			'auth.backupCreateFailed' => 'Шифрованото копие не можа да бъде създадено.',
			'auth.backupRestoreFailed' => 'Копието не можа да бъде възстановено. Проверете паролата и използвайте празна инсталация.',
			'auth.recoveryCodeStep' => 'Стъпка 2 от 3: Запазете кода за възстановяване',
			'auth.backupNotUploaded' => 'Все още не е качено. Завършете стъпка 3 и изчакайте потвърждение, че облачното копие е създадено, преди да го възстановите.',
			'auth.recoveryCodeSavedContinue' => 'Запазих кода — продължи',
			'auth.recoveryCodeSaveFile' => 'Запазване на кода във файл',
			'auth.recoveryCodeShowQr' => 'Покажи QR кода',
			'auth.recoveryCodeHideQr' => 'Скрий QR кода',
			'auth.recoveryCopied' => 'Кодът за възстановяване е копиран. Запазете го на защитено място.',
			'auth.recoveryCopyFailed' => 'Кодът за възстановяване не можа да бъде копиран.',
			'auth.recoverySaveDialog' => 'Запазете кода за възстановяване на защитено място',
			'auth.recoverySaved' => 'Кодът за възстановяване е запазен. Пазете файла на защитено място.',
			'auth.recoverySaveFailed' => 'Кодът за възстановяване не можа да бъде запазен. Опитайте да го копирате.',
			'auth.cloudRestoreApplyFailed' => 'Копието е изтеглено, но не можа да бъде възстановено на това устройство. Опитайте отново или се свържете с поддръжката.',
			'auth.cloudBackupNotFound' => 'Не е намерено облачно копие за този код. На първоначалното устройство завършете стъпка 3 и изчакайте потвърждение за създаване на копието. Проверете дали използвате запазения за него код; копието може да е изтекло или изтрито.',
			'auth.cloudBackupConnectionFailed' => 'Няма връзка с услугата за копия. Проверете интернет връзката и опитайте отново.',
			'auth.cloudBackupInvalidFormat' => 'Кодът за възстановяване или форматът на копието не може да бъде прочетен. Проверете целия код и опитайте отново.',
			'auth.cloudClockError' => 'Срокът не съответства на часовника на устройството. Проверете автоматичните дата и час и опитайте отново.',
			'auth.cloudServiceResponseError' => 'Услугата за архивиране върна невалиден отговор. Опитайте по-късно.',
			'auth.cloudCodeInvalid' => 'Кодът за възстановяване е непълен или невалиден. Въведете целия код, включително lrb1-.',
			'auth.cloudContentsInvalid' => 'Архивът е намерен, но тази версия на Luroka не може да го прочете.',
			'auth.recoveryQrPhoto' => 'Изберете снимка на QR кода на архива',
			'auth.recoverySent' => 'Кодът е изпратен. Прегледайте архива на телевизора.',
			'auth.recoveryUseBrowser' => 'Възстановяване в този браузър',
			'auth.cloudReview' => 'Преглед на архива',
			'auth.cloudIncludesConnections' => 'Включва запазени връзки.',
			'auth.cloudEmptyTitle' => 'Възстановяване на празна инсталация',
			'auth.cloudEmptyBody' => 'Облачните архиви не могат да се обединят със съществуващи профили или връзки. На празна инсталация изберете възстановяване на облачен архив от началния екран и въведете кода за възстановяване.',
			'auth.cloudServiceBusy' => 'Услугата за архивиране е заета. Изчакайте и опитайте отново.',
			'auth.cloudStepChoose' => 'Стъпка 1 от 3: Изберете профили',
			'auth.cloudStepUpload' => 'Стъпка 3 от 3: Качете архива',
			'auth.cloudUploadUncertainTitle' => 'Неизвестно състояние на качването',
			'auth.cloudUploadUncertain' => 'Качването не можа да бъде потвърдено, но може да е завършило. Запазете кода за възстановяване и опитайте отново от този екран, за да проверите същия архив.',
			'auth.cloudUploadFailedTitle' => 'Архивът не е качен',
			'auth.cloudUploadFailed' => 'Архивът не е качен. Проверете избора и опитайте отново.',
			'auth.cloudBackupOpenFailed' => 'Копието не може да бъде отворено. Проверете кода за възстановяване и опитайте отново.',
			'auth.cloudBackupSelectProfiles' => 'Изберете профилите за включване. Копието се шифрова преди качване и е достъпно 90 дни.',
			'auth.cloudBackupIncludeLogins' => 'Включване на запазените данни за вход в сървъри и интеграции',
			'auth.cloudBackupLoginsWarning' => 'Включва свързаните Plex акаунти и други запазени данни за вход за повторно свързване. Всеки с кода за възстановяване може да успее да ги използва.',
			'auth.cloudBackupNoLogins' => 'Без запазени данни за вход ще трябва да свържете сървърите отново след възстановяване.',
			'auth.pairingHttpPhoneTitle' => 'Да се използва ли HTTP за този сървър?',
			'auth.pairingHttpPhoneWarning' => 'Данните за вход в сървъра и медийният трафик няма да бъдат шифровани. Хората в мрежата може да ги прочетат. Препоръчва се HTTPS. Прехвърлянето чрез Luroka остава шифровано.',
			'auth.pairingHttpTvTitle' => 'Да се използва ли нешифрован сървър?',
			'auth.pairingHttpTvWarning' => 'Телефонът ви избра HTTP. Хората в тази мрежа може да прочетат токена за достъп на телевизора и медийния трафик. Използвайте само доверена мрежа. Препоръчва се HTTPS.',
			'auth.pairingUseHttp' => 'Използване на HTTP',
			'auth.pairingTvTitle' => 'Свържете Jellyfin или Emby с телефона си',
			'auth.pairingIntegrationTitle' => ({required Object name}) => 'Настройте ${name} с телефона си',
			'auth.pairingScanIntegration' => ({required Object section, required Object scan}) => 'На телефона отворете настройките на Luroka → ${section} → ${scan}. Кодът изтича след пет минути.',
			'auth.pairingPhoneIntro' => 'Настройте медиен сървър или интеграция, без да пишете с дистанционното. Сканирайте кода на телевизора и сравнете числата.',
			'auth.pairingIntegrationHint' => 'Настройките са шифровани за телевизора ви. Прегледайте ги и завършете настройката там.',
			'auth.pairingFinishOnTv' => 'Връзката е изпратена. Завършете настройката на телевизора.',
			'auth.pairingUsernameOrEmail' => 'Потребителско име или имейл',
			'auth.pairingSeerrOptional' => 'Оставете двете полета за вход празни, за да изпратите само URL адреса.',
			'auth.pairingIntegrationInvalid' => 'Проверете полетата и опитайте отново.',
			'auth.pairingSeerrHttpWarning' => 'Телевизорът ще изпрати паролата ви за Seerr по нешифрована връзка. Продължете само в мрежа, на която имате доверие.',
			'auth.pairingScanInvitation' => 'Сканирайте с телефона си. Поканата изтича след пет минути.',
			'auth.pairingWaitForPhone' => 'Изчакване на връзка с телефона…',
			'auth.pairingComparePhone' => 'Сравнете този код с кода на телефона:',
			'auth.pairingConfirmOnPhone' => 'Ако кодовете съвпадат, потвърдете на телефона.',
			'auth.pairingAdultOnly' => 'Сдвояването е достъпно само от профил на възрастен.',
			'auth.pairingProfileChanged' => 'Достъпът до профила се промени. Сдвояването е отменено.',
			'auth.pairingServiceUnavailable' => 'Услугата за сдвояване не е достъпна. Опитайте отново или въведете сървъра ръчно.',
			'auth.pairingExpired' => 'Сдвояването изтече или беше прекъснато. Започнете отново.',
			'auth.pairingVerifyFailed' => 'Сървърът и акаунтът не можаха да бъдат проверени. Започнете сдвояването отново.',
			'auth.pairingScanOrPaste' => 'Сканирайте кода на телевизора или поставете поканата.',
			'auth.pairingScanTv' => 'Сканиране на кода на телевизора',
			'auth.pairingTvInvitation' => 'Покана за телевизор',
			'auth.pairingCheckTvCode' => ({required Object code}) => 'Проверете дали телевизорът показва същия код: ${code}',
			'auth.pairingCodesMatch' => 'Кодовете съвпадат',
			'auth.recoveryCodeLabel' => 'Код за възстановяване',
			'auth.recoveryCodeScan' => 'Сканиране на кода за възстановяване',
			'auth.pairingRecoveryInstructions' => 'Сканирайте или поставете запазения код за възстановяване. Той ще бъде шифрован за телевизора.',
			'auth.pairingSendTv' => 'Изпращане към телевизора',
			'auth.pairingServerLoginHint' => 'Влезте в сървъра си. Паролата се изпраща на сървъра, а не на Luroka.',
			'auth.recoveryCodeWarning' => 'Този код е необходим, за да възстановите или изтриете копието. Всеки, който го притежава, може да получи достъп до копието. Ако го загубите, Luroka не може да го възстанови.',
			'auth.recoveryCodePrivateFile' => 'Копирайте или запазвайте кода само на защитено място. Запазеният файл с кода не е шифрован.',
			'auth.recoveryCodePhoneInstructions' => 'Запазете кода на защитено място. За да възстановите на телефона, отворете възстановяването на облачно копие в Luroka и изберете сканиране на кода.',
			'auth.signInWithPlex' => 'Вход с Plex',
			'auth.showQRCode' => 'Покажи QR код',
			'auth.authenticate' => 'Удостовери се',
			'auth.authenticationTimeout' => 'Времето за удостоверяване изтече. Моля, опитайте отново.',
			'auth.scanQRToSignIn' => 'Сканирайте този QR код, за да влезете',
			'auth.waitingForAuth' => 'Изчакване на удостоверяване...\nВлезте от браузъра си.',
			'auth.useBrowser' => 'Използвай браузър',
			'auth.or' => 'или',
			'auth.connectToMediaBrowser' => ({required Object product}) => 'Свържи се с ${product}',
			'auth.quickConnect' => 'Quick Connect',
			'auth.useQuickConnect' => 'Използвай Quick Connect',
			'auth.quickConnectInstructions' => 'Отворете Quick Connect в Jellyfin и въведете този код.',
			'auth.quickConnectWaiting' => 'Изчакване на одобрение…',
			'auth.quickConnectCancel' => 'Отказ',
			'auth.quickConnectExpired' => 'Quick Connect изтече. Опитайте отново.',
			'auth.localDataRecoveryRequired' => 'Luroka не успя безопасно да възстанови локалните данни за вход и несинхронизираните данни за възпроизвеждане. Моля, влезте отново.',
			'auth.pinCheckRejected' => 'Проверката на PIN кода на Plex беше отхвърлена',
			'common.cancel' => 'Отказ',
			'common.save' => 'Запази',
			'common.close' => 'Затвори',
			'common.clear' => 'Изчисти',
			'common.reset' => 'Нулирай',
			'common.later' => 'По-късно',
			'common.submit' => 'Изпрати',
			'common.confirm' => 'Потвърди',
			'common.retry' => 'Опитай отново',
			'common.logout' => 'Изход',
			'common.unknown' => 'Неизвестно',
			'common.refresh' => 'Опресни',
			'common.yes' => 'Да',
			'common.no' => 'Не',
			'common.delete' => 'Изтрий',
			'common.edit' => 'Редактирай',
			'common.shuffle' => 'Разбъркай',
			'common.addTo' => 'Добави към...',
			'common.createNew' => 'Създай нов',
			'common.connect' => 'Свържи',
			'common.disconnect' => 'Прекъсни връзката',
			'common.play' => 'Пусни',
			'common.pause' => 'Пауза',
			'common.resume' => 'Продължи',
			'common.error' => 'Грешка',
			'common.search' => 'Търсене',
			'common.home' => 'Начало',
			'common.back' => 'Назад',
			'common.settings' => 'Настройки',
			'common.mute' => 'Заглуши',
			'common.ok' => 'OK',
			'common.off' => 'Изкл.',
			'common.options' => 'Опции',
			'common.seasonNumber' => ({required Object number}) => 'Сезон ${number}',
			'common.episodeNumberTitle' => ({required Object number, required Object title}) => 'Епизод ${number} - ${title}',
			'common.chapterNumber' => ({required Object number}) => 'Глава ${number}',
			'common.reconnect' => 'Свържи отново',
			'common.viewAll' => 'Виж всички',
			'common.serversUnreachable' => 'Сървърите са недостъпни',
			'common.loading' => 'Зареждане...',
			'common.fullscreen' => 'На цял екран',
			'common.exitFullscreen' => 'Изход от цял екран',
			'common.ratingSource.critic' => 'Критици',
			'common.ratingSource.audience' => 'Публика',
			'common.ratingSource.imdb' => 'IMDb',
			'common.ratingSource.tmdb' => 'TMDB',
			'common.ratingSource.rottenTomatoes' => 'Rotten Tomatoes',
			'common.ratingSource.simkl' => 'Simkl',
			'common.ratingSource.mal' => 'MyAnimeList',
			'common.ratingSource.anilist' => 'AniList',
			'common.ratingSource.trakt' => 'Trakt',
			'common.ratingSource.rottenTomatoesCritic' => 'Критиците на Rotten Tomatoes',
			'common.ratingSource.rottenTomatoesAudience' => 'Публиката на Rotten Tomatoes',
			'common.ratingSource.metacritic' => 'Metacritic',
			'common.ratingSource.letterboxd' => 'Letterboxd',
			'common.notAvailable' => 'Н/Д',
			'common.url' => 'URL',
			'common.letterKeys' => 'АБВ',
			'common.mediaKind.movie' => 'Филм',
			'common.mediaKind.show' => 'Сериал',
			'common.mediaKind.season' => 'Сезон',
			'common.mediaKind.episode' => 'Епизод',
			'common.mediaKind.artist' => 'Изпълнител',
			'common.mediaKind.album' => 'Албум',
			'common.mediaKind.track' => 'Песен',
			'common.mediaKind.collection' => 'Колекция',
			'common.mediaKind.playlist' => 'Плейлист',
			'common.mediaKind.clip' => 'Клип',
			'common.mediaKind.photo' => 'Снимка',
			'common.mediaKind.folder' => 'Папка',
			'common.stay' => 'остани',
			'common.exitApp' => 'Изход',
			'common.exitAppBody' => 'Сигурни ли сте, че искате да излезете от Luroka?',
			'tvHints.select' => 'Изберете',
			'tvHints.browse' => 'Прегледайте',
			'tvHints.back' => 'Назад',
			'screens.licenses' => 'Лицензи',
			'screens.switchProfile' => 'Смяна на профил',
			'screens.subtitleStyling' => 'Стил на субтитрите',
			'screens.mpvConfig' => 'mpv.conf',
			'screens.logs' => 'Логове',
			'mediaExtras.trailers' => 'Трейлъри',
			'mediaExtras.featurettes' => 'Художествени филми',
			'mediaExtras.interviews' => 'Интервюта',
			'mediaExtras.deletedScenes' => 'Изтрити сцени',
			'mediaExtras.behindTheScenes' => 'Зад кулисите',
			'mediaExtras.scenesAndClips' => 'Сцени и клипове',
			'mediaExtras.other' => 'Други екстри',
			'update.available' => 'Налична е актуализация',
			'update.versionAvailable' => ({required Object version}) => 'Налична е версия ${version}',
			'update.currentVersion' => ({required Object version}) => 'Текуща: ${version}',
			'update.skipVersion' => 'Пропусни тази версия',
			'update.viewRelease' => 'Виж версията',
			'update.latestVersion' => 'Използвате най-новата версия',
			'update.checkFailed' => 'Неуспешна проверка за актуализации',
			'supporter.title' => 'Поддръжник на Luroka',
			'supporter.intro' => 'Еднократна покупка, която поддържа разработката на Luroka и отключва козметични екстри:',
			'supporter.presetThemes' => 'Предварително зададени теми',
			'supporter.presetThemesDescription' => 'Жара, ледник, гора, слива и хартия',
			'supporter.customTheme' => 'Персонализирана тема',
			'supporter.customThemeDescription' => 'Изберете всеки цвят сами',
			'supporter.appIcons' => 'Икони на приложения',
			'supporter.appIconsDescription' => 'Изберете алтернативна икона Luroka',
			'supporter.buy' => ({required Object price}) => 'Купете за ${price}',
			'supporter.loadingPrice' => 'Цената се зарежда...',
			'supporter.restore' => 'Възстановяване на покупките',
			'supporter.pending' => 'Вашата покупка чака плащане или одобрение. Екстрите се отключват веднага щом магазинът ги завърши.',
			'supporter.thankYouTitle' => 'Благодарим ви, че подкрепяте Luroka',
			'supporter.thankYouBody' => 'Вашите Supporter екстри са отключени.',
			'supporter.tileSubtitle' => 'Отключете теми и икони на приложения с еднократна покупка',
			'supporter.tileSubtitleThemesOnly' => 'Отключете теми с еднократна покупка',
			'supporter.tileUnlocked' => 'Благодаря ви за подкрепата',
			'supporter.errors.storeUnavailable' => 'Покупките не са налични. Проверете дали сте влезли в магазина и покупките са разрешени на това устройство.',
			'supporter.errors.productNotFound' => 'Покупката от Supporter не е налична във вашия магазин в момента.',
			'supporter.errors.productQueryFailed' => 'Цената не можа да се зареди. Проверете връзката си и опитайте отново.',
			'supporter.errors.purchaseFailed' => 'Покупката не се осъществи. Опитайте отново.',
			'supporter.errors.restoreFailed' => 'Не можахте да се свържете с магазина, за да възстановите покупката си. Опитайте отново.',
			'supporter.errors.nothingToRestore' => 'Не е намерена покупка от Поддръжник за този акаунт в магазина.',
			'settings.title' => 'Настройки',
			'settings.supportDeveloper' => 'Подкрепи Luroka',
			'settings.supportDeveloperDescription' => 'Дарение чрез Liberapay за финансиране на разработката',
			'settings.language' => 'Език',
			'settings.theme' => 'Тема',
			'settings.appearance' => 'Изглед',
			'settings.videoPlayback' => 'Възпроизвеждане на видео',
			'settings.videoPlaybackDescription' => 'Настройване на поведението при възпроизвеждане',
			'settings.advanced' => 'Разширени',
			'settings.episodePosterMode' => 'Стил на постера за епизод',
			'settings.seriesPoster' => 'Постер на сериала',
			'settings.seasonPoster' => 'Постер на сезона',
			'settings.episodeThumbnail' => 'Миниатюра',
			'settings.homeHeroSize' => 'Размер на въртележката',
			'settings.homeHeroSizeSmall' => 'малък',
			'settings.homeHeroSizeMedium' => 'Среден',
			'settings.homeHeroSizeLarge' => 'Голям',
			'settings.secondsLabel' => 'Секунди',
			'settings.minutesLabel' => 'Минути',
			'settings.secondsShort' => 'сек.',
			'settings.minutesShort' => 'мин.',
			'settings.durationHint' => ({required Object min, required Object max}) => 'Въведете продължителност (${min}–${max})',
			'settings.systemTheme' => 'Системна',
			'settings.lightTheme' => 'Скреж',
			'settings.darkTheme' => 'Графит',
			'settings.oledTheme' => 'OLED',
			'settings.libraryDensity' => 'Плътност на библиотеката',
			'settings.desktopTextSize' => 'Text size',
			'settings.displayScale' => 'Мащаб на дисплея',
			'settings.compact' => 'Компактна',
			'settings.comfortable' => 'Удобна',
			'settings.gridSpacing' => 'Разстояние на мрежата',
			'settings.gridSpacingTight' => 'Плътно',
			'settings.gridSpacingNormal' => 'Нормално',
			'settings.gridSpacingSpacious' => 'Просторно',
			'settings.tvCornerSpotlightBackdrop' => 'Фон с акцент в ъгъла',
			'settings.tvCornerSpotlightBackdropDescription' => 'Показвай акцентното изображение в горния десен ъгъл, вместо на целия екран',
			'settings.viewMode' => 'Режим на изглед',
			'settings.gridView' => 'Мрежа',
			'settings.listView' => 'Списък',
			'settings.continueWatchingAction' => 'Действие за продължаване на гледането',
			'settings.continueWatchingPlay' => 'Пусни',
			'settings.continueWatchingDetails' => 'Отвори подробности',
			'settings.episodeAction' => 'Действие за епизод',
			'settings.episodePlay' => 'Пусни',
			'settings.episodeDetails' => 'Отвори подробности',
			'settings.useGlobalHubs' => 'Използвай начално оформление',
			'settings.useGlobalHubsDescription' => 'Показвай обединени начални хъбове. В противен случай използвай препоръките на библиотеката.',
			'settings.showServerNameOnHubs' => 'Показвай името на сървъра в хъбовете',
			'settings.showServerNameOnHubsDescription' => 'Винаги показвай имената на сървърите в заглавията на хъбовете.',
			'settings.groupLibrariesByServer' => 'Групирай библиотеките по сървър',
			'settings.groupLibrariesByServerDescription' => 'Групирай библиотеките в страничната лента под всеки медиен сървър.',
			'settings.alwaysKeepSidebarOpen' => 'Винаги дръж страничната лента отворена',
			'settings.alwaysKeepSidebarOpenDescription' => 'Страничната лента остава разгъната и зоната със съдържание се наглася да пасне',
			'settings.showUnwatchedCount' => 'Показвай броя негледани',
			'settings.showUnwatchedCountDescription' => 'Показвай броя негледани епизоди при сериали и сезони',
			'settings.showWatchedIndicators' => 'Показвай индикатори за гледано',
			'settings.showWatchedIndicatorsDescription' => 'Показвай отметка върху гледани филми, сериали и епизоди',
			'settings.showEpisodeNumberOnCards' => 'Показвай номера на епизода върху картите',
			'settings.showEpisodeNumberOnCardsDescription' => 'Показвай сезон и номер на епизод върху картите на епизодите',
			'settings.showSeasonPostersOnTabs' => 'Показвай постери на сезоните в табовете',
			'settings.showSeasonPostersOnTabsDescription' => 'Показвай постера на всеки сезон над неговия таб',
			'settings.tvFullCardLayout' => 'Пълни телевизионни карти',
			'settings.tvFullCardLayoutDescription' => 'Използвай телевизионни карти само с изображения и насложени имена на актьорите',
			'settings.focusGlow' => 'Сияние при фокус',
			'settings.focusGlowDescription' => 'Показвай меко сияние около фокусираната карта',
			'settings.visualEffects' => 'Визуални ефекти',
			'settings.visualEffectsAuto' => 'Автоматично',
			'settings.visualEffectsAutoDescription' => 'Автоматично намалявай ефектите на по-слаби устройства',
			'settings.visualEffectsFull' => 'Всички',
			'settings.visualEffectsReduced' => 'Намалени',
			'settings.visualEffectsReducedDescription' => 'По-малко анимации и изображения с по-ниска резолюция',
			'settings.hideSpoilers' => 'Скривай спойлери за негледани епизоди',
			'settings.hideSpoilersDescription' => 'Замазвай миниатюри и описания за негледани епизоди',
			'settings.playerBackend' => 'Система за възпроизвеждане',
			'settings.playerBackendDescription' => 'mpv възпроизвежда повече формати и позволява повече функции — препоръчително. ExoPlayer помага, ако възпроизвеждането е неуспешно или заеква на това устройство.',
			'settings.exoPlayer' => 'ExoPlayer',
			'settings.mpv' => 'mpv',
			'settings.hardwareDecoding' => 'Хардуерно декодиране',
			'settings.hardwareDecodingDescription' => 'Използвай хардуерно ускорение, когато е налично',
			'settings.playbackBuffer' => 'Буфер за възпроизвеждане',
			'settings.playbackBufferAuto' => 'Автоматично (препоръчително)',
			'settings.playbackBufferLarge' => 'Голям',
			'settings.playbackBufferExtraLarge' => 'Изключително голям',
			'settings.playbackBufferDescription' => 'Буферира повече при нестабилни връзки. Също ограничен от размера на буфера.',
			'settings.defaultQualityTitle' => 'Качество по подразбиране',
			'settings.streamingQualityOriginalHint' => 'Възпроизвежда файла точно както е съхранен — най-добро качество, използва най-много честотна лента',
			'settings.cellularQualityTitle' => 'Качество по подразбиране при мобилни данни',
			'settings.cellularQualitySameAsDefault' => 'Същото като качеството по подразбиране',
			'settings.directPlayCoveredQuality' => 'Пускай по-малките видеа в оригинално качество',
			_ => null,
		} ?? switch (path) {
			'settings.directPlayCoveredQualityDescription' => 'Възпроизвеждай директно видеата, които вече са в рамките на лимита за качество, вместо да ги транскодираш',
			'settings.videoCodecs' => 'Видео кодеци',
			'settings.videoCodecsDescription' => 'Сървърът транскодира кодеците без отметка',
			'settings.videoCodecsAlwaysAccepted' => 'Винаги се приема',
			'settings.musicQualityTitle' => 'Качество на музиката',
			'settings.subtitleStyling' => 'Стил на субтитрите',
			'settings.subtitleStylingDescription' => 'Настройване на вида на субтитрите',
			'settings.smallSkipDuration' => 'Малко прескачане',
			'settings.largeSkipDuration' => 'Голямо прескачане',
			'settings.rewindOnResume' => 'Връщане назад при продължаване',
			'settings.secondsUnit' => ({required Object seconds}) => '${seconds} секунди',
			'settings.defaultSleepTimer' => 'Таймер за заспиване по подразбиране',
			'settings.automaticPauseScreen' => 'Автоматичен екран при пауза',
			'settings.pauseAdaptive' => 'Адаптивен',
			'settings.pauseMinimal' => 'Минимален',
			'settings.cinematicPauseScreen' => 'Кинематографичен екран при пауза',
			'settings.cinematicPauseScreenDescription' => 'Показване на информация за заглавието след пауза на телевизора',
			'settings.minutesUnit' => ({required Object minutes}) => '${minutes} минути',
			'settings.rememberTrackSelections' => 'Запомняй избора на аудио и субтитри за всеки сериал или филм',
			'settings.rememberTrackSelectionsDescription' => 'Запомняй избора на аудиопътечка и субтитри за всяко заглавие',
			'settings.rememberTrackSelectionsBackendRule' => 'Plex записва всеки избор на сървъра за всеки файл; Jellyfin също включва „Запомняне на изборите“ за акаунта; Emby не се поддържа',
			'settings.followServerTrackSelections' => 'Използвай избора на пътечки от сървъра за всеки епизод',
			'settings.followServerTrackSelectionsDescription' => 'При смяна на епизода прилагай избраните на сървъра аудио и субтитри, вместо да се пренася текущият избор',
			'settings.resumeMusicOnLaunch' => 'Запомняне на музикалната сесия',
			'settings.resumeMusicOnLaunchDescription' => 'При стартиране на приложението отваряй последната песен на пауза от мястото, докъдето е стигнала',
			'settings.showChapterMarkersOnTimeline' => 'Показвай маркери на глави върху времевата линия',
			'settings.showChapterMarkersOnTimelineDescription' => 'Разделяй времевата линия на сегменти по границите на главите',
			'settings.specialsOrdering' => 'Специални епизоди в реда на епизодите',
			'settings.specialsOrderingDescription' => 'Къде се възпроизвеждат специалните епизоди в реда за гледане на сериала',
			'settings.specialsOrderingServer' => 'Следвай реда на сървъра',
			'settings.specialsOrderingAirDate' => 'Подреждай по дата на излъчване',
			'settings.specialsOrderingLast' => 'След редовните сезони',
			'settings.clickVideoTogglesPlayback' => 'Клик върху видеото превключва възпроизвеждане/пауза',
			'settings.clickVideoTogglesPlaybackDescription' => 'Клик върху видеото пуска/паузира вместо да показва контролите.',
			'settings.videoPlayerControls' => 'Контроли на видео плейъра',
			'settings.keyboardShortcuts' => 'Клавишни комбинации',
			'settings.keyboardShortcutsDescription' => 'Настройване на клавишните комбинации',
			'settings.videoPlayerNavigation' => 'Навигация във видео плейъра',
			'settings.videoPlayerNavigationDescription' => 'Използвай стрелките за навигация в контролите на видео плейъра',
			'settings.watchTogetherRelay' => 'Релеен сървър за гледане заедно',
			'settings.watchTogetherRelayDescription' => 'Public Open Watch Party релета, освен ако не зададете свое собствено',
			'settings.watchTogetherRelayHint' => 'https://my-relay.example.com',
			'settings.watchTogetherRelayInvalid' => 'Въведете валиден основен HTTP или HTTPS URL адрес на релейния сървър.',
			'settings.crashReporting' => 'Докладване на сривове',
			'settings.crashReportingDescription' => 'Изпращай доклади за сривове, за да помогнеш за подобряване на приложението',
			'settings.debugLogging' => 'Логове за отстраняване на грешки',
			'settings.debugLoggingDescription' => 'Включи подробни логове за диагностика',
			'settings.viewLogs' => 'Виж логовете',
			'settings.viewLogsDescription' => 'Преглед на логовете на приложението',
			'settings.clearImageCache' => 'Изчисти кеша на изображенията',
			'settings.clearImageCacheDescription' => 'Изчиства кешираните обложки и миниатюри. Изображенията може да се зареждат по-бавно, докато не бъдат изтеглени отново.',
			'settings.clearImageCacheSuccess' => 'Кешът на изображенията е изчистен успешно',
			'settings.resetSettings' => 'Нулирай настройките',
			'settings.resetSettingsDescription' => 'Възстанови настройките по подразбиране. Това не може да бъде отменено.',
			'settings.resetSettingsSuccess' => 'Настройките са нулирани успешно',
			'settings.backup' => 'Резервно копие',
			'settings.exportSettings' => 'Експортирай настройките',
			'settings.exportSettingsDescription' => 'Запази предпочитанията си във файл',
			'settings.exportSettingsSuccess' => 'Настройките са експортирани',
			'settings.importSettings' => 'Импортирай настройки',
			'settings.importSettingsDescription' => 'Възстанови предпочитания от файл',
			'settings.importSettingsConfirm' => 'Това ще замени текущите ви настройки. Продължавате ли?',
			'settings.importSettingsSuccess' => 'Настройките са импортирани',
			'settings.importSettingsInvalidFile' => 'Този файл не е валиден експорт на настройки от Luroka',
			'settings.importSettingsNoUser' => 'Влезте, преди да импортирате настройки',
			'settings.shortcutsReset' => 'Клавишните комбинации са нулирани до подразбиране',
			'settings.resetShortcutsConfirm' => 'Това ще замени вашите персонализирани преки пътища с тези по подразбиране. Продължаване?',
			'settings.about' => 'Относно',
			'settings.aboutDescription' => 'Информация за приложението и лицензи',
			'settings.updates' => 'Актуализации',
			'settings.updateAvailable' => 'Налична е актуализация',
			'settings.checkForUpdates' => 'Провери за актуализации',
			'settings.autoCheckUpdatesOnStartup' => 'Автоматично проверявай за актуализации при стартиране',
			'settings.autoCheckUpdatesOnStartupDescription' => 'Уведомявай, когато има актуализация при стартиране',
			'settings.validationErrorEnterNumber' => 'Моля, въведете валидно число',
			'settings.validationErrorDuration' => ({required Object min, required Object max, required Object unit}) => 'Продължителността трябва да е между ${min} и ${max} ${unit}',
			'settings.shortcutAlreadyAssigned' => ({required Object action}) => 'Клавишната комбинация вече е назначена за ${action}',
			'settings.shortcutUpdated' => ({required Object action}) => 'Клавишната комбинация е обновена за ${action}',
			'settings.saveFailed' => 'Промените не можаха да бъдат запазени. Опитайте отново.',
			'settings.autoPlayAndSkip' => 'Автоматично пускане и прескачане',
			'settings.autoPlayNextEpisode' => 'Автоматично пускане на следващия епизод',
			'settings.autoPlayNextEpisodeDescription' => 'Пускай следващия епизод автоматично, когато текущият свърши',
			'settings.shuffleStartsFromBeginning' => 'Разбъркано възпроизвеждане отначало',
			'settings.shuffleStartsFromBeginningDescription' => 'При разбъркано възпроизвеждане започвай всеки епизод отначало, вместо да продължаваш',
			'settings.playNextCountdown' => 'Отброяване до следващия епизод',
			'settings.playNextCountdownImmediate' => 'Пусни веднага',
			'settings.skipIntroMode' => 'Прескачане на интрото',
			'settings.skipIntroModeOffDescription' => 'Пускай интротата нормално, без бутон за прескачане',
			'settings.skipIntroModeButtonDescription' => 'Показвай бутон за прескачане, когато започне интро',
			'settings.skipIntroModeAutoDescription' => 'Прескачай интротата автоматично след забавянето по-долу',
			'settings.skipCreditsMode' => 'Прескачане на финалните надписи',
			'settings.skipCreditsModeOffDescription' => 'Пускай финалните надписи нормално, без бутон за прескачане',
			'settings.skipCreditsModeButtonDescription' => 'Показвай бутон за прескачане, когато започнат финалните надписи',
			'settings.skipCreditsModeAutoDescription' => 'Прескачай финалните надписи автоматично и пускай следващия епизод',
			'settings.skipMarkerModeOff' => 'Изключено',
			'settings.skipMarkerModeButton' => 'Показвай бутон',
			'settings.skipMarkerModeAuto' => 'Автоматично',
			'settings.forceSkipMarkerFallback' => 'Принуди резервни маркери',
			'settings.forceSkipMarkerFallbackDescription' => 'Използвай шаблони в заглавията на главите дори когато Plex има маркери',
			'settings.autoSkipDelay' => 'Забавяне за автоматично прескачане',
			'settings.autoSkipDelayDescription' => ({required Object seconds}) => 'Изчакай ${seconds} секунди преди автоматично прескачане',
			'settings.introPattern' => 'Шаблон за интро маркер',
			'settings.introPatternDescription' => 'Шаблон с регулярен израз за намиране на интро маркери в заглавия на глави',
			'settings.creditsPattern' => 'Шаблон за маркер на финални надписи',
			'settings.creditsPatternDescription' => 'Шаблон с регулярен израз за намиране на маркери за финални надписи в заглавия на глави',
			'settings.invalidRegex' => 'Невалиден регулярен израз',
			'settings.regex' => 'Регулярен израз',
			'settings.downloads' => 'Изтегляния',
			'settings.downloadLocationDescription' => 'Изберете къде да се съхранява изтегленото съдържание',
			'settings.downloadLocationDefault' => 'По подразбиране (хранилище на приложението)',
			'settings.downloadLocationCustom' => 'Потребителско местоположение',
			'settings.selectFolder' => 'Избери папка',
			'settings.resetToDefault' => 'Върни по подразбиране',
			'settings.currentPath' => ({required Object path}) => 'Текущ: ${path}',
			'settings.downloadLocationChanged' => 'Местоположението за изтегляния е променено',
			'settings.downloadLocationReset' => 'Местоположението за изтегляния е върнато по подразбиране',
			'settings.downloadLocationInvalid' => 'Избраната папка не е записваема',
			'settings.downloadLocationPickerUnavailable' => 'Изборът на папка не е наличен на това устройство',
			'settings.downloadOnWifiOnly' => 'Изтегляне само през Wi-Fi',
			'settings.downloadOnWifiOnlyDescription' => 'Предотвратявай изтегляния през мобилни данни',
			'settings.downloadWifiScope' => 'Отнася се за всички профили и изтегляния на това устройство.',
			'settings.autoRemoveWatchedDownloads' => 'Автоматично премахвай изгледаните изтегляния',
			'settings.autoRemoveWatchedDownloadsDescription' => 'Изтривай изгледаните изтегляния автоматично',
			'settings.cellularDownloadBlocked' => 'Изтеглянията през мобилни данни са блокирани. Използвайте Wi-Fi или променете настройката.',
			'settings.maxVolume' => 'Максимална сила на звука',
			'settings.maxVolumeDescription' => 'Позволи усилване на звука над 100% за тихи медии',
			'settings.maxVolumePercent' => ({required Object percent}) => '${percent}%',
			'settings.discordRichPresence' => 'Активност в Discord',
			'settings.discordRichPresenceDescription' => 'Показвай какво гледате в Discord',
			'settings.services' => 'Услуги',
			'settings.servicesDescription' => 'Свържи Trakt, MyAnimeList, Seerr и още',
			'settings.manageLibrariesDescription' => 'Пренареждай и скривай библиотеки',
			'settings.companionRemoteServer' => 'Сървър за дистанционно управление',
			'settings.companionRemoteServerDescription' => 'Позволи на мобилни устройства във вашата мрежа да управляват това приложение',
			'settings.companionRemoteServerStartFailed' => 'Сървърът за дистанционно управление не можа да бъде стартиран',
			'settings.companionRemoteServerStopFailed' => 'Сървърът за дистанционно управление не можа да бъде спрян',
			'settings.autoPip' => 'Автоматичен режим картина в картината',
			'settings.autoPipDescription' => 'Автоматично включвай режима картина в картината при излизане от приложението по време на възпроизвеждане',
			'settings.matchContentFrameRate' => 'Напасване към кадровата честота на съдържанието',
			'settings.matchContentFrameRateDescription' => 'Напасни честотата на опресняване на дисплея към видео съдържанието',
			'settings.matchContentResolution' => 'Съобразяване с разделителната способност на съдържанието',
			'settings.matchContentResolutionDescription' => 'Превключва дисплея към собствената разделителна способност на видеото, за да се погрижи телевизорът за мащабирането. По време на възпроизвеждане менютата и субтитрите също се мащабират',
			'settings.matchRefreshRate' => 'Напасване на честотата на опресняване',
			'settings.matchRefreshRateDescription' => 'Напасни честотата на опресняване на дисплея при цял екран',
			'settings.matchDynamicRange' => 'Напасване на динамичния диапазон',
			'settings.matchDynamicRangeDescription' => 'Включи HDR за HDR съдържание, после върни към SDR',
			'settings.displaySwitchDelay' => 'Забавяне при смяна на дисплея',
			'settings.tunneledPlayback' => 'Тунелно възпроизвеждане',
			'settings.tunneledPlaybackDescription' => 'Използвай видео тунелиране. Изключете, ако HDR възпроизвеждането показва черен екран или движението прекъсва.',
			'settings.audioPassthrough' => 'Директно предаване на аудио',
			'settings.audioPassthroughDescription' => 'Изпращай Dolby/DTS звук към приемника или телевизора без прекодиране, за да запазиш съраунд звука. Изключи настройката, ако няма звук.',
			'settings.audioPassthroughDescriptionApple' => 'Използвай вградения декодер на Apple за Dolby Digital Plus, включително Atmos. DTS и TrueHD продължават да се възпроизвеждат като многоканален PCM. Изключи настройката, ако няма звук.',
			'settings.audioPassthroughDescriptionAppleSpatial' => 'Използвайте собствения Dolby декодер на Apple за Dolby Digital Plus, включително Atmos. На iOS, iPadOS и tvOS 26 или по-нова версия, TrueHD Atmos и DTS:X се възпроизвеждат като пространствено аудио. Други DTS и TrueHD записи се възпроизвеждат като многоканален PCM. Изключете, ако нямате звук.',
			'settings.audioPassthroughOverriddenByNormalization' => 'Изключено, докато е включено нормализирането на силата на звука',
			'settings.audioChannelLimit' => 'Аудио канали',
			'settings.audioChannelLimitDescription' => 'Смесете декодиран звук надолу за високоговорители, слушалки или HDMI настройки, които не могат да възпроизвеждат всеки канал',
			'settings.audioChannelLimitOriginal' => 'Оригинален',
			'settings.audioChannelLimitOriginalDescription' => 'Пуснете всеки канал в песента',
			'settings.audioChannelLimitSurround51' => 'До 5.1',
			'settings.audioChannelLimitSurround51Description' => 'Смесете 7.1 до 5.1 за телевизори и приемници, които приемат само 5.1 PCM. Преминаването не е засегнато.',
			'settings.audioChannelLimitStereo' => 'Стерео',
			'settings.audioChannelLimitStereoDescription' => 'Смесете до два канала за стерео високоговорители или слушалки. Изключва преминаването.',
			'settings.downmixCenterBoost' => 'Усилване на централния канал',
			'settings.downmixCenterBoostValue' => ({required Object db}) => '${db} дБ',
			'settings.downmixCenterBoostLabel' => 'Усилване (дБ)',
			'settings.downmixCenterBoostShort' => 'дБ',
			'settings.audioDownmixNormalize' => 'Нормализиране на звука при смесване',
			'settings.audioDownmixNormalizeDescription' => 'Понижава микса, за да се предотврати клипинг. Изключете, за да запазите оригиналната сила на звука (възможни изкривявания при силни сцени).',
			'settings.dvConversionMode' => 'Преобразуване на Dolby Vision',
			'settings.dvConversionModeDescription' => 'Изберете как да се обработват файлове с Dolby Vision Profile 7.',
			'settings.dvConversionAuto' => 'Автоматично',
			'settings.dvConversionNative' => 'Директно / изключено',
			'settings.dvConversionDv81' => 'P7 → P8.1',
			'settings.dvConversionHevcStrip' => 'P7 → HEVC',
			'settings.dvConversionAutoDescription' => 'Засича възможностите на устройството и използва обичайното резервно поведение',
			'settings.dvConversionNativeDescription' => 'Принуждава директно възпроизвеждане на DV7 и изключва повторния опит за преобразуване',
			'settings.dvConversionDv81Description' => 'Принуждава директно преобразуване на RPU към Dolby Vision Profile 8.1',
			'settings.dvConversionHevcStripDescription' => 'Премахва слоевете Dolby Vision RPU/EL и подава обикновен HEVC поток',
			'settings.disableDolbyVision' => 'Изключване на Dolby Vision',
			'settings.disableDolbyVisionDescription' => 'Възпроизвежда слоя HDR10 или HLG на файла вместо Dolby Vision, когато има такъв',
			'settings.hdrSdrConversion' => 'Преобразуване от HDR към SDR',
			'settings.hdrSdrConversionDescription' => 'Изберете какво да преобразува HDR видеото, когато дисплеят не поддържа HDR.',
			'settings.hdrSdrConversionAuto' => 'Автоматично',
			'settings.hdrSdrConversionAutoDescription' => 'Устройство при Android 9 и по-нови, плейър при по-стари версии',
			'settings.hdrSdrConversionDevice' => 'Устройство',
			'settings.hdrSdrConversionDeviceDescription' => 'Видеохардуерът на устройството извършва преобразуването. Най-бързо, но цветовете зависят от устройството',
			'settings.hdrSdrConversionPlayer' => 'Плейър',
			'settings.hdrSdrConversionPlayerDescription' => 'Плейърът извършва преобразуването. Еднакви цветове, но 4K може да накъсва на слаби ТВ приставки',
			'settings.deinterlace' => 'Деинтерлейсинг',
			'settings.deinterlaceDescription' => 'Премахва гребеновидните артефакти от интерлейсирано видео (само за mpv плейъра)',
			'settings.deinterlaceOff' => 'Изкл',
			'settings.deinterlaceOffDescription' => 'Показване на презредово видео, докато се декодира',
			'settings.deinterlaceVideo' => 'видео',
			'settings.deinterlaceVideoDescription' => 'Превърнете всяко поле в пълен кадър. За видеоклипове, заснети за телевизия, като спорт, новини и концерти',
			'settings.deinterlaceFilm' => 'филм',
			'settings.deinterlaceFilmDescription' => 'Възстановете оригиналните кадри от филм и анимация, телекино до 29,97 кадъра в секунда, обичайно за NTSC DVD. Видео заснет за телевизионни заеквания. Телевизията на живо използва видео',
			'settings.requireProfileSelectionOnOpen' => 'Питай за профил при отваряне на приложението',
			'settings.requireProfileSelectionOnOpenDescription' => 'Показвай избор на профил всеки път при отваряне на приложението',
			'settings.forceTvMode' => 'Принуди TV режим',
			'settings.forceTvModeKeepTitle' => 'Да се запази телевизионното оформление?',
			'settings.forceTvModeKeepBody' => ({required Object seconds}) => 'Оформлението на телевизора е предназначено за дистанционни управления. Връщане към нормалното оформление в ${seconds} s.',
			'settings.forceTvModeKeepConfirm' => 'Запазете оформлението на телевизора',
			'settings.forceTvModeReverted' => 'Оформлението на телевизора е върнато',
			'settings.forceTvModeDescription' => 'Принуди ТВ оформление. За устройства, които не се разпознават автоматично. Изисква рестарт.',
			'settings.classicDesktopLayout' => 'Класическа настолна подредба',
			'settings.classicDesktopLayoutDescription' => 'Използвайте настолната подредба със странична навигация вместо подредбата за ТВ',
			'settings.startInFullscreen' => 'Стартирай на цял екран',
			'settings.startInFullscreenDescription' => 'Отваряй Luroka в режим цял екран при стартиране',
			'settings.exitFullscreenOnPlayerClose' => 'Изход от цял екран при затваряне на плейъра',
			'settings.exitFullscreenOnPlayerCloseDescription' => 'Автоматично излиза от режим цял екран при затваряне на видео плейъра',
			'settings.autoHidePerformanceOverlay' => 'Автоматично скриване на оверлея за производителност',
			'settings.autoHidePerformanceOverlayDescription' => 'Скривай постепенно оверлея за производителност заедно с контролите за възпроизвеждане',
			'settings.showNavBarLabels' => 'Показвай етикети в навигационната лента',
			'settings.showNavBarLabelsDescription' => 'Показвай текстови етикети под иконите в навигационната лента',
			'settings.startupSection' => 'Начален раздел',
			'settings.showExploreTab' => 'Показване на раздела „Открий“',
			'settings.showExploreTabDescription' => 'Показва раздела „Открий“ със съдържание от Plex Discover и свързаните тракери',
			'settings.liveTvDefaultFavorites' => 'По подразбиране към любими канали',
			'settings.liveTvDefaultFavoritesDescription' => 'Показвай само любими канали при отваряне на телевизия на живо',
			'settings.general' => 'Общи',
			'settings.generalDescription' => 'Език, стартиране и поведение на прозореца',
			'settings.languageAndRegion' => 'Език и регион',
			'settings.startup' => 'Стартиране',
			'settings.display' => 'Дисплей',
			'settings.libraryAndCards' => 'Библиотека и карти',
			'settings.homeScreen' => 'Начален екран',
			'settings.navigation' => 'Навигация',
			'settings.window' => 'Прозорец',
			'settings.liveTv' => 'Телевизия на живо',
			'settings.player' => 'Плейър',
			'settings.videoAndDisplay' => 'Видео и дисплей',
			'settings.audio' => 'Аудио',
			'settings.quality' => 'Качество',
			'settings.subtitles' => 'Субтитри',
			'settings.seekAndTiming' => 'Търсене и време',
			'settings.behavior' => 'Поведение',
			'settings.gestures' => 'Жестове',
			'settings.gestureBrightnessSwipe' => 'Плъзгане за яркост',
			'settings.gestureBrightnessSwipeDescription' => 'Плъзни нагоре или надолу по левия ръб, за да регулираш яркостта',
			'settings.gestureVolumeSwipe' => 'Плъзгане за сила на звука',
			'settings.gestureVolumeSwipeDescription' => 'Плъзни нагоре или надолу по десния ръб, за да регулираш силата на звука',
			'settings.gesturePinchToZoom' => 'Стискане за мащабиране',
			'settings.gesturePinchToZoomDescription' => 'Стисни видеото, за да увеличиш или намалиш мащаба',
			'settings.rememberBrightnessLevel' => 'Запомняй нивото на яркостта',
			'settings.rememberBrightnessLevelDescription' => 'Започвай възпроизвеждането с яркостта, зададена от последното плъзгане',
			'settings.controls' => 'Контроли',
			'settings.rememberPlayerChanges' => 'Запомняне на промените в плейъра',
			'settings.rememberPlayerChangesDescription' => 'Къде се записва и откъде се прилага отново промяна, направена по време на възпроизвеждане',
			'settings.scopePlaybackSpeed' => 'Скорост на възпроизвеждане',
			'settings.scopeShaderPreset' => 'Предварителна настройка на шейдъра',
			'settings.scopeAspectRatio' => 'Съотношение на страните',
			'settings.scopeSyncOffsets' => 'Синхронизация на аудио и субтитри',
			'settings.playerScopeOff' => 'Не запазвай',
			'settings.playerScopeGlobal' => 'Навсякъде',
			'settings.playerScopeLibrary' => 'По библиотека',
			'settings.playerScopeTitle' => 'По сериал или филм',
			'settings.exportDialogTitle' => 'Експортиране на настройките на Luroka',
			'settings.velvetHourTheme' => 'Кадифен час',
			'settings.backdropBrightness' => 'Яркост на фона',
			'settings.backdropBrightnessDescription' => 'Настройте затъмняването върху изображенията на началния екран и страниците на заглавията. По подразбиране е 100%.',
			'settings.showEarlyNextEpisode' => 'Показване на следващия епизод преди края',
			'settings.showEarlyNextEpisodeDescription' => 'Показване на следващия епизод по време на надписите или през последните 30 секунди.',
			'themeEditor.builtIn' => 'Вградена',
			'themeEditor.presets' => 'Предварителни настройки',
			'themeEditor.custom' => 'По поръчка',
			'themeEditor.customEmpty' => 'Все още не е създаден',
			'themeEditor.editCustom' => 'Редактиране на персонализирана тема',
			'themeEditor.editCustomDescription' => 'Изберете всеки цвят сами',
			'themeEditor.locked' => 'Отключете с Supporter',
			'themeEditor.savedLocked' => 'Запазено — отключва се с Supporter',
			'themeEditor.title' => 'Персонализирана тема',
			'themeEditor.startFrom' => 'Започнете от',
			'themeEditor.startFromDescription' => 'Копирайте всички цветове от друга тема',
			'themeEditor.colors' => 'Цветове',
			'themeEditor.preview' => 'Преглед',
			'themeEditor.slots.bg' => 'Фон',
			'themeEditor.slots.surface' => 'Повърхност',
			'themeEditor.slots.outline' => 'Контур',
			'themeEditor.slots.text' => 'Текст',
			'themeEditor.slots.textMuted' => 'Вторичен текст',
			'themeEditor.slots.accent' => 'Акцент',
			'themeEditor.opacity' => 'Непрозрачност',
			'themeEditor.hexHint' => '#RRGGBB или #AARRGGBB',
			'themeEditor.fromOtherThemes' => 'От други теми',
			'themeEditor.swatchLabel' => ({required Object theme, required Object color}) => '${theme} ${color}',
			'themeEditor.contrast.textOnBg' => 'Текст на фона',
			'themeEditor.contrast.textOnSurface' => 'Текст на повърхността',
			'themeEditor.contrast.textMutedOnBg' => 'Вторичен текст на фона',
			'themeEditor.contrast.textMutedOnSurface' => 'Вторичен текст на повърхността',
			'themeEditor.contrast.accentOnBg' => 'Акцент върху фона',
			'themeEditor.contrast.accentOnSurface' => 'Акцент върху повърхността',
			'themeEditor.contrast.labelOnAccent' => 'Етикет на бутон върху акцент',
			'themeEditor.lowContrast' => ({required Object pair, required Object ratio, required Object minimum}) => '${pair}: ${ratio}:1, под препоръчителната ${minimum}:1',
			'themeEditor.discardTitle' => 'Отхвърляне на промените?',
			'themeEditor.discardMessage' => 'Вашите незапазени промени в цвета ще бъдат загубени.',
			'themeEditor.discard' => 'Изхвърлете',
			'themeEditor.previewCardTitle' => ({required Object number}) => 'Епизод ${number}',
			'themeEditor.previewCardSubtitle' => ({required Object minutes}) => '${minutes} остават мин',
			'themeEditor.previewSwitch' => 'Автоматично пускане',
			'themeEditor.previewMutedText' => 'Вторичният текст се чете така',
			'seriesBrowser.oneEpisode' => '1 епизод',
			'seriesBrowser.watchedCount' => ({required Object count}) => '${count} гледах',
			'seriesBrowser.episodeCount' => ({required Object count}) => '${count} епизоди',
			'seriesBrowser.episodesFor' => ({required Object season}) => '${season} · Епизоди',
			'seriesBrowser.enterHint' => 'Изберете: отворен сезон · ↓: епизоди',
			'titlePage.genre' => 'Жанр',
			'titlePage.remaining' => ({required Object time}) => 'Остава ${time}',
			'titlePage.continueEpisode' => ({required Object season, required Object episode}) => 'Продължи S${season} E${episode}',
			'titlePage.watchlist' => 'Списък за наблюдение',
			'titlePage.more' => 'повече',
			'tvMenus.appearanceDescription' => 'Тема, полета на екрана и постери',
			'lurokaPlayer.title' => 'Настройки на плейъра',
			'lurokaPlayer.watch' => 'Гледай',
			'lurokaPlayer.watchDescription' => 'Задайте темпото, отпуснете се и решете какво следва.',
			'lurokaPlayer.picture' => 'Настройки на картината',
			'lurokaPlayer.pictureDescription' => 'Zoom, HDR и обработка на видео',
			'lurokaPlayer.sound' => 'Аудио и субтитри',
			'lurokaPlayer.audioSettings' => 'Аудио настройки',
			'lurokaPlayer.soundDescription' => 'Време, сила на звука и аудио изход',
			'lurokaPlayer.chooseTracks' => 'Изберете езици и песни със субтитри',
			'lurokaPlayer.tools' => 'Разширено',
			'lurokaPlayer.toolsDescription' => 'Информация за възпроизвеждане и диагностика',
			'lurokaPlayer.preferences' => 'Предпочитания за възпроизвеждане',
			'lurokaPlayer.preferencesDescription' => 'Вашето кино, вашите настройки по подразбиране. Започнете със звук и надписи, след това прецизирайте стрийминг и екрана си.',
			'lurokaPlayer.streamPreferences' => 'Качество на стрийминг',
			'lurokaPlayer.displayPreferences' => 'Дисплей',
			'lurokaPlayer.enginePreferences' => 'Разширени опции за играч',
			'lurokaPlayer.seekPreferences' => 'Търсене',
			'lurokaPlayer.watchPreferences' => 'Автоматично пускане и пропускане',
			'lurokaPlayer.rememberPreferences' => 'Запомнете предпочитанията',
			'lurokaSettings.quickSetup' => 'Бърза настройка',
			'lurokaSettings.quickSetupDescription' => 'Започнете с най-важното: по-плавно сърфиране в телевизия, удобно прилягане на екрана, оформление на началната ви страница и предпочитания за възпроизвеждане.',
			'lurokaSettings.experience' => 'Вашият опит',
			'lurokaSettings.experienceDescription' => 'Накарайте Luroka да се чувства добре: външен вид, езици, възпроизвеждане, библиотеки и време на екрана.',
			'lurokaSettings.remoteHint' => '↑ ↓ Преглед на категории · → / Изберете Отваряне на опции · ← Назад към категориите',
			'playerChrome.browse' => 'Глави и опашка',
			'playerChrome.backToPlayback' => 'Назад към възпроизвеждане',
			'playerChrome.nowPlaying' => 'СЕГА СЕ ИГРАЕ',
			'playerChrome.options' => 'ОПЦИИ НА ИГРАЧА',
			'tvLayout.screenMargins' => 'Полета на телевизионния екран',
			'tvLayout.screenMarginsDescription' => 'Свийте краищата на приложението, ако вашият телевизор отрязва част от картината',
			'tvLayout.screenMarginsDefault' => '0% (по подразбиране)',
			'studios.exploreStudio' => ({required Object name}) => 'Разгледайте ${name}',
			'studios.browseStudio' => 'Разгледай студиото',
			'studios.checkingCopies' => 'Проверка на други библиотеки… Изберете известно копие по всяко време.',
			'studios.incompleteCopies' => 'Някои библиотеки не можаха да бъдат проверени. Изберете известно копие или отменете и опитайте отново.',
			'studios.partialFavorites' => 'Някои любими не можаха да бъдат заредени. Изберете Обнови, за да опитате отново.',
			'studios.copyLookupFailedTitle' => 'Не можах да проверя всички копия',
			'studios.copyLookupFailedMessage' => 'Някои библиотеки не отговориха. Можете да отворите едно от вече намерените копия или да отмените и да опитате отново.',
			'studios.openKnownCopies' => 'Показване на известни копия',
			'studios.browseAll' => 'Прегледайте всички',
			'studios.titleCount' => ({required Object count}) => '${count} заглавия',
			'studios.topRated' => 'Най-високо оценени',
			'studios.mostWatched' => 'Най-гледано във вашата библиотека',
			'studios.collection' => 'СТУДИО КОЛЕКЦИЯ',
			'studios.loadedTitles' => ({required Object count}) => '${count} заредени заглавия',
			'studios.sort' => 'Сортиране на заглавия',
			'studios.sortTitleAscending' => 'Заглавие A–Z',
			'studios.sortTitleDescending' => 'Заглавие Z–A',
			'studios.sortNewest' => 'Най-нова версия',
			'studios.sortOldest' => 'Най-старата версия',
			'studios.sortAdded' => 'Наскоро добавен',
			'studios.sortEpisodeAdded' => 'Наскоро добавен епизод',
			'studios.sortRating' => 'Най-висок рейтинг',
			'studios.title' => 'Преглед по Studio',
			'studios.all' => 'Всички',
			'studios.movies' => 'Филми',
			'studios.shows' => 'ТВ предавания',
			'studios.loadMore' => 'Заредете още заглавия',
			'studios.empty' => 'Няма съответстващи заглавия във вашите видими в момента библиотеки.',
			'studios.retry' => 'Не може да се заредят повече заглавия — изберете за нов опит',
			'studios.description' => 'Разгледайте филми и предавания от това студио във вашите библиотеки.',
			'dashboard.previousFeature' => 'Предишно представено заглавие',
			'dashboard.nextFeature' => 'Следващото представено заглавие',
			'dashboard.cinemaHome' => 'НАЧАЛО',
			'dashboard.episodeFallback' => 'ТВ епизод',
			'dashboard.timeLeft' => ({required Object minutes}) => '${minutes} мин остават',
			'dashboard.timeLeftHours' => ({required Object hours, required Object minutes}) => '${hours} ч ${minutes} мин остават',
			'dashboard.spoilerHidden' => 'Подробности за епизода, скрити от вашите предпочитания за спойлер.',
			'dashboard.synopsisUnavailable' => 'Отворете подробности, за да видите повече за това заглавие.',
			'dashboard.yourSpace' => 'ВАШЕТО ПРОСТРАНСТВО',
			'dashboard.title' => 'Вашето кино.',
			'dashboard.subtitle' => 'Продължете история или открийте следващата.',
			'dashboard.featured' => 'ИЗБРАНО ОТ LUROKA',
			'dashboard.jumpBackIn' => 'Продължете гледането',
			'dashboard.episodeLabel' => ({required Object season, required Object episode}) => 'S${season} · E${episode}',
			'dashboard.anotherPick' => 'Друг избор',
			'dashboard.exploreSeries' => 'Разгледайте сериите',
			'dashboard.showFeatured' => 'Акценти на началната страница',
			'dashboard.showFeaturedDescription' => 'Показване на избрани филми и предавания в горната част на началната страница.',
			'lurokaCatalog.aboutPerson' => 'В СВЕТЛИНАТА НА ПРОЖЕКТОРИТЕ',
			'lurokaCatalog.biographyUnavailable' => 'Биографията не е достъпна от този сървър.',
			'lurokaCatalog.filmography' => 'Филми и предавания във вашите библиотеки',
			'lurokaCatalog.recommended' => 'Препоръчани',
			'lurokaCatalog.browse' => 'Всички заглавия',
			'lurokaCatalog.collections' => 'Колекции',
			'lurokaCatalog.browseHint' => 'Разгледайте своя каталог. Оформете селекцията с филтри и сортиране.',
			'lurokaCatalog.recommendedHint' => 'Намерете следващата си история',
			'lurokaCatalog.details' => 'Зад историята',
			'referenceDetails.oneEpisodeLeft' => 'Остава 1 епизод',
			'referenceDetails.playAll' => 'Играйте всички',
			'referenceDetails.present' => 'Настояще',
			'referenceDetails.continuing' => 'Продължава',
			'referenceDetails.upNext' => 'Следва',
			'referenceDetails.episodesLeft' => ({required Object count}) => '${count} остават епизоди',
			'lurokaThemes.patina' => 'Патина',
			'lurokaThemes.afterimage' => 'Остатъчен образ',
			'lurokaThemes.letterpress' => 'Висок печат',
			'lurokaThemes.title' => 'Luroka палитри за кино',
			'lurokaThemes.coral' => 'Корал',
			'lurokaThemes.ocean' => 'Океан',
			'lurokaThemes.jade' => 'Нефрит',
			'lurokaThemes.amethyst' => 'Аметист',
			'lurokaThemes.silverScreen' => 'Сребърен екран',
			'lurokaThemes.blackCherry' => 'Черна череша',
			'lurokaThemes.darkThemes' => 'След залез',
			'lurokaThemes.lightThemes' => 'Дневна светлина',
			'lurokaThemes.moreThemes' => 'Още теми',
			'lurokaThemes.moreThemesDescription' => 'Разгледайте допълнителни палитри и персонализирани цветове',
			'lurokaThemes.obsidian' => 'Обсидиан',
			'lurokaThemes.nocturne' => 'Ноктюрно',
			'lurokaThemes.burgundy' => 'Бургундия',
			'lurokaThemes.slate' => 'Шисти',
			'lurokaThemes.espresso' => 'Еспресо',
			'lurokaThemes.pearl' => 'Перла',
			'lurokaThemes.linen' => 'Лен',
			'lurokaThemes.sunrise' => 'Изгрев',
			'lurokaThemes.coastal' => 'Крайбрежна',
			'lurokaThemes.latte' => 'Лате',
			'lurokaThemes.sage' => 'Градински чай',
			'lurokaThemes.lavender' => 'Лавандула',
			'customPerformance.title' => 'Изпълнение и ефекти',
			'customPerformance.fireStickMode' => 'Режим на устройство с ниска мощност',
			'customPerformance.description' => 'Използвайте намалени ефекти, статични фонове, произведения на изкуството, ограничени до 720p, и 40 MiB кеш за изображения. Докато е активирано, това отменя визуалните ефекти; изключването му възстановява вашите предпочитания за визуални ефекти.',
			'customPerformance.detailsTitle' => 'Подробности за изпълнението',
			'customPerformance.details' => 'Активни ефекти, лимит на кеша на изображения и измервания на ефективността на сърфиране',
			'customPerformance.effectsTier' => 'Ниво на активни ефекти',
			'customPerformance.imageCache' => 'Ограничение за кеша на изображенията',
			'customPerformance.measurement' => 'Измерване на сърфиране',
			'customPerformance.measureInstructions' => 'Стартирайте 20-секундна проба, върнете се в началната страница и сърфирайте с дистанционното. Върнете се тук, за да видите резултатите. Повторете същите действия с включен и изключен режим, за да сравните. Това измерва работата на потребителския интерфейс на Flutter, а не производителността на видео декодера.',
			'customPerformance.startSample' => 'Стартирайте 20-секундна проба',
			'customPerformance.stopSample' => 'Завършете пробата сега',
			'customPerformance.sampling' => 'Вземане на проби — върнете се в началната страница и прегледайте. Резултатите ще се съхраняват тук.',
			'customPerformance.frames' => 'Извадка от рамки',
			'customPerformance.slowFrames' => 'Рамки над бюджета',
			'customPerformance.buildP95' => 'Време за изграждане на потребителския интерфейс (95-ти процентил)',
			'customPerformance.rasterP95' => 'Растерно време (95-ти персентил)',
			'customPerformance.frameBudget' => 'Бюджет на кадър',
			'customPerformance.processMemory' => 'Паметта на процеса на приложението в края на пробата',
			'customPerformance.noFrames' => 'Не бяха заснети изобразени кадри. Стартирайте друга проба и прегледайте приложението.',
			'homeLayout.upcomingRestoreHint' => 'Можете да върнете сериала от настройките за персонализиране на началния екран.',
			'homeLayout.hideUpcoming' => 'Скрий от предстоящите',
			'homeLayout.hiddenUpcoming' => 'Сериали, скрити от предстоящите епизоди',
			'homeLayout.noHiddenUpcoming' => 'Няма скрити сериали',
			'homeLayout.manageStudios' => 'Изберете и поръчайте студия',
			'homeLayout.manageStudiosDescription' => 'Изберете кои студиа да се показват в този профил и подредете техния ред.',
			'homeLayout.studioUnavailable' => 'Само студия, намерени в избраните от вас библиотеки, се показват на началната страница.',
			'homeLayout.showAllStudios' => 'Покажи всички студия',
			'homeLayout.hideAllStudios' => 'Скриване на всички студия',
			'homeLayout.reorderStudio' => 'Променете реда на студиото',
			'homeLayout.tvSpotlightStyle' => 'Стил на акцента',
			'homeLayout.immersiveCinema' => 'Завладяващо кино',
			'homeLayout.livingSpotlight' => 'Жив акцент',
			'homeLayout.landscapeCards' => 'Хоризонтални',
			'homeLayout.posterCards' => 'Плакати',
			'homeLayout.episodeThumbnails' => 'Изображения от епизоди в Продължете да гледате',
			'homeLayout.episodeThumbnailsDescription' => 'Показвайте изображения на епизоди вместо плакати на сериали или сезони в Продължаване на гледането и Следващо.',
			'homeLayout.spotlightSource' => 'Източник на подбрано съдържание',
			'homeLayout.spotlightSourceDescription' => 'За вас използва активността на гледане на този профил на това устройство, заедно с любими и заглавия на библиотека.',
			'homeLayout.spotlightForYou' => 'За теб',
			'homeLayout.spotlightForYouDescription' => 'Комбинация от това, което гледате, любими, нови допълнения и тенденции, използвайки активността на гледане на този профил на това устройство.',
			'homeLayout.spotlightTrending' => 'Тенденция',
			'homeLayout.spotlightTrendingDescription' => 'Популярни филми и предавания във вашите библиотеки.',
			'homeLayout.spotlightContinue' => 'Продължете да гледате',
			'homeLayout.spotlightContinueDescription' => 'Заглавия, които сте започнали, и епизоди, които можете да продължите.',
			'homeLayout.spotlightFavorites' => 'От вашите любими',
			'homeLayout.spotlightInspired' => 'Вдъхновен от вашето гледане',
			'homeLayout.spotlightNextUp' => 'Следва',
			'homeLayout.title' => 'Персонализиране на дома',
			'homeLayout.description' => 'Изберете реда на редовете и видимостта за този профил. Изберете ред, за да го преместите или скриете.',
			'homeLayout.rows' => 'Домашни редове',
			'homeLayout.progressLayout' => 'Продължете да гледате и напред',
			'homeLayout.progressCombined' => 'Комбинирани в един ред',
			'homeLayout.progressSeparate' => 'Отделни редове',
			'homeLayout.progressDescription' => 'Отделете Next Up, когато се поддържа от сървъра. Други сървъри остават комбинирани.',
			'homeLayout.visible' => 'Видими',
			'homeLayout.hidden' => 'Скрити',
			'homeLayout.showRow' => 'Покажи ред',
			'homeLayout.hideRow' => 'Скриване на ред',
			'homeLayout.moveUp' => 'Придвижете се нагоре',
			'homeLayout.moveRow' => 'Преместване на ред',
			'homeLayout.moveToTop' => 'Премести най-отгоре',
			'homeLayout.moveToBottom' => 'Премести най-отдолу',
			'homeLayout.undo' => 'Отмяна',
			'homeLayout.serverArt' => 'Предпочитай изображенията от сървъра',
			'homeLayout.minimal' => 'Минимален',
			'homeLayout.addRow' => 'Добави ред',
			'homeLayout.cardStyle' => 'Стил на картите',
			'homeLayout.rowSearch' => 'Намери ред',
			'homeLayout.progressHelp' => 'Продължете недовършените филми и епизоди или започнете следващия епизод от сериал. Покажете ги заедно или в два отделни реда.',
			'homeLayout.windowDays' => ({required Object count}) => '${count} дни',
			'homeLayout.moveDown' => 'Придвижете се надолу',
			'homeLayout.pinnedCollections' => 'Закачени колекции',
			'homeLayout.pinInstructions' => 'Отворете менюто на колекция и изберете Pin към дома. Изберете фиксирана колекция тук, за да премахнете нейния пряк път.',
			'homeLayout.pinCollection' => 'Pin към дома',
			'homeLayout.unpinCollection' => 'Откачване от дома',
			'homeLayout.reset' => 'Възстановете редовете по подразбиране',
			'homeLayout.resetDescription' => 'Възстановяване на оригиналния ред на редовете и показване на всички редове за този профил? Вашите фиксирани колекции ще бъдат запазени.',
			'homeLayout.saveFailed' => 'Оформлението на дома ви не можа да бъде запазено. Моля, опитайте отново.',
			'homeLayout.emptyHint' => 'Редовете може да са скрити. Отворете Personalize Начало, за да ги покажете отново.',
			'homeLayout.upcomingEpisodes' => 'Предстоящи епизоди',
			'homeLayout.upcomingFavorites' => 'Любими',
			_ => null,
		} ?? switch (path) {
			'homeLayout.upcomingWatched' => 'Гледани преди',
			'homeLayout.upcomingBoth' => 'Любими и гледани преди',
			'homeLayout.upcomingWatchedFavorites' => 'Любими с напредък в гледането',
			'homeLayout.upcomingAll' => 'Всички сериали',
			'homeLayout.upcomingOff' => 'Изключено',
			'homeLayout.airDate' => ({required Object date}) => 'Дата на излъчване: ${date}',
			'homeLayout.upcomingHint' => 'Предстоящите дати се проверяват във фонов режим само когато този ред е включен. Резултатите са ограничени и може още да не са налични на сървъра.',
			'screenTime.title' => 'Време на екрана',
			'screenTime.description' => 'Вижте времето, прекарано в гледане на видео в този профил',
			'screenTime.today' => 'Днес',
			'screenTime.thisWeek' => 'Тази седмица',
			'screenTime.thisMonth' => 'Този месец',
			'screenTime.lessThanMinute' => '< 1 мин',
			'screenTime.minutes' => ({required Object count}) => '${count} мин',
			'screenTime.hours' => ({required Object count}) => '${count} ч',
			'screenTime.hoursMinutes' => ({required Object hours, required Object minutes}) => '${hours} ч ${minutes} мин',
			'activityStats.title' => 'Преглед на статистика',
			'activityStats.period' => 'Точка',
			'activityStats.last7Days' => '7 дни',
			'activityStats.last30Days' => '30 дни',
			'activityStats.last90Days' => '90 дни',
			'activityStats.thisYear' => 'година',
			'activityStats.allTime' => 'Всички',
			'activityStats.heroAllTime' => 'През цялото време',
			'activityStats.heroDailyAverage' => 'Средна дневна стойност',
			'activityStats.consistency' => 'Последователност',
			'activityStats.currentStreak' => 'Текуща серия',
			'activityStats.dayCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n, one: '${n} ден', other: '${n} дни', ), 
			'activityStats.longestStreak' => 'Най-дългата серия',
			'activityStats.bestDay' => 'Най-добър ден',
			'activityStats.bestWeek' => 'Най-добрата седмица',
			'activityStats.trendTitle' => 'Време за гледане',
			'activityStats.trendToday' => 'Днес',
			'activityStats.gapDetail' => ({required Object stat, required Object range}) => '${stat} на ${range}',
			'activityStats.patternsTitle' => 'Вашите модели',
			'activityStats.mostlyKind' => ({required Object kind}) => 'Предимно ${kind}',
			'activityStats.weekdayTitle' => 'По делничен ден',
			'activityStats.hoursTitle' => 'По време на деня',
			'activityStats.amLabel' => 'сутринта',
			'activityStats.pmLabel' => 'PM',
			'activityStats.kindsTitle' => 'По категория',
			'activityStats.kindMovie' => 'Филми',
			'activityStats.kindTv' => 'телевизор',
			'activityStats.kindLiveTv' => 'Телевизия на живо',
			'activityStats.kindMusic' => 'Музика',
			'activityStats.kindOther' => 'други',
			'activityStats.topTitlesTitle' => 'Най-гледан',
			'activityStats.sessionsTitle' => 'Последни сесии',
			'activityStats.recentViewingTitle' => 'Скорошно гледане',
			'activityStats.recentViewingHint' => 'Общо гледано време в избрания период. Датите показват последното гледане.',
			'activityStats.showMore' => 'Покажи повече',
			'activityStats.sessionNoTitle' => 'Неидентифицирано възпроизвеждане',
			'activityStats.emptyTitle' => 'Тук още няма нищо',
			'activityStats.emptyBody' => 'Гледайте нещо и вашата статистика ще се натрупа тук.',
			'activityStats.noDataInPeriod' => 'През този период не е записано възпроизвеждане.',
			'activityStats.patternsTab' => 'Навици',
			'activityStats.moviesFilter' => 'Филми',
			'activityStats.episodesFilter' => 'Епизоди',
			'activityStats.datesFilter' => 'Дати',
			'activityStats.titlesPlayed' => ({required Object count}) => 'Пуснати заглавия: ${count} · епизодите се броят отделно',
			'activityStats.previousPeriod' => 'Предишен период',
			'activityStats.lifetimeSummary' => ({required Object total, required Object average}) => 'Общо: ${total} · Средно на ден: ${average}',
			'activityStats.dailyAverage' => 'Средно на ден',
			'activityStats.allKinds' => 'Всички',
			'activityStats.titlesPlayedLabel' => 'Пуснати заглавия',
			'activityStats.ledgerScope' => 'Активността се взема от локалния журнал за възпроизвеждане на този профил в Luroka. Историята на сървъра и възпроизвеждането в други приложения не са включени.',
			'activityStats.chartScale' => ({required Object duration}) => 'Скала: 0 – ${duration}',
			'activityStats.gettingStarted' => 'Активността тепърва започва. Навиците за гледане ще се покажат след няколко активни дни.',
			'activityStats.history' => 'История',
			'activityStats.insufficientHistory' => 'Недостатъчно история',
			'activityStats.monthlyRecap' => 'Месечен преглед',
			'activityStats.noMatches' => 'Няма гледания, съответстващи на тези филтри.',
			'activityStats.activeDays' => 'Активни дни',
			'activityStats.measurementHint' => 'Времето отразява записаното възпроизвеждане, а не завършените заглавия.',
			'activityStats.historyError' => 'Историята не можа да бъде заредена. Опитайте отново.',
			'activityStats.watchedPeriod' => 'Гледано през периода',
			'activityStats.monthWatched' => ({required Object duration}) => 'Гледано този месец: ${duration}',
			'activityStats.drillDown' => 'Преглед на активността за тези дати',
			'activityStats.searchHistory' => 'Търсене в историята на гледане',
			'activityStats.clearDates' => 'Изчистване на датите',
			'activityStats.playedHint' => 'Епизодите се броят отделно. Времето на възпроизвеждане не показва дали заглавието е завършено.',
			'activityStats.allHistory' => 'Преглед на цялата история',
			'activityStats.overview' => 'Общ преглед',
			'search.bestMatch' => 'Най-добро съвпадение',
			'search.voice' => 'Гласово търсене',
			'search.hint' => 'Търсене на филми, сериали, музика...',
			'search.tryDifferentTerm' => 'Опитайте с различна дума за търсене',
			'search.searchYourMedia' => 'Търсете в медийното си съдържание',
			'search.enterTitleActorOrKeyword' => 'Въведете заглавие, актьор или ключова дума',
			'search.people' => 'хора',
			'search.recentSearches' => 'Последни търсения',
			'search.clearHistory' => 'Изчистване на историята',
			'hotkeys.setShortcutFor' => ({required Object actionName}) => 'Задай клавишна комбинация за ${actionName}',
			'hotkeys.clearShortcut' => 'Изчисти клавишната комбинация',
			'hotkeys.noShortcutSet' => 'Няма зададена клавишна комбинация',
			'hotkeys.currentShortcut' => 'Текуща комбинация:',
			'hotkeys.pressToRecord' => 'Избери, за да запишеш клавишна комбинация',
			'hotkeys.recordingShortcut' => 'Натисни клавишната комбинация сега',
			'hotkeys.actions.playPause' => 'Пускане/пауза',
			'hotkeys.actions.volumeUp' => 'Увеличи звука',
			'hotkeys.actions.volumeDown' => 'Намали звука',
			'hotkeys.actions.seekForward' => ({required Object seconds}) => 'Превърти напред (${seconds} сек.)',
			'hotkeys.actions.seekBackward' => ({required Object seconds}) => 'Превърти назад (${seconds} сек.)',
			'hotkeys.actions.fullscreenToggle' => 'Превключи цял екран',
			'hotkeys.actions.muteToggle' => 'Превключи заглушаване',
			'hotkeys.actions.subtitleToggle' => 'Превключи субтитри',
			'hotkeys.actions.audioTrackNext' => 'Следваща аудиопътечка',
			'hotkeys.actions.subtitleTrackNext' => 'Следваща пътечка със субтитри',
			'hotkeys.actions.chapterNext' => 'Следваща глава',
			'hotkeys.actions.chapterPrevious' => 'Предишна глава',
			'hotkeys.actions.episodeNext' => 'Следващ епизод',
			'hotkeys.actions.episodePrevious' => 'Предишен епизод',
			'hotkeys.actions.speedIncrease' => 'Увеличи скоростта',
			'hotkeys.actions.speedDecrease' => 'Намали скоростта',
			'hotkeys.actions.speedReset' => 'Нулирай скоростта',
			'hotkeys.actions.zoomIn' => 'Увеличи мащаба',
			'hotkeys.actions.zoomOut' => 'Намали мащаба',
			'hotkeys.actions.zoomReset' => 'Нулирай мащаба',
			'hotkeys.actions.subSeekNext' => 'Отиди до следващ субтитър',
			'hotkeys.actions.subSeekPrev' => 'Отиди до предишен субтитър',
			'hotkeys.actions.shaderToggle' => 'Превключи шейдъри',
			'hotkeys.actions.skipMarker' => 'Прескочи интро/финални надписи',
			'hotkeys.actions.screenshot' => 'Направи екранна снимка',
			'fileInfo.title' => 'Информация за файла',
			'fileInfo.overview' => 'Общ преглед',
			'fileInfo.video' => 'Видео',
			'fileInfo.audio' => 'Аудио',
			'fileInfo.subtitles' => 'Субтитри',
			'fileInfo.images' => 'Вградени изображения',
			'fileInfo.dataStreams' => 'Потоци от данни',
			'fileInfo.lyrics' => 'Текстове на песни',
			'fileInfo.file' => 'Файл',
			'fileInfo.attachments' => 'Прикачени файлове',
			'fileInfo.delivery' => 'Доставка',
			'fileInfo.versionCounter' => ({required Object index, required Object count}) => 'Версия ${index} от ${count}',
			'fileInfo.fileCounter' => ({required Object index, required Object count}) => 'Файл ${index} от ${count}',
			'fileInfo.noStreams' => 'Сървърът не е отчел потоци за този файл.',
			'fileInfo.copyPath' => 'Копирай пътя',
			'fileInfo.pathCopied' => 'Пътят на файла е копиран',
			'fileInfo.codec' => 'Кодек',
			'fileInfo.codecTag' => 'Етикет на кодека',
			'fileInfo.resolution' => 'Резолюция',
			'fileInfo.codedResolution' => 'Кодирана разделителна способност',
			'fileInfo.bitrate' => 'Битрейт',
			'fileInfo.frameRate' => 'Кадрова честота',
			'fileInfo.rotation' => 'Завъртане',
			'fileInfo.comment' => 'Коментар',
			'fileInfo.audioDescription' => 'Аудио описание',
			'fileInfo.headerCompression' => 'Компресия на заглавката',
			'fileInfo.sidecarFile' => 'Сайдкар файл',
			'fileInfo.transportTimestamp' => 'Времева отметка на транспорта',
			'fileInfo.displayOffset' => 'Отместване при показване',
			'fileInfo.previewFailureCode' => 'Код на грешка при прегледа',
			'fileInfo.previewRetries' => 'Опити при прегледа',
			'fileInfo.aspectRatio' => 'Съотношение на страните',
			'fileInfo.pixelAspectRatio' => 'Съотношение на пиксела',
			'fileInfo.profile' => 'Профил',
			'fileInfo.level' => 'Ниво',
			'fileInfo.bitDepth' => 'Битова дълбочина',
			'fileInfo.pixelFormat' => 'Формат на пикселите',
			'fileInfo.colorSpace' => 'Цветово пространство',
			'fileInfo.colorRange' => 'Цветови диапазон',
			'fileInfo.colorPrimaries' => 'Основни цветове',
			'fileInfo.colorTransfer' => 'Цветов трансфер',
			'fileInfo.chromaSubsampling' => 'Цветова субдискретизация',
			'fileInfo.chromaLocation' => 'Позиция на хрома',
			'fileInfo.scanType' => 'Тип на сканиране',
			'fileInfo.interlaced' => 'С преплетени редове',
			'fileInfo.anamorphic' => 'Анаморфен',
			'fileInfo.referenceFrames' => 'Референтни кадри',
			'fileInfo.dynamicRange' => 'Динамичен обхват',
			'fileInfo.dolbyVision' => 'Dolby Vision',
			'fileInfo.dolbyVisionLevel' => 'Ниво на Dolby Vision',
			'fileInfo.dolbyVisionVersion' => 'Версия на Dolby Vision',
			'fileInfo.dolbyVisionLayers' => 'Слоеве на Dolby Vision',
			'fileInfo.baseLayerCompatibility' => 'Съвместимост на базовия слой',
			'fileInfo.avcBitstream' => 'AVC битов поток',
			'fileInfo.nalLengthSize' => 'Размер на дължината на NAL',
			'fileInfo.scalingMatrix' => 'Персонализирана матрица за мащабиране',
			'fileInfo.streamIdentifier' => 'Идентификатор на потока',
			'fileInfo.streamIndex' => 'Индекс на потока',
			'fileInfo.streamId' => 'ID на потока',
			'fileInfo.language' => 'Език',
			'fileInfo.languageCode' => 'Код на езика',
			'fileInfo.streamTitle' => 'Заглавие на пистата',
			'fileInfo.channels' => 'Канали',
			'fileInfo.sampleRate' => 'Честота на дискретизация',
			'fileInfo.spatialAudio' => 'Пространствено аудио',
			'fileInfo.textBased' => 'Текстов',
			'fileInfo.subtitleFormat' => 'Сайдкар формат',
			'fileInfo.provider' => 'Доставчик',
			'fileInfo.matchScore' => 'Степен на съвпадение',
			'fileInfo.externalDelivery' => 'Може да се предоставя отделно',
			'fileInfo.sidecarPath' => 'Път на сайдкар файла',
			'fileInfo.sourceStream' => 'Копирано от',
			'fileInfo.temporary' => 'Временен',
			'fileInfo.timeBase' => 'Времева база',
			'fileInfo.overallBitrate' => 'Общ битрейт',
			'fileInfo.path' => 'Път',
			'fileInfo.fileName' => 'Име на файла',
			'fileInfo.size' => 'Размер',
			'fileInfo.totalSize' => 'Общ размер',
			'fileInfo.container' => 'Контейнер',
			'fileInfo.duration' => 'Продължителност',
			'fileInfo.previewThumbnails' => 'Миниатюри за преглед',
			'fileInfo.previewIndex' => 'Индекс на прегледа',
			'fileInfo.packetLength' => 'Дължина на пакета',
			'fileInfo.filePresent' => 'Файлът е наличен',
			'fileInfo.fileReadable' => 'Четим от сървъра',
			'fileInfo.streamPath' => 'Път на потока',
			'fileInfo.optimizedForStreaming' => 'Оптимизирано за стрийминг',
			'fileInfo.has64bitOffsets' => '64-битови отмествания',
			'fileInfo.protocol' => 'Протокол',
			'fileInfo.mediaType' => 'Тип медия',
			'fileInfo.sourceKind' => 'Вид източник',
			'fileInfo.optimizedVersion' => 'Оптимизирана версия',
			'fileInfo.optimizationTarget' => 'Цел на оптимизацията',
			'fileInfo.deletedAt' => 'Изтрит',
			'fileInfo.remoteSource' => 'Отдалечен източник',
			'fileInfo.infiniteStream' => 'Безкраен поток',
			'fileInfo.directPlay' => 'Директно възпроизвеждане',
			'fileInfo.directStream' => 'Директен поток',
			'fileInfo.transcoding' => 'Транскодиране',
			'fileInfo.etag' => 'ETag',
			'fileInfo.versionId' => 'ID на версията',
			'fileInfo.fileId' => 'ID на файла',
			'fileInfo.defaultAudioTrack' => 'Звукова пътека по подразбиране',
			'fileInfo.defaultSubtitleTrack' => 'Субтитри по подразбиране',
			'fileInfo.subtitlesOff' => 'Изкл.',
			'fileInfo.flagDefault' => 'По подразбиране',
			'fileInfo.flagForced' => 'Принудителни',
			'fileInfo.flagSelected' => 'Избран',
			'fileInfo.flagExternal' => 'Външен',
			'fileInfo.flagHearingImpaired' => 'За хора с увреден слух',
			'fileInfo.flagDub' => 'Дублаж',
			'fileInfo.flagOriginal' => 'Оригинал',
			'fileInfo.channelsMono' => 'Моно',
			'fileInfo.dolbyVisionProfile' => ({required Object profile}) => 'Профил ${profile}',
			'mediaMenu.markAsWatched' => 'Маркирай като гледано',
			'mediaMenu.markAsUnwatched' => 'Маркирай като негледано',
			'mediaMenu.clearProgress' => 'Ясен напредък',
			'mediaMenu.removeFromContinueWatching' => 'Премахни от продължаване на гледането',
			'mediaMenu.viewDetails' => 'Виж подробности',
			'mediaMenu.goToSeries' => 'Към сериала',
			'mediaMenu.shufflePlay' => 'Разбъркано възпроизвеждане',
			'mediaMenu.shuffleNotAvailableOffline' => 'Разбърканото възпроизвеждане не е налично офлайн',
			'mediaMenu.fileInfo' => 'Информация за файла',
			'mediaMenu.deleteEpisodeFromServer' => 'Изтрий епизода от сървъра',
			'mediaMenu.deleteSeasonFromServer' => 'Изтрий сезона от сървъра',
			'mediaMenu.deleteShowFromServer' => 'Изтрий сериала от сървъра',
			'mediaMenu.deleteMovieFromServer' => 'Изтрий филма от сървъра',
			'mediaMenu.deleteEpisodeTitle' => 'Да изтрия ли този епизод?',
			'mediaMenu.deleteSeasonTitle' => 'Да изтрия ли този сезон?',
			'mediaMenu.deleteShowTitle' => 'Да изтрия ли този сериал?',
			'mediaMenu.deleteMovieTitle' => 'Да изтрия ли този филм?',
			'mediaMenu.deleteEpisodeConfirm' => 'Изтрий епизода',
			'mediaMenu.deleteSeasonConfirm' => 'Изтрий сезона',
			'mediaMenu.deleteShowConfirm' => 'Изтрий сериала',
			'mediaMenu.deleteMovieConfirm' => 'Изтрий филма',
			'mediaMenu.deleteAnyway' => 'Изтрий въпреки това',
			'mediaMenu.confirmDeleteTarget' => ({required Object title}) => 'Завинаги да изтрия ли ${title} от сървъра ви?',
			'mediaMenu.deleteMultipleWarning' => 'Това включва всички епизоди и техните файлове.',
			'mediaMenu.deleteEpisodeCountWarning' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n, one: 'Това изтрива целия ${n} епизод в него, както и файла му.', other: 'Това изтрива всичките ${n} епизода в него, както и техните файлове.', ), 
			'mediaMenu.deleteMultiPartWarning' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n, one: 'Този елемент се съхранява като ${n} файл, който ще бъде изтрит.', other: 'Този елемент се съхранява в ${n} файла и всички те ще бъдат изтрити.', ), 
			'mediaMenu.deleteSharedFileHeading' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n, one: '${n} друг епизод се съхранява в същия файл и също ще бъде изтрит:', other: '${n} други епизода се съхраняват в същия файл и също ще бъдат изтрити:', ), 
			'mediaMenu.deleteScopeUnverifiedProbeFailed' => 'Luroka не успя да провери кои файлове ще бъдат премахнати, така че може да изтрие повече от посочения по-горе елемент. Откажете и опитайте отново, или изтрийте въпреки това.',
			'mediaMenu.deleteScopeUnverifiedNoFileInfo' => 'Сървърът ви не предостави данни за файловете на този елемент, така че Luroka не може да провери кои файлове ще бъдат премахнати. Може да изтрие повече от посочения по-горе елемент.',
			'mediaMenu.mediaDeletedSuccessfully' => 'Елементът е изтрит успешно',
			'mediaMenu.mediaFailedToDelete' => 'Неуспешно изтриване на елемента',
			'mediaMenu.rate' => 'Оцени',
			'mediaMenu.playFromBeginning' => 'Пусни от началото',
			'mediaMenu.playVersion' => 'Пусни версия...',
			'mediaMenu.removeFromNextUp' => 'Премахване от следващите',
			'rateSheet.title' => 'Оцени',
			'rateSheet.server' => 'Сървър',
			'rateSheet.favorite' => 'Добави в любими',
			'rateSheet.favorited' => 'Добавено в любими',
			'rateSheet.saved' => 'Запазено',
			'rateSheet.notAvailable' => 'Няма намерено съвпадение',
			'rateSheet.noConnectedServices' => 'Свържи услуга от настройките, за да оценяваш и в нея.',
			'rateSheet.addFavorite' => 'Добавяне в любими',
			'rateSheet.removeFavorite' => 'Премахване от любими',
			'accessibility.mediaCardMovie' => ({required Object title}) => '${title}, филм',
			'accessibility.mediaCardShow' => ({required Object title}) => '${title}, ТВ сериал',
			'accessibility.mediaCardEpisode' => ({required Object title, required Object episodeInfo}) => '${title}, ${episodeInfo}',
			'accessibility.mediaCardSeason' => ({required Object title, required Object seasonInfo}) => '${title}, ${seasonInfo}',
			'accessibility.mediaCardWatched' => 'гледано',
			'accessibility.mediaCardPartiallyWatched' => ({required Object percent}) => '${percent} процента изгледано',
			'accessibility.mediaCardUnwatched' => 'негледано',
			'accessibility.tapToPlay' => 'Докосни за възпроизвеждане',
			'accessibility.decrease' => 'Намали',
			'accessibility.increase' => 'Увеличи',
			'accessibility.decreaseValue' => ({required Object label}) => 'Намали ${label}',
			'accessibility.increaseValue' => ({required Object label}) => 'Увеличи ${label}',
			'accessibility.hue' => 'Нюанс',
			'accessibility.saturation' => 'Наситеност',
			'accessibility.brightness' => 'Яркост',
			'accessibility.hexColor' => 'Шестнадесетичен цвят',
			'accessibility.expandText' => 'Разгъни текста',
			'accessibility.collapseText' => 'Свий текста',
			'accessibility.alphabetNavigation' => 'Навигация по азбуката',
			'accessibility.alphabetScrollHint' => 'Плъзни нагоре или надолу, за да преминеш към друга буква',
			'accessibility.rowColumnPosition' => ({required Object row, required Object rowCount, required Object column, required Object columnCount}) => 'Ред ${row} от ${rowCount}, колона ${column} от ${columnCount}',
			'accessibility.rowPosition' => ({required Object row, required Object rowCount}) => 'Ред ${row} от ${rowCount}',
			'accessibility.autoScrollPlay' => 'Пусни автоматичното превъртане',
			'accessibility.autoScrollPause' => 'Пауза на автоматичното превъртане',
			'accessibility.hueShort' => 'H',
			'accessibility.saturationShort' => 'S',
			'accessibility.valueShort' => 'V',
			'tooltips.shufflePlay' => 'Разбъркано възпроизвеждане',
			'tooltips.playTrailer' => 'Пусни трейлър',
			'tooltips.markAsWatched' => 'Маркирай като гледано',
			'tooltips.markAsUnwatched' => 'Маркирай като негледано',
			'audioTracks.track' => ({required Object n}) => 'Аудиопътечка ${n}',
			'videoControls.audioLabel' => 'Аудио',
			'videoControls.subtitlesLabel' => 'Субтитри',
			'videoControls.addTime' => ({required Object amount, required Object unit}) => '+${amount}${unit}',
			'videoControls.letterbox' => 'Черни ленти',
			'videoControls.fillScreen' => 'Запълни екрана',
			'videoControls.stretch' => 'Разтегни',
			'videoControls.lockRotation' => 'Заключи завъртането',
			'videoControls.unlockRotation' => 'Отключи завъртането',
			'videoControls.timerActive' => 'Таймерът е активен',
			'videoControls.playbackWillPauseIn' => ({required Object duration}) => 'Възпроизвеждането ще спре след ${duration}',
			'videoControls.sleepTimerEndOfVideo' => 'Край на текущото видео',
			'videoControls.sleepTimerStopAtHeader' => 'Спиране при',
			'videoControls.sleepTimerDurationHeader' => 'Таймер',
			'videoControls.playbackWillPauseAtEnd' => 'Възпроизвеждането ще спре в края на това видео',
			'videoControls.stillWatching' => 'Още ли гледате?',
			'videoControls.pausingIn' => ({required Object seconds}) => 'Пауза след ${seconds} сек.',
			'videoControls.continueWatching' => 'Продължи',
			'videoControls.autoPlayNext' => 'Автоматично пусни следващото',
			'videoControls.playNext' => 'Пусни следващото',
			'videoControls.playButton' => 'Пусни',
			'videoControls.pauseButton' => 'Пауза',
			'videoControls.playbackPaused' => 'На пауза',
			'videoControls.playbackResumed' => 'Възпроизвежда се',
			'videoControls.loadingVideo' => 'Зареждане на видеото',
			'videoControls.showPlaybackControls' => 'Покажи контролите за възпроизвеждане',
			'videoControls.hidePlaybackControls' => 'Скрий контролите за възпроизвеждане',
			'videoControls.seekBackwardButton' => ({required Object seconds}) => 'Превърти назад ${seconds} секунди',
			'videoControls.seekForwardButton' => ({required Object seconds}) => 'Превърти напред ${seconds} секунди',
			'videoControls.previousButton' => 'Предишен епизод',
			'videoControls.nextButton' => 'Следващ епизод',
			'videoControls.previousChapterButton' => 'Предишна глава',
			'videoControls.nextChapterButton' => 'Следваща глава',
			'videoControls.muteButton' => 'Заглуши',
			'videoControls.unmuteButton' => 'Включи звука',
			'videoControls.settingsButton' => 'Настройки на възпроизвеждането',
			'videoControls.infoButton' => 'Информация',
			'videoControls.tracksButton' => 'Аудио и субтитри',
			'videoControls.chaptersButton' => 'Глави',
			'videoControls.versionQualityButton' => 'Версия и качество',
			'videoControls.versionColumnHeader' => 'Версия',
			'videoControls.qualityColumnHeader' => 'Качество',
			'videoControls.qualityOriginal' => 'Оригинал',
			'videoControls.qualityPresetLabel' => ({required Object resolution, required Object bitrate}) => '${resolution}p ${bitrate} Mbps',
			'videoControls.qualityBitrateLabel' => ({required Object bitrate}) => '${bitrate} Мбит/с',
			'videoControls.subtitleOptions' => 'Опции за субтитри',
			'videoControls.transcodeUnavailableFallback' => 'Транскодирането не е налично — пуска се оригиналното качество',
			'videoControls.subtitleUnavailableFallback' => 'Избраните субтитри не можаха да се заредят — възпроизвеждането продължава без субтитри',
			'videoControls.pipButton' => 'Режим картина в картината',
			'videoControls.aspectRatioButton' => 'Съотношение на страните',
			'videoControls.ambientLighting' => 'Амбиентно осветление',
			'videoControls.fullscreenButton' => 'Влез на цял екран',
			'videoControls.exitFullscreenButton' => 'Излез от цял екран',
			'videoControls.alwaysOnTopButton' => 'Винаги отгоре',
			'videoControls.rotationLockButton' => 'Заключване на завъртането',
			'videoControls.lockScreen' => 'Заключи екрана',
			'videoControls.screenLockButton' => 'Заключване на екрана',
			'videoControls.longPressToUnlock' => 'Задръж продължително за отключване',
			'videoControls.timelineSlider' => 'Видео времева линия',
			'videoControls.volumeSlider' => 'Ниво на звука',
			'videoControls.endsAt' => ({required Object time}) => 'Свършва в ${time}',
			'videoControls.pipActive' => 'Възпроизвеждане в режим картина в картината',
			'videoControls.pipFailed' => 'Режимът картина в картината не успя да стартира',
			'videoControls.screenshotSaved' => 'Екранната снимка е запазена',
			'videoControls.screenshotFailed' => 'Не можах да направя екранна снимка',
			'videoControls.zoomPercent' => ({required Object percent}) => 'Мащаб ${percent}%',
			'videoControls.volumePercent' => ({required Object percent}) => 'Звук ${percent}%',
			'videoControls.pipErrors.androidVersion' => 'Изисква Android 8.0 или по-нова версия',
			'videoControls.pipErrors.iosVersion' => 'Изисква iOS 15.0 или по-нова версия',
			'videoControls.pipErrors.permissionDisabled' => 'Режимът картина в картината е изключен. Включете го от системните настройки.',
			'videoControls.pipErrors.notSupported' => 'Устройството не поддържа режим картина в картината',
			'videoControls.pipErrors.voSwitchFailed' => 'Неуспешна смяна на видео изхода за режим картина в картината',
			'videoControls.pipErrors.failed' => 'Режимът картина в картината не успя да стартира',
			'videoControls.pipErrors.prepareFailed' => 'Режимът картина в картината не можа да бъде подготвен',
			'videoControls.pipErrors.unknown' => ({required Object error}) => 'Възникна грешка: ${error}',
			'videoControls.chapters' => 'Глави',
			'videoControls.noChaptersAvailable' => 'Няма налични глави',
			'videoControls.queue' => 'Опашка',
			'videoControls.noQueueItems' => 'Няма елементи в опашката',
			'videoControls.noAudioDevicesAvailable' => 'Няма налични аудио устройства',
			'videoControls.searchSubtitles' => 'Търсене на субтитри',
			'videoControls.language' => 'Език',
			'videoControls.noSubtitlesFound' => 'Не са намерени субтитри',
			'videoControls.subtitleDownloaded' => 'Субтитърът е изтеглен',
			'videoControls.subtitleDownloadedNotApplied' => 'Субтитрите са изтеглени, но не можаха да бъдат избрани',
			'videoControls.subtitleDownloadFailed' => 'Неуспешно изтегляне на субтитър',
			'videoControls.searchLanguages' => 'Търсене на езици...',
			'videoControls.skipIntro' => 'Пропусни интрото',
			'videoControls.skipCredits' => 'Пропусни надписите',
			'videoControls.nextEpisode' => 'Следващ епизод',
			'videoControls.subtitleTrack' => ({required Object n}) => 'Пътечка ${n}',
			'videoControls.subtitleFile' => ({required Object name}) => 'Субтитри ${name}',
			'videoControls.forcedTrack' => ({required Object label}) => '${label} (Принудителни)',
			'videoControls.osdSubtitlesOff' => 'Субтитри: изкл.',
			'videoControls.osdSubtitles' => ({required Object track}) => 'Субтитри: ${track}',
			'videoControls.osdAudio' => ({required Object track}) => 'Аудио: ${track}',
			'messages.markedAsWatched' => 'Маркирано като гледано',
			'messages.markedAsUnwatched' => 'Маркирано като негледано',
			'messages.markedAsWatchedOffline' => 'Маркирано като гледано (ще се синхронизира, когато сте онлайн)',
			'messages.markedAsUnwatchedOffline' => 'Маркирано като негледано (ще се синхронизира, когато сте онлайн)',
			'messages.autoRemovedWatchedDownload' => ({required Object title}) => 'Автоматично премахнато: ${title}',
			'messages.autoRemovedWatchedDownloads' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n, one: 'Автоматично премахнато ${n} гледано изтегляне', other: 'Автоматично премахнати ${n} гледани изтегляния', ), 
			'messages.removedFromContinueWatching' => 'Премахнато от продължаване на гледането',
			'messages.errorLoading' => ({required Object error}) => 'Грешка: ${error}',
			'messages.searchPartialResults' => 'Някои медийни сървъри не можаха да бъдат претърсени. Показват се наличните резултати.',
			'messages.streamInterrupted' => 'Потокът прекъсна. Натиснете „Пусни“ или превъртете, за да опитате отново.',
			'messages.liveStreamInterrupted' => 'Потокът на живо прекъсна. Натиснете „Пусни“, за да опитате отново.',
			'messages.fileInfoNotAvailable' => 'Информацията за файла не е налична',
			'messages.playbackAuthenticationRequired' => 'Влезте отново в медийния сървър, за да възпроизведете този елемент.',
			'messages.playbackServerUnavailable' => 'Медийният сървър не е достъпен. Опитайте отново по-късно.',
			'messages.playbackDataInvalid' => 'Сървърът върна невалидна информация за възпроизвеждането.',
			'messages.playbackCancelled' => 'Възпроизвеждането беше отменено.',
			'messages.playbackFailed' => 'Възпроизвеждането не можа да бъде стартирано.',
			'messages.playbackFailedDetail' => ({required Object error}) => 'Възпроизвеждането не можа да бъде стартирано: ${error}',
			'messages.audioOutputFailed' => 'Аудио изходът спря да отговаря. Проверете аудио връзката на телевизора или приемника; ако и други приложения нямат звук, рестартирайте устройството.',
			'messages.mediaUnavailable' => 'Това съдържание вече не е налично.',
			'messages.errorLoadingFileInfo' => ({required Object error}) => 'Грешка при зареждане на информация за файла: ${error}',
			'messages.errorLoadingSeries' => 'Грешка при зареждане на сериала',
			'messages.musicNotSupported' => 'Възпроизвеждането на музика все още не се поддържа',
			'messages.noDescriptionAvailable' => 'Няма налично описание',
			'messages.noProfilesAvailable' => 'Няма налични профили',
			'messages.contactAdminForProfiles' => 'Свържете се с администратора на сървъра, за да добави профили',
			'messages.unableToDetermineLibrarySection' => 'Не може да се определи секцията на библиотеката за този елемент',
			'messages.logsCleared' => 'Логовете са изчистени',
			'messages.logsCopied' => 'Логовете са копирани в клипборда',
			'messages.noLogsAvailable' => 'Няма налични логове',
			'messages.libraryScanning' => ({required Object title}) => 'Сканиране на "${title}"...',
			'messages.libraryScanStarted' => ({required Object title}) => 'Сканирането на библиотеката е стартирано за "${title}"',
			'messages.libraryScanFailed' => ({required Object error}) => 'Неуспешно сканиране на библиотеката: ${error}',
			'messages.metadataRefreshing' => ({required Object title}) => 'Опресняване на метаданни за "${title}"...',
			'messages.metadataRefreshStarted' => ({required Object title}) => 'Опресняването на метаданни е стартирано за "${title}"',
			'messages.metadataRefreshFailed' => ({required Object error}) => 'Неуспешно опресняване на метаданни: ${error}',
			'messages.logoutConfirm' => 'Сигурни ли сте, че искате да излезете?',
			'messages.logoutDeviceConfirm' => 'Излезте от Luroka на това устройство? Всички профили, включително профили за деца, сървърни акаунти и изтеглени медии ще бъдат премахнати от това устройство. Можете да влезете отново по-късно.',
			'messages.noSeasonsFound' => 'Не са намерени сезони',
			'messages.seasonsLoadFailed' => 'Неуспешно зареждане на сезони',
			'messages.noEpisodesFound' => 'Не са намерени епизоди в първия сезон',
			'messages.noEpisodesFoundGeneral' => 'Не са намерени епизоди',
			'messages.episodesLoadFailed' => 'Неуспешно зареждане на епизоди',
			'messages.noResultsFound' => 'Няма намерени резултати',
			'messages.sleepTimerSet' => ({required Object label}) => 'Таймерът за заспиване е зададен за ${label}',
			'messages.noItemsAvailable' => 'Няма налични елементи',
			'messages.failedToCreatePlayQueueNoItems' => 'Неуспешно създаване на опашка за възпроизвеждане - няма елементи',
			'messages.failedPlayback' => ({required Object action, required Object error}) => 'Неуспешно ${action}: ${error}',
			'messages.switchingToCompatiblePlayer' => 'Превключване към съвместим плейър...',
			'messages.serverLimitTitle' => 'Възпроизвеждането е неуспешно',
			'messages.serverLimitBody' => 'Грешка на сървъра (HTTP 500). Вероятно лимит за пропускателна способност/транскодиране е отхвърлил тази сесия. Помолете собственика да го коригира.',
			'messages.mediaUnreadableTitle' => 'Файлът е недостъпен',
			'messages.mediaUnreadableBody' => 'Сървърът намери този елемент, но не можа да прочете файла му (HTTP 404). Файлът вероятно е бил преместен, изтрит или хранилището му е офлайн. Помолете собственика на сървъра да провери файла и да сканира отново библиотеката.',
			'messages.serverBusyTitle' => 'Потокът не е наличен',
			'messages.serverBusyBody' => 'Сървърът многократно отказа да предава този файл поточно (HTTP 503). Възможно е да се рестартира, да е зает или хранилището на файла да е офлайн. Опитайте отново след малко — ако проблемът продължи, помолете собственика на сървъра да провери сървъра и хранилището на файла.',
			'messages.playbackNotAllowedTitle' => 'Възпроизвеждането не е разрешено',
			'messages.playbackNotAllowedBody' => 'Сървърът отказа да предава този елемент поточно (HTTP 403). Възможно е профилът ви да няма разрешение да го възпроизвежда или сървърът да позволява възпроизвеждане само в локалната си мрежа.',
			'messages.logsUploaded' => 'Логовете са качени',
			'messages.logsUploadFailed' => 'Неуспешно качване на логовете',
			'messages.logId' => 'ID на лога',
			'messages.burnedSubtitlesUseMenu' => 'Субтитрите са вградени в този поток. Променете ги от менюто за субтитри.',
			'messages.noVideoUrl' => 'Няма наличен URL за видеото',
			'messages.playbackNoMediaSources' => 'Сървърът не върна медийни източници, годни за възпроизвеждане',
			'messages.playbackDataNotPrepared' => 'Възпроизвеждането беше стартирано, преди данните за него да са готови',
			'messages.streamSelectionUnavailable' => 'Изборът на потоци не е наличен за този източник',
			'messages.streamSelectionFailed' => 'Избраните потоци не можаха да бъдат приложени',
			'messages.trackSelectionNotRemembered' => 'Този избор на пътечка важи само за текущото възпроизвеждане.',
			'messages.serverUnavailableForProfile' => 'Няма наличен сървър за активния профил',
			'messages.logSupportReference' => 'Референтен номер за поддръжка',
			'messages.copyFullLogId' => 'Копиране на пълния идентификатор на журнала',
			'sourceLibraries.title' => 'Вашите сървъри и библиотеки',
			'sourceLibraries.description' => 'Изберете библиотеките, които Luroka използва за Начало, търсене, наличност на Открий и Studios. Редът на началния ред се персонализира отделно.',
			'sourceLibraries.partial' => 'Някои сървъри не можаха да бъдат проверени. Вашите запазени избори за тези библиотеки се запазват. Опреснете, за да опитате отново.',
			'sourceLibraries.loadFailed' => 'Вашите библиотеки не можаха да бъдат заредени. Проверете връзката и опитайте отново.',
			'sourceLibraries.notSelected' => 'Не е налично в избраните от вас библиотеки.',
			'sourceLibraries.checkOthers' => 'Проверете други свързани източници',
			'sourceLibraries.otherSources' => 'Налично на други свързани източници',
			'sourceLibraries.playOnce' => 'Играйте веднъж',
			'sourceLibraries.includeLibrary' => 'Включете тази библиотека',
			'sourceLibraries.noOthers' => 'Няма намерени копия на други свързани източници.',
			'sourceLibraries.chooseOne' => 'Изберете поне една библиотека, за да продължите.',
			'subtitlingStyling.text' => 'Текст',
			'subtitlingStyling.border' => 'Контур',
			'subtitlingStyling.background' => 'Фон',
			'subtitlingStyling.fontSize' => 'Размер на шрифта',
			'subtitlingStyling.textColor' => 'Цвят на текста',
			'subtitlingStyling.borderSize' => 'Дебелина на контура',
			'subtitlingStyling.borderColor' => 'Цвят на контура',
			'subtitlingStyling.backgroundOpacity' => 'Непрозрачност на фона',
			'subtitlingStyling.backgroundColor' => 'Цвят на фона',
			'subtitlingStyling.position' => 'Позиция',
			'subtitlingStyling.assOverride' => 'Промяна на ASS стиловете',
			'subtitlingStyling.overrideScale' => 'Мащабиране',
			'subtitlingStyling.overrideForce' => 'Принудително',
			'subtitlingStyling.overrideStrip' => 'Премахване на стиловете',
			'subtitlingStyling.positionTop' => 'Горе',
			'subtitlingStyling.positionBottom' => 'Долу',
			'subtitlingStyling.useMargins' => 'Използвай полетата',
			'subtitlingStyling.useMarginsDescription' => 'Позволява текстовите субтитри да се показват в пространството извън видеото. Стилизираните субтитри могат да запазят оригиналното си разположение.',
			'subtitlingStyling.anchorToScreen' => 'Закрепване към екрана',
			'subtitlingStyling.anchorToScreenDescription' => 'Показва текстовите субтитри в черните ленти под широкоекранното видео',
			'subtitlingStyling.bold' => 'Получер',
			'subtitlingStyling.italic' => 'Курсив',
			_ => null,
		} ?? switch (path) {
			'subtitlingStyling.renderResolution' => 'Резолюция на изобразяване',
			'subtitlingStyling.renderResolutionScreen' => 'Резолюция на екрана',
			'subtitlingStyling.renderResolutionVideo' => 'Резолюция на видеото',
			'mpvConfig.title' => 'mpv.conf',
			'mpvConfig.description' => 'Разширени настройки на видео плейъра',
			'mpvConfig.presets' => 'Пресети',
			'mpvConfig.noPresets' => 'Няма запазени пресети',
			'mpvConfig.saveAsPreset' => 'Запази като пресет...',
			'mpvConfig.presetName' => 'Име на пресет',
			'mpvConfig.presetNameHint' => 'Въведете име за този пресет',
			'mpvConfig.loadPreset' => 'Зареди',
			'mpvConfig.deletePreset' => 'Изтрий',
			'mpvConfig.presetSaved' => 'Пресетът е запазен',
			'mpvConfig.presetLoaded' => 'Пресетът е зареден',
			'mpvConfig.presetDeleted' => 'Пресетът е изтрит',
			'mpvConfig.confirmDeletePreset' => 'Сигурни ли сте, че искате да изтриете този пресет?',
			'mpvConfig.configPlaceholder' => 'gpu-api=vulkan\nhwdec=auto\n# comment',
			'mpvConfig.lineHint' => 'option=value',
			'mpvConfig.addLine' => 'Добави ред',
			'mpvConfig.removeLine' => 'Премахни ред',
			'mpvConfig.embeddedVoHint' => 'vo, gpu-context и gpu-api се игнорират на Linux: вграденото видео винаги се рендерира през vo=libmpv върху видео равнината, а gpu-next (който е нужен за compute шейдъри като ArtCNN) не може да работи вградено.',
			'dialog.confirmAction' => 'Потвърждение на действие',
			'profiles.manageProfiles' => 'Управление на профили',
			'profiles.quickAccess' => 'Бърз достъп',
			'profiles.signOutDevice' => 'Излезте от това устройство',
			'profiles.addLurokaProfile' => 'Добавете Luroka профил',
			'profiles.switchingProfile' => 'Смяна на профил…',
			'profiles.deleteThisProfileTitle' => 'Да се изтрие ли този профил?',
			'profiles.deleteThisProfileMessage' => ({required Object displayName}) => 'Премахване на ${displayName}. Връзките не се засягат.',
			'profiles.active' => 'Активен',
			'profiles.manage' => 'Управление',
			'profiles.delete' => 'Изтрий',
			'profiles.signOut' => 'Изход',
			'profiles.signOutPlexTitle' => 'Изход от Plex?',
			'profiles.signOutPlexMessage' => ({required Object displayName}) => 'Премахване на ${displayName} и всички Plex Home потребители? Можете да влезете отново по всяко време.',
			'profiles.signOutPlexDeleteDownloads' => 'Също така изтрийте изтеглянията',
			'profiles.signOutPlexDeleteDownloadsDescription' => 'В противен случай те остават на това устройство и се връщат, когато влезете отново в този акаунт.',
			'profiles.signedOutPlex' => 'Излязохте от Plex.',
			'profiles.signOutFailed' => 'Изходът е неуспешен.',
			'profiles.sectionTitle' => 'Профили',
			'profiles.summarySingle' => 'Добавете профили, за да комбинирате управлявани потребители и локални идентичности',
			'profiles.summaryMultipleWithActive' => ({required Object count, required Object activeName}) => '${count} профила · активен: ${activeName}',
			'profiles.summaryMultiple' => ({required Object count}) => '${count} профила',
			'profiles.removeConnectionTitle' => 'Да се премахне ли връзката?',
			'profiles.removeConnectionMessage' => ({required Object displayName, required Object connectionLabel}) => 'Премахване на достъпа на ${displayName} до ${connectionLabel}. Другите профили го запазват.',
			'profiles.deleteProfileTitle' => 'Да се изтрие ли профилът?',
			'profiles.deleteProfileMessage' => ({required Object displayName}) => 'Премахване на ${displayName} и неговите връзки. Сървърите остават налични.',
			'profiles.profileNameLabel' => 'Име на профила',
			'profiles.pinProtectionLabel' => 'PIN защита',
			'profiles.pinManagedByPlex' => 'PIN-ът се управлява от Plex. Редактирайте го в plex.tv.',
			'profiles.noPinSetEditOnPlex' => 'Няма зададен PIN. За да изисквате PIN, редактирайте домашния потребител в plex.tv.',
			'profiles.setPin' => 'Задай PIN',
			'profiles.setPinTitle' => 'Задай PIN',
			'profiles.confirmPinTitle' => 'Потвърди PIN',
			'profiles.pinSet' => 'PIN-ът е зададен',
			'profiles.changePin' => 'Промени',
			'profiles.removePin' => 'Премахни',
			'profiles.connectionsLabel' => 'Връзки',
			'profiles.add' => 'Добави',
			'profiles.deleteProfileButton' => 'Изтрий профил',
			'profiles.noConnectionsHint' => 'Няма връзки — добавете такава, за да използвате този профил.',
			'profiles.noConnections' => 'Няма връзки',
			'profiles.plexHomeAccount' => 'Plex Home акаунт',
			'profiles.plexAccountChip' => ({required Object account}) => 'Plex акаунт: ${account}',
			'profiles.plexAccountUserChip' => ({required Object user, required Object account}) => '${user} през ${account}',
			'profiles.connectionDefault' => 'По подразбиране',
			'profiles.connectionAs' => ({required Object displayName}) => 'като ${displayName}',
			'profiles.makeDefault' => 'Направи по подразбиране',
			'profiles.removeConnection' => 'Премахни',
			'profiles.profileRenamed' => 'Профилът е преименуван.',
			'profiles.borrowAddTo' => ({required Object displayName}) => 'Добави към ${displayName}',
			'profiles.borrowExplain' => 'Използвай връзка от друг профил. PIN-защитените профили изискват PIN.',
			'profiles.borrowEmpty' => 'Все още няма какво да се използва.',
			'profiles.borrowEmptySubtitle' => 'Първо свържете Plex, Jellyfin или Emby към друг профил.',
			'profiles.borrowLoadFailed' => 'Наличните връзки не можаха да бъдат заредени. Опитайте отново.',
			'profiles.borrowFromProfile' => ({required Object displayName}) => 'От ${displayName}',
			'profiles.borrowConnectionBorrowed' => 'Връзката е използвана.',
			'profiles.borrowFailed' => 'Неуспешно използване на връзка.',
			'profiles.incorrectPin' => 'Неправилен PIN.',
			'profiles.incorrectPinTryAgain' => 'Неправилен PIN. Опитайте отново.',
			'profiles.sourceProfileMissingParentAccount' => 'Изходният профил няма родителски акаунт.',
			'profiles.failedToLoadHomeUsers' => 'Потребителите на Plex Home не можаха да бъдат заредени. Проверете връзката си и опитайте отново.',
			'profiles.failedToVerifyPin' => 'Неуспешна проверка на PIN.',
			'profiles.newProfile' => 'Нов профил',
			'profiles.profileNameHint' => 'напр. Гости, Деца, Семейна стая',
			'profiles.pinProtectionOptional' => 'PIN защита (по желание)',
			'profiles.pinExplain' => 'Изисква се 4-цифрен PIN за смяна на профили.',
			'profiles.continueButton' => 'Продължи',
			'profiles.pinsDontMatch' => 'PIN кодовете не съвпадат',
			'profiles.tokenIdentityMismatch' => 'Токенът на профила в Plex съответства на неочакван сървър',
			'connections.sectionTitle' => 'Връзки',
			'connections.addConnection' => 'Добави връзка',
			'connections.addConnectionSubtitleNoProfile' => 'Влезте с Plex или свържете Jellyfin или Emby сървър',
			'connections.addConnectionSubtitleScoped' => ({required Object displayName}) => 'Добави към ${displayName}: Plex, Jellyfin, Emby или връзка от друг профил',
			'connections.sessionExpiredOne' => ({required Object name}) => 'Сесията за ${name} е изтекла',
			'connections.sessionExpiredMany' => ({required Object count}) => 'Сесиите за ${count} сървъра са изтекли',
			'connections.accessDeniedOne' => ({required Object name}) => '${name} отказа достъп за този профил',
			'connections.accessDeniedMany' => ({required Object count}) => '${count} сървъра отказаха достъп за този профил',
			'connections.signInAgain' => 'Влез отново',
			'connections.editMediaBrowserTitle' => ({required Object product}) => 'Редактирай връзката с ${product}',
			'connections.editMediaBrowserIntro' => ({required Object serverName}) => 'Добавете или премахнете URL адреси за ${serverName}. Luroka ще използва достъпния URL адрес с най-ниска латентност.',
			'serversAccounts.title' => 'Сървъри и акаунти',
			'serversAccounts.subtitle' => 'Състояние на влизане за вашите Plex, Jellyfin и Emby сървъри',
			'serversAccounts.online' => 'Онлайн',
			'serversAccounts.offline' => 'Офлайн',
			'serversAccounts.unknown' => 'Не сте влезли тук',
			'serversAccounts.usedByNone' => 'Не се използва от нито един профил',
			'serversAccounts.usedByOne' => ({required Object name}) => 'Използва се от ${name}',
			'serversAccounts.usedByMany' => ({required Object name, required Object count}) => 'Използва се от ${name} и ${count} повече',
			'serversAccounts.serversOnline' => ({required Object online, required Object total}) => '${online} от ${total} сървъри онлайн',
			'serversAccounts.noServers' => 'Все още нищо не е свързано. Добавете вашия Plex акаунт или Jellyfin или Emby сървър.',
			'serversAccounts.editUrls' => 'Редактирайте URL адресите на сървъра',
			'accountPreferences.sectionTitle' => 'Предпочитания на акаунта',
			'accountPreferences.hubSubtitleSingle' => ({required Object account}) => 'Опции за аудио, субтитри и библиотека, запазени на ${account}',
			'accountPreferences.hubSubtitleMultiple' => ({required Object count}) => 'Опции за аудио, субтитри и библиотека, запазени на ${count} акаунта',
			'accountPreferences.pickAccount' => 'Всеки акаунт съхранява собствени предпочитания. Изберете кой да редактирате.',
			'accountPreferences.storedOnAccount' => 'Тези опции се записват в сървърния акаунт и се споделят от всеки Luroka профил и приложение, използващи този акаунт, включително на други устройства.',
			'accountPreferences.noAccounts' => 'Няма акаунти за настройка',
			'accountPreferences.noAccountsHint' => 'Влезте в Plex или свържете Jellyfin или Emby сървър и предпочитанията, запазени на този акаунт, ще се появят тук.',
			'accountPreferences.unavailable' => 'Акаунтът не може да бъде достигнат',
			'accountPreferences.loadFailed' => 'Предпочитанията не можаха да бъдат заредени',
			'accountPreferences.noPreference' => 'Без предпочитание',
			'accountPreferences.notSet' => 'Не е зададено',
			'accountPreferences.groups.audioAndSubtitles' => 'Аудио и субтитри',
			'accountPreferences.groups.libraryDisplay' => 'Библиотека',
			'accountPreferences.groups.personalMedia' => 'Лична медия',
			'accountPreferences.preferredAudioLanguage' => 'Предпочитан аудио език',
			'accountPreferences.autoSelectAudio' => 'Избирай аудио по език',
			'accountPreferences.autoSelectAudioDescription' => 'При изключено се запазва аудиопътечката, която файлът маркира като подразбираща се.',
			'accountPreferences.preferredSubtitleLanguage' => 'Предпочитан език за субтитри',
			'accountPreferences.subtitleMode' => 'Включване на субтитри',
			'accountPreferences.subtitleModes.none' => 'Ръчно избрани',
			'accountPreferences.subtitleModes.noneDescription' => 'Никога не включвай субтитри автоматично.',
			'accountPreferences.subtitleModes.defaultMode' => 'Следвай флаговете на пътечката',
			'accountPreferences.subtitleModes.defaultModeDescription' => 'Използвай флаговете по подразбиране и принудителните, съхранени на всяка пътечка със субтитри.',
			'accountPreferences.subtitleModes.always' => 'Винаги включени',
			'accountPreferences.subtitleModes.alwaysDescription' => 'Включвай пътечка със субтитри на предпочитания език, когато има такава.',
			'accountPreferences.subtitleModes.onlyForced' => 'Само принудителни субтитри',
			'accountPreferences.subtitleModes.onlyForcedDescription' => 'Зареждай само пътечките, маркирани като принудителни.',
			'accountPreferences.subtitleModes.smart' => 'Показване при чуждоезично аудио',
			'accountPreferences.subtitleModes.smartDescription' => 'Включвай субтитри само когато аудиото е на друг език.',
			'accountPreferences.subtitleAccessibility' => 'SDH субтитри',
			'accountPreferences.subtitleAccessibilityOptions.preferNonSdh' => 'Предпочитай субтитри без SDH',
			'accountPreferences.subtitleAccessibilityOptions.preferSdh' => 'Предпочитай SDH субтитри',
			'accountPreferences.subtitleAccessibilityOptions.onlySdh' => 'Само SDH субтитри',
			'accountPreferences.subtitleAccessibilityOptions.onlyNonSdh' => 'Само субтитри без SDH',
			'accountPreferences.forcedSubtitles' => 'Принудителни субтитри',
			'accountPreferences.forcedSubtitleOptions.preferNonForced' => 'Предпочитай субтитри без принудителни',
			'accountPreferences.forcedSubtitleOptions.preferForced' => 'Предпочитай принудителни субтитри',
			'accountPreferences.forcedSubtitleOptions.onlyForced' => 'Само принудителни субтитри',
			'accountPreferences.forcedSubtitleOptions.onlyNonForced' => 'Само субтитри без принудителни',
			'accountPreferences.displayMissingEpisodes' => 'Показвай липсващи епизоди',
			'accountPreferences.displayMissingEpisodesDescription' => 'Изброявай епизоди, за които сървърът знае, но няма файл.',
			'accountPreferences.hidePlayedInLatest' => 'Скривай изгледаните елементи в „Последни“',
			'accountPreferences.hidePlayedInLatestDescription' => 'Не включвай вече изгледаните елементи в редовете „Последни“ на сървъра.',
			'accountPreferences.displayCollectionsView' => 'Показвай изгледа „Колекции“',
			'accountPreferences.displayCollectionsViewDescription' => 'Предлагай изгледа „Колекции“ на сървъра редом с библиотеките ви.',
			'accountPreferences.rewatchingInNextUp' => 'Запазвай повторно гледаните сериали в „Следва“',
			'accountPreferences.rewatchingInNextUpDescription' => 'Когато завършите сериал и го пуснете отново, „Следва“ проследява повторното гледане, вместо да премахва сериала.',
			'accountPreferences.watchedIndicator' => 'Индикатори за изгледано',
			'accountPreferences.watchedIndicatorOptions.none' => 'Никога',
			'accountPreferences.watchedIndicatorOptions.moviesAndShows' => 'Филми и ТВ сериали',
			'accountPreferences.watchedIndicatorOptions.movies' => 'Само филми',
			'accountPreferences.watchedIndicatorOptions.shows' => 'Само ТВ сериали',
			'accountPreferences.mediaReviewsVisibility' => 'Оценки и ревюта',
			'accountPreferences.mediaReviewsOptions.usersAndCritics' => 'Потребители и критици',
			'accountPreferences.mediaReviewsOptions.usersOnly' => 'Само потребители',
			'accountPreferences.mediaReviewsOptions.criticsOnly' => 'Само критици',
			'accountPreferences.mediaReviewsOptions.nobody' => 'Скрити',
			'discover.title' => 'Открий',
			'discover.noContentAvailable' => 'Няма налично съдържание',
			'discover.addMediaToLibraries' => 'Добавете медия към библиотеките си',
			'discover.continueWatching' => 'Продължи гледането',
			'discover.continueWatchingIn' => ({required Object library}) => 'Продължи гледането в ${library}',
			'discover.nextUp' => 'Следва',
			'discover.nextUpIn' => ({required Object library}) => 'Следва в ${library}',
			'discover.recentlyAdded' => 'Наскоро добавени',
			'discover.recentlyAddedIn' => ({required Object library}) => 'Наскоро добавени в ${library}',
			'discover.latestAlbumsIn' => ({required Object library}) => 'Последни албуми в ${library}',
			'discover.recentlyPlayedIn' => ({required Object library}) => 'Наскоро възпроизведени в ${library}',
			'discover.mostPlayedIn' => ({required Object library}) => 'Най-възпроизвеждани в ${library}',
			'discover.playEpisode' => ({required Object season, required Object episode}) => 'S${season}E${episode}',
			'discover.overview' => 'Обзор',
			'discover.cast' => 'Актьори',
			'discover.extras' => 'Трейлъри и екстри',
			'discover.studio' => 'Студио',
			'discover.rating' => 'Рейтинг',
			'discover.director' => 'Режисьор',
			'discover.directors' => 'Режисьори',
			'discover.movie' => 'Филм',
			'discover.tvShow' => 'ТВ сериал',
			'discover.minutesLeft' => ({required Object minutes}) => 'Остават ${minutes} мин',
			'discover.moreLikeThis' => 'Подобно на това',
			'discover.titleCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n, one: '${n} заглавие', other: '${n} заглавия', ), 
			'discover.person.born' => 'роден',
			'discover.person.died' => 'Умрял',
			'discover.person.birthplace' => 'Родно място',
			'discover.person.dateWithAge' => ({required Object date, required Object age}) => '${date} (възраст ${age})',
			'discover.person.dateWithAgeAtDeath' => ({required Object date, required Object age}) => '${date} (на възраст ${age})',
			'errors.searchFailed' => ({required Object error}) => 'Търсенето е неуспешно: ${error}',
			'errors.searchUnavailable' => 'Търсенето не можа да достигне до нито един медиен сървър.',
			'errors.connectionTimeout' => ({required Object context}) => 'Изтече времето за връзка при зареждане на ${context}',
			'errors.connectionFailed' => 'Не може да се осъществи връзка с медиен сървър',
			'errors.unableToLoad' => ({required Object context}) => 'Не може да се зареди ${context}. Опитайте отново.',
			'errors.noClientAvailable' => 'Няма наличен клиент',
			'errors.pleaseEnterToken' => 'Моля, въведете токен',
			'errors.invalidToken' => 'Невалиден токен',
			'errors.failedToVerifyToken' => ({required Object error}) => 'Неуспешна проверка на токена: ${error}',
			'errors.failedToSwitchProfile' => ({required Object displayName}) => 'Неуспешна смяна към ${displayName}',
			'errors.failedToDeleteProfile' => ({required Object displayName}) => 'Неуспешно изтриване на ${displayName}',
			'errors.failedToRate' => 'Оценката не можа да бъде обновена',
			'errors.reasonTimedOut' => 'времето за връзка изтече',
			'errors.reasonUnreachable' => 'сървърът не може да бъде достигнат',
			'errors.reasonRefused' => 'сървърът отхвърли заявката',
			'errors.reasonNotFound' => 'елементът вече не е на сървъра',
			'errors.reasonServerError' => 'сървърът докладва грешка',
			'errors.reasonCancelled' => 'заявката беше отменена',
			'errors.reasonUnexpected' => 'възникна неочаквана грешка',
			'libraries.tvLayoutTitle' => 'Избор на библиотека на телевизор',
			'libraries.tvQuickMenu' => 'Бързо меню',
			'libraries.tvCinemaShelf' => 'Кино рафт',
			'libraries.tvPosterGallery' => 'Галерия с плакати',
			'libraries.tvOpenLibrary' => 'Отвори библиотеката',
			'libraries.tvLibraryPosition' => ({required Object index, required Object total}) => '${index} от ${total}',
			'libraries.title' => 'Библиотеки',
			'libraries.fallbackTitle' => 'Библиотека',
			'libraries.scanLibraryFiles' => 'Сканирай файловете на библиотеката',
			'libraries.scanLibrary' => 'Сканирай библиотеката',
			'libraries.analyze' => 'Анализирай',
			'libraries.analyzeLibrary' => 'Анализирай библиотеката',
			'libraries.refreshMetadata' => 'Опресни метаданни',
			'libraries.emptyTrash' => 'Изпразни кошчето',
			'libraries.emptyingTrash' => ({required Object title}) => 'Изпразване на кошчето за "${title}"...',
			'libraries.trashEmptied' => ({required Object title}) => 'Кошчето е изпразнено за "${title}"',
			'libraries.failedToEmptyTrash' => ({required Object error}) => 'Неуспешно изпразване на кошчето: ${error}',
			'libraries.analyzing' => ({required Object title}) => 'Анализиране на "${title}"...',
			'libraries.analysisStarted' => ({required Object title}) => 'Анализът е стартиран за "${title}"',
			'libraries.failedToAnalyze' => ({required Object error}) => 'Неуспешен анализ на библиотеката: ${error}',
			'libraries.noLibrariesFound' => 'Не са намерени библиотеки',
			'libraries.allLibrariesHidden' => 'Всички библиотеки са скрити',
			'libraries.hiddenLibrariesCount' => ({required Object count}) => 'Скрити библиотеки (${count})',
			'libraries.thisLibraryIsEmpty' => 'Тази библиотека е празна',
			'libraries.noItemsMatchFilters' => 'Няма елементи, съответстващи на активните филтри',
			'libraries.resetFilters' => 'Нулирай филтрите',
			'libraries.all' => 'Всички',
			'libraries.clearAll' => 'Изчисти всички',
			'libraries.scanLibraryConfirm' => ({required Object title}) => 'Сигурни ли сте, че искате да сканирате "${title}"?',
			'libraries.analyzeLibraryConfirm' => ({required Object title}) => 'Сигурни ли сте, че искате да анализирате "${title}"?',
			'libraries.refreshMetadataConfirm' => ({required Object title}) => 'Сигурни ли сте, че искате да опресните метаданните за "${title}"?',
			'libraries.emptyTrashConfirm' => ({required Object title}) => 'Сигурни ли сте, че искате да изпразните кошчето за "${title}"?',
			'libraries.manageLibraries' => 'Управление на библиотеки',
			'libraries.sort' => 'Сортиране',
			'libraries.sortBy' => 'Сортирай по',
			'libraries.filters' => 'Филтри',
			'libraries.confirmActionMessage' => 'Сигурни ли сте, че искате да извършите това действие?',
			'libraries.showLibrary' => 'Покажи библиотеката',
			'libraries.hideLibrary' => 'Скрий библиотеката',
			'libraries.libraryOptions' => 'Опции на библиотеката',
			'libraries.content' => 'съдържание на библиотеката',
			'libraries.selectLibrary' => 'Избери библиотека',
			'libraries.filtersWithCount' => ({required Object count}) => 'Филтри (${count})',
			'libraries.noRecommendations' => 'Няма налични препоръки',
			'libraries.noCollections' => 'Няма колекции в тази библиотека',
			'libraries.noFoldersFound' => 'Не са намерени папки',
			'libraries.folders' => 'папки',
			'libraries.tabs.recommended' => 'Препоръчани',
			'libraries.tabs.browse' => 'Преглед',
			'libraries.tabs.collections' => 'Колекции',
			'libraries.tabs.playlists' => 'Плейлисти',
			'libraries.groupings.title' => 'Групиране',
			'libraries.groupings.all' => 'Всички',
			'libraries.groupings.movies' => 'Филми',
			'libraries.groupings.shows' => 'ТВ сериали',
			'libraries.groupings.seasons' => 'Сезони',
			'libraries.groupings.episodes' => 'Епизоди',
			'libraries.groupings.artists' => 'Изпълнители',
			'libraries.groupings.albums' => 'Албуми',
			'libraries.groupings.tracks' => 'Песни',
			'libraries.groupings.folders' => 'Папки',
			'libraries.filterCategories.genre' => 'Жанр',
			'libraries.filterCategories.year' => 'Година',
			'libraries.filterCategories.contentRating' => 'Възрастов рейтинг',
			'libraries.filterCategories.tag' => 'Таг',
			'libraries.filterCategories.unwatched' => 'Негледани',
			'libraries.filterCategories.unplayed' => 'Непускани',
			'libraries.filterCategories.favorites' => 'Любими',
			'libraries.filterCategories.filePath' => 'Път на файла',
			'libraries.sortLabels.title' => 'Заглавие',
			'libraries.sortLabels.dateAdded' => 'Дата на добавяне',
			'libraries.sortLabels.releaseDate' => 'Дата на излизане',
			'libraries.sortLabels.rating' => 'Рейтинг',
			'libraries.sortLabels.communityRating' => 'Оценка от общността',
			'libraries.sortLabels.criticRating' => 'Оценка от критиците',
			'libraries.sortLabels.userRating' => 'Потребителска оценка',
			'libraries.sortLabels.datePlayed' => 'Дата на възпроизвеждане',
			'libraries.sortLabels.playCount' => 'Брой възпроизвеждания',
			'libraries.sortLabels.productionYear' => 'Година на производство',
			'libraries.sortLabels.runtime' => 'Продължителност',
			'libraries.sortLabels.officialRating' => 'Официален рейтинг',
			'libraries.sortLabels.premiereDate' => 'Дата на премиера',
			'libraries.sortLabels.startDate' => 'Начална дата',
			'libraries.sortLabels.airTime' => 'Час на излъчване',
			'libraries.sortLabels.studio' => 'Студио',
			'libraries.sortLabels.random' => 'Случайно',
			'libraries.sortLabels.dateShared' => 'Дата на споделяне',
			'libraries.sortLabels.latestEpisodeAirDate' => 'Дата на излъчване на последния епизод',
			'libraries.sortLabels.lastEpisodeDateAdded' => 'Дата на добавяне на последния епизод',
			'libraries.sortLabels.dateDownloaded' => 'Дата на изтегляне',
			'libraries.sortLabels.size' => 'Размер',
			'libraries.sortLabels.library' => 'Библиотека',
			'libraries.advancedFilters.include' => 'Включете',
			'libraries.advancedFilters.exclude' => 'Изключете',
			'libraries.advancedFilters.any' => 'Всякакви',
			'libraries.advancedFilters.yes' => 'да',
			'libraries.advancedFilters.no' => 'не',
			'libraries.advancedFilters.not' => ({required Object value}) => 'Не ${value}',
			'libraries.advancedFilters.valueCount' => ({required Object count}) => 'Избрано е ${count}',
			'libraries.advancedFilters.valueCountExcluded' => ({required Object count}) => '${count} е изключен',
			'libraries.advancedFilters.searchValues' => 'Търсене на стойности',
			'libraries.advancedFilters.noValues' => 'Без ценности',
			'libraries.advancedFilters.matchContains' => 'Съдържа',
			'libraries.advancedFilters.matchNotContains' => 'Не съдържа',
			'libraries.advancedFilters.matchIs' => 'Е',
			'libraries.advancedFilters.matchIsNot' => 'не е',
			'libraries.advancedFilters.matchBeginsWith' => 'Започва с',
			'libraries.advancedFilters.matchEndsWith' => 'Завършва с',
			'libraries.advancedFilters.textHint' => 'Въведете за съответствие',
			'libraries.advancedFilters.from' => 'от',
			'libraries.advancedFilters.to' => 'до',
			'libraries.advancedFilters.range' => ({required Object from, required Object to}) => '${from} до ${to}',
			'libraries.advancedFilters.atLeast' => ({required Object value}) => '${value} и нагоре',
			'libraries.advancedFilters.atMost' => ({required Object value}) => 'До ${value}',
			'libraries.advancedFilters.dateLastDays' => ({required Object count}) => 'Последни ${count} дни',
			'libraries.advancedFilters.dateLastYear' => 'Миналата година',
			'libraries.advancedFilters.dateOlderThanDays' => ({required Object count}) => 'По-стари от ${count} дни',
			'libraries.advancedFilters.dateOlderThanYear' => 'По-стари от година',
			'about.title' => 'Относно',
			'about.openSourceLicenses' => 'Лицензи с отворен код',
			'about.versionLabel' => ({required Object version}) => 'Версия ${version}',
			'about.appDescription' => 'Красив клиент за Plex, Jellyfin и Emby, създаден с Flutter',
			'about.customSource' => 'Изходен код',
			'about.basedOnLuroka' => 'Изграден върху кодовата база Plezy',
			'about.viewLicensesDescription' => 'Виж лицензите на библиотеки на трети страни',
			'about.appSection' => 'Приложение',
			'about.communitySection' => 'Общност',
			'about.creditsSection' => 'Кредити',
			'about.legalSection' => 'Законни',
			'about.versionMeta' => ({required Object version, required Object build, required Object platform}) => 'v${version} (${build}) · ${platform}',
			'about.versionMetaNoBuild' => ({required Object version, required Object platform}) => 'v${version} · ${platform}',
			'about.versionUnavailable' => 'Версията не е налична',
			'about.versionDetails' => 'Подробности за версията',
			'about.versionDetailsTitle' => ({required Object version, required Object build}) => 'Luroka ${version} (${build})',
			'about.platformLine' => ({required Object platform}) => 'Платформа: ${platform}',
			'about.deviceLine' => ({required Object model}) => 'Устройство: ${model}',
			'about.packageLine' => ({required Object package}) => 'Опаковка: ${package}',
			'about.localeLine' => ({required Object locale}) => 'Език: ${locale}',
			'about.copyDetails' => 'Копиране на подробности',
			'about.detailsCopied' => 'Подробностите за приложението са копирани',
			'about.detailsCopyFailed' => 'Подробностите за приложението не можаха да се копират',
			'about.checkForUpdatesDescription' => 'Проверете GitHub за по-нова версия',
			'about.checkingForUpdates' => 'Проверка за актуализации...',
			'about.whatsNew' => 'Какво ново',
			'about.releaseNotesUnavailable' => 'Няма налични бележки за изданието.',
			'about.sourceCodeDescription' => 'Luroka в GitHub',
			'about.reportIssue' => 'Докладвайте за проблем',
			'about.reportIssueDescription' => 'Кажете ни какво се обърка',
			'about.documentation' => 'Документация',
			'about.documentationDescription' => 'Бележки за настройка, функции и изграждане',
			'about.upstreamProjectDescription' => 'Проект с отворен код от edde746 и сътрудници',
			'about.upstreamWebsite' => 'Upstream уебсайт',
			'about.attribution' => 'Данни и приписване',
			'about.attributionDescription' => 'Метаданни, оценки и търговски марки',
			'about.attributionBody' => 'Този продукт използва TMDB API, но не е одобрен или сертифициран от TMDB. Списъците с популярност, метаданните и оценките на IMDb се предоставят от Cinemeta. Резултатите запазват своите етикети на източника.',
			'about.trademarkNotices' => 'Plex, Jellyfin, Emby, Trakt, Simkl, MyAnimeList, AniList, TMDB и свързаните марки са търговски марки на съответните им собственици. Luroka не е свързан или одобрен от тях.',
			'about.privacyPolicy' => 'Политика за поверителност',
			'about.privacyPolicyDescription' => 'Как се обработват вашите данни',
			'about.gplLicense' => 'GNU GPL-3.0 лиценз',
			'about.gplLicenseDescription' => 'Luroka е безплатен софтуер',
			'about.linkOpenFailed' => 'Тази връзка не можа да се отвори',
			'about.opensInBrowser' => 'Отваря се във вашия браузър',
			'about.footer' => 'Luroka е безплатен софтуер под GPL-3.0.',
			'about.copyright' => ({required Object year}) => '© ${year} Luroka сътрудници',
			'serverSelection.noServersFoundForAccount' => ({required Object username, required Object email}) => 'Не са намерени сървъри за ${username} (${email})',
			'serverSelection.failedToLoadServers' => ({required Object error}) => 'Неуспешно зареждане на сървъри: ${error}',
			'serverSelection.noValidServers' => 'Не бяха намерени използваеми сървъри в този акаунт',
			'hubDetail.title' => 'Заглавие',
			'hubDetail.releaseYear' => 'Година на излизане',
			'hubDetail.dateAdded' => 'Дата на добавяне',
			'hubDetail.rating' => 'Рейтинг',
			'hubDetail.noItemsFound' => 'Няма намерени елементи',
			'logs.previousSession' => 'Предишна сесия',
			'logs.currentSession' => 'Текуща сесия',
			'logs.clearLogs' => 'Изчисти логовете',
			'logs.copyLogs' => 'Копирай логовете',
			'logs.uploadLogs' => 'Качи логовете',
			'startup.failedTitle' => 'Luroka не можа да стартира',
			'startup.failedBody' => 'Нещо се обърка по време на стартирането. Детайлите по-долу показват какво е причинило грешката.',
			'startup.failedBodyRepairable' => 'Запазеният файл с настройки на Luroka е повреден и трябва да бъде възстановен, преди Luroka да стартира. Повторните опити няма да помогнат — изберете „Ремонт на хранилището“.',
			'startup.phaseLabel' => 'Стъпка',
			'startup.showDetails' => 'Покажи детайлите',
			'startup.hideDetails' => 'Скрий детайлите',
			'startup.copyDetails' => 'Копирай детайлите',
			'startup.detailsCopied' => 'Детайлите са копирани в клипборда',
			'startup.uploadDetails' => 'Качи детайлите',
			'startup.repairStorage' => 'Ремонт на хранилището',
			'startup.repairTitle' => 'Да ремонтирам ли съхранените данни?',
			'startup.repairBodyCommon' => 'Файлът с настройки на Luroka е повреден и не може да бъде прочетен. Ремонтът връща всяка настройка към стойността ѝ по подразбиране.',
			'startup.repairBodyOneCredential' => 'Един запис за вход е повреден и не може да бъде прочетен. Ремонтът премахва само него; останалите ви настройки не се пипат.',
			'startup.repairBodySignInsKept' => 'Сървърите и профилите ви трябва да останат вписани.',
			'startup.repairBodySignInsLost' => 'Ключът, защитаващ запазените ви вписвания, не може да бъде възстановен от този файл, така че ще трябва да се впишете отново във всеки сървър и профил. Нищо на медийния ви сървър не се засяга.',
			'startup.repairBodySessionsUncertain' => 'Трекърите (MAL, AniList, Simkl, Trakt) и Seerr се съхраняват отделно и може да оцелеят или не. Luroka ще ви каже точно какво е запазил.',
			'startup.repairConfirm' => 'Ремонтирай',
			'startup.repairSucceeded' => 'Хранилището е ремонтирано',
			'startup.repairNeedsRestart' => 'Хранилището е ремонтирано — изисква се рестартиране',
			'startup.restartRequiredBody' => 'Данните ви бяха ремонтирани, но Luroka трябва да стартира наново, преди да ги използва. Затворете Luroka и го отворете отново.',
			'startup.quitLuroka' => 'Изход от Luroka',
			'startup.repairFailed' => 'Ремонтът се провали',
			'startup.repairKeptSignIns' => 'Сървърите и профилите ви са все още вписани.',
			'startup.repairLostSignIns' => 'Ключът, защитаващ запазените ви вписвания, не можа да бъде възстановен. Ще трябва да се впишете отново във всеки сървър и профил.',
			'startup.repairLostSessions' => 'Поне една връзка с трекър или Seerr беше загубена и трябва да бъде възстановена.',
			'startup.backupTitle' => 'Запазено е копие на повредения файл',
			'startup.backupWarning' => 'То съдържа вашите данни за вписване. Не го качвайте и не го споделяйте.',
			'startup.deleteBackup' => 'Изтрий копието',
			'startup.backupDeleted' => 'Копието е изтрито.',
			'startup.previousFailureTitle' => 'Luroka не успя да стартира последния път',
			'licenses.relatedPackages' => 'Свързани пакети',
			'licenses.license' => 'Лиценз',
			'licenses.licenseNumber' => ({required Object number}) => 'Лиценз ${number}',
			'licenses.licensesCount' => ({required Object count}) => '${count} лиценза',
			'licenses.searchHint' => 'Търсене на пакети',
			'licenses.noResults' => ({required Object query}) => 'Няма пакети, съответстващи на „${query}“',
			'licenses.clearSearch' => 'Изчистете търсенето',
			'navigation.libraries' => 'Библиотеки',
			'navigation.downloads' => 'Изтегляния',
			'navigation.liveTv' => 'TV на живо',
			'navigation.explore' => 'Разгледай',
			'explore.title' => 'Разгледай',
			'explore.selectSource' => 'Избери източник',
			'explore.rows.watchlist' => 'Списък за гледане',
			'explore.rows.recommendedMovies' => 'Препоръчани филми',
			'explore.rows.recommendedShows' => 'Препоръчани сериали',
			'explore.rows.trendingMovies' => 'Набиращи популярност филми',
			'explore.rows.trendingShows' => 'Набиращи популярност сериали',
			'explore.rows.popularMovies' => 'Популярни филми',
			'explore.rows.popularShows' => 'Популярни сериали',
			'explore.rows.trendingAnime' => 'Набиращи популярност аниме',
			'explore.rows.suggestedAnime' => 'Препоръчани аниме',
			'explore.rows.airingAnime' => 'Топ излъчвани аниме',
			'explore.rows.popularAnime' => 'Най-популярни аниме',
			'explore.rows.trending' => 'Набиращи популярност',
			'explore.rows.comingSoon' => 'Очаквайте скоро',
			'explore.rows.upcomingMovies' => 'Предстоящи филми',
			'explore.rows.upcomingShows' => 'Предстоящи сериали',
			'explore.status.airing' => 'Излъчва се',
			'explore.status.ended' => 'Приключил',
			'explore.status.canceled' => 'Отменен',
			'explore.status.upcoming' => 'Предстоящ',
			'explore.episodeCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n, one: '${n} епизод', other: '${n} епизода', ), 
			'explore.cast' => 'Актьори',
			'explore.characters' => 'Герои',
			'explore.addToWatchlist' => 'Добави в списъка за гледане',
			'explore.removeFromWatchlist' => 'Премахни от списъка за гледане',
			'explore.addedToWatchlist' => 'Добавено към списъка за гледане',
			'explore.removedFromWatchlist' => 'Премахнато от списъка за гледане',
			'explore.watchlistUpdateFailed' => 'Неуспешно обновяване на списъка за гледане',
			'explore.watchlistNoMatch' => 'Този елемент не можа да бъде съпоставен със списък за гледане',
			'explore.notInLibrary' => 'Не е в твоята библиотека',
			'explore.inTheseLibraries' => 'В тези библиотеки',
			'explore.checkingLibrary' => 'Проверка на твоята библиотека...',
			'explore.libraryCheckFailed' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n, one: 'Неуспешна проверка на ${n} сървър', other: 'Неуспешна проверка на ${n} сървъра', ), 
			'explore.emptyTitle' => 'Тук все още няма нищо',
			'explore.emptyMessage' => ({required Object source}) => 'Редовете от ${source} ще се появят тук, когато има съдържание.',
			'explore.searchHint' => ({required Object source}) => 'Търсене в ${source}',
			'explore.searchEmpty' => ({required Object query}) => 'Няма резултати за "${query}"',
			'explore.searchPrompt' => ({required Object source}) => 'Търси филми и сериали в ${source}.',
			'explore.searchFailed' => 'Търсенето се провали. Провери връзката си и опитай отново.',
			'explore.badge.rankPopular' => ({required Object n}) => '#${n} популярен',
			'explore.badge.rankAiring' => ({required Object n}) => '#${n} в ефир',
			'explore.badge.rankRated' => ({required Object n}) => '#${n} оценен',
			'explore.badge.rankTrending' => ({required Object n}) => '#${n} в тенденция',
			'explore.badge.rankSeasonal' => ({required Object n, required Object season}) => '#${n} през ${season}',
			'explore.badge.watchingNow' => ({required Object n}) => '${n} гледат',
			'explore.badge.available' => 'Наличен',
			'explore.badge.partiallyAvailable' => 'Частично наличен',
			'explore.badge.availableIn4k' => 'Наличен в 4K',
			'explore.badge.requested' => 'Заявен',
			'explore.badge.pendingApproval' => 'В очакване на одобрение',
			'explore.badge.processing' => 'Обработва се',
			'explore.badge.declined' => 'Отхвърлен',
			'explore.badge.requestFailed' => 'Заявката се провали',
			'explore.badge.requested4k' => 'Заявен в 4K',
			'explore.badge.seasonsAvailable' => ({required Object available, required Object total}) => '${available}/${total} сезона',
			'explore.badge.nextEpisodeIn' => ({required Object episode, required Object duration}) => 'Еп. ${episode} след ${duration}',
			'explore.badge.nextAiringIn' => ({required Object duration}) => 'Следващ след ${duration}',
			'explore.badge.episodesShort' => ({required Object n}) => '${n} еп.',
			'explore.badge.minutesPerEpisode' => ({required Object n}) => '${n} мин/еп',
			'explore.badge.adult' => '18+',
			'explore.stats.listed' => ({required Object n}) => '${n} в списък',
			'explore.stats.viewersDay' => ({required Object n}) => '${n} гледали днес',
			'explore.stats.viewersWeek' => ({required Object n}) => '${n} гледали тази седмица',
			'explore.stats.viewersMonth' => ({required Object n}) => '${n} гледали този месец',
			'explore.stats.viewersYear' => ({required Object n}) => '${n} гледали тази година',
			'explore.stats.viewersAllTime' => ({required Object n}) => '${n} зрители',
			'explore.stats.planning' => ({required Object n}) => '${n} планират да гледат',
			'explore.stats.favorited' => ({required Object n}) => '${n} в любими',
			'explore.stats.dropRate' => ({required Object percent}) => '${percent} го изоставиха',
			'explore.stats.comments' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n, one: '${n} коментар', other: '${n} коментара', ), 
			'explore.stats.votes' => ({required Object n}) => '${n} гласа',
			'explore.stats.watching' => ({required Object n}) => '${n} го гледат',
			'explore.stats.completed' => ({required Object n}) => '${n} завършили',
			'explore.stats.onHold' => ({required Object n}) => '${n} на пауза',
			'explore.stats.dropped' => ({required Object n}) => '${n} изоставили',
			_ => null,
		} ?? switch (path) {
			'explore.season.winter' => 'Зима',
			'explore.season.spring' => 'Пролет',
			'explore.season.summer' => 'Лято',
			'explore.season.fall' => 'Есен',
			'explore.season.withYear' => ({required Object season, required Object year}) => '${season} ${year}',
			'explore.format.tv' => 'ТВ',
			'explore.format.tvShort' => 'ТВ късометражен',
			'explore.format.movie' => 'Филм',
			'explore.format.special' => 'Специален',
			'explore.format.ova' => 'OVA',
			'explore.format.ona' => 'ONA',
			'explore.format.music' => 'Музика',
			'explore.format.other' => 'Друго',
			'explore.sourceMaterial.original' => 'Оригинал',
			'explore.sourceMaterial.manga' => 'Манга',
			'explore.sourceMaterial.lightNovel' => 'Лайт новела',
			'explore.sourceMaterial.novel' => 'Роман',
			'explore.sourceMaterial.visualNovel' => 'Визуална новела',
			'explore.sourceMaterial.game' => 'Игра',
			'explore.sourceMaterial.webComic' => 'Уеб комикс',
			'explore.sourceMaterial.musicRelease' => 'Музика',
			'explore.sourceMaterial.otherMedia' => 'Друго',
			'explore.creditRole.actor' => 'актьор',
			'explore.creditRole.director' => 'Режисьор',
			'explore.creditRole.writer' => 'Сценарист',
			'explore.creditRole.producer' => 'Продуцент',
			'explore.creditRole.creator' => 'Създател',
			'explore.creditRole.composer' => 'Композитор',
			'explore.relation.prequel' => 'Приквел',
			'explore.relation.sequel' => 'Сиквел',
			'explore.relation.sideStory' => 'Странична история',
			'explore.relation.spinOff' => 'Спин-оф',
			'explore.relation.alternativeVersion' => 'Алтернативна версия',
			'explore.relation.summary' => 'Резюме',
			'explore.relation.parentStory' => 'Основна история',
			'explore.relation.adaptation' => 'Адаптация',
			'explore.relation.other' => 'Свързано',
			'explore.broadcast' => ({required Object day, required Object time}) => 'Излъчва се в ${day} от ${time}',
			'explore.broadcastWithZone' => ({required Object day, required Object time, required Object timezone}) => 'Излъчва се в ${day} от ${time} ${timezone}',
			'explore.detail.originalTitle' => 'Оригинално заглавие',
			'explore.detail.alsoKnownAs' => 'Известен също като',
			'explore.detail.studios' => 'Студия',
			'explore.detail.country' => 'Държава',
			'explore.detail.language' => 'Език',
			'explore.detail.released' => 'Излязъл',
			'explore.detail.physicalRelease' => 'На диск',
			'explore.detail.ended' => 'Приключил',
			'explore.detail.addedOn' => ({required Object date}) => 'Добавен на ${date}',
			'explore.detail.yourRating' => 'Вашата оценка',
			'explore.detail.budget' => 'Бюджет',
			'explore.detail.revenue' => 'Боксофис',
			'explore.detail.contentAdvisory' => 'Възрастова препоръка',
			'explore.detail.tags' => 'Етикети',
			'explore.detail.revealSpoilerTags' => 'Покажи етикетите за спойлери',
			'explore.detail.links' => 'Връзки',
			'explore.detail.watchOn' => 'Гледай в',
			'explore.detail.watchTrailer' => 'Гледай трейлъра',
			'explore.detail.openOn' => ({required Object site}) => 'Отвори в ${site}',
			'explore.detail.crew' => 'Екип',
			'explore.detail.ratings' => 'Оценки',
			'explore.detail.schedule' => 'Програма',
			'explore.detail.recommendedByUsers' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n, one: 'Препоръчан от ${n} потребител', other: 'Препоръчан от ${n} потребители', ), 
			'explore.detail.recommendedBy' => ({required Object who}) => 'Препоръчан от ${who}',
			'explore.detail.favoritedBy' => ({required Object who}) => 'В любими от ${who}',
			'explore.detail.unairedEpisodes' => ({required Object n}) => '${n} все още не са излъчени',
			'explore.detail.recommendedByPercent' => ({required Object percent}) => 'Препоръчан от ${percent} от зрителите',
			'explore.detail.relatedTitles' => 'Свързани заглавия',
			'explore.detail.background' => 'Фон',
			'explore.totalResults' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n, one: '${n} резултат', other: '${n} резултата', ), 
			'liveTv.title' => 'Телевизия на живо',
			'liveTv.guide' => 'ТВ програма',
			'liveTv.noChannels' => 'Няма налични канали',
			'liveTv.noDvr' => 'Няма конфигуриран DVR на нито един сървър',
			'liveTv.serverUnavailable' => 'Сървърът за телевизия на живо не е наличен.',
			'liveTv.serverNotConnected' => 'Сървърът за телевизия на живо не е свързан.',
			'liveTv.noPrograms' => 'Няма налични програмни данни',
			'liveTv.liveStreamFailed' => 'Потокът на живо не можа да бъде пуснат',
			'liveTv.unknownProgram' => 'Неизвестна програма',
			'liveTv.unknownHub' => 'Неизвестно',
			'liveTv.unknownError' => 'Неизвестна грешка',
			'liveTv.channelNumber' => ({required Object number}) => 'Канал ${number}',
			'liveTv.unknownChannel' => 'Неизвестен канал',
			'liveTv.live' => 'НА ЖИВО',
			'liveTv.reloadGuide' => 'Презареди ТВ програмата',
			'liveTv.searchGuide' => 'Търсене в програмата',
			'liveTv.searchHint' => 'Търсене на канали и предавания',
			'liveTv.searchNoResults' => ({required Object query}) => 'Няма съвпадения за "${query}"',
			'liveTv.channelsSection' => 'Канали',
			'liveTv.programsSection' => 'Предавания',
			'liveTv.now' => 'Сега',
			'liveTv.today' => 'Днес',
			'liveTv.tomorrow' => 'Утре',
			'liveTv.midnight' => 'Полунощ',
			'liveTv.overnight' => 'През нощта',
			'liveTv.morning' => 'Сутрин',
			'liveTv.daytime' => 'През деня',
			'liveTv.evening' => 'Вечер',
			'liveTv.lateNight' => 'Късно вечер',
			'liveTv.whatsOn' => 'Какво дават',
			'liveTv.watchChannel' => 'Гледай канал',
			'liveTv.favorites' => 'Любими',
			'liveTv.reorderFavorites' => 'Пренареди любимите',
			'liveTv.noFavoriteChannels' => 'Няма любими канали',
			'liveTv.noFavoriteChannelsHint' => 'Покажете всички канали, след което натиснете и задръжте канал, за да го добавите към любимите си.',
			'liveTv.showAllChannels' => 'Покажи всички канали',
			'liveTv.favoritesLoadFailed' => 'Любимите не можаха да се заредят. Проверете връзката си и опитайте отново.',
			'liveTv.favoritesUpdateFailed' => 'Любимите не можаха да бъдат обновени. Проверете връзката си и опитайте отново.',
			'liveTv.joinSession' => 'Присъедини се към текуща сесия',
			'liveTv.watchFromStart' => ({required Object minutes}) => 'Гледай от началото (преди ${minutes} мин)',
			'liveTv.watchLive' => 'Гледай на живо',
			'liveTv.goToLive' => 'Към живото предаване',
			'liveTv.record' => 'Запис',
			'liveTv.recordEpisode' => 'Запиши епизод',
			'liveTv.recordSeries' => 'Запиши сериал',
			'liveTv.recordOptions' => 'Опции за запис',
			'liveTv.saveTo' => 'Запази в',
			'liveTv.recordings' => 'Записи',
			'liveTv.scheduledRecordings' => 'Планирани',
			'liveTv.recordingRules' => 'Правила за запис',
			'liveTv.noScheduledRecordings' => 'Няма планирани записи',
			'liveTv.manageRecording' => 'Управление на запис',
			'liveTv.cancelRecording' => 'Отмени запис',
			'liveTv.cancelRecordingTitle' => 'Да се отмени ли този запис?',
			'liveTv.cancelRecordingMessage' => ({required Object title}) => '${title} вече няма да се записва.',
			'liveTv.deleteRule' => 'Изтрий правило',
			'liveTv.deleteRuleTitle' => 'Да се изтрие ли правилото за запис?',
			'liveTv.deleteRuleMessage' => ({required Object title}) => 'Бъдещи епизоди на ${title} няма да се записват.',
			'liveTv.recordingScheduled' => 'Записът е планиран',
			'liveTv.alreadyScheduled' => 'Тази програма вече е планирана',
			'liveTv.dvrAdminRequired' => 'DVR настройките изискват администраторски акаунт',
			'liveTv.recordingFailed' => 'Записът не можа да бъде планиран',
			'liveTv.recordingTargetMissing' => 'Не може да се определи библиотеката за запис',
			'liveTv.recordNotAvailable' => 'Записът не е наличен за тази програма',
			'liveTv.recordingCancelled' => 'Записът е отменен',
			'liveTv.recordingRuleDeleted' => 'Правилото за запис е изтрито',
			'liveTv.processRecordingRules' => 'Преоцени правилата',
			'liveTv.recordingInProgress' => 'Записва се сега',
			'liveTv.recordingsCount' => ({required Object count}) => '${count} планирани',
			'liveTv.editRule' => 'Редактирай правило',
			'liveTv.editRuleAction' => 'Редактирай',
			'liveTv.recordingRuleUpdated' => 'Правилото за запис е обновено',
			'liveTv.guideReloadRequested' => 'Заявено е опресняване на ТВ програмата',
			'liveTv.guideReloadFailed' => 'ТВ програмата не можа да бъде презаредена',
			'liveTv.rulesProcessRequested' => 'Заявена е преоценка на правилата',
			'liveTv.rulesProcessFailed' => 'Правилата за записване не можаха да бъдат обработени отново',
			'liveTv.recordShow' => 'Запиши предаването',
			'liveTv.recordSettings.startEarly' => 'Започване по-рано (секунди)',
			'liveTv.recordSettings.endLate' => 'Приключване по-късно (секунди)',
			'liveTv.recordSettings.newOnly' => 'Само нови епизоди',
			'liveTv.recordSettings.anyChannel' => 'Записване от всеки канал',
			'liveTv.recordSettings.anyTime' => 'Записване по всяко време',
			'liveTv.recordSettings.skipInLibrary' => 'Пропускане на епизоди, които вече са в библиотеката',
			'liveTv.recordSettings.keepUpTo' => 'Епизоди за запазване',
			'liveTv.recordSettings.keepUpToHint' => '0 запазва всички епизоди',
			'liveTv.startingInMinutes' => ({required Object minutes}) => 'Започва след ${minutes} мин',
			'liveTv.dayAtTime' => ({required Object day, required Object time}) => '${day} в ${time}',
			'liveTv.invalidPlaybackData' => ({required Object product}) => '${product} върна невалидни данни за възпроизвеждане на телевизия на живо',
			'liveTv.failedToStartChannel' => 'Каналът на живо не можа да бъде пуснат',
			'liveTv.failedToBuildStreamUrl' => 'URL за потока не можа да бъде създаден',
			'liveTv.playbackStartFailed' => ({required Object reason}) => 'Каналът не можа да бъде стартиран: ${reason}',
			'liveTv.channelSwitchFailed' => ({required Object reason}) => 'Каналът не можа да бъде сменен: ${reason}',
			'collections.title' => 'Колекции',
			'collections.collection' => 'Колекция',
			'collections.empty' => 'Колекцията е празна',
			'collections.deleteCollection' => 'Изтрий колекция',
			'collections.deleteConfirm' => ({required Object title}) => 'Да се изтрие ли "${title}"? Това не може да бъде отменено.',
			'collections.deleted' => 'Колекцията е изтрита',
			'collections.deleteFailed' => 'Неуспешно изтриване на колекция',
			'collections.deleteFailedWithError' => ({required Object error}) => 'Неуспешно изтриване на колекция: ${error}',
			'collections.selectCollection' => 'Избери колекция',
			'collections.collectionName' => 'Име на колекция',
			'collections.enterCollectionName' => 'Въведете име на колекция',
			'collections.addedToCollection' => 'Добавено към колекция',
			'collections.errorAddingToCollection' => 'Неуспешно добавяне към колекция',
			'collections.created' => 'Колекцията е създадена',
			'collections.removeFromCollection' => 'Премахни от колекция',
			'collections.removeFromCollectionConfirm' => ({required Object title}) => 'Да се премахне ли "${title}" от тази колекция?',
			'collections.removedFromCollection' => 'Премахнато от колекция',
			'collections.removeFromCollectionFailed' => 'Неуспешно премахване от колекция',
			'collections.removeFromCollectionError' => ({required Object error}) => 'Грешка при премахване от колекция: ${error}',
			'collections.searchCollections' => 'Търсене на колекции...',
			'playlists.title' => 'Плейлисти',
			'playlists.playlist' => 'Плейлист',
			'playlists.noPlaylists' => 'Не са намерени плейлисти',
			'playlists.create' => 'Създай плейлист',
			'playlists.playlistName' => 'Име на плейлист',
			'playlists.enterPlaylistName' => 'Въведете име на плейлист',
			'playlists.delete' => 'Изтрий плейлист',
			'playlists.removeItem' => 'Премахни от плейлист',
			'playlists.smartPlaylist' => 'Умен плейлист',
			'playlists.itemCount' => ({required Object count}) => '${count} елемента',
			'playlists.oneItem' => '1 елемент',
			'playlists.emptyPlaylist' => 'Този плейлист е празен',
			'playlists.deleteConfirm' => 'Да се изтрие ли плейлистът?',
			'playlists.deleteMessage' => ({required Object name}) => 'Сигурни ли сте, че искате да изтриете "${name}"?',
			'playlists.created' => 'Плейлистът е създаден',
			'playlists.deleted' => 'Плейлистът е изтрит',
			'playlists.itemAdded' => 'Добавено към плейлист',
			'playlists.itemRemoved' => 'Премахнато от плейлист',
			'playlists.selectPlaylist' => 'Избери плейлист',
			'playlists.searchPlaylists' => 'Търсене в плейлисти...',
			'playlists.errorCreating' => 'Неуспешно създаване на плейлист',
			'playlists.errorDeleting' => 'Неуспешно изтриване на плейлист',
			'playlists.errorLoading' => 'Неуспешно зареждане на плейлисти',
			'playlists.errorAdding' => 'Неуспешно добавяне към плейлист',
			'playlists.errorReordering' => 'Неуспешно пренареждане на елемент в плейлиста',
			'playlists.errorRemoving' => 'Неуспешно премахване от плейлист',
			'music.classicView' => 'Класически',
			'music.vinylView' => 'Винил',
			'music.goToAlbum' => 'Към албума',
			'music.goToArtist' => 'Към изпълнителя',
			'music.instantMix' => 'Мигновен микс',
			'music.playNext' => 'Пусни следващото',
			'music.addToQueue' => 'Добави към опашката',
			'music.discNumber' => ({required Object n}) => 'Диск ${n}',
			'music.trackCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n, one: '${n} песен', other: '${n} песни', ), 
			'music.nowPlaying' => 'Сега се възпроизвежда',
			'music.playingFrom' => ({required Object title}) => 'Възпроизвеждане от ${title}',
			'music.queue' => 'Опашка',
			'music.clearQueue' => 'Изчисти опашката',
			'music.lyrics' => 'Текст на песента',
			'music.noLyrics' => 'Няма наличен текст на песента',
			'music.sleepTimer' => 'Таймер за заспиване',
			'music.sleepTimerEndOfTrack' => 'Край на песента',
			'music.sleepTimerMinutes' => ({required Object n}) => '${n} минути',
			'music.stopPlayback' => 'Спри възпроизвеждането',
			'music.previousTrack' => 'Предишна песен',
			'music.nextTrack' => 'Следваща песен',
			'music.repeat' => 'Повтаряне',
			'music.repeatAll' => 'Повтаряне на всички',
			'music.repeatOne' => 'Повтаряне на една',
			'music.instantMixNoServer' => 'Няма наличен сървър за незабавен микс',
			'music.instantMixFailed' => 'Мигновеният микс не можа да бъде зареден',
			'music.instantMixEmpty' => 'Мигновеният микс не върна песни',
			'music.noAudioUrl' => ({required Object track}) => 'Няма наличен URL за аудиото на ${track}',
			'music.discography.singlesAndEps' => 'Сингли и EP',
			'music.discography.live' => 'Концертни',
			'music.discography.compilations' => 'Компилации',
			'watchTogether.title' => 'Гледане заедно',
			'watchTogether.description' => 'Гледайте съдържание синхронизирано с приятели и семейство',
			'watchTogether.createRoom' => 'Създаване на стая',
			'watchTogether.creatingRoom' => 'Създаване на стая...',
			'watchTogether.joinRoom' => 'Присъединете се към стаята',
			'watchTogether.joiningRoom' => 'Присъединявам се към стаята...',
			'watchTogether.connecting' => 'Свързване...',
			'watchTogether.relayPublic' => 'Стаите използват публичните релета Open Watch Party.',
			'watchTogether.relayCustom' => ({required Object url}) => 'Стаите използват вашето реле на ${url}.',
			'watchTogether.recentRooms' => 'Скорошни стаи',
			'watchTogether.roomActions' => 'Действия в стаята',
			'watchTogether.renameRoom' => 'Преименувай стая',
			'watchTogether.removeRoom' => 'Премахни',
			'watchTogether.enterRoomCode' => 'Въведете 6-знаковия код от хоста.',
			'watchTogether.roomCode' => 'Код на стаята',
			'watchTogether.paste' => 'Залепете',
			'watchTogether.noCodeInClipboard' => 'Клипбордът не съдържа код на стая',
			'watchTogether.copyCode' => 'Копиране на код',
			'watchTogether.codeCopied' => 'Кодът на стаята е копиран',
			'watchTogether.shareInvite' => 'Споделете покана',
			'watchTogether.qrShare' => 'Споделяне на QR код',
			'watchTogether.qrHint' => 'Сканирайте с приложението Luroka, за да се присъедините към тази стая.',
			'watchTogether.phasePlaying' => 'Играя',
			'watchTogether.phasePaused' => 'На пауза',
			'watchTogether.phaseWaiting' => 'В очакване на всички',
			'watchTogether.inviteCopied' => 'Поканата е копирана. Поставете го в съобщение.',
			'watchTogether.inviteMessage' => ({required Object code}) => 'Присъединете се към стаята ми Watch Together в Luroka: luroka://watch?code=${code} — или отворете Watch Together и въведете ${code}.',
			'watchTogether.openSessionControls' => 'Отвори контролите за сесията „Гледане заедно“',
			'watchTogether.reconnecting' => 'Повторно свързване...',
			'watchTogether.reconnectingDescription' => 'Връзката прекъсна. Присъединявате се отново към стаята автоматично.',
			'watchTogether.connected' => 'Свързан',
			'watchTogether.disconnected' => 'Прекъсната връзка',
			'watchTogether.youAreHost' => 'Вие сте организаторът',
			'watchTogether.hostedBy' => ({required Object name}) => 'Домакин от ${name}',
			'watchTogether.hostControlsPlayback' => 'Организаторът управлява възпроизвеждането',
			'watchTogether.anyoneCanControl' => 'Всеки може да управлява възпроизвеждането',
			'watchTogether.roomLocked' => 'Стаята е заключена',
			'watchTogether.nowPlaying' => 'Сега се играе',
			'watchTogether.nothingPlaying' => 'Нищо не свири',
			'watchTogether.nothingPlayingHost' => 'Пуснете нещо от всяка библиотека, за да го споделите със стаята.',
			'watchTogether.nothingPlayingGuest' => 'Когато домакинът пусне нещо, то се отваря тук.',
			'watchTogether.notShareable' => 'Този видеоклип няма съответствие в каталога, така че само хора с достъп до същия сървър могат да го възпроизвеждат.',
			'watchTogether.searching' => 'Търся този видеоклип във вашите библиотеки...',
			'watchTogether.yourCopy' => 'Ваше копие',
			'watchTogether.sharingYourCopy' => 'Споделяте своето копие',
			'watchTogether.playingOtherLength' => ({required Object difference}) => 'Възпроизвеждане на вашето копие, ${difference}',
			'watchTogether.mismatchTitle' => 'Вашето копие е с различна дължина',
			'watchTogether.mismatchDescription' => ({required Object difference}) => 'Вашето най-близко копие е ${difference} от видеото на стаята. Може да е друга кройка или версия.',
			'watchTogether.playAnyway' => 'Играйте все пак',
			'watchTogether.chooseAnotherCopy' => 'Изберете друго копие',
			'watchTogether.dontPlay' => 'Не играй',
			'watchTogether.unavailableTitle' => 'Вие нямате това видео',
			'watchTogether.unavailableDescription' => 'Luroka не можа да го намери във вашите библиотеки. Изберете копие сами или потърсете отново.',
			'watchTogether.chooseCopy' => 'Изберете копие',
			'watchTogether.searchAgain' => 'Търсете отново',
			'watchTogether.noCandidates' => 'Няма намерени копия във вашите библиотеки.',
			'watchTogether.choiceFailed' => 'Това копие не можа да се възпроизведе за стаята',
			'watchTogether.lengthLonger' => ({required Object duration}) => '${duration} по-дълго',
			'watchTogether.lengthShorter' => ({required Object duration}) => '${duration} по-къс',
			'watchTogether.lengthSame' => 'Същата дължина',
			'watchTogether.lengthUnknown' => 'Неизвестна дължина',
			'watchTogether.joinCurrentPlayback' => 'Присъедини се към текущото възпроизвеждане',
			'watchTogether.joinCurrentPlaybackDescription' => 'Върнете се към това, което организаторът гледа в момента',
			'watchTogether.stopMedia' => 'Спрете видеото за всички',
			'watchTogether.syncOffset' => 'Синхронизирано отместване',
			'watchTogether.syncOffsetDescription' => 'Преместете видеоклипа си, ако се движи пред или зад стаята.',
			'watchTogether.offsetHint' => ({required Object difference}) => 'Вашето копие е ${difference} от видеото на стаята.',
			'watchTogether.applyDifference' => ({required Object offset}) => 'Използвайте ${offset}',
			'watchTogether.offsetMinusSecond' => '-1 с',
			'watchTogether.offsetMinusTenth' => '-100 ms',
			'watchTogether.offsetPlusTenth' => '+100 ms',
			'watchTogether.offsetPlusSecond' => '+1 сек',
			'watchTogether.participants' => 'Участници',
			'watchTogether.participantCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(n, one: '${n} участник', other: '${n} участници', ), 
			'watchTogether.hostBadge' => 'ОРГАНИЗАТОР',
			'watchTogether.nameYou' => ({required Object name}) => '${name} (Вие)',
			'watchTogether.playerIdle' => 'празен ход',
			'watchTogether.playerLoading' => 'Зарежда се',
			'watchTogether.playerReady' => 'Готови',
			'watchTogether.playerBuffering' => 'Буфериране',
			'watchTogether.matchSearching' => 'Търсене',
			'watchTogether.matchMatched' => 'Има видеото',
			'watchTogether.matchMismatched' => 'Различна дължина',
			'watchTogether.matchUnavailable' => 'Няма видеото',
			'watchTogether.participantOffset' => ({required Object offset}) => 'Отместване ${offset}',
			'watchTogether.makeHost' => 'Направи организатор',
			'watchTogether.makeHostQuestion' => 'Предаване на ролята на организатор?',
			'watchTogether.makeHostConfirm' => ({required Object name}) => '${name} ще управлява възпроизвеждането и ще води сесията за всички.',
			'watchTogether.transfer' => 'Предай',
			'watchTogether.removeParticipant' => 'Премахване от стаята',
			'watchTogether.removeParticipantQuestion' => ({required Object name}) => 'Премахване на ${name}?',
			'watchTogether.removeParticipantConfirm' => ({required Object name}) => '${name} напуска стаята. Те могат да се присъединят отново с кода, освен ако не заключите стаята.',
			'watchTogether.remove' => 'Премахнете',
			'watchTogether.roomSettings' => 'Настройки на стаята',
			'watchTogether.letEveryoneControl' => 'Нека всеки контролира възпроизвеждането',
			'watchTogether.lockRoom' => 'Стая за заключване',
			'watchTogether.lockRoomDescription' => 'Никой нов не може да се присъедини',
			'watchTogether.leaveRoom' => 'Напусни стаята',
			'watchTogether.leaveRoomQuestion' => 'Напускане на стаята?',
			'watchTogether.leaveRoomConfirm' => 'Можете да се присъедините отново с кода на стаята.',
			'watchTogether.leave' => 'Напусни',
			'watchTogether.endRoom' => 'Крайна стая',
			'watchTogether.endRoomQuestion' => 'Крайна стая?',
			'watchTogether.endRoomConfirm' => 'Това завършва стаята за всички.',
			'watchTogether.end' => 'Край',
			'watchTogether.playBlockedTitle' => 'Възпроизвеждането не стартира',
			'watchTogether.playBlockedDescription' => 'Натиснете възпроизвеждане, за да започнете да гледате със стаята.',
			'watchTogether.notices.pressedPlay' => ({required Object name}) => '${name} натисна възпроизвеждане',
			'watchTogether.notices.playbackStarted' => 'Възпроизвеждането започна',
			'watchTogether.notices.paused' => ({required Object name}) => '${name} постави на пауза',
			'watchTogether.notices.playbackPaused' => 'Възпроизвеждането е на пауза',
			'watchTogether.notices.jumpedTo' => ({required Object name, required Object position}) => '${name} скочи до ${position}',
			'watchTogether.notices.roomJumpedTo' => ({required Object position}) => 'Прескочи до ${position}',
			'watchTogether.notices.changedSpeed' => ({required Object name, required Object speed}) => '${name} промени скоростта на ${speed}',
			'watchTogether.notices.speedChanged' => ({required Object speed}) => 'Скоростта е зададена на ${speed}',
			'watchTogether.notices.startedMedia' => ({required Object name, required Object title}) => '${name} стартира ${title}',
			'watchTogether.notices.mediaStarted' => ({required Object title}) => 'Сега играе ${title}',
			'watchTogether.notices.stoppedMedia' => ({required Object name}) => '${name} спря видеото',
			'watchTogether.notices.mediaStopped' => 'Видеото спря',
			'watchTogether.notices.waitingFor' => ({required Object name}) => 'Изчакване на ${name}...',
			'watchTogether.notices.waitingForSomeone' => 'В очакване някой да настигне...',
			'watchTogether.notices.finished' => 'Готово',
			'watchTogether.notices.hostChangedTo' => ({required Object name}) => '${name} вече е организатор',
			'watchTogether.notices.youAreNowHost' => 'Вече сте организаторът',
			'watchTogether.notices.joined' => ({required Object name}) => '${name} се присъедини',
			'watchTogether.notices.left' => ({required Object name}) => '${name} напусна',
			'watchTogether.notices.controlRefused' => 'Само домакинът може да контролира възпроизвеждането',
			'watchTogether.notices.searchFailed' => 'Някои сървъри не можаха да бъдат търсени за видеото на стаята',
			'watchTogether.notices.playBlocked' => 'Натиснете възпроизвеждане, за да започнете',
			'watchTogether.notices.shareFailed' => 'Този видеоклип не можа да се сподели със стаята',
			'watchTogether.notices.notShared' => 'Изтеглените видеоклипове не се споделят със стаята',
			'watchTogether.notices.openFailed' => 'Видеото на стаята не можа да се отвори',
			'watchTogether.ended.ended' => 'Домакинът сложи край на стаята',
			'watchTogether.ended.kicked' => 'Бяхте премахнат от стаята',
			'watchTogether.ended.expired' => 'Стаята изтече',
			'watchTogether.ended.replaced' => 'Присъединихте се към тази стая на друго устройство',
			'watchTogether.ended.lost' => 'Загубена е връзката със стаята',
			'watchTogether.errors.invalidCode' => 'Това не е код на стаята. Кодовете имат 6 букви и цифри, без 0, 1, I, L или O.',
			'watchTogether.errors.roomNotFound' => 'Никоя стая няма този код. Може и да е свършило.',
			'watchTogether.errors.roomFull' => 'Тази стая е пълна.',
			'watchTogether.errors.roomLocked' => 'Домакинът заключи тази стая.',
			'watchTogether.errors.relayFull' => 'Watch Togement е заето в момента. Опитайте отново по-късно.',
			'watchTogether.errors.unreachable' => 'Не може да се достигне до релето за гледане заедно. Проверете връзката си.',
			'watchTogether.errors.rateLimited' => 'Твърде много опити. Изчакайте малко и опитайте отново.',
			'watchTogether.errors.clientBlocked' => 'Тази версия на Luroka не може да използва релето. Актуализирайте приложението.',
			'watchTogether.errors.forbidden' => 'Само домакинът може да направи това.',
			'watchTogether.errors.notInRoom' => 'Не си в стая.',
			'watchTogether.errors.alreadyInRoom' => 'Вече сте в стая.',
			'watchTogether.errors.resumeFailed' => 'Не можах да се присъединя отново към стаята.',
			'watchTogether.errors.unsupported' => 'Релето не поддържа това.',
			'watchTogether.errors.generic' => 'Нещо се обърка. Опитайте отново.',
			'watchTogether.untitledEpisode' => ({required Object number}) => 'Епизод ${number}',
			'downloads.title' => 'Изтегляния',
			'downloads.manage' => 'Управление',
			'downloads.tvShows' => 'ТВ сериали',
			'downloads.movies' => 'Филми',
			'downloads.music' => 'Музика',
			'downloads.tracksQueued' => ({required Object count}) => '${count} песни в опашката за изтегляне',
			'downloads.noDownloads' => 'Все още няма изтегляния',
			'downloads.noDownloadsDescription' => 'Изтегленото съдържание ще се показва тук за офлайн гледане',
			'downloads.downloadNow' => 'Изтегли',
			'downloads.deleteDownload' => 'Изтрий изтегляне',
			'downloads.retryDownload' => 'Опитай изтеглянето отново',
			'downloads.downloadQueued' => 'Изтеглянето е добавено в опашката',
			'downloads.downloadResumed' => 'Изтеглянето е възобновено',
			'downloads.serverErrorBitrate' => 'Грешка на сървъра: файлът може да надвишава лимита за отдалечен битрейт',
			'downloads.storageFull' => 'Изтеглянията бяха спрени, за да се запази свободното място. Освободете място или изберете друго място за изтегляне и опитайте отново.',
			'downloads.storageUnavailable' => 'Изтеглянията бяха спрени, защото наличното място не можа да бъде проверено. Проверете местоположението за изтегляне и опитайте отново.',
			'downloads.episodesQueued' => ({required Object count}) => '${count} епизода са добавени в опашката за изтегляне',
			'downloads.downloadDeleted' => 'Изтеглянето е изтрито',
			'downloads.deleteConfirm' => ({required Object title}) => 'Да се изтрие ли "${title}" от това устройство?',
			'downloads.deleteCollectionDownloads' => 'Изтриване на изтеглянията',
			'downloads.deleteCollectionDownloadsConfirm' => ({required Object title}) => 'Да се изтрие ли всяко изтегляне в „${title}“ от това устройство?',
			'downloads.collectionDownloadsDeleted' => 'Изтеглянията са изтрити',
			'downloads.cancelledDownloadTitle' => 'Отменено изтегляне',
			'downloads.cancelledDownloadMessage' => 'Това изтегляне беше отменено. Какво искате да направите?',
			'downloads.allEpisodesAlreadyDownloaded' => 'Всички епизоди вече са изтеглени',
			'downloads.resumeDownload' => 'Възобнови изтеглянето',
			'downloads.cancelledDownload' => 'Отменено изтегляне',
			'downloads.syncingFile' => ({required Object file, required Object status}) => '${file} (синхронизира се ${status})',
			'downloads.downloadedFileClickToComplete' => ({required Object file}) => '${file} е изтеглен — щракнете, за да завършите',
			'downloads.partialDownloadClickToComplete' => 'Частично изтеглено — щракнете, за да завършите',
			'downloads.deleting' => 'Изтриване...',
			'downloads.deletingWithProgress' => ({required Object title, required Object current, required Object total}) => 'Изтриване на ${title}... (${current} от ${total})',
			'downloads.queuedTooltip' => 'В опашката',
			'downloads.queuedFilesTooltip' => ({required Object files}) => 'В опашката: ${files}',
			'downloads.downloadingTooltip' => 'Изтегляне...',
			'downloads.downloadingFilesTooltip' => ({required Object files}) => 'Изтегляне на ${files}',
			'downloads.noDownloadsTree' => 'Няма изтегляния',
			'downloads.pauseAll' => 'Пауза на всички',
			'downloads.resumeAll' => 'Продължи всички',
			'downloads.retryAll' => 'Опитайте отново всички',
			'downloads.retryFailed' => 'Повторен опит за неуспешни изтегляния',
			'downloads.deleteAll' => 'Изтрий всички',
			'downloads.selectVersion' => 'Избери версия',
			'downloads.allEpisodes' => 'Всички епизоди',
			'downloads.unwatchedOnly' => 'Само негледани',
			'downloads.nextNUnwatched' => ({required Object count}) => 'Следващите ${count} негледани',
			'downloads.customAmount' => 'Друг брой...',
			'downloads.includeSpecials' => 'Включи специалните',
			'downloads.howManyEpisodes' => 'Колко епизода?',
			'downloads.invalidEpisodeCount' => 'Въведете валиден брой епизоди.',
			'downloads.keepSynced' => 'Поддържай синхронизирано',
			'downloads.downloadOnce' => 'Изтегли еднократно',
			'downloads.keepNUnwatched' => ({required Object count}) => 'Пази ${count} негледани',
			'downloads.editSyncRule' => 'Редактирай правило за синхронизация',
			'downloads.removeSyncRule' => 'Премахни правило за синхронизация',
			'downloads.removeSyncRuleConfirm' => ({required Object title}) => 'Да се спре ли синхронизацията за "${title}"? Изтеглените епизоди ще останат.',
			'downloads.removeListSyncRuleConfirm' => ({required Object title}) => 'Да спра ли синхронизирането на „${title}“?',
			'downloads.deleteSyncRuleDownloads' => 'Изтрий и свързаните изтегляния',
			'downloads.deleteSyncRuleDownloadsDescription' => 'Изтеглянията, използвани от друго правило за синхронизация или профил, ще бъдат запазени.',
			'downloads.syncRuleCreated' => ({required Object count}) => 'Правилото за синхронизация е създадено — запазват се ${count} негледани епизода',
			'downloads.syncRuleUpdated' => 'Правилото за синхронизация е обновено',
			'downloads.syncRuleRemoved' => 'Правилото за синхронизация е премахнато',
			'downloads.syncRuleAndDownloadsRemoved' => 'Правилото за синхронизация и свързаните изтегляния са премахнати',
			'downloads.syncRuleCleanupBusy' => 'Правилата за синхронизация в момента се обновяват. Опитайте отново след малко.',
			'downloads.syncRuleCleanupUnavailable' => 'Свързаните изтегляния не можаха да бъдат идентифицирани безопасно. Свържете се отново със сървъра и опитайте отново, или премахнете правилото, без да изтривате изтеглянията.',
			'downloads.syncedNewEpisodes' => ({required Object count, required Object title}) => 'Синхронизирани са ${count} нови епизода за ${title}',
			'downloads.activeSyncRules' => 'Правила за синхронизация',
			'downloads.noSyncRules' => 'Няма правила за синхронизация',
			'downloads.manageSyncRule' => 'Управление на синхронизацията',
			'downloads.editEpisodeCount' => 'Брой епизоди',
			'downloads.editSyncFilter' => 'Филтър за синхронизация',
			'downloads.syncAllItems' => 'Синхронизират се всички елементи',
			'downloads.syncUnwatchedItems' => 'Синхронизират се негледаните елементи',
			'downloads.syncRuleServerContext' => ({required Object server, required Object status}) => 'Сървър: ${server} • ${status}',
			'downloads.syncRuleAvailable' => 'Налично',
			'downloads.syncRuleOffline' => 'Офлайн',
			'downloads.syncRuleSignInRequired' => 'Изисква се вход',
			'downloads.syncRuleAccessDenied' => 'Достъпът е отказан',
			'downloads.syncRuleNotAvailableForProfile' => 'Не е налично за текущия профил',
			'downloads.syncRuleUnknownServer' => 'Неизвестен сървър',
			'downloads.syncRuleListCreated' => 'Правилото за синхронизация е създадено',
			'downloads.backgroundWarning.bannerBlocked' => 'Изтеглянията ще спрат, когато излезете от приложението',
			'downloads.backgroundWarning.bannerDegraded' => 'Изтеглянията във фонов режим може да бъдат ограничени',
			'downloads.backgroundWarning.bannerAction' => 'Подробности',
			'downloads.backgroundWarning.sheetTitle' => 'Изтеглянията във фонов режим са блокирани',
			'downloads.backgroundWarning.sheetTitleDegraded' => 'Изтеглянията във фонов режим може да бъдат ограничени',
			'downloads.backgroundWarning.sheetIntro' => 'Android не позволява на Luroka да изтегля надеждно във фонов режим.',
			'downloads.backgroundWarning.sheetIntroDegraded' => 'Устройството ви ограничава кога Luroka може да изтегля във фонов режим.',
			'downloads.backgroundWarning.reasonBackgroundRestricted' => 'Работата на Luroka във фонов режим е ограничена. Задайте използването на батерията или работата във фонов режим на „Без ограничения“.',
			'downloads.backgroundWarning.reasonStandbyRestricted' => 'Android е поставил Luroka в ограничено състояние на готовност. Задайте използването на батерията на „Без ограничения“.',
			'downloads.backgroundWarning.reasonDownloadChannelBlocked' => 'Известията за изтегляния са изключени, затова напредъкът и контролите може да не са достъпни.',
			'downloads.backgroundWarning.reasonNotificationsDisabled' => 'Известията са изключени. В Android 13 или по-нова версия те са необходими за продължителни изтегляния във фонов режим.',
			'downloads.backgroundWarning.reasonDataSaver' => '„Икономия на данни“ е включена и блокира изтеглянията във фонов режим през мобилни данни. Изтеглянията би трябвало да продължат през Wi-Fi.',
			'downloads.backgroundWarning.reasonOemUnknown' => 'Изтеглянията спираха многократно, докато Luroka беше във фонов режим. Проверете настройките за батерията или работата на Luroka във фонов режим.',
			'downloads.backgroundWarning.openSettings' => 'Отвори настройките',
			'downloads.backgroundWarning.stillNotWorking' => 'Помощ за конкретното устройство',
			'downloads.backgroundWarning.stillNotWorkingDescription' => 'Вижте стъпките за устройството си или изпратете лог от Настройки › Виж логовете, ако проблемът продължи.',
			'downloads.backgroundWarning.dialogTitle' => 'Изтеглянията може да не завършат',
			'downloads.backgroundWarning.dialogDownloadAnyway' => 'Изтегли въпреки това',
			'downloads.backgroundWarning.dialogFixFirst' => 'Първо отстрани проблема',
			'downloads.backgroundWarning.statusTile' => 'Изтегляния във фонов режим',
			'downloads.backgroundWarning.statusOk' => 'Разрешена е работа във фонов режим',
			'downloads.backgroundWarning.statusBlocked' => 'Блокирани от системните настройки',
			'downloads.backgroundWarning.statusDegraded' => 'Ограничени от системните настройки',
			'downloads.backgroundWarning.statusUnknown' => 'Все още не е проверено',
			'downloads.backgroundWarning.settingsUnavailable' => 'Системните настройки не можаха да се отворят на това устройство',
			'downloads.backgroundWarning.linkUnavailable' => 'dontkillmyapp.com не можа да се отвори на това устройство',
			'downloads.options' => 'Опции за изтеглянията',
			'downloads.groupings.library' => 'Библиотека',
			'downloads.groupings.collections' => 'Колекции',
			'downloads.unknownLibrary' => 'Неизвестна библиотека',
			'downloads.unknownShow' => 'Неизвестен сериал',
			'downloads.unknownSeason' => 'Неизвестен сезон',
			'downloads.unknownAlbum' => 'Неизвестен албум',
			'downloads.completedOfTotal' => ({required Object completed, required Object total}) => 'Завършени: ${completed}/${total}',
			'downloads.errorFileNotFound' => 'Файлът не е намерен (404)',
			'downloads.errorDownloadNotAllowed' => 'Сървърът не разрешава изтеглянето (403)',
			'downloads.errorDownloadFailed' => 'Изтеглянето е неуспешно',
			'downloads.errorDownloadFailedWithReason' => ({required Object reason}) => 'Изтеглянето е неуспешно: ${reason}',
			'downloads.errorHttpStatus' => ({required Object status}) => 'Изтеглянето е неуспешно (HTTP ${status})',
			'downloads.errorPostProcessing' => ({required Object reason}) => 'Последващата обработка е неуспешна: ${reason}',
			'downloads.reasonFileNotSaved' => 'файлът не можа да бъде запазен на това устройство',
			_ => null,
		} ?? switch (path) {
			'downloads.reasonCannotResume' => 'частичното изтегляне не можа да бъде продължено',
			'downloads.reasonDeviceStorageFull' => 'на това устройство няма свободно място',
			'downloads.notificationDownloading' => 'Изтегляне...',
			'downloads.notificationComplete' => 'Изтеглянето завърши',
			'downloads.notificationPaused' => 'Изтеглянето е на пауза',
			'shaders.title' => 'Шейдъри',
			'shaders.noShaderDescription' => 'Без видео подобрение',
			'shaders.nvscalerDescription' => 'Мащабиране на изображението чрез NVIDIA за по-рязко видео',
			'shaders.artcnnVariantNeutral' => 'Неутрален',
			'shaders.artcnnVariantDenoise' => 'Премахване на шум',
			'shaders.artcnnVariantDenoiseSharpen' => 'Премахване на шум + изостряне',
			'shaders.qualityFast' => 'Бързо',
			'shaders.qualityHQ' => 'Високо качество',
			'shaders.mode' => 'Режим',
			'shaders.importShader' => 'Импортирай шейдър',
			'shaders.customShaderDescription' => 'Персонален GLSL шейдър',
			'shaders.shaderImported' => 'Шейдърът е импортиран',
			'shaders.shaderImportFailed' => 'Неуспешно импортиране на шейдър',
			'shaders.deleteShader' => 'Изтрий шейдър',
			'shaders.deleteShaderConfirm' => ({required Object name}) => 'Да се изтрие ли "${name}"?',
			'companionRemote.title' => 'Дистанционно управление',
			'companionRemote.connectedTo' => ({required Object name}) => 'Връзка с ${name}',
			'companionRemote.unknownDevice' => 'Непознато устройство',
			'companionRemote.session.startingServer' => 'Стартиране на сървър за дистанционно управление...',
			'companionRemote.session.hostAddress' => 'Адрес на хоста',
			'companionRemote.session.connected' => 'Свързан',
			'companionRemote.session.serverRunning' => 'Сървърът за дистанционно управление е активен',
			'companionRemote.session.serverStopped' => 'Сървърът за дистанционно управление е спрян',
			'companionRemote.session.serverRunningDescription' => 'Мобилни устройства във вашата мрежа могат да се свързват с това приложение',
			'companionRemote.session.serverStoppedDescription' => 'Стартирайте сървъра, за да позволите на мобилни устройства да се свързват',
			'companionRemote.session.usePhoneToControl' => 'Използвайте мобилното си устройство, за да управлявате това приложение',
			'companionRemote.session.startServer' => 'Стартирай сървър',
			'companionRemote.session.stopServer' => 'Спри сървър',
			'companionRemote.session.minimize' => 'Минимизирай',
			'companionRemote.session.manualAddressHint' => 'Ръчен адрес за връзка:',
			'companionRemote.pairing.discoveryDescription' => 'Luroka устройства със същия Plex акаунт се показват тук',
			'companionRemote.pairing.hostAddressHint' => '192.168.1.100:48632',
			'companionRemote.pairing.connecting' => 'Свързване...',
			'companionRemote.pairing.searchingForDevices' => 'Търсене на устройства...',
			'companionRemote.pairing.noDevicesFound' => 'Не са намерени устройства във вашата мрежа',
			'companionRemote.pairing.noDevicesHint' => 'Отворете Luroka на настолен компютър и използвайте същата Wi-Fi мрежа',
			'companionRemote.pairing.availableDevices' => 'Налични устройства',
			'companionRemote.pairing.manualConnection' => 'Ръчно свързване',
			'companionRemote.pairing.cryptoInitFailed' => 'Не може да се стартира защитена връзка. Първо влезте в Plex.',
			'companionRemote.pairing.validationHostRequired' => 'Моля, въведете адрес на хоста',
			'companionRemote.pairing.validationHostFormat' => 'Форматът трябва да е IP:port (напр. 192.168.1.100:48632)',
			'companionRemote.pairing.connectionTimedOut' => 'Връзката изтече. Използвайте една и съща мрежа на двете устройства.',
			'companionRemote.pairing.sessionNotFound' => 'Устройството не е намерено. Уверете се, че Luroka работи на хоста.',
			'companionRemote.pairing.authFailed' => 'Удостоверяването е неуспешно. Двете устройства трябва да използват същия Plex акаунт.',
			'companionRemote.pairing.failedToConnect' => ({required Object error}) => 'Неуспешно свързване: ${error}',
			'companionRemote.remote.disconnectConfirm' => 'Искате ли да прекъснете връзката с дистанционната сесия?',
			'companionRemote.remote.reconnecting' => 'Повторно свързване...',
			'companionRemote.remote.attemptOf' => ({required Object current}) => 'Опит ${current} от 5',
			'companionRemote.remote.retryNow' => 'Опитай сега',
			'companionRemote.remote.tabRemote' => 'Дистанционно',
			'companionRemote.remote.tabPlay' => 'Пускане',
			'companionRemote.remote.tabMore' => 'Още',
			'companionRemote.remote.menu' => 'Меню',
			'companionRemote.remote.tabNavigation' => 'Навигация с Tab',
			'companionRemote.remote.tabDiscover' => 'Открий',
			'companionRemote.remote.tabLibraries' => 'Библиотеки',
			'companionRemote.remote.tabSearch' => 'Търсене',
			'companionRemote.remote.tabDownloads' => 'Изтегляния',
			'companionRemote.remote.tabSettings' => 'Настройки',
			'companionRemote.remote.previous' => 'Предишен',
			'companionRemote.remote.playPause' => 'Пускане/пауза',
			'companionRemote.remote.next' => 'Следващ',
			'companionRemote.remote.seekBack' => 'Назад',
			'companionRemote.remote.stop' => 'Стоп',
			'companionRemote.remote.seekForward' => 'Напред',
			'companionRemote.remote.volume' => 'Звук',
			'companionRemote.remote.volumeDown' => 'Надолу',
			'companionRemote.remote.volumeUp' => 'Нагоре',
			'companionRemote.remote.fullscreen' => 'Цял екран',
			'companionRemote.remote.subtitles' => 'Субтитри',
			'companionRemote.remote.audio' => 'Аудио',
			'companionRemote.remote.searchHint' => 'Търсене на настолен компютър...',
			'companionRemote.errors.noNetworkInterface' => 'Не е намерен мрежов интерфейс',
			'companionRemote.errors.authenticationFailed' => 'Неуспешно удостоверяване',
			'companionRemote.errors.serverStartFailed' => ({required Object error}) => 'Неуспешно стартиране на сървъра за дистанционно управление: ${error}',
			'companionRemote.errors.commandFailed' => ({required Object error}) => 'Неуспешно изпращане на команда за дистанционно управление: ${error}',
			'companionRemote.errors.joinTimedOut' => 'Времето за присъединяване към сесията изтече',
			'companionRemote.errors.failedToConnectAnyAddress' => 'Неуспешно свързване към който и да е адрес',
			'companionRemote.errors.connectionLostAfterAttempts' => ({required Object attempts}) => 'Връзката е загубена след ${attempts} опита',
			'companionRemote.errors.connectionLost' => 'Връзката е загубена',
			'companionRemote.closedBeforeAuth' => 'Връзката беше затворена преди удостоверяването',
			'videoSettings.playbackSpeed' => 'Скорост на възпроизвеждане',
			'videoSettings.normalSpeed' => 'Нормална',
			'videoSettings.sleepTimerActive' => ({required Object duration}) => 'Активен (${duration})',
			'videoSettings.zoom' => 'Мащаб',
			'videoSettings.sleepTimer' => 'Таймер за заспиване',
			'videoSettings.audioSync' => 'Синхронизация на аудио',
			'videoSettings.resyncPlayback' => 'Повторно синхронизиране',
			'videoSettings.resyncPlaybackDescription' => 'Обновяване на звука и видеото на текущата позиция',
			'videoSettings.resyncPlaybackDone' => 'Заявен е нов синхрон',
			'videoSettings.resyncPlaybackFailed' => 'Неуспешно синхронизиране',
			'videoSettings.subtitleSync' => 'Синхронизация на субтитри',
			'videoSettings.hdr' => 'HDR',
			'videoSettings.hdrUnsupported' => 'HDR не е наличен тук — този композитор на работния плот или видеоизходът не може да го предава.',
			'videoSettings.hdrToneMapping' => 'Тонално преобразуване на HDR',
			'videoSettings.hdrToneMappingCompositor' => 'Композитор',
			'videoSettings.hdrToneMappingCompositorDescription' => 'Предава HDR метаданните на източника без промяна и оставя композитора на работния плот да извърши тоналното преобразуване.',
			'videoSettings.hdrToneMappingPlayer' => 'Плейър',
			'videoSettings.hdrToneMappingPlayerDescription' => 'Извършва тоналното преобразуване в плейъра според пиковата яркост на дисплея, след което указва резултата на композитора.',
			'videoSettings.hdrToneMappingFailed' => 'Тоналното преобразуване на HDR не можа да бъде променено — предишният режим остава активен.',
			'videoSettings.audioOutput' => 'Аудио изход',
			'videoSettings.performanceOverlay' => 'Оверлей за производителност',
			'videoSettings.audioOutputDolbyAtmos' => 'Dolby Atmos',
			'videoSettings.audioOutputDolbyAudio' => 'Dolby Audio',
			'videoSettings.audioOutputSurround' => 'Съраунд',
			'videoSettings.audioOutputSpatial' => 'Пространствено аудио',
			'videoSettings.audioOutputStereo' => 'Стерео',
			'videoSettings.audioNormalization' => 'Нормализиране на силата на звука',
			'videoSettings.audioNormalizationDisablesPassthrough' => 'Декодира аудиото до PCM; директното предаване е изключено, докато това е включено',
			'performanceOverlay.color' => 'Цвят',
			'performanceOverlay.performance' => 'Производителност',
			'performanceOverlay.buffer' => 'Буфер',
			'performanceOverlay.app' => 'Приложение',
			'performanceOverlay.decoder' => 'Декодер',
			'performanceOverlay.rawDecoder' => 'Суров декодер',
			'performanceOverlay.tunneling' => 'Тунелиране',
			'performanceOverlay.passthrough' => 'Директно предаване',
			'performanceOverlay.aspect' => 'Съотношение',
			'performanceOverlay.rotation' => 'Завъртане',
			'performanceOverlay.dvSource' => 'DV източник',
			'performanceOverlay.dvPath' => 'DV път',
			'performanceOverlay.dvRouteDecoder' => 'Dolby Vision декодер',
			'performanceOverlay.dvRouteDecoderP81' => 'Dolby Vision декодер (P7→8.1)',
			'performanceOverlay.dvRouteBaseLayer' => 'Основен слой',
			'performanceOverlay.dvRouteBaseLayerHdr10' => 'HDR10 основен слой',
			'performanceOverlay.dvRouteBaseLayerHlg' => 'HLG основен слой',
			'performanceOverlay.dvRouteBaseLayerSdr' => 'SDR основен слой',
			'performanceOverlay.dvRouteReshaped' => 'RPU преоформен (gpu-next)',
			'performanceOverlay.p7Conversion' => 'P7 конв.',
			'performanceOverlay.sampleRate' => 'Честота',
			'performanceOverlay.pixelFormat' => 'Пикселен формат',
			'performanceOverlay.hwFormat' => 'HW формат',
			'performanceOverlay.matrix' => 'Матрица',
			'performanceOverlay.primaries' => 'Основни цветове',
			'performanceOverlay.transfer' => 'Трансфер',
			'performanceOverlay.renderFps' => 'FPS при изобразяване',
			'performanceOverlay.displayFps' => 'FPS на дисплея',
			'performanceOverlay.avSync' => 'A/V синхр.',
			'performanceOverlay.dropped' => 'Пропуснати кадри',
			'performanceOverlay.dvRpus' => 'DV RPU',
			'performanceOverlay.dvRpuAverage' => 'Средно DV RPU',
			'performanceOverlay.dvSampleAverage' => 'Средно DV семпл',
			'performanceOverlay.maxLuma' => 'Макс. яркост',
			'performanceOverlay.minLuma' => 'Мин. яркост',
			'performanceOverlay.maxCll' => 'MaxCLL',
			'performanceOverlay.maxFall' => 'MaxFALL',
			'performanceOverlay.cacheUsed' => 'Използван кеш',
			'performanceOverlay.cacheLimit' => 'Лимит на кеша',
			'performanceOverlay.speed' => 'Скорост',
			'performanceOverlay.player' => 'Плеър',
			'performanceOverlay.memory' => 'Памет',
			'performanceOverlay.uiFps' => 'FPS на интерфейса',
			'performanceOverlay.fps' => 'FPS',
			'performanceOverlay.decoderAndroidHw' => 'Android HW',
			'performanceOverlay.decoderNvidiaHw' => 'NVIDIA HW',
			'performanceOverlay.decoderQualcommHw' => 'Qualcomm HW',
			'performanceOverlay.decoderMediatekHw' => 'MediaTek HW',
			'performanceOverlay.decoderExynosHw' => 'Exynos HW',
			'performanceOverlay.decoderSoftware' => 'Софтуерен',
			'performanceOverlay.decoderHardware' => 'Хардуерен',
			'performanceOverlay.tunnelingActive' => 'Активно',
			'performanceOverlay.dvRpuFailed' => ({required Object converted, required Object failures}) => '${converted} (неуспешни: ${failures})',
			'externalPlayer.title' => 'Външен плеър',
			'externalPlayer.useExternalPlayer' => 'Използвай външен плеър',
			'externalPlayer.useExternalPlayerDescription' => 'Отваряй видеата в друго приложение',
			'externalPlayer.selectPlayer' => 'Избери плейър',
			'externalPlayer.customPlayers' => 'Потребителски плейъри',
			'externalPlayer.systemDefault' => 'Системен по подразбиране',
			'externalPlayer.addCustomPlayer' => 'Добави потребителски плейър',
			'externalPlayer.playerName' => 'Име на плейъра',
			'externalPlayer.playerNameHint' => 'Моят плеър',
			'externalPlayer.playerCommand' => 'Команда',
			'externalPlayer.playerPackage' => 'Име на пакет',
			'externalPlayer.playerUrlScheme' => 'URL схема',
			'externalPlayer.off' => 'Изключено',
			'externalPlayer.launchFailed' => 'Неуспешно отваряне на външен плеър',
			'externalPlayer.appNotInstalled' => ({required Object name}) => '${name} не е инсталиран',
			'externalPlayer.playInExternalPlayer' => 'Пусни във външен плеър',
			'metadataEdit.editMetadata' => 'Редактирай...',
			'metadataEdit.screenTitle' => 'Редактиране на метаданни',
			'metadataEdit.basicInfo' => 'Основна информация',
			'metadataEdit.artwork' => 'Обложка',
			'metadataEdit.advancedSettings' => 'Разширени настройки',
			'metadataEdit.title' => 'Заглавие',
			'metadataEdit.sortTitle' => 'Заглавие за сортиране',
			'metadataEdit.originalTitle' => 'Оригинално заглавие',
			'metadataEdit.releaseDate' => 'Дата на излизане',
			'metadataEdit.contentRating' => 'Възрастов рейтинг',
			'metadataEdit.studio' => 'Студио',
			'metadataEdit.tagline' => 'Слоган',
			'metadataEdit.summary' => 'Резюме',
			'metadataEdit.poster' => 'Постер',
			'metadataEdit.background' => 'Фон',
			'metadataEdit.logo' => 'Лого',
			'metadataEdit.squareArt' => 'Квадратно изображение',
			'metadataEdit.selectPoster' => 'Избери постер',
			'metadataEdit.selectBackground' => 'Избери фон',
			'metadataEdit.selectLogo' => 'Избери лого',
			'metadataEdit.selectSquareArt' => 'Избери квадратно изображение',
			'metadataEdit.fromUrl' => 'От URL',
			'metadataEdit.uploadFile' => 'Качи файл',
			'metadataEdit.enterImageUrl' => 'Въведете URL на изображение',
			'metadataEdit.imageUrl' => 'URL на изображение',
			'metadataEdit.metadataUpdated' => 'Метаданните са обновени',
			'metadataEdit.metadataUpdateFailed' => 'Неуспешно обновяване на метаданни',
			'metadataEdit.artworkUpdated' => 'Обложката е обновена',
			'metadataEdit.artworkUpdateFailed' => 'Неуспешно обновяване на обложката',
			'metadataEdit.noArtworkAvailable' => 'Няма налична обложка',
			'metadataEdit.artworkOption' => ({required Object index}) => 'Вариант за обложка ${index}',
			'metadataEdit.selectedArtworkOption' => ({required Object index}) => 'Вариант за обложка ${index}, избран',
			'metadataEdit.notSet' => 'Не е зададено',
			'metadataEdit.libraryDefault' => 'По подразбиране за библиотеката',
			'metadataEdit.accountDefault' => 'По подразбиране за акаунта',
			'metadataEdit.seriesDefault' => 'По подразбиране за сериала',
			'metadataEdit.episodeSorting' => 'Сортиране на епизоди',
			'metadataEdit.oldestFirst' => 'Най-старите първо',
			'metadataEdit.newestFirst' => 'Най-новите първо',
			'metadataEdit.keep' => 'Запазвай',
			'metadataEdit.allEpisodes' => 'Всички епизоди',
			'metadataEdit.latestEpisodes' => ({required Object count}) => '${count} последни епизода',
			'metadataEdit.latestEpisode' => 'Последен епизод',
			'metadataEdit.episodesAddedPastDays' => ({required Object count}) => 'Епизоди, добавени през последните ${count} дни',
			'metadataEdit.deleteAfterPlaying' => 'Изтрий епизодите след възпроизвеждане',
			'metadataEdit.never' => 'Никога',
			'metadataEdit.afterADay' => 'След един ден',
			'metadataEdit.afterAWeek' => 'След една седмица',
			'metadataEdit.afterAMonth' => 'След един месец',
			'metadataEdit.onNextRefresh' => 'При следващо опресняване',
			'metadataEdit.seasons' => 'Сезони',
			'metadataEdit.show' => 'Покажи',
			'metadataEdit.hide' => 'Скрий',
			'metadataEdit.episodeOrdering' => 'Подредба на епизодите',
			'metadataEdit.tmdbAiring' => 'The Movie Database (по излъчване)',
			'metadataEdit.tvdbAiring' => 'TheTVDB (по излъчване)',
			'metadataEdit.tvdbAbsolute' => 'TheTVDB (абсолютна подредба)',
			'metadataEdit.metadataLanguage' => 'Език на метаданните',
			'metadataEdit.useOriginalTitle' => 'Използвай оригиналното заглавие',
			'metadataEdit.preferredAudioLanguage' => 'Предпочитан аудио език',
			'metadataEdit.preferredSubtitleLanguage' => 'Предпочитан език за субтитри',
			'metadataEdit.subtitleMode' => 'Режим за автоматичен избор на субтитри',
			'metadataEdit.manuallySelected' => 'Ръчно избрани',
			'metadataEdit.shownWithForeignAudio' => 'Показване при чуждоезично аудио',
			'metadataEdit.alwaysEnabled' => 'Винаги включени',
			'metadataEdit.tags' => 'Тагове',
			'metadataEdit.addTag' => 'Добави таг',
			'metadataEdit.genre' => 'Жанр',
			'metadataEdit.director' => 'Режисьор',
			'metadataEdit.writer' => 'Сценарист',
			'metadataEdit.producer' => 'Продуцент',
			'metadataEdit.country' => 'Държава',
			'metadataEdit.collection' => 'Колекция',
			'metadataEdit.label' => 'Етикет',
			'metadataEdit.quickTag' => 'Бърз таг...',
			'matchScreen.match' => 'Съпостави...',
			'matchScreen.fixMatch' => 'Поправи съвпадение...',
			'matchScreen.unmatch' => 'Премахни съвпадение',
			'matchScreen.unmatchConfirm' => 'Да се изчисти ли това съвпадение? Plex ще го третира като несъпоставено, докато не бъде съпоставено отново.',
			'matchScreen.unmatchSuccess' => 'Съвпадението на елемента е премахнато',
			'matchScreen.unmatchFailed' => 'Неуспешно премахване на съвпадението на елемента',
			'matchScreen.matchApplied' => 'Съвпадението е приложено',
			'matchScreen.matchFailed' => 'Неуспешно прилагане на съвпадение',
			'matchScreen.titleHint' => 'Заглавие',
			'matchScreen.yearHint' => 'Година',
			'matchScreen.search' => 'Търсене',
			'matchScreen.noMatchesFound' => 'Няма намерени съвпадения',
			'serverTasks.title' => 'Задачи на сървъра',
			'serverTasks.failedToLoad' => 'Неуспешно зареждане на задачи',
			'serverTasks.noTasks' => 'Няма изпълняващи се задачи',
			'trakt.title' => 'Trakt',
			'trakt.connected' => 'Свързан',
			'trakt.connectedAs' => ({required Object username}) => 'Свързан като @${username}',
			'trakt.disconnectConfirm' => 'Да се прекъсне ли Trakt акаунтът?',
			'trakt.disconnectConfirmBody' => 'Luroka ще спре да изпраща събития към Trakt. Можете да се свържете отново по всяко време.',
			'trakt.scrobble' => 'Скроблиране в реално време',
			'trakt.scrobbleDescription' => 'Изпращай събития за пускане, пауза и спиране към Trakt по време на възпроизвеждане.',
			'trakt.watchedSync' => 'Синхронизирай статус гледано',
			'trakt.watchedSyncDescription' => 'Когато маркирате елементи като гледани в Luroka, те се маркират и в Trakt.',
			'mdblistShelves.pasteFromPhone' => 'Поставяне от телефона',
			'mdblistShelves.pasteOnPhone' => 'Поставете връзката към MDBList в дистанционното управление на телефона.',
			'mdblistShelves.connectFromPhone' => 'Отворете дистанционното управление на телефона и изберете този телевизор. Използвайте същата Wi-Fi мрежа.',
			'mdblistShelves.scanFromPhone' => 'Отворете дистанционното управление на телефона и сканирайте този код. Използвайте същата Wi-Fi мрежа.',
			'mdblistShelves.scanTvCode' => 'Сканиране на кода на телевизора',
			'mdblistShelves.invalidTvCode' => 'Това не е код за дистанционното управление. Сканирайте кода на телевизора.',
			'mdblistShelves.cameraUnavailable' => 'Камерата не е достъпна. Разрешете достъп до нея в настройките на телефона.',
			'mdblistShelves.title' => 'Рафтове от MDBList',
			'mdblistShelves.addLink' => 'Добави връзка от MDBList',
			'mdblistShelves.invalidLink' => 'Въведи връзка към списък от mdblist.com.',
			'mdblistShelves.loadFailed' => 'Списъкът от MDBList не можа да се зареди.',
			'mdblistShelves.imdb' => 'Използвай списък от IMDb',
			'mdblistShelves.imdbHelp' => 'За да запазиш списъка си в IMDb личен, експортирай го като CSV и го импортирай в настройките на MDBList в секцията за импортиране от други услуги. За периодично обновяване добави публичен списък от IMDb в Моите списъци → Външни списъци. После обнови тази страница.',
			'mdblistShelves.importCsv' => 'Указания за импорт на CSV',
			'mdblistShelves.external' => 'Външни списъци',
			'seerr.yourRequest' => 'Вашата заявка',
			'seerr.statusApproved' => 'Одобрена',
			'seerr.editSeasons' => 'Редактиране на сезони',
			'seerr.cancelRequest' => 'Отказ на заявката',
			'seerr.cancelRequestConfirm' => 'Да се отмени ли тази заявка в Seerr?',
			'seerr.retryRequest' => 'Повтори заявката',
			'seerr.openInSeerr' => 'Отвори в Seerr',
			'seerr.copySeerrLink' => 'Копирай връзката',
			'seerr.checkLibrariesAgain' => 'Провери библиотеките ми отново',
			'seerr.cantReachSeerr' => 'Няма връзка със Seerr',
			'seerr.requestDeclined' => 'Отхвърлена',
			'seerr.requestFailedStatus' => 'Заявката е неуспешна',
			'seerr.requestChanged' => 'Заявката е променена в Seerr. Провери състоянието и опитай отново.',
			'seerr.requestChangeFailed' => 'Заявката не се обнови',
			'seerr.myRequests' => 'Моите заявки',
			'seerr.readyToWatch' => 'Готово за гледане',
			'seerr.newReadyRequests' => ({required Object count}) => '${count} нови',
			'seerr.clearReady' => 'Изчисти списъка с готови',
			'seerr.showCleared' => 'Покажи изчистените',
			'seerr.restoreCleared' => 'Възстанови изчистените',
			'seerr.showArchived' => 'Покажи архивираните',
			'seerr.archiveRequest' => 'Архивирай',
			'seerr.archiveCompleted' => 'Архивирай приключените заявки',
			'seerr.archiveCompletedConfirm' => 'Да се преместят ли готовите, отказаните и неуспешните заявки в архива? Можеш да ги възстановиш по всяко време.',
			'seerr.restoreRequest' => 'Възстанови',
			'seerr.awaitingApproval' => 'Чака одобрение',
			'seerr.needsAttention' => 'Изисква внимание',
			'seerr.searchAndRequest' => 'Търси и заяви в Seerr',
			'seerr.availableInSeerr' => 'Налично според Seerr',
			'seerr.notInYourLibraries' => 'Според Seerr заглавието е налично, но не е намерено в библиотеките ви. Състоянието може да е остаряло.',
			'seerr.requestHistoryFailed' => 'Заявките ти не се заредиха',
			'seerr.noMyRequests' => 'Няма заявки за показване',
			'seerr.readyNotifications' => 'Известия за готови заглавия',
			'seerr.readyNotificationsDenied' => 'Разрешете известията за Luroka в настройките на телефона си.',
			'seerr.watchNow' => 'Гледай сега',
			'seerr.requestIsReady' => ({required Object title}) => 'Заявката ти е готова: ${title}',
			'seerr.title' => 'Seerr',
			'seerr.connectTitle' => 'Свързване със Seerr',
			'seerr.serverUrl' => 'URL на сървъра',
			'seerr.serverUrlHelper' => 'Адресът на твоята Seerr инстанция',
			'seerr.checkServer' => 'Продължи',
			'seerr.signInWithJellyfin' => 'Вход с Jellyfin',
			'seerr.signInWithEmby' => 'Вход с Emby',
			'seerr.signInWithLocal' => 'Използвай локален акаунт',
			'seerr.email' => 'Имейл',
			'seerr.noSignInMethods' => 'Тази Seerr инстанция не предлага метод за вход, който Luroka поддържа.',
			'seerr.instance' => 'Инстанция',
			'seerr.disconnectConfirm' => 'Да се прекъсне ли Seerr?',
			'seerr.disconnectConfirmBody' => 'Luroka ще забрави тази Seerr инстанция. Можете да се свържете отново по всяко време.',
			'seerr.request' => 'Заяви',
			'seerr.request4k' => 'Заяви в 4K',
			'seerr.seasons' => 'Сезони',
			'seerr.allSeasons' => 'Всички сезони',
			'seerr.chooseEpisodes' => 'Избери епизоди',
			'seerr.nextEpisode' => 'Следващият липсващ епизод',
			'seerr.nextFiveEpisodes' => 'Следващите 5 липсващи епизода',
			'seerr.episodeSelectionCount' => ({required Object episodes}) => 'Избрани: ${episodes}',
			'seerr.episodeSelectionEstimate' => ({required Object episodes}) => 'Избрани: около ${episodes}',
			'seerr.largeEpisodeRequest' => ({required Object limit}) => 'Заявката включва повече от ${limit} епизода. Можеш да продължиш или да избереш по-малко.',
			'seerr.episodesSelected' => ({required Object episodes}) => 'Избрани епизоди: ${episodes}',
			'seerr.requestEpisodes' => 'Заяви епизоди',
			'seerr.episodeListFailed' => 'Епизодите за този сезон не можаха да се заредят.',
			'seerr.episodeRequestsUnavailable' => 'Този сървър не позволява заявки за отделни епизоди.',
			'seerr.episodeTitleNotMatched' => 'Сериалът няма TMDB идентификатор. Опитай да го намериш чрез търсенето в Seerr.',
			'seerr.seasonEpisode' => ({required Object season, required Object episode}) => 'Сезон ${season}, епизод ${episode}',
			'seerr.advancedOptions' => 'Разширени',
			'seerr.destinationServer' => 'Целеви сървър',
			'seerr.qualityProfile' => 'Профил за качество',
			'seerr.rootFolder' => 'Основна папка',
			'seerr.languageProfile' => 'Езиков профил',
			'seerr.tags' => 'Етикети',
			'seerr.noTags' => 'Няма етикети',
			'seerr.defaultOption' => ({required Object name}) => '${name} (по подразбиране)',
			'seerr.animeNote' => 'Този сериал е аниме.',
			'seerr.requestSubmitted' => 'Заявката е изпратена',
			'seerr.requestFailed' => ({required Object error}) => 'Заявката се провали: ${error}',
			'seerr.requestsLoadFailed' => 'Неуспешно зареждане на опциите за заявка',
			'seerr.nothingToRequest' => 'Всичко вече е налично или заявено.',
			'seerr.statusAvailable' => 'Налично',
			'seerr.statusPartiallyAvailable' => 'Частично налично',
			'seerr.notifyMe' => 'Извести ме при наличност',
			'seerr.notificationsOn' => 'Известията са включени',
			'seerr.alreadyRequested' => 'Вече е заявено',
			'seerr.monitoring' => 'Това заглавие се следи. Ще ви известим в Luroka, когато се появи в библиотеката ви.',
			'seerr.watchingAvailability' => 'Следени за наличност',
			'seerr.stopWatching' => 'Спиране на известията',
			'seerr.requestMissing' => 'Заяви липсващите сезони',
			'seerr.requestAgain' => 'Заяви отново',
			'seerr.watchFailed' => 'Известията не бяха обновени.',
			'seerr.statusRequested' => 'Заявено',
			'seerr.statusProcessing' => 'Обработва се',
			'seerr.statusBlocklisted' => 'В списъка с блокирани',
			'seerr.couldNotReach' => ({required Object url, required Object error}) => 'Неуспешна връзка с ${url}: ${error}',
			'seerr.noInstanceAtUrl' => ({required Object url, required Object status}) => 'На ${url} няма инстанция на Seerr (HTTP ${status})',
			'seerr.behindAuthProxy' => 'Вместо Seerr отговори удостоверяващ обратен прокси (SSO или HTTP удостоверяване). Luroka не може да влезе през него: настройте пътя /api/v1 на Seerr да заобикаля проксито за това приложение или използвайте адрес, който достига Seerr директно.',
			'seerr.invalidUrl' => 'Въведете адрес на сървър като https://seerr.example.com',
			'seerr.quickConnectUnsupported' => 'Тази Seerr инстанция не поддържа Quick Connect. Изисква се Seerr 3.4 или по-нова версия.',
			'seerr.notInitialized' => 'Тази инстанция на Seerr не е завършила първоначалната настройка',
			'seerr.noPlexTokenForReauth' => 'Няма наличен Plex токен за повторен вход',
			'seerr.noStoredCredentials' => 'Няма запазени данни за повторен вход',
			'seerr.signInRejected' => 'Входът беше отхвърлен',
			'seerr.noSessionCookie' => 'Seerr не издаде бисквитка за сесията',
			'seerr.freshCookieRejected' => 'Seerr отхвърли новата бисквитка за сесията',
			'seerr.noUserInformation' => 'Seerr не върна информация за потребителя',
			'seerr.sessionRejectedAfterReauth' => 'Сесията беше отхвърлена след повторния вход',
			'seerr.permissionDenied' => 'Seerr отказа това действие: акаунтът ви вече няма необходимото разрешение',
			'seerr.permissionRevoked' => 'Вече нямате разрешение да заявявате това',
			'services.title' => 'Услуги',
			'services.hubSubtitle' => 'Синхронизирай прогреса на гледане и заявявай нови заглавия.',
			'services.discoverySection' => 'Откриване и заявки',
			'services.trackingSection' => 'Проследяване и списъци',
			'services.seerrDescription' => 'Намирайте филми и сериали и изпращайте заявки от вашия Seerr сървър.',
			'services.tmdbDescription' => 'Откривайте филми и сериали, постери, оценки и подробности.',
			'services.traktDescription' => 'Проследявайте филми и сериали, синхронизирайте статуса на гледане и управлявайте списъка си за гледане.',
			'services.malDescription' => 'Поддържайте списъка си с аниме и напредъка на гледане синхронизирани.',
			'services.anilistDescription' => 'Следете аниме и синхронизирайте напредъка си с AniList.',
			'services.simklDescription' => 'Проследявайте филми, сериали и аниме със Simkl.',
			'services.mdblistDescription' => 'Свържете списъците и оценките си за филми в MDBList.',
			'services.connectionIntro' => ({required Object service}) => 'Свържете ${service} с текущия си профил в Luroka. Можете да управлявате връзката и настройките ѝ тук по всяко време.',
			'services.connectService' => ({required Object service}) => 'Свързване с ${service}',
			'services.seerrConnectDescription' => 'Свържете своя Seerr сървър, за да откривате и заявявате филми и сериали от Luroka.',
			'services.seerrServerStep' => 'Въведете адреса, с който отваряте Seerr. Ще проверим кои начини за вход поддържа сървърът ви.',
			'services.seerrSignInStep' => 'Изберете начин за вход, поддържан от сървъра ви.',
			'services.integrations' => 'Интеграции',
			'services.notConnected' => 'Няма връзка',
			'services.connectedAs' => ({required Object username}) => 'Свързан като @${username}',
			'services.scrobble' => 'Проследявай прогреса автоматично',
			'services.scrobbleDescription' => 'Обновявай списъка си, когато завършиш епизод или филм.',
			'services.disconnectConfirm' => ({required Object service}) => 'Да се прекъсне ли ${service}?',
			'services.disconnectConfirmBody' => ({required Object service}) => 'Luroka ще спре да обновява ${service}. Можете да се свържете отново по всяко време.',
			'services.connectFailed' => ({required Object service}) => 'Неуспешно свързване с ${service}. Опитайте отново.',
			'services.names.mal' => 'MyAnimeList',
			'services.names.anilist' => 'AniList',
			'services.names.simkl' => 'Simkl',
			'services.names.seerr' => 'Seerr',
			'services.names.mdblist' => 'MDBList',
			'services.simklReconnect.title' => 'Свържете отново Simkl',
			'services.simklReconnect.subtitle' => 'Simkl оттегля метода за влизане, използван от тази връзка. Повторното свързване отваря simkl.com за одобрение на Luroka — Luroka никога не вижда вашата парола. Вашата история на гледане остава на Simkl.',
			'services.deviceCode.title' => ({required Object service}) => 'Активиране на Luroka в ${service}',
			'services.deviceCode.instructions' => 'Сканирайте QR кода или посетете адреса по-долу и въведете този код:',
			'services.deviceCode.openToActivate' => ({required Object service}) => 'Отворете ${service}, за да активирате',
			'services.deviceCode.copyCode' => 'Копирай кода за активиране',
			'services.deviceCode.waitingForAuthorization' => 'Изчакване на оторизация…',
			'services.deviceCode.codeCopied' => 'Кодът е копиран',
			'services.oauthProxy.title' => ({required Object service}) => 'Вход в ${service}',
			'services.oauthProxy.body' => 'Сканирайте този QR код или отворете URL-а на което и да е устройство.',
			'services.oauthProxy.openToSignIn' => ({required Object service}) => 'Отворете ${service}, за да влезете',
			'services.pendingAuth.copyUrl' => 'Копирай URL адреса за вход',
			'services.pendingAuth.urlCopied' => 'URL адресът е копиран',
			'services.libraryFilter.title' => 'Филтър на библиотеките',
			'services.libraryFilter.subtitleAllSyncing' => 'Синхронизират се всички библиотеки',
			'services.libraryFilter.subtitleNoneSyncing' => 'Нищо не се синхронизира',
			'services.libraryFilter.subtitleBlocked' => ({required Object count}) => '${count} блокирани',
			'services.libraryFilter.subtitleAllowed' => ({required Object count}) => '${count} разрешени',
			'services.libraryFilter.mode' => 'Режим на филтъра',
			'services.libraryFilter.modeBlacklist' => 'Списък за изключване',
			'services.libraryFilter.modeWhitelist' => 'Списък за включване',
			'services.libraryFilter.modeHintBlacklist' => 'Синхронизирай всички библиотеки освен отметнатите по-долу.',
			'services.libraryFilter.modeHintWhitelist' => 'Синхронизирай само отметнатите по-долу библиотеки.',
			'services.libraryFilter.libraries' => 'Библиотеки',
			'services.libraryFilter.noLibraries' => 'Няма налични библиотеки',
			'offlineRecovery.title' => 'Вашите сървъри са офлайн',
			'offlineRecovery.description' => 'Вашите изтеглени файлове все още са налични. Опитайте да се свържете отново, когато сървърът ви се върне, или добавете друг сървър.',
			'offlineRecovery.appleTvDescription' => 'Luroka не можа да се свърже с медийните ви сървъри. Опитайте да се свържете отново, когато са налични, или добавете друг сървър, за да продължите да гледате.',
			'offlineRecovery.kidsDescription' => 'Не успяхме да се свържем с вашия медиен сървър. Опитайте да се свържете отново или помолете родител за помощ.',
			'offlineRecovery.retrying' => 'Свързване...',
			'offlineRecovery.addServer' => 'Добавяне на сървър',
			'releaseUpdates.manualInstructions' => 'Изтеглете архива на изданието от GitHub, разархивирайте APK и го инсталирайте на вашето Android устройство.',
			'releaseUpdates.tvInstructions' => 'Отворете този адрес на телефона или компютъра си или сканирайте QR кода, за да изтеглите изданието.',
			'releaseUpdates.pressBackAgain' => 'Натиснете Назад отново, за да излезете от възпроизвеждането',
			'profileIntegrations.title' => 'Направете Luroka ваш',
			'profileIntegrations.description' => 'Свържете любимите си услуги, за да следите какво гледате и да поискате нови филми и предавания. Всеки Luroka профил има свои собствени връзки.',
			'profileIntegrations.step' => 'Интеграции по избор',
			'profileIntegrations.examples' => 'Trakt · Simkl · AniList · MyAnimeList · Seerr',
			'profileIntegrations.connect' => 'Разгледайте интеграциите',
			'profileIntegrations.later' => 'Настройте по-късно',
			'profileIntegrations.manage' => 'Управление на интеграции',
			'profileIntegrations.forProfile' => ({required Object name}) => 'Връзки за ${name}',
			'profileSetupGuide.useDefaults' => 'Използване на настройките по подразбиране',
			'profileSetupGuide.tabletSpotlightStyle' => 'Стил на акцента за таблет',
			'profileSetupGuide.spotlightClassic' => 'Класически',
			'profileSetupGuide.spotlightMarquee' => 'Афиш',
			'profileSetupGuide.spotlightTonight' => 'Избор за тази вечер',
			'profileSetupGuide.phoneSpotlight' => 'Кино акцент за телефон',
			'profileSetupGuide.phoneSpotlightCinematic' => 'Хоризонтално изображение със заглавие върху него',
			'profileSetupGuide.phoneSpotlightClassic' => 'Класическа плакатна карта',
			'profileSetupGuide.title' => 'Настройка на профила',
			'profileSetupGuide.description' => 'Изберете как Luroka изглежда и се чувства за този профил на това устройство. Можете да промените всичко по-късно в Настройки.',
			'profileSetupGuide.appearanceStep' => 'Външен вид',
			'profileSetupGuide.homeStep' => 'Вашият начален екран',
			'profileSetupGuide.preview' => 'Преглед',
			'profileSetupGuide.previewTitle' => 'Вашият дом',
			'profileSetupGuide.previewPoster' => 'Плакат',
			'profileSetupGuide.posterArtwork' => 'Само произведения на изкуството',
			'profileSetupGuide.posterWithDetails' => 'Показване на подробности за плаката',
			'profileSetupGuide.musicDescription' => 'Пуснете филм или тема на предаване, докато страницата с подробности е отворена, когато е налична.',
			'profileSetupGuide.moreThemes' => 'Още теми',
			'profileSetupGuide.fewerThemes' => 'По-малко теми',
			'profileSetupGuide.spotlightHeading' => 'Какво трябва да се появи в Spotlight?',
			'profileSetupGuide.progressHeading' => 'Продължете да гледате и напред',
			'profileSetupGuide.skip' => 'Използвайте настройките по подразбиране и започнете да гледате',
			'profileSetupGuide.finish' => 'Започнете да гледате',
			'profileSetupGuide.back' => 'Назад',
			'profileSetupGuide.kContinue' => 'Продължи',
			'profileSetupGuide.chooseLater' => 'Изберете библиотеки по-късно',
			'profileSetupGuide.libraryScope' => 'Това променя това, което се появява в Luroka за този профил; не променя разрешенията на сървъра.',
			'profileSetupGuide.createdTitle' => 'Профилът е създаден',
			'profileSetupGuide.createdDescription' => 'Вашият нов профил е готов. Притежателят му може да го персонализира при първото отваряне.',
			'profileSetupGuide.switchProfile' => 'Преминете към този профил',
			'profileSetupGuide.stayHere' => 'Останете в текущия профил',
			'animeFavorites.filter' => 'Аниме',
			'animeFavorites.manage' => 'Управление на аниме',
			'animeFavorites.description' => 'Автоматичното откриване използва имена на аниме библиотеки и налични аниме тагове или идентификатори. Изберете библиотеки и коригирайте отделни любими. Изборите се запазват на това устройство за вашия профил.',
			'animeFavorites.libraries' => 'Аниме библиотеки',
			'animeFavorites.libraryHint' => 'Библиотеките с име Anime се разпознават автоматично. Изберете библиотека, за да промените нейната класификация.',
			_ => null,
		} ?? switch (path) {
			'animeFavorites.titles' => 'Любими заглавия',
			'animeFavorites.titleHint' => 'Изберете заглавие, за да го маркирате като аниме, или коригирайте автоматично съвпадение.',
			'animeFavorites.automatic' => 'Автоматичен',
			'animeFavorites.include' => 'Аниме',
			'animeFavorites.exclude' => 'Не аниме',
			'animeFavorites.automaticIncluded' => 'Автоматично · Аниме',
			'animeFavorites.automaticExcluded' => 'Автоматично · Не е аниме',
			'animeFavorites.noLibraries' => 'Няма налични свързани библиотеки.',
			'animeFavorites.noTitles' => 'Няма налични любими филми или предавания.',
			'animeFavorites.empty' => 'Няма намерени любими аниме. Проверете вашите аниме библиотеки или маркирайте заглавие като аниме.',
			'animeFavorites.saveFailed' => 'Настройките ви за аниме не можаха да бъдат запазени. Моля, опитайте отново.',
			'addServer.addMediaBrowserTitle' => ({required Object product}) => 'Добави ${product} сървър',
			'addServer.serverUrls' => 'URL адреси на сървъра',
			'addServer.serverUrlsHelper' => 'Позволени са няколко URL адреса, разделени със запетаи.',
			'addServer.findServer' => 'Намери сървър',
			'addServer.searchingLocalMediaBrowserServers' => ({required Object product}) => 'Търсене на локални ${product} сървъри...',
			'addServer.localMediaBrowserServers' => ({required Object product}) => 'Запазени и близки ${product} сървъри',
			'addServer.username' => 'Потребителско име',
			'addServer.password' => 'Парола',
			'addServer.signIn' => 'Вход',
			'addServer.change' => 'Промени',
			'addServer.required' => 'Задължително',
			'addServer.couldNotReachServer' => ({required Object error}) => 'Сървърът не може да бъде достигнат: ${error}',
			'addServer.signInFailed' => ({required Object error}) => 'Входът е неуспешен: ${error}',
			'addServer.quickConnectFailed' => ({required Object error}) => 'Quick Connect не бе успешно: ${error}',
			'addServer.addPlexTitle' => 'Вход с Plex',
			'addServer.pinExpired' => 'PIN-ът изтече преди вход. Моля, опитайте отново.',
			'addServer.failedToRegisterAccount' => ({required Object error}) => 'Неуспешна регистрация на акаунт: ${error}',
			'addServer.enterMediaBrowserUrlError' => ({required Object product}) => 'Въведете URL адреса на вашия ${product} сървър',
			'addServer.addConnectionTitle' => 'Добави връзка',
			'addServer.addConnectionTitleScoped' => ({required Object name}) => 'Добави към ${name}',
			'addServer.signInWithPlexCard' => 'Вход с Plex',
			'addServer.signInWithPlexCardSubtitle' => 'Удостоверете това устройство. Споделените сървъри се добавят.',
			'addServer.signInWithPlexCardSubtitleScoped' => 'Удостоверете Plex акаунт. Домашните потребители стават профили.',
			'addServer.connectToMediaBrowserCard' => ({required Object product}) => 'Свържи се с ${product}',
			'addServer.connectToMediaBrowserCardSubtitle' => 'Въведете URL адреса на сървъра, потребителското име и паролата.',
			'addServer.connectToMediaBrowserCardSubtitleScoped' => ({required Object product, required Object name}) => 'Впишете се в своя ${product} сървър. Обвързва се с ${name}.',
			'addServer.borrowFromAnotherProfile' => 'Използвай от друг профил',
			'addServer.borrowFromAnotherProfileSubtitle' => 'Използвай връзка от друг профил. PIN-защитените профили изискват PIN.',
			'addServer.invalidCredentials' => 'Невалидно потребителско име или парола',
			'addServer.authResponseNotJson' => 'Отговорът при удостоверяване не беше валиден JSON',
			'addServer.authResponseIncomplete' => 'Отговорът за вход от сървъра беше непълен',
			'addServer.quickConnectRejected' => 'Quick Connect беше отхвърлен от сървъра',
			'addServer.quickConnectNotJson' => 'Отговорът на Quick Connect не беше валиден JSON',
			'addServer.quickConnectMissingFields' => 'В отговора на Quick Connect липсва код или таен ключ',
			'addServer.quickConnectPollRejected' => 'Запитването на Quick Connect беше отхвърлено от сървъра',
			'addServer.serverTimedOut' => 'Сървърът не отговори навреме',
			'addServer.responseNotJson' => 'Отговорът на сървъра не беше валиден JSON',
			'addServer.responseMissingIdentity' => ({required Object product}) => 'В отговора липсва ID или име на сървъра — това сървър на ${product} ли е?',
			'addServer.probeFailed' => ({required Object error}) => 'Сървърът не може да бъде достигнат: ${error}',
			'addServer.enterAtLeastOneUrl' => ({required Object product}) => 'Въведете поне един URL на сървър на ${product}',
			'addServer.noReachableServer' => ({required Object product}) => 'Не беше намерен достъпен сървър на ${product}',
			'addServer.urlsPointToDifferentServers' => ({required Object product}) => 'Тези URL адреси сочат към различни сървъри на ${product}',
			'addServer.urlDoesNotMatchServer' => ({required Object product}) => 'Този URL не съответства на сървъра на ${product}',
			'addServer.redirectUnsupported' => 'Сървърът пренасочи към неподдържан URL',
			'addServer.redirectDifferentHost' => ({required Object product}) => 'Сървърът пренасочи към друг хост. Въведете директно крайния URL на ${product}.',
			'addServer.redirectInsecure' => 'Сървърът пренасочи от HTTPS към незащитен URL',
			'addServer.redirectUnsupportedEnterFinal' => ({required Object product}) => 'Сървърът пренасочи към неподдържан URL. Въведете директно крайния URL на ${product}.',
			'episodeDetails.previous' => 'Предишен епизод',
			'episodeDetails.next' => 'Следващ епизод',
			'tvEdgeMenu.title' => 'Навигация на телевизора',
			'tvEdgeMenu.top' => 'Горна лента',
			'tvEdgeMenu.both' => 'Горна лента и странично меню',
			'tvEdgeMenu.hint' => 'Натиснете наляво от първия елемент на реда, за да отворите страничното меню. Натиснете надясно или Назад, за да се върнете.',
			'tvEdgeMenu.tryMenu' => 'Изпробвайте навигацията',
			'tvEdgeMenu.allLibraries' => 'Всички библиотеки',
			'tvEdgeMenu.browse' => 'Разглеждане',
			'tvEdgeMenu.more' => 'Още',
			'tvEdgeMenu.closeHint' => 'Надясно или Назад за затваряне',
			'showDetailLayout.title' => 'Оформление на подробностите за сериала',
			'showDetailLayout.description' => 'Изберете как да се показват сериалите и епизодите на телевизора.',
			'showDetailLayout.compact' => 'Компактен списък с епизоди',
			'showDetailLayout.cinematic' => 'Кино стил',
			'showDetailLayout.seasons' => 'Изберете сезон',
			'showDetailLayout.episodes' => 'Епизоди',
			'showDetailLayout.details' => 'Подробности',
			'showDetailLayout.cast' => 'Актьорски състав',
			'showDetailLayout.related' => 'Подобни заглавия',
			'iconStyles.title' => 'Стил на иконите',
			'iconStyles.description' => 'Изберете изгледа на бутоните в приложението. Промените важат за този профил.',
			'iconStyles.current' => 'Luroka Bold',
			'iconStyles.lucide' => 'Lucide',
			'iconStyles.lucideDescription' => 'Изчистени линейни икони с резервни икони Material при липсващи символи.',
			'iconStyles.outline' => 'Material Outline',
			'kidsUi.labelMoonlight' => 'Лунна светлина',
			'kidsUi.labelGalaxy' => 'Галактика',
			'kidsUi.labelRedCarpet' => 'Червен килим',
			'kidsUi.labelTreehouse' => 'Къща на дърво',
			'kidsUi.labelBeach' => 'Плаж',
			'kidsUi.labelCastle' => 'Замък',
			'kidsUi.labelCamping' => 'Къмпинг',
			'kidsUi.labelWinter' => 'Зима',
			'kidsUi.labelUnderwater' => 'Под вода',
			'kidsUi.labelTapYourFavourite' => 'Докоснете любимия си',
			'kidsUi.labelDecideLater' => 'Решете по-късно',
			'kidsUi.labelGettingYourMovieReady' => 'Вашият филм се подготвя…',
			'kidsUi.labelSkipIntro' => 'Пропуснете въведението',
			'kidsUi.labelWatchLater' => 'За по-късно',
			'kidsUi.labelSavedToWatchLater' => 'Запазено за гледане по-късно',
			'kidsUi.labelRemovedFromWatchLater' => 'Премахнато от Гледайте по-късно',
			'kidsUi.labelCarousel' => 'Въртележка',
			'kidsUi.labelBeforeBed' => 'Преди лягане',
			'kidsUi.labelNewForYou' => 'Ново за вас',
			'kidsUi.labelLittleKids' => 'Малки деца',
			'kidsUi.labelWorlds' => 'Светове',
			'kidsUi.labelExploreWorlds' => 'Разгледай световете',
			'kidsUi.labelCharacters' => 'Герои',
			'kidsUi.labelDinosaurs' => 'Динозаври',
			'kidsUi.labelDinos' => 'Динос',
			'kidsUi.labelLibraryListUnavailableCheckYourServerConnection' => 'Списъкът на библиотеката не е наличен. Проверете връзката със сървъра.',
			'kidsUi.labelServerLibraryListIncompleteCheckServerAvailability' => 'Списъкът на сървърната библиотека е непълен. Проверете наличността на сървъра.',
			'kidsUi.labelNoLibrariesReturnedByTheConnectedServers' => 'Няма библиотеки, върнати от свързаните сървъри.',
			'kidsUi.labelTravel' => 'Пътуване',
			'kidsUi.labelWatchAgain' => 'Гледай отново',
			'kidsUi.labelChooseATitle' => 'Изберете заглавие',
			'kidsUi.labelAllTitles' => 'Всички заглавия',
			'kidsUi.labelQuickWatch' => 'Накратко',
			'kidsUi.labelAddedToMyFavourites' => 'Добавено към Моите любими',
			'kidsUi.labelRemovedFromMyFavourites' => 'Премахнато от Моите любими',
			'kidsUi.labelPickAStory' => 'Избери история',
			'kidsUi.labelNotTonight' => 'Не тази вечер',
			'kidsUi.labelIdWatchIt' => 'Бих го гледал',
			'kidsUi.labelLoveIt' => 'Обичам го!',
			'kidsUi.labelAnything' => 'Всичко',
			'kidsUi.labelViewer' => 'Зрител',
			'kidsUi.labelNewToUs' => 'Ново за нас',
			'kidsUi.labelFavourites' => 'Любими',
			'kidsUi.labelNoTakersThisTimeTryShufflingTheMovies' => 'Без хора този път. Опитайте да разбъркате филмите.',
			'kidsUi.labelThisMovieIsNoLongerAvailableForEveryone' => 'Този филм вече не е достъпен за всички.',
			'kidsUi.labelOff' => 'Изкл.',
			'kidsUi.labelShuffle' => 'Разбъркайте',
			'kidsUi.labelGuest' => 'Гост',
			'kidsUi.labelAddSomeone' => 'Добавете някого',
			'kidsUi.labelMum' => 'Мама',
			'kidsUi.labelDad' => 'Татко',
			'kidsUi.labelFriend' => 'Приятел',
			'kidsUi.labelEnterAName' => 'Въведете име',
			'kidsUi.labelChooseADifferentName' => 'Изберете друго име.',
			'kidsUi.labelCancel' => 'Отказ',
			'kidsUi.labelAdd' => 'Добавете',
			'kidsUi.labelFamilyNight' => 'Семейна вечер',
			'kidsUi.labelJustMe' => 'Само аз',
			'kidsUi.labelWatchTogether' => 'Гледайте заедно',
			'kidsUi.labelPastNights' => 'Минали вечери',
			'kidsUi.labelEveryoneVotesGuestsFollowTheChildrensViewingLimits' => 'Всички гласуват. Гостите спазват ограниченията за гледане от деца.',
			'kidsUi.labelContinue' => 'Продължи',
			'kidsUi.labelFunny' => 'Смешно',
			'kidsUi.labelMagic' => 'Магия',
			'kidsUi.labelAdventure' => 'Приключение',
			'kidsUi.labelAnimals' => 'Животни',
			'kidsUi.labelSleepy' => 'Сънлив',
			'kidsUi.labelAnyLength' => 'Всякаква дължина',
			'kidsUi.labelUpTo30Min' => 'До 30 мин',
			'kidsUi.labelUpTo1Hour' => 'До 1 час',
			'kidsUi.labelFullMovie' => 'Пълен филм',
			'kidsUi.labelSkipAndSurpriseUs' => 'Пропуснете и ни изненадайте',
			'kidsUi.labelFindMovies' => 'Намерете филми',
			'kidsUi.labelPickForUs' => 'Изберете за нас',
			'kidsUi.labelAllMatchingMoviesAreAlreadyHere' => 'Всички съвпадащи филми вече са тук.',
			'kidsUi.labelChooseAnotherMovie' => 'Изберете друг филм',
			'kidsUi.labelNoMatchesYetTryAnotherMoodOrLength' => 'Все още няма съвпадения. Опитайте с друго настроение или дължина.',
			'kidsUi.labelStartVoting' => 'Започнете да гласувате',
			'kidsUi.labelPickForMe' => 'Изберете за мен',
			'kidsUi.labelBrowseAll' => 'Прегледайте всички',
			'kidsUi.labelReplaceLast' => 'Сменете последно',
			'kidsUi.labelAddMovie' => 'Добавяне на филм',
			'kidsUi.labelChooseYourMovie' => 'Изберете своя филм',
			'kidsUi.label01Or2Points' => '0, 1 или 2 точки',
			'kidsUi.labelStillTiedARandomDrawPickedThisMovie' => 'Все още вързан! Случаен жребий избра този филм.',
			'kidsUi.labelStartMovie' => 'Стартиране на филм',
			'kidsUi.labelHideResults' => 'Скриване на резултатите',
			'kidsUi.labelSeeResults' => 'Вижте резултатите',
			'kidsUi.labelVoteAgain' => 'Гласувайте отново',
			'kidsUi.labelMoviesYouStartHereWillAppearOnThis' => 'Филмите, които започнете тук, ще се появят на този рафт.',
			'kidsUi.labelCouldNotSaveYourCinema' => 'Киното ви не можа да бъде запазено.',
			'kidsUi.labelDidYouEnjoyIt' => 'Хареса ли ти',
			'kidsUi.labelLovedIt' => 'Хареса ми',
			'kidsUi.labelItWasGood' => 'Беше добре',
			'kidsUi.labelNotForMe' => 'Не за мен',
			'kidsUi.labelCouldNotSaveYourRating' => 'Вашата оценка не можа да бъде запазена.',
			'kidsUi.labelMovieNight' => 'Филмова вечер',
			'kidsUi.labelWhosWatching' => 'Кой гледа?',
			'kidsUi.labelWhatsTheMood' => 'Какво е настроението',
			'kidsUi.labelChooseAMoodAndALength' => 'Изберете настроение и дължина.',
			'kidsUi.labelTonightsNominees' => 'Номинираните тази вечер',
			'kidsUi.labelChooseAMovieOrBrowseAll' => 'Изберете филм или прегледайте всички.',
			'kidsUi.labelChooseAPosterToReplaceIt' => 'Изберете плакат, който да го замените.',
			'kidsUi.labelYourVotesArePrivate' => 'Вашите гласове са лични.',
			'kidsUi.labelReady' => 'Готови',
			'kidsUi.labelItsATie' => 'Това е вратовръзка!',
			'kidsUi.labelRateTheFinalistsAgainAnotherTieGoesTo' => 'Оценете отново финалистите. Друго равенство отива при теглене на случаен принцип.',
			'kidsUi.labelFinalVote' => 'Окончателно гласуване',
			'kidsUi.labelStillTied' => 'Все още вързан!',
			'kidsUi.labelLetTheWheelDecide' => 'Нека колелото реши.',
			'kidsUi.labelTonightsMovie' => 'Филмът тази вечер',
			'kidsUi.labelTonightsWinner' => 'Победител тази вечер!',
			'kidsUi.labelChosenByDraw' => 'Избран чрез жребий',
			'kidsUi.labelChooseAMovieToRateIt' => 'Изберете филм, за да го оцените.',
			'kidsUi.labelYourCinema' => 'Вашето кино',
			'kidsUi.labelRememberedForYourNextMovieNight' => 'Запомня се за следващата ви филмова вечер.',
			'kidsUi.labelNoIntro' => 'Без въведение',
			'kidsUi.labelOriginal' => 'Оригинален',
			'kidsUi.labelLagoon' => 'Лагуна',
			'kidsUi.labelPeach' => 'Праскова',
			'kidsUi.labelLilac' => 'Люляк',
			'kidsUi.labelSailor' => 'Моряк',
			'kidsUi.labelExplorer' => 'Изследовател',
			'kidsUi.labelBest' => 'Най-доброто',
			'kidsUi.labelMovies' => 'Филми',
			'kidsUi.labelLibraryUnavailable' => 'Библиотеката е недостъпна',
			'kidsUi.labelNoMorePermittedEpisodesAvailable' => 'Няма налични повече разрешени епизоди',
			'kidsUi.labelWholeSeason' => 'Цял сезон',
			'kidsUi.labelSaveSelection' => 'Запазване на селекцията',
			'kidsUi.labelCouldNotLoadEpisodesTryAgain' => 'Епизодите не можаха да се заредят. Опитайте отново.',
			'kidsUi.labelNoMoviesFitThisTripTryMoreTime' => 'Няма филми, подходящи за това пътуване. Опитайте повече време или свободно пространство.',
			'kidsUi.labelSelected' => 'Избрано',
			'kidsUi.labelDownloaded' => 'Изтеглено',
			'kidsUi.labelSmallest' => 'Най-малък',
			'kidsUi.labelPackForMyTrip' => 'Опаковка за пътуването ми',
			'kidsUi.labelPickYourTripLengthAndFilePreferencePack' => 'Изберете дължината на пътуването и предпочитанията си за файлове. Пакетът за моето пътуване замества селекцията с подходящи филми. Качеството зависи от наличните версии.',
			'kidsUi.labelSearchTitles' => 'Търсете заглавия',
			'kidsUi.labelJumpToLetter' => 'Преминете към буквата',
			'kidsUi.labelAll' => 'Всички',
			'kidsUi.labelShows' => 'ТВ сериали',
			'kidsUi.labelNoTitlesHereYet' => 'Тук все още няма заглавия',
			'kidsUi.labelCouldNotCancelDownload' => 'Изтеглянето не можа да бъде отменено',
			'kidsUi.labelShow' => 'ТВ сериал',
			'kidsUi.labelContinueWatching' => 'Продължете да гледате',
			'kidsUi.labelShortAdventures' => 'Кратки приключения',
			'kidsUi.labelMiniMovies' => 'Мини филми',
			'kidsUi.labelSomethingNew' => 'Нещо ново',
			'kidsUi.labelFindMoreShows' => 'Намерете още предавания',
			'kidsUi.labelResume' => 'Продължи',
			'kidsUi.labelPlay' => 'Пусни',
			'kidsUi.labelStartWatching' => 'Започнете да гледате',
			'kidsUi.labelPreviousTitle' => 'Предишно заглавие',
			'kidsUi.labelNextTitle' => 'Следващото заглавие',
			'kidsUi.labelDetails' => 'Подробности',
			'kidsUi.labelRemoveFavourite' => 'Премахване на любимите',
			'kidsUi.labelAddFavourite' => 'Добавяне на любими',
			'kidsUi.labelRemoveFromWatchLater' => 'Премахване от Гледайте по-късно',
			'kidsUi.labelAddToWatchLater' => 'Добавете към Гледайте по-късно',
			'kidsUi.labelPlayAgain' => 'Играйте отново',
			'kidsUi.labelMoreEpisodes' => 'Още епизоди',
			'kidsUi.labelJustOneEpisode' => 'Само един епизод',
			'kidsUi.labelFinishAMovieOrEpisodeAndItWill' => 'Завършете филм или епизод и той ще се появи тук.',
			'kidsUi.labelYourFinishedStoriesArentAvailableRightNow' => 'Завършените ви истории не са налични в момента.',
			'kidsUi.labelChooseYourFirstStoryForThisCollection' => 'Изберете първата си история за тази колекция.',
			'kidsUi.labelNoStoriesFitThisTimeTryALonger' => 'Този път няма подходящи истории. Опитайте по-дълъг избор.',
			'kidsUi.labelPickAnotherStory' => 'Изберете друга история',
			'kidsUi.labelAddTitles' => 'Добавете заглавия',
			'kidsUi.labelKidsRadio' => 'Детско радио',
			'kidsUi.labelMyFavourites' => 'Любими',
			'kidsUi.labelSomeStoriesAreUnavailable' => 'Някои истории са недостъпни',
			'kidsUi.labelSeeAll' => 'Вижте всички',
			'kidsUi.labelMyCollections' => 'Моите колекции',
			'kidsUi.labelEditCollections' => 'Редактиране на колекции',
			'kidsUi.labelPrepareForTravelParentPin' => 'Подгответе се за пътуване · ПИН на родител',
			'kidsUi.labelWaitingForAnAvailableCopy' => 'В очакване на налично копие',
			'kidsUi.labelWaitingForTheHostToPickAMovie' => 'Изчаква се домакинът да избере филм',
			'kidsUi.labelThemeColour' => 'Цвят на темата',
			'kidsUi.labelDefault' => 'По подразбиране',
			'kidsUi.labelSaved' => 'Запазено',
			'kidsUi.labelCouldNotPlayThisTrack' => 'Този запис не можа да се възпроизведе.',
			'kidsUi.labelNoApprovedTracksAvailableRightNow' => 'В момента няма налични одобрени записи.',
			'kidsUi.labelSleepTimer' => 'Таймер за заспиване',
			'kidsUi.labelMusicAndStoriesPickedByAParent' => 'Музика и приказки, избрани от родител',
			'kidsUi.labelTravelMyDownloads' => 'Пътуване • Моите изтегляния',
			'kidsUi.labelWaitingForAParent' => 'В очакване на родител',
			'kidsUi.labelAskAParent' => 'Попитайте родител',
			'kidsUi.labelHomeStyle' => 'Домашен стил',
			'kidsUi.labelAuto' => 'Авто',
			'kidsUi.labelKids' => 'Деца',
			'kidsUi.labelOlderKids' => 'По-големи деца',
			'kidsUi.labelMyCompanion' => 'Моят спътник',
			'kidsUi.labelReadFocusedTitlesAloud' => 'Прочетете фокусираните заглавия на глас',
			'kidsUi.labelHomeAvatarAccessory' => 'Аксесоар за домашен аватар',
			'kidsUi.labelOutfit' => 'Облекло',
			'kidsUi.labelColour' => 'Цвят',
			'kidsUi.labelFamilyIntelligence' => 'Семейна интелигентност',
			'kidsUi.labelCheckAgeRatingsReviewTitlesAndSetContent' => 'Проверете възрастовите оценки, прегледайте заглавията и задайте ограничения за съдържанието',
			'kidsUi.labelSensitiveContent' => 'Чувствително съдържание',
			'kidsUi.labelHidesMatchesInEnglishDescriptionsGenresAndAdvisories' => 'Скрива съвпаденията в английски описания, жанрове и съвети. Липсващи или непълни етикети могат да пропуснат сцени.',
			'kidsUi.labelTravelDownloadAllowance' => 'Надбавка за изтегляне при пътуване',
			'kidsUi.labelUsesReportedMediaSizesExistingDownloadsAreKept' => 'Използва отчетени размери на медиите. Съществуващите изтегляния се запазват.',
			'kidsUi.labelNoLimit' => 'Без ограничение',
			'kidsUi.labelPlayTheNextEpisodeAutomatically' => 'Автоматично пускане на следващия епизод',
			'kidsUi.labelAlwaysOffInTheLast30MinutesBefore' => 'Винаги изключен през последните 30 минути преди лягане.',
			'kidsUi.labelOnlyStartMoviesThatFitBeforeBedtime' => 'Стартирайте само филми, които са подходящи преди лягане',
			'kidsUi.labelUsesTheFullRuntimeMoviesWithoutARuntime' => 'Използва пълното време на изпълнение. Филмите без време за изпълнение трябва да са изключени.',
			'kidsUi.labelSaturdayAndSunday' => 'Събота и неделя',
			'kidsUi.labelUseDailyLimit' => 'Използвайте дневен лимит',
			'kidsUi.labelLearningHours' => 'Учебни часове',
			'kidsUi.labelOnlyTitlesMarkedByAParentInKids' => 'Само заглавия, маркирани от родител в Детски профили, могат да се възпроизвеждат през тези часове. Без маркирани заглавия възпроизвеждането е блокирано.',
			'kidsUi.labelLearningStarts' => 'Ученето започва',
			'kidsUi.labelLearningEnds' => 'Ученето приключва',
			'kidsUi.labelLearning' => 'Учене',
			'kidsUi.labelReviewOnThisDevice' => 'Преглед на това устройство',
			'kidsUi.labelAllowOnePlaybackStart' => 'Разрешете едно стартиране на възпроизвеждане',
			'kidsUi.labelApproveThisEpisode' => 'Одобрете този епизод',
			'kidsUi.labelAlwaysApproveAgeAndLibraryRulesStillApply' => 'Винаги одобрявайте • правилата за възрастта и библиотеката все още се прилагат',
			'kidsUi.labelDeny' => 'Отказвам',
			'kidsUi.labelNoLibraryTitlesOnHomeOpenAMovie' => 'Няма библиотечни заглавия на началната страница. Отворете филм или шоу и изберете Детски профили.',
			'kidsUi.labelAParentRatingCanFillAMissingRating' => 'Една родителска оценка може да запълни липсваща оценка. Все още се прилагат по-строги правила за възрастта и библиотеката.',
			'kidsUi.labelParentMinimumAge' => 'Минимална възраст на родителите',
			'kidsUi.labelNotSet' => 'Не е зададено',
			'kidsUi.labelNotAssessed' => 'Не е оценено',
			'kidsUi.labelBlockThisTitle' => 'Блокирайте това заглавие',
			'kidsUi.labelConflictingTitleIdsCheckYourServerMatch' => 'Конфликтни идентификатори на заглавия · проверете съответствието на вашия сървър',
			'kidsUi.labelBlocked' => 'Блокиран',
			'kidsUi.labelFamilyGuide' => 'Семеен справочник',
			'kidsUi.labelMovieNightCinemaIntro' => 'Кино интро на филмовата нощ',
			'kidsUi.labelShowTheTheatreWhileTheMovieLoads' => 'Покажете театъра, докато филмът се зарежда.',
			'kidsUi.labelWorldsLibraryCheck' => 'Проверка на световната библиотека',
			'kidsUi.labelAllAvailableLibrariesLoaded' => 'Всички налични библиотеки са заредени.',
			'kidsUi.labelCheckUsUkAndGermanCertificationsThroughTmdb' => 'Проверете сертификати за САЩ, Обединеното кралство и Германия чрез TMDB и потърсете улики за съдържание в описанията на Cinemeta. Чековете споделят идентификатори на заглавия, а не подробности за дъщерни. Отзивите се запазват на това устройство.',
			'kidsUi.labelCheckMoviesAndShowsOnHome' => 'Проверете филми и предавания на началната страница',
			'kidsUi.labelCheckThisTitle' => 'Проверете това заглавие',
			'kidsUi.labelOnlyVerifiedTitles' => 'Само проверени заглавия',
			'kidsUi.labelHideUncheckedTitlesAndConflictingRatingsUntilReviewed' => 'Скрийте непроверените заглавия и противоречивите оценки, докато не бъдат прегледани. Изисква се известна възраст.',
			'kidsUi.labelContentLimits' => 'Ограничения на съдържанието',
			'kidsUi.labelMaximumIntensityAllowed' => 'Максимално разрешен интензитет',
			'kidsUi.labelUsesYourAssessmentsAndEnglishMetadataCluesUnlabelled' => 'Използва вашите оценки и улики за метаданни на английски език. Неозначените сцени могат да бъдат пропуснати.',
			'kidsUi.labelNeedsReview' => 'Има нужда от преглед',
			'kidsUi.labelCheckedTitles' => 'Проверени заглавия',
			'kidsUi.labelPyjamas' => 'Пижами',
			'kidsUi.labelGoodnight' => 'Лека нощ',
			'kidsUi.labelFinishThisEpisode' => 'Завършете този епизод',
			'kidsUi.labelRemoveFromKidsRadio' => 'Премахване от Детско радио',
			'kidsUi.labelAddToKidsRadioRatingAndLibraryRules' => 'Добавяне към Детско радио • Важат правилата за рейтинг и библиотека',
			'kidsUi.labelRemoveFromAskAParent' => 'Премахване от Попитайте родител',
			'kidsUi.labelShowTitleInAskAParent' => 'Показване на заглавието в Попитайте родител',
			'kidsUi.labelRemoveFromLearningHours' => 'Премахване от учебните часове',
			'kidsUi.labelAllowDuringLearningHours' => 'Разрешете по време на учебните часове',
			'kidsUi.labelRemoveFromParentPicks' => 'Премахване от избора на родител',
			'kidsUi.labelSendToParentPicks' => 'Изпратете до избора на родителите',
			'kidsUi.labelUnhide' => 'Показване',
			'kidsUi.labelHide' => 'Скрий се',
			'kidsUi.labelRemoveApproval' => 'Премахване на одобрението',
			'kidsUi.labelApprove' => 'Одобряване',
			'kidsUi.labelApproveForAllLinkedKids' => 'Одобряване за всички свързани деца',
			'kidsUi.labelParentPicks' => 'Избор на родител',
			'kidsUi.labelSpace' => 'Космос',
			'kidsUi.labelBecauseYouLove' => 'Защото харесваш…',
			'kidsUi.labelNewAdventures' => 'Нови приключения',
			'kidsUi.labelCosyStories' => 'Уютни истории',
			'kidsUi.labelMadeForYou' => 'Създаден за вас',
			'kidsUi.labelFastFun' => 'Бързо и забавно',
			'kidsUi.labelHeroes' => 'Герои',
			'kidsUi.labelFairyTales' => 'Приказки',
			'kidsUi.labelSingAlong' => 'Пейте заедно',
			'kidsUi.labelRobots' => 'Роботи',
			'kidsUi.labelDragons' => 'Дракони',
			'kidsUi.labelMysteries' => 'Мистерии',
			'kidsUi.labelSports' => 'Спорт',
			'kidsUi.labelPirates' => 'Пирати',
			'kidsUi.labelBedtime' => 'Време за лягане',
			'kidsUi.labelTogether' => 'Заедно',
			'kidsUi.labelCrown' => 'Корона',
			'kidsUi.labelFlower' => 'Цвете',
			'kidsUi.labelStar' => 'Звезда',
			'kidsUi.labelHeadphones' => 'Слушалки',
			'kidsUi.labelNone' => 'Няма',
			'kidsUi.labelFox' => 'Лисица',
			'kidsUi.labelBear' => 'Мечка',
			'kidsUi.labelOwl' => 'Бухал',
			'kidsUi.labelPanda' => 'Панда',
			'kidsUi.labelCat' => 'Котка',
			'kidsUi.labelDog' => 'Куче',
			'kidsUi.labelScaryScenes' => 'Страшни сцени',
			'kidsUi.labelViolence' => 'Насилие',
			'kidsUi.labelStrongLanguage' => 'Силен език',
			'kidsUi.labelMatureThemes' => 'Зрели теми',
			'kidsUi.labelFlashingLights' => 'Мигащи светлини',
			'kidsUi.labelIntenseScenes' => 'Напрегнати сцени',
			'kidsUi.labelSexualContent' => 'Сексуално съдържание',
			'kidsUi.labelAlcoholAndDrugs' => 'Алкохол и наркотици',
			'kidsUi.labelMild' => 'Лек',
			'kidsUi.labelModerate' => 'Умерен',
			'kidsUi.labelStrong' => 'Силен',
			'kidsUi.labelWatchRequest' => 'Заявка за гледане',
			'kidsUi.labelIncludingShortEpisodes' => 'Включително кратки епизоди',
			'kidsUi.labelSpaceUnknown' => 'Пространство неизвестно',
			'kidsUi.labelUnrated' => 'Без оценка',
			'kidsUi.labelConnectTmdbInDiscoverForCertifications' => 'Свържете TMDB в Discover за сертификати.',
			'kidsUi.labelMovie' => 'Филм',
			'kidsUi.welcomeName' => ({required Object name}) => 'Добре дошъл, ${name}',
			'kidsUi.turnName' => ({required Object name}) => 'Ред на ${name}',
			'kidsUi.passName' => ({required Object name}) => 'Преминете към ${name}',
			'kidsUi.chooseDevice' => ({required Object name}) => 'Нека ${name} избере',
			'kidsUi.voteDevice' => ({required Object name}) => 'Гласувайте за ${name}',
			'kidsUi.seatCount' => ({required Object count}) => '${count} от 8 заети места',
			'kidsUi.voterCount' => ({required Object number, required Object total}) => 'Гласуващ ${number} от ${total}',
			'kidsUi.movieCount' => ({required Object number, required Object total}) => '${number} от ${total}',
			'kidsUi.pointTotal' => ({required Object score}) => '${score} точки',
			'kidsUi.availableTime' => ({required Object count}) => 'Налични ${count} минути',
			'kidsUi.minutesShort' => ({required Object count}) => '${count} мин',
			'kidsUi.minutesLeft' => ({required Object count}) => 'Остават ${count} минути',
			'kidsUi.hoursShort' => ({required Object count}) => '${count} ч',
			'kidsUi.cinemaName' => ({required Object name}) => 'Кино: ${name}',
			'kidsUi.becauseTitle' => ({required Object name}) => 'Защото сте гледали ${name}',
			'kidsUi.addCollection' => ({required Object name}) => 'Добавете към ${name}',
			'kidsUi.removeCollection' => ({required Object name}) => 'Премахване от ${name}',
			'kidsUi.travelTitle' => ({required Object count}) => 'Изтегляне на избрани (${count})',
			'kidsUi.travelQueue' => ({required Object count}) => '${count} на опашка',
			'kidsUi.travelMissing' => ({required Object count}) => '${count} не е на опашка. Проверете настройките за връзка, съхранение и изтегляне.',
			'kidsUi.spaceFree' => ({required Object size}) => '${size} налични',
			'kidsUi.spaceSelected' => ({required Object size}) => '${size} избрани',
			'kidsUi.checkingTitles' => ({required Object number, required Object total}) => 'Проверява се ${number} от ${total}',
			'kidsUi.checkedTitles' => ({required Object count}) => '${count} проверени',
			'kidsUi.failedTitles' => ({required Object count}) => '${count} не е наличен',
			'kidsUi.cannotOpen' => ({required Object name}) => 'Не може да се отвори ${name}.',
			'kidsUi.serverRating' => ({required Object name}) => 'Сървър: ${name}',
			'kidsUi.parentRating' => ({required Object name}) => 'Родител: ${name}',
			'kidsUi.contentClues' => ({required Object name}) => 'Cinemeta улики: ${name}',
			'kidsUi.titlesLoaded' => ({required Object count}) => 'Заредени са ${count} заглавия',
			'kidsUi.continueShow' => ({required Object season, required Object episode}) => 'Продължете S${season} E${episode}',
			'kidsUi.episodeNumber' => ({required Object episode}) => 'E${episode}',
			'kidsUi.seasonEpisode' => ({required Object season, required Object episode}) => 'S${season} E${episode}',
			'kidsUi.labelEmotionalDistress' => 'Емоционален дистрес',
			'kidsUi.labelRooftops' => 'Покриви',
			'kidsUi.labelMoonrise' => 'Изгрев на Луната',
			'kidsUi.labelSunlitCoast' => 'Слънчев бряг',
			'kidsUi.labelAfterglow' => 'Последно сияние',
			_ => null,
		};
	}
}
