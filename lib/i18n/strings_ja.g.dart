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
class TranslationsJa extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsJa({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ja,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ja>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	late final TranslationsJa _root = this; // ignore: unused_field

	@override 
	TranslationsJa $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsJa(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$tonight$ja tonight = _Translations$tonight$ja._(_root);
	@override late final _Translations$mobileLibrary$ja mobileLibrary = _Translations$mobileLibrary$ja._(_root);
	@override late final _Translations$profileStartup$ja profileStartup = _Translations$profileStartup$ja._(_root);
	@override late final _Translations$subtitleUpload$ja subtitleUpload = _Translations$subtitleUpload$ja._(_root);
	@override late final _Translations$personSpotlight$ja personSpotlight = _Translations$personSpotlight$ja._(_root);
	@override late final _Translations$detailExtras$ja detailExtras = _Translations$detailExtras$ja._(_root);
	@override late final _Translations$favoriteAvailability$ja favoriteAvailability = _Translations$favoriteAvailability$ja._(_root);
	@override late final _Translations$mobileUi$ja mobileUi = _Translations$mobileUi$ja._(_root);
	@override late final _Translations$family$ja family = _Translations$family$ja._(_root);
	@override late final _Translations$posterDetails$ja posterDetails = _Translations$posterDetails$ja._(_root);
	@override late final _Translations$libraryPolish$ja libraryPolish = _Translations$libraryPolish$ja._(_root);
	@override late final _Translations$showSchedule$ja showSchedule = _Translations$showSchedule$ja._(_root);
	@override late final _Translations$awardsCatalog$ja awardsCatalog = _Translations$awardsCatalog$ja._(_root);
	@override late final _Translations$searchDiscovery$ja searchDiscovery = _Translations$searchDiscovery$ja._(_root);
	@override late final _Translations$lurokaPlayerDesign$ja lurokaPlayerDesign = _Translations$lurokaPlayerDesign$ja._(_root);
	@override late final _Translations$lurokaWorkspace$ja lurokaWorkspace = _Translations$lurokaWorkspace$ja._(_root);
	@override late final _Translations$mobileFixes$ja mobileFixes = _Translations$mobileFixes$ja._(_root);
	@override late final _Translations$downloadsRedesign$ja downloadsRedesign = _Translations$downloadsRedesign$ja._(_root);
	@override late final _Translations$kidsShelf$ja kidsShelf = _Translations$kidsShelf$ja._(_root);
	@override late final _Translations$kidsHome$ja kidsHome = _Translations$kidsHome$ja._(_root);
	@override late final _Translations$tvSettingsV2$ja tvSettingsV2 = _Translations$tvSettingsV2$ja._(_root);
	@override late final _Translations$settingsRedesign$ja settingsRedesign = _Translations$settingsRedesign$ja._(_root);
	@override late final _Translations$onboarding$ja onboarding = _Translations$onboarding$ja._(_root);
	@override late final _Translations$household$ja household = _Translations$household$ja._(_root);
	@override late final _Translations$detailComposition$ja detailComposition = _Translations$detailComposition$ja._(_root);
	@override late final _Translations$kids$ja kids = _Translations$kids$ja._(_root);
	@override late final _Translations$lurokaDiscovery$ja lurokaDiscovery = _Translations$lurokaDiscovery$ja._(_root);
	@override late final _Translations$app$ja app = _Translations$app$ja._(_root);
	@override late final _Translations$appIcon$ja appIcon = _Translations$appIcon$ja._(_root);
	@override late final _Translations$auth$ja auth = _Translations$auth$ja._(_root);
	@override late final _Translations$common$ja common = _Translations$common$ja._(_root);
	@override late final _Translations$tvHints$ja tvHints = _Translations$tvHints$ja._(_root);
	@override late final _Translations$screens$ja screens = _Translations$screens$ja._(_root);
	@override late final _Translations$mediaExtras$ja mediaExtras = _Translations$mediaExtras$ja._(_root);
	@override late final _Translations$update$ja update = _Translations$update$ja._(_root);
	@override late final _Translations$supporter$ja supporter = _Translations$supporter$ja._(_root);
	@override late final _Translations$settings$ja settings = _Translations$settings$ja._(_root);
	@override late final _Translations$themeEditor$ja themeEditor = _Translations$themeEditor$ja._(_root);
	@override late final _Translations$seriesBrowser$ja seriesBrowser = _Translations$seriesBrowser$ja._(_root);
	@override late final _Translations$titlePage$ja titlePage = _Translations$titlePage$ja._(_root);
	@override late final _Translations$tvMenus$ja tvMenus = _Translations$tvMenus$ja._(_root);
	@override late final _Translations$lurokaPlayer$ja lurokaPlayer = _Translations$lurokaPlayer$ja._(_root);
	@override late final _Translations$lurokaSettings$ja lurokaSettings = _Translations$lurokaSettings$ja._(_root);
	@override late final _Translations$playerChrome$ja playerChrome = _Translations$playerChrome$ja._(_root);
	@override late final _Translations$tvLayout$ja tvLayout = _Translations$tvLayout$ja._(_root);
	@override late final _Translations$studios$ja studios = _Translations$studios$ja._(_root);
	@override late final _Translations$dashboard$ja dashboard = _Translations$dashboard$ja._(_root);
	@override late final _Translations$lurokaCatalog$ja lurokaCatalog = _Translations$lurokaCatalog$ja._(_root);
	@override late final _Translations$referenceDetails$ja referenceDetails = _Translations$referenceDetails$ja._(_root);
	@override late final _Translations$lurokaThemes$ja lurokaThemes = _Translations$lurokaThemes$ja._(_root);
	@override late final _Translations$customPerformance$ja customPerformance = _Translations$customPerformance$ja._(_root);
	@override late final _Translations$homeLayout$ja homeLayout = _Translations$homeLayout$ja._(_root);
	@override late final _Translations$screenTime$ja screenTime = _Translations$screenTime$ja._(_root);
	@override late final _Translations$activityStats$ja activityStats = _Translations$activityStats$ja._(_root);
	@override late final _Translations$search$ja search = _Translations$search$ja._(_root);
	@override late final _Translations$hotkeys$ja hotkeys = _Translations$hotkeys$ja._(_root);
	@override late final _Translations$fileInfo$ja fileInfo = _Translations$fileInfo$ja._(_root);
	@override late final _Translations$mediaMenu$ja mediaMenu = _Translations$mediaMenu$ja._(_root);
	@override late final _Translations$rateSheet$ja rateSheet = _Translations$rateSheet$ja._(_root);
	@override late final _Translations$accessibility$ja accessibility = _Translations$accessibility$ja._(_root);
	@override late final _Translations$tooltips$ja tooltips = _Translations$tooltips$ja._(_root);
	@override late final _Translations$audioTracks$ja audioTracks = _Translations$audioTracks$ja._(_root);
	@override late final _Translations$videoControls$ja videoControls = _Translations$videoControls$ja._(_root);
	@override late final _Translations$messages$ja messages = _Translations$messages$ja._(_root);
	@override late final _Translations$sourceLibraries$ja sourceLibraries = _Translations$sourceLibraries$ja._(_root);
	@override late final _Translations$subtitlingStyling$ja subtitlingStyling = _Translations$subtitlingStyling$ja._(_root);
	@override late final _Translations$mpvConfig$ja mpvConfig = _Translations$mpvConfig$ja._(_root);
	@override late final _Translations$dialog$ja dialog = _Translations$dialog$ja._(_root);
	@override late final _Translations$profiles$ja profiles = _Translations$profiles$ja._(_root);
	@override late final _Translations$connections$ja connections = _Translations$connections$ja._(_root);
	@override late final _Translations$serversAccounts$ja serversAccounts = _Translations$serversAccounts$ja._(_root);
	@override late final _Translations$accountPreferences$ja accountPreferences = _Translations$accountPreferences$ja._(_root);
	@override late final _Translations$discover$ja discover = _Translations$discover$ja._(_root);
	@override late final _Translations$errors$ja errors = _Translations$errors$ja._(_root);
	@override late final _Translations$libraries$ja libraries = _Translations$libraries$ja._(_root);
	@override late final _Translations$about$ja about = _Translations$about$ja._(_root);
	@override late final _Translations$serverSelection$ja serverSelection = _Translations$serverSelection$ja._(_root);
	@override late final _Translations$hubDetail$ja hubDetail = _Translations$hubDetail$ja._(_root);
	@override late final _Translations$logs$ja logs = _Translations$logs$ja._(_root);
	@override late final _Translations$startup$ja startup = _Translations$startup$ja._(_root);
	@override late final _Translations$licenses$ja licenses = _Translations$licenses$ja._(_root);
	@override late final _Translations$navigation$ja navigation = _Translations$navigation$ja._(_root);
	@override late final _Translations$explore$ja explore = _Translations$explore$ja._(_root);
	@override late final _Translations$liveTv$ja liveTv = _Translations$liveTv$ja._(_root);
	@override late final _Translations$collections$ja collections = _Translations$collections$ja._(_root);
	@override late final _Translations$playlists$ja playlists = _Translations$playlists$ja._(_root);
	@override late final _Translations$music$ja music = _Translations$music$ja._(_root);
	@override late final _Translations$watchTogether$ja watchTogether = _Translations$watchTogether$ja._(_root);
	@override late final _Translations$downloads$ja downloads = _Translations$downloads$ja._(_root);
	@override late final _Translations$shaders$ja shaders = _Translations$shaders$ja._(_root);
	@override late final _Translations$companionRemote$ja companionRemote = _Translations$companionRemote$ja._(_root);
	@override late final _Translations$videoSettings$ja videoSettings = _Translations$videoSettings$ja._(_root);
	@override late final _Translations$performanceOverlay$ja performanceOverlay = _Translations$performanceOverlay$ja._(_root);
	@override late final _Translations$externalPlayer$ja externalPlayer = _Translations$externalPlayer$ja._(_root);
	@override late final _Translations$metadataEdit$ja metadataEdit = _Translations$metadataEdit$ja._(_root);
	@override late final _Translations$matchScreen$ja matchScreen = _Translations$matchScreen$ja._(_root);
	@override late final _Translations$serverTasks$ja serverTasks = _Translations$serverTasks$ja._(_root);
	@override late final _Translations$trakt$ja trakt = _Translations$trakt$ja._(_root);
	@override late final _Translations$mdblistShelves$ja mdblistShelves = _Translations$mdblistShelves$ja._(_root);
	@override late final _Translations$seerr$ja seerr = _Translations$seerr$ja._(_root);
	@override late final _Translations$services$ja services = _Translations$services$ja._(_root);
	@override late final _Translations$offlineRecovery$ja offlineRecovery = _Translations$offlineRecovery$ja._(_root);
	@override late final _Translations$releaseUpdates$ja releaseUpdates = _Translations$releaseUpdates$ja._(_root);
	@override late final _Translations$profileIntegrations$ja profileIntegrations = _Translations$profileIntegrations$ja._(_root);
	@override late final _Translations$profileSetupGuide$ja profileSetupGuide = _Translations$profileSetupGuide$ja._(_root);
	@override late final _Translations$animeFavorites$ja animeFavorites = _Translations$animeFavorites$ja._(_root);
	@override late final _Translations$addServer$ja addServer = _Translations$addServer$ja._(_root);
	@override late final _Translations$episodeDetails$ja episodeDetails = _Translations$episodeDetails$ja._(_root);
	@override late final _Translations$tvEdgeMenu$ja tvEdgeMenu = _Translations$tvEdgeMenu$ja._(_root);
	@override late final _Translations$showDetailLayout$ja showDetailLayout = _Translations$showDetailLayout$ja._(_root);
	@override late final _Translations$iconStyles$ja iconStyles = _Translations$iconStyles$ja._(_root);
	@override late final _Translations$kidsUi$ja kidsUi = _Translations$kidsUi$ja._(_root);
}

// Path: tonight
class _Translations$tonight$ja extends Translations$tonight$en {
	_Translations$tonight$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '今夜は何を観る？';
	@override String get shortcut => 'ライブラリから未視聴の映画を最大3本選びます。';
	@override String get length => '使える時間';
	@override String get anyLength => '時間指定なし';
	@override String minutes({required Object value}) => '${value}分';
	@override String upTo({required Object value}) => '${value}まで';
	@override String get genres => 'ジャンル';
	@override String get anyGenre => 'すべてのジャンル';
	@override String get matchAnyGenre => '選んだジャンルのどれかに当てはまる映画を表示します。';
	@override String get noGenres => '選択したライブラリにジャンル情報がありません。';
	@override String get genreFailed => 'ジャンルを読み込めませんでした。メニューを閉じてもう一度お試しください。';
	@override String get animation => 'アニメーション';
	@override String get includeAnimation => 'アニメを含む';
	@override String get noAnimation => 'アニメを除く';
	@override String get animationOnly => 'アニメのみ';
	@override String get shortlist => '今夜の候補';
	@override String get more => 'さらに3本表示';
	@override String get newSample => 'さらに探す';
	@override String get noMore => 'これ以上候補はありません';
	@override String get noMatches => '条件に合う未視聴の映画がありません。ジャンルを変えるか、時間を長くしてください。';
	@override String get noSampleMatches => '今回の候補に条件に合う映画はありません。条件を変えるか、さらに探してください。';
	@override String get unavailable => 'このプロフィールでは候補を表示できなくなりました。';
	@override String timeToSpare({required Object duration}) => '${duration}余ります';
	@override String get details => '詳細';
	@override String get swap => 'この映画を入れ替える';
}

// Path: mobileLibrary
class _Translations$mobileLibrary$ja extends Translations$mobileLibrary$en {
	_Translations$mobileLibrary$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get pickerSubtitle => '探索するコレクションを選択';
	@override String get searchLibraries => 'ライブラリを検索';
	@override String get noLibraries => '一致するライブラリはありません';
	@override String get ascending => '昇順';
	@override String get descending => '降順';
	@override String get sort => '並べ替え';
	@override String unwatchedCount({required Object count}) => '${count}エピソード未視聴';
	@override String get latestEpisode => '最新エピソード';
}

// Path: profileStartup
class _Translations$profileStartup$ja extends Translations$profileStartup$en {
	_Translations$profileStartup$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get autoLogin => '最後に使用したプロファイルを開く';
	@override String get autoLoginHint => 'PIN が必要ない場合は、最後のプロファイルを自動的に開きます。';
	@override String get allowKidsExit => '保護者PINなしでキッズプロフィールを終了できるようにする';
	@override String get allowKidsExitHint => '保護者PINなしで子どもが別のプロフィールに切り替えられます。プロフィールPINは引き続き有効です。';
	@override String get chooseKidsConnection => '別のアカウントまたはサーバーを選択してください';
	@override String get chooseKidsConnectionHint => '保存後、別のアカウントに接続するか、別のプロファイルから接続を選択します。';
}

// Path: subtitleUpload
class _Translations$subtitleUpload$ja extends Translations$subtitleUpload$en {
	_Translations$subtitleUpload$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get fromPhone => 'スマートフォンからSRTを送信（QR）';
	@override String get deviceHint => 'Embyの字幕はこの端末にのみ保存されます。';
	@override String get deviceSaved => 'この端末に字幕を保存しました。動画を開き直し、「字幕」で選択してください。';
	@override String get phoneFile => 'SRTファイル（最大5 MB）を選んでください。';
	@override String get phoneReceived => 'テレビで受信しました。結果はテレビで確認してください。';
	@override String get phoneFailed => '送信できませんでした。ファイル、Wi-Fi接続、テレビのQRコードを確認してください。';
	@override String get chooseFile => '字幕ファイルをアップロードする';
	@override String language({required Object name}) => 'Language: ${name}';
	@override String get localFile => 'Choose file';
	@override String get qrInstructions => 'Scan with your phone’s camera. Keep both devices on the same local network and choose an .srt file up to 5 MB.';
	@override String get qrExpired => 'This QR code has expired. Get a new code to try again.';
	@override String get qrNetworkError => 'Couldn’t open a transfer on this network. Check your TV’s connection and try again.';
	@override String get newQrCode => 'Get a new code';
	@override String get applied => 'Subtitle uploaded and selected.';
	@override String get notApplied => 'Subtitle uploaded, but couldn’t activate it yet. Check Subtitles after the server refreshes.';
	@override String get hint => 'このデバイスから：SRT、ASS、SSA、VTT（最大5 MB）。';
	@override String get success => '字幕がサーバーにアップロードされました。サーバーがアイテムを更新すると表示されます。';
	@override String get failed => '字幕をアップロードできませんでした。ファイルとサーバーの権限を確認してください。';
}

// Path: personSpotlight
class _Translations$personSpotlight$ja extends Translations$personSpotlight$en {
	_Translations$personSpotlight$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get inYourLibraries => 'ライブラリ内';
	@override String libraryTitles({required Object n}) => 'ライブラリ内 · ${n}タイトル';
	@override String get readBiography => '経歴を読む';
	@override String get newestFirst => '新しい順';
	@override String get oldestFirst => '古い順';
	@override String get titleAscending => 'タイトル A–Z';
	@override String get sortTitles => 'フィルモグラフィーを並べ替え';
	@override String unwatchedEpisodes({required Object n}) => '${n}エピソード未視聴';
	@override String copies({required Object n}) => '${n}件のライブラリコピー';
	@override String versions({required Object n}) => '${n}ファイルバージョン';
	@override String get retryTitles => 'すべてのタイトルを読み込めませんでした。再試行';
}

// Path: detailExtras
class _Translations$detailExtras$ja extends Translations$detailExtras$en {
	_Translations$detailExtras$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get onlineVideos => '予告編＆特典';
	@override String get reviews => 'レビュー';
	@override String get readReview => '全文を読む';
	@override String directedBy({required Object name}) => '${name}の他の監督作品';
	@override String get startingPlayback => '再生を開始しています…';
	@override String get switchingPlayer => 'プレーヤーを切り替えています…';
	@override String get exitTrailer => '予告編を終了してもよろしいですか？';
	@override String get tryingAlternate => '別の動画を試しています…';
	@override String get previewUnavailable => 'このプレビューは再生できませんでした。代わりに元のアプリで開くことができます。';
	@override String get openExternally => '元のビデオを開く';
}

// Path: favoriteAvailability
class _Translations$favoriteAvailability$ja extends Translations$favoriteAvailability$en {
	_Translations$favoriteAvailability$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String availableCount({required Object count}) => 'お気に入りの${count}件が視聴可能になりました';
	@override String get viewFavorites => 'お気に入りを見る';
	@override String get available => 'このお気に入りが選択したライブラリで利用可能になりました。';
	@override String newEpisodes({required Object count}) => '新しく利用可能なエピソード: ${count}';
}

// Path: mobileUi
class _Translations$mobileUi$ja extends Translations$mobileUi$en {
	_Translations$mobileUi$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get readMore => '続きを読む';
	@override String get readLess => '表示を減らす';
	@override String get playbackTools => '再生オプション';
	@override String get streamingQuality => 'ストリーミング品質';
	@override String get fileVersions => 'ファイルバージョン';
	@override String get qualityAndVersions => 'ストリーミング品質＆ファイルバージョン';
	@override String get hidePlaybackTools => '再生ツールを非表示';
	@override String remaining({required Object time}) => '残り${time}';
	@override String endsAt({required Object time}) => '${time}に終了';
	@override String get collection => 'あなたのコレクション';
	@override String get nowPlaying => '再生中';
	@override String get popularLibrary => 'ライブラリで人気';
	@override String get weeklyLibrary => '今週あなたのライブラリでトレンド';
}

// Path: family
class _Translations$family$ja extends Translations$family$en {
	_Translations$family$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'プロフィール＆ファミリー';
	@override String get yourPeople => 'あなたの仲間';
	@override String get manageHint => 'このデバイスで仲間、子供の安全、視聴アクティビティを管理します。';
	@override String get people => '仲間';
	@override String peopleCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n,
		one: '${n}人',
		other: '${n}人',
	);
	@override String kidsCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n,
		one: '${n}人の子供',
		other: '${n}人の子供',
	);
	@override String get you => 'あなた';
	@override String get adult => '大人';
	@override String get child => '子供';
	@override String get adultTeen => '大人または10代';
	@override String get adultHint => '専用のプロフィール、オプションのプロフィールPIN、専用のサーバー接続。';
	@override String get childHint => '年齢制限、安全なライブラリ、子ども向けの外観を設定できます。保護者PINでこれらの設定を保護します。';
	@override String upToAge({required Object age}) => '${age}歳まで';
	@override String get allAges => '全年齢';
	@override String get switchProfile => 'プロフィールを切り替える';
	@override String get switchHint => '誰が見ているか選びましょう。人物の管理はプロフィールを切り替えません。';
	@override String get addPerson => '人物を追加';
	@override String get addChild => '子供を追加';
	@override String get addHint => 'このデバイスで大人、10代、子供のプロフィールを作成しましょう。';
	@override String get emptyPeople => '一緒に見る全員の分の場所を作りましょう。';
	@override String get emptyKids => 'まだ子供プロフィールがありません。子供を追加して年齢制限と安全なライブラリを選びましょう。';
	@override String get safety => 'キッズ＆安全';
	@override String get safetyHint => '保護者PIN、キッズプロフィール、年齢制限。';
	@override String get protection => '保護';
	@override String get kidsProfiles => '子供プロフィール';
	@override String get backupHistory => 'バックアップ＆履歴';
	@override String get parentPinOn => '保護者PINは設定済み';
	@override String get profilePin => 'プロフィールPIN';
	@override String get confirmParentPin => '保護者PINを確認';
	@override String get parentPinOff => '保護者PINは未設定';
	@override String get missingPin => 'これらの設定を保護するため、保護者PINを設定してください。';
	@override String get hideScope => 'このLurokaプロフィールの「続きを見る」から子供のアクティビティを非表示にします。共有サーバーの視聴履歴は変更されません。';
	@override String get localScope => '子供プロフィールと制限はこのデバイスに保存されます。同じサーバーアカウントを使用するプロフィールでも視聴進捗は共有されます。';
	@override String get clearHistoryConfirm => '子供が視聴したタイトルを「続きを見る」に再び表示させますか？子供プロフィール、制限、視聴時間の統計、サーバーの視聴履歴は維持されます。';
	@override String get editRestrictions => '子供の制限を編集';
	@override String get activity => '視聴アクティビティ';
	@override String namedActivity({required Object name}) => '${name}さんの視聴アクティビティ';
	@override String get thisProfile => 'このプロフィール';
	@override String get activityScope => 'このデバイスでLurokaがアクティブなプロフィールのために記録した再生時間です。これらは統計であり、視聴制限やサーバーの完全な履歴ではありません。';
	@override String get activityUnavailable => 'このプロフィールの視聴アクティビティはまだ利用できません。';
	@override String get finished => '完了';
}

// Path: posterDetails
class _Translations$posterDetails$ja extends Translations$posterDetails$en {
	_Translations$posterDetails$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get showThemeMusic => 'テーマミュージックを再生';
	@override String get showThemeMusicDescription => 'サーバーで利用可能な場合、詳細ページを開いている間その映画やシリーズのテーマミュージックを再生します。';
	@override String get catalogEpisodeInfo => 'カタログカードにエピソード数と再生時間を表示';
	@override String get catalogEpisodeInfoDescription => 'Discoverのポスターにエピソード数と平均再生時間を表示します。';
	@override String get title => 'ポスター詳細';
	@override String get description => 'スタジオ、検索、見つける、ライブラリのポスターの下にタイトル、年、IMDb評価を表示します。IMDb評価がないものは非表示になります。アートワークのみのポスターにする場合はオフにしてください。';
}

// Path: libraryPolish
class _Translations$libraryPolish$ja extends Translations$libraryPolish$en {
	_Translations$libraryPolish$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get compactTvNavigation => 'コンパクトなライブラリナビゲーション';
	@override String get compactTvNavigationDescription => 'スライドアウト メニューでライブラリ セクションを表示し、オプションを参照すると、ポスター用のスペースがさらに広がります。';
	@override String get openLibraryMenu => 'ライブラリメニューを開く';
	@override String get posterDetails => 'ポスター詳細';
	@override String get showPosterDetails => 'ポスター詳細を表示 · 名前、年、IMDb';
	@override String get hidePosterDetails => 'ポスター詳細を非表示';
	@override String get overview => 'あらすじ';
	@override String get refreshing => 'ライブラリを更新中…';
	@override String get serverCollections => 'このサーバーのすべてのコレクション';
	@override String get serverPlaylists => 'このサーバーのすべてのビデオプレイリスト';
	@override String get libraryCollections => 'このライブラリのコレクション';
	@override String get searchCollections => 'コレクションを検索';
	@override String get searchPlaylists => 'プレイリストを検索';
	@override String get searchHint => '名前で検索';
	@override String get titleAscending => 'タイトル A–Z';
	@override String get titleDescending => 'タイトル Z–A';
	@override String get clearFilters => 'フィルターをクリア';
	@override String get playlistEmptyTitle => '映画の夜を、あなたの順番で';
	@override String get playlistEmptyHint => 'タイトルのその他メニューを開いて「プレイリストに追加」を選ぶと、最初のプレイリストが作成されます。';
	@override String get noMatches => '一致する名前はありません';
	@override String get indexing => 'カタログ全体を検索中…';
}

// Path: showSchedule
class _Translations$showSchedule$ja extends Translations$showSchedule$en {
	_Translations$showSchedule$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get today => '今日';
	@override String get tomorrow => '明日';
	@override String get latestUpcoming => '最新＆今後';
	@override String get latestEpisode => '最新エピソード';
	@override String get upcoming => '今後の予定';
	@override String get inLibrary => 'ライブラリ内';
	@override String get notInLibrary => 'ライブラリにありません';
	@override String get notYetAired => '未放送';
	@override String episode({required Object number}) => 'エピソード${number}';
	@override String get caughtUp => 'すべて視聴済みです';
	@override String get finished => 'このシリーズは完走しました';
	@override String nextAirs({required Object date}) => '次のエピソードは${date}に放送';
	@override String get watchBeginning => '最初から視聴';
	@override String get replay => '再再生';
	@override String get playNext => '次を再生';
}

// Path: awardsCatalog
class _Translations$awardsCatalog$ja extends Translations$awardsCatalog$en {
	_Translations$awardsCatalog$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get awards => '受賞';
	@override String get customize => 'カスタマイズ';
	@override String get chooseShelves => 'Discoverをカスタマイズ';
	@override String get shelvesDescription => 'Discoverに表示する行を選択してください。受賞行はライブラリの受賞作品を表示します。選択はこのプロファイルに保存されます。';
	@override String get restoreShelves => 'デフォルトに戻す';
	@override String get charts => 'IMDbチャート';
	@override String get generalShelves => '人気＆トレンド';
	@override String get saveShelvesFailed => 'Discoverの選択を保存できませんでした。もう一度お試しください。';
	@override String get comedyActress => '主演女優 · コメディ';
	@override String get leadDramaActor => '主演男優 · ドラマ';
	@override String get leadDramaActress => '主演女優 · ドラマ';
	@override String get comedySupportingActor => '助演男優 · コメディ';
	@override String get comedySupportingActress => '助演女優 · コメディ';
	@override String get leadingPerformance => '銀熊賞 · 最優秀主演';
	@override String get globesComedySeries => '最優秀テレビシリーズ · ミュージカルまたはコメディ';
	@override String get limitedSupportingActor => '助演男優 · リミテッドシリーズまたはテレビ映画';
	@override String get limitedSupportingActress => '助演女優 · リミテッドシリーズまたはテレビ映画';
	@override String get berlinDocumentary => 'ベルリナーレ映画賞';
	@override String get title => '受賞＆フェスティバル';
	@override String get chooseCategory => '受賞カテゴリーを選択';
	@override String get winners => '受賞者';
	@override String get nominees => 'ノミネート';
	@override String get releaseDecade => '公開年代';
	@override String get allYears => '全年代';
	@override String get loading => '受賞タイトルを読み込み中…';
	@override String get matching => 'ライブラリでこれらのタイトルを検索中…';
	@override String get unavailable => '受賞データは現在利用できません。もう一度お試しください。';
	@override String get empty => 'このカテゴリーで表示中のライブラリに一致するタイトルはありません。';
	@override String get coverage => '所属情報はWikidataに基づくため不完全な場合があります。主演・助演カテゴリーは受賞対象の映画やシリーズを表示します。年は式典ではなくタイトルの公開年を指します。';
	@override String get picture => '作品賞';
	@override String get film => '作品賞';
	@override String get international => '国際長編映画賞';
	@override String get internationalFilm => '国際長編映画賞';
	@override String get nonEnglishFilm => '英語以外の言語の映画賞';
	@override String get animated => '長編アニメーション賞';
	@override String get animatedFilm => '長編アニメーション賞';
	@override String get documentary => '長編ドキュメンタリー賞';
	@override String get director => '監督賞';
	@override String get actor => '主演男優賞';
	@override String get actress => '主演女優賞';
	@override String get supportingActor => '助演男優賞';
	@override String get supportingActress => '助演女優賞';
	@override String get originalScreenplay => 'オリジナル脚本賞';
	@override String get adaptedScreenplay => '脚色賞';
	@override String get screenplay => '脚本賞';
	@override String get cinematography => '撮影賞';
	@override String get editing => '編集賞';
	@override String get score => '作曲賞';
	@override String get song => '歌曲賞';
	@override String get sound => '録音賞';
	@override String get effects => '視覚効果賞';
	@override String get productionDesign => '美術賞';
	@override String get costume => '衣裳デザイン賞';
	@override String get makeup => 'メイクアップ＆ヘアスタイリング賞';
	@override String get dramaSeries => '優秀ドラマシリーズ賞';
	@override String get comedySeries => '優秀コメディシリーズ賞';
	@override String get limitedSeries => '優秀リミテッドシリーズ賞';
	@override String get animatedProgram => '優秀アニメーションプログラム賞';
	@override String get comedyActor => '主演男優 · コメディ';
	@override String get limitedActor => '主演男優 · リミテッドシリーズまたはテレビ映画';
	@override String get limitedActress => '主演女優 · リミテッドシリーズまたはテレビ映画';
	@override String get limitedDirecting => '監督賞 · リミテッドシリーズまたはテレビ映画';
	@override String get britishFilm => '最優秀英国映画賞';
	@override String get goldenBear => '金熊賞';
	@override String get grandJury => '審査員大賞';
	@override String get jury => '審査員特別賞';
	@override String get teddy => 'テディ賞';
	@override String get goldenLion => '金獅子賞';
	@override String get volpiActor => 'ヴォルピ杯 · 最優秀主演男優';
	@override String get volpiActress => 'ヴォルピ杯 · 最優秀主演女優';
	@override String get queerLion => 'クィア・ライオン';
	@override String get dramaFilm => '最優秀作品賞 · ドラマ部門';
	@override String get comedyFilm => '最優秀作品賞 · ミュージカルまたはコメディ部門';
	@override String get dramaActor => '最優秀主演男優賞 · ドラマ部門';
	@override String get dramaActress => '最優秀主演女優賞 · ドラマ部門';
	@override String get usDramatic => 'グランジュリ賞 · アメリカドラマ部門';
	@override String get documentaryJury => 'グランジュリ賞 · ドキュメンタリー部門';
	@override String get worldCinema => 'グランジュリ賞 · ワールドシネマ部門';
	@override String get dramaticAudience => '観客賞 · アメリカドラマ部門';
	@override String get usDirecting => '監督賞 · アメリカドラマ部門';
	@override String get peopleChoice => 'ピープルズ・チョイス賞';
	@override String get canadianFilm => '最優秀カナダ映画賞';
	@override String get firstFeature => '最優秀デビュー作品賞';
	@override String get cassavetes => 'ジョン・カサヴェテス賞';
	@override String get scienceFiction => '最優秀SF映画賞';
	@override String get fantasy => '最優秀ファンタジー映画賞';
	@override String get horror => '最優秀ホラー映画賞';
	@override String get action => '最優秀アクション／アドベンチャー映画賞';
	@override String get thriller => '最優秀スリラー映画賞';
}

// Path: searchDiscovery
class _Translations$searchDiscovery$ja extends Translations$searchDiscovery$en {
	_Translations$searchDiscovery$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get suggestions => '見たいもの';
	@override String get collections => '受賞＆コレクション';
	@override String get collectionsHint => 'ライブラリからの受賞作と厳選チャート';
	@override String get all => 'すべてのDiscover';
	@override String get awards => '受賞＆チャート';
}

// Path: lurokaPlayerDesign
class _Translations$lurokaPlayerDesign$ja extends Translations$lurokaPlayerDesign$en {
	_Translations$lurokaPlayerDesign$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get seeking => 'シークプレビュー';
	@override String get keepWatching => '視聴を続ける';
	@override String get upNext => '次回';
	@override String playingIn({required Object seconds}) => '${seconds}秒後に再生';
}

// Path: lurokaWorkspace
class _Translations$lurokaWorkspace$ja extends Translations$lurokaWorkspace$en {
	_Translations$lurokaWorkspace$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get everyday => 'エブリデイ';
	@override String get homeDiscovery => 'ホーム＆見つける';
	@override String get librariesAccounts => 'ライブラリ＆アカウント';
	@override String get profilesFamily => 'プロフィール＆ファミリー';
	@override String get thisDevice => 'このデバイス';
	@override String get thisProfile => 'このプロフィール';
	@override String get searchSettings => '設定を検索';
	@override String get savedAutomatically => '変更は自動的に保存されます。エブリデイとアドバンスドは表示されるコントロールのみを変更します。';
	@override String get audioSubtitles => 'オーディオ＆字幕';
	@override String get audioDescription => 'サウンド出力、音量、字幕の外観。優先言語は接続時にアカウント設定からサーバーアカウントごとに設定されます。';
	@override String get pictureSound => '画像＆サウンド';
	@override String get pictureDescription => 'このデバイスのフレームレートマッチング、解像度、HDR、Dolby Vision調整。';
	@override String get engineDescription => 'プレーヤーエンジン、デコード、カスタム設定、高度な再生ルール。';
	@override String get networkStreaming => 'ネットワーク＆ストリーミング';
	@override String get networkDescription => 'ストリーミング品質、直接再生コーデックの設定、帯域幅の選択。';
	@override String get homeOptions => 'ホームオプション';
	@override String get refreshHome => 'ホーム＆人気を更新';
	@override String get customizeHome => 'ホームをカスタマイズ';
	@override String get spotlight => 'ホームスポットライト';
	@override String get rotateSpotlight => '注目タイトルを自動ローテーション';
	@override String get rotateDescription => 'ホームがアイドルの間にローテーションします。操作すると一時停止し、シェルフの閲覧、ページを開く、アプリを離れると完全に一時停止します。';
	@override String get rotationInterval => '注目タイトルの切り替え間隔';
}

// Path: mobileFixes
class _Translations$mobileFixes$ja extends Translations$mobileFixes$en {
	_Translations$mobileFixes$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get connectionRecoveryHint => 'サーバーが利用できませんか？アカウントを管理するか、別のサーバーに接続してください。';
}

// Path: downloadsRedesign
class _Translations$downloadsRedesign$ja extends Translations$downloadsRedesign$en {
	_Translations$downloadsRedesign$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get shelfSize => 'シェルフあたりの項目数';
	@override String get shelfSizeHint => '「続きを見る」とおすすめシェルフに16、32、48個の項目を表示します。サーバーが返すタイトルは少ない場合があります。';
	@override String get subtitle => 'あなたのお気に入り、いつでもすぐに。';
	@override String get transfers => '転送';
	@override String get ready => 'オフライン準備完了';
	@override String get active => 'ダウンロード中';
	@override String get waiting => '待機中';
	@override String get downloaded => 'ダウンロード済み';
	@override String get speed => 'ダウンロード速度';
	@override String get notificationProgress => '{progress} · {networkSpeed} · 残り{timeRemaining}';
}

// Path: kidsShelf
class _Translations$kidsShelf$ja extends Translations$kidsShelf$en {
	_Translations$kidsShelf$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get quietScenery => '静かな夜の風景';
	@override String get movieShelf => '映画タイム';
	@override String get showShelf => 'テレビ番組';
	@override String get aurora => 'オーロラ';
	@override String get marquee => 'マーキー';
	@override String get electric => 'エレクトリック';
	@override String get midnight => 'ミッドナイト';
	@override String get yourShelf => 'あなたの映画シェルフ';
	@override String get all => 'すべて';
	@override String get pickSomething => '何を見たい？';
	@override String get atmosphere => 'ホームの雰囲気';
	@override String get atmosphereHint => 'キッズホームの色を選んでね。ツリーハウスはそのままだよ。';
	@override String get sunshine => 'サンシャイン';
	@override String get berry => 'ベリー';
	@override String get mint => 'ミント';
	@override String get sky => 'スカイ';
	@override String get atmospherePreview => 'ホームのプレビュー';
}

// Path: kidsHome
class _Translations$kidsHome$ja extends Translations$kidsHome$en {
	_Translations$kidsHome$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get everything => 'おすすめ';
	@override String get keepWatching => '続きを見る';
	@override String get emptyFilter => 'まだ何もありません。「おすすめ」を試すか、保護者に追加を頼んでみましょう。';
}

// Path: tvSettingsV2
class _Translations$tvSettingsV2$ja extends Translations$tvSettingsV2$en {
	_Translations$tvSettingsV2$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get watchingAppearance => '視聴と外観';
	@override String get accountsSystem => 'アカウントとシステム';
	@override String get audioHint => '優先する音声言語、音声出力、音量';
	@override String get backupHint => '暗号化バックアップの作成と復元';
	@override String get downloadsHint => 'ストレージとダウンロードの設定';
	@override String get moreThemes => 'その他のテーマとカスタムカラー';
	@override String get moreThemesHint => '利用可能なすべてのプリセットとカスタム テーマ オプションを開きます。';
	@override String get previewLive => 'ライブプレビュー';
	@override String get previewIllustration => 'プレビューの例';
	@override String previewShelfCount({required Object count}) => '棚ごとに最大 ${count} アイテム';
	@override String get simple => 'シンプル';
	@override String get homeNavigation => 'ホームとナビゲーション';
	@override String get libraryCards => 'ライブラリーとカード';
	@override String get accountsLibraries => 'アカウントとライブラリ';
	@override String get profilesFamily => 'プロフィールと家族';
	@override String get aboutSupport => '概要とサポート';
	@override String get playback => '再生';
	@override String get homeHint => 'ホームとナビゲーションに表示される内容を選択します。';
	@override String get libraryHint => 'ポスターのサイズ、ラベル、監視インジケーターを調整します。';
	@override String get advancedPlayback => 'プレーヤー エンジンとストリーミング';
	@override String get advancedPlaybackHint => 'プレーヤー、ビデオ出力、ストリーミング、および高度な再生の選択肢。';
	@override String get advancedTools => '診断とバックアップ';
	@override String get advancedToolsHint => 'ログ、トラブルシューティング、設定のバックアップとリセット。';
	@override String get themePreview => 'テーマのプレビュー';
	@override String get libraryPreview => 'ライブラリのプレビュー';
	@override String get homePreview => 'ホームプレビュー';
	@override String get homePreviewStyle => 'ホームのプレビュースタイル';
	@override String get subtitlePreview => '字幕プレビュー';
	@override String get subtitleSample => '字幕は次のようになります。';
	@override String get previewPlaceholder => 'あなたのアートワークがここに表示されます';
	@override String get posterSize => 'ポスターサイズ';
	@override String get serverRecommendations => 'サーバーからのホームの推奨事項';
	@override String get tvLayout => 'TV レイアウトを使用する';
	@override String get hardwareDecode => 'ハードウェアビデオデコーディングを使用する';
	@override String get serverNames => 'ホーム行にサーバー名を表示する';
	@override String get settingsSaved => '変更は自動的に保存されます。';
	@override String get morePlayback => '高度な再生';
	@override String get screenDisplay => '映像と音声';
	@override String get engine => 'プレーヤーエンジン';
	@override String get network => 'ストリーミングとネットワーク';
	@override String get performance => 'パフォーマンス';
	@override String get simpleAudio => '言語と字幕の表示';
}

// Path: settingsRedesign
class _Translations$settingsRedesign$ja extends Translations$settingsRedesign$en {
	_Translations$settingsRedesign$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get themeEffects => 'テーマとエフェクト';
	@override String get libraryLayout => 'ライブラリレイアウト';
	@override String get posterInformation => 'ポスター情報';
	@override String get libraryBehavior => 'ライブラリの動作';
	@override String get appearanceHint => 'Lurokaの見た目、レイアウト、動作をカスタマイズします。';
	@override String get livePreview => 'ライブプレビュー';
	@override String get previewHint => '現在の設定でライブラリがどう表示されるか確認できます。';
	@override String get showLiveTv => 'Live TVを表示';
	@override String get showLiveTvHint => '接続済みサーバーが対応している場合、ナビゲーションにLive TVを表示します。サーバーは変更されません。';
	@override String get aboutTagline => 'あなたのメディア。あなたの空間。';
	@override String get aboutDescription => 'LurokaはPlex、Jellyfin、Embyのライブラリを、スマホ、TV、デスクトップ向けのシネマティックプレーヤーにまとめます。';
	@override String get aboutFeatures => 'ライブラリの閲覧、映画やシリーズの再開、プロファイルのカスタマイズ、ダウンロード、一緒に視聴。互換性のあるサーバーでLive TVも利用できます。';
	@override String get services => 'あなたの世界をつなげる';
	@override String get updateSource => 'アップデートソース';
	@override String get updateSourceHint => 'LurokaリリースフィードのHTTPSアドレス。配布者がアプリ内で事前設定できます。';
	@override String get updateNotConfigured => 'このビルドでは自動アップデートが設定されていません。';
	@override String get downloadInstall => 'ダウンロードしてインストール';
	@override String get installUpdate => 'アップデートをインストール';
	@override String get downloading => 'アップデートをダウンロード中…';
	@override String get downloadFailed => 'アップデートのダウンロードまたは検証ができませんでした。もう一度お試しください。';
	@override String get installPermission => 'Androidの設定でLurokaによるアップデートのインストールを許可し、戻ってから「アップデートをインストール」を選択してください。';
	@override String get updateReady => 'ダウンロードを検証済み。インストール準備完了。';
	@override String get releaseNotes => 'リリースノート';
	@override String get invalidFeed => '有効なHTTPSアップデートフィードのアドレスを入力してください。';
}

// Path: onboarding
class _Translations$onboarding$ja extends Translations$onboarding$en {
	_Translations$onboarding$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get privateQr => 'Luroka の非公開 QR コード';
	@override String get serverType => 'サーバーの種類';
	@override String get signInAndSend => 'サインインして送信';
	@override String get connectionSent => '接続情報を送信しました。テレビで設定を完了してください。';
	@override String get usePhoneServer => 'このスマートフォンのサーバーを使う';
	@override String get tvSession => 'テレビ用に別のセッションを作成するには、パスワードを入力してください。';
	@override String get chooseLibraries => 'ライブラリを選択';
	@override String get deferAll => '後で選択する場合、アクセス可能なライブラリのうち非表示でないものが表示されます。';
	@override String get deferSelection => '後で選択する場合、新しいライブラリは保存済みの選択に自動で追加されません。';
	@override String get scanHint => 'スマートフォンの Luroka で QR コードを読み取ります。';
	@override String nearbyHint({required Object product}) => 'ネットワーク上の ${product} サーバーを探します。';
	@override String get manualHint => 'URL または IP アドレスを入力します。';
	@override String get displaySound => '表示とサウンド';
	@override String get sideMenu => 'サイドメニューを表示';
	@override String progress({required Object step, required Object total}) => 'ステップ ${step} / ${total}';
	@override String get restoreBackup => 'バックアップを復元';
	@override String get method => '接続方法を選んでください';
	@override String get nearby => 'ローカルサーバーを検索';
	@override String get noNearby => '近くにサーバーが見つかりません。';
	@override String get removeServer => 'サーバーを削除';
	@override String get removeTitle => 'サーバーを削除しますか？';
	@override String removeMessage({required Object profile, required Object server}) => 'プロフィール「${profile}」から「${server}」を削除しますか？ このプロフィールでこのサーバーからダウンロードしたファイルも削除される場合があります。他のプロフィールは引き続きアクセスできます。';
	@override String get newServer => '新しく接続';
	@override String get connectStep => '01 · 接続';
	@override String get connectTitle => 'Lurokaへようこそ';
	@override String get connectHint => 'メディアサーバーを選択してください。';
	@override String get serverAddressHint => 'サーバーアドレスを入力するか、ネットワーク上で検出されたサーバーを選択してください。';
	@override String get serverSignInHint => 'サーバーのユーザー名とパスワードでライブラリに接続します。';
	@override String get serverAddressTitle => 'サーバーアドレス';
	@override String get serverAccountTitle => 'サーバーアカウント';
	@override String get plexHomeTitle => 'Plex Homeユーザーを選択';
	@override String get plexHomeHint => '使用するライブラリを持つPlexユーザーを選択してください。次にLurokaプロファイルを設定します。';
	@override String get chooseService => 'サービスを選択';
	@override String get profileStep => '02 · プロフィール';
	@override String get profileTitle => 'プロフィールを作成';
	@override String get profileHint => 'Lurokaプロファイルの名前とアバターを選んでください。接続済みのアカウントはそのままです。';
	@override String get readyStep => '03 · 視聴準備完了';
	@override String get readyTitle => 'もう少しで完成です。';
	@override String get readyHint => 'サービスをまとめたり、他の人の分も用意できます。後からいつでも設定できます。';
	@override String get addService => '別のサービスを接続';
	@override String get editProfile => '名前とアバターを編集';
	@override String get connected => '接続完了';
	@override String get backToProfile => 'プロフィールに戻る';
	@override String get showOtherPlexHome => '他のPlex Homeメンバーを表示';
	@override String get showOtherPlexHomeHint => 'デフォルトはオフです。あなたのLurokaプロファイルと使用したPlex Homeメンバーは引き続き表示されます。オンにすると他のメンバーを選択できます。';
}

// Path: household
class _Translations$household$ja extends Translations$household$en {
	_Translations$household$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'あなたのLurokaハウスホルド';
	@override String get welcome => 'Lurokaをあなたらしく';
	@override String get welcomeHint => '最初のアカウントが接続されました。視聴を始める前にプロフィールをカスタマイズしたり、他の人を追加しましょう。';
	@override String get profiles => 'プロフィール＆ハウスホルド';
	@override String get manageHint => '人物の追加、画像の変更、各プロフィールの接続を管理します。';
	@override String get addProfile => 'Lurokaプロフィールを追加';
	@override String get addHint => '各人が自分のPlex、Emby、Jellyfinログインを接続できます。そのプロフィールに追加された接続だけが表示されます。';
	@override String get sharedHint => '別のプロフィールの接続を再利用すると、そのサーバーユーザーの視聴済みステータスと再生進捗が共有されます。独立した視聴履歴には別のログインを選択してください。';
	@override String get personalise => 'プロフィールをカスタマイズ';
	@override String get changePicture => 'プロフィール画像を変更';
	@override String get pictureHint => 'Lurokaアバターまたは写真を選択してください。これはこのデバイス上の画像のみを変更し、サーバーアカウントには影響しません。';
	@override String get serverPicture => 'サーバー画像／イニシャルを使用';
	@override String get choosePhoto => '写真を選択';
	@override String get photoHint => 'JPEG、PNG、またはその他の対応形式、最大10MB。写真はリサイズされてこのデバイスに保存されます。';
	@override String get pictureSaved => 'プロフィール画像を更新しました';
	@override String get pictureFailed => 'プロフィール画像を更新できませんでした。10MB以下の対応画像をお試しください。';
	@override String get saveFailed => 'プロフィール設定を保存できませんでした。もう一度お試しください。';
	@override String get startWatching => '視聴を開始';
	@override String get manageProfiles => 'プロフィールの管理または切り替え';
	@override String get addLater => '後で設定 → プロフィール＆ハウスホルドから他の人を追加できます。';
	@override String get connectionRequired => 'このプロフィールの設定を完了するにはサーバー接続を追加してください。';
	@override String get mountain => '山';
	@override String get orbit => '探検家';
	@override String get waves => '海';
	@override String get blossom => '花';
	@override String get lightning => '稲妻';
	@override String get moon => '月';
	@override String get avatarGallery => 'アバターを選択';
	@override String get avatarIllustrationHint => 'オリジナルのイラストポートレート、子供や動物の仲間';
	@override String get avatarPortraitSunrise => 'サンライズポートレート';
	@override String get avatarPortraitMeadow => '草原の肖像画';
	@override String get avatarPortraitBerry => 'ベリーのポートレート';
	@override String get avatarPortraitGolden => '黄金の肖像画';
	@override String get avatarPortraitIndigo => '藍色のポートレート';
	@override String get avatarPortraitOcean => 'オーシャンポートレート';
	@override String get avatarKidArtist => '小さなアーティスト';
	@override String get avatarKidSkater => '小さなスケーター';
	@override String get avatarCat => '好奇心旺盛な猫';
	@override String get avatarDog => '陽気な犬';
	@override String get avatarPanda => 'パンダ';
	@override String get avatarOwl => 'フクロウ';
	@override String get avatarFox => 'キツネ';
	@override String get avatarDinosaur => '恐竜';
	@override String get avatarRobot => 'ロボット';
}

// Path: detailComposition
class _Translations$detailComposition$ja extends Translations$detailComposition$en {
	_Translations$detailComposition$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get startOver => '最初から';
	@override String get seriesCast => 'シリーズのキャスト';
	@override String get streamingQuality => 'ストリーミング品質…';
	@override String get trailer => '予告編';
	@override String get manageMedia => 'メディアを管理…';
	@override String get playbackOptions => '再生オプション…';
	@override String get moreActions => 'その他のアクション';
	@override String get watched => '視聴済み';
	@override String get unwatched => '未視聴';
	@override String endsAt({required Object time}) => '${time}に終了';
	@override String get automatic => '自動';
	@override String get usePreferences => '再生設定を使用';
	@override String get mediaInformation => 'メディア情報';
	@override String get fullFileInformation => '完全なファイル情報';
	@override String get castAndCrew => 'キャスト＆クルー';
}

// Path: kids
class _Translations$kids$ja extends Translations$kids$en {
	_Translations$kids$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get serverAccount => 'サーバーとアカウント';
	@override String get serverAccountHint => 'このプロフィールで映画や番組を視聴する接続先を選びます。';
	@override String get useCurrentAccount => '現在のアカウントを使う';
	@override String get currentAccountHint => '視聴の進み具合があなたのプロフィールと共有される場合があります。';
	@override String get differentAccountHint => '次の手順でログインするか、保存済みの接続を選びます。';
	@override String get continueToConnection => '接続設定に進む';
	@override String get createProfile => 'プロフィールを作成';
	@override String get manageConnections => '接続を管理';
	@override String get approvedOnly => '承認済みの作品のみ';
	@override String get approvedOnlyHint => '映画または番組を開き、その他 → キッズ向けに承認 を選択してください。年齢とライブラリの制限は引き続き適用されます。リストの新着作品は自動で承認されません。';
	@override String get approvedTitles => '承認済みの作品';
	@override String get approveForKids => 'キッズ向けに承認';
	@override String get watchAgain => 'もう一度見る';
	@override String get myFavorites => 'お気に入り';
	@override String get newEpisodesOfMyShows => 'お気に入りの番組の新着エピソード';
	@override String get parentList => '保護者が選んだMDBList';
	@override String get parentListHint => 'キッズホームに表示するリストを選んでください。このプロフィールで許可された作品のみ表示されます。';
	@override String get allLibrariesHint => '新しい映画・テレビ番組のライブラリも含まれます。特定のライブラリを選ぶには、この設定をオフにしてください。';
	@override String get appearanceSection => '外観';
	@override String get disableParentPin => '保護者PINをオフにする';
	@override String get disableParentPinConfirm => 'すべてのキッズプロフィールの保護者PINをオフにしますか？子どもは保護されていないプロフィールに切り替え、視聴時間の制限を回避できるようになります。プロフィールPINは引き続き有効です。';
	@override String get discardAction => '変更を破棄';
	@override String get discardMessage => '変更は保存されていません。';
	@override String get discardTitle => '変更を破棄しますか？';
	@override String get editorTitle => 'キッズプロフィール設定';
	@override String libraryCount({required Object count}) => '選択したライブラリ：${count}';
	@override String get moreSection => 'その他';
	@override String get pinChoice => '保護者PINを使う';
	@override String get pinChoiceHint => '推奨。保護者PINがない場合、子どもは保護されていないプロフィールに切り替えてキッズ設定を変更できます。また、プロフィールを切り替えて視聴時間の制限を回避できます。';
	@override String get pinDifference => '保護者PINはキッズ設定を保護します。プロフィールPINは個々のプロフィールを保護します。キッズプロフィールを離れる際に保護者PINを要求するかは別途設定します。';
	@override String get pinDisabledWarning => '保護者PINがない場合、子どもはキッズプロフィールを離れて保護されていないプロフィールを利用できます。プロフィールの切り替えで視聴時間の制限を回避できます。各プロフィールのPINは引き続き有効です。';
	@override String get profileSection => 'プロフィール';
	@override String get timeLimitNoPinHint => '視聴時間を管理するにはプロフィールを切り替えてください。保護者PINがない場合、誰でも保護されていないプロフィールに切り替えられます。';
	@override String get watchSection => '視聴できるコンテンツ';
	@override String get timeLimits => 'スクリーンタイムの制限';
	@override String get dailyWatchLimit => '毎日の総視聴時間';
	@override String get dailyWatchLimitHint => 'このデバイスでのビデオ再生を毎日制限します。';
	@override String get noTimeLimit => '制限なし';
	@override String minutesLimit({required Object minutes}) => '${minutes} 分';
	@override String get bedtime => '就寝時間';
	@override String get bedtimeHint => 'この時間帯にこのプロファイルを使用するには、親 PIN が必要です。';
	@override String get bedtimeStart => '就寝時間が始まります';
	@override String get bedtimeEnd => '就寝時間が終了';
	@override String get timeLimitReached => '今日の視聴時間は終​​了です';
	@override String get bedtimeReached => '就寝時間です';
	@override String get timeLimitParentHint => 'このセッションを続行するには、保護者に PIN を入力するよう依頼してください。';
	@override String get parentUnlock => '親のロック解除';
	@override String get backupProfile => '子供プロフィールをバックアップ';
	@override String get backupExplain => 'このプロフィールの保存済みの名前、キャラクター、制限、外観、視聴除外をバックアップします。保護者PIN、サーバーログイン、ダウンロード、サーバー側の再生進捗は含まれません。';
	@override String get saveBackupFile => 'バックアップファイルを保存';
	@override String get copyBackup => 'バックアップテキストをコピー';
	@override String backupSaved({required Object path}) => '子供プロフィールのバックアップを${path}に保存しました';
	@override String get backupCopied => '子供プロフィールのバックアップをコピーしました';
	@override String get backupFailed => '子供プロフィールのバックアップを保存できませんでした。もう一度お試しください。';
	@override String get restoreProfile => '子供プロフィールを復元';
	@override String get chooseBackupFile => 'バックアップファイルを選択';
	@override String get pasteBackup => 'バックアップテキストを貼り付け';
	@override String get backupText => '子供プロフィールバックアップJSON';
	@override String get pasteFromClipboard => 'クリップボードから貼り付け';
	@override String get restoreReview => '復元された設定を確認し、保存をタップして現在のサーバー接続で新しい子供プロフィールを作成します。既存のプロファイルは上書きされません。ライブラリの選択と視聴除外は同じサーバー／ライブラリIDのみ一致します。';
	@override String get restoreInvalid => 'これは有効な対応済み子供プロフィールのバックアップではありません。Lurokaの子供プロフィールJSONバックアップを選択してください。';
	@override String get deleteProfile => '子供プロフィールを削除';
	@override String deleteExplain({required Object name}) => '${name}をLurokaから削除しますか？ローカル設定、ダウンロード、視聴除外が削除されます。サーバーアカウントとサーバー側の履歴は残ります。後で復元したい場合は先にバックアップを作成してください。';
	@override String get profileDeleted => '子供プロフィールを削除しました';
	@override String get allowedLibraries => '許可されたライブラリ';
	@override String get unavailableLibrary => '以前に選択したライブラリ（現在利用不可）';
	@override String get allLibraries => '接続済みのすべての映画・TVライブラリを許可';
	@override String get librariesExplain => 'オフにすると特定のライブラリを選択できます。選択したライブラリ内でも年齢制限とアニメーションルールが適用されます。選択を使用している場合、新しいライブラリは自動的に追加されません。';
	@override String get librariesUnavailable => '映画またはTVライブラリが読み込まれていません。サーバーに接続してライブラリを開き、ここに戻って選択してください。';
	@override String get noLibrariesSelected => 'ライブラリが選択されていません：この子供はタイトルを表示できません。';
	@override String get animationOnly => 'アニメーションのみ';
	@override String get animationExplain => 'サーバーでアニメーションジャンルがタグ付けされたタイトルのみ表示します。これは年齢制限の代わりにはなりません：アニメーションは大人向けの場合もあります。ジャンルメタデータがないものは非表示になります。';
	@override String get allowUnrated => '年齢区分のないタイトルを許可';
	@override String get unratedExplain => 'デフォルトはオフです。有効にすると、ライブラリとアニメーションのルールで許可された場合、区分がないまたは未評価の作品が表示されることがあります。年齢による適合性は確認できません。年齢制限を超える既知の区分と未認識の区分は引き続き非表示になります。';
	@override String get whoIsWatching => '誰が見てる？';
	@override String get chooseAdventure => '小さな世界、大きな冒険。';
	@override String get chooseProfile => 'あなたの場所を選ぼう。映画の夜にしよう。';
	@override String welcome({required Object name}) => 'こんにちは、${name}さん！';
	@override String welcomeOlder({required Object name}) => '次の素晴らしい物語へ、${name}。';
	@override String get homeSubtitle => '大きな冒険。小さな発見。全部あなたのために。';
	@override String get homeSubtitleOlder => '新しいお気に入りを見つけよう。続きから始めよう。';
	@override String get featured => '今日の大きな冒険';
	@override String get featuredOlder => 'スポットライト';
	@override String get moreInfo => '詳細';
	@override String get movies => '映画';
	@override String get shows => 'テレビ番組';
	@override String get profiles => 'プロフィール';
	@override String get adultBadge => '大人';
	@override String get avatar => 'キャラクターを選ぼう';
	@override String get avatarExplorer => '宇宙探検家';
	@override String get avatarFox => 'キツネ';
	@override String get avatarDinosaur => '恐竜';
	@override String get avatarRobot => 'ロボット';
	@override String get avatarChildArtist => '小さなアーティスト';
	@override String get avatarChildSkater => '小さなスケーター';
	@override String get avatarSunrisePerson => 'サンライズポートレート';
	@override String get avatarOceanPerson => 'オーシャンポートレート';
	@override String get avatarCat => '好奇心旺盛な猫';
	@override String get avatarDog => '陽気な犬';
	@override String get avatarPanda => 'パンダ';
	@override String get avatarOwl => 'フクロウ';
	@override String get avatarBear => 'クマ';
	@override String get continueAdventure => '冒険を続ける';
	@override String get freshStories => '発見待ちの新しい物語';
	@override String get yourMovies => '映画タイムのお気に入り';
	@override String get yourShows => 'もう1話';
	@override String get emptyHint => 'サーバーに許可された年齢区分のタイトルがあると、新しい冒険がここに表示されます。';
	@override String get title => 'Luroka キッズ';
	@override String get addProfile => '子供プロフィールを追加';
	@override String get parentalControls => 'ペアレンタルコントロール';
	@override String get parentPin => '保護者PIN';
	@override String get setParentPin => '保護者PINを設定';
	@override String get changeParentPin => '保護者PINを変更';
	@override String get pinExplain => 'このPINは、このデバイスの大人用プロフィールとペアレンタルコントロールを保護します。';
	@override String get name => '子供の名前';
	@override String get ageGroup => '許可される年齢区分';
	@override String get allAges => '全年齢 · G、TV-Y、TV-G、U';
	@override String get age7 => '7歳まで · PG、TV-PG、TV-Y7も含む';
	@override String get age12 => '12歳まで · 12と12Aも含む';
	@override String get age16 => '16歳まで · PG-13、TV-14、15と16も含む';
	@override String get ratingExplain => '年齢制限を超えるタイトルと未認識の区分は非表示になります。区分のないタイトルは、下で許可しない限り非表示になります。未評価のエピソードは承認されたシリーズの区分を引き継ぐことがあります。区分はサーバーのメタデータに依存します。';
	@override String get theme => 'キッズ外観';
	@override String get themeExplain => 'このプロファイルがアクティブなとき、カラフルなテーマを使用します。';
	@override String get sharedLogin => '既存のサーバーログインを使用します。Plex/Embyの進捗と視聴済みステータスは共有されたままです。制限と子供プロフィールはこのデバイスに保存されます。';
	@override String get hideWatched => '子供の視聴を「続きを見る」から隠す';
	@override String get hideExplain => 'このデバイスで子供プロフィールが再生した映画やシリーズ全体を隠します。ライブラリから削除したりサーバーの履歴を変更することはありません。';
	@override String get clearHistory => '子供の視聴除外をリセット';
	@override String get historyReset => '子供の視聴除外をリセットしました';
	@override String get blocked => 'このタイトルはこの子供プロフィールでは利用できません。';
	@override String get switchProfile => 'プロフィールを切り替える';
	@override String get manageFromAdult => '設定を管理するには大人のプロフィールに切り替えてください。';
	@override String get noConnections => '子供プロフィールを追加する前に、大人のプロフィールにサーバーを接続してください。';
	@override String get created => '子供プロフィールを作成しました';
	@override String get updated => '子供プロフィールを更新しました';
	@override String get saveFailed => 'ペアレンタルコントロールを保存できませんでした。もう一度お試しください。';
	@override String get kidsBadge => 'キッズ';
}

// Path: lurokaDiscovery
class _Translations$lurokaDiscovery$ja extends Translations$lurokaDiscovery$en {
	_Translations$lurokaDiscovery$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get setupIntro => 'アカウントなしで作品を探せます。週間トレンドを見るには TMDb を接続してください。';
	@override String get enterKeyManually => 'キーを手動で入力';
	@override String get keyHelp => 'themoviedb.org/settings/api の API キーまたは読み取りアクセストークンを使用してください。この端末に保存されます。';
	@override String get title => '探す';
	@override String get chooseLibraryHint => '探索するライブラリを選択';
	@override String get chooseCopyHint => '複数のライブラリで利用可能です。希望のコピーを選択してください。';
	@override String get weeklyMovies => '今週のトレンド映画 · TMDb';
	@override String get weeklyShows => '今週のトレンドシリーズ · TMDb';
	@override String get weeklyLibrary => '今週のトレンド · ライブラリ内';
	@override String get popularLibrary => '人気 · ライブラリ内 · Cinemeta';
	@override String get publicFeedError => 'Cinemeta Discoverは現在利用できません。もう一度お試しください。';
	@override String get oscars => 'アカデミー賞 · 作品賞受賞作';
	@override String get imdb100 => 'IMDb Top 100映画 · 2026年9月時点';
	@override String get imdbTv100 => 'IMDb Top 100シリーズ · 2026年9月時点';
	@override String get emmyComedy => 'エミー賞 · コメディシリーズ受賞作 · 1971–2026';
	@override String get emmys => 'エミー賞 · ドラマシリーズ受賞作 · 1966–2026';
	@override String get bafta => 'BAFTA · 最優秀作品賞受賞作';
	@override String get cannes => 'カンヌ · パルム・ドール受賞作';
	@override String get awardsNote => '受賞コレクションにはアカデミー作品賞の歴史、エミーのドラマ/コメディ受賞作、拡張されたBAFTA/カンヌのセレクションが含まれます。複数回受賞したタイトルは1回だけ表示されます。所属は受賞カテゴリーの歴史とWikidataの事実に基づきます。IMDb Top 100映画/シリーズリストはmmdju/imdb-top250-apiの2026年9月のチャートスナップショットを保持しています。表示中のオンラインライブラリ内の一致のみが表示され、コレクションのサイズはライブラリの利用可能性に依存します。';
	@override String get attribution => '公開人気リスト、メタデータ、IMDb評価はCinemeta が提供しています。そのPopularリストは週間視聴チャートではありません。この製品はTMDB APIを使用していますが、TMDBの承認や認証を受けていません。オプションのTMDb週間トレンドはTMDbの関心を反映したものであり、視聴数ではありません。評価にはソースのラベルが保持されます。';
	@override String get tmdbSettings => 'Discoverソース';
	@override String get setupDescription => 'Cinemeta Discoverはアカウントなしですぐに使えます：人気の映画やシリーズ、IMDb評価、受賞作。オプションで、themoviedb.org/settings/apiのAPIキーまたはAPI Read Access Tokenを使用してTMDbを接続すると週間トレンドが利用できます。認証情報はこのデバイスに保存されます。';
	@override String get apiKey => 'TMDb APIキー / Read Access Token';
	@override String get connect => 'TMDbを接続';
	@override String get connecting => '接続中…';
	@override String get connected => 'TMDb接続済み · 週間トレンドと受賞が有効';
	@override String get builtInKeyNote => 'Lurokaの内蔵共有TMDbキーを使用しています。下に無料の自分のキーを追加すると、専用のレート制限と完全なコントロールが得られます。';
	@override String get disconnect => 'TMDbを切断';
	@override String get invalidKey => 'TMDbを検証できませんでした。認証情報とインターネット接続を確認してください。';
	@override String get feedError => 'TMDb Discoverは現在利用できません。もう一度お試しください。';
	@override String get allTitles => 'すべてのタイトル';
	@override String get available => 'ライブラリ内';
	@override String get checking => 'ライブラリを確認中…';
	@override String get availabilityUnknown => '一部のライブラリを確認できませんでした。更新を試してください。';
	@override String get noAvailable => '確認したライブラリに一致するタイトルは見つかりませんでした。';
	@override String get sourceInfo => '週間トレンド＆選択された受賞作 · TMDb';
	@override String get configure => 'Discover設定';
	@override String get filterOwned => 'マイライブラリ内';
	@override String get statusRetry => 'Seerrを確認できませんでした · 再試行';
}

// Path: app
class _Translations$app$ja extends Translations$app$en {
	_Translations$app$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Luroka';
}

// Path: appIcon
class _Translations$appIcon$ja extends Translations$appIcon$en {
	_Translations$appIcon$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'アプリアイコン';
	@override String get defaultIcon => 'デフォルト';
	@override String get current => '現在のアイコン';
	@override String get locked => 'Supporter特典';
	@override String get lockedHint => '代替アイコンはSupporter特典です。';
	@override String get changeFailed => 'アプリアイコンを変更できませんでした';
	@override String get launcherHint => 'Lurokaを終了すると、新しいアイコンがホーム画面に表示されます。';
	@override String get tvLauncherHint => 'Lurokaを終了すると新しいバナーが表示されます。Android TVはTVを再起動するまで古いものを表示し続けることがあります。';
	@override late final _Translations$appIcon$names$ja names = _Translations$appIcon$names$ja._(_root);
}

// Path: auth
class _Translations$auth$ja extends Translations$auth$en {
	_Translations$auth$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get plexQrSignIn => 'QRコードでPlexにログイン';
	@override String get setUpWithPhone => 'スマートフォンで設定';
	@override String get loadingRestoredData => '復元したプロフィールと接続を読み込んでいます…';
	@override String get loadingRestoredDataFailed => '復元したデータを読み込めませんでした。再試行するか、Lurokaを開き直してください。';
	@override String get connectTv => 'テレビを接続';
	@override String get restoreEncryptedBackup => '暗号化されたバックアップを復元';
	@override String get restoreCloudBackup => 'クラウドバックアップを復元';
	@override String get saveEncryptedBackup => '暗号化されたバックアップを保存';
	@override String get backupSaved => 'バックアップを保存しました';
	@override String get createEncryptedBackup => '暗号化されたバックアップを作成';
	@override String get confirmBackupPassword => 'パスワードを確認';
	@override String get enterBackupPassword => 'パスワードを入力してください。';
	@override String get confirmBackupPasswordError => 'パスワードを入力し、確認してください。';
	@override String get restoreBackupAction => '復元';
	@override String get backupCreateInstructions => 'プロフィール、サーバーのログイン情報、ローカルの視聴データが含まれます。復元に必要なため、パスワードを安全に保管してください。';
	@override String get backupRestoreInstructions => 'このバックアップの作成に使用したパスワードまたはクラウド復元コードを入力してください。復元には空のプロフィールデータベースが必要です。';
	@override String get backupCreateFailed => '暗号化されたバックアップを作成できませんでした。';
	@override String get backupRestoreFailed => 'バックアップを復元できませんでした。パスワードを確認し、空のインストールでお試しください。';
	@override String get recoveryCodeStep => 'ステップ2/3：復元コードを保存';
	@override String get backupNotUploaded => 'まだアップロードされていません。復元する前にステップ3を完了し、クラウドバックアップの作成完了を確認してください。';
	@override String get recoveryCodeSavedContinue => 'コードを保存しました — 続行';
	@override String get recoveryCodeSaveFile => 'コードをファイルに保存';
	@override String get recoveryCodeShowQr => 'QRコードを表示';
	@override String get recoveryCodeHideQr => 'QRコードを非表示';
	@override String get recoveryCopied => '復元コードをコピーしました。他人に見られない場所に保存してください。';
	@override String get recoveryCopyFailed => '復元コードをコピーできませんでした。';
	@override String get recoverySaveDialog => '復元コードを安全に保存';
	@override String get recoverySaved => '復元コードを保存しました。ファイルを他人に見られないようにしてください。';
	@override String get recoverySaveFailed => '復元コードを保存できませんでした。代わりにコピーしてください。';
	@override String get cloudRestoreApplyFailed => 'バックアップはダウンロードされましたが、この端末に復元できませんでした。再試行するか、サポートにお問い合わせください。';
	@override String get cloudBackupNotFound => 'このコードに対応するクラウドバックアップが見つかりません。元の端末でステップ3を完了し、バックアップの作成完了を確認してください。そのバックアップ用に保存したコードを使用しているか確認してください。バックアップが期限切れか削除された可能性もあります。';
	@override String get cloudBackupConnectionFailed => 'バックアップサービスに接続できませんでした。インターネット接続を確認して再試行してください。';
	@override String get cloudBackupInvalidFormat => '復元コードまたはバックアップ形式を読み取れませんでした。コード全体を確認して再試行してください。';
	@override String get cloudClockError => 'バックアップの期限と端末の時刻が一致しません。日付と時刻の自動設定を確認して再試行してください。';
	@override String get cloudServiceResponseError => 'バックアップサービスから無効な応答がありました。後でもう一度お試しください。';
	@override String get cloudCodeInvalid => '復元コードが不完全または無効です。lrb1- を含むコード全体を入力してください。';
	@override String get cloudContentsInvalid => 'バックアップは見つかりましたが、このバージョンの Luroka では読み取れません。';
	@override String get recoveryQrPhoto => '保存したバックアップのQR画像を選択';
	@override String get recoverySent => 'コードを送信しました。テレビでバックアップを確認してください。';
	@override String get recoveryUseBrowser => 'このブラウザで復元';
	@override String get cloudReview => 'バックアップを確認';
	@override String get cloudIncludesConnections => '保存済みの接続を含みます。';
	@override String get cloudEmptyTitle => '空のインストールに復元';
	@override String get cloudEmptyBody => 'クラウドバックアップは既存のプロフィールや接続と統合できません。空のインストールの開始画面で「クラウドバックアップを復元」を選び、復元コードを入力してください。';
	@override String get cloudServiceBusy => 'バックアップサービスが混み合っています。少し待ってから再試行してください。';
	@override String get cloudStepChoose => 'ステップ1/3：プロフィールを選択';
	@override String get cloudStepUpload => 'ステップ3/3：バックアップをアップロード';
	@override String get cloudUploadUncertainTitle => 'アップロード状態は不明です';
	@override String get cloudUploadUncertain => 'アップロードを確認できませんでした。完了している可能性があります。復元コードを保管し、この画面から再試行して同じバックアップを確認してください。';
	@override String get cloudUploadFailedTitle => 'バックアップは未アップロードです';
	@override String get cloudUploadFailed => 'バックアップはアップロードされませんでした。選択内容を確認して再試行してください。';
	@override String get cloudBackupOpenFailed => 'バックアップを開けませんでした。復元コードを確認して再試行してください。';
	@override String get cloudBackupSelectProfiles => '含めるプロフィールを選択してください。バックアップはアップロード前に暗号化され、90日間利用できます。';
	@override String get cloudBackupIncludeLogins => '保存済みのサーバーと連携サービスのログイン情報を含める';
	@override String get cloudBackupLoginsWarning => '再接続しやすいよう、リンクされたPlexアカウントやその他の保存済みログイン情報を含めます。復元コードを持つ人はそれらを使用できる可能性があります。';
	@override String get cloudBackupNoLogins => 'ログイン情報を含めない場合、復元後にサーバーへ再接続する必要があります。';
	@override String get pairingHttpPhoneTitle => 'このサーバーでHTTPを使用しますか？';
	@override String get pairingHttpPhoneWarning => 'サーバーのログイン情報とメディア通信は暗号化されません。ネットワーク上の第三者に読み取られる可能性があります。HTTPSを推奨します。Lurokaの転送は暗号化されたままです。';
	@override String get pairingHttpTvTitle => '暗号化されていないサーバーを使用しますか？';
	@override String get pairingHttpTvWarning => 'スマートフォンでHTTPが選択されました。このネットワーク上の第三者にテレビのアクセストークンやメディア通信を読み取られる可能性があります。信頼できるネットワークでのみ使用してください。HTTPSを推奨します。';
	@override String get pairingUseHttp => 'HTTPを使用';
	@override String get pairingTvTitle => 'スマートフォンでJellyfinまたはEmbyに接続';
	@override String pairingIntegrationTitle({required Object name}) => 'スマートフォンで ${name} を設定';
	@override String pairingScanIntegration({required Object section, required Object scan}) => 'スマートフォンで Luroka の設定 → ${section} → ${scan} を開きます。コードの有効期限は 5 分です。';
	@override String get pairingPhoneIntro => 'リモコンで文字を入力せずにメディアサーバーや連携サービスを設定できます。テレビのコードを読み取り、数字を照合してください。';
	@override String get pairingIntegrationHint => '設定はテレビ用に暗号化されています。テレビで内容を確認して設定を完了してください。';
	@override String get pairingFinishOnTv => '接続情報を送信しました。テレビで設定を完了してください。';
	@override String get pairingUsernameOrEmail => 'ユーザー名またはメールアドレス';
	@override String get pairingSeerrOptional => 'URL のみ送る場合は、ログイン欄を両方とも空にしてください。';
	@override String get pairingIntegrationInvalid => '入力内容を確認して、もう一度お試しください。';
	@override String get pairingSeerrHttpWarning => 'テレビから暗号化されていない接続で Seerr のパスワードが送信されます。信頼できるネットワークでのみ続行してください。';
	@override String get pairingScanInvitation => 'スマートフォンでスキャンしてください。招待は5分後に期限切れになります。';
	@override String get pairingWaitForPhone => 'スマートフォンの接続を待っています…';
	@override String get pairingComparePhone => 'このコードをスマートフォンのコードと比較してください：';
	@override String get pairingConfirmOnPhone => 'コードが一致する場合は、スマートフォンで確認してください。';
	@override String get pairingAdultOnly => 'ペアリングは大人のプロフィールからのみ利用できます。';
	@override String get pairingProfileChanged => 'プロフィールへのアクセスが変更されたため、ペアリングをキャンセルしました。';
	@override String get pairingServiceUnavailable => 'ペアリングサービスを利用できません。再試行するか、サーバーを手動で入力してください。';
	@override String get pairingExpired => 'ペアリングの期限が切れたか、中断されました。最初からやり直してください。';
	@override String get pairingVerifyFailed => 'サーバーとアカウントを確認できませんでした。ペアリングをやり直してください。';
	@override String get pairingScanOrPaste => 'テレビのコードをスキャンするか、招待を貼り付けてください。';
	@override String get pairingScanTv => 'テレビのコードをスキャン';
	@override String get pairingTvInvitation => 'テレビの招待';
	@override String pairingCheckTvCode({required Object code}) => 'テレビに同じコードが表示されていることを確認してください：${code}';
	@override String get pairingCodesMatch => 'コードが一致';
	@override String get recoveryCodeLabel => '復元コード';
	@override String get recoveryCodeScan => '復元コードをスキャン';
	@override String get pairingRecoveryInstructions => '保存した復元コードをスキャンするか貼り付けてください。テレビ向けに暗号化されます。';
	@override String get pairingSendTv => 'テレビに送信';
	@override String get pairingServerLoginHint => 'サーバーにログインしてください。パスワードはLurokaではなく、そのサーバーに送信されます。';
	@override String get recoveryCodeWarning => 'バックアップの復元または削除にはこのコードが必要です。コードを持つ人は誰でもバックアップにアクセスできます。紛失した場合、Lurokaでは復元できません。';
	@override String get recoveryCodePrivateFile => 'コードは他人に見られない場所にのみコピーまたは保存してください。保存されたコードファイルは暗号化されません。';
	@override String get recoveryCodePhoneInstructions => 'このコードのコピーを安全に保管してください。スマートフォンで復元するには、Lurokaのクラウドバックアップ復元を開き、復元コードのスキャンを選んでください。';
	@override String get signInWithPlex => 'Plexでサインイン';
	@override String get showQRCode => 'QRコードを表示';
	@override String get authenticate => '認証';
	@override String get authenticationTimeout => '認証がタイムアウトしました。もう一度お試しください。';
	@override String get scanQRToSignIn => 'このQRコードをスキャンしてサインイン';
	@override String get waitingForAuth => '認証を待っています…\nブラウザでサインインしてください。';
	@override String get useBrowser => 'ブラウザを使用';
	@override String get or => 'または';
	@override String connectToMediaBrowser({required Object product}) => '${product}に接続';
	@override String get quickConnect => 'Quick Connect';
	@override String get useQuickConnect => 'Quick Connect を使う';
	@override String get quickConnectInstructions => 'JellyfinでQuick Connectを開き、このコードを入力してください。';
	@override String get quickConnectWaiting => '承認を待っています…';
	@override String get quickConnectCancel => 'キャンセル';
	@override String get quickConnectExpired => 'Quick Connectの有効期限が切れました。もう一度お試しください。';
	@override String get localDataRecoveryRequired => 'ローカルのサインイン情報と保留中の再生データを安全に復元できませんでした。もう一度サインインしてください。';
	@override String get pinCheckRejected => 'Plex PINの確認が拒否されました';
}

// Path: common
class _Translations$common$ja extends Translations$common$en {
	_Translations$common$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'キャンセル';
	@override String get save => '保存';
	@override String get close => '閉じる';
	@override String get clear => 'クリア';
	@override String get reset => 'リセット';
	@override String get later => '後で';
	@override String get submit => '送信';
	@override String get confirm => '確認';
	@override String get retry => '再試行';
	@override String get logout => 'ログアウト';
	@override String get unknown => '不明';
	@override String get refresh => '更新';
	@override String get yes => 'はい';
	@override String get no => 'いいえ';
	@override String get delete => '削除';
	@override String get edit => '編集';
	@override String get shuffle => 'シャッフル';
	@override String get addTo => '追加先…';
	@override String get createNew => '新規作成';
	@override String get connect => '接続';
	@override String get disconnect => '切断';
	@override String get play => '再生';
	@override String get pause => '一時停止';
	@override String get resume => '再開';
	@override String get error => 'エラー';
	@override String get search => '検索';
	@override String get home => 'ホーム';
	@override String get back => '戻る';
	@override String get settings => '設定';
	@override String get mute => 'ミュート';
	@override String get ok => 'OK';
	@override String get off => 'オフ';
	@override String get options => 'オプション';
	@override String seasonNumber({required Object number}) => 'シーズン${number}';
	@override String episodeNumberTitle({required Object number, required Object title}) => 'エピソード${number} - ${title}';
	@override String chapterNumber({required Object number}) => 'チャプター${number}';
	@override String get reconnect => '再接続';
	@override String get viewAll => 'すべて表示';
	@override String get serversUnreachable => 'サーバーに接続できません';
	@override String get loading => '読み込み中…';
	@override String get fullscreen => 'フルスクリーン';
	@override String get exitFullscreen => 'フルスクリーンを終了';
	@override late final _Translations$common$ratingSource$ja ratingSource = _Translations$common$ratingSource$ja._(_root);
	@override String get notAvailable => 'N/A';
	@override String get url => 'URL';
	@override String get letterKeys => 'ABC';
	@override late final _Translations$common$mediaKind$ja mediaKind = _Translations$common$mediaKind$ja._(_root);
	@override String get stay => '留まる';
	@override String get exitApp => '終了';
	@override String get exitAppBody => 'Lurokaを終了してもよろしいですか？';
}

// Path: tvHints
class _Translations$tvHints$ja extends Translations$tvHints$en {
	_Translations$tvHints$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get select => '選択';
	@override String get browse => '閲覧';
	@override String get back => '戻る';
}

// Path: screens
class _Translations$screens$ja extends Translations$screens$en {
	_Translations$screens$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get licenses => 'ライセンス';
	@override String get switchProfile => 'プロフィール切替';
	@override String get subtitleStyling => '字幕スタイル';
	@override String get mpvConfig => 'mpv.conf';
	@override String get logs => 'ログ';
}

// Path: mediaExtras
class _Translations$mediaExtras$ja extends Translations$mediaExtras$en {
	_Translations$mediaExtras$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get trailers => '予告編';
	@override String get featurettes => 'フィーチャレット';
	@override String get interviews => 'インタビュー';
	@override String get deletedScenes => '削除されたシーン';
	@override String get behindTheScenes => 'メイキング';
	@override String get scenesAndClips => 'シーン＆クリップ';
	@override String get other => 'その他の特典';
}

// Path: update
class _Translations$update$ja extends Translations$update$en {
	_Translations$update$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get available => 'アップデート利用可能';
	@override String versionAvailable({required Object version}) => 'バージョン ${version} が利用可能です';
	@override String currentVersion({required Object version}) => '現在: ${version}';
	@override String get skipVersion => 'このバージョンをスキップ';
	@override String get viewRelease => 'リリースを表示';
	@override String get latestVersion => '最新バージョンです';
	@override String get checkFailed => 'アップデートの確認に失敗しました';
}

// Path: supporter
class _Translations$supporter$ja extends Translations$supporter$en {
	_Translations$supporter$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Luroka Supporter';
	@override String get intro => '一回きりの購入でLurokaの開発を支援し、外観特典をアンロックできます：';
	@override String get presetThemes => 'プリセットテーマ';
	@override String get presetThemesDescription => 'Ember、Glacier、Forest、Plum、Paper';
	@override String get customTheme => 'カスタムテーマ';
	@override String get customThemeDescription => 'すべての色を自分で選択';
	@override String get appIcons => 'アプリアイコン';
	@override String get appIconsDescription => '代替のLurokaアイコンを選択';
	@override String buy({required Object price}) => '${price}で購入';
	@override String get loadingPrice => '価格を読み込み中…';
	@override String get restore => '購入を復元';
	@override String get pending => '購入が支払いまたは承認待ちです。ストアが完了するとすぐに特典がアンロックされます。';
	@override String get thankYouTitle => 'Lurokaのサポートありがとうございます';
	@override String get thankYouBody => 'Supporter特典がアンロックされました。';
	@override String get tileSubtitle => '一回きりの購入でテーマとアプリアイコンをアンロック';
	@override String get tileSubtitleThemesOnly => '一回きりの購入でテーマをアンロック';
	@override String get tileUnlocked => 'サポートありがとうございます';
	@override late final _Translations$supporter$errors$ja errors = _Translations$supporter$errors$ja._(_root);
}

// Path: settings
class _Translations$settings$ja extends Translations$settings$en {
	_Translations$settings$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '設定';
	@override String get supportDeveloper => 'Lurokaを支援';
	@override String get supportDeveloperDescription => 'Liberapayで寄付して開発を支援';
	@override String get language => '言語';
	@override String get theme => 'テーマ';
	@override String get appearance => '外観';
	@override String get videoPlayback => '動画再生';
	@override String get videoPlaybackDescription => '再生動作を設定';
	@override String get advanced => '詳細';
	@override String get episodePosterMode => 'エピソードポスタースタイル';
	@override String get seriesPoster => 'シリーズポスター';
	@override String get seasonPoster => 'シーズンポスター';
	@override String get episodeThumbnail => 'サムネイル';
	@override String get homeHeroSize => 'カルーセルサイズ';
	@override String get homeHeroSizeSmall => '小';
	@override String get homeHeroSizeMedium => '中';
	@override String get homeHeroSizeLarge => '大';
	@override String get secondsLabel => '秒';
	@override String get minutesLabel => '分';
	@override String get secondsShort => '秒';
	@override String get minutesShort => '分';
	@override String durationHint({required Object min, required Object max}) => '時間を入力 (${min}-${max})';
	@override String get systemTheme => 'システム';
	@override String get lightTheme => 'フロスト';
	@override String get darkTheme => 'グラファイト';
	@override String get oledTheme => 'OLED';
	@override String get libraryDensity => 'ライブラリの密度';
	@override String get desktopTextSize => 'Text size';
	@override String get displayScale => '表示スケール';
	@override String get compact => 'コンパクト';
	@override String get comfortable => 'ゆったり';
	@override String get gridSpacing => 'グリッド間隔';
	@override String get gridSpacingTight => '密';
	@override String get gridSpacingNormal => '標準';
	@override String get gridSpacingSpacious => 'ゆったり';
	@override String get tvCornerSpotlightBackdrop => '画面隅の注目コンテンツ背景';
	@override String get tvCornerSpotlightBackdropDescription => '画面全体ではなく、右上隅に注目コンテンツのアートワークを表示します';
	@override String get viewMode => '表示モード';
	@override String get gridView => 'グリッド';
	@override String get listView => 'リスト';
	@override String get continueWatchingAction => '視聴中の操作';
	@override String get continueWatchingPlay => '再生';
	@override String get continueWatchingDetails => '詳細を開く';
	@override String get episodeAction => 'エピソードの操作';
	@override String get episodePlay => '再生';
	@override String get episodeDetails => '詳細を開く';
	@override String get useGlobalHubs => 'ホームレイアウトを使用';
	@override String get useGlobalHubsDescription => '統合ホームハブを表示します。オフの場合はライブラリのおすすめを使用します。';
	@override String get showServerNameOnHubs => 'ハブにサーバー名を表示';
	@override String get showServerNameOnHubsDescription => 'ハブのタイトルに常にサーバー名を表示します。';
	@override String get groupLibrariesByServer => 'サーバーごとにライブラリをグループ化';
	@override String get groupLibrariesByServerDescription => 'サイドバーのライブラリをメディアサーバーごとにまとめます。';
	@override String get alwaysKeepSidebarOpen => 'サイドバーを常に開いておく';
	@override String get alwaysKeepSidebarOpenDescription => 'サイドバーを展開したままにし、コンテンツ領域を幅に合わせて調整します';
	@override String get showUnwatchedCount => '未視聴数を表示';
	@override String get showUnwatchedCountDescription => '番組とシーズンに未視聴エピソード数を表示';
	@override String get showWatchedIndicators => '視聴済みマークを表示';
	@override String get showWatchedIndicatorsDescription => '視聴済みの映画、番組、エピソードにチェックマークを表示します';
	@override String get showEpisodeNumberOnCards => 'カードにエピソード番号を表示';
	@override String get showEpisodeNumberOnCardsDescription => 'エピソードカードにシーズン番号とエピソード番号を表示します';
	@override String get showSeasonPostersOnTabs => 'タブにシーズンポスターを表示';
	@override String get showSeasonPostersOnTabsDescription => '各シーズンのポスターをタブの上に表示します';
	@override String get tvFullCardLayout => 'フルTVカード';
	@override String get tvFullCardLayoutDescription => 'TVカードを画像のみで表示し、出演者名を重ねて表示します';
	@override String get focusGlow => 'フォーカス時の光彩';
	@override String get focusGlowDescription => 'フォーカス中のカードの周りに柔らかい光彩を表示します';
	@override String get visualEffects => '視覚効果';
	@override String get visualEffectsAuto => '自動';
	@override String get visualEffectsAutoDescription => '低性能なデバイスでは効果を自動的に減らします';
	@override String get visualEffectsFull => 'フル';
	@override String get visualEffectsReduced => '軽減';
	@override String get visualEffectsReducedDescription => 'アニメーションを減らし、低解像度のアートワークを使用します';
	@override String get hideSpoilers => '未視聴エピソードのネタバレを非表示';
	@override String get hideSpoilersDescription => '未視聴エピソードのサムネイルと説明をぼかします';
	@override String get playerBackend => 'プレーヤーバックエンド';
	@override String get playerBackendDescription => 'mpvはより多くのフォーマットに対応し、より多くの機能を提供します — 推奨。再生が失敗したりコマ落ちする場合はExoPlayerが役立ちます。';
	@override String get exoPlayer => 'ExoPlayer';
	@override String get mpv => 'mpv';
	@override String get hardwareDecoding => 'ハードウェアデコード';
	@override String get hardwareDecodingDescription => '利用可能な場合にハードウェアアクセラレーションを使用';
	@override String get playbackBuffer => '再生バッファー';
	@override String get playbackBufferAuto => '自動（推奨）';
	@override String get playbackBufferLarge => '大';
	@override String get playbackBufferExtraLarge => '特大';
	@override String get playbackBufferDescription => '不安定な接続に備えてより多くのバッファーを使用します。バッファーサイズによっても制限されます。';
	@override String get defaultQualityTitle => 'デフォルト画質';
	@override String get streamingQualityOriginalHint => '保存されたままの状態で再生 — 最高品質、最も帯域幅を使用';
	@override String get cellularQualityTitle => 'モバイルデータ通信時のデフォルト画質';
	@override String get cellularQualitySameAsDefault => 'デフォルト画質と同じ';
	@override String get directPlayCoveredQuality => '小さい動画をオリジナル画質で再生';
	@override String get directPlayCoveredQualityDescription => '画質制限内の動画はトランスコードせずにダイレクト再生します';
	@override String get videoCodecs => 'ビデオコーデック';
	@override String get videoCodecsDescription => 'チェックを外したコーデックはサーバーがトランスコードします';
	@override String get videoCodecsAlwaysAccepted => '常に許可';
	@override String get musicQualityTitle => '音楽の音質';
	@override String get subtitleStyling => '字幕スタイル';
	@override String get subtitleStylingDescription => '字幕の外観をカスタマイズ';
	@override String get smallSkipDuration => '短いスキップ時間';
	@override String get largeSkipDuration => '長いスキップ時間';
	@override String get rewindOnResume => '再開時に巻き戻し';
	@override String secondsUnit({required Object seconds}) => '${seconds}秒';
	@override String get defaultSleepTimer => 'デフォルトスリープタイマー';
	@override String get automaticPauseScreen => '一時停止画面の自動表示';
	@override String get pauseAdaptive => '自動切り替え';
	@override String get pauseMinimal => 'シンプル';
	@override String get cinematicPauseScreen => 'シネマ風の一時停止画面';
	@override String get cinematicPauseScreenDescription => 'テレビで一時停止後に作品の詳細を表示';
	@override String minutesUnit({required Object minutes}) => '${minutes}分';
	@override String get rememberTrackSelections => '番組/映画ごとにトラック選択を記憶';
	@override String get rememberTrackSelectionsDescription => 'タイトルごとに音声と字幕の選択を記憶します';
	@override String get rememberTrackSelectionsBackendRule => 'Plexはファイルごとに選択をサーバーに保存します。Jellyfinはアカウントの「選択を記憶」も有効にします。Embyはサポートされていません';
	@override String get followServerTrackSelections => 'サーバーのエピソードごとのトラック選択を使用';
	@override String get followServerTrackSelectionsDescription => 'エピソード切り替え時に、現在の選択を引き継ぐ代わりにサーバーで選択された音声と字幕を適用します';
	@override String get resumeMusicOnLaunch => '音楽セッションを記憶';
	@override String get resumeMusicOnLaunchDescription => 'アプリ起動時に最後の曲を停止位置で一時停止のまま開きます';
	@override String get showChapterMarkersOnTimeline => 'シークバーにチャプターマーカーを表示';
	@override String get showChapterMarkersOnTimelineDescription => 'チャプターの境界でシークバーを区切る';
	@override String get specialsOrdering => 'エピソード順にスペシャルを表示';
	@override String get specialsOrderingDescription => 'シリーズの視聴順でスペシャルを再生する位置';
	@override String get specialsOrderingServer => 'サーバーの順序に従う';
	@override String get specialsOrderingAirDate => '放送日順に挿入';
	@override String get specialsOrderingLast => '通常シーズンの後';
	@override String get clickVideoTogglesPlayback => '動画クリックで再生/一時停止を切替';
	@override String get clickVideoTogglesPlaybackDescription => 'コントロール表示ではなく、動画クリックで再生/一時停止します。';
	@override String get videoPlayerControls => '動画プレーヤーコントロール';
	@override String get keyboardShortcuts => 'キーボードショートカット';
	@override String get keyboardShortcutsDescription => 'キーボードショートカットをカスタマイズ';
	@override String get videoPlayerNavigation => '動画プレーヤーナビゲーション';
	@override String get videoPlayerNavigationDescription => '矢印キーで動画プレーヤーコントロールを操作';
	@override String get watchTogetherRelay => '一緒に視聴リレーサーバー';
	@override String get watchTogetherRelayDescription => '自分のリレーを設定しない限り、公開Open Watch Partyリレーを使用します';
	@override String get watchTogetherRelayHint => 'https://my-relay.example.com';
	@override String get watchTogetherRelayInvalid => '有効なHTTPまたはHTTPSのリレーサーバーURLを入力してください。';
	@override String get crashReporting => 'クラッシュレポート';
	@override String get crashReportingDescription => 'アプリの改善に役立つクラッシュレポートを送信';
	@override String get debugLogging => 'デバッグログ';
	@override String get debugLoggingDescription => 'トラブルシューティング用の詳細なログを有効化';
	@override String get viewLogs => 'ログを表示';
	@override String get viewLogsDescription => 'アプリケーションログを表示';
	@override String get clearImageCache => '画像キャッシュをクリア';
	@override String get clearImageCacheDescription => 'キャッシュされたアートワークとサムネイルをクリアします。再度ダウンロードされるまで画像の読み込みが遅くなる場合があります。';
	@override String get clearImageCacheSuccess => '画像キャッシュを正常にクリアしました';
	@override String get resetSettings => '設定をリセット';
	@override String get resetSettingsDescription => '設定を既定に戻します。元に戻せません。';
	@override String get resetSettingsSuccess => '設定を正常にリセットしました';
	@override String get backup => 'バックアップ';
	@override String get exportSettings => '設定をエクスポート';
	@override String get exportSettingsDescription => '設定をファイルに保存';
	@override String get exportSettingsSuccess => '設定をエクスポートしました';
	@override String get importSettings => '設定をインポート';
	@override String get importSettingsDescription => 'ファイルから設定を復元';
	@override String get importSettingsConfirm => '現在の設定を置き換えます。続行しますか？';
	@override String get importSettingsSuccess => '設定をインポートしました';
	@override String get importSettingsInvalidFile => 'このファイルは有効なLurokaの設定エクスポートではありません';
	@override String get importSettingsNoUser => '設定をインポートする前にサインインしてください';
	@override String get shortcutsReset => 'ショートカットをデフォルトにリセットしました';
	@override String get resetShortcutsConfirm => 'カスタムショートカットがデフォルトに置き換えられます。続行しますか？';
	@override String get about => 'アプリについて';
	@override String get aboutDescription => 'アプリ情報とライセンス';
	@override String get updates => 'アップデート';
	@override String get updateAvailable => 'アップデート利用可能';
	@override String get checkForUpdates => 'アップデートを確認';
	@override String get autoCheckUpdatesOnStartup => '起動時にアップデートを自動的に確認';
	@override String get autoCheckUpdatesOnStartupDescription => '起動時にアップデートがある場合は通知します';
	@override String get validationErrorEnterNumber => '有効な数値を入力してください';
	@override String validationErrorDuration({required Object min, required Object max, required Object unit}) => '時間は${min}から${max} ${unit}の間である必要があります';
	@override String shortcutAlreadyAssigned({required Object action}) => 'ショートカットは既に${action}に割り当てられています';
	@override String shortcutUpdated({required Object action}) => '${action}のショートカットを更新しました';
	@override String get saveFailed => '変更を保存できませんでした。もう一度お試しください。';
	@override String get autoPlayAndSkip => '自動再生とスキップ';
	@override String get autoPlayNextEpisode => '次のエピソードを自動再生';
	@override String get autoPlayNextEpisodeDescription => 'エピソードが終了すると、次のエピソードを自動的に再生します';
	@override String get shuffleStartsFromBeginning => 'シャッフルは最初から再生';
	@override String get shuffleStartsFromBeginningDescription => 'シャッフル時に各エピソードを再開位置ではなく最初から再生します';
	@override String get playNextCountdown => '次回再生のカウントダウン';
	@override String get playNextCountdownImmediate => 'すぐに再生';
	@override String get skipIntroMode => 'イントロをスキップ';
	@override String get skipIntroModeOffDescription => 'スキップボタンなしでイントロを通常どおり再生します';
	@override String get skipIntroModeButtonDescription => 'イントロ開始時にスキップボタンを表示します';
	@override String get skipIntroModeAutoDescription => '下記の遅延後にイントロを自動的にスキップします';
	@override String get skipCreditsMode => 'クレジットをスキップ';
	@override String get skipCreditsModeOffDescription => 'スキップボタンなしでクレジットを通常どおり再生します';
	@override String get skipCreditsModeButtonDescription => 'クレジット開始時にスキップボタンを表示します';
	@override String get skipCreditsModeAutoDescription => 'クレジットを自動的にスキップして次のエピソードを再生します';
	@override String get skipMarkerModeOff => 'オフ';
	@override String get skipMarkerModeButton => 'ボタンを表示';
	@override String get skipMarkerModeAuto => '自動';
	@override String get forceSkipMarkerFallback => 'フォールバックマーカーを強制';
	@override String get forceSkipMarkerFallbackDescription => 'Plexにマーカーがある場合でもチャプタータイトルのパターンを使用します';
	@override String get autoSkipDelay => '自動スキップの遅延';
	@override String autoSkipDelayDescription({required Object seconds}) => '自動スキップまで${seconds}秒待機';
	@override String get introPattern => 'イントロマーカーパターン';
	@override String get introPatternDescription => 'チャプタータイトルのイントロマーカーに一致する正規表現パターン';
	@override String get creditsPattern => 'クレジットマーカーパターン';
	@override String get creditsPatternDescription => 'チャプタータイトルのクレジットマーカーに一致する正規表現パターン';
	@override String get invalidRegex => '無効な正規表現';
	@override String get regex => '正規表現';
	@override String get downloads => 'ダウンロード';
	@override String get downloadLocationDescription => 'ダウンロードコンテンツの保存場所を選択';
	@override String get downloadLocationDefault => 'デフォルト（アプリストレージ）';
	@override String get downloadLocationCustom => 'カスタムの場所';
	@override String get selectFolder => 'フォルダを選択';
	@override String get resetToDefault => 'デフォルトに戻す';
	@override String currentPath({required Object path}) => '現在: ${path}';
	@override String get downloadLocationChanged => 'ダウンロード場所を変更しました';
	@override String get downloadLocationReset => 'ダウンロード場所をデフォルトにリセットしました';
	@override String get downloadLocationInvalid => '選択したフォルダは書き込みできません';
	@override String get downloadLocationPickerUnavailable => 'このデバイスではフォルダを選択できません';
	@override String get downloadOnWifiOnly => 'Wi-Fi接続時のみダウンロード';
	@override String get downloadOnWifiOnlyDescription => 'モバイルデータ通信中のダウンロードを防ぎます';
	@override String get downloadWifiScope => 'このデバイス上のすべてのプロファイルとダウンロードに適用されます。';
	@override String get autoRemoveWatchedDownloads => '視聴済みダウンロードの自動削除';
	@override String get autoRemoveWatchedDownloadsDescription => '視聴済みのダウンロードを自動削除します';
	@override String get cellularDownloadBlocked => 'モバイルデータ通信中はダウンロードできません。Wi-Fiを使用するか、設定を変更してください。';
	@override String get maxVolume => '最大音量';
	@override String get maxVolumeDescription => '静かなメディアに対して100%以上の音量ブーストを許可';
	@override String maxVolumePercent({required Object percent}) => '${percent}%';
	@override String get discordRichPresence => 'Discordのリッチプレゼンス';
	@override String get discordRichPresenceDescription => 'Discordで視聴中の内容を表示';
	@override String get services => 'サービス';
	@override String get servicesDescription => 'Trakt、MyAnimeList、Seerrなどを接続';
	@override String get manageLibrariesDescription => 'ライブラリを並べ替えたり非表示にしたりできます';
	@override String get companionRemoteServer => 'コンパニオンリモートサーバー';
	@override String get companionRemoteServerDescription => 'ネットワーク上のモバイルデバイスからこのアプリを操作できるようにする';
	@override String get companionRemoteServerStartFailed => 'コンパニオンリモートサーバーを開始できませんでした';
	@override String get companionRemoteServerStopFailed => 'コンパニオンリモートサーバーを停止できませんでした';
	@override String get autoPip => '自動ピクチャーインピクチャー';
	@override String get autoPipDescription => '再生中にアプリを離れると、自動的にピクチャーインピクチャーに切り替えます';
	@override String get matchContentFrameRate => 'コンテンツのフレームレートに合わせる';
	@override String get matchContentFrameRateDescription => '表示のリフレッシュレートを動画コンテンツに合わせます';
	@override String get matchContentResolution => 'コンテンツの解像度に合わせる';
	@override String get matchContentResolutionDescription => 'テレビ側でアップスケーリングを処理できるよう、ディスプレイを映像本来の解像度に切り替えます。再生中はメニューや字幕もアップスケールされます';
	@override String get matchRefreshRate => 'リフレッシュレートを合わせる';
	@override String get matchRefreshRateDescription => '全画面時に表示のリフレッシュレートを合わせます';
	@override String get matchDynamicRange => 'ダイナミックレンジを合わせる';
	@override String get matchDynamicRangeDescription => 'HDRコンテンツではHDRに切り替え、その後SDRに戻します';
	@override String get displaySwitchDelay => 'ディスプレイ切り替え遅延';
	@override String get tunneledPlayback => 'トンネル再生';
	@override String get tunneledPlaybackDescription => '動画トンネリングを使用します。HDR再生で画面が黒くなる場合や動きがカクつく場合は無効にしてください。';
	@override String get audioPassthrough => 'オーディオパススルー';
	@override String get audioPassthroughDescription => 'Dolby/DTS音声を再エンコードせずにレシーバーやテレビに送り、サラウンドを維持します。音が出ない場合は無効にしてください。';
	@override String get audioPassthroughDescriptionApple => 'Dolby Atmosを含むDolby Digital PlusにはApple標準のDolbyデコーダーを使用します。DTSとTrueHDは引き続きマルチチャンネルPCMで再生されます。音が出ない場合は無効にしてください。';
	@override String get audioPassthroughDescriptionAppleSpatial => 'AppleのネイティブDolbyデコーダーをDolby Digital Plus（Atmosを含む）に使用します。iOS、iPadOS、tvOS 26以降では、TrueHD AtmosとDTS:Xが空間オーディオで再生されます。その他のDTSおよびTrueHDトラックはマルチチャンネルPCMで再生されます。音声がない場合はオフにしてください。';
	@override String get audioPassthroughOverriddenByNormalization => 'ラウドネス正規化がオンの間はオフ';
	@override String get audioChannelLimit => 'オーディオチャンネル';
	@override String get audioChannelLimitDescription => 'すべてのチャンネルを再生できないスピーカー、ヘッドホン、HDMIセットアップ向けに、デコードしたオーディオをダウンミックスします';
	@override String get audioChannelLimitOriginal => 'オリジナル';
	@override String get audioChannelLimitOriginalDescription => 'トラックのすべてのチャンネルを再生';
	@override String get audioChannelLimitSurround51 => '5.1まで';
	@override String get audioChannelLimitSurround51Description => '5.1 PCMしか受け付けないTVやレシーバー向けに7.1を5.1にダウンミックスします。パススルーには影響しません。';
	@override String get audioChannelLimitStereo => 'ステレオ';
	@override String get audioChannelLimitStereoDescription => 'ステレオスピーカーやヘッドホン向けに2チャンネルにダウンミックスします。パススルーがオフになります。';
	@override String get downmixCenterBoost => 'センターチャンネルブースト';
	@override String downmixCenterBoostValue({required Object db}) => '${db} dB';
	@override String get downmixCenterBoostLabel => 'ブースト (dB)';
	@override String get downmixCenterBoostShort => 'dB';
	@override String get audioDownmixNormalize => 'ダウンミックス時の音量正規化';
	@override String get audioDownmixNormalizeDescription => 'クリッピングを防ぐためにミックス音量を下げます。オフにすると元の音量を維持します（大音量シーンで歪む場合があります）。';
	@override String get dvConversionMode => 'Dolby Vision 変換';
	@override String get dvConversionModeDescription => 'Dolby Vision Profile 7 ファイルの処理方法を選択します。';
	@override String get dvConversionAuto => '自動';
	@override String get dvConversionNative => 'ネイティブ / 無効';
	@override String get dvConversionDv81 => 'P7 → P8.1';
	@override String get dvConversionHevcStrip => 'P7 → HEVC';
	@override String get dvConversionAutoDescription => 'デバイスの機能検出と通常のフォールバック動作を使用します';
	@override String get dvConversionNativeDescription => 'ネイティブ DV7 を強制し、DV 変換の再試行を抑制します';
	@override String get dvConversionDv81Description => 'Dolby Vision プロファイル 8.1 へのインライン RPU 変換を強制します';
	@override String get dvConversionHevcStripDescription => 'Dolby Vision の RPU/EL レイヤーを削除し、通常の HEVC として扱います';
	@override String get disableDolbyVision => 'Dolby Vision を無効にする';
	@override String get disableDolbyVisionDescription => 'ファイルに HDR10 または HLG レイヤーがある場合は、Dolby Vision の代わりにそれを再生します';
	@override String get hdrSdrConversion => 'HDRからSDRへの変換';
	@override String get hdrSdrConversionDescription => 'ディスプレイがHDRを表示できないときに、HDR映像を何で変換するかを選択します。';
	@override String get hdrSdrConversionAuto => '自動';
	@override String get hdrSdrConversionAutoDescription => 'Android 9以降はデバイス、それより前のバージョンではプレーヤー';
	@override String get hdrSdrConversionDevice => 'デバイス';
	@override String get hdrSdrConversionDeviceDescription => 'デバイスの映像ハードウェアで変換します。最も高速ですが、色はデバイスによって異なります';
	@override String get hdrSdrConversionPlayer => 'プレーヤー';
	@override String get hdrSdrConversionPlayerDescription => 'プレーヤーで変換します。色は一定ですが、低価格なTVボックスでは4Kがカクつくことがあります';
	@override String get deinterlace => 'デインターレース';
	@override String get deinterlaceDescription => 'インターレース映像のくし型ノイズを除去します（mpvプレーヤーのみ）';
	@override String get deinterlaceOff => 'オフ';
	@override String get deinterlaceOffDescription => 'インターレース解除されたビデオをそのまま表示';
	@override String get deinterlaceVideo => 'ビデオ';
	@override String get deinterlaceVideoDescription => '各フィールドをフルフレームに変換します。スポーツ、ニュース、コンサートなどTV向けに撮影されたビデオ向け';
	@override String get deinterlaceFilm => 'フィルム';
	@override String get deinterlaceFilmDescription => 'NTSC DVDで一般的な29.97 fpsにテレシネされた映画やアニメーションのオリジナルフレームを復元します。TV向けに撮影されたビデオはコマ落ちします。Live TVはビデオを使用';
	@override String get requireProfileSelectionOnOpen => 'アプリ起動時にプロフィールを確認';
	@override String get requireProfileSelectionOnOpenDescription => 'アプリを開くたびにプロフィール選択を表示';
	@override String get forceTvMode => 'TVモードを強制';
	@override String get forceTvModeKeepTitle => 'TVレイアウトを保持しますか？';
	@override String forceTvModeKeepBody({required Object seconds}) => 'TVレイアウトはリモコン用に設計されています。${seconds}秒後に通常レイアウトに戻ります。';
	@override String get forceTvModeKeepConfirm => 'TVレイアウトを保持';
	@override String get forceTvModeReverted => 'TVレイアウトを元に戻しました';
	@override String get forceTvModeDescription => 'TVレイアウトを強制します。自動検出しないデバイス向けです。再起動が必要です。';
	@override String get classicDesktopLayout => 'クラシックなデスクトップレイアウト';
	@override String get classicDesktopLayoutDescription => 'TVレイアウトの代わりにサイドナビゲーション付きデスクトップレイアウトを使用';
	@override String get startInFullscreen => '全画面表示で起動';
	@override String get startInFullscreenDescription => '起動時にLurokaを全画面モードで開きます';
	@override String get exitFullscreenOnPlayerClose => 'プレイヤーを閉じたときに全画面を終了';
	@override String get exitFullscreenOnPlayerCloseDescription => 'ビデオプレイヤーを閉じたときに自動的に全画面モードを終了します';
	@override String get autoHidePerformanceOverlay => 'パフォーマンスオーバーレイを自動非表示';
	@override String get autoHidePerformanceOverlayDescription => '再生コントロールと一緒にパフォーマンスオーバーレイをフェードする';
	@override String get showNavBarLabels => 'ナビゲーションバーのラベルを表示';
	@override String get showNavBarLabelsDescription => 'ナビゲーションバーのアイコンの下にテキストラベルを表示';
	@override String get startupSection => '起動時のセクション';
	@override String get showExploreTab => '「探す」タブを表示';
	@override String get showExploreTabDescription => 'Plex Discoverと接続済みのトラッカーのコンテンツを「探す」タブに表示します';
	@override String get liveTvDefaultFavorites => 'お気に入りチャンネルをデフォルトに';
	@override String get liveTvDefaultFavoritesDescription => 'ライブTVを開いたときにお気に入りチャンネルのみ表示';
	@override String get general => '一般';
	@override String get generalDescription => '言語、起動、ウィンドウの動作';
	@override String get languageAndRegion => '言語と地域';
	@override String get startup => '起動';
	@override String get display => 'ディスプレイ';
	@override String get libraryAndCards => 'ライブラリ＆カード';
	@override String get homeScreen => 'ホーム画面';
	@override String get navigation => 'ナビゲーション';
	@override String get window => 'ウィンドウ';
	@override String get liveTv => 'ライブTV';
	@override String get player => 'プレーヤー';
	@override String get videoAndDisplay => '映像とディスプレイ';
	@override String get audio => '音声';
	@override String get quality => '画質';
	@override String get subtitles => '字幕';
	@override String get seekAndTiming => 'シークとタイミング';
	@override String get behavior => '動作';
	@override String get gestures => 'ジェスチャー';
	@override String get gestureBrightnessSwipe => '明るさスワイプ';
	@override String get gestureBrightnessSwipeDescription => '左端を上下にスワイプして明るさを調整します';
	@override String get gestureVolumeSwipe => '音量スワイプ';
	@override String get gestureVolumeSwipeDescription => '右端を上下にスワイプして音量を調整します';
	@override String get gesturePinchToZoom => 'ピンチでズーム';
	@override String get gesturePinchToZoomDescription => '動画をピンチしてズームイン・アウト';
	@override String get rememberBrightnessLevel => '明るさを記憶';
	@override String get rememberBrightnessLevelDescription => '前回スワイプで設定した明るさで再生を開始します';
	@override String get controls => 'コントロール';
	@override String get rememberPlayerChanges => 'プレーヤーの変更を記憶';
	@override String get rememberPlayerChangesDescription => '再生中に行った変更を保存し、再適用する場所';
	@override String get scopePlaybackSpeed => '再生速度';
	@override String get scopeShaderPreset => 'シェーダープリセット';
	@override String get scopeAspectRatio => 'アスペクト比';
	@override String get scopeSyncOffsets => '音声と字幕の同期';
	@override String get playerScopeOff => '保存しない';
	@override String get playerScopeGlobal => 'すべて';
	@override String get playerScopeLibrary => 'ライブラリごと';
	@override String get playerScopeTitle => '作品ごと';
	@override String get exportDialogTitle => 'Lurokaの設定をエクスポート';
	@override String get velvetHourTheme => 'ベルベットアワー';
	@override String get backdropBrightness => '背景の明るさ';
	@override String get backdropBrightnessDescription => 'ホームと作品ページの画像に重ねる暗さを調整します。初期値は100%です。';
	@override String get showEarlyNextEpisode => 'エピソードが終わる前に次のエピソードを表示';
	@override String get showEarlyNextEpisodeDescription => 'クレジット中または最後の30秒に次のエピソードを表示します。';
}

// Path: themeEditor
class _Translations$themeEditor$ja extends Translations$themeEditor$en {
	_Translations$themeEditor$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get builtIn => '内蔵';
	@override String get presets => 'プリセット';
	@override String get custom => 'カスタム';
	@override String get customEmpty => 'まだ作成されていません';
	@override String get editCustom => 'カスタムテーマを編集';
	@override String get editCustomDescription => 'すべての色を自分で選択します';
	@override String get locked => 'Supporterでロック解除';
	@override String get savedLocked => '保存済み — Supporterでロック解除';
	@override String get title => 'カスタムテーマ';
	@override String get startFrom => '開始テーマ';
	@override String get startFromDescription => '別のテーマからすべての色をコピー';
	@override String get colors => 'カラー';
	@override String get preview => 'プレビュー';
	@override late final _Translations$themeEditor$slots$ja slots = _Translations$themeEditor$slots$ja._(_root);
	@override String get opacity => '不透明度';
	@override String get hexHint => '#RRGGBB または #AARRGGBB';
	@override String get fromOtherThemes => '他のテーマから';
	@override String swatchLabel({required Object theme, required Object color}) => '${theme} ${color}';
	@override late final _Translations$themeEditor$contrast$ja contrast = _Translations$themeEditor$contrast$ja._(_root);
	@override String lowContrast({required Object pair, required Object ratio, required Object minimum}) => '${pair}: ${ratio}:1、推奨の${minimum}:1を下回っています';
	@override String get discardTitle => '変更を破棄しますか？';
	@override String get discardMessage => '保存されていないカラー変更は失われます。';
	@override String get discard => '破棄';
	@override String previewCardTitle({required Object number}) => 'エピソード${number}';
	@override String previewCardSubtitle({required Object minutes}) => '残り${minutes}分';
	@override String get previewSwitch => '自動再生';
	@override String get previewMutedText => '補助テキストはこのように表示されます';
}

// Path: seriesBrowser
class _Translations$seriesBrowser$ja extends Translations$seriesBrowser$en {
	_Translations$seriesBrowser$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get oneEpisode => '1エピソード';
	@override String watchedCount({required Object count}) => '${count}視聴済み';
	@override String episodeCount({required Object count}) => '${count}エピソード';
	@override String episodesFor({required Object season}) => '${season} · エピソード';
	@override String get enterHint => '選択：シーズンを開く · ↓：エピソード';
}

// Path: titlePage
class _Translations$titlePage$ja extends Translations$titlePage$en {
	_Translations$titlePage$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get genre => 'ジャンル';
	@override String remaining({required Object time}) => '残り${time}';
	@override String continueEpisode({required Object season, required Object episode}) => 'S${season} E${episode}の続きから';
	@override String get watchlist => 'ウォッチリスト';
	@override String get more => 'もっと見る';
}

// Path: tvMenus
class _Translations$tvMenus$ja extends Translations$tvMenus$en {
	_Translations$tvMenus$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get appearanceDescription => 'テーマ、画面マージン、ポスター';
}

// Path: lurokaPlayer
class _Translations$lurokaPlayer$ja extends Translations$lurokaPlayer$en {
	_Translations$lurokaPlayer$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'プレーヤー設定';
	@override String get watch => '視聴';
	@override String get watchDescription => 'ペースを設定し、リラックスして、次に何を再生するか決めましょう。';
	@override String get picture => '画質設定';
	@override String get pictureDescription => 'ズーム、HDR、映像処理';
	@override String get sound => 'オーディオ＆字幕';
	@override String get audioSettings => 'オーディオ設定';
	@override String get soundDescription => 'タイミング、音量、オーディオ出力';
	@override String get chooseTracks => '言語と字幕トラックを選択';
	@override String get tools => '詳細設定';
	@override String get toolsDescription => '再生情報と診断';
	@override String get preferences => '再生の設定';
	@override String get preferencesDescription => 'あなたのシネマ、あなたのデフォルト。サウンドと字幕から始めて、ストリーミングと画面を微調整しましょう。';
	@override String get streamPreferences => 'ストリーミング品質';
	@override String get displayPreferences => 'ディスプレイ';
	@override String get enginePreferences => 'プレーヤーの詳細オプション';
	@override String get seekPreferences => 'シーク';
	@override String get watchPreferences => '自動再生＆スキップ';
	@override String get rememberPreferences => '設定を記憶';
}

// Path: lurokaSettings
class _Translations$lurokaSettings$ja extends Translations$lurokaSettings$en {
	_Translations$lurokaSettings$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get quickSetup => 'クイック設定';
	@override String get quickSetupDescription => '基本から始めましょう：よりスムーズなTVブラウジング、快適な画面フィット、ホームレイアウト、再生設定。';
	@override String get experience => 'あなたの体験';
	@override String get experienceDescription => 'Lurokaをあなたらしく：外観、言語、再生、ライブラリ、スクリーンタイム。';
	@override String get remoteHint => '↑ ↓ カテゴリーを閲覧  ·  → / 選択 オプションを開く  ·  ← カテゴリーに戻る';
}

// Path: playerChrome
class _Translations$playerChrome$ja extends Translations$playerChrome$en {
	_Translations$playerChrome$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get browse => 'チャプター＆キュー';
	@override String get backToPlayback => '再生に戻る';
	@override String get nowPlaying => '再生中';
	@override String get options => 'プレーヤーオプション';
}

// Path: tvLayout
class _Translations$tvLayout$ja extends Translations$tvLayout$en {
	_Translations$tvLayout$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get screenMargins => 'TV画面マージン';
	@override String get screenMarginsDescription => 'TVが画像の一部を切り取る場合はアプリの端を縮小します';
	@override String get screenMarginsDefault => '0%（デフォルト）';
}

// Path: studios
class _Translations$studios$ja extends Translations$studios$en {
	_Translations$studios$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String exploreStudio({required Object name}) => '${name}を探す';
	@override String get browseStudio => 'スタジオを見る';
	@override String get checkingCopies => '他のライブラリをチェック中… いつでも既知のコピーを選択できます。';
	@override String get incompleteCopies => '一部のライブラリをチェックできませんでした。既知のコピーを選択するか、キャンセルして再試行してください。';
	@override String get partialFavorites => '一部のお気に入りを読み込めませんでした。再試行するには、「更新」を選択します。';
	@override String get copyLookupFailedTitle => 'すべてのコピーを確認できませんでした';
	@override String get copyLookupFailedMessage => '一部の図書館は応答しませんでした。すでに見つかったコピーの 1 つを開くか、キャンセルして再試行することができます。';
	@override String get openKnownCopies => '既知のコピーを表示';
	@override String get browseAll => 'すべて閲覧';
	@override String titleCount({required Object count}) => '${count}タイトル';
	@override String get topRated => '高評価';
	@override String get mostWatched => 'ライブラリで最も視聴された作品';
	@override String get collection => 'スタジオコレクション';
	@override String loadedTitles({required Object count}) => '${count}タイトル読み込み済み';
	@override String get sort => 'タイトルを並べ替え';
	@override String get sortTitleAscending => 'タイトル A–Z';
	@override String get sortTitleDescending => 'タイトル Z–A';
	@override String get sortNewest => '新しい公開順';
	@override String get sortOldest => '古い公開順';
	@override String get sortAdded => '最近追加';
	@override String get sortEpisodeAdded => '最近追加されたエピソード';
	@override String get sortRating => '高評価順';
	@override String get title => 'スタジオで閲覧';
	@override String get all => 'すべて';
	@override String get movies => '映画';
	@override String get shows => 'シリーズ';
	@override String get loadMore => 'さらにタイトルを読み込む';
	@override String get empty => '現在表示中のライブラリに一致するタイトルはありません。';
	@override String get retry => 'タイトルの読み込みができませんでした — 選択して再試行';
	@override String get description => 'ライブラリ内のこのスタジオの映画やシリーズを探索しましょう。';
}

// Path: dashboard
class _Translations$dashboard$ja extends Translations$dashboard$en {
	_Translations$dashboard$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get previousFeature => '前の注目タイトル';
	@override String get nextFeature => '次の注目タイトル';
	@override String get cinemaHome => 'ホーム';
	@override String get episodeFallback => 'TVエピソード';
	@override String timeLeft({required Object minutes}) => '残り${minutes}分';
	@override String timeLeftHours({required Object hours, required Object minutes}) => '残り${hours}時間${minutes}分';
	@override String get spoilerHidden => 'ネタバレ設定によりエピソードの詳細が非表示になっています。';
	@override String get synopsisUnavailable => '詳細を開くとこのタイトルについてもっと表示されます。';
	@override String get yourSpace => 'あなたのスペース';
	@override String get title => 'あなたのシネマ。';
	@override String get subtitle => '物語を再開したり、次の一本を見つけましょう。';
	@override String get featured => 'LUROKAのおすすめ';
	@override String get jumpBackIn => '視聴を再開';
	@override String episodeLabel({required Object season, required Object episode}) => 'S${season} · E${episode}';
	@override String get anotherPick => '別のピック';
	@override String get exploreSeries => 'シリーズを探索';
	@override String get showFeatured => 'ホームスポットライト';
	@override String get showFeaturedDescription => 'ホームの上部に注目の映画や番組を表示します。';
}

// Path: lurokaCatalog
class _Translations$lurokaCatalog$ja extends Translations$lurokaCatalog$en {
	_Translations$lurokaCatalog$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get aboutPerson => 'スポットライト';
	@override String get biographyUnavailable => 'このサーバーでは経歴を利用できません。';
	@override String get filmography => 'ライブラリ内の映画＆シリーズ';
	@override String get recommended => 'おすすめ';
	@override String get browse => 'すべてのタイトル';
	@override String get collections => 'コレクション';
	@override String get browseHint => 'カタログを探索します。フィルターと並べ替えで選択範囲を調整できます。';
	@override String get recommendedHint => '次の物語を見つけましょう';
	@override String get details => '物語の裏側';
}

// Path: referenceDetails
class _Translations$referenceDetails$ja extends Translations$referenceDetails$en {
	_Translations$referenceDetails$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get oneEpisodeLeft => '残り1エピソード';
	@override String get playAll => 'すべて再生';
	@override String get present => '利用可能';
	@override String get continuing => '継続中';
	@override String get upNext => '次回';
	@override String episodesLeft({required Object count}) => '残り${count}エピソード';
}

// Path: lurokaThemes
class _Translations$lurokaThemes$ja extends Translations$lurokaThemes$en {
	_Translations$lurokaThemes$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get patina => '緑青';
	@override String get afterimage => '残像';
	@override String get letterpress => '活版印刷';
	@override String get title => 'Lurokaシネマパレット';
	@override String get coral => 'Coral';
	@override String get ocean => 'Ocean';
	@override String get jade => 'Jade';
	@override String get amethyst => 'Amethyst';
	@override String get silverScreen => '銀幕';
	@override String get blackCherry => 'ブラックチェリー';
	@override String get darkThemes => '日没後';
	@override String get lightThemes => 'デイライト';
	@override String get moreThemes => 'さらに多くのテーマ';
	@override String get moreThemesDescription => '追加のパレットとカスタムカラーを参照する';
	@override String get obsidian => 'Obsidian';
	@override String get nocturne => 'ノクターン';
	@override String get burgundy => 'Burgundy';
	@override String get slate => 'Slate';
	@override String get espresso => 'Espresso';
	@override String get pearl => 'Pearl';
	@override String get linen => 'Linen';
	@override String get sunrise => 'サンライズ';
	@override String get coastal => 'コースタル';
	@override String get latte => 'ラテ';
	@override String get sage => 'Sage';
	@override String get lavender => 'Lavender';
}

// Path: customPerformance
class _Translations$customPerformance$ja extends Translations$customPerformance$en {
	_Translations$customPerformance$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'パフォーマンス＆エフェクト';
	@override String get fireStickMode => '低電力デバイスモード';
	@override String get description => 'エフェクトを減らし、静止画の背景、720pに制限したアートワーク、40 MiBの画像キャッシュを使用します。有効にすると視覚エフェクトが上書きされ、無効にすると視覚エフェクトの設定が復元されます。';
	@override String get detailsTitle => 'パフォーマンス詳細';
	@override String get details => 'アクティブなエフェクト、画像キャッシュ制限、ブラウジングパフォーマンス測定';
	@override String get effectsTier => 'アクティブエフェクトレベル';
	@override String get imageCache => '画像キャッシュ制限';
	@override String get measurement => 'ブラウジング測定';
	@override String get measureInstructions => '20秒間のサンプルを開始し、ホームに戻ってリモコンでブラウジングします。ここに戻ると結果が表示されます。モードをオン/オフして同じ操作を繰り返し比較します。これはFlutterのUI処理を測定するもので、ビデオデコーダーのパフォーマンスではありません。';
	@override String get startSample => '20秒間のサンプルを開始';
	@override String get stopSample => '今すぐサンプルを終了';
	@override String get sampling => 'サンプル中 — ホームに戻ってブラウジングしてください。結果はここに保持されます。';
	@override String get frames => 'サンプルされたフレーム数';
	@override String get slowFrames => '予算超過フレーム';
	@override String get buildP95 => 'UI構築時間（95パーセンタイル）';
	@override String get rasterP95 => 'ラスタ時間（95パーセンタイル）';
	@override String get frameBudget => 'フレームあたりの予算';
	@override String get processMemory => 'サンプル終了時のアプリプロセスメモリ';
	@override String get noFrames => 'レンダリングされたフレームがキャプチャされませんでした。別のサンプルを開始してアプリをブラウジングしてください。';
}

// Path: homeLayout
class _Translations$homeLayout$ja extends Translations$homeLayout$en {
	_Translations$homeLayout$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get upcomingRestoreHint => '「ホームをカスタマイズ」から番組を再表示できます。';
	@override String get hideUpcoming => '今後のエピソードから非表示にする';
	@override String get hiddenUpcoming => '今後のエピソードで非表示の番組';
	@override String get noHiddenUpcoming => '非表示の番組はありません';
	@override String get manageStudios => 'スタジオを選んで注文する';
	@override String get manageStudiosDescription => 'このプロフィールに表示するスタジオを選択し、順序を調整します。';
	@override String get studioUnavailable => '選択したライブラリで見つかったスタジオのみがホームに表示されます。';
	@override String get showAllStudios => 'すべてのスタジオを表示';
	@override String get hideAllStudios => 'すべてのスタジオを非表示にする';
	@override String get reorderStudio => 'スタジオの順番を変更する';
	@override String get tvSpotlightStyle => 'スポットライトのスタイル';
	@override String get immersiveCinema => '没入型シネマ';
	@override String get livingSpotlight => 'ライブスポットライト';
	@override String get landscapeCards => '横長';
	@override String get posterCards => 'ポスター';
	@override String get episodeThumbnails => '「Continue Watching」のエピソード画像';
	@override String get episodeThumbnailsDescription => '「継続視聴」と「次へ」で、シリーズやシーズンのポスターの代わりにエピソードの画像を表示します。';
	@override String get spotlightSource => '注目コンテンツの表示元';
	@override String get spotlightSourceDescription => '「For You」は、お気に入りやライブラリ タイトルとともに、このデバイスでのこのプロファイルの表示アクティビティを使用します。';
	@override String get spotlightForYou => 'あなたのために';
	@override String get spotlightForYouDescription => 'このデバイスでのこのプロファイルの視聴アクティビティを使用して、視聴しているもの、お気に入り、新規追加、トレンドを組み合わせたもの。';
	@override String get spotlightTrending => 'トレンド';
	@override String get spotlightTrendingDescription => '人気の映画や番組がライブラリにあります。';
	@override String get spotlightContinue => '視聴を続ける';
	@override String get spotlightContinueDescription => '開始したタイトルと継続できるエピソード。';
	@override String get spotlightFavorites => 'お気に入りから';
	@override String get spotlightInspired => 'あなたの閲覧にインスピレーションを受けて';
	@override String get spotlightNextUp => '次は';
	@override String get title => 'ホームをカスタマイズ';
	@override String get description => 'このプロフィールの行の順序と表示/非表示を選択します。行を選択して移動または非表示にします。';
	@override String get rows => 'ホーム行';
	@override String get progressLayout => '視聴を続けて次へ';
	@override String get progressCombined => '1列に結合';
	@override String get progressSeparate => '別々の行';
	@override String get progressDescription => 'サーバーでサポートされている場合は、Next Up を分離します。他のサーバーは結合されたままになります。';
	@override String get visible => '表示';
	@override String get hidden => '非表示';
	@override String get showRow => '行を表示';
	@override String get hideRow => '行を非表示';
	@override String get moveUp => '上へ移動';
	@override String get moveRow => '行を移動';
	@override String get moveToTop => '先頭へ移動';
	@override String get moveToBottom => '末尾へ移動';
	@override String get undo => '元に戻す';
	@override String get serverArt => 'サーバーの画像を優先';
	@override String get minimal => 'シンプル';
	@override String get addRow => '行を追加';
	@override String get cardStyle => 'カードのスタイル';
	@override String get rowSearch => '行を検索';
	@override String get progressHelp => '「視聴を続ける」には途中まで見た映画やエピソード、「次のエピソード」にはシリーズの次の話が表示されます。1 行にまとめるか、2 行に分けられます。';
	@override String windowDays({required Object count}) => '${count}日間';
	@override String get moveDown => '下へ移動';
	@override String get pinnedCollections => 'ピン留めされたコレクション';
	@override String get pinInstructions => 'コレクションのメニューを開いて「ホームにピン留め」を選択します。ここでピン留めされたコレクションを選択するとショートカットが削除されます。';
	@override String get pinCollection => 'ホームにピン留め';
	@override String get unpinCollection => 'ホームからピンを外す';
	@override String get reset => 'デフォルトの行を復元';
	@override String get resetDescription => 'このプロフィールのオリジナルの行順を復元してすべての行を表示しますか？ピン留めされたコレクションは保持されます。';
	@override String get saveFailed => 'ホームレイアウトを保存できませんでした。もう一度お試しください。';
	@override String get emptyHint => '行が非表示になっている可能性があります。ホームをカスタマイズを開いて再表示してください。';
	@override String get upcomingEpisodes => '今後のエピソード';
	@override String get upcomingFavorites => 'お気に入り';
	@override String get upcomingWatched => '以前に視聴した作品';
	@override String get upcomingBoth => 'お気に入りと以前に視聴した作品';
	@override String get upcomingWatchedFavorites => '視聴履歴のあるお気に入り';
	@override String get upcomingAll => 'すべての番組';
	@override String get upcomingOff => 'オフ';
	@override String airDate({required Object date}) => '放送日: ${date}';
	@override String get upcomingHint => '今後の放送日は、この行が有効な場合のみバックグラウンドで確認されます。結果には制限があり、サーバーでまだ利用できない場合があります。';
}

// Path: screenTime
class _Translations$screenTime$ja extends Translations$screenTime$en {
	_Translations$screenTime$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'スクリーンタイム';
	@override String get description => 'このプロフィールで動画視聴に費やした時間を確認';
	@override String get today => '今日';
	@override String get thisWeek => '今週';
	@override String get thisMonth => '今月';
	@override String get lessThanMinute => '1分未満';
	@override String minutes({required Object count}) => '${count}分';
	@override String hours({required Object count}) => '${count}時間';
	@override String hoursMinutes({required Object hours, required Object minutes}) => '${hours}時間${minutes}分';
}

// Path: activityStats
class _Translations$activityStats$ja extends Translations$activityStats$en {
	_Translations$activityStats$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '視聴統計';
	@override String get period => '期間';
	@override String get last7Days => '7日間';
	@override String get last30Days => '30日間';
	@override String get last90Days => '90日間';
	@override String get thisYear => '年';
	@override String get allTime => '全期間';
	@override String get heroAllTime => '合計';
	@override String get heroDailyAverage => '日平均';
	@override String get consistency => '継続性';
	@override String get currentStreak => '現在の連続記録';
	@override String dayCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n,
		one: '${n}日',
		other: '${n}日間',
	);
	@override String get longestStreak => '最長連続記録';
	@override String get bestDay => '最高の日';
	@override String get bestWeek => '最高の週';
	@override String get trendTitle => '視聴時間';
	@override String get trendToday => '今日';
	@override String gapDetail({required Object range, required Object stat}) => '${range}に${stat}';
	@override String get patternsTitle => 'あなたのパターン';
	@override String mostlyKind({required Object kind}) => 'ほとんどが ${kind}';
	@override String get weekdayTitle => '曜日別';
	@override String get hoursTitle => '時間帯別';
	@override String get amLabel => '午前';
	@override String get pmLabel => '午後';
	@override String get kindsTitle => 'カテゴリー別';
	@override String get kindMovie => '映画';
	@override String get kindTv => 'TV';
	@override String get kindLiveTv => 'Live TV';
	@override String get kindMusic => '音楽';
	@override String get kindOther => 'その他';
	@override String get topTitlesTitle => '最も視聴されたタイトル';
	@override String get sessionsTitle => '最近のセッション';
	@override String get recentViewingTitle => '最近の閲覧';
	@override String get recentViewingHint => '選択した期間内の合計視聴時間。日付は最新の視聴回数を示します。';
	@override String get showMore => 'もっと見る';
	@override String get sessionNoTitle => '未識別の再生';
	@override String get emptyTitle => 'まだ何もありません';
	@override String get emptyBody => '何かを見ると、ここに統計が蓄積されていきます。';
	@override String get noDataInPeriod => 'この期間に記録された再生はありません。';
	@override String get patternsTab => '視聴傾向';
	@override String get moviesFilter => '映画';
	@override String get episodesFilter => 'エピソード';
	@override String get datesFilter => '日付';
	@override String titlesPlayed({required Object count}) => '再生した作品: ${count} · エピソードは個別に計算';
	@override String get previousPeriod => '前の期間';
	@override String lifetimeSummary({required Object total, required Object average}) => '全期間: ${total} · 1日平均: ${average}';
	@override String get dailyAverage => '1日平均';
	@override String get allKinds => 'すべて';
	@override String get titlesPlayedLabel => '再生した作品';
	@override String get ledgerScope => 'このプロフィールのローカルなLuroka再生記録に基づきます。サーバーの視聴履歴や他のアプリでの再生は含まれません。';
	@override String chartScale({required Object duration}) => '目盛り: 0 – ${duration}';
	@override String get gettingStarted => '視聴記録の収集が始まったばかりです。数日間視聴すると傾向が表示されます。';
	@override String get history => '履歴';
	@override String get insufficientHistory => '履歴が不足しています';
	@override String get monthlyRecap => '月間まとめ';
	@override String get noMatches => 'このフィルターに一致する視聴記録はありません。';
	@override String get activeDays => '視聴した日数';
	@override String get measurementHint => '時間は記録された再生時間であり、視聴を完了した作品を示すものではありません。';
	@override String get historyError => '履歴を読み込めませんでした。もう一度お試しください。';
	@override String get watchedPeriod => 'この期間の視聴時間';
	@override String monthWatched({required Object duration}) => '今月の視聴時間: ${duration}';
	@override String get drillDown => 'この日付の視聴記録を表示';
	@override String get searchHistory => '視聴履歴を検索';
	@override String get clearDates => '日付をクリア';
	@override String get playedHint => 'エピソードは個別に計算されます。再生時間は視聴完了を意味しません。';
	@override String get allHistory => 'すべての履歴を表示';
	@override String get overview => '概要';
}

// Path: search
class _Translations$search$ja extends Translations$search$en {
	_Translations$search$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get bestMatch => '最も関連性の高い結果';
	@override String get voice => '音声検索';
	@override String get hint => '映画、番組、音楽を検索…';
	@override String get tryDifferentTerm => '別の検索語をお試しください';
	@override String get searchYourMedia => 'メディアを検索';
	@override String get enterTitleActorOrKeyword => 'タイトル、俳優、またはキーワードを入力';
	@override String get people => '人物';
	@override String get recentSearches => '最近の検索';
	@override String get clearHistory => '履歴をクリア';
}

// Path: hotkeys
class _Translations$hotkeys$ja extends Translations$hotkeys$en {
	_Translations$hotkeys$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String setShortcutFor({required Object actionName}) => '${actionName}のショートカットを設定';
	@override String get clearShortcut => 'ショートカットをクリア';
	@override String get noShortcutSet => 'ショートカット未設定';
	@override String get currentShortcut => '現在のショートカット:';
	@override String get pressToRecord => '選択してショートカットを記録';
	@override String get recordingShortcut => 'ショートカットを押してください';
	@override late final _Translations$hotkeys$actions$ja actions = _Translations$hotkeys$actions$ja._(_root);
}

// Path: fileInfo
class _Translations$fileInfo$ja extends Translations$fileInfo$en {
	_Translations$fileInfo$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ファイル情報';
	@override String get overview => '概要';
	@override String get video => '映像';
	@override String get audio => '音声';
	@override String get subtitles => '字幕';
	@override String get images => '埋め込み画像';
	@override String get dataStreams => 'データストリーム';
	@override String get lyrics => '歌詞';
	@override String get file => 'ファイル';
	@override String get attachments => '添付ファイル';
	@override String get delivery => '配信';
	@override String versionCounter({required Object index, required Object count}) => 'バージョン ${index} / ${count}';
	@override String fileCounter({required Object index, required Object count}) => 'ファイル ${index} / ${count}';
	@override String get noStreams => 'サーバーはこのファイルにストリームがないと報告しました。';
	@override String get copyPath => 'パスをコピー';
	@override String get pathCopied => 'ファイルパスをコピーしました';
	@override String get codec => 'コーデック';
	@override String get codecTag => 'コーデックタグ';
	@override String get resolution => '解像度';
	@override String get codedResolution => '符号化解像度';
	@override String get bitrate => 'ビットレート';
	@override String get frameRate => 'フレームレート';
	@override String get rotation => '回転';
	@override String get comment => 'コメント';
	@override String get audioDescription => '音声解説';
	@override String get headerCompression => 'ヘッダー圧縮';
	@override String get sidecarFile => 'サイドカーファイル';
	@override String get transportTimestamp => 'トランスポートタイムスタンプ';
	@override String get displayOffset => '表示オフセット';
	@override String get previewFailureCode => 'プレビュー失敗コード';
	@override String get previewRetries => 'プレビュー再試行回数';
	@override String get aspectRatio => 'アスペクト比';
	@override String get pixelAspectRatio => 'ピクセルアスペクト比';
	@override String get profile => 'プロファイル';
	@override String get level => 'レベル';
	@override String get bitDepth => 'ビット深度';
	@override String get pixelFormat => 'ピクセルフォーマット';
	@override String get colorSpace => '色空間';
	@override String get colorRange => '色範囲';
	@override String get colorPrimaries => '色原色';
	@override String get colorTransfer => 'カラートランスファー';
	@override String get chromaSubsampling => 'クロマサブサンプリング';
	@override String get chromaLocation => 'クロマ位置';
	@override String get scanType => 'スキャンタイプ';
	@override String get interlaced => 'インターレース';
	@override String get anamorphic => 'アナモルフィック';
	@override String get referenceFrames => '参照フレーム数';
	@override String get dynamicRange => 'ダイナミックレンジ';
	@override String get dolbyVision => 'Dolby Vision';
	@override String get dolbyVisionLevel => 'Dolby Vision レベル';
	@override String get dolbyVisionVersion => 'Dolby Vision バージョン';
	@override String get dolbyVisionLayers => 'Dolby Vision レイヤー';
	@override String get baseLayerCompatibility => 'ベースレイヤー互換性';
	@override String get avcBitstream => 'AVC ビットストリーム';
	@override String get nalLengthSize => 'NAL 長さサイズ';
	@override String get scalingMatrix => 'カスタムスケーリングマトリックス';
	@override String get streamIdentifier => 'ストリーム識別子';
	@override String get streamIndex => 'ストリームインデックス';
	@override String get streamId => 'ストリーム ID';
	@override String get language => '言語';
	@override String get languageCode => '言語コード';
	@override String get streamTitle => 'トラックタイトル';
	@override String get channels => 'チャンネル';
	@override String get sampleRate => 'サンプルレート';
	@override String get spatialAudio => '空間オーディオ';
	@override String get textBased => 'テキストベース';
	@override String get subtitleFormat => 'サイドカーフォーマット';
	@override String get provider => 'プロバイダー';
	@override String get matchScore => '一致スコア';
	@override String get externalDelivery => '個別に配信可能';
	@override String get sidecarPath => 'サイドカーパス';
	@override String get sourceStream => 'コピー元';
	@override String get temporary => '一時的';
	@override String get timeBase => 'タイムベース';
	@override String get overallBitrate => '全体ビットレート';
	@override String get path => 'パス';
	@override String get fileName => 'ファイル名';
	@override String get size => 'サイズ';
	@override String get totalSize => '合計サイズ';
	@override String get container => 'コンテナ';
	@override String get duration => '長さ';
	@override String get previewThumbnails => 'プレビューサムネイル';
	@override String get previewIndex => 'プレビューインデックス';
	@override String get packetLength => 'パケット長';
	@override String get filePresent => 'ファイルあり';
	@override String get fileReadable => 'サーバーから読み取り可能';
	@override String get streamPath => 'ストリームパス';
	@override String get optimizedForStreaming => 'ストリーミング最適化';
	@override String get has64bitOffsets => '64ビットオフセット';
	@override String get protocol => 'プロトコル';
	@override String get mediaType => 'メディアタイプ';
	@override String get sourceKind => 'ソース種別';
	@override String get optimizedVersion => '最適化バージョン';
	@override String get optimizationTarget => '最適化ターゲット';
	@override String get deletedAt => '削除済み';
	@override String get remoteSource => 'リモートソース';
	@override String get infiniteStream => '無限ストリーム';
	@override String get directPlay => 'ダイレクト再生';
	@override String get directStream => 'ダイレクトストリーム';
	@override String get transcoding => 'トランスコード';
	@override String get etag => 'ETag';
	@override String get versionId => 'バージョン ID';
	@override String get fileId => 'ファイル ID';
	@override String get defaultAudioTrack => 'デフォルト音声トラック';
	@override String get defaultSubtitleTrack => 'デフォルト字幕トラック';
	@override String get subtitlesOff => 'オフ';
	@override String get flagDefault => 'デフォルト';
	@override String get flagForced => '強制';
	@override String get flagSelected => '選択済み';
	@override String get flagExternal => '外部';
	@override String get flagHearingImpaired => '聴覚障害者向け';
	@override String get flagDub => '吹替';
	@override String get flagOriginal => 'オリジナル';
	@override String get channelsMono => 'モノラル';
	@override String dolbyVisionProfile({required Object profile}) => 'プロファイル${profile}';
}

// Path: mediaMenu
class _Translations$mediaMenu$ja extends Translations$mediaMenu$en {
	_Translations$mediaMenu$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get markAsWatched => '視聴済みにする';
	@override String get markAsUnwatched => '未視聴にする';
	@override String get clearProgress => '進捗をクリア';
	@override String get removeFromContinueWatching => '視聴中から削除';
	@override String get viewDetails => '詳細を表示';
	@override String get goToSeries => 'シリーズへ移動';
	@override String get shufflePlay => 'シャッフル再生';
	@override String get shuffleNotAvailableOffline => 'オフラインではシャッフルを利用できません';
	@override String get fileInfo => 'ファイル情報';
	@override String get deleteEpisodeFromServer => 'サーバーからエピソードを削除';
	@override String get deleteSeasonFromServer => 'サーバーからシーズンを削除';
	@override String get deleteShowFromServer => 'サーバーから番組を削除';
	@override String get deleteMovieFromServer => 'サーバーから映画を削除';
	@override String get deleteEpisodeTitle => 'このエピソードを削除しますか？';
	@override String get deleteSeasonTitle => 'このシーズンを削除しますか？';
	@override String get deleteShowTitle => 'この番組を削除しますか？';
	@override String get deleteMovieTitle => 'この映画を削除しますか？';
	@override String get deleteEpisodeConfirm => 'エピソードを削除';
	@override String get deleteSeasonConfirm => 'シーズンを削除';
	@override String get deleteShowConfirm => '番組を削除';
	@override String get deleteMovieConfirm => '映画を削除';
	@override String get deleteAnyway => 'それでも削除';
	@override String confirmDeleteTarget({required Object title}) => 'サーバーから「${title}」を完全に削除しますか？';
	@override String get deleteMultipleWarning => 'すべてのエピソードとそのファイルが含まれます。';
	@override String deleteEpisodeCountWarning({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n,
		one: 'このアイテムには${n}個のエピソードが保存されており、それとそのファイルが削除されます。',
		other: '中の全${n}エピソードとそのファイルが削除されます。',
	);
	@override String deleteMultiPartWarning({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n,
		one: 'このアイテムは${n}個のファイルとして保存されており、削除されます。',
		other: 'このアイテムは${n}個のファイルにまたがって保存されており、すべて削除されます。',
	);
	@override String deleteSharedFileHeading({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n,
		one: '同じファイルには他の${n}個のエピソードも保存されており、これらも削除されます：',
		other: '同じファイルに保存されている他の${n}エピソードも削除されます：',
	);
	@override String get deleteScopeUnverifiedProbeFailed => 'Lurokaは削除対象のファイルを確認できなかったため、上記のアイテム以上に削除される可能性があります。キャンセルして再試行するか、それでも削除してください。';
	@override String get deleteScopeUnverifiedNoFileInfo => 'サーバーがこのアイテムのファイル情報を提供しなかったため、Lurokaは削除対象のファイルを確認できません。上記のアイテム以上に削除される可能性があります。';
	@override String get mediaDeletedSuccessfully => 'メディアアイテムを正常に削除しました';
	@override String get mediaFailedToDelete => 'メディアアイテムの削除に失敗しました';
	@override String get rate => '評価';
	@override String get playFromBeginning => '最初から再生';
	@override String get playVersion => 'バージョンを選んで再生…';
	@override String get removeFromNextUp => '次に見るから削除';
}

// Path: rateSheet
class _Translations$rateSheet$ja extends Translations$rateSheet$en {
	_Translations$rateSheet$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '評価';
	@override String get server => 'サーバー';
	@override String get favorite => 'お気に入り';
	@override String get favorited => 'お気に入りに追加済み';
	@override String get saved => '保存済み';
	@override String get notAvailable => '一致なし';
	@override String get noConnectedServices => '評価するには、設定でサービスを接続してください。';
	@override String get addFavorite => 'お気に入りに追加';
	@override String get removeFavorite => 'お気に入りから削除';
}

// Path: accessibility
class _Translations$accessibility$ja extends Translations$accessibility$en {
	_Translations$accessibility$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String mediaCardMovie({required Object title}) => '${title}、映画';
	@override String mediaCardShow({required Object title}) => '${title}、テレビ番組';
	@override String mediaCardEpisode({required Object title, required Object episodeInfo}) => '${title}、${episodeInfo}';
	@override String mediaCardSeason({required Object title, required Object seasonInfo}) => '${title}、${seasonInfo}';
	@override String get mediaCardWatched => '視聴済み';
	@override String mediaCardPartiallyWatched({required Object percent}) => '${percent}パーセント視聴済み';
	@override String get mediaCardUnwatched => '未視聴';
	@override String get tapToPlay => 'タップして再生';
	@override String get decrease => '下げる';
	@override String get increase => '上げる';
	@override String decreaseValue({required Object label}) => '${label}を下げる';
	@override String increaseValue({required Object label}) => '${label}を上げる';
	@override String get hue => '色相';
	@override String get saturation => '彩度';
	@override String get brightness => '明るさ';
	@override String get hexColor => '16進カラー';
	@override String get expandText => 'テキストを展開';
	@override String get collapseText => 'テキストを折りたたむ';
	@override String get alphabetNavigation => 'アルファベットナビゲーション';
	@override String get alphabetScrollHint => '上下にスワイプして文字ごとに移動';
	@override String rowColumnPosition({required Object rowCount, required Object row, required Object columnCount, required Object column}) => '${rowCount}行中${row}行、${columnCount}列中${column}列';
	@override String rowPosition({required Object rowCount, required Object row}) => '${rowCount}行中${row}行';
	@override String get autoScrollPlay => '自動スクロールを再生';
	@override String get autoScrollPause => '自動スクロールを一時停止';
	@override String get hueShort => 'H';
	@override String get saturationShort => 'S';
	@override String get valueShort => 'V';
}

// Path: tooltips
class _Translations$tooltips$ja extends Translations$tooltips$en {
	_Translations$tooltips$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get shufflePlay => 'シャッフル再生';
	@override String get playTrailer => '予告編を再生';
	@override String get markAsWatched => '視聴済みにする';
	@override String get markAsUnwatched => '未視聴にする';
}

// Path: audioTracks
class _Translations$audioTracks$ja extends Translations$audioTracks$en {
	_Translations$audioTracks$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String track({required Object n}) => '音声トラック${n}';
}

// Path: videoControls
class _Translations$videoControls$ja extends Translations$videoControls$en {
	_Translations$videoControls$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get audioLabel => '音声';
	@override String get subtitlesLabel => '字幕';
	@override String addTime({required Object amount, required Object unit}) => '+${amount}${unit}';
	@override String get letterbox => 'レターボックス';
	@override String get fillScreen => '画面を埋める';
	@override String get stretch => '引き延ばす';
	@override String get lockRotation => '回転をロック';
	@override String get unlockRotation => '回転のロックを解除';
	@override String get timerActive => 'タイマー動作中';
	@override String playbackWillPauseIn({required Object duration}) => '再生は${duration}後に一時停止します';
	@override String get sleepTimerEndOfVideo => '現在の動画の最後';
	@override String get sleepTimerStopAtHeader => '停止のタイミング';
	@override String get sleepTimerDurationHeader => 'タイマー';
	@override String get playbackWillPauseAtEnd => '再生はこの動画の最後に一時停止します';
	@override String get stillWatching => 'まだ視聴中ですか？';
	@override String pausingIn({required Object seconds}) => '${seconds}秒後に一時停止';
	@override String get continueWatching => '続ける';
	@override String get autoPlayNext => '次を自動再生';
	@override String get playNext => '次を再生';
	@override String get playButton => '再生';
	@override String get pauseButton => '一時停止';
	@override String get playbackPaused => '一時停止中';
	@override String get playbackResumed => '再生中';
	@override String get loadingVideo => '動画を読み込み中';
	@override String get showPlaybackControls => '再生コントロールを表示';
	@override String get hidePlaybackControls => '再生コントロールを非表示';
	@override String seekBackwardButton({required Object seconds}) => '${seconds}秒戻る';
	@override String seekForwardButton({required Object seconds}) => '${seconds}秒進む';
	@override String get previousButton => '前のエピソード';
	@override String get nextButton => '次のエピソード';
	@override String get previousChapterButton => '前のチャプター';
	@override String get nextChapterButton => '次のチャプター';
	@override String get muteButton => 'ミュート';
	@override String get unmuteButton => 'ミュート解除';
	@override String get settingsButton => '再生設定';
	@override String get infoButton => '情報';
	@override String get tracksButton => '音声と字幕';
	@override String get chaptersButton => 'チャプター';
	@override String get versionQualityButton => 'バージョンと画質';
	@override String get versionColumnHeader => 'バージョン';
	@override String get qualityColumnHeader => '画質';
	@override String get qualityOriginal => 'オリジナル';
	@override String qualityPresetLabel({required Object resolution, required Object bitrate}) => '${resolution}p ${bitrate} Mbps';
	@override String qualityBitrateLabel({required Object bitrate}) => '${bitrate} Mbps';
	@override String get subtitleOptions => '字幕オプション';
	@override String get transcodeUnavailableFallback => 'トランスコードは利用できません — オリジナル画質で再生中';
	@override String get subtitleUnavailableFallback => '選択した字幕を読み込めませんでした — 字幕なしで再生を続けます';
	@override String get pipButton => 'ピクチャーインピクチャーモード';
	@override String get aspectRatioButton => 'アスペクト比';
	@override String get ambientLighting => 'アンビエントライティング';
	@override String get fullscreenButton => 'フルスクリーンに入る';
	@override String get exitFullscreenButton => 'フルスクリーンを終了';
	@override String get alwaysOnTopButton => '常に前面に表示';
	@override String get rotationLockButton => '回転ロック';
	@override String get lockScreen => '画面をロック';
	@override String get screenLockButton => '画面ロック';
	@override String get longPressToUnlock => '長押しでロック解除';
	@override String get timelineSlider => '動画タイムライン';
	@override String get volumeSlider => '音量レベル';
	@override String endsAt({required Object time}) => '${time}に終了';
	@override String get pipActive => 'ピクチャーインピクチャーで再生中';
	@override String get pipFailed => 'ピクチャーインピクチャーの開始に失敗しました';
	@override String get screenshotSaved => 'スクリーンショットを保存しました';
	@override String get screenshotFailed => 'スクリーンショットを撮れませんでした';
	@override String zoomPercent({required Object percent}) => 'ズーム ${percent}%';
	@override String volumePercent({required Object percent}) => '音量 ${percent}%';
	@override late final _Translations$videoControls$pipErrors$ja pipErrors = _Translations$videoControls$pipErrors$ja._(_root);
	@override String get chapters => 'チャプター';
	@override String get noChaptersAvailable => 'チャプターがありません';
	@override String get queue => 'キュー';
	@override String get noQueueItems => 'キューにアイテムがありません';
	@override String get noAudioDevicesAvailable => 'オーディオデバイスがありません';
	@override String get searchSubtitles => '字幕を検索';
	@override String get language => '言語';
	@override String get noSubtitlesFound => '字幕が見つかりません';
	@override String get subtitleDownloaded => '字幕をダウンロードしました';
	@override String get subtitleDownloadedNotApplied => '字幕はダウンロードされましたが、選択できませんでした';
	@override String get subtitleDownloadFailed => '字幕のダウンロードに失敗しました';
	@override String get searchLanguages => '言語を検索…';
	@override String get skipIntro => 'イントロをスキップ';
	@override String get skipCredits => 'クレジットをスキップ';
	@override String get nextEpisode => '次のエピソード';
	@override String subtitleTrack({required Object n}) => 'トラック${n}';
	@override String subtitleFile({required Object name}) => '字幕${name}';
	@override String forcedTrack({required Object label}) => '${label}（強制）';
	@override String get osdSubtitlesOff => '字幕: オフ';
	@override String osdSubtitles({required Object track}) => '字幕: ${track}';
	@override String osdAudio({required Object track}) => '音声: ${track}';
}

// Path: messages
class _Translations$messages$ja extends Translations$messages$en {
	_Translations$messages$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get markedAsWatched => '視聴済みにしました';
	@override String get markedAsUnwatched => '未視聴にしました';
	@override String get markedAsWatchedOffline => '視聴済みにしました（オンライン時に同期）';
	@override String get markedAsUnwatchedOffline => '未視聴にしました（オンライン時に同期）';
	@override String autoRemovedWatchedDownload({required Object title}) => '自動削除: ${title}';
	@override String autoRemovedWatchedDownloads({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n,
		one: '視聴済みの${n}件のダウンロードを自動削除しました',
		other: '視聴済みダウンロードを${n}件自動削除しました',
	);
	@override String get removedFromContinueWatching => '視聴中から削除しました';
	@override String errorLoading({required Object error}) => 'エラー: ${error}';
	@override String get searchPartialResults => '一部のメディアサーバーを検索できませんでした。利用可能な結果を表示しています。';
	@override String get streamInterrupted => 'ストリームが中断されました。再生を押すかシークして再試行してください。';
	@override String get liveStreamInterrupted => 'ライブストリームが中断されました。再生を押して再試行してください。';
	@override String get fileInfoNotAvailable => 'ファイル情報が利用できません';
	@override String get playbackAuthenticationRequired => 'このアイテムを再生するには、メディアサーバーにもう一度サインインしてください。';
	@override String get playbackServerUnavailable => 'メディアサーバーを利用できません。しばらくしてからもう一度お試しください。';
	@override String get playbackDataInvalid => 'サーバーから無効な再生情報が返されました。';
	@override String get playbackCancelled => '再生がキャンセルされました。';
	@override String get playbackFailed => '再生を開始できませんでした。';
	@override String playbackFailedDetail({required Object error}) => '再生を開始できませんでした: ${error}';
	@override String get audioOutputFailed => 'オーディオ出力が応答しなくなりました。テレビやレシーバーの音声接続を確認してください。他のアプリでも音が出ない場合は、デバイスを再起動してください。';
	@override String get mediaUnavailable => 'このコンテンツは利用できなくなりました。';
	@override String errorLoadingFileInfo({required Object error}) => 'ファイル情報の読み込みエラー: ${error}';
	@override String get errorLoadingSeries => 'シリーズの読み込みエラー';
	@override String get musicNotSupported => '音楽の再生はまだサポートされていません';
	@override String get noDescriptionAvailable => '説明はありません';
	@override String get noProfilesAvailable => '利用可能なプロフィールがありません';
	@override String get contactAdminForProfiles => 'プロフィールを追加するには、サーバー管理者に連絡してください';
	@override String get unableToDetermineLibrarySection => 'このアイテムのライブラリセクションを判別できません';
	@override String get logsCleared => 'ログをクリアしました';
	@override String get logsCopied => 'ログをクリップボードにコピーしました';
	@override String get noLogsAvailable => 'ログがありません';
	@override String libraryScanning({required Object title}) => '「${title}」をスキャン中…';
	@override String libraryScanStarted({required Object title}) => '"${title}"のライブラリスキャンを開始しました';
	@override String libraryScanFailed({required Object error}) => 'ライブラリのスキャンに失敗しました: ${error}';
	@override String metadataRefreshing({required Object title}) => '「${title}」のメタデータを更新中…';
	@override String metadataRefreshStarted({required Object title}) => '"${title}"のメタデータ更新を開始しました';
	@override String metadataRefreshFailed({required Object error}) => 'メタデータの更新に失敗しました: ${error}';
	@override String get logoutConfirm => 'ログアウトしてもよろしいですか？';
	@override String get logoutDeviceConfirm => 'このデバイスの Luroka からログアウトしますか?キッズ プロファイル、サーバー アカウント、ダウンロードしたメディアを含むすべてのプロファイルがこのデバイスから削除されます。後で再度サインインできます。';
	@override String get noSeasonsFound => 'シーズンが見つかりません';
	@override String get seasonsLoadFailed => 'シーズンを読み込めませんでした';
	@override String get noEpisodesFound => '最初のシーズンにエピソードが見つかりません';
	@override String get noEpisodesFoundGeneral => 'エピソードが見つかりません';
	@override String get episodesLoadFailed => 'エピソードを読み込めませんでした';
	@override String get noResultsFound => '結果が見つかりません';
	@override String sleepTimerSet({required Object label}) => 'スリープタイマーを${label}に設定しました';
	@override String get noItemsAvailable => 'アイテムがありません';
	@override String get failedToCreatePlayQueueNoItems => '再生キューを作成できませんでした — アイテムがありません';
	@override String failedPlayback({required Object action, required Object error}) => '${action}に失敗しました: ${error}';
	@override String get switchingToCompatiblePlayer => '互換性のあるプレーヤーに切り替え中…';
	@override String get serverLimitTitle => '再生に失敗しました';
	@override String get serverLimitBody => 'サーバーエラー（HTTP 500）。帯域幅/トランスコード制限により拒否された可能性があります。所有者に調整を依頼してください。';
	@override String get mediaUnreadableTitle => 'ファイルを利用できません';
	@override String get mediaUnreadableBody => 'サーバーはこのアイテムを見つけましたが、そのファイルを読み取れませんでした（HTTP 404）。ファイルが移動・削除されたか、ストレージがオフラインの可能性があります。サーバーの管理者にファイルの確認とライブラリの再スキャンを依頼してください。';
	@override String get serverBusyTitle => 'ストリームを利用できません';
	@override String get serverBusyBody => 'サーバーがこのファイルのストリーミングを繰り返し拒否しました（HTTP 503）。サーバーが再起動中またはビジー状態か、ファイルのストレージがオフラインの可能性があります。しばらくしてからもう一度お試しください。問題が続く場合は、サーバーの所有者にサーバーとファイルのストレージを確認するよう依頼してください。';
	@override String get playbackNotAllowedTitle => '再生が許可されていません';
	@override String get playbackNotAllowedBody => 'サーバーがこのアイテムのストリーミングを拒否しました（HTTP 403）。お使いのアカウントに再生の権限がないか、サーバーがローカルネットワーク内での再生のみを許可している可能性があります。';
	@override String get logsUploaded => 'ログをアップロードしました';
	@override String get logsUploadFailed => 'ログのアップロードに失敗しました';
	@override String get logId => 'ログID';
	@override String get burnedSubtitlesUseMenu => '字幕はこのストリームに焼き付けられています。字幕メニューから変更してください。';
	@override String get noVideoUrl => '利用可能な動画URLがありません';
	@override String get playbackNoMediaSources => 'サーバーから再生可能なメディアソースが返されませんでした';
	@override String get playbackDataNotPrepared => '再生データの準備が完了する前に再生が開始されました';
	@override String get streamSelectionUnavailable => 'このソースではストリームを選択できません';
	@override String get streamSelectionFailed => '選択したストリームを適用できませんでした';
	@override String get trackSelectionNotRemembered => 'このトラック選択は現在の再生にのみ適用されます。';
	@override String get serverUnavailableForProfile => '現在のプロフィールで利用可能なサーバーがありません';
	@override String get logSupportReference => 'サポート参照番号';
	@override String get copyFullLogId => 'ログID全体をコピー';
}

// Path: sourceLibraries
class _Translations$sourceLibraries$ja extends Translations$sourceLibraries$en {
	_Translations$sourceLibraries$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'サーバーとライブラリ';
	@override String get description => 'ホーム、検索、見つける、スタジオでLurokaが使用するライブラリを選択してください。ホーム行の順序は個別にカスタマイズできます。';
	@override String get partial => '一部のサーバーを確認できませんでした。それらのライブラリの保存済み選択は維持されます。更新して再試行してください。';
	@override String get loadFailed => 'ライブラリを読み込めませんでした。接続を確認して再試行してください。';
	@override String get notSelected => '選択したライブラリでは利用できません。';
	@override String get checkOthers => '他の接続済みソースを確認';
	@override String get otherSources => '他の接続済みソースで利用可能';
	@override String get playOnce => '1回再生';
	@override String get includeLibrary => 'このライブラリを含める';
	@override String get noOthers => '他の接続済みソースにコピーは見つかりませんでした。';
	@override String get chooseOne => '続行するには少なくとも1つのライブラリを選択してください。';
}

// Path: subtitlingStyling
class _Translations$subtitlingStyling$ja extends Translations$subtitlingStyling$en {
	_Translations$subtitlingStyling$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get text => 'テキスト';
	@override String get border => '枠線';
	@override String get background => '背景';
	@override String get fontSize => 'フォントサイズ';
	@override String get textColor => 'テキストの色';
	@override String get borderSize => '枠線サイズ';
	@override String get borderColor => '枠線の色';
	@override String get backgroundOpacity => '背景の不透明度';
	@override String get backgroundColor => '背景色';
	@override String get position => '位置';
	@override String get assOverride => 'ASSオーバーライド';
	@override String get overrideScale => '拡大縮小';
	@override String get overrideForce => '強制';
	@override String get overrideStrip => 'スタイルを削除';
	@override String get positionTop => '上';
	@override String get positionBottom => '下';
	@override String get useMargins => '余白を使用';
	@override String get useMarginsDescription => 'テキスト字幕を動画の外側の領域に表示できるようにします。スタイル付き字幕は元の配置を維持する場合があります。';
	@override String get anchorToScreen => '画面に固定';
	@override String get anchorToScreenDescription => 'ワイドスクリーン映像の下にある黒帯にテキスト字幕を表示します';
	@override String get bold => '太字';
	@override String get italic => '斜体';
	@override String get renderResolution => 'レンダリング解像度';
	@override String get renderResolutionScreen => '画面解像度';
	@override String get renderResolutionVideo => '動画解像度';
}

// Path: mpvConfig
class _Translations$mpvConfig$ja extends Translations$mpvConfig$en {
	_Translations$mpvConfig$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'mpv.conf';
	@override String get description => '高度な動画プレーヤー設定';
	@override String get presets => 'プリセット';
	@override String get noPresets => '保存済みプリセットがありません';
	@override String get saveAsPreset => 'プリセットとして保存…';
	@override String get presetName => 'プリセット名';
	@override String get presetNameHint => 'プリセットの名前を入力';
	@override String get loadPreset => '読み込み';
	@override String get deletePreset => '削除';
	@override String get presetSaved => 'プリセットを保存しました';
	@override String get presetLoaded => 'プリセットを読み込みました';
	@override String get presetDeleted => 'プリセットを削除しました';
	@override String get confirmDeletePreset => 'このプリセットを削除してもよろしいですか？';
	@override String get configPlaceholder => 'gpu-api=vulkan\nhwdec=auto\n# comment';
	@override String get lineHint => 'option=value';
	@override String get addLine => '行を追加';
	@override String get removeLine => '行を削除';
	@override String get embeddedVoHint => 'Linux では vo、gpu-context、gpu-api は無視されます。埋め込み動画は常にビデオプレーン上で vo=libmpv を通してレンダリングされ、gpu-next（ArtCNN のようなコンピュートシェーダーに必要）は埋め込みでは実行できません。';
}

// Path: dialog
class _Translations$dialog$ja extends Translations$dialog$en {
	_Translations$dialog$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get confirmAction => '操作の確認';
}

// Path: profiles
class _Translations$profiles$ja extends Translations$profiles$en {
	_Translations$profiles$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get manageProfiles => 'プロファイルの管理';
	@override String get quickAccess => 'クイックアクセス';
	@override String get signOutDevice => 'このデバイスからサインアウトする';
	@override String get addLurokaProfile => 'Lurokaプロフィールを追加';
	@override String get switchingProfile => 'プロフィールを切り替え中…';
	@override String get deleteThisProfileTitle => 'このプロフィールを削除しますか？';
	@override String deleteThisProfileMessage({required Object displayName}) => '${displayName}を削除します。接続には影響しません。';
	@override String get active => 'アクティブ';
	@override String get manage => '管理';
	@override String get delete => '削除';
	@override String get signOut => 'サインアウト';
	@override String get signOutPlexTitle => 'Plexからサインアウトしますか？';
	@override String signOutPlexMessage({required Object displayName}) => '${displayName}とすべてのPlex Homeユーザーを削除しますか？いつでも再度サインインできます。';
	@override String get signOutPlexDeleteDownloads => 'ダウンロードも削除';
	@override String get signOutPlexDeleteDownloadsDescription => 'そうでない場合はこのデバイスに残り、このアカウントに再サインインすると復元されます。';
	@override String get signedOutPlex => 'Plexからサインアウトしました。';
	@override String get signOutFailed => 'サインアウトに失敗しました。';
	@override String get sectionTitle => 'プロフィール';
	@override String get summarySingle => 'プロフィールを追加すると、管理対象ユーザーとローカルユーザーを併用できます';
	@override String summaryMultipleWithActive({required Object count, required Object activeName}) => '${count}個のプロフィール · 使用中: ${activeName}';
	@override String summaryMultiple({required Object count}) => '${count}個のプロフィール';
	@override String get removeConnectionTitle => '接続を削除しますか？';
	@override String removeConnectionMessage({required Object displayName, required Object connectionLabel}) => '${displayName}の${connectionLabel}へのアクセスを削除します。他のプロフィールには残ります。';
	@override String get deleteProfileTitle => 'プロフィールを削除しますか？';
	@override String deleteProfileMessage({required Object displayName}) => '${displayName}とその接続を削除します。サーバーは引き続き利用できます。';
	@override String get profileNameLabel => 'プロフィール名';
	@override String get pinProtectionLabel => 'PIN保護';
	@override String get pinManagedByPlex => 'PINはPlexで管理されています。plex.tvで編集してください。';
	@override String get noPinSetEditOnPlex => 'PINが設定されていません。PINを必須にするには、plex.tvでHomeユーザーを編集してください。';
	@override String get setPin => 'PINを設定';
	@override String get setPinTitle => 'PINを設定';
	@override String get confirmPinTitle => 'PINを確認';
	@override String get pinSet => 'PIN設定済み';
	@override String get changePin => '変更';
	@override String get removePin => '削除';
	@override String get connectionsLabel => '接続';
	@override String get add => '追加';
	@override String get deleteProfileButton => 'プロフィールを削除';
	@override String get noConnectionsHint => '接続がありません — このプロフィールを使うには接続を追加してください。';
	@override String get noConnections => '接続がありません';
	@override String get plexHomeAccount => 'Plex Homeアカウント';
	@override String plexAccountChip({required Object account}) => 'Plexアカウント: ${account}';
	@override String plexAccountUserChip({required Object account, required Object user}) => '${account}経由の${user}';
	@override String get connectionDefault => 'デフォルト';
	@override String connectionAs({required Object displayName}) => '${displayName}として';
	@override String get makeDefault => 'デフォルトに設定';
	@override String get removeConnection => '削除';
	@override String get profileRenamed => 'プロフィール名を変更しました。';
	@override String borrowAddTo({required Object displayName}) => '${displayName}に追加';
	@override String get borrowExplain => '別のプロフィールの接続を利用します。PINで保護されたプロフィールにはPINが必要です。';
	@override String get borrowEmpty => '利用できる接続はまだありません。';
	@override String get borrowEmptySubtitle => 'まず、別のプロフィールをPlex、JellyfinまたはEmbyに接続してください。';
	@override String get borrowLoadFailed => '利用可能な接続を読み込めませんでした。もう一度お試しください。';
	@override String borrowFromProfile({required Object displayName}) => '${displayName}から利用';
	@override String get borrowConnectionBorrowed => '接続を追加しました。';
	@override String get borrowFailed => '接続を追加できませんでした。';
	@override String get incorrectPin => 'PINが正しくありません。';
	@override String get incorrectPinTryAgain => 'PINが正しくありません。もう一度お試しください。';
	@override String get sourceProfileMissingParentAccount => '元のプロフィールに親アカウントがありません。';
	@override String get failedToLoadHomeUsers => 'Plex Homeユーザーを読み込めませんでした。接続を確認して、もう一度お試しください。';
	@override String get failedToVerifyPin => 'PINを確認できませんでした。';
	@override String get newProfile => '新しいプロフィール';
	@override String get profileNameHint => '例：ゲスト、キッズ、ファミリールーム';
	@override String get pinProtectionOptional => 'PIN保護（オプション）';
	@override String get pinExplain => 'プロフィール切り替えには4桁のPINが必要です。';
	@override String get continueButton => '続ける';
	@override String get pinsDontMatch => 'PINが一致しません';
	@override String get tokenIdentityMismatch => 'Plexプロフィールのトークンから予期しないサーバーが特定されました';
}

// Path: connections
class _Translations$connections$ja extends Translations$connections$en {
	_Translations$connections$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get sectionTitle => '接続';
	@override String get addConnection => '接続を追加';
	@override String get addConnectionSubtitleNoProfile => 'Plexでサインインするか、JellyfinまたはEmbyサーバーに接続';
	@override String addConnectionSubtitleScoped({required Object displayName}) => '${displayName}に追加：Plex、Jellyfin、Emby、または別のプロフィールの接続';
	@override String sessionExpiredOne({required Object name}) => '${name} のセッションの有効期限が切れました';
	@override String sessionExpiredMany({required Object count}) => '${count} 台のサーバーのセッションの有効期限が切れました';
	@override String accessDeniedOne({required Object name}) => '${name} がこのアカウントへのアクセスを拒否しました';
	@override String accessDeniedMany({required Object count}) => '${count} 台のサーバーがこのアカウントへのアクセスを拒否しました';
	@override String get signInAgain => '再度サインイン';
	@override String editMediaBrowserTitle({required Object product}) => '${product}接続を編集';
	@override String editMediaBrowserIntro({required Object serverName}) => '${serverName}のURLを追加または削除します。Lurokaは到達可能なURLのうち、レイテンシーが最も低いものを使用します。';
}

// Path: serversAccounts
class _Translations$serversAccounts$ja extends Translations$serversAccounts$en {
	_Translations$serversAccounts$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'サーバー＆アカウント';
	@override String get subtitle => 'Plex、Jellyfin、Embyサーバーのサインイン状態';
	@override String get online => 'オンライン';
	@override String get offline => 'オフライン';
	@override String get unknown => 'ここでは未サインイン';
	@override String get usedByNone => 'どのプロフィールでも未使用';
	@override String usedByOne({required Object name}) => '${name}が使用中';
	@override String usedByMany({required Object name, required Object count}) => '${name}と他${count}人が使用中';
	@override String serversOnline({required Object total, required Object online}) => '${total}台中${online}台のサーバーがオンライン';
	@override String get noServers => 'まだ何も接続されていません。PlexアカウントまたはJellyfin/Embyサーバーを追加してください。';
	@override String get editUrls => 'サーバーURLを編集';
}

// Path: accountPreferences
class _Translations$accountPreferences$ja extends Translations$accountPreferences$en {
	_Translations$accountPreferences$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get sectionTitle => 'アカウント設定';
	@override String hubSubtitleSingle({required Object account}) => '音声・字幕・ライブラリのオプションは${account}に保存されています';
	@override String hubSubtitleMultiple({required Object count}) => '音声・字幕・ライブラリのオプションは${count}個のアカウントに保存されています';
	@override String get pickAccount => '各アカウントに独自の設定が保存されています。編集するアカウントを選択してください。';
	@override String get storedOnAccount => 'これらのオプションはサーバー アカウントに保存され、他のデバイスを含め、そのアカウントを使用するすべての Luroka プロファイルとアプリによって共有されます。';
	@override String get noAccounts => '設定できるアカウントがありません';
	@override String get noAccountsHint => 'Plexにサインインするか、JellyfinまたはEmbyサーバーに接続すると、そのアカウントに保存された設定がここに表示されます。';
	@override String get unavailable => 'このアカウントにアクセスできません';
	@override String get loadFailed => 'この設定を読み込めませんでした';
	@override String get noPreference => '指定なし';
	@override String get notSet => '未設定';
	@override late final _Translations$accountPreferences$groups$ja groups = _Translations$accountPreferences$groups$ja._(_root);
	@override String get preferredAudioLanguage => '優先音声言語';
	@override String get autoSelectAudio => '言語で音声を選択';
	@override String get autoSelectAudioDescription => 'オフにすると、ファイルでデフォルトとマークされた音声トラックがそのまま使われます。';
	@override String get preferredSubtitleLanguage => '優先字幕言語';
	@override String get subtitleMode => '字幕の自動表示';
	@override late final _Translations$accountPreferences$subtitleModes$ja subtitleModes = _Translations$accountPreferences$subtitleModes$ja._(_root);
	@override String get subtitleAccessibility => 'SDH字幕';
	@override late final _Translations$accountPreferences$subtitleAccessibilityOptions$ja subtitleAccessibilityOptions = _Translations$accountPreferences$subtitleAccessibilityOptions$ja._(_root);
	@override String get forcedSubtitles => '強制字幕';
	@override late final _Translations$accountPreferences$forcedSubtitleOptions$ja forcedSubtitleOptions = _Translations$accountPreferences$forcedSubtitleOptions$ja._(_root);
	@override String get displayMissingEpisodes => '欠落エピソードを表示';
	@override String get displayMissingEpisodesDescription => 'サーバーが把握しているがファイルがないエピソードを一覧表示します。';
	@override String get hidePlayedInLatest => '「最新」の視聴済みアイテムを非表示';
	@override String get hidePlayedInLatestDescription => 'すでに視聴したアイテムは、サーバーの「最新」に表示されません。';
	@override String get displayCollectionsView => 'コレクションビューを表示';
	@override String get displayCollectionsViewDescription => 'ライブラリに加えて、サーバーのコレクションビューを表示します。';
	@override String get rewatchingInNextUp => '再視聴した番組を「次のエピソード」に残す';
	@override String get rewatchingInNextUpDescription => '番組を見終えた後に再び見始めると、「次のエピソード」は番組を外さずに再視聴に追従します。';
	@override String get watchedIndicator => '視聴済みマーク';
	@override late final _Translations$accountPreferences$watchedIndicatorOptions$ja watchedIndicatorOptions = _Translations$accountPreferences$watchedIndicatorOptions$ja._(_root);
	@override String get mediaReviewsVisibility => '評価とレビュー';
	@override late final _Translations$accountPreferences$mediaReviewsOptions$ja mediaReviewsOptions = _Translations$accountPreferences$mediaReviewsOptions$ja._(_root);
}

// Path: discover
class _Translations$discover$ja extends Translations$discover$en {
	_Translations$discover$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '探す';
	@override String get noContentAvailable => 'コンテンツがありません';
	@override String get addMediaToLibraries => 'ライブラリにメディアを追加してください';
	@override String get continueWatching => '視聴を続ける';
	@override String continueWatchingIn({required Object library}) => '${library}の視聴を続ける';
	@override String get nextUp => '次のエピソード';
	@override String nextUpIn({required Object library}) => '${library}の次のエピソード';
	@override String get recentlyAdded => '最近追加されたコンテンツ';
	@override String recentlyAddedIn({required Object library}) => '${library}に最近追加されたコンテンツ';
	@override String latestAlbumsIn({required Object library}) => '${library}の最新アルバム';
	@override String recentlyPlayedIn({required Object library}) => '${library}で最近再生したコンテンツ';
	@override String mostPlayedIn({required Object library}) => '${library}で最も再生したコンテンツ';
	@override String playEpisode({required Object season, required Object episode}) => 'S${season}E${episode}';
	@override String get overview => 'あらすじ';
	@override String get cast => 'キャスト';
	@override String get extras => '予告編とエクストラ';
	@override String get studio => 'スタジオ';
	@override String get rating => '評価';
	@override String get director => '監督';
	@override String get directors => '監督';
	@override String get movie => '映画';
	@override String get tvShow => 'テレビ番組';
	@override String minutesLeft({required Object minutes}) => '残り${minutes}分';
	@override String get moreLikeThis => '似ている作品';
	@override String titleCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n,
		one: '${n}タイトル',
		other: '${n}作品',
	);
	@override late final _Translations$discover$person$ja person = _Translations$discover$person$ja._(_root);
}

// Path: errors
class _Translations$errors$ja extends Translations$errors$en {
	_Translations$errors$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String searchFailed({required Object error}) => '検索に失敗しました: ${error}';
	@override String get searchUnavailable => '検索中にメディアサーバーへ接続できませんでした。';
	@override String connectionTimeout({required Object context}) => '${context}の読み込み中に接続がタイムアウトしました';
	@override String get connectionFailed => 'メディアサーバーに接続できません';
	@override String unableToLoad({required Object context}) => '${context}を読み込めませんでした。もう一度お試しください。';
	@override String get noClientAvailable => 'クライアントが利用できません';
	@override String get pleaseEnterToken => 'トークンを入力してください';
	@override String get invalidToken => '無効なトークン';
	@override String failedToVerifyToken({required Object error}) => 'トークンの検証に失敗しました: ${error}';
	@override String failedToSwitchProfile({required Object displayName}) => '${displayName}への切替に失敗しました';
	@override String failedToDeleteProfile({required Object displayName}) => '${displayName}の削除に失敗しました';
	@override String get failedToRate => '評価を更新できませんでした';
	@override String get reasonTimedOut => '接続がタイムアウトしました';
	@override String get reasonUnreachable => 'メディアサーバーに接続できませんでした';
	@override String get reasonRefused => 'メディアサーバーがリクエストを拒否しました';
	@override String get reasonNotFound => 'この項目はメディアサーバー上に存在しません';
	@override String get reasonServerError => 'メディアサーバーでエラーが発生しました';
	@override String get reasonCancelled => 'リクエストがキャンセルされました';
	@override String get reasonUnexpected => '予期しないエラーが発生しました';
}

// Path: libraries
class _Translations$libraries$ja extends Translations$libraries$en {
	_Translations$libraries$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get tvLayoutTitle => 'テレビのライブラリ選択';
	@override String get tvQuickMenu => 'クイックメニュー';
	@override String get tvCinemaShelf => 'シネマシェルフ';
	@override String get tvPosterGallery => 'ポスターギャラリー';
	@override String get tvOpenLibrary => 'ライブラリを開く';
	@override String tvLibraryPosition({required Object total, required Object index}) => '${total} 件中 ${index} 件目';
	@override String get title => 'ライブラリ';
	@override String get fallbackTitle => 'ライブラリ';
	@override String get scanLibraryFiles => 'ライブラリファイルをスキャン';
	@override String get scanLibrary => 'ライブラリをスキャン';
	@override String get analyze => '解析';
	@override String get analyzeLibrary => 'ライブラリを解析';
	@override String get refreshMetadata => 'メタデータを更新';
	@override String get emptyTrash => 'ゴミ箱を空にする';
	@override String emptyingTrash({required Object title}) => '「${title}」のゴミ箱を空にしています…';
	@override String trashEmptied({required Object title}) => '「${title}」のゴミ箱を空にしました';
	@override String failedToEmptyTrash({required Object error}) => 'ゴミ箱を空にできませんでした: ${error}';
	@override String analyzing({required Object title}) => '「${title}」を解析中…';
	@override String analysisStarted({required Object title}) => '「${title}」の解析を開始しました';
	@override String failedToAnalyze({required Object error}) => 'ライブラリの解析に失敗しました: ${error}';
	@override String get noLibrariesFound => 'ライブラリが見つかりません';
	@override String get allLibrariesHidden => 'すべてのライブラリが非表示です';
	@override String hiddenLibrariesCount({required Object count}) => '非表示のライブラリ (${count})';
	@override String get thisLibraryIsEmpty => 'このライブラリは空です';
	@override String get noItemsMatchFilters => '有効なフィルターに一致する項目はありません';
	@override String get resetFilters => 'フィルターをリセット';
	@override String get all => 'すべて';
	@override String get clearAll => 'すべてクリア';
	@override String scanLibraryConfirm({required Object title}) => '"${title}"をスキャンしてもよろしいですか？';
	@override String analyzeLibraryConfirm({required Object title}) => '"${title}"を解析してもよろしいですか？';
	@override String refreshMetadataConfirm({required Object title}) => '"${title}"のメタデータを更新してもよろしいですか？';
	@override String emptyTrashConfirm({required Object title}) => '"${title}"のゴミ箱を空にしてもよろしいですか？';
	@override String get manageLibraries => 'ライブラリを管理';
	@override String get sort => '並べ替え';
	@override String get sortBy => '並べ替え順';
	@override String get filters => 'フィルター';
	@override String get confirmActionMessage => 'この操作を実行してもよろしいですか？';
	@override String get showLibrary => 'ライブラリを表示';
	@override String get hideLibrary => 'ライブラリを非表示';
	@override String get libraryOptions => 'ライブラリオプション';
	@override String get content => 'ライブラリコンテンツ';
	@override String get selectLibrary => 'ライブラリを選択';
	@override String filtersWithCount({required Object count}) => 'フィルター (${count})';
	@override String get noRecommendations => 'おすすめがありません';
	@override String get noCollections => 'このライブラリにコレクションがありません';
	@override String get noFoldersFound => 'フォルダが見つかりません';
	@override String get folders => 'フォルダ';
	@override late final _Translations$libraries$tabs$ja tabs = _Translations$libraries$tabs$ja._(_root);
	@override late final _Translations$libraries$groupings$ja groupings = _Translations$libraries$groupings$ja._(_root);
	@override late final _Translations$libraries$filterCategories$ja filterCategories = _Translations$libraries$filterCategories$ja._(_root);
	@override late final _Translations$libraries$sortLabels$ja sortLabels = _Translations$libraries$sortLabels$ja._(_root);
	@override late final _Translations$libraries$advancedFilters$ja advancedFilters = _Translations$libraries$advancedFilters$ja._(_root);
}

// Path: about
class _Translations$about$ja extends Translations$about$en {
	_Translations$about$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'アプリについて';
	@override String get openSourceLicenses => 'オープンソースライセンス';
	@override String versionLabel({required Object version}) => 'バージョン ${version}';
	@override String get appDescription => 'Flutter製の美しいPlex・Jellyfin・Embyクライアント';
	@override String get customSource => 'ソースコード';
	@override String get basedOnLuroka => 'Plezyベース';
	@override String get viewLicensesDescription => 'サードパーティライブラリのライセンスを表示';
	@override String get appSection => 'アプリ';
	@override String get communitySection => 'コミュニティ';
	@override String get creditsSection => 'クレジット';
	@override String get legalSection => '法的情報';
	@override String versionMeta({required Object version, required Object build, required Object platform}) => 'v${version} (${build}) · ${platform}';
	@override String versionMetaNoBuild({required Object version, required Object platform}) => 'v${version} · ${platform}';
	@override String get versionUnavailable => 'バージョン情報なし';
	@override String get versionDetails => 'バージョン詳細';
	@override String versionDetailsTitle({required Object version, required Object build}) => 'Luroka ${version} (${build})';
	@override String platformLine({required Object platform}) => 'プラットフォーム: ${platform}';
	@override String deviceLine({required Object model}) => 'デバイス: ${model}';
	@override String packageLine({required Object package}) => 'パッケージ: ${package}';
	@override String localeLine({required Object locale}) => '言語: ${locale}';
	@override String get copyDetails => '詳細をコピー';
	@override String get detailsCopied => 'アプリの詳細をコピーしました';
	@override String get detailsCopyFailed => 'アプリの詳細をコピーできませんでした';
	@override String get checkForUpdatesDescription => 'GitHubで新しいリリースを確認';
	@override String get checkingForUpdates => 'アップデートを確認中…';
	@override String get whatsNew => '新着情報';
	@override String get releaseNotesUnavailable => 'リリースノートはありません。';
	@override String get sourceCodeDescription => 'GitHub上のLuroka';
	@override String get reportIssue => '問題を報告';
	@override String get reportIssueDescription => '何がうまくいかなかったか教えてください';
	@override String get documentation => 'ドキュメント';
	@override String get documentationDescription => 'セットアップ、機能、ビルドに関する注意事項';
	@override String get upstreamProjectDescription => 'edde746とコントリビューターによるオープンソースプロジェクト';
	@override String get upstreamWebsite => 'Lurokaウェブサイト';
	@override String get attribution => 'データ＆帰属';
	@override String get attributionDescription => 'メタデータ、評価、商標';
	@override String get attributionBody => 'この製品はTMDB APIを使用していますが、TMDBの承認や認証を受けていません。人気リスト、メタデータ、IMDb評価はCinemeta が提供しています。評価にはソースのラベルが保持されます。';
	@override String get trademarkNotices => 'Plex、Jellyfin、Emby、Trakt、Simkl、MyAnimeList、AniList、TMDBおよび関連するマークはそれぞれの所有者の商標です。Lurokaはこれらと提携または承認されたものではありません。';
	@override String get privacyPolicy => 'プライバシーポリシー';
	@override String get privacyPolicyDescription => 'データの取り扱いについて';
	@override String get gplLicense => 'GNU GPL-3.0ライセンス';
	@override String get gplLicenseDescription => 'Lurokaはフリーソフトウェアです';
	@override String get linkOpenFailed => 'このリンクを開けませんでした';
	@override String get opensInBrowser => 'ブラウザで開きます';
	@override String get footer => 'LurokaはGPL-3.0に基づくフリーソフトウェアで、オープンソースプロジェクトLurokaをベースに構築されています。';
	@override String copyright({required Object year}) => '© ${year} Lurokaコントリビューター';
}

// Path: serverSelection
class _Translations$serverSelection$ja extends Translations$serverSelection$en {
	_Translations$serverSelection$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String noServersFoundForAccount({required Object username, required Object email}) => '${username} (${email})のサーバーが見つかりません';
	@override String failedToLoadServers({required Object error}) => 'サーバーの読み込みに失敗しました: ${error}';
	@override String get noValidServers => 'このアカウントで利用可能なサーバーが見つかりませんでした';
}

// Path: hubDetail
class _Translations$hubDetail$ja extends Translations$hubDetail$en {
	_Translations$hubDetail$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'タイトル';
	@override String get releaseYear => '公開年';
	@override String get dateAdded => '追加日';
	@override String get rating => '評価';
	@override String get noItemsFound => 'アイテムが見つかりません';
}

// Path: logs
class _Translations$logs$ja extends Translations$logs$en {
	_Translations$logs$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get previousSession => '前回のセッション';
	@override String get currentSession => '現在のセッション';
	@override String get clearLogs => 'ログをクリア';
	@override String get copyLogs => 'ログをコピー';
	@override String get uploadLogs => 'ログをアップロード';
}

// Path: startup
class _Translations$startup$ja extends Translations$startup$en {
	_Translations$startup$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get failedTitle => 'Lurokaを起動できませんでした';
	@override String get failedBody => '起動中に問題が発生しました。以下の詳細に失敗の原因が示されています。';
	@override String get failedBodyRepairable => 'Lurokaの保存済み設定ファイルが破損しているため、Lurokaを起動する前に再構築する必要があります。再試行しても解決しません —「ストレージを修復」を選択してください。';
	@override String get phaseLabel => 'ステップ';
	@override String get showDetails => '詳細を表示';
	@override String get hideDetails => '詳細を非表示';
	@override String get copyDetails => '詳細をコピー';
	@override String get detailsCopied => '詳細をクリップボードにコピーしました';
	@override String get uploadDetails => '詳細をアップロード';
	@override String get repairStorage => 'ストレージを修復';
	@override String get repairTitle => '保存データを修復しますか？';
	@override String get repairBodyCommon => 'Lurokaの設定ファイルが破損しており読み取れません。修復するとすべての設定がデフォルトにリセットされます。';
	@override String get repairBodyOneCredential => '保存済みのサインインの1つが破損しており読み取れません。修復するとその1つだけが削除され、他の設定には影響しません。';
	@override String get repairBodySignInsKept => 'サーバーとプロフィールはサインインしたままになります。';
	@override String get repairBodySignInsLost => '保存済みのサインインを保護するキーをこのファイルから復元できないため、すべてのサーバーとプロフィールに再度サインインする必要があります。メディアサーバー上のデータには影響ありません。';
	@override String get repairBodySessionsUncertain => 'トラッカー（MAL、AniList、Simkl、Trakt）とSeerrは別途保存されており、保持されるかどうかは不明です。Lurokaは保持した内容を正確にお知らせします。';
	@override String get repairConfirm => '修復';
	@override String get repairSucceeded => 'ストレージを修復しました';
	@override String get repairNeedsRestart => 'ストレージを修復しました — 再起動が必要です';
	@override String get restartRequiredBody => 'データは修復されましたが、Lurokaはそれを使用する前に再起動する必要があります。Lurokaを閉じて再度開いてください。';
	@override String get quitLuroka => 'Lurokaを終了';
	@override String get repairFailed => '修復に失敗しました';
	@override String get repairKeptSignIns => 'サーバーとプロフィールはサインインしたままです。';
	@override String get repairLostSignIns => '保存済みのサインインを保護するキーを復元できませんでした。すべてのサーバーとプロフィールに再度サインインする必要があります。';
	@override String get repairLostSessions => '少なくとも1つのトラッカーまたはSeerr接続が失われたため、再接続が必要です。';
	@override String get backupTitle => '破損したファイルのコピーを保持しました';
	@override String get backupWarning => 'このコピーにはサインイン資格情報が含まれています。アップロードや共有はしないでください。';
	@override String get deleteBackup => 'コピーを削除';
	@override String get backupDeleted => 'コピーを削除しました。';
	@override String get previousFailureTitle => '前回、Lurokaは起動に失敗しました';
}

// Path: licenses
class _Translations$licenses$ja extends Translations$licenses$en {
	_Translations$licenses$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get relatedPackages => '関連パッケージ';
	@override String get license => 'ライセンス';
	@override String licenseNumber({required Object number}) => 'ライセンス ${number}';
	@override String licensesCount({required Object count}) => '${count}件のライセンス';
	@override String get searchHint => 'パッケージを検索';
	@override String noResults({required Object query}) => '"${query}"に一致するパッケージはありません';
	@override String get clearSearch => '検索をクリア';
}

// Path: navigation
class _Translations$navigation$ja extends Translations$navigation$en {
	_Translations$navigation$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get libraries => 'ライブラリ';
	@override String get downloads => 'ダウンロード';
	@override String get liveTv => 'ライブTV';
	@override String get explore => '見つける';
}

// Path: explore
class _Translations$explore$ja extends Translations$explore$en {
	_Translations$explore$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '見つける';
	@override String get selectSource => 'ソースを選択';
	@override late final _Translations$explore$rows$ja rows = _Translations$explore$rows$ja._(_root);
	@override late final _Translations$explore$status$ja status = _Translations$explore$status$ja._(_root);
	@override String episodeCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n,
		one: '${n}エピソード',
		other: '${n}話',
	);
	@override String get cast => 'キャスト';
	@override String get characters => 'キャラクター';
	@override String get addToWatchlist => 'ウォッチリストに追加';
	@override String get removeFromWatchlist => 'ウォッチリストから削除';
	@override String get addedToWatchlist => 'ウォッチリストに追加しました';
	@override String get removedFromWatchlist => 'ウォッチリストから削除しました';
	@override String get watchlistUpdateFailed => 'ウォッチリストを更新できませんでした';
	@override String get watchlistNoMatch => 'このアイテムに一致するウォッチリスト項目が見つかりませんでした';
	@override String get notInLibrary => 'ライブラリにありません';
	@override String get inTheseLibraries => 'これらのライブラリにあります';
	@override String get checkingLibrary => 'ライブラリを確認中…';
	@override String libraryCheckFailed({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n,
		one: '${n}台のサーバーを確認できませんでした',
		other: '${n}台のサーバーを確認できませんでした',
	);
	@override String get emptyTitle => 'まだ何もありません';
	@override String emptyMessage({required Object source}) => '${source}にコンテンツが追加されると、ここに表示されます。';
	@override String searchHint({required Object source}) => '${source}を検索';
	@override String searchEmpty({required Object query}) => '「${query}」の結果が見つかりません';
	@override String searchPrompt({required Object source}) => '${source}で映画やテレビ番組を検索します。';
	@override String get searchFailed => '検索に失敗しました。接続を確認してもう一度お試しください。';
	@override late final _Translations$explore$badge$ja badge = _Translations$explore$badge$ja._(_root);
	@override late final _Translations$explore$stats$ja stats = _Translations$explore$stats$ja._(_root);
	@override late final _Translations$explore$season$ja season = _Translations$explore$season$ja._(_root);
	@override late final _Translations$explore$format$ja format = _Translations$explore$format$ja._(_root);
	@override late final _Translations$explore$sourceMaterial$ja sourceMaterial = _Translations$explore$sourceMaterial$ja._(_root);
	@override late final _Translations$explore$creditRole$ja creditRole = _Translations$explore$creditRole$ja._(_root);
	@override late final _Translations$explore$relation$ja relation = _Translations$explore$relation$ja._(_root);
	@override String broadcast({required Object day, required Object time}) => '${day} ${time}に放送';
	@override String broadcastWithZone({required Object day, required Object time, required Object timezone}) => '${day} ${time}（${timezone}）に放送';
	@override late final _Translations$explore$detail$ja detail = _Translations$explore$detail$ja._(_root);
	@override String totalResults({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n,
		one: '${n}件の結果',
		other: '${n}件の結果',
	);
}

// Path: liveTv
class _Translations$liveTv$ja extends Translations$liveTv$en {
	_Translations$liveTv$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ライブTV';
	@override String get guide => '番組表';
	@override String get noChannels => 'チャンネルがありません';
	@override String get noDvr => 'どのサーバーにもDVRが設定されていません';
	@override String get serverUnavailable => 'ライブTVサーバーを利用できません。';
	@override String get serverNotConnected => 'ライブTVサーバーに接続されていません。';
	@override String get noPrograms => '番組データがありません';
	@override String get liveStreamFailed => 'ライブストリームに失敗しました';
	@override String get unknownProgram => '不明な番組';
	@override String get unknownHub => '不明';
	@override String get unknownError => '不明なエラー';
	@override String channelNumber({required Object number}) => 'チャンネル ${number}';
	@override String get unknownChannel => '不明なチャンネル';
	@override String get live => 'ライブ';
	@override String get reloadGuide => '番組表を再読み込み';
	@override String get searchGuide => '番組表を検索';
	@override String get searchHint => 'チャンネル・番組を検索';
	@override String searchNoResults({required Object query}) => '「${query}」に一致するものがありません';
	@override String get channelsSection => 'チャンネル';
	@override String get programsSection => '番組';
	@override String get now => '現在';
	@override String get today => '今日';
	@override String get tomorrow => '明日';
	@override String get midnight => '午前0時';
	@override String get overnight => '深夜';
	@override String get morning => '朝';
	@override String get daytime => '日中';
	@override String get evening => '夕方';
	@override String get lateNight => '夜更け';
	@override String get whatsOn => '放送中';
	@override String get watchChannel => 'チャンネルを視聴';
	@override String get favorites => 'お気に入り';
	@override String get reorderFavorites => 'お気に入りを並べ替え';
	@override String get noFavoriteChannels => 'お気に入りのチャンネルがありません';
	@override String get noFavoriteChannelsHint => 'すべてのチャンネルを表示し、チャンネルを長押ししてお気に入りに追加してください。';
	@override String get showAllChannels => 'すべてのチャンネルを表示';
	@override String get favoritesLoadFailed => 'お気に入りを読み込めませんでした。接続を確認してもう一度お試しください。';
	@override String get favoritesUpdateFailed => 'お気に入りを更新できませんでした。接続を確認してもう一度お試しください。';
	@override String get joinSession => '進行中のセッションに参加';
	@override String watchFromStart({required Object minutes}) => '最初から視聴（${minutes}分前に開始）';
	@override String get watchLive => 'ライブで視聴';
	@override String get goToLive => 'ライブに移動';
	@override String get record => '録画';
	@override String get recordEpisode => 'このエピソードを録画';
	@override String get recordSeries => 'シリーズを録画';
	@override String get recordOptions => '録画オプション';
	@override String get saveTo => '保存先';
	@override String get recordings => '録画';
	@override String get scheduledRecordings => '予約';
	@override String get recordingRules => '録画ルール';
	@override String get noScheduledRecordings => '予約された録画はありません';
	@override String get manageRecording => '録画を管理';
	@override String get cancelRecording => '録画をキャンセル';
	@override String get cancelRecordingTitle => 'この録画をキャンセルしますか？';
	@override String cancelRecordingMessage({required Object title}) => '${title}は録画されなくなります。';
	@override String get deleteRule => 'ルールを削除';
	@override String get deleteRuleTitle => '録画ルールを削除しますか？';
	@override String deleteRuleMessage({required Object title}) => '${title}の今後のエピソードは録画されません。';
	@override String get recordingScheduled => '録画を予約しました';
	@override String get alreadyScheduled => 'この番組はすでに予約されています';
	@override String get dvrAdminRequired => 'DVR設定には管理者アカウントが必要です';
	@override String get recordingFailed => '録画を予約できませんでした';
	@override String get recordingTargetMissing => '録画ライブラリを特定できませんでした';
	@override String get recordNotAvailable => 'この番組は録画できません';
	@override String get recordingCancelled => '録画をキャンセルしました';
	@override String get recordingRuleDeleted => '録画ルールを削除しました';
	@override String get processRecordingRules => 'ルールを再評価';
	@override String get recordingInProgress => '録画中';
	@override String recordingsCount({required Object count}) => '${count}件予約済み';
	@override String get editRule => 'ルールを編集';
	@override String get editRuleAction => '編集';
	@override String get recordingRuleUpdated => '録画ルールを更新しました';
	@override String get guideReloadRequested => '番組表の更新をリクエストしました';
	@override String get guideReloadFailed => '番組表を再読み込みできませんでした';
	@override String get rulesProcessRequested => '録画ルールの再評価をリクエストしました';
	@override String get rulesProcessFailed => '録画ルールを再適用できませんでした';
	@override String get recordShow => '番組を録画';
	@override late final _Translations$liveTv$recordSettings$ja recordSettings = _Translations$liveTv$recordSettings$ja._(_root);
	@override String startingInMinutes({required Object minutes}) => '${minutes}分後に開始';
	@override String dayAtTime({required Object day, required Object time}) => '${day} ${time}';
	@override String invalidPlaybackData({required Object product}) => '${product}から無効なライブTV再生データが返されました';
	@override String get failedToStartChannel => 'ライブチャンネルを開始できませんでした';
	@override String get failedToBuildStreamUrl => 'ストリームURLを生成できませんでした';
	@override String playbackStartFailed({required Object reason}) => 'チャンネルを再生できませんでした: ${reason}';
	@override String channelSwitchFailed({required Object reason}) => 'チャンネルを切り替えられませんでした: ${reason}';
}

// Path: collections
class _Translations$collections$ja extends Translations$collections$en {
	_Translations$collections$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'コレクション';
	@override String get collection => 'コレクション';
	@override String get empty => 'コレクションは空です';
	@override String get deleteCollection => 'コレクションを削除';
	@override String deleteConfirm({required Object title}) => '「${title}」を削除しますか？この操作は元に戻せません。';
	@override String get deleted => 'コレクションを削除しました';
	@override String get deleteFailed => 'コレクションの削除に失敗しました';
	@override String deleteFailedWithError({required Object error}) => 'コレクションの削除に失敗しました: ${error}';
	@override String get selectCollection => 'コレクションを選択';
	@override String get collectionName => 'コレクション名';
	@override String get enterCollectionName => 'コレクション名を入力';
	@override String get addedToCollection => 'コレクションに追加しました';
	@override String get errorAddingToCollection => 'コレクションへの追加に失敗しました';
	@override String get created => 'コレクションを作成しました';
	@override String get removeFromCollection => 'コレクションから削除';
	@override String removeFromCollectionConfirm({required Object title}) => '「${title}」をこのコレクションから削除しますか？';
	@override String get removedFromCollection => 'コレクションから削除しました';
	@override String get removeFromCollectionFailed => 'コレクションからの削除に失敗しました';
	@override String removeFromCollectionError({required Object error}) => 'コレクションからの削除エラー: ${error}';
	@override String get searchCollections => 'コレクションを検索…';
}

// Path: playlists
class _Translations$playlists$ja extends Translations$playlists$en {
	_Translations$playlists$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'プレイリスト';
	@override String get playlist => 'プレイリスト';
	@override String get noPlaylists => 'プレイリストが見つかりません';
	@override String get create => 'プレイリストを作成';
	@override String get playlistName => 'プレイリスト名';
	@override String get enterPlaylistName => 'プレイリスト名を入力';
	@override String get delete => 'プレイリストを削除';
	@override String get removeItem => 'プレイリストから削除';
	@override String get smartPlaylist => 'スマートプレイリスト';
	@override String itemCount({required Object count}) => '${count}件';
	@override String get oneItem => '1件';
	@override String get emptyPlaylist => 'このプレイリストは空です';
	@override String get deleteConfirm => 'プレイリストを削除しますか？';
	@override String deleteMessage({required Object name}) => '「${name}」を削除しますか？';
	@override String get created => 'プレイリストを作成しました';
	@override String get deleted => 'プレイリストを削除しました';
	@override String get itemAdded => 'プレイリストに追加しました';
	@override String get itemRemoved => 'プレイリストから削除しました';
	@override String get selectPlaylist => 'プレイリストを選択';
	@override String get searchPlaylists => 'プレイリストを検索…';
	@override String get errorCreating => 'プレイリストの作成に失敗しました';
	@override String get errorDeleting => 'プレイリストの削除に失敗しました';
	@override String get errorLoading => 'プレイリストの読み込みに失敗しました';
	@override String get errorAdding => 'プレイリストへの追加に失敗しました';
	@override String get errorReordering => 'プレイリストアイテムの並べ替えに失敗しました';
	@override String get errorRemoving => 'プレイリストからの削除に失敗しました';
}

// Path: music
class _Translations$music$ja extends Translations$music$en {
	_Translations$music$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get classicView => 'クラシック';
	@override String get vinylView => 'レコード';
	@override String get goToAlbum => 'アルバムへ移動';
	@override String get goToArtist => 'アーティストへ移動';
	@override String get instantMix => 'インスタントミックス';
	@override String get playNext => '次に再生';
	@override String get addToQueue => 'キューに追加';
	@override String discNumber({required Object n}) => 'ディスク ${n}';
	@override String trackCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n,
		one: '${n}トラック',
		other: '${n}曲',
	);
	@override String get nowPlaying => '再生中';
	@override String playingFrom({required Object title}) => '${title}から再生';
	@override String get queue => '再生キュー';
	@override String get clearQueue => 'キューをクリア';
	@override String get lyrics => '歌詞';
	@override String get noLyrics => '歌詞がありません';
	@override String get sleepTimer => 'スリープタイマー';
	@override String get sleepTimerEndOfTrack => '曲の終わり';
	@override String sleepTimerMinutes({required Object n}) => '${n} 分';
	@override String get stopPlayback => '再生を停止';
	@override String get previousTrack => '前の曲';
	@override String get nextTrack => '次の曲';
	@override String get repeat => 'リピート';
	@override String get repeatAll => '全曲リピート';
	@override String get repeatOne => '1曲リピート';
	@override String get instantMixNoServer => 'インスタントミックスに利用できるサーバーがありません';
	@override String get instantMixFailed => 'インスタントミックスを読み込めませんでした';
	@override String get instantMixEmpty => 'インスタントミックスにトラックがありませんでした';
	@override String noAudioUrl({required Object track}) => '${track}で利用可能な音声URLがありません';
	@override late final _Translations$music$discography$ja discography = _Translations$music$discography$ja._(_root);
}

// Path: watchTogether
class _Translations$watchTogether$ja extends Translations$watchTogether$en {
	_Translations$watchTogether$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '一緒に見る';
	@override String get description => '友達や家族と同期してコンテンツを視聴';
	@override String get createRoom => 'ルームを作成';
	@override String get creatingRoom => 'ルームを作成中…';
	@override String get joinRoom => 'ルームに参加';
	@override String get joiningRoom => 'ルームに参加中…';
	@override String get connecting => '接続中…';
	@override String get relayPublic => 'ルームは公開Open Watch Partyリレーを使用します。';
	@override String relayCustom({required Object url}) => 'ルームは${url}のカスタムリレーを使用します。';
	@override String get recentRooms => '最近のルーム';
	@override String get roomActions => 'ルームアクション';
	@override String get renameRoom => 'ルーム名を変更';
	@override String get removeRoom => '削除';
	@override String get enterRoomCode => 'ホストの6文字のコードを入力してください。';
	@override String get roomCode => 'ルームコード';
	@override String get paste => 'ペースト';
	@override String get noCodeInClipboard => 'クリップボードにルームコードがありません';
	@override String get copyCode => 'コードをコピー';
	@override String get codeCopied => 'ルームコードをコピーしました';
	@override String get shareInvite => '招待を共有';
	@override String get qrShare => 'QRコードを共有';
	@override String get qrHint => 'Lurokaアプリでスキャンしてこのルームに参加しましょう。';
	@override String get phasePlaying => '再生中';
	@override String get phasePaused => '一時停止中';
	@override String get phaseWaiting => '全員を待っています';
	@override String get inviteCopied => '招待をコピーしました。メッセージに貼り付けてください。';
	@override String inviteMessage({required Object code}) => 'LurokaのWatch Togetherルームに参加してください: luroka://watch?code=${code} — またはWatch Togetherを開いて${code}を入力してください。';
	@override String get openSessionControls => '「一緒に見る」セッションのコントロールを開く';
	@override String get reconnecting => '再接続中…';
	@override String get reconnectingDescription => '接続が切断されました。自動的にルームに再参加します。';
	@override String get connected => '接続済み';
	@override String get disconnected => '切断されました';
	@override String get youAreHost => 'あなたはホストです';
	@override String hostedBy({required Object name}) => '${name}がホスト';
	@override String get hostControlsPlayback => 'ホストが再生を制御';
	@override String get anyoneCanControl => '全員が再生を制御可能';
	@override String get roomLocked => 'ルームはロックされています';
	@override String get nowPlaying => '再生中';
	@override String get nothingPlaying => '何も再生されていません';
	@override String get nothingPlayingHost => 'ライブラリから何かを再生すると、ルームと共有されます。';
	@override String get nothingPlayingGuest => 'ホストが何かを再生すると、ここに表示されます。';
	@override String get notShareable => 'この動画はカタログに一致しないため、同じサーバーにアクセスできる人だけが再生できます。';
	@override String get searching => 'ライブラリでこの動画を検索しています…';
	@override String get yourCopy => 'あなたのコピー';
	@override String get sharingYourCopy => 'あなたのコピーを共有中';
	@override String playingOtherLength({required Object difference}) => 'あなたのコピーを再生中、${difference}';
	@override String get mismatchTitle => 'あなたのコピーは長さが異なります';
	@override String mismatchDescription({required Object difference}) => '最も近いコピーはルームの動画より${difference}です。別のカットやバージョンかもしれません。';
	@override String get playAnyway => 'そのまま再生';
	@override String get chooseAnotherCopy => '別のコピーを選択';
	@override String get dontPlay => '再生しない';
	@override String get unavailableTitle => 'この動画はありません';
	@override String get unavailableDescription => 'Lurokaはライブラリで見つけられませんでした。自分でコピーを選ぶか、再検索してください。';
	@override String get chooseCopy => 'コピーを選択';
	@override String get searchAgain => 'もう一度検索';
	@override String get noCandidates => 'ライブラリにコピーが見つかりません。';
	@override String get choiceFailed => 'このコピーをルームで再生できませんでした';
	@override String lengthLonger({required Object duration}) => '${duration}長い';
	@override String lengthShorter({required Object duration}) => '${duration}短い';
	@override String get lengthSame => '同じ長さ';
	@override String get lengthUnknown => '長さ不明';
	@override String get joinCurrentPlayback => '現在の再生に参加';
	@override String get joinCurrentPlaybackDescription => 'ホストが現在視聴中のコンテンツに戻る';
	@override String get stopMedia => '全員の動画を停止';
	@override String get syncOffset => '同期オフセット';
	@override String get syncOffsetDescription => 'ルームより先または後ろで再生されている場合は動画をずらしてください。';
	@override String offsetHint({required Object difference}) => 'あなたのコピーはルームの動画より${difference}です。';
	@override String applyDifference({required Object offset}) => '${offset}を使用';
	@override String get offsetMinusSecond => '-1秒';
	@override String get offsetMinusTenth => '-100ミリ秒';
	@override String get offsetPlusTenth => '+100ミリ秒';
	@override String get offsetPlusSecond => '+1秒';
	@override String get participants => '参加者';
	@override String participantCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n,
		one: '${n} 参加者',
		other: '${n}人の参加者',
	);
	@override String get hostBadge => 'ホスト';
	@override String nameYou({required Object name}) => '${name}（あなた）';
	@override String get playerIdle => 'アイドル';
	@override String get playerLoading => '読み込み中';
	@override String get playerReady => '準備完了';
	@override String get playerBuffering => 'バッファリング中';
	@override String get matchSearching => '検索中';
	@override String get matchMatched => '動画あり';
	@override String get matchMismatched => '長さが異なる';
	@override String get matchUnavailable => '動画なし';
	@override String participantOffset({required Object offset}) => 'オフセット ${offset}';
	@override String get makeHost => 'ホストにする';
	@override String get makeHostQuestion => 'ホストを移譲しますか？';
	@override String makeHostConfirm({required Object name}) => '${name}が再生を制御し、全員のセッションを主導します。';
	@override String get transfer => '移譲';
	@override String get removeParticipant => 'ルームから削除';
	@override String removeParticipantQuestion({required Object name}) => '${name}を削除しますか？';
	@override String removeParticipantConfirm({required Object name}) => '${name}がルームから退出します。ルームをロックしない限り、コードで再参加できます。';
	@override String get remove => '削除';
	@override String get roomSettings => 'ルーム設定';
	@override String get letEveryoneControl => '全員が再生を操作できるようにする';
	@override String get lockRoom => 'ルームをロック';
	@override String get lockRoomDescription => '新しい人は参加できません';
	@override String get leaveRoom => 'ルームを退出';
	@override String get leaveRoomQuestion => 'ルームを退出しますか？';
	@override String get leaveRoomConfirm => 'ルームコードで再参加できます。';
	@override String get leave => '退出';
	@override String get endRoom => 'ルームを終了';
	@override String get endRoomQuestion => 'ルームを終了しますか？';
	@override String get endRoomConfirm => '全員のルームが終了します。';
	@override String get end => '終了';
	@override String get playBlockedTitle => '再生が開始されていません';
	@override String get playBlockedDescription => 'ルームと一緒に視聴するには再生を押してください。';
	@override late final _Translations$watchTogether$notices$ja notices = _Translations$watchTogether$notices$ja._(_root);
	@override late final _Translations$watchTogether$ended$ja ended = _Translations$watchTogether$ended$ja._(_root);
	@override late final _Translations$watchTogether$errors$ja errors = _Translations$watchTogether$errors$ja._(_root);
	@override String untitledEpisode({required Object number}) => 'エピソード${number}';
}

// Path: downloads
class _Translations$downloads$ja extends Translations$downloads$en {
	_Translations$downloads$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ダウンロード';
	@override String get manage => '管理';
	@override String get tvShows => 'テレビ番組';
	@override String get movies => '映画';
	@override String get music => '音楽';
	@override String tracksQueued({required Object count}) => '${count} 曲をダウンロード待機中';
	@override String get noDownloads => 'ダウンロードはまだありません';
	@override String get noDownloadsDescription => 'ダウンロードしたコンテンツはここに表示され、オフラインで視聴できます';
	@override String get downloadNow => 'ダウンロード';
	@override String get deleteDownload => 'ダウンロードを削除';
	@override String get retryDownload => 'ダウンロードを再試行';
	@override String get downloadQueued => 'ダウンロードをキューに追加しました';
	@override String get downloadResumed => 'ダウンロードを再開しました';
	@override String get serverErrorBitrate => 'サーバーエラー: ファイルがリモートビットレート制限を超えている可能性があります';
	@override String get storageFull => '空き容量を確保するため、ダウンロードを停止しました。空き容量を確保するか、別のダウンロード先を選んでから、もう一度お試しください。';
	@override String get storageUnavailable => '空き容量を確認できなかったため、ダウンロードを停止しました。ダウンロード先を確認してから、もう一度お試しください。';
	@override String episodesQueued({required Object count}) => '${count}エピソードをダウンロードキューに追加しました';
	@override String get downloadDeleted => 'ダウンロードを削除しました';
	@override String deleteConfirm({required Object title}) => 'このデバイスから「${title}」を削除しますか？';
	@override String get deleteCollectionDownloads => 'ダウンロードを削除';
	@override String deleteCollectionDownloadsConfirm({required Object title}) => 'このデバイスから「${title}」のすべてのダウンロードを削除しますか？';
	@override String get collectionDownloadsDeleted => 'ダウンロードが削除されました';
	@override String get cancelledDownloadTitle => 'キャンセル済みのダウンロード';
	@override String get cancelledDownloadMessage => 'このダウンロードはキャンセルされました。どうしますか？';
	@override String get allEpisodesAlreadyDownloaded => 'すべてのエピソードはすでにダウンロード済みです';
	@override String get resumeDownload => 'ダウンロードを再開';
	@override String get cancelledDownload => 'キャンセル済みのダウンロード';
	@override String syncingFile({required Object file, required Object status}) => '${file}（${status}を同期中）';
	@override String downloadedFileClickToComplete({required Object file}) => '${file}をダウンロード済み — クリックして完了';
	@override String get partialDownloadClickToComplete => '一部ダウンロード済み — クリックして完了';
	@override String get deleting => '削除中…';
	@override String deletingWithProgress({required Object title, required Object current, required Object total}) => '${title}を削除中…（${current}/${total}）';
	@override String get queuedTooltip => 'キュー';
	@override String queuedFilesTooltip({required Object files}) => 'キュー：${files}';
	@override String get downloadingTooltip => 'ダウンロード中…';
	@override String downloadingFilesTooltip({required Object files}) => '${files}をダウンロード中';
	@override String get noDownloadsTree => 'ダウンロードなし';
	@override String get pauseAll => 'すべて一時停止';
	@override String get resumeAll => 'すべて再開';
	@override String get retryAll => 'すべて再試行';
	@override String get retryFailed => '失敗したダウンロードを再試行';
	@override String get deleteAll => 'すべて削除';
	@override String get selectVersion => 'バージョンを選択';
	@override String get allEpisodes => 'すべてのエピソード';
	@override String get unwatchedOnly => '未視聴のみ';
	@override String nextNUnwatched({required Object count}) => '次の${count}件の未視聴';
	@override String get customAmount => '数を指定…';
	@override String get includeSpecials => 'スペシャルを含める';
	@override String get howManyEpisodes => 'エピソード数';
	@override String get invalidEpisodeCount => '有効なエピソード数を入力してください。';
	@override String get keepSynced => '同期を維持';
	@override String get downloadOnce => '一度だけダウンロード';
	@override String keepNUnwatched({required Object count}) => '未視聴を${count}件保持';
	@override String get editSyncRule => '同期ルールを編集';
	@override String get removeSyncRule => '同期ルールを削除';
	@override String removeSyncRuleConfirm({required Object title}) => '「${title}」の同期を停止しますか？ダウンロード済みのエピソードは保持されます。';
	@override String removeListSyncRuleConfirm({required Object title}) => '「${title}」の同期を停止しますか？';
	@override String get deleteSyncRuleDownloads => '関連するダウンロードも削除';
	@override String get deleteSyncRuleDownloadsDescription => '別の同期ルールやプロフィールで使用されているダウンロードは保持されます。';
	@override String syncRuleCreated({required Object count}) => '同期ルールを作成しました — 未視聴のエピソードを${count}件保持';
	@override String get syncRuleUpdated => '同期ルールを更新しました';
	@override String get syncRuleRemoved => '同期ルールを削除しました';
	@override String get syncRuleAndDownloadsRemoved => '同期ルールと関連するダウンロードを削除しました';
	@override String get syncRuleCleanupBusy => '同期ルールが更新中です。しばらくしてからもう一度お試しください。';
	@override String get syncRuleCleanupUnavailable => '関連するダウンロードを安全に特定できませんでした。サーバーに再接続して再試行するか、ダウンロードを削除せずにルールを削除してください。';
	@override String syncedNewEpisodes({required Object title, required Object count}) => '${title}の新しいエピソードを${count}件同期しました';
	@override String get activeSyncRules => '同期ルール';
	@override String get noSyncRules => '同期ルールなし';
	@override String get manageSyncRule => '同期を管理';
	@override String get editEpisodeCount => 'エピソード数';
	@override String get editSyncFilter => '同期フィルター';
	@override String get syncAllItems => 'すべてのアイテムを同期中';
	@override String get syncUnwatchedItems => '未視聴のアイテムを同期中';
	@override String syncRuleServerContext({required Object server, required Object status}) => 'サーバー: ${server} • ${status}';
	@override String get syncRuleAvailable => '利用可能';
	@override String get syncRuleOffline => 'オフライン';
	@override String get syncRuleSignInRequired => 'サインインが必要';
	@override String get syncRuleAccessDenied => 'アクセスが拒否されました';
	@override String get syncRuleNotAvailableForProfile => '現在のプロフィールでは利用できません';
	@override String get syncRuleUnknownServer => '不明なサーバー';
	@override String get syncRuleListCreated => '同期ルールを作成しました';
	@override late final _Translations$downloads$backgroundWarning$ja backgroundWarning = _Translations$downloads$backgroundWarning$ja._(_root);
	@override String get options => 'ダウンロードのオプション';
	@override late final _Translations$downloads$groupings$ja groupings = _Translations$downloads$groupings$ja._(_root);
	@override String get unknownLibrary => '不明なライブラリ';
	@override String get unknownShow => '不明な番組';
	@override String get unknownSeason => '不明なシーズン';
	@override String get unknownAlbum => '不明なアルバム';
	@override String completedOfTotal({required Object completed, required Object total}) => '${completed}/${total}完了';
	@override String get errorFileNotFound => 'ファイルが見つかりません（404）';
	@override String get errorDownloadNotAllowed => 'サーバーがダウンロードを許可していません（403）';
	@override String get errorDownloadFailed => 'ダウンロードに失敗しました';
	@override String errorDownloadFailedWithReason({required Object reason}) => 'ダウンロードに失敗しました: ${reason}';
	@override String errorHttpStatus({required Object status}) => 'ダウンロードに失敗しました（HTTP ${status}）';
	@override String errorPostProcessing({required Object reason}) => '後処理に失敗しました: ${reason}';
	@override String get reasonFileNotSaved => 'このデバイスにファイルを保存できませんでした';
	@override String get reasonCannotResume => '途中までのダウンロードを再開できませんでした';
	@override String get reasonDeviceStorageFull => 'このデバイスのストレージが不足しています';
	@override String get notificationDownloading => 'ダウンロード中…';
	@override String get notificationComplete => 'ダウンロードが完了しました';
	@override String get notificationPaused => 'ダウンロードを一時停止しました';
}

// Path: shaders
class _Translations$shaders$ja extends Translations$shaders$en {
	_Translations$shaders$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'シェーダー';
	@override String get noShaderDescription => '映像補正なし';
	@override String get nvscalerDescription => 'NVIDIA画像スケーリングで映像をより鮮明にします';
	@override String get artcnnVariantNeutral => 'ニュートラル';
	@override String get artcnnVariantDenoise => 'ノイズ除去';
	@override String get artcnnVariantDenoiseSharpen => 'ノイズ除去 + シャープ';
	@override String get qualityFast => '高速';
	@override String get qualityHQ => '高品質';
	@override String get mode => 'モード';
	@override String get importShader => 'シェーダーをインポート';
	@override String get customShaderDescription => 'カスタムGLSLシェーダー';
	@override String get shaderImported => 'シェーダーをインポートしました';
	@override String get shaderImportFailed => 'シェーダーのインポートに失敗しました';
	@override String get deleteShader => 'シェーダーを削除';
	@override String deleteShaderConfirm({required Object name}) => '「${name}」を削除しますか？';
}

// Path: companionRemote
class _Translations$companionRemote$ja extends Translations$companionRemote$en {
	_Translations$companionRemote$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'コンパニオンリモート';
	@override String connectedTo({required Object name}) => '${name}に接続中';
	@override String get unknownDevice => '不明なデバイス';
	@override late final _Translations$companionRemote$session$ja session = _Translations$companionRemote$session$ja._(_root);
	@override late final _Translations$companionRemote$pairing$ja pairing = _Translations$companionRemote$pairing$ja._(_root);
	@override late final _Translations$companionRemote$remote$ja remote = _Translations$companionRemote$remote$ja._(_root);
	@override late final _Translations$companionRemote$errors$ja errors = _Translations$companionRemote$errors$ja._(_root);
	@override String get closedBeforeAuth => '認証前に接続が切断されました';
}

// Path: videoSettings
class _Translations$videoSettings$ja extends Translations$videoSettings$en {
	_Translations$videoSettings$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get playbackSpeed => '再生速度';
	@override String get normalSpeed => '標準';
	@override String sleepTimerActive({required Object duration}) => '作動中（${duration}）';
	@override String get zoom => 'ズーム';
	@override String get sleepTimer => 'スリープタイマー';
	@override String get audioSync => '音声同期';
	@override String get resyncPlayback => '再生を再同期';
	@override String get resyncPlaybackDescription => '現在位置で音声と映像を更新';
	@override String get resyncPlaybackDone => '再同期を要求しました';
	@override String get resyncPlaybackFailed => '再生を再同期できませんでした';
	@override String get subtitleSync => '字幕同期';
	@override String get hdr => 'HDR';
	@override String get hdrUnsupported => 'ここではHDRを利用できません。このデスクトップコンポジターまたは映像出力はHDRに対応していません。';
	@override String get hdrToneMapping => 'HDRトーンマッピング';
	@override String get hdrToneMappingCompositor => 'コンポジター';
	@override String get hdrToneMappingCompositorDescription => 'ソースのHDRメタデータをそのまま渡し、デスクトップコンポジターにマッピングさせます。';
	@override String get hdrToneMappingPlayer => 'プレーヤー';
	@override String get hdrToneMappingPlayerDescription => 'プレーヤーでディスプレイのピーク輝度に合わせてマッピングし、その結果をコンポジターに通知します。';
	@override String get hdrToneMappingFailed => 'HDRトーンマッピングを変更できませんでした。以前のモードが引き続き有効です。';
	@override String get audioOutput => '音声出力';
	@override String get performanceOverlay => 'パフォーマンスオーバーレイ';
	@override String get audioOutputDolbyAtmos => 'Dolby Atmos';
	@override String get audioOutputDolbyAudio => 'Dolby Audio';
	@override String get audioOutputSurround => 'サラウンド';
	@override String get audioOutputSpatial => '空間オーディオ';
	@override String get audioOutputStereo => 'ステレオ';
	@override String get audioNormalization => 'ラウドネス正規化';
	@override String get audioNormalizationDisablesPassthrough => '音声をPCMにデコードします。オンの間はパススルーがオフになります';
}

// Path: performanceOverlay
class _Translations$performanceOverlay$ja extends Translations$performanceOverlay$en {
	_Translations$performanceOverlay$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get color => '色';
	@override String get performance => 'パフォーマンス';
	@override String get buffer => 'バッファ';
	@override String get app => 'アプリ';
	@override String get decoder => 'デコーダー';
	@override String get rawDecoder => 'Raw デコーダー';
	@override String get tunneling => 'トンネリング';
	@override String get passthrough => 'パススルー';
	@override String get aspect => 'アスペクト';
	@override String get rotation => '回転';
	@override String get dvSource => 'DV ソース';
	@override String get dvPath => 'DV パス';
	@override String get dvRouteDecoder => 'Dolby Visionデコーダー';
	@override String get dvRouteDecoderP81 => 'Dolby Visionデコーダー (P7→8.1)';
	@override String get dvRouteBaseLayer => 'ベースレイヤー';
	@override String get dvRouteBaseLayerHdr10 => 'HDR10ベースレイヤー';
	@override String get dvRouteBaseLayerHlg => 'HLGベースレイヤー';
	@override String get dvRouteBaseLayerSdr => 'SDRベースレイヤー';
	@override String get dvRouteReshaped => 'RPU変換済み (gpu-next)';
	@override String get p7Conversion => 'P7 変換';
	@override String get sampleRate => 'サンプルレート';
	@override String get pixelFormat => 'ピクセル形式';
	@override String get hwFormat => 'HW 形式';
	@override String get matrix => 'マトリクス';
	@override String get primaries => 'プライマリ';
	@override String get transfer => '伝達特性';
	@override String get renderFps => '描画 FPS';
	@override String get displayFps => '表示 FPS';
	@override String get avSync => 'A/V 同期';
	@override String get dropped => 'ドロップ';
	@override String get dvRpus => 'DV RPU';
	@override String get dvRpuAverage => 'DV RPU 平均';
	@override String get dvSampleAverage => 'DV サンプル平均';
	@override String get maxLuma => '最大輝度';
	@override String get minLuma => '最小輝度';
	@override String get maxCll => 'MaxCLL';
	@override String get maxFall => 'MaxFALL';
	@override String get cacheUsed => '使用キャッシュ';
	@override String get cacheLimit => 'キャッシュ上限';
	@override String get speed => '速度';
	@override String get player => 'プレーヤー';
	@override String get memory => 'メモリ';
	@override String get uiFps => 'UI FPS';
	@override String get fps => 'FPS';
	@override String get decoderAndroidHw => 'Android HW';
	@override String get decoderNvidiaHw => 'NVIDIA HW';
	@override String get decoderQualcommHw => 'Qualcomm HW';
	@override String get decoderMediatekHw => 'MediaTek HW';
	@override String get decoderExynosHw => 'Exynos HW';
	@override String get decoderSoftware => 'ソフトウェア';
	@override String get decoderHardware => 'ハードウェア';
	@override String get tunnelingActive => '有効';
	@override String dvRpuFailed({required Object converted, required Object failures}) => '${converted}（${failures}件失敗）';
}

// Path: externalPlayer
class _Translations$externalPlayer$ja extends Translations$externalPlayer$en {
	_Translations$externalPlayer$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '外部プレーヤー';
	@override String get useExternalPlayer => '外部プレーヤーを使用';
	@override String get useExternalPlayerDescription => '動画を別のアプリで開きます';
	@override String get selectPlayer => 'プレーヤーを選択';
	@override String get customPlayers => 'カスタムプレーヤー';
	@override String get systemDefault => 'システム既定';
	@override String get addCustomPlayer => 'カスタムプレーヤーを追加';
	@override String get playerName => 'プレーヤー名';
	@override String get playerNameHint => 'マイプレーヤー';
	@override String get playerCommand => 'コマンド';
	@override String get playerPackage => 'パッケージ名';
	@override String get playerUrlScheme => 'URLスキーム';
	@override String get off => 'オフ';
	@override String get launchFailed => '外部プレーヤーの起動に失敗しました';
	@override String appNotInstalled({required Object name}) => '${name}がインストールされていません';
	@override String get playInExternalPlayer => '外部プレーヤーで再生';
}

// Path: metadataEdit
class _Translations$metadataEdit$ja extends Translations$metadataEdit$en {
	_Translations$metadataEdit$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get editMetadata => '編集…';
	@override String get screenTitle => 'メタデータを編集';
	@override String get basicInfo => '基本情報';
	@override String get artwork => 'アートワーク';
	@override String get advancedSettings => '詳細設定';
	@override String get title => 'タイトル';
	@override String get sortTitle => 'ソートタイトル';
	@override String get originalTitle => '原題';
	@override String get releaseDate => '公開日';
	@override String get contentRating => 'コンテンツレーティング';
	@override String get studio => 'スタジオ';
	@override String get tagline => 'タグライン';
	@override String get summary => 'あらすじ';
	@override String get poster => 'ポスター';
	@override String get background => '背景';
	@override String get logo => 'ロゴ';
	@override String get squareArt => '正方形アート';
	@override String get selectPoster => 'ポスターを選択';
	@override String get selectBackground => '背景を選択';
	@override String get selectLogo => 'ロゴを選択';
	@override String get selectSquareArt => '正方形アートを選択';
	@override String get fromUrl => 'URLから';
	@override String get uploadFile => 'ファイルをアップロード';
	@override String get enterImageUrl => '画像URLを入力';
	@override String get imageUrl => '画像URL';
	@override String get metadataUpdated => 'メタデータを更新しました';
	@override String get metadataUpdateFailed => 'メタデータの更新に失敗しました';
	@override String get artworkUpdated => 'アートワークを更新しました';
	@override String get artworkUpdateFailed => 'アートワークの更新に失敗しました';
	@override String get noArtworkAvailable => 'アートワークがありません';
	@override String artworkOption({required Object index}) => 'アートワークの選択肢 ${index}';
	@override String selectedArtworkOption({required Object index}) => 'アートワークの選択肢 ${index}、選択済み';
	@override String get notSet => '未設定';
	@override String get libraryDefault => 'ライブラリのデフォルト';
	@override String get accountDefault => 'アカウントのデフォルト';
	@override String get seriesDefault => 'シリーズのデフォルト';
	@override String get episodeSorting => 'エピソードの並べ替え';
	@override String get oldestFirst => '古い順';
	@override String get newestFirst => '新しい順';
	@override String get keep => '保持';
	@override String get allEpisodes => 'すべてのエピソード';
	@override String latestEpisodes({required Object count}) => '最新の${count}話';
	@override String get latestEpisode => '最新エピソード';
	@override String episodesAddedPastDays({required Object count}) => '過去${count}日間に追加されたエピソード';
	@override String get deleteAfterPlaying => '再生後にエピソードを削除';
	@override String get never => 'しない';
	@override String get afterADay => '1日後';
	@override String get afterAWeek => '1週間後';
	@override String get afterAMonth => '1か月後';
	@override String get onNextRefresh => '次回更新時';
	@override String get seasons => 'シーズン';
	@override String get show => '表示';
	@override String get hide => '非表示';
	@override String get episodeOrdering => 'エピソードの順序';
	@override String get tmdbAiring => 'The Movie Database（放送順）';
	@override String get tvdbAiring => 'TheTVDB（放送順）';
	@override String get tvdbAbsolute => 'TheTVDB（絶対順）';
	@override String get metadataLanguage => 'メタデータの言語';
	@override String get useOriginalTitle => '原題を使用';
	@override String get preferredAudioLanguage => '優先音声言語';
	@override String get preferredSubtitleLanguage => '優先字幕言語';
	@override String get subtitleMode => '字幕自動選択モード';
	@override String get manuallySelected => '手動選択';
	@override String get shownWithForeignAudio => '外国語音声時に表示';
	@override String get alwaysEnabled => '常に有効';
	@override String get tags => 'タグ';
	@override String get addTag => 'タグを追加';
	@override String get genre => 'ジャンル';
	@override String get director => '監督';
	@override String get writer => '脚本';
	@override String get producer => 'プロデューサー';
	@override String get country => '国';
	@override String get collection => 'コレクション';
	@override String get label => 'ラベル';
	@override String get quickTag => 'クイックタグ…';
}

// Path: matchScreen
class _Translations$matchScreen$ja extends Translations$matchScreen$en {
	_Translations$matchScreen$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get match => '照合…';
	@override String get fixMatch => '照合を修正…';
	@override String get unmatch => '照合を解除';
	@override String get unmatchConfirm => 'この照合を解除しますか？再照合するまで、Plexでは未照合として扱われます。';
	@override String get unmatchSuccess => '照合を解除しました';
	@override String get unmatchFailed => '照合を解除できませんでした';
	@override String get matchApplied => '照合結果を適用しました';
	@override String get matchFailed => '照合結果を適用できませんでした';
	@override String get titleHint => 'タイトル';
	@override String get yearHint => '年';
	@override String get search => '検索';
	@override String get noMatchesFound => '一致する項目がありません';
}

// Path: serverTasks
class _Translations$serverTasks$ja extends Translations$serverTasks$en {
	_Translations$serverTasks$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'サーバータスク';
	@override String get failedToLoad => 'タスクの読み込みに失敗しました';
	@override String get noTasks => '実行中のタスクはありません';
}

// Path: trakt
class _Translations$trakt$ja extends Translations$trakt$en {
	_Translations$trakt$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Trakt';
	@override String get connected => '接続済み';
	@override String connectedAs({required Object username}) => '@${username}として接続済み';
	@override String get disconnectConfirm => 'Traktアカウントとの接続を解除しますか？';
	@override String get disconnectConfirmBody => 'LurokaはTraktへのイベント送信を停止します。いつでも再接続できます。';
	@override String get scrobble => 'リアルタイムのスクロブル';
	@override String get scrobbleDescription => '再生中に再生・一時停止・停止の各イベントをTraktに送信します。';
	@override String get watchedSync => '視聴済みステータスを同期';
	@override String get watchedSyncDescription => 'Lurokaで項目を視聴済みにすると、Traktでも視聴済みになります。';
}

// Path: mdblistShelves
class _Translations$mdblistShelves$ja extends Translations$mdblistShelves$en {
	_Translations$mdblistShelves$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get pasteFromPhone => 'スマートフォンから貼り付け';
	@override String get pasteOnPhone => 'スマートフォンのリモコン画面に MDBList のリンクを貼り付けてください。';
	@override String get connectFromPhone => 'スマートフォンでリモコンを開き、このテレビを選択してください。同じ Wi-Fi に接続してください。';
	@override String get scanFromPhone => 'スマートフォンでリモコンを開き、このコードを読み取ってください。同じ Wi-Fi に接続してください。';
	@override String get scanTvCode => 'テレビのコードを読み取る';
	@override String get invalidTvCode => 'リモコン用のコードではありません。テレビに表示されたコードを読み取ってください。';
	@override String get cameraUnavailable => 'カメラを使用できません。スマートフォンの設定でカメラへのアクセスを許可してください。';
	@override String get title => 'MDBListの棚';
	@override String get addLink => 'MDBListのリンクを追加';
	@override String get invalidLink => 'mdblist.comのリストリンクを入力してください。';
	@override String get loadFailed => 'MDBListからリストを読み込めませんでした。';
	@override String get imdb => 'IMDbリストを使う';
	@override String get imdbHelp => 'IMDbのウォッチリストを非公開のまま使うには、CSVにエクスポートし、MDBListの設定にある外部サービスからのインポートを使ってください。定期更新する場合は、公開IMDbリストを「マイリスト → 外部リスト」に追加し、この画面を更新してください。';
	@override String get importCsv => 'CSVインポートガイド';
	@override String get external => '外部リスト';
}

// Path: seerr
class _Translations$seerr$ja extends Translations$seerr$en {
	_Translations$seerr$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get yourRequest => '自分のリクエスト';
	@override String get statusApproved => '承認済み';
	@override String get editSeasons => 'シーズンを編集';
	@override String get cancelRequest => 'リクエストを取り消す';
	@override String get cancelRequestConfirm => 'Seerr でこのリクエストを取り消しますか？';
	@override String get retryRequest => 'リクエストを再試行';
	@override String get openInSeerr => 'Seerr で開く';
	@override String get copySeerrLink => 'リンクをコピー';
	@override String get checkLibrariesAgain => 'ライブラリを再確認';
	@override String get cantReachSeerr => 'Seerr に接続できません';
	@override String get requestDeclined => '却下';
	@override String get requestFailedStatus => 'リクエストに失敗';
	@override String get requestChanged => 'Seerr でリクエストが変更されました。最新の状態を確認してからやり直してください。';
	@override String get requestChangeFailed => 'リクエストを更新できませんでした';
	@override String get myRequests => 'マイリクエスト';
	@override String get readyToWatch => '視聴できます';
	@override String newReadyRequests({required Object count}) => '新着${count}件';
	@override String get clearReady => '視聴可能リストをクリア';
	@override String get showCleared => 'クリアした項目を表示';
	@override String get restoreCleared => 'クリアした項目を戻す';
	@override String get showArchived => 'アーカイブを表示';
	@override String get archiveRequest => 'アーカイブ';
	@override String get archiveCompleted => '処理済みのリクエストをアーカイブ';
	@override String get archiveCompletedConfirm => '視聴可能・却下・失敗したリクエストをアーカイブしますか？いつでも元に戻せます。';
	@override String get restoreRequest => '元に戻す';
	@override String get awaitingApproval => '承認待ち';
	@override String get needsAttention => '確認が必要';
	@override String get searchAndRequest => 'Seerr で検索してリクエスト';
	@override String get availableInSeerr => 'Seerr では配信中';
	@override String get notInYourLibraries => 'Seerr では利用可能ですが、ライブラリに見つかりません。Seerr の情報が古い可能性があります。';
	@override String get requestHistoryFailed => 'リクエストを読み込めませんでした';
	@override String get noMyRequests => '表示するリクエストはありません';
	@override String get readyNotifications => '視聴可能になった作品の通知';
	@override String get readyNotificationsDenied => 'スマートフォンの設定でLurokaの通知を許可してください。';
	@override String get watchNow => '今すぐ観る';
	@override String requestIsReady({required Object title}) => 'リクエストした作品が視聴できます：${title}';
	@override String get title => 'Seerr';
	@override String get connectTitle => 'Seerrに接続';
	@override String get serverUrl => 'サーバー URL';
	@override String get serverUrlHelper => 'Seerr インスタンスのアドレス';
	@override String get checkServer => '続ける';
	@override String get signInWithJellyfin => 'Jellyfinでサインイン';
	@override String get signInWithEmby => 'Embyでサインイン';
	@override String get signInWithLocal => 'ローカルアカウントを使う';
	@override String get email => 'メールアドレス';
	@override String get noSignInMethods => 'この Seerr インスタンスには Luroka が対応しているサインイン方法がありません。';
	@override String get instance => 'インスタンス';
	@override String get disconnectConfirm => 'Seerr の接続を解除しますか？';
	@override String get disconnectConfirmBody => 'Luroka はこの Seerr インスタンスの情報を削除します。いつでも再接続できます。';
	@override String get request => 'リクエスト';
	@override String get request4k => '4K でリクエスト';
	@override String get seasons => 'シーズン';
	@override String get allSeasons => '全シーズン';
	@override String get chooseEpisodes => 'エピソードを選ぶ';
	@override String get nextEpisode => '次の未入手エピソード';
	@override String get nextFiveEpisodes => '次の未入手エピソード5話';
	@override String episodeSelectionCount({required Object episodes}) => '選択中：${episodes}';
	@override String episodeSelectionEstimate({required Object episodes}) => '選択中：約${episodes}';
	@override String largeEpisodeRequest({required Object limit}) => 'このリクエストには${limit}話を超えるエピソードが含まれます。そのまま続けるか、選択する話数を減らしてください。';
	@override String episodesSelected({required Object episodes}) => '選択した話：${episodes}';
	@override String get requestEpisodes => 'エピソードをリクエスト';
	@override String get episodeListFailed => 'このシーズンのエピソードを読み込めませんでした。';
	@override String get episodeRequestsUnavailable => 'このサーバーではエピソード単位のリクエストはできません。';
	@override String get episodeTitleNotMatched => 'このシリーズにはTMDB IDがありません。Seerrの検索で探してください。';
	@override String seasonEpisode({required Object season, required Object episode}) => 'シーズン${season}、第${episode}話';
	@override String get advancedOptions => '詳細';
	@override String get destinationServer => '宛先サーバー';
	@override String get qualityProfile => '画質プロファイル';
	@override String get rootFolder => 'ルートフォルダ';
	@override String get languageProfile => '言語プロファイル';
	@override String get tags => 'タグ';
	@override String get noTags => 'タグなし';
	@override String defaultOption({required Object name}) => '${name}（デフォルト）';
	@override String get animeNote => 'このシリーズはアニメです。';
	@override String get requestSubmitted => 'リクエストを送信しました';
	@override String requestFailed({required Object error}) => 'リクエストに失敗しました: ${error}';
	@override String get requestsLoadFailed => 'リクエストオプションを読み込めませんでした';
	@override String get nothingToRequest => 'すべてすでに利用可能またはリクエスト済みです。';
	@override String get statusAvailable => '利用可能';
	@override String get statusPartiallyAvailable => '一部利用可能';
	@override String get notifyMe => '視聴可能になったら通知';
	@override String get notificationsOn => '通知オン';
	@override String get alreadyRequested => 'リクエスト済み';
	@override String get monitoring => 'この作品を追跡中です。ライブラリに追加されると Luroka 内でお知らせします。';
	@override String get watchingAvailability => '配信待ちの作品';
	@override String get stopWatching => '通知を停止';
	@override String get requestMissing => '不足しているシーズンをリクエスト';
	@override String get requestAgain => '再リクエスト';
	@override String get watchFailed => '通知設定を更新できませんでした。';
	@override String get statusRequested => 'リクエスト済み';
	@override String get statusProcessing => '処理中';
	@override String get statusBlocklisted => 'ブロックリスト登録済み';
	@override String couldNotReach({required Object url, required Object error}) => '${url}に接続できませんでした: ${error}';
	@override String noInstanceAtUrl({required Object url, required Object status}) => '${url}にSeerrインスタンスがありません（HTTP ${status}）';
	@override String get behindAuthProxy => 'Seerrではなく、認証が必要なリバースプロキシ（SSOまたはHTTP認証）が応答しました。Lurokaはこれを通じてサインインできません。このアプリではSeerrの/api/v1パスをプロキシから除外するか、Seerrに直接到達するアドレスを使用してください。';
	@override String get invalidUrl => 'https://seerr.example.comのようなサーバーアドレスを入力してください';
	@override String get quickConnectUnsupported => 'このSeerrインスタンスはQuick Connectに対応していません。Seerr 3.4以降が必要です。';
	@override String get notInitialized => 'このSeerrインスタンスでは初回セットアップが完了していません';
	@override String get noPlexTokenForReauth => '再サインインに使用できるPlexトークンがありません';
	@override String get noStoredCredentials => '再サインインに使用できる保存済みの認証情報がありません';
	@override String get signInRejected => 'サインインが拒否されました';
	@override String get noSessionCookie => 'Seerrからセッションクッキーが発行されませんでした';
	@override String get freshCookieRejected => 'Seerrが新しいセッションクッキーを拒否しました';
	@override String get noUserInformation => 'Seerrからユーザー情報が返されませんでした';
	@override String get sessionRejectedAfterReauth => '再サインイン後にセッションが拒否されました';
	@override String get permissionDenied => 'Seerrがこの操作を拒否しました: アカウントに必要な権限がありません';
	@override String get permissionRevoked => 'これをリクエストする権限がなくなりました';
}

// Path: services
class _Translations$services$ja extends Translations$services$en {
	_Translations$services$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'サービス';
	@override String get hubSubtitle => '視聴の進捗を同期して、新しいタイトルをリクエストします。';
	@override String get discoverySection => '作品の発見とリクエスト';
	@override String get trackingSection => '視聴履歴とリスト';
	@override String get seerrDescription => 'Seerrサーバーから映画やシリーズを探してリクエストできます。';
	@override String get tmdbDescription => '映画やシリーズ、ポスター、評価、詳細を検索できます。';
	@override String get traktDescription => '映画やシリーズを記録し、視聴状況を同期して、視聴リストを管理できます。';
	@override String get malDescription => 'アニメのリストと視聴進捗を同期します。';
	@override String get anilistDescription => 'AniListでアニメを記録し、視聴進捗を同期します。';
	@override String get simklDescription => 'Simklで映画、シリーズ、アニメを記録します。';
	@override String get mdblistDescription => 'MDBListのリストと映画評価を連携します。';
	@override String connectionIntro({required Object service}) => '${service}を現在のLurokaプロフィールに接続します。この接続とオプションは、いつでもここで管理できます。';
	@override String connectService({required Object service}) => '${service}を接続';
	@override String get seerrConnectDescription => 'Seerrサーバーを接続すると、Lurokaから映画やシリーズを検索してリクエストできます。';
	@override String get seerrServerStep => 'Seerrを開くときに使うアドレスを入力してください。サーバーが対応しているログイン方法を確認します。';
	@override String get seerrSignInStep => 'サーバーで利用できるログイン方法を選択してください。';
	@override String get integrations => 'インテグレーション';
	@override String get notConnected => '未接続';
	@override String connectedAs({required Object username}) => '@${username} として接続済み';
	@override String get scrobble => '進捗を自動で記録';
	@override String get scrobbleDescription => 'エピソードや映画を見終えたときにリストを更新します。';
	@override String disconnectConfirm({required Object service}) => '${service} の接続を解除しますか？';
	@override String disconnectConfirmBody({required Object service}) => 'Lurokaは${service}の更新を停止します。いつでも再接続できます。';
	@override String connectFailed({required Object service}) => '${service} に接続できませんでした。もう一度お試しください。';
	@override late final _Translations$services$names$ja names = _Translations$services$names$ja._(_root);
	@override late final _Translations$services$simklReconnect$ja simklReconnect = _Translations$services$simklReconnect$ja._(_root);
	@override late final _Translations$services$deviceCode$ja deviceCode = _Translations$services$deviceCode$ja._(_root);
	@override late final _Translations$services$oauthProxy$ja oauthProxy = _Translations$services$oauthProxy$ja._(_root);
	@override late final _Translations$services$pendingAuth$ja pendingAuth = _Translations$services$pendingAuth$ja._(_root);
	@override late final _Translations$services$libraryFilter$ja libraryFilter = _Translations$services$libraryFilter$ja._(_root);
}

// Path: offlineRecovery
class _Translations$offlineRecovery$ja extends Translations$offlineRecovery$en {
	_Translations$offlineRecovery$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'サーバーがオフラインです';
	@override String get description => 'ダウンロードは引き続きご利用いただけます。サーバーが復旧したときに再接続するか、別のサーバーを追加してください。';
	@override String get appleTvDescription => 'Luroka はメディア サーバーに到達できませんでした。利用可能なときに再接続するか、別のサーバーを追加して視聴を続けてください。';
	@override String get kidsDescription => 'メディアサーバーにアクセスできませんでした。再接続してみるか、保護者に助けを求めてください。';
	@override String get retrying => '接続中…';
	@override String get addServer => 'サーバーを追加する';
}

// Path: releaseUpdates
class _Translations$releaseUpdates$ja extends Translations$releaseUpdates$en {
	_Translations$releaseUpdates$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get manualInstructions => 'GitHub からリリース アーカイブをダウンロードし、APK を抽出して、Android デバイスにインストールします。';
	@override String get tvInstructions => '携帯電話またはコンピュータでこのアドレスを開くか、QR コードをスキャンしてリリースをダウンロードしてください。';
	@override String get pressBackAgain => 'もう一度「戻る」を押して再生を終了します';
}

// Path: profileIntegrations
class _Translations$profileIntegrations$ja extends Translations$profileIntegrations$en {
	_Translations$profileIntegrations$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Luroka を自分のものにしましょう';
	@override String get description => 'お気に入りのサービスに接続して、視聴したものを追跡したり、新しい映画や番組をリクエストしたりできます。各 Luroka プロファイルには独自の接続があります。';
	@override String get step => 'オプションの統合';
	@override String get examples => 'Trakt · Simkl · AniList · MyAnimeList · Seerr';
	@override String get connect => '統合を探索する';
	@override String get later => '後で設定する';
	@override String get manage => '統合の管理';
	@override String forProfile({required Object name}) => '${name} の接続';
}

// Path: profileSetupGuide
class _Translations$profileSetupGuide$ja extends Translations$profileSetupGuide$en {
	_Translations$profileSetupGuide$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get useDefaults => '既定の設定を使う';
	@override String get tabletSpotlightStyle => 'タブレットのスポットライトスタイル';
	@override String get spotlightClassic => 'クラシック';
	@override String get spotlightMarquee => 'マーキー';
	@override String get spotlightTonight => '今夜のおすすめ';
	@override String get phoneSpotlight => 'スマートフォンのシネマ風スポットライト';
	@override String get phoneSpotlightCinematic => '横長の画像にタイトルを重ねて表示';
	@override String get phoneSpotlightClassic => 'クラシックなポスターカード';
	@override String get title => 'プロフィール設定';
	@override String get description => 'このデバイス上のこのプロファイルの Luroka の外観と操作性を選択します。後で [設定] ですべてを変更できます。';
	@override String get appearanceStep => '外観';
	@override String get homeStep => 'ホーム画面';
	@override String get preview => 'プレビュー';
	@override String get previewTitle => 'あなたの家';
	@override String get previewPoster => 'ポスター';
	@override String get posterArtwork => 'アートワークのみ';
	@override String get posterWithDetails => 'ポスターの詳細を表示';
	@override String get musicDescription => '利用可能な場合は、詳細ページが開いている間に映画または番組のテーマを再生します。';
	@override String get moreThemes => 'さらに多くのテーマ';
	@override String get fewerThemes => 'テーマの減少';
	@override String get spotlightHeading => 'スポットライトには何が表示されるべきですか?';
	@override String get progressHeading => '視聴を続けて次へ';
	@override String get skip => 'デフォルトを使用して視聴を開始する';
	@override String get finish => '視聴を開始する';
	@override String get back => '戻る';
	@override String get kContinue => '続く';
	@override String get chooseLater => '後でライブラリを選択する';
	@override String get libraryScope => 'これにより、このプロファイルの Luroka に表示される内容が変更されます。サーバーの権限は変更されません。';
	@override String get createdTitle => 'プロファイルが作成されました';
	@override String get createdDescription => '新しいプロファイルの準備ができました。所有者は、初めて開いたときにそれをカスタマイズできます。';
	@override String get switchProfile => 'このプロファイルに切り替える';
	@override String get stayHere => '現在のプロファイルを維持する';
}

// Path: animeFavorites
class _Translations$animeFavorites$ja extends Translations$animeFavorites$en {
	_Translations$animeFavorites$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get filter => 'アニメ';
	@override String get manage => 'アニメの管理';
	@override String get description => '自動検出では、アニメ ライブラリ名と利用可能なアニメ タグまたは ID が使用されます。ライブラリを選択し、個々のお気に入りを修正します。プロファイルの選択肢はこのデバイスに保存されます。';
	@override String get libraries => 'アニメライブラリ';
	@override String get libraryHint => 'Anime という名前のライブラリは自動的に認識されます。分類を変更するには、ライブラリを選択します。';
	@override String get titles => 'お気に入りのタイトル';
	@override String get titleHint => 'タイトルを選択してアニメとしてマークするか、自動一致を修正します。';
	@override String get automatic => '自動';
	@override String get include => 'アニメ';
	@override String get exclude => 'アニメではありません';
	@override String get automaticIncluded => '自動・アニメ';
	@override String get automaticExcluded => '自動・アニメではありません';
	@override String get noLibraries => '利用可能な接続ライブラリがありません。';
	@override String get noTitles => 'お気に入りの映画や番組がありません。';
	@override String get empty => 'お気に入りのアニメが見つかりませんでした。アニメ ライブラリを確認するか、タイトルをアニメとしてマークします。';
	@override String get saveFailed => 'アニメ設定を保存できませんでした。もう一度試してください。';
}

// Path: addServer
class _Translations$addServer$ja extends Translations$addServer$en {
	_Translations$addServer$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String addMediaBrowserTitle({required Object product}) => '${product}サーバーを追加';
	@override String get serverUrls => 'サーバーURL';
	@override String get serverUrlsHelper => '複数のURLをカンマ区切りで入力できます。';
	@override String get findServer => 'サーバーを検索';
	@override String searchingLocalMediaBrowserServers({required Object product}) => 'ローカルの${product}サーバーを検索中…';
	@override String localMediaBrowserServers({required Object product}) => '保存済みおよび近くの ${product} サーバー';
	@override String get username => 'ユーザー名';
	@override String get password => 'パスワード';
	@override String get signIn => 'サインイン';
	@override String get change => '変更';
	@override String get required => '必須';
	@override String couldNotReachServer({required Object error}) => 'サーバーに接続できませんでした: ${error}';
	@override String signInFailed({required Object error}) => 'サインインに失敗しました: ${error}';
	@override String quickConnectFailed({required Object error}) => 'Quick Connectに失敗しました: ${error}';
	@override String get addPlexTitle => 'Plexでサインイン';
	@override String get pinExpired => 'サインイン前にPINの有効期限が切れました。もう一度お試しください。';
	@override String failedToRegisterAccount({required Object error}) => 'アカウントの登録に失敗しました: ${error}';
	@override String enterMediaBrowserUrlError({required Object product}) => '${product}サーバーのURLを入力してください';
	@override String get addConnectionTitle => '接続を追加';
	@override String addConnectionTitleScoped({required Object name}) => '${name}に追加';
	@override String get signInWithPlexCard => 'Plexでサインイン';
	@override String get signInWithPlexCardSubtitle => 'このデバイスを承認します。共有サーバーが追加されます。';
	@override String get signInWithPlexCardSubtitleScoped => 'Plexアカウントを承認します。Homeユーザーはプロフィールになります。';
	@override String connectToMediaBrowserCard({required Object product}) => '${product}に接続';
	@override String get connectToMediaBrowserCardSubtitle => 'サーバーのURL、ユーザー名、パスワードを入力してください。';
	@override String connectToMediaBrowserCardSubtitleScoped({required Object product, required Object name}) => '${product}サーバーにサインインします。「${name}」に紐付けられます。';
	@override String get borrowFromAnotherProfile => '別のプロフィールの接続を利用';
	@override String get borrowFromAnotherProfileSubtitle => '別のプロフィールの接続を再利用します。PINで保護されたプロフィールにはPINが必要です。';
	@override String get invalidCredentials => 'ユーザー名またはパスワードが正しくありません';
	@override String get authResponseNotJson => '認証レスポンスが有効なJSONではありません';
	@override String get authResponseIncomplete => 'サーバーからのサインイン応答が不完全です';
	@override String get quickConnectRejected => 'Quick Connectがサーバーに拒否されました';
	@override String get quickConnectNotJson => 'Quick Connectのレスポンスが有効なJSONではありません';
	@override String get quickConnectMissingFields => 'Quick Connectのレスポンスにコードまたはシークレットがありません';
	@override String get quickConnectPollRejected => 'Quick Connectのポーリングがサーバーに拒否されました';
	@override String get serverTimedOut => 'サーバーが時間内に応答しませんでした';
	@override String get responseNotJson => 'サーバーのレスポンスが有効なJSONではありません';
	@override String responseMissingIdentity({required Object product}) => 'レスポンスにIDまたはサーバー名がありません。これは${product}サーバーですか？';
	@override String probeFailed({required Object error}) => 'サーバーに接続できませんでした: ${error}';
	@override String enterAtLeastOneUrl({required Object product}) => '${product}サーバーのURLを1つ以上入力してください';
	@override String noReachableServer({required Object product}) => '接続可能な${product}サーバーが見つかりませんでした';
	@override String urlsPointToDifferentServers({required Object product}) => 'これらのURLは異なる${product}サーバーを指しています';
	@override String urlDoesNotMatchServer({required Object product}) => 'このURLは${product}サーバーと一致しません';
	@override String get redirectUnsupported => 'サーバーからサポートされていないURLにリダイレクトされました';
	@override String redirectDifferentHost({required Object product}) => 'サーバーから別のホストにリダイレクトされました。最終的な${product}のURLを直接入力してください。';
	@override String get redirectInsecure => 'サーバーからHTTPSではない安全でないURLにリダイレクトされました';
	@override String redirectUnsupportedEnterFinal({required Object product}) => 'サーバーからサポートされていないURLにリダイレクトされました。最終的な${product}のURLを直接入力してください。';
}

// Path: episodeDetails
class _Translations$episodeDetails$ja extends Translations$episodeDetails$en {
	_Translations$episodeDetails$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get previous => '前のエピソード';
	@override String get next => '次のエピソード';
}

// Path: tvEdgeMenu
class _Translations$tvEdgeMenu$ja extends Translations$tvEdgeMenu$en {
	_Translations$tvEdgeMenu$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'テレビのナビゲーション';
	@override String get top => 'トップバー';
	@override String get both => 'トップバーとサイドメニュー';
	@override String get hint => '行の先頭で左を押すとサイドメニューが開きます。右または戻るを押すと元に戻ります。';
	@override String get tryMenu => 'ナビゲーションを試す';
	@override String get allLibraries => 'すべてのライブラリ';
	@override String get browse => 'ブラウズ';
	@override String get more => 'その他';
	@override String get closeHint => '右または戻るで閉じる';
}

// Path: showDetailLayout
class _Translations$showDetailLayout$ja extends Translations$showDetailLayout$en {
	_Translations$showDetailLayout$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '番組詳細のレイアウト';
	@override String get description => 'テレビでの番組とエピソードの表示方法を選択します。';
	@override String get compact => 'コンパクトなエピソード一覧';
	@override String get cinematic => 'シネマティック';
	@override String get seasons => 'シーズンを選択';
	@override String get episodes => 'エピソード';
	@override String get details => '詳細';
	@override String get cast => '出演者';
	@override String get related => '類似作品';
}

// Path: iconStyles
class _Translations$iconStyles$ja extends Translations$iconStyles$en {
	_Translations$iconStyles$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'アイコンのスタイル';
	@override String get description => 'アプリの操作アイコンの外観を選択します。変更はこのプロフィールに適用されます。';
	@override String get current => 'Luroka Bold';
	@override String get lucide => 'Lucide';
	@override String get lucideDescription => 'シンプルな線画アイコン。使用できないアイコンはMaterialで代用します。';
	@override String get outline => 'Material Outline';
}

// Path: kidsUi
class _Translations$kidsUi$ja extends Translations$kidsUi$en {
	_Translations$kidsUi$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get labelMoonlight => 'ムーンライト';
	@override String get labelGalaxy => 'ギャラクシー';
	@override String get labelRedCarpet => 'レッドカーペット';
	@override String get labelTreehouse => 'ツリーハウス';
	@override String get labelBeach => 'ビーチ';
	@override String get labelCastle => '城';
	@override String get labelCamping => 'キャンプ';
	@override String get labelWinter => '冬';
	@override String get labelUnderwater => '水中';
	@override String get labelTapYourFavourite => 'お気に入りをタップ';
	@override String get labelDecideLater => '後で決める';
	@override String get labelGettingYourMovieReady => 'ムービーの準備中…';
	@override String get labelSkipIntro => 'イントロをスキップ';
	@override String get labelWatchLater => '後で見る';
	@override String get labelSavedToWatchLater => '後で見るために保存しました';
	@override String get labelRemovedFromWatchLater => '後で見るから削除されました';
	@override String get labelCarousel => 'カルーセル';
	@override String get labelBeforeBed => '寝る前';
	@override String get labelNewForYou => 'あなたにとって新しい';
	@override String get labelLittleKids => '小さな子供たち';
	@override String get labelWorlds => 'ワールド';
	@override String get labelExploreWorlds => 'ワールドを探す';
	@override String get labelCharacters => 'キャラクター';
	@override String get labelDinosaurs => '恐竜';
	@override String get labelDinos => 'ディノス';
	@override String get labelLibraryListUnavailableCheckYourServerConnection => 'ライブラリリストは利用できません。サーバー接続を確認してください。';
	@override String get labelServerLibraryListIncompleteCheckServerAvailability => 'サーバー ライブラリのリストが不完全です。サーバーの可用性を確認します。';
	@override String get labelNoLibrariesReturnedByTheConnectedServers => '接続されたサーバーからライブラリが返されません。';
	@override String get labelTravel => '旅行';
	@override String get labelWatchAgain => 'もう一度見る';
	@override String get labelChooseATitle => 'タイトルを選択してください';
	@override String get labelAllTitles => '全タイトル';
	@override String get labelQuickWatch => '短時間で楽しむ';
	@override String get labelAddedToMyFavourites => 'お気に入りに追加されました';
	@override String get labelRemovedFromMyFavourites => 'お気に入りから削除されました';
	@override String get labelPickAStory => '物語を選ぶ';
	@override String get labelNotTonight => '今夜ではありません';
	@override String get labelIdWatchIt => '見てみます';
	@override String get labelLoveIt => '大好きです！';
	@override String get labelAnything => '何でも';
	@override String get labelViewer => 'ビューア';
	@override String get labelNewToUs => '私たちにとって初めての';
	@override String get labelFavourites => 'お気に入り';
	@override String get labelNoTakersThisTimeTryShufflingTheMovies => '今回は参加者はいません。映画をシャッフルしてみてください。';
	@override String get labelThisMovieIsNoLongerAvailableForEveryone => 'この映画はもう誰でも視聴できるわけではありません。';
	@override String get labelOff => 'オフ';
	@override String get labelShuffle => 'シャッフル';
	@override String get labelGuest => 'ゲスト';
	@override String get labelAddSomeone => '誰かを追加してください';
	@override String get labelMum => 'お母さん';
	@override String get labelDad => 'お父さん';
	@override String get labelFriend => '友達';
	@override String get labelEnterAName => '名前を入力してください';
	@override String get labelChooseADifferentName => '別の名前を選択してください。';
	@override String get labelCancel => 'キャンセル';
	@override String get labelAdd => '追加';
	@override String get labelFamilyNight => '家族で映画鑑賞';
	@override String get labelJustMe => 'ひとりで';
	@override String get labelWatchTogether => '一緒に見る';
	@override String get labelPastNights => '過去の上映会';
	@override String get labelEveryoneVotesGuestsFollowTheChildrensViewingLimits => '全員が投票します。ゲストはお子様の視聴制限に従ってください。';
	@override String get labelContinue => '続ける';
	@override String get labelFunny => '面白い';
	@override String get labelMagic => '魔法';
	@override String get labelAdventure => '冒険';
	@override String get labelAnimals => '動物';
	@override String get labelSleepy => '眠い';
	@override String get labelAnyLength => '任意の長さ';
	@override String get labelUpTo30Min => '30分まで';
	@override String get labelUpTo1Hour => '1時間まで';
	@override String get labelFullMovie => 'フルムービー';
	@override String get labelSkipAndSurpriseUs => 'スキップして私たちを驚かせてください';
	@override String get labelFindMovies => '映画を探す';
	@override String get labelPickForUs => '私たちのために選んでください';
	@override String get labelAllMatchingMoviesAreAlreadyHere => '一致するムービーはすべてすでにここにあります。';
	@override String get labelChooseAnotherMovie => '別の映画を選択してください';
	@override String get labelNoMatchesYetTryAnotherMoodOrLength => 'まだ一致はありません。別の雰囲気や長さを試してください。';
	@override String get labelStartVoting => '投票を開始する';
	@override String get labelPickForMe => '私のために選んでください';
	@override String get labelBrowseAll => 'すべて閲覧する';
	@override String get labelReplaceLast => '最後に置き換える';
	@override String get labelAddMovie => 'ムービーを追加';
	@override String get labelChooseYourMovie => '映画を選択してください';
	@override String get label01Or2Points => '0、1、または 2 ポイント';
	@override String get labelStillTiedARandomDrawPickedThisMovie => 'まだ結ばれてる！無作為の抽選でこの映画が選ばれました。';
	@override String get labelStartMovie => 'ムービーを開始';
	@override String get labelHideResults => '結果を非表示にする';
	@override String get labelSeeResults => '結果を見る';
	@override String get labelVoteAgain => 'もう一度投票してください';
	@override String get labelMoviesYouStartHereWillAppearOnThis => 'ここから開始する映画がこの棚に表示されます。';
	@override String get labelCouldNotSaveYourCinema => '映画館を保存できませんでした。';
	@override String get labelDidYouEnjoyIt => '楽しかったですか？';
	@override String get labelLovedIt => 'とても気に入りました';
	@override String get labelItWasGood => 'よかったです';
	@override String get labelNotForMe => '私のためではありません';
	@override String get labelCouldNotSaveYourRating => '評価を保存できませんでした。';
	@override String get labelMovieNight => '映画の夜';
	@override String get labelWhosWatching => '誰が見てるの？';
	@override String get labelWhatsTheMood => '雰囲気は何ですか？';
	@override String get labelChooseAMoodAndALength => '雰囲気と長さを選んでください。';
	@override String get labelTonightsNominees => '今夜の候補者';
	@override String get labelChooseAMovieOrBrowseAll => '映画を選択するか、すべてを閲覧します。';
	@override String get labelChooseAPosterToReplaceIt => '置き換えるポスターを選択してください。';
	@override String get labelYourVotesArePrivate => 'あなたの投票は非公開です。';
	@override String get labelReady => '準備完了';
	@override String get labelItsATie => 'ネクタイだよ！';
	@override String get labelRateTheFinalistsAgainAnotherTieGoesTo => 'ファイナリストを再度評価します。もう一つの引き分けはランダムな抽選に移ります。';
	@override String get labelFinalVote => '最終投票';
	@override String get labelStillTied => 'まだ結ばれてる！';
	@override String get labelLetTheWheelDecide => 'ホイールに決めてもらいましょう。';
	@override String get labelTonightsMovie => '今夜の映画';
	@override String get labelTonightsWinner => '今夜の勝者！';
	@override String get labelChosenByDraw => '抽選で選ばれました';
	@override String get labelChooseAMovieToRateIt => '評価する映画を選択してください。';
	@override String get labelYourCinema => 'あなたの映画館';
	@override String get labelRememberedForYourNextMovieNight => '次の映画の夜のために思い出してください。';
	@override String get labelNoIntro => 'イントロなし';
	@override String get labelOriginal => 'オリジナル';
	@override String get labelLagoon => 'ラグーン';
	@override String get labelPeach => 'ピーチ';
	@override String get labelLilac => 'ライラック';
	@override String get labelSailor => '船員';
	@override String get labelExplorer => 'エクスプローラー';
	@override String get labelBest => 'ベスト';
	@override String get labelMovies => '映画';
	@override String get labelLibraryUnavailable => '図書館は利用できません';
	@override String get labelNoMorePermittedEpisodesAvailable => 'これ以上許可されたエピソードは利用できません';
	@override String get labelWholeSeason => 'オールシーズン';
	@override String get labelSaveSelection => '選択内容を保存';
	@override String get labelCouldNotLoadEpisodesTryAgain => 'エピソードをロードできませんでした。もう一度やり直してください。';
	@override String get labelNoMoviesFitThisTripTryMoreTime => 'この旅行にぴったりの映画はありません。時間を増やすか、空き容量を増やしてみてください。';
	@override String get labelSelected => '選択済み';
	@override String get labelDownloaded => 'ダウンロード済み';
	@override String get labelSmallest => '最小';
	@override String get labelPackForMyTrip => '旅行の準備をする';
	@override String get labelPickYourTripLengthAndFilePreferencePack => '旅行の長さとファイルの好みを選択してください。 Pack for my trip では、選択内容が適合する映画に置き換えられます。品質は利用可能なバージョンによって異なります。';
	@override String get labelSearchTitles => 'タイトルを検索する';
	@override String get labelJumpToLetter => '文字にジャンプ';
	@override String get labelAll => 'すべて';
	@override String get labelShows => 'テレビ番組';
	@override String get labelNoTitlesHereYet => 'ここにはまだタイトルがありません';
	@override String get labelCouldNotCancelDownload => 'ダウンロードをキャンセルできませんでした';
	@override String get labelShow => 'テレビ番組';
	@override String get labelContinueWatching => '視聴を続ける';
	@override String get labelShortAdventures => '短い冒険';
	@override String get labelMiniMovies => 'ミニ映画';
	@override String get labelSomethingNew => '何か新しいこと';
	@override String get labelFindMoreShows => 'さらに番組を探す';
	@override String get labelResume => '再開';
	@override String get labelPlay => '再生';
	@override String get labelStartWatching => '視聴を開始する';
	@override String get labelPreviousTitle => '前のタイトル';
	@override String get labelNextTitle => '次のタイトル';
	@override String get labelDetails => '詳細';
	@override String get labelRemoveFavourite => 'お気に入りを削除';
	@override String get labelAddFavourite => 'お気に入りを追加';
	@override String get labelRemoveFromWatchLater => '後で見るから削除する';
	@override String get labelAddToWatchLater => '後で見るに追加';
	@override String get labelPlayAgain => 'もう一度プレイしてください';
	@override String get labelMoreEpisodes => '他のエピソード';
	@override String get labelJustOneEpisode => 'ほんの一話だけ';
	@override String get labelFinishAMovieOrEpisodeAndItWill => 'ムービーまたはエピソードを終了すると、ここに表示されます。';
	@override String get labelYourFinishedStoriesArentAvailableRightNow => '完成したストーリーは現在利用できません。';
	@override String get labelChooseYourFirstStoryForThisCollection => 'このコレクションの最初のストーリーを選択してください。';
	@override String get labelNoStoriesFitThisTimeTryALonger => '今回は該当するストーリーがありません。より長い選択肢を試してください。';
	@override String get labelPickAnotherStory => '別のストーリーを選んでください';
	@override String get labelAddTitles => 'タイトルを追加する';
	@override String get labelKidsRadio => 'キッズラジオ';
	@override String get labelMyFavourites => 'お気に入り';
	@override String get labelSomeStoriesAreUnavailable => '一部のストーリーは利用できません';
	@override String get labelSeeAll => '全て見る';
	@override String get labelMyCollections => '私のコレクション';
	@override String get labelEditCollections => 'コレクションの編集';
	@override String get labelPrepareForTravelParentPin => '旅行の準備 · 親の PIN';
	@override String get labelWaitingForAnAvailableCopy => '利用可能なコピーを待っています';
	@override String get labelWaitingForTheHostToPickAMovie => 'ホストが映画を選ぶのを待っています';
	@override String get labelThemeColour => 'テーマカラー';
	@override String get labelDefault => 'デフォルト';
	@override String get labelSaved => '保存されました';
	@override String get labelCouldNotPlayThisTrack => 'このトラックを再生できませんでした。';
	@override String get labelNoApprovedTracksAvailableRightNow => '現在利用できる承認されたトラックはありません。';
	@override String get labelSleepTimer => 'スリープタイマー';
	@override String get labelMusicAndStoriesPickedByAParent => '親が選んだ音楽と物語';
	@override String get labelTravelMyDownloads => '旅行 • 私のダウンロード';
	@override String get labelWaitingForAParent => '保護者を待っています';
	@override String get labelAskAParent => '親に聞いてみる';
	@override String get labelHomeStyle => 'ホームスタイル';
	@override String get labelAuto => '自動';
	@override String get labelKids => 'キッズ';
	@override String get labelOlderKids => '年長の子供たち';
	@override String get labelMyCompanion => '私の仲間';
	@override String get labelReadFocusedTitlesAloud => '注目のタイトルを読み上げる';
	@override String get labelHomeAvatarAccessory => 'ホームアバターアクセサリー';
	@override String get labelOutfit => '服装';
	@override String get labelColour => '色';
	@override String get labelFamilyIntelligence => 'ファミリーインテリジェンス';
	@override String get labelCheckAgeRatingsReviewTitlesAndSetContent => '年齢レーティングを確認し、タイトルを確認し、コンテンツ制限を設定します';
	@override String get labelSensitiveContent => '機密性の高いコンテンツ';
	@override String get labelHidesMatchesInEnglishDescriptionsGenresAndAdvisories => '英語の説明、ジャンル、アドバイスの一致を非表示にします。ラベルが欠落しているか不完全であると、シーンが失われる可能性があります。';
	@override String get labelTravelDownloadAllowance => 'トラベルダウンロード手当';
	@override String get labelUsesReportedMediaSizesExistingDownloadsAreKept => '報告されたメディア サイズを使用します。既存のダウンロードは保持されます。';
	@override String get labelNoLimit => '制限なし';
	@override String get labelPlayTheNextEpisodeAutomatically => '次のエピソードを自動的に再生します';
	@override String get labelAlwaysOffInTheLast30MinutesBefore => '就寝前の最後の 30 分には必ず電源を切ります。';
	@override String get labelOnlyStartMoviesThatFitBeforeBedtime => '就寝前に適した映画のみを開始してください';
	@override String get labelUsesTheFullRuntimeMoviesWithoutARuntime => 'ランタイムをすべて使用します。ランタイムのないムービーでは、これをオフにする必要があります。';
	@override String get labelSaturdayAndSunday => '土曜日と日曜日';
	@override String get labelUseDailyLimit => '1 日あたりの制限を使用する';
	@override String get labelLearningHours => '学習時間';
	@override String get labelOnlyTitlesMarkedByAParentInKids => 'この時間帯に再生できるのは、キッズ プロフィールで保護者がマークしたタイトルのみです。マークされたタイトルがない場合、再生はブロックされます。';
	@override String get labelLearningStarts => '学習が始まります';
	@override String get labelLearningEnds => '学習が終了する';
	@override String get labelLearning => '学習';
	@override String get labelReviewOnThisDevice => 'このデバイスのレビュー';
	@override String get labelAllowOnePlaybackStart => '1 回の再生開始を許可する';
	@override String get labelApproveThisEpisode => 'このエピソードを承認する';
	@override String get labelAlwaysApproveAgeAndLibraryRulesStillApply => '常に承認します。年齢と図書館の規則は引き続き適用されます。';
	@override String get labelDeny => '拒否する';
	@override String get labelNoLibraryTitlesOnHomeOpenAMovie => 'ホームにライブラリのタイトルがありません。映画または番組を開いて、[キッズ プロフィール] を選択します。';
	@override String get labelAParentRatingCanFillAMissingRating => '親の評価は、不足している評価を埋めることができます。より厳しい年齢と図書館の規則が引き続き適用されます。';
	@override String get labelParentMinimumAge => '親の最低年齢';
	@override String get labelNotSet => '未設定';
	@override String get labelNotAssessed => '評価されていない';
	@override String get labelBlockThisTitle => 'このタイトルをブロックする';
	@override String get labelConflictingTitleIdsCheckYourServerMatch => '競合するタイトル ID · サーバーの一致を確認してください';
	@override String get labelBlocked => 'ブロックされました';
	@override String get labelFamilyGuide => 'ファミリーガイド';
	@override String get labelMovieNightCinemaIntro => 'ムービーナイト映画の紹介';
	@override String get labelShowTheTheatreWhileTheMovieLoads => '映画のロード中にシアターを表示します。';
	@override String get labelWorldsLibraryCheck => '世界の図書館チェック';
	@override String get labelAllAvailableLibrariesLoaded => '利用可能なすべてのライブラリがロードされました。';
	@override String get labelCheckUsUkAndGermanCertificationsThroughTmdb => 'TMDB を通じて米国、英国、ドイツの認定を確認し、Cinemeta の説明でコンテンツの手がかりを探します。子の詳細ではなく、共有タイトル ID をチェックします。レビューはこのデバイスに保存されます。';
	@override String get labelCheckMoviesAndShowsOnHome => 'ホームで映画や番組をチェック';
	@override String get labelCheckThisTitle => 'このタイトルをチェックしてください';
	@override String get labelOnlyVerifiedTitles => '確認済みのタイトルのみ';
	@override String get labelHideUncheckedTitlesAndConflictingRatingsUntilReviewed => 'レビューされるまで、未チェックのタイトルと矛盾する評価を非表示にします。既知の年齢が必要です。';
	@override String get labelContentLimits => 'コンテンツの制限';
	@override String get labelMaximumIntensityAllowed => '許容される最大強度';
	@override String get labelUsesYourAssessmentsAndEnglishMetadataCluesUnlabelled => 'あなたの評価と英語のメタデータの手がかりを使用します。ラベルのないシーンは見逃される可能性があります。';
	@override String get labelNeedsReview => '見直しが必要';
	@override String get labelCheckedTitles => 'チェックしたタイトル';
	@override String get labelPyjamas => 'パジャマ';
	@override String get labelGoodnight => 'おやすみ';
	@override String get labelFinishThisEpisode => 'このエピソードを終了する';
	@override String get labelRemoveFromKidsRadio => 'キッズラジオから削除';
	@override String get labelAddToKidsRadioRatingAndLibraryRules => 'キッズラジオに追加 • 評価とライブラリのルールが適用されます';
	@override String get labelRemoveFromAskAParent => '保護者に尋ねるから削除';
	@override String get labelShowTitleInAskAParent => '「保護者に尋ねる」にタイトルを表示';
	@override String get labelRemoveFromLearningHours => '学習時間から外す';
	@override String get labelAllowDuringLearningHours => '学習時間中は許可する';
	@override String get labelRemoveFromParentPicks => '親選択から削除';
	@override String get labelSendToParentPicks => '親の選択に送信';
	@override String get labelUnhide => '再表示';
	@override String get labelHide => '隠す';
	@override String get labelRemoveApproval => '承認を削除する';
	@override String get labelApprove => '承認する';
	@override String get labelApproveForAllLinkedKids => 'リンクされているすべての子供を承認する';
	@override String get labelParentPicks => '親が選ぶ';
	@override String get labelSpace => '宇宙';
	@override String get labelBecauseYouLove => '好きな作品から…';
	@override String get labelNewAdventures => '新しい冒険';
	@override String get labelCosyStories => '居心地の良い物語';
	@override String get labelMadeForYou => 'あなたのために作られました';
	@override String get labelFastFun => '早くて楽しい';
	@override String get labelHeroes => 'ヒーローたち';
	@override String get labelFairyTales => 'おとぎ話';
	@override String get labelSingAlong => '一緒に歌おう';
	@override String get labelRobots => 'ロボット';
	@override String get labelDragons => 'ドラゴンズ';
	@override String get labelMysteries => 'ミステリー';
	@override String get labelSports => 'スポーツ';
	@override String get labelPirates => '海賊';
	@override String get labelBedtime => '就寝時間';
	@override String get labelTogether => '一緒に';
	@override String get labelCrown => 'クラウン';
	@override String get labelFlower => '花';
	@override String get labelStar => 'スター';
	@override String get labelHeadphones => 'ヘッドフォン';
	@override String get labelNone => 'なし';
	@override String get labelFox => 'キツネ';
	@override String get labelBear => 'クマ';
	@override String get labelOwl => 'フクロウ';
	@override String get labelPanda => 'パンダ';
	@override String get labelCat => '猫';
	@override String get labelDog => '犬';
	@override String get labelScaryScenes => '怖いシーン';
	@override String get labelViolence => '暴力';
	@override String get labelStrongLanguage => '強い言葉遣い';
	@override String get labelMatureThemes => '成人向けのテーマ';
	@override String get labelFlashingLights => 'ライトの点滅';
	@override String get labelIntenseScenes => '激しいシーン';
	@override String get labelSexualContent => '性的なコンテンツ';
	@override String get labelAlcoholAndDrugs => 'アルコールと薬物';
	@override String get labelMild => 'マイルド';
	@override String get labelModerate => '中等度';
	@override String get labelStrong => '強い';
	@override String get labelWatchRequest => '視聴リクエスト';
	@override String get labelIncludingShortEpisodes => '短いエピソードも含めて';
	@override String get labelSpaceUnknown => '未知の空間';
	@override String get labelUnrated => '未評価';
	@override String get labelConnectTmdbInDiscoverForCertifications => '認定のために Discover で TMDB に接続します。';
	@override String get labelMovie => '映画';
	@override String welcomeName({required Object name}) => 'ようこそ、${name}';
	@override String turnName({required Object name}) => '${name}の番';
	@override String passName({required Object name}) => '${name}に渡します';
	@override String chooseDevice({required Object name}) => '${name} に選んでもらいましょう';
	@override String voteDevice({required Object name}) => '${name} に投票する';
	@override String seatCount({required Object count}) => '8席中${count}席が埋まりました';
	@override String voterCount({required Object number, required Object total}) => '投票者 ${number}/${total}';
	@override String movieCount({required Object number, required Object total}) => '${number}/${total}';
	@override String pointTotal({required Object score}) => '${score}ポイント';
	@override String availableTime({required Object count}) => '${count} 分利用可能';
	@override String minutesShort({required Object count}) => '${count}分';
	@override String minutesLeft({required Object count}) => '残り ${count} 分';
	@override String hoursShort({required Object count}) => '${count}時間';
	@override String cinemaName({required Object name}) => 'シネマ: ${name}';
	@override String becauseTitle({required Object name}) => '${name}を見たから';
	@override String addCollection({required Object name}) => '${name}に追加';
	@override String removeCollection({required Object name}) => '${name} から削除';
	@override String travelTitle({required Object count}) => '選択されたダウンロード (${count})';
	@override String travelQueue({required Object count}) => '${count} がキューに登録されました';
	@override String travelMissing({required Object count}) => '${count} はキューに登録されていません。接続、ストレージ、ダウンロードの設定を確認してください。';
	@override String spaceFree({required Object size}) => '${size} 個あり';
	@override String spaceSelected({required Object size}) => '${size} が選択されました';
	@override String checkingTitles({required Object number, required Object total}) => '${number}/${total} をチェック中';
	@override String checkedTitles({required Object count}) => '${count} チェック済み';
	@override String failedTitles({required Object count}) => '${count}は利用不可';
	@override String cannotOpen({required Object name}) => '${name}を開けませんでした。';
	@override String serverRating({required Object name}) => 'サーバー: ${name}';
	@override String parentRating({required Object name}) => '親: ${name}';
	@override String contentClues({required Object name}) => '映画メタの手掛かり: ${name}';
	@override String titlesLoaded({required Object count}) => '${count}タイトル搭載';
	@override String continueShow({required Object season, required Object episode}) => '続行 S${season} E${episode}';
	@override String episodeNumber({required Object episode}) => 'E${episode}';
	@override String seasonEpisode({required Object season, required Object episode}) => 'S${season} E${episode}';
	@override String get labelEmotionalDistress => '精神的苦痛';
	@override String get labelRooftops => '屋上';
	@override String get labelMoonrise => '月の出';
	@override String get labelSunlitCoast => '陽光の海岸';
	@override String get labelAfterglow => '残光';
}

// Path: appIcon.names
class _Translations$appIcon$names$ja extends Translations$appIcon$names$en {
	_Translations$appIcon$names$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get midnight => 'ミッドナイト';
	@override String get ember => 'エンバー';
	@override String get paper => 'ペーパー';
	@override String get oled => 'OLED';
	@override String get line => 'ライン';
	@override String get ocean => 'オーシャン';
	@override String get ultraviolet => '紫外線';
	@override String get matcha => '抹茶';
	@override String get sunset => 'サンセット';
	@override String get gold => 'ゴールド';
	@override String get titanium => 'チタン';
	@override String get glass => 'グラス';
	@override String get crt => 'CRT';
	@override String get vhs => 'VHS';
	@override String get synthwave => 'シンセウェーブ';
	@override String get pixel => 'ピクセル';
	@override String get neon => 'ネオン';
	@override String get sticker => 'ステッカー';
	@override String get ticket => 'チケット';
	@override String get pop => 'ポップ';
	@override String get strata => 'ストラタ';
	@override String get facet => 'ファセット';
	@override String get tilde => 'ティルデ';
}

// Path: common.ratingSource
class _Translations$common$ratingSource$ja extends Translations$common$ratingSource$en {
	_Translations$common$ratingSource$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get critic => '批評家';
	@override String get audience => '観客';
	@override String get imdb => 'IMDb';
	@override String get tmdb => 'TMDB';
	@override String get rottenTomatoes => 'Rotten Tomatoes';
	@override String get simkl => 'Simkl';
	@override String get mal => 'MyAnimeList';
	@override String get anilist => 'AniList';
	@override String get trakt => 'Trakt';
	@override String get rottenTomatoesCritic => 'Rotten Tomatoes 批評家';
	@override String get rottenTomatoesAudience => 'Rotten Tomatoes 観客';
	@override String get metacritic => 'Metacritic';
	@override String get letterboxd => 'Letterboxd';
}

// Path: common.mediaKind
class _Translations$common$mediaKind$ja extends Translations$common$mediaKind$en {
	_Translations$common$mediaKind$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get movie => '映画';
	@override String get show => 'テレビ番組';
	@override String get season => 'シーズン';
	@override String get episode => 'エピソード';
	@override String get artist => 'アーティスト';
	@override String get album => 'アルバム';
	@override String get track => '曲';
	@override String get collection => 'コレクション';
	@override String get playlist => 'プレイリスト';
	@override String get clip => 'クリップ';
	@override String get photo => '写真';
	@override String get folder => 'フォルダ';
}

// Path: supporter.errors
class _Translations$supporter$errors$ja extends Translations$supporter$errors$en {
	_Translations$supporter$errors$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get storeUnavailable => '購入は利用できません。ストアにサインインしていること、このデバイスで購入が許可されていることを確認してください。';
	@override String get productNotFound => 'Supporter購入は現在ストアで利用できません。';
	@override String get productQueryFailed => '価格を読み込めませんでした。接続を確認してもう一度お試しください。';
	@override String get purchaseFailed => '購入が完了しませんでした。もう一度お試しください。';
	@override String get restoreFailed => '購入を復元するためにストアに接続できませんでした。もう一度お試しください。';
	@override String get nothingToRestore => 'このストアアカウントにSupporter購入は見つかりませんでした。';
}

// Path: themeEditor.slots
class _Translations$themeEditor$slots$ja extends Translations$themeEditor$slots$en {
	_Translations$themeEditor$slots$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get bg => '背景';
	@override String get surface => 'サーフェス';
	@override String get outline => '輪郭';
	@override String get text => 'テキスト';
	@override String get textMuted => '補助テキスト';
	@override String get accent => 'アクセント';
}

// Path: themeEditor.contrast
class _Translations$themeEditor$contrast$ja extends Translations$themeEditor$contrast$en {
	_Translations$themeEditor$contrast$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get textOnBg => '背景上のテキスト';
	@override String get textOnSurface => 'サーフェス上のテキスト';
	@override String get textMutedOnBg => '背景上の補助テキスト';
	@override String get textMutedOnSurface => 'サーフェス上の補助テキスト';
	@override String get accentOnBg => '背景上のアクセント';
	@override String get accentOnSurface => 'サーフェス上のアクセント';
	@override String get labelOnAccent => 'アクセント上のボタンラベル';
}

// Path: hotkeys.actions
class _Translations$hotkeys$actions$ja extends Translations$hotkeys$actions$en {
	_Translations$hotkeys$actions$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get playPause => '再生/一時停止';
	@override String get volumeUp => '音量を上げる';
	@override String get volumeDown => '音量を下げる';
	@override String seekForward({required Object seconds}) => '早送り（${seconds}秒）';
	@override String seekBackward({required Object seconds}) => '巻き戻し（${seconds}秒）';
	@override String get fullscreenToggle => 'フルスクリーン切替';
	@override String get muteToggle => 'ミュート切替';
	@override String get subtitleToggle => '字幕切替';
	@override String get audioTrackNext => '次の音声トラック';
	@override String get subtitleTrackNext => '次の字幕トラック';
	@override String get chapterNext => '次のチャプター';
	@override String get chapterPrevious => '前のチャプター';
	@override String get episodeNext => '次のエピソード';
	@override String get episodePrevious => '前のエピソード';
	@override String get speedIncrease => '速度を上げる';
	@override String get speedDecrease => '速度を下げる';
	@override String get speedReset => '速度をリセット';
	@override String get zoomIn => 'ズームイン';
	@override String get zoomOut => 'ズームアウト';
	@override String get zoomReset => 'ズームをリセット';
	@override String get subSeekNext => '次の字幕にシーク';
	@override String get subSeekPrev => '前の字幕にシーク';
	@override String get shaderToggle => 'シェーダー切替';
	@override String get skipMarker => 'イントロ/クレジットをスキップ';
	@override String get screenshot => 'スクリーンショットを撮る';
}

// Path: videoControls.pipErrors
class _Translations$videoControls$pipErrors$ja extends Translations$videoControls$pipErrors$en {
	_Translations$videoControls$pipErrors$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get androidVersion => 'Android 8.0以降が必要です';
	@override String get iosVersion => 'iOS 15.0以降が必要です';
	@override String get permissionDisabled => 'ピクチャーインピクチャーが無効です。システム設定で有効にしてください。';
	@override String get notSupported => 'デバイスはピクチャーインピクチャーモードをサポートしていません';
	@override String get voSwitchFailed => 'ピクチャーインピクチャーの映像出力切替に失敗しました';
	@override String get failed => 'ピクチャーインピクチャーの開始に失敗しました';
	@override String get prepareFailed => 'ピクチャーインピクチャーを準備できませんでした';
	@override String unknown({required Object error}) => 'エラーが発生しました: ${error}';
}

// Path: accountPreferences.groups
class _Translations$accountPreferences$groups$ja extends Translations$accountPreferences$groups$en {
	_Translations$accountPreferences$groups$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get audioAndSubtitles => '音声と字幕';
	@override String get libraryDisplay => 'ライブラリ';
	@override String get personalMedia => '個人メディア';
}

// Path: accountPreferences.subtitleModes
class _Translations$accountPreferences$subtitleModes$ja extends Translations$accountPreferences$subtitleModes$en {
	_Translations$accountPreferences$subtitleModes$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get none => '手動選択';
	@override String get noneDescription => '自動では字幕をオンにしません。';
	@override String get defaultMode => 'トラックのフラグに従う';
	@override String get defaultModeDescription => '各字幕トラックに保存されたデフォルトと強制のフラグを使用します。';
	@override String get always => '常に有効';
	@override String get alwaysDescription => '優先言語の字幕トラックがあれば、常にオンにします。';
	@override String get onlyForced => '強制字幕のみ';
	@override String get onlyForcedDescription => '強制とマークされたトラックのみ読み込みます。';
	@override String get smart => '外国語音声時に表示';
	@override String get smartDescription => '音声が別の言語の場合にのみ字幕をオンにします。';
}

// Path: accountPreferences.subtitleAccessibilityOptions
class _Translations$accountPreferences$subtitleAccessibilityOptions$ja extends Translations$accountPreferences$subtitleAccessibilityOptions$en {
	_Translations$accountPreferences$subtitleAccessibilityOptions$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get preferNonSdh => '非SDH字幕を優先';
	@override String get preferSdh => 'SDH字幕を優先';
	@override String get onlySdh => 'SDH字幕のみ';
	@override String get onlyNonSdh => '非SDH字幕のみ';
}

// Path: accountPreferences.forcedSubtitleOptions
class _Translations$accountPreferences$forcedSubtitleOptions$ja extends Translations$accountPreferences$forcedSubtitleOptions$en {
	_Translations$accountPreferences$forcedSubtitleOptions$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get preferNonForced => '非強制字幕を優先';
	@override String get preferForced => '強制字幕を優先';
	@override String get onlyForced => '強制字幕のみ';
	@override String get onlyNonForced => '非強制字幕のみ';
}

// Path: accountPreferences.watchedIndicatorOptions
class _Translations$accountPreferences$watchedIndicatorOptions$ja extends Translations$accountPreferences$watchedIndicatorOptions$en {
	_Translations$accountPreferences$watchedIndicatorOptions$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get none => 'しない';
	@override String get moviesAndShows => '映画とテレビ番組';
	@override String get movies => '映画のみ';
	@override String get shows => 'テレビ番組のみ';
}

// Path: accountPreferences.mediaReviewsOptions
class _Translations$accountPreferences$mediaReviewsOptions$ja extends Translations$accountPreferences$mediaReviewsOptions$en {
	_Translations$accountPreferences$mediaReviewsOptions$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get usersAndCritics => 'ユーザーと批評家';
	@override String get usersOnly => 'ユーザーのみ';
	@override String get criticsOnly => '批評家のみ';
	@override String get nobody => '非表示';
}

// Path: discover.person
class _Translations$discover$person$ja extends Translations$discover$person$en {
	_Translations$discover$person$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get born => '生年月日';
	@override String get died => '没年月日';
	@override String get birthplace => '出身地';
	@override String dateWithAge({required Object date, required Object age}) => '${date}（${age}歳）';
	@override String dateWithAgeAtDeath({required Object date, required Object age}) => '${date}（享年${age}歳）';
}

// Path: libraries.tabs
class _Translations$libraries$tabs$ja extends Translations$libraries$tabs$en {
	_Translations$libraries$tabs$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get recommended => 'おすすめ';
	@override String get browse => 'ブラウズ';
	@override String get collections => 'コレクション';
	@override String get playlists => 'プレイリスト';
}

// Path: libraries.groupings
class _Translations$libraries$groupings$ja extends Translations$libraries$groupings$en {
	_Translations$libraries$groupings$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'グループ';
	@override String get all => 'すべて';
	@override String get movies => '映画';
	@override String get shows => 'テレビ番組';
	@override String get seasons => 'シーズン';
	@override String get episodes => 'エピソード';
	@override String get artists => 'アーティスト';
	@override String get albums => 'アルバム';
	@override String get tracks => '曲';
	@override String get folders => 'フォルダ';
}

// Path: libraries.filterCategories
class _Translations$libraries$filterCategories$ja extends Translations$libraries$filterCategories$en {
	_Translations$libraries$filterCategories$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get genre => 'ジャンル';
	@override String get year => '年';
	@override String get contentRating => '視聴年齢区分';
	@override String get tag => 'タグ';
	@override String get unwatched => '未視聴';
	@override String get unplayed => '未再生';
	@override String get favorites => 'お気に入り';
	@override String get filePath => 'ファイルパス';
}

// Path: libraries.sortLabels
class _Translations$libraries$sortLabels$ja extends Translations$libraries$sortLabels$en {
	_Translations$libraries$sortLabels$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'タイトル';
	@override String get dateAdded => '追加日';
	@override String get releaseDate => 'リリース日';
	@override String get rating => '評価';
	@override String get communityRating => 'コミュニティ評価';
	@override String get criticRating => '批評家評価';
	@override String get userRating => 'ユーザー評価';
	@override String get datePlayed => '再生日';
	@override String get playCount => '再生回数';
	@override String get productionYear => '製作年';
	@override String get runtime => '再生時間';
	@override String get officialRating => '公式レーティング';
	@override String get premiereDate => '初公開日';
	@override String get startDate => '開始日';
	@override String get airTime => '放送時刻';
	@override String get studio => 'スタジオ';
	@override String get random => 'ランダム';
	@override String get dateShared => '共有日';
	@override String get latestEpisodeAirDate => '最新エピソード放送日';
	@override String get lastEpisodeDateAdded => '最新エピソード追加日';
	@override String get dateDownloaded => 'ダウンロード日';
	@override String get size => 'サイズ';
	@override String get library => 'ライブラリ';
}

// Path: libraries.advancedFilters
class _Translations$libraries$advancedFilters$ja extends Translations$libraries$advancedFilters$en {
	_Translations$libraries$advancedFilters$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get include => '含む';
	@override String get exclude => '除外';
	@override String get any => '任意';
	@override String get yes => 'はい';
	@override String get no => 'いいえ';
	@override String not({required Object value}) => '${value}以外';
	@override String valueCount({required Object count}) => '${count}件選択';
	@override String valueCountExcluded({required Object count}) => '${count}件除外';
	@override String get searchValues => '値を検索';
	@override String get noValues => '値なし';
	@override String get matchContains => '含む';
	@override String get matchNotContains => '含まない';
	@override String get matchIs => '一致';
	@override String get matchIsNot => '不一致';
	@override String get matchBeginsWith => 'で始まる';
	@override String get matchEndsWith => 'で終わる';
	@override String get textHint => '入力してフィルター';
	@override String get from => 'から';
	@override String get to => 'まで';
	@override String range({required Object from, required Object to}) => '${from}〜${to}';
	@override String atLeast({required Object value}) => '${value}以上';
	@override String atMost({required Object value}) => '${value}以下';
	@override String dateLastDays({required Object count}) => '過去${count}日間';
	@override String get dateLastYear => '過去1年間';
	@override String dateOlderThanDays({required Object count}) => '${count}日より前';
	@override String get dateOlderThanYear => '1年以上前';
}

// Path: explore.rows
class _Translations$explore$rows$ja extends Translations$explore$rows$en {
	_Translations$explore$rows$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get watchlist => 'ウォッチリスト';
	@override String get recommendedMovies => 'おすすめの映画';
	@override String get recommendedShows => 'おすすめのテレビ番組';
	@override String get trendingMovies => 'トレンドの映画';
	@override String get trendingShows => 'トレンドのテレビ番組';
	@override String get popularMovies => '人気の映画';
	@override String get popularShows => '人気のテレビ番組';
	@override String get trendingAnime => 'トレンドのアニメ';
	@override String get suggestedAnime => 'おすすめのアニメ';
	@override String get airingAnime => '放送中の注目アニメ';
	@override String get popularAnime => '人気のアニメ';
	@override String get trending => 'トレンド';
	@override String get comingSoon => '近日公開';
	@override String get upcomingMovies => '近日公開の映画';
	@override String get upcomingShows => '放送予定の番組';
}

// Path: explore.status
class _Translations$explore$status$ja extends Translations$explore$status$en {
	_Translations$explore$status$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get airing => '放送中';
	@override String get ended => '放送終了';
	@override String get canceled => '打ち切り';
	@override String get upcoming => '放送予定';
}

// Path: explore.badge
class _Translations$explore$badge$ja extends Translations$explore$badge$en {
	_Translations$explore$badge$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String rankPopular({required Object n}) => '人気 #${n}';
	@override String rankAiring({required Object n}) => '放送中 #${n}';
	@override String rankRated({required Object n}) => '評価 #${n}';
	@override String rankTrending({required Object n}) => '急上昇 #${n}';
	@override String rankSeasonal({required Object n, required Object season}) => '#${n}（${season}）';
	@override String watchingNow({required Object n}) => '${n}人視聴中';
	@override String get available => '視聴可能';
	@override String get partiallyAvailable => '一部視聴可能';
	@override String get availableIn4k => '4K対応';
	@override String get requested => 'リクエスト済み';
	@override String get pendingApproval => '承認待ち';
	@override String get processing => '処理中';
	@override String get declined => '却下';
	@override String get requestFailed => 'リクエスト失敗';
	@override String get requested4k => '4Kリクエスト済み';
	@override String seasonsAvailable({required Object available, required Object total}) => 'シーズン ${available}/${total}';
	@override String nextEpisodeIn({required Object episode, required Object duration}) => 'エピソード${episode} あと${duration}';
	@override String nextAiringIn({required Object duration}) => '次回 あと${duration}';
	@override String episodesShort({required Object n}) => '${n}話';
	@override String minutesPerEpisode({required Object n}) => '${n}分/話';
	@override String get adult => '18+';
}

// Path: explore.stats
class _Translations$explore$stats$ja extends Translations$explore$stats$en {
	_Translations$explore$stats$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String listed({required Object n}) => '登録者 ${n}人';
	@override String viewersDay({required Object n}) => '本日${n}人が視聴';
	@override String viewersWeek({required Object n}) => '今週${n}人が視聴';
	@override String viewersMonth({required Object n}) => '今月${n}人が視聴';
	@override String viewersYear({required Object n}) => '今年${n}人が視聴';
	@override String viewersAllTime({required Object n}) => '累計視聴者${n}人';
	@override String planning({required Object n}) => '${n}人が視聴予定';
	@override String favorited({required Object n}) => 'お気に入り ${n}件';
	@override String dropRate({required Object percent}) => '${percent}が視聴中止';
	@override String comments({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n,
		one: '${n}件のコメント',
		other: 'コメント ${n}件',
	);
	@override String votes({required Object n}) => '投票 ${n}件';
	@override String watching({required Object n}) => '${n}人が視聴中';
	@override String completed({required Object n}) => '${n}人が視聴済み';
	@override String onHold({required Object n}) => '${n}人が保留中';
	@override String dropped({required Object n}) => '${n}人が視聴中止';
}

// Path: explore.season
class _Translations$explore$season$ja extends Translations$explore$season$en {
	_Translations$explore$season$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get winter => '冬';
	@override String get spring => '春';
	@override String get summer => '夏';
	@override String get fall => '秋';
	@override String withYear({required Object season, required Object year}) => '${season} ${year}';
}

// Path: explore.format
class _Translations$explore$format$ja extends Translations$explore$format$en {
	_Translations$explore$format$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get tv => 'TV';
	@override String get tvShort => 'TV短編';
	@override String get movie => '映画';
	@override String get special => 'スペシャル';
	@override String get ova => 'OVA';
	@override String get ona => 'ONA';
	@override String get music => '音楽';
	@override String get other => 'その他';
}

// Path: explore.sourceMaterial
class _Translations$explore$sourceMaterial$ja extends Translations$explore$sourceMaterial$en {
	_Translations$explore$sourceMaterial$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get original => 'オリジナル';
	@override String get manga => '漫画';
	@override String get lightNovel => 'ライトノベル';
	@override String get novel => '小説';
	@override String get visualNovel => 'ビジュアルノベル';
	@override String get game => 'ゲーム';
	@override String get webComic => 'Web漫画';
	@override String get musicRelease => '音楽';
	@override String get otherMedia => 'その他';
}

// Path: explore.creditRole
class _Translations$explore$creditRole$ja extends Translations$explore$creditRole$en {
	_Translations$explore$creditRole$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get actor => '俳優';
	@override String get director => '監督';
	@override String get writer => '脚本';
	@override String get producer => 'プロデューサー';
	@override String get creator => '原作者';
	@override String get composer => '作曲家';
}

// Path: explore.relation
class _Translations$explore$relation$ja extends Translations$explore$relation$en {
	_Translations$explore$relation$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get prequel => '前日譚';
	@override String get sequel => '続編';
	@override String get sideStory => 'サイドストーリー';
	@override String get spinOff => 'スピンオフ';
	@override String get alternativeVersion => '別バージョン';
	@override String get summary => '総集編';
	@override String get parentStory => '親作品';
	@override String get adaptation => '原作';
	@override String get other => '関連作品';
}

// Path: explore.detail
class _Translations$explore$detail$ja extends Translations$explore$detail$en {
	_Translations$explore$detail$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get originalTitle => '原題';
	@override String get alsoKnownAs => '別名';
	@override String get studios => '制作会社';
	@override String get country => '国';
	@override String get language => '言語';
	@override String get released => '公開日';
	@override String get physicalRelease => 'ディスク発売';
	@override String get ended => '放送終了';
	@override String addedOn({required Object date}) => '${date}に追加';
	@override String get yourRating => 'あなたの評価';
	@override String get budget => '制作費';
	@override String get revenue => '興行収入';
	@override String get contentAdvisory => '年齢区分';
	@override String get tags => 'タグ';
	@override String get revealSpoilerTags => 'ネタバレタグを表示';
	@override String get links => 'リンク';
	@override String get watchOn => '視聴先';
	@override String get watchTrailer => '予告編を見る';
	@override String openOn({required Object site}) => '${site}で開く';
	@override String get crew => 'スタッフ';
	@override String get ratings => '評価';
	@override String get schedule => '放送予定';
	@override String recommendedByUsers({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n,
		one: '${n}人がおすすめ',
		other: '${n}人のユーザーがおすすめ',
	);
	@override String recommendedBy({required Object who}) => '${who}がおすすめ';
	@override String favoritedBy({required Object who}) => '${who}がお気に入り登録';
	@override String unairedEpisodes({required Object n}) => '未放送 ${n}話';
	@override String recommendedByPercent({required Object percent}) => '視聴者の${percent}がおすすめ';
	@override String get relatedTitles => '関連作品';
	@override String get background => '背景';
}

// Path: liveTv.recordSettings
class _Translations$liveTv$recordSettings$ja extends Translations$liveTv$recordSettings$en {
	_Translations$liveTv$recordSettings$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get startEarly => '早めに開始（秒）';
	@override String get endLate => '遅めに終了（秒）';
	@override String get newOnly => '新しいエピソードのみ';
	@override String get anyChannel => 'すべてのチャンネルで録画';
	@override String get anyTime => 'すべての時間帯で録画';
	@override String get skipInLibrary => 'ライブラリにあるエピソードをスキップ';
	@override String get keepUpTo => '保持するエピソード数';
	@override String get keepUpToHint => '0 ですべてのエピソードを保持';
}

// Path: music.discography
class _Translations$music$discography$ja extends Translations$music$discography$en {
	_Translations$music$discography$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get singlesAndEps => 'シングル・EP';
	@override String get live => 'ライブ';
	@override String get compilations => 'コンピレーション';
}

// Path: watchTogether.notices
class _Translations$watchTogether$notices$ja extends Translations$watchTogether$notices$en {
	_Translations$watchTogether$notices$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String pressedPlay({required Object name}) => '${name}が再生を押しました';
	@override String get playbackStarted => '再生が開始されました';
	@override String paused({required Object name}) => '${name}が一時停止しました';
	@override String get playbackPaused => '再生が一時停止されました';
	@override String jumpedTo({required Object name, required Object position}) => '${name}が${position}にジャンプしました';
	@override String roomJumpedTo({required Object position}) => '${position}にジャンプしました';
	@override String changedSpeed({required Object name, required Object speed}) => '${name}が速度を${speed}に設定しました';
	@override String speedChanged({required Object speed}) => '速度を${speed}に設定しました';
	@override String startedMedia({required Object name, required Object title}) => '${name}が${title}を開始しました';
	@override String mediaStarted({required Object title}) => '${title}を再生中';
	@override String stoppedMedia({required Object name}) => '${name}が動画を停止しました';
	@override String get mediaStopped => '動画が停止しました';
	@override String waitingFor({required Object name}) => '${name}を待っています…';
	@override String get waitingForSomeone => '全員の追い上げを待っています…';
	@override String get finished => '終了しました';
	@override String hostChangedTo({required Object name}) => '${name}がホストになりました';
	@override String get youAreNowHost => 'あなたがホストになりました';
	@override String joined({required Object name}) => '${name}が参加しました';
	@override String left({required Object name}) => '${name}が退出しました';
	@override String get controlRefused => 'ホストだけが再生を操作できます';
	@override String get searchFailed => '一部のサーバーでルームの動画を検索できませんでした';
	@override String get playBlocked => '再生を押して開始してください';
	@override String get shareFailed => 'この動画をルームと共有できませんでした';
	@override String get notShared => 'ダウンロードした動画はルームと共有されません';
	@override String get openFailed => 'ルームの動画を開けませんでした';
}

// Path: watchTogether.ended
class _Translations$watchTogether$ended$ja extends Translations$watchTogether$ended$en {
	_Translations$watchTogether$ended$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get ended => 'ホストがルームを終了しました';
	@override String get kicked => 'あなたはルームから削除されました';
	@override String get expired => 'ルームの有効期限が切れました';
	@override String get replaced => '別のデバイスでこのルームに参加しました';
	@override String get lost => 'ルームとの接続が失われました';
}

// Path: watchTogether.errors
class _Translations$watchTogether$errors$ja extends Translations$watchTogether$errors$en {
	_Translations$watchTogether$errors$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get invalidCode => 'ルームコードではありません。コードは0、1、I、L、Oを除く6文字の英数字です。';
	@override String get roomNotFound => 'そのコードのルームはありません。終了した可能性があります。';
	@override String get roomFull => 'そのルームは満員です。';
	@override String get roomLocked => 'ホストがそのルームをロックしています。';
	@override String get relayFull => 'Watch Togetherは現在混み合っています。後でもう一度お試しください。';
	@override String get unreachable => 'Watch Togetherリレーに接続できませんでした。接続を確認してください。';
	@override String get rateLimited => '試行回数が多すぎます。少し待ってからもう一度お試しください。';
	@override String get clientBlocked => 'このバージョンのLurokaはリレーを使用できません。アプリを更新してください。';
	@override String get forbidden => 'ホストだけがそれを実行できます。';
	@override String get notInRoom => 'ルームに参加していません。';
	@override String get alreadyInRoom => 'すでにルームに参加しています。';
	@override String get resumeFailed => 'ルームに再参加できませんでした。';
	@override String get unsupported => 'リレーはこれに対応していません。';
	@override String get generic => '問題が発生しました。もう一度お試しください。';
}

// Path: downloads.backgroundWarning
class _Translations$downloads$backgroundWarning$ja extends Translations$downloads$backgroundWarning$en {
	_Translations$downloads$backgroundWarning$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get bannerBlocked => 'アプリの画面を離れると、ダウンロードが停止します';
	@override String get bannerDegraded => 'バックグラウンドダウンロードが制限される場合があります';
	@override String get bannerAction => '詳細';
	@override String get sheetTitle => 'バックグラウンドダウンロードはブロックされています';
	@override String get sheetTitleDegraded => 'バックグラウンドダウンロードが制限される場合があります';
	@override String get sheetIntro => 'Androidにより、Lurokaはバックグラウンドで安定してダウンロードできません。';
	@override String get sheetIntroDegraded => '端末により、Lurokaがバックグラウンドでダウンロードできるタイミングが制限されています。';
	@override String get reasonBackgroundRestricted => 'Lurokaのバックグラウンド使用が制限されています。バッテリー使用量またはバックグラウンド使用を「制限なし」に設定してください。';
	@override String get reasonStandbyRestricted => 'Androidにより、Lurokaが制限付きのスタンバイ状態に設定されています。バッテリー使用量を「制限なし」に設定してください。';
	@override String get reasonDownloadChannelBlocked => 'ダウンロード通知がオフのため、進行状況や操作ボタンを利用できない場合があります。';
	@override String get reasonNotificationsDisabled => '通知がオフです。Android 13以降では、長時間のバックグラウンドダウンロードに通知が必要です。';
	@override String get reasonDataSaver => 'データセーバーがオンのため、モバイルデータ通信ではバックグラウンドダウンロードがブロックされます。Wi-Fiでは引き続きダウンロードできるはずです。';
	@override String get reasonOemUnknown => 'Lurokaがバックグラウンドで動作中に、ダウンロードが繰り返し停止しました。Lurokaのバッテリー使用量またはバックグラウンド使用の設定を確認してください。';
	@override String get openSettings => '設定を開く';
	@override String get stillNotWorking => '端末別のヘルプ';
	@override String get stillNotWorkingDescription => 'お使いの端末向けの手順を確認してください。問題が続く場合は、設定 › ログを表示 からログを送信してください。';
	@override String get dialogTitle => 'ダウンロードが完了しない可能性があります';
	@override String get dialogDownloadAnyway => 'このままダウンロード';
	@override String get dialogFixFirst => '先に設定を修正';
	@override String get statusTile => 'バックグラウンドダウンロード';
	@override String get statusOk => 'バックグラウンドで実行可能';
	@override String get statusBlocked => 'システム設定によりブロック';
	@override String get statusDegraded => 'システム設定により制限';
	@override String get statusUnknown => '未確認';
	@override String get settingsUnavailable => 'この端末ではシステム設定を開けませんでした';
	@override String get linkUnavailable => 'この端末ではdontkillmyapp.comを開けませんでした';
}

// Path: downloads.groupings
class _Translations$downloads$groupings$ja extends Translations$downloads$groupings$en {
	_Translations$downloads$groupings$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get library => 'ライブラリ';
	@override String get collections => 'コレクション';
}

// Path: companionRemote.session
class _Translations$companionRemote$session$ja extends Translations$companionRemote$session$en {
	_Translations$companionRemote$session$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get startingServer => 'リモートサーバーを起動中…';
	@override String get hostAddress => 'ホストアドレス';
	@override String get connected => '接続済み';
	@override String get serverRunning => 'リモートサーバー稼働中';
	@override String get serverStopped => 'リモートサーバー停止';
	@override String get serverRunningDescription => 'ネットワーク上のモバイルデバイスがこのアプリに接続できます';
	@override String get serverStoppedDescription => 'モバイルデバイスの接続を許可するにはサーバーを起動してください';
	@override String get usePhoneToControl => 'モバイルデバイスでこのアプリを操作できます';
	@override String get startServer => 'サーバーを起動';
	@override String get stopServer => 'サーバーを停止';
	@override String get minimize => '最小化';
	@override String get manualAddressHint => '手動接続アドレス:';
}

// Path: companionRemote.pairing
class _Translations$companionRemote$pairing$ja extends Translations$companionRemote$pairing$en {
	_Translations$companionRemote$pairing$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get discoveryDescription => '同じPlexアカウントを使用しているLurokaデバイスがここに表示されます';
	@override String get hostAddressHint => '192.168.1.100:48632';
	@override String get connecting => '接続中…';
	@override String get searchingForDevices => 'デバイスを検索中…';
	@override String get noDevicesFound => 'ネットワーク上にデバイスが見つかりません';
	@override String get noDevicesHint => 'デスクトップでLurokaを開き、同じWi-Fiネットワークに接続してください';
	@override String get availableDevices => '利用可能なデバイス';
	@override String get manualConnection => '手動接続';
	@override String get cryptoInitFailed => '安全な接続を開始できませんでした。先にPlexにサインインしてください。';
	@override String get validationHostRequired => 'ホストアドレスを入力してください';
	@override String get validationHostFormat => '形式はIP:ポートである必要があります（例: 192.168.1.100:48632）';
	@override String get connectionTimedOut => '接続がタイムアウトしました。両方のデバイスで同じネットワークを使用してください。';
	@override String get sessionNotFound => 'デバイスが見つかりません。ホストでLurokaが実行中か確認してください。';
	@override String get authFailed => '認証に失敗しました。両方のデバイスで同じPlexアカウントが必要です。';
	@override String failedToConnect({required Object error}) => '接続に失敗しました: ${error}';
}

// Path: companionRemote.remote
class _Translations$companionRemote$remote$ja extends Translations$companionRemote$remote$en {
	_Translations$companionRemote$remote$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get disconnectConfirm => 'リモートセッションを切断しますか？';
	@override String get reconnecting => '再接続中…';
	@override String attemptOf({required Object current}) => '試行 ${current}/5';
	@override String get retryNow => '今すぐ再試行';
	@override String get tabRemote => 'リモコン';
	@override String get tabPlay => '再生';
	@override String get tabMore => 'その他';
	@override String get menu => 'メニュー';
	@override String get tabNavigation => 'タブナビゲーション';
	@override String get tabDiscover => '探す';
	@override String get tabLibraries => 'ライブラリ';
	@override String get tabSearch => '検索';
	@override String get tabDownloads => 'ダウンロード';
	@override String get tabSettings => '設定';
	@override String get previous => '前へ';
	@override String get playPause => '再生/一時停止';
	@override String get next => '次へ';
	@override String get seekBack => '巻き戻し';
	@override String get stop => '停止';
	@override String get seekForward => '早送り';
	@override String get volume => '音量';
	@override String get volumeDown => '下げる';
	@override String get volumeUp => '上げる';
	@override String get fullscreen => 'フルスクリーン';
	@override String get subtitles => '字幕';
	@override String get audio => '音声';
	@override String get searchHint => 'デスクトップで検索…';
}

// Path: companionRemote.errors
class _Translations$companionRemote$errors$ja extends Translations$companionRemote$errors$en {
	_Translations$companionRemote$errors$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get noNetworkInterface => 'ネットワークインターフェースが見つかりません';
	@override String get authenticationFailed => '認証に失敗しました';
	@override String serverStartFailed({required Object error}) => 'リモートサーバーを起動できませんでした: ${error}';
	@override String commandFailed({required Object error}) => 'リモートコマンドを送信できませんでした: ${error}';
	@override String get joinTimedOut => 'セッション参加がタイムアウトしました';
	@override String get failedToConnectAnyAddress => 'どのアドレスにも接続できませんでした';
	@override String connectionLostAfterAttempts({required Object attempts}) => '${attempts}回試行後に接続が切断されました';
	@override String get connectionLost => '接続が切断されました';
}

// Path: services.names
class _Translations$services$names$ja extends Translations$services$names$en {
	_Translations$services$names$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get mal => 'MyAnimeList';
	@override String get anilist => 'AniList';
	@override String get simkl => 'Simkl';
	@override String get seerr => 'Seerr';
	@override String get mdblist => 'MDBList';
}

// Path: services.simklReconnect
class _Translations$services$simklReconnect$ja extends Translations$services$simklReconnect$en {
	_Translations$services$simklReconnect$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Simklを再接続';
	@override String get subtitle => 'Simklはこの接続が使用しているサインイン方法を廃止しています。再接続するとsimkl.comが開きLurokaを承認します — Lurokaがパスワードを見ることはありません。視聴履歴はSimkl上に残ります。';
}

// Path: services.deviceCode
class _Translations$services$deviceCode$ja extends Translations$services$deviceCode$en {
	_Translations$services$deviceCode$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String title({required Object service}) => '${service} で Luroka を有効化';
	@override String get instructions => 'QRコードをスキャンするか、以下のアドレスにアクセスしてこのコードを入力してください:';
	@override String openToActivate({required Object service}) => '${service} を開いて有効化';
	@override String get copyCode => 'アクティベーションコードをコピー';
	@override String get waitingForAuthorization => '認証を待っています…';
	@override String get codeCopied => 'コードをコピーしました';
}

// Path: services.oauthProxy
class _Translations$services$oauthProxy$ja extends Translations$services$oauthProxy$en {
	_Translations$services$oauthProxy$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String title({required Object service}) => '${service} にサインイン';
	@override String get body => 'このQRコードをスキャンするか、任意のデバイスでURLを開いてください。';
	@override String openToSignIn({required Object service}) => '${service} を開いてサインイン';
}

// Path: services.pendingAuth
class _Translations$services$pendingAuth$ja extends Translations$services$pendingAuth$en {
	_Translations$services$pendingAuth$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get copyUrl => 'サインインURLをコピー';
	@override String get urlCopied => 'URLをコピーしました';
}

// Path: services.libraryFilter
class _Translations$services$libraryFilter$ja extends Translations$services$libraryFilter$en {
	_Translations$services$libraryFilter$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ライブラリフィルター';
	@override String get subtitleAllSyncing => 'すべてのライブラリを同期中';
	@override String get subtitleNoneSyncing => '同期なし';
	@override String subtitleBlocked({required Object count}) => '${count} 件をブロック';
	@override String subtitleAllowed({required Object count}) => '${count} 件を許可';
	@override String get mode => 'フィルターモード';
	@override String get modeBlacklist => 'ブロックリスト';
	@override String get modeWhitelist => '許可リスト';
	@override String get modeHintBlacklist => '下でチェックしたライブラリ以外をすべて同期します。';
	@override String get modeHintWhitelist => '下でチェックしたライブラリのみ同期します。';
	@override String get libraries => 'ライブラリ';
	@override String get noLibraries => '利用できるライブラリがありません';
}

/// The flat map containing all translations for locale <ja>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsJa {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'tonight.title' => '今夜は何を観る？',
			'tonight.shortcut' => 'ライブラリから未視聴の映画を最大3本選びます。',
			'tonight.length' => '使える時間',
			'tonight.anyLength' => '時間指定なし',
			'tonight.minutes' => ({required Object value}) => '${value}分',
			'tonight.upTo' => ({required Object value}) => '${value}まで',
			'tonight.genres' => 'ジャンル',
			'tonight.anyGenre' => 'すべてのジャンル',
			'tonight.matchAnyGenre' => '選んだジャンルのどれかに当てはまる映画を表示します。',
			'tonight.noGenres' => '選択したライブラリにジャンル情報がありません。',
			'tonight.genreFailed' => 'ジャンルを読み込めませんでした。メニューを閉じてもう一度お試しください。',
			'tonight.animation' => 'アニメーション',
			'tonight.includeAnimation' => 'アニメを含む',
			'tonight.noAnimation' => 'アニメを除く',
			'tonight.animationOnly' => 'アニメのみ',
			'tonight.shortlist' => '今夜の候補',
			'tonight.more' => 'さらに3本表示',
			'tonight.newSample' => 'さらに探す',
			'tonight.noMore' => 'これ以上候補はありません',
			'tonight.noMatches' => '条件に合う未視聴の映画がありません。ジャンルを変えるか、時間を長くしてください。',
			'tonight.noSampleMatches' => '今回の候補に条件に合う映画はありません。条件を変えるか、さらに探してください。',
			'tonight.unavailable' => 'このプロフィールでは候補を表示できなくなりました。',
			'tonight.timeToSpare' => ({required Object duration}) => '${duration}余ります',
			'tonight.details' => '詳細',
			'tonight.swap' => 'この映画を入れ替える',
			'mobileLibrary.pickerSubtitle' => '探索するコレクションを選択',
			'mobileLibrary.searchLibraries' => 'ライブラリを検索',
			'mobileLibrary.noLibraries' => '一致するライブラリはありません',
			'mobileLibrary.ascending' => '昇順',
			'mobileLibrary.descending' => '降順',
			'mobileLibrary.sort' => '並べ替え',
			'mobileLibrary.unwatchedCount' => ({required Object count}) => '${count}エピソード未視聴',
			'mobileLibrary.latestEpisode' => '最新エピソード',
			'profileStartup.autoLogin' => '最後に使用したプロファイルを開く',
			'profileStartup.autoLoginHint' => 'PIN が必要ない場合は、最後のプロファイルを自動的に開きます。',
			'profileStartup.allowKidsExit' => '保護者PINなしでキッズプロフィールを終了できるようにする',
			'profileStartup.allowKidsExitHint' => '保護者PINなしで子どもが別のプロフィールに切り替えられます。プロフィールPINは引き続き有効です。',
			'profileStartup.chooseKidsConnection' => '別のアカウントまたはサーバーを選択してください',
			'profileStartup.chooseKidsConnectionHint' => '保存後、別のアカウントに接続するか、別のプロファイルから接続を選択します。',
			'subtitleUpload.fromPhone' => 'スマートフォンからSRTを送信（QR）',
			'subtitleUpload.deviceHint' => 'Embyの字幕はこの端末にのみ保存されます。',
			'subtitleUpload.deviceSaved' => 'この端末に字幕を保存しました。動画を開き直し、「字幕」で選択してください。',
			'subtitleUpload.phoneFile' => 'SRTファイル（最大5 MB）を選んでください。',
			'subtitleUpload.phoneReceived' => 'テレビで受信しました。結果はテレビで確認してください。',
			'subtitleUpload.phoneFailed' => '送信できませんでした。ファイル、Wi-Fi接続、テレビのQRコードを確認してください。',
			'subtitleUpload.chooseFile' => '字幕ファイルをアップロードする',
			'subtitleUpload.language' => ({required Object name}) => 'Language: ${name}',
			'subtitleUpload.localFile' => 'Choose file',
			'subtitleUpload.qrInstructions' => 'Scan with your phone’s camera. Keep both devices on the same local network and choose an .srt file up to 5 MB.',
			'subtitleUpload.qrExpired' => 'This QR code has expired. Get a new code to try again.',
			'subtitleUpload.qrNetworkError' => 'Couldn’t open a transfer on this network. Check your TV’s connection and try again.',
			'subtitleUpload.newQrCode' => 'Get a new code',
			'subtitleUpload.applied' => 'Subtitle uploaded and selected.',
			'subtitleUpload.notApplied' => 'Subtitle uploaded, but couldn’t activate it yet. Check Subtitles after the server refreshes.',
			'subtitleUpload.hint' => 'このデバイスから：SRT、ASS、SSA、VTT（最大5 MB）。',
			'subtitleUpload.success' => '字幕がサーバーにアップロードされました。サーバーがアイテムを更新すると表示されます。',
			'subtitleUpload.failed' => '字幕をアップロードできませんでした。ファイルとサーバーの権限を確認してください。',
			'personSpotlight.inYourLibraries' => 'ライブラリ内',
			'personSpotlight.libraryTitles' => ({required Object n}) => 'ライブラリ内 · ${n}タイトル',
			'personSpotlight.readBiography' => '経歴を読む',
			'personSpotlight.newestFirst' => '新しい順',
			'personSpotlight.oldestFirst' => '古い順',
			'personSpotlight.titleAscending' => 'タイトル A–Z',
			'personSpotlight.sortTitles' => 'フィルモグラフィーを並べ替え',
			'personSpotlight.unwatchedEpisodes' => ({required Object n}) => '${n}エピソード未視聴',
			'personSpotlight.copies' => ({required Object n}) => '${n}件のライブラリコピー',
			'personSpotlight.versions' => ({required Object n}) => '${n}ファイルバージョン',
			'personSpotlight.retryTitles' => 'すべてのタイトルを読み込めませんでした。再試行',
			'detailExtras.onlineVideos' => '予告編＆特典',
			'detailExtras.reviews' => 'レビュー',
			'detailExtras.readReview' => '全文を読む',
			'detailExtras.directedBy' => ({required Object name}) => '${name}の他の監督作品',
			'detailExtras.startingPlayback' => '再生を開始しています…',
			'detailExtras.switchingPlayer' => 'プレーヤーを切り替えています…',
			'detailExtras.exitTrailer' => '予告編を終了してもよろしいですか？',
			'detailExtras.tryingAlternate' => '別の動画を試しています…',
			'detailExtras.previewUnavailable' => 'このプレビューは再生できませんでした。代わりに元のアプリで開くことができます。',
			'detailExtras.openExternally' => '元のビデオを開く',
			'favoriteAvailability.availableCount' => ({required Object count}) => 'お気に入りの${count}件が視聴可能になりました',
			'favoriteAvailability.viewFavorites' => 'お気に入りを見る',
			'favoriteAvailability.available' => 'このお気に入りが選択したライブラリで利用可能になりました。',
			'favoriteAvailability.newEpisodes' => ({required Object count}) => '新しく利用可能なエピソード: ${count}',
			'mobileUi.readMore' => '続きを読む',
			'mobileUi.readLess' => '表示を減らす',
			'mobileUi.playbackTools' => '再生オプション',
			'mobileUi.streamingQuality' => 'ストリーミング品質',
			'mobileUi.fileVersions' => 'ファイルバージョン',
			'mobileUi.qualityAndVersions' => 'ストリーミング品質＆ファイルバージョン',
			'mobileUi.hidePlaybackTools' => '再生ツールを非表示',
			'mobileUi.remaining' => ({required Object time}) => '残り${time}',
			'mobileUi.endsAt' => ({required Object time}) => '${time}に終了',
			'mobileUi.collection' => 'あなたのコレクション',
			'mobileUi.nowPlaying' => '再生中',
			'mobileUi.popularLibrary' => 'ライブラリで人気',
			'mobileUi.weeklyLibrary' => '今週あなたのライブラリでトレンド',
			'family.title' => 'プロフィール＆ファミリー',
			'family.yourPeople' => 'あなたの仲間',
			'family.manageHint' => 'このデバイスで仲間、子供の安全、視聴アクティビティを管理します。',
			'family.people' => '仲間',
			'family.peopleCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n, one: '${n}人', other: '${n}人', ), 
			'family.kidsCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n, one: '${n}人の子供', other: '${n}人の子供', ), 
			'family.you' => 'あなた',
			'family.adult' => '大人',
			'family.child' => '子供',
			'family.adultTeen' => '大人または10代',
			'family.adultHint' => '専用のプロフィール、オプションのプロフィールPIN、専用のサーバー接続。',
			'family.childHint' => '年齢制限、安全なライブラリ、子ども向けの外観を設定できます。保護者PINでこれらの設定を保護します。',
			'family.upToAge' => ({required Object age}) => '${age}歳まで',
			'family.allAges' => '全年齢',
			'family.switchProfile' => 'プロフィールを切り替える',
			'family.switchHint' => '誰が見ているか選びましょう。人物の管理はプロフィールを切り替えません。',
			'family.addPerson' => '人物を追加',
			'family.addChild' => '子供を追加',
			'family.addHint' => 'このデバイスで大人、10代、子供のプロフィールを作成しましょう。',
			'family.emptyPeople' => '一緒に見る全員の分の場所を作りましょう。',
			'family.emptyKids' => 'まだ子供プロフィールがありません。子供を追加して年齢制限と安全なライブラリを選びましょう。',
			'family.safety' => 'キッズ＆安全',
			'family.safetyHint' => '保護者PIN、キッズプロフィール、年齢制限。',
			'family.protection' => '保護',
			'family.kidsProfiles' => '子供プロフィール',
			'family.backupHistory' => 'バックアップ＆履歴',
			'family.parentPinOn' => '保護者PINは設定済み',
			'family.profilePin' => 'プロフィールPIN',
			'family.confirmParentPin' => '保護者PINを確認',
			'family.parentPinOff' => '保護者PINは未設定',
			'family.missingPin' => 'これらの設定を保護するため、保護者PINを設定してください。',
			'family.hideScope' => 'このLurokaプロフィールの「続きを見る」から子供のアクティビティを非表示にします。共有サーバーの視聴履歴は変更されません。',
			'family.localScope' => '子供プロフィールと制限はこのデバイスに保存されます。同じサーバーアカウントを使用するプロフィールでも視聴進捗は共有されます。',
			'family.clearHistoryConfirm' => '子供が視聴したタイトルを「続きを見る」に再び表示させますか？子供プロフィール、制限、視聴時間の統計、サーバーの視聴履歴は維持されます。',
			'family.editRestrictions' => '子供の制限を編集',
			'family.activity' => '視聴アクティビティ',
			'family.namedActivity' => ({required Object name}) => '${name}さんの視聴アクティビティ',
			'family.thisProfile' => 'このプロフィール',
			'family.activityScope' => 'このデバイスでLurokaがアクティブなプロフィールのために記録した再生時間です。これらは統計であり、視聴制限やサーバーの完全な履歴ではありません。',
			'family.activityUnavailable' => 'このプロフィールの視聴アクティビティはまだ利用できません。',
			'family.finished' => '完了',
			'posterDetails.showThemeMusic' => 'テーマミュージックを再生',
			'posterDetails.showThemeMusicDescription' => 'サーバーで利用可能な場合、詳細ページを開いている間その映画やシリーズのテーマミュージックを再生します。',
			'posterDetails.catalogEpisodeInfo' => 'カタログカードにエピソード数と再生時間を表示',
			'posterDetails.catalogEpisodeInfoDescription' => 'Discoverのポスターにエピソード数と平均再生時間を表示します。',
			'posterDetails.title' => 'ポスター詳細',
			'posterDetails.description' => 'スタジオ、検索、見つける、ライブラリのポスターの下にタイトル、年、IMDb評価を表示します。IMDb評価がないものは非表示になります。アートワークのみのポスターにする場合はオフにしてください。',
			'libraryPolish.compactTvNavigation' => 'コンパクトなライブラリナビゲーション',
			'libraryPolish.compactTvNavigationDescription' => 'スライドアウト メニューでライブラリ セクションを表示し、オプションを参照すると、ポスター用のスペースがさらに広がります。',
			'libraryPolish.openLibraryMenu' => 'ライブラリメニューを開く',
			'libraryPolish.posterDetails' => 'ポスター詳細',
			'libraryPolish.showPosterDetails' => 'ポスター詳細を表示 · 名前、年、IMDb',
			'libraryPolish.hidePosterDetails' => 'ポスター詳細を非表示',
			'libraryPolish.overview' => 'あらすじ',
			'libraryPolish.refreshing' => 'ライブラリを更新中…',
			'libraryPolish.serverCollections' => 'このサーバーのすべてのコレクション',
			'libraryPolish.serverPlaylists' => 'このサーバーのすべてのビデオプレイリスト',
			'libraryPolish.libraryCollections' => 'このライブラリのコレクション',
			'libraryPolish.searchCollections' => 'コレクションを検索',
			'libraryPolish.searchPlaylists' => 'プレイリストを検索',
			'libraryPolish.searchHint' => '名前で検索',
			'libraryPolish.titleAscending' => 'タイトル A–Z',
			'libraryPolish.titleDescending' => 'タイトル Z–A',
			'libraryPolish.clearFilters' => 'フィルターをクリア',
			'libraryPolish.playlistEmptyTitle' => '映画の夜を、あなたの順番で',
			'libraryPolish.playlistEmptyHint' => 'タイトルのその他メニューを開いて「プレイリストに追加」を選ぶと、最初のプレイリストが作成されます。',
			'libraryPolish.noMatches' => '一致する名前はありません',
			'libraryPolish.indexing' => 'カタログ全体を検索中…',
			'showSchedule.today' => '今日',
			'showSchedule.tomorrow' => '明日',
			'showSchedule.latestUpcoming' => '最新＆今後',
			'showSchedule.latestEpisode' => '最新エピソード',
			'showSchedule.upcoming' => '今後の予定',
			'showSchedule.inLibrary' => 'ライブラリ内',
			'showSchedule.notInLibrary' => 'ライブラリにありません',
			'showSchedule.notYetAired' => '未放送',
			'showSchedule.episode' => ({required Object number}) => 'エピソード${number}',
			'showSchedule.caughtUp' => 'すべて視聴済みです',
			'showSchedule.finished' => 'このシリーズは完走しました',
			'showSchedule.nextAirs' => ({required Object date}) => '次のエピソードは${date}に放送',
			'showSchedule.watchBeginning' => '最初から視聴',
			'showSchedule.replay' => '再再生',
			'showSchedule.playNext' => '次を再生',
			'awardsCatalog.awards' => '受賞',
			'awardsCatalog.customize' => 'カスタマイズ',
			'awardsCatalog.chooseShelves' => 'Discoverをカスタマイズ',
			'awardsCatalog.shelvesDescription' => 'Discoverに表示する行を選択してください。受賞行はライブラリの受賞作品を表示します。選択はこのプロファイルに保存されます。',
			'awardsCatalog.restoreShelves' => 'デフォルトに戻す',
			'awardsCatalog.charts' => 'IMDbチャート',
			'awardsCatalog.generalShelves' => '人気＆トレンド',
			'awardsCatalog.saveShelvesFailed' => 'Discoverの選択を保存できませんでした。もう一度お試しください。',
			'awardsCatalog.comedyActress' => '主演女優 · コメディ',
			'awardsCatalog.leadDramaActor' => '主演男優 · ドラマ',
			'awardsCatalog.leadDramaActress' => '主演女優 · ドラマ',
			'awardsCatalog.comedySupportingActor' => '助演男優 · コメディ',
			'awardsCatalog.comedySupportingActress' => '助演女優 · コメディ',
			'awardsCatalog.leadingPerformance' => '銀熊賞 · 最優秀主演',
			'awardsCatalog.globesComedySeries' => '最優秀テレビシリーズ · ミュージカルまたはコメディ',
			'awardsCatalog.limitedSupportingActor' => '助演男優 · リミテッドシリーズまたはテレビ映画',
			'awardsCatalog.limitedSupportingActress' => '助演女優 · リミテッドシリーズまたはテレビ映画',
			'awardsCatalog.berlinDocumentary' => 'ベルリナーレ映画賞',
			'awardsCatalog.title' => '受賞＆フェスティバル',
			'awardsCatalog.chooseCategory' => '受賞カテゴリーを選択',
			'awardsCatalog.winners' => '受賞者',
			'awardsCatalog.nominees' => 'ノミネート',
			'awardsCatalog.releaseDecade' => '公開年代',
			'awardsCatalog.allYears' => '全年代',
			'awardsCatalog.loading' => '受賞タイトルを読み込み中…',
			'awardsCatalog.matching' => 'ライブラリでこれらのタイトルを検索中…',
			'awardsCatalog.unavailable' => '受賞データは現在利用できません。もう一度お試しください。',
			'awardsCatalog.empty' => 'このカテゴリーで表示中のライブラリに一致するタイトルはありません。',
			'awardsCatalog.coverage' => '所属情報はWikidataに基づくため不完全な場合があります。主演・助演カテゴリーは受賞対象の映画やシリーズを表示します。年は式典ではなくタイトルの公開年を指します。',
			'awardsCatalog.picture' => '作品賞',
			'awardsCatalog.film' => '作品賞',
			'awardsCatalog.international' => '国際長編映画賞',
			'awardsCatalog.internationalFilm' => '国際長編映画賞',
			'awardsCatalog.nonEnglishFilm' => '英語以外の言語の映画賞',
			'awardsCatalog.animated' => '長編アニメーション賞',
			'awardsCatalog.animatedFilm' => '長編アニメーション賞',
			'awardsCatalog.documentary' => '長編ドキュメンタリー賞',
			'awardsCatalog.director' => '監督賞',
			'awardsCatalog.actor' => '主演男優賞',
			'awardsCatalog.actress' => '主演女優賞',
			'awardsCatalog.supportingActor' => '助演男優賞',
			'awardsCatalog.supportingActress' => '助演女優賞',
			'awardsCatalog.originalScreenplay' => 'オリジナル脚本賞',
			'awardsCatalog.adaptedScreenplay' => '脚色賞',
			'awardsCatalog.screenplay' => '脚本賞',
			'awardsCatalog.cinematography' => '撮影賞',
			'awardsCatalog.editing' => '編集賞',
			'awardsCatalog.score' => '作曲賞',
			'awardsCatalog.song' => '歌曲賞',
			'awardsCatalog.sound' => '録音賞',
			'awardsCatalog.effects' => '視覚効果賞',
			'awardsCatalog.productionDesign' => '美術賞',
			'awardsCatalog.costume' => '衣裳デザイン賞',
			'awardsCatalog.makeup' => 'メイクアップ＆ヘアスタイリング賞',
			'awardsCatalog.dramaSeries' => '優秀ドラマシリーズ賞',
			'awardsCatalog.comedySeries' => '優秀コメディシリーズ賞',
			'awardsCatalog.limitedSeries' => '優秀リミテッドシリーズ賞',
			'awardsCatalog.animatedProgram' => '優秀アニメーションプログラム賞',
			'awardsCatalog.comedyActor' => '主演男優 · コメディ',
			'awardsCatalog.limitedActor' => '主演男優 · リミテッドシリーズまたはテレビ映画',
			'awardsCatalog.limitedActress' => '主演女優 · リミテッドシリーズまたはテレビ映画',
			'awardsCatalog.limitedDirecting' => '監督賞 · リミテッドシリーズまたはテレビ映画',
			'awardsCatalog.britishFilm' => '最優秀英国映画賞',
			'awardsCatalog.goldenBear' => '金熊賞',
			'awardsCatalog.grandJury' => '審査員大賞',
			'awardsCatalog.jury' => '審査員特別賞',
			'awardsCatalog.teddy' => 'テディ賞',
			'awardsCatalog.goldenLion' => '金獅子賞',
			'awardsCatalog.volpiActor' => 'ヴォルピ杯 · 最優秀主演男優',
			'awardsCatalog.volpiActress' => 'ヴォルピ杯 · 最優秀主演女優',
			'awardsCatalog.queerLion' => 'クィア・ライオン',
			'awardsCatalog.dramaFilm' => '最優秀作品賞 · ドラマ部門',
			'awardsCatalog.comedyFilm' => '最優秀作品賞 · ミュージカルまたはコメディ部門',
			'awardsCatalog.dramaActor' => '最優秀主演男優賞 · ドラマ部門',
			'awardsCatalog.dramaActress' => '最優秀主演女優賞 · ドラマ部門',
			'awardsCatalog.usDramatic' => 'グランジュリ賞 · アメリカドラマ部門',
			'awardsCatalog.documentaryJury' => 'グランジュリ賞 · ドキュメンタリー部門',
			'awardsCatalog.worldCinema' => 'グランジュリ賞 · ワールドシネマ部門',
			'awardsCatalog.dramaticAudience' => '観客賞 · アメリカドラマ部門',
			'awardsCatalog.usDirecting' => '監督賞 · アメリカドラマ部門',
			'awardsCatalog.peopleChoice' => 'ピープルズ・チョイス賞',
			'awardsCatalog.canadianFilm' => '最優秀カナダ映画賞',
			'awardsCatalog.firstFeature' => '最優秀デビュー作品賞',
			'awardsCatalog.cassavetes' => 'ジョン・カサヴェテス賞',
			'awardsCatalog.scienceFiction' => '最優秀SF映画賞',
			'awardsCatalog.fantasy' => '最優秀ファンタジー映画賞',
			'awardsCatalog.horror' => '最優秀ホラー映画賞',
			'awardsCatalog.action' => '最優秀アクション／アドベンチャー映画賞',
			'awardsCatalog.thriller' => '最優秀スリラー映画賞',
			'searchDiscovery.suggestions' => '見たいもの',
			'searchDiscovery.collections' => '受賞＆コレクション',
			'searchDiscovery.collectionsHint' => 'ライブラリからの受賞作と厳選チャート',
			'searchDiscovery.all' => 'すべてのDiscover',
			'searchDiscovery.awards' => '受賞＆チャート',
			'lurokaPlayerDesign.seeking' => 'シークプレビュー',
			'lurokaPlayerDesign.keepWatching' => '視聴を続ける',
			'lurokaPlayerDesign.upNext' => '次回',
			'lurokaPlayerDesign.playingIn' => ({required Object seconds}) => '${seconds}秒後に再生',
			'lurokaWorkspace.everyday' => 'エブリデイ',
			'lurokaWorkspace.homeDiscovery' => 'ホーム＆見つける',
			'lurokaWorkspace.librariesAccounts' => 'ライブラリ＆アカウント',
			'lurokaWorkspace.profilesFamily' => 'プロフィール＆ファミリー',
			'lurokaWorkspace.thisDevice' => 'このデバイス',
			'lurokaWorkspace.thisProfile' => 'このプロフィール',
			'lurokaWorkspace.searchSettings' => '設定を検索',
			'lurokaWorkspace.savedAutomatically' => '変更は自動的に保存されます。エブリデイとアドバンスドは表示されるコントロールのみを変更します。',
			'lurokaWorkspace.audioSubtitles' => 'オーディオ＆字幕',
			'lurokaWorkspace.audioDescription' => 'サウンド出力、音量、字幕の外観。優先言語は接続時にアカウント設定からサーバーアカウントごとに設定されます。',
			'lurokaWorkspace.pictureSound' => '画像＆サウンド',
			'lurokaWorkspace.pictureDescription' => 'このデバイスのフレームレートマッチング、解像度、HDR、Dolby Vision調整。',
			'lurokaWorkspace.engineDescription' => 'プレーヤーエンジン、デコード、カスタム設定、高度な再生ルール。',
			'lurokaWorkspace.networkStreaming' => 'ネットワーク＆ストリーミング',
			'lurokaWorkspace.networkDescription' => 'ストリーミング品質、直接再生コーデックの設定、帯域幅の選択。',
			'lurokaWorkspace.homeOptions' => 'ホームオプション',
			'lurokaWorkspace.refreshHome' => 'ホーム＆人気を更新',
			'lurokaWorkspace.customizeHome' => 'ホームをカスタマイズ',
			'lurokaWorkspace.spotlight' => 'ホームスポットライト',
			'lurokaWorkspace.rotateSpotlight' => '注目タイトルを自動ローテーション',
			'lurokaWorkspace.rotateDescription' => 'ホームがアイドルの間にローテーションします。操作すると一時停止し、シェルフの閲覧、ページを開く、アプリを離れると完全に一時停止します。',
			'lurokaWorkspace.rotationInterval' => '注目タイトルの切り替え間隔',
			'mobileFixes.connectionRecoveryHint' => 'サーバーが利用できませんか？アカウントを管理するか、別のサーバーに接続してください。',
			'downloadsRedesign.shelfSize' => 'シェルフあたりの項目数',
			'downloadsRedesign.shelfSizeHint' => '「続きを見る」とおすすめシェルフに16、32、48個の項目を表示します。サーバーが返すタイトルは少ない場合があります。',
			'downloadsRedesign.subtitle' => 'あなたのお気に入り、いつでもすぐに。',
			'downloadsRedesign.transfers' => '転送',
			'downloadsRedesign.ready' => 'オフライン準備完了',
			'downloadsRedesign.active' => 'ダウンロード中',
			'downloadsRedesign.waiting' => '待機中',
			'downloadsRedesign.downloaded' => 'ダウンロード済み',
			'downloadsRedesign.speed' => 'ダウンロード速度',
			'downloadsRedesign.notificationProgress' => '{progress} · {networkSpeed} · 残り{timeRemaining}',
			'kidsShelf.quietScenery' => '静かな夜の風景',
			'kidsShelf.movieShelf' => '映画タイム',
			'kidsShelf.showShelf' => 'テレビ番組',
			'kidsShelf.aurora' => 'オーロラ',
			'kidsShelf.marquee' => 'マーキー',
			'kidsShelf.electric' => 'エレクトリック',
			'kidsShelf.midnight' => 'ミッドナイト',
			'kidsShelf.yourShelf' => 'あなたの映画シェルフ',
			'kidsShelf.all' => 'すべて',
			'kidsShelf.pickSomething' => '何を見たい？',
			'kidsShelf.atmosphere' => 'ホームの雰囲気',
			'kidsShelf.atmosphereHint' => 'キッズホームの色を選んでね。ツリーハウスはそのままだよ。',
			'kidsShelf.sunshine' => 'サンシャイン',
			'kidsShelf.berry' => 'ベリー',
			'kidsShelf.mint' => 'ミント',
			'kidsShelf.sky' => 'スカイ',
			'kidsShelf.atmospherePreview' => 'ホームのプレビュー',
			'kidsHome.everything' => 'おすすめ',
			'kidsHome.keepWatching' => '続きを見る',
			'kidsHome.emptyFilter' => 'まだ何もありません。「おすすめ」を試すか、保護者に追加を頼んでみましょう。',
			'tvSettingsV2.watchingAppearance' => '視聴と外観',
			'tvSettingsV2.accountsSystem' => 'アカウントとシステム',
			'tvSettingsV2.audioHint' => '優先する音声言語、音声出力、音量',
			'tvSettingsV2.backupHint' => '暗号化バックアップの作成と復元',
			'tvSettingsV2.downloadsHint' => 'ストレージとダウンロードの設定',
			'tvSettingsV2.moreThemes' => 'その他のテーマとカスタムカラー',
			'tvSettingsV2.moreThemesHint' => '利用可能なすべてのプリセットとカスタム テーマ オプションを開きます。',
			'tvSettingsV2.previewLive' => 'ライブプレビュー',
			'tvSettingsV2.previewIllustration' => 'プレビューの例',
			'tvSettingsV2.previewShelfCount' => ({required Object count}) => '棚ごとに最大 ${count} アイテム',
			'tvSettingsV2.simple' => 'シンプル',
			'tvSettingsV2.homeNavigation' => 'ホームとナビゲーション',
			'tvSettingsV2.libraryCards' => 'ライブラリーとカード',
			'tvSettingsV2.accountsLibraries' => 'アカウントとライブラリ',
			'tvSettingsV2.profilesFamily' => 'プロフィールと家族',
			'tvSettingsV2.aboutSupport' => '概要とサポート',
			'tvSettingsV2.playback' => '再生',
			'tvSettingsV2.homeHint' => 'ホームとナビゲーションに表示される内容を選択します。',
			'tvSettingsV2.libraryHint' => 'ポスターのサイズ、ラベル、監視インジケーターを調整します。',
			'tvSettingsV2.advancedPlayback' => 'プレーヤー エンジンとストリーミング',
			'tvSettingsV2.advancedPlaybackHint' => 'プレーヤー、ビデオ出力、ストリーミング、および高度な再生の選択肢。',
			'tvSettingsV2.advancedTools' => '診断とバックアップ',
			'tvSettingsV2.advancedToolsHint' => 'ログ、トラブルシューティング、設定のバックアップとリセット。',
			'tvSettingsV2.themePreview' => 'テーマのプレビュー',
			'tvSettingsV2.libraryPreview' => 'ライブラリのプレビュー',
			'tvSettingsV2.homePreview' => 'ホームプレビュー',
			'tvSettingsV2.homePreviewStyle' => 'ホームのプレビュースタイル',
			'tvSettingsV2.subtitlePreview' => '字幕プレビュー',
			'tvSettingsV2.subtitleSample' => '字幕は次のようになります。',
			'tvSettingsV2.previewPlaceholder' => 'あなたのアートワークがここに表示されます',
			'tvSettingsV2.posterSize' => 'ポスターサイズ',
			'tvSettingsV2.serverRecommendations' => 'サーバーからのホームの推奨事項',
			'tvSettingsV2.tvLayout' => 'TV レイアウトを使用する',
			'tvSettingsV2.hardwareDecode' => 'ハードウェアビデオデコーディングを使用する',
			'tvSettingsV2.serverNames' => 'ホーム行にサーバー名を表示する',
			'tvSettingsV2.settingsSaved' => '変更は自動的に保存されます。',
			'tvSettingsV2.morePlayback' => '高度な再生',
			'tvSettingsV2.screenDisplay' => '映像と音声',
			'tvSettingsV2.engine' => 'プレーヤーエンジン',
			'tvSettingsV2.network' => 'ストリーミングとネットワーク',
			'tvSettingsV2.performance' => 'パフォーマンス',
			'tvSettingsV2.simpleAudio' => '言語と字幕の表示',
			'settingsRedesign.themeEffects' => 'テーマとエフェクト',
			'settingsRedesign.libraryLayout' => 'ライブラリレイアウト',
			'settingsRedesign.posterInformation' => 'ポスター情報',
			'settingsRedesign.libraryBehavior' => 'ライブラリの動作',
			'settingsRedesign.appearanceHint' => 'Lurokaの見た目、レイアウト、動作をカスタマイズします。',
			'settingsRedesign.livePreview' => 'ライブプレビュー',
			'settingsRedesign.previewHint' => '現在の設定でライブラリがどう表示されるか確認できます。',
			'settingsRedesign.showLiveTv' => 'Live TVを表示',
			'settingsRedesign.showLiveTvHint' => '接続済みサーバーが対応している場合、ナビゲーションにLive TVを表示します。サーバーは変更されません。',
			'settingsRedesign.aboutTagline' => 'あなたのメディア。あなたの空間。',
			'settingsRedesign.aboutDescription' => 'LurokaはPlex、Jellyfin、Embyのライブラリを、スマホ、TV、デスクトップ向けのシネマティックプレーヤーにまとめます。',
			'settingsRedesign.aboutFeatures' => 'ライブラリの閲覧、映画やシリーズの再開、プロファイルのカスタマイズ、ダウンロード、一緒に視聴。互換性のあるサーバーでLive TVも利用できます。',
			'settingsRedesign.services' => 'あなたの世界をつなげる',
			'settingsRedesign.updateSource' => 'アップデートソース',
			'settingsRedesign.updateSourceHint' => 'LurokaリリースフィードのHTTPSアドレス。配布者がアプリ内で事前設定できます。',
			'settingsRedesign.updateNotConfigured' => 'このビルドでは自動アップデートが設定されていません。',
			'settingsRedesign.downloadInstall' => 'ダウンロードしてインストール',
			'settingsRedesign.installUpdate' => 'アップデートをインストール',
			'settingsRedesign.downloading' => 'アップデートをダウンロード中…',
			'settingsRedesign.downloadFailed' => 'アップデートのダウンロードまたは検証ができませんでした。もう一度お試しください。',
			'settingsRedesign.installPermission' => 'Androidの設定でLurokaによるアップデートのインストールを許可し、戻ってから「アップデートをインストール」を選択してください。',
			'settingsRedesign.updateReady' => 'ダウンロードを検証済み。インストール準備完了。',
			'settingsRedesign.releaseNotes' => 'リリースノート',
			'settingsRedesign.invalidFeed' => '有効なHTTPSアップデートフィードのアドレスを入力してください。',
			'onboarding.privateQr' => 'Luroka の非公開 QR コード',
			'onboarding.serverType' => 'サーバーの種類',
			'onboarding.signInAndSend' => 'サインインして送信',
			'onboarding.connectionSent' => '接続情報を送信しました。テレビで設定を完了してください。',
			'onboarding.usePhoneServer' => 'このスマートフォンのサーバーを使う',
			'onboarding.tvSession' => 'テレビ用に別のセッションを作成するには、パスワードを入力してください。',
			'onboarding.chooseLibraries' => 'ライブラリを選択',
			'onboarding.deferAll' => '後で選択する場合、アクセス可能なライブラリのうち非表示でないものが表示されます。',
			'onboarding.deferSelection' => '後で選択する場合、新しいライブラリは保存済みの選択に自動で追加されません。',
			'onboarding.scanHint' => 'スマートフォンの Luroka で QR コードを読み取ります。',
			'onboarding.nearbyHint' => ({required Object product}) => 'ネットワーク上の ${product} サーバーを探します。',
			'onboarding.manualHint' => 'URL または IP アドレスを入力します。',
			'onboarding.displaySound' => '表示とサウンド',
			'onboarding.sideMenu' => 'サイドメニューを表示',
			'onboarding.progress' => ({required Object step, required Object total}) => 'ステップ ${step} / ${total}',
			'onboarding.restoreBackup' => 'バックアップを復元',
			'onboarding.method' => '接続方法を選んでください',
			'onboarding.nearby' => 'ローカルサーバーを検索',
			'onboarding.noNearby' => '近くにサーバーが見つかりません。',
			'onboarding.removeServer' => 'サーバーを削除',
			'onboarding.removeTitle' => 'サーバーを削除しますか？',
			'onboarding.removeMessage' => ({required Object profile, required Object server}) => 'プロフィール「${profile}」から「${server}」を削除しますか？ このプロフィールでこのサーバーからダウンロードしたファイルも削除される場合があります。他のプロフィールは引き続きアクセスできます。',
			'onboarding.newServer' => '新しく接続',
			'onboarding.connectStep' => '01 · 接続',
			'onboarding.connectTitle' => 'Lurokaへようこそ',
			'onboarding.connectHint' => 'メディアサーバーを選択してください。',
			'onboarding.serverAddressHint' => 'サーバーアドレスを入力するか、ネットワーク上で検出されたサーバーを選択してください。',
			'onboarding.serverSignInHint' => 'サーバーのユーザー名とパスワードでライブラリに接続します。',
			'onboarding.serverAddressTitle' => 'サーバーアドレス',
			'onboarding.serverAccountTitle' => 'サーバーアカウント',
			'onboarding.plexHomeTitle' => 'Plex Homeユーザーを選択',
			'onboarding.plexHomeHint' => '使用するライブラリを持つPlexユーザーを選択してください。次にLurokaプロファイルを設定します。',
			'onboarding.chooseService' => 'サービスを選択',
			'onboarding.profileStep' => '02 · プロフィール',
			'onboarding.profileTitle' => 'プロフィールを作成',
			'onboarding.profileHint' => 'Lurokaプロファイルの名前とアバターを選んでください。接続済みのアカウントはそのままです。',
			'onboarding.readyStep' => '03 · 視聴準備完了',
			'onboarding.readyTitle' => 'もう少しで完成です。',
			'onboarding.readyHint' => 'サービスをまとめたり、他の人の分も用意できます。後からいつでも設定できます。',
			'onboarding.addService' => '別のサービスを接続',
			'onboarding.editProfile' => '名前とアバターを編集',
			'onboarding.connected' => '接続完了',
			'onboarding.backToProfile' => 'プロフィールに戻る',
			'onboarding.showOtherPlexHome' => '他のPlex Homeメンバーを表示',
			'onboarding.showOtherPlexHomeHint' => 'デフォルトはオフです。あなたのLurokaプロファイルと使用したPlex Homeメンバーは引き続き表示されます。オンにすると他のメンバーを選択できます。',
			'household.title' => 'あなたのLurokaハウスホルド',
			'household.welcome' => 'Lurokaをあなたらしく',
			'household.welcomeHint' => '最初のアカウントが接続されました。視聴を始める前にプロフィールをカスタマイズしたり、他の人を追加しましょう。',
			'household.profiles' => 'プロフィール＆ハウスホルド',
			'household.manageHint' => '人物の追加、画像の変更、各プロフィールの接続を管理します。',
			'household.addProfile' => 'Lurokaプロフィールを追加',
			'household.addHint' => '各人が自分のPlex、Emby、Jellyfinログインを接続できます。そのプロフィールに追加された接続だけが表示されます。',
			'household.sharedHint' => '別のプロフィールの接続を再利用すると、そのサーバーユーザーの視聴済みステータスと再生進捗が共有されます。独立した視聴履歴には別のログインを選択してください。',
			'household.personalise' => 'プロフィールをカスタマイズ',
			'household.changePicture' => 'プロフィール画像を変更',
			'household.pictureHint' => 'Lurokaアバターまたは写真を選択してください。これはこのデバイス上の画像のみを変更し、サーバーアカウントには影響しません。',
			'household.serverPicture' => 'サーバー画像／イニシャルを使用',
			'household.choosePhoto' => '写真を選択',
			'household.photoHint' => 'JPEG、PNG、またはその他の対応形式、最大10MB。写真はリサイズされてこのデバイスに保存されます。',
			'household.pictureSaved' => 'プロフィール画像を更新しました',
			'household.pictureFailed' => 'プロフィール画像を更新できませんでした。10MB以下の対応画像をお試しください。',
			'household.saveFailed' => 'プロフィール設定を保存できませんでした。もう一度お試しください。',
			'household.startWatching' => '視聴を開始',
			'household.manageProfiles' => 'プロフィールの管理または切り替え',
			'household.addLater' => '後で設定 → プロフィール＆ハウスホルドから他の人を追加できます。',
			'household.connectionRequired' => 'このプロフィールの設定を完了するにはサーバー接続を追加してください。',
			'household.mountain' => '山',
			'household.orbit' => '探検家',
			'household.waves' => '海',
			'household.blossom' => '花',
			'household.lightning' => '稲妻',
			'household.moon' => '月',
			'household.avatarGallery' => 'アバターを選択',
			'household.avatarIllustrationHint' => 'オリジナルのイラストポートレート、子供や動物の仲間',
			'household.avatarPortraitSunrise' => 'サンライズポートレート',
			'household.avatarPortraitMeadow' => '草原の肖像画',
			'household.avatarPortraitBerry' => 'ベリーのポートレート',
			'household.avatarPortraitGolden' => '黄金の肖像画',
			'household.avatarPortraitIndigo' => '藍色のポートレート',
			'household.avatarPortraitOcean' => 'オーシャンポートレート',
			'household.avatarKidArtist' => '小さなアーティスト',
			'household.avatarKidSkater' => '小さなスケーター',
			'household.avatarCat' => '好奇心旺盛な猫',
			'household.avatarDog' => '陽気な犬',
			'household.avatarPanda' => 'パンダ',
			'household.avatarOwl' => 'フクロウ',
			'household.avatarFox' => 'キツネ',
			'household.avatarDinosaur' => '恐竜',
			'household.avatarRobot' => 'ロボット',
			'detailComposition.startOver' => '最初から',
			'detailComposition.seriesCast' => 'シリーズのキャスト',
			'detailComposition.streamingQuality' => 'ストリーミング品質…',
			'detailComposition.trailer' => '予告編',
			'detailComposition.manageMedia' => 'メディアを管理…',
			'detailComposition.playbackOptions' => '再生オプション…',
			'detailComposition.moreActions' => 'その他のアクション',
			'detailComposition.watched' => '視聴済み',
			'detailComposition.unwatched' => '未視聴',
			'detailComposition.endsAt' => ({required Object time}) => '${time}に終了',
			'detailComposition.automatic' => '自動',
			'detailComposition.usePreferences' => '再生設定を使用',
			'detailComposition.mediaInformation' => 'メディア情報',
			'detailComposition.fullFileInformation' => '完全なファイル情報',
			'detailComposition.castAndCrew' => 'キャスト＆クルー',
			'kids.serverAccount' => 'サーバーとアカウント',
			'kids.serverAccountHint' => 'このプロフィールで映画や番組を視聴する接続先を選びます。',
			'kids.useCurrentAccount' => '現在のアカウントを使う',
			'kids.currentAccountHint' => '視聴の進み具合があなたのプロフィールと共有される場合があります。',
			'kids.differentAccountHint' => '次の手順でログインするか、保存済みの接続を選びます。',
			'kids.continueToConnection' => '接続設定に進む',
			'kids.createProfile' => 'プロフィールを作成',
			'kids.manageConnections' => '接続を管理',
			'kids.approvedOnly' => '承認済みの作品のみ',
			'kids.approvedOnlyHint' => '映画または番組を開き、その他 → キッズ向けに承認 を選択してください。年齢とライブラリの制限は引き続き適用されます。リストの新着作品は自動で承認されません。',
			'kids.approvedTitles' => '承認済みの作品',
			'kids.approveForKids' => 'キッズ向けに承認',
			'kids.watchAgain' => 'もう一度見る',
			_ => null,
		} ?? switch (path) {
			'kids.myFavorites' => 'お気に入り',
			'kids.newEpisodesOfMyShows' => 'お気に入りの番組の新着エピソード',
			'kids.parentList' => '保護者が選んだMDBList',
			'kids.parentListHint' => 'キッズホームに表示するリストを選んでください。このプロフィールで許可された作品のみ表示されます。',
			'kids.allLibrariesHint' => '新しい映画・テレビ番組のライブラリも含まれます。特定のライブラリを選ぶには、この設定をオフにしてください。',
			'kids.appearanceSection' => '外観',
			'kids.disableParentPin' => '保護者PINをオフにする',
			'kids.disableParentPinConfirm' => 'すべてのキッズプロフィールの保護者PINをオフにしますか？子どもは保護されていないプロフィールに切り替え、視聴時間の制限を回避できるようになります。プロフィールPINは引き続き有効です。',
			'kids.discardAction' => '変更を破棄',
			'kids.discardMessage' => '変更は保存されていません。',
			'kids.discardTitle' => '変更を破棄しますか？',
			'kids.editorTitle' => 'キッズプロフィール設定',
			'kids.libraryCount' => ({required Object count}) => '選択したライブラリ：${count}',
			'kids.moreSection' => 'その他',
			'kids.pinChoice' => '保護者PINを使う',
			'kids.pinChoiceHint' => '推奨。保護者PINがない場合、子どもは保護されていないプロフィールに切り替えてキッズ設定を変更できます。また、プロフィールを切り替えて視聴時間の制限を回避できます。',
			'kids.pinDifference' => '保護者PINはキッズ設定を保護します。プロフィールPINは個々のプロフィールを保護します。キッズプロフィールを離れる際に保護者PINを要求するかは別途設定します。',
			'kids.pinDisabledWarning' => '保護者PINがない場合、子どもはキッズプロフィールを離れて保護されていないプロフィールを利用できます。プロフィールの切り替えで視聴時間の制限を回避できます。各プロフィールのPINは引き続き有効です。',
			'kids.profileSection' => 'プロフィール',
			'kids.timeLimitNoPinHint' => '視聴時間を管理するにはプロフィールを切り替えてください。保護者PINがない場合、誰でも保護されていないプロフィールに切り替えられます。',
			'kids.watchSection' => '視聴できるコンテンツ',
			'kids.timeLimits' => 'スクリーンタイムの制限',
			'kids.dailyWatchLimit' => '毎日の総視聴時間',
			'kids.dailyWatchLimitHint' => 'このデバイスでのビデオ再生を毎日制限します。',
			'kids.noTimeLimit' => '制限なし',
			'kids.minutesLimit' => ({required Object minutes}) => '${minutes} 分',
			'kids.bedtime' => '就寝時間',
			'kids.bedtimeHint' => 'この時間帯にこのプロファイルを使用するには、親 PIN が必要です。',
			'kids.bedtimeStart' => '就寝時間が始まります',
			'kids.bedtimeEnd' => '就寝時間が終了',
			'kids.timeLimitReached' => '今日の視聴時間は終​​了です',
			'kids.bedtimeReached' => '就寝時間です',
			'kids.timeLimitParentHint' => 'このセッションを続行するには、保護者に PIN を入力するよう依頼してください。',
			'kids.parentUnlock' => '親のロック解除',
			'kids.backupProfile' => '子供プロフィールをバックアップ',
			'kids.backupExplain' => 'このプロフィールの保存済みの名前、キャラクター、制限、外観、視聴除外をバックアップします。保護者PIN、サーバーログイン、ダウンロード、サーバー側の再生進捗は含まれません。',
			'kids.saveBackupFile' => 'バックアップファイルを保存',
			'kids.copyBackup' => 'バックアップテキストをコピー',
			'kids.backupSaved' => ({required Object path}) => '子供プロフィールのバックアップを${path}に保存しました',
			'kids.backupCopied' => '子供プロフィールのバックアップをコピーしました',
			'kids.backupFailed' => '子供プロフィールのバックアップを保存できませんでした。もう一度お試しください。',
			'kids.restoreProfile' => '子供プロフィールを復元',
			'kids.chooseBackupFile' => 'バックアップファイルを選択',
			'kids.pasteBackup' => 'バックアップテキストを貼り付け',
			'kids.backupText' => '子供プロフィールバックアップJSON',
			'kids.pasteFromClipboard' => 'クリップボードから貼り付け',
			'kids.restoreReview' => '復元された設定を確認し、保存をタップして現在のサーバー接続で新しい子供プロフィールを作成します。既存のプロファイルは上書きされません。ライブラリの選択と視聴除外は同じサーバー／ライブラリIDのみ一致します。',
			'kids.restoreInvalid' => 'これは有効な対応済み子供プロフィールのバックアップではありません。Lurokaの子供プロフィールJSONバックアップを選択してください。',
			'kids.deleteProfile' => '子供プロフィールを削除',
			'kids.deleteExplain' => ({required Object name}) => '${name}をLurokaから削除しますか？ローカル設定、ダウンロード、視聴除外が削除されます。サーバーアカウントとサーバー側の履歴は残ります。後で復元したい場合は先にバックアップを作成してください。',
			'kids.profileDeleted' => '子供プロフィールを削除しました',
			'kids.allowedLibraries' => '許可されたライブラリ',
			'kids.unavailableLibrary' => '以前に選択したライブラリ（現在利用不可）',
			'kids.allLibraries' => '接続済みのすべての映画・TVライブラリを許可',
			'kids.librariesExplain' => 'オフにすると特定のライブラリを選択できます。選択したライブラリ内でも年齢制限とアニメーションルールが適用されます。選択を使用している場合、新しいライブラリは自動的に追加されません。',
			'kids.librariesUnavailable' => '映画またはTVライブラリが読み込まれていません。サーバーに接続してライブラリを開き、ここに戻って選択してください。',
			'kids.noLibrariesSelected' => 'ライブラリが選択されていません：この子供はタイトルを表示できません。',
			'kids.animationOnly' => 'アニメーションのみ',
			'kids.animationExplain' => 'サーバーでアニメーションジャンルがタグ付けされたタイトルのみ表示します。これは年齢制限の代わりにはなりません：アニメーションは大人向けの場合もあります。ジャンルメタデータがないものは非表示になります。',
			'kids.allowUnrated' => '年齢区分のないタイトルを許可',
			'kids.unratedExplain' => 'デフォルトはオフです。有効にすると、ライブラリとアニメーションのルールで許可された場合、区分がないまたは未評価の作品が表示されることがあります。年齢による適合性は確認できません。年齢制限を超える既知の区分と未認識の区分は引き続き非表示になります。',
			'kids.whoIsWatching' => '誰が見てる？',
			'kids.chooseAdventure' => '小さな世界、大きな冒険。',
			'kids.chooseProfile' => 'あなたの場所を選ぼう。映画の夜にしよう。',
			'kids.welcome' => ({required Object name}) => 'こんにちは、${name}さん！',
			'kids.welcomeOlder' => ({required Object name}) => '次の素晴らしい物語へ、${name}。',
			'kids.homeSubtitle' => '大きな冒険。小さな発見。全部あなたのために。',
			'kids.homeSubtitleOlder' => '新しいお気に入りを見つけよう。続きから始めよう。',
			'kids.featured' => '今日の大きな冒険',
			'kids.featuredOlder' => 'スポットライト',
			'kids.moreInfo' => '詳細',
			'kids.movies' => '映画',
			'kids.shows' => 'テレビ番組',
			'kids.profiles' => 'プロフィール',
			'kids.adultBadge' => '大人',
			'kids.avatar' => 'キャラクターを選ぼう',
			'kids.avatarExplorer' => '宇宙探検家',
			'kids.avatarFox' => 'キツネ',
			'kids.avatarDinosaur' => '恐竜',
			'kids.avatarRobot' => 'ロボット',
			'kids.avatarChildArtist' => '小さなアーティスト',
			'kids.avatarChildSkater' => '小さなスケーター',
			'kids.avatarSunrisePerson' => 'サンライズポートレート',
			'kids.avatarOceanPerson' => 'オーシャンポートレート',
			'kids.avatarCat' => '好奇心旺盛な猫',
			'kids.avatarDog' => '陽気な犬',
			'kids.avatarPanda' => 'パンダ',
			'kids.avatarOwl' => 'フクロウ',
			'kids.avatarBear' => 'クマ',
			'kids.continueAdventure' => '冒険を続ける',
			'kids.freshStories' => '発見待ちの新しい物語',
			'kids.yourMovies' => '映画タイムのお気に入り',
			'kids.yourShows' => 'もう1話',
			'kids.emptyHint' => 'サーバーに許可された年齢区分のタイトルがあると、新しい冒険がここに表示されます。',
			'kids.title' => 'Luroka キッズ',
			'kids.addProfile' => '子供プロフィールを追加',
			'kids.parentalControls' => 'ペアレンタルコントロール',
			'kids.parentPin' => '保護者PIN',
			'kids.setParentPin' => '保護者PINを設定',
			'kids.changeParentPin' => '保護者PINを変更',
			'kids.pinExplain' => 'このPINは、このデバイスの大人用プロフィールとペアレンタルコントロールを保護します。',
			'kids.name' => '子供の名前',
			'kids.ageGroup' => '許可される年齢区分',
			'kids.allAges' => '全年齢 · G、TV-Y、TV-G、U',
			'kids.age7' => '7歳まで · PG、TV-PG、TV-Y7も含む',
			'kids.age12' => '12歳まで · 12と12Aも含む',
			'kids.age16' => '16歳まで · PG-13、TV-14、15と16も含む',
			'kids.ratingExplain' => '年齢制限を超えるタイトルと未認識の区分は非表示になります。区分のないタイトルは、下で許可しない限り非表示になります。未評価のエピソードは承認されたシリーズの区分を引き継ぐことがあります。区分はサーバーのメタデータに依存します。',
			'kids.theme' => 'キッズ外観',
			'kids.themeExplain' => 'このプロファイルがアクティブなとき、カラフルなテーマを使用します。',
			'kids.sharedLogin' => '既存のサーバーログインを使用します。Plex/Embyの進捗と視聴済みステータスは共有されたままです。制限と子供プロフィールはこのデバイスに保存されます。',
			'kids.hideWatched' => '子供の視聴を「続きを見る」から隠す',
			'kids.hideExplain' => 'このデバイスで子供プロフィールが再生した映画やシリーズ全体を隠します。ライブラリから削除したりサーバーの履歴を変更することはありません。',
			'kids.clearHistory' => '子供の視聴除外をリセット',
			'kids.historyReset' => '子供の視聴除外をリセットしました',
			'kids.blocked' => 'このタイトルはこの子供プロフィールでは利用できません。',
			'kids.switchProfile' => 'プロフィールを切り替える',
			'kids.manageFromAdult' => '設定を管理するには大人のプロフィールに切り替えてください。',
			'kids.noConnections' => '子供プロフィールを追加する前に、大人のプロフィールにサーバーを接続してください。',
			'kids.created' => '子供プロフィールを作成しました',
			'kids.updated' => '子供プロフィールを更新しました',
			'kids.saveFailed' => 'ペアレンタルコントロールを保存できませんでした。もう一度お試しください。',
			'kids.kidsBadge' => 'キッズ',
			'lurokaDiscovery.setupIntro' => 'アカウントなしで作品を探せます。週間トレンドを見るには TMDb を接続してください。',
			'lurokaDiscovery.enterKeyManually' => 'キーを手動で入力',
			'lurokaDiscovery.keyHelp' => 'themoviedb.org/settings/api の API キーまたは読み取りアクセストークンを使用してください。この端末に保存されます。',
			'lurokaDiscovery.title' => '探す',
			'lurokaDiscovery.chooseLibraryHint' => '探索するライブラリを選択',
			'lurokaDiscovery.chooseCopyHint' => '複数のライブラリで利用可能です。希望のコピーを選択してください。',
			'lurokaDiscovery.weeklyMovies' => '今週のトレンド映画 · TMDb',
			'lurokaDiscovery.weeklyShows' => '今週のトレンドシリーズ · TMDb',
			'lurokaDiscovery.weeklyLibrary' => '今週のトレンド · ライブラリ内',
			'lurokaDiscovery.popularLibrary' => '人気 · ライブラリ内 · Cinemeta',
			'lurokaDiscovery.publicFeedError' => 'Cinemeta Discoverは現在利用できません。もう一度お試しください。',
			'lurokaDiscovery.oscars' => 'アカデミー賞 · 作品賞受賞作',
			'lurokaDiscovery.imdb100' => 'IMDb Top 100映画 · 2026年9月時点',
			'lurokaDiscovery.imdbTv100' => 'IMDb Top 100シリーズ · 2026年9月時点',
			'lurokaDiscovery.emmyComedy' => 'エミー賞 · コメディシリーズ受賞作 · 1971–2026',
			'lurokaDiscovery.emmys' => 'エミー賞 · ドラマシリーズ受賞作 · 1966–2026',
			'lurokaDiscovery.bafta' => 'BAFTA · 最優秀作品賞受賞作',
			'lurokaDiscovery.cannes' => 'カンヌ · パルム・ドール受賞作',
			'lurokaDiscovery.awardsNote' => '受賞コレクションにはアカデミー作品賞の歴史、エミーのドラマ/コメディ受賞作、拡張されたBAFTA/カンヌのセレクションが含まれます。複数回受賞したタイトルは1回だけ表示されます。所属は受賞カテゴリーの歴史とWikidataの事実に基づきます。IMDb Top 100映画/シリーズリストはmmdju/imdb-top250-apiの2026年9月のチャートスナップショットを保持しています。表示中のオンラインライブラリ内の一致のみが表示され、コレクションのサイズはライブラリの利用可能性に依存します。',
			'lurokaDiscovery.attribution' => '公開人気リスト、メタデータ、IMDb評価はCinemeta が提供しています。そのPopularリストは週間視聴チャートではありません。この製品はTMDB APIを使用していますが、TMDBの承認や認証を受けていません。オプションのTMDb週間トレンドはTMDbの関心を反映したものであり、視聴数ではありません。評価にはソースのラベルが保持されます。',
			'lurokaDiscovery.tmdbSettings' => 'Discoverソース',
			'lurokaDiscovery.setupDescription' => 'Cinemeta Discoverはアカウントなしですぐに使えます：人気の映画やシリーズ、IMDb評価、受賞作。オプションで、themoviedb.org/settings/apiのAPIキーまたはAPI Read Access Tokenを使用してTMDbを接続すると週間トレンドが利用できます。認証情報はこのデバイスに保存されます。',
			'lurokaDiscovery.apiKey' => 'TMDb APIキー / Read Access Token',
			'lurokaDiscovery.connect' => 'TMDbを接続',
			'lurokaDiscovery.connecting' => '接続中…',
			'lurokaDiscovery.connected' => 'TMDb接続済み · 週間トレンドと受賞が有効',
			'lurokaDiscovery.builtInKeyNote' => 'Lurokaの内蔵共有TMDbキーを使用しています。下に無料の自分のキーを追加すると、専用のレート制限と完全なコントロールが得られます。',
			'lurokaDiscovery.disconnect' => 'TMDbを切断',
			'lurokaDiscovery.invalidKey' => 'TMDbを検証できませんでした。認証情報とインターネット接続を確認してください。',
			'lurokaDiscovery.feedError' => 'TMDb Discoverは現在利用できません。もう一度お試しください。',
			'lurokaDiscovery.allTitles' => 'すべてのタイトル',
			'lurokaDiscovery.available' => 'ライブラリ内',
			'lurokaDiscovery.checking' => 'ライブラリを確認中…',
			'lurokaDiscovery.availabilityUnknown' => '一部のライブラリを確認できませんでした。更新を試してください。',
			'lurokaDiscovery.noAvailable' => '確認したライブラリに一致するタイトルは見つかりませんでした。',
			'lurokaDiscovery.sourceInfo' => '週間トレンド＆選択された受賞作 · TMDb',
			'lurokaDiscovery.configure' => 'Discover設定',
			'lurokaDiscovery.filterOwned' => 'マイライブラリ内',
			'lurokaDiscovery.statusRetry' => 'Seerrを確認できませんでした · 再試行',
			'app.title' => 'Luroka',
			'appIcon.title' => 'アプリアイコン',
			'appIcon.defaultIcon' => 'デフォルト',
			'appIcon.current' => '現在のアイコン',
			'appIcon.locked' => 'Supporter特典',
			'appIcon.lockedHint' => '代替アイコンはSupporter特典です。',
			'appIcon.changeFailed' => 'アプリアイコンを変更できませんでした',
			'appIcon.launcherHint' => 'Lurokaを終了すると、新しいアイコンがホーム画面に表示されます。',
			'appIcon.tvLauncherHint' => 'Lurokaを終了すると新しいバナーが表示されます。Android TVはTVを再起動するまで古いものを表示し続けることがあります。',
			'appIcon.names.midnight' => 'ミッドナイト',
			'appIcon.names.ember' => 'エンバー',
			'appIcon.names.paper' => 'ペーパー',
			'appIcon.names.oled' => 'OLED',
			'appIcon.names.line' => 'ライン',
			'appIcon.names.ocean' => 'オーシャン',
			'appIcon.names.ultraviolet' => '紫外線',
			'appIcon.names.matcha' => '抹茶',
			'appIcon.names.sunset' => 'サンセット',
			'appIcon.names.gold' => 'ゴールド',
			'appIcon.names.titanium' => 'チタン',
			'appIcon.names.glass' => 'グラス',
			'appIcon.names.crt' => 'CRT',
			'appIcon.names.vhs' => 'VHS',
			'appIcon.names.synthwave' => 'シンセウェーブ',
			'appIcon.names.pixel' => 'ピクセル',
			'appIcon.names.neon' => 'ネオン',
			'appIcon.names.sticker' => 'ステッカー',
			'appIcon.names.ticket' => 'チケット',
			'appIcon.names.pop' => 'ポップ',
			'appIcon.names.strata' => 'ストラタ',
			'appIcon.names.facet' => 'ファセット',
			'appIcon.names.tilde' => 'ティルデ',
			'auth.plexQrSignIn' => 'QRコードでPlexにログイン',
			'auth.setUpWithPhone' => 'スマートフォンで設定',
			'auth.loadingRestoredData' => '復元したプロフィールと接続を読み込んでいます…',
			'auth.loadingRestoredDataFailed' => '復元したデータを読み込めませんでした。再試行するか、Lurokaを開き直してください。',
			'auth.connectTv' => 'テレビを接続',
			'auth.restoreEncryptedBackup' => '暗号化されたバックアップを復元',
			'auth.restoreCloudBackup' => 'クラウドバックアップを復元',
			'auth.saveEncryptedBackup' => '暗号化されたバックアップを保存',
			'auth.backupSaved' => 'バックアップを保存しました',
			'auth.createEncryptedBackup' => '暗号化されたバックアップを作成',
			'auth.confirmBackupPassword' => 'パスワードを確認',
			'auth.enterBackupPassword' => 'パスワードを入力してください。',
			'auth.confirmBackupPasswordError' => 'パスワードを入力し、確認してください。',
			'auth.restoreBackupAction' => '復元',
			'auth.backupCreateInstructions' => 'プロフィール、サーバーのログイン情報、ローカルの視聴データが含まれます。復元に必要なため、パスワードを安全に保管してください。',
			'auth.backupRestoreInstructions' => 'このバックアップの作成に使用したパスワードまたはクラウド復元コードを入力してください。復元には空のプロフィールデータベースが必要です。',
			'auth.backupCreateFailed' => '暗号化されたバックアップを作成できませんでした。',
			'auth.backupRestoreFailed' => 'バックアップを復元できませんでした。パスワードを確認し、空のインストールでお試しください。',
			'auth.recoveryCodeStep' => 'ステップ2/3：復元コードを保存',
			'auth.backupNotUploaded' => 'まだアップロードされていません。復元する前にステップ3を完了し、クラウドバックアップの作成完了を確認してください。',
			'auth.recoveryCodeSavedContinue' => 'コードを保存しました — 続行',
			'auth.recoveryCodeSaveFile' => 'コードをファイルに保存',
			'auth.recoveryCodeShowQr' => 'QRコードを表示',
			'auth.recoveryCodeHideQr' => 'QRコードを非表示',
			'auth.recoveryCopied' => '復元コードをコピーしました。他人に見られない場所に保存してください。',
			'auth.recoveryCopyFailed' => '復元コードをコピーできませんでした。',
			'auth.recoverySaveDialog' => '復元コードを安全に保存',
			'auth.recoverySaved' => '復元コードを保存しました。ファイルを他人に見られないようにしてください。',
			'auth.recoverySaveFailed' => '復元コードを保存できませんでした。代わりにコピーしてください。',
			'auth.cloudRestoreApplyFailed' => 'バックアップはダウンロードされましたが、この端末に復元できませんでした。再試行するか、サポートにお問い合わせください。',
			'auth.cloudBackupNotFound' => 'このコードに対応するクラウドバックアップが見つかりません。元の端末でステップ3を完了し、バックアップの作成完了を確認してください。そのバックアップ用に保存したコードを使用しているか確認してください。バックアップが期限切れか削除された可能性もあります。',
			'auth.cloudBackupConnectionFailed' => 'バックアップサービスに接続できませんでした。インターネット接続を確認して再試行してください。',
			'auth.cloudBackupInvalidFormat' => '復元コードまたはバックアップ形式を読み取れませんでした。コード全体を確認して再試行してください。',
			'auth.cloudClockError' => 'バックアップの期限と端末の時刻が一致しません。日付と時刻の自動設定を確認して再試行してください。',
			'auth.cloudServiceResponseError' => 'バックアップサービスから無効な応答がありました。後でもう一度お試しください。',
			'auth.cloudCodeInvalid' => '復元コードが不完全または無効です。lrb1- を含むコード全体を入力してください。',
			'auth.cloudContentsInvalid' => 'バックアップは見つかりましたが、このバージョンの Luroka では読み取れません。',
			'auth.recoveryQrPhoto' => '保存したバックアップのQR画像を選択',
			'auth.recoverySent' => 'コードを送信しました。テレビでバックアップを確認してください。',
			'auth.recoveryUseBrowser' => 'このブラウザで復元',
			'auth.cloudReview' => 'バックアップを確認',
			'auth.cloudIncludesConnections' => '保存済みの接続を含みます。',
			'auth.cloudEmptyTitle' => '空のインストールに復元',
			'auth.cloudEmptyBody' => 'クラウドバックアップは既存のプロフィールや接続と統合できません。空のインストールの開始画面で「クラウドバックアップを復元」を選び、復元コードを入力してください。',
			'auth.cloudServiceBusy' => 'バックアップサービスが混み合っています。少し待ってから再試行してください。',
			'auth.cloudStepChoose' => 'ステップ1/3：プロフィールを選択',
			'auth.cloudStepUpload' => 'ステップ3/3：バックアップをアップロード',
			'auth.cloudUploadUncertainTitle' => 'アップロード状態は不明です',
			'auth.cloudUploadUncertain' => 'アップロードを確認できませんでした。完了している可能性があります。復元コードを保管し、この画面から再試行して同じバックアップを確認してください。',
			'auth.cloudUploadFailedTitle' => 'バックアップは未アップロードです',
			'auth.cloudUploadFailed' => 'バックアップはアップロードされませんでした。選択内容を確認して再試行してください。',
			'auth.cloudBackupOpenFailed' => 'バックアップを開けませんでした。復元コードを確認して再試行してください。',
			'auth.cloudBackupSelectProfiles' => '含めるプロフィールを選択してください。バックアップはアップロード前に暗号化され、90日間利用できます。',
			'auth.cloudBackupIncludeLogins' => '保存済みのサーバーと連携サービスのログイン情報を含める',
			'auth.cloudBackupLoginsWarning' => '再接続しやすいよう、リンクされたPlexアカウントやその他の保存済みログイン情報を含めます。復元コードを持つ人はそれらを使用できる可能性があります。',
			'auth.cloudBackupNoLogins' => 'ログイン情報を含めない場合、復元後にサーバーへ再接続する必要があります。',
			'auth.pairingHttpPhoneTitle' => 'このサーバーでHTTPを使用しますか？',
			'auth.pairingHttpPhoneWarning' => 'サーバーのログイン情報とメディア通信は暗号化されません。ネットワーク上の第三者に読み取られる可能性があります。HTTPSを推奨します。Lurokaの転送は暗号化されたままです。',
			'auth.pairingHttpTvTitle' => '暗号化されていないサーバーを使用しますか？',
			'auth.pairingHttpTvWarning' => 'スマートフォンでHTTPが選択されました。このネットワーク上の第三者にテレビのアクセストークンやメディア通信を読み取られる可能性があります。信頼できるネットワークでのみ使用してください。HTTPSを推奨します。',
			'auth.pairingUseHttp' => 'HTTPを使用',
			'auth.pairingTvTitle' => 'スマートフォンでJellyfinまたはEmbyに接続',
			'auth.pairingIntegrationTitle' => ({required Object name}) => 'スマートフォンで ${name} を設定',
			'auth.pairingScanIntegration' => ({required Object section, required Object scan}) => 'スマートフォンで Luroka の設定 → ${section} → ${scan} を開きます。コードの有効期限は 5 分です。',
			'auth.pairingPhoneIntro' => 'リモコンで文字を入力せずにメディアサーバーや連携サービスを設定できます。テレビのコードを読み取り、数字を照合してください。',
			'auth.pairingIntegrationHint' => '設定はテレビ用に暗号化されています。テレビで内容を確認して設定を完了してください。',
			'auth.pairingFinishOnTv' => '接続情報を送信しました。テレビで設定を完了してください。',
			'auth.pairingUsernameOrEmail' => 'ユーザー名またはメールアドレス',
			'auth.pairingSeerrOptional' => 'URL のみ送る場合は、ログイン欄を両方とも空にしてください。',
			'auth.pairingIntegrationInvalid' => '入力内容を確認して、もう一度お試しください。',
			'auth.pairingSeerrHttpWarning' => 'テレビから暗号化されていない接続で Seerr のパスワードが送信されます。信頼できるネットワークでのみ続行してください。',
			'auth.pairingScanInvitation' => 'スマートフォンでスキャンしてください。招待は5分後に期限切れになります。',
			'auth.pairingWaitForPhone' => 'スマートフォンの接続を待っています…',
			'auth.pairingComparePhone' => 'このコードをスマートフォンのコードと比較してください：',
			'auth.pairingConfirmOnPhone' => 'コードが一致する場合は、スマートフォンで確認してください。',
			'auth.pairingAdultOnly' => 'ペアリングは大人のプロフィールからのみ利用できます。',
			'auth.pairingProfileChanged' => 'プロフィールへのアクセスが変更されたため、ペアリングをキャンセルしました。',
			'auth.pairingServiceUnavailable' => 'ペアリングサービスを利用できません。再試行するか、サーバーを手動で入力してください。',
			'auth.pairingExpired' => 'ペアリングの期限が切れたか、中断されました。最初からやり直してください。',
			'auth.pairingVerifyFailed' => 'サーバーとアカウントを確認できませんでした。ペアリングをやり直してください。',
			'auth.pairingScanOrPaste' => 'テレビのコードをスキャンするか、招待を貼り付けてください。',
			'auth.pairingScanTv' => 'テレビのコードをスキャン',
			'auth.pairingTvInvitation' => 'テレビの招待',
			'auth.pairingCheckTvCode' => ({required Object code}) => 'テレビに同じコードが表示されていることを確認してください：${code}',
			'auth.pairingCodesMatch' => 'コードが一致',
			'auth.recoveryCodeLabel' => '復元コード',
			'auth.recoveryCodeScan' => '復元コードをスキャン',
			'auth.pairingRecoveryInstructions' => '保存した復元コードをスキャンするか貼り付けてください。テレビ向けに暗号化されます。',
			'auth.pairingSendTv' => 'テレビに送信',
			'auth.pairingServerLoginHint' => 'サーバーにログインしてください。パスワードはLurokaではなく、そのサーバーに送信されます。',
			'auth.recoveryCodeWarning' => 'バックアップの復元または削除にはこのコードが必要です。コードを持つ人は誰でもバックアップにアクセスできます。紛失した場合、Lurokaでは復元できません。',
			'auth.recoveryCodePrivateFile' => 'コードは他人に見られない場所にのみコピーまたは保存してください。保存されたコードファイルは暗号化されません。',
			'auth.recoveryCodePhoneInstructions' => 'このコードのコピーを安全に保管してください。スマートフォンで復元するには、Lurokaのクラウドバックアップ復元を開き、復元コードのスキャンを選んでください。',
			'auth.signInWithPlex' => 'Plexでサインイン',
			'auth.showQRCode' => 'QRコードを表示',
			'auth.authenticate' => '認証',
			'auth.authenticationTimeout' => '認証がタイムアウトしました。もう一度お試しください。',
			'auth.scanQRToSignIn' => 'このQRコードをスキャンしてサインイン',
			'auth.waitingForAuth' => '認証を待っています…\nブラウザでサインインしてください。',
			'auth.useBrowser' => 'ブラウザを使用',
			'auth.or' => 'または',
			'auth.connectToMediaBrowser' => ({required Object product}) => '${product}に接続',
			'auth.quickConnect' => 'Quick Connect',
			'auth.useQuickConnect' => 'Quick Connect を使う',
			'auth.quickConnectInstructions' => 'JellyfinでQuick Connectを開き、このコードを入力してください。',
			'auth.quickConnectWaiting' => '承認を待っています…',
			'auth.quickConnectCancel' => 'キャンセル',
			'auth.quickConnectExpired' => 'Quick Connectの有効期限が切れました。もう一度お試しください。',
			'auth.localDataRecoveryRequired' => 'ローカルのサインイン情報と保留中の再生データを安全に復元できませんでした。もう一度サインインしてください。',
			'auth.pinCheckRejected' => 'Plex PINの確認が拒否されました',
			'common.cancel' => 'キャンセル',
			'common.save' => '保存',
			'common.close' => '閉じる',
			'common.clear' => 'クリア',
			'common.reset' => 'リセット',
			'common.later' => '後で',
			'common.submit' => '送信',
			'common.confirm' => '確認',
			'common.retry' => '再試行',
			'common.logout' => 'ログアウト',
			'common.unknown' => '不明',
			'common.refresh' => '更新',
			'common.yes' => 'はい',
			'common.no' => 'いいえ',
			'common.delete' => '削除',
			'common.edit' => '編集',
			'common.shuffle' => 'シャッフル',
			'common.addTo' => '追加先…',
			'common.createNew' => '新規作成',
			'common.connect' => '接続',
			'common.disconnect' => '切断',
			'common.play' => '再生',
			'common.pause' => '一時停止',
			'common.resume' => '再開',
			'common.error' => 'エラー',
			'common.search' => '検索',
			'common.home' => 'ホーム',
			'common.back' => '戻る',
			'common.settings' => '設定',
			'common.mute' => 'ミュート',
			'common.ok' => 'OK',
			'common.off' => 'オフ',
			'common.options' => 'オプション',
			'common.seasonNumber' => ({required Object number}) => 'シーズン${number}',
			'common.episodeNumberTitle' => ({required Object number, required Object title}) => 'エピソード${number} - ${title}',
			'common.chapterNumber' => ({required Object number}) => 'チャプター${number}',
			'common.reconnect' => '再接続',
			'common.viewAll' => 'すべて表示',
			'common.serversUnreachable' => 'サーバーに接続できません',
			'common.loading' => '読み込み中…',
			'common.fullscreen' => 'フルスクリーン',
			'common.exitFullscreen' => 'フルスクリーンを終了',
			'common.ratingSource.critic' => '批評家',
			'common.ratingSource.audience' => '観客',
			'common.ratingSource.imdb' => 'IMDb',
			'common.ratingSource.tmdb' => 'TMDB',
			'common.ratingSource.rottenTomatoes' => 'Rotten Tomatoes',
			'common.ratingSource.simkl' => 'Simkl',
			'common.ratingSource.mal' => 'MyAnimeList',
			'common.ratingSource.anilist' => 'AniList',
			'common.ratingSource.trakt' => 'Trakt',
			'common.ratingSource.rottenTomatoesCritic' => 'Rotten Tomatoes 批評家',
			'common.ratingSource.rottenTomatoesAudience' => 'Rotten Tomatoes 観客',
			'common.ratingSource.metacritic' => 'Metacritic',
			'common.ratingSource.letterboxd' => 'Letterboxd',
			'common.notAvailable' => 'N/A',
			'common.url' => 'URL',
			'common.letterKeys' => 'ABC',
			'common.mediaKind.movie' => '映画',
			'common.mediaKind.show' => 'テレビ番組',
			'common.mediaKind.season' => 'シーズン',
			'common.mediaKind.episode' => 'エピソード',
			'common.mediaKind.artist' => 'アーティスト',
			'common.mediaKind.album' => 'アルバム',
			'common.mediaKind.track' => '曲',
			'common.mediaKind.collection' => 'コレクション',
			'common.mediaKind.playlist' => 'プレイリスト',
			'common.mediaKind.clip' => 'クリップ',
			'common.mediaKind.photo' => '写真',
			'common.mediaKind.folder' => 'フォルダ',
			'common.stay' => '留まる',
			'common.exitApp' => '終了',
			'common.exitAppBody' => 'Lurokaを終了してもよろしいですか？',
			'tvHints.select' => '選択',
			'tvHints.browse' => '閲覧',
			'tvHints.back' => '戻る',
			'screens.licenses' => 'ライセンス',
			'screens.switchProfile' => 'プロフィール切替',
			'screens.subtitleStyling' => '字幕スタイル',
			'screens.mpvConfig' => 'mpv.conf',
			'screens.logs' => 'ログ',
			'mediaExtras.trailers' => '予告編',
			'mediaExtras.featurettes' => 'フィーチャレット',
			'mediaExtras.interviews' => 'インタビュー',
			'mediaExtras.deletedScenes' => '削除されたシーン',
			'mediaExtras.behindTheScenes' => 'メイキング',
			'mediaExtras.scenesAndClips' => 'シーン＆クリップ',
			'mediaExtras.other' => 'その他の特典',
			'update.available' => 'アップデート利用可能',
			'update.versionAvailable' => ({required Object version}) => 'バージョン ${version} が利用可能です',
			'update.currentVersion' => ({required Object version}) => '現在: ${version}',
			'update.skipVersion' => 'このバージョンをスキップ',
			'update.viewRelease' => 'リリースを表示',
			'update.latestVersion' => '最新バージョンです',
			'update.checkFailed' => 'アップデートの確認に失敗しました',
			'supporter.title' => 'Luroka Supporter',
			'supporter.intro' => '一回きりの購入でLurokaの開発を支援し、外観特典をアンロックできます：',
			'supporter.presetThemes' => 'プリセットテーマ',
			'supporter.presetThemesDescription' => 'Ember、Glacier、Forest、Plum、Paper',
			'supporter.customTheme' => 'カスタムテーマ',
			'supporter.customThemeDescription' => 'すべての色を自分で選択',
			'supporter.appIcons' => 'アプリアイコン',
			'supporter.appIconsDescription' => '代替のLurokaアイコンを選択',
			'supporter.buy' => ({required Object price}) => '${price}で購入',
			'supporter.loadingPrice' => '価格を読み込み中…',
			'supporter.restore' => '購入を復元',
			'supporter.pending' => '購入が支払いまたは承認待ちです。ストアが完了するとすぐに特典がアンロックされます。',
			'supporter.thankYouTitle' => 'Lurokaのサポートありがとうございます',
			'supporter.thankYouBody' => 'Supporter特典がアンロックされました。',
			'supporter.tileSubtitle' => '一回きりの購入でテーマとアプリアイコンをアンロック',
			'supporter.tileSubtitleThemesOnly' => '一回きりの購入でテーマをアンロック',
			'supporter.tileUnlocked' => 'サポートありがとうございます',
			'supporter.errors.storeUnavailable' => '購入は利用できません。ストアにサインインしていること、このデバイスで購入が許可されていることを確認してください。',
			'supporter.errors.productNotFound' => 'Supporter購入は現在ストアで利用できません。',
			'supporter.errors.productQueryFailed' => '価格を読み込めませんでした。接続を確認してもう一度お試しください。',
			'supporter.errors.purchaseFailed' => '購入が完了しませんでした。もう一度お試しください。',
			'supporter.errors.restoreFailed' => '購入を復元するためにストアに接続できませんでした。もう一度お試しください。',
			'supporter.errors.nothingToRestore' => 'このストアアカウントにSupporter購入は見つかりませんでした。',
			'settings.title' => '設定',
			'settings.supportDeveloper' => 'Lurokaを支援',
			'settings.supportDeveloperDescription' => 'Liberapayで寄付して開発を支援',
			'settings.language' => '言語',
			'settings.theme' => 'テーマ',
			'settings.appearance' => '外観',
			'settings.videoPlayback' => '動画再生',
			'settings.videoPlaybackDescription' => '再生動作を設定',
			'settings.advanced' => '詳細',
			'settings.episodePosterMode' => 'エピソードポスタースタイル',
			'settings.seriesPoster' => 'シリーズポスター',
			'settings.seasonPoster' => 'シーズンポスター',
			'settings.episodeThumbnail' => 'サムネイル',
			'settings.homeHeroSize' => 'カルーセルサイズ',
			'settings.homeHeroSizeSmall' => '小',
			'settings.homeHeroSizeMedium' => '中',
			'settings.homeHeroSizeLarge' => '大',
			'settings.secondsLabel' => '秒',
			'settings.minutesLabel' => '分',
			'settings.secondsShort' => '秒',
			'settings.minutesShort' => '分',
			'settings.durationHint' => ({required Object min, required Object max}) => '時間を入力 (${min}-${max})',
			'settings.systemTheme' => 'システム',
			'settings.lightTheme' => 'フロスト',
			'settings.darkTheme' => 'グラファイト',
			'settings.oledTheme' => 'OLED',
			'settings.libraryDensity' => 'ライブラリの密度',
			'settings.desktopTextSize' => 'Text size',
			'settings.displayScale' => '表示スケール',
			'settings.compact' => 'コンパクト',
			'settings.comfortable' => 'ゆったり',
			'settings.gridSpacing' => 'グリッド間隔',
			'settings.gridSpacingTight' => '密',
			'settings.gridSpacingNormal' => '標準',
			'settings.gridSpacingSpacious' => 'ゆったり',
			'settings.tvCornerSpotlightBackdrop' => '画面隅の注目コンテンツ背景',
			'settings.tvCornerSpotlightBackdropDescription' => '画面全体ではなく、右上隅に注目コンテンツのアートワークを表示します',
			'settings.viewMode' => '表示モード',
			'settings.gridView' => 'グリッド',
			'settings.listView' => 'リスト',
			'settings.continueWatchingAction' => '視聴中の操作',
			'settings.continueWatchingPlay' => '再生',
			'settings.continueWatchingDetails' => '詳細を開く',
			'settings.episodeAction' => 'エピソードの操作',
			'settings.episodePlay' => '再生',
			'settings.episodeDetails' => '詳細を開く',
			'settings.useGlobalHubs' => 'ホームレイアウトを使用',
			'settings.useGlobalHubsDescription' => '統合ホームハブを表示します。オフの場合はライブラリのおすすめを使用します。',
			'settings.showServerNameOnHubs' => 'ハブにサーバー名を表示',
			'settings.showServerNameOnHubsDescription' => 'ハブのタイトルに常にサーバー名を表示します。',
			'settings.groupLibrariesByServer' => 'サーバーごとにライブラリをグループ化',
			'settings.groupLibrariesByServerDescription' => 'サイドバーのライブラリをメディアサーバーごとにまとめます。',
			'settings.alwaysKeepSidebarOpen' => 'サイドバーを常に開いておく',
			'settings.alwaysKeepSidebarOpenDescription' => 'サイドバーを展開したままにし、コンテンツ領域を幅に合わせて調整します',
			'settings.showUnwatchedCount' => '未視聴数を表示',
			'settings.showUnwatchedCountDescription' => '番組とシーズンに未視聴エピソード数を表示',
			'settings.showWatchedIndicators' => '視聴済みマークを表示',
			'settings.showWatchedIndicatorsDescription' => '視聴済みの映画、番組、エピソードにチェックマークを表示します',
			'settings.showEpisodeNumberOnCards' => 'カードにエピソード番号を表示',
			'settings.showEpisodeNumberOnCardsDescription' => 'エピソードカードにシーズン番号とエピソード番号を表示します',
			'settings.showSeasonPostersOnTabs' => 'タブにシーズンポスターを表示',
			'settings.showSeasonPostersOnTabsDescription' => '各シーズンのポスターをタブの上に表示します',
			'settings.tvFullCardLayout' => 'フルTVカード',
			'settings.tvFullCardLayoutDescription' => 'TVカードを画像のみで表示し、出演者名を重ねて表示します',
			'settings.focusGlow' => 'フォーカス時の光彩',
			'settings.focusGlowDescription' => 'フォーカス中のカードの周りに柔らかい光彩を表示します',
			'settings.visualEffects' => '視覚効果',
			'settings.visualEffectsAuto' => '自動',
			'settings.visualEffectsAutoDescription' => '低性能なデバイスでは効果を自動的に減らします',
			'settings.visualEffectsFull' => 'フル',
			'settings.visualEffectsReduced' => '軽減',
			'settings.visualEffectsReducedDescription' => 'アニメーションを減らし、低解像度のアートワークを使用します',
			'settings.hideSpoilers' => '未視聴エピソードのネタバレを非表示',
			'settings.hideSpoilersDescription' => '未視聴エピソードのサムネイルと説明をぼかします',
			'settings.playerBackend' => 'プレーヤーバックエンド',
			'settings.playerBackendDescription' => 'mpvはより多くのフォーマットに対応し、より多くの機能を提供します — 推奨。再生が失敗したりコマ落ちする場合はExoPlayerが役立ちます。',
			'settings.exoPlayer' => 'ExoPlayer',
			'settings.mpv' => 'mpv',
			'settings.hardwareDecoding' => 'ハードウェアデコード',
			'settings.hardwareDecodingDescription' => '利用可能な場合にハードウェアアクセラレーションを使用',
			'settings.playbackBuffer' => '再生バッファー',
			'settings.playbackBufferAuto' => '自動（推奨）',
			'settings.playbackBufferLarge' => '大',
			'settings.playbackBufferExtraLarge' => '特大',
			'settings.playbackBufferDescription' => '不安定な接続に備えてより多くのバッファーを使用します。バッファーサイズによっても制限されます。',
			'settings.defaultQualityTitle' => 'デフォルト画質',
			'settings.streamingQualityOriginalHint' => '保存されたままの状態で再生 — 最高品質、最も帯域幅を使用',
			'settings.cellularQualityTitle' => 'モバイルデータ通信時のデフォルト画質',
			'settings.cellularQualitySameAsDefault' => 'デフォルト画質と同じ',
			'settings.directPlayCoveredQuality' => '小さい動画をオリジナル画質で再生',
			_ => null,
		} ?? switch (path) {
			'settings.directPlayCoveredQualityDescription' => '画質制限内の動画はトランスコードせずにダイレクト再生します',
			'settings.videoCodecs' => 'ビデオコーデック',
			'settings.videoCodecsDescription' => 'チェックを外したコーデックはサーバーがトランスコードします',
			'settings.videoCodecsAlwaysAccepted' => '常に許可',
			'settings.musicQualityTitle' => '音楽の音質',
			'settings.subtitleStyling' => '字幕スタイル',
			'settings.subtitleStylingDescription' => '字幕の外観をカスタマイズ',
			'settings.smallSkipDuration' => '短いスキップ時間',
			'settings.largeSkipDuration' => '長いスキップ時間',
			'settings.rewindOnResume' => '再開時に巻き戻し',
			'settings.secondsUnit' => ({required Object seconds}) => '${seconds}秒',
			'settings.defaultSleepTimer' => 'デフォルトスリープタイマー',
			'settings.automaticPauseScreen' => '一時停止画面の自動表示',
			'settings.pauseAdaptive' => '自動切り替え',
			'settings.pauseMinimal' => 'シンプル',
			'settings.cinematicPauseScreen' => 'シネマ風の一時停止画面',
			'settings.cinematicPauseScreenDescription' => 'テレビで一時停止後に作品の詳細を表示',
			'settings.minutesUnit' => ({required Object minutes}) => '${minutes}分',
			'settings.rememberTrackSelections' => '番組/映画ごとにトラック選択を記憶',
			'settings.rememberTrackSelectionsDescription' => 'タイトルごとに音声と字幕の選択を記憶します',
			'settings.rememberTrackSelectionsBackendRule' => 'Plexはファイルごとに選択をサーバーに保存します。Jellyfinはアカウントの「選択を記憶」も有効にします。Embyはサポートされていません',
			'settings.followServerTrackSelections' => 'サーバーのエピソードごとのトラック選択を使用',
			'settings.followServerTrackSelectionsDescription' => 'エピソード切り替え時に、現在の選択を引き継ぐ代わりにサーバーで選択された音声と字幕を適用します',
			'settings.resumeMusicOnLaunch' => '音楽セッションを記憶',
			'settings.resumeMusicOnLaunchDescription' => 'アプリ起動時に最後の曲を停止位置で一時停止のまま開きます',
			'settings.showChapterMarkersOnTimeline' => 'シークバーにチャプターマーカーを表示',
			'settings.showChapterMarkersOnTimelineDescription' => 'チャプターの境界でシークバーを区切る',
			'settings.specialsOrdering' => 'エピソード順にスペシャルを表示',
			'settings.specialsOrderingDescription' => 'シリーズの視聴順でスペシャルを再生する位置',
			'settings.specialsOrderingServer' => 'サーバーの順序に従う',
			'settings.specialsOrderingAirDate' => '放送日順に挿入',
			'settings.specialsOrderingLast' => '通常シーズンの後',
			'settings.clickVideoTogglesPlayback' => '動画クリックで再生/一時停止を切替',
			'settings.clickVideoTogglesPlaybackDescription' => 'コントロール表示ではなく、動画クリックで再生/一時停止します。',
			'settings.videoPlayerControls' => '動画プレーヤーコントロール',
			'settings.keyboardShortcuts' => 'キーボードショートカット',
			'settings.keyboardShortcutsDescription' => 'キーボードショートカットをカスタマイズ',
			'settings.videoPlayerNavigation' => '動画プレーヤーナビゲーション',
			'settings.videoPlayerNavigationDescription' => '矢印キーで動画プレーヤーコントロールを操作',
			'settings.watchTogetherRelay' => '一緒に視聴リレーサーバー',
			'settings.watchTogetherRelayDescription' => '自分のリレーを設定しない限り、公開Open Watch Partyリレーを使用します',
			'settings.watchTogetherRelayHint' => 'https://my-relay.example.com',
			'settings.watchTogetherRelayInvalid' => '有効なHTTPまたはHTTPSのリレーサーバーURLを入力してください。',
			'settings.crashReporting' => 'クラッシュレポート',
			'settings.crashReportingDescription' => 'アプリの改善に役立つクラッシュレポートを送信',
			'settings.debugLogging' => 'デバッグログ',
			'settings.debugLoggingDescription' => 'トラブルシューティング用の詳細なログを有効化',
			'settings.viewLogs' => 'ログを表示',
			'settings.viewLogsDescription' => 'アプリケーションログを表示',
			'settings.clearImageCache' => '画像キャッシュをクリア',
			'settings.clearImageCacheDescription' => 'キャッシュされたアートワークとサムネイルをクリアします。再度ダウンロードされるまで画像の読み込みが遅くなる場合があります。',
			'settings.clearImageCacheSuccess' => '画像キャッシュを正常にクリアしました',
			'settings.resetSettings' => '設定をリセット',
			'settings.resetSettingsDescription' => '設定を既定に戻します。元に戻せません。',
			'settings.resetSettingsSuccess' => '設定を正常にリセットしました',
			'settings.backup' => 'バックアップ',
			'settings.exportSettings' => '設定をエクスポート',
			'settings.exportSettingsDescription' => '設定をファイルに保存',
			'settings.exportSettingsSuccess' => '設定をエクスポートしました',
			'settings.importSettings' => '設定をインポート',
			'settings.importSettingsDescription' => 'ファイルから設定を復元',
			'settings.importSettingsConfirm' => '現在の設定を置き換えます。続行しますか？',
			'settings.importSettingsSuccess' => '設定をインポートしました',
			'settings.importSettingsInvalidFile' => 'このファイルは有効なLurokaの設定エクスポートではありません',
			'settings.importSettingsNoUser' => '設定をインポートする前にサインインしてください',
			'settings.shortcutsReset' => 'ショートカットをデフォルトにリセットしました',
			'settings.resetShortcutsConfirm' => 'カスタムショートカットがデフォルトに置き換えられます。続行しますか？',
			'settings.about' => 'アプリについて',
			'settings.aboutDescription' => 'アプリ情報とライセンス',
			'settings.updates' => 'アップデート',
			'settings.updateAvailable' => 'アップデート利用可能',
			'settings.checkForUpdates' => 'アップデートを確認',
			'settings.autoCheckUpdatesOnStartup' => '起動時にアップデートを自動的に確認',
			'settings.autoCheckUpdatesOnStartupDescription' => '起動時にアップデートがある場合は通知します',
			'settings.validationErrorEnterNumber' => '有効な数値を入力してください',
			'settings.validationErrorDuration' => ({required Object min, required Object max, required Object unit}) => '時間は${min}から${max} ${unit}の間である必要があります',
			'settings.shortcutAlreadyAssigned' => ({required Object action}) => 'ショートカットは既に${action}に割り当てられています',
			'settings.shortcutUpdated' => ({required Object action}) => '${action}のショートカットを更新しました',
			'settings.saveFailed' => '変更を保存できませんでした。もう一度お試しください。',
			'settings.autoPlayAndSkip' => '自動再生とスキップ',
			'settings.autoPlayNextEpisode' => '次のエピソードを自動再生',
			'settings.autoPlayNextEpisodeDescription' => 'エピソードが終了すると、次のエピソードを自動的に再生します',
			'settings.shuffleStartsFromBeginning' => 'シャッフルは最初から再生',
			'settings.shuffleStartsFromBeginningDescription' => 'シャッフル時に各エピソードを再開位置ではなく最初から再生します',
			'settings.playNextCountdown' => '次回再生のカウントダウン',
			'settings.playNextCountdownImmediate' => 'すぐに再生',
			'settings.skipIntroMode' => 'イントロをスキップ',
			'settings.skipIntroModeOffDescription' => 'スキップボタンなしでイントロを通常どおり再生します',
			'settings.skipIntroModeButtonDescription' => 'イントロ開始時にスキップボタンを表示します',
			'settings.skipIntroModeAutoDescription' => '下記の遅延後にイントロを自動的にスキップします',
			'settings.skipCreditsMode' => 'クレジットをスキップ',
			'settings.skipCreditsModeOffDescription' => 'スキップボタンなしでクレジットを通常どおり再生します',
			'settings.skipCreditsModeButtonDescription' => 'クレジット開始時にスキップボタンを表示します',
			'settings.skipCreditsModeAutoDescription' => 'クレジットを自動的にスキップして次のエピソードを再生します',
			'settings.skipMarkerModeOff' => 'オフ',
			'settings.skipMarkerModeButton' => 'ボタンを表示',
			'settings.skipMarkerModeAuto' => '自動',
			'settings.forceSkipMarkerFallback' => 'フォールバックマーカーを強制',
			'settings.forceSkipMarkerFallbackDescription' => 'Plexにマーカーがある場合でもチャプタータイトルのパターンを使用します',
			'settings.autoSkipDelay' => '自動スキップの遅延',
			'settings.autoSkipDelayDescription' => ({required Object seconds}) => '自動スキップまで${seconds}秒待機',
			'settings.introPattern' => 'イントロマーカーパターン',
			'settings.introPatternDescription' => 'チャプタータイトルのイントロマーカーに一致する正規表現パターン',
			'settings.creditsPattern' => 'クレジットマーカーパターン',
			'settings.creditsPatternDescription' => 'チャプタータイトルのクレジットマーカーに一致する正規表現パターン',
			'settings.invalidRegex' => '無効な正規表現',
			'settings.regex' => '正規表現',
			'settings.downloads' => 'ダウンロード',
			'settings.downloadLocationDescription' => 'ダウンロードコンテンツの保存場所を選択',
			'settings.downloadLocationDefault' => 'デフォルト（アプリストレージ）',
			'settings.downloadLocationCustom' => 'カスタムの場所',
			'settings.selectFolder' => 'フォルダを選択',
			'settings.resetToDefault' => 'デフォルトに戻す',
			'settings.currentPath' => ({required Object path}) => '現在: ${path}',
			'settings.downloadLocationChanged' => 'ダウンロード場所を変更しました',
			'settings.downloadLocationReset' => 'ダウンロード場所をデフォルトにリセットしました',
			'settings.downloadLocationInvalid' => '選択したフォルダは書き込みできません',
			'settings.downloadLocationPickerUnavailable' => 'このデバイスではフォルダを選択できません',
			'settings.downloadOnWifiOnly' => 'Wi-Fi接続時のみダウンロード',
			'settings.downloadOnWifiOnlyDescription' => 'モバイルデータ通信中のダウンロードを防ぎます',
			'settings.downloadWifiScope' => 'このデバイス上のすべてのプロファイルとダウンロードに適用されます。',
			'settings.autoRemoveWatchedDownloads' => '視聴済みダウンロードの自動削除',
			'settings.autoRemoveWatchedDownloadsDescription' => '視聴済みのダウンロードを自動削除します',
			'settings.cellularDownloadBlocked' => 'モバイルデータ通信中はダウンロードできません。Wi-Fiを使用するか、設定を変更してください。',
			'settings.maxVolume' => '最大音量',
			'settings.maxVolumeDescription' => '静かなメディアに対して100%以上の音量ブーストを許可',
			'settings.maxVolumePercent' => ({required Object percent}) => '${percent}%',
			'settings.discordRichPresence' => 'Discordのリッチプレゼンス',
			'settings.discordRichPresenceDescription' => 'Discordで視聴中の内容を表示',
			'settings.services' => 'サービス',
			'settings.servicesDescription' => 'Trakt、MyAnimeList、Seerrなどを接続',
			'settings.manageLibrariesDescription' => 'ライブラリを並べ替えたり非表示にしたりできます',
			'settings.companionRemoteServer' => 'コンパニオンリモートサーバー',
			'settings.companionRemoteServerDescription' => 'ネットワーク上のモバイルデバイスからこのアプリを操作できるようにする',
			'settings.companionRemoteServerStartFailed' => 'コンパニオンリモートサーバーを開始できませんでした',
			'settings.companionRemoteServerStopFailed' => 'コンパニオンリモートサーバーを停止できませんでした',
			'settings.autoPip' => '自動ピクチャーインピクチャー',
			'settings.autoPipDescription' => '再生中にアプリを離れると、自動的にピクチャーインピクチャーに切り替えます',
			'settings.matchContentFrameRate' => 'コンテンツのフレームレートに合わせる',
			'settings.matchContentFrameRateDescription' => '表示のリフレッシュレートを動画コンテンツに合わせます',
			'settings.matchContentResolution' => 'コンテンツの解像度に合わせる',
			'settings.matchContentResolutionDescription' => 'テレビ側でアップスケーリングを処理できるよう、ディスプレイを映像本来の解像度に切り替えます。再生中はメニューや字幕もアップスケールされます',
			'settings.matchRefreshRate' => 'リフレッシュレートを合わせる',
			'settings.matchRefreshRateDescription' => '全画面時に表示のリフレッシュレートを合わせます',
			'settings.matchDynamicRange' => 'ダイナミックレンジを合わせる',
			'settings.matchDynamicRangeDescription' => 'HDRコンテンツではHDRに切り替え、その後SDRに戻します',
			'settings.displaySwitchDelay' => 'ディスプレイ切り替え遅延',
			'settings.tunneledPlayback' => 'トンネル再生',
			'settings.tunneledPlaybackDescription' => '動画トンネリングを使用します。HDR再生で画面が黒くなる場合や動きがカクつく場合は無効にしてください。',
			'settings.audioPassthrough' => 'オーディオパススルー',
			'settings.audioPassthroughDescription' => 'Dolby/DTS音声を再エンコードせずにレシーバーやテレビに送り、サラウンドを維持します。音が出ない場合は無効にしてください。',
			'settings.audioPassthroughDescriptionApple' => 'Dolby Atmosを含むDolby Digital PlusにはApple標準のDolbyデコーダーを使用します。DTSとTrueHDは引き続きマルチチャンネルPCMで再生されます。音が出ない場合は無効にしてください。',
			'settings.audioPassthroughDescriptionAppleSpatial' => 'AppleのネイティブDolbyデコーダーをDolby Digital Plus（Atmosを含む）に使用します。iOS、iPadOS、tvOS 26以降では、TrueHD AtmosとDTS:Xが空間オーディオで再生されます。その他のDTSおよびTrueHDトラックはマルチチャンネルPCMで再生されます。音声がない場合はオフにしてください。',
			'settings.audioPassthroughOverriddenByNormalization' => 'ラウドネス正規化がオンの間はオフ',
			'settings.audioChannelLimit' => 'オーディオチャンネル',
			'settings.audioChannelLimitDescription' => 'すべてのチャンネルを再生できないスピーカー、ヘッドホン、HDMIセットアップ向けに、デコードしたオーディオをダウンミックスします',
			'settings.audioChannelLimitOriginal' => 'オリジナル',
			'settings.audioChannelLimitOriginalDescription' => 'トラックのすべてのチャンネルを再生',
			'settings.audioChannelLimitSurround51' => '5.1まで',
			'settings.audioChannelLimitSurround51Description' => '5.1 PCMしか受け付けないTVやレシーバー向けに7.1を5.1にダウンミックスします。パススルーには影響しません。',
			'settings.audioChannelLimitStereo' => 'ステレオ',
			'settings.audioChannelLimitStereoDescription' => 'ステレオスピーカーやヘッドホン向けに2チャンネルにダウンミックスします。パススルーがオフになります。',
			'settings.downmixCenterBoost' => 'センターチャンネルブースト',
			'settings.downmixCenterBoostValue' => ({required Object db}) => '${db} dB',
			'settings.downmixCenterBoostLabel' => 'ブースト (dB)',
			'settings.downmixCenterBoostShort' => 'dB',
			'settings.audioDownmixNormalize' => 'ダウンミックス時の音量正規化',
			'settings.audioDownmixNormalizeDescription' => 'クリッピングを防ぐためにミックス音量を下げます。オフにすると元の音量を維持します（大音量シーンで歪む場合があります）。',
			'settings.dvConversionMode' => 'Dolby Vision 変換',
			'settings.dvConversionModeDescription' => 'Dolby Vision Profile 7 ファイルの処理方法を選択します。',
			'settings.dvConversionAuto' => '自動',
			'settings.dvConversionNative' => 'ネイティブ / 無効',
			'settings.dvConversionDv81' => 'P7 → P8.1',
			'settings.dvConversionHevcStrip' => 'P7 → HEVC',
			'settings.dvConversionAutoDescription' => 'デバイスの機能検出と通常のフォールバック動作を使用します',
			'settings.dvConversionNativeDescription' => 'ネイティブ DV7 を強制し、DV 変換の再試行を抑制します',
			'settings.dvConversionDv81Description' => 'Dolby Vision プロファイル 8.1 へのインライン RPU 変換を強制します',
			'settings.dvConversionHevcStripDescription' => 'Dolby Vision の RPU/EL レイヤーを削除し、通常の HEVC として扱います',
			'settings.disableDolbyVision' => 'Dolby Vision を無効にする',
			'settings.disableDolbyVisionDescription' => 'ファイルに HDR10 または HLG レイヤーがある場合は、Dolby Vision の代わりにそれを再生します',
			'settings.hdrSdrConversion' => 'HDRからSDRへの変換',
			'settings.hdrSdrConversionDescription' => 'ディスプレイがHDRを表示できないときに、HDR映像を何で変換するかを選択します。',
			'settings.hdrSdrConversionAuto' => '自動',
			'settings.hdrSdrConversionAutoDescription' => 'Android 9以降はデバイス、それより前のバージョンではプレーヤー',
			'settings.hdrSdrConversionDevice' => 'デバイス',
			'settings.hdrSdrConversionDeviceDescription' => 'デバイスの映像ハードウェアで変換します。最も高速ですが、色はデバイスによって異なります',
			'settings.hdrSdrConversionPlayer' => 'プレーヤー',
			'settings.hdrSdrConversionPlayerDescription' => 'プレーヤーで変換します。色は一定ですが、低価格なTVボックスでは4Kがカクつくことがあります',
			'settings.deinterlace' => 'デインターレース',
			'settings.deinterlaceDescription' => 'インターレース映像のくし型ノイズを除去します（mpvプレーヤーのみ）',
			'settings.deinterlaceOff' => 'オフ',
			'settings.deinterlaceOffDescription' => 'インターレース解除されたビデオをそのまま表示',
			'settings.deinterlaceVideo' => 'ビデオ',
			'settings.deinterlaceVideoDescription' => '各フィールドをフルフレームに変換します。スポーツ、ニュース、コンサートなどTV向けに撮影されたビデオ向け',
			'settings.deinterlaceFilm' => 'フィルム',
			'settings.deinterlaceFilmDescription' => 'NTSC DVDで一般的な29.97 fpsにテレシネされた映画やアニメーションのオリジナルフレームを復元します。TV向けに撮影されたビデオはコマ落ちします。Live TVはビデオを使用',
			'settings.requireProfileSelectionOnOpen' => 'アプリ起動時にプロフィールを確認',
			'settings.requireProfileSelectionOnOpenDescription' => 'アプリを開くたびにプロフィール選択を表示',
			'settings.forceTvMode' => 'TVモードを強制',
			'settings.forceTvModeKeepTitle' => 'TVレイアウトを保持しますか？',
			'settings.forceTvModeKeepBody' => ({required Object seconds}) => 'TVレイアウトはリモコン用に設計されています。${seconds}秒後に通常レイアウトに戻ります。',
			'settings.forceTvModeKeepConfirm' => 'TVレイアウトを保持',
			'settings.forceTvModeReverted' => 'TVレイアウトを元に戻しました',
			'settings.forceTvModeDescription' => 'TVレイアウトを強制します。自動検出しないデバイス向けです。再起動が必要です。',
			'settings.classicDesktopLayout' => 'クラシックなデスクトップレイアウト',
			'settings.classicDesktopLayoutDescription' => 'TVレイアウトの代わりにサイドナビゲーション付きデスクトップレイアウトを使用',
			'settings.startInFullscreen' => '全画面表示で起動',
			'settings.startInFullscreenDescription' => '起動時にLurokaを全画面モードで開きます',
			'settings.exitFullscreenOnPlayerClose' => 'プレイヤーを閉じたときに全画面を終了',
			'settings.exitFullscreenOnPlayerCloseDescription' => 'ビデオプレイヤーを閉じたときに自動的に全画面モードを終了します',
			'settings.autoHidePerformanceOverlay' => 'パフォーマンスオーバーレイを自動非表示',
			'settings.autoHidePerformanceOverlayDescription' => '再生コントロールと一緒にパフォーマンスオーバーレイをフェードする',
			'settings.showNavBarLabels' => 'ナビゲーションバーのラベルを表示',
			'settings.showNavBarLabelsDescription' => 'ナビゲーションバーのアイコンの下にテキストラベルを表示',
			'settings.startupSection' => '起動時のセクション',
			'settings.showExploreTab' => '「探す」タブを表示',
			'settings.showExploreTabDescription' => 'Plex Discoverと接続済みのトラッカーのコンテンツを「探す」タブに表示します',
			'settings.liveTvDefaultFavorites' => 'お気に入りチャンネルをデフォルトに',
			'settings.liveTvDefaultFavoritesDescription' => 'ライブTVを開いたときにお気に入りチャンネルのみ表示',
			'settings.general' => '一般',
			'settings.generalDescription' => '言語、起動、ウィンドウの動作',
			'settings.languageAndRegion' => '言語と地域',
			'settings.startup' => '起動',
			'settings.display' => 'ディスプレイ',
			'settings.libraryAndCards' => 'ライブラリ＆カード',
			'settings.homeScreen' => 'ホーム画面',
			'settings.navigation' => 'ナビゲーション',
			'settings.window' => 'ウィンドウ',
			'settings.liveTv' => 'ライブTV',
			'settings.player' => 'プレーヤー',
			'settings.videoAndDisplay' => '映像とディスプレイ',
			'settings.audio' => '音声',
			'settings.quality' => '画質',
			'settings.subtitles' => '字幕',
			'settings.seekAndTiming' => 'シークとタイミング',
			'settings.behavior' => '動作',
			'settings.gestures' => 'ジェスチャー',
			'settings.gestureBrightnessSwipe' => '明るさスワイプ',
			'settings.gestureBrightnessSwipeDescription' => '左端を上下にスワイプして明るさを調整します',
			'settings.gestureVolumeSwipe' => '音量スワイプ',
			'settings.gestureVolumeSwipeDescription' => '右端を上下にスワイプして音量を調整します',
			'settings.gesturePinchToZoom' => 'ピンチでズーム',
			'settings.gesturePinchToZoomDescription' => '動画をピンチしてズームイン・アウト',
			'settings.rememberBrightnessLevel' => '明るさを記憶',
			'settings.rememberBrightnessLevelDescription' => '前回スワイプで設定した明るさで再生を開始します',
			'settings.controls' => 'コントロール',
			'settings.rememberPlayerChanges' => 'プレーヤーの変更を記憶',
			'settings.rememberPlayerChangesDescription' => '再生中に行った変更を保存し、再適用する場所',
			'settings.scopePlaybackSpeed' => '再生速度',
			'settings.scopeShaderPreset' => 'シェーダープリセット',
			'settings.scopeAspectRatio' => 'アスペクト比',
			'settings.scopeSyncOffsets' => '音声と字幕の同期',
			'settings.playerScopeOff' => '保存しない',
			'settings.playerScopeGlobal' => 'すべて',
			'settings.playerScopeLibrary' => 'ライブラリごと',
			'settings.playerScopeTitle' => '作品ごと',
			'settings.exportDialogTitle' => 'Lurokaの設定をエクスポート',
			'settings.velvetHourTheme' => 'ベルベットアワー',
			'settings.backdropBrightness' => '背景の明るさ',
			'settings.backdropBrightnessDescription' => 'ホームと作品ページの画像に重ねる暗さを調整します。初期値は100%です。',
			'settings.showEarlyNextEpisode' => 'エピソードが終わる前に次のエピソードを表示',
			'settings.showEarlyNextEpisodeDescription' => 'クレジット中または最後の30秒に次のエピソードを表示します。',
			'themeEditor.builtIn' => '内蔵',
			'themeEditor.presets' => 'プリセット',
			'themeEditor.custom' => 'カスタム',
			'themeEditor.customEmpty' => 'まだ作成されていません',
			'themeEditor.editCustom' => 'カスタムテーマを編集',
			'themeEditor.editCustomDescription' => 'すべての色を自分で選択します',
			'themeEditor.locked' => 'Supporterでロック解除',
			'themeEditor.savedLocked' => '保存済み — Supporterでロック解除',
			'themeEditor.title' => 'カスタムテーマ',
			'themeEditor.startFrom' => '開始テーマ',
			'themeEditor.startFromDescription' => '別のテーマからすべての色をコピー',
			'themeEditor.colors' => 'カラー',
			'themeEditor.preview' => 'プレビュー',
			'themeEditor.slots.bg' => '背景',
			'themeEditor.slots.surface' => 'サーフェス',
			'themeEditor.slots.outline' => '輪郭',
			'themeEditor.slots.text' => 'テキスト',
			'themeEditor.slots.textMuted' => '補助テキスト',
			'themeEditor.slots.accent' => 'アクセント',
			'themeEditor.opacity' => '不透明度',
			'themeEditor.hexHint' => '#RRGGBB または #AARRGGBB',
			'themeEditor.fromOtherThemes' => '他のテーマから',
			'themeEditor.swatchLabel' => ({required Object theme, required Object color}) => '${theme} ${color}',
			'themeEditor.contrast.textOnBg' => '背景上のテキスト',
			'themeEditor.contrast.textOnSurface' => 'サーフェス上のテキスト',
			'themeEditor.contrast.textMutedOnBg' => '背景上の補助テキスト',
			'themeEditor.contrast.textMutedOnSurface' => 'サーフェス上の補助テキスト',
			'themeEditor.contrast.accentOnBg' => '背景上のアクセント',
			'themeEditor.contrast.accentOnSurface' => 'サーフェス上のアクセント',
			'themeEditor.contrast.labelOnAccent' => 'アクセント上のボタンラベル',
			'themeEditor.lowContrast' => ({required Object pair, required Object ratio, required Object minimum}) => '${pair}: ${ratio}:1、推奨の${minimum}:1を下回っています',
			'themeEditor.discardTitle' => '変更を破棄しますか？',
			'themeEditor.discardMessage' => '保存されていないカラー変更は失われます。',
			'themeEditor.discard' => '破棄',
			'themeEditor.previewCardTitle' => ({required Object number}) => 'エピソード${number}',
			'themeEditor.previewCardSubtitle' => ({required Object minutes}) => '残り${minutes}分',
			'themeEditor.previewSwitch' => '自動再生',
			'themeEditor.previewMutedText' => '補助テキストはこのように表示されます',
			'seriesBrowser.oneEpisode' => '1エピソード',
			'seriesBrowser.watchedCount' => ({required Object count}) => '${count}視聴済み',
			'seriesBrowser.episodeCount' => ({required Object count}) => '${count}エピソード',
			'seriesBrowser.episodesFor' => ({required Object season}) => '${season} · エピソード',
			'seriesBrowser.enterHint' => '選択：シーズンを開く · ↓：エピソード',
			'titlePage.genre' => 'ジャンル',
			'titlePage.remaining' => ({required Object time}) => '残り${time}',
			'titlePage.continueEpisode' => ({required Object season, required Object episode}) => 'S${season} E${episode}の続きから',
			'titlePage.watchlist' => 'ウォッチリスト',
			'titlePage.more' => 'もっと見る',
			'tvMenus.appearanceDescription' => 'テーマ、画面マージン、ポスター',
			'lurokaPlayer.title' => 'プレーヤー設定',
			'lurokaPlayer.watch' => '視聴',
			'lurokaPlayer.watchDescription' => 'ペースを設定し、リラックスして、次に何を再生するか決めましょう。',
			'lurokaPlayer.picture' => '画質設定',
			'lurokaPlayer.pictureDescription' => 'ズーム、HDR、映像処理',
			'lurokaPlayer.sound' => 'オーディオ＆字幕',
			'lurokaPlayer.audioSettings' => 'オーディオ設定',
			'lurokaPlayer.soundDescription' => 'タイミング、音量、オーディオ出力',
			'lurokaPlayer.chooseTracks' => '言語と字幕トラックを選択',
			'lurokaPlayer.tools' => '詳細設定',
			'lurokaPlayer.toolsDescription' => '再生情報と診断',
			'lurokaPlayer.preferences' => '再生の設定',
			'lurokaPlayer.preferencesDescription' => 'あなたのシネマ、あなたのデフォルト。サウンドと字幕から始めて、ストリーミングと画面を微調整しましょう。',
			'lurokaPlayer.streamPreferences' => 'ストリーミング品質',
			'lurokaPlayer.displayPreferences' => 'ディスプレイ',
			'lurokaPlayer.enginePreferences' => 'プレーヤーの詳細オプション',
			'lurokaPlayer.seekPreferences' => 'シーク',
			'lurokaPlayer.watchPreferences' => '自動再生＆スキップ',
			'lurokaPlayer.rememberPreferences' => '設定を記憶',
			'lurokaSettings.quickSetup' => 'クイック設定',
			'lurokaSettings.quickSetupDescription' => '基本から始めましょう：よりスムーズなTVブラウジング、快適な画面フィット、ホームレイアウト、再生設定。',
			'lurokaSettings.experience' => 'あなたの体験',
			'lurokaSettings.experienceDescription' => 'Lurokaをあなたらしく：外観、言語、再生、ライブラリ、スクリーンタイム。',
			'lurokaSettings.remoteHint' => '↑ ↓ カテゴリーを閲覧  ·  → / 選択 オプションを開く  ·  ← カテゴリーに戻る',
			'playerChrome.browse' => 'チャプター＆キュー',
			'playerChrome.backToPlayback' => '再生に戻る',
			'playerChrome.nowPlaying' => '再生中',
			'playerChrome.options' => 'プレーヤーオプション',
			'tvLayout.screenMargins' => 'TV画面マージン',
			'tvLayout.screenMarginsDescription' => 'TVが画像の一部を切り取る場合はアプリの端を縮小します',
			'tvLayout.screenMarginsDefault' => '0%（デフォルト）',
			'studios.exploreStudio' => ({required Object name}) => '${name}を探す',
			'studios.browseStudio' => 'スタジオを見る',
			'studios.checkingCopies' => '他のライブラリをチェック中… いつでも既知のコピーを選択できます。',
			'studios.incompleteCopies' => '一部のライブラリをチェックできませんでした。既知のコピーを選択するか、キャンセルして再試行してください。',
			'studios.partialFavorites' => '一部のお気に入りを読み込めませんでした。再試行するには、「更新」を選択します。',
			'studios.copyLookupFailedTitle' => 'すべてのコピーを確認できませんでした',
			'studios.copyLookupFailedMessage' => '一部の図書館は応答しませんでした。すでに見つかったコピーの 1 つを開くか、キャンセルして再試行することができます。',
			'studios.openKnownCopies' => '既知のコピーを表示',
			'studios.browseAll' => 'すべて閲覧',
			'studios.titleCount' => ({required Object count}) => '${count}タイトル',
			'studios.topRated' => '高評価',
			'studios.mostWatched' => 'ライブラリで最も視聴された作品',
			'studios.collection' => 'スタジオコレクション',
			'studios.loadedTitles' => ({required Object count}) => '${count}タイトル読み込み済み',
			'studios.sort' => 'タイトルを並べ替え',
			'studios.sortTitleAscending' => 'タイトル A–Z',
			'studios.sortTitleDescending' => 'タイトル Z–A',
			'studios.sortNewest' => '新しい公開順',
			'studios.sortOldest' => '古い公開順',
			'studios.sortAdded' => '最近追加',
			'studios.sortEpisodeAdded' => '最近追加されたエピソード',
			'studios.sortRating' => '高評価順',
			'studios.title' => 'スタジオで閲覧',
			'studios.all' => 'すべて',
			'studios.movies' => '映画',
			'studios.shows' => 'シリーズ',
			'studios.loadMore' => 'さらにタイトルを読み込む',
			'studios.empty' => '現在表示中のライブラリに一致するタイトルはありません。',
			'studios.retry' => 'タイトルの読み込みができませんでした — 選択して再試行',
			'studios.description' => 'ライブラリ内のこのスタジオの映画やシリーズを探索しましょう。',
			'dashboard.previousFeature' => '前の注目タイトル',
			'dashboard.nextFeature' => '次の注目タイトル',
			'dashboard.cinemaHome' => 'ホーム',
			'dashboard.episodeFallback' => 'TVエピソード',
			'dashboard.timeLeft' => ({required Object minutes}) => '残り${minutes}分',
			'dashboard.timeLeftHours' => ({required Object hours, required Object minutes}) => '残り${hours}時間${minutes}分',
			'dashboard.spoilerHidden' => 'ネタバレ設定によりエピソードの詳細が非表示になっています。',
			'dashboard.synopsisUnavailable' => '詳細を開くとこのタイトルについてもっと表示されます。',
			'dashboard.yourSpace' => 'あなたのスペース',
			'dashboard.title' => 'あなたのシネマ。',
			'dashboard.subtitle' => '物語を再開したり、次の一本を見つけましょう。',
			'dashboard.featured' => 'LUROKAのおすすめ',
			'dashboard.jumpBackIn' => '視聴を再開',
			'dashboard.episodeLabel' => ({required Object season, required Object episode}) => 'S${season} · E${episode}',
			'dashboard.anotherPick' => '別のピック',
			'dashboard.exploreSeries' => 'シリーズを探索',
			'dashboard.showFeatured' => 'ホームスポットライト',
			'dashboard.showFeaturedDescription' => 'ホームの上部に注目の映画や番組を表示します。',
			'lurokaCatalog.aboutPerson' => 'スポットライト',
			'lurokaCatalog.biographyUnavailable' => 'このサーバーでは経歴を利用できません。',
			'lurokaCatalog.filmography' => 'ライブラリ内の映画＆シリーズ',
			'lurokaCatalog.recommended' => 'おすすめ',
			'lurokaCatalog.browse' => 'すべてのタイトル',
			'lurokaCatalog.collections' => 'コレクション',
			'lurokaCatalog.browseHint' => 'カタログを探索します。フィルターと並べ替えで選択範囲を調整できます。',
			'lurokaCatalog.recommendedHint' => '次の物語を見つけましょう',
			'lurokaCatalog.details' => '物語の裏側',
			'referenceDetails.oneEpisodeLeft' => '残り1エピソード',
			'referenceDetails.playAll' => 'すべて再生',
			'referenceDetails.present' => '利用可能',
			'referenceDetails.continuing' => '継続中',
			'referenceDetails.upNext' => '次回',
			'referenceDetails.episodesLeft' => ({required Object count}) => '残り${count}エピソード',
			'lurokaThemes.patina' => '緑青',
			'lurokaThemes.afterimage' => '残像',
			'lurokaThemes.letterpress' => '活版印刷',
			'lurokaThemes.title' => 'Lurokaシネマパレット',
			'lurokaThemes.coral' => 'Coral',
			'lurokaThemes.ocean' => 'Ocean',
			'lurokaThemes.jade' => 'Jade',
			'lurokaThemes.amethyst' => 'Amethyst',
			'lurokaThemes.silverScreen' => '銀幕',
			'lurokaThemes.blackCherry' => 'ブラックチェリー',
			'lurokaThemes.darkThemes' => '日没後',
			'lurokaThemes.lightThemes' => 'デイライト',
			'lurokaThemes.moreThemes' => 'さらに多くのテーマ',
			'lurokaThemes.moreThemesDescription' => '追加のパレットとカスタムカラーを参照する',
			'lurokaThemes.obsidian' => 'Obsidian',
			'lurokaThemes.nocturne' => 'ノクターン',
			'lurokaThemes.burgundy' => 'Burgundy',
			'lurokaThemes.slate' => 'Slate',
			'lurokaThemes.espresso' => 'Espresso',
			'lurokaThemes.pearl' => 'Pearl',
			'lurokaThemes.linen' => 'Linen',
			'lurokaThemes.sunrise' => 'サンライズ',
			'lurokaThemes.coastal' => 'コースタル',
			'lurokaThemes.latte' => 'ラテ',
			'lurokaThemes.sage' => 'Sage',
			'lurokaThemes.lavender' => 'Lavender',
			'customPerformance.title' => 'パフォーマンス＆エフェクト',
			'customPerformance.fireStickMode' => '低電力デバイスモード',
			'customPerformance.description' => 'エフェクトを減らし、静止画の背景、720pに制限したアートワーク、40 MiBの画像キャッシュを使用します。有効にすると視覚エフェクトが上書きされ、無効にすると視覚エフェクトの設定が復元されます。',
			'customPerformance.detailsTitle' => 'パフォーマンス詳細',
			'customPerformance.details' => 'アクティブなエフェクト、画像キャッシュ制限、ブラウジングパフォーマンス測定',
			'customPerformance.effectsTier' => 'アクティブエフェクトレベル',
			'customPerformance.imageCache' => '画像キャッシュ制限',
			'customPerformance.measurement' => 'ブラウジング測定',
			'customPerformance.measureInstructions' => '20秒間のサンプルを開始し、ホームに戻ってリモコンでブラウジングします。ここに戻ると結果が表示されます。モードをオン/オフして同じ操作を繰り返し比較します。これはFlutterのUI処理を測定するもので、ビデオデコーダーのパフォーマンスではありません。',
			'customPerformance.startSample' => '20秒間のサンプルを開始',
			'customPerformance.stopSample' => '今すぐサンプルを終了',
			'customPerformance.sampling' => 'サンプル中 — ホームに戻ってブラウジングしてください。結果はここに保持されます。',
			'customPerformance.frames' => 'サンプルされたフレーム数',
			'customPerformance.slowFrames' => '予算超過フレーム',
			'customPerformance.buildP95' => 'UI構築時間（95パーセンタイル）',
			'customPerformance.rasterP95' => 'ラスタ時間（95パーセンタイル）',
			'customPerformance.frameBudget' => 'フレームあたりの予算',
			'customPerformance.processMemory' => 'サンプル終了時のアプリプロセスメモリ',
			'customPerformance.noFrames' => 'レンダリングされたフレームがキャプチャされませんでした。別のサンプルを開始してアプリをブラウジングしてください。',
			'homeLayout.upcomingRestoreHint' => '「ホームをカスタマイズ」から番組を再表示できます。',
			'homeLayout.hideUpcoming' => '今後のエピソードから非表示にする',
			'homeLayout.hiddenUpcoming' => '今後のエピソードで非表示の番組',
			'homeLayout.noHiddenUpcoming' => '非表示の番組はありません',
			'homeLayout.manageStudios' => 'スタジオを選んで注文する',
			'homeLayout.manageStudiosDescription' => 'このプロフィールに表示するスタジオを選択し、順序を調整します。',
			'homeLayout.studioUnavailable' => '選択したライブラリで見つかったスタジオのみがホームに表示されます。',
			'homeLayout.showAllStudios' => 'すべてのスタジオを表示',
			'homeLayout.hideAllStudios' => 'すべてのスタジオを非表示にする',
			'homeLayout.reorderStudio' => 'スタジオの順番を変更する',
			'homeLayout.tvSpotlightStyle' => 'スポットライトのスタイル',
			'homeLayout.immersiveCinema' => '没入型シネマ',
			'homeLayout.livingSpotlight' => 'ライブスポットライト',
			'homeLayout.landscapeCards' => '横長',
			'homeLayout.posterCards' => 'ポスター',
			'homeLayout.episodeThumbnails' => '「Continue Watching」のエピソード画像',
			'homeLayout.episodeThumbnailsDescription' => '「継続視聴」と「次へ」で、シリーズやシーズンのポスターの代わりにエピソードの画像を表示します。',
			'homeLayout.spotlightSource' => '注目コンテンツの表示元',
			'homeLayout.spotlightSourceDescription' => '「For You」は、お気に入りやライブラリ タイトルとともに、このデバイスでのこのプロファイルの表示アクティビティを使用します。',
			'homeLayout.spotlightForYou' => 'あなたのために',
			'homeLayout.spotlightForYouDescription' => 'このデバイスでのこのプロファイルの視聴アクティビティを使用して、視聴しているもの、お気に入り、新規追加、トレンドを組み合わせたもの。',
			'homeLayout.spotlightTrending' => 'トレンド',
			'homeLayout.spotlightTrendingDescription' => '人気の映画や番組がライブラリにあります。',
			'homeLayout.spotlightContinue' => '視聴を続ける',
			'homeLayout.spotlightContinueDescription' => '開始したタイトルと継続できるエピソード。',
			'homeLayout.spotlightFavorites' => 'お気に入りから',
			'homeLayout.spotlightInspired' => 'あなたの閲覧にインスピレーションを受けて',
			'homeLayout.spotlightNextUp' => '次は',
			'homeLayout.title' => 'ホームをカスタマイズ',
			'homeLayout.description' => 'このプロフィールの行の順序と表示/非表示を選択します。行を選択して移動または非表示にします。',
			'homeLayout.rows' => 'ホーム行',
			'homeLayout.progressLayout' => '視聴を続けて次へ',
			'homeLayout.progressCombined' => '1列に結合',
			'homeLayout.progressSeparate' => '別々の行',
			'homeLayout.progressDescription' => 'サーバーでサポートされている場合は、Next Up を分離します。他のサーバーは結合されたままになります。',
			'homeLayout.visible' => '表示',
			'homeLayout.hidden' => '非表示',
			'homeLayout.showRow' => '行を表示',
			'homeLayout.hideRow' => '行を非表示',
			'homeLayout.moveUp' => '上へ移動',
			'homeLayout.moveRow' => '行を移動',
			'homeLayout.moveToTop' => '先頭へ移動',
			'homeLayout.moveToBottom' => '末尾へ移動',
			'homeLayout.undo' => '元に戻す',
			'homeLayout.serverArt' => 'サーバーの画像を優先',
			'homeLayout.minimal' => 'シンプル',
			'homeLayout.addRow' => '行を追加',
			'homeLayout.cardStyle' => 'カードのスタイル',
			'homeLayout.rowSearch' => '行を検索',
			'homeLayout.progressHelp' => '「視聴を続ける」には途中まで見た映画やエピソード、「次のエピソード」にはシリーズの次の話が表示されます。1 行にまとめるか、2 行に分けられます。',
			'homeLayout.windowDays' => ({required Object count}) => '${count}日間',
			'homeLayout.moveDown' => '下へ移動',
			'homeLayout.pinnedCollections' => 'ピン留めされたコレクション',
			'homeLayout.pinInstructions' => 'コレクションのメニューを開いて「ホームにピン留め」を選択します。ここでピン留めされたコレクションを選択するとショートカットが削除されます。',
			'homeLayout.pinCollection' => 'ホームにピン留め',
			'homeLayout.unpinCollection' => 'ホームからピンを外す',
			'homeLayout.reset' => 'デフォルトの行を復元',
			'homeLayout.resetDescription' => 'このプロフィールのオリジナルの行順を復元してすべての行を表示しますか？ピン留めされたコレクションは保持されます。',
			'homeLayout.saveFailed' => 'ホームレイアウトを保存できませんでした。もう一度お試しください。',
			'homeLayout.emptyHint' => '行が非表示になっている可能性があります。ホームをカスタマイズを開いて再表示してください。',
			'homeLayout.upcomingEpisodes' => '今後のエピソード',
			'homeLayout.upcomingFavorites' => 'お気に入り',
			_ => null,
		} ?? switch (path) {
			'homeLayout.upcomingWatched' => '以前に視聴した作品',
			'homeLayout.upcomingBoth' => 'お気に入りと以前に視聴した作品',
			'homeLayout.upcomingWatchedFavorites' => '視聴履歴のあるお気に入り',
			'homeLayout.upcomingAll' => 'すべての番組',
			'homeLayout.upcomingOff' => 'オフ',
			'homeLayout.airDate' => ({required Object date}) => '放送日: ${date}',
			'homeLayout.upcomingHint' => '今後の放送日は、この行が有効な場合のみバックグラウンドで確認されます。結果には制限があり、サーバーでまだ利用できない場合があります。',
			'screenTime.title' => 'スクリーンタイム',
			'screenTime.description' => 'このプロフィールで動画視聴に費やした時間を確認',
			'screenTime.today' => '今日',
			'screenTime.thisWeek' => '今週',
			'screenTime.thisMonth' => '今月',
			'screenTime.lessThanMinute' => '1分未満',
			'screenTime.minutes' => ({required Object count}) => '${count}分',
			'screenTime.hours' => ({required Object count}) => '${count}時間',
			'screenTime.hoursMinutes' => ({required Object hours, required Object minutes}) => '${hours}時間${minutes}分',
			'activityStats.title' => '視聴統計',
			'activityStats.period' => '期間',
			'activityStats.last7Days' => '7日間',
			'activityStats.last30Days' => '30日間',
			'activityStats.last90Days' => '90日間',
			'activityStats.thisYear' => '年',
			'activityStats.allTime' => '全期間',
			'activityStats.heroAllTime' => '合計',
			'activityStats.heroDailyAverage' => '日平均',
			'activityStats.consistency' => '継続性',
			'activityStats.currentStreak' => '現在の連続記録',
			'activityStats.dayCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n, one: '${n}日', other: '${n}日間', ), 
			'activityStats.longestStreak' => '最長連続記録',
			'activityStats.bestDay' => '最高の日',
			'activityStats.bestWeek' => '最高の週',
			'activityStats.trendTitle' => '視聴時間',
			'activityStats.trendToday' => '今日',
			'activityStats.gapDetail' => ({required Object range, required Object stat}) => '${range}に${stat}',
			'activityStats.patternsTitle' => 'あなたのパターン',
			'activityStats.mostlyKind' => ({required Object kind}) => 'ほとんどが ${kind}',
			'activityStats.weekdayTitle' => '曜日別',
			'activityStats.hoursTitle' => '時間帯別',
			'activityStats.amLabel' => '午前',
			'activityStats.pmLabel' => '午後',
			'activityStats.kindsTitle' => 'カテゴリー別',
			'activityStats.kindMovie' => '映画',
			'activityStats.kindTv' => 'TV',
			'activityStats.kindLiveTv' => 'Live TV',
			'activityStats.kindMusic' => '音楽',
			'activityStats.kindOther' => 'その他',
			'activityStats.topTitlesTitle' => '最も視聴されたタイトル',
			'activityStats.sessionsTitle' => '最近のセッション',
			'activityStats.recentViewingTitle' => '最近の閲覧',
			'activityStats.recentViewingHint' => '選択した期間内の合計視聴時間。日付は最新の視聴回数を示します。',
			'activityStats.showMore' => 'もっと見る',
			'activityStats.sessionNoTitle' => '未識別の再生',
			'activityStats.emptyTitle' => 'まだ何もありません',
			'activityStats.emptyBody' => '何かを見ると、ここに統計が蓄積されていきます。',
			'activityStats.noDataInPeriod' => 'この期間に記録された再生はありません。',
			'activityStats.patternsTab' => '視聴傾向',
			'activityStats.moviesFilter' => '映画',
			'activityStats.episodesFilter' => 'エピソード',
			'activityStats.datesFilter' => '日付',
			'activityStats.titlesPlayed' => ({required Object count}) => '再生した作品: ${count} · エピソードは個別に計算',
			'activityStats.previousPeriod' => '前の期間',
			'activityStats.lifetimeSummary' => ({required Object total, required Object average}) => '全期間: ${total} · 1日平均: ${average}',
			'activityStats.dailyAverage' => '1日平均',
			'activityStats.allKinds' => 'すべて',
			'activityStats.titlesPlayedLabel' => '再生した作品',
			'activityStats.ledgerScope' => 'このプロフィールのローカルなLuroka再生記録に基づきます。サーバーの視聴履歴や他のアプリでの再生は含まれません。',
			'activityStats.chartScale' => ({required Object duration}) => '目盛り: 0 – ${duration}',
			'activityStats.gettingStarted' => '視聴記録の収集が始まったばかりです。数日間視聴すると傾向が表示されます。',
			'activityStats.history' => '履歴',
			'activityStats.insufficientHistory' => '履歴が不足しています',
			'activityStats.monthlyRecap' => '月間まとめ',
			'activityStats.noMatches' => 'このフィルターに一致する視聴記録はありません。',
			'activityStats.activeDays' => '視聴した日数',
			'activityStats.measurementHint' => '時間は記録された再生時間であり、視聴を完了した作品を示すものではありません。',
			'activityStats.historyError' => '履歴を読み込めませんでした。もう一度お試しください。',
			'activityStats.watchedPeriod' => 'この期間の視聴時間',
			'activityStats.monthWatched' => ({required Object duration}) => '今月の視聴時間: ${duration}',
			'activityStats.drillDown' => 'この日付の視聴記録を表示',
			'activityStats.searchHistory' => '視聴履歴を検索',
			'activityStats.clearDates' => '日付をクリア',
			'activityStats.playedHint' => 'エピソードは個別に計算されます。再生時間は視聴完了を意味しません。',
			'activityStats.allHistory' => 'すべての履歴を表示',
			'activityStats.overview' => '概要',
			'search.bestMatch' => '最も関連性の高い結果',
			'search.voice' => '音声検索',
			'search.hint' => '映画、番組、音楽を検索…',
			'search.tryDifferentTerm' => '別の検索語をお試しください',
			'search.searchYourMedia' => 'メディアを検索',
			'search.enterTitleActorOrKeyword' => 'タイトル、俳優、またはキーワードを入力',
			'search.people' => '人物',
			'search.recentSearches' => '最近の検索',
			'search.clearHistory' => '履歴をクリア',
			'hotkeys.setShortcutFor' => ({required Object actionName}) => '${actionName}のショートカットを設定',
			'hotkeys.clearShortcut' => 'ショートカットをクリア',
			'hotkeys.noShortcutSet' => 'ショートカット未設定',
			'hotkeys.currentShortcut' => '現在のショートカット:',
			'hotkeys.pressToRecord' => '選択してショートカットを記録',
			'hotkeys.recordingShortcut' => 'ショートカットを押してください',
			'hotkeys.actions.playPause' => '再生/一時停止',
			'hotkeys.actions.volumeUp' => '音量を上げる',
			'hotkeys.actions.volumeDown' => '音量を下げる',
			'hotkeys.actions.seekForward' => ({required Object seconds}) => '早送り（${seconds}秒）',
			'hotkeys.actions.seekBackward' => ({required Object seconds}) => '巻き戻し（${seconds}秒）',
			'hotkeys.actions.fullscreenToggle' => 'フルスクリーン切替',
			'hotkeys.actions.muteToggle' => 'ミュート切替',
			'hotkeys.actions.subtitleToggle' => '字幕切替',
			'hotkeys.actions.audioTrackNext' => '次の音声トラック',
			'hotkeys.actions.subtitleTrackNext' => '次の字幕トラック',
			'hotkeys.actions.chapterNext' => '次のチャプター',
			'hotkeys.actions.chapterPrevious' => '前のチャプター',
			'hotkeys.actions.episodeNext' => '次のエピソード',
			'hotkeys.actions.episodePrevious' => '前のエピソード',
			'hotkeys.actions.speedIncrease' => '速度を上げる',
			'hotkeys.actions.speedDecrease' => '速度を下げる',
			'hotkeys.actions.speedReset' => '速度をリセット',
			'hotkeys.actions.zoomIn' => 'ズームイン',
			'hotkeys.actions.zoomOut' => 'ズームアウト',
			'hotkeys.actions.zoomReset' => 'ズームをリセット',
			'hotkeys.actions.subSeekNext' => '次の字幕にシーク',
			'hotkeys.actions.subSeekPrev' => '前の字幕にシーク',
			'hotkeys.actions.shaderToggle' => 'シェーダー切替',
			'hotkeys.actions.skipMarker' => 'イントロ/クレジットをスキップ',
			'hotkeys.actions.screenshot' => 'スクリーンショットを撮る',
			'fileInfo.title' => 'ファイル情報',
			'fileInfo.overview' => '概要',
			'fileInfo.video' => '映像',
			'fileInfo.audio' => '音声',
			'fileInfo.subtitles' => '字幕',
			'fileInfo.images' => '埋め込み画像',
			'fileInfo.dataStreams' => 'データストリーム',
			'fileInfo.lyrics' => '歌詞',
			'fileInfo.file' => 'ファイル',
			'fileInfo.attachments' => '添付ファイル',
			'fileInfo.delivery' => '配信',
			'fileInfo.versionCounter' => ({required Object index, required Object count}) => 'バージョン ${index} / ${count}',
			'fileInfo.fileCounter' => ({required Object index, required Object count}) => 'ファイル ${index} / ${count}',
			'fileInfo.noStreams' => 'サーバーはこのファイルにストリームがないと報告しました。',
			'fileInfo.copyPath' => 'パスをコピー',
			'fileInfo.pathCopied' => 'ファイルパスをコピーしました',
			'fileInfo.codec' => 'コーデック',
			'fileInfo.codecTag' => 'コーデックタグ',
			'fileInfo.resolution' => '解像度',
			'fileInfo.codedResolution' => '符号化解像度',
			'fileInfo.bitrate' => 'ビットレート',
			'fileInfo.frameRate' => 'フレームレート',
			'fileInfo.rotation' => '回転',
			'fileInfo.comment' => 'コメント',
			'fileInfo.audioDescription' => '音声解説',
			'fileInfo.headerCompression' => 'ヘッダー圧縮',
			'fileInfo.sidecarFile' => 'サイドカーファイル',
			'fileInfo.transportTimestamp' => 'トランスポートタイムスタンプ',
			'fileInfo.displayOffset' => '表示オフセット',
			'fileInfo.previewFailureCode' => 'プレビュー失敗コード',
			'fileInfo.previewRetries' => 'プレビュー再試行回数',
			'fileInfo.aspectRatio' => 'アスペクト比',
			'fileInfo.pixelAspectRatio' => 'ピクセルアスペクト比',
			'fileInfo.profile' => 'プロファイル',
			'fileInfo.level' => 'レベル',
			'fileInfo.bitDepth' => 'ビット深度',
			'fileInfo.pixelFormat' => 'ピクセルフォーマット',
			'fileInfo.colorSpace' => '色空間',
			'fileInfo.colorRange' => '色範囲',
			'fileInfo.colorPrimaries' => '色原色',
			'fileInfo.colorTransfer' => 'カラートランスファー',
			'fileInfo.chromaSubsampling' => 'クロマサブサンプリング',
			'fileInfo.chromaLocation' => 'クロマ位置',
			'fileInfo.scanType' => 'スキャンタイプ',
			'fileInfo.interlaced' => 'インターレース',
			'fileInfo.anamorphic' => 'アナモルフィック',
			'fileInfo.referenceFrames' => '参照フレーム数',
			'fileInfo.dynamicRange' => 'ダイナミックレンジ',
			'fileInfo.dolbyVision' => 'Dolby Vision',
			'fileInfo.dolbyVisionLevel' => 'Dolby Vision レベル',
			'fileInfo.dolbyVisionVersion' => 'Dolby Vision バージョン',
			'fileInfo.dolbyVisionLayers' => 'Dolby Vision レイヤー',
			'fileInfo.baseLayerCompatibility' => 'ベースレイヤー互換性',
			'fileInfo.avcBitstream' => 'AVC ビットストリーム',
			'fileInfo.nalLengthSize' => 'NAL 長さサイズ',
			'fileInfo.scalingMatrix' => 'カスタムスケーリングマトリックス',
			'fileInfo.streamIdentifier' => 'ストリーム識別子',
			'fileInfo.streamIndex' => 'ストリームインデックス',
			'fileInfo.streamId' => 'ストリーム ID',
			'fileInfo.language' => '言語',
			'fileInfo.languageCode' => '言語コード',
			'fileInfo.streamTitle' => 'トラックタイトル',
			'fileInfo.channels' => 'チャンネル',
			'fileInfo.sampleRate' => 'サンプルレート',
			'fileInfo.spatialAudio' => '空間オーディオ',
			'fileInfo.textBased' => 'テキストベース',
			'fileInfo.subtitleFormat' => 'サイドカーフォーマット',
			'fileInfo.provider' => 'プロバイダー',
			'fileInfo.matchScore' => '一致スコア',
			'fileInfo.externalDelivery' => '個別に配信可能',
			'fileInfo.sidecarPath' => 'サイドカーパス',
			'fileInfo.sourceStream' => 'コピー元',
			'fileInfo.temporary' => '一時的',
			'fileInfo.timeBase' => 'タイムベース',
			'fileInfo.overallBitrate' => '全体ビットレート',
			'fileInfo.path' => 'パス',
			'fileInfo.fileName' => 'ファイル名',
			'fileInfo.size' => 'サイズ',
			'fileInfo.totalSize' => '合計サイズ',
			'fileInfo.container' => 'コンテナ',
			'fileInfo.duration' => '長さ',
			'fileInfo.previewThumbnails' => 'プレビューサムネイル',
			'fileInfo.previewIndex' => 'プレビューインデックス',
			'fileInfo.packetLength' => 'パケット長',
			'fileInfo.filePresent' => 'ファイルあり',
			'fileInfo.fileReadable' => 'サーバーから読み取り可能',
			'fileInfo.streamPath' => 'ストリームパス',
			'fileInfo.optimizedForStreaming' => 'ストリーミング最適化',
			'fileInfo.has64bitOffsets' => '64ビットオフセット',
			'fileInfo.protocol' => 'プロトコル',
			'fileInfo.mediaType' => 'メディアタイプ',
			'fileInfo.sourceKind' => 'ソース種別',
			'fileInfo.optimizedVersion' => '最適化バージョン',
			'fileInfo.optimizationTarget' => '最適化ターゲット',
			'fileInfo.deletedAt' => '削除済み',
			'fileInfo.remoteSource' => 'リモートソース',
			'fileInfo.infiniteStream' => '無限ストリーム',
			'fileInfo.directPlay' => 'ダイレクト再生',
			'fileInfo.directStream' => 'ダイレクトストリーム',
			'fileInfo.transcoding' => 'トランスコード',
			'fileInfo.etag' => 'ETag',
			'fileInfo.versionId' => 'バージョン ID',
			'fileInfo.fileId' => 'ファイル ID',
			'fileInfo.defaultAudioTrack' => 'デフォルト音声トラック',
			'fileInfo.defaultSubtitleTrack' => 'デフォルト字幕トラック',
			'fileInfo.subtitlesOff' => 'オフ',
			'fileInfo.flagDefault' => 'デフォルト',
			'fileInfo.flagForced' => '強制',
			'fileInfo.flagSelected' => '選択済み',
			'fileInfo.flagExternal' => '外部',
			'fileInfo.flagHearingImpaired' => '聴覚障害者向け',
			'fileInfo.flagDub' => '吹替',
			'fileInfo.flagOriginal' => 'オリジナル',
			'fileInfo.channelsMono' => 'モノラル',
			'fileInfo.dolbyVisionProfile' => ({required Object profile}) => 'プロファイル${profile}',
			'mediaMenu.markAsWatched' => '視聴済みにする',
			'mediaMenu.markAsUnwatched' => '未視聴にする',
			'mediaMenu.clearProgress' => '進捗をクリア',
			'mediaMenu.removeFromContinueWatching' => '視聴中から削除',
			'mediaMenu.viewDetails' => '詳細を表示',
			'mediaMenu.goToSeries' => 'シリーズへ移動',
			'mediaMenu.shufflePlay' => 'シャッフル再生',
			'mediaMenu.shuffleNotAvailableOffline' => 'オフラインではシャッフルを利用できません',
			'mediaMenu.fileInfo' => 'ファイル情報',
			'mediaMenu.deleteEpisodeFromServer' => 'サーバーからエピソードを削除',
			'mediaMenu.deleteSeasonFromServer' => 'サーバーからシーズンを削除',
			'mediaMenu.deleteShowFromServer' => 'サーバーから番組を削除',
			'mediaMenu.deleteMovieFromServer' => 'サーバーから映画を削除',
			'mediaMenu.deleteEpisodeTitle' => 'このエピソードを削除しますか？',
			'mediaMenu.deleteSeasonTitle' => 'このシーズンを削除しますか？',
			'mediaMenu.deleteShowTitle' => 'この番組を削除しますか？',
			'mediaMenu.deleteMovieTitle' => 'この映画を削除しますか？',
			'mediaMenu.deleteEpisodeConfirm' => 'エピソードを削除',
			'mediaMenu.deleteSeasonConfirm' => 'シーズンを削除',
			'mediaMenu.deleteShowConfirm' => '番組を削除',
			'mediaMenu.deleteMovieConfirm' => '映画を削除',
			'mediaMenu.deleteAnyway' => 'それでも削除',
			'mediaMenu.confirmDeleteTarget' => ({required Object title}) => 'サーバーから「${title}」を完全に削除しますか？',
			'mediaMenu.deleteMultipleWarning' => 'すべてのエピソードとそのファイルが含まれます。',
			'mediaMenu.deleteEpisodeCountWarning' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n, one: 'このアイテムには${n}個のエピソードが保存されており、それとそのファイルが削除されます。', other: '中の全${n}エピソードとそのファイルが削除されます。', ), 
			'mediaMenu.deleteMultiPartWarning' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n, one: 'このアイテムは${n}個のファイルとして保存されており、削除されます。', other: 'このアイテムは${n}個のファイルにまたがって保存されており、すべて削除されます。', ), 
			'mediaMenu.deleteSharedFileHeading' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n, one: '同じファイルには他の${n}個のエピソードも保存されており、これらも削除されます：', other: '同じファイルに保存されている他の${n}エピソードも削除されます：', ), 
			'mediaMenu.deleteScopeUnverifiedProbeFailed' => 'Lurokaは削除対象のファイルを確認できなかったため、上記のアイテム以上に削除される可能性があります。キャンセルして再試行するか、それでも削除してください。',
			'mediaMenu.deleteScopeUnverifiedNoFileInfo' => 'サーバーがこのアイテムのファイル情報を提供しなかったため、Lurokaは削除対象のファイルを確認できません。上記のアイテム以上に削除される可能性があります。',
			'mediaMenu.mediaDeletedSuccessfully' => 'メディアアイテムを正常に削除しました',
			'mediaMenu.mediaFailedToDelete' => 'メディアアイテムの削除に失敗しました',
			'mediaMenu.rate' => '評価',
			'mediaMenu.playFromBeginning' => '最初から再生',
			'mediaMenu.playVersion' => 'バージョンを選んで再生…',
			'mediaMenu.removeFromNextUp' => '次に見るから削除',
			'rateSheet.title' => '評価',
			'rateSheet.server' => 'サーバー',
			'rateSheet.favorite' => 'お気に入り',
			'rateSheet.favorited' => 'お気に入りに追加済み',
			'rateSheet.saved' => '保存済み',
			'rateSheet.notAvailable' => '一致なし',
			'rateSheet.noConnectedServices' => '評価するには、設定でサービスを接続してください。',
			'rateSheet.addFavorite' => 'お気に入りに追加',
			'rateSheet.removeFavorite' => 'お気に入りから削除',
			'accessibility.mediaCardMovie' => ({required Object title}) => '${title}、映画',
			'accessibility.mediaCardShow' => ({required Object title}) => '${title}、テレビ番組',
			'accessibility.mediaCardEpisode' => ({required Object title, required Object episodeInfo}) => '${title}、${episodeInfo}',
			'accessibility.mediaCardSeason' => ({required Object title, required Object seasonInfo}) => '${title}、${seasonInfo}',
			'accessibility.mediaCardWatched' => '視聴済み',
			'accessibility.mediaCardPartiallyWatched' => ({required Object percent}) => '${percent}パーセント視聴済み',
			'accessibility.mediaCardUnwatched' => '未視聴',
			'accessibility.tapToPlay' => 'タップして再生',
			'accessibility.decrease' => '下げる',
			'accessibility.increase' => '上げる',
			'accessibility.decreaseValue' => ({required Object label}) => '${label}を下げる',
			'accessibility.increaseValue' => ({required Object label}) => '${label}を上げる',
			'accessibility.hue' => '色相',
			'accessibility.saturation' => '彩度',
			'accessibility.brightness' => '明るさ',
			'accessibility.hexColor' => '16進カラー',
			'accessibility.expandText' => 'テキストを展開',
			'accessibility.collapseText' => 'テキストを折りたたむ',
			'accessibility.alphabetNavigation' => 'アルファベットナビゲーション',
			'accessibility.alphabetScrollHint' => '上下にスワイプして文字ごとに移動',
			'accessibility.rowColumnPosition' => ({required Object rowCount, required Object row, required Object columnCount, required Object column}) => '${rowCount}行中${row}行、${columnCount}列中${column}列',
			'accessibility.rowPosition' => ({required Object rowCount, required Object row}) => '${rowCount}行中${row}行',
			'accessibility.autoScrollPlay' => '自動スクロールを再生',
			'accessibility.autoScrollPause' => '自動スクロールを一時停止',
			'accessibility.hueShort' => 'H',
			'accessibility.saturationShort' => 'S',
			'accessibility.valueShort' => 'V',
			'tooltips.shufflePlay' => 'シャッフル再生',
			'tooltips.playTrailer' => '予告編を再生',
			'tooltips.markAsWatched' => '視聴済みにする',
			'tooltips.markAsUnwatched' => '未視聴にする',
			'audioTracks.track' => ({required Object n}) => '音声トラック${n}',
			'videoControls.audioLabel' => '音声',
			'videoControls.subtitlesLabel' => '字幕',
			'videoControls.addTime' => ({required Object amount, required Object unit}) => '+${amount}${unit}',
			'videoControls.letterbox' => 'レターボックス',
			'videoControls.fillScreen' => '画面を埋める',
			'videoControls.stretch' => '引き延ばす',
			'videoControls.lockRotation' => '回転をロック',
			'videoControls.unlockRotation' => '回転のロックを解除',
			'videoControls.timerActive' => 'タイマー動作中',
			'videoControls.playbackWillPauseIn' => ({required Object duration}) => '再生は${duration}後に一時停止します',
			'videoControls.sleepTimerEndOfVideo' => '現在の動画の最後',
			'videoControls.sleepTimerStopAtHeader' => '停止のタイミング',
			'videoControls.sleepTimerDurationHeader' => 'タイマー',
			'videoControls.playbackWillPauseAtEnd' => '再生はこの動画の最後に一時停止します',
			'videoControls.stillWatching' => 'まだ視聴中ですか？',
			'videoControls.pausingIn' => ({required Object seconds}) => '${seconds}秒後に一時停止',
			'videoControls.continueWatching' => '続ける',
			'videoControls.autoPlayNext' => '次を自動再生',
			'videoControls.playNext' => '次を再生',
			'videoControls.playButton' => '再生',
			'videoControls.pauseButton' => '一時停止',
			'videoControls.playbackPaused' => '一時停止中',
			'videoControls.playbackResumed' => '再生中',
			'videoControls.loadingVideo' => '動画を読み込み中',
			'videoControls.showPlaybackControls' => '再生コントロールを表示',
			'videoControls.hidePlaybackControls' => '再生コントロールを非表示',
			'videoControls.seekBackwardButton' => ({required Object seconds}) => '${seconds}秒戻る',
			'videoControls.seekForwardButton' => ({required Object seconds}) => '${seconds}秒進む',
			'videoControls.previousButton' => '前のエピソード',
			'videoControls.nextButton' => '次のエピソード',
			'videoControls.previousChapterButton' => '前のチャプター',
			'videoControls.nextChapterButton' => '次のチャプター',
			'videoControls.muteButton' => 'ミュート',
			'videoControls.unmuteButton' => 'ミュート解除',
			'videoControls.settingsButton' => '再生設定',
			'videoControls.infoButton' => '情報',
			'videoControls.tracksButton' => '音声と字幕',
			'videoControls.chaptersButton' => 'チャプター',
			'videoControls.versionQualityButton' => 'バージョンと画質',
			'videoControls.versionColumnHeader' => 'バージョン',
			'videoControls.qualityColumnHeader' => '画質',
			'videoControls.qualityOriginal' => 'オリジナル',
			'videoControls.qualityPresetLabel' => ({required Object resolution, required Object bitrate}) => '${resolution}p ${bitrate} Mbps',
			'videoControls.qualityBitrateLabel' => ({required Object bitrate}) => '${bitrate} Mbps',
			'videoControls.subtitleOptions' => '字幕オプション',
			'videoControls.transcodeUnavailableFallback' => 'トランスコードは利用できません — オリジナル画質で再生中',
			'videoControls.subtitleUnavailableFallback' => '選択した字幕を読み込めませんでした — 字幕なしで再生を続けます',
			'videoControls.pipButton' => 'ピクチャーインピクチャーモード',
			'videoControls.aspectRatioButton' => 'アスペクト比',
			'videoControls.ambientLighting' => 'アンビエントライティング',
			'videoControls.fullscreenButton' => 'フルスクリーンに入る',
			'videoControls.exitFullscreenButton' => 'フルスクリーンを終了',
			'videoControls.alwaysOnTopButton' => '常に前面に表示',
			'videoControls.rotationLockButton' => '回転ロック',
			'videoControls.lockScreen' => '画面をロック',
			'videoControls.screenLockButton' => '画面ロック',
			'videoControls.longPressToUnlock' => '長押しでロック解除',
			'videoControls.timelineSlider' => '動画タイムライン',
			'videoControls.volumeSlider' => '音量レベル',
			'videoControls.endsAt' => ({required Object time}) => '${time}に終了',
			'videoControls.pipActive' => 'ピクチャーインピクチャーで再生中',
			'videoControls.pipFailed' => 'ピクチャーインピクチャーの開始に失敗しました',
			'videoControls.screenshotSaved' => 'スクリーンショットを保存しました',
			'videoControls.screenshotFailed' => 'スクリーンショットを撮れませんでした',
			'videoControls.zoomPercent' => ({required Object percent}) => 'ズーム ${percent}%',
			'videoControls.volumePercent' => ({required Object percent}) => '音量 ${percent}%',
			'videoControls.pipErrors.androidVersion' => 'Android 8.0以降が必要です',
			'videoControls.pipErrors.iosVersion' => 'iOS 15.0以降が必要です',
			'videoControls.pipErrors.permissionDisabled' => 'ピクチャーインピクチャーが無効です。システム設定で有効にしてください。',
			'videoControls.pipErrors.notSupported' => 'デバイスはピクチャーインピクチャーモードをサポートしていません',
			'videoControls.pipErrors.voSwitchFailed' => 'ピクチャーインピクチャーの映像出力切替に失敗しました',
			'videoControls.pipErrors.failed' => 'ピクチャーインピクチャーの開始に失敗しました',
			'videoControls.pipErrors.prepareFailed' => 'ピクチャーインピクチャーを準備できませんでした',
			'videoControls.pipErrors.unknown' => ({required Object error}) => 'エラーが発生しました: ${error}',
			'videoControls.chapters' => 'チャプター',
			'videoControls.noChaptersAvailable' => 'チャプターがありません',
			'videoControls.queue' => 'キュー',
			'videoControls.noQueueItems' => 'キューにアイテムがありません',
			'videoControls.noAudioDevicesAvailable' => 'オーディオデバイスがありません',
			'videoControls.searchSubtitles' => '字幕を検索',
			'videoControls.language' => '言語',
			'videoControls.noSubtitlesFound' => '字幕が見つかりません',
			'videoControls.subtitleDownloaded' => '字幕をダウンロードしました',
			'videoControls.subtitleDownloadedNotApplied' => '字幕はダウンロードされましたが、選択できませんでした',
			'videoControls.subtitleDownloadFailed' => '字幕のダウンロードに失敗しました',
			'videoControls.searchLanguages' => '言語を検索…',
			'videoControls.skipIntro' => 'イントロをスキップ',
			'videoControls.skipCredits' => 'クレジットをスキップ',
			'videoControls.nextEpisode' => '次のエピソード',
			'videoControls.subtitleTrack' => ({required Object n}) => 'トラック${n}',
			'videoControls.subtitleFile' => ({required Object name}) => '字幕${name}',
			'videoControls.forcedTrack' => ({required Object label}) => '${label}（強制）',
			'videoControls.osdSubtitlesOff' => '字幕: オフ',
			'videoControls.osdSubtitles' => ({required Object track}) => '字幕: ${track}',
			'videoControls.osdAudio' => ({required Object track}) => '音声: ${track}',
			'messages.markedAsWatched' => '視聴済みにしました',
			'messages.markedAsUnwatched' => '未視聴にしました',
			'messages.markedAsWatchedOffline' => '視聴済みにしました（オンライン時に同期）',
			'messages.markedAsUnwatchedOffline' => '未視聴にしました（オンライン時に同期）',
			'messages.autoRemovedWatchedDownload' => ({required Object title}) => '自動削除: ${title}',
			'messages.autoRemovedWatchedDownloads' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n, one: '視聴済みの${n}件のダウンロードを自動削除しました', other: '視聴済みダウンロードを${n}件自動削除しました', ), 
			'messages.removedFromContinueWatching' => '視聴中から削除しました',
			'messages.errorLoading' => ({required Object error}) => 'エラー: ${error}',
			'messages.searchPartialResults' => '一部のメディアサーバーを検索できませんでした。利用可能な結果を表示しています。',
			'messages.streamInterrupted' => 'ストリームが中断されました。再生を押すかシークして再試行してください。',
			'messages.liveStreamInterrupted' => 'ライブストリームが中断されました。再生を押して再試行してください。',
			'messages.fileInfoNotAvailable' => 'ファイル情報が利用できません',
			'messages.playbackAuthenticationRequired' => 'このアイテムを再生するには、メディアサーバーにもう一度サインインしてください。',
			'messages.playbackServerUnavailable' => 'メディアサーバーを利用できません。しばらくしてからもう一度お試しください。',
			'messages.playbackDataInvalid' => 'サーバーから無効な再生情報が返されました。',
			'messages.playbackCancelled' => '再生がキャンセルされました。',
			'messages.playbackFailed' => '再生を開始できませんでした。',
			'messages.playbackFailedDetail' => ({required Object error}) => '再生を開始できませんでした: ${error}',
			'messages.audioOutputFailed' => 'オーディオ出力が応答しなくなりました。テレビやレシーバーの音声接続を確認してください。他のアプリでも音が出ない場合は、デバイスを再起動してください。',
			'messages.mediaUnavailable' => 'このコンテンツは利用できなくなりました。',
			'messages.errorLoadingFileInfo' => ({required Object error}) => 'ファイル情報の読み込みエラー: ${error}',
			'messages.errorLoadingSeries' => 'シリーズの読み込みエラー',
			'messages.musicNotSupported' => '音楽の再生はまだサポートされていません',
			'messages.noDescriptionAvailable' => '説明はありません',
			'messages.noProfilesAvailable' => '利用可能なプロフィールがありません',
			'messages.contactAdminForProfiles' => 'プロフィールを追加するには、サーバー管理者に連絡してください',
			'messages.unableToDetermineLibrarySection' => 'このアイテムのライブラリセクションを判別できません',
			'messages.logsCleared' => 'ログをクリアしました',
			'messages.logsCopied' => 'ログをクリップボードにコピーしました',
			'messages.noLogsAvailable' => 'ログがありません',
			'messages.libraryScanning' => ({required Object title}) => '「${title}」をスキャン中…',
			'messages.libraryScanStarted' => ({required Object title}) => '"${title}"のライブラリスキャンを開始しました',
			'messages.libraryScanFailed' => ({required Object error}) => 'ライブラリのスキャンに失敗しました: ${error}',
			'messages.metadataRefreshing' => ({required Object title}) => '「${title}」のメタデータを更新中…',
			'messages.metadataRefreshStarted' => ({required Object title}) => '"${title}"のメタデータ更新を開始しました',
			'messages.metadataRefreshFailed' => ({required Object error}) => 'メタデータの更新に失敗しました: ${error}',
			'messages.logoutConfirm' => 'ログアウトしてもよろしいですか？',
			'messages.logoutDeviceConfirm' => 'このデバイスの Luroka からログアウトしますか?キッズ プロファイル、サーバー アカウント、ダウンロードしたメディアを含むすべてのプロファイルがこのデバイスから削除されます。後で再度サインインできます。',
			'messages.noSeasonsFound' => 'シーズンが見つかりません',
			'messages.seasonsLoadFailed' => 'シーズンを読み込めませんでした',
			'messages.noEpisodesFound' => '最初のシーズンにエピソードが見つかりません',
			'messages.noEpisodesFoundGeneral' => 'エピソードが見つかりません',
			'messages.episodesLoadFailed' => 'エピソードを読み込めませんでした',
			'messages.noResultsFound' => '結果が見つかりません',
			'messages.sleepTimerSet' => ({required Object label}) => 'スリープタイマーを${label}に設定しました',
			'messages.noItemsAvailable' => 'アイテムがありません',
			'messages.failedToCreatePlayQueueNoItems' => '再生キューを作成できませんでした — アイテムがありません',
			'messages.failedPlayback' => ({required Object action, required Object error}) => '${action}に失敗しました: ${error}',
			'messages.switchingToCompatiblePlayer' => '互換性のあるプレーヤーに切り替え中…',
			'messages.serverLimitTitle' => '再生に失敗しました',
			'messages.serverLimitBody' => 'サーバーエラー（HTTP 500）。帯域幅/トランスコード制限により拒否された可能性があります。所有者に調整を依頼してください。',
			'messages.mediaUnreadableTitle' => 'ファイルを利用できません',
			'messages.mediaUnreadableBody' => 'サーバーはこのアイテムを見つけましたが、そのファイルを読み取れませんでした（HTTP 404）。ファイルが移動・削除されたか、ストレージがオフラインの可能性があります。サーバーの管理者にファイルの確認とライブラリの再スキャンを依頼してください。',
			'messages.serverBusyTitle' => 'ストリームを利用できません',
			'messages.serverBusyBody' => 'サーバーがこのファイルのストリーミングを繰り返し拒否しました（HTTP 503）。サーバーが再起動中またはビジー状態か、ファイルのストレージがオフラインの可能性があります。しばらくしてからもう一度お試しください。問題が続く場合は、サーバーの所有者にサーバーとファイルのストレージを確認するよう依頼してください。',
			'messages.playbackNotAllowedTitle' => '再生が許可されていません',
			'messages.playbackNotAllowedBody' => 'サーバーがこのアイテムのストリーミングを拒否しました（HTTP 403）。お使いのアカウントに再生の権限がないか、サーバーがローカルネットワーク内での再生のみを許可している可能性があります。',
			'messages.logsUploaded' => 'ログをアップロードしました',
			'messages.logsUploadFailed' => 'ログのアップロードに失敗しました',
			'messages.logId' => 'ログID',
			'messages.burnedSubtitlesUseMenu' => '字幕はこのストリームに焼き付けられています。字幕メニューから変更してください。',
			'messages.noVideoUrl' => '利用可能な動画URLがありません',
			'messages.playbackNoMediaSources' => 'サーバーから再生可能なメディアソースが返されませんでした',
			'messages.playbackDataNotPrepared' => '再生データの準備が完了する前に再生が開始されました',
			'messages.streamSelectionUnavailable' => 'このソースではストリームを選択できません',
			'messages.streamSelectionFailed' => '選択したストリームを適用できませんでした',
			'messages.trackSelectionNotRemembered' => 'このトラック選択は現在の再生にのみ適用されます。',
			'messages.serverUnavailableForProfile' => '現在のプロフィールで利用可能なサーバーがありません',
			'messages.logSupportReference' => 'サポート参照番号',
			'messages.copyFullLogId' => 'ログID全体をコピー',
			'sourceLibraries.title' => 'サーバーとライブラリ',
			'sourceLibraries.description' => 'ホーム、検索、見つける、スタジオでLurokaが使用するライブラリを選択してください。ホーム行の順序は個別にカスタマイズできます。',
			'sourceLibraries.partial' => '一部のサーバーを確認できませんでした。それらのライブラリの保存済み選択は維持されます。更新して再試行してください。',
			'sourceLibraries.loadFailed' => 'ライブラリを読み込めませんでした。接続を確認して再試行してください。',
			'sourceLibraries.notSelected' => '選択したライブラリでは利用できません。',
			'sourceLibraries.checkOthers' => '他の接続済みソースを確認',
			'sourceLibraries.otherSources' => '他の接続済みソースで利用可能',
			'sourceLibraries.playOnce' => '1回再生',
			'sourceLibraries.includeLibrary' => 'このライブラリを含める',
			'sourceLibraries.noOthers' => '他の接続済みソースにコピーは見つかりませんでした。',
			'sourceLibraries.chooseOne' => '続行するには少なくとも1つのライブラリを選択してください。',
			'subtitlingStyling.text' => 'テキスト',
			'subtitlingStyling.border' => '枠線',
			'subtitlingStyling.background' => '背景',
			'subtitlingStyling.fontSize' => 'フォントサイズ',
			'subtitlingStyling.textColor' => 'テキストの色',
			'subtitlingStyling.borderSize' => '枠線サイズ',
			'subtitlingStyling.borderColor' => '枠線の色',
			'subtitlingStyling.backgroundOpacity' => '背景の不透明度',
			'subtitlingStyling.backgroundColor' => '背景色',
			'subtitlingStyling.position' => '位置',
			'subtitlingStyling.assOverride' => 'ASSオーバーライド',
			'subtitlingStyling.overrideScale' => '拡大縮小',
			'subtitlingStyling.overrideForce' => '強制',
			'subtitlingStyling.overrideStrip' => 'スタイルを削除',
			'subtitlingStyling.positionTop' => '上',
			'subtitlingStyling.positionBottom' => '下',
			'subtitlingStyling.useMargins' => '余白を使用',
			'subtitlingStyling.useMarginsDescription' => 'テキスト字幕を動画の外側の領域に表示できるようにします。スタイル付き字幕は元の配置を維持する場合があります。',
			'subtitlingStyling.anchorToScreen' => '画面に固定',
			'subtitlingStyling.anchorToScreenDescription' => 'ワイドスクリーン映像の下にある黒帯にテキスト字幕を表示します',
			'subtitlingStyling.bold' => '太字',
			'subtitlingStyling.italic' => '斜体',
			_ => null,
		} ?? switch (path) {
			'subtitlingStyling.renderResolution' => 'レンダリング解像度',
			'subtitlingStyling.renderResolutionScreen' => '画面解像度',
			'subtitlingStyling.renderResolutionVideo' => '動画解像度',
			'mpvConfig.title' => 'mpv.conf',
			'mpvConfig.description' => '高度な動画プレーヤー設定',
			'mpvConfig.presets' => 'プリセット',
			'mpvConfig.noPresets' => '保存済みプリセットがありません',
			'mpvConfig.saveAsPreset' => 'プリセットとして保存…',
			'mpvConfig.presetName' => 'プリセット名',
			'mpvConfig.presetNameHint' => 'プリセットの名前を入力',
			'mpvConfig.loadPreset' => '読み込み',
			'mpvConfig.deletePreset' => '削除',
			'mpvConfig.presetSaved' => 'プリセットを保存しました',
			'mpvConfig.presetLoaded' => 'プリセットを読み込みました',
			'mpvConfig.presetDeleted' => 'プリセットを削除しました',
			'mpvConfig.confirmDeletePreset' => 'このプリセットを削除してもよろしいですか？',
			'mpvConfig.configPlaceholder' => 'gpu-api=vulkan\nhwdec=auto\n# comment',
			'mpvConfig.lineHint' => 'option=value',
			'mpvConfig.addLine' => '行を追加',
			'mpvConfig.removeLine' => '行を削除',
			'mpvConfig.embeddedVoHint' => 'Linux では vo、gpu-context、gpu-api は無視されます。埋め込み動画は常にビデオプレーン上で vo=libmpv を通してレンダリングされ、gpu-next（ArtCNN のようなコンピュートシェーダーに必要）は埋め込みでは実行できません。',
			'dialog.confirmAction' => '操作の確認',
			'profiles.manageProfiles' => 'プロファイルの管理',
			'profiles.quickAccess' => 'クイックアクセス',
			'profiles.signOutDevice' => 'このデバイスからサインアウトする',
			'profiles.addLurokaProfile' => 'Lurokaプロフィールを追加',
			'profiles.switchingProfile' => 'プロフィールを切り替え中…',
			'profiles.deleteThisProfileTitle' => 'このプロフィールを削除しますか？',
			'profiles.deleteThisProfileMessage' => ({required Object displayName}) => '${displayName}を削除します。接続には影響しません。',
			'profiles.active' => 'アクティブ',
			'profiles.manage' => '管理',
			'profiles.delete' => '削除',
			'profiles.signOut' => 'サインアウト',
			'profiles.signOutPlexTitle' => 'Plexからサインアウトしますか？',
			'profiles.signOutPlexMessage' => ({required Object displayName}) => '${displayName}とすべてのPlex Homeユーザーを削除しますか？いつでも再度サインインできます。',
			'profiles.signOutPlexDeleteDownloads' => 'ダウンロードも削除',
			'profiles.signOutPlexDeleteDownloadsDescription' => 'そうでない場合はこのデバイスに残り、このアカウントに再サインインすると復元されます。',
			'profiles.signedOutPlex' => 'Plexからサインアウトしました。',
			'profiles.signOutFailed' => 'サインアウトに失敗しました。',
			'profiles.sectionTitle' => 'プロフィール',
			'profiles.summarySingle' => 'プロフィールを追加すると、管理対象ユーザーとローカルユーザーを併用できます',
			'profiles.summaryMultipleWithActive' => ({required Object count, required Object activeName}) => '${count}個のプロフィール · 使用中: ${activeName}',
			'profiles.summaryMultiple' => ({required Object count}) => '${count}個のプロフィール',
			'profiles.removeConnectionTitle' => '接続を削除しますか？',
			'profiles.removeConnectionMessage' => ({required Object displayName, required Object connectionLabel}) => '${displayName}の${connectionLabel}へのアクセスを削除します。他のプロフィールには残ります。',
			'profiles.deleteProfileTitle' => 'プロフィールを削除しますか？',
			'profiles.deleteProfileMessage' => ({required Object displayName}) => '${displayName}とその接続を削除します。サーバーは引き続き利用できます。',
			'profiles.profileNameLabel' => 'プロフィール名',
			'profiles.pinProtectionLabel' => 'PIN保護',
			'profiles.pinManagedByPlex' => 'PINはPlexで管理されています。plex.tvで編集してください。',
			'profiles.noPinSetEditOnPlex' => 'PINが設定されていません。PINを必須にするには、plex.tvでHomeユーザーを編集してください。',
			'profiles.setPin' => 'PINを設定',
			'profiles.setPinTitle' => 'PINを設定',
			'profiles.confirmPinTitle' => 'PINを確認',
			'profiles.pinSet' => 'PIN設定済み',
			'profiles.changePin' => '変更',
			'profiles.removePin' => '削除',
			'profiles.connectionsLabel' => '接続',
			'profiles.add' => '追加',
			'profiles.deleteProfileButton' => 'プロフィールを削除',
			'profiles.noConnectionsHint' => '接続がありません — このプロフィールを使うには接続を追加してください。',
			'profiles.noConnections' => '接続がありません',
			'profiles.plexHomeAccount' => 'Plex Homeアカウント',
			'profiles.plexAccountChip' => ({required Object account}) => 'Plexアカウント: ${account}',
			'profiles.plexAccountUserChip' => ({required Object account, required Object user}) => '${account}経由の${user}',
			'profiles.connectionDefault' => 'デフォルト',
			'profiles.connectionAs' => ({required Object displayName}) => '${displayName}として',
			'profiles.makeDefault' => 'デフォルトに設定',
			'profiles.removeConnection' => '削除',
			'profiles.profileRenamed' => 'プロフィール名を変更しました。',
			'profiles.borrowAddTo' => ({required Object displayName}) => '${displayName}に追加',
			'profiles.borrowExplain' => '別のプロフィールの接続を利用します。PINで保護されたプロフィールにはPINが必要です。',
			'profiles.borrowEmpty' => '利用できる接続はまだありません。',
			'profiles.borrowEmptySubtitle' => 'まず、別のプロフィールをPlex、JellyfinまたはEmbyに接続してください。',
			'profiles.borrowLoadFailed' => '利用可能な接続を読み込めませんでした。もう一度お試しください。',
			'profiles.borrowFromProfile' => ({required Object displayName}) => '${displayName}から利用',
			'profiles.borrowConnectionBorrowed' => '接続を追加しました。',
			'profiles.borrowFailed' => '接続を追加できませんでした。',
			'profiles.incorrectPin' => 'PINが正しくありません。',
			'profiles.incorrectPinTryAgain' => 'PINが正しくありません。もう一度お試しください。',
			'profiles.sourceProfileMissingParentAccount' => '元のプロフィールに親アカウントがありません。',
			'profiles.failedToLoadHomeUsers' => 'Plex Homeユーザーを読み込めませんでした。接続を確認して、もう一度お試しください。',
			'profiles.failedToVerifyPin' => 'PINを確認できませんでした。',
			'profiles.newProfile' => '新しいプロフィール',
			'profiles.profileNameHint' => '例：ゲスト、キッズ、ファミリールーム',
			'profiles.pinProtectionOptional' => 'PIN保護（オプション）',
			'profiles.pinExplain' => 'プロフィール切り替えには4桁のPINが必要です。',
			'profiles.continueButton' => '続ける',
			'profiles.pinsDontMatch' => 'PINが一致しません',
			'profiles.tokenIdentityMismatch' => 'Plexプロフィールのトークンから予期しないサーバーが特定されました',
			'connections.sectionTitle' => '接続',
			'connections.addConnection' => '接続を追加',
			'connections.addConnectionSubtitleNoProfile' => 'Plexでサインインするか、JellyfinまたはEmbyサーバーに接続',
			'connections.addConnectionSubtitleScoped' => ({required Object displayName}) => '${displayName}に追加：Plex、Jellyfin、Emby、または別のプロフィールの接続',
			'connections.sessionExpiredOne' => ({required Object name}) => '${name} のセッションの有効期限が切れました',
			'connections.sessionExpiredMany' => ({required Object count}) => '${count} 台のサーバーのセッションの有効期限が切れました',
			'connections.accessDeniedOne' => ({required Object name}) => '${name} がこのアカウントへのアクセスを拒否しました',
			'connections.accessDeniedMany' => ({required Object count}) => '${count} 台のサーバーがこのアカウントへのアクセスを拒否しました',
			'connections.signInAgain' => '再度サインイン',
			'connections.editMediaBrowserTitle' => ({required Object product}) => '${product}接続を編集',
			'connections.editMediaBrowserIntro' => ({required Object serverName}) => '${serverName}のURLを追加または削除します。Lurokaは到達可能なURLのうち、レイテンシーが最も低いものを使用します。',
			'serversAccounts.title' => 'サーバー＆アカウント',
			'serversAccounts.subtitle' => 'Plex、Jellyfin、Embyサーバーのサインイン状態',
			'serversAccounts.online' => 'オンライン',
			'serversAccounts.offline' => 'オフライン',
			'serversAccounts.unknown' => 'ここでは未サインイン',
			'serversAccounts.usedByNone' => 'どのプロフィールでも未使用',
			'serversAccounts.usedByOne' => ({required Object name}) => '${name}が使用中',
			'serversAccounts.usedByMany' => ({required Object name, required Object count}) => '${name}と他${count}人が使用中',
			'serversAccounts.serversOnline' => ({required Object total, required Object online}) => '${total}台中${online}台のサーバーがオンライン',
			'serversAccounts.noServers' => 'まだ何も接続されていません。PlexアカウントまたはJellyfin/Embyサーバーを追加してください。',
			'serversAccounts.editUrls' => 'サーバーURLを編集',
			'accountPreferences.sectionTitle' => 'アカウント設定',
			'accountPreferences.hubSubtitleSingle' => ({required Object account}) => '音声・字幕・ライブラリのオプションは${account}に保存されています',
			'accountPreferences.hubSubtitleMultiple' => ({required Object count}) => '音声・字幕・ライブラリのオプションは${count}個のアカウントに保存されています',
			'accountPreferences.pickAccount' => '各アカウントに独自の設定が保存されています。編集するアカウントを選択してください。',
			'accountPreferences.storedOnAccount' => 'これらのオプションはサーバー アカウントに保存され、他のデバイスを含め、そのアカウントを使用するすべての Luroka プロファイルとアプリによって共有されます。',
			'accountPreferences.noAccounts' => '設定できるアカウントがありません',
			'accountPreferences.noAccountsHint' => 'Plexにサインインするか、JellyfinまたはEmbyサーバーに接続すると、そのアカウントに保存された設定がここに表示されます。',
			'accountPreferences.unavailable' => 'このアカウントにアクセスできません',
			'accountPreferences.loadFailed' => 'この設定を読み込めませんでした',
			'accountPreferences.noPreference' => '指定なし',
			'accountPreferences.notSet' => '未設定',
			'accountPreferences.groups.audioAndSubtitles' => '音声と字幕',
			'accountPreferences.groups.libraryDisplay' => 'ライブラリ',
			'accountPreferences.groups.personalMedia' => '個人メディア',
			'accountPreferences.preferredAudioLanguage' => '優先音声言語',
			'accountPreferences.autoSelectAudio' => '言語で音声を選択',
			'accountPreferences.autoSelectAudioDescription' => 'オフにすると、ファイルでデフォルトとマークされた音声トラックがそのまま使われます。',
			'accountPreferences.preferredSubtitleLanguage' => '優先字幕言語',
			'accountPreferences.subtitleMode' => '字幕の自動表示',
			'accountPreferences.subtitleModes.none' => '手動選択',
			'accountPreferences.subtitleModes.noneDescription' => '自動では字幕をオンにしません。',
			'accountPreferences.subtitleModes.defaultMode' => 'トラックのフラグに従う',
			'accountPreferences.subtitleModes.defaultModeDescription' => '各字幕トラックに保存されたデフォルトと強制のフラグを使用します。',
			'accountPreferences.subtitleModes.always' => '常に有効',
			'accountPreferences.subtitleModes.alwaysDescription' => '優先言語の字幕トラックがあれば、常にオンにします。',
			'accountPreferences.subtitleModes.onlyForced' => '強制字幕のみ',
			'accountPreferences.subtitleModes.onlyForcedDescription' => '強制とマークされたトラックのみ読み込みます。',
			'accountPreferences.subtitleModes.smart' => '外国語音声時に表示',
			'accountPreferences.subtitleModes.smartDescription' => '音声が別の言語の場合にのみ字幕をオンにします。',
			'accountPreferences.subtitleAccessibility' => 'SDH字幕',
			'accountPreferences.subtitleAccessibilityOptions.preferNonSdh' => '非SDH字幕を優先',
			'accountPreferences.subtitleAccessibilityOptions.preferSdh' => 'SDH字幕を優先',
			'accountPreferences.subtitleAccessibilityOptions.onlySdh' => 'SDH字幕のみ',
			'accountPreferences.subtitleAccessibilityOptions.onlyNonSdh' => '非SDH字幕のみ',
			'accountPreferences.forcedSubtitles' => '強制字幕',
			'accountPreferences.forcedSubtitleOptions.preferNonForced' => '非強制字幕を優先',
			'accountPreferences.forcedSubtitleOptions.preferForced' => '強制字幕を優先',
			'accountPreferences.forcedSubtitleOptions.onlyForced' => '強制字幕のみ',
			'accountPreferences.forcedSubtitleOptions.onlyNonForced' => '非強制字幕のみ',
			'accountPreferences.displayMissingEpisodes' => '欠落エピソードを表示',
			'accountPreferences.displayMissingEpisodesDescription' => 'サーバーが把握しているがファイルがないエピソードを一覧表示します。',
			'accountPreferences.hidePlayedInLatest' => '「最新」の視聴済みアイテムを非表示',
			'accountPreferences.hidePlayedInLatestDescription' => 'すでに視聴したアイテムは、サーバーの「最新」に表示されません。',
			'accountPreferences.displayCollectionsView' => 'コレクションビューを表示',
			'accountPreferences.displayCollectionsViewDescription' => 'ライブラリに加えて、サーバーのコレクションビューを表示します。',
			'accountPreferences.rewatchingInNextUp' => '再視聴した番組を「次のエピソード」に残す',
			'accountPreferences.rewatchingInNextUpDescription' => '番組を見終えた後に再び見始めると、「次のエピソード」は番組を外さずに再視聴に追従します。',
			'accountPreferences.watchedIndicator' => '視聴済みマーク',
			'accountPreferences.watchedIndicatorOptions.none' => 'しない',
			'accountPreferences.watchedIndicatorOptions.moviesAndShows' => '映画とテレビ番組',
			'accountPreferences.watchedIndicatorOptions.movies' => '映画のみ',
			'accountPreferences.watchedIndicatorOptions.shows' => 'テレビ番組のみ',
			'accountPreferences.mediaReviewsVisibility' => '評価とレビュー',
			'accountPreferences.mediaReviewsOptions.usersAndCritics' => 'ユーザーと批評家',
			'accountPreferences.mediaReviewsOptions.usersOnly' => 'ユーザーのみ',
			'accountPreferences.mediaReviewsOptions.criticsOnly' => '批評家のみ',
			'accountPreferences.mediaReviewsOptions.nobody' => '非表示',
			'discover.title' => '探す',
			'discover.noContentAvailable' => 'コンテンツがありません',
			'discover.addMediaToLibraries' => 'ライブラリにメディアを追加してください',
			'discover.continueWatching' => '視聴を続ける',
			'discover.continueWatchingIn' => ({required Object library}) => '${library}の視聴を続ける',
			'discover.nextUp' => '次のエピソード',
			'discover.nextUpIn' => ({required Object library}) => '${library}の次のエピソード',
			'discover.recentlyAdded' => '最近追加されたコンテンツ',
			'discover.recentlyAddedIn' => ({required Object library}) => '${library}に最近追加されたコンテンツ',
			'discover.latestAlbumsIn' => ({required Object library}) => '${library}の最新アルバム',
			'discover.recentlyPlayedIn' => ({required Object library}) => '${library}で最近再生したコンテンツ',
			'discover.mostPlayedIn' => ({required Object library}) => '${library}で最も再生したコンテンツ',
			'discover.playEpisode' => ({required Object season, required Object episode}) => 'S${season}E${episode}',
			'discover.overview' => 'あらすじ',
			'discover.cast' => 'キャスト',
			'discover.extras' => '予告編とエクストラ',
			'discover.studio' => 'スタジオ',
			'discover.rating' => '評価',
			'discover.director' => '監督',
			'discover.directors' => '監督',
			'discover.movie' => '映画',
			'discover.tvShow' => 'テレビ番組',
			'discover.minutesLeft' => ({required Object minutes}) => '残り${minutes}分',
			'discover.moreLikeThis' => '似ている作品',
			'discover.titleCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n, one: '${n}タイトル', other: '${n}作品', ), 
			'discover.person.born' => '生年月日',
			'discover.person.died' => '没年月日',
			'discover.person.birthplace' => '出身地',
			'discover.person.dateWithAge' => ({required Object date, required Object age}) => '${date}（${age}歳）',
			'discover.person.dateWithAgeAtDeath' => ({required Object date, required Object age}) => '${date}（享年${age}歳）',
			'errors.searchFailed' => ({required Object error}) => '検索に失敗しました: ${error}',
			'errors.searchUnavailable' => '検索中にメディアサーバーへ接続できませんでした。',
			'errors.connectionTimeout' => ({required Object context}) => '${context}の読み込み中に接続がタイムアウトしました',
			'errors.connectionFailed' => 'メディアサーバーに接続できません',
			'errors.unableToLoad' => ({required Object context}) => '${context}を読み込めませんでした。もう一度お試しください。',
			'errors.noClientAvailable' => 'クライアントが利用できません',
			'errors.pleaseEnterToken' => 'トークンを入力してください',
			'errors.invalidToken' => '無効なトークン',
			'errors.failedToVerifyToken' => ({required Object error}) => 'トークンの検証に失敗しました: ${error}',
			'errors.failedToSwitchProfile' => ({required Object displayName}) => '${displayName}への切替に失敗しました',
			'errors.failedToDeleteProfile' => ({required Object displayName}) => '${displayName}の削除に失敗しました',
			'errors.failedToRate' => '評価を更新できませんでした',
			'errors.reasonTimedOut' => '接続がタイムアウトしました',
			'errors.reasonUnreachable' => 'メディアサーバーに接続できませんでした',
			'errors.reasonRefused' => 'メディアサーバーがリクエストを拒否しました',
			'errors.reasonNotFound' => 'この項目はメディアサーバー上に存在しません',
			'errors.reasonServerError' => 'メディアサーバーでエラーが発生しました',
			'errors.reasonCancelled' => 'リクエストがキャンセルされました',
			'errors.reasonUnexpected' => '予期しないエラーが発生しました',
			'libraries.tvLayoutTitle' => 'テレビのライブラリ選択',
			'libraries.tvQuickMenu' => 'クイックメニュー',
			'libraries.tvCinemaShelf' => 'シネマシェルフ',
			'libraries.tvPosterGallery' => 'ポスターギャラリー',
			'libraries.tvOpenLibrary' => 'ライブラリを開く',
			'libraries.tvLibraryPosition' => ({required Object total, required Object index}) => '${total} 件中 ${index} 件目',
			'libraries.title' => 'ライブラリ',
			'libraries.fallbackTitle' => 'ライブラリ',
			'libraries.scanLibraryFiles' => 'ライブラリファイルをスキャン',
			'libraries.scanLibrary' => 'ライブラリをスキャン',
			'libraries.analyze' => '解析',
			'libraries.analyzeLibrary' => 'ライブラリを解析',
			'libraries.refreshMetadata' => 'メタデータを更新',
			'libraries.emptyTrash' => 'ゴミ箱を空にする',
			'libraries.emptyingTrash' => ({required Object title}) => '「${title}」のゴミ箱を空にしています…',
			'libraries.trashEmptied' => ({required Object title}) => '「${title}」のゴミ箱を空にしました',
			'libraries.failedToEmptyTrash' => ({required Object error}) => 'ゴミ箱を空にできませんでした: ${error}',
			'libraries.analyzing' => ({required Object title}) => '「${title}」を解析中…',
			'libraries.analysisStarted' => ({required Object title}) => '「${title}」の解析を開始しました',
			'libraries.failedToAnalyze' => ({required Object error}) => 'ライブラリの解析に失敗しました: ${error}',
			'libraries.noLibrariesFound' => 'ライブラリが見つかりません',
			'libraries.allLibrariesHidden' => 'すべてのライブラリが非表示です',
			'libraries.hiddenLibrariesCount' => ({required Object count}) => '非表示のライブラリ (${count})',
			'libraries.thisLibraryIsEmpty' => 'このライブラリは空です',
			'libraries.noItemsMatchFilters' => '有効なフィルターに一致する項目はありません',
			'libraries.resetFilters' => 'フィルターをリセット',
			'libraries.all' => 'すべて',
			'libraries.clearAll' => 'すべてクリア',
			'libraries.scanLibraryConfirm' => ({required Object title}) => '"${title}"をスキャンしてもよろしいですか？',
			'libraries.analyzeLibraryConfirm' => ({required Object title}) => '"${title}"を解析してもよろしいですか？',
			'libraries.refreshMetadataConfirm' => ({required Object title}) => '"${title}"のメタデータを更新してもよろしいですか？',
			'libraries.emptyTrashConfirm' => ({required Object title}) => '"${title}"のゴミ箱を空にしてもよろしいですか？',
			'libraries.manageLibraries' => 'ライブラリを管理',
			'libraries.sort' => '並べ替え',
			'libraries.sortBy' => '並べ替え順',
			'libraries.filters' => 'フィルター',
			'libraries.confirmActionMessage' => 'この操作を実行してもよろしいですか？',
			'libraries.showLibrary' => 'ライブラリを表示',
			'libraries.hideLibrary' => 'ライブラリを非表示',
			'libraries.libraryOptions' => 'ライブラリオプション',
			'libraries.content' => 'ライブラリコンテンツ',
			'libraries.selectLibrary' => 'ライブラリを選択',
			'libraries.filtersWithCount' => ({required Object count}) => 'フィルター (${count})',
			'libraries.noRecommendations' => 'おすすめがありません',
			'libraries.noCollections' => 'このライブラリにコレクションがありません',
			'libraries.noFoldersFound' => 'フォルダが見つかりません',
			'libraries.folders' => 'フォルダ',
			'libraries.tabs.recommended' => 'おすすめ',
			'libraries.tabs.browse' => 'ブラウズ',
			'libraries.tabs.collections' => 'コレクション',
			'libraries.tabs.playlists' => 'プレイリスト',
			'libraries.groupings.title' => 'グループ',
			'libraries.groupings.all' => 'すべて',
			'libraries.groupings.movies' => '映画',
			'libraries.groupings.shows' => 'テレビ番組',
			'libraries.groupings.seasons' => 'シーズン',
			'libraries.groupings.episodes' => 'エピソード',
			'libraries.groupings.artists' => 'アーティスト',
			'libraries.groupings.albums' => 'アルバム',
			'libraries.groupings.tracks' => '曲',
			'libraries.groupings.folders' => 'フォルダ',
			'libraries.filterCategories.genre' => 'ジャンル',
			'libraries.filterCategories.year' => '年',
			'libraries.filterCategories.contentRating' => '視聴年齢区分',
			'libraries.filterCategories.tag' => 'タグ',
			'libraries.filterCategories.unwatched' => '未視聴',
			'libraries.filterCategories.unplayed' => '未再生',
			'libraries.filterCategories.favorites' => 'お気に入り',
			'libraries.filterCategories.filePath' => 'ファイルパス',
			'libraries.sortLabels.title' => 'タイトル',
			'libraries.sortLabels.dateAdded' => '追加日',
			'libraries.sortLabels.releaseDate' => 'リリース日',
			'libraries.sortLabels.rating' => '評価',
			'libraries.sortLabels.communityRating' => 'コミュニティ評価',
			'libraries.sortLabels.criticRating' => '批評家評価',
			'libraries.sortLabels.userRating' => 'ユーザー評価',
			'libraries.sortLabels.datePlayed' => '再生日',
			'libraries.sortLabels.playCount' => '再生回数',
			'libraries.sortLabels.productionYear' => '製作年',
			'libraries.sortLabels.runtime' => '再生時間',
			'libraries.sortLabels.officialRating' => '公式レーティング',
			'libraries.sortLabels.premiereDate' => '初公開日',
			'libraries.sortLabels.startDate' => '開始日',
			'libraries.sortLabels.airTime' => '放送時刻',
			'libraries.sortLabels.studio' => 'スタジオ',
			'libraries.sortLabels.random' => 'ランダム',
			'libraries.sortLabels.dateShared' => '共有日',
			'libraries.sortLabels.latestEpisodeAirDate' => '最新エピソード放送日',
			'libraries.sortLabels.lastEpisodeDateAdded' => '最新エピソード追加日',
			'libraries.sortLabels.dateDownloaded' => 'ダウンロード日',
			'libraries.sortLabels.size' => 'サイズ',
			'libraries.sortLabels.library' => 'ライブラリ',
			'libraries.advancedFilters.include' => '含む',
			'libraries.advancedFilters.exclude' => '除外',
			'libraries.advancedFilters.any' => '任意',
			'libraries.advancedFilters.yes' => 'はい',
			'libraries.advancedFilters.no' => 'いいえ',
			'libraries.advancedFilters.not' => ({required Object value}) => '${value}以外',
			'libraries.advancedFilters.valueCount' => ({required Object count}) => '${count}件選択',
			'libraries.advancedFilters.valueCountExcluded' => ({required Object count}) => '${count}件除外',
			'libraries.advancedFilters.searchValues' => '値を検索',
			'libraries.advancedFilters.noValues' => '値なし',
			'libraries.advancedFilters.matchContains' => '含む',
			'libraries.advancedFilters.matchNotContains' => '含まない',
			'libraries.advancedFilters.matchIs' => '一致',
			'libraries.advancedFilters.matchIsNot' => '不一致',
			'libraries.advancedFilters.matchBeginsWith' => 'で始まる',
			'libraries.advancedFilters.matchEndsWith' => 'で終わる',
			'libraries.advancedFilters.textHint' => '入力してフィルター',
			'libraries.advancedFilters.from' => 'から',
			'libraries.advancedFilters.to' => 'まで',
			'libraries.advancedFilters.range' => ({required Object from, required Object to}) => '${from}〜${to}',
			'libraries.advancedFilters.atLeast' => ({required Object value}) => '${value}以上',
			'libraries.advancedFilters.atMost' => ({required Object value}) => '${value}以下',
			'libraries.advancedFilters.dateLastDays' => ({required Object count}) => '過去${count}日間',
			'libraries.advancedFilters.dateLastYear' => '過去1年間',
			'libraries.advancedFilters.dateOlderThanDays' => ({required Object count}) => '${count}日より前',
			'libraries.advancedFilters.dateOlderThanYear' => '1年以上前',
			'about.title' => 'アプリについて',
			'about.openSourceLicenses' => 'オープンソースライセンス',
			'about.versionLabel' => ({required Object version}) => 'バージョン ${version}',
			'about.appDescription' => 'Flutter製の美しいPlex・Jellyfin・Embyクライアント',
			'about.customSource' => 'ソースコード',
			'about.basedOnLuroka' => 'Plezyベース',
			'about.viewLicensesDescription' => 'サードパーティライブラリのライセンスを表示',
			'about.appSection' => 'アプリ',
			'about.communitySection' => 'コミュニティ',
			'about.creditsSection' => 'クレジット',
			'about.legalSection' => '法的情報',
			'about.versionMeta' => ({required Object version, required Object build, required Object platform}) => 'v${version} (${build}) · ${platform}',
			'about.versionMetaNoBuild' => ({required Object version, required Object platform}) => 'v${version} · ${platform}',
			'about.versionUnavailable' => 'バージョン情報なし',
			'about.versionDetails' => 'バージョン詳細',
			'about.versionDetailsTitle' => ({required Object version, required Object build}) => 'Luroka ${version} (${build})',
			'about.platformLine' => ({required Object platform}) => 'プラットフォーム: ${platform}',
			'about.deviceLine' => ({required Object model}) => 'デバイス: ${model}',
			'about.packageLine' => ({required Object package}) => 'パッケージ: ${package}',
			'about.localeLine' => ({required Object locale}) => '言語: ${locale}',
			'about.copyDetails' => '詳細をコピー',
			'about.detailsCopied' => 'アプリの詳細をコピーしました',
			'about.detailsCopyFailed' => 'アプリの詳細をコピーできませんでした',
			'about.checkForUpdatesDescription' => 'GitHubで新しいリリースを確認',
			'about.checkingForUpdates' => 'アップデートを確認中…',
			'about.whatsNew' => '新着情報',
			'about.releaseNotesUnavailable' => 'リリースノートはありません。',
			'about.sourceCodeDescription' => 'GitHub上のLuroka',
			'about.reportIssue' => '問題を報告',
			'about.reportIssueDescription' => '何がうまくいかなかったか教えてください',
			'about.documentation' => 'ドキュメント',
			'about.documentationDescription' => 'セットアップ、機能、ビルドに関する注意事項',
			'about.upstreamProjectDescription' => 'edde746とコントリビューターによるオープンソースプロジェクト',
			'about.upstreamWebsite' => 'Lurokaウェブサイト',
			'about.attribution' => 'データ＆帰属',
			'about.attributionDescription' => 'メタデータ、評価、商標',
			'about.attributionBody' => 'この製品はTMDB APIを使用していますが、TMDBの承認や認証を受けていません。人気リスト、メタデータ、IMDb評価はCinemeta が提供しています。評価にはソースのラベルが保持されます。',
			'about.trademarkNotices' => 'Plex、Jellyfin、Emby、Trakt、Simkl、MyAnimeList、AniList、TMDBおよび関連するマークはそれぞれの所有者の商標です。Lurokaはこれらと提携または承認されたものではありません。',
			'about.privacyPolicy' => 'プライバシーポリシー',
			'about.privacyPolicyDescription' => 'データの取り扱いについて',
			'about.gplLicense' => 'GNU GPL-3.0ライセンス',
			'about.gplLicenseDescription' => 'Lurokaはフリーソフトウェアです',
			'about.linkOpenFailed' => 'このリンクを開けませんでした',
			'about.opensInBrowser' => 'ブラウザで開きます',
			'about.footer' => 'LurokaはGPL-3.0に基づくフリーソフトウェアで、オープンソースプロジェクトLurokaをベースに構築されています。',
			'about.copyright' => ({required Object year}) => '© ${year} Lurokaコントリビューター',
			'serverSelection.noServersFoundForAccount' => ({required Object username, required Object email}) => '${username} (${email})のサーバーが見つかりません',
			'serverSelection.failedToLoadServers' => ({required Object error}) => 'サーバーの読み込みに失敗しました: ${error}',
			'serverSelection.noValidServers' => 'このアカウントで利用可能なサーバーが見つかりませんでした',
			'hubDetail.title' => 'タイトル',
			'hubDetail.releaseYear' => '公開年',
			'hubDetail.dateAdded' => '追加日',
			'hubDetail.rating' => '評価',
			'hubDetail.noItemsFound' => 'アイテムが見つかりません',
			'logs.previousSession' => '前回のセッション',
			'logs.currentSession' => '現在のセッション',
			'logs.clearLogs' => 'ログをクリア',
			'logs.copyLogs' => 'ログをコピー',
			'logs.uploadLogs' => 'ログをアップロード',
			'startup.failedTitle' => 'Lurokaを起動できませんでした',
			'startup.failedBody' => '起動中に問題が発生しました。以下の詳細に失敗の原因が示されています。',
			'startup.failedBodyRepairable' => 'Lurokaの保存済み設定ファイルが破損しているため、Lurokaを起動する前に再構築する必要があります。再試行しても解決しません —「ストレージを修復」を選択してください。',
			'startup.phaseLabel' => 'ステップ',
			'startup.showDetails' => '詳細を表示',
			'startup.hideDetails' => '詳細を非表示',
			'startup.copyDetails' => '詳細をコピー',
			'startup.detailsCopied' => '詳細をクリップボードにコピーしました',
			'startup.uploadDetails' => '詳細をアップロード',
			'startup.repairStorage' => 'ストレージを修復',
			'startup.repairTitle' => '保存データを修復しますか？',
			'startup.repairBodyCommon' => 'Lurokaの設定ファイルが破損しており読み取れません。修復するとすべての設定がデフォルトにリセットされます。',
			'startup.repairBodyOneCredential' => '保存済みのサインインの1つが破損しており読み取れません。修復するとその1つだけが削除され、他の設定には影響しません。',
			'startup.repairBodySignInsKept' => 'サーバーとプロフィールはサインインしたままになります。',
			'startup.repairBodySignInsLost' => '保存済みのサインインを保護するキーをこのファイルから復元できないため、すべてのサーバーとプロフィールに再度サインインする必要があります。メディアサーバー上のデータには影響ありません。',
			'startup.repairBodySessionsUncertain' => 'トラッカー（MAL、AniList、Simkl、Trakt）とSeerrは別途保存されており、保持されるかどうかは不明です。Lurokaは保持した内容を正確にお知らせします。',
			'startup.repairConfirm' => '修復',
			'startup.repairSucceeded' => 'ストレージを修復しました',
			'startup.repairNeedsRestart' => 'ストレージを修復しました — 再起動が必要です',
			'startup.restartRequiredBody' => 'データは修復されましたが、Lurokaはそれを使用する前に再起動する必要があります。Lurokaを閉じて再度開いてください。',
			'startup.quitLuroka' => 'Lurokaを終了',
			'startup.repairFailed' => '修復に失敗しました',
			'startup.repairKeptSignIns' => 'サーバーとプロフィールはサインインしたままです。',
			'startup.repairLostSignIns' => '保存済みのサインインを保護するキーを復元できませんでした。すべてのサーバーとプロフィールに再度サインインする必要があります。',
			'startup.repairLostSessions' => '少なくとも1つのトラッカーまたはSeerr接続が失われたため、再接続が必要です。',
			'startup.backupTitle' => '破損したファイルのコピーを保持しました',
			'startup.backupWarning' => 'このコピーにはサインイン資格情報が含まれています。アップロードや共有はしないでください。',
			'startup.deleteBackup' => 'コピーを削除',
			'startup.backupDeleted' => 'コピーを削除しました。',
			'startup.previousFailureTitle' => '前回、Lurokaは起動に失敗しました',
			'licenses.relatedPackages' => '関連パッケージ',
			'licenses.license' => 'ライセンス',
			'licenses.licenseNumber' => ({required Object number}) => 'ライセンス ${number}',
			'licenses.licensesCount' => ({required Object count}) => '${count}件のライセンス',
			'licenses.searchHint' => 'パッケージを検索',
			'licenses.noResults' => ({required Object query}) => '"${query}"に一致するパッケージはありません',
			'licenses.clearSearch' => '検索をクリア',
			'navigation.libraries' => 'ライブラリ',
			'navigation.downloads' => 'ダウンロード',
			'navigation.liveTv' => 'ライブTV',
			'navigation.explore' => '見つける',
			'explore.title' => '見つける',
			'explore.selectSource' => 'ソースを選択',
			'explore.rows.watchlist' => 'ウォッチリスト',
			'explore.rows.recommendedMovies' => 'おすすめの映画',
			'explore.rows.recommendedShows' => 'おすすめのテレビ番組',
			'explore.rows.trendingMovies' => 'トレンドの映画',
			'explore.rows.trendingShows' => 'トレンドのテレビ番組',
			'explore.rows.popularMovies' => '人気の映画',
			'explore.rows.popularShows' => '人気のテレビ番組',
			'explore.rows.trendingAnime' => 'トレンドのアニメ',
			'explore.rows.suggestedAnime' => 'おすすめのアニメ',
			'explore.rows.airingAnime' => '放送中の注目アニメ',
			'explore.rows.popularAnime' => '人気のアニメ',
			'explore.rows.trending' => 'トレンド',
			'explore.rows.comingSoon' => '近日公開',
			'explore.rows.upcomingMovies' => '近日公開の映画',
			'explore.rows.upcomingShows' => '放送予定の番組',
			'explore.status.airing' => '放送中',
			'explore.status.ended' => '放送終了',
			'explore.status.canceled' => '打ち切り',
			'explore.status.upcoming' => '放送予定',
			'explore.episodeCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n, one: '${n}エピソード', other: '${n}話', ), 
			'explore.cast' => 'キャスト',
			'explore.characters' => 'キャラクター',
			'explore.addToWatchlist' => 'ウォッチリストに追加',
			'explore.removeFromWatchlist' => 'ウォッチリストから削除',
			'explore.addedToWatchlist' => 'ウォッチリストに追加しました',
			'explore.removedFromWatchlist' => 'ウォッチリストから削除しました',
			'explore.watchlistUpdateFailed' => 'ウォッチリストを更新できませんでした',
			'explore.watchlistNoMatch' => 'このアイテムに一致するウォッチリスト項目が見つかりませんでした',
			'explore.notInLibrary' => 'ライブラリにありません',
			'explore.inTheseLibraries' => 'これらのライブラリにあります',
			'explore.checkingLibrary' => 'ライブラリを確認中…',
			'explore.libraryCheckFailed' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n, one: '${n}台のサーバーを確認できませんでした', other: '${n}台のサーバーを確認できませんでした', ), 
			'explore.emptyTitle' => 'まだ何もありません',
			'explore.emptyMessage' => ({required Object source}) => '${source}にコンテンツが追加されると、ここに表示されます。',
			'explore.searchHint' => ({required Object source}) => '${source}を検索',
			'explore.searchEmpty' => ({required Object query}) => '「${query}」の結果が見つかりません',
			'explore.searchPrompt' => ({required Object source}) => '${source}で映画やテレビ番組を検索します。',
			'explore.searchFailed' => '検索に失敗しました。接続を確認してもう一度お試しください。',
			'explore.badge.rankPopular' => ({required Object n}) => '人気 #${n}',
			'explore.badge.rankAiring' => ({required Object n}) => '放送中 #${n}',
			'explore.badge.rankRated' => ({required Object n}) => '評価 #${n}',
			'explore.badge.rankTrending' => ({required Object n}) => '急上昇 #${n}',
			'explore.badge.rankSeasonal' => ({required Object n, required Object season}) => '#${n}（${season}）',
			'explore.badge.watchingNow' => ({required Object n}) => '${n}人視聴中',
			'explore.badge.available' => '視聴可能',
			'explore.badge.partiallyAvailable' => '一部視聴可能',
			'explore.badge.availableIn4k' => '4K対応',
			'explore.badge.requested' => 'リクエスト済み',
			'explore.badge.pendingApproval' => '承認待ち',
			'explore.badge.processing' => '処理中',
			'explore.badge.declined' => '却下',
			'explore.badge.requestFailed' => 'リクエスト失敗',
			'explore.badge.requested4k' => '4Kリクエスト済み',
			'explore.badge.seasonsAvailable' => ({required Object available, required Object total}) => 'シーズン ${available}/${total}',
			'explore.badge.nextEpisodeIn' => ({required Object episode, required Object duration}) => 'エピソード${episode} あと${duration}',
			'explore.badge.nextAiringIn' => ({required Object duration}) => '次回 あと${duration}',
			'explore.badge.episodesShort' => ({required Object n}) => '${n}話',
			'explore.badge.minutesPerEpisode' => ({required Object n}) => '${n}分/話',
			'explore.badge.adult' => '18+',
			'explore.stats.listed' => ({required Object n}) => '登録者 ${n}人',
			'explore.stats.viewersDay' => ({required Object n}) => '本日${n}人が視聴',
			'explore.stats.viewersWeek' => ({required Object n}) => '今週${n}人が視聴',
			'explore.stats.viewersMonth' => ({required Object n}) => '今月${n}人が視聴',
			'explore.stats.viewersYear' => ({required Object n}) => '今年${n}人が視聴',
			'explore.stats.viewersAllTime' => ({required Object n}) => '累計視聴者${n}人',
			'explore.stats.planning' => ({required Object n}) => '${n}人が視聴予定',
			'explore.stats.favorited' => ({required Object n}) => 'お気に入り ${n}件',
			'explore.stats.dropRate' => ({required Object percent}) => '${percent}が視聴中止',
			'explore.stats.comments' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n, one: '${n}件のコメント', other: 'コメント ${n}件', ), 
			'explore.stats.votes' => ({required Object n}) => '投票 ${n}件',
			'explore.stats.watching' => ({required Object n}) => '${n}人が視聴中',
			'explore.stats.completed' => ({required Object n}) => '${n}人が視聴済み',
			'explore.stats.onHold' => ({required Object n}) => '${n}人が保留中',
			'explore.stats.dropped' => ({required Object n}) => '${n}人が視聴中止',
			_ => null,
		} ?? switch (path) {
			'explore.season.winter' => '冬',
			'explore.season.spring' => '春',
			'explore.season.summer' => '夏',
			'explore.season.fall' => '秋',
			'explore.season.withYear' => ({required Object season, required Object year}) => '${season} ${year}',
			'explore.format.tv' => 'TV',
			'explore.format.tvShort' => 'TV短編',
			'explore.format.movie' => '映画',
			'explore.format.special' => 'スペシャル',
			'explore.format.ova' => 'OVA',
			'explore.format.ona' => 'ONA',
			'explore.format.music' => '音楽',
			'explore.format.other' => 'その他',
			'explore.sourceMaterial.original' => 'オリジナル',
			'explore.sourceMaterial.manga' => '漫画',
			'explore.sourceMaterial.lightNovel' => 'ライトノベル',
			'explore.sourceMaterial.novel' => '小説',
			'explore.sourceMaterial.visualNovel' => 'ビジュアルノベル',
			'explore.sourceMaterial.game' => 'ゲーム',
			'explore.sourceMaterial.webComic' => 'Web漫画',
			'explore.sourceMaterial.musicRelease' => '音楽',
			'explore.sourceMaterial.otherMedia' => 'その他',
			'explore.creditRole.actor' => '俳優',
			'explore.creditRole.director' => '監督',
			'explore.creditRole.writer' => '脚本',
			'explore.creditRole.producer' => 'プロデューサー',
			'explore.creditRole.creator' => '原作者',
			'explore.creditRole.composer' => '作曲家',
			'explore.relation.prequel' => '前日譚',
			'explore.relation.sequel' => '続編',
			'explore.relation.sideStory' => 'サイドストーリー',
			'explore.relation.spinOff' => 'スピンオフ',
			'explore.relation.alternativeVersion' => '別バージョン',
			'explore.relation.summary' => '総集編',
			'explore.relation.parentStory' => '親作品',
			'explore.relation.adaptation' => '原作',
			'explore.relation.other' => '関連作品',
			'explore.broadcast' => ({required Object day, required Object time}) => '${day} ${time}に放送',
			'explore.broadcastWithZone' => ({required Object day, required Object time, required Object timezone}) => '${day} ${time}（${timezone}）に放送',
			'explore.detail.originalTitle' => '原題',
			'explore.detail.alsoKnownAs' => '別名',
			'explore.detail.studios' => '制作会社',
			'explore.detail.country' => '国',
			'explore.detail.language' => '言語',
			'explore.detail.released' => '公開日',
			'explore.detail.physicalRelease' => 'ディスク発売',
			'explore.detail.ended' => '放送終了',
			'explore.detail.addedOn' => ({required Object date}) => '${date}に追加',
			'explore.detail.yourRating' => 'あなたの評価',
			'explore.detail.budget' => '制作費',
			'explore.detail.revenue' => '興行収入',
			'explore.detail.contentAdvisory' => '年齢区分',
			'explore.detail.tags' => 'タグ',
			'explore.detail.revealSpoilerTags' => 'ネタバレタグを表示',
			'explore.detail.links' => 'リンク',
			'explore.detail.watchOn' => '視聴先',
			'explore.detail.watchTrailer' => '予告編を見る',
			'explore.detail.openOn' => ({required Object site}) => '${site}で開く',
			'explore.detail.crew' => 'スタッフ',
			'explore.detail.ratings' => '評価',
			'explore.detail.schedule' => '放送予定',
			'explore.detail.recommendedByUsers' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n, one: '${n}人がおすすめ', other: '${n}人のユーザーがおすすめ', ), 
			'explore.detail.recommendedBy' => ({required Object who}) => '${who}がおすすめ',
			'explore.detail.favoritedBy' => ({required Object who}) => '${who}がお気に入り登録',
			'explore.detail.unairedEpisodes' => ({required Object n}) => '未放送 ${n}話',
			'explore.detail.recommendedByPercent' => ({required Object percent}) => '視聴者の${percent}がおすすめ',
			'explore.detail.relatedTitles' => '関連作品',
			'explore.detail.background' => '背景',
			'explore.totalResults' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n, one: '${n}件の結果', other: '${n}件の結果', ), 
			'liveTv.title' => 'ライブTV',
			'liveTv.guide' => '番組表',
			'liveTv.noChannels' => 'チャンネルがありません',
			'liveTv.noDvr' => 'どのサーバーにもDVRが設定されていません',
			'liveTv.serverUnavailable' => 'ライブTVサーバーを利用できません。',
			'liveTv.serverNotConnected' => 'ライブTVサーバーに接続されていません。',
			'liveTv.noPrograms' => '番組データがありません',
			'liveTv.liveStreamFailed' => 'ライブストリームに失敗しました',
			'liveTv.unknownProgram' => '不明な番組',
			'liveTv.unknownHub' => '不明',
			'liveTv.unknownError' => '不明なエラー',
			'liveTv.channelNumber' => ({required Object number}) => 'チャンネル ${number}',
			'liveTv.unknownChannel' => '不明なチャンネル',
			'liveTv.live' => 'ライブ',
			'liveTv.reloadGuide' => '番組表を再読み込み',
			'liveTv.searchGuide' => '番組表を検索',
			'liveTv.searchHint' => 'チャンネル・番組を検索',
			'liveTv.searchNoResults' => ({required Object query}) => '「${query}」に一致するものがありません',
			'liveTv.channelsSection' => 'チャンネル',
			'liveTv.programsSection' => '番組',
			'liveTv.now' => '現在',
			'liveTv.today' => '今日',
			'liveTv.tomorrow' => '明日',
			'liveTv.midnight' => '午前0時',
			'liveTv.overnight' => '深夜',
			'liveTv.morning' => '朝',
			'liveTv.daytime' => '日中',
			'liveTv.evening' => '夕方',
			'liveTv.lateNight' => '夜更け',
			'liveTv.whatsOn' => '放送中',
			'liveTv.watchChannel' => 'チャンネルを視聴',
			'liveTv.favorites' => 'お気に入り',
			'liveTv.reorderFavorites' => 'お気に入りを並べ替え',
			'liveTv.noFavoriteChannels' => 'お気に入りのチャンネルがありません',
			'liveTv.noFavoriteChannelsHint' => 'すべてのチャンネルを表示し、チャンネルを長押ししてお気に入りに追加してください。',
			'liveTv.showAllChannels' => 'すべてのチャンネルを表示',
			'liveTv.favoritesLoadFailed' => 'お気に入りを読み込めませんでした。接続を確認してもう一度お試しください。',
			'liveTv.favoritesUpdateFailed' => 'お気に入りを更新できませんでした。接続を確認してもう一度お試しください。',
			'liveTv.joinSession' => '進行中のセッションに参加',
			'liveTv.watchFromStart' => ({required Object minutes}) => '最初から視聴（${minutes}分前に開始）',
			'liveTv.watchLive' => 'ライブで視聴',
			'liveTv.goToLive' => 'ライブに移動',
			'liveTv.record' => '録画',
			'liveTv.recordEpisode' => 'このエピソードを録画',
			'liveTv.recordSeries' => 'シリーズを録画',
			'liveTv.recordOptions' => '録画オプション',
			'liveTv.saveTo' => '保存先',
			'liveTv.recordings' => '録画',
			'liveTv.scheduledRecordings' => '予約',
			'liveTv.recordingRules' => '録画ルール',
			'liveTv.noScheduledRecordings' => '予約された録画はありません',
			'liveTv.manageRecording' => '録画を管理',
			'liveTv.cancelRecording' => '録画をキャンセル',
			'liveTv.cancelRecordingTitle' => 'この録画をキャンセルしますか？',
			'liveTv.cancelRecordingMessage' => ({required Object title}) => '${title}は録画されなくなります。',
			'liveTv.deleteRule' => 'ルールを削除',
			'liveTv.deleteRuleTitle' => '録画ルールを削除しますか？',
			'liveTv.deleteRuleMessage' => ({required Object title}) => '${title}の今後のエピソードは録画されません。',
			'liveTv.recordingScheduled' => '録画を予約しました',
			'liveTv.alreadyScheduled' => 'この番組はすでに予約されています',
			'liveTv.dvrAdminRequired' => 'DVR設定には管理者アカウントが必要です',
			'liveTv.recordingFailed' => '録画を予約できませんでした',
			'liveTv.recordingTargetMissing' => '録画ライブラリを特定できませんでした',
			'liveTv.recordNotAvailable' => 'この番組は録画できません',
			'liveTv.recordingCancelled' => '録画をキャンセルしました',
			'liveTv.recordingRuleDeleted' => '録画ルールを削除しました',
			'liveTv.processRecordingRules' => 'ルールを再評価',
			'liveTv.recordingInProgress' => '録画中',
			'liveTv.recordingsCount' => ({required Object count}) => '${count}件予約済み',
			'liveTv.editRule' => 'ルールを編集',
			'liveTv.editRuleAction' => '編集',
			'liveTv.recordingRuleUpdated' => '録画ルールを更新しました',
			'liveTv.guideReloadRequested' => '番組表の更新をリクエストしました',
			'liveTv.guideReloadFailed' => '番組表を再読み込みできませんでした',
			'liveTv.rulesProcessRequested' => '録画ルールの再評価をリクエストしました',
			'liveTv.rulesProcessFailed' => '録画ルールを再適用できませんでした',
			'liveTv.recordShow' => '番組を録画',
			'liveTv.recordSettings.startEarly' => '早めに開始（秒）',
			'liveTv.recordSettings.endLate' => '遅めに終了（秒）',
			'liveTv.recordSettings.newOnly' => '新しいエピソードのみ',
			'liveTv.recordSettings.anyChannel' => 'すべてのチャンネルで録画',
			'liveTv.recordSettings.anyTime' => 'すべての時間帯で録画',
			'liveTv.recordSettings.skipInLibrary' => 'ライブラリにあるエピソードをスキップ',
			'liveTv.recordSettings.keepUpTo' => '保持するエピソード数',
			'liveTv.recordSettings.keepUpToHint' => '0 ですべてのエピソードを保持',
			'liveTv.startingInMinutes' => ({required Object minutes}) => '${minutes}分後に開始',
			'liveTv.dayAtTime' => ({required Object day, required Object time}) => '${day} ${time}',
			'liveTv.invalidPlaybackData' => ({required Object product}) => '${product}から無効なライブTV再生データが返されました',
			'liveTv.failedToStartChannel' => 'ライブチャンネルを開始できませんでした',
			'liveTv.failedToBuildStreamUrl' => 'ストリームURLを生成できませんでした',
			'liveTv.playbackStartFailed' => ({required Object reason}) => 'チャンネルを再生できませんでした: ${reason}',
			'liveTv.channelSwitchFailed' => ({required Object reason}) => 'チャンネルを切り替えられませんでした: ${reason}',
			'collections.title' => 'コレクション',
			'collections.collection' => 'コレクション',
			'collections.empty' => 'コレクションは空です',
			'collections.deleteCollection' => 'コレクションを削除',
			'collections.deleteConfirm' => ({required Object title}) => '「${title}」を削除しますか？この操作は元に戻せません。',
			'collections.deleted' => 'コレクションを削除しました',
			'collections.deleteFailed' => 'コレクションの削除に失敗しました',
			'collections.deleteFailedWithError' => ({required Object error}) => 'コレクションの削除に失敗しました: ${error}',
			'collections.selectCollection' => 'コレクションを選択',
			'collections.collectionName' => 'コレクション名',
			'collections.enterCollectionName' => 'コレクション名を入力',
			'collections.addedToCollection' => 'コレクションに追加しました',
			'collections.errorAddingToCollection' => 'コレクションへの追加に失敗しました',
			'collections.created' => 'コレクションを作成しました',
			'collections.removeFromCollection' => 'コレクションから削除',
			'collections.removeFromCollectionConfirm' => ({required Object title}) => '「${title}」をこのコレクションから削除しますか？',
			'collections.removedFromCollection' => 'コレクションから削除しました',
			'collections.removeFromCollectionFailed' => 'コレクションからの削除に失敗しました',
			'collections.removeFromCollectionError' => ({required Object error}) => 'コレクションからの削除エラー: ${error}',
			'collections.searchCollections' => 'コレクションを検索…',
			'playlists.title' => 'プレイリスト',
			'playlists.playlist' => 'プレイリスト',
			'playlists.noPlaylists' => 'プレイリストが見つかりません',
			'playlists.create' => 'プレイリストを作成',
			'playlists.playlistName' => 'プレイリスト名',
			'playlists.enterPlaylistName' => 'プレイリスト名を入力',
			'playlists.delete' => 'プレイリストを削除',
			'playlists.removeItem' => 'プレイリストから削除',
			'playlists.smartPlaylist' => 'スマートプレイリスト',
			'playlists.itemCount' => ({required Object count}) => '${count}件',
			'playlists.oneItem' => '1件',
			'playlists.emptyPlaylist' => 'このプレイリストは空です',
			'playlists.deleteConfirm' => 'プレイリストを削除しますか？',
			'playlists.deleteMessage' => ({required Object name}) => '「${name}」を削除しますか？',
			'playlists.created' => 'プレイリストを作成しました',
			'playlists.deleted' => 'プレイリストを削除しました',
			'playlists.itemAdded' => 'プレイリストに追加しました',
			'playlists.itemRemoved' => 'プレイリストから削除しました',
			'playlists.selectPlaylist' => 'プレイリストを選択',
			'playlists.searchPlaylists' => 'プレイリストを検索…',
			'playlists.errorCreating' => 'プレイリストの作成に失敗しました',
			'playlists.errorDeleting' => 'プレイリストの削除に失敗しました',
			'playlists.errorLoading' => 'プレイリストの読み込みに失敗しました',
			'playlists.errorAdding' => 'プレイリストへの追加に失敗しました',
			'playlists.errorReordering' => 'プレイリストアイテムの並べ替えに失敗しました',
			'playlists.errorRemoving' => 'プレイリストからの削除に失敗しました',
			'music.classicView' => 'クラシック',
			'music.vinylView' => 'レコード',
			'music.goToAlbum' => 'アルバムへ移動',
			'music.goToArtist' => 'アーティストへ移動',
			'music.instantMix' => 'インスタントミックス',
			'music.playNext' => '次に再生',
			'music.addToQueue' => 'キューに追加',
			'music.discNumber' => ({required Object n}) => 'ディスク ${n}',
			'music.trackCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n, one: '${n}トラック', other: '${n}曲', ), 
			'music.nowPlaying' => '再生中',
			'music.playingFrom' => ({required Object title}) => '${title}から再生',
			'music.queue' => '再生キュー',
			'music.clearQueue' => 'キューをクリア',
			'music.lyrics' => '歌詞',
			'music.noLyrics' => '歌詞がありません',
			'music.sleepTimer' => 'スリープタイマー',
			'music.sleepTimerEndOfTrack' => '曲の終わり',
			'music.sleepTimerMinutes' => ({required Object n}) => '${n} 分',
			'music.stopPlayback' => '再生を停止',
			'music.previousTrack' => '前の曲',
			'music.nextTrack' => '次の曲',
			'music.repeat' => 'リピート',
			'music.repeatAll' => '全曲リピート',
			'music.repeatOne' => '1曲リピート',
			'music.instantMixNoServer' => 'インスタントミックスに利用できるサーバーがありません',
			'music.instantMixFailed' => 'インスタントミックスを読み込めませんでした',
			'music.instantMixEmpty' => 'インスタントミックスにトラックがありませんでした',
			'music.noAudioUrl' => ({required Object track}) => '${track}で利用可能な音声URLがありません',
			'music.discography.singlesAndEps' => 'シングル・EP',
			'music.discography.live' => 'ライブ',
			'music.discography.compilations' => 'コンピレーション',
			'watchTogether.title' => '一緒に見る',
			'watchTogether.description' => '友達や家族と同期してコンテンツを視聴',
			'watchTogether.createRoom' => 'ルームを作成',
			'watchTogether.creatingRoom' => 'ルームを作成中…',
			'watchTogether.joinRoom' => 'ルームに参加',
			'watchTogether.joiningRoom' => 'ルームに参加中…',
			'watchTogether.connecting' => '接続中…',
			'watchTogether.relayPublic' => 'ルームは公開Open Watch Partyリレーを使用します。',
			'watchTogether.relayCustom' => ({required Object url}) => 'ルームは${url}のカスタムリレーを使用します。',
			'watchTogether.recentRooms' => '最近のルーム',
			'watchTogether.roomActions' => 'ルームアクション',
			'watchTogether.renameRoom' => 'ルーム名を変更',
			'watchTogether.removeRoom' => '削除',
			'watchTogether.enterRoomCode' => 'ホストの6文字のコードを入力してください。',
			'watchTogether.roomCode' => 'ルームコード',
			'watchTogether.paste' => 'ペースト',
			'watchTogether.noCodeInClipboard' => 'クリップボードにルームコードがありません',
			'watchTogether.copyCode' => 'コードをコピー',
			'watchTogether.codeCopied' => 'ルームコードをコピーしました',
			'watchTogether.shareInvite' => '招待を共有',
			'watchTogether.qrShare' => 'QRコードを共有',
			'watchTogether.qrHint' => 'Lurokaアプリでスキャンしてこのルームに参加しましょう。',
			'watchTogether.phasePlaying' => '再生中',
			'watchTogether.phasePaused' => '一時停止中',
			'watchTogether.phaseWaiting' => '全員を待っています',
			'watchTogether.inviteCopied' => '招待をコピーしました。メッセージに貼り付けてください。',
			'watchTogether.inviteMessage' => ({required Object code}) => 'LurokaのWatch Togetherルームに参加してください: luroka://watch?code=${code} — またはWatch Togetherを開いて${code}を入力してください。',
			'watchTogether.openSessionControls' => '「一緒に見る」セッションのコントロールを開く',
			'watchTogether.reconnecting' => '再接続中…',
			'watchTogether.reconnectingDescription' => '接続が切断されました。自動的にルームに再参加します。',
			'watchTogether.connected' => '接続済み',
			'watchTogether.disconnected' => '切断されました',
			'watchTogether.youAreHost' => 'あなたはホストです',
			'watchTogether.hostedBy' => ({required Object name}) => '${name}がホスト',
			'watchTogether.hostControlsPlayback' => 'ホストが再生を制御',
			'watchTogether.anyoneCanControl' => '全員が再生を制御可能',
			'watchTogether.roomLocked' => 'ルームはロックされています',
			'watchTogether.nowPlaying' => '再生中',
			'watchTogether.nothingPlaying' => '何も再生されていません',
			'watchTogether.nothingPlayingHost' => 'ライブラリから何かを再生すると、ルームと共有されます。',
			'watchTogether.nothingPlayingGuest' => 'ホストが何かを再生すると、ここに表示されます。',
			'watchTogether.notShareable' => 'この動画はカタログに一致しないため、同じサーバーにアクセスできる人だけが再生できます。',
			'watchTogether.searching' => 'ライブラリでこの動画を検索しています…',
			'watchTogether.yourCopy' => 'あなたのコピー',
			'watchTogether.sharingYourCopy' => 'あなたのコピーを共有中',
			'watchTogether.playingOtherLength' => ({required Object difference}) => 'あなたのコピーを再生中、${difference}',
			'watchTogether.mismatchTitle' => 'あなたのコピーは長さが異なります',
			'watchTogether.mismatchDescription' => ({required Object difference}) => '最も近いコピーはルームの動画より${difference}です。別のカットやバージョンかもしれません。',
			'watchTogether.playAnyway' => 'そのまま再生',
			'watchTogether.chooseAnotherCopy' => '別のコピーを選択',
			'watchTogether.dontPlay' => '再生しない',
			'watchTogether.unavailableTitle' => 'この動画はありません',
			'watchTogether.unavailableDescription' => 'Lurokaはライブラリで見つけられませんでした。自分でコピーを選ぶか、再検索してください。',
			'watchTogether.chooseCopy' => 'コピーを選択',
			'watchTogether.searchAgain' => 'もう一度検索',
			'watchTogether.noCandidates' => 'ライブラリにコピーが見つかりません。',
			'watchTogether.choiceFailed' => 'このコピーをルームで再生できませんでした',
			'watchTogether.lengthLonger' => ({required Object duration}) => '${duration}長い',
			'watchTogether.lengthShorter' => ({required Object duration}) => '${duration}短い',
			'watchTogether.lengthSame' => '同じ長さ',
			'watchTogether.lengthUnknown' => '長さ不明',
			'watchTogether.joinCurrentPlayback' => '現在の再生に参加',
			'watchTogether.joinCurrentPlaybackDescription' => 'ホストが現在視聴中のコンテンツに戻る',
			'watchTogether.stopMedia' => '全員の動画を停止',
			'watchTogether.syncOffset' => '同期オフセット',
			'watchTogether.syncOffsetDescription' => 'ルームより先または後ろで再生されている場合は動画をずらしてください。',
			'watchTogether.offsetHint' => ({required Object difference}) => 'あなたのコピーはルームの動画より${difference}です。',
			'watchTogether.applyDifference' => ({required Object offset}) => '${offset}を使用',
			'watchTogether.offsetMinusSecond' => '-1秒',
			'watchTogether.offsetMinusTenth' => '-100ミリ秒',
			'watchTogether.offsetPlusTenth' => '+100ミリ秒',
			'watchTogether.offsetPlusSecond' => '+1秒',
			'watchTogether.participants' => '参加者',
			'watchTogether.participantCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n, one: '${n} 参加者', other: '${n}人の参加者', ), 
			'watchTogether.hostBadge' => 'ホスト',
			'watchTogether.nameYou' => ({required Object name}) => '${name}（あなた）',
			'watchTogether.playerIdle' => 'アイドル',
			'watchTogether.playerLoading' => '読み込み中',
			'watchTogether.playerReady' => '準備完了',
			'watchTogether.playerBuffering' => 'バッファリング中',
			'watchTogether.matchSearching' => '検索中',
			'watchTogether.matchMatched' => '動画あり',
			'watchTogether.matchMismatched' => '長さが異なる',
			'watchTogether.matchUnavailable' => '動画なし',
			'watchTogether.participantOffset' => ({required Object offset}) => 'オフセット ${offset}',
			'watchTogether.makeHost' => 'ホストにする',
			'watchTogether.makeHostQuestion' => 'ホストを移譲しますか？',
			'watchTogether.makeHostConfirm' => ({required Object name}) => '${name}が再生を制御し、全員のセッションを主導します。',
			'watchTogether.transfer' => '移譲',
			'watchTogether.removeParticipant' => 'ルームから削除',
			'watchTogether.removeParticipantQuestion' => ({required Object name}) => '${name}を削除しますか？',
			'watchTogether.removeParticipantConfirm' => ({required Object name}) => '${name}がルームから退出します。ルームをロックしない限り、コードで再参加できます。',
			'watchTogether.remove' => '削除',
			'watchTogether.roomSettings' => 'ルーム設定',
			'watchTogether.letEveryoneControl' => '全員が再生を操作できるようにする',
			'watchTogether.lockRoom' => 'ルームをロック',
			'watchTogether.lockRoomDescription' => '新しい人は参加できません',
			'watchTogether.leaveRoom' => 'ルームを退出',
			'watchTogether.leaveRoomQuestion' => 'ルームを退出しますか？',
			'watchTogether.leaveRoomConfirm' => 'ルームコードで再参加できます。',
			'watchTogether.leave' => '退出',
			'watchTogether.endRoom' => 'ルームを終了',
			'watchTogether.endRoomQuestion' => 'ルームを終了しますか？',
			'watchTogether.endRoomConfirm' => '全員のルームが終了します。',
			'watchTogether.end' => '終了',
			'watchTogether.playBlockedTitle' => '再生が開始されていません',
			'watchTogether.playBlockedDescription' => 'ルームと一緒に視聴するには再生を押してください。',
			'watchTogether.notices.pressedPlay' => ({required Object name}) => '${name}が再生を押しました',
			'watchTogether.notices.playbackStarted' => '再生が開始されました',
			'watchTogether.notices.paused' => ({required Object name}) => '${name}が一時停止しました',
			'watchTogether.notices.playbackPaused' => '再生が一時停止されました',
			'watchTogether.notices.jumpedTo' => ({required Object name, required Object position}) => '${name}が${position}にジャンプしました',
			'watchTogether.notices.roomJumpedTo' => ({required Object position}) => '${position}にジャンプしました',
			'watchTogether.notices.changedSpeed' => ({required Object name, required Object speed}) => '${name}が速度を${speed}に設定しました',
			'watchTogether.notices.speedChanged' => ({required Object speed}) => '速度を${speed}に設定しました',
			'watchTogether.notices.startedMedia' => ({required Object name, required Object title}) => '${name}が${title}を開始しました',
			'watchTogether.notices.mediaStarted' => ({required Object title}) => '${title}を再生中',
			'watchTogether.notices.stoppedMedia' => ({required Object name}) => '${name}が動画を停止しました',
			'watchTogether.notices.mediaStopped' => '動画が停止しました',
			'watchTogether.notices.waitingFor' => ({required Object name}) => '${name}を待っています…',
			'watchTogether.notices.waitingForSomeone' => '全員の追い上げを待っています…',
			'watchTogether.notices.finished' => '終了しました',
			'watchTogether.notices.hostChangedTo' => ({required Object name}) => '${name}がホストになりました',
			'watchTogether.notices.youAreNowHost' => 'あなたがホストになりました',
			'watchTogether.notices.joined' => ({required Object name}) => '${name}が参加しました',
			'watchTogether.notices.left' => ({required Object name}) => '${name}が退出しました',
			'watchTogether.notices.controlRefused' => 'ホストだけが再生を操作できます',
			'watchTogether.notices.searchFailed' => '一部のサーバーでルームの動画を検索できませんでした',
			'watchTogether.notices.playBlocked' => '再生を押して開始してください',
			'watchTogether.notices.shareFailed' => 'この動画をルームと共有できませんでした',
			'watchTogether.notices.notShared' => 'ダウンロードした動画はルームと共有されません',
			'watchTogether.notices.openFailed' => 'ルームの動画を開けませんでした',
			'watchTogether.ended.ended' => 'ホストがルームを終了しました',
			'watchTogether.ended.kicked' => 'あなたはルームから削除されました',
			'watchTogether.ended.expired' => 'ルームの有効期限が切れました',
			'watchTogether.ended.replaced' => '別のデバイスでこのルームに参加しました',
			'watchTogether.ended.lost' => 'ルームとの接続が失われました',
			'watchTogether.errors.invalidCode' => 'ルームコードではありません。コードは0、1、I、L、Oを除く6文字の英数字です。',
			'watchTogether.errors.roomNotFound' => 'そのコードのルームはありません。終了した可能性があります。',
			'watchTogether.errors.roomFull' => 'そのルームは満員です。',
			'watchTogether.errors.roomLocked' => 'ホストがそのルームをロックしています。',
			'watchTogether.errors.relayFull' => 'Watch Togetherは現在混み合っています。後でもう一度お試しください。',
			'watchTogether.errors.unreachable' => 'Watch Togetherリレーに接続できませんでした。接続を確認してください。',
			'watchTogether.errors.rateLimited' => '試行回数が多すぎます。少し待ってからもう一度お試しください。',
			'watchTogether.errors.clientBlocked' => 'このバージョンのLurokaはリレーを使用できません。アプリを更新してください。',
			'watchTogether.errors.forbidden' => 'ホストだけがそれを実行できます。',
			'watchTogether.errors.notInRoom' => 'ルームに参加していません。',
			'watchTogether.errors.alreadyInRoom' => 'すでにルームに参加しています。',
			'watchTogether.errors.resumeFailed' => 'ルームに再参加できませんでした。',
			'watchTogether.errors.unsupported' => 'リレーはこれに対応していません。',
			'watchTogether.errors.generic' => '問題が発生しました。もう一度お試しください。',
			'watchTogether.untitledEpisode' => ({required Object number}) => 'エピソード${number}',
			'downloads.title' => 'ダウンロード',
			'downloads.manage' => '管理',
			'downloads.tvShows' => 'テレビ番組',
			'downloads.movies' => '映画',
			'downloads.music' => '音楽',
			'downloads.tracksQueued' => ({required Object count}) => '${count} 曲をダウンロード待機中',
			'downloads.noDownloads' => 'ダウンロードはまだありません',
			'downloads.noDownloadsDescription' => 'ダウンロードしたコンテンツはここに表示され、オフラインで視聴できます',
			'downloads.downloadNow' => 'ダウンロード',
			'downloads.deleteDownload' => 'ダウンロードを削除',
			'downloads.retryDownload' => 'ダウンロードを再試行',
			'downloads.downloadQueued' => 'ダウンロードをキューに追加しました',
			'downloads.downloadResumed' => 'ダウンロードを再開しました',
			'downloads.serverErrorBitrate' => 'サーバーエラー: ファイルがリモートビットレート制限を超えている可能性があります',
			'downloads.storageFull' => '空き容量を確保するため、ダウンロードを停止しました。空き容量を確保するか、別のダウンロード先を選んでから、もう一度お試しください。',
			'downloads.storageUnavailable' => '空き容量を確認できなかったため、ダウンロードを停止しました。ダウンロード先を確認してから、もう一度お試しください。',
			'downloads.episodesQueued' => ({required Object count}) => '${count}エピソードをダウンロードキューに追加しました',
			'downloads.downloadDeleted' => 'ダウンロードを削除しました',
			'downloads.deleteConfirm' => ({required Object title}) => 'このデバイスから「${title}」を削除しますか？',
			'downloads.deleteCollectionDownloads' => 'ダウンロードを削除',
			'downloads.deleteCollectionDownloadsConfirm' => ({required Object title}) => 'このデバイスから「${title}」のすべてのダウンロードを削除しますか？',
			'downloads.collectionDownloadsDeleted' => 'ダウンロードが削除されました',
			'downloads.cancelledDownloadTitle' => 'キャンセル済みのダウンロード',
			'downloads.cancelledDownloadMessage' => 'このダウンロードはキャンセルされました。どうしますか？',
			'downloads.allEpisodesAlreadyDownloaded' => 'すべてのエピソードはすでにダウンロード済みです',
			'downloads.resumeDownload' => 'ダウンロードを再開',
			'downloads.cancelledDownload' => 'キャンセル済みのダウンロード',
			'downloads.syncingFile' => ({required Object file, required Object status}) => '${file}（${status}を同期中）',
			'downloads.downloadedFileClickToComplete' => ({required Object file}) => '${file}をダウンロード済み — クリックして完了',
			'downloads.partialDownloadClickToComplete' => '一部ダウンロード済み — クリックして完了',
			'downloads.deleting' => '削除中…',
			'downloads.deletingWithProgress' => ({required Object title, required Object current, required Object total}) => '${title}を削除中…（${current}/${total}）',
			'downloads.queuedTooltip' => 'キュー',
			'downloads.queuedFilesTooltip' => ({required Object files}) => 'キュー：${files}',
			'downloads.downloadingTooltip' => 'ダウンロード中…',
			'downloads.downloadingFilesTooltip' => ({required Object files}) => '${files}をダウンロード中',
			'downloads.noDownloadsTree' => 'ダウンロードなし',
			'downloads.pauseAll' => 'すべて一時停止',
			'downloads.resumeAll' => 'すべて再開',
			'downloads.retryAll' => 'すべて再試行',
			'downloads.retryFailed' => '失敗したダウンロードを再試行',
			'downloads.deleteAll' => 'すべて削除',
			'downloads.selectVersion' => 'バージョンを選択',
			'downloads.allEpisodes' => 'すべてのエピソード',
			'downloads.unwatchedOnly' => '未視聴のみ',
			'downloads.nextNUnwatched' => ({required Object count}) => '次の${count}件の未視聴',
			'downloads.customAmount' => '数を指定…',
			'downloads.includeSpecials' => 'スペシャルを含める',
			'downloads.howManyEpisodes' => 'エピソード数',
			'downloads.invalidEpisodeCount' => '有効なエピソード数を入力してください。',
			'downloads.keepSynced' => '同期を維持',
			'downloads.downloadOnce' => '一度だけダウンロード',
			'downloads.keepNUnwatched' => ({required Object count}) => '未視聴を${count}件保持',
			'downloads.editSyncRule' => '同期ルールを編集',
			'downloads.removeSyncRule' => '同期ルールを削除',
			'downloads.removeSyncRuleConfirm' => ({required Object title}) => '「${title}」の同期を停止しますか？ダウンロード済みのエピソードは保持されます。',
			'downloads.removeListSyncRuleConfirm' => ({required Object title}) => '「${title}」の同期を停止しますか？',
			'downloads.deleteSyncRuleDownloads' => '関連するダウンロードも削除',
			'downloads.deleteSyncRuleDownloadsDescription' => '別の同期ルールやプロフィールで使用されているダウンロードは保持されます。',
			'downloads.syncRuleCreated' => ({required Object count}) => '同期ルールを作成しました — 未視聴のエピソードを${count}件保持',
			'downloads.syncRuleUpdated' => '同期ルールを更新しました',
			'downloads.syncRuleRemoved' => '同期ルールを削除しました',
			'downloads.syncRuleAndDownloadsRemoved' => '同期ルールと関連するダウンロードを削除しました',
			'downloads.syncRuleCleanupBusy' => '同期ルールが更新中です。しばらくしてからもう一度お試しください。',
			'downloads.syncRuleCleanupUnavailable' => '関連するダウンロードを安全に特定できませんでした。サーバーに再接続して再試行するか、ダウンロードを削除せずにルールを削除してください。',
			'downloads.syncedNewEpisodes' => ({required Object title, required Object count}) => '${title}の新しいエピソードを${count}件同期しました',
			'downloads.activeSyncRules' => '同期ルール',
			'downloads.noSyncRules' => '同期ルールなし',
			'downloads.manageSyncRule' => '同期を管理',
			'downloads.editEpisodeCount' => 'エピソード数',
			'downloads.editSyncFilter' => '同期フィルター',
			'downloads.syncAllItems' => 'すべてのアイテムを同期中',
			'downloads.syncUnwatchedItems' => '未視聴のアイテムを同期中',
			'downloads.syncRuleServerContext' => ({required Object server, required Object status}) => 'サーバー: ${server} • ${status}',
			'downloads.syncRuleAvailable' => '利用可能',
			'downloads.syncRuleOffline' => 'オフライン',
			'downloads.syncRuleSignInRequired' => 'サインインが必要',
			'downloads.syncRuleAccessDenied' => 'アクセスが拒否されました',
			'downloads.syncRuleNotAvailableForProfile' => '現在のプロフィールでは利用できません',
			'downloads.syncRuleUnknownServer' => '不明なサーバー',
			'downloads.syncRuleListCreated' => '同期ルールを作成しました',
			'downloads.backgroundWarning.bannerBlocked' => 'アプリの画面を離れると、ダウンロードが停止します',
			'downloads.backgroundWarning.bannerDegraded' => 'バックグラウンドダウンロードが制限される場合があります',
			'downloads.backgroundWarning.bannerAction' => '詳細',
			'downloads.backgroundWarning.sheetTitle' => 'バックグラウンドダウンロードはブロックされています',
			'downloads.backgroundWarning.sheetTitleDegraded' => 'バックグラウンドダウンロードが制限される場合があります',
			'downloads.backgroundWarning.sheetIntro' => 'Androidにより、Lurokaはバックグラウンドで安定してダウンロードできません。',
			'downloads.backgroundWarning.sheetIntroDegraded' => '端末により、Lurokaがバックグラウンドでダウンロードできるタイミングが制限されています。',
			'downloads.backgroundWarning.reasonBackgroundRestricted' => 'Lurokaのバックグラウンド使用が制限されています。バッテリー使用量またはバックグラウンド使用を「制限なし」に設定してください。',
			'downloads.backgroundWarning.reasonStandbyRestricted' => 'Androidにより、Lurokaが制限付きのスタンバイ状態に設定されています。バッテリー使用量を「制限なし」に設定してください。',
			'downloads.backgroundWarning.reasonDownloadChannelBlocked' => 'ダウンロード通知がオフのため、進行状況や操作ボタンを利用できない場合があります。',
			'downloads.backgroundWarning.reasonNotificationsDisabled' => '通知がオフです。Android 13以降では、長時間のバックグラウンドダウンロードに通知が必要です。',
			'downloads.backgroundWarning.reasonDataSaver' => 'データセーバーがオンのため、モバイルデータ通信ではバックグラウンドダウンロードがブロックされます。Wi-Fiでは引き続きダウンロードできるはずです。',
			'downloads.backgroundWarning.reasonOemUnknown' => 'Lurokaがバックグラウンドで動作中に、ダウンロードが繰り返し停止しました。Lurokaのバッテリー使用量またはバックグラウンド使用の設定を確認してください。',
			'downloads.backgroundWarning.openSettings' => '設定を開く',
			'downloads.backgroundWarning.stillNotWorking' => '端末別のヘルプ',
			'downloads.backgroundWarning.stillNotWorkingDescription' => 'お使いの端末向けの手順を確認してください。問題が続く場合は、設定 › ログを表示 からログを送信してください。',
			'downloads.backgroundWarning.dialogTitle' => 'ダウンロードが完了しない可能性があります',
			'downloads.backgroundWarning.dialogDownloadAnyway' => 'このままダウンロード',
			'downloads.backgroundWarning.dialogFixFirst' => '先に設定を修正',
			'downloads.backgroundWarning.statusTile' => 'バックグラウンドダウンロード',
			'downloads.backgroundWarning.statusOk' => 'バックグラウンドで実行可能',
			'downloads.backgroundWarning.statusBlocked' => 'システム設定によりブロック',
			'downloads.backgroundWarning.statusDegraded' => 'システム設定により制限',
			'downloads.backgroundWarning.statusUnknown' => '未確認',
			'downloads.backgroundWarning.settingsUnavailable' => 'この端末ではシステム設定を開けませんでした',
			'downloads.backgroundWarning.linkUnavailable' => 'この端末ではdontkillmyapp.comを開けませんでした',
			'downloads.options' => 'ダウンロードのオプション',
			'downloads.groupings.library' => 'ライブラリ',
			'downloads.groupings.collections' => 'コレクション',
			'downloads.unknownLibrary' => '不明なライブラリ',
			'downloads.unknownShow' => '不明な番組',
			'downloads.unknownSeason' => '不明なシーズン',
			'downloads.unknownAlbum' => '不明なアルバム',
			'downloads.completedOfTotal' => ({required Object completed, required Object total}) => '${completed}/${total}完了',
			'downloads.errorFileNotFound' => 'ファイルが見つかりません（404）',
			'downloads.errorDownloadNotAllowed' => 'サーバーがダウンロードを許可していません（403）',
			'downloads.errorDownloadFailed' => 'ダウンロードに失敗しました',
			'downloads.errorDownloadFailedWithReason' => ({required Object reason}) => 'ダウンロードに失敗しました: ${reason}',
			'downloads.errorHttpStatus' => ({required Object status}) => 'ダウンロードに失敗しました（HTTP ${status}）',
			'downloads.errorPostProcessing' => ({required Object reason}) => '後処理に失敗しました: ${reason}',
			'downloads.reasonFileNotSaved' => 'このデバイスにファイルを保存できませんでした',
			_ => null,
		} ?? switch (path) {
			'downloads.reasonCannotResume' => '途中までのダウンロードを再開できませんでした',
			'downloads.reasonDeviceStorageFull' => 'このデバイスのストレージが不足しています',
			'downloads.notificationDownloading' => 'ダウンロード中…',
			'downloads.notificationComplete' => 'ダウンロードが完了しました',
			'downloads.notificationPaused' => 'ダウンロードを一時停止しました',
			'shaders.title' => 'シェーダー',
			'shaders.noShaderDescription' => '映像補正なし',
			'shaders.nvscalerDescription' => 'NVIDIA画像スケーリングで映像をより鮮明にします',
			'shaders.artcnnVariantNeutral' => 'ニュートラル',
			'shaders.artcnnVariantDenoise' => 'ノイズ除去',
			'shaders.artcnnVariantDenoiseSharpen' => 'ノイズ除去 + シャープ',
			'shaders.qualityFast' => '高速',
			'shaders.qualityHQ' => '高品質',
			'shaders.mode' => 'モード',
			'shaders.importShader' => 'シェーダーをインポート',
			'shaders.customShaderDescription' => 'カスタムGLSLシェーダー',
			'shaders.shaderImported' => 'シェーダーをインポートしました',
			'shaders.shaderImportFailed' => 'シェーダーのインポートに失敗しました',
			'shaders.deleteShader' => 'シェーダーを削除',
			'shaders.deleteShaderConfirm' => ({required Object name}) => '「${name}」を削除しますか？',
			'companionRemote.title' => 'コンパニオンリモート',
			'companionRemote.connectedTo' => ({required Object name}) => '${name}に接続中',
			'companionRemote.unknownDevice' => '不明なデバイス',
			'companionRemote.session.startingServer' => 'リモートサーバーを起動中…',
			'companionRemote.session.hostAddress' => 'ホストアドレス',
			'companionRemote.session.connected' => '接続済み',
			'companionRemote.session.serverRunning' => 'リモートサーバー稼働中',
			'companionRemote.session.serverStopped' => 'リモートサーバー停止',
			'companionRemote.session.serverRunningDescription' => 'ネットワーク上のモバイルデバイスがこのアプリに接続できます',
			'companionRemote.session.serverStoppedDescription' => 'モバイルデバイスの接続を許可するにはサーバーを起動してください',
			'companionRemote.session.usePhoneToControl' => 'モバイルデバイスでこのアプリを操作できます',
			'companionRemote.session.startServer' => 'サーバーを起動',
			'companionRemote.session.stopServer' => 'サーバーを停止',
			'companionRemote.session.minimize' => '最小化',
			'companionRemote.session.manualAddressHint' => '手動接続アドレス:',
			'companionRemote.pairing.discoveryDescription' => '同じPlexアカウントを使用しているLurokaデバイスがここに表示されます',
			'companionRemote.pairing.hostAddressHint' => '192.168.1.100:48632',
			'companionRemote.pairing.connecting' => '接続中…',
			'companionRemote.pairing.searchingForDevices' => 'デバイスを検索中…',
			'companionRemote.pairing.noDevicesFound' => 'ネットワーク上にデバイスが見つかりません',
			'companionRemote.pairing.noDevicesHint' => 'デスクトップでLurokaを開き、同じWi-Fiネットワークに接続してください',
			'companionRemote.pairing.availableDevices' => '利用可能なデバイス',
			'companionRemote.pairing.manualConnection' => '手動接続',
			'companionRemote.pairing.cryptoInitFailed' => '安全な接続を開始できませんでした。先にPlexにサインインしてください。',
			'companionRemote.pairing.validationHostRequired' => 'ホストアドレスを入力してください',
			'companionRemote.pairing.validationHostFormat' => '形式はIP:ポートである必要があります（例: 192.168.1.100:48632）',
			'companionRemote.pairing.connectionTimedOut' => '接続がタイムアウトしました。両方のデバイスで同じネットワークを使用してください。',
			'companionRemote.pairing.sessionNotFound' => 'デバイスが見つかりません。ホストでLurokaが実行中か確認してください。',
			'companionRemote.pairing.authFailed' => '認証に失敗しました。両方のデバイスで同じPlexアカウントが必要です。',
			'companionRemote.pairing.failedToConnect' => ({required Object error}) => '接続に失敗しました: ${error}',
			'companionRemote.remote.disconnectConfirm' => 'リモートセッションを切断しますか？',
			'companionRemote.remote.reconnecting' => '再接続中…',
			'companionRemote.remote.attemptOf' => ({required Object current}) => '試行 ${current}/5',
			'companionRemote.remote.retryNow' => '今すぐ再試行',
			'companionRemote.remote.tabRemote' => 'リモコン',
			'companionRemote.remote.tabPlay' => '再生',
			'companionRemote.remote.tabMore' => 'その他',
			'companionRemote.remote.menu' => 'メニュー',
			'companionRemote.remote.tabNavigation' => 'タブナビゲーション',
			'companionRemote.remote.tabDiscover' => '探す',
			'companionRemote.remote.tabLibraries' => 'ライブラリ',
			'companionRemote.remote.tabSearch' => '検索',
			'companionRemote.remote.tabDownloads' => 'ダウンロード',
			'companionRemote.remote.tabSettings' => '設定',
			'companionRemote.remote.previous' => '前へ',
			'companionRemote.remote.playPause' => '再生/一時停止',
			'companionRemote.remote.next' => '次へ',
			'companionRemote.remote.seekBack' => '巻き戻し',
			'companionRemote.remote.stop' => '停止',
			'companionRemote.remote.seekForward' => '早送り',
			'companionRemote.remote.volume' => '音量',
			'companionRemote.remote.volumeDown' => '下げる',
			'companionRemote.remote.volumeUp' => '上げる',
			'companionRemote.remote.fullscreen' => 'フルスクリーン',
			'companionRemote.remote.subtitles' => '字幕',
			'companionRemote.remote.audio' => '音声',
			'companionRemote.remote.searchHint' => 'デスクトップで検索…',
			'companionRemote.errors.noNetworkInterface' => 'ネットワークインターフェースが見つかりません',
			'companionRemote.errors.authenticationFailed' => '認証に失敗しました',
			'companionRemote.errors.serverStartFailed' => ({required Object error}) => 'リモートサーバーを起動できませんでした: ${error}',
			'companionRemote.errors.commandFailed' => ({required Object error}) => 'リモートコマンドを送信できませんでした: ${error}',
			'companionRemote.errors.joinTimedOut' => 'セッション参加がタイムアウトしました',
			'companionRemote.errors.failedToConnectAnyAddress' => 'どのアドレスにも接続できませんでした',
			'companionRemote.errors.connectionLostAfterAttempts' => ({required Object attempts}) => '${attempts}回試行後に接続が切断されました',
			'companionRemote.errors.connectionLost' => '接続が切断されました',
			'companionRemote.closedBeforeAuth' => '認証前に接続が切断されました',
			'videoSettings.playbackSpeed' => '再生速度',
			'videoSettings.normalSpeed' => '標準',
			'videoSettings.sleepTimerActive' => ({required Object duration}) => '作動中（${duration}）',
			'videoSettings.zoom' => 'ズーム',
			'videoSettings.sleepTimer' => 'スリープタイマー',
			'videoSettings.audioSync' => '音声同期',
			'videoSettings.resyncPlayback' => '再生を再同期',
			'videoSettings.resyncPlaybackDescription' => '現在位置で音声と映像を更新',
			'videoSettings.resyncPlaybackDone' => '再同期を要求しました',
			'videoSettings.resyncPlaybackFailed' => '再生を再同期できませんでした',
			'videoSettings.subtitleSync' => '字幕同期',
			'videoSettings.hdr' => 'HDR',
			'videoSettings.hdrUnsupported' => 'ここではHDRを利用できません。このデスクトップコンポジターまたは映像出力はHDRに対応していません。',
			'videoSettings.hdrToneMapping' => 'HDRトーンマッピング',
			'videoSettings.hdrToneMappingCompositor' => 'コンポジター',
			'videoSettings.hdrToneMappingCompositorDescription' => 'ソースのHDRメタデータをそのまま渡し、デスクトップコンポジターにマッピングさせます。',
			'videoSettings.hdrToneMappingPlayer' => 'プレーヤー',
			'videoSettings.hdrToneMappingPlayerDescription' => 'プレーヤーでディスプレイのピーク輝度に合わせてマッピングし、その結果をコンポジターに通知します。',
			'videoSettings.hdrToneMappingFailed' => 'HDRトーンマッピングを変更できませんでした。以前のモードが引き続き有効です。',
			'videoSettings.audioOutput' => '音声出力',
			'videoSettings.performanceOverlay' => 'パフォーマンスオーバーレイ',
			'videoSettings.audioOutputDolbyAtmos' => 'Dolby Atmos',
			'videoSettings.audioOutputDolbyAudio' => 'Dolby Audio',
			'videoSettings.audioOutputSurround' => 'サラウンド',
			'videoSettings.audioOutputSpatial' => '空間オーディオ',
			'videoSettings.audioOutputStereo' => 'ステレオ',
			'videoSettings.audioNormalization' => 'ラウドネス正規化',
			'videoSettings.audioNormalizationDisablesPassthrough' => '音声をPCMにデコードします。オンの間はパススルーがオフになります',
			'performanceOverlay.color' => '色',
			'performanceOverlay.performance' => 'パフォーマンス',
			'performanceOverlay.buffer' => 'バッファ',
			'performanceOverlay.app' => 'アプリ',
			'performanceOverlay.decoder' => 'デコーダー',
			'performanceOverlay.rawDecoder' => 'Raw デコーダー',
			'performanceOverlay.tunneling' => 'トンネリング',
			'performanceOverlay.passthrough' => 'パススルー',
			'performanceOverlay.aspect' => 'アスペクト',
			'performanceOverlay.rotation' => '回転',
			'performanceOverlay.dvSource' => 'DV ソース',
			'performanceOverlay.dvPath' => 'DV パス',
			'performanceOverlay.dvRouteDecoder' => 'Dolby Visionデコーダー',
			'performanceOverlay.dvRouteDecoderP81' => 'Dolby Visionデコーダー (P7→8.1)',
			'performanceOverlay.dvRouteBaseLayer' => 'ベースレイヤー',
			'performanceOverlay.dvRouteBaseLayerHdr10' => 'HDR10ベースレイヤー',
			'performanceOverlay.dvRouteBaseLayerHlg' => 'HLGベースレイヤー',
			'performanceOverlay.dvRouteBaseLayerSdr' => 'SDRベースレイヤー',
			'performanceOverlay.dvRouteReshaped' => 'RPU変換済み (gpu-next)',
			'performanceOverlay.p7Conversion' => 'P7 変換',
			'performanceOverlay.sampleRate' => 'サンプルレート',
			'performanceOverlay.pixelFormat' => 'ピクセル形式',
			'performanceOverlay.hwFormat' => 'HW 形式',
			'performanceOverlay.matrix' => 'マトリクス',
			'performanceOverlay.primaries' => 'プライマリ',
			'performanceOverlay.transfer' => '伝達特性',
			'performanceOverlay.renderFps' => '描画 FPS',
			'performanceOverlay.displayFps' => '表示 FPS',
			'performanceOverlay.avSync' => 'A/V 同期',
			'performanceOverlay.dropped' => 'ドロップ',
			'performanceOverlay.dvRpus' => 'DV RPU',
			'performanceOverlay.dvRpuAverage' => 'DV RPU 平均',
			'performanceOverlay.dvSampleAverage' => 'DV サンプル平均',
			'performanceOverlay.maxLuma' => '最大輝度',
			'performanceOverlay.minLuma' => '最小輝度',
			'performanceOverlay.maxCll' => 'MaxCLL',
			'performanceOverlay.maxFall' => 'MaxFALL',
			'performanceOverlay.cacheUsed' => '使用キャッシュ',
			'performanceOverlay.cacheLimit' => 'キャッシュ上限',
			'performanceOverlay.speed' => '速度',
			'performanceOverlay.player' => 'プレーヤー',
			'performanceOverlay.memory' => 'メモリ',
			'performanceOverlay.uiFps' => 'UI FPS',
			'performanceOverlay.fps' => 'FPS',
			'performanceOverlay.decoderAndroidHw' => 'Android HW',
			'performanceOverlay.decoderNvidiaHw' => 'NVIDIA HW',
			'performanceOverlay.decoderQualcommHw' => 'Qualcomm HW',
			'performanceOverlay.decoderMediatekHw' => 'MediaTek HW',
			'performanceOverlay.decoderExynosHw' => 'Exynos HW',
			'performanceOverlay.decoderSoftware' => 'ソフトウェア',
			'performanceOverlay.decoderHardware' => 'ハードウェア',
			'performanceOverlay.tunnelingActive' => '有効',
			'performanceOverlay.dvRpuFailed' => ({required Object converted, required Object failures}) => '${converted}（${failures}件失敗）',
			'externalPlayer.title' => '外部プレーヤー',
			'externalPlayer.useExternalPlayer' => '外部プレーヤーを使用',
			'externalPlayer.useExternalPlayerDescription' => '動画を別のアプリで開きます',
			'externalPlayer.selectPlayer' => 'プレーヤーを選択',
			'externalPlayer.customPlayers' => 'カスタムプレーヤー',
			'externalPlayer.systemDefault' => 'システム既定',
			'externalPlayer.addCustomPlayer' => 'カスタムプレーヤーを追加',
			'externalPlayer.playerName' => 'プレーヤー名',
			'externalPlayer.playerNameHint' => 'マイプレーヤー',
			'externalPlayer.playerCommand' => 'コマンド',
			'externalPlayer.playerPackage' => 'パッケージ名',
			'externalPlayer.playerUrlScheme' => 'URLスキーム',
			'externalPlayer.off' => 'オフ',
			'externalPlayer.launchFailed' => '外部プレーヤーの起動に失敗しました',
			'externalPlayer.appNotInstalled' => ({required Object name}) => '${name}がインストールされていません',
			'externalPlayer.playInExternalPlayer' => '外部プレーヤーで再生',
			'metadataEdit.editMetadata' => '編集…',
			'metadataEdit.screenTitle' => 'メタデータを編集',
			'metadataEdit.basicInfo' => '基本情報',
			'metadataEdit.artwork' => 'アートワーク',
			'metadataEdit.advancedSettings' => '詳細設定',
			'metadataEdit.title' => 'タイトル',
			'metadataEdit.sortTitle' => 'ソートタイトル',
			'metadataEdit.originalTitle' => '原題',
			'metadataEdit.releaseDate' => '公開日',
			'metadataEdit.contentRating' => 'コンテンツレーティング',
			'metadataEdit.studio' => 'スタジオ',
			'metadataEdit.tagline' => 'タグライン',
			'metadataEdit.summary' => 'あらすじ',
			'metadataEdit.poster' => 'ポスター',
			'metadataEdit.background' => '背景',
			'metadataEdit.logo' => 'ロゴ',
			'metadataEdit.squareArt' => '正方形アート',
			'metadataEdit.selectPoster' => 'ポスターを選択',
			'metadataEdit.selectBackground' => '背景を選択',
			'metadataEdit.selectLogo' => 'ロゴを選択',
			'metadataEdit.selectSquareArt' => '正方形アートを選択',
			'metadataEdit.fromUrl' => 'URLから',
			'metadataEdit.uploadFile' => 'ファイルをアップロード',
			'metadataEdit.enterImageUrl' => '画像URLを入力',
			'metadataEdit.imageUrl' => '画像URL',
			'metadataEdit.metadataUpdated' => 'メタデータを更新しました',
			'metadataEdit.metadataUpdateFailed' => 'メタデータの更新に失敗しました',
			'metadataEdit.artworkUpdated' => 'アートワークを更新しました',
			'metadataEdit.artworkUpdateFailed' => 'アートワークの更新に失敗しました',
			'metadataEdit.noArtworkAvailable' => 'アートワークがありません',
			'metadataEdit.artworkOption' => ({required Object index}) => 'アートワークの選択肢 ${index}',
			'metadataEdit.selectedArtworkOption' => ({required Object index}) => 'アートワークの選択肢 ${index}、選択済み',
			'metadataEdit.notSet' => '未設定',
			'metadataEdit.libraryDefault' => 'ライブラリのデフォルト',
			'metadataEdit.accountDefault' => 'アカウントのデフォルト',
			'metadataEdit.seriesDefault' => 'シリーズのデフォルト',
			'metadataEdit.episodeSorting' => 'エピソードの並べ替え',
			'metadataEdit.oldestFirst' => '古い順',
			'metadataEdit.newestFirst' => '新しい順',
			'metadataEdit.keep' => '保持',
			'metadataEdit.allEpisodes' => 'すべてのエピソード',
			'metadataEdit.latestEpisodes' => ({required Object count}) => '最新の${count}話',
			'metadataEdit.latestEpisode' => '最新エピソード',
			'metadataEdit.episodesAddedPastDays' => ({required Object count}) => '過去${count}日間に追加されたエピソード',
			'metadataEdit.deleteAfterPlaying' => '再生後にエピソードを削除',
			'metadataEdit.never' => 'しない',
			'metadataEdit.afterADay' => '1日後',
			'metadataEdit.afterAWeek' => '1週間後',
			'metadataEdit.afterAMonth' => '1か月後',
			'metadataEdit.onNextRefresh' => '次回更新時',
			'metadataEdit.seasons' => 'シーズン',
			'metadataEdit.show' => '表示',
			'metadataEdit.hide' => '非表示',
			'metadataEdit.episodeOrdering' => 'エピソードの順序',
			'metadataEdit.tmdbAiring' => 'The Movie Database（放送順）',
			'metadataEdit.tvdbAiring' => 'TheTVDB（放送順）',
			'metadataEdit.tvdbAbsolute' => 'TheTVDB（絶対順）',
			'metadataEdit.metadataLanguage' => 'メタデータの言語',
			'metadataEdit.useOriginalTitle' => '原題を使用',
			'metadataEdit.preferredAudioLanguage' => '優先音声言語',
			'metadataEdit.preferredSubtitleLanguage' => '優先字幕言語',
			'metadataEdit.subtitleMode' => '字幕自動選択モード',
			'metadataEdit.manuallySelected' => '手動選択',
			'metadataEdit.shownWithForeignAudio' => '外国語音声時に表示',
			'metadataEdit.alwaysEnabled' => '常に有効',
			'metadataEdit.tags' => 'タグ',
			'metadataEdit.addTag' => 'タグを追加',
			'metadataEdit.genre' => 'ジャンル',
			'metadataEdit.director' => '監督',
			'metadataEdit.writer' => '脚本',
			'metadataEdit.producer' => 'プロデューサー',
			'metadataEdit.country' => '国',
			'metadataEdit.collection' => 'コレクション',
			'metadataEdit.label' => 'ラベル',
			'metadataEdit.quickTag' => 'クイックタグ…',
			'matchScreen.match' => '照合…',
			'matchScreen.fixMatch' => '照合を修正…',
			'matchScreen.unmatch' => '照合を解除',
			'matchScreen.unmatchConfirm' => 'この照合を解除しますか？再照合するまで、Plexでは未照合として扱われます。',
			'matchScreen.unmatchSuccess' => '照合を解除しました',
			'matchScreen.unmatchFailed' => '照合を解除できませんでした',
			'matchScreen.matchApplied' => '照合結果を適用しました',
			'matchScreen.matchFailed' => '照合結果を適用できませんでした',
			'matchScreen.titleHint' => 'タイトル',
			'matchScreen.yearHint' => '年',
			'matchScreen.search' => '検索',
			'matchScreen.noMatchesFound' => '一致する項目がありません',
			'serverTasks.title' => 'サーバータスク',
			'serverTasks.failedToLoad' => 'タスクの読み込みに失敗しました',
			'serverTasks.noTasks' => '実行中のタスクはありません',
			'trakt.title' => 'Trakt',
			'trakt.connected' => '接続済み',
			'trakt.connectedAs' => ({required Object username}) => '@${username}として接続済み',
			'trakt.disconnectConfirm' => 'Traktアカウントとの接続を解除しますか？',
			'trakt.disconnectConfirmBody' => 'LurokaはTraktへのイベント送信を停止します。いつでも再接続できます。',
			'trakt.scrobble' => 'リアルタイムのスクロブル',
			'trakt.scrobbleDescription' => '再生中に再生・一時停止・停止の各イベントをTraktに送信します。',
			'trakt.watchedSync' => '視聴済みステータスを同期',
			'trakt.watchedSyncDescription' => 'Lurokaで項目を視聴済みにすると、Traktでも視聴済みになります。',
			'mdblistShelves.pasteFromPhone' => 'スマートフォンから貼り付け',
			'mdblistShelves.pasteOnPhone' => 'スマートフォンのリモコン画面に MDBList のリンクを貼り付けてください。',
			'mdblistShelves.connectFromPhone' => 'スマートフォンでリモコンを開き、このテレビを選択してください。同じ Wi-Fi に接続してください。',
			'mdblistShelves.scanFromPhone' => 'スマートフォンでリモコンを開き、このコードを読み取ってください。同じ Wi-Fi に接続してください。',
			'mdblistShelves.scanTvCode' => 'テレビのコードを読み取る',
			'mdblistShelves.invalidTvCode' => 'リモコン用のコードではありません。テレビに表示されたコードを読み取ってください。',
			'mdblistShelves.cameraUnavailable' => 'カメラを使用できません。スマートフォンの設定でカメラへのアクセスを許可してください。',
			'mdblistShelves.title' => 'MDBListの棚',
			'mdblistShelves.addLink' => 'MDBListのリンクを追加',
			'mdblistShelves.invalidLink' => 'mdblist.comのリストリンクを入力してください。',
			'mdblistShelves.loadFailed' => 'MDBListからリストを読み込めませんでした。',
			'mdblistShelves.imdb' => 'IMDbリストを使う',
			'mdblistShelves.imdbHelp' => 'IMDbのウォッチリストを非公開のまま使うには、CSVにエクスポートし、MDBListの設定にある外部サービスからのインポートを使ってください。定期更新する場合は、公開IMDbリストを「マイリスト → 外部リスト」に追加し、この画面を更新してください。',
			'mdblistShelves.importCsv' => 'CSVインポートガイド',
			'mdblistShelves.external' => '外部リスト',
			'seerr.yourRequest' => '自分のリクエスト',
			'seerr.statusApproved' => '承認済み',
			'seerr.editSeasons' => 'シーズンを編集',
			'seerr.cancelRequest' => 'リクエストを取り消す',
			'seerr.cancelRequestConfirm' => 'Seerr でこのリクエストを取り消しますか？',
			'seerr.retryRequest' => 'リクエストを再試行',
			'seerr.openInSeerr' => 'Seerr で開く',
			'seerr.copySeerrLink' => 'リンクをコピー',
			'seerr.checkLibrariesAgain' => 'ライブラリを再確認',
			'seerr.cantReachSeerr' => 'Seerr に接続できません',
			'seerr.requestDeclined' => '却下',
			'seerr.requestFailedStatus' => 'リクエストに失敗',
			'seerr.requestChanged' => 'Seerr でリクエストが変更されました。最新の状態を確認してからやり直してください。',
			'seerr.requestChangeFailed' => 'リクエストを更新できませんでした',
			'seerr.myRequests' => 'マイリクエスト',
			'seerr.readyToWatch' => '視聴できます',
			'seerr.newReadyRequests' => ({required Object count}) => '新着${count}件',
			'seerr.clearReady' => '視聴可能リストをクリア',
			'seerr.showCleared' => 'クリアした項目を表示',
			'seerr.restoreCleared' => 'クリアした項目を戻す',
			'seerr.showArchived' => 'アーカイブを表示',
			'seerr.archiveRequest' => 'アーカイブ',
			'seerr.archiveCompleted' => '処理済みのリクエストをアーカイブ',
			'seerr.archiveCompletedConfirm' => '視聴可能・却下・失敗したリクエストをアーカイブしますか？いつでも元に戻せます。',
			'seerr.restoreRequest' => '元に戻す',
			'seerr.awaitingApproval' => '承認待ち',
			'seerr.needsAttention' => '確認が必要',
			'seerr.searchAndRequest' => 'Seerr で検索してリクエスト',
			'seerr.availableInSeerr' => 'Seerr では配信中',
			'seerr.notInYourLibraries' => 'Seerr では利用可能ですが、ライブラリに見つかりません。Seerr の情報が古い可能性があります。',
			'seerr.requestHistoryFailed' => 'リクエストを読み込めませんでした',
			'seerr.noMyRequests' => '表示するリクエストはありません',
			'seerr.readyNotifications' => '視聴可能になった作品の通知',
			'seerr.readyNotificationsDenied' => 'スマートフォンの設定でLurokaの通知を許可してください。',
			'seerr.watchNow' => '今すぐ観る',
			'seerr.requestIsReady' => ({required Object title}) => 'リクエストした作品が視聴できます：${title}',
			'seerr.title' => 'Seerr',
			'seerr.connectTitle' => 'Seerrに接続',
			'seerr.serverUrl' => 'サーバー URL',
			'seerr.serverUrlHelper' => 'Seerr インスタンスのアドレス',
			'seerr.checkServer' => '続ける',
			'seerr.signInWithJellyfin' => 'Jellyfinでサインイン',
			'seerr.signInWithEmby' => 'Embyでサインイン',
			'seerr.signInWithLocal' => 'ローカルアカウントを使う',
			'seerr.email' => 'メールアドレス',
			'seerr.noSignInMethods' => 'この Seerr インスタンスには Luroka が対応しているサインイン方法がありません。',
			'seerr.instance' => 'インスタンス',
			'seerr.disconnectConfirm' => 'Seerr の接続を解除しますか？',
			'seerr.disconnectConfirmBody' => 'Luroka はこの Seerr インスタンスの情報を削除します。いつでも再接続できます。',
			'seerr.request' => 'リクエスト',
			'seerr.request4k' => '4K でリクエスト',
			'seerr.seasons' => 'シーズン',
			'seerr.allSeasons' => '全シーズン',
			'seerr.chooseEpisodes' => 'エピソードを選ぶ',
			'seerr.nextEpisode' => '次の未入手エピソード',
			'seerr.nextFiveEpisodes' => '次の未入手エピソード5話',
			'seerr.episodeSelectionCount' => ({required Object episodes}) => '選択中：${episodes}',
			'seerr.episodeSelectionEstimate' => ({required Object episodes}) => '選択中：約${episodes}',
			'seerr.largeEpisodeRequest' => ({required Object limit}) => 'このリクエストには${limit}話を超えるエピソードが含まれます。そのまま続けるか、選択する話数を減らしてください。',
			'seerr.episodesSelected' => ({required Object episodes}) => '選択した話：${episodes}',
			'seerr.requestEpisodes' => 'エピソードをリクエスト',
			'seerr.episodeListFailed' => 'このシーズンのエピソードを読み込めませんでした。',
			'seerr.episodeRequestsUnavailable' => 'このサーバーではエピソード単位のリクエストはできません。',
			'seerr.episodeTitleNotMatched' => 'このシリーズにはTMDB IDがありません。Seerrの検索で探してください。',
			'seerr.seasonEpisode' => ({required Object season, required Object episode}) => 'シーズン${season}、第${episode}話',
			'seerr.advancedOptions' => '詳細',
			'seerr.destinationServer' => '宛先サーバー',
			'seerr.qualityProfile' => '画質プロファイル',
			'seerr.rootFolder' => 'ルートフォルダ',
			'seerr.languageProfile' => '言語プロファイル',
			'seerr.tags' => 'タグ',
			'seerr.noTags' => 'タグなし',
			'seerr.defaultOption' => ({required Object name}) => '${name}（デフォルト）',
			'seerr.animeNote' => 'このシリーズはアニメです。',
			'seerr.requestSubmitted' => 'リクエストを送信しました',
			'seerr.requestFailed' => ({required Object error}) => 'リクエストに失敗しました: ${error}',
			'seerr.requestsLoadFailed' => 'リクエストオプションを読み込めませんでした',
			'seerr.nothingToRequest' => 'すべてすでに利用可能またはリクエスト済みです。',
			'seerr.statusAvailable' => '利用可能',
			'seerr.statusPartiallyAvailable' => '一部利用可能',
			'seerr.notifyMe' => '視聴可能になったら通知',
			'seerr.notificationsOn' => '通知オン',
			'seerr.alreadyRequested' => 'リクエスト済み',
			'seerr.monitoring' => 'この作品を追跡中です。ライブラリに追加されると Luroka 内でお知らせします。',
			'seerr.watchingAvailability' => '配信待ちの作品',
			'seerr.stopWatching' => '通知を停止',
			'seerr.requestMissing' => '不足しているシーズンをリクエスト',
			'seerr.requestAgain' => '再リクエスト',
			'seerr.watchFailed' => '通知設定を更新できませんでした。',
			'seerr.statusRequested' => 'リクエスト済み',
			'seerr.statusProcessing' => '処理中',
			'seerr.statusBlocklisted' => 'ブロックリスト登録済み',
			'seerr.couldNotReach' => ({required Object url, required Object error}) => '${url}に接続できませんでした: ${error}',
			'seerr.noInstanceAtUrl' => ({required Object url, required Object status}) => '${url}にSeerrインスタンスがありません（HTTP ${status}）',
			'seerr.behindAuthProxy' => 'Seerrではなく、認証が必要なリバースプロキシ（SSOまたはHTTP認証）が応答しました。Lurokaはこれを通じてサインインできません。このアプリではSeerrの/api/v1パスをプロキシから除外するか、Seerrに直接到達するアドレスを使用してください。',
			'seerr.invalidUrl' => 'https://seerr.example.comのようなサーバーアドレスを入力してください',
			'seerr.quickConnectUnsupported' => 'このSeerrインスタンスはQuick Connectに対応していません。Seerr 3.4以降が必要です。',
			'seerr.notInitialized' => 'このSeerrインスタンスでは初回セットアップが完了していません',
			'seerr.noPlexTokenForReauth' => '再サインインに使用できるPlexトークンがありません',
			'seerr.noStoredCredentials' => '再サインインに使用できる保存済みの認証情報がありません',
			'seerr.signInRejected' => 'サインインが拒否されました',
			'seerr.noSessionCookie' => 'Seerrからセッションクッキーが発行されませんでした',
			'seerr.freshCookieRejected' => 'Seerrが新しいセッションクッキーを拒否しました',
			'seerr.noUserInformation' => 'Seerrからユーザー情報が返されませんでした',
			'seerr.sessionRejectedAfterReauth' => '再サインイン後にセッションが拒否されました',
			'seerr.permissionDenied' => 'Seerrがこの操作を拒否しました: アカウントに必要な権限がありません',
			'seerr.permissionRevoked' => 'これをリクエストする権限がなくなりました',
			'services.title' => 'サービス',
			'services.hubSubtitle' => '視聴の進捗を同期して、新しいタイトルをリクエストします。',
			'services.discoverySection' => '作品の発見とリクエスト',
			'services.trackingSection' => '視聴履歴とリスト',
			'services.seerrDescription' => 'Seerrサーバーから映画やシリーズを探してリクエストできます。',
			'services.tmdbDescription' => '映画やシリーズ、ポスター、評価、詳細を検索できます。',
			'services.traktDescription' => '映画やシリーズを記録し、視聴状況を同期して、視聴リストを管理できます。',
			'services.malDescription' => 'アニメのリストと視聴進捗を同期します。',
			'services.anilistDescription' => 'AniListでアニメを記録し、視聴進捗を同期します。',
			'services.simklDescription' => 'Simklで映画、シリーズ、アニメを記録します。',
			'services.mdblistDescription' => 'MDBListのリストと映画評価を連携します。',
			'services.connectionIntro' => ({required Object service}) => '${service}を現在のLurokaプロフィールに接続します。この接続とオプションは、いつでもここで管理できます。',
			'services.connectService' => ({required Object service}) => '${service}を接続',
			'services.seerrConnectDescription' => 'Seerrサーバーを接続すると、Lurokaから映画やシリーズを検索してリクエストできます。',
			'services.seerrServerStep' => 'Seerrを開くときに使うアドレスを入力してください。サーバーが対応しているログイン方法を確認します。',
			'services.seerrSignInStep' => 'サーバーで利用できるログイン方法を選択してください。',
			'services.integrations' => 'インテグレーション',
			'services.notConnected' => '未接続',
			'services.connectedAs' => ({required Object username}) => '@${username} として接続済み',
			'services.scrobble' => '進捗を自動で記録',
			'services.scrobbleDescription' => 'エピソードや映画を見終えたときにリストを更新します。',
			'services.disconnectConfirm' => ({required Object service}) => '${service} の接続を解除しますか？',
			'services.disconnectConfirmBody' => ({required Object service}) => 'Lurokaは${service}の更新を停止します。いつでも再接続できます。',
			'services.connectFailed' => ({required Object service}) => '${service} に接続できませんでした。もう一度お試しください。',
			'services.names.mal' => 'MyAnimeList',
			'services.names.anilist' => 'AniList',
			'services.names.simkl' => 'Simkl',
			'services.names.seerr' => 'Seerr',
			'services.names.mdblist' => 'MDBList',
			'services.simklReconnect.title' => 'Simklを再接続',
			'services.simklReconnect.subtitle' => 'Simklはこの接続が使用しているサインイン方法を廃止しています。再接続するとsimkl.comが開きLurokaを承認します — Lurokaがパスワードを見ることはありません。視聴履歴はSimkl上に残ります。',
			'services.deviceCode.title' => ({required Object service}) => '${service} で Luroka を有効化',
			'services.deviceCode.instructions' => 'QRコードをスキャンするか、以下のアドレスにアクセスしてこのコードを入力してください:',
			'services.deviceCode.openToActivate' => ({required Object service}) => '${service} を開いて有効化',
			'services.deviceCode.copyCode' => 'アクティベーションコードをコピー',
			'services.deviceCode.waitingForAuthorization' => '認証を待っています…',
			'services.deviceCode.codeCopied' => 'コードをコピーしました',
			'services.oauthProxy.title' => ({required Object service}) => '${service} にサインイン',
			'services.oauthProxy.body' => 'このQRコードをスキャンするか、任意のデバイスでURLを開いてください。',
			'services.oauthProxy.openToSignIn' => ({required Object service}) => '${service} を開いてサインイン',
			'services.pendingAuth.copyUrl' => 'サインインURLをコピー',
			'services.pendingAuth.urlCopied' => 'URLをコピーしました',
			'services.libraryFilter.title' => 'ライブラリフィルター',
			'services.libraryFilter.subtitleAllSyncing' => 'すべてのライブラリを同期中',
			'services.libraryFilter.subtitleNoneSyncing' => '同期なし',
			'services.libraryFilter.subtitleBlocked' => ({required Object count}) => '${count} 件をブロック',
			'services.libraryFilter.subtitleAllowed' => ({required Object count}) => '${count} 件を許可',
			'services.libraryFilter.mode' => 'フィルターモード',
			'services.libraryFilter.modeBlacklist' => 'ブロックリスト',
			'services.libraryFilter.modeWhitelist' => '許可リスト',
			'services.libraryFilter.modeHintBlacklist' => '下でチェックしたライブラリ以外をすべて同期します。',
			'services.libraryFilter.modeHintWhitelist' => '下でチェックしたライブラリのみ同期します。',
			'services.libraryFilter.libraries' => 'ライブラリ',
			'services.libraryFilter.noLibraries' => '利用できるライブラリがありません',
			'offlineRecovery.title' => 'サーバーがオフラインです',
			'offlineRecovery.description' => 'ダウンロードは引き続きご利用いただけます。サーバーが復旧したときに再接続するか、別のサーバーを追加してください。',
			'offlineRecovery.appleTvDescription' => 'Luroka はメディア サーバーに到達できませんでした。利用可能なときに再接続するか、別のサーバーを追加して視聴を続けてください。',
			'offlineRecovery.kidsDescription' => 'メディアサーバーにアクセスできませんでした。再接続してみるか、保護者に助けを求めてください。',
			'offlineRecovery.retrying' => '接続中…',
			'offlineRecovery.addServer' => 'サーバーを追加する',
			'releaseUpdates.manualInstructions' => 'GitHub からリリース アーカイブをダウンロードし、APK を抽出して、Android デバイスにインストールします。',
			'releaseUpdates.tvInstructions' => '携帯電話またはコンピュータでこのアドレスを開くか、QR コードをスキャンしてリリースをダウンロードしてください。',
			'releaseUpdates.pressBackAgain' => 'もう一度「戻る」を押して再生を終了します',
			'profileIntegrations.title' => 'Luroka を自分のものにしましょう',
			'profileIntegrations.description' => 'お気に入りのサービスに接続して、視聴したものを追跡したり、新しい映画や番組をリクエストしたりできます。各 Luroka プロファイルには独自の接続があります。',
			'profileIntegrations.step' => 'オプションの統合',
			'profileIntegrations.examples' => 'Trakt · Simkl · AniList · MyAnimeList · Seerr',
			'profileIntegrations.connect' => '統合を探索する',
			'profileIntegrations.later' => '後で設定する',
			'profileIntegrations.manage' => '統合の管理',
			'profileIntegrations.forProfile' => ({required Object name}) => '${name} の接続',
			'profileSetupGuide.useDefaults' => '既定の設定を使う',
			'profileSetupGuide.tabletSpotlightStyle' => 'タブレットのスポットライトスタイル',
			'profileSetupGuide.spotlightClassic' => 'クラシック',
			'profileSetupGuide.spotlightMarquee' => 'マーキー',
			'profileSetupGuide.spotlightTonight' => '今夜のおすすめ',
			'profileSetupGuide.phoneSpotlight' => 'スマートフォンのシネマ風スポットライト',
			'profileSetupGuide.phoneSpotlightCinematic' => '横長の画像にタイトルを重ねて表示',
			'profileSetupGuide.phoneSpotlightClassic' => 'クラシックなポスターカード',
			'profileSetupGuide.title' => 'プロフィール設定',
			'profileSetupGuide.description' => 'このデバイス上のこのプロファイルの Luroka の外観と操作性を選択します。後で [設定] ですべてを変更できます。',
			'profileSetupGuide.appearanceStep' => '外観',
			'profileSetupGuide.homeStep' => 'ホーム画面',
			'profileSetupGuide.preview' => 'プレビュー',
			'profileSetupGuide.previewTitle' => 'あなたの家',
			'profileSetupGuide.previewPoster' => 'ポスター',
			'profileSetupGuide.posterArtwork' => 'アートワークのみ',
			'profileSetupGuide.posterWithDetails' => 'ポスターの詳細を表示',
			'profileSetupGuide.musicDescription' => '利用可能な場合は、詳細ページが開いている間に映画または番組のテーマを再生します。',
			'profileSetupGuide.moreThemes' => 'さらに多くのテーマ',
			'profileSetupGuide.fewerThemes' => 'テーマの減少',
			'profileSetupGuide.spotlightHeading' => 'スポットライトには何が表示されるべきですか?',
			'profileSetupGuide.progressHeading' => '視聴を続けて次へ',
			'profileSetupGuide.skip' => 'デフォルトを使用して視聴を開始する',
			'profileSetupGuide.finish' => '視聴を開始する',
			'profileSetupGuide.back' => '戻る',
			'profileSetupGuide.kContinue' => '続く',
			'profileSetupGuide.chooseLater' => '後でライブラリを選択する',
			'profileSetupGuide.libraryScope' => 'これにより、このプロファイルの Luroka に表示される内容が変更されます。サーバーの権限は変更されません。',
			'profileSetupGuide.createdTitle' => 'プロファイルが作成されました',
			'profileSetupGuide.createdDescription' => '新しいプロファイルの準備ができました。所有者は、初めて開いたときにそれをカスタマイズできます。',
			'profileSetupGuide.switchProfile' => 'このプロファイルに切り替える',
			'profileSetupGuide.stayHere' => '現在のプロファイルを維持する',
			'animeFavorites.filter' => 'アニメ',
			'animeFavorites.manage' => 'アニメの管理',
			'animeFavorites.description' => '自動検出では、アニメ ライブラリ名と利用可能なアニメ タグまたは ID が使用されます。ライブラリを選択し、個々のお気に入りを修正します。プロファイルの選択肢はこのデバイスに保存されます。',
			'animeFavorites.libraries' => 'アニメライブラリ',
			'animeFavorites.libraryHint' => 'Anime という名前のライブラリは自動的に認識されます。分類を変更するには、ライブラリを選択します。',
			_ => null,
		} ?? switch (path) {
			'animeFavorites.titles' => 'お気に入りのタイトル',
			'animeFavorites.titleHint' => 'タイトルを選択してアニメとしてマークするか、自動一致を修正します。',
			'animeFavorites.automatic' => '自動',
			'animeFavorites.include' => 'アニメ',
			'animeFavorites.exclude' => 'アニメではありません',
			'animeFavorites.automaticIncluded' => '自動・アニメ',
			'animeFavorites.automaticExcluded' => '自動・アニメではありません',
			'animeFavorites.noLibraries' => '利用可能な接続ライブラリがありません。',
			'animeFavorites.noTitles' => 'お気に入りの映画や番組がありません。',
			'animeFavorites.empty' => 'お気に入りのアニメが見つかりませんでした。アニメ ライブラリを確認するか、タイトルをアニメとしてマークします。',
			'animeFavorites.saveFailed' => 'アニメ設定を保存できませんでした。もう一度試してください。',
			'addServer.addMediaBrowserTitle' => ({required Object product}) => '${product}サーバーを追加',
			'addServer.serverUrls' => 'サーバーURL',
			'addServer.serverUrlsHelper' => '複数のURLをカンマ区切りで入力できます。',
			'addServer.findServer' => 'サーバーを検索',
			'addServer.searchingLocalMediaBrowserServers' => ({required Object product}) => 'ローカルの${product}サーバーを検索中…',
			'addServer.localMediaBrowserServers' => ({required Object product}) => '保存済みおよび近くの ${product} サーバー',
			'addServer.username' => 'ユーザー名',
			'addServer.password' => 'パスワード',
			'addServer.signIn' => 'サインイン',
			'addServer.change' => '変更',
			'addServer.required' => '必須',
			'addServer.couldNotReachServer' => ({required Object error}) => 'サーバーに接続できませんでした: ${error}',
			'addServer.signInFailed' => ({required Object error}) => 'サインインに失敗しました: ${error}',
			'addServer.quickConnectFailed' => ({required Object error}) => 'Quick Connectに失敗しました: ${error}',
			'addServer.addPlexTitle' => 'Plexでサインイン',
			'addServer.pinExpired' => 'サインイン前にPINの有効期限が切れました。もう一度お試しください。',
			'addServer.failedToRegisterAccount' => ({required Object error}) => 'アカウントの登録に失敗しました: ${error}',
			'addServer.enterMediaBrowserUrlError' => ({required Object product}) => '${product}サーバーのURLを入力してください',
			'addServer.addConnectionTitle' => '接続を追加',
			'addServer.addConnectionTitleScoped' => ({required Object name}) => '${name}に追加',
			'addServer.signInWithPlexCard' => 'Plexでサインイン',
			'addServer.signInWithPlexCardSubtitle' => 'このデバイスを承認します。共有サーバーが追加されます。',
			'addServer.signInWithPlexCardSubtitleScoped' => 'Plexアカウントを承認します。Homeユーザーはプロフィールになります。',
			'addServer.connectToMediaBrowserCard' => ({required Object product}) => '${product}に接続',
			'addServer.connectToMediaBrowserCardSubtitle' => 'サーバーのURL、ユーザー名、パスワードを入力してください。',
			'addServer.connectToMediaBrowserCardSubtitleScoped' => ({required Object product, required Object name}) => '${product}サーバーにサインインします。「${name}」に紐付けられます。',
			'addServer.borrowFromAnotherProfile' => '別のプロフィールの接続を利用',
			'addServer.borrowFromAnotherProfileSubtitle' => '別のプロフィールの接続を再利用します。PINで保護されたプロフィールにはPINが必要です。',
			'addServer.invalidCredentials' => 'ユーザー名またはパスワードが正しくありません',
			'addServer.authResponseNotJson' => '認証レスポンスが有効なJSONではありません',
			'addServer.authResponseIncomplete' => 'サーバーからのサインイン応答が不完全です',
			'addServer.quickConnectRejected' => 'Quick Connectがサーバーに拒否されました',
			'addServer.quickConnectNotJson' => 'Quick Connectのレスポンスが有効なJSONではありません',
			'addServer.quickConnectMissingFields' => 'Quick Connectのレスポンスにコードまたはシークレットがありません',
			'addServer.quickConnectPollRejected' => 'Quick Connectのポーリングがサーバーに拒否されました',
			'addServer.serverTimedOut' => 'サーバーが時間内に応答しませんでした',
			'addServer.responseNotJson' => 'サーバーのレスポンスが有効なJSONではありません',
			'addServer.responseMissingIdentity' => ({required Object product}) => 'レスポンスにIDまたはサーバー名がありません。これは${product}サーバーですか？',
			'addServer.probeFailed' => ({required Object error}) => 'サーバーに接続できませんでした: ${error}',
			'addServer.enterAtLeastOneUrl' => ({required Object product}) => '${product}サーバーのURLを1つ以上入力してください',
			'addServer.noReachableServer' => ({required Object product}) => '接続可能な${product}サーバーが見つかりませんでした',
			'addServer.urlsPointToDifferentServers' => ({required Object product}) => 'これらのURLは異なる${product}サーバーを指しています',
			'addServer.urlDoesNotMatchServer' => ({required Object product}) => 'このURLは${product}サーバーと一致しません',
			'addServer.redirectUnsupported' => 'サーバーからサポートされていないURLにリダイレクトされました',
			'addServer.redirectDifferentHost' => ({required Object product}) => 'サーバーから別のホストにリダイレクトされました。最終的な${product}のURLを直接入力してください。',
			'addServer.redirectInsecure' => 'サーバーからHTTPSではない安全でないURLにリダイレクトされました',
			'addServer.redirectUnsupportedEnterFinal' => ({required Object product}) => 'サーバーからサポートされていないURLにリダイレクトされました。最終的な${product}のURLを直接入力してください。',
			'episodeDetails.previous' => '前のエピソード',
			'episodeDetails.next' => '次のエピソード',
			'tvEdgeMenu.title' => 'テレビのナビゲーション',
			'tvEdgeMenu.top' => 'トップバー',
			'tvEdgeMenu.both' => 'トップバーとサイドメニュー',
			'tvEdgeMenu.hint' => '行の先頭で左を押すとサイドメニューが開きます。右または戻るを押すと元に戻ります。',
			'tvEdgeMenu.tryMenu' => 'ナビゲーションを試す',
			'tvEdgeMenu.allLibraries' => 'すべてのライブラリ',
			'tvEdgeMenu.browse' => 'ブラウズ',
			'tvEdgeMenu.more' => 'その他',
			'tvEdgeMenu.closeHint' => '右または戻るで閉じる',
			'showDetailLayout.title' => '番組詳細のレイアウト',
			'showDetailLayout.description' => 'テレビでの番組とエピソードの表示方法を選択します。',
			'showDetailLayout.compact' => 'コンパクトなエピソード一覧',
			'showDetailLayout.cinematic' => 'シネマティック',
			'showDetailLayout.seasons' => 'シーズンを選択',
			'showDetailLayout.episodes' => 'エピソード',
			'showDetailLayout.details' => '詳細',
			'showDetailLayout.cast' => '出演者',
			'showDetailLayout.related' => '類似作品',
			'iconStyles.title' => 'アイコンのスタイル',
			'iconStyles.description' => 'アプリの操作アイコンの外観を選択します。変更はこのプロフィールに適用されます。',
			'iconStyles.current' => 'Luroka Bold',
			'iconStyles.lucide' => 'Lucide',
			'iconStyles.lucideDescription' => 'シンプルな線画アイコン。使用できないアイコンはMaterialで代用します。',
			'iconStyles.outline' => 'Material Outline',
			'kidsUi.labelMoonlight' => 'ムーンライト',
			'kidsUi.labelGalaxy' => 'ギャラクシー',
			'kidsUi.labelRedCarpet' => 'レッドカーペット',
			'kidsUi.labelTreehouse' => 'ツリーハウス',
			'kidsUi.labelBeach' => 'ビーチ',
			'kidsUi.labelCastle' => '城',
			'kidsUi.labelCamping' => 'キャンプ',
			'kidsUi.labelWinter' => '冬',
			'kidsUi.labelUnderwater' => '水中',
			'kidsUi.labelTapYourFavourite' => 'お気に入りをタップ',
			'kidsUi.labelDecideLater' => '後で決める',
			'kidsUi.labelGettingYourMovieReady' => 'ムービーの準備中…',
			'kidsUi.labelSkipIntro' => 'イントロをスキップ',
			'kidsUi.labelWatchLater' => '後で見る',
			'kidsUi.labelSavedToWatchLater' => '後で見るために保存しました',
			'kidsUi.labelRemovedFromWatchLater' => '後で見るから削除されました',
			'kidsUi.labelCarousel' => 'カルーセル',
			'kidsUi.labelBeforeBed' => '寝る前',
			'kidsUi.labelNewForYou' => 'あなたにとって新しい',
			'kidsUi.labelLittleKids' => '小さな子供たち',
			'kidsUi.labelWorlds' => 'ワールド',
			'kidsUi.labelExploreWorlds' => 'ワールドを探す',
			'kidsUi.labelCharacters' => 'キャラクター',
			'kidsUi.labelDinosaurs' => '恐竜',
			'kidsUi.labelDinos' => 'ディノス',
			'kidsUi.labelLibraryListUnavailableCheckYourServerConnection' => 'ライブラリリストは利用できません。サーバー接続を確認してください。',
			'kidsUi.labelServerLibraryListIncompleteCheckServerAvailability' => 'サーバー ライブラリのリストが不完全です。サーバーの可用性を確認します。',
			'kidsUi.labelNoLibrariesReturnedByTheConnectedServers' => '接続されたサーバーからライブラリが返されません。',
			'kidsUi.labelTravel' => '旅行',
			'kidsUi.labelWatchAgain' => 'もう一度見る',
			'kidsUi.labelChooseATitle' => 'タイトルを選択してください',
			'kidsUi.labelAllTitles' => '全タイトル',
			'kidsUi.labelQuickWatch' => '短時間で楽しむ',
			'kidsUi.labelAddedToMyFavourites' => 'お気に入りに追加されました',
			'kidsUi.labelRemovedFromMyFavourites' => 'お気に入りから削除されました',
			'kidsUi.labelPickAStory' => '物語を選ぶ',
			'kidsUi.labelNotTonight' => '今夜ではありません',
			'kidsUi.labelIdWatchIt' => '見てみます',
			'kidsUi.labelLoveIt' => '大好きです！',
			'kidsUi.labelAnything' => '何でも',
			'kidsUi.labelViewer' => 'ビューア',
			'kidsUi.labelNewToUs' => '私たちにとって初めての',
			'kidsUi.labelFavourites' => 'お気に入り',
			'kidsUi.labelNoTakersThisTimeTryShufflingTheMovies' => '今回は参加者はいません。映画をシャッフルしてみてください。',
			'kidsUi.labelThisMovieIsNoLongerAvailableForEveryone' => 'この映画はもう誰でも視聴できるわけではありません。',
			'kidsUi.labelOff' => 'オフ',
			'kidsUi.labelShuffle' => 'シャッフル',
			'kidsUi.labelGuest' => 'ゲスト',
			'kidsUi.labelAddSomeone' => '誰かを追加してください',
			'kidsUi.labelMum' => 'お母さん',
			'kidsUi.labelDad' => 'お父さん',
			'kidsUi.labelFriend' => '友達',
			'kidsUi.labelEnterAName' => '名前を入力してください',
			'kidsUi.labelChooseADifferentName' => '別の名前を選択してください。',
			'kidsUi.labelCancel' => 'キャンセル',
			'kidsUi.labelAdd' => '追加',
			'kidsUi.labelFamilyNight' => '家族で映画鑑賞',
			'kidsUi.labelJustMe' => 'ひとりで',
			'kidsUi.labelWatchTogether' => '一緒に見る',
			'kidsUi.labelPastNights' => '過去の上映会',
			'kidsUi.labelEveryoneVotesGuestsFollowTheChildrensViewingLimits' => '全員が投票します。ゲストはお子様の視聴制限に従ってください。',
			'kidsUi.labelContinue' => '続ける',
			'kidsUi.labelFunny' => '面白い',
			'kidsUi.labelMagic' => '魔法',
			'kidsUi.labelAdventure' => '冒険',
			'kidsUi.labelAnimals' => '動物',
			'kidsUi.labelSleepy' => '眠い',
			'kidsUi.labelAnyLength' => '任意の長さ',
			'kidsUi.labelUpTo30Min' => '30分まで',
			'kidsUi.labelUpTo1Hour' => '1時間まで',
			'kidsUi.labelFullMovie' => 'フルムービー',
			'kidsUi.labelSkipAndSurpriseUs' => 'スキップして私たちを驚かせてください',
			'kidsUi.labelFindMovies' => '映画を探す',
			'kidsUi.labelPickForUs' => '私たちのために選んでください',
			'kidsUi.labelAllMatchingMoviesAreAlreadyHere' => '一致するムービーはすべてすでにここにあります。',
			'kidsUi.labelChooseAnotherMovie' => '別の映画を選択してください',
			'kidsUi.labelNoMatchesYetTryAnotherMoodOrLength' => 'まだ一致はありません。別の雰囲気や長さを試してください。',
			'kidsUi.labelStartVoting' => '投票を開始する',
			'kidsUi.labelPickForMe' => '私のために選んでください',
			'kidsUi.labelBrowseAll' => 'すべて閲覧する',
			'kidsUi.labelReplaceLast' => '最後に置き換える',
			'kidsUi.labelAddMovie' => 'ムービーを追加',
			'kidsUi.labelChooseYourMovie' => '映画を選択してください',
			'kidsUi.label01Or2Points' => '0、1、または 2 ポイント',
			'kidsUi.labelStillTiedARandomDrawPickedThisMovie' => 'まだ結ばれてる！無作為の抽選でこの映画が選ばれました。',
			'kidsUi.labelStartMovie' => 'ムービーを開始',
			'kidsUi.labelHideResults' => '結果を非表示にする',
			'kidsUi.labelSeeResults' => '結果を見る',
			'kidsUi.labelVoteAgain' => 'もう一度投票してください',
			'kidsUi.labelMoviesYouStartHereWillAppearOnThis' => 'ここから開始する映画がこの棚に表示されます。',
			'kidsUi.labelCouldNotSaveYourCinema' => '映画館を保存できませんでした。',
			'kidsUi.labelDidYouEnjoyIt' => '楽しかったですか？',
			'kidsUi.labelLovedIt' => 'とても気に入りました',
			'kidsUi.labelItWasGood' => 'よかったです',
			'kidsUi.labelNotForMe' => '私のためではありません',
			'kidsUi.labelCouldNotSaveYourRating' => '評価を保存できませんでした。',
			'kidsUi.labelMovieNight' => '映画の夜',
			'kidsUi.labelWhosWatching' => '誰が見てるの？',
			'kidsUi.labelWhatsTheMood' => '雰囲気は何ですか？',
			'kidsUi.labelChooseAMoodAndALength' => '雰囲気と長さを選んでください。',
			'kidsUi.labelTonightsNominees' => '今夜の候補者',
			'kidsUi.labelChooseAMovieOrBrowseAll' => '映画を選択するか、すべてを閲覧します。',
			'kidsUi.labelChooseAPosterToReplaceIt' => '置き換えるポスターを選択してください。',
			'kidsUi.labelYourVotesArePrivate' => 'あなたの投票は非公開です。',
			'kidsUi.labelReady' => '準備完了',
			'kidsUi.labelItsATie' => 'ネクタイだよ！',
			'kidsUi.labelRateTheFinalistsAgainAnotherTieGoesTo' => 'ファイナリストを再度評価します。もう一つの引き分けはランダムな抽選に移ります。',
			'kidsUi.labelFinalVote' => '最終投票',
			'kidsUi.labelStillTied' => 'まだ結ばれてる！',
			'kidsUi.labelLetTheWheelDecide' => 'ホイールに決めてもらいましょう。',
			'kidsUi.labelTonightsMovie' => '今夜の映画',
			'kidsUi.labelTonightsWinner' => '今夜の勝者！',
			'kidsUi.labelChosenByDraw' => '抽選で選ばれました',
			'kidsUi.labelChooseAMovieToRateIt' => '評価する映画を選択してください。',
			'kidsUi.labelYourCinema' => 'あなたの映画館',
			'kidsUi.labelRememberedForYourNextMovieNight' => '次の映画の夜のために思い出してください。',
			'kidsUi.labelNoIntro' => 'イントロなし',
			'kidsUi.labelOriginal' => 'オリジナル',
			'kidsUi.labelLagoon' => 'ラグーン',
			'kidsUi.labelPeach' => 'ピーチ',
			'kidsUi.labelLilac' => 'ライラック',
			'kidsUi.labelSailor' => '船員',
			'kidsUi.labelExplorer' => 'エクスプローラー',
			'kidsUi.labelBest' => 'ベスト',
			'kidsUi.labelMovies' => '映画',
			'kidsUi.labelLibraryUnavailable' => '図書館は利用できません',
			'kidsUi.labelNoMorePermittedEpisodesAvailable' => 'これ以上許可されたエピソードは利用できません',
			'kidsUi.labelWholeSeason' => 'オールシーズン',
			'kidsUi.labelSaveSelection' => '選択内容を保存',
			'kidsUi.labelCouldNotLoadEpisodesTryAgain' => 'エピソードをロードできませんでした。もう一度やり直してください。',
			'kidsUi.labelNoMoviesFitThisTripTryMoreTime' => 'この旅行にぴったりの映画はありません。時間を増やすか、空き容量を増やしてみてください。',
			'kidsUi.labelSelected' => '選択済み',
			'kidsUi.labelDownloaded' => 'ダウンロード済み',
			'kidsUi.labelSmallest' => '最小',
			'kidsUi.labelPackForMyTrip' => '旅行の準備をする',
			'kidsUi.labelPickYourTripLengthAndFilePreferencePack' => '旅行の長さとファイルの好みを選択してください。 Pack for my trip では、選択内容が適合する映画に置き換えられます。品質は利用可能なバージョンによって異なります。',
			'kidsUi.labelSearchTitles' => 'タイトルを検索する',
			'kidsUi.labelJumpToLetter' => '文字にジャンプ',
			'kidsUi.labelAll' => 'すべて',
			'kidsUi.labelShows' => 'テレビ番組',
			'kidsUi.labelNoTitlesHereYet' => 'ここにはまだタイトルがありません',
			'kidsUi.labelCouldNotCancelDownload' => 'ダウンロードをキャンセルできませんでした',
			'kidsUi.labelShow' => 'テレビ番組',
			'kidsUi.labelContinueWatching' => '視聴を続ける',
			'kidsUi.labelShortAdventures' => '短い冒険',
			'kidsUi.labelMiniMovies' => 'ミニ映画',
			'kidsUi.labelSomethingNew' => '何か新しいこと',
			'kidsUi.labelFindMoreShows' => 'さらに番組を探す',
			'kidsUi.labelResume' => '再開',
			'kidsUi.labelPlay' => '再生',
			'kidsUi.labelStartWatching' => '視聴を開始する',
			'kidsUi.labelPreviousTitle' => '前のタイトル',
			'kidsUi.labelNextTitle' => '次のタイトル',
			'kidsUi.labelDetails' => '詳細',
			'kidsUi.labelRemoveFavourite' => 'お気に入りを削除',
			'kidsUi.labelAddFavourite' => 'お気に入りを追加',
			'kidsUi.labelRemoveFromWatchLater' => '後で見るから削除する',
			'kidsUi.labelAddToWatchLater' => '後で見るに追加',
			'kidsUi.labelPlayAgain' => 'もう一度プレイしてください',
			'kidsUi.labelMoreEpisodes' => '他のエピソード',
			'kidsUi.labelJustOneEpisode' => 'ほんの一話だけ',
			'kidsUi.labelFinishAMovieOrEpisodeAndItWill' => 'ムービーまたはエピソードを終了すると、ここに表示されます。',
			'kidsUi.labelYourFinishedStoriesArentAvailableRightNow' => '完成したストーリーは現在利用できません。',
			'kidsUi.labelChooseYourFirstStoryForThisCollection' => 'このコレクションの最初のストーリーを選択してください。',
			'kidsUi.labelNoStoriesFitThisTimeTryALonger' => '今回は該当するストーリーがありません。より長い選択肢を試してください。',
			'kidsUi.labelPickAnotherStory' => '別のストーリーを選んでください',
			'kidsUi.labelAddTitles' => 'タイトルを追加する',
			'kidsUi.labelKidsRadio' => 'キッズラジオ',
			'kidsUi.labelMyFavourites' => 'お気に入り',
			'kidsUi.labelSomeStoriesAreUnavailable' => '一部のストーリーは利用できません',
			'kidsUi.labelSeeAll' => '全て見る',
			'kidsUi.labelMyCollections' => '私のコレクション',
			'kidsUi.labelEditCollections' => 'コレクションの編集',
			'kidsUi.labelPrepareForTravelParentPin' => '旅行の準備 · 親の PIN',
			'kidsUi.labelWaitingForAnAvailableCopy' => '利用可能なコピーを待っています',
			'kidsUi.labelWaitingForTheHostToPickAMovie' => 'ホストが映画を選ぶのを待っています',
			'kidsUi.labelThemeColour' => 'テーマカラー',
			'kidsUi.labelDefault' => 'デフォルト',
			'kidsUi.labelSaved' => '保存されました',
			'kidsUi.labelCouldNotPlayThisTrack' => 'このトラックを再生できませんでした。',
			'kidsUi.labelNoApprovedTracksAvailableRightNow' => '現在利用できる承認されたトラックはありません。',
			'kidsUi.labelSleepTimer' => 'スリープタイマー',
			'kidsUi.labelMusicAndStoriesPickedByAParent' => '親が選んだ音楽と物語',
			'kidsUi.labelTravelMyDownloads' => '旅行 • 私のダウンロード',
			'kidsUi.labelWaitingForAParent' => '保護者を待っています',
			'kidsUi.labelAskAParent' => '親に聞いてみる',
			'kidsUi.labelHomeStyle' => 'ホームスタイル',
			'kidsUi.labelAuto' => '自動',
			'kidsUi.labelKids' => 'キッズ',
			'kidsUi.labelOlderKids' => '年長の子供たち',
			'kidsUi.labelMyCompanion' => '私の仲間',
			'kidsUi.labelReadFocusedTitlesAloud' => '注目のタイトルを読み上げる',
			'kidsUi.labelHomeAvatarAccessory' => 'ホームアバターアクセサリー',
			'kidsUi.labelOutfit' => '服装',
			'kidsUi.labelColour' => '色',
			'kidsUi.labelFamilyIntelligence' => 'ファミリーインテリジェンス',
			'kidsUi.labelCheckAgeRatingsReviewTitlesAndSetContent' => '年齢レーティングを確認し、タイトルを確認し、コンテンツ制限を設定します',
			'kidsUi.labelSensitiveContent' => '機密性の高いコンテンツ',
			'kidsUi.labelHidesMatchesInEnglishDescriptionsGenresAndAdvisories' => '英語の説明、ジャンル、アドバイスの一致を非表示にします。ラベルが欠落しているか不完全であると、シーンが失われる可能性があります。',
			'kidsUi.labelTravelDownloadAllowance' => 'トラベルダウンロード手当',
			'kidsUi.labelUsesReportedMediaSizesExistingDownloadsAreKept' => '報告されたメディア サイズを使用します。既存のダウンロードは保持されます。',
			'kidsUi.labelNoLimit' => '制限なし',
			'kidsUi.labelPlayTheNextEpisodeAutomatically' => '次のエピソードを自動的に再生します',
			'kidsUi.labelAlwaysOffInTheLast30MinutesBefore' => '就寝前の最後の 30 分には必ず電源を切ります。',
			'kidsUi.labelOnlyStartMoviesThatFitBeforeBedtime' => '就寝前に適した映画のみを開始してください',
			'kidsUi.labelUsesTheFullRuntimeMoviesWithoutARuntime' => 'ランタイムをすべて使用します。ランタイムのないムービーでは、これをオフにする必要があります。',
			'kidsUi.labelSaturdayAndSunday' => '土曜日と日曜日',
			'kidsUi.labelUseDailyLimit' => '1 日あたりの制限を使用する',
			'kidsUi.labelLearningHours' => '学習時間',
			'kidsUi.labelOnlyTitlesMarkedByAParentInKids' => 'この時間帯に再生できるのは、キッズ プロフィールで保護者がマークしたタイトルのみです。マークされたタイトルがない場合、再生はブロックされます。',
			'kidsUi.labelLearningStarts' => '学習が始まります',
			'kidsUi.labelLearningEnds' => '学習が終了する',
			'kidsUi.labelLearning' => '学習',
			'kidsUi.labelReviewOnThisDevice' => 'このデバイスのレビュー',
			'kidsUi.labelAllowOnePlaybackStart' => '1 回の再生開始を許可する',
			'kidsUi.labelApproveThisEpisode' => 'このエピソードを承認する',
			'kidsUi.labelAlwaysApproveAgeAndLibraryRulesStillApply' => '常に承認します。年齢と図書館の規則は引き続き適用されます。',
			'kidsUi.labelDeny' => '拒否する',
			'kidsUi.labelNoLibraryTitlesOnHomeOpenAMovie' => 'ホームにライブラリのタイトルがありません。映画または番組を開いて、[キッズ プロフィール] を選択します。',
			'kidsUi.labelAParentRatingCanFillAMissingRating' => '親の評価は、不足している評価を埋めることができます。より厳しい年齢と図書館の規則が引き続き適用されます。',
			'kidsUi.labelParentMinimumAge' => '親の最低年齢',
			'kidsUi.labelNotSet' => '未設定',
			'kidsUi.labelNotAssessed' => '評価されていない',
			'kidsUi.labelBlockThisTitle' => 'このタイトルをブロックする',
			'kidsUi.labelConflictingTitleIdsCheckYourServerMatch' => '競合するタイトル ID · サーバーの一致を確認してください',
			'kidsUi.labelBlocked' => 'ブロックされました',
			'kidsUi.labelFamilyGuide' => 'ファミリーガイド',
			'kidsUi.labelMovieNightCinemaIntro' => 'ムービーナイト映画の紹介',
			'kidsUi.labelShowTheTheatreWhileTheMovieLoads' => '映画のロード中にシアターを表示します。',
			'kidsUi.labelWorldsLibraryCheck' => '世界の図書館チェック',
			'kidsUi.labelAllAvailableLibrariesLoaded' => '利用可能なすべてのライブラリがロードされました。',
			'kidsUi.labelCheckUsUkAndGermanCertificationsThroughTmdb' => 'TMDB を通じて米国、英国、ドイツの認定を確認し、Cinemeta の説明でコンテンツの手がかりを探します。子の詳細ではなく、共有タイトル ID をチェックします。レビューはこのデバイスに保存されます。',
			'kidsUi.labelCheckMoviesAndShowsOnHome' => 'ホームで映画や番組をチェック',
			'kidsUi.labelCheckThisTitle' => 'このタイトルをチェックしてください',
			'kidsUi.labelOnlyVerifiedTitles' => '確認済みのタイトルのみ',
			'kidsUi.labelHideUncheckedTitlesAndConflictingRatingsUntilReviewed' => 'レビューされるまで、未チェックのタイトルと矛盾する評価を非表示にします。既知の年齢が必要です。',
			'kidsUi.labelContentLimits' => 'コンテンツの制限',
			'kidsUi.labelMaximumIntensityAllowed' => '許容される最大強度',
			'kidsUi.labelUsesYourAssessmentsAndEnglishMetadataCluesUnlabelled' => 'あなたの評価と英語のメタデータの手がかりを使用します。ラベルのないシーンは見逃される可能性があります。',
			'kidsUi.labelNeedsReview' => '見直しが必要',
			'kidsUi.labelCheckedTitles' => 'チェックしたタイトル',
			'kidsUi.labelPyjamas' => 'パジャマ',
			'kidsUi.labelGoodnight' => 'おやすみ',
			'kidsUi.labelFinishThisEpisode' => 'このエピソードを終了する',
			'kidsUi.labelRemoveFromKidsRadio' => 'キッズラジオから削除',
			'kidsUi.labelAddToKidsRadioRatingAndLibraryRules' => 'キッズラジオに追加 • 評価とライブラリのルールが適用されます',
			'kidsUi.labelRemoveFromAskAParent' => '保護者に尋ねるから削除',
			'kidsUi.labelShowTitleInAskAParent' => '「保護者に尋ねる」にタイトルを表示',
			'kidsUi.labelRemoveFromLearningHours' => '学習時間から外す',
			'kidsUi.labelAllowDuringLearningHours' => '学習時間中は許可する',
			'kidsUi.labelRemoveFromParentPicks' => '親選択から削除',
			'kidsUi.labelSendToParentPicks' => '親の選択に送信',
			'kidsUi.labelUnhide' => '再表示',
			'kidsUi.labelHide' => '隠す',
			'kidsUi.labelRemoveApproval' => '承認を削除する',
			'kidsUi.labelApprove' => '承認する',
			'kidsUi.labelApproveForAllLinkedKids' => 'リンクされているすべての子供を承認する',
			'kidsUi.labelParentPicks' => '親が選ぶ',
			'kidsUi.labelSpace' => '宇宙',
			'kidsUi.labelBecauseYouLove' => '好きな作品から…',
			'kidsUi.labelNewAdventures' => '新しい冒険',
			'kidsUi.labelCosyStories' => '居心地の良い物語',
			'kidsUi.labelMadeForYou' => 'あなたのために作られました',
			'kidsUi.labelFastFun' => '早くて楽しい',
			'kidsUi.labelHeroes' => 'ヒーローたち',
			'kidsUi.labelFairyTales' => 'おとぎ話',
			'kidsUi.labelSingAlong' => '一緒に歌おう',
			'kidsUi.labelRobots' => 'ロボット',
			'kidsUi.labelDragons' => 'ドラゴンズ',
			'kidsUi.labelMysteries' => 'ミステリー',
			'kidsUi.labelSports' => 'スポーツ',
			'kidsUi.labelPirates' => '海賊',
			'kidsUi.labelBedtime' => '就寝時間',
			'kidsUi.labelTogether' => '一緒に',
			'kidsUi.labelCrown' => 'クラウン',
			'kidsUi.labelFlower' => '花',
			'kidsUi.labelStar' => 'スター',
			'kidsUi.labelHeadphones' => 'ヘッドフォン',
			'kidsUi.labelNone' => 'なし',
			'kidsUi.labelFox' => 'キツネ',
			'kidsUi.labelBear' => 'クマ',
			'kidsUi.labelOwl' => 'フクロウ',
			'kidsUi.labelPanda' => 'パンダ',
			'kidsUi.labelCat' => '猫',
			'kidsUi.labelDog' => '犬',
			'kidsUi.labelScaryScenes' => '怖いシーン',
			'kidsUi.labelViolence' => '暴力',
			'kidsUi.labelStrongLanguage' => '強い言葉遣い',
			'kidsUi.labelMatureThemes' => '成人向けのテーマ',
			'kidsUi.labelFlashingLights' => 'ライトの点滅',
			'kidsUi.labelIntenseScenes' => '激しいシーン',
			'kidsUi.labelSexualContent' => '性的なコンテンツ',
			'kidsUi.labelAlcoholAndDrugs' => 'アルコールと薬物',
			'kidsUi.labelMild' => 'マイルド',
			'kidsUi.labelModerate' => '中等度',
			'kidsUi.labelStrong' => '強い',
			'kidsUi.labelWatchRequest' => '視聴リクエスト',
			'kidsUi.labelIncludingShortEpisodes' => '短いエピソードも含めて',
			'kidsUi.labelSpaceUnknown' => '未知の空間',
			'kidsUi.labelUnrated' => '未評価',
			'kidsUi.labelConnectTmdbInDiscoverForCertifications' => '認定のために Discover で TMDB に接続します。',
			'kidsUi.labelMovie' => '映画',
			'kidsUi.welcomeName' => ({required Object name}) => 'ようこそ、${name}',
			'kidsUi.turnName' => ({required Object name}) => '${name}の番',
			'kidsUi.passName' => ({required Object name}) => '${name}に渡します',
			'kidsUi.chooseDevice' => ({required Object name}) => '${name} に選んでもらいましょう',
			'kidsUi.voteDevice' => ({required Object name}) => '${name} に投票する',
			'kidsUi.seatCount' => ({required Object count}) => '8席中${count}席が埋まりました',
			'kidsUi.voterCount' => ({required Object number, required Object total}) => '投票者 ${number}/${total}',
			'kidsUi.movieCount' => ({required Object number, required Object total}) => '${number}/${total}',
			'kidsUi.pointTotal' => ({required Object score}) => '${score}ポイント',
			'kidsUi.availableTime' => ({required Object count}) => '${count} 分利用可能',
			'kidsUi.minutesShort' => ({required Object count}) => '${count}分',
			'kidsUi.minutesLeft' => ({required Object count}) => '残り ${count} 分',
			'kidsUi.hoursShort' => ({required Object count}) => '${count}時間',
			'kidsUi.cinemaName' => ({required Object name}) => 'シネマ: ${name}',
			'kidsUi.becauseTitle' => ({required Object name}) => '${name}を見たから',
			'kidsUi.addCollection' => ({required Object name}) => '${name}に追加',
			'kidsUi.removeCollection' => ({required Object name}) => '${name} から削除',
			'kidsUi.travelTitle' => ({required Object count}) => '選択されたダウンロード (${count})',
			'kidsUi.travelQueue' => ({required Object count}) => '${count} がキューに登録されました',
			'kidsUi.travelMissing' => ({required Object count}) => '${count} はキューに登録されていません。接続、ストレージ、ダウンロードの設定を確認してください。',
			'kidsUi.spaceFree' => ({required Object size}) => '${size} 個あり',
			'kidsUi.spaceSelected' => ({required Object size}) => '${size} が選択されました',
			'kidsUi.checkingTitles' => ({required Object number, required Object total}) => '${number}/${total} をチェック中',
			'kidsUi.checkedTitles' => ({required Object count}) => '${count} チェック済み',
			'kidsUi.failedTitles' => ({required Object count}) => '${count}は利用不可',
			'kidsUi.cannotOpen' => ({required Object name}) => '${name}を開けませんでした。',
			'kidsUi.serverRating' => ({required Object name}) => 'サーバー: ${name}',
			'kidsUi.parentRating' => ({required Object name}) => '親: ${name}',
			'kidsUi.contentClues' => ({required Object name}) => '映画メタの手掛かり: ${name}',
			'kidsUi.titlesLoaded' => ({required Object count}) => '${count}タイトル搭載',
			'kidsUi.continueShow' => ({required Object season, required Object episode}) => '続行 S${season} E${episode}',
			'kidsUi.episodeNumber' => ({required Object episode}) => 'E${episode}',
			'kidsUi.seasonEpisode' => ({required Object season, required Object episode}) => 'S${season} E${episode}',
			'kidsUi.labelEmotionalDistress' => '精神的苦痛',
			'kidsUi.labelRooftops' => '屋上',
			'kidsUi.labelMoonrise' => '月の出',
			'kidsUi.labelSunlitCoast' => '陽光の海岸',
			'kidsUi.labelAfterglow' => '残光',
			_ => null,
		};
	}
}
