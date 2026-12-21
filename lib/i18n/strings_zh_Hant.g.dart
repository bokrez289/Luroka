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
import 'strings_zh.g.dart';

// Path: <root>
class TranslationsZhHant extends TranslationsZh with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsZhHant({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.zhHant,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <zh-Hant>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	late final TranslationsZhHant _root = this; // ignore: unused_field

	@override 
	TranslationsZhHant $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsZhHant(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$tonight$zh_Hant tonight = _Translations$tonight$zh_Hant._(_root);
	@override late final _Translations$mobileLibrary$zh_Hant mobileLibrary = _Translations$mobileLibrary$zh_Hant._(_root);
	@override late final _Translations$profileStartup$zh_Hant profileStartup = _Translations$profileStartup$zh_Hant._(_root);
	@override late final _Translations$subtitleUpload$zh_Hant subtitleUpload = _Translations$subtitleUpload$zh_Hant._(_root);
	@override late final _Translations$personSpotlight$zh_Hant personSpotlight = _Translations$personSpotlight$zh_Hant._(_root);
	@override late final _Translations$detailExtras$zh_Hant detailExtras = _Translations$detailExtras$zh_Hant._(_root);
	@override late final _Translations$favoriteAvailability$zh_Hant favoriteAvailability = _Translations$favoriteAvailability$zh_Hant._(_root);
	@override late final _Translations$mobileUi$zh_Hant mobileUi = _Translations$mobileUi$zh_Hant._(_root);
	@override late final _Translations$family$zh_Hant family = _Translations$family$zh_Hant._(_root);
	@override late final _Translations$posterDetails$zh_Hant posterDetails = _Translations$posterDetails$zh_Hant._(_root);
	@override late final _Translations$libraryPolish$zh_Hant libraryPolish = _Translations$libraryPolish$zh_Hant._(_root);
	@override late final _Translations$showSchedule$zh_Hant showSchedule = _Translations$showSchedule$zh_Hant._(_root);
	@override late final _Translations$awardsCatalog$zh_Hant awardsCatalog = _Translations$awardsCatalog$zh_Hant._(_root);
	@override late final _Translations$searchDiscovery$zh_Hant searchDiscovery = _Translations$searchDiscovery$zh_Hant._(_root);
	@override late final _Translations$lurokaPlayerDesign$zh_Hant lurokaPlayerDesign = _Translations$lurokaPlayerDesign$zh_Hant._(_root);
	@override late final _Translations$lurokaWorkspace$zh_Hant lurokaWorkspace = _Translations$lurokaWorkspace$zh_Hant._(_root);
	@override late final _Translations$mobileFixes$zh_Hant mobileFixes = _Translations$mobileFixes$zh_Hant._(_root);
	@override late final _Translations$downloadsRedesign$zh_Hant downloadsRedesign = _Translations$downloadsRedesign$zh_Hant._(_root);
	@override late final _Translations$kidsShelf$zh_Hant kidsShelf = _Translations$kidsShelf$zh_Hant._(_root);
	@override late final _Translations$kidsHome$zh_Hant kidsHome = _Translations$kidsHome$zh_Hant._(_root);
	@override late final _Translations$tvSettingsV2$zh_Hant tvSettingsV2 = _Translations$tvSettingsV2$zh_Hant._(_root);
	@override late final _Translations$settingsRedesign$zh_Hant settingsRedesign = _Translations$settingsRedesign$zh_Hant._(_root);
	@override late final _Translations$onboarding$zh_Hant onboarding = _Translations$onboarding$zh_Hant._(_root);
	@override late final _Translations$household$zh_Hant household = _Translations$household$zh_Hant._(_root);
	@override late final _Translations$detailComposition$zh_Hant detailComposition = _Translations$detailComposition$zh_Hant._(_root);
	@override late final _Translations$kids$zh_Hant kids = _Translations$kids$zh_Hant._(_root);
	@override late final _Translations$lurokaDiscovery$zh_Hant lurokaDiscovery = _Translations$lurokaDiscovery$zh_Hant._(_root);
	@override late final _Translations$app$zh_Hant app = _Translations$app$zh_Hant._(_root);
	@override late final _Translations$appIcon$zh_Hant appIcon = _Translations$appIcon$zh_Hant._(_root);
	@override late final _Translations$auth$zh_Hant auth = _Translations$auth$zh_Hant._(_root);
	@override late final _Translations$common$zh_Hant common = _Translations$common$zh_Hant._(_root);
	@override late final _Translations$tvHints$zh_Hant tvHints = _Translations$tvHints$zh_Hant._(_root);
	@override late final _Translations$screens$zh_Hant screens = _Translations$screens$zh_Hant._(_root);
	@override late final _Translations$mediaExtras$zh_Hant mediaExtras = _Translations$mediaExtras$zh_Hant._(_root);
	@override late final _Translations$update$zh_Hant update = _Translations$update$zh_Hant._(_root);
	@override late final _Translations$supporter$zh_Hant supporter = _Translations$supporter$zh_Hant._(_root);
	@override late final _Translations$settings$zh_Hant settings = _Translations$settings$zh_Hant._(_root);
	@override late final _Translations$themeEditor$zh_Hant themeEditor = _Translations$themeEditor$zh_Hant._(_root);
	@override late final _Translations$seriesBrowser$zh_Hant seriesBrowser = _Translations$seriesBrowser$zh_Hant._(_root);
	@override late final _Translations$titlePage$zh_Hant titlePage = _Translations$titlePage$zh_Hant._(_root);
	@override late final _Translations$tvMenus$zh_Hant tvMenus = _Translations$tvMenus$zh_Hant._(_root);
	@override late final _Translations$lurokaPlayer$zh_Hant lurokaPlayer = _Translations$lurokaPlayer$zh_Hant._(_root);
	@override late final _Translations$lurokaSettings$zh_Hant lurokaSettings = _Translations$lurokaSettings$zh_Hant._(_root);
	@override late final _Translations$playerChrome$zh_Hant playerChrome = _Translations$playerChrome$zh_Hant._(_root);
	@override late final _Translations$tvLayout$zh_Hant tvLayout = _Translations$tvLayout$zh_Hant._(_root);
	@override late final _Translations$studios$zh_Hant studios = _Translations$studios$zh_Hant._(_root);
	@override late final _Translations$dashboard$zh_Hant dashboard = _Translations$dashboard$zh_Hant._(_root);
	@override late final _Translations$lurokaCatalog$zh_Hant lurokaCatalog = _Translations$lurokaCatalog$zh_Hant._(_root);
	@override late final _Translations$referenceDetails$zh_Hant referenceDetails = _Translations$referenceDetails$zh_Hant._(_root);
	@override late final _Translations$lurokaThemes$zh_Hant lurokaThemes = _Translations$lurokaThemes$zh_Hant._(_root);
	@override late final _Translations$customPerformance$zh_Hant customPerformance = _Translations$customPerformance$zh_Hant._(_root);
	@override late final _Translations$homeLayout$zh_Hant homeLayout = _Translations$homeLayout$zh_Hant._(_root);
	@override late final _Translations$screenTime$zh_Hant screenTime = _Translations$screenTime$zh_Hant._(_root);
	@override late final _Translations$activityStats$zh_Hant activityStats = _Translations$activityStats$zh_Hant._(_root);
	@override late final _Translations$search$zh_Hant search = _Translations$search$zh_Hant._(_root);
	@override late final _Translations$hotkeys$zh_Hant hotkeys = _Translations$hotkeys$zh_Hant._(_root);
	@override late final _Translations$fileInfo$zh_Hant fileInfo = _Translations$fileInfo$zh_Hant._(_root);
	@override late final _Translations$mediaMenu$zh_Hant mediaMenu = _Translations$mediaMenu$zh_Hant._(_root);
	@override late final _Translations$rateSheet$zh_Hant rateSheet = _Translations$rateSheet$zh_Hant._(_root);
	@override late final _Translations$accessibility$zh_Hant accessibility = _Translations$accessibility$zh_Hant._(_root);
	@override late final _Translations$tooltips$zh_Hant tooltips = _Translations$tooltips$zh_Hant._(_root);
	@override late final _Translations$audioTracks$zh_Hant audioTracks = _Translations$audioTracks$zh_Hant._(_root);
	@override late final _Translations$videoControls$zh_Hant videoControls = _Translations$videoControls$zh_Hant._(_root);
	@override late final _Translations$messages$zh_Hant messages = _Translations$messages$zh_Hant._(_root);
	@override late final _Translations$sourceLibraries$zh_Hant sourceLibraries = _Translations$sourceLibraries$zh_Hant._(_root);
	@override late final _Translations$subtitlingStyling$zh_Hant subtitlingStyling = _Translations$subtitlingStyling$zh_Hant._(_root);
	@override late final _Translations$mpvConfig$zh_Hant mpvConfig = _Translations$mpvConfig$zh_Hant._(_root);
	@override late final _Translations$dialog$zh_Hant dialog = _Translations$dialog$zh_Hant._(_root);
	@override late final _Translations$profiles$zh_Hant profiles = _Translations$profiles$zh_Hant._(_root);
	@override late final _Translations$connections$zh_Hant connections = _Translations$connections$zh_Hant._(_root);
	@override late final _Translations$serversAccounts$zh_Hant serversAccounts = _Translations$serversAccounts$zh_Hant._(_root);
	@override late final _Translations$accountPreferences$zh_Hant accountPreferences = _Translations$accountPreferences$zh_Hant._(_root);
	@override late final _Translations$discover$zh_Hant discover = _Translations$discover$zh_Hant._(_root);
	@override late final _Translations$errors$zh_Hant errors = _Translations$errors$zh_Hant._(_root);
	@override late final _Translations$libraries$zh_Hant libraries = _Translations$libraries$zh_Hant._(_root);
	@override late final _Translations$about$zh_Hant about = _Translations$about$zh_Hant._(_root);
	@override late final _Translations$serverSelection$zh_Hant serverSelection = _Translations$serverSelection$zh_Hant._(_root);
	@override late final _Translations$hubDetail$zh_Hant hubDetail = _Translations$hubDetail$zh_Hant._(_root);
	@override late final _Translations$logs$zh_Hant logs = _Translations$logs$zh_Hant._(_root);
	@override late final _Translations$startup$zh_Hant startup = _Translations$startup$zh_Hant._(_root);
	@override late final _Translations$licenses$zh_Hant licenses = _Translations$licenses$zh_Hant._(_root);
	@override late final _Translations$navigation$zh_Hant navigation = _Translations$navigation$zh_Hant._(_root);
	@override late final _Translations$explore$zh_Hant explore = _Translations$explore$zh_Hant._(_root);
	@override late final _Translations$liveTv$zh_Hant liveTv = _Translations$liveTv$zh_Hant._(_root);
	@override late final _Translations$collections$zh_Hant collections = _Translations$collections$zh_Hant._(_root);
	@override late final _Translations$playlists$zh_Hant playlists = _Translations$playlists$zh_Hant._(_root);
	@override late final _Translations$music$zh_Hant music = _Translations$music$zh_Hant._(_root);
	@override late final _Translations$watchTogether$zh_Hant watchTogether = _Translations$watchTogether$zh_Hant._(_root);
	@override late final _Translations$downloads$zh_Hant downloads = _Translations$downloads$zh_Hant._(_root);
	@override late final _Translations$shaders$zh_Hant shaders = _Translations$shaders$zh_Hant._(_root);
	@override late final _Translations$companionRemote$zh_Hant companionRemote = _Translations$companionRemote$zh_Hant._(_root);
	@override late final _Translations$videoSettings$zh_Hant videoSettings = _Translations$videoSettings$zh_Hant._(_root);
	@override late final _Translations$performanceOverlay$zh_Hant performanceOverlay = _Translations$performanceOverlay$zh_Hant._(_root);
	@override late final _Translations$externalPlayer$zh_Hant externalPlayer = _Translations$externalPlayer$zh_Hant._(_root);
	@override late final _Translations$metadataEdit$zh_Hant metadataEdit = _Translations$metadataEdit$zh_Hant._(_root);
	@override late final _Translations$matchScreen$zh_Hant matchScreen = _Translations$matchScreen$zh_Hant._(_root);
	@override late final _Translations$serverTasks$zh_Hant serverTasks = _Translations$serverTasks$zh_Hant._(_root);
	@override late final _Translations$trakt$zh_Hant trakt = _Translations$trakt$zh_Hant._(_root);
	@override late final _Translations$mdblistShelves$zh_Hant mdblistShelves = _Translations$mdblistShelves$zh_Hant._(_root);
	@override late final _Translations$seerr$zh_Hant seerr = _Translations$seerr$zh_Hant._(_root);
	@override late final _Translations$services$zh_Hant services = _Translations$services$zh_Hant._(_root);
	@override late final _Translations$offlineRecovery$zh_Hant offlineRecovery = _Translations$offlineRecovery$zh_Hant._(_root);
	@override late final _Translations$releaseUpdates$zh_Hant releaseUpdates = _Translations$releaseUpdates$zh_Hant._(_root);
	@override late final _Translations$profileIntegrations$zh_Hant profileIntegrations = _Translations$profileIntegrations$zh_Hant._(_root);
	@override late final _Translations$profileSetupGuide$zh_Hant profileSetupGuide = _Translations$profileSetupGuide$zh_Hant._(_root);
	@override late final _Translations$animeFavorites$zh_Hant animeFavorites = _Translations$animeFavorites$zh_Hant._(_root);
	@override late final _Translations$addServer$zh_Hant addServer = _Translations$addServer$zh_Hant._(_root);
	@override late final _Translations$episodeDetails$zh_Hant episodeDetails = _Translations$episodeDetails$zh_Hant._(_root);
	@override late final _Translations$tvEdgeMenu$zh_Hant tvEdgeMenu = _Translations$tvEdgeMenu$zh_Hant._(_root);
	@override late final _Translations$showDetailLayout$zh_Hant showDetailLayout = _Translations$showDetailLayout$zh_Hant._(_root);
	@override late final _Translations$iconStyles$zh_Hant iconStyles = _Translations$iconStyles$zh_Hant._(_root);
	@override late final _Translations$kidsUi$zh_Hant kidsUi = _Translations$kidsUi$zh_Hant._(_root);
}

// Path: tonight
class _Translations$tonight$zh_Hant extends Translations$tonight$zh {
	_Translations$tonight$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '今晚要看什麼？';
	@override String get shortcut => '從你的媒體庫挑選最多三部尚未看過的電影。';
	@override String get length => '可用時間';
	@override String get anyLength => '不限片長';
	@override String minutes({required Object value}) => '${value}分鐘';
	@override String upTo({required Object value}) => '不超過${value}';
	@override String get genres => '類型';
	@override String get anyGenre => '不限類型';
	@override String get matchAnyGenre => '符合任一已選類型的電影都可納入候選。';
	@override String get noGenres => '所選媒體庫沒有類型資訊。';
	@override String get genreFailed => '無法載入類型。請關閉選單後再試一次。';
	@override String get animation => '動畫';
	@override String get includeAnimation => '包含動畫';
	@override String get noAnimation => '排除動畫';
	@override String get animationOnly => '僅限動畫';
	@override String get shortlist => '今晚的候選片單';
	@override String get more => '再顯示三部';
	@override String get newSample => '繼續搜尋';
	@override String get noMore => '沒有更多結果';
	@override String get noMatches => '沒有符合條件的未看電影。請變更類型或選擇較長時間。';
	@override String get noSampleMatches => '這批候選沒有符合條件的電影。請變更篩選條件或繼續搜尋。';
	@override String get unavailable => '此個人檔案已無法使用這些推薦。';
	@override String timeToSpare({required Object duration}) => '還剩${duration}';
	@override String get details => '詳細資料';
	@override String get swap => '換掉這部';
}

// Path: mobileLibrary
class _Translations$mobileLibrary$zh_Hant extends Translations$mobileLibrary$zh {
	_Translations$mobileLibrary$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get pickerSubtitle => '選擇要探索的集合';
	@override String get searchLibraries => '搜尋圖書館';
	@override String get noLibraries => '沒有匹配的庫';
	@override String get ascending => '升序';
	@override String get descending => '降序';
	@override String get sort => '種類';
	@override String unwatchedCount({required Object count}) => '${count} 未觀看影集';
	@override String get latestEpisode => '最新一集';
}

// Path: profileStartup
class _Translations$profileStartup$zh_Hant extends Translations$profileStartup$zh {
	_Translations$profileStartup$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get autoLogin => '打開上次使用的設定文件';
	@override String get autoLoginHint => '當不需要 PIN 時自動開啟最後一個設定檔。';
	@override String get allowKidsExit => '允許不輸入家長 PIN 即可離開兒童個人檔案';
	@override String get allowKidsExitHint => '孩子無須輸入家長 PIN，即可切換至其他個人檔案。個人檔案 PIN 仍會生效。';
	@override String get chooseKidsConnection => '選擇不同的帳戶或伺服器';
	@override String get chooseKidsConnectionHint => '儲存後，連接一個單獨的帳戶或從另一個設定檔中選擇連接。';
}

// Path: subtitleUpload
class _Translations$subtitleUpload$zh_Hant extends Translations$subtitleUpload$zh {
	_Translations$subtitleUpload$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get fromPhone => '從手機傳送 SRT（QR Code）';
	@override String get deviceHint => '使用 Emby 時，字幕只會儲存在這部裝置上。';
	@override String get deviceSaved => '字幕已儲存在這部裝置上。請重新開啟影片，並在「字幕」中選取。';
	@override String get phoneFile => '請選擇 SRT 檔案（最大 5 MB）。';
	@override String get phoneReceived => '電視已收到檔案。請在電視上查看結果。';
	@override String get phoneFailed => '傳送失敗。請檢查檔案、Wi-Fi 連線和電視上的 QR Code。';
	@override String get chooseFile => '上傳字幕文件';
	@override String language({required Object name}) => 'Language: ${name}';
	@override String get localFile => 'Choose file';
	@override String get qrInstructions => 'Scan with your phone’s camera. Keep both devices on the same local network and choose an .srt file up to 5 MB.';
	@override String get qrExpired => 'This QR code has expired. Get a new code to try again.';
	@override String get qrNetworkError => 'Couldn’t open a transfer on this network. Check your TV’s connection and try again.';
	@override String get newQrCode => 'Get a new code';
	@override String get applied => 'Subtitle uploaded and selected.';
	@override String get notApplied => 'Subtitle uploaded, but couldn’t activate it yet. Check Subtitles after the server refreshes.';
	@override String get hint => '從這部裝置選擇：SRT、ASS、SSA 或 VTT，最大 5 MB。';
	@override String get success => '字幕已上傳至伺服器。當伺服器刷新該項目時它將出現。';
	@override String get failed => '無法上傳字幕。檢查檔案和伺服器權限。';
}

// Path: personSpotlight
class _Translations$personSpotlight$zh_Hant extends Translations$personSpotlight$zh {
	_Translations$personSpotlight$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get inYourLibraries => '在你的圖書館裡';
	@override String libraryTitles({required Object n}) => '在您的圖書館中 · ${n} 標題';
	@override String get readBiography => '閱讀傳記';
	@override String get newestFirst => '最新的優先';
	@override String get oldestFirst => '最老的在前';
	@override String get titleAscending => '標題 A-Z';
	@override String get sortTitles => '排序電影作品';
	@override String unwatchedEpisodes({required Object n}) => '${n} 未觀看影集';
	@override String copies({required Object n}) => '${n} 庫副本';
	@override String versions({required Object n}) => '${n} 檔案版本';
	@override String get retryTitles => '無法載入所有標題。重試';
}

// Path: detailExtras
class _Translations$detailExtras$zh_Hant extends Translations$detailExtras$zh {
	_Translations$detailExtras$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get onlineVideos => '預告片和附加內容';
	@override String get reviews => '評論';
	@override String get readReview => '閱讀完整評論';
	@override String directedBy({required Object name}) => '更多 ${name} 導演';
	@override String get startingPlayback => '正在開始播放…';
	@override String get switchingPlayer => '正在切換播放器…';
	@override String get exitTrailer => '確定要離開預告片嗎？';
	@override String get tryingAlternate => '正在嘗試其他影片…';
	@override String get previewUnavailable => '該預覽無法播放。您可以在其原始應用程式中打開它。';
	@override String get openExternally => '打開原始視頻';
}

// Path: favoriteAvailability
class _Translations$favoriteAvailability$zh_Hant extends Translations$favoriteAvailability$zh {
	_Translations$favoriteAvailability$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String availableCount({required Object count}) => '有 ${count} 個收藏的項目現已可觀看';
	@override String get viewFavorites => '查看收藏';
	@override String get available => '此收藏現已在所選媒體庫中可用。';
	@override String newEpisodes({required Object count}) => '新上線的集數：${count}';
}

// Path: mobileUi
class _Translations$mobileUi$zh_Hant extends Translations$mobileUi$zh {
	_Translations$mobileUi$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get readMore => '閱讀更多';
	@override String get readLess => '顯示較少';
	@override String get playbackTools => '播放選項';
	@override String get streamingQuality => '串流品質';
	@override String get fileVersions => '檔案版本';
	@override String get qualityAndVersions => '串流品質和檔案版本';
	@override String get hidePlaybackTools => '隱藏播放工具';
	@override String remaining({required Object time}) => '${time} 左';
	@override String endsAt({required Object time}) => '結束於 ${time}';
	@override String get collection => '你的收藏';
	@override String get nowPlaying => '正在播放';
	@override String get popularLibrary => '在您的圖書館中很受歡迎';
	@override String get weeklyLibrary => '本週您圖書館的熱門內容';
}

// Path: family
class _Translations$family$zh_Hant extends Translations$family$zh {
	_Translations$family$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '個人資料和家庭';
	@override String get yourPeople => '你的人';
	@override String get manageHint => '管理此設備上的人員、兒童的安全和觀看活動。';
	@override String get people => '人們';
	@override String peopleCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '${n}​人',
		other: '${n}人',
	);
	@override String kidsCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '${n}​子',
		other: '${n} 兒童',
	);
	@override String get you => '你';
	@override String get adult => '成人';
	@override String get child => '孩子';
	@override String get adultTeen => '成人或青少年';
	@override String get adultHint => '他們自己的設定檔、可選設定檔 PIN 和他們自己的伺服器連線。';
	@override String get childHint => '年齡限制、安全的媒體庫和適合兒童的介面。家長 PIN 可保護這些設定。';
	@override String upToAge({required Object age}) => '至年齡 ${age}';
	@override String get allAges => '所有年齡段';
	@override String get switchProfile => '切換設定檔';
	@override String get switchHint => '選擇誰在觀看。管理一個人並不改變個人資料。';
	@override String get addPerson => '新增人員';
	@override String get addChild => '添加孩子';
	@override String get addHint => '在此裝置上建立成人、青少年或兒童的個人資料。';
	@override String get emptyPeople => '為與您一起觀看的每個人騰出空間。';
	@override String get emptyKids => '還沒有孩子的個人資料。增加一個孩子來選擇年齡限制和安全圖書館。';
	@override String get safety => '兒童與安全';
	@override String get safetyHint => '家長 PIN、兒童個人檔案和年齡限制。';
	@override String get protection => '保護';
	@override String get kidsProfiles => '兒童檔案';
	@override String get backupHistory => '備份和歷史記錄';
	@override String get parentPinOn => '家長 PIN 已啟用';
	@override String get profilePin => '個人檔案 PIN';
	@override String get confirmParentPin => '確認家長 PIN';
	@override String get parentPinOff => '尚未設定家長 PIN';
	@override String get missingPin => '設定家長 PIN 以保護這些設定。';
	@override String get hideScope => '在此 Luroka 個人資料中隱藏兒童的活動，使其無法繼續觀看。這不會更改共享伺服器觀看歷史記錄。';
	@override String get localScope => '兒童個人資料和限制儲存在此裝置上。使用相同伺服器帳戶的設定檔仍共用該帳戶的觀看進度。';
	@override String get clearHistoryConfirm => '允許孩子觀看的影片再次出現在「繼續觀看」嗎？兒童資料、限制、觀看時間統計和伺服器觀看歷史記錄將被保留。';
	@override String get editRestrictions => '編輯兒童限制';
	@override String get activity => '觀看活動';
	@override String namedActivity({required Object name}) => '${name} 的觀賞活動';
	@override String get thisProfile => '此簡介';
	@override String get activityScope => 'Luroka 在此裝置上記錄的活動設定檔的播放時間。這些是統計數據，而不是查看限製或完整的伺服器歷史記錄。';
	@override String get activityUnavailable => '此個人資料尚無法查看活動。';
	@override String get finished => '完畢';
}

// Path: posterDetails
class _Translations$posterDetails$zh_Hant extends Translations$posterDetails$zh {
	_Translations$posterDetails$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get showThemeMusic => '播放主題音樂';
	@override String get showThemeMusicDescription => '在伺服器上可用時，在其詳細資訊頁面開啟時播放電影或節目的主題。';
	@override String get catalogEpisodeInfo => '在目錄卡上顯示劇集數和運行時間';
	@override String get catalogEpisodeInfoDescription => '在「發現」海報上顯示劇集數和平均時長。';
	@override String get title => '海報詳情';
	@override String get description => '在 Studio、搜尋、發現和圖書館的海報下方顯示標題、年份和 IMDb 評級。缺少的 IMDb 評級保持隱藏狀態。對於純藝術作品海報請關閉。';
}

// Path: libraryPolish
class _Translations$libraryPolish$zh_Hant extends Translations$libraryPolish$zh {
	_Translations$libraryPolish$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get compactTvNavigation => '緊湊的圖書館導航';
	@override String get compactTvNavigationDescription => '在滑出式選單中顯示庫部分和瀏覽選項，為海報留出更多空間。';
	@override String get openLibraryMenu => '開啟庫選單';
	@override String get posterDetails => '海報詳情';
	@override String get showPosterDetails => '顯示海報詳細資料·姓名、年份和 IMDb';
	@override String get hidePosterDetails => '隱藏海報詳細信息';
	@override String get overview => '概述';
	@override String get refreshing => '刷新圖書館…';
	@override String get serverCollections => '該伺服器上的所有集合';
	@override String get serverPlaylists => '該伺服器上的所有影片播放列表';
	@override String get libraryCollections => '圖書館的館藏';
	@override String get searchCollections => '搜尋收藏';
	@override String get searchPlaylists => '搜尋播放列表';
	@override String get searchHint => '按名稱搜尋';
	@override String get titleAscending => '標題 A-Z';
	@override String get titleDescending => '標題 Z–A';
	@override String get clearFilters => '清除過濾器';
	@override String get playlistEmptyTitle => '您的電影之夜，按照您的順序';
	@override String get playlistEmptyHint => '打開標題的“更多”選單，然後選擇“新增到播放清單”以建立您​​的第一個播放清單。';
	@override String get noMatches => '沒有匹配的名字';
	@override String get indexing => '搜尋完整目錄...';
}

// Path: showSchedule
class _Translations$showSchedule$zh_Hant extends Translations$showSchedule$zh {
	_Translations$showSchedule$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get today => '今天';
	@override String get tomorrow => '明天';
	@override String get latestUpcoming => '最新及即將推出的';
	@override String get latestEpisode => '最新一集';
	@override String get upcoming => '即將推出';
	@override String get inLibrary => '在你的圖書館裡';
	@override String get notInLibrary => '不在你的圖書館裡';
	@override String get notYetAired => '尚未播出';
	@override String episode({required Object number}) => '影集 ${number}';
	@override String get caughtUp => '你們都被困住了';
	@override String get finished => '您已完成本系列';
	@override String nextAirs({required Object date}) => '下一集播出 ${date}';
	@override String get watchBeginning => '從頭開始觀看';
	@override String get replay => '重播';
	@override String get playNext => '播放下一個';
}

// Path: awardsCatalog
class _Translations$awardsCatalog$zh_Hant extends Translations$awardsCatalog$zh {
	_Translations$awardsCatalog$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get awards => '獎項';
	@override String get customize => '客製化';
	@override String get chooseShelves => '客製化發現';
	@override String get shelvesDescription => '在“發現”中選擇您想要的行。獎項行顯示您圖書館的得獎者。您的選擇將儲存到此設定檔中。';
	@override String get restoreShelves => '恢復預設設定';
	@override String get charts => 'IMDb 圖表';
	@override String get generalShelves => '流行和趨勢';
	@override String get saveShelvesFailed => '無法儲存您的“發現”選擇。請再試一次。';
	@override String get comedyActress => '喜劇女主角';
	@override String get leadDramaActor => '男主角·戲劇';
	@override String get leadDramaActress => '女主角·戲劇';
	@override String get comedySupportingActor => '男配角喜劇';
	@override String get comedySupportingActress => '女配角喜劇';
	@override String get leadingPerformance => '銀熊獎最佳主演';
	@override String get globesComedySeries => '最佳音樂劇或喜劇電視劇';
	@override String get limitedSupportingActor => '男配角限定劇或電影';
	@override String get limitedSupportingActress => '女配角限定劇或電影';
	@override String get berlinDocumentary => '柏林影展紀錄片獎';
	@override String get title => '獎項及節日';
	@override String get chooseCategory => '選擇獎項類別';
	@override String get winners => '得獎者';
	@override String get nominees => '提名者';
	@override String get releaseDecade => '發布十年';
	@override String get allYears => '所有年份';
	@override String get loading => '正在載入獎項名稱...';
	@override String get matching => '在您的圖書館中尋找這些標題...';
	@override String get unavailable => '目前無法獲得獎項數據。再試一次。';
	@override String get empty => '您的可見圖書館中沒有與此類別相符的標題。';
	@override String get coverage => '會員資格來自維基數據，可能不完整。演員和導演類別顯示他們獲獎的電影或節目。年份指的是頭銜發布，而不是儀式。';
	@override String get picture => '最佳影片';
	@override String get film => '最佳影片';
	@override String get international => '最佳國際劇情片';
	@override String get internationalFilm => '最佳國際電影';
	@override String get nonEnglishFilm => '最佳非英語電影';
	@override String get animated => '最佳動畫長片';
	@override String get animatedFilm => '最佳動畫電影';
	@override String get documentary => '最佳紀錄片';
	@override String get director => '最佳導演';
	@override String get actor => '最佳男主角';
	@override String get actress => '最佳女主角';
	@override String get supportingActor => '最佳男配角';
	@override String get supportingActress => '最佳女配角';
	@override String get originalScreenplay => '最佳原創劇本';
	@override String get adaptedScreenplay => '最佳改編劇本';
	@override String get screenplay => '最佳劇本';
	@override String get cinematography => '最佳攝影';
	@override String get editing => '最佳剪輯';
	@override String get score => '最佳原創配樂';
	@override String get song => '最佳原創歌曲';
	@override String get sound => '最佳音效';
	@override String get effects => '最佳視覺效果';
	@override String get productionDesign => '最佳製作設計';
	@override String get costume => '最佳服裝設計';
	@override String get makeup => '最佳化妝及髮型設計';
	@override String get dramaSeries => '傑出劇集';
	@override String get comedySeries => '傑出喜劇系列';
	@override String get limitedSeries => '傑出限量系列';
	@override String get animatedProgram => '優秀動畫節目';
	@override String get comedyActor => '主演·喜劇';
	@override String get limitedActor => '主演限定劇或電影';
	@override String get limitedActress => '女主角·限定劇或電影';
	@override String get limitedDirecting => '導演限定劇或電影';
	@override String get britishFilm => '最佳英國電影';
	@override String get goldenBear => '金熊';
	@override String get grandJury => '評審團大獎';
	@override String get jury => '評審團獎';
	@override String get teddy => '泰迪獎';
	@override String get goldenLion => '金獅獎';
	@override String get volpiActor => '沃爾皮杯·最佳男主角';
	@override String get volpiActress => '沃爾皮杯·最佳女主角';
	@override String get queerLion => '酷兒獅子';
	@override String get dramaFilm => '最佳影片劇情片';
	@override String get comedyFilm => '最佳音樂或喜劇電影';
	@override String get dramaActor => '劇情類最佳男主角';
	@override String get dramaActress => '劇情類最佳女主角';
	@override String get usDramatic => '美國劇情片評審團大獎';
	@override String get documentaryJury => '紀錄片評審團大獎';
	@override String get worldCinema => '世界電影評審團大獎';
	@override String get dramaticAudience => '美國戲劇觀眾獎';
	@override String get usDirecting => '美國導演獎';
	@override String get peopleChoice => '人民選擇獎';
	@override String get canadianFilm => '最佳加拿大電影';
	@override String get firstFeature => '最佳處女作';
	@override String get cassavetes => '約翰·卡索維茨獎';
	@override String get scienceFiction => '最佳科幻片';
	@override String get fantasy => '最佳奇幻片';
	@override String get horror => '最佳恐怖片';
	@override String get action => '最佳動作或冒險片';
	@override String get thriller => '最佳驚悚片';
}

// Path: searchDiscovery
class _Translations$searchDiscovery$zh_Hant extends Translations$searchDiscovery$zh {
	_Translations$searchDiscovery$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get suggestions => '值得一看的東西';
	@override String get collections => '獎項及收藏';
	@override String get collectionsHint => '來自您圖書館的獲獎者和精選圖表';
	@override String get all => '所有發現';
	@override String get awards => '獎項及排行榜';
}

// Path: lurokaPlayerDesign
class _Translations$lurokaPlayerDesign$zh_Hant extends Translations$lurokaPlayerDesign$zh {
	_Translations$lurokaPlayerDesign$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get seeking => '尋求預覽';
	@override String get keepWatching => '繼續關注';
	@override String get upNext => '接下來';
	@override String playingIn({required Object seconds}) => '在 ${seconds} 中播放';
}

// Path: lurokaWorkspace
class _Translations$lurokaWorkspace$zh_Hant extends Translations$lurokaWorkspace$zh {
	_Translations$lurokaWorkspace$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get everyday => '每天';
	@override String get homeDiscovery => '居家與探索';
	@override String get librariesAccounts => '圖書館和帳戶';
	@override String get profilesFamily => '個人資料和家庭';
	@override String get thisDevice => '這個裝置';
	@override String get thisProfile => '此簡介';
	@override String get searchSettings => '搜尋設定';
	@override String get savedAutomatically => '變更會自動儲存。日常和進階僅變更顯示的控制項。';
	@override String get audioSubtitles => '音訊和字幕';
	@override String get audioDescription => '聲音輸出、音量和字幕外觀。連線時使用帳戶首選項為每個伺服器帳戶設定首選語言。';
	@override String get pictureSound => '影像和聲音';
	@override String get pictureDescription => '該裝置的幀速率匹配、解析度、HDR 和 Dolby Vision 調整。';
	@override String get engineDescription => '播放器引擎、解碼、自訂配置和進階播放規則。';
	@override String get networkStreaming => '網路與串流媒體';
	@override String get networkDescription => '串流品質、直接播放編解碼器首選項和頻寬選擇。';
	@override String get homeOptions => '主頁選項';
	@override String get refreshHome => '刷新主頁並立即流行';
	@override String get customizeHome => '客製化首頁';
	@override String get spotlight => '主頁聚焦';
	@override String get rotateSpotlight => '自動旋轉特色標題';
	@override String get rotateDescription => '當 首頁 空閒時旋轉。互動暫停旋轉；瀏覽書架、開啟頁面或離開應用程式會使其完全暫停。';
	@override String get rotationInterval => '精選標題之間的時間';
}

// Path: mobileFixes
class _Translations$mobileFixes$zh_Hant extends Translations$mobileFixes$zh {
	_Translations$mobileFixes$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get connectionRecoveryHint => '伺服器不可用？管理您的帳戶或連接其他伺服器。';
}

// Path: downloadsRedesign
class _Translations$downloadsRedesign$zh_Hant extends Translations$downloadsRedesign$zh {
	_Translations$downloadsRedesign$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get shelfSize => '每個貨架的物品';
	@override String get shelfSizeHint => '在「繼續觀看」和推薦架中顯示 16、32 或 48 項。伺服器可能會傳回較少的可用標題。';
	@override String get subtitle => '您最喜歡的，已準備好踏上旅程。';
	@override String get transfers => '接送服務';
	@override String get ready => '離線就緒';
	@override String get active => '正在下載';
	@override String get waiting => '等待';
	@override String get downloaded => '已下載';
	@override String get speed => '下載速度';
	@override String get notificationProgress => '{progress} · {networkSpeed} · {timeRemaining} 剩餘';
}

// Path: kidsShelf
class _Translations$kidsShelf$zh_Hant extends Translations$kidsShelf$zh {
	_Translations$kidsShelf$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get quietScenery => '寧靜夜景';
	@override String get movieShelf => '電影時間';
	@override String get showShelf => '影集';
	@override String get aurora => 'Aurora';
	@override String get marquee => '天棚';
	@override String get electric => '電動';
	@override String get midnight => '午夜';
	@override String get yourShelf => '你的電影架';
	@override String get all => '一切';
	@override String get pickSomething => '你想看什麼？';
	@override String get atmosphere => '首頁氛圍';
	@override String get atmosphereHint => '選擇兒童首頁的顏色。樹屋會保持不變。';
	@override String get sunshine => '陽光';
	@override String get berry => '莓果';
	@override String get mint => '薄荷';
	@override String get sky => '天空';
	@override String get atmospherePreview => '首頁預覽';
}

// Path: kidsHome
class _Translations$kidsHome$zh_Hant extends Translations$kidsHome$zh {
	_Translations$kidsHome$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get everything => '為你';
	@override String get keepWatching => '繼續關注';
	@override String get emptyFilter => '這裡還什麼都沒有。為你嘗試一下，或讓你的成年人添加一些你喜歡的東西。';
}

// Path: tvSettingsV2
class _Translations$tvSettingsV2$zh_Hant extends Translations$tvSettingsV2$zh {
	_Translations$tvSettingsV2$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get watchingAppearance => '觀看與外觀';
	@override String get accountsSystem => '帳戶與系統';
	@override String get audioHint => '偏好的音訊語言、聲音輸出和音量';
	@override String get backupHint => '建立或還原加密備份';
	@override String get downloadsHint => '儲存空間與下載偏好';
	@override String get moreThemes => '更多主題和自訂顏色';
	@override String get moreThemesHint => '開啟所有可用的預設和自訂主題選項。';
	@override String get previewLive => '即時預覽';
	@override String get previewIllustration => '預覽範例';
	@override String previewShelfCount({required Object count}) => '每個貨架最多 ${count} 件物品';
	@override String get simple => '簡單的';
	@override String get homeNavigation => '首頁與導航';
	@override String get libraryCards => '圖書館和卡片';
	@override String get accountsLibraries => '帳戶和圖書館';
	@override String get profilesFamily => '個人資料和家庭';
	@override String get aboutSupport => '關於與支持';
	@override String get playback => '回放';
	@override String get homeHint => '選擇主頁和導覽中顯示的內容。';
	@override String get libraryHint => '調整海報尺寸、標籤和觀看指示器。';
	@override String get advancedPlayback => '播放器引擎與串流媒體';
	@override String get advancedPlaybackHint => '播放器、視訊輸出、串流媒體和進階播放選項。';
	@override String get advancedTools => '診斷和備份';
	@override String get advancedToolsHint => '日誌、故障排除、設定備份和重置。';
	@override String get themePreview => '主題預覽';
	@override String get libraryPreview => '庫預覽';
	@override String get homePreview => '首頁預覽';
	@override String get homePreviewStyle => '首頁預覽樣式';
	@override String get subtitlePreview => '字幕預覽';
	@override String get subtitleSample => '您的字幕將如下所示。';
	@override String get previewPlaceholder => '您的作品出現在這裡';
	@override String get posterSize => '海報尺寸';
	@override String get serverRecommendations => '來自伺服器的首頁推薦';
	@override String get tvLayout => '使用電視佈局';
	@override String get hardwareDecode => '使用硬體視訊解碼';
	@override String get serverNames => '在主行上顯示伺服器名稱';
	@override String get settingsSaved => '變更會自動儲存。';
	@override String get morePlayback => '進階播放';
	@override String get screenDisplay => '影像和聲音';
	@override String get engine => '播放器引擎';
	@override String get network => '串流媒體與網路';
	@override String get performance => '表現';
	@override String get simpleAudio => '語言和字幕外觀';
}

// Path: settingsRedesign
class _Translations$settingsRedesign$zh_Hant extends Translations$settingsRedesign$zh {
	_Translations$settingsRedesign$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get themeEffects => '主題和效果';
	@override String get libraryLayout => '圖書館佈局';
	@override String get posterInformation => '海報訊息';
	@override String get libraryBehavior => '圖書館行為';
	@override String get appearanceHint => '自訂 Luroka 的外觀、佈局和行為。';
	@override String get livePreview => '即時預覽';
	@override String get previewHint => '查看您的圖書館在目前設定下的外觀。';
	@override String get showLiveTv => '顯示直播電視';
	@override String get showLiveTvHint => '當連接的伺服器支援時，在導航中顯示直播電視。這不會改變您的伺服器。';
	@override String get aboutTagline => '你的媒體。你的空間。';
	@override String get aboutDescription => 'Luroka 將您的 Plex、Jellyfin 和 Emby 庫整合到手機、電視和桌上型電腦的電影播放器中。';
	@override String get aboutFeatures => '瀏覽您的圖書館、恢復電影和節目、個人化個人資料、享受下載並一起觀看。透過相容的伺服器即可觀看直播電視。';
	@override String get services => '連結您的世界';
	@override String get updateSource => '更新來源';
	@override String get updateSourceHint => '您的 Luroka 發布來源的 HTTPS 位址。您的經銷商可以在應用程式中對此進行預先配置。';
	@override String get updateNotConfigured => '此版本未配置自動更新。';
	@override String get downloadInstall => '下載並安裝';
	@override String get installUpdate => '安裝更新';
	@override String get downloading => '正在下載更新...';
	@override String get downloadFailed => '無法下載或驗證更新。請再試一次。';
	@override String get installPermission => '允許 Luroka 在 Android 設定中安裝更新，然後返回並選擇安裝更新。';
	@override String get updateReady => '下載已驗證。準備安裝。';
	@override String get releaseNotes => '發行說明';
	@override String get invalidFeed => '輸入有效的 HTTPS 更新來源位址。';
}

// Path: onboarding
class _Translations$onboarding$zh_Hant extends Translations$onboarding$zh {
	_Translations$onboarding$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get privateQr => 'Luroka 私人 QR 碼';
	@override String get serverType => '伺服器類型';
	@override String get signInAndSend => '登入並傳送';
	@override String get connectionSent => '已傳送連線資訊。請在電視上完成設定。';
	@override String get usePhoneServer => '使用這支手機上的伺服器';
	@override String get tvSession => '輸入密碼，為電視建立獨立的工作階段。';
	@override String get chooseLibraries => '選擇媒體庫';
	@override String get deferAll => '如果稍後選擇，將顯示所有未隱藏且可存取的媒體庫。';
	@override String get deferSelection => '如果稍後選擇，新的媒體庫不會自動加入已儲存的選擇。';
	@override String get scanHint => '使用手機上的 Luroka 掃描 QR 碼。';
	@override String nearbyHint({required Object product}) => '在您的網路中尋找 ${product} 伺服器。';
	@override String get manualHint => '輸入網址或 IP 位址。';
	@override String get displaySound => '顯示與音效';
	@override String get sideMenu => '顯示側邊選單';
	@override String progress({required Object step, required Object total}) => '第 ${step} 步，共 ${total} 步';
	@override String get restoreBackup => '還原備份';
	@override String get method => '您想如何連線？';
	@override String get nearby => '尋找本機伺服器';
	@override String get noNearby => '找不到附近的伺服器。';
	@override String get removeServer => '移除伺服器';
	@override String get removeTitle => '移除伺服器？';
	@override String removeMessage({required Object profile, required Object server}) => '要從個人檔案「${profile}」移除伺服器「${server}」嗎？此個人檔案從該伺服器下載的檔案也可能會被刪除。其他個人檔案仍可存取。';
	@override String get newServer => '剛連線';
	@override String get connectStep => '01 · 連接';
	@override String get connectTitle => '歡迎來到Luroka';
	@override String get connectHint => '選擇媒體伺服器以開始使用。';
	@override String get serverAddressHint => '輸入您的伺服器位址，或選擇在您的網路上找到的伺服器。';
	@override String get serverSignInHint => '使用您的伺服器使用者名稱和密碼連接您的圖書館。';
	@override String get serverAddressTitle => '伺服器位址';
	@override String get serverAccountTitle => '您的伺服器帳戶';
	@override String get plexHomeTitle => '選擇您的 Plex 家庭用戶';
	@override String get plexHomeHint => '選擇要使用其庫的 Plex 用戶。接下來，您將設定您的 Luroka 設定檔。';
	@override String get chooseService => '選擇您的服務';
	@override String get profileStep => '02 · 你的個人資料';
	@override String get profileTitle => '建立您的個人檔案';
	@override String get profileHint => '為您的 Luroka 個人資料選擇名稱和頭像。您關聯的帳戶保持不變。';
	@override String get readyStep => '03 · 準備觀看';
	@override String get readyTitle => '多一點你。';
	@override String get readyHint => '將您的服務集中在一起或為其他人騰出空間。您以後可以隨時執行此操作。';
	@override String get addService => '連接另一個服務';
	@override String get editProfile => '編輯您的姓名和頭像';
	@override String get connected => '已連接並準備就緒';
	@override String get backToProfile => '返回您的個人資料';
	@override String get showOtherPlexHome => '顯示其他 Plex 首頁 會員';
	@override String get showOtherPlexHomeHint => '預設關閉。您使用過的 Luroka 個人資料和 Plex Home 會員仍然可見。開啟選擇其他人。';
}

// Path: household
class _Translations$household$zh_Hant extends Translations$household$zh {
	_Translations$household$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '您的 Luroka 家庭';
	@override String get welcome => '讓 Luroka 成為您的';
	@override String get welcomeHint => '您的第一個帳戶已連線。在開始觀看之前，個性化您的個人資料或添加其他人。';
	@override String get profiles => '型材和家居';
	@override String get manageHint => '新增人員、更改圖片以及管理每個個人資料的連接。';
	@override String get addProfile => '新增 Luroka 設定文件';
	@override String get addHint => '每個人都可以連接自己的 Plex、Emby 或 Jellyfin 登入。僅向他們顯示添加到其個人資料中的連接。';
	@override String get sharedHint => '重複使用另一個設定檔的連線會共用該伺服器使用者的觀看狀態和播放進度。選擇單獨的登入以取得獨立的觀看記錄。';
	@override String get personalise => '個性化個人資料';
	@override String get changePicture => '更改個人資料圖片';
	@override String get pictureHint => '選擇 Luroka 頭像或照片。這僅更改該裝置上的圖片；您的伺服器帳戶未受影響。';
	@override String get serverPicture => '使用伺服器圖片/縮寫';
	@override String get choosePhoto => '選擇一張照片';
	@override String get photoHint => 'JPEG、PNG 或其他支援的影像，最大 10 MB。照片已調整大小並儲存在此裝置上。';
	@override String get pictureSaved => '個人資料圖片已更新';
	@override String get pictureFailed => '無法更新個人資料圖片。嘗試使用最大 10 MB 的受支援影像。';
	@override String get saveFailed => '無法儲存設定檔設定。請再試一次。';
	@override String get startWatching => '開始觀看';
	@override String get manageProfiles => '管理或切換設定檔';
	@override String get addLater => '您可以稍後在「設定」→「個人資料和家庭」中新增更多人。';
	@override String get connectionRequired => '新增伺服器連線以完成此設定檔的設定。';
	@override String get mountain => '山';
	@override String get orbit => '探險家';
	@override String get waves => '海洋';
	@override String get blossom => '開花';
	@override String get lightning => '閃電';
	@override String get moon => '月亮';
	@override String get avatarGallery => '選擇頭像';
	@override String get avatarIllustrationHint => '原創插圖肖像、孩子和動物朋友';
	@override String get avatarPortraitSunrise => '日出肖像';
	@override String get avatarPortraitMeadow => '草地肖像';
	@override String get avatarPortraitBerry => '莓果肖像';
	@override String get avatarPortraitGolden => '金色肖像';
	@override String get avatarPortraitIndigo => '靛藍肖像';
	@override String get avatarPortraitOcean => '海洋肖像';
	@override String get avatarKidArtist => '小藝術家';
	@override String get avatarKidSkater => '小滑冰者';
	@override String get avatarCat => '好奇的貓';
	@override String get avatarDog => '快樂的狗';
	@override String get avatarPanda => '貓熊';
	@override String get avatarOwl => '貓頭鷹';
	@override String get avatarFox => '狐狸';
	@override String get avatarDinosaur => '恐龍';
	@override String get avatarRobot => '機器人';
}

// Path: detailComposition
class _Translations$detailComposition$zh_Hant extends Translations$detailComposition$zh {
	_Translations$detailComposition$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get startOver => '重新開始';
	@override String get seriesCast => '系列演員表';
	@override String get streamingQuality => '串流品質...';
	@override String get trailer => '拖車';
	@override String get manageMedia => '管理媒體...';
	@override String get playbackOptions => '播放選項...';
	@override String get moreActions => '更多行動';
	@override String get watched => '看過';
	@override String get unwatched => '無人看管';
	@override String endsAt({required Object time}) => '結束於 ${time}';
	@override String get automatic => '自動的';
	@override String get usePreferences => '使用您的播放首選項';
	@override String get mediaInformation => '媒體資訊';
	@override String get fullFileInformation => '完整的文件訊息';
	@override String get castAndCrew => '演職人員';
}

// Path: kids
class _Translations$kids$zh_Hant extends Translations$kids$zh {
	_Translations$kids$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get serverAccount => '伺服器與帳號';
	@override String get serverAccountHint => '選擇此個人檔案從哪裡觀看電影和影集。';
	@override String get useCurrentAccount => '使用我目前的帳號';
	@override String get currentAccountHint => '觀看進度可能會與你的個人檔案共用。';
	@override String get differentAccountHint => '在下一步登入，或選擇已儲存的連線。';
	@override String get continueToConnection => '繼續設定連線';
	@override String get createProfile => '建立個人檔案';
	@override String get manageConnections => '管理連線';
	@override String get approvedOnly => '僅限已核准的影片';
	@override String get approvedOnlyHint => '開啟電影或影集，選擇「更多」→「核准兒童觀看」。年齡和媒體庫限制仍然適用，清單新增的影片不會自動核准。';
	@override String get approvedTitles => '已核准的影片';
	@override String get approveForKids => '核准兒童觀看';
	@override String get watchAgain => '再看一次';
	@override String get myFavorites => '我的最愛';
	@override String get newEpisodesOfMyShows => '我的影集新集數';
	@override String get parentList => '家長挑選的 MDBList';
	@override String get parentListHint => '選擇一份清單放在兒童首頁。只會顯示此個人檔案允許的影片。';
	@override String get allLibrariesHint => '新加入的電影和影集媒體庫也會包含在內。關閉此選項可選擇特定媒體庫。';
	@override String get appearanceSection => '外觀';
	@override String get disableParentPin => '關閉家長 PIN 碼';
	@override String get disableParentPinConfirm => '關閉所有兒童設定檔的家長 PIN 碼？兒童可以切換到未受保護的設定檔並繞過螢幕使用時間限制。設定檔 PIN 碼仍然有效。';
	@override String get discardAction => '捨棄變更';
	@override String get discardMessage => '你的變更尚未儲存。';
	@override String get discardTitle => '捨棄變更？';
	@override String get editorTitle => '兒童設定檔設定';
	@override String libraryCount({required Object count}) => '已選擇媒體庫：${count}';
	@override String get moreSection => '更多';
	@override String get pinChoice => '使用家長 PIN 碼';
	@override String get pinChoiceHint => '建議使用。沒有家長 PIN 碼時，兒童可以切換到未受保護的設定檔並變更兒童設定，也可以透過切換設定檔繞過螢幕使用時間限制。';
	@override String get pinDifference => '家長 PIN 碼保護兒童設定，設定檔 PIN 碼保護個別設定檔。離開兒童設定檔是否需要家長 PIN 碼須另外設定。';
	@override String get pinDisabledWarning => '沒有家長 PIN 碼時，兒童可以離開兒童設定檔並使用未受保護的設定檔，也可以透過切換設定檔繞過螢幕使用時間限制。各設定檔的 PIN 碼仍然有效。';
	@override String get profileSection => '設定檔';
	@override String get timeLimitNoPinHint => '切換設定檔以管理螢幕使用時間。沒有家長 PIN 碼時，任何人都可以切換到未受保護的設定檔。';
	@override String get watchSection => '允許觀看的內容';
	@override String get timeLimits => '螢幕時間限制';
	@override String get dailyWatchLimit => '每日觀看時長';
	@override String get dailyWatchLimitHint => '每天限制該裝置上的影片播放。';
	@override String get noTimeLimit => '無限制';
	@override String minutesLimit({required Object minutes}) => '${minutes} 分鐘';
	@override String get bedtime => '就寢時間';
	@override String get bedtimeHint => '需要家長 PIN 才能在這些時間內使用此設定檔。';
	@override String get bedtimeStart => '就寢時間開始';
	@override String get bedtimeEnd => '就寢時間結束';
	@override String get timeLimitReached => '今天的觀看時間已結束';
	@override String get bedtimeReached => '睡覺時間到了';
	@override String get timeLimitParentHint => '請家長輸入 PIN，讓此使用者繼續觀看。';
	@override String get parentUnlock => '家長解鎖';
	@override String get backupProfile => '備份孩子的個人資料';
	@override String get backupExplain => '備份此設定檔的已儲存名稱、字元、限制、外觀和本機檢視排除。不包括家長 PIN、伺服器登入、下載和伺服器播放進度。';
	@override String get saveBackupFile => '儲存備份文件';
	@override String get copyBackup => '複製備份文字';
	@override String backupSaved({required Object path}) => '兒童個人資料備份儲存到 ${path}';
	@override String get backupCopied => '兒童個人資料備份已複製';
	@override String get backupFailed => '無法儲存孩子的個人資料備份。請再試一次。';
	@override String get restoreProfile => '恢復孩子的個人資料';
	@override String get chooseBackupFile => '選擇備份文件';
	@override String get pasteBackup => '貼上備份文字';
	@override String get backupText => '兒童個人資料備份 JSON';
	@override String get pasteFromClipboard => '從剪貼簿貼上';
	@override String get restoreReview => '查看這些恢復的設置，然後儲存以使用當前的伺服器連接建立新的兒童設定檔。現有設定檔不會被覆蓋。庫選擇和查看排除僅匹配相同的伺服器/庫 ID。';
	@override String get restoreInvalid => '這不是有效的受支援的兒童個人資料備份。選擇 Luroka 兒童個人資料 JSON 備份。';
	@override String get deleteProfile => '刪除孩子的個人資料';
	@override String deleteExplain({required Object name}) => '從 Luroka 中刪除 ${name} 嗎？他們的本地設定、下載和查看排除將被刪除。您的伺服器帳戶和伺服器端歷史記錄將會保留。如果您想稍後恢復設定文件，請先建立備份。';
	@override String get profileDeleted => '兒童資料已刪除';
	@override String get allowedLibraries => '允許的庫';
	@override String get unavailableLibrary => '先前選擇的庫（目前不可用）';
	@override String get allLibraries => '允許所有連接的電影和電視庫';
	@override String get librariesExplain => '關閉此選項以選擇特定的庫。年齡和動畫規則仍然適用於所選庫。使用選擇時不會自動新增庫。';
	@override String get librariesUnavailable => '未加载任何电影或电视库。連接到伺服器並打開庫，然後返回此處進行選擇。';
	@override String get noLibrariesSelected => '未選擇圖書館：該孩子將看不到任何書名。';
	@override String get animationOnly => '僅動畫';
	@override String get animationExplain => '僅顯示伺服器上標有動畫類型的標題。這並不能取代年齡限制：動畫也可以針對成年人。缺失的流派元資料被隱藏。';
	@override String get allowUnrated => '允許沒有年齡分級的標題';
	@override String get unratedExplain => '預設關閉。啟用後，如果庫和動畫規則允許，可能會出現缺失或未評級的分類。他們的適合性不能用年齡來檢驗。超過年齡限制的已知評級和未識別的分類仍然隱藏。';
	@override String get whoIsWatching => '誰在看？';
	@override String get chooseAdventure => '充滿大冒險的小世界。';
	@override String get chooseProfile => '選擇您的空間。讓它成為一個電影之夜。';
	@override String welcome({required Object name}) => '嗨，${name}！';
	@override String welcomeOlder({required Object name}) => '你的下一個精彩故事，${name}。';
	@override String get homeSubtitle => '大冒險。小發現。一切都是為了你。';
	@override String get homeSubtitleOlder => '尋找新的最愛。從上次停下的地方繼續。';
	@override String get featured => '今天的大冒險';
	@override String get featuredOlder => '在聚光燈下';
	@override String get moreInfo => '更多資訊';
	@override String get movies => '電影';
	@override String get shows => '影集';
	@override String get profiles => '型材';
	@override String get adultBadge => '大人';
	@override String get avatar => '選擇你的角色';
	@override String get avatarExplorer => '太空探索者';
	@override String get avatarFox => '狐狸';
	@override String get avatarDinosaur => '恐龍';
	@override String get avatarRobot => '機器人';
	@override String get avatarChildArtist => '小藝術家';
	@override String get avatarChildSkater => '小滑冰者';
	@override String get avatarSunrisePerson => '日出肖像';
	@override String get avatarOceanPerson => '海洋肖像';
	@override String get avatarCat => '好奇的貓';
	@override String get avatarDog => '快樂的狗';
	@override String get avatarPanda => '貓熊';
	@override String get avatarOwl => '貓頭鷹';
	@override String get avatarBear => '熊';
	@override String get continueAdventure => '繼續冒險';
	@override String get freshStories => '新故事等待發現';
	@override String get yourMovies => '電影時的最愛';
	@override String get yourShows => '還有一集';
	@override String get emptyHint => '當您的伺服器具有允許年齡分類的遊戲時，新的冒險將會出現在此。';
	@override String get title => 'Luroka 兒童版';
	@override String get addProfile => '新增孩子個人資料';
	@override String get parentalControls => '家長監護';
	@override String get parentPin => '家長 PIN';
	@override String get setParentPin => '設定家長 PIN';
	@override String get changeParentPin => '變更家長 PIN';
	@override String get pinExplain => '此 PIN 可保護這部裝置上的成人個人檔案和家長監護功能。';
	@override String get name => '孩子的名字';
	@override String get ageGroup => '允許的年齡分類';
	@override String get allAges => '所有年齡層 · G、TV-​​Y、TV-G、U';
	@override String get age7 => '最多 7 個·還有 PG、TV-​​PG、TV-​​Y7';
	@override String get age12 => '最多 12 個 · 還有 12 和 12A';
	@override String get age16 => '最多 16 個 · 還有 PG-13、TV-14、15 和 16';
	@override String get ratingExplain => '超過年齡限制的標題和無法識別的分類將被隱藏。沒有評級的標題將被隱藏，除非您在下面允許它們。未分級的劇集可以繼承已核准的系列分類。評級取決於伺服器的元資料。';
	@override String get theme => '孩子們的樣子';
	@override String get themeExplain => '當此設定檔處於活動狀態時，請使用彩色主題。';
	@override String get sharedLogin => '使用您現有的伺服器登入。 Plex/Emby 進度和觀看狀態保持共享。限制和兒童個人資料儲存在此裝置上。';
	@override String get hideWatched => '從我的「繼續觀看」中隱藏孩子們的觀看內容';
	@override String get hideExplain => '隱藏此裝置上兒童個人資料播放的影片和整個系列。這不會將它們從您的庫中刪除或更改伺服器歷史記錄。';
	@override String get clearHistory => '重置兒童的觀看排除';
	@override String get historyReset => '兒童觀看排除重置';
	@override String get blocked => '此標題在此兒童個人資料中不可用。';
	@override String get switchProfile => '切換設定檔';
	@override String get manageFromAdult => '切換到成人設定檔以管理設定。';
	@override String get noConnections => '在新增兒童個人資料之前，將伺服器連接到您的成人個人資料。';
	@override String get created => '兒童檔案已創建';
	@override String get updated => '孩子的個人資料已更新';
	@override String get saveFailed => '無法保存家長監護。請再試一次。';
	@override String get kidsBadge => '孩子們';
}

// Path: lurokaDiscovery
class _Translations$lurokaDiscovery$zh_Hant extends Translations$lurokaDiscovery$zh {
	_Translations$lurokaDiscovery$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get setupIntro => '無需帳戶即可使用探索功能。連接 TMDb 以查看每週趨勢。';
	@override String get enterKeyManually => '手動輸入金鑰';
	@override String get keyHelp => '請使用 themoviedb.org/settings/api 提供的 API 金鑰或讀取存取權杖。憑證會儲存在此裝置。';
	@override String get title => '發現';
	@override String get chooseLibraryHint => '選擇要探索的圖書館';
	@override String get chooseCopyHint => '在多個圖書館均可找到。選擇您喜歡的副本。';
	@override String get weeklyMovies => '本週熱門電影 · TMDb';
	@override String get weeklyShows => '本週熱門節目·TMDb';
	@override String get weeklyLibrary => '本週趨勢·在你的圖書館裡';
	@override String get popularLibrary => '現在很流行 · 在你的圖書館裡 · Cinemeta';
	@override String get publicFeedError => 'Cinemeta 發現不可用。請再試一次。';
	@override String get oscars => '奧斯卡最佳影片得主';
	@override String get imdb100 => 'IMDb 百部熱門電影 · 2026 年 9 月快照';
	@override String get imdbTv100 => 'IMDb 前 100 場演出 · 2026 年 9 月快照';
	@override String get emmyComedy => '艾美獎 · 喜劇影集得獎者 · 1971–2026';
	@override String get emmys => '艾美獎 · 劇情類影集得獎者 · 1966–2026';
	@override String get bafta => '英國電影電視藝術學院·最佳影片得獎者';
	@override String get cannes => '坎城金棕櫚獎得主';
	@override String get awardsNote => '獲獎作品包括奧斯卡最佳影片歷史獎、艾美獎戲劇/喜劇獲獎作品以及英國電影和電視藝術學院 (BAFTA)/坎城影展精選影片。重複獲獎的頭銜出現一次。會員資格使用獎項類別歷史和維基數據事實。 IMDb 前 100 部電影/節目清單保留了來自 mmdju/imdb-top250-api 的 2026 年 9 月圖表快照。僅顯示您可見的線上庫中的匹配項；館藏規模取決於圖書館的可用性。';
	@override String get attribution => '公眾流行度清單、元資料和 IMDb 評級由 Cinemeta 提供；它的熱門清單並不是每週的收視率排行榜。本產品使用 TMDB API，但未經 TMDB 認可或認證。可選的 TMDb 每週趨勢反映了 TMDb 的興趣，而不是查看數字。樂譜保留其來源標籤。';
	@override String get tmdbSettings => '發現來源';
	@override String get setupDescription => 'Cinemeta 發現無需帳戶即可立即運行：熱門電影和節目、IMDb 收視率和獲獎者。可以選擇使用 API 金鑰或 API 從 themoviedb.org/settings/api 讀取存取權杖來連接 TMDb 以取得每週趨勢。您的憑證儲存在此裝置上。';
	@override String get apiKey => 'TMDb API 金鑰/讀取存取令牌';
	@override String get connect => '連接TMDb';
	@override String get connecting => '正在連線…';
	@override String get connected => 'TMDb 已連接 · 啟用每週趨勢和獎項';
	@override String get builtInKeyNote => '在 Luroka 的內建共用 TMDb 金鑰上運作。在下面添加您自己的免費密鑰以獲得專用速率限制和完全控制。';
	@override String get disconnect => '斷開 TMDb';
	@override String get invalidKey => '無法驗證 TMDb。檢查您的憑證和網際網路連線。';
	@override String get feedError => 'TMDb 發現不可用。請再試一次。';
	@override String get allTitles => '所有標題';
	@override String get available => '在你的圖書館裡';
	@override String get checking => '檢查您的庫...';
	@override String get availabilityUnknown => '有些庫無法檢查。嘗試清爽一下。';
	@override String get noAvailable => '在檢查的庫中未找到匹配的標題。';
	@override String get sourceInfo => '每週趨勢及獲獎者評選 · TMDb';
	@override String get configure => '發現設定';
	@override String get filterOwned => '我的媒體庫中';
	@override String get statusRetry => '無法檢查 Seerr · 重試';
}

// Path: app
class _Translations$app$zh_Hant extends Translations$app$zh {
	_Translations$app$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => 'Luroka';
}

// Path: appIcon
class _Translations$appIcon$zh_Hant extends Translations$appIcon$zh {
	_Translations$appIcon$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '應用程式圖標';
	@override String get defaultIcon => '預設';
	@override String get current => '目前圖示';
	@override String get locked => '支持者福利';
	@override String get lockedHint => '備用圖示是支持者的福利。';
	@override String get changeFailed => '無法更改應用程式圖標';
	@override String get launcherHint => '一旦您離開 Luroka，新圖示就會出現在您的主畫面上。';
	@override String get tvLauncherHint => '一旦您離開 Luroka，就會出現新的橫幅。 Android TV 可以繼續顯示舊的，直到電視重新啟動。';
	@override late final _Translations$appIcon$names$zh_Hant names = _Translations$appIcon$names$zh_Hant._(_root);
}

// Path: auth
class _Translations$auth$zh_Hant extends Translations$auth$zh {
	_Translations$auth$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get plexQrSignIn => '使用 QR 碼登入 Plex';
	@override String get setUpWithPhone => '使用手機設定';
	@override String get loadingRestoredData => '正在載入已還原的設定檔和連線…';
	@override String get loadingRestoredDataFailed => '無法載入已還原的資料。請重試或重新開啟 Luroka。';
	@override String get connectTv => '連接電視';
	@override String get restoreEncryptedBackup => '還原加密備份';
	@override String get restoreCloudBackup => '還原雲端備份';
	@override String get saveEncryptedBackup => '儲存加密備份';
	@override String get backupSaved => '備份已儲存';
	@override String get createEncryptedBackup => '建立加密備份';
	@override String get confirmBackupPassword => '確認密碼';
	@override String get enterBackupPassword => '請輸入密碼。';
	@override String get confirmBackupPasswordError => '請輸入並確認密碼。';
	@override String get restoreBackupAction => '還原';
	@override String get backupCreateInstructions => '包含設定檔、伺服器登入資訊和本機觀看資料。請妥善保管密碼；還原時需要使用。';
	@override String get backupRestoreInstructions => '請輸入建立此備份時使用的密碼或雲端復原碼。還原需要空的設定檔資料庫。';
	@override String get backupCreateFailed => '無法建立加密備份。';
	@override String get backupRestoreFailed => '無法還原備份。請檢查密碼，並使用沒有資料的安裝。';
	@override String get recoveryCodeStep => '第 2 步，共 3 步：儲存復原碼';
	@override String get backupNotUploaded => '尚未上傳。還原前請完成第 3 步，並等待雲端備份建立完成的確認。';
	@override String get recoveryCodeSavedContinue => '我已儲存代碼 — 繼續';
	@override String get recoveryCodeSaveFile => '將代碼儲存至檔案';
	@override String get recoveryCodeShowQr => '顯示 QR 碼';
	@override String get recoveryCodeHideQr => '隱藏 QR 碼';
	@override String get recoveryCopied => '復原碼已複製。請將它保存在私密的地方。';
	@override String get recoveryCopyFailed => '無法複製復原碼。';
	@override String get recoverySaveDialog => '私下儲存復原碼';
	@override String get recoverySaved => '復原碼已儲存。請妥善保管此檔案。';
	@override String get recoverySaveFailed => '無法儲存復原碼。請改為嘗試複製。';
	@override String get cloudRestoreApplyFailed => '備份已下載，但無法在此裝置上還原。請重試或聯絡支援人員。';
	@override String get cloudBackupNotFound => '找不到此代碼對應的雲端備份。請在原裝置完成第 3 步，並等待備份建立完成的確認。確認您使用的是為該備份儲存的代碼；備份也可能已過期或遭刪除。';
	@override String get cloudBackupConnectionFailed => '無法連接備份服務。請檢查網際網路連線並重試。';
	@override String get cloudBackupInvalidFormat => '無法讀取復原碼或備份格式。請檢查完整代碼並重試。';
	@override String get cloudClockError => '備份到期時間與裝置時鐘不符。請檢查自動日期與時間，再試一次。';
	@override String get cloudServiceResponseError => '備份服務回傳無效回應。請稍後再試。';
	@override String get cloudCodeInvalid => '還原碼不完整或無效。請輸入完整代碼，包括 lrb1-。';
	@override String get cloudContentsInvalid => '已找到備份，但此版本的 Luroka 無法讀取。';
	@override String get recoveryQrPhoto => '選取已儲存的備份 QR 照片';
	@override String get recoverySent => '代碼已傳送。請在電視上檢查備份。';
	@override String get recoveryUseBrowser => '在此瀏覽器還原';
	@override String get cloudReview => '檢查備份';
	@override String get cloudIncludesConnections => '包含已儲存的連線。';
	@override String get cloudEmptyTitle => '在空白安裝上還原';
	@override String get cloudEmptyBody => '雲端備份無法與此裝置現有的設定檔或連線合併。請在空白安裝的歡迎畫面選擇「還原雲端備份」，然後輸入還原碼。';
	@override String get cloudServiceBusy => '備份服務忙碌中。請稍候再試。';
	@override String get cloudStepChoose => '步驟 1／3：選擇設定檔';
	@override String get cloudStepUpload => '步驟 3／3：上傳備份';
	@override String get cloudUploadUncertainTitle => '上傳狀態未知';
	@override String get cloudUploadUncertain => '無法確認上傳，可能已完成。請保留還原碼，並從此畫面重試以檢查同一份備份。';
	@override String get cloudUploadFailedTitle => '備份未上傳';
	@override String get cloudUploadFailed => '備份未上傳。請檢查所選項目並再試一次。';
	@override String get cloudBackupOpenFailed => '無法開啟備份。請檢查復原碼並重試。';
	@override String get cloudBackupSelectProfiles => '選擇要包含的設定檔。備份會在上傳前加密，並保留 90 天。';
	@override String get cloudBackupIncludeLogins => '包含已儲存的伺服器及整合服務登入資訊';
	@override String get cloudBackupLoginsWarning => '包含已連結的 Plex 帳號和其他已儲存的登入資訊，以便重新連線。任何持有復原碼的人都可能使用這些資訊。';
	@override String get cloudBackupNoLogins => '若不包含已儲存的登入資訊，還原後需要重新連接伺服器。';
	@override String get pairingHttpPhoneTitle => '此伺服器要使用 HTTP 嗎？';
	@override String get pairingHttpPhoneWarning => '您的伺服器登入資訊和媒體流量將不會加密。網路上的其他人可能讀取這些資料。建議使用 HTTPS。Luroka 的傳輸仍會加密。';
	@override String get pairingHttpTvTitle => '要使用未加密的伺服器嗎？';
	@override String get pairingHttpTvWarning => '您的手機選擇了 HTTP。此網路上的其他人可能讀取電視的存取權杖和媒體流量。請只使用您信任的網路。建議使用 HTTPS。';
	@override String get pairingUseHttp => '使用 HTTP';
	@override String get pairingTvTitle => '使用手機連接 Jellyfin 或 Emby';
	@override String pairingIntegrationTitle({required Object name}) => '使用手機設定 ${name}';
	@override String pairingScanIntegration({required Object section, required Object scan}) => '在手機上開啟 Luroka 設定 → ${section} → ${scan}。此代碼將於五分鐘後失效。';
	@override String get pairingPhoneIntro => '不必使用遙控器輸入，即可設定媒體伺服器或整合服務。請掃描電視上的 QR 碼並核對數字。';
	@override String get pairingIntegrationHint => '這些設定已為您的電視加密。請在電視上檢查並完成設定。';
	@override String get pairingFinishOnTv => '已傳送連線資訊。請在電視上完成設定。';
	@override String get pairingUsernameOrEmail => '使用者名稱或電子郵件地址';
	@override String get pairingSeerrOptional => '若只想傳送網址，請將兩個登入欄位留空。';
	@override String get pairingIntegrationInvalid => '請檢查輸入內容後再試一次。';
	@override String get pairingSeerrHttpWarning => '電視將透過未加密的連線傳送您的 Seerr 密碼。請僅在信任的網路上繼續操作。';
	@override String get pairingScanInvitation => '請用手機掃描。邀請將在五分鐘後過期。';
	@override String get pairingWaitForPhone => '正在等待手機連線…';
	@override String get pairingComparePhone => '請將此代碼與手機上的代碼比較：';
	@override String get pairingConfirmOnPhone => '如果代碼相同，請在手機上確認。';
	@override String get pairingAdultOnly => '只有成人設定檔可以進行配對。';
	@override String get pairingProfileChanged => '設定檔的存取權限已變更。配對已取消。';
	@override String get pairingServiceUnavailable => '配對服務無法使用。請重試或手動輸入伺服器。';
	@override String get pairingExpired => '配對已過期或中斷。請重新開始。';
	@override String get pairingVerifyFailed => '無法驗證伺服器和帳號。請重新開始配對。';
	@override String get pairingScanOrPaste => '掃描電視代碼或貼上邀請。';
	@override String get pairingScanTv => '掃描電視代碼';
	@override String get pairingTvInvitation => '電視邀請';
	@override String pairingCheckTvCode({required Object code}) => '請確認電視顯示相同的代碼：${code}';
	@override String get pairingCodesMatch => '代碼相同';
	@override String get recoveryCodeLabel => '復原碼';
	@override String get recoveryCodeScan => '掃描復原碼';
	@override String get pairingRecoveryInstructions => '掃描或貼上已儲存的復原碼。代碼會為您的電視加密。';
	@override String get pairingSendTv => '傳送至電視';
	@override String get pairingServerLoginHint => '登入您的伺服器。密碼會傳送至該伺服器，而非 Luroka。';
	@override String get recoveryCodeWarning => '還原或刪除備份需要此代碼。任何持有此代碼的人都能存取備份。如果遺失代碼，Luroka 無法將其找回。';
	@override String get recoveryCodePrivateFile => '僅在私密的地方複製或儲存代碼。儲存的代碼檔案未經加密。';
	@override String get recoveryCodePhoneInstructions => '請私下保存此代碼的副本。若要在手機上還原，請開啟 Luroka 的雲端備份還原選項，然後選擇掃描復原碼。';
	@override String get signInWithPlex => '使用 Plex 登入';
	@override String get showQRCode => '顯示 QR 碼';
	@override String get authenticate => '驗證';
	@override String get authenticationTimeout => '驗證逾時。請重試。';
	@override String get scanQRToSignIn => '掃描此 QR 碼以登入';
	@override String get waitingForAuth => '正在等待驗證…\n請在瀏覽器中登入。';
	@override String get useBrowser => '使用瀏覽器';
	@override String get or => '或';
	@override String connectToMediaBrowser({required Object product}) => '連線至 ${product}';
	@override String get quickConnect => '快速連線（Quick Connect）';
	@override String get useQuickConnect => '使用快速連線（Quick Connect）';
	@override String get quickConnectInstructions => '在 Jellyfin 中開啟快速連線並輸入此代碼。';
	@override String get quickConnectWaiting => '等待核准…';
	@override String get quickConnectCancel => '取消';
	@override String get quickConnectExpired => '快速連線代碼已過期。請重試。';
	@override String get localDataRecoveryRequired => 'Luroka 無法安全地復原本機登入資料與待處理的播放資料。請重新登入。';
	@override String get pinCheckRejected => 'Plex PIN 檢查遭到拒絕';
}

// Path: common
class _Translations$common$zh_Hant extends Translations$common$zh {
	_Translations$common$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get cancel => '取消';
	@override String get save => '儲存';
	@override String get close => '關閉';
	@override String get clear => '清除';
	@override String get reset => '重設';
	@override String get later => '稍後';
	@override String get submit => '送出';
	@override String get confirm => '確認';
	@override String get retry => '重試';
	@override String get logout => '登出';
	@override String get unknown => '未知';
	@override String get refresh => '重新整理';
	@override String get yes => '是';
	@override String get no => '否';
	@override String get delete => '刪除';
	@override String get edit => '編輯';
	@override String get shuffle => '隨機播放';
	@override String get addTo => '新增至…';
	@override String get createNew => '新增';
	@override String get connect => '連線';
	@override String get disconnect => '中斷連線';
	@override String get play => '播放';
	@override String get pause => '暫停';
	@override String get resume => '繼續';
	@override String get error => '錯誤';
	@override String get search => '搜尋';
	@override String get home => '首頁';
	@override String get back => '返回';
	@override String get settings => '設定';
	@override String get mute => '靜音';
	@override String get ok => '確定';
	@override String get off => '關閉';
	@override String get options => '選項';
	@override String seasonNumber({required Object number}) => '第 ${number} 季';
	@override String episodeNumberTitle({required Object number, required Object title}) => '第 ${number} 集 — ${title}';
	@override String chapterNumber({required Object number}) => '第 ${number} 章';
	@override String get reconnect => '重新連線';
	@override String get viewAll => '查看全部';
	@override String get serversUnreachable => '伺服器無法存取';
	@override String get loading => '載入中…';
	@override String get fullscreen => '全螢幕';
	@override String get exitFullscreen => '退出全螢幕';
	@override late final _Translations$common$ratingSource$zh_Hant ratingSource = _Translations$common$ratingSource$zh_Hant._(_root);
	@override String get notAvailable => 'N/A';
	@override String get url => 'URL';
	@override String get letterKeys => 'ABC';
	@override late final _Translations$common$mediaKind$zh_Hant mediaKind = _Translations$common$mediaKind$zh_Hant._(_root);
	@override String get stay => '停留';
	@override String get exitApp => '出口';
	@override String get exitAppBody => '您確定要退出 Luroka 嗎？';
}

// Path: tvHints
class _Translations$tvHints$zh_Hant extends Translations$tvHints$zh {
	_Translations$tvHints$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get select => '選擇';
	@override String get browse => '瀏覽';
	@override String get back => '後退';
}

// Path: screens
class _Translations$screens$zh_Hant extends Translations$screens$zh {
	_Translations$screens$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get licenses => '授權條款';
	@override String get switchProfile => '切換使用者';
	@override String get subtitleStyling => '字幕樣式';
	@override String get mpvConfig => 'mpv.conf 設定';
	@override String get logs => '日誌';
}

// Path: mediaExtras
class _Translations$mediaExtras$zh_Hant extends Translations$mediaExtras$zh {
	_Translations$mediaExtras$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get trailers => '拖車';
	@override String get featurettes => '特輯';
	@override String get interviews => '訪談';
	@override String get deletedScenes => '已刪除的場景';
	@override String get behindTheScenes => '幕後花絮';
	@override String get scenesAndClips => '場景和剪輯';
	@override String get other => '其他附加服務';
}

// Path: update
class _Translations$update$zh_Hant extends Translations$update$zh {
	_Translations$update$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get available => '有可用更新';
	@override String versionAvailable({required Object version}) => '版本 ${version} 已發佈';
	@override String currentVersion({required Object version}) => '目前版本：${version}';
	@override String get skipVersion => '跳過此版本';
	@override String get viewRelease => '查看版本詳情';
	@override String get latestVersion => '已安裝的版本為最新版本';
	@override String get checkFailed => '無法檢查更新';
}

// Path: supporter
class _Translations$supporter$zh_Hant extends Translations$supporter$zh {
	_Translations$supporter$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => 'Luroka 支持者';
	@override String get intro => '一次性購買，支援 Luroka 的開發並解鎖額外裝飾：';
	@override String get presetThemes => '預設主題';
	@override String get presetThemesDescription => '餘燼、冰川、森林、李子和紙';
	@override String get customTheme => '自訂主題';
	@override String get customThemeDescription => '每種顏色都會自行選';
	@override String get appIcons => '應用程式圖標';
	@override String get appIconsDescription => '選擇備用 Luroka 圖標';
	@override String buy({required Object price}) => '購買 ${price}';
	@override String get loadingPrice => '加載價格...';
	@override String get restore => '恢復購買';
	@override String get pending => '您的購買正在等待付款或批准。商店完成後，額外內容就會解鎖。';
	@override String get thankYouTitle => '感謝您對Luroka的支持';
	@override String get thankYouBody => '您的額外支持者已解鎖。';
	@override String get tileSubtitle => '一次性購買即可解鎖主題和應用程式圖標';
	@override String get tileSubtitleThemesOnly => '一次性購買即可解鎖主題';
	@override String get tileUnlocked => '感謝您的支持';
	@override late final _Translations$supporter$errors$zh_Hant errors = _Translations$supporter$errors$zh_Hant._(_root);
}

// Path: settings
class _Translations$settings$zh_Hant extends Translations$settings$zh {
	_Translations$settings$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '設定';
	@override String get supportDeveloper => '贊助 Luroka';
	@override String get supportDeveloperDescription => '透過 Liberapay 捐款支持開發者';
	@override String get language => '語言';
	@override String get theme => '主題';
	@override String get appearance => '外觀';
	@override String get videoPlayback => '影片播放';
	@override String get videoPlaybackDescription => '設定播放行為';
	@override String get advanced => '進階';
	@override String get episodePosterMode => '單集海報樣式';
	@override String get seriesPoster => '影集海報';
	@override String get seasonPoster => '單季海報';
	@override String get episodeThumbnail => '縮圖';
	@override String get homeHeroSize => '輪播尺寸';
	@override String get homeHeroSizeSmall => '小的';
	@override String get homeHeroSizeMedium => '中等的';
	@override String get homeHeroSizeLarge => '大的';
	@override String get secondsLabel => '秒';
	@override String get minutesLabel => '分鐘';
	@override String get secondsShort => '秒';
	@override String get minutesShort => '分';
	@override String durationHint({required Object min, required Object max}) => '輸入長度（${min}-${max}）';
	@override String get systemTheme => '系統預設';
	@override String get lightTheme => '霜白';
	@override String get darkTheme => '石墨';
	@override String get oledTheme => 'OLED 純黑';
	@override String get libraryDensity => '媒體庫版面配置密度';
	@override String get desktopTextSize => 'Text size';
	@override String get displayScale => '介面縮放';
	@override String get compact => '緊湊';
	@override String get comfortable => '舒適';
	@override String get gridSpacing => '網格間距';
	@override String get gridSpacingTight => '緊湊';
	@override String get gridSpacingNormal => '一般';
	@override String get gridSpacingSpacious => '寬鬆';
	@override String get tvCornerSpotlightBackdrop => '右上角焦點背景圖';
	@override String get tvCornerSpotlightBackdropDescription => '在右上角顯示焦點內容圖片，而非填滿整個畫面';
	@override String get viewMode => '檢視模式';
	@override String get gridView => '網格檢視';
	@override String get listView => '清單檢視';
	@override String get continueWatchingAction => '繼續觀看操作';
	@override String get continueWatchingPlay => '播放影片';
	@override String get continueWatchingDetails => '開啟詳情頁';
	@override String get episodeAction => '單集操作';
	@override String get episodePlay => '播放';
	@override String get episodeDetails => '開啟詳情頁';
	@override String get useGlobalHubs => '使用首頁版面配置';
	@override String get useGlobalHubsDescription => '顯示統一的首頁推薦欄，否則使用各媒體庫的推薦內容。';
	@override String get showServerNameOnHubs => '在推薦欄顯示伺服器名稱';
	@override String get showServerNameOnHubsDescription => '一律在推薦區標題中顯示伺服器名稱。';
	@override String get groupLibrariesByServer => '依伺服器將媒體庫分組';
	@override String get groupLibrariesByServerDescription => '將側邊欄中的媒體庫依伺服器進行分組。';
	@override String get alwaysKeepSidebarOpen => '一律保持側邊欄展開';
	@override String get alwaysKeepSidebarOpenDescription => '側邊欄保持展開狀態，內容區域自動調整';
	@override String get showUnwatchedCount => '顯示未觀看數量';
	@override String get showUnwatchedCountDescription => '在影集和單季上顯示未觀看的集數';
	@override String get showWatchedIndicators => '顯示已觀看指示';
	@override String get showWatchedIndicatorsDescription => '在已觀看的電影、影集和單集上顯示勾選標記';
	@override String get showEpisodeNumberOnCards => '在卡片上顯示集數';
	@override String get showEpisodeNumberOnCardsDescription => '在單集卡片上顯示季和集編號';
	@override String get showSeasonPostersOnTabs => '在索引標籤上顯示單季海報';
	@override String get showSeasonPostersOnTabsDescription => '在每季標籤上方顯示該季海報';
	@override String get tvFullCardLayout => '完整 TV 卡片版面配置';
	@override String get tvFullCardLayoutDescription => '使用僅顯示圖片的 TV 卡片，並在圖片上疊加演員姓名';
	@override String get focusGlow => '焦點光暈';
	@override String get focusGlowDescription => '在獲得焦點的卡片周圍顯示柔和的光暈';
	@override String get visualEffects => '視覺效果';
	@override String get visualEffectsAuto => '自動';
	@override String get visualEffectsAutoDescription => '在效能較低的裝置上自動減少效果';
	@override String get visualEffectsFull => '完整效果';
	@override String get visualEffectsReduced => '簡化效果';
	@override String get visualEffectsReducedDescription => '減少動畫並使用較低解析度的封面圖片';
	@override String get hideSpoilers => '隱藏未觀看單集的劇透內容';
	@override String get hideSpoilersDescription => '模糊未觀看單集的縮圖與描述';
	@override String get playerBackend => '播放器引擎';
	@override String get playerBackendDescription => 'mpv 可以播放更多格式並啟用更多功能 - 建議。如果在此裝置上播放失敗或卡頓，ExoPlayer 會提供協助。';
	@override String get exoPlayer => 'ExoPlayer';
	@override String get mpv => 'mpv';
	@override String get hardwareDecoding => '硬體解碼';
	@override String get hardwareDecodingDescription => '如果支援，使用硬體加速';
	@override String get playbackBuffer => '播放緩衝';
	@override String get playbackBufferAuto => '自動（建議）';
	@override String get playbackBufferLarge => '大';
	@override String get playbackBufferExtraLarge => '特大';
	@override String get playbackBufferDescription => '針對不穩定的連線緩衝更多內容。也受緩衝大小限制。';
	@override String get defaultQualityTitle => '預設畫質';
	@override String get streamingQualityOriginalHint => '完全按照存儲的方式播放文件 - 最佳質量，使用最多頻寬';
	@override String get cellularQualityTitle => '行動網路上的預設畫質';
	@override String get cellularQualitySameAsDefault => '與預設畫質相同';
	@override String get directPlayCoveredQuality => '以原始畫質播放較小影片';
	@override String get directPlayCoveredQualityDescription => '已在畫質限制內的影片直接播放，而非轉碼';
	@override String get videoCodecs => '影片編解碼器';
	@override String get videoCodecsDescription => '未勾選的編解碼器將由伺服器轉碼';
	@override String get videoCodecsAlwaysAccepted => '一律接受';
	@override String get musicQualityTitle => '音樂品質';
	@override String get subtitleStyling => '字幕樣式';
	@override String get subtitleStylingDescription => '調整字幕外觀';
	@override String get smallSkipDuration => '短跳過時間';
	@override String get largeSkipDuration => '長跳過時間';
	@override String get rewindOnResume => '繼續播放時稍微倒轉';
	@override String secondsUnit({required Object seconds}) => '${seconds} 秒';
	@override String get defaultSleepTimer => '預設睡眠計時器';
	@override String get automaticPauseScreen => '自動暫停畫面';
	@override String get pauseAdaptive => '自適應';
	@override String get pauseMinimal => '精簡';
	@override String get cinematicPauseScreen => '影院風格暫停畫面';
	@override String get cinematicPauseScreenDescription => '在電視上暫停後顯示影片詳情';
	@override String minutesUnit({required Object minutes}) => '${minutes} 分鐘';
	@override String get rememberTrackSelections => '記住每部影集或電影的音訊與字幕選擇';
	@override String get rememberTrackSelectionsDescription => '記住每部影片的音軌與字幕選擇';
	@override String get rememberTrackSelectionsBackendRule => 'Plex 會按檔案將每個選擇儲存在伺服器上；Jellyfin 還會開啟帳戶的「記住選擇」；不支援 Emby';
	@override String get followServerTrackSelections => '使用伺服器為每集選擇的軌道';
	@override String get followServerTrackSelectionsDescription => '切換劇集時，套用伺服器上為該集選擇的音訊與字幕，而不是沿用目前選擇';
	@override String get resumeMusicOnLaunch => '記住音樂工作階段';
	@override String get resumeMusicOnLaunchDescription => '應用程式啟動時，將上次播放的歌曲在停止處以暫停狀態開啟';
	@override String get showChapterMarkersOnTimeline => '在進度條上顯示章節標記';
	@override String get showChapterMarkersOnTimelineDescription => '依章節分段顯示進度條';
	@override String get specialsOrdering => '特別篇依集數排序';
	@override String get specialsOrderingDescription => '特別篇在影集觀看順序中的播放位置';
	@override String get specialsOrderingServer => '依伺服器順序';
	@override String get specialsOrderingAirDate => '依播出日期交錯';
	@override String get specialsOrderingLast => '一般季數之後';
	@override String get clickVideoTogglesPlayback => '點選影片可切換播放或暫停';
	@override String get clickVideoTogglesPlaybackDescription => '點選影片即可播放或暫停，而不顯示控制面板。';
	@override String get videoPlayerControls => '影片播放器控制';
	@override String get keyboardShortcuts => '鍵盤快速鍵';
	@override String get keyboardShortcutsDescription => '自訂鍵盤快速鍵';
	@override String get videoPlayerNavigation => '影片播放器導覽';
	@override String get videoPlayerNavigationDescription => '使用方向鍵導覽影片播放器控制項';
	@override String get watchTogetherRelay => '一起看中繼伺服器';
	@override String get watchTogetherRelayDescription => '公共開放觀看派對接力，除非您自己設置';
	@override String get watchTogetherRelayHint => 'https://my-relay.example.com';
	@override String get watchTogetherRelayInvalid => '請輸入有效的 HTTP 或 HTTPS 中繼伺服器根網址。';
	@override String get crashReporting => '當機報告';
	@override String get crashReportingDescription => '傳送當機報告以協助改善應用程式';
	@override String get debugLogging => '偵錯日誌';
	@override String get debugLoggingDescription => '啟用詳細日誌記錄以便進行疑難排解';
	@override String get viewLogs => '查看日誌';
	@override String get viewLogsDescription => '查看應用程式日誌記錄';
	@override String get clearImageCache => '清除圖片快取';
	@override String get clearImageCacheDescription => '清除已快取的封面圖片與縮圖。圖片在重新下載前載入速度可能較慢。';
	@override String get clearImageCacheSuccess => '圖片快取已成功清除';
	@override String get resetSettings => '重設設定';
	@override String get resetSettingsDescription => '恢復預設設定。此操作無法復原。';
	@override String get resetSettingsSuccess => '設定重設成功';
	@override String get backup => '備份';
	@override String get exportSettings => '匯出設定';
	@override String get exportSettingsDescription => '將您的偏好設定儲存至檔案';
	@override String get exportSettingsSuccess => '設定已匯出';
	@override String get importSettings => '匯入設定';
	@override String get importSettingsDescription => '從檔案還原偏好設定';
	@override String get importSettingsConfirm => '這將覆蓋您目前的設定。要繼續嗎？';
	@override String get importSettingsSuccess => '設定已匯入';
	@override String get importSettingsInvalidFile => '此檔案不是有效的 Luroka 設定匯出檔';
	@override String get importSettingsNoUser => '匯入設定前請先登入';
	@override String get shortcutsReset => '快速鍵已重設為預設值';
	@override String get resetShortcutsConfirm => '這會將您的自訂快捷方式替換為預設快捷方式。繼續？';
	@override String get about => '關於';
	@override String get aboutDescription => '應用程式資訊與授權條款';
	@override String get updates => '更新';
	@override String get updateAvailable => '有可用更新';
	@override String get checkForUpdates => '檢查更新';
	@override String get autoCheckUpdatesOnStartup => '啟動時自動檢查更新';
	@override String get autoCheckUpdatesOnStartupDescription => '啟動時若有可用更新便顯示通知';
	@override String get validationErrorEnterNumber => '請輸入有效的數字';
	@override String validationErrorDuration({required Object min, required Object max, required Object unit}) => '長度必須介於 ${min} 與 ${max} ${unit} 之間';
	@override String shortcutAlreadyAssigned({required Object action}) => '該快速鍵已指派給 ${action}';
	@override String shortcutUpdated({required Object action}) => '已更新 ${action} 的快速鍵';
	@override String get saveFailed => '無法儲存變更。請重試。';
	@override String get autoPlayAndSkip => '自動播放與跳過';
	@override String get autoPlayNextEpisode => '自動播放下一集';
	@override String get autoPlayNextEpisodeDescription => '目前單集結束時自動播放下一集';
	@override String get shuffleStartsFromBeginning => '隨機播放從頭開始';
	@override String get shuffleStartsFromBeginningDescription => '隨機播放時每集從頭開始播放，而非繼續播放';
	@override String get playNextCountdown => '下一集倒數計時';
	@override String get playNextCountdownImmediate => '立即播放';
	@override String get skipIntroMode => '跳過片頭';
	@override String get skipIntroModeOffDescription => '正常播放片頭，不顯示跳過按鈕';
	@override String get skipIntroModeButtonDescription => '片頭開始時顯示跳過按鈕';
	@override String get skipIntroModeAutoDescription => '在下方設定的延遲後自動跳過片頭';
	@override String get skipCreditsMode => '跳過片尾';
	@override String get skipCreditsModeOffDescription => '正常播放片尾，不顯示跳過按鈕';
	@override String get skipCreditsModeButtonDescription => '片尾開始時顯示跳過按鈕';
	@override String get skipCreditsModeAutoDescription => '自動跳過片尾並播放下一集';
	@override String get skipMarkerModeOff => '關閉';
	@override String get skipMarkerModeButton => '顯示按鈕';
	@override String get skipMarkerModeAuto => '自動';
	@override String get forceSkipMarkerFallback => '強制使用備用標記';
	@override String get forceSkipMarkerFallbackDescription => '即使 Plex 有標記，也強制使用章節標題模式';
	@override String get autoSkipDelay => '自動跳過延遲';
	@override String autoSkipDelayDescription({required Object seconds}) => '自動跳過前等待 ${seconds} 秒';
	@override String get introPattern => '片頭標記模式';
	@override String get introPatternDescription => '用於比對章節標題中片頭標記的正規表示式';
	@override String get creditsPattern => '片尾標記模式';
	@override String get creditsPatternDescription => '用於比對章節標題中片尾標記的正規表示式';
	@override String get invalidRegex => '無效的正規表示式';
	@override String get regex => '正規表示式';
	@override String get downloads => '下載';
	@override String get downloadLocationDescription => '選擇下載內容的儲存位置';
	@override String get downloadLocationDefault => '預設（應用程式專屬儲存空間）';
	@override String get downloadLocationCustom => '自訂位置';
	@override String get selectFolder => '選擇資料夾';
	@override String get resetToDefault => '重設為預設值';
	@override String currentPath({required Object path}) => '目前路徑：${path}';
	@override String get downloadLocationChanged => '下載位置已變更';
	@override String get downloadLocationReset => '下載位置已重設為預設值';
	@override String get downloadLocationInvalid => '所選資料夾不具寫入權限';
	@override String get downloadLocationPickerUnavailable => '此裝置無法選擇資料夾';
	@override String get downloadOnWifiOnly => '僅在 Wi-Fi 連線時下載';
	@override String get downloadOnWifiOnlyDescription => '使用行動網路時不會下載';
	@override String get downloadWifiScope => '適用於此裝置上的所有使用者設定檔與下載。';
	@override String get autoRemoveWatchedDownloads => '自動移除已觀看的下載內容';
	@override String get autoRemoveWatchedDownloadsDescription => '自動刪除已觀看的下載影片';
	@override String get cellularDownloadBlocked => '使用行動網路時無法下載。請改用 Wi-Fi 或變更設定。';
	@override String get maxVolume => '最大音量';
	@override String get maxVolumeDescription => '允許音量調大至 100% 以上，以適應聲音過小的媒體';
	@override String maxVolumePercent({required Object percent}) => '${percent}%';
	@override String get discordRichPresence => 'Discord 狀態整合（Rich Presence）';
	@override String get discordRichPresenceDescription => '在 Discord 上顯示您正在觀看的內容';
	@override String get services => '外部服務';
	@override String get servicesDescription => '連結 Trakt、MyAnimeList、Seerr 等服務';
	@override String get manageLibrariesDescription => '重新排序與隱藏媒體庫';
	@override String get companionRemoteServer => '隨身遙控器伺服器';
	@override String get companionRemoteServerDescription => '允許區域網路中的行動裝置控制此應用程式';
	@override String get companionRemoteServerStartFailed => '無法啟動隨身遙控器伺服器';
	@override String get companionRemoteServerStopFailed => '無法停止隨身遙控器伺服器';
	@override String get autoPip => '自動進入子母畫面';
	@override String get autoPipDescription => '播放影片時離開應用程式將自動進入子母畫面模式';
	@override String get matchContentFrameRate => '符合影片影格率';
	@override String get matchContentFrameRateDescription => '將顯示器更新率同步至影片影格率';
	@override String get matchContentResolution => '符合內容解析度';
	@override String get matchContentResolutionDescription => '將顯示切換為影片的原生解析度，由電視負責升頻。播放期間選單與字幕也會一併放大';
	@override String get matchRefreshRate => '同步螢幕更新率';
	@override String get matchRefreshRateDescription => '全螢幕時同步顯示器更新率';
	@override String get matchDynamicRange => '同步動態範圍';
	@override String get matchDynamicRangeDescription => 'HDR 內容切換至 HDR，播放結束切回 SDR';
	@override String get displaySwitchDelay => '顯示器切換延遲時間';
	@override String get tunneledPlayback => '通道化播放（Tunneled Playback）';
	@override String get tunneledPlaybackDescription => '使用影片通道模式。若 HDR 播放出現黑畫面或動態卡頓，請停用此項。';
	@override String get audioPassthrough => '音訊直通';
	@override String get audioPassthroughDescription => '將 Dolby/DTS 音訊不經重新編碼，直接傳送至擴大機或電視以保留環繞音效。若播放無聲，請關閉此設定。';
	@override String get audioPassthroughDescriptionApple => '使用 Apple 原生 Dolby 解碼器處理 Dolby Digital Plus（包括 Atmos）。DTS 與 TrueHD 仍以多聲道 PCM 播放。若沒有聲音，請關閉此設定。';
	@override String get audioPassthroughDescriptionAppleSpatial => '使用 Apple 的原生杜比解碼器實現杜比數位+ (Dolby Digital Plus)，包括 Atmos。在 iOS、iPadOS 和 tvOS 26 或更高版本上，TrueHD Atmos 和 DTS:X 作為空間音訊播放。其他 DTS 和 TrueHD 曲目則作為多通道 PCM 播放。如果沒有聲音請關閉。';
	@override String get audioPassthroughOverriddenByNormalization => '音量標準化開啟時停用';
	@override String get audioChannelLimit => '音訊頻道';
	@override String get audioChannelLimitDescription => '為無法播放每個聲道的揚聲器、耳機或 HDMI 設定混合解碼音頻';
	@override String get audioChannelLimitOriginal => '原來的';
	@override String get audioChannelLimitOriginalDescription => '播放曲目中的每個頻道';
	@override String get audioChannelLimitSurround51 => '高達5.1';
	@override String get audioChannelLimitSurround51Description => '對於僅採用 5.1 PCM 的電視和接收器，將 7.1 混合到 5.1。直通不受影響。';
	@override String get audioChannelLimitStereo => '立體聲';
	@override String get audioChannelLimitStereoDescription => '為立體聲揚聲器或耳機混合兩個聲道。關閉直通。';
	@override String get downmixCenterBoost => '中置聲道增強';
	@override String downmixCenterBoostValue({required Object db}) => '${db} dB';
	@override String get downmixCenterBoostLabel => '增強（dB）';
	@override String get downmixCenterBoostShort => 'dB';
	@override String get audioDownmixNormalize => '下混時音量標準化';
	@override String get audioDownmixNormalizeDescription => '降低混音電平以防止破音。關閉以保持原始音量（大音量場景可能會失真）。';
	@override String get dvConversionMode => 'Dolby Vision 轉換模式';
	@override String get dvConversionModeDescription => '選擇如何處理 Dolby Vision Profile 7 檔案。';
	@override String get dvConversionAuto => '自動';
	@override String get dvConversionNative => '原生 / 停用';
	@override String get dvConversionDv81 => 'P7 → P8.1';
	@override String get dvConversionHevcStrip => 'P7 → HEVC';
	@override String get dvConversionAutoDescription => '自動偵測裝置相容性並使用一般備援機制';
	@override String get dvConversionNativeDescription => '強制使用原生 DV7 並停用 DV 轉換重試';
	@override String get dvConversionDv81Description => '強制將內嵌的 RPU 轉換為 Dolby Vision Profile 8.1';
	@override String get dvConversionHevcStripDescription => '移除 Dolby Vision RPU/EL 層，並以一般 HEVC 呈現';
	@override String get disableDolbyVision => '停用 Dolby Vision';
	@override String get disableDolbyVisionDescription => '檔案包含 HDR10 或 HLG 層時，改為播放該層而非 Dolby Vision';
	@override String get hdrSdrConversion => 'HDR 轉 SDR';
	@override String get hdrSdrConversionDescription => '選擇在顯示器無法顯示 HDR 時由誰轉換 HDR 影片。';
	@override String get hdrSdrConversionAuto => '自動';
	@override String get hdrSdrConversionAutoDescription => 'Android 9 及更新版本使用裝置，較舊版本使用播放器';
	@override String get hdrSdrConversionDevice => '裝置';
	@override String get hdrSdrConversionDeviceDescription => '由裝置的視訊硬體轉換。速度最快，但色彩取決於裝置';
	@override String get hdrSdrConversionPlayer => '播放器';
	@override String get hdrSdrConversionPlayerDescription => '由播放器轉換。色彩一致，但在低階電視盒上 4K 可能卡頓';
	@override String get deinterlace => '去交錯';
	@override String get deinterlaceDescription => '移除交錯影片中的梳狀雜訊（僅限 mpv 播放器）';
	@override String get deinterlaceOff => '離開';
	@override String get deinterlaceOffDescription => '顯示解碼後的隔行掃描視頻';
	@override String get deinterlaceVideo => '影片';
	@override String get deinterlaceVideoDescription => '將每個字段變成一個完整的幀。用於電視視訊拍攝，例如體育、新聞和音樂會';
	@override String get deinterlaceFilm => '電影';
	@override String get deinterlaceFilmDescription => '將電視電影和動畫的原始畫面恢復至 NTSC DVD 上常見的 29.97 fps。電視影片拍攝時斷斷續續。直播電視使用視頻';
	@override String get requireProfileSelectionOnOpen => '開啟應用程式時要求選擇使用者';
	@override String get requireProfileSelectionOnOpenDescription => '每次開啟應用程式時顯示使用者設定檔選擇畫面';
	@override String get forceTvMode => '強制 TV 模式';
	@override String get forceTvModeKeepTitle => '保留電視佈置？';
	@override String forceTvModeKeepBody({required Object seconds}) => '電視佈局是為遙控器而設計的。恢復到 ${seconds} 中的正常佈局。';
	@override String get forceTvModeKeepConfirm => '保留電視版面';
	@override String get forceTvModeReverted => '電視版面已恢復';
	@override String get forceTvModeDescription => '強制使用 TV 介面版面。適用於無法自動辨識 TV 的裝置。需要重新啟動。';
	@override String get classicDesktopLayout => '經典桌面版面';
	@override String get classicDesktopLayoutDescription => '使用具側邊導覽的桌面版面，而不是 TV 版面';
	@override String get startInFullscreen => '以全螢幕模式啟動';
	@override String get startInFullscreenDescription => '啟動時直接以全螢幕開啟 Luroka';
	@override String get exitFullscreenOnPlayerClose => '關閉播放器時退出全螢幕';
	@override String get exitFullscreenOnPlayerCloseDescription => '關閉影片播放器時自動退出全螢幕模式';
	@override String get autoHidePerformanceOverlay => '自動隱藏效能疊加層';
	@override String get autoHidePerformanceOverlayDescription => '效能疊加層隨播放控制面板一起淡入或淡出';
	@override String get showNavBarLabels => '顯示導覽列標籤';
	@override String get showNavBarLabelsDescription => '在導覽列圖示下方顯示文字標籤';
	@override String get startupSection => '啟動頁面';
	@override String get showExploreTab => '顯示探索分頁';
	@override String get showExploreTabDescription => '顯示探索分頁，其中包含來自 Plex Discover 和已連結追蹤服務的內容';
	@override String get liveTvDefaultFavorites => '預設顯示最愛頻道';
	@override String get liveTvDefaultFavoritesDescription => '開啟直播電視時僅顯示最愛頻道';
	@override String get general => '一般';
	@override String get generalDescription => '語言、啟動與視窗行為';
	@override String get languageAndRegion => '語言與地區';
	@override String get startup => '啟動';
	@override String get display => '顯示器';
	@override String get libraryAndCards => '媒體庫與卡片';
	@override String get homeScreen => '主畫面';
	@override String get navigation => '導覽';
	@override String get window => '視窗';
	@override String get liveTv => '直播電視';
	@override String get player => '播放器';
	@override String get videoAndDisplay => '影片與顯示器';
	@override String get audio => '音訊';
	@override String get quality => '畫質';
	@override String get subtitles => '字幕';
	@override String get seekAndTiming => '跳轉與計時';
	@override String get behavior => '行為';
	@override String get gestures => '手勢';
	@override String get gestureBrightnessSwipe => '亮度滑動手勢';
	@override String get gestureBrightnessSwipeDescription => '在螢幕左側邊緣上下滑動以調整亮度';
	@override String get gestureVolumeSwipe => '音量滑動手勢';
	@override String get gestureVolumeSwipeDescription => '在螢幕右側邊緣上下滑動以調整音量';
	@override String get gesturePinchToZoom => '雙指縮放';
	@override String get gesturePinchToZoomDescription => '在影片上雙指捏合以放大或縮小';
	@override String get rememberBrightnessLevel => '記住亮度';
	@override String get rememberBrightnessLevelDescription => '以上次滑動設定的亮度開始播放';
	@override String get controls => '控制';
	@override String get rememberPlayerChanges => '記住播放器變更';
	@override String get rememberPlayerChangesDescription => '播放期間所做的變更要儲存並從何處重新套用';
	@override String get scopePlaybackSpeed => '播放速度';
	@override String get scopeShaderPreset => '著色器預設';
	@override String get scopeAspectRatio => '顯示比例';
	@override String get scopeSyncOffsets => '音訊與字幕同步';
	@override String get playerScopeOff => '不要儲存';
	@override String get playerScopeGlobal => '全部';
	@override String get playerScopeLibrary => '依媒體庫';
	@override String get playerScopeTitle => '依影集或電影';
	@override String get exportDialogTitle => '匯出 Luroka 設定';
	@override String get velvetHourTheme => '天鵝絨時光';
	@override String get backdropBrightness => '背景亮度';
	@override String get backdropBrightnessDescription => '調整首頁與作品圖片上的暗化程度。預設值為 100%。';
	@override String get showEarlyNextEpisode => '在目前集數結束前顯示下一集';
	@override String get showEarlyNextEpisodeDescription => '在片尾字幕期間或最後 30 秒顯示下一集。';
}

// Path: themeEditor
class _Translations$themeEditor$zh_Hant extends Translations$themeEditor$zh {
	_Translations$themeEditor$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get builtIn => '內建';
	@override String get presets => '預設';
	@override String get custom => '風俗';
	@override String get customEmpty => '尚未創建';
	@override String get editCustom => '編輯自訂主題';
	@override String get editCustomDescription => '自己選擇每種顏色';
	@override String get locked => '與支持者一起解鎖';
	@override String get savedLocked => '已儲存 — 透過支持者解鎖';
	@override String get title => '自訂主題';
	@override String get startFrom => '開始於';
	@override String get startFromDescription => '複製另一個主題的所有顏色';
	@override String get colors => '顏色';
	@override String get preview => '預覽';
	@override late final _Translations$themeEditor$slots$zh_Hant slots = _Translations$themeEditor$slots$zh_Hant._(_root);
	@override String get opacity => '不透明度';
	@override String get hexHint => '#RRGGBB 或 #AARRGGBB';
	@override String get fromOtherThemes => '來自其他主題';
	@override String swatchLabel({required Object theme, required Object color}) => '${theme} ${color}';
	@override late final _Translations$themeEditor$contrast$zh_Hant contrast = _Translations$themeEditor$contrast$zh_Hant._(_root);
	@override String lowContrast({required Object pair, required Object ratio, required Object minimum}) => '${pair}：${ratio}：1，低於建議的${minimum}：1';
	@override String get discardTitle => '放棄更改？';
	@override String get discardMessage => '您未儲存的顏色變更將會遺失。';
	@override String get discard => '丟棄';
	@override String previewCardTitle({required Object number}) => '影集 ${number}';
	@override String previewCardSubtitle({required Object minutes}) => '${minutes} 剩餘時間';
	@override String get previewSwitch => '自動播放';
	@override String get previewMutedText => '輔助文字讀起來像這樣';
}

// Path: seriesBrowser
class _Translations$seriesBrowser$zh_Hant extends Translations$seriesBrowser$zh {
	_Translations$seriesBrowser$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get oneEpisode => '1 集';
	@override String watchedCount({required Object count}) => '${count} 已觀看';
	@override String episodeCount({required Object count}) => '${count} 劇集';
	@override String episodesFor({required Object season}) => '${season} · 劇集';
	@override String get enterHint => '選擇：開放季節·↓：劇集';
}

// Path: titlePage
class _Translations$titlePage$zh_Hant extends Translations$titlePage$zh {
	_Translations$titlePage$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get genre => '類型';
	@override String remaining({required Object time}) => '剩餘${time}';
	@override String continueEpisode({required Object season, required Object episode}) => '繼續 S${season} E${episode}';
	@override String get watchlist => '注意列表';
	@override String get more => '更多的';
}

// Path: tvMenus
class _Translations$tvMenus$zh_Hant extends Translations$tvMenus$zh {
	_Translations$tvMenus$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get appearanceDescription => '主題、螢幕邊距和海報';
}

// Path: lurokaPlayer
class _Translations$lurokaPlayer$zh_Hant extends Translations$lurokaPlayer$zh {
	_Translations$lurokaPlayer$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '播放器設定';
	@override String get watch => '手錶';
	@override String get watchDescription => '設定節奏、放鬆並決定接下來要播放什麼。';
	@override String get picture => '圖片設定';
	@override String get pictureDescription => '縮放、HDR 和視訊處理';
	@override String get sound => '音訊和字幕';
	@override String get audioSettings => '音訊設定';
	@override String get soundDescription => '時間、音量和音訊輸出';
	@override String get chooseTracks => '選擇語言和字幕軌道';
	@override String get tools => '先進的';
	@override String get toolsDescription => '播放訊息和診斷';
	@override String get preferences => '播放首選項';
	@override String get preferencesDescription => '您的電影院，您的預設值。從聲音和字幕開始，然後微調串流媒體和螢幕。';
	@override String get streamPreferences => '串流品質';
	@override String get displayPreferences => '展示';
	@override String get enginePreferences => '進階播放器選項';
	@override String get seekPreferences => '尋求';
	@override String get watchPreferences => '自動播放和跳過';
	@override String get rememberPreferences => '記住偏好';
}

// Path: lurokaSettings
class _Translations$lurokaSettings$zh_Hant extends Translations$lurokaSettings$zh {
	_Translations$lurokaSettings$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get quickSetup => '快速設定';
	@override String get quickSetupDescription => '從基本要素開始：更流暢的電視瀏覽、舒適的螢幕適應、您的主頁佈局和播放首選項。';
	@override String get experience => '您的經歷';
	@override String get experienceDescription => '讓 Luroka 感覺良好：外觀、語言、播放、庫和螢幕時間。';
	@override String get remoteHint => '↑ ↓ 瀏覽類別 · → / 選擇開啟選項 · ← 返回類別';
}

// Path: playerChrome
class _Translations$playerChrome$zh_Hant extends Translations$playerChrome$zh {
	_Translations$playerChrome$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get browse => '章節和隊列';
	@override String get backToPlayback => '返回播放';
	@override String get nowPlaying => '正在播放';
	@override String get options => '玩家選項';
}

// Path: tvLayout
class _Translations$tvLayout$zh_Hant extends Translations$tvLayout$zh {
	_Translations$tvLayout$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get screenMargins => '電視螢幕邊距';
	@override String get screenMarginsDescription => '如果您的電視截斷了部分圖片，請縮小應用程式的邊緣';
	@override String get screenMarginsDefault => '0%（預設）';
}

// Path: studios
class _Translations$studios$zh_Hant extends Translations$studios$zh {
	_Translations$studios$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String exploreStudio({required Object name}) => '探索${name}';
	@override String get browseStudio => '瀏覽工作室';
	@override String get checkingCopies => '檢查其他庫...隨時選擇一個已知的副本。';
	@override String get incompleteCopies => '有些庫無法檢查。選擇已知副本或取消並重試。';
	@override String get partialFavorites => '某些收藏夾無法載入。選擇刷新以重試。';
	@override String get copyLookupFailedTitle => '無法檢查所有副本';
	@override String get copyLookupFailedMessage => '有些圖書館沒有回應。您可以開啟已找到的副本之一或取消並重試。';
	@override String get openKnownCopies => '顯示已知副本';
	@override String get browseAll => '瀏覽全部';
	@override String titleCount({required Object count}) => '${count} 標題';
	@override String get topRated => '評價最高';
	@override String get mostWatched => '您的圖書館中觀看次數最多的';
	@override String get collection => '工作室系列';
	@override String loadedTitles({required Object count}) => '${count} 標題已加載';
	@override String get sort => '對標題進行排序';
	@override String get sortTitleAscending => '標題 A-Z';
	@override String get sortTitleDescending => '標題 Z–A';
	@override String get sortNewest => '最新發布';
	@override String get sortOldest => '最舊的版本';
	@override String get sortAdded => '最近新增';
	@override String get sortEpisodeAdded => '最近新增的劇集';
	@override String get sortRating => '最高評價';
	@override String get title => '按工作室瀏覽';
	@override String get all => '全部';
	@override String get movies => '電影';
	@override String get shows => '電視節目';
	@override String get loadMore => '載入更多標題';
	@override String get empty => '您目前可見的圖書館中沒有匹配的標題。';
	@override String get retry => '無法載入更多標題 — 選擇重試';
	@override String get description => '在您的圖書館中探索該工作室的電影和節目。';
}

// Path: dashboard
class _Translations$dashboard$zh_Hant extends Translations$dashboard$zh {
	_Translations$dashboard$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get previousFeature => '上一個特色標題';
	@override String get nextFeature => '下一個特色標題';
	@override String get cinemaHome => '家';
	@override String get episodeFallback => '電視劇集';
	@override String timeLeft({required Object minutes}) => '還剩 ${minutes} 分鐘';
	@override String timeLeftHours({required Object hours, required Object minutes}) => '還剩 ${hours} 小時 ${minutes} 分鐘';
	@override String get spoilerHidden => '您的劇透偏好隱藏了劇集詳細資訊。';
	@override String get synopsisUnavailable => '開啟詳細資訊以查看有關此標題的更多資訊。';
	@override String get yourSpace => '您的空間';
	@override String get title => '你的電影院。';
	@override String get subtitle => '選擇一個故事，或尋找下一個故事。';
	@override String get featured => 'LUROKA 精選';
	@override String get jumpBackIn => '繼續觀看';
	@override String episodeLabel({required Object season, required Object episode}) => 'S${season} · E${episode}';
	@override String get anotherPick => '另一個選擇';
	@override String get exploreSeries => '探索系列';
	@override String get showFeatured => '主頁聚焦';
	@override String get showFeaturedDescription => '在主頁頂部顯示精選電影和節目。';
}

// Path: lurokaCatalog
class _Translations$lurokaCatalog$zh_Hant extends Translations$lurokaCatalog$zh {
	_Translations$lurokaCatalog$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get aboutPerson => '在聚光燈下';
	@override String get biographyUnavailable => '該伺服器無法提供傳記。';
	@override String get filmography => '您圖書館中的電影和節目';
	@override String get recommended => '發現';
	@override String get browse => '所有標題';
	@override String get collections => '收藏';
	@override String get browseHint => '探索您的目錄。使用過濾器和排序來塑造選擇。';
	@override String get recommendedHint => '尋找你的下一個故事';
	@override String get details => '故事背後';
}

// Path: referenceDetails
class _Translations$referenceDetails$zh_Hant extends Translations$referenceDetails$zh {
	_Translations$referenceDetails$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get oneEpisodeLeft => '還剩 1 集';
	@override String get playAll => '播放全部';
	@override String get present => '展示';
	@override String get continuing => '繼續';
	@override String get upNext => '接下來';
	@override String episodesLeft({required Object count}) => '${count} 還剩幾集';
}

// Path: lurokaThemes
class _Translations$lurokaThemes$zh_Hant extends Translations$lurokaThemes$zh {
	_Translations$lurokaThemes$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get patina => '銅鏽';
	@override String get afterimage => '殘像';
	@override String get letterpress => '活版印刷';
	@override String get title => 'Luroka 戲院調色盤';
	@override String get coral => '珊瑚';
	@override String get ocean => '海洋';
	@override String get jade => '翡翠';
	@override String get amethyst => '紫水晶';
	@override String get silverScreen => '銀幕';
	@override String get blackCherry => '黑櫻桃';
	@override String get darkThemes => '入夜';
	@override String get lightThemes => '日光';
	@override String get moreThemes => '更多主題';
	@override String get moreThemesDescription => '瀏覽其他調色板和自訂顏色';
	@override String get obsidian => '黑曜石';
	@override String get nocturne => '夜曲';
	@override String get burgundy => '勃根地';
	@override String get slate => '板岩';
	@override String get espresso => '濃縮咖啡';
	@override String get pearl => '珍珠';
	@override String get linen => '亞麻';
	@override String get sunrise => '日出';
	@override String get coastal => '海岸';
	@override String get latte => '拿鐵';
	@override String get sage => '鼠尾草';
	@override String get lavender => '薰衣草';
}

// Path: customPerformance
class _Translations$customPerformance$zh_Hant extends Translations$customPerformance$zh {
	_Translations$customPerformance$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '性能與效果';
	@override String get fireStickMode => '低功耗設備模式';
	@override String get description => '使用簡化效果、靜態背景、上限為 720p 的圖稿以及 40 MiB 影像快取。啟用後，這會覆蓋視覺效果；關閉它會恢復您的視覺效果首選項。';
	@override String get detailsTitle => '性能細節';
	@override String get details => '主動效果、圖像快取限制和瀏覽效能測量';
	@override String get effectsTier => '主動效果圖層';
	@override String get imageCache => '影像快取限制';
	@override String get measurement => '瀏覽測量';
	@override String get measureInstructions => '開始 20 秒的範例，返回主頁，然後使用遙控器進行瀏覽。返回此處查看結果。在模式開啟和關閉的情況下重複相同的操作進行比較。這衡量的是 Flutter UI 的工作情況，而不是視訊解碼器的效能。';
	@override String get startSample => '開始 20 秒範例';
	@override String get stopSample => '立即完成樣品';
	@override String get sampling => '取樣 — 返回首頁並瀏覽。結果將保存在這裡。';
	@override String get frames => '採樣幀數';
	@override String get slowFrames => '框架超出預算';
	@override String get buildP95 => 'UI 建置時間（第 95 個百分位）';
	@override String get rasterP95 => '光柵時間（第 95 百分位）';
	@override String get frameBudget => '每幀預算';
	@override String get processMemory => '範例結束時的應用程式進程內存';
	@override String get noFrames => '未捕捉任何渲染幀。啟動另一個範例並瀏覽該應用程式。';
}

// Path: homeLayout
class _Translations$homeLayout$zh_Hant extends Translations$homeLayout$zh {
	_Translations$homeLayout$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get upcomingRestoreHint => '之後可在「自訂首頁」恢復顯示影集。';
	@override String get hideUpcoming => '從即將播出的單集中隱藏';
	@override String get hiddenUpcoming => '從即將播出的單集隱藏的影集';
	@override String get noHiddenUpcoming => '沒有隱藏的影集';
	@override String get manageStudios => '選擇並訂購工作室';
	@override String get manageStudiosDescription => '選擇此設定檔中顯示的工作室，並安排它們的順序。';
	@override String get studioUnavailable => '只有在您選擇的庫中找到的工作室才會出現在主頁上。';
	@override String get showAllStudios => '顯示所有工作室';
	@override String get hideAllStudios => '隱藏所有工作室';
	@override String get reorderStudio => '更改工作室順序';
	@override String get tvSpotlightStyle => '焦點展示樣式';
	@override String get immersiveCinema => '沉浸式電影';
	@override String get livingSpotlight => '動態焦點';
	@override String get landscapeCards => '橫向';
	@override String get posterCards => '海報';
	@override String get episodeThumbnails => '繼續觀看中的劇集影像';
	@override String get episodeThumbnailsDescription => '在“繼續觀看”和“下一步”中顯示劇集圖像而不是系列或季海報。';
	@override String get spotlightSource => '精選內容來源';
	@override String get spotlightSourceDescription => '「為您推薦」使用該個人資料在此裝置上的檢視活動，以及收藏夾和圖書館標題。';
	@override String get spotlightForYou => '為你';
	@override String get spotlightForYouDescription => '使用此個人資料在此裝置上的觀看活動，混合您正在觀看的內容、收藏夾、新增內容和趨勢。';
	@override String get spotlightTrending => '流行趨勢';
	@override String get spotlightTrendingDescription => '您圖書館中的熱門電影和節目。';
	@override String get spotlightContinue => '繼續觀看';
	@override String get spotlightContinueDescription => '您已開始的標題和可以繼續的劇集。';
	@override String get spotlightFavorites => '從你的最愛';
	@override String get spotlightInspired => '受到您的觀看啟發';
	@override String get spotlightNextUp => '接下來';
	@override String get title => '個人化主頁';
	@override String get description => '選擇此設定檔的行順序和可見性。選擇一行以移動或隱藏它。';
	@override String get rows => '主行';
	@override String get progressLayout => '繼續觀看並下一步';
	@override String get progressCombined => '組合成一排';
	@override String get progressSeparate => '單獨的行';
	@override String get progressDescription => '當伺服器支援時，單獨的下一個。其他伺服器保持合併。';
	@override String get visible => '可見的';
	@override String get hidden => '隱';
	@override String get showRow => '顯示行';
	@override String get hideRow => '隱藏行';
	@override String get moveUp => '向上移動';
	@override String get moveRow => '移動列';
	@override String get moveToTop => '移到最上方';
	@override String get moveToBottom => '移到最下方';
	@override String get undo => '復原';
	@override String get serverArt => '優先使用伺服器圖片';
	@override String get minimal => '極簡';
	@override String get addRow => '新增列';
	@override String get cardStyle => '卡片樣式';
	@override String get rowSearch => '搜尋列';
	@override String get progressHelp => '「繼續觀看」顯示尚未看完的電影和影集，「接下來」顯示正在追看的影集的下一集。可合併為一列或分成兩列顯示。';
	@override String windowDays({required Object count}) => '${count} 天';
	@override String get moveDown => '下移';
	@override String get pinnedCollections => '固定收藏集';
	@override String get pinInstructions => '開啟集合的選單並選擇 Pin 到主頁。在此選擇固定集合以刪除其捷徑。';
	@override String get pinCollection => 'Pin 到首頁';
	@override String get unpinCollection => '從家中取消固定';
	@override String get reset => '恢復預設行';
	@override String get resetDescription => '恢復原始行順序並顯示此設定檔的所有行？您固定的收藏將會保留。';
	@override String get saveFailed => '無法儲存您的主頁佈局。請再試一次。';
	@override String get emptyHint => '行可能被隱藏。開啟個人化主頁以再次顯示它們。';
	@override String get upcomingEpisodes => '即將播出的集數';
	@override String get upcomingFavorites => '最愛';
	@override String get upcomingWatched => '先前觀看過的作品';
	@override String get upcomingBoth => '最愛與先前觀看過的作品';
	@override String get upcomingWatchedFavorites => '有觀看進度的最愛';
	@override String get upcomingAll => '所有影集';
	@override String get upcomingOff => '關閉';
	@override String airDate({required Object date}) => '播出日期：${date}';
	@override String get upcomingHint => '只有啟用此列時，才會在背景檢查即將到來的播出日期。結果數量有限，伺服器上可能尚未提供相關內容。';
}

// Path: screenTime
class _Translations$screenTime$zh_Hant extends Translations$screenTime$zh {
	_Translations$screenTime$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '螢幕時間';
	@override String get description => '查看在此個人資料上觀看影片所花費的時間';
	@override String get today => '今天';
	@override String get thisWeek => '本星期';
	@override String get thisMonth => '本月';
	@override String get lessThanMinute => '< 1 分鐘';
	@override String minutes({required Object count}) => '${count} 分鐘';
	@override String hours({required Object count}) => '${count} 小時';
	@override String hoursMinutes({required Object hours, required Object minutes}) => '${hours} 小時 ${minutes} 分鐘';
}

// Path: activityStats
class _Translations$activityStats$zh_Hant extends Translations$activityStats$zh {
	_Translations$activityStats$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '查看統計數據';
	@override String get period => '時期';
	@override String get last7Days => '7天';
	@override String get last30Days => '30天';
	@override String get last90Days => '90天';
	@override String get thisYear => '年';
	@override String get allTime => '全部';
	@override String get heroAllTime => '所有時間';
	@override String get heroDailyAverage => '日平均';
	@override String get consistency => '一致性';
	@override String get currentStreak => '目前連勝';
	@override String dayCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '${n} 天',
		other: '${n} 天',
	);
	@override String get longestStreak => '最長連續紀錄';
	@override String get bestDay => '最好的一天';
	@override String get bestWeek => '最好的一周';
	@override String get trendTitle => '觀看時間';
	@override String get trendToday => '今天';
	@override String gapDetail({required Object stat, required Object range}) => '${stat} 上 ${range}';
	@override String get patternsTitle => '你的模式';
	@override String mostlyKind({required Object kind}) => '大部分是${kind}';
	@override String get weekdayTitle => '按工作日';
	@override String get hoursTitle => '按一天中的時間';
	@override String get amLabel => '是';
	@override String get pmLabel => '午安';
	@override String get kindsTitle => '按類別';
	@override String get kindMovie => '電影';
	@override String get kindTv => '電視';
	@override String get kindLiveTv => '電視直播';
	@override String get kindMusic => '音樂';
	@override String get kindOther => '其他';
	@override String get topTitlesTitle => '最受關注';
	@override String get sessionsTitle => '最近的會議';
	@override String get recentViewingTitle => '最近觀看';
	@override String get recentViewingHint => '所選時間內的總觀看時間。日期顯示最新觀看次數。';
	@override String get showMore => '顯示更多';
	@override String get sessionNoTitle => '不明播放';
	@override String get emptyTitle => '這裡還什麼都沒有';
	@override String get emptyBody => '觀看一些內容，您的統計數據就會在這裡建立起來。';
	@override String get noDataInPeriod => '在此期間沒有播放記錄。';
	@override String get patternsTab => '觀看趨勢';
	@override String get moviesFilter => '電影';
	@override String get episodesFilter => '集數';
	@override String get datesFilter => '日期';
	@override String titlesPlayed({required Object count}) => '已播放 ${count} 個作品 · 集數分開計算';
	@override String get previousPeriod => '上一期間';
	@override String lifetimeSummary({required Object total, required Object average}) => '全部時間：${total} · 每日平均：${average}';
	@override String get dailyAverage => '每日平均';
	@override String get allKinds => '全部';
	@override String get titlesPlayedLabel => '已播放作品';
	@override String get ledgerScope => '活動資料來自此個人檔案的本機 Luroka 播放紀錄，不包含伺服器觀看歷史或其他應用程式中的播放紀錄。';
	@override String chartScale({required Object duration}) => '刻度：0 – ${duration}';
	@override String get gettingStarted => '觀看紀錄剛開始累積。使用幾天後就會顯示觀看趨勢。';
	@override String get history => '歷史紀錄';
	@override String get insufficientHistory => '歷史紀錄不足';
	@override String get monthlyRecap => '每月回顧';
	@override String get noMatches => '沒有符合這些篩選條件的觀看紀錄。';
	@override String get activeDays => '活躍天數';
	@override String get measurementHint => '時間反映的是記錄的播放時間，並不表示作品已看完。';
	@override String get historyError => '無法載入歷史紀錄，請再試一次。';
	@override String get watchedPeriod => '此期間觀看時間';
	@override String monthWatched({required Object duration}) => '本月觀看 ${duration}';
	@override String get drillDown => '查看這些日期的活動';
	@override String get searchHistory => '搜尋觀看歷史';
	@override String get clearDates => '清除日期';
	@override String get playedHint => '集數分開計算。播放時間不代表已看完。';
	@override String get allHistory => '查看全部歷史紀錄';
	@override String get overview => '概覽';
}

// Path: search
class _Translations$search$zh_Hant extends Translations$search$zh {
	_Translations$search$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get bestMatch => '最佳符合結果';
	@override String get voice => '語音搜尋';
	@override String get hint => '搜尋電影、影集、音樂…';
	@override String get tryDifferentTerm => '嘗試不同的關鍵字';
	@override String get searchYourMedia => '搜尋媒體庫';
	@override String get enterTitleActorOrKeyword => '輸入標題、演員或關鍵字';
	@override String get people => '人們';
	@override String get recentSearches => '最近的搜尋';
	@override String get clearHistory => '清除歷史記錄';
}

// Path: hotkeys
class _Translations$hotkeys$zh_Hant extends Translations$hotkeys$zh {
	_Translations$hotkeys$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String setShortcutFor({required Object actionName}) => '為 ${actionName} 設定快速鍵';
	@override String get clearShortcut => '清除快速鍵';
	@override String get noShortcutSet => '未設定快速鍵';
	@override String get currentShortcut => '目前快速鍵：';
	@override String get pressToRecord => '選擇以錄製快速鍵';
	@override String get recordingShortcut => '現在請按下快速鍵組合';
	@override late final _Translations$hotkeys$actions$zh_Hant actions = _Translations$hotkeys$actions$zh_Hant._(_root);
}

// Path: fileInfo
class _Translations$fileInfo$zh_Hant extends Translations$fileInfo$zh {
	_Translations$fileInfo$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '檔案資訊';
	@override String get overview => '概述';
	@override String get video => '影片';
	@override String get audio => '音訊';
	@override String get subtitles => '字幕';
	@override String get images => '內嵌圖片';
	@override String get dataStreams => '資料串流';
	@override String get lyrics => '歌詞';
	@override String get file => '檔案';
	@override String get attachments => '附件';
	@override String get delivery => '傳輸方式';
	@override String versionCounter({required Object index, required Object count}) => '第 ${index} 個版本，共 ${count} 個';
	@override String fileCounter({required Object index, required Object count}) => '第 ${index} 個檔案，共 ${count} 個';
	@override String get noStreams => '伺服器回報此檔案沒有串流。';
	@override String get copyPath => '複製路徑';
	@override String get pathCopied => '已複製檔案路徑';
	@override String get codec => '編解碼器';
	@override String get codecTag => '編解碼器標籤';
	@override String get resolution => '解析度';
	@override String get codedResolution => '編碼解析度';
	@override String get bitrate => '位元率';
	@override String get frameRate => '影格率';
	@override String get rotation => '旋轉';
	@override String get comment => '註解';
	@override String get audioDescription => '口述影像';
	@override String get headerCompression => '標頭壓縮';
	@override String get sidecarFile => '附屬檔案';
	@override String get transportTimestamp => '傳輸時間戳記';
	@override String get displayOffset => '顯示偏移';
	@override String get previewFailureCode => '預覽失敗代碼';
	@override String get previewRetries => '預覽重試次數';
	@override String get aspectRatio => '寬高比';
	@override String get pixelAspectRatio => '像素寬高比';
	@override String get profile => '規格檔（Profile）';
	@override String get level => '等級';
	@override String get bitDepth => '位元深度';
	@override String get pixelFormat => '像素格式';
	@override String get colorSpace => '色彩空間';
	@override String get colorRange => '色彩範圍';
	@override String get colorPrimaries => '色彩基色';
	@override String get colorTransfer => '色彩轉換';
	@override String get chromaSubsampling => '色度抽樣';
	@override String get chromaLocation => '色度位置';
	@override String get scanType => '掃描類型';
	@override String get interlaced => '交錯式';
	@override String get anamorphic => '變形寬銀幕';
	@override String get referenceFrames => '參考影格';
	@override String get dynamicRange => '動態範圍';
	@override String get dolbyVision => 'Dolby Vision';
	@override String get dolbyVisionLevel => 'Dolby Vision 等級';
	@override String get dolbyVisionVersion => 'Dolby Vision 版本';
	@override String get dolbyVisionLayers => 'Dolby Vision 圖層';
	@override String get baseLayerCompatibility => '基礎圖層相容性';
	@override String get avcBitstream => 'AVC 位元串流';
	@override String get nalLengthSize => 'NAL 長度大小';
	@override String get scalingMatrix => '自訂縮放矩陣';
	@override String get streamIdentifier => '串流識別碼';
	@override String get streamIndex => '串流索引';
	@override String get streamId => '串流 ID';
	@override String get language => '語言';
	@override String get languageCode => '語言代碼';
	@override String get streamTitle => '軌道名稱';
	@override String get channels => '聲道數';
	@override String get sampleRate => '取樣率';
	@override String get spatialAudio => '空間音訊';
	@override String get textBased => '文字型';
	@override String get subtitleFormat => '附屬檔案格式';
	@override String get provider => '提供者';
	@override String get matchScore => '相符度';
	@override String get externalDelivery => '可分開傳送';
	@override String get sidecarPath => '附屬路徑';
	@override String get sourceStream => '複製來源';
	@override String get temporary => '暫時';
	@override String get timeBase => '時間基準';
	@override String get overallBitrate => '總位元率';
	@override String get path => '路徑';
	@override String get fileName => '檔案名稱';
	@override String get size => '大小';
	@override String get totalSize => '總大小';
	@override String get container => '封裝格式';
	@override String get duration => '長度';
	@override String get previewThumbnails => '預覽縮圖';
	@override String get previewIndex => '預覽索引';
	@override String get packetLength => '封包長度';
	@override String get filePresent => '檔案存在';
	@override String get fileReadable => '伺服器可讀取';
	@override String get streamPath => '串流路徑';
	@override String get optimizedForStreaming => '已最佳化串流播放';
	@override String get has64bitOffsets => '具 64 位元偏移量';
	@override String get protocol => '通訊協定';
	@override String get mediaType => '媒體類型';
	@override String get sourceKind => '來源類型';
	@override String get optimizedVersion => '最佳化版本';
	@override String get optimizationTarget => '最佳化目標';
	@override String get deletedAt => '已刪除';
	@override String get remoteSource => '遠端來源';
	@override String get infiniteStream => '無限串流';
	@override String get directPlay => '直接播放';
	@override String get directStream => '直接串流';
	@override String get transcoding => '轉碼';
	@override String get etag => 'ETag';
	@override String get versionId => '版本 ID';
	@override String get fileId => '檔案 ID';
	@override String get defaultAudioTrack => '預設音軌';
	@override String get defaultSubtitleTrack => '預設字幕軌';
	@override String get subtitlesOff => '關閉';
	@override String get flagDefault => '預設';
	@override String get flagForced => '強制';
	@override String get flagSelected => '已選取';
	@override String get flagExternal => '外部';
	@override String get flagHearingImpaired => '聽障輔助';
	@override String get flagDub => '配音';
	@override String get flagOriginal => '原音';
	@override String get channelsMono => '單聲道';
	@override String dolbyVisionProfile({required Object profile}) => '規格檔（Profile）${profile}';
}

// Path: mediaMenu
class _Translations$mediaMenu$zh_Hant extends Translations$mediaMenu$zh {
	_Translations$mediaMenu$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get markAsWatched => '標記為已觀看';
	@override String get markAsUnwatched => '標記為未觀看';
	@override String get clearProgress => '明顯的進展';
	@override String get removeFromContinueWatching => '從「繼續觀看」中移除';
	@override String get viewDetails => '查看詳情';
	@override String get goToSeries => '前往影集';
	@override String get shufflePlay => '隨機播放';
	@override String get shuffleNotAvailableOffline => '離線時無法隨機播放';
	@override String get fileInfo => '檔案資訊';
	@override String get deleteEpisodeFromServer => '從伺服器刪除單集';
	@override String get deleteSeasonFromServer => '從伺服器刪除季';
	@override String get deleteShowFromServer => '從伺服器刪除影集';
	@override String get deleteMovieFromServer => '從伺服器刪除電影';
	@override String get deleteEpisodeTitle => '刪除此單集？';
	@override String get deleteSeasonTitle => '刪除此季？';
	@override String get deleteShowTitle => '刪除此影集？';
	@override String get deleteMovieTitle => '刪除此電影？';
	@override String get deleteEpisodeConfirm => '刪除單集';
	@override String get deleteSeasonConfirm => '刪除季';
	@override String get deleteShowConfirm => '刪除影集';
	@override String get deleteMovieConfirm => '刪除電影';
	@override String get deleteAnyway => '仍要刪除';
	@override String confirmDeleteTarget({required Object title}) => '確定要從您的伺服器永久刪除「${title}」嗎？';
	@override String get deleteMultipleWarning => '這將會刪除所有單集及其檔案。';
	@override String deleteEpisodeCountWarning({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '這將刪除其中的所有 ${n} 劇集及其檔案。',
		other: '這會刪除其中全部 ${n} 集及其檔案。',
	);
	@override String deleteMultiPartWarning({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '該專案儲存為 ${n} 文件，該文件將被刪除。',
		other: '此項目分散儲存於 ${n} 個檔案中，且全部都會被刪除。',
	);
	@override String deleteSharedFileHeading({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '${n} 其他劇集儲存在同一檔案中，也將被刪除：',
		other: '另有 ${n} 集儲存在同一檔案中，也會一併被刪除：',
	);
	@override String get deleteScopeUnverifiedProbeFailed => 'Luroka 無法確認此操作會刪除哪些檔案，因此刪除範圍可能超出上方所列的項目。請取消後重試，或仍要刪除。';
	@override String get deleteScopeUnverifiedNoFileInfo => '您的伺服器未提供此項目的檔案資訊，因此 Luroka 無法確認此操作會刪除哪些檔案。刪除範圍可能超出上方所列的項目。';
	@override String get mediaDeletedSuccessfully => '媒體已成功刪除';
	@override String get mediaFailedToDelete => '刪除媒體失敗';
	@override String get rate => '評分';
	@override String get playFromBeginning => '從頭播放';
	@override String get playVersion => '播放版本…';
	@override String get removeFromNextUp => '從接下來播放中移除';
}

// Path: rateSheet
class _Translations$rateSheet$zh_Hant extends Translations$rateSheet$zh {
	_Translations$rateSheet$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '評分';
	@override String get server => '伺服器';
	@override String get favorite => '最愛';
	@override String get favorited => '已加入最愛';
	@override String get saved => '已儲存';
	@override String get notAvailable => '找不到相符項目';
	@override String get noConnectedServices => '在設定中連結外部服務後，即可在此評分。';
	@override String get addFavorite => '加入最愛';
	@override String get removeFavorite => '從最愛移除';
}

// Path: accessibility
class _Translations$accessibility$zh_Hant extends Translations$accessibility$zh {
	_Translations$accessibility$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String mediaCardMovie({required Object title}) => '${title}, 電影';
	@override String mediaCardShow({required Object title}) => '${title}, 影集';
	@override String mediaCardEpisode({required Object title, required Object episodeInfo}) => '${title}, ${episodeInfo}';
	@override String mediaCardSeason({required Object title, required Object seasonInfo}) => '${title}, ${seasonInfo}';
	@override String get mediaCardWatched => '已觀看';
	@override String mediaCardPartiallyWatched({required Object percent}) => '已觀看 ${percent}%';
	@override String get mediaCardUnwatched => '未觀看';
	@override String get tapToPlay => '輕觸即可播放';
	@override String get decrease => '減小';
	@override String get increase => '增大';
	@override String decreaseValue({required Object label}) => '減小 ${label}';
	@override String increaseValue({required Object label}) => '增大 ${label}';
	@override String get hue => '色相';
	@override String get saturation => '飽和度';
	@override String get brightness => '亮度';
	@override String get hexColor => 'Hex 顏色值';
	@override String get expandText => '展開文字';
	@override String get collapseText => '收合文字';
	@override String get alphabetNavigation => '字母導覽';
	@override String get alphabetScrollHint => '向上或向下滑動以按字母移動';
	@override String rowColumnPosition({required Object row, required Object rowCount, required Object column, required Object columnCount}) => '第 ${row} 列，共 ${rowCount} 列；第 ${column} 欄，共 ${columnCount} 欄';
	@override String rowPosition({required Object row, required Object rowCount}) => '第 ${row} 列，共 ${rowCount} 列';
	@override String get autoScrollPlay => '開始自動捲動';
	@override String get autoScrollPause => '暫停自動捲動';
	@override String get hueShort => 'H';
	@override String get saturationShort => 'S';
	@override String get valueShort => 'V';
}

// Path: tooltips
class _Translations$tooltips$zh_Hant extends Translations$tooltips$zh {
	_Translations$tooltips$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get shufflePlay => '隨機播放';
	@override String get playTrailer => '播放預告片';
	@override String get markAsWatched => '標記為已觀看';
	@override String get markAsUnwatched => '標記為未觀看';
}

// Path: audioTracks
class _Translations$audioTracks$zh_Hant extends Translations$audioTracks$zh {
	_Translations$audioTracks$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String track({required Object n}) => '音軌 ${n}';
}

// Path: videoControls
class _Translations$videoControls$zh_Hant extends Translations$videoControls$zh {
	_Translations$videoControls$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get audioLabel => '音訊';
	@override String get subtitlesLabel => '字幕';
	@override String addTime({required Object amount, required Object unit}) => '+${amount} ${unit}';
	@override String get letterbox => '信箱模式（Letterbox）';
	@override String get fillScreen => '填滿螢幕';
	@override String get stretch => '拉伸';
	@override String get lockRotation => '鎖定旋轉';
	@override String get unlockRotation => '解除鎖定旋轉';
	@override String get timerActive => '計時器已啟動';
	@override String playbackWillPauseIn({required Object duration}) => '播放將在 ${duration} 後暫停';
	@override String get sleepTimerEndOfVideo => '目前影片結束時';
	@override String get sleepTimerStopAtHeader => '停止於';
	@override String get sleepTimerDurationHeader => '計時器';
	@override String get playbackWillPauseAtEnd => '播放將在此影片結束時暫停';
	@override String get stillWatching => '您還在觀看嗎？';
	@override String pausingIn({required Object seconds}) => '${seconds} 秒後暫停';
	@override String get continueWatching => '繼續播放';
	@override String get autoPlayNext => '自動播放下一集';
	@override String get playNext => '播放下一集';
	@override String get playButton => '播放';
	@override String get pauseButton => '暫停';
	@override String get playbackPaused => '已暫停';
	@override String get playbackResumed => '播放中';
	@override String get loadingVideo => '正在載入影片';
	@override String get showPlaybackControls => '顯示播放控制項';
	@override String get hidePlaybackControls => '隱藏播放控制項';
	@override String seekBackwardButton({required Object seconds}) => '後退 ${seconds} 秒';
	@override String seekForwardButton({required Object seconds}) => '前進 ${seconds} 秒';
	@override String get previousButton => '上一集';
	@override String get nextButton => '下一集';
	@override String get previousChapterButton => '上一個章節';
	@override String get nextChapterButton => '下一個章節';
	@override String get muteButton => '靜音';
	@override String get unmuteButton => '取消靜音';
	@override String get settingsButton => '播放設定';
	@override String get infoButton => '資訊';
	@override String get tracksButton => '音訊與字幕';
	@override String get chaptersButton => '章節';
	@override String get versionQualityButton => '版本與畫質';
	@override String get versionColumnHeader => '版本';
	@override String get qualityColumnHeader => '畫質';
	@override String get qualityOriginal => '原始畫質';
	@override String qualityPresetLabel({required Object resolution, required Object bitrate}) => '${resolution}p ${bitrate} Mbps';
	@override String qualityBitrateLabel({required Object bitrate}) => '${bitrate} Mbps';
	@override String get subtitleOptions => '字幕選項';
	@override String get transcodeUnavailableFallback => '無法使用轉碼 — 將以原始畫質播放';
	@override String get subtitleUnavailableFallback => '無法載入所選字幕 — 將繼續無字幕播放';
	@override String get pipButton => '子母畫面模式';
	@override String get aspectRatioButton => '寬高比';
	@override String get ambientLighting => '氛圍燈光';
	@override String get fullscreenButton => '進入全螢幕';
	@override String get exitFullscreenButton => '退出全螢幕';
	@override String get alwaysOnTopButton => '視窗置頂';
	@override String get rotationLockButton => '旋轉鎖定';
	@override String get lockScreen => '鎖定螢幕';
	@override String get screenLockButton => '螢幕鎖定';
	@override String get longPressToUnlock => '長按解鎖';
	@override String get timelineSlider => '影片時間軸';
	@override String get volumeSlider => '音量調整';
	@override String endsAt({required Object time}) => '預計 ${time} 結束';
	@override String get pipActive => '正在以子母畫面模式播放';
	@override String get pipFailed => '啟動子母畫面失敗';
	@override String get screenshotSaved => '螢幕截圖已儲存';
	@override String get screenshotFailed => '無法截圖';
	@override String zoomPercent({required Object percent}) => '縮放 ${percent}%';
	@override String volumePercent({required Object percent}) => '音量 ${percent}%';
	@override late final _Translations$videoControls$pipErrors$zh_Hant pipErrors = _Translations$videoControls$pipErrors$zh_Hant._(_root);
	@override String get chapters => '章節';
	@override String get noChaptersAvailable => '沒有可用的章節';
	@override String get queue => '播放佇列';
	@override String get noQueueItems => '佇列中沒有項目';
	@override String get noAudioDevicesAvailable => '沒有可用的音訊裝置';
	@override String get searchSubtitles => '搜尋字幕';
	@override String get language => '語言';
	@override String get noSubtitlesFound => '找不到字幕';
	@override String get subtitleDownloaded => '字幕下載成功';
	@override String get subtitleDownloadedNotApplied => '字幕已下載，但無法套用';
	@override String get subtitleDownloadFailed => '字幕下載失敗';
	@override String get searchLanguages => '搜尋語言…';
	@override String get skipIntro => '略過片頭';
	@override String get skipCredits => '略過片尾';
	@override String get nextEpisode => '下一集';
	@override String subtitleTrack({required Object n}) => '字幕軌 ${n}';
	@override String subtitleFile({required Object name}) => '字幕 ${name}';
	@override String forcedTrack({required Object label}) => '${label}（強制）';
	@override String get osdSubtitlesOff => '字幕：關閉';
	@override String osdSubtitles({required Object track}) => '字幕：${track}';
	@override String osdAudio({required Object track}) => '音訊：${track}';
}

// Path: messages
class _Translations$messages$zh_Hant extends Translations$messages$zh {
	_Translations$messages$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get markedAsWatched => '已標記為已觀看';
	@override String get markedAsUnwatched => '已標記為未觀看';
	@override String get markedAsWatchedOffline => '已標記為已觀看（將在連線時同步）';
	@override String get markedAsUnwatchedOffline => '已標記為未觀看（將在連線時同步）';
	@override String autoRemovedWatchedDownload({required Object title}) => '已自動移除：${title}';
	@override String autoRemovedWatchedDownloads({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '自動刪除${n}觀看下載',
		other: '已自動移除 ${n} 個已觀看的下載內容',
	);
	@override String get removedFromContinueWatching => '已從「繼續觀看」中移除';
	@override String errorLoading({required Object error}) => '錯誤：${error}';
	@override String get searchPartialResults => '部分媒體伺服器無法搜尋。目前顯示可取得的結果。';
	@override String get streamInterrupted => '影片串流中斷。請按播放鍵或拖動進度條重試。';
	@override String get liveStreamInterrupted => '直播串流中斷。請按播放鍵重試。';
	@override String get fileInfoNotAvailable => '無法取得檔案資訊';
	@override String get playbackAuthenticationRequired => '若要播放此項目，請重新登入媒體伺服器。';
	@override String get playbackServerUnavailable => '媒體伺服器目前無法使用。請稍後再試。';
	@override String get playbackDataInvalid => '伺服器傳回的播放資訊無效。';
	@override String get playbackCancelled => '播放已取消。';
	@override String get playbackFailed => '無法開始播放。';
	@override String playbackFailedDetail({required Object error}) => '無法開始播放：${error}';
	@override String get audioOutputFailed => '音訊輸出停止回應。請檢查電視或擴大機的音訊連接；如果其他應用程式也沒有聲音，請重新啟動裝置。';
	@override String get mediaUnavailable => '此內容已無法使用。';
	@override String errorLoadingFileInfo({required Object error}) => '載入檔案資訊時發生錯誤：${error}';
	@override String get errorLoadingSeries => '載入影集時發生錯誤';
	@override String get musicNotSupported => '目前不支援播放音樂';
	@override String get noDescriptionAvailable => '目前沒有描述';
	@override String get noProfilesAvailable => '沒有可用的使用者設定檔';
	@override String get contactAdminForProfiles => '請聯絡伺服器管理員新增使用者設定檔';
	@override String get unableToDetermineLibrarySection => '無法確定此項目的媒體庫分區';
	@override String get logsCleared => '日誌已清除';
	@override String get logsCopied => '日誌已複製到剪貼簿';
	@override String get noLogsAvailable => '沒有可用的日誌';
	@override String libraryScanning({required Object title}) => '正在掃描「${title}」…';
	@override String libraryScanStarted({required Object title}) => '已開始掃描「${title}」媒體庫';
	@override String libraryScanFailed({required Object error}) => '無法掃描媒體庫：${error}';
	@override String metadataRefreshing({required Object title}) => '正在重新整理「${title}」的中繼資料…';
	@override String metadataRefreshStarted({required Object title}) => '已開始重新整理「${title}」的中繼資料';
	@override String metadataRefreshFailed({required Object error}) => '無法重新整理中繼資料：${error}';
	@override String get logoutConfirm => '您確定要登出嗎？';
	@override String get logoutDeviceConfirm => '在此設備上註銷 Luroka 嗎？所有設定文件，包括兒童設定檔、伺服器帳戶和下載的媒體都將從該裝置中刪除。您可以稍後再次登入。';
	@override String get noSeasonsFound => '找不到季數';
	@override String get seasonsLoadFailed => '無法載入季數';
	@override String get noEpisodesFound => '在第一季中找不到單集';
	@override String get noEpisodesFoundGeneral => '找不到單集';
	@override String get episodesLoadFailed => '無法載入單集';
	@override String get noResultsFound => '找不到結果';
	@override String sleepTimerSet({required Object label}) => '睡眠計時器已設定為 ${label}';
	@override String get noItemsAvailable => '沒有可用的項目';
	@override String get failedToCreatePlayQueueNoItems => '無法建立播放佇列 — 沒有項目';
	@override String failedPlayback({required Object action, required Object error}) => '無法${action}：${error}';
	@override String get switchingToCompatiblePlayer => '正在切換至相容的播放器…';
	@override String get serverLimitTitle => '播放失敗';
	@override String get serverLimitBody => '伺服器錯誤（HTTP 500）。伺服器的頻寬或轉碼限制可能拒絕此播放要求。請聯絡伺服器擁有者調整設定。';
	@override String get mediaUnreadableTitle => '檔案無法使用';
	@override String get mediaUnreadableBody => '伺服器找到了此項目，但無法讀取其檔案（HTTP 404）。檔案可能已移動、刪除，或其儲存空間離線。請聯絡伺服器擁有者檢查檔案並重新掃描媒體庫。';
	@override String get serverBusyTitle => '串流無法使用';
	@override String get serverBusyBody => '伺服器持續拒絕串流此檔案（HTTP 503）。伺服器可能正在重新啟動、忙碌中，或檔案所在的儲存裝置可能已離線。請稍後再試；若問題持續發生，請要求伺服器擁有者檢查伺服器及檔案所在的儲存裝置。';
	@override String get playbackNotAllowedTitle => '不允許播放';
	@override String get playbackNotAllowedBody => '伺服器拒絕串流此項目（HTTP 403）。此帳戶可能沒有播放權限，或伺服器可能只允許在其區域網路內播放。';
	@override String get logsUploaded => '日誌已上傳';
	@override String get logsUploadFailed => '上傳日誌失敗';
	@override String get logId => '日誌 ID';
	@override String get burnedSubtitlesUseMenu => '字幕已燒錄至此串流中。請從字幕選單變更字幕。';
	@override String get noVideoUrl => '沒有可用的視訊 URL';
	@override String get playbackNoMediaSources => '伺服器未傳回可播放的媒體來源';
	@override String get playbackDataNotPrepared => '播放資料尚未準備完成就已開始播放';
	@override String get streamSelectionUnavailable => '此來源不支援選擇串流';
	@override String get streamSelectionFailed => '無法套用所選串流';
	@override String get trackSelectionNotRemembered => '此軌道選擇僅套用於目前播放。';
	@override String get serverUnavailableForProfile => '使用中的使用者設定檔沒有可用的伺服器';
	@override String get logSupportReference => '支援參考編號';
	@override String get copyFullLogId => '複製完整日誌 ID';
}

// Path: sourceLibraries
class _Translations$sourceLibraries$zh_Hant extends Translations$sourceLibraries$zh {
	_Translations$sourceLibraries$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '您的伺服器和庫';
	@override String get description => '選擇 Luroka 用於主頁、搜尋、發現可用性和工作室的庫。主行順序單獨自訂。';
	@override String get partial => '某些伺服器無法檢查。您為這些庫保存的選擇將被保留。刷新再試一次。';
	@override String get loadFailed => '無法載入您的庫。檢查連接並重試。';
	@override String get notSelected => '在您選擇的庫中不可用。';
	@override String get checkOthers => '檢查其他連接的來源';
	@override String get otherSources => '可在其他連接的來源上使用';
	@override String get playOnce => '玩一次';
	@override String get includeLibrary => '包含這個庫';
	@override String get noOthers => '在其他連接的來源上找不到副本。';
	@override String get chooseOne => '至少選擇一個庫以繼續。';
}

// Path: subtitlingStyling
class _Translations$subtitlingStyling$zh_Hant extends Translations$subtitlingStyling$zh {
	_Translations$subtitlingStyling$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get text => '文字';
	@override String get border => '邊框';
	@override String get background => '背景';
	@override String get fontSize => '字型大小';
	@override String get textColor => '文字顏色';
	@override String get borderSize => '邊框大小';
	@override String get borderColor => '邊框顏色';
	@override String get backgroundOpacity => '背景不透明度';
	@override String get backgroundColor => '背景顏色';
	@override String get position => '位置';
	@override String get assOverride => '覆蓋 ASS 樣式';
	@override String get overrideScale => '縮放';
	@override String get overrideForce => '強制套用';
	@override String get overrideStrip => '移除樣式';
	@override String get positionTop => '頂部';
	@override String get positionBottom => '底部';
	@override String get useMargins => '使用邊距';
	@override String get useMarginsDescription => '允許文字字幕顯示在影片畫面之外的區域。樣式字幕可能保留其原始位置。';
	@override String get anchorToScreen => '錨定至螢幕';
	@override String get anchorToScreenDescription => '在寬螢幕影片下方的黑邊顯示文字字幕';
	@override String get bold => '粗體';
	@override String get italic => '斜體';
	@override String get renderResolution => '渲染解析度';
	@override String get renderResolutionScreen => '螢幕解析度';
	@override String get renderResolutionVideo => '影片解析度';
}

// Path: mpvConfig
class _Translations$mpvConfig$zh_Hant extends Translations$mpvConfig$zh {
	_Translations$mpvConfig$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => 'mpv 設定';
	@override String get description => '進階影片播放器設定';
	@override String get presets => '預設組';
	@override String get noPresets => '沒有儲存的預設組';
	@override String get saveAsPreset => '儲存為預設組…';
	@override String get presetName => '預設組名稱';
	@override String get presetNameHint => '輸入此預設組的名稱';
	@override String get loadPreset => '載入';
	@override String get deletePreset => '刪除';
	@override String get presetSaved => '預設組已儲存';
	@override String get presetLoaded => '預設組已載入';
	@override String get presetDeleted => '預設組已刪除';
	@override String get confirmDeletePreset => '確定要刪除此預設組嗎？';
	@override String get configPlaceholder => 'gpu-api=vulkan\nhwdec=auto\n# 註解';
	@override String get lineHint => 'option=value';
	@override String get addLine => '新增行';
	@override String get removeLine => '移除行';
	@override String get embeddedVoHint => '在 Linux 上會忽略 vo、gpu-context 和 gpu-api：嵌入式影片一律透過影片平面上的 vo=libmpv 轉譯，而 gpu-next（ArtCNN 等計算著色器需要它）無法以嵌入式方式執行。';
}

// Path: dialog
class _Translations$dialog$zh_Hant extends Translations$dialog$zh {
	_Translations$dialog$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get confirmAction => '確認操作';
}

// Path: profiles
class _Translations$profiles$zh_Hant extends Translations$profiles$zh {
	_Translations$profiles$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get manageProfiles => '管理個人資料';
	@override String get quickAccess => '快速存取';
	@override String get signOutDevice => '退出該設備';
	@override String get addLurokaProfile => '新增 Luroka 設定文件';
	@override String get switchingProfile => '正在切換使用者設定檔…';
	@override String get deleteThisProfileTitle => '刪除此使用者設定檔？';
	@override String deleteThisProfileMessage({required Object displayName}) => '將移除 ${displayName}。連線資訊將不受影響。';
	@override String get active => '使用中';
	@override String get manage => '管理';
	@override String get delete => '刪除';
	@override String get signOut => '登出';
	@override String get signOutPlexTitle => '登出 Plex？';
	@override String signOutPlexMessage({required Object displayName}) => '確定要移除 ${displayName} 與所有 Plex Home 使用者嗎？您可以隨時重新登入。';
	@override String get signOutPlexDeleteDownloads => '也刪除下載';
	@override String get signOutPlexDeleteDownloadsDescription => '否則，它們會保留在此裝置上，並在您重新登入此帳戶時返回。';
	@override String get signedOutPlex => '已登出 Plex。';
	@override String get signOutFailed => '登出失敗。';
	@override String get sectionTitle => '使用者設定檔';
	@override String get summarySingle => '新增使用者設定檔，以同時管理託管使用者與本地身分';
	@override String summaryMultipleWithActive({required Object count, required Object activeName}) => '${count} 個設定檔 · 使用中：${activeName}';
	@override String summaryMultiple({required Object count}) => '${count} 個設定檔';
	@override String get removeConnectionTitle => '移除連線？';
	@override String removeConnectionMessage({required Object displayName, required Object connectionLabel}) => '將移除 ${displayName} 對 ${connectionLabel} 的存取權限。其他使用者設定檔仍可使用此連線。';
	@override String get deleteProfileTitle => '刪除使用者設定檔？';
	@override String deleteProfileMessage({required Object displayName}) => '將移除 ${displayName} 及其連線資訊。伺服器仍維持可用狀態。';
	@override String get profileNameLabel => '使用者設定檔名稱';
	@override String get pinProtectionLabel => 'PIN 碼保護';
	@override String get pinManagedByPlex => 'PIN 碼由 Plex 管理。請至 plex.tv 進行編輯。';
	@override String get noPinSetEditOnPlex => '未設定 PIN 碼。如需啟用 PIN 碼限制，請在 plex.tv 編輯 首頁 使用者設定。';
	@override String get setPin => '設定 PIN 碼';
	@override String get setPinTitle => '設定 PIN 碼';
	@override String get confirmPinTitle => '確認 PIN 碼';
	@override String get pinSet => 'PIN 碼已設定';
	@override String get changePin => '變更';
	@override String get removePin => '移除';
	@override String get connectionsLabel => '連線';
	@override String get add => '新增';
	@override String get deleteProfileButton => '刪除使用者設定檔';
	@override String get noConnectionsHint => '無連線 — 請新增一個連線以啟用此設定檔。';
	@override String get noConnections => '無連線資訊';
	@override String get plexHomeAccount => 'Plex Home 帳戶';
	@override String plexAccountChip({required Object account}) => 'Plex 帳戶：${account}';
	@override String plexAccountUserChip({required Object account, required Object user}) => '${account} 帳戶下的 ${user}';
	@override String get connectionDefault => '預設';
	@override String connectionAs({required Object displayName}) => '以 ${displayName} 身分';
	@override String get makeDefault => '設為預設值';
	@override String get removeConnection => '移除';
	@override String get profileRenamed => '使用者設定檔已重新命名。';
	@override String borrowAddTo({required Object displayName}) => '新增至 ${displayName}';
	@override String get borrowExplain => '共用另一個使用者設定檔的連線資訊。受 PIN 碼保護的設定檔需輸入 PIN 碼。';
	@override String get borrowEmpty => '目前沒有可共用的連線。';
	@override String get borrowEmptySubtitle => '請先將 Plex、Jellyfin 或 Emby 連線至另一個使用者設定檔。';
	@override String get borrowLoadFailed => '無法載入可用的連線。請重試。';
	@override String borrowFromProfile({required Object displayName}) => '來自 ${displayName}';
	@override String get borrowConnectionBorrowed => '已共用連線。';
	@override String get borrowFailed => '無法共用連線。';
	@override String get incorrectPin => 'PIN 碼不正確。';
	@override String get incorrectPinTryAgain => 'PIN 碼不正確。請重試。';
	@override String get sourceProfileMissingParentAccount => '來源使用者設定檔缺少其父帳戶資訊。';
	@override String get failedToLoadHomeUsers => '無法載入您的 Plex Home 使用者。請檢查網路連線後重試。';
	@override String get failedToVerifyPin => '無法驗證 PIN 碼。';
	@override String get newProfile => '建立使用者設定檔';
	@override String get profileNameHint => '例如：訪客、兒童、客廳';
	@override String get pinProtectionOptional => 'PIN 碼保護（選填）';
	@override String get pinExplain => '切換至此使用者設定檔時需要 4 位數 PIN 碼。';
	@override String get continueButton => '繼續';
	@override String get pinsDontMatch => 'PIN 碼不符合';
	@override String get tokenIdentityMismatch => 'Plex 使用者設定檔權杖解析到非預期的伺服器';
}

// Path: connections
class _Translations$connections$zh_Hant extends Translations$connections$zh {
	_Translations$connections$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get sectionTitle => '連線';
	@override String get addConnection => '新增連線';
	@override String get addConnectionSubtitleNoProfile => '使用 Plex 登入或連線至 Jellyfin 或 Emby 伺服器';
	@override String addConnectionSubtitleScoped({required Object displayName}) => '新增至 ${displayName}：Plex、Jellyfin、Emby 或其他設定檔連線';
	@override String sessionExpiredOne({required Object name}) => '${name} 的工作階段已過期';
	@override String sessionExpiredMany({required Object count}) => '${count} 個伺服器的工作階段已過期';
	@override String accessDeniedOne({required Object name}) => '${name} 拒絕此帳戶存取';
	@override String accessDeniedMany({required Object count}) => '${count} 台伺服器拒絕此帳戶存取';
	@override String get signInAgain => '重新登入';
	@override String editMediaBrowserTitle({required Object product}) => '編輯 ${product} 連線';
	@override String editMediaBrowserIntro({required Object serverName}) => '為 ${serverName} 新增或移除 URL。Luroka 將使用延遲最低且可連線的 URL。';
}

// Path: serversAccounts
class _Translations$serversAccounts$zh_Hant extends Translations$serversAccounts$zh {
	_Translations$serversAccounts$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '伺服器和帳戶';
	@override String get subtitle => 'Plex、Jellyfin 和 Emby 伺服器的登入狀態';
	@override String get online => '在線的';
	@override String get offline => '離線';
	@override String get unknown => '此處未登入';
	@override String get usedByNone => '未被任何設定檔使用';
	@override String usedByOne({required Object name}) => '由 ${name} 使用';
	@override String usedByMany({required Object name, required Object count}) => '${name} 和 ${count} 更多使用';
	@override String serversOnline({required Object total, required Object online}) => '${total}伺服器的${online}在線';
	@override String get noServers => '還沒有任何連接。新增您的 Plex 帳戶或 Jellyfin 或 Emby 伺服器。';
	@override String get editUrls => '編輯伺服器 URL';
}

// Path: accountPreferences
class _Translations$accountPreferences$zh_Hant extends Translations$accountPreferences$zh {
	_Translations$accountPreferences$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get sectionTitle => '帳戶偏好設定';
	@override String hubSubtitleSingle({required Object account}) => '已在 ${account} 上儲存音訊、字幕與媒體庫選項';
	@override String hubSubtitleMultiple({required Object count}) => '已在 ${count} 個帳戶上儲存音訊、字幕與媒體庫選項';
	@override String get pickAccount => '每個帳戶都會儲存各自的偏好設定。請選擇要編輯的帳戶。';
	@override String get storedOnAccount => '這些設定儲存在伺服器帳戶中，使用該帳戶的所有 Luroka 使用者設定檔和應用程式都會共用，包括其他裝置上的應用程式。';
	@override String get noAccounts => '沒有可設定的帳戶';
	@override String get noAccountsHint => '登入 Plex，或連線至 Jellyfin 或 Emby 伺服器，儲存在該帳戶上的偏好設定便會顯示在此處。';
	@override String get unavailable => '無法連線至此帳戶';
	@override String get loadFailed => '無法載入這些偏好設定';
	@override String get noPreference => '無偏好';
	@override String get notSet => '未設定';
	@override late final _Translations$accountPreferences$groups$zh_Hant groups = _Translations$accountPreferences$groups$zh_Hant._(_root);
	@override String get preferredAudioLanguage => '偏好音訊語言';
	@override String get autoSelectAudio => '依語言選擇音訊';
	@override String get autoSelectAudioDescription => '關閉時會使用檔案標記為預設的音訊軌。';
	@override String get preferredSubtitleLanguage => '偏好字幕語言';
	@override String get subtitleMode => '自動開啟字幕';
	@override late final _Translations$accountPreferences$subtitleModes$zh_Hant subtitleModes = _Translations$accountPreferences$subtitleModes$zh_Hant._(_root);
	@override String get subtitleAccessibility => 'SDH 字幕';
	@override late final _Translations$accountPreferences$subtitleAccessibilityOptions$zh_Hant subtitleAccessibilityOptions = _Translations$accountPreferences$subtitleAccessibilityOptions$zh_Hant._(_root);
	@override String get forcedSubtitles => '強制字幕';
	@override late final _Translations$accountPreferences$forcedSubtitleOptions$zh_Hant forcedSubtitleOptions = _Translations$accountPreferences$forcedSubtitleOptions$zh_Hant._(_root);
	@override String get displayMissingEpisodes => '顯示缺少的單集';
	@override String get displayMissingEpisodesDescription => '列出伺服器已知但沒有檔案的單集。';
	@override String get hidePlayedInLatest => '在「最新」中隱藏已觀看項目';
	@override String get hidePlayedInLatestDescription => '將您已觀看的項目從伺服器的「最新」列中移除。';
	@override String get displayCollectionsView => '顯示收藏集檢視';
	@override String get displayCollectionsViewDescription => '在您的媒體庫旁提供伺服器的收藏集檢視。';
	@override String get rewatchingInNextUp => '在「接下來播放」中保留重看的影集';
	@override String get rewatchingInNextUpDescription => '看完一部影集後再次開始觀看時，「接下來播放」會追蹤重看的進度，而不是將該影集移除。';
	@override String get watchedIndicator => '已觀看指示';
	@override late final _Translations$accountPreferences$watchedIndicatorOptions$zh_Hant watchedIndicatorOptions = _Translations$accountPreferences$watchedIndicatorOptions$zh_Hant._(_root);
	@override String get mediaReviewsVisibility => '評分與評論';
	@override late final _Translations$accountPreferences$mediaReviewsOptions$zh_Hant mediaReviewsOptions = _Translations$accountPreferences$mediaReviewsOptions$zh_Hant._(_root);
}

// Path: discover
class _Translations$discover$zh_Hant extends Translations$discover$zh {
	_Translations$discover$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '發現';
	@override String get noContentAvailable => '沒有可用內容';
	@override String get addMediaToLibraries => '請向您的媒體庫新增一些媒體內容';
	@override String get continueWatching => '繼續觀看';
	@override String continueWatchingIn({required Object library}) => '繼續在 ${library} 觀看';
	@override String get nextUp => '接下來播放';
	@override String nextUpIn({required Object library}) => '接下來在 ${library} 播放';
	@override String get recentlyAdded => '最近新增';
	@override String recentlyAddedIn({required Object library}) => '最近新增至 ${library}';
	@override String latestAlbumsIn({required Object library}) => '${library} 中的最新專輯';
	@override String recentlyPlayedIn({required Object library}) => '最近在 ${library} 播放';
	@override String mostPlayedIn({required Object library}) => '在 ${library} 最常播放';
	@override String playEpisode({required Object season, required Object episode}) => '第 ${season} 季 第 ${episode} 集';
	@override String get overview => '概述';
	@override String get cast => '演員陣容';
	@override String get extras => '預告片與花絮';
	@override String get studio => '製作商';
	@override String get rating => '分級';
	@override String get director => '導演';
	@override String get directors => '導演';
	@override String get movie => '電影';
	@override String get tvShow => '影集';
	@override String minutesLeft({required Object minutes}) => '剩餘 ${minutes} 分鐘';
	@override String get moreLikeThis => '更多類似內容';
	@override String titleCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '${n} 標題',
		other: '${n} 部作品',
	);
	@override late final _Translations$discover$person$zh_Hant person = _Translations$discover$person$zh_Hant._(_root);
}

// Path: errors
class _Translations$errors$zh_Hant extends Translations$errors$zh {
	_Translations$errors$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String searchFailed({required Object error}) => '搜尋失敗：${error}';
	@override String get searchUnavailable => '搜尋無法連線至任何媒體伺服器。';
	@override String connectionTimeout({required Object context}) => '載入 ${context} 時連線逾時';
	@override String get connectionFailed => '無法連線至媒體伺服器';
	@override String unableToLoad({required Object context}) => '無法載入 ${context}。請重試。';
	@override String get noClientAvailable => '沒有可用用戶端';
	@override String get pleaseEnterToken => '請輸入 Token';
	@override String get invalidToken => 'Token 無效';
	@override String failedToVerifyToken({required Object error}) => '無法驗證 Token：${error}';
	@override String failedToSwitchProfile({required Object displayName}) => '無法切換至 ${displayName}';
	@override String failedToDeleteProfile({required Object displayName}) => '無法刪除 ${displayName}';
	@override String get failedToRate => '無法更新評分';
	@override String get reasonTimedOut => '連線逾時';
	@override String get reasonUnreachable => '無法連線至媒體伺服器';
	@override String get reasonRefused => '媒體伺服器拒絕了此要求';
	@override String get reasonNotFound => '該項目已不在媒體伺服器上';
	@override String get reasonServerError => '媒體伺服器回報錯誤';
	@override String get reasonCancelled => '要求已取消';
	@override String get reasonUnexpected => '發生未預期的錯誤';
}

// Path: libraries
class _Translations$libraries$zh_Hant extends Translations$libraries$zh {
	_Translations$libraries$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get tvLayoutTitle => '電視媒體庫選擇介面';
	@override String get tvQuickMenu => '快速選單';
	@override String get tvCinemaShelf => '電影院展示列';
	@override String get tvPosterGallery => '海報牆';
	@override String get tvOpenLibrary => '開啟媒體庫';
	@override String tvLibraryPosition({required Object index, required Object total}) => '第 ${index} 個，共 ${total} 個';
	@override String get title => '媒體庫';
	@override String get fallbackTitle => '媒體庫';
	@override String get scanLibraryFiles => '掃描媒體庫檔案';
	@override String get scanLibrary => '掃描媒體庫';
	@override String get analyze => '分析';
	@override String get analyzeLibrary => '分析媒體庫';
	@override String get refreshMetadata => '重新整理中繼資料';
	@override String get emptyTrash => '清空垃圾桶';
	@override String emptyingTrash({required Object title}) => '正在清空「${title}」的垃圾桶…';
	@override String trashEmptied({required Object title}) => '已清空「${title}」的垃圾桶';
	@override String failedToEmptyTrash({required Object error}) => '無法清空垃圾桶：${error}';
	@override String analyzing({required Object title}) => '正在分析「${title}」…';
	@override String analysisStarted({required Object title}) => '已開始分析「${title}」';
	@override String failedToAnalyze({required Object error}) => '無法分析媒體庫：${error}';
	@override String get noLibrariesFound => '找不到媒體庫';
	@override String get allLibrariesHidden => '所有媒體庫都已隱藏';
	@override String hiddenLibrariesCount({required Object count}) => '已隱藏的媒體庫（${count}）';
	@override String get thisLibraryIsEmpty => '此媒體庫為空';
	@override String get noItemsMatchFilters => '沒有符合目前篩選條件的項目';
	@override String get resetFilters => '重設篩選條件';
	@override String get all => '全部';
	@override String get clearAll => '全部清除';
	@override String scanLibraryConfirm({required Object title}) => '確定要掃描「${title}」嗎？';
	@override String analyzeLibraryConfirm({required Object title}) => '確定要分析「${title}」嗎？';
	@override String refreshMetadataConfirm({required Object title}) => '確定要重新整理「${title}」的中繼資料嗎？';
	@override String emptyTrashConfirm({required Object title}) => '確定要清空「${title}」的垃圾桶嗎？';
	@override String get manageLibraries => '管理媒體庫';
	@override String get sort => '排序';
	@override String get sortBy => '排序依據';
	@override String get filters => '篩選器';
	@override String get confirmActionMessage => '確定要執行此操作嗎？';
	@override String get showLibrary => '顯示媒體庫';
	@override String get hideLibrary => '隱藏媒體庫';
	@override String get libraryOptions => '媒體庫選項';
	@override String get content => '媒體庫內容';
	@override String get selectLibrary => '選擇媒體庫';
	@override String filtersWithCount({required Object count}) => '篩選器（${count}）';
	@override String get noRecommendations => '目前沒有推薦';
	@override String get noCollections => '此媒體庫中沒有收藏集';
	@override String get noFoldersFound => '找不到資料夾';
	@override String get folders => '資料夾';
	@override late final _Translations$libraries$tabs$zh_Hant tabs = _Translations$libraries$tabs$zh_Hant._(_root);
	@override late final _Translations$libraries$groupings$zh_Hant groupings = _Translations$libraries$groupings$zh_Hant._(_root);
	@override late final _Translations$libraries$filterCategories$zh_Hant filterCategories = _Translations$libraries$filterCategories$zh_Hant._(_root);
	@override late final _Translations$libraries$sortLabels$zh_Hant sortLabels = _Translations$libraries$sortLabels$zh_Hant._(_root);
	@override late final _Translations$libraries$advancedFilters$zh_Hant advancedFilters = _Translations$libraries$advancedFilters$zh_Hant._(_root);
}

// Path: about
class _Translations$about$zh_Hant extends Translations$about$zh {
	_Translations$about$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '關於';
	@override String get openSourceLicenses => '開源授權條款';
	@override String versionLabel({required Object version}) => '版本 ${version}';
	@override String get appDescription => '一款精美的 Plex、Jellyfin 與 Emby Flutter 用戶端';
	@override String get customSource => '原始碼';
	@override String get basedOnLuroka => '基於 Plezy 程式碼庫構建';
	@override String get viewLicensesDescription => '查看第三方套件的授權條款';
	@override String get appSection => '應用程式';
	@override String get communitySection => '社群';
	@override String get creditsSection => '製作人員';
	@override String get legalSection => '合法的';
	@override String versionMeta({required Object version, required Object build, required Object platform}) => 'v${version} (${build}) · ${platform}';
	@override String versionMetaNoBuild({required Object version, required Object platform}) => 'v${version} · ${platform}';
	@override String get versionUnavailable => '版本不可用';
	@override String get versionDetails => '版本詳情';
	@override String versionDetailsTitle({required Object version, required Object build}) => 'Luroka ${version} (${build})';
	@override String platformLine({required Object platform}) => '平台：${platform}';
	@override String deviceLine({required Object model}) => '設備：${model}';
	@override String packageLine({required Object package}) => '封裝：${package}';
	@override String localeLine({required Object locale}) => '語言：${locale}';
	@override String get copyDetails => '複製詳細信息';
	@override String get detailsCopied => '已複製應用程式詳細信息';
	@override String get detailsCopyFailed => '無法複製應用程式詳細信息';
	@override String get checkForUpdatesDescription => '檢查 GitHub 是否有更新版本';
	@override String get checkingForUpdates => '正在檢查更新...';
	@override String get whatsNew => '什麼是新的';
	@override String get releaseNotesUnavailable => '沒有可用的發行說明。';
	@override String get sourceCodeDescription => 'GitHub 上的 Luroka';
	@override String get reportIssue => '報告問題';
	@override String get reportIssueDescription => '告訴我們出了什麼問題';
	@override String get documentation => '文件';
	@override String get documentationDescription => '設定、功能和建置說明';
	@override String get upstreamProjectDescription => 'edde746 和貢獻者的開源項目';
	@override String get upstreamWebsite => '上游網站';
	@override String get attribution => '數據和歸因';
	@override String get attributionDescription => '元資料、評級和商標';
	@override String get attributionBody => '本產品使用 TMDB API，但未經 TMDB 認可或認證。流行度清單、元資料和 IMDb 評級由 Cinemeta 提供。樂譜保留其來源標籤。';
	@override String get trademarkNotices => 'Plex、Jellyfin、Emby、Trakt、Simkl、MyAnimeList、AniList、MyAnimeList、AniList、ZQA%、ZQZQ、ZQA%。 Luroka 不隸屬於他們，也不受他們認可。';
	@override String get privacyPolicy => '隱私權政策';
	@override String get privacyPolicyDescription => '如何處理您的數據';
	@override String get gplLicense => 'GNU GPL-3.0 許可證';
	@override String get gplLicenseDescription => 'Luroka是免費軟體';
	@override String get linkOpenFailed => '無法打開此鏈接';
	@override String get opensInBrowser => '在瀏覽器中開啟';
	@override String get footer => 'Luroka 是 GPL-3.0 下的自由軟體。';
	@override String copyright({required Object year}) => '© ${year} Luroka 貢獻者';
}

// Path: serverSelection
class _Translations$serverSelection$zh_Hant extends Translations$serverSelection$zh {
	_Translations$serverSelection$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String noServersFoundForAccount({required Object username, required Object email}) => '找不到 ${username}（${email}） 的伺服器';
	@override String failedToLoadServers({required Object error}) => '無法載入伺服器：${error}';
	@override String get noValidServers => '此帳號中找不到可用的伺服器';
}

// Path: hubDetail
class _Translations$hubDetail$zh_Hant extends Translations$hubDetail$zh {
	_Translations$hubDetail$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '標題';
	@override String get releaseYear => '發行年份';
	@override String get dateAdded => '新增日期';
	@override String get rating => '評分';
	@override String get noItemsFound => '找不到項目';
}

// Path: logs
class _Translations$logs$zh_Hant extends Translations$logs$zh {
	_Translations$logs$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get previousSession => '上次工作階段';
	@override String get currentSession => '目前工作階段';
	@override String get clearLogs => '清除日誌';
	@override String get copyLogs => '複製日誌';
	@override String get uploadLogs => '上傳日誌';
}

// Path: startup
class _Translations$startup$zh_Hant extends Translations$startup$zh {
	_Translations$startup$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get failedTitle => 'Luroka 無法啟動';
	@override String get failedBody => '啟動期間發生問題。下方詳細資料可識別失敗的原因。';
	@override String get failedBodyRepairable => 'Luroka 儲存的設定檔已損壞，必須先重建才能啟動。重試無法解決問題 — 請選擇「修復儲存空間」。';
	@override String get phaseLabel => '步驟';
	@override String get showDetails => '顯示詳細資料';
	@override String get hideDetails => '隱藏詳細資料';
	@override String get copyDetails => '複製詳細資料';
	@override String get detailsCopied => '詳細資料已複製到剪貼簿';
	@override String get uploadDetails => '上傳詳細資料';
	@override String get repairStorage => '修復儲存空間';
	@override String get repairTitle => '修復已儲存的資料？';
	@override String get repairBodyCommon => 'Luroka 的設定檔已損壞且無法讀取。修復會將所有設定重設為預設值。';
	@override String get repairBodyOneCredential => '有一筆已儲存的登入資訊損壞且無法讀取。修復僅會移除該筆資訊，其他設定將保持不變。';
	@override String get repairBodySignInsKept => '您的伺服器與使用者設定檔應可保持登入狀態。';
	@override String get repairBodySignInsLost => '保護已儲存登入資訊的金鑰無法從此檔案中復原，因此您必須重新登入每個伺服器與使用者設定檔。您媒體伺服器上的內容不受影響。';
	@override String get repairBodySessionsUncertain => '追蹤服務（MAL、AniList、Simkl、Trakt）與 Seerr 分別儲存，可能保留也可能遺失。Luroka 會明確告知保留了哪些項目。';
	@override String get repairConfirm => '修復';
	@override String get repairSucceeded => '儲存空間已修復';
	@override String get repairNeedsRestart => '儲存空間已修復 — 需要重新啟動';
	@override String get restartRequiredBody => '您的資料已修復，但 Luroka 必須重新啟動才能使用。請關閉 Luroka 後重新開啟。';
	@override String get quitLuroka => '退出 Luroka';
	@override String get repairFailed => '修復失敗';
	@override String get repairKeptSignIns => '您的伺服器與使用者設定檔仍保持登入狀態。';
	@override String get repairLostSignIns => '保護已儲存登入資訊的金鑰無法復原。您必須重新登入每個伺服器與使用者設定檔。';
	@override String get repairLostSessions => '至少一個追蹤服務或 Seerr 連線已遺失，必須重新連線。';
	@override String get backupTitle => '已保留損壞檔案的副本';
	@override String get backupWarning => '其中包含您的登入憑證。請勿上傳或分享。';
	@override String get deleteBackup => '刪除副本';
	@override String get backupDeleted => '副本已刪除。';
	@override String get previousFailureTitle => 'Luroka 上次啟動失敗';
}

// Path: licenses
class _Translations$licenses$zh_Hant extends Translations$licenses$zh {
	_Translations$licenses$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get relatedPackages => '相關套件';
	@override String get license => '授權';
	@override String licenseNumber({required Object number}) => '授權條款 ${number}';
	@override String licensesCount({required Object count}) => '${count} 個授權條款';
	@override String get searchHint => '搜尋包';
	@override String noResults({required Object query}) => '沒有包裝匹配“${query}”';
	@override String get clearSearch => '清除搜尋';
}

// Path: navigation
class _Translations$navigation$zh_Hant extends Translations$navigation$zh {
	_Translations$navigation$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get libraries => '媒體庫';
	@override String get downloads => '下載';
	@override String get liveTv => '直播電視';
	@override String get explore => '探索';
}

// Path: explore
class _Translations$explore$zh_Hant extends Translations$explore$zh {
	_Translations$explore$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '探索';
	@override String get selectSource => '選擇來源';
	@override late final _Translations$explore$rows$zh_Hant rows = _Translations$explore$rows$zh_Hant._(_root);
	@override late final _Translations$explore$status$zh_Hant status = _Translations$explore$status$zh_Hant._(_root);
	@override String episodeCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '${n} 劇集',
		other: '${n} 集',
	);
	@override String get cast => '演員陣容';
	@override String get characters => '角色';
	@override String get addToWatchlist => '新增至待看清單';
	@override String get removeFromWatchlist => '從待看清單移除';
	@override String get addedToWatchlist => '已加入待看清單';
	@override String get removedFromWatchlist => '已從待看清單移除';
	@override String get watchlistUpdateFailed => '無法更新待看清單';
	@override String get watchlistNoMatch => '無法將此項目與待看清單配對';
	@override String get notInLibrary => '不在您的媒體庫中';
	@override String get inTheseLibraries => '在這些媒體庫中';
	@override String get checkingLibrary => '正在檢查您的媒體庫…';
	@override String libraryCheckFailed({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '無法檢查 ${n} 伺服器',
		other: '無法檢查 ${n} 台伺服器',
	);
	@override String get emptyTitle => '這裡還沒有任何內容';
	@override String emptyMessage({required Object source}) => '當 ${source} 有內容時，相關資訊將顯示在此處。';
	@override String searchHint({required Object source}) => '搜尋 ${source}';
	@override String searchEmpty({required Object query}) => '沒有「${query}」的結果';
	@override String searchPrompt({required Object source}) => '在 ${source} 搜尋電影與影集。';
	@override String get searchFailed => '搜尋失敗。請檢查網路連線後重試。';
	@override late final _Translations$explore$badge$zh_Hant badge = _Translations$explore$badge$zh_Hant._(_root);
	@override late final _Translations$explore$stats$zh_Hant stats = _Translations$explore$stats$zh_Hant._(_root);
	@override late final _Translations$explore$season$zh_Hant season = _Translations$explore$season$zh_Hant._(_root);
	@override late final _Translations$explore$format$zh_Hant format = _Translations$explore$format$zh_Hant._(_root);
	@override late final _Translations$explore$sourceMaterial$zh_Hant sourceMaterial = _Translations$explore$sourceMaterial$zh_Hant._(_root);
	@override late final _Translations$explore$creditRole$zh_Hant creditRole = _Translations$explore$creditRole$zh_Hant._(_root);
	@override late final _Translations$explore$relation$zh_Hant relation = _Translations$explore$relation$zh_Hant._(_root);
	@override String broadcast({required Object day, required Object time}) => '${day} ${time} 播出';
	@override String broadcastWithZone({required Object day, required Object time, required Object timezone}) => '${day} ${time} ${timezone} 播出';
	@override late final _Translations$explore$detail$zh_Hant detail = _Translations$explore$detail$zh_Hant._(_root);
	@override String totalResults({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '${n} 結果',
		other: '${n} 筆結果',
	);
}

// Path: liveTv
class _Translations$liveTv$zh_Hant extends Translations$liveTv$zh {
	_Translations$liveTv$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '直播電視';
	@override String get guide => '節目表指南';
	@override String get noChannels => '沒有可用的頻道';
	@override String get noDvr => '沒有伺服器設定 DVR 錄影機';
	@override String get serverUnavailable => '直播電視伺服器無法使用。';
	@override String get serverNotConnected => '直播電視伺服器未連線。';
	@override String get noPrograms => '沒有可用的節目資料';
	@override String get liveStreamFailed => '即時串流失敗';
	@override String get unknownProgram => '未知節目';
	@override String get unknownHub => '未知';
	@override String get unknownError => '未知錯誤';
	@override String channelNumber({required Object number}) => '頻道 ${number}';
	@override String get unknownChannel => '未知頻道';
	@override String get live => '直播';
	@override String get reloadGuide => '重新載入節目表指南';
	@override String get searchGuide => '搜尋節目表';
	@override String get searchHint => '搜尋頻道和節目';
	@override String searchNoResults({required Object query}) => '沒有符合「${query}」的結果';
	@override String get channelsSection => '頻道';
	@override String get programsSection => '節目';
	@override String get now => '現在';
	@override String get today => '今天';
	@override String get tomorrow => '明天';
	@override String get midnight => '午夜';
	@override String get overnight => '凌晨';
	@override String get morning => '上午';
	@override String get daytime => '白天';
	@override String get evening => '晚上';
	@override String get lateNight => '深夜';
	@override String get whatsOn => '正在播出';
	@override String get watchChannel => '觀看頻道';
	@override String get favorites => '最愛';
	@override String get reorderFavorites => '重新排序最愛頻道';
	@override String get noFavoriteChannels => '沒有最愛頻道';
	@override String get noFavoriteChannelsHint => '顯示所有頻道，然後長按頻道即可將其加入最愛。';
	@override String get showAllChannels => '顯示所有頻道';
	@override String get favoritesLoadFailed => '無法載入最愛頻道。請檢查網路連線後重試。';
	@override String get favoritesUpdateFailed => '無法更新最愛頻道。請檢查網路連線後重試。';
	@override String get joinSession => '加入進行中的「一起看」';
	@override String watchFromStart({required Object minutes}) => '從頭觀看（自 ${minutes} 分鐘前開始）';
	@override String get watchLive => '觀看直播';
	@override String get goToLive => '跳至直播點';
	@override String get record => '錄製';
	@override String get recordEpisode => '錄製單集';
	@override String get recordSeries => '錄製整部影集';
	@override String get recordOptions => '錄製選項';
	@override String get saveTo => '儲存至';
	@override String get recordings => '已錄製內容';
	@override String get scheduledRecordings => '已排程錄製';
	@override String get recordingRules => '錄製規則';
	@override String get noScheduledRecordings => '沒有排程的錄製任務';
	@override String get manageRecording => '管理錄製';
	@override String get cancelRecording => '取消錄製';
	@override String get cancelRecordingTitle => '取消此次錄製？';
	@override String cancelRecordingMessage({required Object title}) => '將不再錄製 ${title}。';
	@override String get deleteRule => '刪除規則';
	@override String get deleteRuleTitle => '刪除錄製規則？';
	@override String deleteRuleMessage({required Object title}) => '將不再錄製 ${title} 的後續單集。';
	@override String get recordingScheduled => '錄製已排程';
	@override String get alreadyScheduled => '此節目已安排排程錄製';
	@override String get dvrAdminRequired => 'DVR 設定需要管理員帳戶';
	@override String get recordingFailed => '無法安排錄製任務';
	@override String get recordingTargetMissing => '無法確定錄製媒體庫';
	@override String get recordNotAvailable => '此節目無法錄製';
	@override String get recordingCancelled => '錄製已取消';
	@override String get recordingRuleDeleted => '錄製規則已刪除';
	@override String get processRecordingRules => '重新評估規則';
	@override String get recordingInProgress => '正在錄製';
	@override String recordingsCount({required Object count}) => '已排程 ${count} 個';
	@override String get editRule => '編輯規則';
	@override String get editRuleAction => '編輯';
	@override String get recordingRuleUpdated => '錄製規則已更新';
	@override String get guideReloadRequested => '已要求更新節目表指南';
	@override String get guideReloadFailed => '無法重新載入節目表指南';
	@override String get rulesProcessRequested => '已要求重新評估規則';
	@override String get rulesProcessFailed => '無法重新評估錄影規則';
	@override String get recordShow => '錄製節目';
	@override late final _Translations$liveTv$recordSettings$zh_Hant recordSettings = _Translations$liveTv$recordSettings$zh_Hant._(_root);
	@override String startingInMinutes({required Object minutes}) => '${minutes} 分鐘後開始';
	@override String dayAtTime({required Object day, required Object time}) => '${day} ${time}';
	@override String invalidPlaybackData({required Object product}) => '${product} 傳回了無效的直播電視播放資料';
	@override String get failedToStartChannel => '無法啟動直播頻道';
	@override String get failedToBuildStreamUrl => '無法建立串流 URL';
	@override String playbackStartFailed({required Object reason}) => '無法開始播放此頻道：${reason}';
	@override String channelSwitchFailed({required Object reason}) => '無法切換頻道：${reason}';
}

// Path: collections
class _Translations$collections$zh_Hant extends Translations$collections$zh {
	_Translations$collections$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '收藏集';
	@override String get collection => '收藏集';
	@override String get empty => '收藏集為空';
	@override String get deleteCollection => '刪除收藏集';
	@override String deleteConfirm({required Object title}) => '確定要刪除「${title}」嗎？此操作無法復原。';
	@override String get deleted => '已刪除收藏集';
	@override String get deleteFailed => '刪除收藏集失敗';
	@override String deleteFailedWithError({required Object error}) => '刪除收藏集失敗：${error}';
	@override String get selectCollection => '選擇收藏集';
	@override String get collectionName => '收藏集名稱';
	@override String get enterCollectionName => '輸入收藏集名稱';
	@override String get addedToCollection => '已新增至收藏集';
	@override String get errorAddingToCollection => '新增至收藏集失敗';
	@override String get created => '已建立收藏集';
	@override String get removeFromCollection => '從收藏集移除';
	@override String removeFromCollectionConfirm({required Object title}) => '將「${title}」從此收藏集移除？';
	@override String get removedFromCollection => '已從收藏集移除';
	@override String get removeFromCollectionFailed => '從收藏集移除失敗';
	@override String removeFromCollectionError({required Object error}) => '從收藏集移除時發生錯誤：${error}';
	@override String get searchCollections => '搜尋收藏集…';
}

// Path: playlists
class _Translations$playlists$zh_Hant extends Translations$playlists$zh {
	_Translations$playlists$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '播放清單';
	@override String get playlist => '播放清單';
	@override String get noPlaylists => '找不到播放清單';
	@override String get create => '建立播放清單';
	@override String get playlistName => '播放清單名稱';
	@override String get enterPlaylistName => '輸入播放清單名稱';
	@override String get delete => '刪除播放清單';
	@override String get removeItem => '從播放清單中移除';
	@override String get smartPlaylist => '智慧播放清單';
	@override String itemCount({required Object count}) => '${count} 個項目';
	@override String get oneItem => '1 個項目';
	@override String get emptyPlaylist => '此播放清單為空';
	@override String get deleteConfirm => '刪除播放清單？';
	@override String deleteMessage({required Object name}) => '確定要刪除「${name}」嗎？';
	@override String get created => '播放清單已建立';
	@override String get deleted => '播放清單已刪除';
	@override String get itemAdded => '已新增至播放清單';
	@override String get itemRemoved => '已從播放清單移除';
	@override String get selectPlaylist => '選擇播放清單';
	@override String get searchPlaylists => '搜尋播放清單…';
	@override String get errorCreating => '建立播放清單失敗';
	@override String get errorDeleting => '刪除播放清單失敗';
	@override String get errorLoading => '載入播放清單失敗';
	@override String get errorAdding => '新增至播放清單失敗';
	@override String get errorReordering => '重新排序播放清單項目失敗';
	@override String get errorRemoving => '從播放清單移除失敗';
}

// Path: music
class _Translations$music$zh_Hant extends Translations$music$zh {
	_Translations$music$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get classicView => '經典';
	@override String get vinylView => '黑膠唱片';
	@override String get goToAlbum => '前往專輯';
	@override String get goToArtist => '前往演出者';
	@override String get instantMix => '即時混音';
	@override String get playNext => '下一首播放';
	@override String get addToQueue => '新增至佇列';
	@override String discNumber({required Object n}) => 'CD ${n}';
	@override String trackCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '${n}軌道',
		other: '${n} 首',
	);
	@override String get nowPlaying => '正在播放';
	@override String playingFrom({required Object title}) => '來自 ${title}';
	@override String get queue => '播放佇列';
	@override String get clearQueue => '清空佇列';
	@override String get lyrics => '歌詞';
	@override String get noLyrics => '目前沒有歌詞';
	@override String get sleepTimer => '睡眠計時器';
	@override String get sleepTimerEndOfTrack => '曲目結束時';
	@override String sleepTimerMinutes({required Object n}) => '${n} 分鐘';
	@override String get stopPlayback => '停止播放';
	@override String get previousTrack => '上一首';
	@override String get nextTrack => '下一首';
	@override String get repeat => '重複播放';
	@override String get repeatAll => '全部重複播放';
	@override String get repeatOne => '單曲重複播放';
	@override String get instantMixNoServer => '沒有可用於即時混音的伺服器';
	@override String get instantMixFailed => '無法載入即時混音';
	@override String get instantMixEmpty => '即時混音沒有產生任何曲目';
	@override String noAudioUrl({required Object track}) => '${track} 沒有可用的音訊 URL';
	@override late final _Translations$music$discography$zh_Hant discography = _Translations$music$discography$zh_Hant._(_root);
}

// Path: watchTogether
class _Translations$watchTogether$zh_Hant extends Translations$watchTogether$zh {
	_Translations$watchTogether$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '一起看';
	@override String get description => '與親友同步觀看內容';
	@override String get createRoom => '創建房間';
	@override String get creatingRoom => '正在創建房間...';
	@override String get joinRoom => '加入房間';
	@override String get joiningRoom => '正在加入房間...';
	@override String get connecting => '正在連接...';
	@override String get relayPublic => '房間使用公共 Open Watch Party 中繼。';
	@override String relayCustom({required Object url}) => '房間使用您的中繼 ${url}。';
	@override String get recentRooms => '最近的房間';
	@override String get roomActions => '房間動作';
	@override String get renameRoom => '重新命名房間';
	@override String get removeRoom => '移除';
	@override String get enterRoomCode => '輸入主機發送的 6 個字元的代碼。';
	@override String get roomCode => '房間代碼';
	@override String get paste => '貼上';
	@override String get noCodeInClipboard => '剪貼簿不包含房間代碼';
	@override String get copyCode => '複製程式碼';
	@override String get codeCopied => '房間代碼已複製';
	@override String get shareInvite => '分享邀請';
	@override String get qrShare => '分享二維碼';
	@override String get qrHint => '使用Luroka應用程式掃描即可加入該房間。';
	@override String get phasePlaying => '演奏';
	@override String get phasePaused => '已暫停';
	@override String get phaseWaiting => '等待大家';
	@override String get inviteCopied => '邀請已複製。將其貼到訊息中。';
	@override String inviteMessage({required Object code}) => '加入我在 Luroka 中的 Watch Together 房間：luroka://watch?code=${code} — 或開啟 Watch Together 並輸入 ${code}。';
	@override String get openSessionControls => '開啟「一起看」工作階段控制面板';
	@override String get reconnecting => '正在重新連接...';
	@override String get reconnectingDescription => '連接斷開了。您會自動重新加入房間。';
	@override String get connected => '已連接';
	@override String get disconnected => '已斷開連接';
	@override String get youAreHost => '您是主持人';
	@override String hostedBy({required Object name}) => '主持人：${name}';
	@override String get hostControlsPlayback => '主持人控制播放';
	@override String get anyoneCanControl => '任何人都能控制播放';
	@override String get roomLocked => '房間鎖著';
	@override String get nowPlaying => '正在播放';
	@override String get nothingPlaying => '沒什麼玩的';
	@override String get nothingPlayingHost => '播放任何庫中的內容並與房間分享。';
	@override String get nothingPlayingGuest => '當主持人播放某些內容時，它會在此處打開。';
	@override String get notShareable => '該視頻沒有目錄匹配，因此只有有權訪問同一伺服器的人才能播放。';
	@override String get searching => '在您的圖書館中尋找此影片...';
	@override String get yourCopy => '你的副本';
	@override String get sharingYourCopy => '您正在分享您的副本';
	@override String playingOtherLength({required Object difference}) => '播放您的副本，${difference}';
	@override String get mismatchTitle => '您的副本長度不同';
	@override String mismatchDescription({required Object difference}) => '您最接近的副本是 ${difference} 而不是房間的影片。它可能是另一個剪輯或版本。';
	@override String get playAnyway => '無論如何都可以玩';
	@override String get chooseAnotherCopy => '選擇另一個副本';
	@override String get dontPlay => '不要玩';
	@override String get unavailableTitle => '你沒有這個視頻';
	@override String get unavailableDescription => 'Luroka 在您的庫中找不到它。自己選擇一份或重新搜尋。';
	@override String get chooseCopy => '選擇副本';
	@override String get searchAgain => '再次搜尋';
	@override String get noCandidates => '在您的圖書館中找不到任何副本。';
	@override String get choiceFailed => '無法在房間內播放此副本';
	@override String lengthLonger({required Object duration}) => '${duration}更長';
	@override String lengthShorter({required Object duration}) => '${duration} 較短';
	@override String get lengthSame => '長度相同';
	@override String get lengthUnknown => '長度未知';
	@override String get joinCurrentPlayback => '加入目前播放點';
	@override String get joinCurrentPlaybackDescription => '同步至主持人目前的觀看進度';
	@override String get stopMedia => '為所有人停止視頻';
	@override String get syncOffset => '同步偏移';
	@override String get syncOffsetDescription => '如果影片在房間前方或後方運行，請移動影片。';
	@override String offsetHint({required Object difference}) => '你的副本比房間的影片是${difference}。';
	@override String applyDifference({required Object offset}) => '使用${offset}';
	@override String get offsetMinusSecond => '-1秒';
	@override String get offsetMinusTenth => '-100毫秒';
	@override String get offsetPlusTenth => '+100 毫秒';
	@override String get offsetPlusSecond => '+1秒';
	@override String get participants => '參與者';
	@override String participantCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '${n} 參與者',
		other: '${n} 參與者',
	);
	@override String get hostBadge => '主持人';
	@override String nameYou({required Object name}) => '${name}（你）';
	@override String get playerIdle => '閒置的';
	@override String get playerLoading => '載入中';
	@override String get playerReady => '準備好';
	@override String get playerBuffering => '緩衝';
	@override String get matchSearching => '搜尋中';
	@override String get matchMatched => '有影片嗎';
	@override String get matchMismatched => '長度不同';
	@override String get matchUnavailable => '沒有視頻';
	@override String participantOffset({required Object offset}) => '偏移量 ${offset}';
	@override String get makeHost => '設為主持人';
	@override String get makeHostQuestion => '移交主持人？';
	@override String makeHostConfirm({required Object name}) => '${name} 將控制播放並主導所有人的工作階段。';
	@override String get transfer => '移交';
	@override String get removeParticipant => '從房間移除';
	@override String removeParticipantQuestion({required Object name}) => '刪除${name}？';
	@override String removeParticipantConfirm({required Object name}) => '${name} 離開房間。除非您鎖定房間，否則他們可以使用代碼再次加入。';
	@override String get remove => '消除';
	@override String get roomSettings => '房間設置';
	@override String get letEveryoneControl => '讓每個人控製播放';
	@override String get lockRoom => '鎖室';
	@override String get lockRoomDescription => '沒有新人可以加入';
	@override String get leaveRoom => '留出空間';
	@override String get leaveRoomQuestion => '離開房間嗎？';
	@override String get leaveRoomConfirm => '您可以使用房間代碼再次加入。';
	@override String get leave => '離開';
	@override String get endRoom => '末室';
	@override String get endRoomQuestion => '末室？';
	@override String get endRoomConfirm => '每個人的房間到此結束。';
	@override String get end => '結束';
	@override String get playBlockedTitle => '播放未開始';
	@override String get playBlockedDescription => '按播放開始在房間觀看。';
	@override late final _Translations$watchTogether$notices$zh_Hant notices = _Translations$watchTogether$notices$zh_Hant._(_root);
	@override late final _Translations$watchTogether$ended$zh_Hant ended = _Translations$watchTogether$ended$zh_Hant._(_root);
	@override late final _Translations$watchTogether$errors$zh_Hant errors = _Translations$watchTogether$errors$zh_Hant._(_root);
	@override String untitledEpisode({required Object number}) => '影集 ${number}';
}

// Path: downloads
class _Translations$downloads$zh_Hant extends Translations$downloads$zh {
	_Translations$downloads$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '下載';
	@override String get manage => '管理';
	@override String get tvShows => '影集';
	@override String get movies => '電影';
	@override String get music => '音樂';
	@override String tracksQueued({required Object count}) => '已將 ${count} 首曲目加入下載佇列';
	@override String get noDownloads => '目前沒有下載內容';
	@override String get noDownloadsDescription => '下載的內容將顯示在此處，供您離線觀看';
	@override String get downloadNow => '下載';
	@override String get deleteDownload => '刪除下載內容';
	@override String get retryDownload => '重試下載';
	@override String get downloadQueued => '下載已排隊';
	@override String get downloadResumed => '下載已繼續';
	@override String get serverErrorBitrate => '伺服器錯誤：檔案位元率可能超過遠端位元率限制';
	@override String get storageFull => '為保護剩餘儲存空間，下載已停止。請釋出空間或選擇其他下載位置，然後再試一次。';
	@override String get storageUnavailable => '無法檢查可用儲存空間，因此下載已停止。請檢查下載位置後再試一次。';
	@override String episodesQueued({required Object count}) => '已將 ${count} 集影片加入下載佇列';
	@override String get downloadDeleted => '下載內容已刪除';
	@override String deleteConfirm({required Object title}) => '確定要從此裝置刪除「${title}」嗎？';
	@override String get deleteCollectionDownloads => '刪除下載';
	@override String deleteCollectionDownloadsConfirm({required Object title}) => '從此裝置刪除「${title}」中的所有下載內容嗎？';
	@override String get collectionDownloadsDeleted => '下載已刪除';
	@override String get cancelledDownloadTitle => '已取消的下載';
	@override String get cancelledDownloadMessage => '此下載已取消。您想要如何處理？';
	@override String get allEpisodesAlreadyDownloaded => '所有單集都已下載完成';
	@override String get resumeDownload => '繼續下載';
	@override String get cancelledDownload => '已取消的下載';
	@override String syncingFile({required Object file, required Object status}) => '${file}（正在同步 ${status}）';
	@override String downloadedFileClickToComplete({required Object file}) => '已下載 ${file} — 點選以完成';
	@override String get partialDownloadClickToComplete => '已部分下載 — 點選以完成';
	@override String get deleting => '正在刪除…';
	@override String deletingWithProgress({required Object title, required Object current, required Object total}) => '正在刪除 ${title}…（${current}/${total}）';
	@override String get queuedTooltip => '已排隊';
	@override String queuedFilesTooltip({required Object files}) => '已排隊：${files}';
	@override String get downloadingTooltip => '正在下載…';
	@override String downloadingFilesTooltip({required Object files}) => '正在下載 ${files}';
	@override String get noDownloadsTree => '目前沒有下載內容';
	@override String get pauseAll => '全部暫停';
	@override String get resumeAll => '全部繼續';
	@override String get retryAll => '全部重試';
	@override String get retryFailed => '重試失敗的下載';
	@override String get deleteAll => '全部刪除';
	@override String get selectVersion => '選擇版本';
	@override String get allEpisodes => '所有單集';
	@override String get unwatchedOnly => '僅未觀看';
	@override String nextNUnwatched({required Object count}) => '接下來 ${count} 集未觀看';
	@override String get customAmount => '自訂數量…';
	@override String get includeSpecials => '包含特別篇';
	@override String get howManyEpisodes => '要下載多少集？';
	@override String get invalidEpisodeCount => '請輸入有效的集數。';
	@override String get keepSynced => '保持同步';
	@override String get downloadOnce => '下載一次';
	@override String keepNUnwatched({required Object count}) => '保留 ${count} 個未觀看項目';
	@override String get editSyncRule => '編輯同步規則';
	@override String get removeSyncRule => '刪除同步規則';
	@override String removeSyncRuleConfirm({required Object title}) => '停止同步「${title}」？已下載的單集將會保留。';
	@override String removeListSyncRuleConfirm({required Object title}) => '停止同步「${title}」？';
	@override String get deleteSyncRuleDownloads => '一併刪除相關的下載內容';
	@override String get deleteSyncRuleDownloadsDescription => '供其他同步規則或使用者設定檔使用的下載內容將予以保留。';
	@override String syncRuleCreated({required Object count}) => '同步規則已建立 — 將保留 ${count} 個未觀看單集';
	@override String get syncRuleUpdated => '同步規則已更新';
	@override String get syncRuleRemoved => '同步規則已刪除';
	@override String get syncRuleAndDownloadsRemoved => '同步規則與相關的下載內容已刪除';
	@override String get syncRuleCleanupBusy => '同步規則正在更新中。請稍後再試。';
	@override String get syncRuleCleanupUnavailable => '無法安全地識別相關的下載內容。請重新連線伺服器後再試，或在不刪除下載內容的情況下移除規則。';
	@override String syncedNewEpisodes({required Object title, required Object count}) => '已為 ${title} 同步 ${count} 個新單集';
	@override String get activeSyncRules => '同步規則';
	@override String get noSyncRules => '沒有同步規則';
	@override String get manageSyncRule => '管理同步';
	@override String get editEpisodeCount => '單集數量';
	@override String get editSyncFilter => '同步篩選器';
	@override String get syncAllItems => '同步所有項目';
	@override String get syncUnwatchedItems => '同步未觀看項目';
	@override String syncRuleServerContext({required Object server, required Object status}) => '伺服器：${server} • ${status}';
	@override String get syncRuleAvailable => '可用';
	@override String get syncRuleOffline => '離線';
	@override String get syncRuleSignInRequired => '需要登入';
	@override String get syncRuleAccessDenied => '存取遭拒';
	@override String get syncRuleNotAvailableForProfile => '目前使用者設定檔無法使用';
	@override String get syncRuleUnknownServer => '未知伺服器';
	@override String get syncRuleListCreated => '同步規則已建立';
	@override late final _Translations$downloads$backgroundWarning$zh_Hant backgroundWarning = _Translations$downloads$backgroundWarning$zh_Hant._(_root);
	@override String get options => '下載選項';
	@override late final _Translations$downloads$groupings$zh_Hant groupings = _Translations$downloads$groupings$zh_Hant._(_root);
	@override String get unknownLibrary => '未知媒體庫';
	@override String get unknownShow => '未知節目';
	@override String get unknownSeason => '未知季度';
	@override String get unknownAlbum => '未知專輯';
	@override String completedOfTotal({required Object completed, required Object total}) => '已完成 ${completed}/${total}';
	@override String get errorFileNotFound => '找不到檔案（404）';
	@override String get errorDownloadNotAllowed => '伺服器不允許下載（403）';
	@override String get errorDownloadFailed => '下載失敗';
	@override String errorDownloadFailedWithReason({required Object reason}) => '下載失敗：${reason}';
	@override String errorHttpStatus({required Object status}) => '下載失敗（HTTP ${status}）';
	@override String errorPostProcessing({required Object reason}) => '後續處理失敗：${reason}';
	@override String get reasonFileNotSaved => '無法將檔案儲存到此裝置';
	@override String get reasonCannotResume => '無法繼續未完成的下載';
	@override String get reasonDeviceStorageFull => '此裝置的儲存空間已滿';
	@override String get notificationDownloading => '正在下載…';
	@override String get notificationComplete => '下載完成';
	@override String get notificationPaused => '下載已暫停';
}

// Path: shaders
class _Translations$shaders$zh_Hant extends Translations$shaders$zh {
	_Translations$shaders$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '著色器';
	@override String get noShaderDescription => '無影片增強效果';
	@override String get nvscalerDescription => 'NVIDIA 圖像縮放技術，使影片邊緣更清晰';
	@override String get artcnnVariantNeutral => '中性';
	@override String get artcnnVariantDenoise => '降噪';
	@override String get artcnnVariantDenoiseSharpen => '降噪 + 銳化';
	@override String get qualityFast => '快速';
	@override String get qualityHQ => '高品質';
	@override String get mode => '模式';
	@override String get importShader => '匯入著色器';
	@override String get customShaderDescription => '自訂 GLSL 著色器檔案';
	@override String get shaderImported => '著色器已匯入';
	@override String get shaderImportFailed => '匯入著色器失敗';
	@override String get deleteShader => '刪除著色器';
	@override String deleteShaderConfirm({required Object name}) => '刪除「${name}」？';
}

// Path: companionRemote
class _Translations$companionRemote$zh_Hant extends Translations$companionRemote$zh {
	_Translations$companionRemote$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '隨身遙控器';
	@override String connectedTo({required Object name}) => '已連線至 ${name}';
	@override String get unknownDevice => '未知裝置';
	@override late final _Translations$companionRemote$session$zh_Hant session = _Translations$companionRemote$session$zh_Hant._(_root);
	@override late final _Translations$companionRemote$pairing$zh_Hant pairing = _Translations$companionRemote$pairing$zh_Hant._(_root);
	@override late final _Translations$companionRemote$remote$zh_Hant remote = _Translations$companionRemote$remote$zh_Hant._(_root);
	@override late final _Translations$companionRemote$errors$zh_Hant errors = _Translations$companionRemote$errors$zh_Hant._(_root);
	@override String get closedBeforeAuth => '連線在驗證前已關閉';
}

// Path: videoSettings
class _Translations$videoSettings$zh_Hant extends Translations$videoSettings$zh {
	_Translations$videoSettings$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get playbackSpeed => '播放速度';
	@override String get normalSpeed => '正常速度';
	@override String sleepTimerActive({required Object duration}) => '執行中（${duration}）';
	@override String get zoom => '縮放';
	@override String get sleepTimer => '睡眠計時器';
	@override String get audioSync => '音訊同步調整';
	@override String get resyncPlayback => '重新同步播放';
	@override String get resyncPlaybackDescription => '在目前位置重新整理音訊和視訊';
	@override String get resyncPlaybackDone => '已要求重新同步';
	@override String get resyncPlaybackFailed => '無法重新同步播放';
	@override String get subtitleSync => '字幕同步調整';
	@override String get hdr => 'HDR';
	@override String get hdrUnsupported => '此處無法使用 HDR——這個桌面合成器或視訊輸出無法傳遞 HDR。';
	@override String get hdrToneMapping => 'HDR 色調映射';
	@override String get hdrToneMappingCompositor => '合成器';
	@override String get hdrToneMappingCompositorDescription => '直接傳遞來源的 HDR 中繼資料，並交由桌面合成器進行色調映射。';
	@override String get hdrToneMappingPlayer => '播放器';
	@override String get hdrToneMappingPlayerDescription => '在播放器中依顯示器的峰值亮度進行映射，再將結果告知合成器。';
	@override String get hdrToneMappingFailed => '無法變更 HDR 色調映射，先前的模式仍在使用中。';
	@override String get audioOutput => '音訊輸出';
	@override String get performanceOverlay => '效能監控';
	@override String get audioOutputDolbyAtmos => 'Dolby Atmos';
	@override String get audioOutputDolbyAudio => 'Dolby Audio';
	@override String get audioOutputSurround => '環繞聲';
	@override String get audioOutputSpatial => '空間音訊';
	@override String get audioOutputStereo => '立體聲';
	@override String get audioNormalization => '音量標準化';
	@override String get audioNormalizationDisablesPassthrough => '將音訊解碼為 PCM；開啟時直通關閉';
}

// Path: performanceOverlay
class _Translations$performanceOverlay$zh_Hant extends Translations$performanceOverlay$zh {
	_Translations$performanceOverlay$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get color => '色彩';
	@override String get performance => '效能';
	@override String get buffer => '緩衝';
	@override String get app => '應用程式';
	@override String get decoder => '解碼器';
	@override String get rawDecoder => '原始解碼器';
	@override String get tunneling => '通道模式';
	@override String get passthrough => '直通';
	@override String get aspect => '寬高比';
	@override String get rotation => '旋轉角度';
	@override String get dvSource => 'DV 來源';
	@override String get dvPath => 'DV 路徑';
	@override String get dvRouteDecoder => 'Dolby Vision解碼器';
	@override String get dvRouteDecoderP81 => 'Dolby Vision解碼器（P7→8.1）';
	@override String get dvRouteBaseLayer => '基層';
	@override String get dvRouteBaseLayerHdr10 => 'HDR10基礎層';
	@override String get dvRouteBaseLayerHlg => 'HLG基層';
	@override String get dvRouteBaseLayerSdr => 'SDR基礎層';
	@override String get dvRouteReshaped => 'RPU 重塑 (gpu-next)';
	@override String get p7Conversion => 'P7 轉換';
	@override String get sampleRate => '取樣率';
	@override String get pixelFormat => '像素格式';
	@override String get hwFormat => '硬體格式';
	@override String get matrix => '矩陣';
	@override String get primaries => '基色';
	@override String get transfer => '傳輸特性';
	@override String get renderFps => '渲染 FPS';
	@override String get displayFps => '螢幕 FPS';
	@override String get avSync => '影音同步（A/V Sync）';
	@override String get dropped => '丟格數（Dropped）';
	@override String get dvRpus => 'DV RPU 數';
	@override String get dvRpuAverage => 'DV RPU 平均';
	@override String get dvSampleAverage => 'DV 取樣平均';
	@override String get maxLuma => '最大亮度';
	@override String get minLuma => '最小亮度';
	@override String get maxCll => 'MaxCLL';
	@override String get maxFall => 'MaxFALL';
	@override String get cacheUsed => '已用快取';
	@override String get cacheLimit => '快取上限';
	@override String get speed => '速度';
	@override String get player => '播放器';
	@override String get memory => '記憶體';
	@override String get uiFps => 'UI FPS';
	@override String get fps => 'FPS';
	@override String get decoderAndroidHw => 'Android 硬體';
	@override String get decoderNvidiaHw => 'NVIDIA 硬體';
	@override String get decoderQualcommHw => 'Qualcomm 硬體';
	@override String get decoderMediatekHw => 'MediaTek 硬體';
	@override String get decoderExynosHw => 'Exynos 硬體';
	@override String get decoderSoftware => '軟體';
	@override String get decoderHardware => '硬體';
	@override String get tunnelingActive => '已啟用';
	@override String dvRpuFailed({required Object converted, required Object failures}) => '${converted}（${failures} 個失敗）';
}

// Path: externalPlayer
class _Translations$externalPlayer$zh_Hant extends Translations$externalPlayer$zh {
	_Translations$externalPlayer$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '外部播放器';
	@override String get useExternalPlayer => '使用外部播放器';
	@override String get useExternalPlayerDescription => '在其他應用程式中開啟影片';
	@override String get selectPlayer => '選擇播放器';
	@override String get customPlayers => '自訂播放器';
	@override String get systemDefault => '系統預設';
	@override String get addCustomPlayer => '新增自訂播放器';
	@override String get playerName => '播放器名稱';
	@override String get playerNameHint => '我的播放器';
	@override String get playerCommand => '執行命令';
	@override String get playerPackage => '套件名稱';
	@override String get playerUrlScheme => 'URL 協定架構（Scheme）';
	@override String get off => '關閉';
	@override String get launchFailed => '無法啟動外部播放器';
	@override String appNotInstalled({required Object name}) => '${name} 未安裝';
	@override String get playInExternalPlayer => '在外部播放器播放';
}

// Path: metadataEdit
class _Translations$metadataEdit$zh_Hant extends Translations$metadataEdit$zh {
	_Translations$metadataEdit$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get editMetadata => '編輯…';
	@override String get screenTitle => '編輯中繼資料';
	@override String get basicInfo => '基本資訊';
	@override String get artwork => '海報與背景';
	@override String get advancedSettings => '進階設定';
	@override String get title => '標題';
	@override String get sortTitle => '排序標題';
	@override String get originalTitle => '原始標題';
	@override String get releaseDate => '上映日期';
	@override String get contentRating => '內容分級';
	@override String get studio => '製片商';
	@override String get tagline => '宣傳標語';
	@override String get summary => '大綱簡介';
	@override String get poster => '海報';
	@override String get background => '背景圖';
	@override String get logo => '標誌（Logo）';
	@override String get squareArt => '方形圖片';
	@override String get selectPoster => '選擇海報';
	@override String get selectBackground => '選擇背景圖';
	@override String get selectLogo => '選擇標誌';
	@override String get selectSquareArt => '選擇方形圖片';
	@override String get fromUrl => '自訂網址';
	@override String get uploadFile => '上傳檔案';
	@override String get enterImageUrl => '輸入圖片 URL';
	@override String get imageUrl => '圖片 URL';
	@override String get metadataUpdated => '中繼資料已更新';
	@override String get metadataUpdateFailed => '中繼資料更新失敗';
	@override String get artworkUpdated => '封面圖片已更新';
	@override String get artworkUpdateFailed => '封面圖片更新失敗';
	@override String get noArtworkAvailable => '沒有可用的封面圖片';
	@override String artworkOption({required Object index}) => '封面圖片選項 ${index}';
	@override String selectedArtworkOption({required Object index}) => '封面圖片選項 ${index}，已選擇';
	@override String get notSet => '未設定';
	@override String get libraryDefault => '媒體庫預設';
	@override String get accountDefault => '帳戶預設';
	@override String get seriesDefault => '影集預設';
	@override String get episodeSorting => '單集排序方式';
	@override String get oldestFirst => '由舊到新';
	@override String get newestFirst => '由新到舊';
	@override String get keep => '保留集數';
	@override String get allEpisodes => '所有單集';
	@override String latestEpisodes({required Object count}) => '最新 ${count} 集';
	@override String get latestEpisode => '最新一集';
	@override String episodesAddedPastDays({required Object count}) => '過去 ${count} 天內新增的單集';
	@override String get deleteAfterPlaying => '播放後刪除單集';
	@override String get never => '從不';
	@override String get afterADay => '一天後';
	@override String get afterAWeek => '一週後';
	@override String get afterAMonth => '一個月後';
	@override String get onNextRefresh => '下次重新整理時';
	@override String get seasons => '季';
	@override String get show => '顯示';
	@override String get hide => '隱藏';
	@override String get episodeOrdering => '單集排序資料源';
	@override String get tmdbAiring => 'The Movie Database（播出順序）';
	@override String get tvdbAiring => 'TheTVDB（播出順序）';
	@override String get tvdbAbsolute => 'TheTVDB（絕對集數順序）';
	@override String get metadataLanguage => '中繼資料語言';
	@override String get useOriginalTitle => '使用原始標題';
	@override String get preferredAudioLanguage => '偏好音訊語言';
	@override String get preferredSubtitleLanguage => '偏好字幕語言';
	@override String get subtitleMode => '自動選擇字幕模式';
	@override String get manuallySelected => '手動選擇';
	@override String get shownWithForeignAudio => '外語配音時顯示';
	@override String get alwaysEnabled => '一律啟用';
	@override String get tags => '標籤';
	@override String get addTag => '新增標籤';
	@override String get genre => '類型';
	@override String get director => '導演';
	@override String get writer => '編劇';
	@override String get producer => '製片';
	@override String get country => '國家/地區';
	@override String get collection => '收藏集';
	@override String get label => '標記';
	@override String get quickTag => '快速標籤…';
}

// Path: matchScreen
class _Translations$matchScreen$zh_Hant extends Translations$matchScreen$zh {
	_Translations$matchScreen$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get match => '配對…';
	@override String get fixMatch => '修正配對…';
	@override String get unmatch => '取消配對';
	@override String get unmatchConfirm => '清除此配對資訊？在重新配對前，Plex 會將其視為未配對媒體。';
	@override String get unmatchSuccess => '已取消配對';
	@override String get unmatchFailed => '無法取消配對';
	@override String get matchApplied => '配對已套用';
	@override String get matchFailed => '套用配對失敗';
	@override String get titleHint => '標題';
	@override String get yearHint => '年份';
	@override String get search => '搜尋';
	@override String get noMatchesFound => '找不到符合的配對';
}

// Path: serverTasks
class _Translations$serverTasks$zh_Hant extends Translations$serverTasks$zh {
	_Translations$serverTasks$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '伺服器工作';
	@override String get failedToLoad => '載入工作失敗';
	@override String get noTasks => '目前沒有執行中的工作';
}

// Path: trakt
class _Translations$trakt$zh_Hant extends Translations$trakt$zh {
	_Translations$trakt$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => 'Trakt';
	@override String get connected => '已連線';
	@override String connectedAs({required Object username}) => '已以 @${username} 身分連線';
	@override String get disconnectConfirm => '中斷與 Trakt 帳戶的連結？';
	@override String get disconnectConfirmBody => 'Luroka 將停止向 Trakt 傳送事件。您可以隨時重新連線。';
	@override String get scrobble => '即時同步記錄（Scrobble）';
	@override String get scrobbleDescription => '在播放時向 Trakt 傳送播放、暫停和停止等狀態。';
	@override String get watchedSync => '同步已觀看狀態';
	@override String get watchedSyncDescription => '在 Luroka 中將項目標記為已觀看時，也會在 Trakt 上標記為已觀看。';
}

// Path: mdblistShelves
class _Translations$mdblistShelves$zh_Hant extends Translations$mdblistShelves$zh {
	_Translations$mdblistShelves$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get pasteFromPhone => '從手機貼上';
	@override String get pasteOnPhone => '在手機的遙控器畫面貼上 MDBList 連結。';
	@override String get connectFromPhone => '在手機上開啟遙控器並選取這台電視。請連上同一個 Wi-Fi 網路。';
	@override String get scanFromPhone => '在手機上開啟遙控器並掃描此 QR 碼。請連上同一個 Wi-Fi 網路。';
	@override String get scanTvCode => '掃描電視 QR 碼';
	@override String get invalidTvCode => '這不是遙控器的 QR 碼。請掃描電視上顯示的 QR 碼。';
	@override String get cameraUnavailable => '無法使用相機。請在手機設定中允許取用相機。';
	@override String get title => 'MDBList 內容列';
	@override String get addLink => '新增 MDBList 連結';
	@override String get invalidLink => '請輸入來自 mdblist.com 的清單連結。';
	@override String get loadFailed => '無法從 MDBList 載入清單。';
	@override String get imdb => '使用 IMDb 清單';
	@override String get imdbHelp => '若要將 IMDb 觀看片單保持為私人，請匯出 CSV，再到 MDBList 的偏好設定 → 第三方匯入中匯入。若要定期更新，請在我的清單 → 外部清單中新增公開的 IMDb 清單，然後返回並重新整理此頁。';
	@override String get importCsv => 'CSV 匯入指南';
	@override String get external => '外部清單';
}

// Path: seerr
class _Translations$seerr$zh_Hant extends Translations$seerr$zh {
	_Translations$seerr$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get yourRequest => '你的請求';
	@override String get statusApproved => '已核准';
	@override String get editSeasons => '編輯季數';
	@override String get cancelRequest => '取消請求';
	@override String get cancelRequestConfirm => '要在 Seerr 中取消此請求嗎？';
	@override String get retryRequest => '重試請求';
	@override String get openInSeerr => '在 Seerr 中開啟';
	@override String get copySeerrLink => '複製連結';
	@override String get checkLibrariesAgain => '重新檢查我的媒體庫';
	@override String get cantReachSeerr => '無法連線到 Seerr';
	@override String get requestDeclined => '已拒絕';
	@override String get requestFailedStatus => '請求失敗';
	@override String get requestChanged => '此請求已在 Seerr 中變更。請查看最新狀態後再試。';
	@override String get requestChangeFailed => '無法更新請求';
	@override String get myRequests => '我的請求';
	@override String get readyToWatch => '可以觀看';
	@override String newReadyRequests({required Object count}) => '${count} 個新項目';
	@override String get clearReady => '清空可觀看清單';
	@override String get showCleared => '顯示已移除的項目';
	@override String get restoreCleared => '還原已移除的項目';
	@override String get showArchived => '顯示已封存的請求';
	@override String get archiveRequest => '封存';
	@override String get archiveCompleted => '封存已處理的請求';
	@override String get archiveCompletedConfirm => '要封存已可觀看、已拒絕或失敗的請求嗎？你隨時都可以還原。';
	@override String get restoreRequest => '還原';
	@override String get awaitingApproval => '等待核准';
	@override String get needsAttention => '需要處理';
	@override String get searchAndRequest => '在 Seerr 搜尋並請求';
	@override String get availableInSeerr => 'Seerr 顯示可用';
	@override String get notInYourLibraries => 'Seerr 顯示可用，但在你的媒體庫中找不到。Seerr 的狀態可能已過時。';
	@override String get requestHistoryFailed => '無法載入你的請求';
	@override String get noMyRequests => '沒有可顯示的請求';
	@override String get readyNotifications => '可觀看通知';
	@override String get readyNotificationsDenied => '請在手機設定中允許 Luroka 傳送通知。';
	@override String get watchNow => '立即觀看';
	@override String requestIsReady({required Object title}) => '你請求的影片已可觀看：${title}';
	@override String get title => 'Seerr';
	@override String get connectTitle => '連線至 Seerr';
	@override String get serverUrl => '伺服器 URL';
	@override String get serverUrlHelper => '您的 Seerr 執行個體的連線位址';
	@override String get checkServer => '繼續';
	@override String get signInWithJellyfin => '使用 Jellyfin 登入';
	@override String get signInWithEmby => '使用 Emby 登入';
	@override String get signInWithLocal => '使用本地帳戶';
	@override String get email => '電子郵件';
	@override String get noSignInMethods => '此 Seerr 執行個體未提供 Luroka 支援的登入方式。';
	@override String get instance => '執行個體';
	@override String get disconnectConfirm => '中斷與 Seerr 的連線？';
	@override String get disconnectConfirmBody => 'Luroka 將忘記此 Seerr 連線資訊。您可以隨時重新連線。';
	@override String get request => '請求';
	@override String get request4k => '請求 4K 版本';
	@override String get seasons => '季';
	@override String get allSeasons => '所有季數';
	@override String get chooseEpisodes => '選擇集數';
	@override String get nextEpisode => '下一集未收錄的劇集';
	@override String get nextFiveEpisodes => '接下來 5 集未收錄的劇集';
	@override String episodeSelectionCount({required Object episodes}) => '已選：${episodes}';
	@override String episodeSelectionEstimate({required Object episodes}) => '已選：約 ${episodes}';
	@override String largeEpisodeRequest({required Object limit}) => '這項請求包含超過 ${limit} 集。你可以繼續，也可以少選幾集。';
	@override String episodesSelected({required Object episodes}) => '已選集數：${episodes}';
	@override String get requestEpisodes => '請求劇集';
	@override String get episodeListFailed => '無法載入本季的集數清單。';
	@override String get episodeRequestsUnavailable => '這台伺服器不允許請求單集。';
	@override String get episodeTitleNotMatched => '這部劇沒有 TMDB ID。請試著在 Seerr 中搜尋。';
	@override String seasonEpisode({required Object season, required Object episode}) => '第 ${season} 季第 ${episode} 集';
	@override String get advancedOptions => '進階設定';
	@override String get destinationServer => '目標伺服器';
	@override String get qualityProfile => '畫質設定檔（Quality Profile）';
	@override String get rootFolder => '根目錄資料夾';
	@override String get languageProfile => '語言設定檔（Language Profile）';
	@override String get tags => '標籤';
	@override String get noTags => '沒有標籤';
	@override String defaultOption({required Object name}) => '${name}（預設）';
	@override String get animeNote => '此影集為動畫。';
	@override String get requestSubmitted => '請求已送出';
	@override String requestFailed({required Object error}) => '請求失敗：${error}';
	@override String get requestsLoadFailed => '無法載入請求選項';
	@override String get nothingToRequest => '所有內容皆已可用或已提出請求。';
	@override String get statusAvailable => '可用';
	@override String get statusPartiallyAvailable => '部分可用';
	@override String get notifyMe => '可用時通知我';
	@override String get notificationsOn => '已開啟通知';
	@override String get alreadyRequested => '已有人提出請求';
	@override String get monitoring => '正在追蹤此影片。加入您的媒體庫後，Luroka 會在應用程式內通知您。';
	@override String get watchingAvailability => '等待加入媒體庫';
	@override String get stopWatching => '關閉通知';
	@override String get requestMissing => '請求缺少的季度';
	@override String get requestAgain => '重新請求';
	@override String get watchFailed => '無法更新通知設定。';
	@override String get statusRequested => '已請求';
	@override String get statusProcessing => '處理中';
	@override String get statusBlocklisted => '已加入封鎖清單';
	@override String couldNotReach({required Object url, required Object error}) => '無法連線至 ${url}：${error}';
	@override String noInstanceAtUrl({required Object url, required Object status}) => '在 ${url} 找不到 Seerr 執行個體（HTTP ${status}）';
	@override String get behindAuthProxy => '回應來自需要驗證的反向代理（SSO 或 HTTP 驗證），而非 Seerr。Luroka 無法透過它登入：請讓 Seerr 的 /api/v1 路徑為此應用程式繞過代理，或使用可直接連線至 Seerr 的位址。';
	@override String get invalidUrl => '請輸入伺服器位址，例如 https://seerr.example.com';
	@override String get quickConnectUnsupported => '此 Seerr 執行個體不支援 Quick Connect。需要 Seerr 3.4 或更新版本。';
	@override String get notInitialized => '此 Seerr 執行個體尚未完成首次執行設定';
	@override String get noPlexTokenForReauth => '沒有可用於重新登入的 Plex 權杖';
	@override String get noStoredCredentials => '沒有可用於重新登入的已儲存認證資訊';
	@override String get signInRejected => '登入遭到拒絕';
	@override String get noSessionCookie => 'Seerr 未發出工作階段 Cookie';
	@override String get freshCookieRejected => 'Seerr 拒絕了新的工作階段 Cookie';
	@override String get noUserInformation => 'Seerr 未傳回使用者資訊';
	@override String get sessionRejectedAfterReauth => '重新登入後，工作階段遭到拒絕';
	@override String get permissionDenied => 'Seerr 拒絕了此操作：您的帳戶不再具備所需權限';
	@override String get permissionRevoked => '您不再具有請求此內容的權限';
}

// Path: services
class _Translations$services$zh_Hant extends Translations$services$zh {
	_Translations$services$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '外部服務';
	@override String get hubSubtitle => '同步觀看進度並請求新內容。';
	@override String get discoverySection => '探索與請求';
	@override String get trackingSection => '觀看追蹤與清單';
	@override String get seerrDescription => '從 Seerr 伺服器尋找電影與影集並提出請求。';
	@override String get tmdbDescription => '探索電影與影集、海報、評分和詳細資訊。';
	@override String get traktDescription => '追蹤電影與影集、同步觀看狀態並管理待看清單。';
	@override String get malDescription => '同步動漫清單與觀看進度。';
	@override String get anilistDescription => '追蹤動漫並與 AniList 同步觀看進度。';
	@override String get simklDescription => '使用 Simkl 追蹤電影、影集與動漫。';
	@override String get mdblistDescription => '連結 MDBList 清單與電影評分。';
	@override String connectionIntro({required Object service}) => '將 ${service} 連結至目前的 Luroka 個人檔案。您隨時可以在此管理連線及其選項。';
	@override String connectService({required Object service}) => '連結 ${service}';
	@override String get seerrConnectDescription => '連結 Seerr 伺服器，即可在 Luroka 中探索並請求電影與影集。';
	@override String get seerrServerStep => '輸入您開啟 Seerr 時使用的網址。我們會檢查伺服器支援哪些登入方式。';
	@override String get seerrSignInStep => '選擇伺服器支援的登入方式。';
	@override String get integrations => '整合';
	@override String get notConnected => '未連線';
	@override String connectedAs({required Object username}) => '已以 @${username} 身分連線';
	@override String get scrobble => '自動同步播放進度';
	@override String get scrobbleDescription => '觀賞完一集或一部電影後自動更新您的外部列表。';
	@override String disconnectConfirm({required Object service}) => '中斷與 ${service} 的連線？';
	@override String disconnectConfirmBody({required Object service}) => 'Luroka 將停止更新 ${service}。您可以隨時重新連線。';
	@override String connectFailed({required Object service}) => '無法連線至 ${service}。請重試。';
	@override late final _Translations$services$names$zh_Hant names = _Translations$services$names$zh_Hant._(_root);
	@override late final _Translations$services$simklReconnect$zh_Hant simklReconnect = _Translations$services$simklReconnect$zh_Hant._(_root);
	@override late final _Translations$services$deviceCode$zh_Hant deviceCode = _Translations$services$deviceCode$zh_Hant._(_root);
	@override late final _Translations$services$oauthProxy$zh_Hant oauthProxy = _Translations$services$oauthProxy$zh_Hant._(_root);
	@override late final _Translations$services$pendingAuth$zh_Hant pendingAuth = _Translations$services$pendingAuth$zh_Hant._(_root);
	@override late final _Translations$services$libraryFilter$zh_Hant libraryFilter = _Translations$services$libraryFilter$zh_Hant._(_root);
}

// Path: offlineRecovery
class _Translations$offlineRecovery$zh_Hant extends Translations$offlineRecovery$zh {
	_Translations$offlineRecovery$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '您的伺服器離線';
	@override String get description => '您的下載仍然可用。當您的伺服器恢復時嘗試重新連接，或新增另一台伺服器。';
	@override String get appleTvDescription => 'Luroka 無法存取您的媒體伺服器。嘗試在可用時重新連接，或新增另一台伺服器以繼續觀看。';
	@override String get kidsDescription => '我們無法存取您的媒體伺服器。嘗試重新連接，或向家長尋求協助。';
	@override String get retrying => '正在連線…';
	@override String get addServer => '新增伺服器';
}

// Path: releaseUpdates
class _Translations$releaseUpdates$zh_Hant extends Translations$releaseUpdates$zh {
	_Translations$releaseUpdates$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get manualInstructions => '從 GitHub 下載發布存檔，解壓縮 APK，並將其安裝在您的 Android 裝置上。';
	@override String get tvInstructions => '在手機或電腦上開啟此位址，或掃描二維碼下載版本。';
	@override String get pressBackAgain => '再次按返回退出播放';
}

// Path: profileIntegrations
class _Translations$profileIntegrations$zh_Hant extends Translations$profileIntegrations$zh {
	_Translations$profileIntegrations$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '打造專屬 Luroka';
	@override String get description => '連接您喜愛的服務，記錄觀看內容並請求新電影和影集。每個 Luroka 使用者設定檔都有自己的連線。';
	@override String get step => '可選集成';
	@override String get examples => 'Trakt · Simkl · AniList · MyAnimeList · Seerr';
	@override String get connect => '探索集成';
	@override String get later => '稍後設定';
	@override String get manage => '管理集成';
	@override String forProfile({required Object name}) => '${name} 的連接';
}

// Path: profileSetupGuide
class _Translations$profileSetupGuide$zh_Hant extends Translations$profileSetupGuide$zh {
	_Translations$profileSetupGuide$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get useDefaults => '使用預設設定';
	@override String get tabletSpotlightStyle => '平板焦點推薦樣式';
	@override String get spotlightClassic => '經典';
	@override String get spotlightMarquee => '影院招牌';
	@override String get spotlightTonight => '今晚精選';
	@override String get phoneSpotlight => '手機電影風格焦點推薦';
	@override String get phoneSpotlightCinematic => '橫向圖片，標題疊加於上';
	@override String get phoneSpotlightClassic => '經典海報卡片';
	@override String get title => '個人檔案設定';
	@override String get description => '為此裝置上的使用者設定檔選擇 Luroka 的外觀和使用方式。您可以稍後在設定中變更。';
	@override String get appearanceStep => '外觀';
	@override String get homeStep => '您的首頁';
	@override String get preview => '預覽';
	@override String get previewTitle => '您的首頁';
	@override String get previewPoster => '海報';
	@override String get posterArtwork => '僅顯示海報';
	@override String get posterWithDetails => '顯示海報詳細信息';
	@override String get musicDescription => '開啟電影或影集詳細資訊頁面時播放主題音樂（如有）。';
	@override String get moreThemes => '更多主題';
	@override String get fewerThemes => '收合主題';
	@override String get spotlightHeading => '精選區域要顯示什麼內容？';
	@override String get progressHeading => '繼續觀看與接下來觀看';
	@override String get skip => '使用預設設定並開始觀看';
	@override String get finish => '開始觀看';
	@override String get back => '返回';
	@override String get kContinue => '繼續';
	@override String get chooseLater => '稍後選擇媒體庫';
	@override String get libraryScope => '這只會變更此使用者設定檔在 Luroka 中顯示的內容，不會變更伺服器權限。';
	@override String get createdTitle => '使用者設定檔已建立';
	@override String get createdDescription => '新的使用者設定檔已準備就緒，使用者可在首次開啟時進行個人化設定。';
	@override String get switchProfile => '切換至此使用者設定檔';
	@override String get stayHere => '留在目前的使用者設定檔';
}

// Path: animeFavorites
class _Translations$animeFavorites$zh_Hant extends Translations$animeFavorites$zh {
	_Translations$animeFavorites$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get filter => '動漫';
	@override String get manage => '管理動漫';
	@override String get description => '自動偵測使用動漫庫名稱和可用的動漫標籤或 ID。選擇圖書館並糾正個人最愛。您的個人資料的選擇將保存在此裝置上。';
	@override String get libraries => '動漫庫';
	@override String get libraryHint => '名為 Anime 的庫會自動辨識。選擇一個庫以更改其分類。';
	@override String get titles => '最喜歡的標題';
	@override String get titleHint => '選擇一個標題將其標記為動漫或更正自動匹配。';
	@override String get automatic => '自動';
	@override String get include => '動漫';
	@override String get exclude => '不是動漫';
	@override String get automaticIncluded => '自動·動漫';
	@override String get automaticExcluded => '自動 · 非動漫';
	@override String get noLibraries => '沒有可用的連線庫。';
	@override String get noTitles => '沒有最喜歡的電影或節目。';
	@override String get empty => '沒有找到最喜歡的動漫。檢查您的動漫庫或將標題標記為動漫。';
	@override String get saveFailed => '無法儲存您的動漫設定。請再試一次。';
}

// Path: addServer
class _Translations$addServer$zh_Hant extends Translations$addServer$zh {
	_Translations$addServer$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String addMediaBrowserTitle({required Object product}) => '新增 ${product} 伺服器';
	@override String get serverUrls => '伺服器 URL';
	@override String get serverUrlsHelper => '可輸入多個連線網址，以逗號區隔。';
	@override String get findServer => '尋找伺服器';
	@override String searchingLocalMediaBrowserServers({required Object product}) => '正在尋找本機的 ${product} 伺服器…';
	@override String localMediaBrowserServers({required Object product}) => '已儲存和附近的 ${product} 伺服器';
	@override String get username => '使用者名稱';
	@override String get password => '密碼';
	@override String get signIn => '登入';
	@override String get change => '變更';
	@override String get required => '必填';
	@override String couldNotReachServer({required Object error}) => '無法連線至伺服器：${error}';
	@override String signInFailed({required Object error}) => '登入失敗：${error}';
	@override String quickConnectFailed({required Object error}) => '快速連線失敗：${error}';
	@override String get addPlexTitle => '使用 Plex 登入';
	@override String get pinExpired => 'PIN 碼在登入前已過期。請重試。';
	@override String failedToRegisterAccount({required Object error}) => '註冊帳戶失敗：${error}';
	@override String enterMediaBrowserUrlError({required Object product}) => '請輸入您的 ${product} 伺服器 URL';
	@override String get addConnectionTitle => '新增連線';
	@override String addConnectionTitleScoped({required Object name}) => '新增連線至 ${name}';
	@override String get signInWithPlexCard => '使用 Plex 登入';
	@override String get signInWithPlexCardSubtitle => '授權此裝置。將會新增共享的伺服器連線。';
	@override String get signInWithPlexCardSubtitleScoped => '授權 Plex 帳戶。首頁 使用者會建立為個別的使用者設定檔。';
	@override String connectToMediaBrowserCard({required Object product}) => '連線至 ${product}';
	@override String get connectToMediaBrowserCardSubtitle => '輸入您的伺服器 URL、使用者名稱與密碼。';
	@override String connectToMediaBrowserCardSubtitleScoped({required Object product, required Object name}) => '登入您的 ${product} 伺服器。將綁定至 ${name}。';
	@override String get borrowFromAnotherProfile => '從另一個使用者設定檔共用';
	@override String get borrowFromAnotherProfileSubtitle => '重複使用另一個使用者設定檔的連線資訊。受 PIN 碼保護的使用者設定檔需輸入 PIN 碼。';
	@override String get invalidCredentials => '使用者名稱或密碼無效';
	@override String get authResponseNotJson => '驗證回應不是有效的 JSON';
	@override String get authResponseIncomplete => '伺服器傳回的登入回應不完整';
	@override String get quickConnectRejected => 'Quick Connect 遭到伺服器拒絕';
	@override String get quickConnectNotJson => 'Quick Connect 回應不是有效的 JSON';
	@override String get quickConnectMissingFields => 'Quick Connect 回應缺少代碼或密鑰';
	@override String get quickConnectPollRejected => 'Quick Connect 輪詢遭到伺服器拒絕';
	@override String get serverTimedOut => '伺服器未及時回應';
	@override String get responseNotJson => '伺服器回應不是有效的 JSON';
	@override String responseMissingIdentity({required Object product}) => '回應缺少 ID 或伺服器名稱——這是 ${product} 伺服器嗎？';
	@override String probeFailed({required Object error}) => '無法連線至伺服器：${error}';
	@override String enterAtLeastOneUrl({required Object product}) => '請輸入至少一個 ${product} 伺服器 URL';
	@override String noReachableServer({required Object product}) => '找不到可連線的 ${product} 伺服器';
	@override String urlsPointToDifferentServers({required Object product}) => '這些 URL 指向不同的 ${product} 伺服器';
	@override String urlDoesNotMatchServer({required Object product}) => '此 URL 與 ${product} 伺服器不符';
	@override String get redirectUnsupported => '伺服器重新導向至不支援的 URL';
	@override String redirectDifferentHost({required Object product}) => '伺服器重新導向至不同的主機。請直接輸入最終的 ${product} URL。';
	@override String get redirectInsecure => '伺服器從 HTTPS 重新導向至不安全的 URL';
	@override String redirectUnsupportedEnterFinal({required Object product}) => '伺服器重新導向至不支援的 URL。請直接輸入最終的 ${product} URL。';
}

// Path: episodeDetails
class _Translations$episodeDetails$zh_Hant extends Translations$episodeDetails$zh {
	_Translations$episodeDetails$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get previous => '上一集';
	@override String get next => '下一集';
}

// Path: tvEdgeMenu
class _Translations$tvEdgeMenu$zh_Hant extends Translations$tvEdgeMenu$zh {
	_Translations$tvEdgeMenu$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '電視導覽';
	@override String get top => '頂端導覽列';
	@override String get both => '頂端導覽列與側邊選單';
	@override String get hint => '在一列的第一個項目按左鍵，即可開啟側邊選單。按右鍵或返回鍵即可返回。';
	@override String get tryMenu => '試用導覽';
	@override String get allLibraries => '所有媒體庫';
	@override String get browse => '瀏覽';
	@override String get more => '更多';
	@override String get closeHint => '按右鍵或返回鍵關閉';
}

// Path: showDetailLayout
class _Translations$showDetailLayout$zh_Hant extends Translations$showDetailLayout$zh {
	_Translations$showDetailLayout$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '影集詳情版面';
	@override String get description => '選擇在電視上顯示影集與集數的方式。';
	@override String get compact => '精簡集數清單';
	@override String get cinematic => '電影風格';
	@override String get seasons => '選擇季數';
	@override String get episodes => '集數';
	@override String get details => '詳情';
	@override String get cast => '演員';
	@override String get related => '類似作品';
}

// Path: iconStyles
class _Translations$iconStyles$zh_Hant extends Translations$iconStyles$zh {
	_Translations$iconStyles$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '圖示樣式';
	@override String get description => '選擇應用程式控制項的外觀。變更僅適用於此個人檔案。';
	@override String get current => 'Luroka Bold';
	@override String get lucide => 'Lucide';
	@override String get lucideDescription => '簡潔的線條圖示；無法使用的圖示將以 Material 圖示替代。';
	@override String get outline => 'Material Outline';
}

// Path: kidsUi
class _Translations$kidsUi$zh_Hant extends Translations$kidsUi$zh {
	_Translations$kidsUi$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get labelMoonlight => '月光';
	@override String get labelGalaxy => '銀河';
	@override String get labelRedCarpet => '紅毯';
	@override String get labelTreehouse => '樹屋';
	@override String get labelBeach => '海灘';
	@override String get labelCastle => '城堡';
	@override String get labelCamping => '露營';
	@override String get labelWinter => '冬天';
	@override String get labelUnderwater => '水下';
	@override String get labelTapYourFavourite => '點選您最喜歡的';
	@override String get labelDecideLater => '稍後再決定';
	@override String get labelGettingYourMovieReady => '準備好你的電影…';
	@override String get labelSkipIntro => '跳過簡介';
	@override String get labelWatchLater => '稍後觀看';
	@override String get labelSavedToWatchLater => '已儲存以供稍後觀看';
	@override String get labelRemovedFromWatchLater => '稍後從觀看中刪除';
	@override String get labelCarousel => '輪播';
	@override String get labelBeforeBed => '睡前';
	@override String get labelNewForYou => '為您帶來新體驗';
	@override String get labelLittleKids => '小孩子';
	@override String get labelWorlds => '世界';
	@override String get labelExploreWorlds => '探索世界';
	@override String get labelCharacters => '人物';
	@override String get labelDinosaurs => '恐龍';
	@override String get labelDinos => '恐龍';
	@override String get labelLibraryListUnavailableCheckYourServerConnection => '圖書館清單不可用。檢查您的伺服器連線。';
	@override String get labelServerLibraryListIncompleteCheckServerAvailability => '伺服器庫列表不完整。檢查伺服器可用性。';
	@override String get labelNoLibrariesReturnedByTheConnectedServers => '連接的伺服器沒有回傳任何庫。';
	@override String get labelTravel => '旅行';
	@override String get labelWatchAgain => '再看一次';
	@override String get labelChooseATitle => '選擇一個標題';
	@override String get labelAllTitles => '所有標題';
	@override String get labelQuickWatch => '短片速看';
	@override String get labelAddedToMyFavourites => '加入我的收藏夾';
	@override String get labelRemovedFromMyFavourites => '從我的收藏夾中刪除';
	@override String get labelPickAStory => '選個故事';
	@override String get labelNotTonight => '今晚不行';
	@override String get labelIdWatchIt => '我會看的';
	@override String get labelLoveIt => '喜歡它！';
	@override String get labelAnything => '任何東西';
	@override String get labelViewer => '觀眾';
	@override String get labelNewToUs => '對我們來說是新的';
	@override String get labelFavourites => '收藏夾';
	@override String get labelNoTakersThisTimeTryShufflingTheMovies => '這次沒有人接盤。嘗試隨機播放電影。';
	@override String get labelThisMovieIsNoLongerAvailableForEveryone => '這部電影不再適合所有人。';
	@override String get labelOff => '關閉';
	@override String get labelShuffle => '隨機播放';
	@override String get labelGuest => '嘉賓';
	@override String get labelAddSomeone => '添加某人';
	@override String get labelMum => '媽媽';
	@override String get labelDad => '爸爸';
	@override String get labelFriend => '朋友';
	@override String get labelEnterAName => '輸入姓名';
	@override String get labelChooseADifferentName => '選擇不同的名稱。';
	@override String get labelCancel => '取消';
	@override String get labelAdd => '添加';
	@override String get labelFamilyNight => '家庭之夜';
	@override String get labelJustMe => '自己看';
	@override String get labelWatchTogether => '一起看';
	@override String get labelPastNights => '往期回顧';
	@override String get labelEveryoneVotesGuestsFollowTheChildrensViewingLimits => '每個人都投票。客人遵守兒童的觀看限制。';
	@override String get labelContinue => '繼續';
	@override String get labelFunny => '搞笑';
	@override String get labelMagic => '魔法';
	@override String get labelAdventure => '冒險';
	@override String get labelAnimals => '動物';
	@override String get labelSleepy => '睏了';
	@override String get labelAnyLength => '任意長度';
	@override String get labelUpTo30Min => '最長 30 分鐘';
	@override String get labelUpTo1Hour => '長達 1 小時';
	@override String get labelFullMovie => '完整電影';
	@override String get labelSkipAndSurpriseUs => '跳過並帶給我們驚喜';
	@override String get labelFindMovies => '尋找電影';
	@override String get labelPickForUs => '為我們挑選';
	@override String get labelAllMatchingMoviesAreAlreadyHere => '所有匹配的電影都已在這裡。';
	@override String get labelChooseAnotherMovie => '選擇另一部電影';
	@override String get labelNoMatchesYetTryAnotherMoodOrLength => '還沒有比賽。嘗試另一種心情或長度。';
	@override String get labelStartVoting => '開始投票';
	@override String get labelPickForMe => '為我挑選';
	@override String get labelBrowseAll => '瀏覽全部';
	@override String get labelReplaceLast => '替換最後一個';
	@override String get labelAddMovie => '加入電影';
	@override String get labelChooseYourMovie => '選擇您的電影';
	@override String get label01Or2Points => '0、1 或 2 分';
	@override String get labelStillTiedARandomDrawPickedThisMovie => '還是綁著的！隨機抽籤選擇了這部電影。';
	@override String get labelStartMovie => '開始電影';
	@override String get labelHideResults => '隱藏結果';
	@override String get labelSeeResults => '查看結果';
	@override String get labelVoteAgain => '再次投票';
	@override String get labelMoviesYouStartHereWillAppearOnThis => '您在此處開始播放的電影將出現在此書架上。';
	@override String get labelCouldNotSaveYourCinema => '無法保存您的戲院。';
	@override String get labelDidYouEnjoyIt => '你喜歡嗎？';
	@override String get labelLovedIt => '喜歡它';
	@override String get labelItWasGood => '很好';
	@override String get labelNotForMe => '不適合我';
	@override String get labelCouldNotSaveYourRating => '無法保存您的評分。';
	@override String get labelMovieNight => '電影之夜';
	@override String get labelWhosWatching => '誰在看？';
	@override String get labelWhatsTheMood => '心情如何？';
	@override String get labelChooseAMoodAndALength => '選擇心情和長度。';
	@override String get labelTonightsNominees => '今晚的提名者';
	@override String get labelChooseAMovieOrBrowseAll => '選擇一部電影或瀏覽全部。';
	@override String get labelChooseAPosterToReplaceIt => '選擇一張海報來替換它。';
	@override String get labelYourVotesArePrivate => '您的投票是私人的。';
	@override String get labelReady => '準備好了';
	@override String get labelItsATie => '這是平局！';
	@override String get labelRateTheFinalistsAgainAnotherTieGoesTo => '再次對決賽入圍者進行評分。另一場平手則進行隨機抽籤。';
	@override String get labelFinalVote => '最終投票';
	@override String get labelStillTied => '還是綁著的！';
	@override String get labelLetTheWheelDecide => '讓車輪決定。';
	@override String get labelTonightsMovie => '今晚的電影';
	@override String get labelTonightsWinner => '今晚的獲勝者！';
	@override String get labelChosenByDraw => '透過抽籤選出';
	@override String get labelChooseAMovieToRateIt => '選擇一部電影並對其進行評分。';
	@override String get labelYourCinema => '你的電影院';
	@override String get labelRememberedForYourNextMovieNight => '記住你的下一個電影之夜。';
	@override String get labelNoIntro => '沒有介紹';
	@override String get labelOriginal => '原創';
	@override String get labelLagoon => '潟湖';
	@override String get labelPeach => '桃子';
	@override String get labelLilac => '丁香花';
	@override String get labelSailor => '水手';
	@override String get labelExplorer => '探險家';
	@override String get labelBest => '最佳';
	@override String get labelMovies => '電影';
	@override String get labelLibraryUnavailable => '圖書館不可用';
	@override String get labelNoMorePermittedEpisodesAvailable => '沒有更多允許的劇集';
	@override String get labelWholeSeason => '整個賽季';
	@override String get labelSaveSelection => '儲存選擇';
	@override String get labelCouldNotLoadEpisodesTryAgain => '無法載入劇集。再試一次。';
	@override String get labelNoMoviesFitThisTripTryMoreTime => '沒有適合這次旅行的電影。嘗試更多時間或空閒空間。';
	@override String get labelSelected => '已選擇';
	@override String get labelDownloaded => '已下載';
	@override String get labelSmallest => '最小';
	@override String get labelPackForMyTrip => '為我的旅行收拾行李';
	@override String get labelPickYourTripLengthAndFilePreferencePack => '選擇您的旅行長度和文件偏好。 Pack for my trip 將所選的內容替換為適合的電影。品質取決於可用版本。';
	@override String get labelSearchTitles => '搜尋標題';
	@override String get labelJumpToLetter => '跳到字母';
	@override String get labelAll => '全部';
	@override String get labelShows => '影集';
	@override String get labelNoTitlesHereYet => '這裡還沒有標題';
	@override String get labelCouldNotCancelDownload => '無法取消下載';
	@override String get labelShow => '影集';
	@override String get labelContinueWatching => '繼續觀看';
	@override String get labelShortAdventures => '短暫的冒險';
	@override String get labelMiniMovies => '迷你電影';
	@override String get labelSomethingNew => '新東西';
	@override String get labelFindMoreShows => '尋找更多節目';
	@override String get labelResume => '繼續';
	@override String get labelPlay => '播放';
	@override String get labelStartWatching => '開始觀看';
	@override String get labelPreviousTitle => '以前的標題';
	@override String get labelNextTitle => '下一個標題';
	@override String get labelDetails => '詳情';
	@override String get labelRemoveFavourite => '刪除收藏夾';
	@override String get labelAddFavourite => '新增收藏夾';
	@override String get labelRemoveFromWatchLater => '稍後從觀看中刪除';
	@override String get labelAddToWatchLater => '添加到稍後觀看';
	@override String get labelPlayAgain => '再玩一次';
	@override String get labelMoreEpisodes => '更多劇集';
	@override String get labelJustOneEpisode => '僅一集';
	@override String get labelFinishAMovieOrEpisodeAndItWill => '完成一部電影或劇集，它將出現在此處。';
	@override String get labelYourFinishedStoriesArentAvailableRightNow => '您完成的故事目前無法使用。';
	@override String get labelChooseYourFirstStoryForThisCollection => '為這個系列選擇您的第一個故事。';
	@override String get labelNoStoriesFitThisTimeTryALonger => '這次沒有適合的故事。嘗試更長的選擇。';
	@override String get labelPickAnotherStory => '選擇另一個故事';
	@override String get labelAddTitles => '新增標題';
	@override String get labelKidsRadio => '兒童廣播';
	@override String get labelMyFavourites => '我的最愛';
	@override String get labelSomeStoriesAreUnavailable => '有些故事無法查看';
	@override String get labelSeeAll => '看全部';
	@override String get labelMyCollections => '我的收藏';
	@override String get labelEditCollections => '編輯收藏集';
	@override String get labelPrepareForTravelParentPin => '旅遊準備 · 家長 PIN 碼';
	@override String get labelWaitingForAnAvailableCopy => '等待可用副本';
	@override String get labelWaitingForTheHostToPickAMovie => '等待主持人選電影';
	@override String get labelThemeColour => '主題色';
	@override String get labelDefault => '預設';
	@override String get labelSaved => '已儲存';
	@override String get labelCouldNotPlayThisTrack => '無法播放該曲目。';
	@override String get labelNoApprovedTracksAvailableRightNow => '目前沒有可用的批准曲目。';
	@override String get labelSleepTimer => '睡眠定時器';
	@override String get labelMusicAndStoriesPickedByAParent => '家長挑選的音樂和故事';
	@override String get labelTravelMyDownloads => '旅行 • 我的下載';
	@override String get labelWaitingForAParent => '等待家長';
	@override String get labelAskAParent => '詢問家長';
	@override String get labelHomeStyle => '家居風格';
	@override String get labelAuto => '汽車';
	@override String get labelKids => '兒童';
	@override String get labelOlderKids => '年齡較大的孩子';
	@override String get labelMyCompanion => '我的同伴';
	@override String get labelReadFocusedTitlesAloud => '大聲朗讀重點標題';
	@override String get labelHomeAvatarAccessory => '家庭頭像配件';
	@override String get labelOutfit => '服裝';
	@override String get labelColour => '顏色';
	@override String get labelFamilyIntelligence => '家庭情報';
	@override String get labelCheckAgeRatingsReviewTitlesAndSetContent => '檢查年齡分級、審查標題並設定內容限制';
	@override String get labelSensitiveContent => '敏感內容';
	@override String get labelHidesMatchesInEnglishDescriptionsGenresAndAdvisories => '隱藏英文描述、流派和建議中的匹配項。標籤遺失或不完整可能會錯過場景。';
	@override String get labelTravelDownloadAllowance => '旅遊下載津貼';
	@override String get labelUsesReportedMediaSizesExistingDownloadsAreKept => '使用報告的介質尺寸。現有的下載將會保留。';
	@override String get labelNoLimit => '無限制';
	@override String get labelPlayTheNextEpisodeAutomatically => '自動播放下一集';
	@override String get labelAlwaysOffInTheLast30MinutesBefore => '睡前最後 30 分鐘務必關機。';
	@override String get labelOnlyStartMoviesThatFitBeforeBedtime => '只播放適合睡前的電影';
	@override String get labelUsesTheFullRuntimeMoviesWithoutARuntime => '使用完整的運行時。沒有運行時間的電影需要關閉此功能。';
	@override String get labelSaturdayAndSunday => '週六和週日';
	@override String get labelUseDailyLimit => '使用每日限額';
	@override String get labelLearningHours => '學習時間';
	@override String get labelOnlyTitlesMarkedByAParentInKids => '在這些時間內，只有家長在兒童個人資料中標記的遊戲才可以播放。如果沒有任何標記的標題，播放將被阻止。';
	@override String get labelLearningStarts => '學習開始';
	@override String get labelLearningEnds => '學習結束';
	@override String get labelLearning => '學習';
	@override String get labelReviewOnThisDevice => '對此設備的評論';
	@override String get labelAllowOnePlaybackStart => '允許開始一次播放';
	@override String get labelApproveThisEpisode => '批准本集';
	@override String get labelAlwaysApproveAgeAndLibraryRulesStillApply => '始終批准 • 年齡和圖書館規則仍然適用';
	@override String get labelDeny => '否認';
	@override String get labelNoLibraryTitlesOnHomeOpenAMovie => '主頁上沒有圖書館圖書。打開電影或節目並選擇兒童個人資料。';
	@override String get labelAParentRatingCanFillAMissingRating => '家長評級可以填補缺失的評級。更嚴格的年齡和圖書館規則仍然適用。';
	@override String get labelParentMinimumAge => '父母最低年齡';
	@override String get labelNotSet => '未設定';
	@override String get labelNotAssessed => '未評估';
	@override String get labelBlockThisTitle => '屏蔽該標題';
	@override String get labelConflictingTitleIdsCheckYourServerMatch => '標題 ID 衝突 · 檢查您的伺服器匹配';
	@override String get labelBlocked => '被阻止';
	@override String get labelFamilyGuide => '家庭指南';
	@override String get labelMovieNightCinemaIntro => '電影之夜電影簡介';
	@override String get labelShowTheTheatreWhileTheMovieLoads => '電影加載時在戲院放映。';
	@override String get labelWorldsLibraryCheck => '世界圖書館檢查';
	@override String get labelAllAvailableLibrariesLoaded => '載入所有可用的庫。';
	@override String get labelCheckUsUkAndGermanCertificationsThroughTmdb => '透過 TMDB 檢查美國、英國和德國的認證，並在 Cinemeta 描述中尋找內容線索。檢查共享標題 ID，而不是子詳細資訊。評論保存在此裝置上。';
	@override String get labelCheckMoviesAndShowsOnHome => '在主頁上查看電影和節目';
	@override String get labelCheckThisTitle => '檢查這個標題';
	@override String get labelOnlyVerifiedTitles => '僅經過驗證的標題';
	@override String get labelHideUncheckedTitlesAndConflictingRatingsUntilReviewed => '隱藏未經檢查的標題和衝突的評級，直到經過審核。需要已知年齡。';
	@override String get labelContentLimits => '內容限制';
	@override String get labelMaximumIntensityAllowed => '允許的最大強度';
	@override String get labelUsesYourAssessmentsAndEnglishMetadataCluesUnlabelled => '使用您的評估和英語元數據線索。未標記的場景可能會被錯過。';
	@override String get labelNeedsReview => '需要審查';
	@override String get labelCheckedTitles => '已檢查的標題';
	@override String get labelPyjamas => '睡衣';
	@override String get labelGoodnight => '晚安';
	@override String get labelFinishThisEpisode => '看完這一集';
	@override String get labelRemoveFromKidsRadio => '從兒童廣播中刪除';
	@override String get labelAddToKidsRadioRatingAndLibraryRules => '新增至兒童電台 • 適用評級和圖書館規則';
	@override String get labelRemoveFromAskAParent => '從詢問家長中刪除';
	@override String get labelShowTitleInAskAParent => '在詢問家長中顯示標題';
	@override String get labelRemoveFromLearningHours => '從學習時間中刪除';
	@override String get labelAllowDuringLearningHours => '允許在學習時間內';
	@override String get labelRemoveFromParentPicks => '從家長選擇中刪除';
	@override String get labelSendToParentPicks => '寄給家長精選';
	@override String get labelUnhide => '取消隱藏';
	@override String get labelHide => '隱藏';
	@override String get labelRemoveApproval => '刪除核准';
	@override String get labelApprove => '核准';
	@override String get labelApproveForAllLinkedKids => '批准所有關聯的孩子';
	@override String get labelParentPicks => '家長精選';
	@override String get labelSpace => '太空';
	@override String get labelBecauseYouLove => '因為你喜歡…';
	@override String get labelNewAdventures => '新的冒險';
	@override String get labelCosyStories => '溫馨的故事';
	@override String get labelMadeForYou => '為您打造';
	@override String get labelFastFun => '快速又有趣';
	@override String get labelHeroes => '英雄';
	@override String get labelFairyTales => '童話故事';
	@override String get labelSingAlong => '一起唱';
	@override String get labelRobots => '機器人';
	@override String get labelDragons => '龍';
	@override String get labelMysteries => '謎團';
	@override String get labelSports => '體育運動';
	@override String get labelPirates => '海盜';
	@override String get labelBedtime => '就寢時間';
	@override String get labelTogether => '一起';
	@override String get labelCrown => '皇冠';
	@override String get labelFlower => '花';
	@override String get labelStar => '明星';
	@override String get labelHeadphones => '耳機';
	@override String get labelNone => '無';
	@override String get labelFox => '福斯';
	@override String get labelBear => '熊';
	@override String get labelOwl => '貓頭鷹';
	@override String get labelPanda => '貓熊';
	@override String get labelCat => '貓';
	@override String get labelDog => '狗';
	@override String get labelScaryScenes => '可怕的場景';
	@override String get labelViolence => '暴力';
	@override String get labelStrongLanguage => '強硬的語言';
	@override String get labelMatureThemes => '成熟主題';
	@override String get labelFlashingLights => '閃爍的燈光';
	@override String get labelIntenseScenes => '激烈的場面';
	@override String get labelSexualContent => '色情內容';
	@override String get labelAlcoholAndDrugs => '酒精和藥物';
	@override String get labelMild => '輕度';
	@override String get labelModerate => '中等';
	@override String get labelStrong => '強';
	@override String get labelWatchRequest => '觀看請求';
	@override String get labelIncludingShortEpisodes => '包括短劇';
	@override String get labelSpaceUnknown => '太空未知';
	@override String get labelUnrated => '未評級';
	@override String get labelConnectTmdbInDiscoverForCertifications => '在 Discover 中連接 TMDB 以獲得認證。';
	@override String get labelMovie => '電影';
	@override String welcomeName({required Object name}) => '歡迎您，${name}';
	@override String turnName({required Object name}) => '輪到${name}了';
	@override String passName({required Object name}) => '轉${name}';
	@override String chooseDevice({required Object name}) => '讓${name}選擇';
	@override String voteDevice({required Object name}) => '投票${name}';
	@override String seatCount({required Object count}) => '${count} 已滿 8 個席位';
	@override String voterCount({required Object total, required Object number}) => '${total} 名選民中的 ${number} 名';
	@override String movieCount({required Object number, required Object total}) => '${number} / ${total}';
	@override String pointTotal({required Object score}) => '${score} 點';
	@override String availableTime({required Object count}) => '${count} 分鐘可用';
	@override String minutesShort({required Object count}) => '${count} 分鐘';
	@override String minutesLeft({required Object count}) => '還剩 ${count} 分鐘';
	@override String hoursShort({required Object count}) => '${count}小時';
	@override String cinemaName({required Object name}) => '電影院：${name}';
	@override String becauseTitle({required Object name}) => '因為你看了${name}';
	@override String addCollection({required Object name}) => '添加到${name}';
	@override String removeCollection({required Object name}) => '從 ${name} 中刪除';
	@override String travelTitle({required Object count}) => '下載所選內容 (${count})';
	@override String travelQueue({required Object count}) => '${count} 排隊';
	@override String travelMissing({required Object count}) => '${count} 未排隊。檢查連線、儲存和下載設定。';
	@override String spaceFree({required Object size}) => '${size} 可用';
	@override String spaceSelected({required Object size}) => '${size} 已選';
	@override String checkingTitles({required Object number, required Object total}) => '檢查 ${number} 項（共 ${total} 項）';
	@override String checkedTitles({required Object count}) => '${count} 已檢查';
	@override String failedTitles({required Object count}) => '${count} 不可用';
	@override String cannotOpen({required Object name}) => '無法開啟 ${name}。';
	@override String serverRating({required Object name}) => '伺服器：${name}';
	@override String parentRating({required Object name}) => '家長：${name}';
	@override String contentClues({required Object name}) => '電影元線索：${name}';
	@override String titlesLoaded({required Object count}) => '已載入 ${count} 個標題';
	@override String continueShow({required Object season, required Object episode}) => '繼續 S${season} E${episode}';
	@override String episodeNumber({required Object episode}) => 'E${episode}';
	@override String seasonEpisode({required Object season, required Object episode}) => 'S${season} E${episode}';
	@override String get labelEmotionalDistress => '情緒困擾';
	@override String get labelRooftops => '屋頂';
	@override String get labelMoonrise => '月出';
	@override String get labelSunlitCoast => '陽光海岸';
	@override String get labelAfterglow => '餘輝';
}

// Path: appIcon.names
class _Translations$appIcon$names$zh_Hant extends Translations$appIcon$names$zh {
	_Translations$appIcon$names$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get midnight => '午夜';
	@override String get ember => '餘燼';
	@override String get paper => '紙';
	@override String get oled => '有機發光二極體';
	@override String get line => '線';
	@override String get ocean => '海洋';
	@override String get ultraviolet => '紫外線';
	@override String get matcha => '抹茶';
	@override String get sunset => '日落';
	@override String get gold => '金子';
	@override String get titanium => '鈦';
	@override String get glass => '玻璃';
	@override String get crt => '顯像管';
	@override String get vhs => '錄影帶';
	@override String get synthwave => '合成波';
	@override String get pixel => '像素';
	@override String get neon => '氖';
	@override String get sticker => '貼紙';
	@override String get ticket => '票';
	@override String get pop => '流行音樂';
	@override String get strata => '地層';
	@override String get facet => '刻面';
	@override String get tilde => '波形符';
}

// Path: common.ratingSource
class _Translations$common$ratingSource$zh_Hant extends Translations$common$ratingSource$zh {
	_Translations$common$ratingSource$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get critic => '影評人';
	@override String get audience => '觀眾';
	@override String get imdb => 'IMDb';
	@override String get tmdb => 'TMDB';
	@override String get rottenTomatoes => 'Rotten Tomatoes';
	@override String get simkl => 'Simkl';
	@override String get mal => 'MyAnimeList';
	@override String get anilist => 'AniList';
	@override String get trakt => 'Trakt';
	@override String get rottenTomatoesCritic => 'Rotten Tomatoes 影評人';
	@override String get rottenTomatoesAudience => 'Rotten Tomatoes 觀眾';
	@override String get metacritic => 'Metacritic';
	@override String get letterboxd => 'Letterboxd';
}

// Path: common.mediaKind
class _Translations$common$mediaKind$zh_Hant extends Translations$common$mediaKind$zh {
	_Translations$common$mediaKind$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get movie => '電影';
	@override String get show => '劇集';
	@override String get season => '季';
	@override String get episode => '單集';
	@override String get artist => '藝術家';
	@override String get album => '專輯';
	@override String get track => '曲目';
	@override String get collection => '合集';
	@override String get playlist => '播放清單';
	@override String get clip => '短片';
	@override String get photo => '相片';
	@override String get folder => '資料夾';
}

// Path: supporter.errors
class _Translations$supporter$errors$zh_Hant extends Translations$supporter$errors$zh {
	_Translations$supporter$errors$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get storeUnavailable => '無法購買。檢查您是否已登入商店並且允許在此裝置上進行購買。';
	@override String get productNotFound => '您的商店目前無法購買支持者。';
	@override String get productQueryFailed => '無法加載價格。檢查您的連線並重試。';
	@override String get purchaseFailed => '購買沒有成功。再試一次。';
	@override String get restoreFailed => '無法聯絡商店恢復您的購買。再試一次。';
	@override String get nothingToRestore => '未找到此商店帳戶的支持者購買。';
}

// Path: themeEditor.slots
class _Translations$themeEditor$slots$zh_Hant extends Translations$themeEditor$slots$zh {
	_Translations$themeEditor$slots$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get bg => '背景';
	@override String get surface => '表面';
	@override String get outline => '大綱';
	@override String get text => '文字';
	@override String get textMuted => '次要文本';
	@override String get accent => '口音';
}

// Path: themeEditor.contrast
class _Translations$themeEditor$contrast$zh_Hant extends Translations$themeEditor$contrast$zh {
	_Translations$themeEditor$contrast$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get textOnBg => '背景上的文字';
	@override String get textOnSurface => '表面文字';
	@override String get textMutedOnBg => '背景上的輔助文本';
	@override String get textMutedOnSurface => '表面上的輔助文字';
	@override String get accentOnBg => '背景強調';
	@override String get accentOnSurface => '表面強調';
	@override String get labelOnAccent => '強調按鈕標籤';
}

// Path: hotkeys.actions
class _Translations$hotkeys$actions$zh_Hant extends Translations$hotkeys$actions$zh {
	_Translations$hotkeys$actions$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get playPause => '播放/暫停';
	@override String get volumeUp => '調大音量';
	@override String get volumeDown => '調小音量';
	@override String seekForward({required Object seconds}) => '快進（${seconds} 秒）';
	@override String seekBackward({required Object seconds}) => '快退（${seconds} 秒）';
	@override String get fullscreenToggle => '切換全螢幕';
	@override String get muteToggle => '切換靜音';
	@override String get subtitleToggle => '切換字幕';
	@override String get audioTrackNext => '下一個音軌';
	@override String get subtitleTrackNext => '下一個字幕軌';
	@override String get chapterNext => '下一個章節';
	@override String get chapterPrevious => '上一個章節';
	@override String get episodeNext => '下一集';
	@override String get episodePrevious => '上一集';
	@override String get speedIncrease => '加速播放';
	@override String get speedDecrease => '減速播放';
	@override String get speedReset => '重設速度';
	@override String get zoomIn => '放大';
	@override String get zoomOut => '縮小';
	@override String get zoomReset => '重設縮放';
	@override String get subSeekNext => '跳轉至下一句字幕';
	@override String get subSeekPrev => '跳轉至上一句字幕';
	@override String get shaderToggle => '切換著色器';
	@override String get skipMarker => '跳過片頭/片尾';
	@override String get screenshot => '螢幕截圖';
}

// Path: videoControls.pipErrors
class _Translations$videoControls$pipErrors$zh_Hant extends Translations$videoControls$pipErrors$zh {
	_Translations$videoControls$pipErrors$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get androidVersion => '需要 Android 8.0 或更高版本';
	@override String get iosVersion => '需要 iOS 15.0 或更高版本';
	@override String get permissionDisabled => '子母畫面權限已停用。請在系統設定中啟用。';
	@override String get notSupported => '此裝置不支援子母畫面模式';
	@override String get voSwitchFailed => '無法切換子母畫面的影片輸出';
	@override String get failed => '啟動子母畫面失敗';
	@override String get prepareFailed => '無法準備子母畫面';
	@override String unknown({required Object error}) => '發生錯誤：${error}';
}

// Path: accountPreferences.groups
class _Translations$accountPreferences$groups$zh_Hant extends Translations$accountPreferences$groups$zh {
	_Translations$accountPreferences$groups$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get audioAndSubtitles => '音訊與字幕';
	@override String get libraryDisplay => '媒體庫';
	@override String get personalMedia => '個人媒體';
}

// Path: accountPreferences.subtitleModes
class _Translations$accountPreferences$subtitleModes$zh_Hant extends Translations$accountPreferences$subtitleModes$zh {
	_Translations$accountPreferences$subtitleModes$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get none => '手動選擇';
	@override String get noneDescription => '絕不自行開啟字幕。';
	@override String get defaultMode => '遵循軌道旗標';
	@override String get defaultModeDescription => '使用每個字幕軌上儲存的預設與強制旗標。';
	@override String get always => '一律啟用';
	@override String get alwaysDescription => '只要有偏好語言的字幕軌就自動開啟。';
	@override String get onlyForced => '僅強制字幕';
	@override String get onlyForcedDescription => '僅載入標記為強制的軌道。';
	@override String get smart => '外語配音時顯示';
	@override String get smartDescription => '僅在音訊為其他語言時開啟字幕。';
}

// Path: accountPreferences.subtitleAccessibilityOptions
class _Translations$accountPreferences$subtitleAccessibilityOptions$zh_Hant extends Translations$accountPreferences$subtitleAccessibilityOptions$zh {
	_Translations$accountPreferences$subtitleAccessibilityOptions$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get preferNonSdh => '偏好非 SDH 字幕';
	@override String get preferSdh => '偏好 SDH 字幕';
	@override String get onlySdh => '僅 SDH 字幕';
	@override String get onlyNonSdh => '僅非 SDH 字幕';
}

// Path: accountPreferences.forcedSubtitleOptions
class _Translations$accountPreferences$forcedSubtitleOptions$zh_Hant extends Translations$accountPreferences$forcedSubtitleOptions$zh {
	_Translations$accountPreferences$forcedSubtitleOptions$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get preferNonForced => '偏好非強制字幕';
	@override String get preferForced => '偏好強制字幕';
	@override String get onlyForced => '僅強制字幕';
	@override String get onlyNonForced => '僅非強制字幕';
}

// Path: accountPreferences.watchedIndicatorOptions
class _Translations$accountPreferences$watchedIndicatorOptions$zh_Hant extends Translations$accountPreferences$watchedIndicatorOptions$zh {
	_Translations$accountPreferences$watchedIndicatorOptions$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get none => '從不';
	@override String get moviesAndShows => '電影與影集';
	@override String get movies => '僅電影';
	@override String get shows => '僅影集';
}

// Path: accountPreferences.mediaReviewsOptions
class _Translations$accountPreferences$mediaReviewsOptions$zh_Hant extends Translations$accountPreferences$mediaReviewsOptions$zh {
	_Translations$accountPreferences$mediaReviewsOptions$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get usersAndCritics => '使用者與影評人';
	@override String get usersOnly => '僅使用者';
	@override String get criticsOnly => '僅影評人';
	@override String get nobody => '隱藏';
}

// Path: discover.person
class _Translations$discover$person$zh_Hant extends Translations$discover$person$zh {
	_Translations$discover$person$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get born => '出生';
	@override String get died => '死了';
	@override String get birthplace => '出生地';
	@override String dateWithAge({required Object date, required Object age}) => '${date}（年齡${age}）';
	@override String dateWithAgeAtDeath({required Object date, required Object age}) => '${date}（舊${age}）';
}

// Path: libraries.tabs
class _Translations$libraries$tabs$zh_Hant extends Translations$libraries$tabs$zh {
	_Translations$libraries$tabs$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get recommended => '推薦';
	@override String get browse => '瀏覽';
	@override String get collections => '收藏集';
	@override String get playlists => '播放清單';
}

// Path: libraries.groupings
class _Translations$libraries$groupings$zh_Hant extends Translations$libraries$groupings$zh {
	_Translations$libraries$groupings$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '分組';
	@override String get all => '全部';
	@override String get movies => '電影';
	@override String get shows => '影集';
	@override String get seasons => '季';
	@override String get episodes => '集';
	@override String get artists => '演出者';
	@override String get albums => '專輯';
	@override String get tracks => '曲目';
	@override String get folders => '資料夾';
}

// Path: libraries.filterCategories
class _Translations$libraries$filterCategories$zh_Hant extends Translations$libraries$filterCategories$zh {
	_Translations$libraries$filterCategories$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get genre => '類型';
	@override String get year => '年份';
	@override String get contentRating => '分級';
	@override String get tag => '標籤';
	@override String get unwatched => '未觀看';
	@override String get unplayed => '未播放';
	@override String get favorites => '我的最愛';
	@override String get filePath => '文件路徑';
}

// Path: libraries.sortLabels
class _Translations$libraries$sortLabels$zh_Hant extends Translations$libraries$sortLabels$zh {
	_Translations$libraries$sortLabels$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '標題';
	@override String get dateAdded => '新增日期';
	@override String get releaseDate => '發行日期';
	@override String get rating => '評分';
	@override String get communityRating => '社群評分';
	@override String get criticRating => '影評人評分';
	@override String get userRating => '使用者評分';
	@override String get datePlayed => '播放日期';
	@override String get playCount => '播放次數';
	@override String get productionYear => '製作年份';
	@override String get runtime => '片長';
	@override String get officialRating => '官方分級';
	@override String get premiereDate => '首映日期';
	@override String get startDate => '開始日期';
	@override String get airTime => '播出時間';
	@override String get studio => '工作室';
	@override String get random => '隨機';
	@override String get dateShared => '分享日期';
	@override String get latestEpisodeAirDate => '最新一集播出日期';
	@override String get lastEpisodeDateAdded => '最新一集新增日期';
	@override String get dateDownloaded => '下載日期';
	@override String get size => '大小';
	@override String get library => '媒體庫';
}

// Path: libraries.advancedFilters
class _Translations$libraries$advancedFilters$zh_Hant extends Translations$libraries$advancedFilters$zh {
	_Translations$libraries$advancedFilters$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get include => '包括';
	@override String get exclude => '排除';
	@override String get any => '任何';
	@override String get yes => '是的';
	@override String get no => '不';
	@override String not({required Object value}) => '不是 ${value}';
	@override String valueCount({required Object count}) => '已選擇 ${count}';
	@override String valueCountExcluded({required Object count}) => '${count} 排除';
	@override String get searchValues => '搜尋值';
	@override String get noValues => '無值';
	@override String get matchContains => '包含';
	@override String get matchNotContains => '不包含';
	@override String get matchIs => '是';
	@override String get matchIsNot => '不是';
	@override String get matchBeginsWith => '開始於';
	@override String get matchEndsWith => '結束於';
	@override String get textHint => '鍵入要匹配的內容';
	@override String get from => '從';
	@override String get to => '到';
	@override String range({required Object from, required Object to}) => '${from} 至 ${to}';
	@override String atLeast({required Object value}) => '${value} 以上';
	@override String atMost({required Object value}) => '至${value}';
	@override String dateLastDays({required Object count}) => '最後 ${count} 天';
	@override String get dateLastYear => '去年';
	@override String dateOlderThanDays({required Object count}) => '早於 ${count} 天';
	@override String get dateOlderThanYear => '一歲以上';
}

// Path: explore.rows
class _Translations$explore$rows$zh_Hant extends Translations$explore$rows$zh {
	_Translations$explore$rows$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get watchlist => '待看清單';
	@override String get recommendedMovies => '推薦電影';
	@override String get recommendedShows => '推薦影集';
	@override String get trendingMovies => '近期熱門電影';
	@override String get trendingShows => '近期熱門影集';
	@override String get popularMovies => '熱門電影';
	@override String get popularShows => '熱門影集';
	@override String get trendingAnime => '近期熱門動畫';
	@override String get suggestedAnime => '推薦動畫';
	@override String get airingAnime => '熱門連載動畫';
	@override String get popularAnime => '最受歡迎的動畫';
	@override String get trending => '趨勢';
	@override String get comingSoon => '即將上線';
	@override String get upcomingMovies => '即將上映的電影';
	@override String get upcomingShows => '即將播出的影集';
}

// Path: explore.status
class _Translations$explore$status$zh_Hant extends Translations$explore$status$zh {
	_Translations$explore$status$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get airing => '播出中';
	@override String get ended => '已完結';
	@override String get canceled => '已取消';
	@override String get upcoming => '即將上線';
}

// Path: explore.badge
class _Translations$explore$badge$zh_Hant extends Translations$explore$badge$zh {
	_Translations$explore$badge$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String rankPopular({required Object n}) => '#${n} 熱門';
	@override String rankAiring({required Object n}) => '#${n} 播出中';
	@override String rankRated({required Object n}) => '#${n} 高分';
	@override String rankTrending({required Object n}) => '#${n} 趨勢';
	@override String rankSeasonal({required Object n, required Object season}) => '#${n} · ${season}';
	@override String watchingNow({required Object n}) => '${n} 觀看中';
	@override String get available => '可觀看';
	@override String get partiallyAvailable => '部分可觀看';
	@override String get availableIn4k => '4K 可觀看';
	@override String get requested => '已提出請求';
	@override String get pendingApproval => '等待核准';
	@override String get processing => '處理中';
	@override String get declined => '已拒絕';
	@override String get requestFailed => '請求失敗';
	@override String get requested4k => '已請求 4K';
	@override String seasonsAvailable({required Object available, required Object total}) => '${available}/${total} 季';
	@override String nextEpisodeIn({required Object episode, required Object duration}) => '第 ${episode} 集 ${duration} 後播出';
	@override String nextAiringIn({required Object duration}) => '${duration} 後播出';
	@override String episodesShort({required Object n}) => '${n} 集';
	@override String minutesPerEpisode({required Object n}) => '每集 ${n} 分鐘';
	@override String get adult => '18+';
}

// Path: explore.stats
class _Translations$explore$stats$zh_Hant extends Translations$explore$stats$zh {
	_Translations$explore$stats$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String listed({required Object n}) => '${n} 人已收錄';
	@override String viewersDay({required Object n}) => '今日 ${n} 人觀看';
	@override String viewersWeek({required Object n}) => '本週 ${n} 人觀看';
	@override String viewersMonth({required Object n}) => '本月 ${n} 人觀看';
	@override String viewersYear({required Object n}) => '今年 ${n} 人觀看';
	@override String viewersAllTime({required Object n}) => '累計 ${n} 人觀看';
	@override String planning({required Object n}) => '${n} 人打算觀看';
	@override String favorited({required Object n}) => '${n} 人收藏';
	@override String dropRate({required Object percent}) => '${percent} 的人棄番';
	@override String comments({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '${n} 評論',
		other: '${n} 則留言',
	);
	@override String votes({required Object n}) => '${n} 票';
	@override String watching({required Object n}) => '${n} 人正在觀看';
	@override String completed({required Object n}) => '${n} 人已看完';
	@override String onHold({required Object n}) => '${n} 人擱置中';
	@override String dropped({required Object n}) => '${n} 人棄番';
}

// Path: explore.season
class _Translations$explore$season$zh_Hant extends Translations$explore$season$zh {
	_Translations$explore$season$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get winter => '冬季';
	@override String get spring => '春季';
	@override String get summer => '夏季';
	@override String get fall => '秋季';
	@override String withYear({required Object season, required Object year}) => '${season} ${year} 年';
}

// Path: explore.format
class _Translations$explore$format$zh_Hant extends Translations$explore$format$zh {
	_Translations$explore$format$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get tv => 'TV';
	@override String get tvShort => 'TV 短片';
	@override String get movie => '電影';
	@override String get special => '特別篇';
	@override String get ova => 'OVA';
	@override String get ona => 'ONA';
	@override String get music => '音樂';
	@override String get other => '其他';
}

// Path: explore.sourceMaterial
class _Translations$explore$sourceMaterial$zh_Hant extends Translations$explore$sourceMaterial$zh {
	_Translations$explore$sourceMaterial$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get original => '原創';
	@override String get manga => '漫畫';
	@override String get lightNovel => '輕小說';
	@override String get novel => '小說';
	@override String get visualNovel => '視覺小說';
	@override String get game => '遊戲';
	@override String get webComic => '網路漫畫';
	@override String get musicRelease => '音樂';
	@override String get otherMedia => '其他';
}

// Path: explore.creditRole
class _Translations$explore$creditRole$zh_Hant extends Translations$explore$creditRole$zh {
	_Translations$explore$creditRole$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get actor => '演員';
	@override String get director => '導演';
	@override String get writer => '編劇';
	@override String get producer => '製作人';
	@override String get creator => '原作者';
	@override String get composer => '作曲家';
}

// Path: explore.relation
class _Translations$explore$relation$zh_Hant extends Translations$explore$relation$zh {
	_Translations$explore$relation$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get prequel => '前傳';
	@override String get sequel => '續集';
	@override String get sideStory => '外傳';
	@override String get spinOff => '衍生作品';
	@override String get alternativeVersion => '其他版本';
	@override String get summary => '總集篇';
	@override String get parentStory => '原作';
	@override String get adaptation => '改編';
	@override String get other => '相關';
}

// Path: explore.detail
class _Translations$explore$detail$zh_Hant extends Translations$explore$detail$zh {
	_Translations$explore$detail$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get originalTitle => '原始標題';
	@override String get alsoKnownAs => '又名';
	@override String get studios => '製作公司';
	@override String get country => '國家';
	@override String get language => '語言';
	@override String get released => '發行日期';
	@override String get physicalRelease => '光碟發行';
	@override String get ended => '已完結';
	@override String addedOn({required Object date}) => '新增於 ${date}';
	@override String get yourRating => '您的評分';
	@override String get budget => '預算';
	@override String get revenue => '票房';
	@override String get contentAdvisory => '年齡分級';
	@override String get tags => '標籤';
	@override String get revealSpoilerTags => '顯示劇透標籤';
	@override String get links => '連結';
	@override String get watchOn => '觀看平台';
	@override String get watchTrailer => '觀看預告片';
	@override String openOn({required Object site}) => '在 ${site} 開啟';
	@override String get crew => '幕後團隊';
	@override String get ratings => '評分';
	@override String get schedule => '播出時間';
	@override String recommendedByUsers({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '${n}用戶推薦',
		other: '${n} 位使用者推薦',
	);
	@override String recommendedBy({required Object who}) => '由 ${who} 推薦';
	@override String favoritedBy({required Object who}) => '由 ${who} 收藏';
	@override String unairedEpisodes({required Object n}) => '尚有 ${n} 集未播出';
	@override String recommendedByPercent({required Object percent}) => '${percent} 的觀眾推薦';
	@override String get relatedTitles => '相關作品';
	@override String get background => '背景介紹';
}

// Path: liveTv.recordSettings
class _Translations$liveTv$recordSettings$zh_Hant extends Translations$liveTv$recordSettings$zh {
	_Translations$liveTv$recordSettings$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get startEarly => '提早開始（秒）';
	@override String get endLate => '延後結束（秒）';
	@override String get newOnly => '僅新劇集';
	@override String get anyChannel => '在任何頻道錄影';
	@override String get anyTime => '在任何時間錄影';
	@override String get skipInLibrary => '略過媒體庫中已有的劇集';
	@override String get keepUpTo => '要保留的劇集數';
	@override String get keepUpToHint => '0 表示保留所有劇集';
}

// Path: music.discography
class _Translations$music$discography$zh_Hant extends Translations$music$discography$zh {
	_Translations$music$discography$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get singlesAndEps => '單曲與 EP';
	@override String get live => '現場';
	@override String get compilations => '合輯';
}

// Path: watchTogether.notices
class _Translations$watchTogether$notices$zh_Hant extends Translations$watchTogether$notices$zh {
	_Translations$watchTogether$notices$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String pressedPlay({required Object name}) => '${name} 按下播放';
	@override String get playbackStarted => '播放開始';
	@override String paused({required Object name}) => '${name} 暫停了播放';
	@override String get playbackPaused => '播放暫停';
	@override String jumpedTo({required Object name, required Object position}) => '${name} 跳轉至 ${position}';
	@override String roomJumpedTo({required Object position}) => '跳轉至${position}';
	@override String changedSpeed({required Object name, required Object speed}) => '${name} 將速度設為 ${speed}';
	@override String speedChanged({required Object speed}) => '速度設定為 ${speed}';
	@override String startedMedia({required Object name, required Object title}) => '${name} 啟動 ${title}';
	@override String mediaStarted({required Object title}) => '現在玩${title}';
	@override String stoppedMedia({required Object name}) => '${name} 停止了視頻';
	@override String get mediaStopped => '影片停止了';
	@override String waitingFor({required Object name}) => '正在等待 ${name}…';
	@override String get waitingForSomeone => '等待有人追上...';
	@override String get finished => '完成的';
	@override String hostChangedTo({required Object name}) => '${name} 現在是主持人';
	@override String get youAreNowHost => '您現在是主持人';
	@override String joined({required Object name}) => '${name} 已加入';
	@override String left({required Object name}) => '${name} 已離開';
	@override String get controlRefused => '只有主機可以控製播放';
	@override String get searchFailed => '部分伺服器無法搜尋房間視頻';
	@override String get playBlocked => '按播放開始';
	@override String get shareFailed => '無法與房間分享此視頻';
	@override String get notShared => '下載的影片不會與房間共享';
	@override String get openFailed => '無法打開房間視頻';
}

// Path: watchTogether.ended
class _Translations$watchTogether$ended$zh_Hant extends Translations$watchTogether$ended$zh {
	_Translations$watchTogether$ended$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get ended => '主持人結束了房間';
	@override String get kicked => '你已被移出房間';
	@override String get expired => '房間已過期';
	@override String get replaced => '您在另一台裝置上加入了此房間';
	@override String get lost => '與房間失去連接';
}

// Path: watchTogether.errors
class _Translations$watchTogether$errors$zh_Hant extends Translations$watchTogether$errors$zh {
	_Translations$watchTogether$errors$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get invalidCode => '這不是房間代碼。代碼有 6 個字母和數字，不含 0、1、I、L 或 O。';
	@override String get roomNotFound => '沒有房間有該代碼。可能已經結束了。';
	@override String get roomFull => '那個房間已經滿了。';
	@override String get roomLocked => '主人鎖了那個房間。';
	@override String get relayFull => '一起觀看現在很忙。稍後再試。';
	@override String get unreachable => '無法到達「一起觀看」中繼。檢查您的連線。';
	@override String get rateLimited => '嘗試次數太多。稍等片刻，然後再試一次。';
	@override String get clientBlocked => '此版本的Luroka不能使用繼電器。更新應用程式。';
	@override String get forbidden => '只有主人才能做到這一點。';
	@override String get notInRoom => '你們不在一個房間裡。';
	@override String get alreadyInRoom => '你已經在一個房間裡了。';
	@override String get resumeFailed => '無法重新加入房間。';
	@override String get unsupported => '中繼不支援此功能。';
	@override String get generic => '出了點問題。再試一次。';
}

// Path: downloads.backgroundWarning
class _Translations$downloads$backgroundWarning$zh_Hant extends Translations$downloads$backgroundWarning$zh {
	_Translations$downloads$backgroundWarning$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get bannerBlocked => '離開應用程式後，下載將會停止';
	@override String get bannerDegraded => '背景下載可能受限';
	@override String get bannerAction => '詳細資料';
	@override String get sheetTitle => '背景下載遭到封鎖';
	@override String get sheetTitleDegraded => '背景下載可能受限';
	@override String get sheetIntro => 'Android 正在阻止 Luroka 在背景穩定下載。';
	@override String get sheetIntroDegraded => '你的裝置限制了 Luroka 可在背景下載的時機。';
	@override String get reasonBackgroundRestricted => 'Luroka 的背景使用受限。請將其電池用量或背景使用設定為「無限制」。';
	@override String get reasonStandbyRestricted => 'Android 已將 Luroka 設為受限待命狀態。請將電池用量設為「無限制」。';
	@override String get reasonDownloadChannelBlocked => '下載通知已關閉，因此可能無法查看進度或使用控制項。';
	@override String get reasonNotificationsDisabled => '通知已關閉。在 Android 13 或更新版本中，長時間背景下載需要啟用通知。';
	@override String get reasonDataSaver => '已開啟數據節省模式，因此系統會封鎖使用行動數據的背景下載。透過 Wi-Fi 下載應仍可正常執行。';
	@override String get reasonOemUnknown => 'Luroka 在背景執行時，下載屢次停止。請檢查 Luroka 的電池用量或背景使用設定。';
	@override String get openSettings => '開啟設定';
	@override String get stillNotWorking => '裝置專屬說明';
	@override String get stillNotWorkingDescription => '查看適用於你裝置的步驟；若問題持續發生，也可從設定 › 查看日誌傳送日誌。';
	@override String get dialogTitle => '下載可能無法完成';
	@override String get dialogDownloadAnyway => '仍要下載';
	@override String get dialogFixFirst => '先修正設定';
	@override String get statusTile => '背景下載';
	@override String get statusOk => '可在背景執行';
	@override String get statusBlocked => '遭系統設定封鎖';
	@override String get statusDegraded => '受系統設定限制';
	@override String get statusUnknown => '尚未檢查';
	@override String get settingsUnavailable => '無法在這部裝置上開啟系統設定';
	@override String get linkUnavailable => '無法在這部裝置上開啟 dontkillmyapp.com';
}

// Path: downloads.groupings
class _Translations$downloads$groupings$zh_Hant extends Translations$downloads$groupings$zh {
	_Translations$downloads$groupings$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get library => '媒體庫';
	@override String get collections => '收藏';
}

// Path: companionRemote.session
class _Translations$companionRemote$session$zh_Hant extends Translations$companionRemote$session$zh {
	_Translations$companionRemote$session$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get startingServer => '正在啟動遠端伺服器…';
	@override String get hostAddress => '主機位址';
	@override String get connected => '已連線';
	@override String get serverRunning => '遠端伺服器已啟動';
	@override String get serverStopped => '遠端伺服器已停止';
	@override String get serverRunningDescription => '區域網路中的行動裝置可以連線至此應用程式';
	@override String get serverStoppedDescription => '啟動伺服器以允許行動裝置連線';
	@override String get usePhoneToControl => '使用行動裝置控制此應用程式';
	@override String get startServer => '啟動伺服器';
	@override String get stopServer => '停止伺服器';
	@override String get minimize => '最小化';
	@override String get manualAddressHint => '手動連線位址：';
}

// Path: companionRemote.pairing
class _Translations$companionRemote$pairing$zh_Hant extends Translations$companionRemote$pairing$zh {
	_Translations$companionRemote$pairing$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get discoveryDescription => '使用相同 Plex 帳戶的 Luroka 裝置會顯示在此處';
	@override String get hostAddressHint => '192.168.1.100:48632';
	@override String get connecting => '正在連線…';
	@override String get searchingForDevices => '正在搜尋裝置…';
	@override String get noDevicesFound => '在區域網路上找不到裝置';
	@override String get noDevicesHint => '請在電腦上開啟 Luroka，並確認兩台裝置使用相同的 Wi-Fi 網路';
	@override String get availableDevices => '可用裝置';
	@override String get manualConnection => '手動連線';
	@override String get cryptoInitFailed => '無法啟動安全連線。請先登入 Plex。';
	@override String get validationHostRequired => '請輸入主機位址';
	@override String get validationHostFormat => '格式必須為 IP 位址:連接埠（例如 192.168.1.100:48632）';
	@override String get connectionTimedOut => '連線逾時。請確認兩台裝置都使用相同網路。';
	@override String get sessionNotFound => '找不到裝置。請確認主機上已啟動 Luroka。';
	@override String get authFailed => '驗證失敗。兩台裝置需要登入相同的 Plex 帳戶。';
	@override String failedToConnect({required Object error}) => '連線失敗：${error}';
}

// Path: companionRemote.remote
class _Translations$companionRemote$remote$zh_Hant extends Translations$companionRemote$remote$zh {
	_Translations$companionRemote$remote$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get disconnectConfirm => '是否要中斷遠端連線工作階段？';
	@override String get reconnecting => '重新連線中…';
	@override String attemptOf({required Object current}) => '第 ${current} 次嘗試，共 5 次';
	@override String get retryNow => '立即重試';
	@override String get tabRemote => '遙控';
	@override String get tabPlay => '播放';
	@override String get tabMore => '更多';
	@override String get menu => '選單';
	@override String get tabNavigation => '分頁導覽';
	@override String get tabDiscover => '發現';
	@override String get tabLibraries => '媒體庫';
	@override String get tabSearch => '搜尋';
	@override String get tabDownloads => '下載';
	@override String get tabSettings => '設定';
	@override String get previous => '上一個';
	@override String get playPause => '播放/暫停';
	@override String get next => '下一個';
	@override String get seekBack => '後退';
	@override String get stop => '停止';
	@override String get seekForward => '前進';
	@override String get volume => '音量';
	@override String get volumeDown => '調小';
	@override String get volumeUp => '調大';
	@override String get fullscreen => '全螢幕';
	@override String get subtitles => '字幕';
	@override String get audio => '音訊';
	@override String get searchHint => '在電腦版上搜尋…';
}

// Path: companionRemote.errors
class _Translations$companionRemote$errors$zh_Hant extends Translations$companionRemote$errors$zh {
	_Translations$companionRemote$errors$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get noNetworkInterface => '找不到網路介面';
	@override String get authenticationFailed => '身分驗證失敗';
	@override String serverStartFailed({required Object error}) => '無法啟動遠端伺服器：${error}';
	@override String commandFailed({required Object error}) => '無法傳送遠端指令：${error}';
	@override String get joinTimedOut => '加入工作階段逾時';
	@override String get failedToConnectAnyAddress => '無法連線至任何位址';
	@override String connectionLostAfterAttempts({required Object attempts}) => '嘗試 ${attempts} 次後連線中斷';
	@override String get connectionLost => '連線已中斷';
}

// Path: services.names
class _Translations$services$names$zh_Hant extends Translations$services$names$zh {
	_Translations$services$names$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get mal => 'MyAnimeList';
	@override String get anilist => 'AniList';
	@override String get simkl => 'Simkl';
	@override String get seerr => 'Seerr';
	@override String get mdblist => 'MDBList';
}

// Path: services.simklReconnect
class _Translations$services$simklReconnect$zh_Hant extends Translations$services$simklReconnect$zh {
	_Translations$services$simklReconnect$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '重新連接 Simkl';
	@override String get subtitle => 'Simkl 正在停用此連線使用的登入方法。重新連線會開啟 simkl.com 以批准 Luroka — Luroka 永遠不會看到您的密碼。您的觀看歷史記錄保留在 Simkl 上。';
}

// Path: services.deviceCode
class _Translations$services$deviceCode$zh_Hant extends Translations$services$deviceCode$zh {
	_Translations$services$deviceCode$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String title({required Object service}) => '在 ${service} 啟用 Luroka';
	@override String get instructions => '掃描 QR 碼，或前往下方網址並輸入此代碼：';
	@override String openToActivate({required Object service}) => '開啟 ${service} 進行啟用';
	@override String get copyCode => '複製啟用代碼';
	@override String get waitingForAuthorization => '等待授權中…';
	@override String get codeCopied => '代碼已複製';
}

// Path: services.oauthProxy
class _Translations$services$oauthProxy$zh_Hant extends Translations$services$oauthProxy$zh {
	_Translations$services$oauthProxy$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String title({required Object service}) => '登入 ${service}';
	@override String get body => '掃描 QR 碼，或在任何裝置上開啟該網址。';
	@override String openToSignIn({required Object service}) => '開啟 ${service} 進行登入';
}

// Path: services.pendingAuth
class _Translations$services$pendingAuth$zh_Hant extends Translations$services$pendingAuth$zh {
	_Translations$services$pendingAuth$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get copyUrl => '複製登入 URL';
	@override String get urlCopied => 'URL 已複製';
}

// Path: services.libraryFilter
class _Translations$services$libraryFilter$zh_Hant extends Translations$services$libraryFilter$zh {
	_Translations$services$libraryFilter$zh_Hant._(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '媒體庫篩選';
	@override String get subtitleAllSyncing => '同步所有媒體庫';
	@override String get subtitleNoneSyncing => '不同步任何內容';
	@override String subtitleBlocked({required Object count}) => '已封鎖 ${count} 個';
	@override String subtitleAllowed({required Object count}) => '已允許 ${count} 個';
	@override String get mode => '篩選模式';
	@override String get modeBlacklist => '黑名單（排除）';
	@override String get modeWhitelist => '白名單（僅限）';
	@override String get modeHintBlacklist => '同步下方未勾選的所有媒體庫。';
	@override String get modeHintWhitelist => '僅同步下方已勾選的媒體庫。';
	@override String get libraries => '媒體庫';
	@override String get noLibraries => '沒有可用的媒體庫';
}

/// The flat map containing all translations for locale <zh-Hant>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsZhHant {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'tonight.title' => '今晚要看什麼？',
			'tonight.shortcut' => '從你的媒體庫挑選最多三部尚未看過的電影。',
			'tonight.length' => '可用時間',
			'tonight.anyLength' => '不限片長',
			'tonight.minutes' => ({required Object value}) => '${value}分鐘',
			'tonight.upTo' => ({required Object value}) => '不超過${value}',
			'tonight.genres' => '類型',
			'tonight.anyGenre' => '不限類型',
			'tonight.matchAnyGenre' => '符合任一已選類型的電影都可納入候選。',
			'tonight.noGenres' => '所選媒體庫沒有類型資訊。',
			'tonight.genreFailed' => '無法載入類型。請關閉選單後再試一次。',
			'tonight.animation' => '動畫',
			'tonight.includeAnimation' => '包含動畫',
			'tonight.noAnimation' => '排除動畫',
			'tonight.animationOnly' => '僅限動畫',
			'tonight.shortlist' => '今晚的候選片單',
			'tonight.more' => '再顯示三部',
			'tonight.newSample' => '繼續搜尋',
			'tonight.noMore' => '沒有更多結果',
			'tonight.noMatches' => '沒有符合條件的未看電影。請變更類型或選擇較長時間。',
			'tonight.noSampleMatches' => '這批候選沒有符合條件的電影。請變更篩選條件或繼續搜尋。',
			'tonight.unavailable' => '此個人檔案已無法使用這些推薦。',
			'tonight.timeToSpare' => ({required Object duration}) => '還剩${duration}',
			'tonight.details' => '詳細資料',
			'tonight.swap' => '換掉這部',
			'mobileLibrary.pickerSubtitle' => '選擇要探索的集合',
			'mobileLibrary.searchLibraries' => '搜尋圖書館',
			'mobileLibrary.noLibraries' => '沒有匹配的庫',
			'mobileLibrary.ascending' => '升序',
			'mobileLibrary.descending' => '降序',
			'mobileLibrary.sort' => '種類',
			'mobileLibrary.unwatchedCount' => ({required Object count}) => '${count} 未觀看影集',
			'mobileLibrary.latestEpisode' => '最新一集',
			'profileStartup.autoLogin' => '打開上次使用的設定文件',
			'profileStartup.autoLoginHint' => '當不需要 PIN 時自動開啟最後一個設定檔。',
			'profileStartup.allowKidsExit' => '允許不輸入家長 PIN 即可離開兒童個人檔案',
			'profileStartup.allowKidsExitHint' => '孩子無須輸入家長 PIN，即可切換至其他個人檔案。個人檔案 PIN 仍會生效。',
			'profileStartup.chooseKidsConnection' => '選擇不同的帳戶或伺服器',
			'profileStartup.chooseKidsConnectionHint' => '儲存後，連接一個單獨的帳戶或從另一個設定檔中選擇連接。',
			'subtitleUpload.fromPhone' => '從手機傳送 SRT（QR Code）',
			'subtitleUpload.deviceHint' => '使用 Emby 時，字幕只會儲存在這部裝置上。',
			'subtitleUpload.deviceSaved' => '字幕已儲存在這部裝置上。請重新開啟影片，並在「字幕」中選取。',
			'subtitleUpload.phoneFile' => '請選擇 SRT 檔案（最大 5 MB）。',
			'subtitleUpload.phoneReceived' => '電視已收到檔案。請在電視上查看結果。',
			'subtitleUpload.phoneFailed' => '傳送失敗。請檢查檔案、Wi-Fi 連線和電視上的 QR Code。',
			'subtitleUpload.chooseFile' => '上傳字幕文件',
			'subtitleUpload.language' => ({required Object name}) => 'Language: ${name}',
			'subtitleUpload.localFile' => 'Choose file',
			'subtitleUpload.qrInstructions' => 'Scan with your phone’s camera. Keep both devices on the same local network and choose an .srt file up to 5 MB.',
			'subtitleUpload.qrExpired' => 'This QR code has expired. Get a new code to try again.',
			'subtitleUpload.qrNetworkError' => 'Couldn’t open a transfer on this network. Check your TV’s connection and try again.',
			'subtitleUpload.newQrCode' => 'Get a new code',
			'subtitleUpload.applied' => 'Subtitle uploaded and selected.',
			'subtitleUpload.notApplied' => 'Subtitle uploaded, but couldn’t activate it yet. Check Subtitles after the server refreshes.',
			'subtitleUpload.hint' => '從這部裝置選擇：SRT、ASS、SSA 或 VTT，最大 5 MB。',
			'subtitleUpload.success' => '字幕已上傳至伺服器。當伺服器刷新該項目時它將出現。',
			'subtitleUpload.failed' => '無法上傳字幕。檢查檔案和伺服器權限。',
			'personSpotlight.inYourLibraries' => '在你的圖書館裡',
			'personSpotlight.libraryTitles' => ({required Object n}) => '在您的圖書館中 · ${n} 標題',
			'personSpotlight.readBiography' => '閱讀傳記',
			'personSpotlight.newestFirst' => '最新的優先',
			'personSpotlight.oldestFirst' => '最老的在前',
			'personSpotlight.titleAscending' => '標題 A-Z',
			'personSpotlight.sortTitles' => '排序電影作品',
			'personSpotlight.unwatchedEpisodes' => ({required Object n}) => '${n} 未觀看影集',
			'personSpotlight.copies' => ({required Object n}) => '${n} 庫副本',
			'personSpotlight.versions' => ({required Object n}) => '${n} 檔案版本',
			'personSpotlight.retryTitles' => '無法載入所有標題。重試',
			'detailExtras.onlineVideos' => '預告片和附加內容',
			'detailExtras.reviews' => '評論',
			'detailExtras.readReview' => '閱讀完整評論',
			'detailExtras.directedBy' => ({required Object name}) => '更多 ${name} 導演',
			'detailExtras.startingPlayback' => '正在開始播放…',
			'detailExtras.switchingPlayer' => '正在切換播放器…',
			'detailExtras.exitTrailer' => '確定要離開預告片嗎？',
			'detailExtras.tryingAlternate' => '正在嘗試其他影片…',
			'detailExtras.previewUnavailable' => '該預覽無法播放。您可以在其原始應用程式中打開它。',
			'detailExtras.openExternally' => '打開原始視頻',
			'favoriteAvailability.availableCount' => ({required Object count}) => '有 ${count} 個收藏的項目現已可觀看',
			'favoriteAvailability.viewFavorites' => '查看收藏',
			'favoriteAvailability.available' => '此收藏現已在所選媒體庫中可用。',
			'favoriteAvailability.newEpisodes' => ({required Object count}) => '新上線的集數：${count}',
			'mobileUi.readMore' => '閱讀更多',
			'mobileUi.readLess' => '顯示較少',
			'mobileUi.playbackTools' => '播放選項',
			'mobileUi.streamingQuality' => '串流品質',
			'mobileUi.fileVersions' => '檔案版本',
			'mobileUi.qualityAndVersions' => '串流品質和檔案版本',
			'mobileUi.hidePlaybackTools' => '隱藏播放工具',
			'mobileUi.remaining' => ({required Object time}) => '${time} 左',
			'mobileUi.endsAt' => ({required Object time}) => '結束於 ${time}',
			'mobileUi.collection' => '你的收藏',
			'mobileUi.nowPlaying' => '正在播放',
			'mobileUi.popularLibrary' => '在您的圖書館中很受歡迎',
			'mobileUi.weeklyLibrary' => '本週您圖書館的熱門內容',
			'family.title' => '個人資料和家庭',
			'family.yourPeople' => '你的人',
			'family.manageHint' => '管理此設備上的人員、兒童的安全和觀看活動。',
			'family.people' => '人們',
			'family.peopleCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '${n}​人', other: '${n}人', ), 
			'family.kidsCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '${n}​子', other: '${n} 兒童', ), 
			'family.you' => '你',
			'family.adult' => '成人',
			'family.child' => '孩子',
			'family.adultTeen' => '成人或青少年',
			'family.adultHint' => '他們自己的設定檔、可選設定檔 PIN 和他們自己的伺服器連線。',
			'family.childHint' => '年齡限制、安全的媒體庫和適合兒童的介面。家長 PIN 可保護這些設定。',
			'family.upToAge' => ({required Object age}) => '至年齡 ${age}',
			'family.allAges' => '所有年齡段',
			'family.switchProfile' => '切換設定檔',
			'family.switchHint' => '選擇誰在觀看。管理一個人並不改變個人資料。',
			'family.addPerson' => '新增人員',
			'family.addChild' => '添加孩子',
			'family.addHint' => '在此裝置上建立成人、青少年或兒童的個人資料。',
			'family.emptyPeople' => '為與您一起觀看的每個人騰出空間。',
			'family.emptyKids' => '還沒有孩子的個人資料。增加一個孩子來選擇年齡限制和安全圖書館。',
			'family.safety' => '兒童與安全',
			'family.safetyHint' => '家長 PIN、兒童個人檔案和年齡限制。',
			'family.protection' => '保護',
			'family.kidsProfiles' => '兒童檔案',
			'family.backupHistory' => '備份和歷史記錄',
			'family.parentPinOn' => '家長 PIN 已啟用',
			'family.profilePin' => '個人檔案 PIN',
			'family.confirmParentPin' => '確認家長 PIN',
			'family.parentPinOff' => '尚未設定家長 PIN',
			'family.missingPin' => '設定家長 PIN 以保護這些設定。',
			'family.hideScope' => '在此 Luroka 個人資料中隱藏兒童的活動，使其無法繼續觀看。這不會更改共享伺服器觀看歷史記錄。',
			'family.localScope' => '兒童個人資料和限制儲存在此裝置上。使用相同伺服器帳戶的設定檔仍共用該帳戶的觀看進度。',
			'family.clearHistoryConfirm' => '允許孩子觀看的影片再次出現在「繼續觀看」嗎？兒童資料、限制、觀看時間統計和伺服器觀看歷史記錄將被保留。',
			'family.editRestrictions' => '編輯兒童限制',
			'family.activity' => '觀看活動',
			'family.namedActivity' => ({required Object name}) => '${name} 的觀賞活動',
			'family.thisProfile' => '此簡介',
			'family.activityScope' => 'Luroka 在此裝置上記錄的活動設定檔的播放時間。這些是統計數據，而不是查看限製或完整的伺服器歷史記錄。',
			'family.activityUnavailable' => '此個人資料尚無法查看活動。',
			'family.finished' => '完畢',
			'posterDetails.showThemeMusic' => '播放主題音樂',
			'posterDetails.showThemeMusicDescription' => '在伺服器上可用時，在其詳細資訊頁面開啟時播放電影或節目的主題。',
			'posterDetails.catalogEpisodeInfo' => '在目錄卡上顯示劇集數和運行時間',
			'posterDetails.catalogEpisodeInfoDescription' => '在「發現」海報上顯示劇集數和平均時長。',
			'posterDetails.title' => '海報詳情',
			'posterDetails.description' => '在 Studio、搜尋、發現和圖書館的海報下方顯示標題、年份和 IMDb 評級。缺少的 IMDb 評級保持隱藏狀態。對於純藝術作品海報請關閉。',
			'libraryPolish.compactTvNavigation' => '緊湊的圖書館導航',
			'libraryPolish.compactTvNavigationDescription' => '在滑出式選單中顯示庫部分和瀏覽選項，為海報留出更多空間。',
			'libraryPolish.openLibraryMenu' => '開啟庫選單',
			'libraryPolish.posterDetails' => '海報詳情',
			'libraryPolish.showPosterDetails' => '顯示海報詳細資料·姓名、年份和 IMDb',
			'libraryPolish.hidePosterDetails' => '隱藏海報詳細信息',
			'libraryPolish.overview' => '概述',
			'libraryPolish.refreshing' => '刷新圖書館…',
			'libraryPolish.serverCollections' => '該伺服器上的所有集合',
			'libraryPolish.serverPlaylists' => '該伺服器上的所有影片播放列表',
			'libraryPolish.libraryCollections' => '圖書館的館藏',
			'libraryPolish.searchCollections' => '搜尋收藏',
			'libraryPolish.searchPlaylists' => '搜尋播放列表',
			'libraryPolish.searchHint' => '按名稱搜尋',
			'libraryPolish.titleAscending' => '標題 A-Z',
			'libraryPolish.titleDescending' => '標題 Z–A',
			'libraryPolish.clearFilters' => '清除過濾器',
			'libraryPolish.playlistEmptyTitle' => '您的電影之夜，按照您的順序',
			'libraryPolish.playlistEmptyHint' => '打開標題的“更多”選單，然後選擇“新增到播放清單”以建立您​​的第一個播放清單。',
			'libraryPolish.noMatches' => '沒有匹配的名字',
			'libraryPolish.indexing' => '搜尋完整目錄...',
			'showSchedule.today' => '今天',
			'showSchedule.tomorrow' => '明天',
			'showSchedule.latestUpcoming' => '最新及即將推出的',
			'showSchedule.latestEpisode' => '最新一集',
			'showSchedule.upcoming' => '即將推出',
			'showSchedule.inLibrary' => '在你的圖書館裡',
			'showSchedule.notInLibrary' => '不在你的圖書館裡',
			'showSchedule.notYetAired' => '尚未播出',
			'showSchedule.episode' => ({required Object number}) => '影集 ${number}',
			'showSchedule.caughtUp' => '你們都被困住了',
			'showSchedule.finished' => '您已完成本系列',
			'showSchedule.nextAirs' => ({required Object date}) => '下一集播出 ${date}',
			'showSchedule.watchBeginning' => '從頭開始觀看',
			'showSchedule.replay' => '重播',
			'showSchedule.playNext' => '播放下一個',
			'awardsCatalog.awards' => '獎項',
			'awardsCatalog.customize' => '客製化',
			'awardsCatalog.chooseShelves' => '客製化發現',
			'awardsCatalog.shelvesDescription' => '在“發現”中選擇您想要的行。獎項行顯示您圖書館的得獎者。您的選擇將儲存到此設定檔中。',
			'awardsCatalog.restoreShelves' => '恢復預設設定',
			'awardsCatalog.charts' => 'IMDb 圖表',
			'awardsCatalog.generalShelves' => '流行和趨勢',
			'awardsCatalog.saveShelvesFailed' => '無法儲存您的“發現”選擇。請再試一次。',
			'awardsCatalog.comedyActress' => '喜劇女主角',
			'awardsCatalog.leadDramaActor' => '男主角·戲劇',
			'awardsCatalog.leadDramaActress' => '女主角·戲劇',
			'awardsCatalog.comedySupportingActor' => '男配角喜劇',
			'awardsCatalog.comedySupportingActress' => '女配角喜劇',
			'awardsCatalog.leadingPerformance' => '銀熊獎最佳主演',
			'awardsCatalog.globesComedySeries' => '最佳音樂劇或喜劇電視劇',
			'awardsCatalog.limitedSupportingActor' => '男配角限定劇或電影',
			'awardsCatalog.limitedSupportingActress' => '女配角限定劇或電影',
			'awardsCatalog.berlinDocumentary' => '柏林影展紀錄片獎',
			'awardsCatalog.title' => '獎項及節日',
			'awardsCatalog.chooseCategory' => '選擇獎項類別',
			'awardsCatalog.winners' => '得獎者',
			'awardsCatalog.nominees' => '提名者',
			'awardsCatalog.releaseDecade' => '發布十年',
			'awardsCatalog.allYears' => '所有年份',
			'awardsCatalog.loading' => '正在載入獎項名稱...',
			'awardsCatalog.matching' => '在您的圖書館中尋找這些標題...',
			'awardsCatalog.unavailable' => '目前無法獲得獎項數據。再試一次。',
			'awardsCatalog.empty' => '您的可見圖書館中沒有與此類別相符的標題。',
			'awardsCatalog.coverage' => '會員資格來自維基數據，可能不完整。演員和導演類別顯示他們獲獎的電影或節目。年份指的是頭銜發布，而不是儀式。',
			'awardsCatalog.picture' => '最佳影片',
			'awardsCatalog.film' => '最佳影片',
			'awardsCatalog.international' => '最佳國際劇情片',
			'awardsCatalog.internationalFilm' => '最佳國際電影',
			'awardsCatalog.nonEnglishFilm' => '最佳非英語電影',
			'awardsCatalog.animated' => '最佳動畫長片',
			'awardsCatalog.animatedFilm' => '最佳動畫電影',
			'awardsCatalog.documentary' => '最佳紀錄片',
			'awardsCatalog.director' => '最佳導演',
			'awardsCatalog.actor' => '最佳男主角',
			'awardsCatalog.actress' => '最佳女主角',
			'awardsCatalog.supportingActor' => '最佳男配角',
			'awardsCatalog.supportingActress' => '最佳女配角',
			'awardsCatalog.originalScreenplay' => '最佳原創劇本',
			'awardsCatalog.adaptedScreenplay' => '最佳改編劇本',
			'awardsCatalog.screenplay' => '最佳劇本',
			'awardsCatalog.cinematography' => '最佳攝影',
			'awardsCatalog.editing' => '最佳剪輯',
			'awardsCatalog.score' => '最佳原創配樂',
			'awardsCatalog.song' => '最佳原創歌曲',
			'awardsCatalog.sound' => '最佳音效',
			'awardsCatalog.effects' => '最佳視覺效果',
			'awardsCatalog.productionDesign' => '最佳製作設計',
			'awardsCatalog.costume' => '最佳服裝設計',
			'awardsCatalog.makeup' => '最佳化妝及髮型設計',
			'awardsCatalog.dramaSeries' => '傑出劇集',
			'awardsCatalog.comedySeries' => '傑出喜劇系列',
			'awardsCatalog.limitedSeries' => '傑出限量系列',
			'awardsCatalog.animatedProgram' => '優秀動畫節目',
			'awardsCatalog.comedyActor' => '主演·喜劇',
			'awardsCatalog.limitedActor' => '主演限定劇或電影',
			'awardsCatalog.limitedActress' => '女主角·限定劇或電影',
			'awardsCatalog.limitedDirecting' => '導演限定劇或電影',
			'awardsCatalog.britishFilm' => '最佳英國電影',
			'awardsCatalog.goldenBear' => '金熊',
			'awardsCatalog.grandJury' => '評審團大獎',
			'awardsCatalog.jury' => '評審團獎',
			'awardsCatalog.teddy' => '泰迪獎',
			'awardsCatalog.goldenLion' => '金獅獎',
			'awardsCatalog.volpiActor' => '沃爾皮杯·最佳男主角',
			'awardsCatalog.volpiActress' => '沃爾皮杯·最佳女主角',
			'awardsCatalog.queerLion' => '酷兒獅子',
			'awardsCatalog.dramaFilm' => '最佳影片劇情片',
			'awardsCatalog.comedyFilm' => '最佳音樂或喜劇電影',
			'awardsCatalog.dramaActor' => '劇情類最佳男主角',
			'awardsCatalog.dramaActress' => '劇情類最佳女主角',
			'awardsCatalog.usDramatic' => '美國劇情片評審團大獎',
			'awardsCatalog.documentaryJury' => '紀錄片評審團大獎',
			'awardsCatalog.worldCinema' => '世界電影評審團大獎',
			'awardsCatalog.dramaticAudience' => '美國戲劇觀眾獎',
			'awardsCatalog.usDirecting' => '美國導演獎',
			'awardsCatalog.peopleChoice' => '人民選擇獎',
			'awardsCatalog.canadianFilm' => '最佳加拿大電影',
			'awardsCatalog.firstFeature' => '最佳處女作',
			'awardsCatalog.cassavetes' => '約翰·卡索維茨獎',
			'awardsCatalog.scienceFiction' => '最佳科幻片',
			'awardsCatalog.fantasy' => '最佳奇幻片',
			'awardsCatalog.horror' => '最佳恐怖片',
			'awardsCatalog.action' => '最佳動作或冒險片',
			'awardsCatalog.thriller' => '最佳驚悚片',
			'searchDiscovery.suggestions' => '值得一看的東西',
			'searchDiscovery.collections' => '獎項及收藏',
			'searchDiscovery.collectionsHint' => '來自您圖書館的獲獎者和精選圖表',
			'searchDiscovery.all' => '所有發現',
			'searchDiscovery.awards' => '獎項及排行榜',
			'lurokaPlayerDesign.seeking' => '尋求預覽',
			'lurokaPlayerDesign.keepWatching' => '繼續關注',
			'lurokaPlayerDesign.upNext' => '接下來',
			'lurokaPlayerDesign.playingIn' => ({required Object seconds}) => '在 ${seconds} 中播放',
			'lurokaWorkspace.everyday' => '每天',
			'lurokaWorkspace.homeDiscovery' => '居家與探索',
			'lurokaWorkspace.librariesAccounts' => '圖書館和帳戶',
			'lurokaWorkspace.profilesFamily' => '個人資料和家庭',
			'lurokaWorkspace.thisDevice' => '這個裝置',
			'lurokaWorkspace.thisProfile' => '此簡介',
			'lurokaWorkspace.searchSettings' => '搜尋設定',
			'lurokaWorkspace.savedAutomatically' => '變更會自動儲存。日常和進階僅變更顯示的控制項。',
			'lurokaWorkspace.audioSubtitles' => '音訊和字幕',
			'lurokaWorkspace.audioDescription' => '聲音輸出、音量和字幕外觀。連線時使用帳戶首選項為每個伺服器帳戶設定首選語言。',
			'lurokaWorkspace.pictureSound' => '影像和聲音',
			'lurokaWorkspace.pictureDescription' => '該裝置的幀速率匹配、解析度、HDR 和 Dolby Vision 調整。',
			'lurokaWorkspace.engineDescription' => '播放器引擎、解碼、自訂配置和進階播放規則。',
			'lurokaWorkspace.networkStreaming' => '網路與串流媒體',
			'lurokaWorkspace.networkDescription' => '串流品質、直接播放編解碼器首選項和頻寬選擇。',
			'lurokaWorkspace.homeOptions' => '主頁選項',
			'lurokaWorkspace.refreshHome' => '刷新主頁並立即流行',
			'lurokaWorkspace.customizeHome' => '客製化首頁',
			'lurokaWorkspace.spotlight' => '主頁聚焦',
			'lurokaWorkspace.rotateSpotlight' => '自動旋轉特色標題',
			'lurokaWorkspace.rotateDescription' => '當 首頁 空閒時旋轉。互動暫停旋轉；瀏覽書架、開啟頁面或離開應用程式會使其完全暫停。',
			'lurokaWorkspace.rotationInterval' => '精選標題之間的時間',
			'mobileFixes.connectionRecoveryHint' => '伺服器不可用？管理您的帳戶或連接其他伺服器。',
			'downloadsRedesign.shelfSize' => '每個貨架的物品',
			'downloadsRedesign.shelfSizeHint' => '在「繼續觀看」和推薦架中顯示 16、32 或 48 項。伺服器可能會傳回較少的可用標題。',
			'downloadsRedesign.subtitle' => '您最喜歡的，已準備好踏上旅程。',
			'downloadsRedesign.transfers' => '接送服務',
			'downloadsRedesign.ready' => '離線就緒',
			'downloadsRedesign.active' => '正在下載',
			'downloadsRedesign.waiting' => '等待',
			'downloadsRedesign.downloaded' => '已下載',
			'downloadsRedesign.speed' => '下載速度',
			'downloadsRedesign.notificationProgress' => '{progress} · {networkSpeed} · {timeRemaining} 剩餘',
			'kidsShelf.quietScenery' => '寧靜夜景',
			'kidsShelf.movieShelf' => '電影時間',
			'kidsShelf.showShelf' => '影集',
			'kidsShelf.aurora' => 'Aurora',
			'kidsShelf.marquee' => '天棚',
			'kidsShelf.electric' => '電動',
			'kidsShelf.midnight' => '午夜',
			'kidsShelf.yourShelf' => '你的電影架',
			'kidsShelf.all' => '一切',
			'kidsShelf.pickSomething' => '你想看什麼？',
			'kidsShelf.atmosphere' => '首頁氛圍',
			'kidsShelf.atmosphereHint' => '選擇兒童首頁的顏色。樹屋會保持不變。',
			'kidsShelf.sunshine' => '陽光',
			'kidsShelf.berry' => '莓果',
			'kidsShelf.mint' => '薄荷',
			'kidsShelf.sky' => '天空',
			'kidsShelf.atmospherePreview' => '首頁預覽',
			'kidsHome.everything' => '為你',
			'kidsHome.keepWatching' => '繼續關注',
			'kidsHome.emptyFilter' => '這裡還什麼都沒有。為你嘗試一下，或讓你的成年人添加一些你喜歡的東西。',
			'tvSettingsV2.watchingAppearance' => '觀看與外觀',
			'tvSettingsV2.accountsSystem' => '帳戶與系統',
			'tvSettingsV2.audioHint' => '偏好的音訊語言、聲音輸出和音量',
			'tvSettingsV2.backupHint' => '建立或還原加密備份',
			'tvSettingsV2.downloadsHint' => '儲存空間與下載偏好',
			'tvSettingsV2.moreThemes' => '更多主題和自訂顏色',
			'tvSettingsV2.moreThemesHint' => '開啟所有可用的預設和自訂主題選項。',
			'tvSettingsV2.previewLive' => '即時預覽',
			'tvSettingsV2.previewIllustration' => '預覽範例',
			'tvSettingsV2.previewShelfCount' => ({required Object count}) => '每個貨架最多 ${count} 件物品',
			'tvSettingsV2.simple' => '簡單的',
			'tvSettingsV2.homeNavigation' => '首頁與導航',
			'tvSettingsV2.libraryCards' => '圖書館和卡片',
			'tvSettingsV2.accountsLibraries' => '帳戶和圖書館',
			'tvSettingsV2.profilesFamily' => '個人資料和家庭',
			'tvSettingsV2.aboutSupport' => '關於與支持',
			'tvSettingsV2.playback' => '回放',
			'tvSettingsV2.homeHint' => '選擇主頁和導覽中顯示的內容。',
			'tvSettingsV2.libraryHint' => '調整海報尺寸、標籤和觀看指示器。',
			'tvSettingsV2.advancedPlayback' => '播放器引擎與串流媒體',
			'tvSettingsV2.advancedPlaybackHint' => '播放器、視訊輸出、串流媒體和進階播放選項。',
			'tvSettingsV2.advancedTools' => '診斷和備份',
			'tvSettingsV2.advancedToolsHint' => '日誌、故障排除、設定備份和重置。',
			'tvSettingsV2.themePreview' => '主題預覽',
			'tvSettingsV2.libraryPreview' => '庫預覽',
			'tvSettingsV2.homePreview' => '首頁預覽',
			'tvSettingsV2.homePreviewStyle' => '首頁預覽樣式',
			'tvSettingsV2.subtitlePreview' => '字幕預覽',
			'tvSettingsV2.subtitleSample' => '您的字幕將如下所示。',
			'tvSettingsV2.previewPlaceholder' => '您的作品出現在這裡',
			'tvSettingsV2.posterSize' => '海報尺寸',
			'tvSettingsV2.serverRecommendations' => '來自伺服器的首頁推薦',
			'tvSettingsV2.tvLayout' => '使用電視佈局',
			'tvSettingsV2.hardwareDecode' => '使用硬體視訊解碼',
			'tvSettingsV2.serverNames' => '在主行上顯示伺服器名稱',
			'tvSettingsV2.settingsSaved' => '變更會自動儲存。',
			'tvSettingsV2.morePlayback' => '進階播放',
			'tvSettingsV2.screenDisplay' => '影像和聲音',
			'tvSettingsV2.engine' => '播放器引擎',
			'tvSettingsV2.network' => '串流媒體與網路',
			'tvSettingsV2.performance' => '表現',
			'tvSettingsV2.simpleAudio' => '語言和字幕外觀',
			'settingsRedesign.themeEffects' => '主題和效果',
			'settingsRedesign.libraryLayout' => '圖書館佈局',
			'settingsRedesign.posterInformation' => '海報訊息',
			'settingsRedesign.libraryBehavior' => '圖書館行為',
			'settingsRedesign.appearanceHint' => '自訂 Luroka 的外觀、佈局和行為。',
			'settingsRedesign.livePreview' => '即時預覽',
			'settingsRedesign.previewHint' => '查看您的圖書館在目前設定下的外觀。',
			'settingsRedesign.showLiveTv' => '顯示直播電視',
			'settingsRedesign.showLiveTvHint' => '當連接的伺服器支援時，在導航中顯示直播電視。這不會改變您的伺服器。',
			'settingsRedesign.aboutTagline' => '你的媒體。你的空間。',
			'settingsRedesign.aboutDescription' => 'Luroka 將您的 Plex、Jellyfin 和 Emby 庫整合到手機、電視和桌上型電腦的電影播放器中。',
			'settingsRedesign.aboutFeatures' => '瀏覽您的圖書館、恢復電影和節目、個人化個人資料、享受下載並一起觀看。透過相容的伺服器即可觀看直播電視。',
			'settingsRedesign.services' => '連結您的世界',
			'settingsRedesign.updateSource' => '更新來源',
			'settingsRedesign.updateSourceHint' => '您的 Luroka 發布來源的 HTTPS 位址。您的經銷商可以在應用程式中對此進行預先配置。',
			'settingsRedesign.updateNotConfigured' => '此版本未配置自動更新。',
			'settingsRedesign.downloadInstall' => '下載並安裝',
			'settingsRedesign.installUpdate' => '安裝更新',
			'settingsRedesign.downloading' => '正在下載更新...',
			'settingsRedesign.downloadFailed' => '無法下載或驗證更新。請再試一次。',
			'settingsRedesign.installPermission' => '允許 Luroka 在 Android 設定中安裝更新，然後返回並選擇安裝更新。',
			'settingsRedesign.updateReady' => '下載已驗證。準備安裝。',
			'settingsRedesign.releaseNotes' => '發行說明',
			'settingsRedesign.invalidFeed' => '輸入有效的 HTTPS 更新來源位址。',
			'onboarding.privateQr' => 'Luroka 私人 QR 碼',
			'onboarding.serverType' => '伺服器類型',
			'onboarding.signInAndSend' => '登入並傳送',
			'onboarding.connectionSent' => '已傳送連線資訊。請在電視上完成設定。',
			'onboarding.usePhoneServer' => '使用這支手機上的伺服器',
			'onboarding.tvSession' => '輸入密碼，為電視建立獨立的工作階段。',
			'onboarding.chooseLibraries' => '選擇媒體庫',
			'onboarding.deferAll' => '如果稍後選擇，將顯示所有未隱藏且可存取的媒體庫。',
			'onboarding.deferSelection' => '如果稍後選擇，新的媒體庫不會自動加入已儲存的選擇。',
			'onboarding.scanHint' => '使用手機上的 Luroka 掃描 QR 碼。',
			'onboarding.nearbyHint' => ({required Object product}) => '在您的網路中尋找 ${product} 伺服器。',
			'onboarding.manualHint' => '輸入網址或 IP 位址。',
			'onboarding.displaySound' => '顯示與音效',
			'onboarding.sideMenu' => '顯示側邊選單',
			'onboarding.progress' => ({required Object step, required Object total}) => '第 ${step} 步，共 ${total} 步',
			'onboarding.restoreBackup' => '還原備份',
			'onboarding.method' => '您想如何連線？',
			'onboarding.nearby' => '尋找本機伺服器',
			'onboarding.noNearby' => '找不到附近的伺服器。',
			'onboarding.removeServer' => '移除伺服器',
			'onboarding.removeTitle' => '移除伺服器？',
			'onboarding.removeMessage' => ({required Object profile, required Object server}) => '要從個人檔案「${profile}」移除伺服器「${server}」嗎？此個人檔案從該伺服器下載的檔案也可能會被刪除。其他個人檔案仍可存取。',
			'onboarding.newServer' => '剛連線',
			'onboarding.connectStep' => '01 · 連接',
			'onboarding.connectTitle' => '歡迎來到Luroka',
			'onboarding.connectHint' => '選擇媒體伺服器以開始使用。',
			'onboarding.serverAddressHint' => '輸入您的伺服器位址，或選擇在您的網路上找到的伺服器。',
			'onboarding.serverSignInHint' => '使用您的伺服器使用者名稱和密碼連接您的圖書館。',
			'onboarding.serverAddressTitle' => '伺服器位址',
			'onboarding.serverAccountTitle' => '您的伺服器帳戶',
			'onboarding.plexHomeTitle' => '選擇您的 Plex 家庭用戶',
			'onboarding.plexHomeHint' => '選擇要使用其庫的 Plex 用戶。接下來，您將設定您的 Luroka 設定檔。',
			'onboarding.chooseService' => '選擇您的服務',
			'onboarding.profileStep' => '02 · 你的個人資料',
			'onboarding.profileTitle' => '建立您的個人檔案',
			'onboarding.profileHint' => '為您的 Luroka 個人資料選擇名稱和頭像。您關聯的帳戶保持不變。',
			'onboarding.readyStep' => '03 · 準備觀看',
			'onboarding.readyTitle' => '多一點你。',
			'onboarding.readyHint' => '將您的服務集中在一起或為其他人騰出空間。您以後可以隨時執行此操作。',
			'onboarding.addService' => '連接另一個服務',
			'onboarding.editProfile' => '編輯您的姓名和頭像',
			'onboarding.connected' => '已連接並準備就緒',
			'onboarding.backToProfile' => '返回您的個人資料',
			'onboarding.showOtherPlexHome' => '顯示其他 Plex 首頁 會員',
			'onboarding.showOtherPlexHomeHint' => '預設關閉。您使用過的 Luroka 個人資料和 Plex Home 會員仍然可見。開啟選擇其他人。',
			'household.title' => '您的 Luroka 家庭',
			'household.welcome' => '讓 Luroka 成為您的',
			'household.welcomeHint' => '您的第一個帳戶已連線。在開始觀看之前，個性化您的個人資料或添加其他人。',
			'household.profiles' => '型材和家居',
			'household.manageHint' => '新增人員、更改圖片以及管理每個個人資料的連接。',
			'household.addProfile' => '新增 Luroka 設定文件',
			'household.addHint' => '每個人都可以連接自己的 Plex、Emby 或 Jellyfin 登入。僅向他們顯示添加到其個人資料中的連接。',
			'household.sharedHint' => '重複使用另一個設定檔的連線會共用該伺服器使用者的觀看狀態和播放進度。選擇單獨的登入以取得獨立的觀看記錄。',
			'household.personalise' => '個性化個人資料',
			'household.changePicture' => '更改個人資料圖片',
			'household.pictureHint' => '選擇 Luroka 頭像或照片。這僅更改該裝置上的圖片；您的伺服器帳戶未受影響。',
			'household.serverPicture' => '使用伺服器圖片/縮寫',
			'household.choosePhoto' => '選擇一張照片',
			'household.photoHint' => 'JPEG、PNG 或其他支援的影像，最大 10 MB。照片已調整大小並儲存在此裝置上。',
			'household.pictureSaved' => '個人資料圖片已更新',
			'household.pictureFailed' => '無法更新個人資料圖片。嘗試使用最大 10 MB 的受支援影像。',
			'household.saveFailed' => '無法儲存設定檔設定。請再試一次。',
			'household.startWatching' => '開始觀看',
			'household.manageProfiles' => '管理或切換設定檔',
			'household.addLater' => '您可以稍後在「設定」→「個人資料和家庭」中新增更多人。',
			'household.connectionRequired' => '新增伺服器連線以完成此設定檔的設定。',
			'household.mountain' => '山',
			'household.orbit' => '探險家',
			'household.waves' => '海洋',
			'household.blossom' => '開花',
			'household.lightning' => '閃電',
			'household.moon' => '月亮',
			'household.avatarGallery' => '選擇頭像',
			'household.avatarIllustrationHint' => '原創插圖肖像、孩子和動物朋友',
			'household.avatarPortraitSunrise' => '日出肖像',
			'household.avatarPortraitMeadow' => '草地肖像',
			'household.avatarPortraitBerry' => '莓果肖像',
			'household.avatarPortraitGolden' => '金色肖像',
			'household.avatarPortraitIndigo' => '靛藍肖像',
			'household.avatarPortraitOcean' => '海洋肖像',
			'household.avatarKidArtist' => '小藝術家',
			'household.avatarKidSkater' => '小滑冰者',
			'household.avatarCat' => '好奇的貓',
			'household.avatarDog' => '快樂的狗',
			'household.avatarPanda' => '貓熊',
			'household.avatarOwl' => '貓頭鷹',
			'household.avatarFox' => '狐狸',
			'household.avatarDinosaur' => '恐龍',
			'household.avatarRobot' => '機器人',
			'detailComposition.startOver' => '重新開始',
			'detailComposition.seriesCast' => '系列演員表',
			'detailComposition.streamingQuality' => '串流品質...',
			'detailComposition.trailer' => '拖車',
			'detailComposition.manageMedia' => '管理媒體...',
			'detailComposition.playbackOptions' => '播放選項...',
			'detailComposition.moreActions' => '更多行動',
			'detailComposition.watched' => '看過',
			'detailComposition.unwatched' => '無人看管',
			'detailComposition.endsAt' => ({required Object time}) => '結束於 ${time}',
			'detailComposition.automatic' => '自動的',
			'detailComposition.usePreferences' => '使用您的播放首選項',
			'detailComposition.mediaInformation' => '媒體資訊',
			'detailComposition.fullFileInformation' => '完整的文件訊息',
			'detailComposition.castAndCrew' => '演職人員',
			'kids.serverAccount' => '伺服器與帳號',
			'kids.serverAccountHint' => '選擇此個人檔案從哪裡觀看電影和影集。',
			'kids.useCurrentAccount' => '使用我目前的帳號',
			'kids.currentAccountHint' => '觀看進度可能會與你的個人檔案共用。',
			'kids.differentAccountHint' => '在下一步登入，或選擇已儲存的連線。',
			'kids.continueToConnection' => '繼續設定連線',
			'kids.createProfile' => '建立個人檔案',
			'kids.manageConnections' => '管理連線',
			'kids.approvedOnly' => '僅限已核准的影片',
			'kids.approvedOnlyHint' => '開啟電影或影集，選擇「更多」→「核准兒童觀看」。年齡和媒體庫限制仍然適用，清單新增的影片不會自動核准。',
			'kids.approvedTitles' => '已核准的影片',
			'kids.approveForKids' => '核准兒童觀看',
			'kids.watchAgain' => '再看一次',
			_ => null,
		} ?? switch (path) {
			'kids.myFavorites' => '我的最愛',
			'kids.newEpisodesOfMyShows' => '我的影集新集數',
			'kids.parentList' => '家長挑選的 MDBList',
			'kids.parentListHint' => '選擇一份清單放在兒童首頁。只會顯示此個人檔案允許的影片。',
			'kids.allLibrariesHint' => '新加入的電影和影集媒體庫也會包含在內。關閉此選項可選擇特定媒體庫。',
			'kids.appearanceSection' => '外觀',
			'kids.disableParentPin' => '關閉家長 PIN 碼',
			'kids.disableParentPinConfirm' => '關閉所有兒童設定檔的家長 PIN 碼？兒童可以切換到未受保護的設定檔並繞過螢幕使用時間限制。設定檔 PIN 碼仍然有效。',
			'kids.discardAction' => '捨棄變更',
			'kids.discardMessage' => '你的變更尚未儲存。',
			'kids.discardTitle' => '捨棄變更？',
			'kids.editorTitle' => '兒童設定檔設定',
			'kids.libraryCount' => ({required Object count}) => '已選擇媒體庫：${count}',
			'kids.moreSection' => '更多',
			'kids.pinChoice' => '使用家長 PIN 碼',
			'kids.pinChoiceHint' => '建議使用。沒有家長 PIN 碼時，兒童可以切換到未受保護的設定檔並變更兒童設定，也可以透過切換設定檔繞過螢幕使用時間限制。',
			'kids.pinDifference' => '家長 PIN 碼保護兒童設定，設定檔 PIN 碼保護個別設定檔。離開兒童設定檔是否需要家長 PIN 碼須另外設定。',
			'kids.pinDisabledWarning' => '沒有家長 PIN 碼時，兒童可以離開兒童設定檔並使用未受保護的設定檔，也可以透過切換設定檔繞過螢幕使用時間限制。各設定檔的 PIN 碼仍然有效。',
			'kids.profileSection' => '設定檔',
			'kids.timeLimitNoPinHint' => '切換設定檔以管理螢幕使用時間。沒有家長 PIN 碼時，任何人都可以切換到未受保護的設定檔。',
			'kids.watchSection' => '允許觀看的內容',
			'kids.timeLimits' => '螢幕時間限制',
			'kids.dailyWatchLimit' => '每日觀看時長',
			'kids.dailyWatchLimitHint' => '每天限制該裝置上的影片播放。',
			'kids.noTimeLimit' => '無限制',
			'kids.minutesLimit' => ({required Object minutes}) => '${minutes} 分鐘',
			'kids.bedtime' => '就寢時間',
			'kids.bedtimeHint' => '需要家長 PIN 才能在這些時間內使用此設定檔。',
			'kids.bedtimeStart' => '就寢時間開始',
			'kids.bedtimeEnd' => '就寢時間結束',
			'kids.timeLimitReached' => '今天的觀看時間已結束',
			'kids.bedtimeReached' => '睡覺時間到了',
			'kids.timeLimitParentHint' => '請家長輸入 PIN，讓此使用者繼續觀看。',
			'kids.parentUnlock' => '家長解鎖',
			'kids.backupProfile' => '備份孩子的個人資料',
			'kids.backupExplain' => '備份此設定檔的已儲存名稱、字元、限制、外觀和本機檢視排除。不包括家長 PIN、伺服器登入、下載和伺服器播放進度。',
			'kids.saveBackupFile' => '儲存備份文件',
			'kids.copyBackup' => '複製備份文字',
			'kids.backupSaved' => ({required Object path}) => '兒童個人資料備份儲存到 ${path}',
			'kids.backupCopied' => '兒童個人資料備份已複製',
			'kids.backupFailed' => '無法儲存孩子的個人資料備份。請再試一次。',
			'kids.restoreProfile' => '恢復孩子的個人資料',
			'kids.chooseBackupFile' => '選擇備份文件',
			'kids.pasteBackup' => '貼上備份文字',
			'kids.backupText' => '兒童個人資料備份 JSON',
			'kids.pasteFromClipboard' => '從剪貼簿貼上',
			'kids.restoreReview' => '查看這些恢復的設置，然後儲存以使用當前的伺服器連接建立新的兒童設定檔。現有設定檔不會被覆蓋。庫選擇和查看排除僅匹配相同的伺服器/庫 ID。',
			'kids.restoreInvalid' => '這不是有效的受支援的兒童個人資料備份。選擇 Luroka 兒童個人資料 JSON 備份。',
			'kids.deleteProfile' => '刪除孩子的個人資料',
			'kids.deleteExplain' => ({required Object name}) => '從 Luroka 中刪除 ${name} 嗎？他們的本地設定、下載和查看排除將被刪除。您的伺服器帳戶和伺服器端歷史記錄將會保留。如果您想稍後恢復設定文件，請先建立備份。',
			'kids.profileDeleted' => '兒童資料已刪除',
			'kids.allowedLibraries' => '允許的庫',
			'kids.unavailableLibrary' => '先前選擇的庫（目前不可用）',
			'kids.allLibraries' => '允許所有連接的電影和電視庫',
			'kids.librariesExplain' => '關閉此選項以選擇特定的庫。年齡和動畫規則仍然適用於所選庫。使用選擇時不會自動新增庫。',
			'kids.librariesUnavailable' => '未加载任何电影或电视库。連接到伺服器並打開庫，然後返回此處進行選擇。',
			'kids.noLibrariesSelected' => '未選擇圖書館：該孩子將看不到任何書名。',
			'kids.animationOnly' => '僅動畫',
			'kids.animationExplain' => '僅顯示伺服器上標有動畫類型的標題。這並不能取代年齡限制：動畫也可以針對成年人。缺失的流派元資料被隱藏。',
			'kids.allowUnrated' => '允許沒有年齡分級的標題',
			'kids.unratedExplain' => '預設關閉。啟用後，如果庫和動畫規則允許，可能會出現缺失或未評級的分類。他們的適合性不能用年齡來檢驗。超過年齡限制的已知評級和未識別的分類仍然隱藏。',
			'kids.whoIsWatching' => '誰在看？',
			'kids.chooseAdventure' => '充滿大冒險的小世界。',
			'kids.chooseProfile' => '選擇您的空間。讓它成為一個電影之夜。',
			'kids.welcome' => ({required Object name}) => '嗨，${name}！',
			'kids.welcomeOlder' => ({required Object name}) => '你的下一個精彩故事，${name}。',
			'kids.homeSubtitle' => '大冒險。小發現。一切都是為了你。',
			'kids.homeSubtitleOlder' => '尋找新的最愛。從上次停下的地方繼續。',
			'kids.featured' => '今天的大冒險',
			'kids.featuredOlder' => '在聚光燈下',
			'kids.moreInfo' => '更多資訊',
			'kids.movies' => '電影',
			'kids.shows' => '影集',
			'kids.profiles' => '型材',
			'kids.adultBadge' => '大人',
			'kids.avatar' => '選擇你的角色',
			'kids.avatarExplorer' => '太空探索者',
			'kids.avatarFox' => '狐狸',
			'kids.avatarDinosaur' => '恐龍',
			'kids.avatarRobot' => '機器人',
			'kids.avatarChildArtist' => '小藝術家',
			'kids.avatarChildSkater' => '小滑冰者',
			'kids.avatarSunrisePerson' => '日出肖像',
			'kids.avatarOceanPerson' => '海洋肖像',
			'kids.avatarCat' => '好奇的貓',
			'kids.avatarDog' => '快樂的狗',
			'kids.avatarPanda' => '貓熊',
			'kids.avatarOwl' => '貓頭鷹',
			'kids.avatarBear' => '熊',
			'kids.continueAdventure' => '繼續冒險',
			'kids.freshStories' => '新故事等待發現',
			'kids.yourMovies' => '電影時的最愛',
			'kids.yourShows' => '還有一集',
			'kids.emptyHint' => '當您的伺服器具有允許年齡分類的遊戲時，新的冒險將會出現在此。',
			'kids.title' => 'Luroka 兒童版',
			'kids.addProfile' => '新增孩子個人資料',
			'kids.parentalControls' => '家長監護',
			'kids.parentPin' => '家長 PIN',
			'kids.setParentPin' => '設定家長 PIN',
			'kids.changeParentPin' => '變更家長 PIN',
			'kids.pinExplain' => '此 PIN 可保護這部裝置上的成人個人檔案和家長監護功能。',
			'kids.name' => '孩子的名字',
			'kids.ageGroup' => '允許的年齡分類',
			'kids.allAges' => '所有年齡層 · G、TV-​​Y、TV-G、U',
			'kids.age7' => '最多 7 個·還有 PG、TV-​​PG、TV-​​Y7',
			'kids.age12' => '最多 12 個 · 還有 12 和 12A',
			'kids.age16' => '最多 16 個 · 還有 PG-13、TV-14、15 和 16',
			'kids.ratingExplain' => '超過年齡限制的標題和無法識別的分類將被隱藏。沒有評級的標題將被隱藏，除非您在下面允許它們。未分級的劇集可以繼承已核准的系列分類。評級取決於伺服器的元資料。',
			'kids.theme' => '孩子們的樣子',
			'kids.themeExplain' => '當此設定檔處於活動狀態時，請使用彩色主題。',
			'kids.sharedLogin' => '使用您現有的伺服器登入。 Plex/Emby 進度和觀看狀態保持共享。限制和兒童個人資料儲存在此裝置上。',
			'kids.hideWatched' => '從我的「繼續觀看」中隱藏孩子們的觀看內容',
			'kids.hideExplain' => '隱藏此裝置上兒童個人資料播放的影片和整個系列。這不會將它們從您的庫中刪除或更改伺服器歷史記錄。',
			'kids.clearHistory' => '重置兒童的觀看排除',
			'kids.historyReset' => '兒童觀看排除重置',
			'kids.blocked' => '此標題在此兒童個人資料中不可用。',
			'kids.switchProfile' => '切換設定檔',
			'kids.manageFromAdult' => '切換到成人設定檔以管理設定。',
			'kids.noConnections' => '在新增兒童個人資料之前，將伺服器連接到您的成人個人資料。',
			'kids.created' => '兒童檔案已創建',
			'kids.updated' => '孩子的個人資料已更新',
			'kids.saveFailed' => '無法保存家長監護。請再試一次。',
			'kids.kidsBadge' => '孩子們',
			'lurokaDiscovery.setupIntro' => '無需帳戶即可使用探索功能。連接 TMDb 以查看每週趨勢。',
			'lurokaDiscovery.enterKeyManually' => '手動輸入金鑰',
			'lurokaDiscovery.keyHelp' => '請使用 themoviedb.org/settings/api 提供的 API 金鑰或讀取存取權杖。憑證會儲存在此裝置。',
			'lurokaDiscovery.title' => '發現',
			'lurokaDiscovery.chooseLibraryHint' => '選擇要探索的圖書館',
			'lurokaDiscovery.chooseCopyHint' => '在多個圖書館均可找到。選擇您喜歡的副本。',
			'lurokaDiscovery.weeklyMovies' => '本週熱門電影 · TMDb',
			'lurokaDiscovery.weeklyShows' => '本週熱門節目·TMDb',
			'lurokaDiscovery.weeklyLibrary' => '本週趨勢·在你的圖書館裡',
			'lurokaDiscovery.popularLibrary' => '現在很流行 · 在你的圖書館裡 · Cinemeta',
			'lurokaDiscovery.publicFeedError' => 'Cinemeta 發現不可用。請再試一次。',
			'lurokaDiscovery.oscars' => '奧斯卡最佳影片得主',
			'lurokaDiscovery.imdb100' => 'IMDb 百部熱門電影 · 2026 年 9 月快照',
			'lurokaDiscovery.imdbTv100' => 'IMDb 前 100 場演出 · 2026 年 9 月快照',
			'lurokaDiscovery.emmyComedy' => '艾美獎 · 喜劇影集得獎者 · 1971–2026',
			'lurokaDiscovery.emmys' => '艾美獎 · 劇情類影集得獎者 · 1966–2026',
			'lurokaDiscovery.bafta' => '英國電影電視藝術學院·最佳影片得獎者',
			'lurokaDiscovery.cannes' => '坎城金棕櫚獎得主',
			'lurokaDiscovery.awardsNote' => '獲獎作品包括奧斯卡最佳影片歷史獎、艾美獎戲劇/喜劇獲獎作品以及英國電影和電視藝術學院 (BAFTA)/坎城影展精選影片。重複獲獎的頭銜出現一次。會員資格使用獎項類別歷史和維基數據事實。 IMDb 前 100 部電影/節目清單保留了來自 mmdju/imdb-top250-api 的 2026 年 9 月圖表快照。僅顯示您可見的線上庫中的匹配項；館藏規模取決於圖書館的可用性。',
			'lurokaDiscovery.attribution' => '公眾流行度清單、元資料和 IMDb 評級由 Cinemeta 提供；它的熱門清單並不是每週的收視率排行榜。本產品使用 TMDB API，但未經 TMDB 認可或認證。可選的 TMDb 每週趨勢反映了 TMDb 的興趣，而不是查看數字。樂譜保留其來源標籤。',
			'lurokaDiscovery.tmdbSettings' => '發現來源',
			'lurokaDiscovery.setupDescription' => 'Cinemeta 發現無需帳戶即可立即運行：熱門電影和節目、IMDb 收視率和獲獎者。可以選擇使用 API 金鑰或 API 從 themoviedb.org/settings/api 讀取存取權杖來連接 TMDb 以取得每週趨勢。您的憑證儲存在此裝置上。',
			'lurokaDiscovery.apiKey' => 'TMDb API 金鑰/讀取存取令牌',
			'lurokaDiscovery.connect' => '連接TMDb',
			'lurokaDiscovery.connecting' => '正在連線…',
			'lurokaDiscovery.connected' => 'TMDb 已連接 · 啟用每週趨勢和獎項',
			'lurokaDiscovery.builtInKeyNote' => '在 Luroka 的內建共用 TMDb 金鑰上運作。在下面添加您自己的免費密鑰以獲得專用速率限制和完全控制。',
			'lurokaDiscovery.disconnect' => '斷開 TMDb',
			'lurokaDiscovery.invalidKey' => '無法驗證 TMDb。檢查您的憑證和網際網路連線。',
			'lurokaDiscovery.feedError' => 'TMDb 發現不可用。請再試一次。',
			'lurokaDiscovery.allTitles' => '所有標題',
			'lurokaDiscovery.available' => '在你的圖書館裡',
			'lurokaDiscovery.checking' => '檢查您的庫...',
			'lurokaDiscovery.availabilityUnknown' => '有些庫無法檢查。嘗試清爽一下。',
			'lurokaDiscovery.noAvailable' => '在檢查的庫中未找到匹配的標題。',
			'lurokaDiscovery.sourceInfo' => '每週趨勢及獲獎者評選 · TMDb',
			'lurokaDiscovery.configure' => '發現設定',
			'lurokaDiscovery.filterOwned' => '我的媒體庫中',
			'lurokaDiscovery.statusRetry' => '無法檢查 Seerr · 重試',
			'app.title' => 'Luroka',
			'appIcon.title' => '應用程式圖標',
			'appIcon.defaultIcon' => '預設',
			'appIcon.current' => '目前圖示',
			'appIcon.locked' => '支持者福利',
			'appIcon.lockedHint' => '備用圖示是支持者的福利。',
			'appIcon.changeFailed' => '無法更改應用程式圖標',
			'appIcon.launcherHint' => '一旦您離開 Luroka，新圖示就會出現在您的主畫面上。',
			'appIcon.tvLauncherHint' => '一旦您離開 Luroka，就會出現新的橫幅。 Android TV 可以繼續顯示舊的，直到電視重新啟動。',
			'appIcon.names.midnight' => '午夜',
			'appIcon.names.ember' => '餘燼',
			'appIcon.names.paper' => '紙',
			'appIcon.names.oled' => '有機發光二極體',
			'appIcon.names.line' => '線',
			'appIcon.names.ocean' => '海洋',
			'appIcon.names.ultraviolet' => '紫外線',
			'appIcon.names.matcha' => '抹茶',
			'appIcon.names.sunset' => '日落',
			'appIcon.names.gold' => '金子',
			'appIcon.names.titanium' => '鈦',
			'appIcon.names.glass' => '玻璃',
			'appIcon.names.crt' => '顯像管',
			'appIcon.names.vhs' => '錄影帶',
			'appIcon.names.synthwave' => '合成波',
			'appIcon.names.pixel' => '像素',
			'appIcon.names.neon' => '氖',
			'appIcon.names.sticker' => '貼紙',
			'appIcon.names.ticket' => '票',
			'appIcon.names.pop' => '流行音樂',
			'appIcon.names.strata' => '地層',
			'appIcon.names.facet' => '刻面',
			'appIcon.names.tilde' => '波形符',
			'auth.plexQrSignIn' => '使用 QR 碼登入 Plex',
			'auth.setUpWithPhone' => '使用手機設定',
			'auth.loadingRestoredData' => '正在載入已還原的設定檔和連線…',
			'auth.loadingRestoredDataFailed' => '無法載入已還原的資料。請重試或重新開啟 Luroka。',
			'auth.connectTv' => '連接電視',
			'auth.restoreEncryptedBackup' => '還原加密備份',
			'auth.restoreCloudBackup' => '還原雲端備份',
			'auth.saveEncryptedBackup' => '儲存加密備份',
			'auth.backupSaved' => '備份已儲存',
			'auth.createEncryptedBackup' => '建立加密備份',
			'auth.confirmBackupPassword' => '確認密碼',
			'auth.enterBackupPassword' => '請輸入密碼。',
			'auth.confirmBackupPasswordError' => '請輸入並確認密碼。',
			'auth.restoreBackupAction' => '還原',
			'auth.backupCreateInstructions' => '包含設定檔、伺服器登入資訊和本機觀看資料。請妥善保管密碼；還原時需要使用。',
			'auth.backupRestoreInstructions' => '請輸入建立此備份時使用的密碼或雲端復原碼。還原需要空的設定檔資料庫。',
			'auth.backupCreateFailed' => '無法建立加密備份。',
			'auth.backupRestoreFailed' => '無法還原備份。請檢查密碼，並使用沒有資料的安裝。',
			'auth.recoveryCodeStep' => '第 2 步，共 3 步：儲存復原碼',
			'auth.backupNotUploaded' => '尚未上傳。還原前請完成第 3 步，並等待雲端備份建立完成的確認。',
			'auth.recoveryCodeSavedContinue' => '我已儲存代碼 — 繼續',
			'auth.recoveryCodeSaveFile' => '將代碼儲存至檔案',
			'auth.recoveryCodeShowQr' => '顯示 QR 碼',
			'auth.recoveryCodeHideQr' => '隱藏 QR 碼',
			'auth.recoveryCopied' => '復原碼已複製。請將它保存在私密的地方。',
			'auth.recoveryCopyFailed' => '無法複製復原碼。',
			'auth.recoverySaveDialog' => '私下儲存復原碼',
			'auth.recoverySaved' => '復原碼已儲存。請妥善保管此檔案。',
			'auth.recoverySaveFailed' => '無法儲存復原碼。請改為嘗試複製。',
			'auth.cloudRestoreApplyFailed' => '備份已下載，但無法在此裝置上還原。請重試或聯絡支援人員。',
			'auth.cloudBackupNotFound' => '找不到此代碼對應的雲端備份。請在原裝置完成第 3 步，並等待備份建立完成的確認。確認您使用的是為該備份儲存的代碼；備份也可能已過期或遭刪除。',
			'auth.cloudBackupConnectionFailed' => '無法連接備份服務。請檢查網際網路連線並重試。',
			'auth.cloudBackupInvalidFormat' => '無法讀取復原碼或備份格式。請檢查完整代碼並重試。',
			'auth.cloudClockError' => '備份到期時間與裝置時鐘不符。請檢查自動日期與時間，再試一次。',
			'auth.cloudServiceResponseError' => '備份服務回傳無效回應。請稍後再試。',
			'auth.cloudCodeInvalid' => '還原碼不完整或無效。請輸入完整代碼，包括 lrb1-。',
			'auth.cloudContentsInvalid' => '已找到備份，但此版本的 Luroka 無法讀取。',
			'auth.recoveryQrPhoto' => '選取已儲存的備份 QR 照片',
			'auth.recoverySent' => '代碼已傳送。請在電視上檢查備份。',
			'auth.recoveryUseBrowser' => '在此瀏覽器還原',
			'auth.cloudReview' => '檢查備份',
			'auth.cloudIncludesConnections' => '包含已儲存的連線。',
			'auth.cloudEmptyTitle' => '在空白安裝上還原',
			'auth.cloudEmptyBody' => '雲端備份無法與此裝置現有的設定檔或連線合併。請在空白安裝的歡迎畫面選擇「還原雲端備份」，然後輸入還原碼。',
			'auth.cloudServiceBusy' => '備份服務忙碌中。請稍候再試。',
			'auth.cloudStepChoose' => '步驟 1／3：選擇設定檔',
			'auth.cloudStepUpload' => '步驟 3／3：上傳備份',
			'auth.cloudUploadUncertainTitle' => '上傳狀態未知',
			'auth.cloudUploadUncertain' => '無法確認上傳，可能已完成。請保留還原碼，並從此畫面重試以檢查同一份備份。',
			'auth.cloudUploadFailedTitle' => '備份未上傳',
			'auth.cloudUploadFailed' => '備份未上傳。請檢查所選項目並再試一次。',
			'auth.cloudBackupOpenFailed' => '無法開啟備份。請檢查復原碼並重試。',
			'auth.cloudBackupSelectProfiles' => '選擇要包含的設定檔。備份會在上傳前加密，並保留 90 天。',
			'auth.cloudBackupIncludeLogins' => '包含已儲存的伺服器及整合服務登入資訊',
			'auth.cloudBackupLoginsWarning' => '包含已連結的 Plex 帳號和其他已儲存的登入資訊，以便重新連線。任何持有復原碼的人都可能使用這些資訊。',
			'auth.cloudBackupNoLogins' => '若不包含已儲存的登入資訊，還原後需要重新連接伺服器。',
			'auth.pairingHttpPhoneTitle' => '此伺服器要使用 HTTP 嗎？',
			'auth.pairingHttpPhoneWarning' => '您的伺服器登入資訊和媒體流量將不會加密。網路上的其他人可能讀取這些資料。建議使用 HTTPS。Luroka 的傳輸仍會加密。',
			'auth.pairingHttpTvTitle' => '要使用未加密的伺服器嗎？',
			'auth.pairingHttpTvWarning' => '您的手機選擇了 HTTP。此網路上的其他人可能讀取電視的存取權杖和媒體流量。請只使用您信任的網路。建議使用 HTTPS。',
			'auth.pairingUseHttp' => '使用 HTTP',
			'auth.pairingTvTitle' => '使用手機連接 Jellyfin 或 Emby',
			'auth.pairingIntegrationTitle' => ({required Object name}) => '使用手機設定 ${name}',
			'auth.pairingScanIntegration' => ({required Object section, required Object scan}) => '在手機上開啟 Luroka 設定 → ${section} → ${scan}。此代碼將於五分鐘後失效。',
			'auth.pairingPhoneIntro' => '不必使用遙控器輸入，即可設定媒體伺服器或整合服務。請掃描電視上的 QR 碼並核對數字。',
			'auth.pairingIntegrationHint' => '這些設定已為您的電視加密。請在電視上檢查並完成設定。',
			'auth.pairingFinishOnTv' => '已傳送連線資訊。請在電視上完成設定。',
			'auth.pairingUsernameOrEmail' => '使用者名稱或電子郵件地址',
			'auth.pairingSeerrOptional' => '若只想傳送網址，請將兩個登入欄位留空。',
			'auth.pairingIntegrationInvalid' => '請檢查輸入內容後再試一次。',
			'auth.pairingSeerrHttpWarning' => '電視將透過未加密的連線傳送您的 Seerr 密碼。請僅在信任的網路上繼續操作。',
			'auth.pairingScanInvitation' => '請用手機掃描。邀請將在五分鐘後過期。',
			'auth.pairingWaitForPhone' => '正在等待手機連線…',
			'auth.pairingComparePhone' => '請將此代碼與手機上的代碼比較：',
			'auth.pairingConfirmOnPhone' => '如果代碼相同，請在手機上確認。',
			'auth.pairingAdultOnly' => '只有成人設定檔可以進行配對。',
			'auth.pairingProfileChanged' => '設定檔的存取權限已變更。配對已取消。',
			'auth.pairingServiceUnavailable' => '配對服務無法使用。請重試或手動輸入伺服器。',
			'auth.pairingExpired' => '配對已過期或中斷。請重新開始。',
			'auth.pairingVerifyFailed' => '無法驗證伺服器和帳號。請重新開始配對。',
			'auth.pairingScanOrPaste' => '掃描電視代碼或貼上邀請。',
			'auth.pairingScanTv' => '掃描電視代碼',
			'auth.pairingTvInvitation' => '電視邀請',
			'auth.pairingCheckTvCode' => ({required Object code}) => '請確認電視顯示相同的代碼：${code}',
			'auth.pairingCodesMatch' => '代碼相同',
			'auth.recoveryCodeLabel' => '復原碼',
			'auth.recoveryCodeScan' => '掃描復原碼',
			'auth.pairingRecoveryInstructions' => '掃描或貼上已儲存的復原碼。代碼會為您的電視加密。',
			'auth.pairingSendTv' => '傳送至電視',
			'auth.pairingServerLoginHint' => '登入您的伺服器。密碼會傳送至該伺服器，而非 Luroka。',
			'auth.recoveryCodeWarning' => '還原或刪除備份需要此代碼。任何持有此代碼的人都能存取備份。如果遺失代碼，Luroka 無法將其找回。',
			'auth.recoveryCodePrivateFile' => '僅在私密的地方複製或儲存代碼。儲存的代碼檔案未經加密。',
			'auth.recoveryCodePhoneInstructions' => '請私下保存此代碼的副本。若要在手機上還原，請開啟 Luroka 的雲端備份還原選項，然後選擇掃描復原碼。',
			'auth.signInWithPlex' => '使用 Plex 登入',
			'auth.showQRCode' => '顯示 QR 碼',
			'auth.authenticate' => '驗證',
			'auth.authenticationTimeout' => '驗證逾時。請重試。',
			'auth.scanQRToSignIn' => '掃描此 QR 碼以登入',
			'auth.waitingForAuth' => '正在等待驗證…\n請在瀏覽器中登入。',
			'auth.useBrowser' => '使用瀏覽器',
			'auth.or' => '或',
			'auth.connectToMediaBrowser' => ({required Object product}) => '連線至 ${product}',
			'auth.quickConnect' => '快速連線（Quick Connect）',
			'auth.useQuickConnect' => '使用快速連線（Quick Connect）',
			'auth.quickConnectInstructions' => '在 Jellyfin 中開啟快速連線並輸入此代碼。',
			'auth.quickConnectWaiting' => '等待核准…',
			'auth.quickConnectCancel' => '取消',
			'auth.quickConnectExpired' => '快速連線代碼已過期。請重試。',
			'auth.localDataRecoveryRequired' => 'Luroka 無法安全地復原本機登入資料與待處理的播放資料。請重新登入。',
			'auth.pinCheckRejected' => 'Plex PIN 檢查遭到拒絕',
			'common.cancel' => '取消',
			'common.save' => '儲存',
			'common.close' => '關閉',
			'common.clear' => '清除',
			'common.reset' => '重設',
			'common.later' => '稍後',
			'common.submit' => '送出',
			'common.confirm' => '確認',
			'common.retry' => '重試',
			'common.logout' => '登出',
			'common.unknown' => '未知',
			'common.refresh' => '重新整理',
			'common.yes' => '是',
			'common.no' => '否',
			'common.delete' => '刪除',
			'common.edit' => '編輯',
			'common.shuffle' => '隨機播放',
			'common.addTo' => '新增至…',
			'common.createNew' => '新增',
			'common.connect' => '連線',
			'common.disconnect' => '中斷連線',
			'common.play' => '播放',
			'common.pause' => '暫停',
			'common.resume' => '繼續',
			'common.error' => '錯誤',
			'common.search' => '搜尋',
			'common.home' => '首頁',
			'common.back' => '返回',
			'common.settings' => '設定',
			'common.mute' => '靜音',
			'common.ok' => '確定',
			'common.off' => '關閉',
			'common.options' => '選項',
			'common.seasonNumber' => ({required Object number}) => '第 ${number} 季',
			'common.episodeNumberTitle' => ({required Object number, required Object title}) => '第 ${number} 集 — ${title}',
			'common.chapterNumber' => ({required Object number}) => '第 ${number} 章',
			'common.reconnect' => '重新連線',
			'common.viewAll' => '查看全部',
			'common.serversUnreachable' => '伺服器無法存取',
			'common.loading' => '載入中…',
			'common.fullscreen' => '全螢幕',
			'common.exitFullscreen' => '退出全螢幕',
			'common.ratingSource.critic' => '影評人',
			'common.ratingSource.audience' => '觀眾',
			'common.ratingSource.imdb' => 'IMDb',
			'common.ratingSource.tmdb' => 'TMDB',
			'common.ratingSource.rottenTomatoes' => 'Rotten Tomatoes',
			'common.ratingSource.simkl' => 'Simkl',
			'common.ratingSource.mal' => 'MyAnimeList',
			'common.ratingSource.anilist' => 'AniList',
			'common.ratingSource.trakt' => 'Trakt',
			'common.ratingSource.rottenTomatoesCritic' => 'Rotten Tomatoes 影評人',
			'common.ratingSource.rottenTomatoesAudience' => 'Rotten Tomatoes 觀眾',
			'common.ratingSource.metacritic' => 'Metacritic',
			'common.ratingSource.letterboxd' => 'Letterboxd',
			'common.notAvailable' => 'N/A',
			'common.url' => 'URL',
			'common.letterKeys' => 'ABC',
			'common.mediaKind.movie' => '電影',
			'common.mediaKind.show' => '劇集',
			'common.mediaKind.season' => '季',
			'common.mediaKind.episode' => '單集',
			'common.mediaKind.artist' => '藝術家',
			'common.mediaKind.album' => '專輯',
			'common.mediaKind.track' => '曲目',
			'common.mediaKind.collection' => '合集',
			'common.mediaKind.playlist' => '播放清單',
			'common.mediaKind.clip' => '短片',
			'common.mediaKind.photo' => '相片',
			'common.mediaKind.folder' => '資料夾',
			'common.stay' => '停留',
			'common.exitApp' => '出口',
			'common.exitAppBody' => '您確定要退出 Luroka 嗎？',
			'tvHints.select' => '選擇',
			'tvHints.browse' => '瀏覽',
			'tvHints.back' => '後退',
			'screens.licenses' => '授權條款',
			'screens.switchProfile' => '切換使用者',
			'screens.subtitleStyling' => '字幕樣式',
			'screens.mpvConfig' => 'mpv.conf 設定',
			'screens.logs' => '日誌',
			'mediaExtras.trailers' => '拖車',
			'mediaExtras.featurettes' => '特輯',
			'mediaExtras.interviews' => '訪談',
			'mediaExtras.deletedScenes' => '已刪除的場景',
			'mediaExtras.behindTheScenes' => '幕後花絮',
			'mediaExtras.scenesAndClips' => '場景和剪輯',
			'mediaExtras.other' => '其他附加服務',
			'update.available' => '有可用更新',
			'update.versionAvailable' => ({required Object version}) => '版本 ${version} 已發佈',
			'update.currentVersion' => ({required Object version}) => '目前版本：${version}',
			'update.skipVersion' => '跳過此版本',
			'update.viewRelease' => '查看版本詳情',
			'update.latestVersion' => '已安裝的版本為最新版本',
			'update.checkFailed' => '無法檢查更新',
			'supporter.title' => 'Luroka 支持者',
			'supporter.intro' => '一次性購買，支援 Luroka 的開發並解鎖額外裝飾：',
			'supporter.presetThemes' => '預設主題',
			'supporter.presetThemesDescription' => '餘燼、冰川、森林、李子和紙',
			'supporter.customTheme' => '自訂主題',
			'supporter.customThemeDescription' => '每種顏色都會自行選',
			'supporter.appIcons' => '應用程式圖標',
			'supporter.appIconsDescription' => '選擇備用 Luroka 圖標',
			'supporter.buy' => ({required Object price}) => '購買 ${price}',
			'supporter.loadingPrice' => '加載價格...',
			'supporter.restore' => '恢復購買',
			'supporter.pending' => '您的購買正在等待付款或批准。商店完成後，額外內容就會解鎖。',
			'supporter.thankYouTitle' => '感謝您對Luroka的支持',
			'supporter.thankYouBody' => '您的額外支持者已解鎖。',
			'supporter.tileSubtitle' => '一次性購買即可解鎖主題和應用程式圖標',
			'supporter.tileSubtitleThemesOnly' => '一次性購買即可解鎖主題',
			'supporter.tileUnlocked' => '感謝您的支持',
			'supporter.errors.storeUnavailable' => '無法購買。檢查您是否已登入商店並且允許在此裝置上進行購買。',
			'supporter.errors.productNotFound' => '您的商店目前無法購買支持者。',
			'supporter.errors.productQueryFailed' => '無法加載價格。檢查您的連線並重試。',
			'supporter.errors.purchaseFailed' => '購買沒有成功。再試一次。',
			'supporter.errors.restoreFailed' => '無法聯絡商店恢復您的購買。再試一次。',
			'supporter.errors.nothingToRestore' => '未找到此商店帳戶的支持者購買。',
			'settings.title' => '設定',
			'settings.supportDeveloper' => '贊助 Luroka',
			'settings.supportDeveloperDescription' => '透過 Liberapay 捐款支持開發者',
			'settings.language' => '語言',
			'settings.theme' => '主題',
			'settings.appearance' => '外觀',
			'settings.videoPlayback' => '影片播放',
			'settings.videoPlaybackDescription' => '設定播放行為',
			'settings.advanced' => '進階',
			'settings.episodePosterMode' => '單集海報樣式',
			'settings.seriesPoster' => '影集海報',
			'settings.seasonPoster' => '單季海報',
			'settings.episodeThumbnail' => '縮圖',
			'settings.homeHeroSize' => '輪播尺寸',
			'settings.homeHeroSizeSmall' => '小的',
			'settings.homeHeroSizeMedium' => '中等的',
			'settings.homeHeroSizeLarge' => '大的',
			'settings.secondsLabel' => '秒',
			'settings.minutesLabel' => '分鐘',
			'settings.secondsShort' => '秒',
			'settings.minutesShort' => '分',
			'settings.durationHint' => ({required Object min, required Object max}) => '輸入長度（${min}-${max}）',
			'settings.systemTheme' => '系統預設',
			'settings.lightTheme' => '霜白',
			'settings.darkTheme' => '石墨',
			'settings.oledTheme' => 'OLED 純黑',
			'settings.libraryDensity' => '媒體庫版面配置密度',
			'settings.desktopTextSize' => 'Text size',
			'settings.displayScale' => '介面縮放',
			'settings.compact' => '緊湊',
			'settings.comfortable' => '舒適',
			'settings.gridSpacing' => '網格間距',
			'settings.gridSpacingTight' => '緊湊',
			'settings.gridSpacingNormal' => '一般',
			'settings.gridSpacingSpacious' => '寬鬆',
			'settings.tvCornerSpotlightBackdrop' => '右上角焦點背景圖',
			'settings.tvCornerSpotlightBackdropDescription' => '在右上角顯示焦點內容圖片，而非填滿整個畫面',
			'settings.viewMode' => '檢視模式',
			'settings.gridView' => '網格檢視',
			'settings.listView' => '清單檢視',
			'settings.continueWatchingAction' => '繼續觀看操作',
			'settings.continueWatchingPlay' => '播放影片',
			'settings.continueWatchingDetails' => '開啟詳情頁',
			'settings.episodeAction' => '單集操作',
			'settings.episodePlay' => '播放',
			'settings.episodeDetails' => '開啟詳情頁',
			'settings.useGlobalHubs' => '使用首頁版面配置',
			'settings.useGlobalHubsDescription' => '顯示統一的首頁推薦欄，否則使用各媒體庫的推薦內容。',
			'settings.showServerNameOnHubs' => '在推薦欄顯示伺服器名稱',
			'settings.showServerNameOnHubsDescription' => '一律在推薦區標題中顯示伺服器名稱。',
			'settings.groupLibrariesByServer' => '依伺服器將媒體庫分組',
			'settings.groupLibrariesByServerDescription' => '將側邊欄中的媒體庫依伺服器進行分組。',
			'settings.alwaysKeepSidebarOpen' => '一律保持側邊欄展開',
			'settings.alwaysKeepSidebarOpenDescription' => '側邊欄保持展開狀態，內容區域自動調整',
			'settings.showUnwatchedCount' => '顯示未觀看數量',
			'settings.showUnwatchedCountDescription' => '在影集和單季上顯示未觀看的集數',
			'settings.showWatchedIndicators' => '顯示已觀看指示',
			'settings.showWatchedIndicatorsDescription' => '在已觀看的電影、影集和單集上顯示勾選標記',
			'settings.showEpisodeNumberOnCards' => '在卡片上顯示集數',
			'settings.showEpisodeNumberOnCardsDescription' => '在單集卡片上顯示季和集編號',
			'settings.showSeasonPostersOnTabs' => '在索引標籤上顯示單季海報',
			'settings.showSeasonPostersOnTabsDescription' => '在每季標籤上方顯示該季海報',
			'settings.tvFullCardLayout' => '完整 TV 卡片版面配置',
			'settings.tvFullCardLayoutDescription' => '使用僅顯示圖片的 TV 卡片，並在圖片上疊加演員姓名',
			'settings.focusGlow' => '焦點光暈',
			'settings.focusGlowDescription' => '在獲得焦點的卡片周圍顯示柔和的光暈',
			'settings.visualEffects' => '視覺效果',
			'settings.visualEffectsAuto' => '自動',
			'settings.visualEffectsAutoDescription' => '在效能較低的裝置上自動減少效果',
			'settings.visualEffectsFull' => '完整效果',
			'settings.visualEffectsReduced' => '簡化效果',
			'settings.visualEffectsReducedDescription' => '減少動畫並使用較低解析度的封面圖片',
			'settings.hideSpoilers' => '隱藏未觀看單集的劇透內容',
			'settings.hideSpoilersDescription' => '模糊未觀看單集的縮圖與描述',
			'settings.playerBackend' => '播放器引擎',
			'settings.playerBackendDescription' => 'mpv 可以播放更多格式並啟用更多功能 - 建議。如果在此裝置上播放失敗或卡頓，ExoPlayer 會提供協助。',
			'settings.exoPlayer' => 'ExoPlayer',
			'settings.mpv' => 'mpv',
			'settings.hardwareDecoding' => '硬體解碼',
			'settings.hardwareDecodingDescription' => '如果支援，使用硬體加速',
			'settings.playbackBuffer' => '播放緩衝',
			'settings.playbackBufferAuto' => '自動（建議）',
			'settings.playbackBufferLarge' => '大',
			'settings.playbackBufferExtraLarge' => '特大',
			'settings.playbackBufferDescription' => '針對不穩定的連線緩衝更多內容。也受緩衝大小限制。',
			'settings.defaultQualityTitle' => '預設畫質',
			'settings.streamingQualityOriginalHint' => '完全按照存儲的方式播放文件 - 最佳質量，使用最多頻寬',
			'settings.cellularQualityTitle' => '行動網路上的預設畫質',
			'settings.cellularQualitySameAsDefault' => '與預設畫質相同',
			'settings.directPlayCoveredQuality' => '以原始畫質播放較小影片',
			_ => null,
		} ?? switch (path) {
			'settings.directPlayCoveredQualityDescription' => '已在畫質限制內的影片直接播放，而非轉碼',
			'settings.videoCodecs' => '影片編解碼器',
			'settings.videoCodecsDescription' => '未勾選的編解碼器將由伺服器轉碼',
			'settings.videoCodecsAlwaysAccepted' => '一律接受',
			'settings.musicQualityTitle' => '音樂品質',
			'settings.subtitleStyling' => '字幕樣式',
			'settings.subtitleStylingDescription' => '調整字幕外觀',
			'settings.smallSkipDuration' => '短跳過時間',
			'settings.largeSkipDuration' => '長跳過時間',
			'settings.rewindOnResume' => '繼續播放時稍微倒轉',
			'settings.secondsUnit' => ({required Object seconds}) => '${seconds} 秒',
			'settings.defaultSleepTimer' => '預設睡眠計時器',
			'settings.automaticPauseScreen' => '自動暫停畫面',
			'settings.pauseAdaptive' => '自適應',
			'settings.pauseMinimal' => '精簡',
			'settings.cinematicPauseScreen' => '影院風格暫停畫面',
			'settings.cinematicPauseScreenDescription' => '在電視上暫停後顯示影片詳情',
			'settings.minutesUnit' => ({required Object minutes}) => '${minutes} 分鐘',
			'settings.rememberTrackSelections' => '記住每部影集或電影的音訊與字幕選擇',
			'settings.rememberTrackSelectionsDescription' => '記住每部影片的音軌與字幕選擇',
			'settings.rememberTrackSelectionsBackendRule' => 'Plex 會按檔案將每個選擇儲存在伺服器上；Jellyfin 還會開啟帳戶的「記住選擇」；不支援 Emby',
			'settings.followServerTrackSelections' => '使用伺服器為每集選擇的軌道',
			'settings.followServerTrackSelectionsDescription' => '切換劇集時，套用伺服器上為該集選擇的音訊與字幕，而不是沿用目前選擇',
			'settings.resumeMusicOnLaunch' => '記住音樂工作階段',
			'settings.resumeMusicOnLaunchDescription' => '應用程式啟動時，將上次播放的歌曲在停止處以暫停狀態開啟',
			'settings.showChapterMarkersOnTimeline' => '在進度條上顯示章節標記',
			'settings.showChapterMarkersOnTimelineDescription' => '依章節分段顯示進度條',
			'settings.specialsOrdering' => '特別篇依集數排序',
			'settings.specialsOrderingDescription' => '特別篇在影集觀看順序中的播放位置',
			'settings.specialsOrderingServer' => '依伺服器順序',
			'settings.specialsOrderingAirDate' => '依播出日期交錯',
			'settings.specialsOrderingLast' => '一般季數之後',
			'settings.clickVideoTogglesPlayback' => '點選影片可切換播放或暫停',
			'settings.clickVideoTogglesPlaybackDescription' => '點選影片即可播放或暫停，而不顯示控制面板。',
			'settings.videoPlayerControls' => '影片播放器控制',
			'settings.keyboardShortcuts' => '鍵盤快速鍵',
			'settings.keyboardShortcutsDescription' => '自訂鍵盤快速鍵',
			'settings.videoPlayerNavigation' => '影片播放器導覽',
			'settings.videoPlayerNavigationDescription' => '使用方向鍵導覽影片播放器控制項',
			'settings.watchTogetherRelay' => '一起看中繼伺服器',
			'settings.watchTogetherRelayDescription' => '公共開放觀看派對接力，除非您自己設置',
			'settings.watchTogetherRelayHint' => 'https://my-relay.example.com',
			'settings.watchTogetherRelayInvalid' => '請輸入有效的 HTTP 或 HTTPS 中繼伺服器根網址。',
			'settings.crashReporting' => '當機報告',
			'settings.crashReportingDescription' => '傳送當機報告以協助改善應用程式',
			'settings.debugLogging' => '偵錯日誌',
			'settings.debugLoggingDescription' => '啟用詳細日誌記錄以便進行疑難排解',
			'settings.viewLogs' => '查看日誌',
			'settings.viewLogsDescription' => '查看應用程式日誌記錄',
			'settings.clearImageCache' => '清除圖片快取',
			'settings.clearImageCacheDescription' => '清除已快取的封面圖片與縮圖。圖片在重新下載前載入速度可能較慢。',
			'settings.clearImageCacheSuccess' => '圖片快取已成功清除',
			'settings.resetSettings' => '重設設定',
			'settings.resetSettingsDescription' => '恢復預設設定。此操作無法復原。',
			'settings.resetSettingsSuccess' => '設定重設成功',
			'settings.backup' => '備份',
			'settings.exportSettings' => '匯出設定',
			'settings.exportSettingsDescription' => '將您的偏好設定儲存至檔案',
			'settings.exportSettingsSuccess' => '設定已匯出',
			'settings.importSettings' => '匯入設定',
			'settings.importSettingsDescription' => '從檔案還原偏好設定',
			'settings.importSettingsConfirm' => '這將覆蓋您目前的設定。要繼續嗎？',
			'settings.importSettingsSuccess' => '設定已匯入',
			'settings.importSettingsInvalidFile' => '此檔案不是有效的 Luroka 設定匯出檔',
			'settings.importSettingsNoUser' => '匯入設定前請先登入',
			'settings.shortcutsReset' => '快速鍵已重設為預設值',
			'settings.resetShortcutsConfirm' => '這會將您的自訂快捷方式替換為預設快捷方式。繼續？',
			'settings.about' => '關於',
			'settings.aboutDescription' => '應用程式資訊與授權條款',
			'settings.updates' => '更新',
			'settings.updateAvailable' => '有可用更新',
			'settings.checkForUpdates' => '檢查更新',
			'settings.autoCheckUpdatesOnStartup' => '啟動時自動檢查更新',
			'settings.autoCheckUpdatesOnStartupDescription' => '啟動時若有可用更新便顯示通知',
			'settings.validationErrorEnterNumber' => '請輸入有效的數字',
			'settings.validationErrorDuration' => ({required Object min, required Object max, required Object unit}) => '長度必須介於 ${min} 與 ${max} ${unit} 之間',
			'settings.shortcutAlreadyAssigned' => ({required Object action}) => '該快速鍵已指派給 ${action}',
			'settings.shortcutUpdated' => ({required Object action}) => '已更新 ${action} 的快速鍵',
			'settings.saveFailed' => '無法儲存變更。請重試。',
			'settings.autoPlayAndSkip' => '自動播放與跳過',
			'settings.autoPlayNextEpisode' => '自動播放下一集',
			'settings.autoPlayNextEpisodeDescription' => '目前單集結束時自動播放下一集',
			'settings.shuffleStartsFromBeginning' => '隨機播放從頭開始',
			'settings.shuffleStartsFromBeginningDescription' => '隨機播放時每集從頭開始播放，而非繼續播放',
			'settings.playNextCountdown' => '下一集倒數計時',
			'settings.playNextCountdownImmediate' => '立即播放',
			'settings.skipIntroMode' => '跳過片頭',
			'settings.skipIntroModeOffDescription' => '正常播放片頭，不顯示跳過按鈕',
			'settings.skipIntroModeButtonDescription' => '片頭開始時顯示跳過按鈕',
			'settings.skipIntroModeAutoDescription' => '在下方設定的延遲後自動跳過片頭',
			'settings.skipCreditsMode' => '跳過片尾',
			'settings.skipCreditsModeOffDescription' => '正常播放片尾，不顯示跳過按鈕',
			'settings.skipCreditsModeButtonDescription' => '片尾開始時顯示跳過按鈕',
			'settings.skipCreditsModeAutoDescription' => '自動跳過片尾並播放下一集',
			'settings.skipMarkerModeOff' => '關閉',
			'settings.skipMarkerModeButton' => '顯示按鈕',
			'settings.skipMarkerModeAuto' => '自動',
			'settings.forceSkipMarkerFallback' => '強制使用備用標記',
			'settings.forceSkipMarkerFallbackDescription' => '即使 Plex 有標記，也強制使用章節標題模式',
			'settings.autoSkipDelay' => '自動跳過延遲',
			'settings.autoSkipDelayDescription' => ({required Object seconds}) => '自動跳過前等待 ${seconds} 秒',
			'settings.introPattern' => '片頭標記模式',
			'settings.introPatternDescription' => '用於比對章節標題中片頭標記的正規表示式',
			'settings.creditsPattern' => '片尾標記模式',
			'settings.creditsPatternDescription' => '用於比對章節標題中片尾標記的正規表示式',
			'settings.invalidRegex' => '無效的正規表示式',
			'settings.regex' => '正規表示式',
			'settings.downloads' => '下載',
			'settings.downloadLocationDescription' => '選擇下載內容的儲存位置',
			'settings.downloadLocationDefault' => '預設（應用程式專屬儲存空間）',
			'settings.downloadLocationCustom' => '自訂位置',
			'settings.selectFolder' => '選擇資料夾',
			'settings.resetToDefault' => '重設為預設值',
			'settings.currentPath' => ({required Object path}) => '目前路徑：${path}',
			'settings.downloadLocationChanged' => '下載位置已變更',
			'settings.downloadLocationReset' => '下載位置已重設為預設值',
			'settings.downloadLocationInvalid' => '所選資料夾不具寫入權限',
			'settings.downloadLocationPickerUnavailable' => '此裝置無法選擇資料夾',
			'settings.downloadOnWifiOnly' => '僅在 Wi-Fi 連線時下載',
			'settings.downloadOnWifiOnlyDescription' => '使用行動網路時不會下載',
			'settings.downloadWifiScope' => '適用於此裝置上的所有使用者設定檔與下載。',
			'settings.autoRemoveWatchedDownloads' => '自動移除已觀看的下載內容',
			'settings.autoRemoveWatchedDownloadsDescription' => '自動刪除已觀看的下載影片',
			'settings.cellularDownloadBlocked' => '使用行動網路時無法下載。請改用 Wi-Fi 或變更設定。',
			'settings.maxVolume' => '最大音量',
			'settings.maxVolumeDescription' => '允許音量調大至 100% 以上，以適應聲音過小的媒體',
			'settings.maxVolumePercent' => ({required Object percent}) => '${percent}%',
			'settings.discordRichPresence' => 'Discord 狀態整合（Rich Presence）',
			'settings.discordRichPresenceDescription' => '在 Discord 上顯示您正在觀看的內容',
			'settings.services' => '外部服務',
			'settings.servicesDescription' => '連結 Trakt、MyAnimeList、Seerr 等服務',
			'settings.manageLibrariesDescription' => '重新排序與隱藏媒體庫',
			'settings.companionRemoteServer' => '隨身遙控器伺服器',
			'settings.companionRemoteServerDescription' => '允許區域網路中的行動裝置控制此應用程式',
			'settings.companionRemoteServerStartFailed' => '無法啟動隨身遙控器伺服器',
			'settings.companionRemoteServerStopFailed' => '無法停止隨身遙控器伺服器',
			'settings.autoPip' => '自動進入子母畫面',
			'settings.autoPipDescription' => '播放影片時離開應用程式將自動進入子母畫面模式',
			'settings.matchContentFrameRate' => '符合影片影格率',
			'settings.matchContentFrameRateDescription' => '將顯示器更新率同步至影片影格率',
			'settings.matchContentResolution' => '符合內容解析度',
			'settings.matchContentResolutionDescription' => '將顯示切換為影片的原生解析度，由電視負責升頻。播放期間選單與字幕也會一併放大',
			'settings.matchRefreshRate' => '同步螢幕更新率',
			'settings.matchRefreshRateDescription' => '全螢幕時同步顯示器更新率',
			'settings.matchDynamicRange' => '同步動態範圍',
			'settings.matchDynamicRangeDescription' => 'HDR 內容切換至 HDR，播放結束切回 SDR',
			'settings.displaySwitchDelay' => '顯示器切換延遲時間',
			'settings.tunneledPlayback' => '通道化播放（Tunneled Playback）',
			'settings.tunneledPlaybackDescription' => '使用影片通道模式。若 HDR 播放出現黑畫面或動態卡頓，請停用此項。',
			'settings.audioPassthrough' => '音訊直通',
			'settings.audioPassthroughDescription' => '將 Dolby/DTS 音訊不經重新編碼，直接傳送至擴大機或電視以保留環繞音效。若播放無聲，請關閉此設定。',
			'settings.audioPassthroughDescriptionApple' => '使用 Apple 原生 Dolby 解碼器處理 Dolby Digital Plus（包括 Atmos）。DTS 與 TrueHD 仍以多聲道 PCM 播放。若沒有聲音，請關閉此設定。',
			'settings.audioPassthroughDescriptionAppleSpatial' => '使用 Apple 的原生杜比解碼器實現杜比數位+ (Dolby Digital Plus)，包括 Atmos。在 iOS、iPadOS 和 tvOS 26 或更高版本上，TrueHD Atmos 和 DTS:X 作為空間音訊播放。其他 DTS 和 TrueHD 曲目則作為多通道 PCM 播放。如果沒有聲音請關閉。',
			'settings.audioPassthroughOverriddenByNormalization' => '音量標準化開啟時停用',
			'settings.audioChannelLimit' => '音訊頻道',
			'settings.audioChannelLimitDescription' => '為無法播放每個聲道的揚聲器、耳機或 HDMI 設定混合解碼音頻',
			'settings.audioChannelLimitOriginal' => '原來的',
			'settings.audioChannelLimitOriginalDescription' => '播放曲目中的每個頻道',
			'settings.audioChannelLimitSurround51' => '高達5.1',
			'settings.audioChannelLimitSurround51Description' => '對於僅採用 5.1 PCM 的電視和接收器，將 7.1 混合到 5.1。直通不受影響。',
			'settings.audioChannelLimitStereo' => '立體聲',
			'settings.audioChannelLimitStereoDescription' => '為立體聲揚聲器或耳機混合兩個聲道。關閉直通。',
			'settings.downmixCenterBoost' => '中置聲道增強',
			'settings.downmixCenterBoostValue' => ({required Object db}) => '${db} dB',
			'settings.downmixCenterBoostLabel' => '增強（dB）',
			'settings.downmixCenterBoostShort' => 'dB',
			'settings.audioDownmixNormalize' => '下混時音量標準化',
			'settings.audioDownmixNormalizeDescription' => '降低混音電平以防止破音。關閉以保持原始音量（大音量場景可能會失真）。',
			'settings.dvConversionMode' => 'Dolby Vision 轉換模式',
			'settings.dvConversionModeDescription' => '選擇如何處理 Dolby Vision Profile 7 檔案。',
			'settings.dvConversionAuto' => '自動',
			'settings.dvConversionNative' => '原生 / 停用',
			'settings.dvConversionDv81' => 'P7 → P8.1',
			'settings.dvConversionHevcStrip' => 'P7 → HEVC',
			'settings.dvConversionAutoDescription' => '自動偵測裝置相容性並使用一般備援機制',
			'settings.dvConversionNativeDescription' => '強制使用原生 DV7 並停用 DV 轉換重試',
			'settings.dvConversionDv81Description' => '強制將內嵌的 RPU 轉換為 Dolby Vision Profile 8.1',
			'settings.dvConversionHevcStripDescription' => '移除 Dolby Vision RPU/EL 層，並以一般 HEVC 呈現',
			'settings.disableDolbyVision' => '停用 Dolby Vision',
			'settings.disableDolbyVisionDescription' => '檔案包含 HDR10 或 HLG 層時，改為播放該層而非 Dolby Vision',
			'settings.hdrSdrConversion' => 'HDR 轉 SDR',
			'settings.hdrSdrConversionDescription' => '選擇在顯示器無法顯示 HDR 時由誰轉換 HDR 影片。',
			'settings.hdrSdrConversionAuto' => '自動',
			'settings.hdrSdrConversionAutoDescription' => 'Android 9 及更新版本使用裝置，較舊版本使用播放器',
			'settings.hdrSdrConversionDevice' => '裝置',
			'settings.hdrSdrConversionDeviceDescription' => '由裝置的視訊硬體轉換。速度最快，但色彩取決於裝置',
			'settings.hdrSdrConversionPlayer' => '播放器',
			'settings.hdrSdrConversionPlayerDescription' => '由播放器轉換。色彩一致，但在低階電視盒上 4K 可能卡頓',
			'settings.deinterlace' => '去交錯',
			'settings.deinterlaceDescription' => '移除交錯影片中的梳狀雜訊（僅限 mpv 播放器）',
			'settings.deinterlaceOff' => '離開',
			'settings.deinterlaceOffDescription' => '顯示解碼後的隔行掃描視頻',
			'settings.deinterlaceVideo' => '影片',
			'settings.deinterlaceVideoDescription' => '將每個字段變成一個完整的幀。用於電視視訊拍攝，例如體育、新聞和音樂會',
			'settings.deinterlaceFilm' => '電影',
			'settings.deinterlaceFilmDescription' => '將電視電影和動畫的原始畫面恢復至 NTSC DVD 上常見的 29.97 fps。電視影片拍攝時斷斷續續。直播電視使用視頻',
			'settings.requireProfileSelectionOnOpen' => '開啟應用程式時要求選擇使用者',
			'settings.requireProfileSelectionOnOpenDescription' => '每次開啟應用程式時顯示使用者設定檔選擇畫面',
			'settings.forceTvMode' => '強制 TV 模式',
			'settings.forceTvModeKeepTitle' => '保留電視佈置？',
			'settings.forceTvModeKeepBody' => ({required Object seconds}) => '電視佈局是為遙控器而設計的。恢復到 ${seconds} 中的正常佈局。',
			'settings.forceTvModeKeepConfirm' => '保留電視版面',
			'settings.forceTvModeReverted' => '電視版面已恢復',
			'settings.forceTvModeDescription' => '強制使用 TV 介面版面。適用於無法自動辨識 TV 的裝置。需要重新啟動。',
			'settings.classicDesktopLayout' => '經典桌面版面',
			'settings.classicDesktopLayoutDescription' => '使用具側邊導覽的桌面版面，而不是 TV 版面',
			'settings.startInFullscreen' => '以全螢幕模式啟動',
			'settings.startInFullscreenDescription' => '啟動時直接以全螢幕開啟 Luroka',
			'settings.exitFullscreenOnPlayerClose' => '關閉播放器時退出全螢幕',
			'settings.exitFullscreenOnPlayerCloseDescription' => '關閉影片播放器時自動退出全螢幕模式',
			'settings.autoHidePerformanceOverlay' => '自動隱藏效能疊加層',
			'settings.autoHidePerformanceOverlayDescription' => '效能疊加層隨播放控制面板一起淡入或淡出',
			'settings.showNavBarLabels' => '顯示導覽列標籤',
			'settings.showNavBarLabelsDescription' => '在導覽列圖示下方顯示文字標籤',
			'settings.startupSection' => '啟動頁面',
			'settings.showExploreTab' => '顯示探索分頁',
			'settings.showExploreTabDescription' => '顯示探索分頁，其中包含來自 Plex Discover 和已連結追蹤服務的內容',
			'settings.liveTvDefaultFavorites' => '預設顯示最愛頻道',
			'settings.liveTvDefaultFavoritesDescription' => '開啟直播電視時僅顯示最愛頻道',
			'settings.general' => '一般',
			'settings.generalDescription' => '語言、啟動與視窗行為',
			'settings.languageAndRegion' => '語言與地區',
			'settings.startup' => '啟動',
			'settings.display' => '顯示器',
			'settings.libraryAndCards' => '媒體庫與卡片',
			'settings.homeScreen' => '主畫面',
			'settings.navigation' => '導覽',
			'settings.window' => '視窗',
			'settings.liveTv' => '直播電視',
			'settings.player' => '播放器',
			'settings.videoAndDisplay' => '影片與顯示器',
			'settings.audio' => '音訊',
			'settings.quality' => '畫質',
			'settings.subtitles' => '字幕',
			'settings.seekAndTiming' => '跳轉與計時',
			'settings.behavior' => '行為',
			'settings.gestures' => '手勢',
			'settings.gestureBrightnessSwipe' => '亮度滑動手勢',
			'settings.gestureBrightnessSwipeDescription' => '在螢幕左側邊緣上下滑動以調整亮度',
			'settings.gestureVolumeSwipe' => '音量滑動手勢',
			'settings.gestureVolumeSwipeDescription' => '在螢幕右側邊緣上下滑動以調整音量',
			'settings.gesturePinchToZoom' => '雙指縮放',
			'settings.gesturePinchToZoomDescription' => '在影片上雙指捏合以放大或縮小',
			'settings.rememberBrightnessLevel' => '記住亮度',
			'settings.rememberBrightnessLevelDescription' => '以上次滑動設定的亮度開始播放',
			'settings.controls' => '控制',
			'settings.rememberPlayerChanges' => '記住播放器變更',
			'settings.rememberPlayerChangesDescription' => '播放期間所做的變更要儲存並從何處重新套用',
			'settings.scopePlaybackSpeed' => '播放速度',
			'settings.scopeShaderPreset' => '著色器預設',
			'settings.scopeAspectRatio' => '顯示比例',
			'settings.scopeSyncOffsets' => '音訊與字幕同步',
			'settings.playerScopeOff' => '不要儲存',
			'settings.playerScopeGlobal' => '全部',
			'settings.playerScopeLibrary' => '依媒體庫',
			'settings.playerScopeTitle' => '依影集或電影',
			'settings.exportDialogTitle' => '匯出 Luroka 設定',
			'settings.velvetHourTheme' => '天鵝絨時光',
			'settings.backdropBrightness' => '背景亮度',
			'settings.backdropBrightnessDescription' => '調整首頁與作品圖片上的暗化程度。預設值為 100%。',
			'settings.showEarlyNextEpisode' => '在目前集數結束前顯示下一集',
			'settings.showEarlyNextEpisodeDescription' => '在片尾字幕期間或最後 30 秒顯示下一集。',
			'themeEditor.builtIn' => '內建',
			'themeEditor.presets' => '預設',
			'themeEditor.custom' => '風俗',
			'themeEditor.customEmpty' => '尚未創建',
			'themeEditor.editCustom' => '編輯自訂主題',
			'themeEditor.editCustomDescription' => '自己選擇每種顏色',
			'themeEditor.locked' => '與支持者一起解鎖',
			'themeEditor.savedLocked' => '已儲存 — 透過支持者解鎖',
			'themeEditor.title' => '自訂主題',
			'themeEditor.startFrom' => '開始於',
			'themeEditor.startFromDescription' => '複製另一個主題的所有顏色',
			'themeEditor.colors' => '顏色',
			'themeEditor.preview' => '預覽',
			'themeEditor.slots.bg' => '背景',
			'themeEditor.slots.surface' => '表面',
			'themeEditor.slots.outline' => '大綱',
			'themeEditor.slots.text' => '文字',
			'themeEditor.slots.textMuted' => '次要文本',
			'themeEditor.slots.accent' => '口音',
			'themeEditor.opacity' => '不透明度',
			'themeEditor.hexHint' => '#RRGGBB 或 #AARRGGBB',
			'themeEditor.fromOtherThemes' => '來自其他主題',
			'themeEditor.swatchLabel' => ({required Object theme, required Object color}) => '${theme} ${color}',
			'themeEditor.contrast.textOnBg' => '背景上的文字',
			'themeEditor.contrast.textOnSurface' => '表面文字',
			'themeEditor.contrast.textMutedOnBg' => '背景上的輔助文本',
			'themeEditor.contrast.textMutedOnSurface' => '表面上的輔助文字',
			'themeEditor.contrast.accentOnBg' => '背景強調',
			'themeEditor.contrast.accentOnSurface' => '表面強調',
			'themeEditor.contrast.labelOnAccent' => '強調按鈕標籤',
			'themeEditor.lowContrast' => ({required Object pair, required Object ratio, required Object minimum}) => '${pair}：${ratio}：1，低於建議的${minimum}：1',
			'themeEditor.discardTitle' => '放棄更改？',
			'themeEditor.discardMessage' => '您未儲存的顏色變更將會遺失。',
			'themeEditor.discard' => '丟棄',
			'themeEditor.previewCardTitle' => ({required Object number}) => '影集 ${number}',
			'themeEditor.previewCardSubtitle' => ({required Object minutes}) => '${minutes} 剩餘時間',
			'themeEditor.previewSwitch' => '自動播放',
			'themeEditor.previewMutedText' => '輔助文字讀起來像這樣',
			'seriesBrowser.oneEpisode' => '1 集',
			'seriesBrowser.watchedCount' => ({required Object count}) => '${count} 已觀看',
			'seriesBrowser.episodeCount' => ({required Object count}) => '${count} 劇集',
			'seriesBrowser.episodesFor' => ({required Object season}) => '${season} · 劇集',
			'seriesBrowser.enterHint' => '選擇：開放季節·↓：劇集',
			'titlePage.genre' => '類型',
			'titlePage.remaining' => ({required Object time}) => '剩餘${time}',
			'titlePage.continueEpisode' => ({required Object season, required Object episode}) => '繼續 S${season} E${episode}',
			'titlePage.watchlist' => '注意列表',
			'titlePage.more' => '更多的',
			'tvMenus.appearanceDescription' => '主題、螢幕邊距和海報',
			'lurokaPlayer.title' => '播放器設定',
			'lurokaPlayer.watch' => '手錶',
			'lurokaPlayer.watchDescription' => '設定節奏、放鬆並決定接下來要播放什麼。',
			'lurokaPlayer.picture' => '圖片設定',
			'lurokaPlayer.pictureDescription' => '縮放、HDR 和視訊處理',
			'lurokaPlayer.sound' => '音訊和字幕',
			'lurokaPlayer.audioSettings' => '音訊設定',
			'lurokaPlayer.soundDescription' => '時間、音量和音訊輸出',
			'lurokaPlayer.chooseTracks' => '選擇語言和字幕軌道',
			'lurokaPlayer.tools' => '先進的',
			'lurokaPlayer.toolsDescription' => '播放訊息和診斷',
			'lurokaPlayer.preferences' => '播放首選項',
			'lurokaPlayer.preferencesDescription' => '您的電影院，您的預設值。從聲音和字幕開始，然後微調串流媒體和螢幕。',
			'lurokaPlayer.streamPreferences' => '串流品質',
			'lurokaPlayer.displayPreferences' => '展示',
			'lurokaPlayer.enginePreferences' => '進階播放器選項',
			'lurokaPlayer.seekPreferences' => '尋求',
			'lurokaPlayer.watchPreferences' => '自動播放和跳過',
			'lurokaPlayer.rememberPreferences' => '記住偏好',
			'lurokaSettings.quickSetup' => '快速設定',
			'lurokaSettings.quickSetupDescription' => '從基本要素開始：更流暢的電視瀏覽、舒適的螢幕適應、您的主頁佈局和播放首選項。',
			'lurokaSettings.experience' => '您的經歷',
			'lurokaSettings.experienceDescription' => '讓 Luroka 感覺良好：外觀、語言、播放、庫和螢幕時間。',
			'lurokaSettings.remoteHint' => '↑ ↓ 瀏覽類別 · → / 選擇開啟選項 · ← 返回類別',
			'playerChrome.browse' => '章節和隊列',
			'playerChrome.backToPlayback' => '返回播放',
			'playerChrome.nowPlaying' => '正在播放',
			'playerChrome.options' => '玩家選項',
			'tvLayout.screenMargins' => '電視螢幕邊距',
			'tvLayout.screenMarginsDescription' => '如果您的電視截斷了部分圖片，請縮小應用程式的邊緣',
			'tvLayout.screenMarginsDefault' => '0%（預設）',
			'studios.exploreStudio' => ({required Object name}) => '探索${name}',
			'studios.browseStudio' => '瀏覽工作室',
			'studios.checkingCopies' => '檢查其他庫...隨時選擇一個已知的副本。',
			'studios.incompleteCopies' => '有些庫無法檢查。選擇已知副本或取消並重試。',
			'studios.partialFavorites' => '某些收藏夾無法載入。選擇刷新以重試。',
			'studios.copyLookupFailedTitle' => '無法檢查所有副本',
			'studios.copyLookupFailedMessage' => '有些圖書館沒有回應。您可以開啟已找到的副本之一或取消並重試。',
			'studios.openKnownCopies' => '顯示已知副本',
			'studios.browseAll' => '瀏覽全部',
			'studios.titleCount' => ({required Object count}) => '${count} 標題',
			'studios.topRated' => '評價最高',
			'studios.mostWatched' => '您的圖書館中觀看次數最多的',
			'studios.collection' => '工作室系列',
			'studios.loadedTitles' => ({required Object count}) => '${count} 標題已加載',
			'studios.sort' => '對標題進行排序',
			'studios.sortTitleAscending' => '標題 A-Z',
			'studios.sortTitleDescending' => '標題 Z–A',
			'studios.sortNewest' => '最新發布',
			'studios.sortOldest' => '最舊的版本',
			'studios.sortAdded' => '最近新增',
			'studios.sortEpisodeAdded' => '最近新增的劇集',
			'studios.sortRating' => '最高評價',
			'studios.title' => '按工作室瀏覽',
			'studios.all' => '全部',
			'studios.movies' => '電影',
			'studios.shows' => '電視節目',
			'studios.loadMore' => '載入更多標題',
			'studios.empty' => '您目前可見的圖書館中沒有匹配的標題。',
			'studios.retry' => '無法載入更多標題 — 選擇重試',
			'studios.description' => '在您的圖書館中探索該工作室的電影和節目。',
			'dashboard.previousFeature' => '上一個特色標題',
			'dashboard.nextFeature' => '下一個特色標題',
			'dashboard.cinemaHome' => '家',
			'dashboard.episodeFallback' => '電視劇集',
			'dashboard.timeLeft' => ({required Object minutes}) => '還剩 ${minutes} 分鐘',
			'dashboard.timeLeftHours' => ({required Object hours, required Object minutes}) => '還剩 ${hours} 小時 ${minutes} 分鐘',
			'dashboard.spoilerHidden' => '您的劇透偏好隱藏了劇集詳細資訊。',
			'dashboard.synopsisUnavailable' => '開啟詳細資訊以查看有關此標題的更多資訊。',
			'dashboard.yourSpace' => '您的空間',
			'dashboard.title' => '你的電影院。',
			'dashboard.subtitle' => '選擇一個故事，或尋找下一個故事。',
			'dashboard.featured' => 'LUROKA 精選',
			'dashboard.jumpBackIn' => '繼續觀看',
			'dashboard.episodeLabel' => ({required Object season, required Object episode}) => 'S${season} · E${episode}',
			'dashboard.anotherPick' => '另一個選擇',
			'dashboard.exploreSeries' => '探索系列',
			'dashboard.showFeatured' => '主頁聚焦',
			'dashboard.showFeaturedDescription' => '在主頁頂部顯示精選電影和節目。',
			'lurokaCatalog.aboutPerson' => '在聚光燈下',
			'lurokaCatalog.biographyUnavailable' => '該伺服器無法提供傳記。',
			'lurokaCatalog.filmography' => '您圖書館中的電影和節目',
			'lurokaCatalog.recommended' => '發現',
			'lurokaCatalog.browse' => '所有標題',
			'lurokaCatalog.collections' => '收藏',
			'lurokaCatalog.browseHint' => '探索您的目錄。使用過濾器和排序來塑造選擇。',
			'lurokaCatalog.recommendedHint' => '尋找你的下一個故事',
			'lurokaCatalog.details' => '故事背後',
			'referenceDetails.oneEpisodeLeft' => '還剩 1 集',
			'referenceDetails.playAll' => '播放全部',
			'referenceDetails.present' => '展示',
			'referenceDetails.continuing' => '繼續',
			'referenceDetails.upNext' => '接下來',
			'referenceDetails.episodesLeft' => ({required Object count}) => '${count} 還剩幾集',
			'lurokaThemes.patina' => '銅鏽',
			'lurokaThemes.afterimage' => '殘像',
			'lurokaThemes.letterpress' => '活版印刷',
			'lurokaThemes.title' => 'Luroka 戲院調色盤',
			'lurokaThemes.coral' => '珊瑚',
			'lurokaThemes.ocean' => '海洋',
			'lurokaThemes.jade' => '翡翠',
			'lurokaThemes.amethyst' => '紫水晶',
			'lurokaThemes.silverScreen' => '銀幕',
			'lurokaThemes.blackCherry' => '黑櫻桃',
			'lurokaThemes.darkThemes' => '入夜',
			'lurokaThemes.lightThemes' => '日光',
			'lurokaThemes.moreThemes' => '更多主題',
			'lurokaThemes.moreThemesDescription' => '瀏覽其他調色板和自訂顏色',
			'lurokaThemes.obsidian' => '黑曜石',
			'lurokaThemes.nocturne' => '夜曲',
			'lurokaThemes.burgundy' => '勃根地',
			'lurokaThemes.slate' => '板岩',
			'lurokaThemes.espresso' => '濃縮咖啡',
			'lurokaThemes.pearl' => '珍珠',
			'lurokaThemes.linen' => '亞麻',
			'lurokaThemes.sunrise' => '日出',
			'lurokaThemes.coastal' => '海岸',
			'lurokaThemes.latte' => '拿鐵',
			'lurokaThemes.sage' => '鼠尾草',
			'lurokaThemes.lavender' => '薰衣草',
			'customPerformance.title' => '性能與效果',
			'customPerformance.fireStickMode' => '低功耗設備模式',
			'customPerformance.description' => '使用簡化效果、靜態背景、上限為 720p 的圖稿以及 40 MiB 影像快取。啟用後，這會覆蓋視覺效果；關閉它會恢復您的視覺效果首選項。',
			'customPerformance.detailsTitle' => '性能細節',
			'customPerformance.details' => '主動效果、圖像快取限制和瀏覽效能測量',
			'customPerformance.effectsTier' => '主動效果圖層',
			'customPerformance.imageCache' => '影像快取限制',
			'customPerformance.measurement' => '瀏覽測量',
			'customPerformance.measureInstructions' => '開始 20 秒的範例，返回主頁，然後使用遙控器進行瀏覽。返回此處查看結果。在模式開啟和關閉的情況下重複相同的操作進行比較。這衡量的是 Flutter UI 的工作情況，而不是視訊解碼器的效能。',
			'customPerformance.startSample' => '開始 20 秒範例',
			'customPerformance.stopSample' => '立即完成樣品',
			'customPerformance.sampling' => '取樣 — 返回首頁並瀏覽。結果將保存在這裡。',
			'customPerformance.frames' => '採樣幀數',
			'customPerformance.slowFrames' => '框架超出預算',
			'customPerformance.buildP95' => 'UI 建置時間（第 95 個百分位）',
			'customPerformance.rasterP95' => '光柵時間（第 95 百分位）',
			'customPerformance.frameBudget' => '每幀預算',
			'customPerformance.processMemory' => '範例結束時的應用程式進程內存',
			'customPerformance.noFrames' => '未捕捉任何渲染幀。啟動另一個範例並瀏覽該應用程式。',
			'homeLayout.upcomingRestoreHint' => '之後可在「自訂首頁」恢復顯示影集。',
			'homeLayout.hideUpcoming' => '從即將播出的單集中隱藏',
			'homeLayout.hiddenUpcoming' => '從即將播出的單集隱藏的影集',
			'homeLayout.noHiddenUpcoming' => '沒有隱藏的影集',
			'homeLayout.manageStudios' => '選擇並訂購工作室',
			'homeLayout.manageStudiosDescription' => '選擇此設定檔中顯示的工作室，並安排它們的順序。',
			'homeLayout.studioUnavailable' => '只有在您選擇的庫中找到的工作室才會出現在主頁上。',
			'homeLayout.showAllStudios' => '顯示所有工作室',
			'homeLayout.hideAllStudios' => '隱藏所有工作室',
			'homeLayout.reorderStudio' => '更改工作室順序',
			'homeLayout.tvSpotlightStyle' => '焦點展示樣式',
			'homeLayout.immersiveCinema' => '沉浸式電影',
			'homeLayout.livingSpotlight' => '動態焦點',
			'homeLayout.landscapeCards' => '橫向',
			'homeLayout.posterCards' => '海報',
			'homeLayout.episodeThumbnails' => '繼續觀看中的劇集影像',
			'homeLayout.episodeThumbnailsDescription' => '在“繼續觀看”和“下一步”中顯示劇集圖像而不是系列或季海報。',
			'homeLayout.spotlightSource' => '精選內容來源',
			'homeLayout.spotlightSourceDescription' => '「為您推薦」使用該個人資料在此裝置上的檢視活動，以及收藏夾和圖書館標題。',
			'homeLayout.spotlightForYou' => '為你',
			'homeLayout.spotlightForYouDescription' => '使用此個人資料在此裝置上的觀看活動，混合您正在觀看的內容、收藏夾、新增內容和趨勢。',
			'homeLayout.spotlightTrending' => '流行趨勢',
			'homeLayout.spotlightTrendingDescription' => '您圖書館中的熱門電影和節目。',
			'homeLayout.spotlightContinue' => '繼續觀看',
			'homeLayout.spotlightContinueDescription' => '您已開始的標題和可以繼續的劇集。',
			'homeLayout.spotlightFavorites' => '從你的最愛',
			'homeLayout.spotlightInspired' => '受到您的觀看啟發',
			'homeLayout.spotlightNextUp' => '接下來',
			'homeLayout.title' => '個人化主頁',
			'homeLayout.description' => '選擇此設定檔的行順序和可見性。選擇一行以移動或隱藏它。',
			'homeLayout.rows' => '主行',
			'homeLayout.progressLayout' => '繼續觀看並下一步',
			'homeLayout.progressCombined' => '組合成一排',
			'homeLayout.progressSeparate' => '單獨的行',
			'homeLayout.progressDescription' => '當伺服器支援時，單獨的下一個。其他伺服器保持合併。',
			'homeLayout.visible' => '可見的',
			'homeLayout.hidden' => '隱',
			'homeLayout.showRow' => '顯示行',
			'homeLayout.hideRow' => '隱藏行',
			'homeLayout.moveUp' => '向上移動',
			'homeLayout.moveRow' => '移動列',
			'homeLayout.moveToTop' => '移到最上方',
			'homeLayout.moveToBottom' => '移到最下方',
			'homeLayout.undo' => '復原',
			'homeLayout.serverArt' => '優先使用伺服器圖片',
			'homeLayout.minimal' => '極簡',
			'homeLayout.addRow' => '新增列',
			'homeLayout.cardStyle' => '卡片樣式',
			'homeLayout.rowSearch' => '搜尋列',
			'homeLayout.progressHelp' => '「繼續觀看」顯示尚未看完的電影和影集，「接下來」顯示正在追看的影集的下一集。可合併為一列或分成兩列顯示。',
			'homeLayout.windowDays' => ({required Object count}) => '${count} 天',
			'homeLayout.moveDown' => '下移',
			'homeLayout.pinnedCollections' => '固定收藏集',
			'homeLayout.pinInstructions' => '開啟集合的選單並選擇 Pin 到主頁。在此選擇固定集合以刪除其捷徑。',
			'homeLayout.pinCollection' => 'Pin 到首頁',
			'homeLayout.unpinCollection' => '從家中取消固定',
			'homeLayout.reset' => '恢復預設行',
			'homeLayout.resetDescription' => '恢復原始行順序並顯示此設定檔的所有行？您固定的收藏將會保留。',
			'homeLayout.saveFailed' => '無法儲存您的主頁佈局。請再試一次。',
			'homeLayout.emptyHint' => '行可能被隱藏。開啟個人化主頁以再次顯示它們。',
			'homeLayout.upcomingEpisodes' => '即將播出的集數',
			'homeLayout.upcomingFavorites' => '最愛',
			_ => null,
		} ?? switch (path) {
			'homeLayout.upcomingWatched' => '先前觀看過的作品',
			'homeLayout.upcomingBoth' => '最愛與先前觀看過的作品',
			'homeLayout.upcomingWatchedFavorites' => '有觀看進度的最愛',
			'homeLayout.upcomingAll' => '所有影集',
			'homeLayout.upcomingOff' => '關閉',
			'homeLayout.airDate' => ({required Object date}) => '播出日期：${date}',
			'homeLayout.upcomingHint' => '只有啟用此列時，才會在背景檢查即將到來的播出日期。結果數量有限，伺服器上可能尚未提供相關內容。',
			'screenTime.title' => '螢幕時間',
			'screenTime.description' => '查看在此個人資料上觀看影片所花費的時間',
			'screenTime.today' => '今天',
			'screenTime.thisWeek' => '本星期',
			'screenTime.thisMonth' => '本月',
			'screenTime.lessThanMinute' => '< 1 分鐘',
			'screenTime.minutes' => ({required Object count}) => '${count} 分鐘',
			'screenTime.hours' => ({required Object count}) => '${count} 小時',
			'screenTime.hoursMinutes' => ({required Object hours, required Object minutes}) => '${hours} 小時 ${minutes} 分鐘',
			'activityStats.title' => '查看統計數據',
			'activityStats.period' => '時期',
			'activityStats.last7Days' => '7天',
			'activityStats.last30Days' => '30天',
			'activityStats.last90Days' => '90天',
			'activityStats.thisYear' => '年',
			'activityStats.allTime' => '全部',
			'activityStats.heroAllTime' => '所有時間',
			'activityStats.heroDailyAverage' => '日平均',
			'activityStats.consistency' => '一致性',
			'activityStats.currentStreak' => '目前連勝',
			'activityStats.dayCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '${n} 天', other: '${n} 天', ), 
			'activityStats.longestStreak' => '最長連續紀錄',
			'activityStats.bestDay' => '最好的一天',
			'activityStats.bestWeek' => '最好的一周',
			'activityStats.trendTitle' => '觀看時間',
			'activityStats.trendToday' => '今天',
			'activityStats.gapDetail' => ({required Object stat, required Object range}) => '${stat} 上 ${range}',
			'activityStats.patternsTitle' => '你的模式',
			'activityStats.mostlyKind' => ({required Object kind}) => '大部分是${kind}',
			'activityStats.weekdayTitle' => '按工作日',
			'activityStats.hoursTitle' => '按一天中的時間',
			'activityStats.amLabel' => '是',
			'activityStats.pmLabel' => '午安',
			'activityStats.kindsTitle' => '按類別',
			'activityStats.kindMovie' => '電影',
			'activityStats.kindTv' => '電視',
			'activityStats.kindLiveTv' => '電視直播',
			'activityStats.kindMusic' => '音樂',
			'activityStats.kindOther' => '其他',
			'activityStats.topTitlesTitle' => '最受關注',
			'activityStats.sessionsTitle' => '最近的會議',
			'activityStats.recentViewingTitle' => '最近觀看',
			'activityStats.recentViewingHint' => '所選時間內的總觀看時間。日期顯示最新觀看次數。',
			'activityStats.showMore' => '顯示更多',
			'activityStats.sessionNoTitle' => '不明播放',
			'activityStats.emptyTitle' => '這裡還什麼都沒有',
			'activityStats.emptyBody' => '觀看一些內容，您的統計數據就會在這裡建立起來。',
			'activityStats.noDataInPeriod' => '在此期間沒有播放記錄。',
			'activityStats.patternsTab' => '觀看趨勢',
			'activityStats.moviesFilter' => '電影',
			'activityStats.episodesFilter' => '集數',
			'activityStats.datesFilter' => '日期',
			'activityStats.titlesPlayed' => ({required Object count}) => '已播放 ${count} 個作品 · 集數分開計算',
			'activityStats.previousPeriod' => '上一期間',
			'activityStats.lifetimeSummary' => ({required Object total, required Object average}) => '全部時間：${total} · 每日平均：${average}',
			'activityStats.dailyAverage' => '每日平均',
			'activityStats.allKinds' => '全部',
			'activityStats.titlesPlayedLabel' => '已播放作品',
			'activityStats.ledgerScope' => '活動資料來自此個人檔案的本機 Luroka 播放紀錄，不包含伺服器觀看歷史或其他應用程式中的播放紀錄。',
			'activityStats.chartScale' => ({required Object duration}) => '刻度：0 – ${duration}',
			'activityStats.gettingStarted' => '觀看紀錄剛開始累積。使用幾天後就會顯示觀看趨勢。',
			'activityStats.history' => '歷史紀錄',
			'activityStats.insufficientHistory' => '歷史紀錄不足',
			'activityStats.monthlyRecap' => '每月回顧',
			'activityStats.noMatches' => '沒有符合這些篩選條件的觀看紀錄。',
			'activityStats.activeDays' => '活躍天數',
			'activityStats.measurementHint' => '時間反映的是記錄的播放時間，並不表示作品已看完。',
			'activityStats.historyError' => '無法載入歷史紀錄，請再試一次。',
			'activityStats.watchedPeriod' => '此期間觀看時間',
			'activityStats.monthWatched' => ({required Object duration}) => '本月觀看 ${duration}',
			'activityStats.drillDown' => '查看這些日期的活動',
			'activityStats.searchHistory' => '搜尋觀看歷史',
			'activityStats.clearDates' => '清除日期',
			'activityStats.playedHint' => '集數分開計算。播放時間不代表已看完。',
			'activityStats.allHistory' => '查看全部歷史紀錄',
			'activityStats.overview' => '概覽',
			'search.bestMatch' => '最佳符合結果',
			'search.voice' => '語音搜尋',
			'search.hint' => '搜尋電影、影集、音樂…',
			'search.tryDifferentTerm' => '嘗試不同的關鍵字',
			'search.searchYourMedia' => '搜尋媒體庫',
			'search.enterTitleActorOrKeyword' => '輸入標題、演員或關鍵字',
			'search.people' => '人們',
			'search.recentSearches' => '最近的搜尋',
			'search.clearHistory' => '清除歷史記錄',
			'hotkeys.setShortcutFor' => ({required Object actionName}) => '為 ${actionName} 設定快速鍵',
			'hotkeys.clearShortcut' => '清除快速鍵',
			'hotkeys.noShortcutSet' => '未設定快速鍵',
			'hotkeys.currentShortcut' => '目前快速鍵：',
			'hotkeys.pressToRecord' => '選擇以錄製快速鍵',
			'hotkeys.recordingShortcut' => '現在請按下快速鍵組合',
			'hotkeys.actions.playPause' => '播放/暫停',
			'hotkeys.actions.volumeUp' => '調大音量',
			'hotkeys.actions.volumeDown' => '調小音量',
			'hotkeys.actions.seekForward' => ({required Object seconds}) => '快進（${seconds} 秒）',
			'hotkeys.actions.seekBackward' => ({required Object seconds}) => '快退（${seconds} 秒）',
			'hotkeys.actions.fullscreenToggle' => '切換全螢幕',
			'hotkeys.actions.muteToggle' => '切換靜音',
			'hotkeys.actions.subtitleToggle' => '切換字幕',
			'hotkeys.actions.audioTrackNext' => '下一個音軌',
			'hotkeys.actions.subtitleTrackNext' => '下一個字幕軌',
			'hotkeys.actions.chapterNext' => '下一個章節',
			'hotkeys.actions.chapterPrevious' => '上一個章節',
			'hotkeys.actions.episodeNext' => '下一集',
			'hotkeys.actions.episodePrevious' => '上一集',
			'hotkeys.actions.speedIncrease' => '加速播放',
			'hotkeys.actions.speedDecrease' => '減速播放',
			'hotkeys.actions.speedReset' => '重設速度',
			'hotkeys.actions.zoomIn' => '放大',
			'hotkeys.actions.zoomOut' => '縮小',
			'hotkeys.actions.zoomReset' => '重設縮放',
			'hotkeys.actions.subSeekNext' => '跳轉至下一句字幕',
			'hotkeys.actions.subSeekPrev' => '跳轉至上一句字幕',
			'hotkeys.actions.shaderToggle' => '切換著色器',
			'hotkeys.actions.skipMarker' => '跳過片頭/片尾',
			'hotkeys.actions.screenshot' => '螢幕截圖',
			'fileInfo.title' => '檔案資訊',
			'fileInfo.overview' => '概述',
			'fileInfo.video' => '影片',
			'fileInfo.audio' => '音訊',
			'fileInfo.subtitles' => '字幕',
			'fileInfo.images' => '內嵌圖片',
			'fileInfo.dataStreams' => '資料串流',
			'fileInfo.lyrics' => '歌詞',
			'fileInfo.file' => '檔案',
			'fileInfo.attachments' => '附件',
			'fileInfo.delivery' => '傳輸方式',
			'fileInfo.versionCounter' => ({required Object index, required Object count}) => '第 ${index} 個版本，共 ${count} 個',
			'fileInfo.fileCounter' => ({required Object index, required Object count}) => '第 ${index} 個檔案，共 ${count} 個',
			'fileInfo.noStreams' => '伺服器回報此檔案沒有串流。',
			'fileInfo.copyPath' => '複製路徑',
			'fileInfo.pathCopied' => '已複製檔案路徑',
			'fileInfo.codec' => '編解碼器',
			'fileInfo.codecTag' => '編解碼器標籤',
			'fileInfo.resolution' => '解析度',
			'fileInfo.codedResolution' => '編碼解析度',
			'fileInfo.bitrate' => '位元率',
			'fileInfo.frameRate' => '影格率',
			'fileInfo.rotation' => '旋轉',
			'fileInfo.comment' => '註解',
			'fileInfo.audioDescription' => '口述影像',
			'fileInfo.headerCompression' => '標頭壓縮',
			'fileInfo.sidecarFile' => '附屬檔案',
			'fileInfo.transportTimestamp' => '傳輸時間戳記',
			'fileInfo.displayOffset' => '顯示偏移',
			'fileInfo.previewFailureCode' => '預覽失敗代碼',
			'fileInfo.previewRetries' => '預覽重試次數',
			'fileInfo.aspectRatio' => '寬高比',
			'fileInfo.pixelAspectRatio' => '像素寬高比',
			'fileInfo.profile' => '規格檔（Profile）',
			'fileInfo.level' => '等級',
			'fileInfo.bitDepth' => '位元深度',
			'fileInfo.pixelFormat' => '像素格式',
			'fileInfo.colorSpace' => '色彩空間',
			'fileInfo.colorRange' => '色彩範圍',
			'fileInfo.colorPrimaries' => '色彩基色',
			'fileInfo.colorTransfer' => '色彩轉換',
			'fileInfo.chromaSubsampling' => '色度抽樣',
			'fileInfo.chromaLocation' => '色度位置',
			'fileInfo.scanType' => '掃描類型',
			'fileInfo.interlaced' => '交錯式',
			'fileInfo.anamorphic' => '變形寬銀幕',
			'fileInfo.referenceFrames' => '參考影格',
			'fileInfo.dynamicRange' => '動態範圍',
			'fileInfo.dolbyVision' => 'Dolby Vision',
			'fileInfo.dolbyVisionLevel' => 'Dolby Vision 等級',
			'fileInfo.dolbyVisionVersion' => 'Dolby Vision 版本',
			'fileInfo.dolbyVisionLayers' => 'Dolby Vision 圖層',
			'fileInfo.baseLayerCompatibility' => '基礎圖層相容性',
			'fileInfo.avcBitstream' => 'AVC 位元串流',
			'fileInfo.nalLengthSize' => 'NAL 長度大小',
			'fileInfo.scalingMatrix' => '自訂縮放矩陣',
			'fileInfo.streamIdentifier' => '串流識別碼',
			'fileInfo.streamIndex' => '串流索引',
			'fileInfo.streamId' => '串流 ID',
			'fileInfo.language' => '語言',
			'fileInfo.languageCode' => '語言代碼',
			'fileInfo.streamTitle' => '軌道名稱',
			'fileInfo.channels' => '聲道數',
			'fileInfo.sampleRate' => '取樣率',
			'fileInfo.spatialAudio' => '空間音訊',
			'fileInfo.textBased' => '文字型',
			'fileInfo.subtitleFormat' => '附屬檔案格式',
			'fileInfo.provider' => '提供者',
			'fileInfo.matchScore' => '相符度',
			'fileInfo.externalDelivery' => '可分開傳送',
			'fileInfo.sidecarPath' => '附屬路徑',
			'fileInfo.sourceStream' => '複製來源',
			'fileInfo.temporary' => '暫時',
			'fileInfo.timeBase' => '時間基準',
			'fileInfo.overallBitrate' => '總位元率',
			'fileInfo.path' => '路徑',
			'fileInfo.fileName' => '檔案名稱',
			'fileInfo.size' => '大小',
			'fileInfo.totalSize' => '總大小',
			'fileInfo.container' => '封裝格式',
			'fileInfo.duration' => '長度',
			'fileInfo.previewThumbnails' => '預覽縮圖',
			'fileInfo.previewIndex' => '預覽索引',
			'fileInfo.packetLength' => '封包長度',
			'fileInfo.filePresent' => '檔案存在',
			'fileInfo.fileReadable' => '伺服器可讀取',
			'fileInfo.streamPath' => '串流路徑',
			'fileInfo.optimizedForStreaming' => '已最佳化串流播放',
			'fileInfo.has64bitOffsets' => '具 64 位元偏移量',
			'fileInfo.protocol' => '通訊協定',
			'fileInfo.mediaType' => '媒體類型',
			'fileInfo.sourceKind' => '來源類型',
			'fileInfo.optimizedVersion' => '最佳化版本',
			'fileInfo.optimizationTarget' => '最佳化目標',
			'fileInfo.deletedAt' => '已刪除',
			'fileInfo.remoteSource' => '遠端來源',
			'fileInfo.infiniteStream' => '無限串流',
			'fileInfo.directPlay' => '直接播放',
			'fileInfo.directStream' => '直接串流',
			'fileInfo.transcoding' => '轉碼',
			'fileInfo.etag' => 'ETag',
			'fileInfo.versionId' => '版本 ID',
			'fileInfo.fileId' => '檔案 ID',
			'fileInfo.defaultAudioTrack' => '預設音軌',
			'fileInfo.defaultSubtitleTrack' => '預設字幕軌',
			'fileInfo.subtitlesOff' => '關閉',
			'fileInfo.flagDefault' => '預設',
			'fileInfo.flagForced' => '強制',
			'fileInfo.flagSelected' => '已選取',
			'fileInfo.flagExternal' => '外部',
			'fileInfo.flagHearingImpaired' => '聽障輔助',
			'fileInfo.flagDub' => '配音',
			'fileInfo.flagOriginal' => '原音',
			'fileInfo.channelsMono' => '單聲道',
			'fileInfo.dolbyVisionProfile' => ({required Object profile}) => '規格檔（Profile）${profile}',
			'mediaMenu.markAsWatched' => '標記為已觀看',
			'mediaMenu.markAsUnwatched' => '標記為未觀看',
			'mediaMenu.clearProgress' => '明顯的進展',
			'mediaMenu.removeFromContinueWatching' => '從「繼續觀看」中移除',
			'mediaMenu.viewDetails' => '查看詳情',
			'mediaMenu.goToSeries' => '前往影集',
			'mediaMenu.shufflePlay' => '隨機播放',
			'mediaMenu.shuffleNotAvailableOffline' => '離線時無法隨機播放',
			'mediaMenu.fileInfo' => '檔案資訊',
			'mediaMenu.deleteEpisodeFromServer' => '從伺服器刪除單集',
			'mediaMenu.deleteSeasonFromServer' => '從伺服器刪除季',
			'mediaMenu.deleteShowFromServer' => '從伺服器刪除影集',
			'mediaMenu.deleteMovieFromServer' => '從伺服器刪除電影',
			'mediaMenu.deleteEpisodeTitle' => '刪除此單集？',
			'mediaMenu.deleteSeasonTitle' => '刪除此季？',
			'mediaMenu.deleteShowTitle' => '刪除此影集？',
			'mediaMenu.deleteMovieTitle' => '刪除此電影？',
			'mediaMenu.deleteEpisodeConfirm' => '刪除單集',
			'mediaMenu.deleteSeasonConfirm' => '刪除季',
			'mediaMenu.deleteShowConfirm' => '刪除影集',
			'mediaMenu.deleteMovieConfirm' => '刪除電影',
			'mediaMenu.deleteAnyway' => '仍要刪除',
			'mediaMenu.confirmDeleteTarget' => ({required Object title}) => '確定要從您的伺服器永久刪除「${title}」嗎？',
			'mediaMenu.deleteMultipleWarning' => '這將會刪除所有單集及其檔案。',
			'mediaMenu.deleteEpisodeCountWarning' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '這將刪除其中的所有 ${n} 劇集及其檔案。', other: '這會刪除其中全部 ${n} 集及其檔案。', ), 
			'mediaMenu.deleteMultiPartWarning' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '該專案儲存為 ${n} 文件，該文件將被刪除。', other: '此項目分散儲存於 ${n} 個檔案中，且全部都會被刪除。', ), 
			'mediaMenu.deleteSharedFileHeading' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '${n} 其他劇集儲存在同一檔案中，也將被刪除：', other: '另有 ${n} 集儲存在同一檔案中，也會一併被刪除：', ), 
			'mediaMenu.deleteScopeUnverifiedProbeFailed' => 'Luroka 無法確認此操作會刪除哪些檔案，因此刪除範圍可能超出上方所列的項目。請取消後重試，或仍要刪除。',
			'mediaMenu.deleteScopeUnverifiedNoFileInfo' => '您的伺服器未提供此項目的檔案資訊，因此 Luroka 無法確認此操作會刪除哪些檔案。刪除範圍可能超出上方所列的項目。',
			'mediaMenu.mediaDeletedSuccessfully' => '媒體已成功刪除',
			'mediaMenu.mediaFailedToDelete' => '刪除媒體失敗',
			'mediaMenu.rate' => '評分',
			'mediaMenu.playFromBeginning' => '從頭播放',
			'mediaMenu.playVersion' => '播放版本…',
			'mediaMenu.removeFromNextUp' => '從接下來播放中移除',
			'rateSheet.title' => '評分',
			'rateSheet.server' => '伺服器',
			'rateSheet.favorite' => '最愛',
			'rateSheet.favorited' => '已加入最愛',
			'rateSheet.saved' => '已儲存',
			'rateSheet.notAvailable' => '找不到相符項目',
			'rateSheet.noConnectedServices' => '在設定中連結外部服務後，即可在此評分。',
			'rateSheet.addFavorite' => '加入最愛',
			'rateSheet.removeFavorite' => '從最愛移除',
			'accessibility.mediaCardMovie' => ({required Object title}) => '${title}, 電影',
			'accessibility.mediaCardShow' => ({required Object title}) => '${title}, 影集',
			'accessibility.mediaCardEpisode' => ({required Object title, required Object episodeInfo}) => '${title}, ${episodeInfo}',
			'accessibility.mediaCardSeason' => ({required Object title, required Object seasonInfo}) => '${title}, ${seasonInfo}',
			'accessibility.mediaCardWatched' => '已觀看',
			'accessibility.mediaCardPartiallyWatched' => ({required Object percent}) => '已觀看 ${percent}%',
			'accessibility.mediaCardUnwatched' => '未觀看',
			'accessibility.tapToPlay' => '輕觸即可播放',
			'accessibility.decrease' => '減小',
			'accessibility.increase' => '增大',
			'accessibility.decreaseValue' => ({required Object label}) => '減小 ${label}',
			'accessibility.increaseValue' => ({required Object label}) => '增大 ${label}',
			'accessibility.hue' => '色相',
			'accessibility.saturation' => '飽和度',
			'accessibility.brightness' => '亮度',
			'accessibility.hexColor' => 'Hex 顏色值',
			'accessibility.expandText' => '展開文字',
			'accessibility.collapseText' => '收合文字',
			'accessibility.alphabetNavigation' => '字母導覽',
			'accessibility.alphabetScrollHint' => '向上或向下滑動以按字母移動',
			'accessibility.rowColumnPosition' => ({required Object row, required Object rowCount, required Object column, required Object columnCount}) => '第 ${row} 列，共 ${rowCount} 列；第 ${column} 欄，共 ${columnCount} 欄',
			'accessibility.rowPosition' => ({required Object row, required Object rowCount}) => '第 ${row} 列，共 ${rowCount} 列',
			'accessibility.autoScrollPlay' => '開始自動捲動',
			'accessibility.autoScrollPause' => '暫停自動捲動',
			'accessibility.hueShort' => 'H',
			'accessibility.saturationShort' => 'S',
			'accessibility.valueShort' => 'V',
			'tooltips.shufflePlay' => '隨機播放',
			'tooltips.playTrailer' => '播放預告片',
			'tooltips.markAsWatched' => '標記為已觀看',
			'tooltips.markAsUnwatched' => '標記為未觀看',
			'audioTracks.track' => ({required Object n}) => '音軌 ${n}',
			'videoControls.audioLabel' => '音訊',
			'videoControls.subtitlesLabel' => '字幕',
			'videoControls.addTime' => ({required Object amount, required Object unit}) => '+${amount} ${unit}',
			'videoControls.letterbox' => '信箱模式（Letterbox）',
			'videoControls.fillScreen' => '填滿螢幕',
			'videoControls.stretch' => '拉伸',
			'videoControls.lockRotation' => '鎖定旋轉',
			'videoControls.unlockRotation' => '解除鎖定旋轉',
			'videoControls.timerActive' => '計時器已啟動',
			'videoControls.playbackWillPauseIn' => ({required Object duration}) => '播放將在 ${duration} 後暫停',
			'videoControls.sleepTimerEndOfVideo' => '目前影片結束時',
			'videoControls.sleepTimerStopAtHeader' => '停止於',
			'videoControls.sleepTimerDurationHeader' => '計時器',
			'videoControls.playbackWillPauseAtEnd' => '播放將在此影片結束時暫停',
			'videoControls.stillWatching' => '您還在觀看嗎？',
			'videoControls.pausingIn' => ({required Object seconds}) => '${seconds} 秒後暫停',
			'videoControls.continueWatching' => '繼續播放',
			'videoControls.autoPlayNext' => '自動播放下一集',
			'videoControls.playNext' => '播放下一集',
			'videoControls.playButton' => '播放',
			'videoControls.pauseButton' => '暫停',
			'videoControls.playbackPaused' => '已暫停',
			'videoControls.playbackResumed' => '播放中',
			'videoControls.loadingVideo' => '正在載入影片',
			'videoControls.showPlaybackControls' => '顯示播放控制項',
			'videoControls.hidePlaybackControls' => '隱藏播放控制項',
			'videoControls.seekBackwardButton' => ({required Object seconds}) => '後退 ${seconds} 秒',
			'videoControls.seekForwardButton' => ({required Object seconds}) => '前進 ${seconds} 秒',
			'videoControls.previousButton' => '上一集',
			'videoControls.nextButton' => '下一集',
			'videoControls.previousChapterButton' => '上一個章節',
			'videoControls.nextChapterButton' => '下一個章節',
			'videoControls.muteButton' => '靜音',
			'videoControls.unmuteButton' => '取消靜音',
			'videoControls.settingsButton' => '播放設定',
			'videoControls.infoButton' => '資訊',
			'videoControls.tracksButton' => '音訊與字幕',
			'videoControls.chaptersButton' => '章節',
			'videoControls.versionQualityButton' => '版本與畫質',
			'videoControls.versionColumnHeader' => '版本',
			'videoControls.qualityColumnHeader' => '畫質',
			'videoControls.qualityOriginal' => '原始畫質',
			'videoControls.qualityPresetLabel' => ({required Object resolution, required Object bitrate}) => '${resolution}p ${bitrate} Mbps',
			'videoControls.qualityBitrateLabel' => ({required Object bitrate}) => '${bitrate} Mbps',
			'videoControls.subtitleOptions' => '字幕選項',
			'videoControls.transcodeUnavailableFallback' => '無法使用轉碼 — 將以原始畫質播放',
			'videoControls.subtitleUnavailableFallback' => '無法載入所選字幕 — 將繼續無字幕播放',
			'videoControls.pipButton' => '子母畫面模式',
			'videoControls.aspectRatioButton' => '寬高比',
			'videoControls.ambientLighting' => '氛圍燈光',
			'videoControls.fullscreenButton' => '進入全螢幕',
			'videoControls.exitFullscreenButton' => '退出全螢幕',
			'videoControls.alwaysOnTopButton' => '視窗置頂',
			'videoControls.rotationLockButton' => '旋轉鎖定',
			'videoControls.lockScreen' => '鎖定螢幕',
			'videoControls.screenLockButton' => '螢幕鎖定',
			'videoControls.longPressToUnlock' => '長按解鎖',
			'videoControls.timelineSlider' => '影片時間軸',
			'videoControls.volumeSlider' => '音量調整',
			'videoControls.endsAt' => ({required Object time}) => '預計 ${time} 結束',
			'videoControls.pipActive' => '正在以子母畫面模式播放',
			'videoControls.pipFailed' => '啟動子母畫面失敗',
			'videoControls.screenshotSaved' => '螢幕截圖已儲存',
			'videoControls.screenshotFailed' => '無法截圖',
			'videoControls.zoomPercent' => ({required Object percent}) => '縮放 ${percent}%',
			'videoControls.volumePercent' => ({required Object percent}) => '音量 ${percent}%',
			'videoControls.pipErrors.androidVersion' => '需要 Android 8.0 或更高版本',
			'videoControls.pipErrors.iosVersion' => '需要 iOS 15.0 或更高版本',
			'videoControls.pipErrors.permissionDisabled' => '子母畫面權限已停用。請在系統設定中啟用。',
			'videoControls.pipErrors.notSupported' => '此裝置不支援子母畫面模式',
			'videoControls.pipErrors.voSwitchFailed' => '無法切換子母畫面的影片輸出',
			'videoControls.pipErrors.failed' => '啟動子母畫面失敗',
			'videoControls.pipErrors.prepareFailed' => '無法準備子母畫面',
			'videoControls.pipErrors.unknown' => ({required Object error}) => '發生錯誤：${error}',
			'videoControls.chapters' => '章節',
			'videoControls.noChaptersAvailable' => '沒有可用的章節',
			'videoControls.queue' => '播放佇列',
			'videoControls.noQueueItems' => '佇列中沒有項目',
			'videoControls.noAudioDevicesAvailable' => '沒有可用的音訊裝置',
			'videoControls.searchSubtitles' => '搜尋字幕',
			'videoControls.language' => '語言',
			'videoControls.noSubtitlesFound' => '找不到字幕',
			'videoControls.subtitleDownloaded' => '字幕下載成功',
			'videoControls.subtitleDownloadedNotApplied' => '字幕已下載，但無法套用',
			'videoControls.subtitleDownloadFailed' => '字幕下載失敗',
			'videoControls.searchLanguages' => '搜尋語言…',
			'videoControls.skipIntro' => '略過片頭',
			'videoControls.skipCredits' => '略過片尾',
			'videoControls.nextEpisode' => '下一集',
			'videoControls.subtitleTrack' => ({required Object n}) => '字幕軌 ${n}',
			'videoControls.subtitleFile' => ({required Object name}) => '字幕 ${name}',
			'videoControls.forcedTrack' => ({required Object label}) => '${label}（強制）',
			'videoControls.osdSubtitlesOff' => '字幕：關閉',
			'videoControls.osdSubtitles' => ({required Object track}) => '字幕：${track}',
			'videoControls.osdAudio' => ({required Object track}) => '音訊：${track}',
			'messages.markedAsWatched' => '已標記為已觀看',
			'messages.markedAsUnwatched' => '已標記為未觀看',
			'messages.markedAsWatchedOffline' => '已標記為已觀看（將在連線時同步）',
			'messages.markedAsUnwatchedOffline' => '已標記為未觀看（將在連線時同步）',
			'messages.autoRemovedWatchedDownload' => ({required Object title}) => '已自動移除：${title}',
			'messages.autoRemovedWatchedDownloads' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '自動刪除${n}觀看下載', other: '已自動移除 ${n} 個已觀看的下載內容', ), 
			'messages.removedFromContinueWatching' => '已從「繼續觀看」中移除',
			'messages.errorLoading' => ({required Object error}) => '錯誤：${error}',
			'messages.searchPartialResults' => '部分媒體伺服器無法搜尋。目前顯示可取得的結果。',
			'messages.streamInterrupted' => '影片串流中斷。請按播放鍵或拖動進度條重試。',
			'messages.liveStreamInterrupted' => '直播串流中斷。請按播放鍵重試。',
			'messages.fileInfoNotAvailable' => '無法取得檔案資訊',
			'messages.playbackAuthenticationRequired' => '若要播放此項目，請重新登入媒體伺服器。',
			'messages.playbackServerUnavailable' => '媒體伺服器目前無法使用。請稍後再試。',
			'messages.playbackDataInvalid' => '伺服器傳回的播放資訊無效。',
			'messages.playbackCancelled' => '播放已取消。',
			'messages.playbackFailed' => '無法開始播放。',
			'messages.playbackFailedDetail' => ({required Object error}) => '無法開始播放：${error}',
			'messages.audioOutputFailed' => '音訊輸出停止回應。請檢查電視或擴大機的音訊連接；如果其他應用程式也沒有聲音，請重新啟動裝置。',
			'messages.mediaUnavailable' => '此內容已無法使用。',
			'messages.errorLoadingFileInfo' => ({required Object error}) => '載入檔案資訊時發生錯誤：${error}',
			'messages.errorLoadingSeries' => '載入影集時發生錯誤',
			'messages.musicNotSupported' => '目前不支援播放音樂',
			'messages.noDescriptionAvailable' => '目前沒有描述',
			'messages.noProfilesAvailable' => '沒有可用的使用者設定檔',
			'messages.contactAdminForProfiles' => '請聯絡伺服器管理員新增使用者設定檔',
			'messages.unableToDetermineLibrarySection' => '無法確定此項目的媒體庫分區',
			'messages.logsCleared' => '日誌已清除',
			'messages.logsCopied' => '日誌已複製到剪貼簿',
			'messages.noLogsAvailable' => '沒有可用的日誌',
			'messages.libraryScanning' => ({required Object title}) => '正在掃描「${title}」…',
			'messages.libraryScanStarted' => ({required Object title}) => '已開始掃描「${title}」媒體庫',
			'messages.libraryScanFailed' => ({required Object error}) => '無法掃描媒體庫：${error}',
			'messages.metadataRefreshing' => ({required Object title}) => '正在重新整理「${title}」的中繼資料…',
			'messages.metadataRefreshStarted' => ({required Object title}) => '已開始重新整理「${title}」的中繼資料',
			'messages.metadataRefreshFailed' => ({required Object error}) => '無法重新整理中繼資料：${error}',
			'messages.logoutConfirm' => '您確定要登出嗎？',
			'messages.logoutDeviceConfirm' => '在此設備上註銷 Luroka 嗎？所有設定文件，包括兒童設定檔、伺服器帳戶和下載的媒體都將從該裝置中刪除。您可以稍後再次登入。',
			'messages.noSeasonsFound' => '找不到季數',
			'messages.seasonsLoadFailed' => '無法載入季數',
			'messages.noEpisodesFound' => '在第一季中找不到單集',
			'messages.noEpisodesFoundGeneral' => '找不到單集',
			'messages.episodesLoadFailed' => '無法載入單集',
			'messages.noResultsFound' => '找不到結果',
			'messages.sleepTimerSet' => ({required Object label}) => '睡眠計時器已設定為 ${label}',
			'messages.noItemsAvailable' => '沒有可用的項目',
			'messages.failedToCreatePlayQueueNoItems' => '無法建立播放佇列 — 沒有項目',
			'messages.failedPlayback' => ({required Object action, required Object error}) => '無法${action}：${error}',
			'messages.switchingToCompatiblePlayer' => '正在切換至相容的播放器…',
			'messages.serverLimitTitle' => '播放失敗',
			'messages.serverLimitBody' => '伺服器錯誤（HTTP 500）。伺服器的頻寬或轉碼限制可能拒絕此播放要求。請聯絡伺服器擁有者調整設定。',
			'messages.mediaUnreadableTitle' => '檔案無法使用',
			'messages.mediaUnreadableBody' => '伺服器找到了此項目，但無法讀取其檔案（HTTP 404）。檔案可能已移動、刪除，或其儲存空間離線。請聯絡伺服器擁有者檢查檔案並重新掃描媒體庫。',
			'messages.serverBusyTitle' => '串流無法使用',
			'messages.serverBusyBody' => '伺服器持續拒絕串流此檔案（HTTP 503）。伺服器可能正在重新啟動、忙碌中，或檔案所在的儲存裝置可能已離線。請稍後再試；若問題持續發生，請要求伺服器擁有者檢查伺服器及檔案所在的儲存裝置。',
			'messages.playbackNotAllowedTitle' => '不允許播放',
			'messages.playbackNotAllowedBody' => '伺服器拒絕串流此項目（HTTP 403）。此帳戶可能沒有播放權限，或伺服器可能只允許在其區域網路內播放。',
			'messages.logsUploaded' => '日誌已上傳',
			'messages.logsUploadFailed' => '上傳日誌失敗',
			'messages.logId' => '日誌 ID',
			'messages.burnedSubtitlesUseMenu' => '字幕已燒錄至此串流中。請從字幕選單變更字幕。',
			'messages.noVideoUrl' => '沒有可用的視訊 URL',
			'messages.playbackNoMediaSources' => '伺服器未傳回可播放的媒體來源',
			'messages.playbackDataNotPrepared' => '播放資料尚未準備完成就已開始播放',
			'messages.streamSelectionUnavailable' => '此來源不支援選擇串流',
			'messages.streamSelectionFailed' => '無法套用所選串流',
			'messages.trackSelectionNotRemembered' => '此軌道選擇僅套用於目前播放。',
			'messages.serverUnavailableForProfile' => '使用中的使用者設定檔沒有可用的伺服器',
			'messages.logSupportReference' => '支援參考編號',
			'messages.copyFullLogId' => '複製完整日誌 ID',
			'sourceLibraries.title' => '您的伺服器和庫',
			'sourceLibraries.description' => '選擇 Luroka 用於主頁、搜尋、發現可用性和工作室的庫。主行順序單獨自訂。',
			'sourceLibraries.partial' => '某些伺服器無法檢查。您為這些庫保存的選擇將被保留。刷新再試一次。',
			'sourceLibraries.loadFailed' => '無法載入您的庫。檢查連接並重試。',
			'sourceLibraries.notSelected' => '在您選擇的庫中不可用。',
			'sourceLibraries.checkOthers' => '檢查其他連接的來源',
			'sourceLibraries.otherSources' => '可在其他連接的來源上使用',
			'sourceLibraries.playOnce' => '玩一次',
			'sourceLibraries.includeLibrary' => '包含這個庫',
			'sourceLibraries.noOthers' => '在其他連接的來源上找不到副本。',
			'sourceLibraries.chooseOne' => '至少選擇一個庫以繼續。',
			'subtitlingStyling.text' => '文字',
			'subtitlingStyling.border' => '邊框',
			'subtitlingStyling.background' => '背景',
			'subtitlingStyling.fontSize' => '字型大小',
			'subtitlingStyling.textColor' => '文字顏色',
			'subtitlingStyling.borderSize' => '邊框大小',
			'subtitlingStyling.borderColor' => '邊框顏色',
			'subtitlingStyling.backgroundOpacity' => '背景不透明度',
			'subtitlingStyling.backgroundColor' => '背景顏色',
			'subtitlingStyling.position' => '位置',
			'subtitlingStyling.assOverride' => '覆蓋 ASS 樣式',
			'subtitlingStyling.overrideScale' => '縮放',
			'subtitlingStyling.overrideForce' => '強制套用',
			'subtitlingStyling.overrideStrip' => '移除樣式',
			'subtitlingStyling.positionTop' => '頂部',
			'subtitlingStyling.positionBottom' => '底部',
			'subtitlingStyling.useMargins' => '使用邊距',
			'subtitlingStyling.useMarginsDescription' => '允許文字字幕顯示在影片畫面之外的區域。樣式字幕可能保留其原始位置。',
			'subtitlingStyling.anchorToScreen' => '錨定至螢幕',
			'subtitlingStyling.anchorToScreenDescription' => '在寬螢幕影片下方的黑邊顯示文字字幕',
			'subtitlingStyling.bold' => '粗體',
			'subtitlingStyling.italic' => '斜體',
			_ => null,
		} ?? switch (path) {
			'subtitlingStyling.renderResolution' => '渲染解析度',
			'subtitlingStyling.renderResolutionScreen' => '螢幕解析度',
			'subtitlingStyling.renderResolutionVideo' => '影片解析度',
			'mpvConfig.title' => 'mpv 設定',
			'mpvConfig.description' => '進階影片播放器設定',
			'mpvConfig.presets' => '預設組',
			'mpvConfig.noPresets' => '沒有儲存的預設組',
			'mpvConfig.saveAsPreset' => '儲存為預設組…',
			'mpvConfig.presetName' => '預設組名稱',
			'mpvConfig.presetNameHint' => '輸入此預設組的名稱',
			'mpvConfig.loadPreset' => '載入',
			'mpvConfig.deletePreset' => '刪除',
			'mpvConfig.presetSaved' => '預設組已儲存',
			'mpvConfig.presetLoaded' => '預設組已載入',
			'mpvConfig.presetDeleted' => '預設組已刪除',
			'mpvConfig.confirmDeletePreset' => '確定要刪除此預設組嗎？',
			'mpvConfig.configPlaceholder' => 'gpu-api=vulkan\nhwdec=auto\n# 註解',
			'mpvConfig.lineHint' => 'option=value',
			'mpvConfig.addLine' => '新增行',
			'mpvConfig.removeLine' => '移除行',
			'mpvConfig.embeddedVoHint' => '在 Linux 上會忽略 vo、gpu-context 和 gpu-api：嵌入式影片一律透過影片平面上的 vo=libmpv 轉譯，而 gpu-next（ArtCNN 等計算著色器需要它）無法以嵌入式方式執行。',
			'dialog.confirmAction' => '確認操作',
			'profiles.manageProfiles' => '管理個人資料',
			'profiles.quickAccess' => '快速存取',
			'profiles.signOutDevice' => '退出該設備',
			'profiles.addLurokaProfile' => '新增 Luroka 設定文件',
			'profiles.switchingProfile' => '正在切換使用者設定檔…',
			'profiles.deleteThisProfileTitle' => '刪除此使用者設定檔？',
			'profiles.deleteThisProfileMessage' => ({required Object displayName}) => '將移除 ${displayName}。連線資訊將不受影響。',
			'profiles.active' => '使用中',
			'profiles.manage' => '管理',
			'profiles.delete' => '刪除',
			'profiles.signOut' => '登出',
			'profiles.signOutPlexTitle' => '登出 Plex？',
			'profiles.signOutPlexMessage' => ({required Object displayName}) => '確定要移除 ${displayName} 與所有 Plex Home 使用者嗎？您可以隨時重新登入。',
			'profiles.signOutPlexDeleteDownloads' => '也刪除下載',
			'profiles.signOutPlexDeleteDownloadsDescription' => '否則，它們會保留在此裝置上，並在您重新登入此帳戶時返回。',
			'profiles.signedOutPlex' => '已登出 Plex。',
			'profiles.signOutFailed' => '登出失敗。',
			'profiles.sectionTitle' => '使用者設定檔',
			'profiles.summarySingle' => '新增使用者設定檔，以同時管理託管使用者與本地身分',
			'profiles.summaryMultipleWithActive' => ({required Object count, required Object activeName}) => '${count} 個設定檔 · 使用中：${activeName}',
			'profiles.summaryMultiple' => ({required Object count}) => '${count} 個設定檔',
			'profiles.removeConnectionTitle' => '移除連線？',
			'profiles.removeConnectionMessage' => ({required Object displayName, required Object connectionLabel}) => '將移除 ${displayName} 對 ${connectionLabel} 的存取權限。其他使用者設定檔仍可使用此連線。',
			'profiles.deleteProfileTitle' => '刪除使用者設定檔？',
			'profiles.deleteProfileMessage' => ({required Object displayName}) => '將移除 ${displayName} 及其連線資訊。伺服器仍維持可用狀態。',
			'profiles.profileNameLabel' => '使用者設定檔名稱',
			'profiles.pinProtectionLabel' => 'PIN 碼保護',
			'profiles.pinManagedByPlex' => 'PIN 碼由 Plex 管理。請至 plex.tv 進行編輯。',
			'profiles.noPinSetEditOnPlex' => '未設定 PIN 碼。如需啟用 PIN 碼限制，請在 plex.tv 編輯 首頁 使用者設定。',
			'profiles.setPin' => '設定 PIN 碼',
			'profiles.setPinTitle' => '設定 PIN 碼',
			'profiles.confirmPinTitle' => '確認 PIN 碼',
			'profiles.pinSet' => 'PIN 碼已設定',
			'profiles.changePin' => '變更',
			'profiles.removePin' => '移除',
			'profiles.connectionsLabel' => '連線',
			'profiles.add' => '新增',
			'profiles.deleteProfileButton' => '刪除使用者設定檔',
			'profiles.noConnectionsHint' => '無連線 — 請新增一個連線以啟用此設定檔。',
			'profiles.noConnections' => '無連線資訊',
			'profiles.plexHomeAccount' => 'Plex Home 帳戶',
			'profiles.plexAccountChip' => ({required Object account}) => 'Plex 帳戶：${account}',
			'profiles.plexAccountUserChip' => ({required Object account, required Object user}) => '${account} 帳戶下的 ${user}',
			'profiles.connectionDefault' => '預設',
			'profiles.connectionAs' => ({required Object displayName}) => '以 ${displayName} 身分',
			'profiles.makeDefault' => '設為預設值',
			'profiles.removeConnection' => '移除',
			'profiles.profileRenamed' => '使用者設定檔已重新命名。',
			'profiles.borrowAddTo' => ({required Object displayName}) => '新增至 ${displayName}',
			'profiles.borrowExplain' => '共用另一個使用者設定檔的連線資訊。受 PIN 碼保護的設定檔需輸入 PIN 碼。',
			'profiles.borrowEmpty' => '目前沒有可共用的連線。',
			'profiles.borrowEmptySubtitle' => '請先將 Plex、Jellyfin 或 Emby 連線至另一個使用者設定檔。',
			'profiles.borrowLoadFailed' => '無法載入可用的連線。請重試。',
			'profiles.borrowFromProfile' => ({required Object displayName}) => '來自 ${displayName}',
			'profiles.borrowConnectionBorrowed' => '已共用連線。',
			'profiles.borrowFailed' => '無法共用連線。',
			'profiles.incorrectPin' => 'PIN 碼不正確。',
			'profiles.incorrectPinTryAgain' => 'PIN 碼不正確。請重試。',
			'profiles.sourceProfileMissingParentAccount' => '來源使用者設定檔缺少其父帳戶資訊。',
			'profiles.failedToLoadHomeUsers' => '無法載入您的 Plex Home 使用者。請檢查網路連線後重試。',
			'profiles.failedToVerifyPin' => '無法驗證 PIN 碼。',
			'profiles.newProfile' => '建立使用者設定檔',
			'profiles.profileNameHint' => '例如：訪客、兒童、客廳',
			'profiles.pinProtectionOptional' => 'PIN 碼保護（選填）',
			'profiles.pinExplain' => '切換至此使用者設定檔時需要 4 位數 PIN 碼。',
			'profiles.continueButton' => '繼續',
			'profiles.pinsDontMatch' => 'PIN 碼不符合',
			'profiles.tokenIdentityMismatch' => 'Plex 使用者設定檔權杖解析到非預期的伺服器',
			'connections.sectionTitle' => '連線',
			'connections.addConnection' => '新增連線',
			'connections.addConnectionSubtitleNoProfile' => '使用 Plex 登入或連線至 Jellyfin 或 Emby 伺服器',
			'connections.addConnectionSubtitleScoped' => ({required Object displayName}) => '新增至 ${displayName}：Plex、Jellyfin、Emby 或其他設定檔連線',
			'connections.sessionExpiredOne' => ({required Object name}) => '${name} 的工作階段已過期',
			'connections.sessionExpiredMany' => ({required Object count}) => '${count} 個伺服器的工作階段已過期',
			'connections.accessDeniedOne' => ({required Object name}) => '${name} 拒絕此帳戶存取',
			'connections.accessDeniedMany' => ({required Object count}) => '${count} 台伺服器拒絕此帳戶存取',
			'connections.signInAgain' => '重新登入',
			'connections.editMediaBrowserTitle' => ({required Object product}) => '編輯 ${product} 連線',
			'connections.editMediaBrowserIntro' => ({required Object serverName}) => '為 ${serverName} 新增或移除 URL。Luroka 將使用延遲最低且可連線的 URL。',
			'serversAccounts.title' => '伺服器和帳戶',
			'serversAccounts.subtitle' => 'Plex、Jellyfin 和 Emby 伺服器的登入狀態',
			'serversAccounts.online' => '在線的',
			'serversAccounts.offline' => '離線',
			'serversAccounts.unknown' => '此處未登入',
			'serversAccounts.usedByNone' => '未被任何設定檔使用',
			'serversAccounts.usedByOne' => ({required Object name}) => '由 ${name} 使用',
			'serversAccounts.usedByMany' => ({required Object name, required Object count}) => '${name} 和 ${count} 更多使用',
			'serversAccounts.serversOnline' => ({required Object total, required Object online}) => '${total}伺服器的${online}在線',
			'serversAccounts.noServers' => '還沒有任何連接。新增您的 Plex 帳戶或 Jellyfin 或 Emby 伺服器。',
			'serversAccounts.editUrls' => '編輯伺服器 URL',
			'accountPreferences.sectionTitle' => '帳戶偏好設定',
			'accountPreferences.hubSubtitleSingle' => ({required Object account}) => '已在 ${account} 上儲存音訊、字幕與媒體庫選項',
			'accountPreferences.hubSubtitleMultiple' => ({required Object count}) => '已在 ${count} 個帳戶上儲存音訊、字幕與媒體庫選項',
			'accountPreferences.pickAccount' => '每個帳戶都會儲存各自的偏好設定。請選擇要編輯的帳戶。',
			'accountPreferences.storedOnAccount' => '這些設定儲存在伺服器帳戶中，使用該帳戶的所有 Luroka 使用者設定檔和應用程式都會共用，包括其他裝置上的應用程式。',
			'accountPreferences.noAccounts' => '沒有可設定的帳戶',
			'accountPreferences.noAccountsHint' => '登入 Plex，或連線至 Jellyfin 或 Emby 伺服器，儲存在該帳戶上的偏好設定便會顯示在此處。',
			'accountPreferences.unavailable' => '無法連線至此帳戶',
			'accountPreferences.loadFailed' => '無法載入這些偏好設定',
			'accountPreferences.noPreference' => '無偏好',
			'accountPreferences.notSet' => '未設定',
			'accountPreferences.groups.audioAndSubtitles' => '音訊與字幕',
			'accountPreferences.groups.libraryDisplay' => '媒體庫',
			'accountPreferences.groups.personalMedia' => '個人媒體',
			'accountPreferences.preferredAudioLanguage' => '偏好音訊語言',
			'accountPreferences.autoSelectAudio' => '依語言選擇音訊',
			'accountPreferences.autoSelectAudioDescription' => '關閉時會使用檔案標記為預設的音訊軌。',
			'accountPreferences.preferredSubtitleLanguage' => '偏好字幕語言',
			'accountPreferences.subtitleMode' => '自動開啟字幕',
			'accountPreferences.subtitleModes.none' => '手動選擇',
			'accountPreferences.subtitleModes.noneDescription' => '絕不自行開啟字幕。',
			'accountPreferences.subtitleModes.defaultMode' => '遵循軌道旗標',
			'accountPreferences.subtitleModes.defaultModeDescription' => '使用每個字幕軌上儲存的預設與強制旗標。',
			'accountPreferences.subtitleModes.always' => '一律啟用',
			'accountPreferences.subtitleModes.alwaysDescription' => '只要有偏好語言的字幕軌就自動開啟。',
			'accountPreferences.subtitleModes.onlyForced' => '僅強制字幕',
			'accountPreferences.subtitleModes.onlyForcedDescription' => '僅載入標記為強制的軌道。',
			'accountPreferences.subtitleModes.smart' => '外語配音時顯示',
			'accountPreferences.subtitleModes.smartDescription' => '僅在音訊為其他語言時開啟字幕。',
			'accountPreferences.subtitleAccessibility' => 'SDH 字幕',
			'accountPreferences.subtitleAccessibilityOptions.preferNonSdh' => '偏好非 SDH 字幕',
			'accountPreferences.subtitleAccessibilityOptions.preferSdh' => '偏好 SDH 字幕',
			'accountPreferences.subtitleAccessibilityOptions.onlySdh' => '僅 SDH 字幕',
			'accountPreferences.subtitleAccessibilityOptions.onlyNonSdh' => '僅非 SDH 字幕',
			'accountPreferences.forcedSubtitles' => '強制字幕',
			'accountPreferences.forcedSubtitleOptions.preferNonForced' => '偏好非強制字幕',
			'accountPreferences.forcedSubtitleOptions.preferForced' => '偏好強制字幕',
			'accountPreferences.forcedSubtitleOptions.onlyForced' => '僅強制字幕',
			'accountPreferences.forcedSubtitleOptions.onlyNonForced' => '僅非強制字幕',
			'accountPreferences.displayMissingEpisodes' => '顯示缺少的單集',
			'accountPreferences.displayMissingEpisodesDescription' => '列出伺服器已知但沒有檔案的單集。',
			'accountPreferences.hidePlayedInLatest' => '在「最新」中隱藏已觀看項目',
			'accountPreferences.hidePlayedInLatestDescription' => '將您已觀看的項目從伺服器的「最新」列中移除。',
			'accountPreferences.displayCollectionsView' => '顯示收藏集檢視',
			'accountPreferences.displayCollectionsViewDescription' => '在您的媒體庫旁提供伺服器的收藏集檢視。',
			'accountPreferences.rewatchingInNextUp' => '在「接下來播放」中保留重看的影集',
			'accountPreferences.rewatchingInNextUpDescription' => '看完一部影集後再次開始觀看時，「接下來播放」會追蹤重看的進度，而不是將該影集移除。',
			'accountPreferences.watchedIndicator' => '已觀看指示',
			'accountPreferences.watchedIndicatorOptions.none' => '從不',
			'accountPreferences.watchedIndicatorOptions.moviesAndShows' => '電影與影集',
			'accountPreferences.watchedIndicatorOptions.movies' => '僅電影',
			'accountPreferences.watchedIndicatorOptions.shows' => '僅影集',
			'accountPreferences.mediaReviewsVisibility' => '評分與評論',
			'accountPreferences.mediaReviewsOptions.usersAndCritics' => '使用者與影評人',
			'accountPreferences.mediaReviewsOptions.usersOnly' => '僅使用者',
			'accountPreferences.mediaReviewsOptions.criticsOnly' => '僅影評人',
			'accountPreferences.mediaReviewsOptions.nobody' => '隱藏',
			'discover.title' => '發現',
			'discover.noContentAvailable' => '沒有可用內容',
			'discover.addMediaToLibraries' => '請向您的媒體庫新增一些媒體內容',
			'discover.continueWatching' => '繼續觀看',
			'discover.continueWatchingIn' => ({required Object library}) => '繼續在 ${library} 觀看',
			'discover.nextUp' => '接下來播放',
			'discover.nextUpIn' => ({required Object library}) => '接下來在 ${library} 播放',
			'discover.recentlyAdded' => '最近新增',
			'discover.recentlyAddedIn' => ({required Object library}) => '最近新增至 ${library}',
			'discover.latestAlbumsIn' => ({required Object library}) => '${library} 中的最新專輯',
			'discover.recentlyPlayedIn' => ({required Object library}) => '最近在 ${library} 播放',
			'discover.mostPlayedIn' => ({required Object library}) => '在 ${library} 最常播放',
			'discover.playEpisode' => ({required Object season, required Object episode}) => '第 ${season} 季 第 ${episode} 集',
			'discover.overview' => '概述',
			'discover.cast' => '演員陣容',
			'discover.extras' => '預告片與花絮',
			'discover.studio' => '製作商',
			'discover.rating' => '分級',
			'discover.director' => '導演',
			'discover.directors' => '導演',
			'discover.movie' => '電影',
			'discover.tvShow' => '影集',
			'discover.minutesLeft' => ({required Object minutes}) => '剩餘 ${minutes} 分鐘',
			'discover.moreLikeThis' => '更多類似內容',
			'discover.titleCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '${n} 標題', other: '${n} 部作品', ), 
			'discover.person.born' => '出生',
			'discover.person.died' => '死了',
			'discover.person.birthplace' => '出生地',
			'discover.person.dateWithAge' => ({required Object date, required Object age}) => '${date}（年齡${age}）',
			'discover.person.dateWithAgeAtDeath' => ({required Object date, required Object age}) => '${date}（舊${age}）',
			'errors.searchFailed' => ({required Object error}) => '搜尋失敗：${error}',
			'errors.searchUnavailable' => '搜尋無法連線至任何媒體伺服器。',
			'errors.connectionTimeout' => ({required Object context}) => '載入 ${context} 時連線逾時',
			'errors.connectionFailed' => '無法連線至媒體伺服器',
			'errors.unableToLoad' => ({required Object context}) => '無法載入 ${context}。請重試。',
			'errors.noClientAvailable' => '沒有可用用戶端',
			'errors.pleaseEnterToken' => '請輸入 Token',
			'errors.invalidToken' => 'Token 無效',
			'errors.failedToVerifyToken' => ({required Object error}) => '無法驗證 Token：${error}',
			'errors.failedToSwitchProfile' => ({required Object displayName}) => '無法切換至 ${displayName}',
			'errors.failedToDeleteProfile' => ({required Object displayName}) => '無法刪除 ${displayName}',
			'errors.failedToRate' => '無法更新評分',
			'errors.reasonTimedOut' => '連線逾時',
			'errors.reasonUnreachable' => '無法連線至媒體伺服器',
			'errors.reasonRefused' => '媒體伺服器拒絕了此要求',
			'errors.reasonNotFound' => '該項目已不在媒體伺服器上',
			'errors.reasonServerError' => '媒體伺服器回報錯誤',
			'errors.reasonCancelled' => '要求已取消',
			'errors.reasonUnexpected' => '發生未預期的錯誤',
			'libraries.tvLayoutTitle' => '電視媒體庫選擇介面',
			'libraries.tvQuickMenu' => '快速選單',
			'libraries.tvCinemaShelf' => '電影院展示列',
			'libraries.tvPosterGallery' => '海報牆',
			'libraries.tvOpenLibrary' => '開啟媒體庫',
			'libraries.tvLibraryPosition' => ({required Object index, required Object total}) => '第 ${index} 個，共 ${total} 個',
			'libraries.title' => '媒體庫',
			'libraries.fallbackTitle' => '媒體庫',
			'libraries.scanLibraryFiles' => '掃描媒體庫檔案',
			'libraries.scanLibrary' => '掃描媒體庫',
			'libraries.analyze' => '分析',
			'libraries.analyzeLibrary' => '分析媒體庫',
			'libraries.refreshMetadata' => '重新整理中繼資料',
			'libraries.emptyTrash' => '清空垃圾桶',
			'libraries.emptyingTrash' => ({required Object title}) => '正在清空「${title}」的垃圾桶…',
			'libraries.trashEmptied' => ({required Object title}) => '已清空「${title}」的垃圾桶',
			'libraries.failedToEmptyTrash' => ({required Object error}) => '無法清空垃圾桶：${error}',
			'libraries.analyzing' => ({required Object title}) => '正在分析「${title}」…',
			'libraries.analysisStarted' => ({required Object title}) => '已開始分析「${title}」',
			'libraries.failedToAnalyze' => ({required Object error}) => '無法分析媒體庫：${error}',
			'libraries.noLibrariesFound' => '找不到媒體庫',
			'libraries.allLibrariesHidden' => '所有媒體庫都已隱藏',
			'libraries.hiddenLibrariesCount' => ({required Object count}) => '已隱藏的媒體庫（${count}）',
			'libraries.thisLibraryIsEmpty' => '此媒體庫為空',
			'libraries.noItemsMatchFilters' => '沒有符合目前篩選條件的項目',
			'libraries.resetFilters' => '重設篩選條件',
			'libraries.all' => '全部',
			'libraries.clearAll' => '全部清除',
			'libraries.scanLibraryConfirm' => ({required Object title}) => '確定要掃描「${title}」嗎？',
			'libraries.analyzeLibraryConfirm' => ({required Object title}) => '確定要分析「${title}」嗎？',
			'libraries.refreshMetadataConfirm' => ({required Object title}) => '確定要重新整理「${title}」的中繼資料嗎？',
			'libraries.emptyTrashConfirm' => ({required Object title}) => '確定要清空「${title}」的垃圾桶嗎？',
			'libraries.manageLibraries' => '管理媒體庫',
			'libraries.sort' => '排序',
			'libraries.sortBy' => '排序依據',
			'libraries.filters' => '篩選器',
			'libraries.confirmActionMessage' => '確定要執行此操作嗎？',
			'libraries.showLibrary' => '顯示媒體庫',
			'libraries.hideLibrary' => '隱藏媒體庫',
			'libraries.libraryOptions' => '媒體庫選項',
			'libraries.content' => '媒體庫內容',
			'libraries.selectLibrary' => '選擇媒體庫',
			'libraries.filtersWithCount' => ({required Object count}) => '篩選器（${count}）',
			'libraries.noRecommendations' => '目前沒有推薦',
			'libraries.noCollections' => '此媒體庫中沒有收藏集',
			'libraries.noFoldersFound' => '找不到資料夾',
			'libraries.folders' => '資料夾',
			'libraries.tabs.recommended' => '推薦',
			'libraries.tabs.browse' => '瀏覽',
			'libraries.tabs.collections' => '收藏集',
			'libraries.tabs.playlists' => '播放清單',
			'libraries.groupings.title' => '分組',
			'libraries.groupings.all' => '全部',
			'libraries.groupings.movies' => '電影',
			'libraries.groupings.shows' => '影集',
			'libraries.groupings.seasons' => '季',
			'libraries.groupings.episodes' => '集',
			'libraries.groupings.artists' => '演出者',
			'libraries.groupings.albums' => '專輯',
			'libraries.groupings.tracks' => '曲目',
			'libraries.groupings.folders' => '資料夾',
			'libraries.filterCategories.genre' => '類型',
			'libraries.filterCategories.year' => '年份',
			'libraries.filterCategories.contentRating' => '分級',
			'libraries.filterCategories.tag' => '標籤',
			'libraries.filterCategories.unwatched' => '未觀看',
			'libraries.filterCategories.unplayed' => '未播放',
			'libraries.filterCategories.favorites' => '我的最愛',
			'libraries.filterCategories.filePath' => '文件路徑',
			'libraries.sortLabels.title' => '標題',
			'libraries.sortLabels.dateAdded' => '新增日期',
			'libraries.sortLabels.releaseDate' => '發行日期',
			'libraries.sortLabels.rating' => '評分',
			'libraries.sortLabels.communityRating' => '社群評分',
			'libraries.sortLabels.criticRating' => '影評人評分',
			'libraries.sortLabels.userRating' => '使用者評分',
			'libraries.sortLabels.datePlayed' => '播放日期',
			'libraries.sortLabels.playCount' => '播放次數',
			'libraries.sortLabels.productionYear' => '製作年份',
			'libraries.sortLabels.runtime' => '片長',
			'libraries.sortLabels.officialRating' => '官方分級',
			'libraries.sortLabels.premiereDate' => '首映日期',
			'libraries.sortLabels.startDate' => '開始日期',
			'libraries.sortLabels.airTime' => '播出時間',
			'libraries.sortLabels.studio' => '工作室',
			'libraries.sortLabels.random' => '隨機',
			'libraries.sortLabels.dateShared' => '分享日期',
			'libraries.sortLabels.latestEpisodeAirDate' => '最新一集播出日期',
			'libraries.sortLabels.lastEpisodeDateAdded' => '最新一集新增日期',
			'libraries.sortLabels.dateDownloaded' => '下載日期',
			'libraries.sortLabels.size' => '大小',
			'libraries.sortLabels.library' => '媒體庫',
			'libraries.advancedFilters.include' => '包括',
			'libraries.advancedFilters.exclude' => '排除',
			'libraries.advancedFilters.any' => '任何',
			'libraries.advancedFilters.yes' => '是的',
			'libraries.advancedFilters.no' => '不',
			'libraries.advancedFilters.not' => ({required Object value}) => '不是 ${value}',
			'libraries.advancedFilters.valueCount' => ({required Object count}) => '已選擇 ${count}',
			'libraries.advancedFilters.valueCountExcluded' => ({required Object count}) => '${count} 排除',
			'libraries.advancedFilters.searchValues' => '搜尋值',
			'libraries.advancedFilters.noValues' => '無值',
			'libraries.advancedFilters.matchContains' => '包含',
			'libraries.advancedFilters.matchNotContains' => '不包含',
			'libraries.advancedFilters.matchIs' => '是',
			'libraries.advancedFilters.matchIsNot' => '不是',
			'libraries.advancedFilters.matchBeginsWith' => '開始於',
			'libraries.advancedFilters.matchEndsWith' => '結束於',
			'libraries.advancedFilters.textHint' => '鍵入要匹配的內容',
			'libraries.advancedFilters.from' => '從',
			'libraries.advancedFilters.to' => '到',
			'libraries.advancedFilters.range' => ({required Object from, required Object to}) => '${from} 至 ${to}',
			'libraries.advancedFilters.atLeast' => ({required Object value}) => '${value} 以上',
			'libraries.advancedFilters.atMost' => ({required Object value}) => '至${value}',
			'libraries.advancedFilters.dateLastDays' => ({required Object count}) => '最後 ${count} 天',
			'libraries.advancedFilters.dateLastYear' => '去年',
			'libraries.advancedFilters.dateOlderThanDays' => ({required Object count}) => '早於 ${count} 天',
			'libraries.advancedFilters.dateOlderThanYear' => '一歲以上',
			'about.title' => '關於',
			'about.openSourceLicenses' => '開源授權條款',
			'about.versionLabel' => ({required Object version}) => '版本 ${version}',
			'about.appDescription' => '一款精美的 Plex、Jellyfin 與 Emby Flutter 用戶端',
			'about.customSource' => '原始碼',
			'about.basedOnLuroka' => '基於 Plezy 程式碼庫構建',
			'about.viewLicensesDescription' => '查看第三方套件的授權條款',
			'about.appSection' => '應用程式',
			'about.communitySection' => '社群',
			'about.creditsSection' => '製作人員',
			'about.legalSection' => '合法的',
			'about.versionMeta' => ({required Object version, required Object build, required Object platform}) => 'v${version} (${build}) · ${platform}',
			'about.versionMetaNoBuild' => ({required Object version, required Object platform}) => 'v${version} · ${platform}',
			'about.versionUnavailable' => '版本不可用',
			'about.versionDetails' => '版本詳情',
			'about.versionDetailsTitle' => ({required Object version, required Object build}) => 'Luroka ${version} (${build})',
			'about.platformLine' => ({required Object platform}) => '平台：${platform}',
			'about.deviceLine' => ({required Object model}) => '設備：${model}',
			'about.packageLine' => ({required Object package}) => '封裝：${package}',
			'about.localeLine' => ({required Object locale}) => '語言：${locale}',
			'about.copyDetails' => '複製詳細信息',
			'about.detailsCopied' => '已複製應用程式詳細信息',
			'about.detailsCopyFailed' => '無法複製應用程式詳細信息',
			'about.checkForUpdatesDescription' => '檢查 GitHub 是否有更新版本',
			'about.checkingForUpdates' => '正在檢查更新...',
			'about.whatsNew' => '什麼是新的',
			'about.releaseNotesUnavailable' => '沒有可用的發行說明。',
			'about.sourceCodeDescription' => 'GitHub 上的 Luroka',
			'about.reportIssue' => '報告問題',
			'about.reportIssueDescription' => '告訴我們出了什麼問題',
			'about.documentation' => '文件',
			'about.documentationDescription' => '設定、功能和建置說明',
			'about.upstreamProjectDescription' => 'edde746 和貢獻者的開源項目',
			'about.upstreamWebsite' => '上游網站',
			'about.attribution' => '數據和歸因',
			'about.attributionDescription' => '元資料、評級和商標',
			'about.attributionBody' => '本產品使用 TMDB API，但未經 TMDB 認可或認證。流行度清單、元資料和 IMDb 評級由 Cinemeta 提供。樂譜保留其來源標籤。',
			'about.trademarkNotices' => 'Plex、Jellyfin、Emby、Trakt、Simkl、MyAnimeList、AniList、MyAnimeList、AniList、ZQA%、ZQZQ、ZQA%。 Luroka 不隸屬於他們，也不受他們認可。',
			'about.privacyPolicy' => '隱私權政策',
			'about.privacyPolicyDescription' => '如何處理您的數據',
			'about.gplLicense' => 'GNU GPL-3.0 許可證',
			'about.gplLicenseDescription' => 'Luroka是免費軟體',
			'about.linkOpenFailed' => '無法打開此鏈接',
			'about.opensInBrowser' => '在瀏覽器中開啟',
			'about.footer' => 'Luroka 是 GPL-3.0 下的自由軟體。',
			'about.copyright' => ({required Object year}) => '© ${year} Luroka 貢獻者',
			'serverSelection.noServersFoundForAccount' => ({required Object username, required Object email}) => '找不到 ${username}（${email}） 的伺服器',
			'serverSelection.failedToLoadServers' => ({required Object error}) => '無法載入伺服器：${error}',
			'serverSelection.noValidServers' => '此帳號中找不到可用的伺服器',
			'hubDetail.title' => '標題',
			'hubDetail.releaseYear' => '發行年份',
			'hubDetail.dateAdded' => '新增日期',
			'hubDetail.rating' => '評分',
			'hubDetail.noItemsFound' => '找不到項目',
			'logs.previousSession' => '上次工作階段',
			'logs.currentSession' => '目前工作階段',
			'logs.clearLogs' => '清除日誌',
			'logs.copyLogs' => '複製日誌',
			'logs.uploadLogs' => '上傳日誌',
			'startup.failedTitle' => 'Luroka 無法啟動',
			'startup.failedBody' => '啟動期間發生問題。下方詳細資料可識別失敗的原因。',
			'startup.failedBodyRepairable' => 'Luroka 儲存的設定檔已損壞，必須先重建才能啟動。重試無法解決問題 — 請選擇「修復儲存空間」。',
			'startup.phaseLabel' => '步驟',
			'startup.showDetails' => '顯示詳細資料',
			'startup.hideDetails' => '隱藏詳細資料',
			'startup.copyDetails' => '複製詳細資料',
			'startup.detailsCopied' => '詳細資料已複製到剪貼簿',
			'startup.uploadDetails' => '上傳詳細資料',
			'startup.repairStorage' => '修復儲存空間',
			'startup.repairTitle' => '修復已儲存的資料？',
			'startup.repairBodyCommon' => 'Luroka 的設定檔已損壞且無法讀取。修復會將所有設定重設為預設值。',
			'startup.repairBodyOneCredential' => '有一筆已儲存的登入資訊損壞且無法讀取。修復僅會移除該筆資訊，其他設定將保持不變。',
			'startup.repairBodySignInsKept' => '您的伺服器與使用者設定檔應可保持登入狀態。',
			'startup.repairBodySignInsLost' => '保護已儲存登入資訊的金鑰無法從此檔案中復原，因此您必須重新登入每個伺服器與使用者設定檔。您媒體伺服器上的內容不受影響。',
			'startup.repairBodySessionsUncertain' => '追蹤服務（MAL、AniList、Simkl、Trakt）與 Seerr 分別儲存，可能保留也可能遺失。Luroka 會明確告知保留了哪些項目。',
			'startup.repairConfirm' => '修復',
			'startup.repairSucceeded' => '儲存空間已修復',
			'startup.repairNeedsRestart' => '儲存空間已修復 — 需要重新啟動',
			'startup.restartRequiredBody' => '您的資料已修復，但 Luroka 必須重新啟動才能使用。請關閉 Luroka 後重新開啟。',
			'startup.quitLuroka' => '退出 Luroka',
			'startup.repairFailed' => '修復失敗',
			'startup.repairKeptSignIns' => '您的伺服器與使用者設定檔仍保持登入狀態。',
			'startup.repairLostSignIns' => '保護已儲存登入資訊的金鑰無法復原。您必須重新登入每個伺服器與使用者設定檔。',
			'startup.repairLostSessions' => '至少一個追蹤服務或 Seerr 連線已遺失，必須重新連線。',
			'startup.backupTitle' => '已保留損壞檔案的副本',
			'startup.backupWarning' => '其中包含您的登入憑證。請勿上傳或分享。',
			'startup.deleteBackup' => '刪除副本',
			'startup.backupDeleted' => '副本已刪除。',
			'startup.previousFailureTitle' => 'Luroka 上次啟動失敗',
			'licenses.relatedPackages' => '相關套件',
			'licenses.license' => '授權',
			'licenses.licenseNumber' => ({required Object number}) => '授權條款 ${number}',
			'licenses.licensesCount' => ({required Object count}) => '${count} 個授權條款',
			'licenses.searchHint' => '搜尋包',
			'licenses.noResults' => ({required Object query}) => '沒有包裝匹配“${query}”',
			'licenses.clearSearch' => '清除搜尋',
			'navigation.libraries' => '媒體庫',
			'navigation.downloads' => '下載',
			'navigation.liveTv' => '直播電視',
			'navigation.explore' => '探索',
			'explore.title' => '探索',
			'explore.selectSource' => '選擇來源',
			'explore.rows.watchlist' => '待看清單',
			'explore.rows.recommendedMovies' => '推薦電影',
			'explore.rows.recommendedShows' => '推薦影集',
			'explore.rows.trendingMovies' => '近期熱門電影',
			'explore.rows.trendingShows' => '近期熱門影集',
			'explore.rows.popularMovies' => '熱門電影',
			'explore.rows.popularShows' => '熱門影集',
			'explore.rows.trendingAnime' => '近期熱門動畫',
			'explore.rows.suggestedAnime' => '推薦動畫',
			'explore.rows.airingAnime' => '熱門連載動畫',
			'explore.rows.popularAnime' => '最受歡迎的動畫',
			'explore.rows.trending' => '趨勢',
			'explore.rows.comingSoon' => '即將上線',
			'explore.rows.upcomingMovies' => '即將上映的電影',
			'explore.rows.upcomingShows' => '即將播出的影集',
			'explore.status.airing' => '播出中',
			'explore.status.ended' => '已完結',
			'explore.status.canceled' => '已取消',
			'explore.status.upcoming' => '即將上線',
			'explore.episodeCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '${n} 劇集', other: '${n} 集', ), 
			'explore.cast' => '演員陣容',
			'explore.characters' => '角色',
			'explore.addToWatchlist' => '新增至待看清單',
			'explore.removeFromWatchlist' => '從待看清單移除',
			'explore.addedToWatchlist' => '已加入待看清單',
			'explore.removedFromWatchlist' => '已從待看清單移除',
			'explore.watchlistUpdateFailed' => '無法更新待看清單',
			'explore.watchlistNoMatch' => '無法將此項目與待看清單配對',
			'explore.notInLibrary' => '不在您的媒體庫中',
			'explore.inTheseLibraries' => '在這些媒體庫中',
			'explore.checkingLibrary' => '正在檢查您的媒體庫…',
			'explore.libraryCheckFailed' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '無法檢查 ${n} 伺服器', other: '無法檢查 ${n} 台伺服器', ), 
			'explore.emptyTitle' => '這裡還沒有任何內容',
			'explore.emptyMessage' => ({required Object source}) => '當 ${source} 有內容時，相關資訊將顯示在此處。',
			'explore.searchHint' => ({required Object source}) => '搜尋 ${source}',
			'explore.searchEmpty' => ({required Object query}) => '沒有「${query}」的結果',
			'explore.searchPrompt' => ({required Object source}) => '在 ${source} 搜尋電影與影集。',
			'explore.searchFailed' => '搜尋失敗。請檢查網路連線後重試。',
			'explore.badge.rankPopular' => ({required Object n}) => '#${n} 熱門',
			'explore.badge.rankAiring' => ({required Object n}) => '#${n} 播出中',
			'explore.badge.rankRated' => ({required Object n}) => '#${n} 高分',
			'explore.badge.rankTrending' => ({required Object n}) => '#${n} 趨勢',
			'explore.badge.rankSeasonal' => ({required Object n, required Object season}) => '#${n} · ${season}',
			'explore.badge.watchingNow' => ({required Object n}) => '${n} 觀看中',
			'explore.badge.available' => '可觀看',
			'explore.badge.partiallyAvailable' => '部分可觀看',
			'explore.badge.availableIn4k' => '4K 可觀看',
			'explore.badge.requested' => '已提出請求',
			'explore.badge.pendingApproval' => '等待核准',
			'explore.badge.processing' => '處理中',
			'explore.badge.declined' => '已拒絕',
			'explore.badge.requestFailed' => '請求失敗',
			'explore.badge.requested4k' => '已請求 4K',
			'explore.badge.seasonsAvailable' => ({required Object available, required Object total}) => '${available}/${total} 季',
			'explore.badge.nextEpisodeIn' => ({required Object episode, required Object duration}) => '第 ${episode} 集 ${duration} 後播出',
			'explore.badge.nextAiringIn' => ({required Object duration}) => '${duration} 後播出',
			'explore.badge.episodesShort' => ({required Object n}) => '${n} 集',
			'explore.badge.minutesPerEpisode' => ({required Object n}) => '每集 ${n} 分鐘',
			'explore.badge.adult' => '18+',
			'explore.stats.listed' => ({required Object n}) => '${n} 人已收錄',
			'explore.stats.viewersDay' => ({required Object n}) => '今日 ${n} 人觀看',
			'explore.stats.viewersWeek' => ({required Object n}) => '本週 ${n} 人觀看',
			'explore.stats.viewersMonth' => ({required Object n}) => '本月 ${n} 人觀看',
			'explore.stats.viewersYear' => ({required Object n}) => '今年 ${n} 人觀看',
			'explore.stats.viewersAllTime' => ({required Object n}) => '累計 ${n} 人觀看',
			'explore.stats.planning' => ({required Object n}) => '${n} 人打算觀看',
			'explore.stats.favorited' => ({required Object n}) => '${n} 人收藏',
			'explore.stats.dropRate' => ({required Object percent}) => '${percent} 的人棄番',
			'explore.stats.comments' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '${n} 評論', other: '${n} 則留言', ), 
			'explore.stats.votes' => ({required Object n}) => '${n} 票',
			'explore.stats.watching' => ({required Object n}) => '${n} 人正在觀看',
			'explore.stats.completed' => ({required Object n}) => '${n} 人已看完',
			'explore.stats.onHold' => ({required Object n}) => '${n} 人擱置中',
			'explore.stats.dropped' => ({required Object n}) => '${n} 人棄番',
			_ => null,
		} ?? switch (path) {
			'explore.season.winter' => '冬季',
			'explore.season.spring' => '春季',
			'explore.season.summer' => '夏季',
			'explore.season.fall' => '秋季',
			'explore.season.withYear' => ({required Object season, required Object year}) => '${season} ${year} 年',
			'explore.format.tv' => 'TV',
			'explore.format.tvShort' => 'TV 短片',
			'explore.format.movie' => '電影',
			'explore.format.special' => '特別篇',
			'explore.format.ova' => 'OVA',
			'explore.format.ona' => 'ONA',
			'explore.format.music' => '音樂',
			'explore.format.other' => '其他',
			'explore.sourceMaterial.original' => '原創',
			'explore.sourceMaterial.manga' => '漫畫',
			'explore.sourceMaterial.lightNovel' => '輕小說',
			'explore.sourceMaterial.novel' => '小說',
			'explore.sourceMaterial.visualNovel' => '視覺小說',
			'explore.sourceMaterial.game' => '遊戲',
			'explore.sourceMaterial.webComic' => '網路漫畫',
			'explore.sourceMaterial.musicRelease' => '音樂',
			'explore.sourceMaterial.otherMedia' => '其他',
			'explore.creditRole.actor' => '演員',
			'explore.creditRole.director' => '導演',
			'explore.creditRole.writer' => '編劇',
			'explore.creditRole.producer' => '製作人',
			'explore.creditRole.creator' => '原作者',
			'explore.creditRole.composer' => '作曲家',
			'explore.relation.prequel' => '前傳',
			'explore.relation.sequel' => '續集',
			'explore.relation.sideStory' => '外傳',
			'explore.relation.spinOff' => '衍生作品',
			'explore.relation.alternativeVersion' => '其他版本',
			'explore.relation.summary' => '總集篇',
			'explore.relation.parentStory' => '原作',
			'explore.relation.adaptation' => '改編',
			'explore.relation.other' => '相關',
			'explore.broadcast' => ({required Object day, required Object time}) => '${day} ${time} 播出',
			'explore.broadcastWithZone' => ({required Object day, required Object time, required Object timezone}) => '${day} ${time} ${timezone} 播出',
			'explore.detail.originalTitle' => '原始標題',
			'explore.detail.alsoKnownAs' => '又名',
			'explore.detail.studios' => '製作公司',
			'explore.detail.country' => '國家',
			'explore.detail.language' => '語言',
			'explore.detail.released' => '發行日期',
			'explore.detail.physicalRelease' => '光碟發行',
			'explore.detail.ended' => '已完結',
			'explore.detail.addedOn' => ({required Object date}) => '新增於 ${date}',
			'explore.detail.yourRating' => '您的評分',
			'explore.detail.budget' => '預算',
			'explore.detail.revenue' => '票房',
			'explore.detail.contentAdvisory' => '年齡分級',
			'explore.detail.tags' => '標籤',
			'explore.detail.revealSpoilerTags' => '顯示劇透標籤',
			'explore.detail.links' => '連結',
			'explore.detail.watchOn' => '觀看平台',
			'explore.detail.watchTrailer' => '觀看預告片',
			'explore.detail.openOn' => ({required Object site}) => '在 ${site} 開啟',
			'explore.detail.crew' => '幕後團隊',
			'explore.detail.ratings' => '評分',
			'explore.detail.schedule' => '播出時間',
			'explore.detail.recommendedByUsers' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '${n}用戶推薦', other: '${n} 位使用者推薦', ), 
			'explore.detail.recommendedBy' => ({required Object who}) => '由 ${who} 推薦',
			'explore.detail.favoritedBy' => ({required Object who}) => '由 ${who} 收藏',
			'explore.detail.unairedEpisodes' => ({required Object n}) => '尚有 ${n} 集未播出',
			'explore.detail.recommendedByPercent' => ({required Object percent}) => '${percent} 的觀眾推薦',
			'explore.detail.relatedTitles' => '相關作品',
			'explore.detail.background' => '背景介紹',
			'explore.totalResults' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '${n} 結果', other: '${n} 筆結果', ), 
			'liveTv.title' => '直播電視',
			'liveTv.guide' => '節目表指南',
			'liveTv.noChannels' => '沒有可用的頻道',
			'liveTv.noDvr' => '沒有伺服器設定 DVR 錄影機',
			'liveTv.serverUnavailable' => '直播電視伺服器無法使用。',
			'liveTv.serverNotConnected' => '直播電視伺服器未連線。',
			'liveTv.noPrograms' => '沒有可用的節目資料',
			'liveTv.liveStreamFailed' => '即時串流失敗',
			'liveTv.unknownProgram' => '未知節目',
			'liveTv.unknownHub' => '未知',
			'liveTv.unknownError' => '未知錯誤',
			'liveTv.channelNumber' => ({required Object number}) => '頻道 ${number}',
			'liveTv.unknownChannel' => '未知頻道',
			'liveTv.live' => '直播',
			'liveTv.reloadGuide' => '重新載入節目表指南',
			'liveTv.searchGuide' => '搜尋節目表',
			'liveTv.searchHint' => '搜尋頻道和節目',
			'liveTv.searchNoResults' => ({required Object query}) => '沒有符合「${query}」的結果',
			'liveTv.channelsSection' => '頻道',
			'liveTv.programsSection' => '節目',
			'liveTv.now' => '現在',
			'liveTv.today' => '今天',
			'liveTv.tomorrow' => '明天',
			'liveTv.midnight' => '午夜',
			'liveTv.overnight' => '凌晨',
			'liveTv.morning' => '上午',
			'liveTv.daytime' => '白天',
			'liveTv.evening' => '晚上',
			'liveTv.lateNight' => '深夜',
			'liveTv.whatsOn' => '正在播出',
			'liveTv.watchChannel' => '觀看頻道',
			'liveTv.favorites' => '最愛',
			'liveTv.reorderFavorites' => '重新排序最愛頻道',
			'liveTv.noFavoriteChannels' => '沒有最愛頻道',
			'liveTv.noFavoriteChannelsHint' => '顯示所有頻道，然後長按頻道即可將其加入最愛。',
			'liveTv.showAllChannels' => '顯示所有頻道',
			'liveTv.favoritesLoadFailed' => '無法載入最愛頻道。請檢查網路連線後重試。',
			'liveTv.favoritesUpdateFailed' => '無法更新最愛頻道。請檢查網路連線後重試。',
			'liveTv.joinSession' => '加入進行中的「一起看」',
			'liveTv.watchFromStart' => ({required Object minutes}) => '從頭觀看（自 ${minutes} 分鐘前開始）',
			'liveTv.watchLive' => '觀看直播',
			'liveTv.goToLive' => '跳至直播點',
			'liveTv.record' => '錄製',
			'liveTv.recordEpisode' => '錄製單集',
			'liveTv.recordSeries' => '錄製整部影集',
			'liveTv.recordOptions' => '錄製選項',
			'liveTv.saveTo' => '儲存至',
			'liveTv.recordings' => '已錄製內容',
			'liveTv.scheduledRecordings' => '已排程錄製',
			'liveTv.recordingRules' => '錄製規則',
			'liveTv.noScheduledRecordings' => '沒有排程的錄製任務',
			'liveTv.manageRecording' => '管理錄製',
			'liveTv.cancelRecording' => '取消錄製',
			'liveTv.cancelRecordingTitle' => '取消此次錄製？',
			'liveTv.cancelRecordingMessage' => ({required Object title}) => '將不再錄製 ${title}。',
			'liveTv.deleteRule' => '刪除規則',
			'liveTv.deleteRuleTitle' => '刪除錄製規則？',
			'liveTv.deleteRuleMessage' => ({required Object title}) => '將不再錄製 ${title} 的後續單集。',
			'liveTv.recordingScheduled' => '錄製已排程',
			'liveTv.alreadyScheduled' => '此節目已安排排程錄製',
			'liveTv.dvrAdminRequired' => 'DVR 設定需要管理員帳戶',
			'liveTv.recordingFailed' => '無法安排錄製任務',
			'liveTv.recordingTargetMissing' => '無法確定錄製媒體庫',
			'liveTv.recordNotAvailable' => '此節目無法錄製',
			'liveTv.recordingCancelled' => '錄製已取消',
			'liveTv.recordingRuleDeleted' => '錄製規則已刪除',
			'liveTv.processRecordingRules' => '重新評估規則',
			'liveTv.recordingInProgress' => '正在錄製',
			'liveTv.recordingsCount' => ({required Object count}) => '已排程 ${count} 個',
			'liveTv.editRule' => '編輯規則',
			'liveTv.editRuleAction' => '編輯',
			'liveTv.recordingRuleUpdated' => '錄製規則已更新',
			'liveTv.guideReloadRequested' => '已要求更新節目表指南',
			'liveTv.guideReloadFailed' => '無法重新載入節目表指南',
			'liveTv.rulesProcessRequested' => '已要求重新評估規則',
			'liveTv.rulesProcessFailed' => '無法重新評估錄影規則',
			'liveTv.recordShow' => '錄製節目',
			'liveTv.recordSettings.startEarly' => '提早開始（秒）',
			'liveTv.recordSettings.endLate' => '延後結束（秒）',
			'liveTv.recordSettings.newOnly' => '僅新劇集',
			'liveTv.recordSettings.anyChannel' => '在任何頻道錄影',
			'liveTv.recordSettings.anyTime' => '在任何時間錄影',
			'liveTv.recordSettings.skipInLibrary' => '略過媒體庫中已有的劇集',
			'liveTv.recordSettings.keepUpTo' => '要保留的劇集數',
			'liveTv.recordSettings.keepUpToHint' => '0 表示保留所有劇集',
			'liveTv.startingInMinutes' => ({required Object minutes}) => '${minutes} 分鐘後開始',
			'liveTv.dayAtTime' => ({required Object day, required Object time}) => '${day} ${time}',
			'liveTv.invalidPlaybackData' => ({required Object product}) => '${product} 傳回了無效的直播電視播放資料',
			'liveTv.failedToStartChannel' => '無法啟動直播頻道',
			'liveTv.failedToBuildStreamUrl' => '無法建立串流 URL',
			'liveTv.playbackStartFailed' => ({required Object reason}) => '無法開始播放此頻道：${reason}',
			'liveTv.channelSwitchFailed' => ({required Object reason}) => '無法切換頻道：${reason}',
			'collections.title' => '收藏集',
			'collections.collection' => '收藏集',
			'collections.empty' => '收藏集為空',
			'collections.deleteCollection' => '刪除收藏集',
			'collections.deleteConfirm' => ({required Object title}) => '確定要刪除「${title}」嗎？此操作無法復原。',
			'collections.deleted' => '已刪除收藏集',
			'collections.deleteFailed' => '刪除收藏集失敗',
			'collections.deleteFailedWithError' => ({required Object error}) => '刪除收藏集失敗：${error}',
			'collections.selectCollection' => '選擇收藏集',
			'collections.collectionName' => '收藏集名稱',
			'collections.enterCollectionName' => '輸入收藏集名稱',
			'collections.addedToCollection' => '已新增至收藏集',
			'collections.errorAddingToCollection' => '新增至收藏集失敗',
			'collections.created' => '已建立收藏集',
			'collections.removeFromCollection' => '從收藏集移除',
			'collections.removeFromCollectionConfirm' => ({required Object title}) => '將「${title}」從此收藏集移除？',
			'collections.removedFromCollection' => '已從收藏集移除',
			'collections.removeFromCollectionFailed' => '從收藏集移除失敗',
			'collections.removeFromCollectionError' => ({required Object error}) => '從收藏集移除時發生錯誤：${error}',
			'collections.searchCollections' => '搜尋收藏集…',
			'playlists.title' => '播放清單',
			'playlists.playlist' => '播放清單',
			'playlists.noPlaylists' => '找不到播放清單',
			'playlists.create' => '建立播放清單',
			'playlists.playlistName' => '播放清單名稱',
			'playlists.enterPlaylistName' => '輸入播放清單名稱',
			'playlists.delete' => '刪除播放清單',
			'playlists.removeItem' => '從播放清單中移除',
			'playlists.smartPlaylist' => '智慧播放清單',
			'playlists.itemCount' => ({required Object count}) => '${count} 個項目',
			'playlists.oneItem' => '1 個項目',
			'playlists.emptyPlaylist' => '此播放清單為空',
			'playlists.deleteConfirm' => '刪除播放清單？',
			'playlists.deleteMessage' => ({required Object name}) => '確定要刪除「${name}」嗎？',
			'playlists.created' => '播放清單已建立',
			'playlists.deleted' => '播放清單已刪除',
			'playlists.itemAdded' => '已新增至播放清單',
			'playlists.itemRemoved' => '已從播放清單移除',
			'playlists.selectPlaylist' => '選擇播放清單',
			'playlists.searchPlaylists' => '搜尋播放清單…',
			'playlists.errorCreating' => '建立播放清單失敗',
			'playlists.errorDeleting' => '刪除播放清單失敗',
			'playlists.errorLoading' => '載入播放清單失敗',
			'playlists.errorAdding' => '新增至播放清單失敗',
			'playlists.errorReordering' => '重新排序播放清單項目失敗',
			'playlists.errorRemoving' => '從播放清單移除失敗',
			'music.classicView' => '經典',
			'music.vinylView' => '黑膠唱片',
			'music.goToAlbum' => '前往專輯',
			'music.goToArtist' => '前往演出者',
			'music.instantMix' => '即時混音',
			'music.playNext' => '下一首播放',
			'music.addToQueue' => '新增至佇列',
			'music.discNumber' => ({required Object n}) => 'CD ${n}',
			'music.trackCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '${n}軌道', other: '${n} 首', ), 
			'music.nowPlaying' => '正在播放',
			'music.playingFrom' => ({required Object title}) => '來自 ${title}',
			'music.queue' => '播放佇列',
			'music.clearQueue' => '清空佇列',
			'music.lyrics' => '歌詞',
			'music.noLyrics' => '目前沒有歌詞',
			'music.sleepTimer' => '睡眠計時器',
			'music.sleepTimerEndOfTrack' => '曲目結束時',
			'music.sleepTimerMinutes' => ({required Object n}) => '${n} 分鐘',
			'music.stopPlayback' => '停止播放',
			'music.previousTrack' => '上一首',
			'music.nextTrack' => '下一首',
			'music.repeat' => '重複播放',
			'music.repeatAll' => '全部重複播放',
			'music.repeatOne' => '單曲重複播放',
			'music.instantMixNoServer' => '沒有可用於即時混音的伺服器',
			'music.instantMixFailed' => '無法載入即時混音',
			'music.instantMixEmpty' => '即時混音沒有產生任何曲目',
			'music.noAudioUrl' => ({required Object track}) => '${track} 沒有可用的音訊 URL',
			'music.discography.singlesAndEps' => '單曲與 EP',
			'music.discography.live' => '現場',
			'music.discography.compilations' => '合輯',
			'watchTogether.title' => '一起看',
			'watchTogether.description' => '與親友同步觀看內容',
			'watchTogether.createRoom' => '創建房間',
			'watchTogether.creatingRoom' => '正在創建房間...',
			'watchTogether.joinRoom' => '加入房間',
			'watchTogether.joiningRoom' => '正在加入房間...',
			'watchTogether.connecting' => '正在連接...',
			'watchTogether.relayPublic' => '房間使用公共 Open Watch Party 中繼。',
			'watchTogether.relayCustom' => ({required Object url}) => '房間使用您的中繼 ${url}。',
			'watchTogether.recentRooms' => '最近的房間',
			'watchTogether.roomActions' => '房間動作',
			'watchTogether.renameRoom' => '重新命名房間',
			'watchTogether.removeRoom' => '移除',
			'watchTogether.enterRoomCode' => '輸入主機發送的 6 個字元的代碼。',
			'watchTogether.roomCode' => '房間代碼',
			'watchTogether.paste' => '貼上',
			'watchTogether.noCodeInClipboard' => '剪貼簿不包含房間代碼',
			'watchTogether.copyCode' => '複製程式碼',
			'watchTogether.codeCopied' => '房間代碼已複製',
			'watchTogether.shareInvite' => '分享邀請',
			'watchTogether.qrShare' => '分享二維碼',
			'watchTogether.qrHint' => '使用Luroka應用程式掃描即可加入該房間。',
			'watchTogether.phasePlaying' => '演奏',
			'watchTogether.phasePaused' => '已暫停',
			'watchTogether.phaseWaiting' => '等待大家',
			'watchTogether.inviteCopied' => '邀請已複製。將其貼到訊息中。',
			'watchTogether.inviteMessage' => ({required Object code}) => '加入我在 Luroka 中的 Watch Together 房間：luroka://watch?code=${code} — 或開啟 Watch Together 並輸入 ${code}。',
			'watchTogether.openSessionControls' => '開啟「一起看」工作階段控制面板',
			'watchTogether.reconnecting' => '正在重新連接...',
			'watchTogether.reconnectingDescription' => '連接斷開了。您會自動重新加入房間。',
			'watchTogether.connected' => '已連接',
			'watchTogether.disconnected' => '已斷開連接',
			'watchTogether.youAreHost' => '您是主持人',
			'watchTogether.hostedBy' => ({required Object name}) => '主持人：${name}',
			'watchTogether.hostControlsPlayback' => '主持人控制播放',
			'watchTogether.anyoneCanControl' => '任何人都能控制播放',
			'watchTogether.roomLocked' => '房間鎖著',
			'watchTogether.nowPlaying' => '正在播放',
			'watchTogether.nothingPlaying' => '沒什麼玩的',
			'watchTogether.nothingPlayingHost' => '播放任何庫中的內容並與房間分享。',
			'watchTogether.nothingPlayingGuest' => '當主持人播放某些內容時，它會在此處打開。',
			'watchTogether.notShareable' => '該視頻沒有目錄匹配，因此只有有權訪問同一伺服器的人才能播放。',
			'watchTogether.searching' => '在您的圖書館中尋找此影片...',
			'watchTogether.yourCopy' => '你的副本',
			'watchTogether.sharingYourCopy' => '您正在分享您的副本',
			'watchTogether.playingOtherLength' => ({required Object difference}) => '播放您的副本，${difference}',
			'watchTogether.mismatchTitle' => '您的副本長度不同',
			'watchTogether.mismatchDescription' => ({required Object difference}) => '您最接近的副本是 ${difference} 而不是房間的影片。它可能是另一個剪輯或版本。',
			'watchTogether.playAnyway' => '無論如何都可以玩',
			'watchTogether.chooseAnotherCopy' => '選擇另一個副本',
			'watchTogether.dontPlay' => '不要玩',
			'watchTogether.unavailableTitle' => '你沒有這個視頻',
			'watchTogether.unavailableDescription' => 'Luroka 在您的庫中找不到它。自己選擇一份或重新搜尋。',
			'watchTogether.chooseCopy' => '選擇副本',
			'watchTogether.searchAgain' => '再次搜尋',
			'watchTogether.noCandidates' => '在您的圖書館中找不到任何副本。',
			'watchTogether.choiceFailed' => '無法在房間內播放此副本',
			'watchTogether.lengthLonger' => ({required Object duration}) => '${duration}更長',
			'watchTogether.lengthShorter' => ({required Object duration}) => '${duration} 較短',
			'watchTogether.lengthSame' => '長度相同',
			'watchTogether.lengthUnknown' => '長度未知',
			'watchTogether.joinCurrentPlayback' => '加入目前播放點',
			'watchTogether.joinCurrentPlaybackDescription' => '同步至主持人目前的觀看進度',
			'watchTogether.stopMedia' => '為所有人停止視頻',
			'watchTogether.syncOffset' => '同步偏移',
			'watchTogether.syncOffsetDescription' => '如果影片在房間前方或後方運行，請移動影片。',
			'watchTogether.offsetHint' => ({required Object difference}) => '你的副本比房間的影片是${difference}。',
			'watchTogether.applyDifference' => ({required Object offset}) => '使用${offset}',
			'watchTogether.offsetMinusSecond' => '-1秒',
			'watchTogether.offsetMinusTenth' => '-100毫秒',
			'watchTogether.offsetPlusTenth' => '+100 毫秒',
			'watchTogether.offsetPlusSecond' => '+1秒',
			'watchTogether.participants' => '參與者',
			'watchTogether.participantCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '${n} 參與者', other: '${n} 參與者', ), 
			'watchTogether.hostBadge' => '主持人',
			'watchTogether.nameYou' => ({required Object name}) => '${name}（你）',
			'watchTogether.playerIdle' => '閒置的',
			'watchTogether.playerLoading' => '載入中',
			'watchTogether.playerReady' => '準備好',
			'watchTogether.playerBuffering' => '緩衝',
			'watchTogether.matchSearching' => '搜尋中',
			'watchTogether.matchMatched' => '有影片嗎',
			'watchTogether.matchMismatched' => '長度不同',
			'watchTogether.matchUnavailable' => '沒有視頻',
			'watchTogether.participantOffset' => ({required Object offset}) => '偏移量 ${offset}',
			'watchTogether.makeHost' => '設為主持人',
			'watchTogether.makeHostQuestion' => '移交主持人？',
			'watchTogether.makeHostConfirm' => ({required Object name}) => '${name} 將控制播放並主導所有人的工作階段。',
			'watchTogether.transfer' => '移交',
			'watchTogether.removeParticipant' => '從房間移除',
			'watchTogether.removeParticipantQuestion' => ({required Object name}) => '刪除${name}？',
			'watchTogether.removeParticipantConfirm' => ({required Object name}) => '${name} 離開房間。除非您鎖定房間，否則他們可以使用代碼再次加入。',
			'watchTogether.remove' => '消除',
			'watchTogether.roomSettings' => '房間設置',
			'watchTogether.letEveryoneControl' => '讓每個人控製播放',
			'watchTogether.lockRoom' => '鎖室',
			'watchTogether.lockRoomDescription' => '沒有新人可以加入',
			'watchTogether.leaveRoom' => '留出空間',
			'watchTogether.leaveRoomQuestion' => '離開房間嗎？',
			'watchTogether.leaveRoomConfirm' => '您可以使用房間代碼再次加入。',
			'watchTogether.leave' => '離開',
			'watchTogether.endRoom' => '末室',
			'watchTogether.endRoomQuestion' => '末室？',
			'watchTogether.endRoomConfirm' => '每個人的房間到此結束。',
			'watchTogether.end' => '結束',
			'watchTogether.playBlockedTitle' => '播放未開始',
			'watchTogether.playBlockedDescription' => '按播放開始在房間觀看。',
			'watchTogether.notices.pressedPlay' => ({required Object name}) => '${name} 按下播放',
			'watchTogether.notices.playbackStarted' => '播放開始',
			'watchTogether.notices.paused' => ({required Object name}) => '${name} 暫停了播放',
			'watchTogether.notices.playbackPaused' => '播放暫停',
			'watchTogether.notices.jumpedTo' => ({required Object name, required Object position}) => '${name} 跳轉至 ${position}',
			'watchTogether.notices.roomJumpedTo' => ({required Object position}) => '跳轉至${position}',
			'watchTogether.notices.changedSpeed' => ({required Object name, required Object speed}) => '${name} 將速度設為 ${speed}',
			'watchTogether.notices.speedChanged' => ({required Object speed}) => '速度設定為 ${speed}',
			'watchTogether.notices.startedMedia' => ({required Object name, required Object title}) => '${name} 啟動 ${title}',
			'watchTogether.notices.mediaStarted' => ({required Object title}) => '現在玩${title}',
			'watchTogether.notices.stoppedMedia' => ({required Object name}) => '${name} 停止了視頻',
			'watchTogether.notices.mediaStopped' => '影片停止了',
			'watchTogether.notices.waitingFor' => ({required Object name}) => '正在等待 ${name}…',
			'watchTogether.notices.waitingForSomeone' => '等待有人追上...',
			'watchTogether.notices.finished' => '完成的',
			'watchTogether.notices.hostChangedTo' => ({required Object name}) => '${name} 現在是主持人',
			'watchTogether.notices.youAreNowHost' => '您現在是主持人',
			'watchTogether.notices.joined' => ({required Object name}) => '${name} 已加入',
			'watchTogether.notices.left' => ({required Object name}) => '${name} 已離開',
			'watchTogether.notices.controlRefused' => '只有主機可以控製播放',
			'watchTogether.notices.searchFailed' => '部分伺服器無法搜尋房間視頻',
			'watchTogether.notices.playBlocked' => '按播放開始',
			'watchTogether.notices.shareFailed' => '無法與房間分享此視頻',
			'watchTogether.notices.notShared' => '下載的影片不會與房間共享',
			'watchTogether.notices.openFailed' => '無法打開房間視頻',
			'watchTogether.ended.ended' => '主持人結束了房間',
			'watchTogether.ended.kicked' => '你已被移出房間',
			'watchTogether.ended.expired' => '房間已過期',
			'watchTogether.ended.replaced' => '您在另一台裝置上加入了此房間',
			'watchTogether.ended.lost' => '與房間失去連接',
			'watchTogether.errors.invalidCode' => '這不是房間代碼。代碼有 6 個字母和數字，不含 0、1、I、L 或 O。',
			'watchTogether.errors.roomNotFound' => '沒有房間有該代碼。可能已經結束了。',
			'watchTogether.errors.roomFull' => '那個房間已經滿了。',
			'watchTogether.errors.roomLocked' => '主人鎖了那個房間。',
			'watchTogether.errors.relayFull' => '一起觀看現在很忙。稍後再試。',
			'watchTogether.errors.unreachable' => '無法到達「一起觀看」中繼。檢查您的連線。',
			'watchTogether.errors.rateLimited' => '嘗試次數太多。稍等片刻，然後再試一次。',
			'watchTogether.errors.clientBlocked' => '此版本的Luroka不能使用繼電器。更新應用程式。',
			'watchTogether.errors.forbidden' => '只有主人才能做到這一點。',
			'watchTogether.errors.notInRoom' => '你們不在一個房間裡。',
			'watchTogether.errors.alreadyInRoom' => '你已經在一個房間裡了。',
			'watchTogether.errors.resumeFailed' => '無法重新加入房間。',
			'watchTogether.errors.unsupported' => '中繼不支援此功能。',
			'watchTogether.errors.generic' => '出了點問題。再試一次。',
			'watchTogether.untitledEpisode' => ({required Object number}) => '影集 ${number}',
			'downloads.title' => '下載',
			'downloads.manage' => '管理',
			'downloads.tvShows' => '影集',
			'downloads.movies' => '電影',
			'downloads.music' => '音樂',
			'downloads.tracksQueued' => ({required Object count}) => '已將 ${count} 首曲目加入下載佇列',
			'downloads.noDownloads' => '目前沒有下載內容',
			'downloads.noDownloadsDescription' => '下載的內容將顯示在此處，供您離線觀看',
			'downloads.downloadNow' => '下載',
			'downloads.deleteDownload' => '刪除下載內容',
			'downloads.retryDownload' => '重試下載',
			'downloads.downloadQueued' => '下載已排隊',
			'downloads.downloadResumed' => '下載已繼續',
			'downloads.serverErrorBitrate' => '伺服器錯誤：檔案位元率可能超過遠端位元率限制',
			'downloads.storageFull' => '為保護剩餘儲存空間，下載已停止。請釋出空間或選擇其他下載位置，然後再試一次。',
			'downloads.storageUnavailable' => '無法檢查可用儲存空間，因此下載已停止。請檢查下載位置後再試一次。',
			'downloads.episodesQueued' => ({required Object count}) => '已將 ${count} 集影片加入下載佇列',
			'downloads.downloadDeleted' => '下載內容已刪除',
			'downloads.deleteConfirm' => ({required Object title}) => '確定要從此裝置刪除「${title}」嗎？',
			'downloads.deleteCollectionDownloads' => '刪除下載',
			'downloads.deleteCollectionDownloadsConfirm' => ({required Object title}) => '從此裝置刪除「${title}」中的所有下載內容嗎？',
			'downloads.collectionDownloadsDeleted' => '下載已刪除',
			'downloads.cancelledDownloadTitle' => '已取消的下載',
			'downloads.cancelledDownloadMessage' => '此下載已取消。您想要如何處理？',
			'downloads.allEpisodesAlreadyDownloaded' => '所有單集都已下載完成',
			'downloads.resumeDownload' => '繼續下載',
			'downloads.cancelledDownload' => '已取消的下載',
			'downloads.syncingFile' => ({required Object file, required Object status}) => '${file}（正在同步 ${status}）',
			'downloads.downloadedFileClickToComplete' => ({required Object file}) => '已下載 ${file} — 點選以完成',
			'downloads.partialDownloadClickToComplete' => '已部分下載 — 點選以完成',
			'downloads.deleting' => '正在刪除…',
			'downloads.deletingWithProgress' => ({required Object title, required Object current, required Object total}) => '正在刪除 ${title}…（${current}/${total}）',
			'downloads.queuedTooltip' => '已排隊',
			'downloads.queuedFilesTooltip' => ({required Object files}) => '已排隊：${files}',
			'downloads.downloadingTooltip' => '正在下載…',
			'downloads.downloadingFilesTooltip' => ({required Object files}) => '正在下載 ${files}',
			'downloads.noDownloadsTree' => '目前沒有下載內容',
			'downloads.pauseAll' => '全部暫停',
			'downloads.resumeAll' => '全部繼續',
			'downloads.retryAll' => '全部重試',
			'downloads.retryFailed' => '重試失敗的下載',
			'downloads.deleteAll' => '全部刪除',
			'downloads.selectVersion' => '選擇版本',
			'downloads.allEpisodes' => '所有單集',
			'downloads.unwatchedOnly' => '僅未觀看',
			'downloads.nextNUnwatched' => ({required Object count}) => '接下來 ${count} 集未觀看',
			'downloads.customAmount' => '自訂數量…',
			'downloads.includeSpecials' => '包含特別篇',
			'downloads.howManyEpisodes' => '要下載多少集？',
			'downloads.invalidEpisodeCount' => '請輸入有效的集數。',
			'downloads.keepSynced' => '保持同步',
			'downloads.downloadOnce' => '下載一次',
			'downloads.keepNUnwatched' => ({required Object count}) => '保留 ${count} 個未觀看項目',
			'downloads.editSyncRule' => '編輯同步規則',
			'downloads.removeSyncRule' => '刪除同步規則',
			'downloads.removeSyncRuleConfirm' => ({required Object title}) => '停止同步「${title}」？已下載的單集將會保留。',
			'downloads.removeListSyncRuleConfirm' => ({required Object title}) => '停止同步「${title}」？',
			'downloads.deleteSyncRuleDownloads' => '一併刪除相關的下載內容',
			'downloads.deleteSyncRuleDownloadsDescription' => '供其他同步規則或使用者設定檔使用的下載內容將予以保留。',
			'downloads.syncRuleCreated' => ({required Object count}) => '同步規則已建立 — 將保留 ${count} 個未觀看單集',
			'downloads.syncRuleUpdated' => '同步規則已更新',
			'downloads.syncRuleRemoved' => '同步規則已刪除',
			'downloads.syncRuleAndDownloadsRemoved' => '同步規則與相關的下載內容已刪除',
			'downloads.syncRuleCleanupBusy' => '同步規則正在更新中。請稍後再試。',
			'downloads.syncRuleCleanupUnavailable' => '無法安全地識別相關的下載內容。請重新連線伺服器後再試，或在不刪除下載內容的情況下移除規則。',
			'downloads.syncedNewEpisodes' => ({required Object title, required Object count}) => '已為 ${title} 同步 ${count} 個新單集',
			'downloads.activeSyncRules' => '同步規則',
			'downloads.noSyncRules' => '沒有同步規則',
			'downloads.manageSyncRule' => '管理同步',
			'downloads.editEpisodeCount' => '單集數量',
			'downloads.editSyncFilter' => '同步篩選器',
			'downloads.syncAllItems' => '同步所有項目',
			'downloads.syncUnwatchedItems' => '同步未觀看項目',
			'downloads.syncRuleServerContext' => ({required Object server, required Object status}) => '伺服器：${server} • ${status}',
			'downloads.syncRuleAvailable' => '可用',
			'downloads.syncRuleOffline' => '離線',
			'downloads.syncRuleSignInRequired' => '需要登入',
			'downloads.syncRuleAccessDenied' => '存取遭拒',
			'downloads.syncRuleNotAvailableForProfile' => '目前使用者設定檔無法使用',
			'downloads.syncRuleUnknownServer' => '未知伺服器',
			'downloads.syncRuleListCreated' => '同步規則已建立',
			'downloads.backgroundWarning.bannerBlocked' => '離開應用程式後，下載將會停止',
			'downloads.backgroundWarning.bannerDegraded' => '背景下載可能受限',
			'downloads.backgroundWarning.bannerAction' => '詳細資料',
			'downloads.backgroundWarning.sheetTitle' => '背景下載遭到封鎖',
			'downloads.backgroundWarning.sheetTitleDegraded' => '背景下載可能受限',
			'downloads.backgroundWarning.sheetIntro' => 'Android 正在阻止 Luroka 在背景穩定下載。',
			'downloads.backgroundWarning.sheetIntroDegraded' => '你的裝置限制了 Luroka 可在背景下載的時機。',
			'downloads.backgroundWarning.reasonBackgroundRestricted' => 'Luroka 的背景使用受限。請將其電池用量或背景使用設定為「無限制」。',
			'downloads.backgroundWarning.reasonStandbyRestricted' => 'Android 已將 Luroka 設為受限待命狀態。請將電池用量設為「無限制」。',
			'downloads.backgroundWarning.reasonDownloadChannelBlocked' => '下載通知已關閉，因此可能無法查看進度或使用控制項。',
			'downloads.backgroundWarning.reasonNotificationsDisabled' => '通知已關閉。在 Android 13 或更新版本中，長時間背景下載需要啟用通知。',
			'downloads.backgroundWarning.reasonDataSaver' => '已開啟數據節省模式，因此系統會封鎖使用行動數據的背景下載。透過 Wi-Fi 下載應仍可正常執行。',
			'downloads.backgroundWarning.reasonOemUnknown' => 'Luroka 在背景執行時，下載屢次停止。請檢查 Luroka 的電池用量或背景使用設定。',
			'downloads.backgroundWarning.openSettings' => '開啟設定',
			'downloads.backgroundWarning.stillNotWorking' => '裝置專屬說明',
			'downloads.backgroundWarning.stillNotWorkingDescription' => '查看適用於你裝置的步驟；若問題持續發生，也可從設定 › 查看日誌傳送日誌。',
			'downloads.backgroundWarning.dialogTitle' => '下載可能無法完成',
			'downloads.backgroundWarning.dialogDownloadAnyway' => '仍要下載',
			'downloads.backgroundWarning.dialogFixFirst' => '先修正設定',
			'downloads.backgroundWarning.statusTile' => '背景下載',
			'downloads.backgroundWarning.statusOk' => '可在背景執行',
			'downloads.backgroundWarning.statusBlocked' => '遭系統設定封鎖',
			'downloads.backgroundWarning.statusDegraded' => '受系統設定限制',
			'downloads.backgroundWarning.statusUnknown' => '尚未檢查',
			'downloads.backgroundWarning.settingsUnavailable' => '無法在這部裝置上開啟系統設定',
			'downloads.backgroundWarning.linkUnavailable' => '無法在這部裝置上開啟 dontkillmyapp.com',
			'downloads.options' => '下載選項',
			'downloads.groupings.library' => '媒體庫',
			'downloads.groupings.collections' => '收藏',
			'downloads.unknownLibrary' => '未知媒體庫',
			'downloads.unknownShow' => '未知節目',
			'downloads.unknownSeason' => '未知季度',
			'downloads.unknownAlbum' => '未知專輯',
			'downloads.completedOfTotal' => ({required Object completed, required Object total}) => '已完成 ${completed}/${total}',
			'downloads.errorFileNotFound' => '找不到檔案（404）',
			'downloads.errorDownloadNotAllowed' => '伺服器不允許下載（403）',
			'downloads.errorDownloadFailed' => '下載失敗',
			'downloads.errorDownloadFailedWithReason' => ({required Object reason}) => '下載失敗：${reason}',
			'downloads.errorHttpStatus' => ({required Object status}) => '下載失敗（HTTP ${status}）',
			'downloads.errorPostProcessing' => ({required Object reason}) => '後續處理失敗：${reason}',
			'downloads.reasonFileNotSaved' => '無法將檔案儲存到此裝置',
			_ => null,
		} ?? switch (path) {
			'downloads.reasonCannotResume' => '無法繼續未完成的下載',
			'downloads.reasonDeviceStorageFull' => '此裝置的儲存空間已滿',
			'downloads.notificationDownloading' => '正在下載…',
			'downloads.notificationComplete' => '下載完成',
			'downloads.notificationPaused' => '下載已暫停',
			'shaders.title' => '著色器',
			'shaders.noShaderDescription' => '無影片增強效果',
			'shaders.nvscalerDescription' => 'NVIDIA 圖像縮放技術，使影片邊緣更清晰',
			'shaders.artcnnVariantNeutral' => '中性',
			'shaders.artcnnVariantDenoise' => '降噪',
			'shaders.artcnnVariantDenoiseSharpen' => '降噪 + 銳化',
			'shaders.qualityFast' => '快速',
			'shaders.qualityHQ' => '高品質',
			'shaders.mode' => '模式',
			'shaders.importShader' => '匯入著色器',
			'shaders.customShaderDescription' => '自訂 GLSL 著色器檔案',
			'shaders.shaderImported' => '著色器已匯入',
			'shaders.shaderImportFailed' => '匯入著色器失敗',
			'shaders.deleteShader' => '刪除著色器',
			'shaders.deleteShaderConfirm' => ({required Object name}) => '刪除「${name}」？',
			'companionRemote.title' => '隨身遙控器',
			'companionRemote.connectedTo' => ({required Object name}) => '已連線至 ${name}',
			'companionRemote.unknownDevice' => '未知裝置',
			'companionRemote.session.startingServer' => '正在啟動遠端伺服器…',
			'companionRemote.session.hostAddress' => '主機位址',
			'companionRemote.session.connected' => '已連線',
			'companionRemote.session.serverRunning' => '遠端伺服器已啟動',
			'companionRemote.session.serverStopped' => '遠端伺服器已停止',
			'companionRemote.session.serverRunningDescription' => '區域網路中的行動裝置可以連線至此應用程式',
			'companionRemote.session.serverStoppedDescription' => '啟動伺服器以允許行動裝置連線',
			'companionRemote.session.usePhoneToControl' => '使用行動裝置控制此應用程式',
			'companionRemote.session.startServer' => '啟動伺服器',
			'companionRemote.session.stopServer' => '停止伺服器',
			'companionRemote.session.minimize' => '最小化',
			'companionRemote.session.manualAddressHint' => '手動連線位址：',
			'companionRemote.pairing.discoveryDescription' => '使用相同 Plex 帳戶的 Luroka 裝置會顯示在此處',
			'companionRemote.pairing.hostAddressHint' => '192.168.1.100:48632',
			'companionRemote.pairing.connecting' => '正在連線…',
			'companionRemote.pairing.searchingForDevices' => '正在搜尋裝置…',
			'companionRemote.pairing.noDevicesFound' => '在區域網路上找不到裝置',
			'companionRemote.pairing.noDevicesHint' => '請在電腦上開啟 Luroka，並確認兩台裝置使用相同的 Wi-Fi 網路',
			'companionRemote.pairing.availableDevices' => '可用裝置',
			'companionRemote.pairing.manualConnection' => '手動連線',
			'companionRemote.pairing.cryptoInitFailed' => '無法啟動安全連線。請先登入 Plex。',
			'companionRemote.pairing.validationHostRequired' => '請輸入主機位址',
			'companionRemote.pairing.validationHostFormat' => '格式必須為 IP 位址:連接埠（例如 192.168.1.100:48632）',
			'companionRemote.pairing.connectionTimedOut' => '連線逾時。請確認兩台裝置都使用相同網路。',
			'companionRemote.pairing.sessionNotFound' => '找不到裝置。請確認主機上已啟動 Luroka。',
			'companionRemote.pairing.authFailed' => '驗證失敗。兩台裝置需要登入相同的 Plex 帳戶。',
			'companionRemote.pairing.failedToConnect' => ({required Object error}) => '連線失敗：${error}',
			'companionRemote.remote.disconnectConfirm' => '是否要中斷遠端連線工作階段？',
			'companionRemote.remote.reconnecting' => '重新連線中…',
			'companionRemote.remote.attemptOf' => ({required Object current}) => '第 ${current} 次嘗試，共 5 次',
			'companionRemote.remote.retryNow' => '立即重試',
			'companionRemote.remote.tabRemote' => '遙控',
			'companionRemote.remote.tabPlay' => '播放',
			'companionRemote.remote.tabMore' => '更多',
			'companionRemote.remote.menu' => '選單',
			'companionRemote.remote.tabNavigation' => '分頁導覽',
			'companionRemote.remote.tabDiscover' => '發現',
			'companionRemote.remote.tabLibraries' => '媒體庫',
			'companionRemote.remote.tabSearch' => '搜尋',
			'companionRemote.remote.tabDownloads' => '下載',
			'companionRemote.remote.tabSettings' => '設定',
			'companionRemote.remote.previous' => '上一個',
			'companionRemote.remote.playPause' => '播放/暫停',
			'companionRemote.remote.next' => '下一個',
			'companionRemote.remote.seekBack' => '後退',
			'companionRemote.remote.stop' => '停止',
			'companionRemote.remote.seekForward' => '前進',
			'companionRemote.remote.volume' => '音量',
			'companionRemote.remote.volumeDown' => '調小',
			'companionRemote.remote.volumeUp' => '調大',
			'companionRemote.remote.fullscreen' => '全螢幕',
			'companionRemote.remote.subtitles' => '字幕',
			'companionRemote.remote.audio' => '音訊',
			'companionRemote.remote.searchHint' => '在電腦版上搜尋…',
			'companionRemote.errors.noNetworkInterface' => '找不到網路介面',
			'companionRemote.errors.authenticationFailed' => '身分驗證失敗',
			'companionRemote.errors.serverStartFailed' => ({required Object error}) => '無法啟動遠端伺服器：${error}',
			'companionRemote.errors.commandFailed' => ({required Object error}) => '無法傳送遠端指令：${error}',
			'companionRemote.errors.joinTimedOut' => '加入工作階段逾時',
			'companionRemote.errors.failedToConnectAnyAddress' => '無法連線至任何位址',
			'companionRemote.errors.connectionLostAfterAttempts' => ({required Object attempts}) => '嘗試 ${attempts} 次後連線中斷',
			'companionRemote.errors.connectionLost' => '連線已中斷',
			'companionRemote.closedBeforeAuth' => '連線在驗證前已關閉',
			'videoSettings.playbackSpeed' => '播放速度',
			'videoSettings.normalSpeed' => '正常速度',
			'videoSettings.sleepTimerActive' => ({required Object duration}) => '執行中（${duration}）',
			'videoSettings.zoom' => '縮放',
			'videoSettings.sleepTimer' => '睡眠計時器',
			'videoSettings.audioSync' => '音訊同步調整',
			'videoSettings.resyncPlayback' => '重新同步播放',
			'videoSettings.resyncPlaybackDescription' => '在目前位置重新整理音訊和視訊',
			'videoSettings.resyncPlaybackDone' => '已要求重新同步',
			'videoSettings.resyncPlaybackFailed' => '無法重新同步播放',
			'videoSettings.subtitleSync' => '字幕同步調整',
			'videoSettings.hdr' => 'HDR',
			'videoSettings.hdrUnsupported' => '此處無法使用 HDR——這個桌面合成器或視訊輸出無法傳遞 HDR。',
			'videoSettings.hdrToneMapping' => 'HDR 色調映射',
			'videoSettings.hdrToneMappingCompositor' => '合成器',
			'videoSettings.hdrToneMappingCompositorDescription' => '直接傳遞來源的 HDR 中繼資料，並交由桌面合成器進行色調映射。',
			'videoSettings.hdrToneMappingPlayer' => '播放器',
			'videoSettings.hdrToneMappingPlayerDescription' => '在播放器中依顯示器的峰值亮度進行映射，再將結果告知合成器。',
			'videoSettings.hdrToneMappingFailed' => '無法變更 HDR 色調映射，先前的模式仍在使用中。',
			'videoSettings.audioOutput' => '音訊輸出',
			'videoSettings.performanceOverlay' => '效能監控',
			'videoSettings.audioOutputDolbyAtmos' => 'Dolby Atmos',
			'videoSettings.audioOutputDolbyAudio' => 'Dolby Audio',
			'videoSettings.audioOutputSurround' => '環繞聲',
			'videoSettings.audioOutputSpatial' => '空間音訊',
			'videoSettings.audioOutputStereo' => '立體聲',
			'videoSettings.audioNormalization' => '音量標準化',
			'videoSettings.audioNormalizationDisablesPassthrough' => '將音訊解碼為 PCM；開啟時直通關閉',
			'performanceOverlay.color' => '色彩',
			'performanceOverlay.performance' => '效能',
			'performanceOverlay.buffer' => '緩衝',
			'performanceOverlay.app' => '應用程式',
			'performanceOverlay.decoder' => '解碼器',
			'performanceOverlay.rawDecoder' => '原始解碼器',
			'performanceOverlay.tunneling' => '通道模式',
			'performanceOverlay.passthrough' => '直通',
			'performanceOverlay.aspect' => '寬高比',
			'performanceOverlay.rotation' => '旋轉角度',
			'performanceOverlay.dvSource' => 'DV 來源',
			'performanceOverlay.dvPath' => 'DV 路徑',
			'performanceOverlay.dvRouteDecoder' => 'Dolby Vision解碼器',
			'performanceOverlay.dvRouteDecoderP81' => 'Dolby Vision解碼器（P7→8.1）',
			'performanceOverlay.dvRouteBaseLayer' => '基層',
			'performanceOverlay.dvRouteBaseLayerHdr10' => 'HDR10基礎層',
			'performanceOverlay.dvRouteBaseLayerHlg' => 'HLG基層',
			'performanceOverlay.dvRouteBaseLayerSdr' => 'SDR基礎層',
			'performanceOverlay.dvRouteReshaped' => 'RPU 重塑 (gpu-next)',
			'performanceOverlay.p7Conversion' => 'P7 轉換',
			'performanceOverlay.sampleRate' => '取樣率',
			'performanceOverlay.pixelFormat' => '像素格式',
			'performanceOverlay.hwFormat' => '硬體格式',
			'performanceOverlay.matrix' => '矩陣',
			'performanceOverlay.primaries' => '基色',
			'performanceOverlay.transfer' => '傳輸特性',
			'performanceOverlay.renderFps' => '渲染 FPS',
			'performanceOverlay.displayFps' => '螢幕 FPS',
			'performanceOverlay.avSync' => '影音同步（A/V Sync）',
			'performanceOverlay.dropped' => '丟格數（Dropped）',
			'performanceOverlay.dvRpus' => 'DV RPU 數',
			'performanceOverlay.dvRpuAverage' => 'DV RPU 平均',
			'performanceOverlay.dvSampleAverage' => 'DV 取樣平均',
			'performanceOverlay.maxLuma' => '最大亮度',
			'performanceOverlay.minLuma' => '最小亮度',
			'performanceOverlay.maxCll' => 'MaxCLL',
			'performanceOverlay.maxFall' => 'MaxFALL',
			'performanceOverlay.cacheUsed' => '已用快取',
			'performanceOverlay.cacheLimit' => '快取上限',
			'performanceOverlay.speed' => '速度',
			'performanceOverlay.player' => '播放器',
			'performanceOverlay.memory' => '記憶體',
			'performanceOverlay.uiFps' => 'UI FPS',
			'performanceOverlay.fps' => 'FPS',
			'performanceOverlay.decoderAndroidHw' => 'Android 硬體',
			'performanceOverlay.decoderNvidiaHw' => 'NVIDIA 硬體',
			'performanceOverlay.decoderQualcommHw' => 'Qualcomm 硬體',
			'performanceOverlay.decoderMediatekHw' => 'MediaTek 硬體',
			'performanceOverlay.decoderExynosHw' => 'Exynos 硬體',
			'performanceOverlay.decoderSoftware' => '軟體',
			'performanceOverlay.decoderHardware' => '硬體',
			'performanceOverlay.tunnelingActive' => '已啟用',
			'performanceOverlay.dvRpuFailed' => ({required Object converted, required Object failures}) => '${converted}（${failures} 個失敗）',
			'externalPlayer.title' => '外部播放器',
			'externalPlayer.useExternalPlayer' => '使用外部播放器',
			'externalPlayer.useExternalPlayerDescription' => '在其他應用程式中開啟影片',
			'externalPlayer.selectPlayer' => '選擇播放器',
			'externalPlayer.customPlayers' => '自訂播放器',
			'externalPlayer.systemDefault' => '系統預設',
			'externalPlayer.addCustomPlayer' => '新增自訂播放器',
			'externalPlayer.playerName' => '播放器名稱',
			'externalPlayer.playerNameHint' => '我的播放器',
			'externalPlayer.playerCommand' => '執行命令',
			'externalPlayer.playerPackage' => '套件名稱',
			'externalPlayer.playerUrlScheme' => 'URL 協定架構（Scheme）',
			'externalPlayer.off' => '關閉',
			'externalPlayer.launchFailed' => '無法啟動外部播放器',
			'externalPlayer.appNotInstalled' => ({required Object name}) => '${name} 未安裝',
			'externalPlayer.playInExternalPlayer' => '在外部播放器播放',
			'metadataEdit.editMetadata' => '編輯…',
			'metadataEdit.screenTitle' => '編輯中繼資料',
			'metadataEdit.basicInfo' => '基本資訊',
			'metadataEdit.artwork' => '海報與背景',
			'metadataEdit.advancedSettings' => '進階設定',
			'metadataEdit.title' => '標題',
			'metadataEdit.sortTitle' => '排序標題',
			'metadataEdit.originalTitle' => '原始標題',
			'metadataEdit.releaseDate' => '上映日期',
			'metadataEdit.contentRating' => '內容分級',
			'metadataEdit.studio' => '製片商',
			'metadataEdit.tagline' => '宣傳標語',
			'metadataEdit.summary' => '大綱簡介',
			'metadataEdit.poster' => '海報',
			'metadataEdit.background' => '背景圖',
			'metadataEdit.logo' => '標誌（Logo）',
			'metadataEdit.squareArt' => '方形圖片',
			'metadataEdit.selectPoster' => '選擇海報',
			'metadataEdit.selectBackground' => '選擇背景圖',
			'metadataEdit.selectLogo' => '選擇標誌',
			'metadataEdit.selectSquareArt' => '選擇方形圖片',
			'metadataEdit.fromUrl' => '自訂網址',
			'metadataEdit.uploadFile' => '上傳檔案',
			'metadataEdit.enterImageUrl' => '輸入圖片 URL',
			'metadataEdit.imageUrl' => '圖片 URL',
			'metadataEdit.metadataUpdated' => '中繼資料已更新',
			'metadataEdit.metadataUpdateFailed' => '中繼資料更新失敗',
			'metadataEdit.artworkUpdated' => '封面圖片已更新',
			'metadataEdit.artworkUpdateFailed' => '封面圖片更新失敗',
			'metadataEdit.noArtworkAvailable' => '沒有可用的封面圖片',
			'metadataEdit.artworkOption' => ({required Object index}) => '封面圖片選項 ${index}',
			'metadataEdit.selectedArtworkOption' => ({required Object index}) => '封面圖片選項 ${index}，已選擇',
			'metadataEdit.notSet' => '未設定',
			'metadataEdit.libraryDefault' => '媒體庫預設',
			'metadataEdit.accountDefault' => '帳戶預設',
			'metadataEdit.seriesDefault' => '影集預設',
			'metadataEdit.episodeSorting' => '單集排序方式',
			'metadataEdit.oldestFirst' => '由舊到新',
			'metadataEdit.newestFirst' => '由新到舊',
			'metadataEdit.keep' => '保留集數',
			'metadataEdit.allEpisodes' => '所有單集',
			'metadataEdit.latestEpisodes' => ({required Object count}) => '最新 ${count} 集',
			'metadataEdit.latestEpisode' => '最新一集',
			'metadataEdit.episodesAddedPastDays' => ({required Object count}) => '過去 ${count} 天內新增的單集',
			'metadataEdit.deleteAfterPlaying' => '播放後刪除單集',
			'metadataEdit.never' => '從不',
			'metadataEdit.afterADay' => '一天後',
			'metadataEdit.afterAWeek' => '一週後',
			'metadataEdit.afterAMonth' => '一個月後',
			'metadataEdit.onNextRefresh' => '下次重新整理時',
			'metadataEdit.seasons' => '季',
			'metadataEdit.show' => '顯示',
			'metadataEdit.hide' => '隱藏',
			'metadataEdit.episodeOrdering' => '單集排序資料源',
			'metadataEdit.tmdbAiring' => 'The Movie Database（播出順序）',
			'metadataEdit.tvdbAiring' => 'TheTVDB（播出順序）',
			'metadataEdit.tvdbAbsolute' => 'TheTVDB（絕對集數順序）',
			'metadataEdit.metadataLanguage' => '中繼資料語言',
			'metadataEdit.useOriginalTitle' => '使用原始標題',
			'metadataEdit.preferredAudioLanguage' => '偏好音訊語言',
			'metadataEdit.preferredSubtitleLanguage' => '偏好字幕語言',
			'metadataEdit.subtitleMode' => '自動選擇字幕模式',
			'metadataEdit.manuallySelected' => '手動選擇',
			'metadataEdit.shownWithForeignAudio' => '外語配音時顯示',
			'metadataEdit.alwaysEnabled' => '一律啟用',
			'metadataEdit.tags' => '標籤',
			'metadataEdit.addTag' => '新增標籤',
			'metadataEdit.genre' => '類型',
			'metadataEdit.director' => '導演',
			'metadataEdit.writer' => '編劇',
			'metadataEdit.producer' => '製片',
			'metadataEdit.country' => '國家/地區',
			'metadataEdit.collection' => '收藏集',
			'metadataEdit.label' => '標記',
			'metadataEdit.quickTag' => '快速標籤…',
			'matchScreen.match' => '配對…',
			'matchScreen.fixMatch' => '修正配對…',
			'matchScreen.unmatch' => '取消配對',
			'matchScreen.unmatchConfirm' => '清除此配對資訊？在重新配對前，Plex 會將其視為未配對媒體。',
			'matchScreen.unmatchSuccess' => '已取消配對',
			'matchScreen.unmatchFailed' => '無法取消配對',
			'matchScreen.matchApplied' => '配對已套用',
			'matchScreen.matchFailed' => '套用配對失敗',
			'matchScreen.titleHint' => '標題',
			'matchScreen.yearHint' => '年份',
			'matchScreen.search' => '搜尋',
			'matchScreen.noMatchesFound' => '找不到符合的配對',
			'serverTasks.title' => '伺服器工作',
			'serverTasks.failedToLoad' => '載入工作失敗',
			'serverTasks.noTasks' => '目前沒有執行中的工作',
			'trakt.title' => 'Trakt',
			'trakt.connected' => '已連線',
			'trakt.connectedAs' => ({required Object username}) => '已以 @${username} 身分連線',
			'trakt.disconnectConfirm' => '中斷與 Trakt 帳戶的連結？',
			'trakt.disconnectConfirmBody' => 'Luroka 將停止向 Trakt 傳送事件。您可以隨時重新連線。',
			'trakt.scrobble' => '即時同步記錄（Scrobble）',
			'trakt.scrobbleDescription' => '在播放時向 Trakt 傳送播放、暫停和停止等狀態。',
			'trakt.watchedSync' => '同步已觀看狀態',
			'trakt.watchedSyncDescription' => '在 Luroka 中將項目標記為已觀看時，也會在 Trakt 上標記為已觀看。',
			'mdblistShelves.pasteFromPhone' => '從手機貼上',
			'mdblistShelves.pasteOnPhone' => '在手機的遙控器畫面貼上 MDBList 連結。',
			'mdblistShelves.connectFromPhone' => '在手機上開啟遙控器並選取這台電視。請連上同一個 Wi-Fi 網路。',
			'mdblistShelves.scanFromPhone' => '在手機上開啟遙控器並掃描此 QR 碼。請連上同一個 Wi-Fi 網路。',
			'mdblistShelves.scanTvCode' => '掃描電視 QR 碼',
			'mdblistShelves.invalidTvCode' => '這不是遙控器的 QR 碼。請掃描電視上顯示的 QR 碼。',
			'mdblistShelves.cameraUnavailable' => '無法使用相機。請在手機設定中允許取用相機。',
			'mdblistShelves.title' => 'MDBList 內容列',
			'mdblistShelves.addLink' => '新增 MDBList 連結',
			'mdblistShelves.invalidLink' => '請輸入來自 mdblist.com 的清單連結。',
			'mdblistShelves.loadFailed' => '無法從 MDBList 載入清單。',
			'mdblistShelves.imdb' => '使用 IMDb 清單',
			'mdblistShelves.imdbHelp' => '若要將 IMDb 觀看片單保持為私人，請匯出 CSV，再到 MDBList 的偏好設定 → 第三方匯入中匯入。若要定期更新，請在我的清單 → 外部清單中新增公開的 IMDb 清單，然後返回並重新整理此頁。',
			'mdblistShelves.importCsv' => 'CSV 匯入指南',
			'mdblistShelves.external' => '外部清單',
			'seerr.yourRequest' => '你的請求',
			'seerr.statusApproved' => '已核准',
			'seerr.editSeasons' => '編輯季數',
			'seerr.cancelRequest' => '取消請求',
			'seerr.cancelRequestConfirm' => '要在 Seerr 中取消此請求嗎？',
			'seerr.retryRequest' => '重試請求',
			'seerr.openInSeerr' => '在 Seerr 中開啟',
			'seerr.copySeerrLink' => '複製連結',
			'seerr.checkLibrariesAgain' => '重新檢查我的媒體庫',
			'seerr.cantReachSeerr' => '無法連線到 Seerr',
			'seerr.requestDeclined' => '已拒絕',
			'seerr.requestFailedStatus' => '請求失敗',
			'seerr.requestChanged' => '此請求已在 Seerr 中變更。請查看最新狀態後再試。',
			'seerr.requestChangeFailed' => '無法更新請求',
			'seerr.myRequests' => '我的請求',
			'seerr.readyToWatch' => '可以觀看',
			'seerr.newReadyRequests' => ({required Object count}) => '${count} 個新項目',
			'seerr.clearReady' => '清空可觀看清單',
			'seerr.showCleared' => '顯示已移除的項目',
			'seerr.restoreCleared' => '還原已移除的項目',
			'seerr.showArchived' => '顯示已封存的請求',
			'seerr.archiveRequest' => '封存',
			'seerr.archiveCompleted' => '封存已處理的請求',
			'seerr.archiveCompletedConfirm' => '要封存已可觀看、已拒絕或失敗的請求嗎？你隨時都可以還原。',
			'seerr.restoreRequest' => '還原',
			'seerr.awaitingApproval' => '等待核准',
			'seerr.needsAttention' => '需要處理',
			'seerr.searchAndRequest' => '在 Seerr 搜尋並請求',
			'seerr.availableInSeerr' => 'Seerr 顯示可用',
			'seerr.notInYourLibraries' => 'Seerr 顯示可用，但在你的媒體庫中找不到。Seerr 的狀態可能已過時。',
			'seerr.requestHistoryFailed' => '無法載入你的請求',
			'seerr.noMyRequests' => '沒有可顯示的請求',
			'seerr.readyNotifications' => '可觀看通知',
			'seerr.readyNotificationsDenied' => '請在手機設定中允許 Luroka 傳送通知。',
			'seerr.watchNow' => '立即觀看',
			'seerr.requestIsReady' => ({required Object title}) => '你請求的影片已可觀看：${title}',
			'seerr.title' => 'Seerr',
			'seerr.connectTitle' => '連線至 Seerr',
			'seerr.serverUrl' => '伺服器 URL',
			'seerr.serverUrlHelper' => '您的 Seerr 執行個體的連線位址',
			'seerr.checkServer' => '繼續',
			'seerr.signInWithJellyfin' => '使用 Jellyfin 登入',
			'seerr.signInWithEmby' => '使用 Emby 登入',
			'seerr.signInWithLocal' => '使用本地帳戶',
			'seerr.email' => '電子郵件',
			'seerr.noSignInMethods' => '此 Seerr 執行個體未提供 Luroka 支援的登入方式。',
			'seerr.instance' => '執行個體',
			'seerr.disconnectConfirm' => '中斷與 Seerr 的連線？',
			'seerr.disconnectConfirmBody' => 'Luroka 將忘記此 Seerr 連線資訊。您可以隨時重新連線。',
			'seerr.request' => '請求',
			'seerr.request4k' => '請求 4K 版本',
			'seerr.seasons' => '季',
			'seerr.allSeasons' => '所有季數',
			'seerr.chooseEpisodes' => '選擇集數',
			'seerr.nextEpisode' => '下一集未收錄的劇集',
			'seerr.nextFiveEpisodes' => '接下來 5 集未收錄的劇集',
			'seerr.episodeSelectionCount' => ({required Object episodes}) => '已選：${episodes}',
			'seerr.episodeSelectionEstimate' => ({required Object episodes}) => '已選：約 ${episodes}',
			'seerr.largeEpisodeRequest' => ({required Object limit}) => '這項請求包含超過 ${limit} 集。你可以繼續，也可以少選幾集。',
			'seerr.episodesSelected' => ({required Object episodes}) => '已選集數：${episodes}',
			'seerr.requestEpisodes' => '請求劇集',
			'seerr.episodeListFailed' => '無法載入本季的集數清單。',
			'seerr.episodeRequestsUnavailable' => '這台伺服器不允許請求單集。',
			'seerr.episodeTitleNotMatched' => '這部劇沒有 TMDB ID。請試著在 Seerr 中搜尋。',
			'seerr.seasonEpisode' => ({required Object season, required Object episode}) => '第 ${season} 季第 ${episode} 集',
			'seerr.advancedOptions' => '進階設定',
			'seerr.destinationServer' => '目標伺服器',
			'seerr.qualityProfile' => '畫質設定檔（Quality Profile）',
			'seerr.rootFolder' => '根目錄資料夾',
			'seerr.languageProfile' => '語言設定檔（Language Profile）',
			'seerr.tags' => '標籤',
			'seerr.noTags' => '沒有標籤',
			'seerr.defaultOption' => ({required Object name}) => '${name}（預設）',
			'seerr.animeNote' => '此影集為動畫。',
			'seerr.requestSubmitted' => '請求已送出',
			'seerr.requestFailed' => ({required Object error}) => '請求失敗：${error}',
			'seerr.requestsLoadFailed' => '無法載入請求選項',
			'seerr.nothingToRequest' => '所有內容皆已可用或已提出請求。',
			'seerr.statusAvailable' => '可用',
			'seerr.statusPartiallyAvailable' => '部分可用',
			'seerr.notifyMe' => '可用時通知我',
			'seerr.notificationsOn' => '已開啟通知',
			'seerr.alreadyRequested' => '已有人提出請求',
			'seerr.monitoring' => '正在追蹤此影片。加入您的媒體庫後，Luroka 會在應用程式內通知您。',
			'seerr.watchingAvailability' => '等待加入媒體庫',
			'seerr.stopWatching' => '關閉通知',
			'seerr.requestMissing' => '請求缺少的季度',
			'seerr.requestAgain' => '重新請求',
			'seerr.watchFailed' => '無法更新通知設定。',
			'seerr.statusRequested' => '已請求',
			'seerr.statusProcessing' => '處理中',
			'seerr.statusBlocklisted' => '已加入封鎖清單',
			'seerr.couldNotReach' => ({required Object url, required Object error}) => '無法連線至 ${url}：${error}',
			'seerr.noInstanceAtUrl' => ({required Object url, required Object status}) => '在 ${url} 找不到 Seerr 執行個體（HTTP ${status}）',
			'seerr.behindAuthProxy' => '回應來自需要驗證的反向代理（SSO 或 HTTP 驗證），而非 Seerr。Luroka 無法透過它登入：請讓 Seerr 的 /api/v1 路徑為此應用程式繞過代理，或使用可直接連線至 Seerr 的位址。',
			'seerr.invalidUrl' => '請輸入伺服器位址，例如 https://seerr.example.com',
			'seerr.quickConnectUnsupported' => '此 Seerr 執行個體不支援 Quick Connect。需要 Seerr 3.4 或更新版本。',
			'seerr.notInitialized' => '此 Seerr 執行個體尚未完成首次執行設定',
			'seerr.noPlexTokenForReauth' => '沒有可用於重新登入的 Plex 權杖',
			'seerr.noStoredCredentials' => '沒有可用於重新登入的已儲存認證資訊',
			'seerr.signInRejected' => '登入遭到拒絕',
			'seerr.noSessionCookie' => 'Seerr 未發出工作階段 Cookie',
			'seerr.freshCookieRejected' => 'Seerr 拒絕了新的工作階段 Cookie',
			'seerr.noUserInformation' => 'Seerr 未傳回使用者資訊',
			'seerr.sessionRejectedAfterReauth' => '重新登入後，工作階段遭到拒絕',
			'seerr.permissionDenied' => 'Seerr 拒絕了此操作：您的帳戶不再具備所需權限',
			'seerr.permissionRevoked' => '您不再具有請求此內容的權限',
			'services.title' => '外部服務',
			'services.hubSubtitle' => '同步觀看進度並請求新內容。',
			'services.discoverySection' => '探索與請求',
			'services.trackingSection' => '觀看追蹤與清單',
			'services.seerrDescription' => '從 Seerr 伺服器尋找電影與影集並提出請求。',
			'services.tmdbDescription' => '探索電影與影集、海報、評分和詳細資訊。',
			'services.traktDescription' => '追蹤電影與影集、同步觀看狀態並管理待看清單。',
			'services.malDescription' => '同步動漫清單與觀看進度。',
			'services.anilistDescription' => '追蹤動漫並與 AniList 同步觀看進度。',
			'services.simklDescription' => '使用 Simkl 追蹤電影、影集與動漫。',
			'services.mdblistDescription' => '連結 MDBList 清單與電影評分。',
			'services.connectionIntro' => ({required Object service}) => '將 ${service} 連結至目前的 Luroka 個人檔案。您隨時可以在此管理連線及其選項。',
			'services.connectService' => ({required Object service}) => '連結 ${service}',
			'services.seerrConnectDescription' => '連結 Seerr 伺服器，即可在 Luroka 中探索並請求電影與影集。',
			'services.seerrServerStep' => '輸入您開啟 Seerr 時使用的網址。我們會檢查伺服器支援哪些登入方式。',
			'services.seerrSignInStep' => '選擇伺服器支援的登入方式。',
			'services.integrations' => '整合',
			'services.notConnected' => '未連線',
			'services.connectedAs' => ({required Object username}) => '已以 @${username} 身分連線',
			'services.scrobble' => '自動同步播放進度',
			'services.scrobbleDescription' => '觀賞完一集或一部電影後自動更新您的外部列表。',
			'services.disconnectConfirm' => ({required Object service}) => '中斷與 ${service} 的連線？',
			'services.disconnectConfirmBody' => ({required Object service}) => 'Luroka 將停止更新 ${service}。您可以隨時重新連線。',
			'services.connectFailed' => ({required Object service}) => '無法連線至 ${service}。請重試。',
			'services.names.mal' => 'MyAnimeList',
			'services.names.anilist' => 'AniList',
			'services.names.simkl' => 'Simkl',
			'services.names.seerr' => 'Seerr',
			'services.names.mdblist' => 'MDBList',
			'services.simklReconnect.title' => '重新連接 Simkl',
			'services.simklReconnect.subtitle' => 'Simkl 正在停用此連線使用的登入方法。重新連線會開啟 simkl.com 以批准 Luroka — Luroka 永遠不會看到您的密碼。您的觀看歷史記錄保留在 Simkl 上。',
			'services.deviceCode.title' => ({required Object service}) => '在 ${service} 啟用 Luroka',
			'services.deviceCode.instructions' => '掃描 QR 碼，或前往下方網址並輸入此代碼：',
			'services.deviceCode.openToActivate' => ({required Object service}) => '開啟 ${service} 進行啟用',
			'services.deviceCode.copyCode' => '複製啟用代碼',
			'services.deviceCode.waitingForAuthorization' => '等待授權中…',
			'services.deviceCode.codeCopied' => '代碼已複製',
			'services.oauthProxy.title' => ({required Object service}) => '登入 ${service}',
			'services.oauthProxy.body' => '掃描 QR 碼，或在任何裝置上開啟該網址。',
			'services.oauthProxy.openToSignIn' => ({required Object service}) => '開啟 ${service} 進行登入',
			'services.pendingAuth.copyUrl' => '複製登入 URL',
			'services.pendingAuth.urlCopied' => 'URL 已複製',
			'services.libraryFilter.title' => '媒體庫篩選',
			'services.libraryFilter.subtitleAllSyncing' => '同步所有媒體庫',
			'services.libraryFilter.subtitleNoneSyncing' => '不同步任何內容',
			'services.libraryFilter.subtitleBlocked' => ({required Object count}) => '已封鎖 ${count} 個',
			'services.libraryFilter.subtitleAllowed' => ({required Object count}) => '已允許 ${count} 個',
			'services.libraryFilter.mode' => '篩選模式',
			'services.libraryFilter.modeBlacklist' => '黑名單（排除）',
			'services.libraryFilter.modeWhitelist' => '白名單（僅限）',
			'services.libraryFilter.modeHintBlacklist' => '同步下方未勾選的所有媒體庫。',
			'services.libraryFilter.modeHintWhitelist' => '僅同步下方已勾選的媒體庫。',
			'services.libraryFilter.libraries' => '媒體庫',
			'services.libraryFilter.noLibraries' => '沒有可用的媒體庫',
			'offlineRecovery.title' => '您的伺服器離線',
			'offlineRecovery.description' => '您的下載仍然可用。當您的伺服器恢復時嘗試重新連接，或新增另一台伺服器。',
			'offlineRecovery.appleTvDescription' => 'Luroka 無法存取您的媒體伺服器。嘗試在可用時重新連接，或新增另一台伺服器以繼續觀看。',
			'offlineRecovery.kidsDescription' => '我們無法存取您的媒體伺服器。嘗試重新連接，或向家長尋求協助。',
			'offlineRecovery.retrying' => '正在連線…',
			'offlineRecovery.addServer' => '新增伺服器',
			'releaseUpdates.manualInstructions' => '從 GitHub 下載發布存檔，解壓縮 APK，並將其安裝在您的 Android 裝置上。',
			'releaseUpdates.tvInstructions' => '在手機或電腦上開啟此位址，或掃描二維碼下載版本。',
			'releaseUpdates.pressBackAgain' => '再次按返回退出播放',
			'profileIntegrations.title' => '打造專屬 Luroka',
			'profileIntegrations.description' => '連接您喜愛的服務，記錄觀看內容並請求新電影和影集。每個 Luroka 使用者設定檔都有自己的連線。',
			'profileIntegrations.step' => '可選集成',
			'profileIntegrations.examples' => 'Trakt · Simkl · AniList · MyAnimeList · Seerr',
			'profileIntegrations.connect' => '探索集成',
			'profileIntegrations.later' => '稍後設定',
			'profileIntegrations.manage' => '管理集成',
			'profileIntegrations.forProfile' => ({required Object name}) => '${name} 的連接',
			'profileSetupGuide.useDefaults' => '使用預設設定',
			'profileSetupGuide.tabletSpotlightStyle' => '平板焦點推薦樣式',
			'profileSetupGuide.spotlightClassic' => '經典',
			'profileSetupGuide.spotlightMarquee' => '影院招牌',
			'profileSetupGuide.spotlightTonight' => '今晚精選',
			'profileSetupGuide.phoneSpotlight' => '手機電影風格焦點推薦',
			'profileSetupGuide.phoneSpotlightCinematic' => '橫向圖片，標題疊加於上',
			'profileSetupGuide.phoneSpotlightClassic' => '經典海報卡片',
			'profileSetupGuide.title' => '個人檔案設定',
			'profileSetupGuide.description' => '為此裝置上的使用者設定檔選擇 Luroka 的外觀和使用方式。您可以稍後在設定中變更。',
			'profileSetupGuide.appearanceStep' => '外觀',
			'profileSetupGuide.homeStep' => '您的首頁',
			'profileSetupGuide.preview' => '預覽',
			'profileSetupGuide.previewTitle' => '您的首頁',
			'profileSetupGuide.previewPoster' => '海報',
			'profileSetupGuide.posterArtwork' => '僅顯示海報',
			'profileSetupGuide.posterWithDetails' => '顯示海報詳細信息',
			'profileSetupGuide.musicDescription' => '開啟電影或影集詳細資訊頁面時播放主題音樂（如有）。',
			'profileSetupGuide.moreThemes' => '更多主題',
			'profileSetupGuide.fewerThemes' => '收合主題',
			'profileSetupGuide.spotlightHeading' => '精選區域要顯示什麼內容？',
			'profileSetupGuide.progressHeading' => '繼續觀看與接下來觀看',
			'profileSetupGuide.skip' => '使用預設設定並開始觀看',
			'profileSetupGuide.finish' => '開始觀看',
			'profileSetupGuide.back' => '返回',
			'profileSetupGuide.kContinue' => '繼續',
			'profileSetupGuide.chooseLater' => '稍後選擇媒體庫',
			'profileSetupGuide.libraryScope' => '這只會變更此使用者設定檔在 Luroka 中顯示的內容，不會變更伺服器權限。',
			'profileSetupGuide.createdTitle' => '使用者設定檔已建立',
			'profileSetupGuide.createdDescription' => '新的使用者設定檔已準備就緒，使用者可在首次開啟時進行個人化設定。',
			'profileSetupGuide.switchProfile' => '切換至此使用者設定檔',
			'profileSetupGuide.stayHere' => '留在目前的使用者設定檔',
			'animeFavorites.filter' => '動漫',
			'animeFavorites.manage' => '管理動漫',
			'animeFavorites.description' => '自動偵測使用動漫庫名稱和可用的動漫標籤或 ID。選擇圖書館並糾正個人最愛。您的個人資料的選擇將保存在此裝置上。',
			'animeFavorites.libraries' => '動漫庫',
			'animeFavorites.libraryHint' => '名為 Anime 的庫會自動辨識。選擇一個庫以更改其分類。',
			_ => null,
		} ?? switch (path) {
			'animeFavorites.titles' => '最喜歡的標題',
			'animeFavorites.titleHint' => '選擇一個標題將其標記為動漫或更正自動匹配。',
			'animeFavorites.automatic' => '自動',
			'animeFavorites.include' => '動漫',
			'animeFavorites.exclude' => '不是動漫',
			'animeFavorites.automaticIncluded' => '自動·動漫',
			'animeFavorites.automaticExcluded' => '自動 · 非動漫',
			'animeFavorites.noLibraries' => '沒有可用的連線庫。',
			'animeFavorites.noTitles' => '沒有最喜歡的電影或節目。',
			'animeFavorites.empty' => '沒有找到最喜歡的動漫。檢查您的動漫庫或將標題標記為動漫。',
			'animeFavorites.saveFailed' => '無法儲存您的動漫設定。請再試一次。',
			'addServer.addMediaBrowserTitle' => ({required Object product}) => '新增 ${product} 伺服器',
			'addServer.serverUrls' => '伺服器 URL',
			'addServer.serverUrlsHelper' => '可輸入多個連線網址，以逗號區隔。',
			'addServer.findServer' => '尋找伺服器',
			'addServer.searchingLocalMediaBrowserServers' => ({required Object product}) => '正在尋找本機的 ${product} 伺服器…',
			'addServer.localMediaBrowserServers' => ({required Object product}) => '已儲存和附近的 ${product} 伺服器',
			'addServer.username' => '使用者名稱',
			'addServer.password' => '密碼',
			'addServer.signIn' => '登入',
			'addServer.change' => '變更',
			'addServer.required' => '必填',
			'addServer.couldNotReachServer' => ({required Object error}) => '無法連線至伺服器：${error}',
			'addServer.signInFailed' => ({required Object error}) => '登入失敗：${error}',
			'addServer.quickConnectFailed' => ({required Object error}) => '快速連線失敗：${error}',
			'addServer.addPlexTitle' => '使用 Plex 登入',
			'addServer.pinExpired' => 'PIN 碼在登入前已過期。請重試。',
			'addServer.failedToRegisterAccount' => ({required Object error}) => '註冊帳戶失敗：${error}',
			'addServer.enterMediaBrowserUrlError' => ({required Object product}) => '請輸入您的 ${product} 伺服器 URL',
			'addServer.addConnectionTitle' => '新增連線',
			'addServer.addConnectionTitleScoped' => ({required Object name}) => '新增連線至 ${name}',
			'addServer.signInWithPlexCard' => '使用 Plex 登入',
			'addServer.signInWithPlexCardSubtitle' => '授權此裝置。將會新增共享的伺服器連線。',
			'addServer.signInWithPlexCardSubtitleScoped' => '授權 Plex 帳戶。首頁 使用者會建立為個別的使用者設定檔。',
			'addServer.connectToMediaBrowserCard' => ({required Object product}) => '連線至 ${product}',
			'addServer.connectToMediaBrowserCardSubtitle' => '輸入您的伺服器 URL、使用者名稱與密碼。',
			'addServer.connectToMediaBrowserCardSubtitleScoped' => ({required Object product, required Object name}) => '登入您的 ${product} 伺服器。將綁定至 ${name}。',
			'addServer.borrowFromAnotherProfile' => '從另一個使用者設定檔共用',
			'addServer.borrowFromAnotherProfileSubtitle' => '重複使用另一個使用者設定檔的連線資訊。受 PIN 碼保護的使用者設定檔需輸入 PIN 碼。',
			'addServer.invalidCredentials' => '使用者名稱或密碼無效',
			'addServer.authResponseNotJson' => '驗證回應不是有效的 JSON',
			'addServer.authResponseIncomplete' => '伺服器傳回的登入回應不完整',
			'addServer.quickConnectRejected' => 'Quick Connect 遭到伺服器拒絕',
			'addServer.quickConnectNotJson' => 'Quick Connect 回應不是有效的 JSON',
			'addServer.quickConnectMissingFields' => 'Quick Connect 回應缺少代碼或密鑰',
			'addServer.quickConnectPollRejected' => 'Quick Connect 輪詢遭到伺服器拒絕',
			'addServer.serverTimedOut' => '伺服器未及時回應',
			'addServer.responseNotJson' => '伺服器回應不是有效的 JSON',
			'addServer.responseMissingIdentity' => ({required Object product}) => '回應缺少 ID 或伺服器名稱——這是 ${product} 伺服器嗎？',
			'addServer.probeFailed' => ({required Object error}) => '無法連線至伺服器：${error}',
			'addServer.enterAtLeastOneUrl' => ({required Object product}) => '請輸入至少一個 ${product} 伺服器 URL',
			'addServer.noReachableServer' => ({required Object product}) => '找不到可連線的 ${product} 伺服器',
			'addServer.urlsPointToDifferentServers' => ({required Object product}) => '這些 URL 指向不同的 ${product} 伺服器',
			'addServer.urlDoesNotMatchServer' => ({required Object product}) => '此 URL 與 ${product} 伺服器不符',
			'addServer.redirectUnsupported' => '伺服器重新導向至不支援的 URL',
			'addServer.redirectDifferentHost' => ({required Object product}) => '伺服器重新導向至不同的主機。請直接輸入最終的 ${product} URL。',
			'addServer.redirectInsecure' => '伺服器從 HTTPS 重新導向至不安全的 URL',
			'addServer.redirectUnsupportedEnterFinal' => ({required Object product}) => '伺服器重新導向至不支援的 URL。請直接輸入最終的 ${product} URL。',
			'episodeDetails.previous' => '上一集',
			'episodeDetails.next' => '下一集',
			'tvEdgeMenu.title' => '電視導覽',
			'tvEdgeMenu.top' => '頂端導覽列',
			'tvEdgeMenu.both' => '頂端導覽列與側邊選單',
			'tvEdgeMenu.hint' => '在一列的第一個項目按左鍵，即可開啟側邊選單。按右鍵或返回鍵即可返回。',
			'tvEdgeMenu.tryMenu' => '試用導覽',
			'tvEdgeMenu.allLibraries' => '所有媒體庫',
			'tvEdgeMenu.browse' => '瀏覽',
			'tvEdgeMenu.more' => '更多',
			'tvEdgeMenu.closeHint' => '按右鍵或返回鍵關閉',
			'showDetailLayout.title' => '影集詳情版面',
			'showDetailLayout.description' => '選擇在電視上顯示影集與集數的方式。',
			'showDetailLayout.compact' => '精簡集數清單',
			'showDetailLayout.cinematic' => '電影風格',
			'showDetailLayout.seasons' => '選擇季數',
			'showDetailLayout.episodes' => '集數',
			'showDetailLayout.details' => '詳情',
			'showDetailLayout.cast' => '演員',
			'showDetailLayout.related' => '類似作品',
			'iconStyles.title' => '圖示樣式',
			'iconStyles.description' => '選擇應用程式控制項的外觀。變更僅適用於此個人檔案。',
			'iconStyles.current' => 'Luroka Bold',
			'iconStyles.lucide' => 'Lucide',
			'iconStyles.lucideDescription' => '簡潔的線條圖示；無法使用的圖示將以 Material 圖示替代。',
			'iconStyles.outline' => 'Material Outline',
			'kidsUi.labelMoonlight' => '月光',
			'kidsUi.labelGalaxy' => '銀河',
			'kidsUi.labelRedCarpet' => '紅毯',
			'kidsUi.labelTreehouse' => '樹屋',
			'kidsUi.labelBeach' => '海灘',
			'kidsUi.labelCastle' => '城堡',
			'kidsUi.labelCamping' => '露營',
			'kidsUi.labelWinter' => '冬天',
			'kidsUi.labelUnderwater' => '水下',
			'kidsUi.labelTapYourFavourite' => '點選您最喜歡的',
			'kidsUi.labelDecideLater' => '稍後再決定',
			'kidsUi.labelGettingYourMovieReady' => '準備好你的電影…',
			'kidsUi.labelSkipIntro' => '跳過簡介',
			'kidsUi.labelWatchLater' => '稍後觀看',
			'kidsUi.labelSavedToWatchLater' => '已儲存以供稍後觀看',
			'kidsUi.labelRemovedFromWatchLater' => '稍後從觀看中刪除',
			'kidsUi.labelCarousel' => '輪播',
			'kidsUi.labelBeforeBed' => '睡前',
			'kidsUi.labelNewForYou' => '為您帶來新體驗',
			'kidsUi.labelLittleKids' => '小孩子',
			'kidsUi.labelWorlds' => '世界',
			'kidsUi.labelExploreWorlds' => '探索世界',
			'kidsUi.labelCharacters' => '人物',
			'kidsUi.labelDinosaurs' => '恐龍',
			'kidsUi.labelDinos' => '恐龍',
			'kidsUi.labelLibraryListUnavailableCheckYourServerConnection' => '圖書館清單不可用。檢查您的伺服器連線。',
			'kidsUi.labelServerLibraryListIncompleteCheckServerAvailability' => '伺服器庫列表不完整。檢查伺服器可用性。',
			'kidsUi.labelNoLibrariesReturnedByTheConnectedServers' => '連接的伺服器沒有回傳任何庫。',
			'kidsUi.labelTravel' => '旅行',
			'kidsUi.labelWatchAgain' => '再看一次',
			'kidsUi.labelChooseATitle' => '選擇一個標題',
			'kidsUi.labelAllTitles' => '所有標題',
			'kidsUi.labelQuickWatch' => '短片速看',
			'kidsUi.labelAddedToMyFavourites' => '加入我的收藏夾',
			'kidsUi.labelRemovedFromMyFavourites' => '從我的收藏夾中刪除',
			'kidsUi.labelPickAStory' => '選個故事',
			'kidsUi.labelNotTonight' => '今晚不行',
			'kidsUi.labelIdWatchIt' => '我會看的',
			'kidsUi.labelLoveIt' => '喜歡它！',
			'kidsUi.labelAnything' => '任何東西',
			'kidsUi.labelViewer' => '觀眾',
			'kidsUi.labelNewToUs' => '對我們來說是新的',
			'kidsUi.labelFavourites' => '收藏夾',
			'kidsUi.labelNoTakersThisTimeTryShufflingTheMovies' => '這次沒有人接盤。嘗試隨機播放電影。',
			'kidsUi.labelThisMovieIsNoLongerAvailableForEveryone' => '這部電影不再適合所有人。',
			'kidsUi.labelOff' => '關閉',
			'kidsUi.labelShuffle' => '隨機播放',
			'kidsUi.labelGuest' => '嘉賓',
			'kidsUi.labelAddSomeone' => '添加某人',
			'kidsUi.labelMum' => '媽媽',
			'kidsUi.labelDad' => '爸爸',
			'kidsUi.labelFriend' => '朋友',
			'kidsUi.labelEnterAName' => '輸入姓名',
			'kidsUi.labelChooseADifferentName' => '選擇不同的名稱。',
			'kidsUi.labelCancel' => '取消',
			'kidsUi.labelAdd' => '添加',
			'kidsUi.labelFamilyNight' => '家庭之夜',
			'kidsUi.labelJustMe' => '自己看',
			'kidsUi.labelWatchTogether' => '一起看',
			'kidsUi.labelPastNights' => '往期回顧',
			'kidsUi.labelEveryoneVotesGuestsFollowTheChildrensViewingLimits' => '每個人都投票。客人遵守兒童的觀看限制。',
			'kidsUi.labelContinue' => '繼續',
			'kidsUi.labelFunny' => '搞笑',
			'kidsUi.labelMagic' => '魔法',
			'kidsUi.labelAdventure' => '冒險',
			'kidsUi.labelAnimals' => '動物',
			'kidsUi.labelSleepy' => '睏了',
			'kidsUi.labelAnyLength' => '任意長度',
			'kidsUi.labelUpTo30Min' => '最長 30 分鐘',
			'kidsUi.labelUpTo1Hour' => '長達 1 小時',
			'kidsUi.labelFullMovie' => '完整電影',
			'kidsUi.labelSkipAndSurpriseUs' => '跳過並帶給我們驚喜',
			'kidsUi.labelFindMovies' => '尋找電影',
			'kidsUi.labelPickForUs' => '為我們挑選',
			'kidsUi.labelAllMatchingMoviesAreAlreadyHere' => '所有匹配的電影都已在這裡。',
			'kidsUi.labelChooseAnotherMovie' => '選擇另一部電影',
			'kidsUi.labelNoMatchesYetTryAnotherMoodOrLength' => '還沒有比賽。嘗試另一種心情或長度。',
			'kidsUi.labelStartVoting' => '開始投票',
			'kidsUi.labelPickForMe' => '為我挑選',
			'kidsUi.labelBrowseAll' => '瀏覽全部',
			'kidsUi.labelReplaceLast' => '替換最後一個',
			'kidsUi.labelAddMovie' => '加入電影',
			'kidsUi.labelChooseYourMovie' => '選擇您的電影',
			'kidsUi.label01Or2Points' => '0、1 或 2 分',
			'kidsUi.labelStillTiedARandomDrawPickedThisMovie' => '還是綁著的！隨機抽籤選擇了這部電影。',
			'kidsUi.labelStartMovie' => '開始電影',
			'kidsUi.labelHideResults' => '隱藏結果',
			'kidsUi.labelSeeResults' => '查看結果',
			'kidsUi.labelVoteAgain' => '再次投票',
			'kidsUi.labelMoviesYouStartHereWillAppearOnThis' => '您在此處開始播放的電影將出現在此書架上。',
			'kidsUi.labelCouldNotSaveYourCinema' => '無法保存您的戲院。',
			'kidsUi.labelDidYouEnjoyIt' => '你喜歡嗎？',
			'kidsUi.labelLovedIt' => '喜歡它',
			'kidsUi.labelItWasGood' => '很好',
			'kidsUi.labelNotForMe' => '不適合我',
			'kidsUi.labelCouldNotSaveYourRating' => '無法保存您的評分。',
			'kidsUi.labelMovieNight' => '電影之夜',
			'kidsUi.labelWhosWatching' => '誰在看？',
			'kidsUi.labelWhatsTheMood' => '心情如何？',
			'kidsUi.labelChooseAMoodAndALength' => '選擇心情和長度。',
			'kidsUi.labelTonightsNominees' => '今晚的提名者',
			'kidsUi.labelChooseAMovieOrBrowseAll' => '選擇一部電影或瀏覽全部。',
			'kidsUi.labelChooseAPosterToReplaceIt' => '選擇一張海報來替換它。',
			'kidsUi.labelYourVotesArePrivate' => '您的投票是私人的。',
			'kidsUi.labelReady' => '準備好了',
			'kidsUi.labelItsATie' => '這是平局！',
			'kidsUi.labelRateTheFinalistsAgainAnotherTieGoesTo' => '再次對決賽入圍者進行評分。另一場平手則進行隨機抽籤。',
			'kidsUi.labelFinalVote' => '最終投票',
			'kidsUi.labelStillTied' => '還是綁著的！',
			'kidsUi.labelLetTheWheelDecide' => '讓車輪決定。',
			'kidsUi.labelTonightsMovie' => '今晚的電影',
			'kidsUi.labelTonightsWinner' => '今晚的獲勝者！',
			'kidsUi.labelChosenByDraw' => '透過抽籤選出',
			'kidsUi.labelChooseAMovieToRateIt' => '選擇一部電影並對其進行評分。',
			'kidsUi.labelYourCinema' => '你的電影院',
			'kidsUi.labelRememberedForYourNextMovieNight' => '記住你的下一個電影之夜。',
			'kidsUi.labelNoIntro' => '沒有介紹',
			'kidsUi.labelOriginal' => '原創',
			'kidsUi.labelLagoon' => '潟湖',
			'kidsUi.labelPeach' => '桃子',
			'kidsUi.labelLilac' => '丁香花',
			'kidsUi.labelSailor' => '水手',
			'kidsUi.labelExplorer' => '探險家',
			'kidsUi.labelBest' => '最佳',
			'kidsUi.labelMovies' => '電影',
			'kidsUi.labelLibraryUnavailable' => '圖書館不可用',
			'kidsUi.labelNoMorePermittedEpisodesAvailable' => '沒有更多允許的劇集',
			'kidsUi.labelWholeSeason' => '整個賽季',
			'kidsUi.labelSaveSelection' => '儲存選擇',
			'kidsUi.labelCouldNotLoadEpisodesTryAgain' => '無法載入劇集。再試一次。',
			'kidsUi.labelNoMoviesFitThisTripTryMoreTime' => '沒有適合這次旅行的電影。嘗試更多時間或空閒空間。',
			'kidsUi.labelSelected' => '已選擇',
			'kidsUi.labelDownloaded' => '已下載',
			'kidsUi.labelSmallest' => '最小',
			'kidsUi.labelPackForMyTrip' => '為我的旅行收拾行李',
			'kidsUi.labelPickYourTripLengthAndFilePreferencePack' => '選擇您的旅行長度和文件偏好。 Pack for my trip 將所選的內容替換為適合的電影。品質取決於可用版本。',
			'kidsUi.labelSearchTitles' => '搜尋標題',
			'kidsUi.labelJumpToLetter' => '跳到字母',
			'kidsUi.labelAll' => '全部',
			'kidsUi.labelShows' => '影集',
			'kidsUi.labelNoTitlesHereYet' => '這裡還沒有標題',
			'kidsUi.labelCouldNotCancelDownload' => '無法取消下載',
			'kidsUi.labelShow' => '影集',
			'kidsUi.labelContinueWatching' => '繼續觀看',
			'kidsUi.labelShortAdventures' => '短暫的冒險',
			'kidsUi.labelMiniMovies' => '迷你電影',
			'kidsUi.labelSomethingNew' => '新東西',
			'kidsUi.labelFindMoreShows' => '尋找更多節目',
			'kidsUi.labelResume' => '繼續',
			'kidsUi.labelPlay' => '播放',
			'kidsUi.labelStartWatching' => '開始觀看',
			'kidsUi.labelPreviousTitle' => '以前的標題',
			'kidsUi.labelNextTitle' => '下一個標題',
			'kidsUi.labelDetails' => '詳情',
			'kidsUi.labelRemoveFavourite' => '刪除收藏夾',
			'kidsUi.labelAddFavourite' => '新增收藏夾',
			'kidsUi.labelRemoveFromWatchLater' => '稍後從觀看中刪除',
			'kidsUi.labelAddToWatchLater' => '添加到稍後觀看',
			'kidsUi.labelPlayAgain' => '再玩一次',
			'kidsUi.labelMoreEpisodes' => '更多劇集',
			'kidsUi.labelJustOneEpisode' => '僅一集',
			'kidsUi.labelFinishAMovieOrEpisodeAndItWill' => '完成一部電影或劇集，它將出現在此處。',
			'kidsUi.labelYourFinishedStoriesArentAvailableRightNow' => '您完成的故事目前無法使用。',
			'kidsUi.labelChooseYourFirstStoryForThisCollection' => '為這個系列選擇您的第一個故事。',
			'kidsUi.labelNoStoriesFitThisTimeTryALonger' => '這次沒有適合的故事。嘗試更長的選擇。',
			'kidsUi.labelPickAnotherStory' => '選擇另一個故事',
			'kidsUi.labelAddTitles' => '新增標題',
			'kidsUi.labelKidsRadio' => '兒童廣播',
			'kidsUi.labelMyFavourites' => '我的最愛',
			'kidsUi.labelSomeStoriesAreUnavailable' => '有些故事無法查看',
			'kidsUi.labelSeeAll' => '看全部',
			'kidsUi.labelMyCollections' => '我的收藏',
			'kidsUi.labelEditCollections' => '編輯收藏集',
			'kidsUi.labelPrepareForTravelParentPin' => '旅遊準備 · 家長 PIN 碼',
			'kidsUi.labelWaitingForAnAvailableCopy' => '等待可用副本',
			'kidsUi.labelWaitingForTheHostToPickAMovie' => '等待主持人選電影',
			'kidsUi.labelThemeColour' => '主題色',
			'kidsUi.labelDefault' => '預設',
			'kidsUi.labelSaved' => '已儲存',
			'kidsUi.labelCouldNotPlayThisTrack' => '無法播放該曲目。',
			'kidsUi.labelNoApprovedTracksAvailableRightNow' => '目前沒有可用的批准曲目。',
			'kidsUi.labelSleepTimer' => '睡眠定時器',
			'kidsUi.labelMusicAndStoriesPickedByAParent' => '家長挑選的音樂和故事',
			'kidsUi.labelTravelMyDownloads' => '旅行 • 我的下載',
			'kidsUi.labelWaitingForAParent' => '等待家長',
			'kidsUi.labelAskAParent' => '詢問家長',
			'kidsUi.labelHomeStyle' => '家居風格',
			'kidsUi.labelAuto' => '汽車',
			'kidsUi.labelKids' => '兒童',
			'kidsUi.labelOlderKids' => '年齡較大的孩子',
			'kidsUi.labelMyCompanion' => '我的同伴',
			'kidsUi.labelReadFocusedTitlesAloud' => '大聲朗讀重點標題',
			'kidsUi.labelHomeAvatarAccessory' => '家庭頭像配件',
			'kidsUi.labelOutfit' => '服裝',
			'kidsUi.labelColour' => '顏色',
			'kidsUi.labelFamilyIntelligence' => '家庭情報',
			'kidsUi.labelCheckAgeRatingsReviewTitlesAndSetContent' => '檢查年齡分級、審查標題並設定內容限制',
			'kidsUi.labelSensitiveContent' => '敏感內容',
			'kidsUi.labelHidesMatchesInEnglishDescriptionsGenresAndAdvisories' => '隱藏英文描述、流派和建議中的匹配項。標籤遺失或不完整可能會錯過場景。',
			'kidsUi.labelTravelDownloadAllowance' => '旅遊下載津貼',
			'kidsUi.labelUsesReportedMediaSizesExistingDownloadsAreKept' => '使用報告的介質尺寸。現有的下載將會保留。',
			'kidsUi.labelNoLimit' => '無限制',
			'kidsUi.labelPlayTheNextEpisodeAutomatically' => '自動播放下一集',
			'kidsUi.labelAlwaysOffInTheLast30MinutesBefore' => '睡前最後 30 分鐘務必關機。',
			'kidsUi.labelOnlyStartMoviesThatFitBeforeBedtime' => '只播放適合睡前的電影',
			'kidsUi.labelUsesTheFullRuntimeMoviesWithoutARuntime' => '使用完整的運行時。沒有運行時間的電影需要關閉此功能。',
			'kidsUi.labelSaturdayAndSunday' => '週六和週日',
			'kidsUi.labelUseDailyLimit' => '使用每日限額',
			'kidsUi.labelLearningHours' => '學習時間',
			'kidsUi.labelOnlyTitlesMarkedByAParentInKids' => '在這些時間內，只有家長在兒童個人資料中標記的遊戲才可以播放。如果沒有任何標記的標題，播放將被阻止。',
			'kidsUi.labelLearningStarts' => '學習開始',
			'kidsUi.labelLearningEnds' => '學習結束',
			'kidsUi.labelLearning' => '學習',
			'kidsUi.labelReviewOnThisDevice' => '對此設備的評論',
			'kidsUi.labelAllowOnePlaybackStart' => '允許開始一次播放',
			'kidsUi.labelApproveThisEpisode' => '批准本集',
			'kidsUi.labelAlwaysApproveAgeAndLibraryRulesStillApply' => '始終批准 • 年齡和圖書館規則仍然適用',
			'kidsUi.labelDeny' => '否認',
			'kidsUi.labelNoLibraryTitlesOnHomeOpenAMovie' => '主頁上沒有圖書館圖書。打開電影或節目並選擇兒童個人資料。',
			'kidsUi.labelAParentRatingCanFillAMissingRating' => '家長評級可以填補缺失的評級。更嚴格的年齡和圖書館規則仍然適用。',
			'kidsUi.labelParentMinimumAge' => '父母最低年齡',
			'kidsUi.labelNotSet' => '未設定',
			'kidsUi.labelNotAssessed' => '未評估',
			'kidsUi.labelBlockThisTitle' => '屏蔽該標題',
			'kidsUi.labelConflictingTitleIdsCheckYourServerMatch' => '標題 ID 衝突 · 檢查您的伺服器匹配',
			'kidsUi.labelBlocked' => '被阻止',
			'kidsUi.labelFamilyGuide' => '家庭指南',
			'kidsUi.labelMovieNightCinemaIntro' => '電影之夜電影簡介',
			'kidsUi.labelShowTheTheatreWhileTheMovieLoads' => '電影加載時在戲院放映。',
			'kidsUi.labelWorldsLibraryCheck' => '世界圖書館檢查',
			'kidsUi.labelAllAvailableLibrariesLoaded' => '載入所有可用的庫。',
			'kidsUi.labelCheckUsUkAndGermanCertificationsThroughTmdb' => '透過 TMDB 檢查美國、英國和德國的認證，並在 Cinemeta 描述中尋找內容線索。檢查共享標題 ID，而不是子詳細資訊。評論保存在此裝置上。',
			'kidsUi.labelCheckMoviesAndShowsOnHome' => '在主頁上查看電影和節目',
			'kidsUi.labelCheckThisTitle' => '檢查這個標題',
			'kidsUi.labelOnlyVerifiedTitles' => '僅經過驗證的標題',
			'kidsUi.labelHideUncheckedTitlesAndConflictingRatingsUntilReviewed' => '隱藏未經檢查的標題和衝突的評級，直到經過審核。需要已知年齡。',
			'kidsUi.labelContentLimits' => '內容限制',
			'kidsUi.labelMaximumIntensityAllowed' => '允許的最大強度',
			'kidsUi.labelUsesYourAssessmentsAndEnglishMetadataCluesUnlabelled' => '使用您的評估和英語元數據線索。未標記的場景可能會被錯過。',
			'kidsUi.labelNeedsReview' => '需要審查',
			'kidsUi.labelCheckedTitles' => '已檢查的標題',
			'kidsUi.labelPyjamas' => '睡衣',
			'kidsUi.labelGoodnight' => '晚安',
			'kidsUi.labelFinishThisEpisode' => '看完這一集',
			'kidsUi.labelRemoveFromKidsRadio' => '從兒童廣播中刪除',
			'kidsUi.labelAddToKidsRadioRatingAndLibraryRules' => '新增至兒童電台 • 適用評級和圖書館規則',
			'kidsUi.labelRemoveFromAskAParent' => '從詢問家長中刪除',
			'kidsUi.labelShowTitleInAskAParent' => '在詢問家長中顯示標題',
			'kidsUi.labelRemoveFromLearningHours' => '從學習時間中刪除',
			'kidsUi.labelAllowDuringLearningHours' => '允許在學習時間內',
			'kidsUi.labelRemoveFromParentPicks' => '從家長選擇中刪除',
			'kidsUi.labelSendToParentPicks' => '寄給家長精選',
			'kidsUi.labelUnhide' => '取消隱藏',
			'kidsUi.labelHide' => '隱藏',
			'kidsUi.labelRemoveApproval' => '刪除核准',
			'kidsUi.labelApprove' => '核准',
			'kidsUi.labelApproveForAllLinkedKids' => '批准所有關聯的孩子',
			'kidsUi.labelParentPicks' => '家長精選',
			'kidsUi.labelSpace' => '太空',
			'kidsUi.labelBecauseYouLove' => '因為你喜歡…',
			'kidsUi.labelNewAdventures' => '新的冒險',
			'kidsUi.labelCosyStories' => '溫馨的故事',
			'kidsUi.labelMadeForYou' => '為您打造',
			'kidsUi.labelFastFun' => '快速又有趣',
			'kidsUi.labelHeroes' => '英雄',
			'kidsUi.labelFairyTales' => '童話故事',
			'kidsUi.labelSingAlong' => '一起唱',
			'kidsUi.labelRobots' => '機器人',
			'kidsUi.labelDragons' => '龍',
			'kidsUi.labelMysteries' => '謎團',
			'kidsUi.labelSports' => '體育運動',
			'kidsUi.labelPirates' => '海盜',
			'kidsUi.labelBedtime' => '就寢時間',
			'kidsUi.labelTogether' => '一起',
			'kidsUi.labelCrown' => '皇冠',
			'kidsUi.labelFlower' => '花',
			'kidsUi.labelStar' => '明星',
			'kidsUi.labelHeadphones' => '耳機',
			'kidsUi.labelNone' => '無',
			'kidsUi.labelFox' => '福斯',
			'kidsUi.labelBear' => '熊',
			'kidsUi.labelOwl' => '貓頭鷹',
			'kidsUi.labelPanda' => '貓熊',
			'kidsUi.labelCat' => '貓',
			'kidsUi.labelDog' => '狗',
			'kidsUi.labelScaryScenes' => '可怕的場景',
			'kidsUi.labelViolence' => '暴力',
			'kidsUi.labelStrongLanguage' => '強硬的語言',
			'kidsUi.labelMatureThemes' => '成熟主題',
			'kidsUi.labelFlashingLights' => '閃爍的燈光',
			'kidsUi.labelIntenseScenes' => '激烈的場面',
			'kidsUi.labelSexualContent' => '色情內容',
			'kidsUi.labelAlcoholAndDrugs' => '酒精和藥物',
			'kidsUi.labelMild' => '輕度',
			'kidsUi.labelModerate' => '中等',
			'kidsUi.labelStrong' => '強',
			'kidsUi.labelWatchRequest' => '觀看請求',
			'kidsUi.labelIncludingShortEpisodes' => '包括短劇',
			'kidsUi.labelSpaceUnknown' => '太空未知',
			'kidsUi.labelUnrated' => '未評級',
			'kidsUi.labelConnectTmdbInDiscoverForCertifications' => '在 Discover 中連接 TMDB 以獲得認證。',
			'kidsUi.labelMovie' => '電影',
			'kidsUi.welcomeName' => ({required Object name}) => '歡迎您，${name}',
			'kidsUi.turnName' => ({required Object name}) => '輪到${name}了',
			'kidsUi.passName' => ({required Object name}) => '轉${name}',
			'kidsUi.chooseDevice' => ({required Object name}) => '讓${name}選擇',
			'kidsUi.voteDevice' => ({required Object name}) => '投票${name}',
			'kidsUi.seatCount' => ({required Object count}) => '${count} 已滿 8 個席位',
			'kidsUi.voterCount' => ({required Object total, required Object number}) => '${total} 名選民中的 ${number} 名',
			'kidsUi.movieCount' => ({required Object number, required Object total}) => '${number} / ${total}',
			'kidsUi.pointTotal' => ({required Object score}) => '${score} 點',
			'kidsUi.availableTime' => ({required Object count}) => '${count} 分鐘可用',
			'kidsUi.minutesShort' => ({required Object count}) => '${count} 分鐘',
			'kidsUi.minutesLeft' => ({required Object count}) => '還剩 ${count} 分鐘',
			'kidsUi.hoursShort' => ({required Object count}) => '${count}小時',
			'kidsUi.cinemaName' => ({required Object name}) => '電影院：${name}',
			'kidsUi.becauseTitle' => ({required Object name}) => '因為你看了${name}',
			'kidsUi.addCollection' => ({required Object name}) => '添加到${name}',
			'kidsUi.removeCollection' => ({required Object name}) => '從 ${name} 中刪除',
			'kidsUi.travelTitle' => ({required Object count}) => '下載所選內容 (${count})',
			'kidsUi.travelQueue' => ({required Object count}) => '${count} 排隊',
			'kidsUi.travelMissing' => ({required Object count}) => '${count} 未排隊。檢查連線、儲存和下載設定。',
			'kidsUi.spaceFree' => ({required Object size}) => '${size} 可用',
			'kidsUi.spaceSelected' => ({required Object size}) => '${size} 已選',
			'kidsUi.checkingTitles' => ({required Object number, required Object total}) => '檢查 ${number} 項（共 ${total} 項）',
			'kidsUi.checkedTitles' => ({required Object count}) => '${count} 已檢查',
			'kidsUi.failedTitles' => ({required Object count}) => '${count} 不可用',
			'kidsUi.cannotOpen' => ({required Object name}) => '無法開啟 ${name}。',
			'kidsUi.serverRating' => ({required Object name}) => '伺服器：${name}',
			'kidsUi.parentRating' => ({required Object name}) => '家長：${name}',
			'kidsUi.contentClues' => ({required Object name}) => '電影元線索：${name}',
			'kidsUi.titlesLoaded' => ({required Object count}) => '已載入 ${count} 個標題',
			'kidsUi.continueShow' => ({required Object season, required Object episode}) => '繼續 S${season} E${episode}',
			'kidsUi.episodeNumber' => ({required Object episode}) => 'E${episode}',
			'kidsUi.seasonEpisode' => ({required Object season, required Object episode}) => 'S${season} E${episode}',
			'kidsUi.labelEmotionalDistress' => '情緒困擾',
			'kidsUi.labelRooftops' => '屋頂',
			'kidsUi.labelMoonrise' => '月出',
			'kidsUi.labelSunlitCoast' => '陽光海岸',
			'kidsUi.labelAfterglow' => '餘輝',
			_ => null,
		};
	}
}
