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
class TranslationsTr extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsTr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.tr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <tr>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	late final TranslationsTr _root = this; // ignore: unused_field

	@override 
	TranslationsTr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsTr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$tonight$tr tonight = _Translations$tonight$tr._(_root);
	@override late final _Translations$mobileLibrary$tr mobileLibrary = _Translations$mobileLibrary$tr._(_root);
	@override late final _Translations$profileStartup$tr profileStartup = _Translations$profileStartup$tr._(_root);
	@override late final _Translations$subtitleUpload$tr subtitleUpload = _Translations$subtitleUpload$tr._(_root);
	@override late final _Translations$personSpotlight$tr personSpotlight = _Translations$personSpotlight$tr._(_root);
	@override late final _Translations$detailExtras$tr detailExtras = _Translations$detailExtras$tr._(_root);
	@override late final _Translations$favoriteAvailability$tr favoriteAvailability = _Translations$favoriteAvailability$tr._(_root);
	@override late final _Translations$mobileUi$tr mobileUi = _Translations$mobileUi$tr._(_root);
	@override late final _Translations$family$tr family = _Translations$family$tr._(_root);
	@override late final _Translations$posterDetails$tr posterDetails = _Translations$posterDetails$tr._(_root);
	@override late final _Translations$libraryPolish$tr libraryPolish = _Translations$libraryPolish$tr._(_root);
	@override late final _Translations$showSchedule$tr showSchedule = _Translations$showSchedule$tr._(_root);
	@override late final _Translations$awardsCatalog$tr awardsCatalog = _Translations$awardsCatalog$tr._(_root);
	@override late final _Translations$searchDiscovery$tr searchDiscovery = _Translations$searchDiscovery$tr._(_root);
	@override late final _Translations$lurokaPlayerDesign$tr lurokaPlayerDesign = _Translations$lurokaPlayerDesign$tr._(_root);
	@override late final _Translations$lurokaWorkspace$tr lurokaWorkspace = _Translations$lurokaWorkspace$tr._(_root);
	@override late final _Translations$mobileFixes$tr mobileFixes = _Translations$mobileFixes$tr._(_root);
	@override late final _Translations$downloadsRedesign$tr downloadsRedesign = _Translations$downloadsRedesign$tr._(_root);
	@override late final _Translations$kidsShelf$tr kidsShelf = _Translations$kidsShelf$tr._(_root);
	@override late final _Translations$kidsHome$tr kidsHome = _Translations$kidsHome$tr._(_root);
	@override late final _Translations$tvSettingsV2$tr tvSettingsV2 = _Translations$tvSettingsV2$tr._(_root);
	@override late final _Translations$settingsRedesign$tr settingsRedesign = _Translations$settingsRedesign$tr._(_root);
	@override late final _Translations$onboarding$tr onboarding = _Translations$onboarding$tr._(_root);
	@override late final _Translations$household$tr household = _Translations$household$tr._(_root);
	@override late final _Translations$detailComposition$tr detailComposition = _Translations$detailComposition$tr._(_root);
	@override late final _Translations$kids$tr kids = _Translations$kids$tr._(_root);
	@override late final _Translations$lurokaDiscovery$tr lurokaDiscovery = _Translations$lurokaDiscovery$tr._(_root);
	@override late final _Translations$app$tr app = _Translations$app$tr._(_root);
	@override late final _Translations$appIcon$tr appIcon = _Translations$appIcon$tr._(_root);
	@override late final _Translations$auth$tr auth = _Translations$auth$tr._(_root);
	@override late final _Translations$common$tr common = _Translations$common$tr._(_root);
	@override late final _Translations$tvHints$tr tvHints = _Translations$tvHints$tr._(_root);
	@override late final _Translations$screens$tr screens = _Translations$screens$tr._(_root);
	@override late final _Translations$mediaExtras$tr mediaExtras = _Translations$mediaExtras$tr._(_root);
	@override late final _Translations$update$tr update = _Translations$update$tr._(_root);
	@override late final _Translations$supporter$tr supporter = _Translations$supporter$tr._(_root);
	@override late final _Translations$settings$tr settings = _Translations$settings$tr._(_root);
	@override late final _Translations$themeEditor$tr themeEditor = _Translations$themeEditor$tr._(_root);
	@override late final _Translations$seriesBrowser$tr seriesBrowser = _Translations$seriesBrowser$tr._(_root);
	@override late final _Translations$titlePage$tr titlePage = _Translations$titlePage$tr._(_root);
	@override late final _Translations$tvMenus$tr tvMenus = _Translations$tvMenus$tr._(_root);
	@override late final _Translations$lurokaPlayer$tr lurokaPlayer = _Translations$lurokaPlayer$tr._(_root);
	@override late final _Translations$lurokaSettings$tr lurokaSettings = _Translations$lurokaSettings$tr._(_root);
	@override late final _Translations$playerChrome$tr playerChrome = _Translations$playerChrome$tr._(_root);
	@override late final _Translations$tvLayout$tr tvLayout = _Translations$tvLayout$tr._(_root);
	@override late final _Translations$studios$tr studios = _Translations$studios$tr._(_root);
	@override late final _Translations$dashboard$tr dashboard = _Translations$dashboard$tr._(_root);
	@override late final _Translations$lurokaCatalog$tr lurokaCatalog = _Translations$lurokaCatalog$tr._(_root);
	@override late final _Translations$referenceDetails$tr referenceDetails = _Translations$referenceDetails$tr._(_root);
	@override late final _Translations$lurokaThemes$tr lurokaThemes = _Translations$lurokaThemes$tr._(_root);
	@override late final _Translations$customPerformance$tr customPerformance = _Translations$customPerformance$tr._(_root);
	@override late final _Translations$homeLayout$tr homeLayout = _Translations$homeLayout$tr._(_root);
	@override late final _Translations$screenTime$tr screenTime = _Translations$screenTime$tr._(_root);
	@override late final _Translations$activityStats$tr activityStats = _Translations$activityStats$tr._(_root);
	@override late final _Translations$search$tr search = _Translations$search$tr._(_root);
	@override late final _Translations$hotkeys$tr hotkeys = _Translations$hotkeys$tr._(_root);
	@override late final _Translations$fileInfo$tr fileInfo = _Translations$fileInfo$tr._(_root);
	@override late final _Translations$mediaMenu$tr mediaMenu = _Translations$mediaMenu$tr._(_root);
	@override late final _Translations$rateSheet$tr rateSheet = _Translations$rateSheet$tr._(_root);
	@override late final _Translations$accessibility$tr accessibility = _Translations$accessibility$tr._(_root);
	@override late final _Translations$tooltips$tr tooltips = _Translations$tooltips$tr._(_root);
	@override late final _Translations$audioTracks$tr audioTracks = _Translations$audioTracks$tr._(_root);
	@override late final _Translations$videoControls$tr videoControls = _Translations$videoControls$tr._(_root);
	@override late final _Translations$messages$tr messages = _Translations$messages$tr._(_root);
	@override late final _Translations$sourceLibraries$tr sourceLibraries = _Translations$sourceLibraries$tr._(_root);
	@override late final _Translations$subtitlingStyling$tr subtitlingStyling = _Translations$subtitlingStyling$tr._(_root);
	@override late final _Translations$mpvConfig$tr mpvConfig = _Translations$mpvConfig$tr._(_root);
	@override late final _Translations$dialog$tr dialog = _Translations$dialog$tr._(_root);
	@override late final _Translations$profiles$tr profiles = _Translations$profiles$tr._(_root);
	@override late final _Translations$connections$tr connections = _Translations$connections$tr._(_root);
	@override late final _Translations$serversAccounts$tr serversAccounts = _Translations$serversAccounts$tr._(_root);
	@override late final _Translations$accountPreferences$tr accountPreferences = _Translations$accountPreferences$tr._(_root);
	@override late final _Translations$discover$tr discover = _Translations$discover$tr._(_root);
	@override late final _Translations$errors$tr errors = _Translations$errors$tr._(_root);
	@override late final _Translations$libraries$tr libraries = _Translations$libraries$tr._(_root);
	@override late final _Translations$about$tr about = _Translations$about$tr._(_root);
	@override late final _Translations$serverSelection$tr serverSelection = _Translations$serverSelection$tr._(_root);
	@override late final _Translations$hubDetail$tr hubDetail = _Translations$hubDetail$tr._(_root);
	@override late final _Translations$logs$tr logs = _Translations$logs$tr._(_root);
	@override late final _Translations$startup$tr startup = _Translations$startup$tr._(_root);
	@override late final _Translations$licenses$tr licenses = _Translations$licenses$tr._(_root);
	@override late final _Translations$navigation$tr navigation = _Translations$navigation$tr._(_root);
	@override late final _Translations$explore$tr explore = _Translations$explore$tr._(_root);
	@override late final _Translations$liveTv$tr liveTv = _Translations$liveTv$tr._(_root);
	@override late final _Translations$collections$tr collections = _Translations$collections$tr._(_root);
	@override late final _Translations$playlists$tr playlists = _Translations$playlists$tr._(_root);
	@override late final _Translations$music$tr music = _Translations$music$tr._(_root);
	@override late final _Translations$watchTogether$tr watchTogether = _Translations$watchTogether$tr._(_root);
	@override late final _Translations$downloads$tr downloads = _Translations$downloads$tr._(_root);
	@override late final _Translations$shaders$tr shaders = _Translations$shaders$tr._(_root);
	@override late final _Translations$companionRemote$tr companionRemote = _Translations$companionRemote$tr._(_root);
	@override late final _Translations$videoSettings$tr videoSettings = _Translations$videoSettings$tr._(_root);
	@override late final _Translations$performanceOverlay$tr performanceOverlay = _Translations$performanceOverlay$tr._(_root);
	@override late final _Translations$externalPlayer$tr externalPlayer = _Translations$externalPlayer$tr._(_root);
	@override late final _Translations$metadataEdit$tr metadataEdit = _Translations$metadataEdit$tr._(_root);
	@override late final _Translations$matchScreen$tr matchScreen = _Translations$matchScreen$tr._(_root);
	@override late final _Translations$serverTasks$tr serverTasks = _Translations$serverTasks$tr._(_root);
	@override late final _Translations$trakt$tr trakt = _Translations$trakt$tr._(_root);
	@override late final _Translations$mdblistShelves$tr mdblistShelves = _Translations$mdblistShelves$tr._(_root);
	@override late final _Translations$seerr$tr seerr = _Translations$seerr$tr._(_root);
	@override late final _Translations$services$tr services = _Translations$services$tr._(_root);
	@override late final _Translations$offlineRecovery$tr offlineRecovery = _Translations$offlineRecovery$tr._(_root);
	@override late final _Translations$releaseUpdates$tr releaseUpdates = _Translations$releaseUpdates$tr._(_root);
	@override late final _Translations$profileIntegrations$tr profileIntegrations = _Translations$profileIntegrations$tr._(_root);
	@override late final _Translations$profileSetupGuide$tr profileSetupGuide = _Translations$profileSetupGuide$tr._(_root);
	@override late final _Translations$animeFavorites$tr animeFavorites = _Translations$animeFavorites$tr._(_root);
	@override late final _Translations$addServer$tr addServer = _Translations$addServer$tr._(_root);
	@override late final _Translations$episodeDetails$tr episodeDetails = _Translations$episodeDetails$tr._(_root);
	@override late final _Translations$tvEdgeMenu$tr tvEdgeMenu = _Translations$tvEdgeMenu$tr._(_root);
	@override late final _Translations$showDetailLayout$tr showDetailLayout = _Translations$showDetailLayout$tr._(_root);
	@override late final _Translations$iconStyles$tr iconStyles = _Translations$iconStyles$tr._(_root);
	@override late final _Translations$kidsUi$tr kidsUi = _Translations$kidsUi$tr._(_root);
}

// Path: tonight
class _Translations$tonight$tr extends Translations$tonight$en {
	_Translations$tonight$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bu akşam ne izleyelim?';
	@override String get shortcut => 'Kitaplıklarından henüz izlemediğin en fazla üç film.';
	@override String get length => 'Ayırabileceğin süre';
	@override String get anyLength => 'Süre fark etmez';
	@override String minutes({required Object value}) => '${value} dk.';
	@override String upTo({required Object value}) => 'En fazla ${value}';
	@override String get genres => 'Türler';
	@override String get anyGenre => 'Her tür';
	@override String get matchAnyGenre => 'Filmin seçilen türlerden birine uyması yeterli.';
	@override String get noGenres => 'Seçili kitaplıklarda tür listelenmiyor.';
	@override String get genreFailed => 'Türler yüklenemedi. Menüyü kapatıp tekrar dene.';
	@override String get animation => 'Animasyon';
	@override String get includeAnimation => 'Animasyon dahil';
	@override String get noAnimation => 'Animasyon hariç';
	@override String get animationOnly => 'Yalnızca animasyon';
	@override String get shortlist => 'Bu akşamın seçkisi';
	@override String get more => 'Üç tane daha göster';
	@override String get newSample => 'Daha fazla ara';
	@override String get noMore => 'Başka sonuç yok';
	@override String get noMatches => 'Uyan, izlenmemiş film yok. Türleri değiştir veya daha uzun süre seç.';
	@override String get noSampleMatches => 'Bu seçkide eşleşme yok. Filtreleri değiştir veya yeniden ara.';
	@override String get unavailable => 'Bu öneriler artık bu profil için kullanılamıyor.';
	@override String timeToSpare({required Object duration}) => '${duration} boş kalır';
	@override String get details => 'Ayrıntılar';
	@override String get swap => 'Bu filmi değiştir';
}

// Path: mobileLibrary
class _Translations$mobileLibrary$tr extends Translations$mobileLibrary$en {
	_Translations$mobileLibrary$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get pickerSubtitle => 'Keşfedilecek bir koleksiyon seçin';
	@override String get searchLibraries => 'Kütüphanelerde ara';
	@override String get noLibraries => 'Eşleşen kitaplık yok';
	@override String get ascending => 'Artan';
	@override String get descending => 'Azalan';
	@override String get sort => 'Sırala';
	@override String unwatchedCount({required Object count}) => '${count} izlenmeyen bölümler';
	@override String get latestEpisode => 'Son bölüm';
}

// Path: profileStartup
class _Translations$profileStartup$tr extends Translations$profileStartup$en {
	_Translations$profileStartup$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get autoLogin => 'Son kullanılan profili aç';
	@override String get autoLoginHint => 'PIN gerektirmediğinde son profili otomatik olarak aç.';
	@override String get allowKidsExit => 'Ebeveyn PIN\'i olmadan Çocuk profilinden çıkmaya izin ver';
	@override String get allowKidsExitHint => 'Çocuğun ebeveyn PIN\'i olmadan başka bir profile geçmesini sağlar. Profil PIN\'leri geçerliliğini korur.';
	@override String get chooseKidsConnection => 'Farklı bir hesap veya sunucu seçin';
	@override String get chooseKidsConnectionHint => 'Kaydettikten sonra ayrı bir hesap bağlayın veya başka bir profilden bir bağlantı seçin.';
}

// Path: subtitleUpload
class _Translations$subtitleUpload$tr extends Translations$subtitleUpload$en {
	_Translations$subtitleUpload$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get fromPhone => 'Telefondan SRT gönder (QR)';
	@override String get deviceHint => 'Emby için altyazılar yalnızca bu cihaza kaydedilir.';
	@override String get deviceSaved => 'Altyazı bu cihaza kaydedildi. Videoyu yeniden açın ve Altyazılar menüsünden seçin.';
	@override String get phoneFile => 'Bir SRT dosyası seçin (en fazla 5 MB).';
	@override String get phoneReceived => 'TV dosyayı aldı. Sonucu TV ekranından kontrol edin.';
	@override String get phoneFailed => 'Gönderilemedi. Dosyayı, Wi-Fi bağlantısını ve TV\'deki QR kodunu kontrol edin.';
	@override String get chooseFile => 'Altyazı dosyasını yükle';
	@override String language({required Object name}) => 'Language: ${name}';
	@override String get localFile => 'Choose file';
	@override String get qrInstructions => 'Scan with your phone’s camera. Keep both devices on the same local network and choose an .srt file up to 5 MB.';
	@override String get qrExpired => 'This QR code has expired. Get a new code to try again.';
	@override String get qrNetworkError => 'Couldn’t open a transfer on this network. Check your TV’s connection and try again.';
	@override String get newQrCode => 'Get a new code';
	@override String get applied => 'Subtitle uploaded and selected.';
	@override String get notApplied => 'Subtitle uploaded, but couldn’t activate it yet. Check Subtitles after the server refreshes.';
	@override String get hint => 'Bu cihazdan: SRT, ASS, SSA veya VTT, en fazla 5 MB.';
	@override String get success => 'Altyazı sunucuya yüklendi. Sunucu öğeyi yenilediğinde görünecektir.';
	@override String get failed => 'Altyazı yüklenemedi. Dosya ve sunucu izinlerini kontrol edin.';
}

// Path: personSpotlight
class _Translations$personSpotlight$tr extends Translations$personSpotlight$en {
	_Translations$personSpotlight$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get inYourLibraries => 'kütüphanelerinizde';
	@override String libraryTitles({required Object n}) => 'Kütüphanelerinizde · ${n} başlıkları';
	@override String get readBiography => 'Biyografiyi okuyun';
	@override String get newestFirst => 'Önce en yeni';
	@override String get oldestFirst => 'Önce en eski';
	@override String get titleAscending => 'Başlık A’dan Z’ye';
	@override String get sortTitles => 'Filmografiyi sırala';
	@override String unwatchedEpisodes({required Object n}) => '${n} izlenmeyen bölümler';
	@override String copies({required Object n}) => '${n} kitaplık kopyaları';
	@override String versions({required Object n}) => '${n} dosya sürümleri';
	@override String get retryTitles => 'Tüm başlıklar yüklenemedi. Yeniden dene';
}

// Path: detailExtras
class _Translations$detailExtras$tr extends Translations$detailExtras$en {
	_Translations$detailExtras$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get onlineVideos => 'Fragmanlar ve ekstralar';
	@override String get reviews => 'Yorumlar';
	@override String get readReview => 'İncelemenin tamamını okuyun';
	@override String directedBy({required Object name}) => 'Daha fazlası ${name} tarafından yönetildi';
	@override String get startingPlayback => 'Oynatma başlatılıyor…';
	@override String get switchingPlayer => 'Oynatıcı değiştiriliyor…';
	@override String get exitTrailer => 'Fragmandan çıkmak istediğinizden emin misiniz?';
	@override String get tryingAlternate => 'Başka bir video deneniyor…';
	@override String get previewUnavailable => 'Bu önizleme oynatılamadı. Bunun yerine orijinal uygulamasında açabilirsiniz.';
	@override String get openExternally => 'Orijinal videoyu aç';
}

// Path: favoriteAvailability
class _Translations$favoriteAvailability$tr extends Translations$favoriteAvailability$en {
	_Translations$favoriteAvailability$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String availableCount({required Object count}) => '${count} favori artık kullanılabilir';
	@override String get viewFavorites => 'Favorileri görüntüle';
	@override String get available => 'Bu favori artık seçili kütüphanelerinizde mevcut.';
	@override String newEpisodes({required Object count}) => 'Yeni kullanılabilir bölümler: ${count}';
}

// Path: mobileUi
class _Translations$mobileUi$tr extends Translations$mobileUi$en {
	_Translations$mobileUi$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get readMore => 'Devamını oku';
	@override String get readLess => 'Daha az göster';
	@override String get playbackTools => 'Oynatma seçenekleri';
	@override String get streamingQuality => 'Akış kalitesi';
	@override String get fileVersions => 'Dosya sürümleri';
	@override String get qualityAndVersions => 'Akış kalitesi ve dosya sürümleri';
	@override String get hidePlaybackTools => 'Oynatma araçlarını gizle';
	@override String remaining({required Object time}) => '${time} sol';
	@override String endsAt({required Object time}) => '${time}\'da biter';
	@override String get collection => 'Koleksiyonunuz';
	@override String get nowPlaying => 'ŞİMDİ OYNANIYOR';
	@override String get popularLibrary => 'Kitaplığınızda popüler';
	@override String get weeklyLibrary => 'Bu hafta kitaplığınızda trend olan';
}

// Path: family
class _Translations$family$tr extends Translations$family$en {
	_Translations$family$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Profiller ve Aile';
	@override String get yourPeople => 'İnsanlarınız';
	@override String get manageHint => 'Bu cihazdaki kişileri, çocukların güvenliğini ve izleme etkinliğini yönetin.';
	@override String get people => 'İnsanlar';
	@override String peopleCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n,
		one: '${n} kişi',
		other: '${n} kişi',
	);
	@override String kidsCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n,
		one: '${n} alt çocuğu',
		other: '${n} çocuklar',
	);
	@override String get you => 'sen';
	@override String get adult => 'Yetişkin';
	@override String get child => 'Çocuk';
	@override String get adultTeen => 'Yetişkin veya genç';
	@override String get adultHint => 'Kendi profilleri, isteğe bağlı Profil PIN ve kendi sunucu bağlantıları.';
	@override String get childHint => 'Yaş sınırları, güvenli kütüphaneler ve çocuklara uygun bir görünüm. Ebeveyn PIN\'i bu ayarları korur.';
	@override String upToAge({required Object age}) => 'Yaşa kadar ${age}';
	@override String get allAges => 'Her yaştan';
	@override String get switchProfile => 'Profili değiştir';
	@override String get switchHint => 'Kimin izlediğini seçin. Bir kişiyi yönetmek profilleri değiştirmez.';
	@override String get addPerson => 'Kişi ekle';
	@override String get addChild => 'Çocuk ekle';
	@override String get addHint => 'Bu cihazda bir yetişkin, genç veya çocuk profili oluşturun.';
	@override String get emptyPeople => 'Sizinle birlikte izleyen herkese yer açın.';
	@override String get emptyKids => 'Henüz çocuk profili yok. Yaş sınırlarını ve güvenli kütüphaneleri seçmek için bir çocuk ekleyin.';
	@override String get safety => 'Çocuklar ve güvenlik';
	@override String get safetyHint => 'Ebeveyn PIN\'i, çocuk profilleri ve yaş sınırları.';
	@override String get protection => 'Koruma';
	@override String get kidsProfiles => 'Çocuk profilleri';
	@override String get backupHistory => 'Yedekleme ve geçmiş';
	@override String get parentPinOn => 'Ebeveyn PIN\'i açık';
	@override String get profilePin => 'Profil PIN\'i';
	@override String get confirmParentPin => 'Ebeveyn PIN\'ini onayla';
	@override String get parentPinOff => 'Ebeveyn PIN\'i ayarlanmamış';
	@override String get missingPin => 'Bu ayarları korumak için ebeveyn PIN\'i ekleyin.';
	@override String get hideScope => 'Bu Luroka profilinde Çocukların İzlemeye Devam Et bölümündeki etkinliklerini gizleyin. Bu, paylaşılan sunucu izleme geçmişini değiştirmez.';
	@override String get localScope => 'Çocuk profilleri ve kısıtlamalar bu cihazda saklanır. Aynı sunucu hesabını kullanan profiller, o hesabın izleme ilerlemesini paylaşmaya devam eder.';
	@override String get clearHistoryConfirm => 'Çocukların izlediği içeriklerin İzlemeye Devam Et bölümünde tekrar görünmesine izin verilsin mi? Çocuk profilleri, kısıtlamalar, izleme süresi istatistikleri ve sunucu izleme geçmişi tutulacaktır.';
	@override String get editRestrictions => 'Çocuk kısıtlamalarını düzenleyin';
	@override String get activity => 'Etkinlik görüntüleniyor';
	@override String namedActivity({required Object name}) => '${name}\'nun görüntüleme etkinliği';
	@override String get thisProfile => 'Bu profil';
	@override String get activityScope => 'Etkin profil için bu cihazda Luroka tarafından kaydedilen oynatma süresi. Bunlar istatistiktir, görüntüleme sınırları veya sunucu geçmişinin tamamı değil.';
	@override String get activityUnavailable => 'Bu profil için görüntüleme etkinliği henüz kullanılamıyor.';
	@override String get finished => 'Bitti';
}

// Path: posterDetails
class _Translations$posterDetails$tr extends Translations$posterDetails$en {
	_Translations$posterDetails$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get showThemeMusic => 'Tema müziği çal';
	@override String get showThemeMusicDescription => 'Sunucuda mevcut olduğunda, bir filmin veya dizinin temasını ayrıntılar sayfası açıkken oynatın.';
	@override String get catalogEpisodeInfo => 'Katalog kartlarında bölüm sayısını ve çalışma süresini göster';
	@override String get catalogEpisodeInfoDescription => 'Keşfet posterlerinde bölüm sayılarını ve ortalama süreyi gösterin.';
	@override String get title => 'Poster ayrıntıları';
	@override String get description => 'Studio, Search, Keşfet ve Libraries\'deki posterlerin altında başlığı, yılı ve IMDb derecelendirmesini gösterin. Eksik IMDb derecelendirmeleri gizli kalır. Yalnızca sanat eseri içeren posterler için kapatın.';
}

// Path: libraryPolish
class _Translations$libraryPolish$tr extends Translations$libraryPolish$en {
	_Translations$libraryPolish$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get compactTvNavigation => 'Kompakt kütüphane navigasyonu';
	@override String get compactTvNavigationDescription => 'Kitaplık bölümlerini gösterin ve kayar menüde seçeneklere göz atın, posterler için daha fazla yer bırakın.';
	@override String get openLibraryMenu => 'Kütüphane menüsünü aç';
	@override String get posterDetails => 'Poster ayrıntıları';
	@override String get showPosterDetails => 'Poster ayrıntılarını göster · ad, yıl ve IMDb';
	@override String get hidePosterDetails => 'Poster ayrıntılarını gizle';
	@override String get overview => 'Genel Bakış';
	@override String get refreshing => 'Kitaplık yenileniyor…';
	@override String get serverCollections => 'Bu sunucudaki tüm koleksiyonlar';
	@override String get serverPlaylists => 'Bu sunucudaki tüm video oynatma listeleri';
	@override String get libraryCollections => 'Bu kütüphanedeki koleksiyonlar';
	@override String get searchCollections => 'Koleksiyonlarda ara';
	@override String get searchPlaylists => 'Çalma listelerinde ara';
	@override String get searchHint => 'İsme göre ara';
	@override String get titleAscending => 'Başlık A’dan Z’ye';
	@override String get titleDescending => 'Başlık Z-A';
	@override String get clearFilters => 'Filtreleri temizle';
	@override String get playlistEmptyTitle => 'Film geceleriniz, sıranıza göre';
	@override String get playlistEmptyHint => 'Bir başlığın Diğer menüsünü açın ve ilk çalma listenizi oluşturmak için Çalma listesine ekle\'yi seçin.';
	@override String get noMatches => 'Eşleşen ad yok';
	@override String get indexing => 'Kataloğun tamamı aranıyor…';
}

// Path: showSchedule
class _Translations$showSchedule$tr extends Translations$showSchedule$en {
	_Translations$showSchedule$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get today => 'Bugün';
	@override String get tomorrow => 'Yarın';
	@override String get latestUpcoming => 'En Yeni ve Gelecek';
	@override String get latestEpisode => 'Son bölüm';
	@override String get upcoming => 'Yaklaşan';
	@override String get inLibrary => 'Kitaplığınızda';
	@override String get notInLibrary => 'Kütüphanenizde yok';
	@override String get notYetAired => 'Henüz yayınlanmadı';
	@override String episode({required Object number}) => 'Bölüm ${number}';
	@override String get caughtUp => 'Hepiniz yakalandınız';
	@override String get finished => 'Bu seriyi bitirdiniz';
	@override String nextAirs({required Object date}) => 'Sonraki bölüm ${date} yayınlanıyor';
	@override String get watchBeginning => 'Baştan itibaren izle';
	@override String get replay => 'Tekrar oynat';
	@override String get playNext => 'Sıradakini oyna';
}

// Path: awardsCatalog
class _Translations$awardsCatalog$tr extends Translations$awardsCatalog$en {
	_Translations$awardsCatalog$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get awards => 'Ödüller';
	@override String get customize => 'Özelleştir';
	@override String get chooseShelves => 'Keşfet\'i özelleştirin';
	@override String get shelvesDescription => 'Keşfet\'te istediğiniz satırları seçin. Ödül satırları, kütüphanelerinizden kazananları gösterir. Bu profil için seçimleriniz kaydedildi.';
	@override String get restoreShelves => 'Varsayılanları geri yükle';
	@override String get charts => 'IMDb çizelgeleri';
	@override String get generalShelves => 'Popüler ve trend';
	@override String get saveShelvesFailed => 'Keşfet seçimleriniz kaydedilemedi. Lütfen tekrar deneyin.';
	@override String get comedyActress => 'Başrol Oyuncusu · Komedi';
	@override String get leadDramaActor => 'Başrol Oyuncusu · Dram';
	@override String get leadDramaActress => 'Başrol Oyuncu · Dram';
	@override String get comedySupportingActor => 'Yardımcı Erkek Oyuncu · Komedi';
	@override String get comedySupportingActress => 'Yardımcı Kadın Oyuncu · Komedi';
	@override String get leadingPerformance => 'Gümüş Ayı · En İyi Lider Performans';
	@override String get globesComedySeries => 'En İyi Televizyon Dizisi · Müzikal veya Komedi';
	@override String get limitedSupportingActor => 'Yardımcı Erkek Oyuncu · Mini Dizi veya Film';
	@override String get limitedSupportingActress => 'Yardımcı Kadın Oyuncu · Mini Dizi veya Film';
	@override String get berlinDocumentary => 'Berlinale Belgesel Ödülü';
	@override String get title => 'Ödüller ve festivaller';
	@override String get chooseCategory => 'Bir ödül kategorisi seçin';
	@override String get winners => 'Kazananlar';
	@override String get nominees => 'Adaylar';
	@override String get releaseDecade => 'On yıl yayın';
	@override String get allYears => 'Tüm yıllar';
	@override String get loading => 'Ödül başlıkları yükleniyor…';
	@override String get matching => 'Bu başlıkları kütüphanelerinizde bulmak…';
	@override String get unavailable => 'Ödül verileri şu anda kullanılamıyor. Tekrar deneyin.';
	@override String get empty => 'Görünür kütüphanelerinizde bu kategori için eşleşen başlık yok.';
	@override String get coverage => 'Üyelik Vikiveri\'den gelir ve eksik olabilir. Oyuncu ve yönetmen kategorileri ödül aldıkları filmleri veya dizileri gösterir. Yıllar törene değil, unvanın yayınlanmasına atıfta bulunur.';
	@override String get picture => 'En İyi Film';
	@override String get film => 'En İyi Film';
	@override String get international => 'En İyi Uluslararası Film';
	@override String get internationalFilm => 'En İyi Uluslararası Film';
	@override String get nonEnglishFilm => 'İngilizce Olmayan En İyi Film';
	@override String get animated => 'En İyi Animasyon Özelliği';
	@override String get animatedFilm => 'En İyi Animasyon Filmi';
	@override String get documentary => 'En İyi Belgesel Film';
	@override String get director => 'En İyi Yönetmen';
	@override String get actor => 'En İyi Erkek Oyuncu';
	@override String get actress => 'En İyi Kadın Oyuncu';
	@override String get supportingActor => 'En İyi Yardımcı Erkek Oyuncu';
	@override String get supportingActress => 'En İyi Yardımcı Kadın Oyuncu';
	@override String get originalScreenplay => 'En İyi Orijinal Senaryo';
	@override String get adaptedScreenplay => 'En İyi Uyarlama Senaryo';
	@override String get screenplay => 'En İyi Senaryo';
	@override String get cinematography => 'En İyi Sinematografi';
	@override String get editing => 'En İyi Kurgu';
	@override String get score => 'En İyi Orijinal Skor';
	@override String get song => 'En İyi Orijinal Şarkı';
	@override String get sound => 'En İyi Ses';
	@override String get effects => 'En İyi Görsel Efekt';
	@override String get productionDesign => 'En İyi Prodüksiyon Tasarımı';
	@override String get costume => 'En İyi Kostüm Tasarımı';
	@override String get makeup => 'En İyi Makyaj ve Saç Şekillendirme';
	@override String get dramaSeries => 'En İyi Dram Dizisi';
	@override String get comedySeries => 'En İyi Komedi Dizisi';
	@override String get limitedSeries => 'Olağanüstü Sınırlı Dizi';
	@override String get animatedProgram => 'Üstün Animasyon Programı';
	@override String get comedyActor => 'Başrol Oyuncu · Komedi';
	@override String get limitedActor => 'Başrol Oyuncusu · Mini Dizi veya Film';
	@override String get limitedActress => 'Başrol Oyuncusu · Mini Dizi veya Film';
	@override String get limitedDirecting => 'Yönetmenlik · Sınırlı Dizi veya Film';
	@override String get britishFilm => 'En İyi İngiliz Filmi';
	@override String get goldenBear => 'Altın Ayı';
	@override String get grandJury => 'Büyük Jüri Ödülü';
	@override String get jury => 'Jüri Ödülü';
	@override String get teddy => 'Oyuncak Ödülü';
	@override String get goldenLion => 'Altın Aslan';
	@override String get volpiActor => 'Volpi Kupası · En İyi Erkek Oyuncu';
	@override String get volpiActress => 'Volpi Kupası · En İyi Kadın Oyuncu';
	@override String get queerLion => 'eşcinsel aslan';
	@override String get dramaFilm => 'En İyi Film · Dram';
	@override String get comedyFilm => 'En İyi Film · Müzikal veya Komedi';
	@override String get dramaActor => 'En İyi Erkek Oyuncu · Dram';
	@override String get dramaActress => 'En İyi Kadın Oyuncu · Dram';
	@override String get usDramatic => 'ABD Dramatik Büyük Jüri Ödülü';
	@override String get documentaryJury => 'Belgesel Büyük Jüri Ödülü';
	@override String get worldCinema => 'Dünya Sineması Büyük Jüri Ödülü';
	@override String get dramaticAudience => 'ABD Dramatik Seyirci Ödülü';
	@override String get usDirecting => 'ABD Yönetmenlik Ödülü';
	@override String get peopleChoice => 'Halkın Seçimi Ödülü';
	@override String get canadianFilm => 'En İyi Kanada Filmi';
	@override String get firstFeature => 'En İyi İlk Film';
	@override String get cassavetes => 'John Cassavetes Ödülü';
	@override String get scienceFiction => 'En İyi Bilim Kurgu Filmi';
	@override String get fantasy => 'En İyi Fantastik Film';
	@override String get horror => 'En İyi Korku Filmi';
	@override String get action => 'En İyi Aksiyon veya Macera Filmi';
	@override String get thriller => 'En İyi Gerilim Filmi';
}

// Path: searchDiscovery
class _Translations$searchDiscovery$tr extends Translations$searchDiscovery$en {
	_Translations$searchDiscovery$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get suggestions => 'İzlenecek bir şey';
	@override String get collections => 'Ödüller ve koleksiyonlar';
	@override String get collectionsHint => 'Ödül kazananlar ve kütüphanelerinizden seçilmiş grafikler';
	@override String get all => 'Tüm keşifler';
	@override String get awards => 'Ödüller ve listeler';
}

// Path: lurokaPlayerDesign
class _Translations$lurokaPlayerDesign$tr extends Translations$lurokaPlayerDesign$en {
	_Translations$lurokaPlayerDesign$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get seeking => 'Önizleme ara';
	@override String get keepWatching => 'İzlemeye devam et';
	@override String get upNext => 'Sıradaki';
	@override String playingIn({required Object seconds}) => '${seconds} s\'de oynatılıyor';
}

// Path: lurokaWorkspace
class _Translations$lurokaWorkspace$tr extends Translations$lurokaWorkspace$en {
	_Translations$lurokaWorkspace$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get everyday => 'Her gün';
	@override String get homeDiscovery => 'Ev ve Keşif';
	@override String get librariesAccounts => 'Kitaplıklar ve Hesaplar';
	@override String get profilesFamily => 'Profiller ve Aile';
	@override String get thisDevice => 'Bu cihaz';
	@override String get thisProfile => 'Bu profil';
	@override String get searchSettings => 'Arama ayarları';
	@override String get savedAutomatically => 'Değişiklikler otomatik olarak kaydedilir. Günlük ve Gelişmiş yalnızca hangi kontrollerin gösterileceğini değiştirir.';
	@override String get audioSubtitles => 'Ses ve Altyazı';
	@override String get audioDescription => 'Ses çıkışı, ses düzeyi ve altyazı görünümü. Tercih edilen diller, bağlanıldığında Hesap tercihleri ​​kullanılarak sunucu hesabı başına ayarlanır.';
	@override String get pictureSound => 'Resim ve Ses';
	@override String get pictureDescription => 'Bu cihaz için kare hızı eşleştirme, çözünürlük, HDR ve Dolby Vision ayarı.';
	@override String get engineDescription => 'Oynatıcı motoru, kod çözme, özel yapılandırma ve gelişmiş oynatma kuralları.';
	@override String get networkStreaming => 'Ağ ve Akış';
	@override String get networkDescription => 'Akış kalitesi, doğrudan oynatma codec tercihleri ​​ve bant genişliği seçenekleri.';
	@override String get homeOptions => 'Ev seçenekleri';
	@override String get refreshHome => 'Ana Sayfayı Yenile ve Şimdi Popüler';
	@override String get customizeHome => 'Ana Sayfayı Özelleştir';
	@override String get spotlight => 'Ana Sayfa Gündemi';
	@override String get rotateSpotlight => 'Öne çıkan başlıkları otomatik olarak döndür';
	@override String get rotateDescription => 'Ana Sayfa boştayken döndürün. Etkileşim rotasyonu duraklatır; raflara göz atmak, bir sayfayı açmak veya uygulamadan çıkmak uygulamayı tamamen duraklatır.';
	@override String get rotationInterval => 'Öne çıkan başlıklar arasındaki süre';
}

// Path: mobileFixes
class _Translations$mobileFixes$tr extends Translations$mobileFixes$en {
	_Translations$mobileFixes$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get connectionRecoveryHint => 'Sunucu kullanılamıyor mu? Hesaplarınızı yönetin veya başka bir sunucuya bağlanın.';
}

// Path: downloadsRedesign
class _Translations$downloadsRedesign$tr extends Translations$downloadsRedesign$en {
	_Translations$downloadsRedesign$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get shelfSize => 'Raf başına öğeler';
	@override String get shelfSizeHint => 'İzlemeye Devam Et ve öneri raflarında 16, 32 veya 48 öğe gösterin. Sunucular daha az kullanılabilir başlık döndürebilir.';
	@override String get subtitle => 'Favorileriniz yolculuğa hazır.';
	@override String get transfers => 'Transferler';
	@override String get ready => 'Çevrimdışı hazır';
	@override String get active => 'İndiriliyor';
	@override String get waiting => 'Bekliyor';
	@override String get downloaded => 'İndirildi';
	@override String get speed => 'İndirme hızı';
	@override String get notificationProgress => '{progress} · {networkSpeed} · {timeRemaining} kaldı';
}

// Path: kidsShelf
class _Translations$kidsShelf$tr extends Translations$kidsShelf$en {
	_Translations$kidsShelf$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get quietScenery => 'Sakin gece manzarası';
	@override String get movieShelf => 'Film zamanı';
	@override String get showShelf => 'TV Dizileri';
	@override String get aurora => 'Aurora';
	@override String get marquee => 'Kayan yazı';
	@override String get electric => 'Elektrik';
	@override String get midnight => 'Gece yarısı';
	@override String get yourShelf => 'Film rafınız';
	@override String get all => 'Herşey';
	@override String get pickSomething => 'Ne izlemek istiyorsun?';
	@override String get atmosphere => 'Ana sayfa havası';
	@override String get atmosphereHint => 'Çocuk ana sayfasının renklerini seç. Ağaç ev aynı kalır.';
	@override String get sunshine => 'Güneş';
	@override String get berry => 'Böğürtlen';
	@override String get mint => 'Nane';
	@override String get sky => 'Gökyüzü';
	@override String get atmospherePreview => 'Ana sayfa önizlemesi';
}

// Path: kidsHome
class _Translations$kidsHome$tr extends Translations$kidsHome$en {
	_Translations$kidsHome$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get everything => 'senin için';
	@override String get keepWatching => 'İzlemeye devam et';
	@override String get emptyFilter => 'Burada henüz bir şey yok. Sizin için deneyin veya yetişkininizden sevdiğiniz bir şeyi eklemesini isteyin.';
}

// Path: tvSettingsV2
class _Translations$tvSettingsV2$tr extends Translations$tvSettingsV2$en {
	_Translations$tvSettingsV2$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get watchingAppearance => 'İzleme ve görünüm';
	@override String get accountsSystem => 'Hesaplar ve sistem';
	@override String get audioHint => 'Tercih edilen ses dili, ses çıkışı ve ses düzeyi';
	@override String get backupHint => 'Şifreli yedek oluşturun veya geri yükleyin';
	@override String get downloadsHint => 'Depolama ve indirme tercihleri';
	@override String get moreThemes => 'Daha fazla tema ve özel renkler';
	@override String get moreThemesHint => 'Mevcut tüm ön ayarları ve özel tema seçeneklerini açın.';
	@override String get previewLive => 'Canlı önizleme';
	@override String get previewIllustration => 'Önizleme örneği';
	@override String previewShelfCount({required Object count}) => 'Raf başına en fazla ${count} ürün';
	@override String get simple => 'Basit';
	@override String get homeNavigation => 'Ana Sayfa ve Navigasyon';
	@override String get libraryCards => 'Kütüphane ve Kartlar';
	@override String get accountsLibraries => 'Hesaplar ve Kitaplıklar';
	@override String get profilesFamily => 'Profiller ve Aile';
	@override String get aboutSupport => 'Hakkında ve Destek';
	@override String get playback => 'Oynatma';
	@override String get homeHint => 'Ana Sayfada ve navigasyonda ne görüneceğini seçin.';
	@override String get libraryHint => 'Poster boyutlarını, etiketleri ve izlenen göstergeleri ayarlayın.';
	@override String get advancedPlayback => 'Oyuncu motoru ve yayın akışı';
	@override String get advancedPlaybackHint => 'Oynatıcı, video çıkışı, akış ve gelişmiş oynatma seçenekleri.';
	@override String get advancedTools => 'Teşhis ve yedeklemeler';
	@override String get advancedToolsHint => 'Günlükler, sorun giderme, ayarların yedeklenmesi ve sıfırlanması.';
	@override String get themePreview => 'Tema önizlemesi';
	@override String get libraryPreview => 'Kitaplık önizlemesi';
	@override String get homePreview => 'Ana sayfa önizlemesi';
	@override String get homePreviewStyle => 'Ana sayfa önizleme stili';
	@override String get subtitlePreview => 'Altyazı önizlemesi';
	@override String get subtitleSample => 'Altyazılarınız bu şekilde görünecek.';
	@override String get previewPlaceholder => 'Çiziminiz burada görünür';
	@override String get posterSize => 'Poster boyutu';
	@override String get serverRecommendations => 'Sunucunuzdan ana sayfa önerileri';
	@override String get tvLayout => 'TV düzenini kullan';
	@override String get hardwareDecode => 'Donanım video kod çözmeyi kullanma';
	@override String get serverNames => 'Ana satırlarda sunucu adlarını göster';
	@override String get settingsSaved => 'Değişiklikler otomatik olarak kaydedilir.';
	@override String get morePlayback => 'Gelişmiş oynatma';
	@override String get screenDisplay => 'Resim ve Ses';
	@override String get engine => 'Oyuncu motoru';
	@override String get network => 'Akış ve ağ';
	@override String get performance => 'Performans';
	@override String get simpleAudio => 'Diller ve altyazı görünümü';
}

// Path: settingsRedesign
class _Translations$settingsRedesign$tr extends Translations$settingsRedesign$en {
	_Translations$settingsRedesign$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get themeEffects => 'Tema ve Efektler';
	@override String get libraryLayout => 'Kütüphane Düzeni';
	@override String get posterInformation => 'Poster bilgileri';
	@override String get libraryBehavior => 'Kütüphane davranışı';
	@override String get appearanceHint => 'Luroka\'nun görünümünü, düzenini ve davranışını özelleştirin.';
	@override String get livePreview => 'Canlı Önizleme';
	@override String get previewHint => 'Kitaplığınızın mevcut ayarlarla nasıl görüneceğini görün.';
	@override String get showLiveTv => 'Canlı TV\'yi Göster';
	@override String get showLiveTvHint => 'Bağlı bir sunucu desteklediğinde, navigasyonda Canlı TV\'yi gösterin. Bu sunucunuzu değiştirmez.';
	@override String get aboutTagline => 'Medyanız. Sizin alanınız.';
	@override String get aboutDescription => 'Luroka, Plex, Jellyfin ve Emby kitaplıklarınızı telefonlar, TV\'ler ve masaüstü bilgisayarlar için sinematik bir oynatıcıda bir araya getirir.';
	@override String get aboutFeatures => 'Kitaplıklarınıza göz atın, filmleri ve programları devam ettirin, profilleri kişiselleştirin, indirmelerin keyfini çıkarın ve birlikte izleyin. Canlı TV uyumlu bir sunucuyla kullanılabilir.';
	@override String get services => 'Dünyanızı bağlayın';
	@override String get updateSource => 'Kaynağı güncelle';
	@override String get updateSourceHint => 'Luroka sürüm feed\'inizin HTTPS adresi. Distribütörünüz bunu uygulamada önceden yapılandırabilir.';
	@override String get updateNotConfigured => 'Bu yapı için otomatik güncellemeler yapılandırılmadı.';
	@override String get downloadInstall => 'İndir ve yükle';
	@override String get installUpdate => 'Güncellemeyi yükle';
	@override String get downloading => 'Güncelleme indiriliyor…';
	@override String get downloadFailed => 'Güncelleme indirilemedi veya doğrulanamadı. Lütfen tekrar deneyin.';
	@override String get installPermission => 'Luroka\'nun Android ayarlarında güncellemeleri yüklemesine izin verin, ardından geri dönün ve Güncellemeyi yükle\'yi seçin.';
	@override String get updateReady => 'İndirme doğrulandı. Kuruluma hazır.';
	@override String get releaseNotes => 'Sürüm notları';
	@override String get invalidFeed => 'Geçerli bir HTTPS güncelleme akışı adresi girin.';
}

// Path: onboarding
class _Translations$onboarding$tr extends Translations$onboarding$en {
	_Translations$onboarding$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get privateQr => 'Özel Luroka QR kodu';
	@override String get serverType => 'Sunucu türü';
	@override String get signInAndSend => 'Oturum aç ve gönder';
	@override String get connectionSent => 'Bağlantı gönderildi. Kurulumu TV’nizde tamamlayın.';
	@override String get usePhoneServer => 'Bu telefondaki bir sunucuyu kullan';
	@override String get tvSession => 'TV için ayrı bir oturum oluşturmak üzere parolanızı girin.';
	@override String get chooseLibraries => 'Kitaplıkları seç';
	@override String get deferAll => 'Daha sonra seçerseniz gizlenmemiş tüm erişilebilir kitaplıklar görünür.';
	@override String get deferSelection => 'Daha sonra seçerseniz yeni kitaplıklar kayıtlı seçiminize otomatik olarak eklenmez.';
	@override String get scanHint => 'Telefonunuzdaki Luroka ile QR kodunu tarayın.';
	@override String nearbyHint({required Object product}) => 'Ağınızda ${product} sunucularını arayın.';
	@override String get manualHint => 'URL veya IP adresi girin.';
	@override String get displaySound => 'Görüntü ve ses';
	@override String get sideMenu => 'Yan menüyü göster';
	@override String progress({required Object step, required Object total}) => 'Adım ${step} / ${total}';
	@override String get restoreBackup => 'Yedeği geri yükle';
	@override String get method => 'Nasıl bağlanmak istersiniz?';
	@override String get nearby => 'Yerel sunucu bul';
	@override String get noNearby => 'Yakında sunucu bulunamadı.';
	@override String get removeServer => 'Sunucuyu kaldır';
	@override String get removeTitle => 'Sunucu kaldırılsın mı?';
	@override String removeMessage({required Object server, required Object profile}) => '${server} sunucusu ${profile} profilinden kaldırılsın mı? Bu profilin sunucudan indirdiği dosyalar da silinebilir. Diğer profiller erişimlerini korur.';
	@override String get newServer => 'Yeni bağlandı';
	@override String get connectStep => '01 · Bağlan';
	@override String get connectTitle => 'Luroka\'ya hoş geldiniz';
	@override String get connectHint => 'Başlamak için bir medya sunucusu seçin.';
	@override String get serverAddressHint => 'Sunucu adresinizi girin veya ağınızda bulunan bir sunucuyu seçin.';
	@override String get serverSignInHint => 'Kütüphanelerinize bağlanmak için sunucu kullanıcı adınızı ve şifrenizi kullanın.';
	@override String get serverAddressTitle => 'Sunucu adresi';
	@override String get serverAccountTitle => 'Sunucu hesabınız';
	@override String get plexHomeTitle => 'Plex Ev kullanıcınızı seçin';
	@override String get plexHomeHint => 'Kitaplıklarını kullanmak istediğiniz Plex kullanıcısını seçin. Daha sonra Luroka profilinizi oluşturacaksınız.';
	@override String get chooseService => 'Hizmetinizi seçin';
	@override String get profileStep => '02 · Profiliniz';
	@override String get profileTitle => 'Profilinizi oluşturun';
	@override String get profileHint => 'Luroka profiliniz için bir ad ve avatar seçin. Bağlı hesabınız aynı kalır.';
	@override String get readyStep => '03 · İzlemeye hazır';
	@override String get readyTitle => 'Biraz daha sen.';
	@override String get readyHint => 'Hizmetlerinizi bir araya getirin veya başka birine yer açın. Bunu daha sonra istediğiniz zaman yapabilirsiniz.';
	@override String get addService => 'Başka bir hizmete bağlanın';
	@override String get editProfile => 'Adınızı ve avatarınızı düzenleyin';
	@override String get connected => 'Bağlı ve hazır';
	@override String get backToProfile => 'Profilinize geri dönün';
	@override String get showOtherPlexHome => 'Diğer Plex Ana Sayfa üyelerini göster';
	@override String get showOtherPlexHomeHint => 'Varsayılan olarak kapalıdır. Kullandığınız Luroka profilleriniz ve Plex Ev üyeleriniz görünür kalır. Başka birini seçmek için açın.';
}

// Path: household
class _Translations$household$tr extends Translations$household$en {
	_Translations$household$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Luroka haneniz';
	@override String get welcome => 'Luroka\'yu kendinize ait yapın';
	@override String get welcomeHint => 'İlk hesabınız bağlandı. İzlemeye başlamadan önce profilinizi kişiselleştirin veya başka birini ekleyin.';
	@override String get profiles => 'Profiller ve ev';
	@override String get manageHint => 'Kişi ekleyin, resimleri değiştirin ve her profilin bağlantılarını yönetin.';
	@override String get addProfile => 'Luroka profili ekle';
	@override String get addHint => 'Her kişi kendi Plex, Emby veya Jellyfin giriş bilgilerini bağlayabilir. Onlar için yalnızca profillerine eklenen bağlantılar görünür.';
	@override String get sharedHint => 'Başka bir profilin bağlantısının yeniden kullanılması, o sunucu kullanıcısının izleme durumunu ve oynatma ilerlemesini paylaşır. Bağımsız görüntüleme geçmişi için ayrı bir giriş seçin.';
	@override String get personalise => 'Profili kişiselleştir';
	@override String get changePicture => 'Profil resmini değiştir';
	@override String get pictureHint => 'Bir Luroka avatarı veya fotoğrafı seçin. Bu, yalnızca bu cihazdaki resmi değiştirir; sunucu hesabınıza dokunulmaz.';
	@override String get serverPicture => 'Sunucu resmini / baş harflerini kullan';
	@override String get choosePhoto => 'Bir fotoğraf seçin';
	@override String get photoHint => 'JPEG, PNG veya desteklenen başka bir resim, 10 MB\'a kadar. Fotoğraflar yeniden boyutlandırılır ve bu cihazda depolanır.';
	@override String get pictureSaved => 'Profil resmi güncellendi';
	@override String get pictureFailed => 'Profil resmi güncellenemedi. 10 MB\'a kadar desteklenen bir görüntüyü deneyin.';
	@override String get saveFailed => 'Profil ayarları kaydedilemedi. Lütfen tekrar deneyin.';
	@override String get startWatching => 'İzlemeye başla';
	@override String get manageProfiles => 'Profilleri yönetin veya değiştirin';
	@override String get addLater => 'Daha sonra Ayarlar → Profiller ve ev bölümünden daha fazla kişi ekleyebilirsiniz.';
	@override String get connectionRequired => 'Bu profilin kurulumunu tamamlamak için bir sunucu bağlantısı ekleyin.';
	@override String get mountain => 'Dağ';
	@override String get orbit => 'Kaşif';
	@override String get waves => 'Okyanus';
	@override String get blossom => 'Çiçeği';
	@override String get lightning => 'Yıldırım';
	@override String get moon => 'Ay';
	@override String get avatarGallery => 'Bir avatar seçin';
	@override String get avatarIllustrationHint => 'Orijinal resimli portreler, çocuklar ve hayvan dostları';
	@override String get avatarPortraitSunrise => 'Gündoğumu portresi';
	@override String get avatarPortraitMeadow => 'Çayır portresi';
	@override String get avatarPortraitBerry => 'Berry portresi';
	@override String get avatarPortraitGolden => 'Altın portre';
	@override String get avatarPortraitIndigo => 'Çivit rengi portre';
	@override String get avatarPortraitOcean => 'Okyanus portresi';
	@override String get avatarKidArtist => 'Küçük sanatçı';
	@override String get avatarKidSkater => 'Küçük patenci';
	@override String get avatarCat => 'Meraklı kedi';
	@override String get avatarDog => 'Mutlu köpek';
	@override String get avatarPanda => 'Panda';
	@override String get avatarOwl => 'Baykuş';
	@override String get avatarFox => 'Tilki';
	@override String get avatarDinosaur => 'Dinozor';
	@override String get avatarRobot => 'robot';
}

// Path: detailComposition
class _Translations$detailComposition$tr extends Translations$detailComposition$en {
	_Translations$detailComposition$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get startOver => 'Yeniden başla';
	@override String get seriesCast => 'Dizi oyuncuları';
	@override String get streamingQuality => 'Yayın kalitesi…';
	@override String get trailer => 'Fragman';
	@override String get manageMedia => 'Medyayı yönet…';
	@override String get playbackOptions => 'Oynatma seçenekleri…';
	@override String get moreActions => 'Daha fazla işlem';
	@override String get watched => 'izlendi';
	@override String get unwatched => 'izlenmedi';
	@override String endsAt({required Object time}) => '${time}\'da biter';
	@override String get automatic => 'Otomatik';
	@override String get usePreferences => 'Oynatma tercihlerinizi kullanın';
	@override String get mediaInformation => 'Medya Bilgileri';
	@override String get fullFileInformation => 'Tam dosya bilgisi';
	@override String get castAndCrew => 'Oyuncular ve Ekip';
}

// Path: kids
class _Translations$kids$tr extends Translations$kids$en {
	_Translations$kids$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get serverAccount => 'Sunucu ve hesap';
	@override String get serverAccountHint => 'Bu profilin film ve dizileri nereden izleyeceğini seçin.';
	@override String get useCurrentAccount => 'Mevcut hesabımı kullan';
	@override String get currentAccountHint => 'İzleme ilerlemesi profilinizle paylaşılabilir.';
	@override String get differentAccountHint => 'Sonraki adımda oturum açın veya kayıtlı bir bağlantı seçin.';
	@override String get continueToConnection => 'Bağlantıya devam et';
	@override String get createProfile => 'Profil oluştur';
	@override String get manageConnections => 'Bağlantıları yönet';
	@override String get approvedOnly => 'Yalnızca onaylı içerikler';
	@override String get approvedOnlyHint => 'Bir film veya dizi açıp Daha fazla → Çocuklar için onayla seçeneğine dokunun. Yaş ve kitaplık kuralları geçerliliğini korur. Listelere eklenen içerikler otomatik onaylanmaz.';
	@override String get approvedTitles => 'Onaylı içerikler';
	@override String get approveForKids => 'Çocuklar için onayla';
	@override String get watchAgain => 'Tekrar izle';
	@override String get myFavorites => 'Favorilerim';
	@override String get newEpisodesOfMyShows => 'Dizilerimin yeni bölümleri';
	@override String get parentList => 'Ebeveynin seçtiği MDBList';
	@override String get parentListHint => 'Çocuk ana ekranı için bir liste seçin. Yalnızca bu profilin izin verdiği içerikler gösterilir.';
	@override String get allLibrariesHint => 'Yeni film ve dizi kitaplıkları da dahil edilir. Belirli kitaplıkları seçmek için bunu kapatın.';
	@override String get appearanceSection => 'Görünüm';
	@override String get disableParentPin => 'Ebeveyn PIN\'ini kapat';
	@override String get disableParentPinConfirm => 'Tüm çocuk profilleri için ebeveyn PIN\'i kapatılsın mı? Çocuklar korunmayan profillere geçebilir ve ekran süresi sınırlarını aşabilir. Profil PIN\'leri geçerli olmaya devam eder.';
	@override String get discardAction => 'Değişiklikleri at';
	@override String get discardMessage => 'Değişiklikleriniz kaydedilmedi.';
	@override String get discardTitle => 'Değişiklikler atılsın mı?';
	@override String get editorTitle => 'Çocuk profili ayarları';
	@override String libraryCount({required Object count}) => 'Seçilen kitaplıklar: ${count}';
	@override String get moreSection => 'Daha fazla';
	@override String get pinChoice => 'Ebeveyn PIN\'i kullan';
	@override String get pinChoiceHint => 'Önerilir. Ebeveyn PIN\'i olmadan çocuklar korunmayan profillere geçebilir ve çocuk ayarlarını değiştirebilir. Profil değiştirerek ekran süresi sınırlarını aşabilirler.';
	@override String get pinDifference => 'Ebeveyn PIN\'i çocuk ayarlarını korur. Profil PIN\'i tek bir profili korur. Çocuk profilinden çıkarken ebeveyn PIN\'i gerekip gerekmediği ayrıca ayarlanır.';
	@override String get pinDisabledWarning => 'Ebeveyn PIN\'i olmadan çocuklar çocuk profilinden çıkıp korunmayan profillere erişebilir. Profil değiştirerek ekran süresi sınırlarını aşabilirler. Profil PIN\'leri geçerli olmaya devam eder.';
	@override String get profileSection => 'Profil';
	@override String get timeLimitNoPinHint => 'Ekran süresini yönetmek için profil değiştirin. Ebeveyn PIN\'i olmadan herkes korunmayan bir profile geçebilir.';
	@override String get watchSection => 'İzleyebilecekleri içerikler';
	@override String get timeLimits => 'Ekran süresi sınırları';
	@override String get dailyWatchLimit => 'Günlük izlenme süresi';
	@override String get dailyWatchLimitHint => 'Bu cihazda her gün video oynatmayı sınırlandırır.';
	@override String get noTimeLimit => 'Sınır yok';
	@override String minutesLimit({required Object minutes}) => '${minutes} dakika';
	@override String get bedtime => 'Yatma zamanı';
	@override String get bedtimeHint => 'Bu profili bu saatlerde kullanmak için bir ebeveyn PIN gereklidir.';
	@override String get bedtimeStart => 'Uyku vakti başlıyor';
	@override String get bedtimeEnd => 'Yatma zamanı sona eriyor';
	@override String get timeLimitReached => 'Bugünlük izleme süresi bitti';
	@override String get bedtimeReached => 'Yatma vakti geldi';
	@override String get timeLimitParentHint => 'Bu oturuma devam etmek için bir ebeveynden PIN kodunu girmesini isteyin.';
	@override String get parentUnlock => 'Ebeveyn kilidini aç';
	@override String get backupProfile => 'Çocuk profilini yedekle';
	@override String get backupExplain => 'Bu profilin kayıtlı adını, karakterini, kısıtlamalarını, görünümünü ve yerel görüntüleme hariç tutmalarını yedekleyin. Ebeveyn PIN\'leri, sunucu oturum açma işlemleri, indirmeler ve sunucu oynatma ilerlemesi dahil değildir.';
	@override String get saveBackupFile => 'Yedekleme dosyasını kaydet';
	@override String get copyBackup => 'Yedek metni kopyala';
	@override String backupSaved({required Object path}) => 'Çocuk profili yedeği ${path}\'ya kaydedildi';
	@override String get backupCopied => 'Çocuk profili yedeği kopyalandı';
	@override String get backupFailed => 'Çocuk profili yedeği kaydedilemedi. Lütfen tekrar deneyin.';
	@override String get restoreProfile => 'Çocuk profilini geri yükle';
	@override String get chooseBackupFile => 'Yedekleme dosyasını seçin';
	@override String get pasteBackup => 'Yedek metni yapıştır';
	@override String get backupText => 'Çocuk profili yedekleme JSON';
	@override String get pasteFromClipboard => 'Panodan yapıştır';
	@override String get restoreReview => 'Geri yüklenen bu ayarları gözden geçirin ve ardından mevcut sunucu bağlantılarınızı kullanarak yeni bir çocuk profili oluşturmak için Kaydet\'e tıklayın. Mevcut profillerin üzerine yazılmaz. Kitaplık seçimleri ve görüntüleme hariç tutmaları yalnızca aynı sunucu/kitaplık kimlikleriyle eşleşir.';
	@override String get restoreInvalid => 'Bu, geçerli bir desteklenen çocuk profili yedeği değil. Bir Luroka çocuk profili JSON yedeği seçin.';
	@override String get deleteProfile => 'Çocuk profilini sil';
	@override String deleteExplain({required Object name}) => '${name}, Luroka\'dan silinsin mi? Yerel ayarları, indirmeleri ve görüntüleme hariç tutmaları kaldırılacak. Sunucu hesabınız ve sunucu tarafı geçmişiniz kalacaktır. Profili daha sonra geri yüklemek istiyorsanız önce bir yedek oluşturun.';
	@override String get profileDeleted => 'Çocuk profili silindi';
	@override String get allowedLibraries => 'İzin verilen kitaplıklar';
	@override String get unavailableLibrary => 'Daha önce seçilen kitaplık (şu anda kullanılamıyor)';
	@override String get allLibraries => 'Bağlı tüm film ve TV kitaplıklarına izin ver';
	@override String get librariesExplain => 'Belirli kitaplıkları seçmek için bunu kapatın. Seçilen kitaplıklarda yaş ve animasyon kuralları hâlâ geçerlidir. Bir seçim kullanıldığında yeni kitaplıklar otomatik olarak eklenmez.';
	@override String get librariesUnavailable => 'Hiçbir film veya TV kitaplığı yüklü değil. Sunucuya bağlanın ve Kitaplıklar\'ı açın, ardından seçim yapmak için buraya dönün.';
	@override String get noLibrariesSelected => 'Hiçbir kütüphane seçilmedi: Bu çocuk hiçbir başlığı görmeyecek.';
	@override String get animationOnly => 'Yalnızca animasyon';
	@override String get animationExplain => 'Sunucunuzda yalnızca Animasyon türüyle etiketlenmiş başlıkları gösterin. Bu yaş sınırının yerine geçmez: Animasyon yetişkinlere de yönelik olabilir. Eksik tür meta verileri gizlendi.';
	@override String get allowUnrated => 'Yaş sınırı olmayan başlıklara izin ver';
	@override String get unratedExplain => 'Varsayılan olarak kapalıdır. Etkinleştirildiğinde, kitaplık ve animasyon kuralları izin veriyorsa eksik veya derecelendirilmemiş sınıflandırmalar görünebilir. Uygunlukları yaşa göre kontrol edilemez. Yaş sınırının üzerindeki bilinen derecelendirmeler ve tanınmayan sınıflandırmalar gizli kalır.';
	@override String get whoIsWatching => 'Kim izliyor?';
	@override String get chooseAdventure => 'Büyük maceralarla dolu küçük bir dünya.';
	@override String get chooseProfile => 'Alanınızı seçin. Bunu bir film gecesi yapın.';
	@override String welcome({required Object name}) => 'Merhaba ${name}!';
	@override String welcomeOlder({required Object name}) => 'Bir sonraki harika hikayeniz ${name}.';
	@override String get homeSubtitle => 'Büyük maceralar. Küçük keşifler. Hepsi senin için.';
	@override String get homeSubtitleOlder => 'Yeni bir favori bulun. Kaldığınız yerden devam edin.';
	@override String get featured => 'Bugünün büyük macerası';
	@override String get featuredOlder => 'Spot ışığında';
	@override String get moreInfo => 'Daha fazla bilgi';
	@override String get movies => 'Filmler';
	@override String get shows => 'TV Dizileri';
	@override String get profiles => 'Profiller';
	@override String get adultBadge => 'Yetişkinler';
	@override String get avatar => 'Karakterinizi seçin';
	@override String get avatarExplorer => 'Uzay kaşifi';
	@override String get avatarFox => 'Tilki';
	@override String get avatarDinosaur => 'Dinozor';
	@override String get avatarRobot => 'robot';
	@override String get avatarChildArtist => 'Küçük sanatçı';
	@override String get avatarChildSkater => 'Küçük patenci';
	@override String get avatarSunrisePerson => 'Gündoğumu portresi';
	@override String get avatarOceanPerson => 'Okyanus portresi';
	@override String get avatarCat => 'Meraklı kedi';
	@override String get avatarDog => 'Mutlu köpek';
	@override String get avatarPanda => 'Panda';
	@override String get avatarOwl => 'Baykuş';
	@override String get avatarBear => 'Ayı';
	@override String get continueAdventure => 'Maceraya devam edin';
	@override String get freshStories => 'Keşfedilecek yeni hikayeler';
	@override String get yourMovies => 'Film zamanının favorileri';
	@override String get yourShows => 'Bir bölüm daha';
	@override String get emptyHint => 'Sunucunuzda izin verilen yaş sınıflandırmasına sahip oyunlar bulunduğunda burada yeni maceralar görünecektir.';
	@override String get title => 'Çocuklar için Luroka';
	@override String get addProfile => 'Çocuk profili ekle';
	@override String get parentalControls => 'Ebeveyn denetimleri';
	@override String get parentPin => 'Ebeveyn PIN\'i';
	@override String get setParentPin => 'Ebeveyn PIN\'i belirle';
	@override String get changeParentPin => 'Ebeveyn PIN\'ini değiştir';
	@override String get pinExplain => 'Bu PIN, bu cihazdaki yetişkin profillerini ve ebeveyn denetimlerini korur.';
	@override String get name => 'Çocuğun adı';
	@override String get ageGroup => 'İzin verilen yaş sınıflandırması';
	@override String get allAges => 'Her yaştan · G, TV-Y, TV-G, U';
	@override String get age7 => 'En fazla 7 · ayrıca PG, TV-PG, TV-Y7';
	@override String get age12 => '12\'ye kadar · ayrıca 12 ve 12A';
	@override String get age16 => '16\'ya kadar · ayrıca PG-13, TV-14, 15 ve 16';
	@override String get ratingExplain => 'Yaş sınırının üzerindeki unvanlar ve tanınmayan sınıflandırmalar gizlenir. Derecelendirmesi olmayan başlıklar, aşağıda izin vermediğiniz sürece gizlenir. Derecelendirilmemiş bölümler, onaylanmış bir dizi sınıflandırmasını devralabilir. Derecelendirmeler sunucunuzun meta verilerine bağlıdır.';
	@override String get theme => 'Çocuk görünümü';
	@override String get themeExplain => 'Bu profil aktifken renkli bir tema kullanın.';
	@override String get sharedLogin => 'Mevcut sunucu oturum açma bilgilerinizi kullanır. Plex/Emby ilerleme durumu ve izlenme durumu paylaşılmaya devam eder. Kısıtlamalar ve çocuk profilleri bu cihazda depolanıyor.';
	@override String get hideWatched => 'İzlemeye Devam Et seçeneğimde çocukların izlemesini gizle';
	@override String get hideExplain => 'Bu cihazda çocuk profillerinin oynadığı filmleri ve dizilerin tamamını gizleyin. Bu, onları kitaplığınızdan kaldırmaz veya sunucu geçmişini değiştirmez.';
	@override String get clearHistory => 'Çocukların görüntüleme hariç tutmalarını sıfırlayın';
	@override String get historyReset => 'Çocukların izleme hariç tutmaları sıfırlandı';
	@override String get blocked => 'Bu başlık bu çocuk profilinde mevcut değil.';
	@override String get switchProfile => 'Profili değiştir';
	@override String get manageFromAdult => 'Ayarları yönetmek için yetişkin profiline geçin.';
	@override String get noConnections => 'Çocuk profili eklemeden önce yetişkin profilinize bir sunucu bağlayın.';
	@override String get created => 'Çocuk profili oluşturuldu';
	@override String get updated => 'Çocuk profili güncellendi';
	@override String get saveFailed => 'Ebeveyn denetimleri kaydedilemedi. Lütfen tekrar deneyin.';
	@override String get kidsBadge => 'Çocuklar';
}

// Path: lurokaDiscovery
class _Translations$lurokaDiscovery$tr extends Translations$lurokaDiscovery$en {
	_Translations$lurokaDiscovery$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get setupIntro => 'Keşfet, hesap olmadan çalışır. Haftalık trendler için TMDb’yi bağlayın.';
	@override String get enterKeyManually => 'Anahtarı elle gir';
	@override String get keyHelp => 'themoviedb.org/settings/api adresinden bir API anahtarı veya okuma erişim belirteci kullanın. Bu cihazda saklanır.';
	@override String get title => 'Keşfet';
	@override String get chooseLibraryHint => 'Keşfedilecek bir kütüphane seçin';
	@override String get chooseCopyHint => 'Birden fazla kütüphanede mevcuttur. Tercih ettiğiniz kopyayı seçin.';
	@override String get weeklyMovies => 'Bu haftanın trend filmleri · TMDb';
	@override String get weeklyShows => 'Bu haftanın trend şovları · TMDb';
	@override String get weeklyLibrary => 'Bu haftanın trendleri · Kitaplığınızda';
	@override String get popularLibrary => 'Şu anda popüler · Kitaplığınızda · Sinemata';
	@override String get publicFeedError => 'Sinemata keşfi kullanılamıyor. Lütfen tekrar deneyin.';
	@override String get oscars => 'Oscar · En İyi Film kazananları';
	@override String get imdb100 => 'IMDb En iyi 100 film · Eylül 2026 anlık görüntüsü';
	@override String get imdbTv100 => 'IMDb En iyi 100 program · Eylül 2026 anlık görüntüsü';
	@override String get emmyComedy => 'Emmy Ödülleri · Komedi Dizisi kazananları · 1971–2026';
	@override String get emmys => 'Emmy Ödülleri · Drama Dizisi kazananları · 1966–2026';
	@override String get bafta => 'BAFTA · En İyi Film kazananları';
	@override String get cannes => 'Cannes · Altın Palmiye kazananları';
	@override String get awardsNote => 'Ödül koleksiyonları arasında Oscar En İyi Film geçmişi, Emmy drama/komedi kazananları ve genişletilmiş BAFTA/Cannes seçimleri yer alıyor. Tekrarlanan kazanan başlıklar bir kez görünür. Üyelik, ödül kategorisi geçmişlerini ve Vikiveri gerçeklerini kullanır. IMDb En iyi 100 film/program listesi, mmdju/imdb-top250-api\'dan Eylül 2026 grafik anlık görüntülerini korur. Yalnızca görünür çevrimiçi kitaplıklarınızdaki eşleşmeler görünür; Koleksiyonun boyutu kütüphanenin kullanılabilirliğine bağlıdır.';
	@override String get attribution => 'Genel popülerlik listeleri, meta veriler ve IMDb derecelendirmeleri Cinemeta tarafından sağlanır; Popüler listeleri haftalık görüntüleme çizelgeleri değildir. Bu ürün TMDB API\'yu kullanır ancak TMDB tarafından onaylanmaz veya onaylanmaz. İsteğe bağlı TMDb haftalık trendler, görüntüleme rakamlarını değil, TMDb ilgiyi yansıtır. Puanlar kaynak etiketlerini korur.';
	@override String get tmdbSettings => 'Keşif kaynakları';
	@override String get setupDescription => 'Cinemeta keşfi, bir hesap olmadan anında çalışır: popüler filmler ve şovlar, IMDb derecelendirmeleri ve ödül kazananlar. İsteğe bağlı olarak TMDb\'yu haftalık trendler için bir API anahtarı veya themoviedb.org/settings/api adresinden API Okuma Erişimi Simgesini kullanarak bağlayın. Kimlik bilgileriniz bu cihazda saklanıyor.';
	@override String get apiKey => 'TMDb API anahtarı / Okuma Erişim Jetonu';
	@override String get connect => 'TMDb\'yu bağlayın';
	@override String get connecting => 'Bağlanıyor…';
	@override String get connected => 'TMDb bağlı · Haftalık trendler ve ödüller etkinleştirildi';
	@override String get builtInKeyNote => 'Luroka\'nun yerleşik paylaşılan TMDb anahtarı üzerinde çalışıyor. Özel hız limitleri ve tam kontrol için aşağıya kendi ücretsiz anahtarınızı ekleyin.';
	@override String get disconnect => 'TMDb\'nun bağlantısını kesin';
	@override String get invalidKey => 'TMDb doğrulanamadı. Kimlik bilgilerinizi ve internet bağlantınızı kontrol edin.';
	@override String get feedError => 'TMDb bulma kullanılamıyor. Lütfen tekrar deneyin.';
	@override String get allTitles => 'Tüm başlıklar';
	@override String get available => 'Kitaplığınızda';
	@override String get checking => 'Kitaplıklarınız kontrol ediliyor…';
	@override String get availabilityUnknown => 'Bazı kütüphaneler kontrol edilemedi. Tazelemeyi deneyin.';
	@override String get noAvailable => 'Kontrol edilen kütüphanelerde eşleşen başlık bulunamadı.';
	@override String get sourceInfo => 'Haftalık trendler ve seçilmiş ödül sahipleri · TMDb';
	@override String get configure => 'Keşif ayarları';
	@override String get filterOwned => 'Kitaplıklarımda';
	@override String get statusRetry => 'Seerr kontrol edilemedi · Tekrar dene';
}

// Path: app
class _Translations$app$tr extends Translations$app$en {
	_Translations$app$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Luroka';
}

// Path: appIcon
class _Translations$appIcon$tr extends Translations$appIcon$en {
	_Translations$appIcon$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Uygulama simgesi';
	@override String get defaultIcon => 'Varsayılan';
	@override String get current => 'Geçerli simge';
	@override String get locked => 'Destekçi ayrıcalığı';
	@override String get lockedHint => 'Alternatif simgeler bir Destekçi avantajıdır.';
	@override String get changeFailed => 'Uygulama simgesi değiştirilemedi';
	@override String get launcherHint => 'Luroka\'dan çıktığınızda ana ekranınızda yeni simge görünür.';
	@override String get tvLauncherHint => 'Luroka\'dan ayrıldığınızda yeni başlık görünür. Android TV, TV yeniden başlatılana kadar eskisini göstermeye devam edebilir.';
	@override late final _Translations$appIcon$names$tr names = _Translations$appIcon$names$tr._(_root);
}

// Path: auth
class _Translations$auth$tr extends Translations$auth$en {
	_Translations$auth$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get plexQrSignIn => 'QR koduyla Plex\'te oturum aç';
	@override String get setUpWithPhone => 'Telefonla kur';
	@override String get loadingRestoredData => 'Geri yüklenen profilleriniz ve bağlantılarınız yükleniyor…';
	@override String get loadingRestoredDataFailed => 'Geri yüklenen veriler yüklenemedi. Tekrar deneyin veya Luroka\'yı yeniden açın.';
	@override String get connectTv => 'TV bağla';
	@override String get restoreEncryptedBackup => 'Şifreli yedeği geri yükle';
	@override String get restoreCloudBackup => 'Bulut yedeğini geri yükle';
	@override String get saveEncryptedBackup => 'Şifreli yedeği kaydet';
	@override String get backupSaved => 'Yedek kaydedildi';
	@override String get createEncryptedBackup => 'Şifreli yedek oluştur';
	@override String get confirmBackupPassword => 'Parolayı doğrula';
	@override String get enterBackupPassword => 'Bir parola girin.';
	@override String get confirmBackupPasswordError => 'Bir parola girin ve doğrulayın.';
	@override String get restoreBackupAction => 'Geri yükle';
	@override String get backupCreateInstructions => 'Profilleri, sunucu giriş bilgilerini ve yerel izleme verilerini içerir. Parolayı güvenli bir yerde saklayın; geri yükleme için gereklidir.';
	@override String get backupRestoreInstructions => 'Bu yedeği oluştururken kullanılan parolayı veya bulut kurtarma kodunu girin. Geri yükleme için profil veritabanının boş olması gerekir.';
	@override String get backupCreateFailed => 'Şifreli yedek oluşturulamadı.';
	@override String get backupRestoreFailed => 'Yedek geri yüklenemedi. Parolayı kontrol edin ve boş bir kurulum kullanın.';
	@override String get recoveryCodeStep => '2/3. adım: Kurtarma kodunuzu kaydedin';
	@override String get backupNotUploaded => 'Henüz yüklenmedi. Geri yüklemeden önce 3. adımı tamamlayın ve bulut yedeğinin oluşturulduğuna dair onayı bekleyin.';
	@override String get recoveryCodeSavedContinue => 'Kodumu kaydettim — devam et';
	@override String get recoveryCodeSaveFile => 'Kodu dosyaya kaydet';
	@override String get recoveryCodeShowQr => 'QR kodunu göster';
	@override String get recoveryCodeHideQr => 'QR kodunu gizle';
	@override String get recoveryCopied => 'Kurtarma kodu kopyalandı. Özel bir yerde saklayın.';
	@override String get recoveryCopyFailed => 'Kurtarma kodu kopyalanamadı.';
	@override String get recoverySaveDialog => 'Kurtarma kodunu özel olarak kaydet';
	@override String get recoverySaved => 'Kurtarma kodu kaydedildi. Dosyayı gizli tutun.';
	@override String get recoverySaveFailed => 'Kurtarma kodu kaydedilemedi. Bunun yerine kopyalamayı deneyin.';
	@override String get cloudRestoreApplyFailed => 'Yedek indirildi ancak bu cihazda geri yüklenemedi. Tekrar deneyin veya destekle iletişime geçin.';
	@override String get cloudBackupNotFound => 'Bu kod için bulut yedeği bulunamadı. İlk cihazda 3. adımı tamamlayın ve yedeğin oluşturulduğuna dair onayı bekleyin. O yedek için kaydedilen kodu kullandığınızı kontrol edin; yedeğin süresi dolmuş veya silinmiş de olabilir.';
	@override String get cloudBackupConnectionFailed => 'Yedekleme hizmetine bağlanılamadı. İnternet bağlantınızı kontrol edip tekrar deneyin.';
	@override String get cloudBackupInvalidFormat => 'Kurtarma kodu veya yedek biçimi okunamadı. Kodun tamamını kontrol edip tekrar deneyin.';
	@override String get cloudClockError => 'Yedek süresi cihazın saatiyle uyuşmuyor. Otomatik tarih ve saati kontrol edip tekrar deneyin.';
	@override String get cloudServiceResponseError => 'Yedekleme hizmeti geçersiz yanıt verdi. Daha sonra tekrar deneyin.';
	@override String get cloudCodeInvalid => 'Kurtarma kodu eksik veya geçersiz. lrb1- dahil kodun tamamını girin.';
	@override String get cloudContentsInvalid => 'Yedek bulundu ancak bu Luroka sürümü okuyamıyor.';
	@override String get recoveryQrPhoto => 'Kaydedilmiş yedek QR fotoğrafını seç';
	@override String get recoverySent => 'Kod gönderildi. Yedeği TV\'de inceleyin.';
	@override String get recoveryUseBrowser => 'Bu tarayıcıda geri yükle';
	@override String get cloudReview => 'Yedeği incele';
	@override String get cloudIncludesConnections => 'Kaydedilmiş bağlantıları içerir.';
	@override String get cloudEmptyTitle => 'Boş kuruluma geri yükle';
	@override String get cloudEmptyBody => 'Bulut yedekleri mevcut profiller veya bağlantılarla birleştirilemez. Boş bir kurulumda karşılama ekranından bulut yedeğini geri yüklemeyi seçin ve kurtarma kodunuzu girin.';
	@override String get cloudServiceBusy => 'Yedekleme hizmeti meşgul. Biraz bekleyip tekrar deneyin.';
	@override String get cloudStepChoose => 'Adım 1/3: Profilleri seçin';
	@override String get cloudStepUpload => 'Adım 3/3: Yedeği yükleyin';
	@override String get cloudUploadUncertainTitle => 'Yükleme durumu bilinmiyor';
	@override String get cloudUploadUncertain => 'Yükleme doğrulanamadı; tamamlanmış olabilir. Kurtarma kodunuzu saklayın ve aynı yedeği kontrol etmek için bu ekrandan yeniden deneyin.';
	@override String get cloudUploadFailedTitle => 'Yedek yüklenmedi';
	@override String get cloudUploadFailed => 'Yedek yüklenmedi. Seçimi kontrol edip tekrar deneyin.';
	@override String get cloudBackupOpenFailed => 'Yedek açılamadı. Kurtarma kodunuzu kontrol edip tekrar deneyin.';
	@override String get cloudBackupSelectProfiles => 'Dahil edilecek profilleri seçin. Yedek yüklenmeden önce şifrelenir ve 90 gün boyunca kullanılabilir.';
	@override String get cloudBackupIncludeLogins => 'Kayıtlı sunucu ve entegrasyon girişlerini dahil et';
	@override String get cloudBackupLoginsWarning => 'Yeniden bağlanmayı kolaylaştırmak için bağlı Plex hesaplarını ve diğer kayıtlı girişleri içerir. Kurtarma koduna sahip herkes bunları kullanabilir.';
	@override String get cloudBackupNoLogins => 'Kayıtlı girişler olmadan, geri yüklemeden sonra sunuculara yeniden bağlanmanız gerekir.';
	@override String get pairingHttpPhoneTitle => 'Bu sunucu için HTTP kullanılsın mı?';
	@override String get pairingHttpPhoneWarning => 'Sunucu giriş bilgileriniz ve medya trafiğiniz şifrelenmeyecek. Ağdaki kişiler bunları okuyabilir. HTTPS önerilir. Luroka aktarımı şifreli kalır.';
	@override String get pairingHttpTvTitle => 'Şifrelenmemiş bir sunucu kullanılsın mı?';
	@override String get pairingHttpTvWarning => 'Telefonunuz HTTP seçti. Bu ağdaki kişiler TV erişim belirtecinizi ve medya trafiğinizi okuyabilir. Yalnızca güvendiğiniz bir ağ kullanın. HTTPS önerilir.';
	@override String get pairingUseHttp => 'HTTP kullan';
	@override String get pairingTvTitle => 'Telefonunuzla Jellyfin veya Emby\'yi bağlayın';
	@override String pairingIntegrationTitle({required Object name}) => '${name} hizmetini telefonla kurun';
	@override String pairingScanIntegration({required Object section, required Object scan}) => 'Telefonunuzda Luroka Ayarları → ${section} → ${scan} yolunu açın. Kodun süresi beş dakika sonra dolar.';
	@override String get pairingPhoneIntro => 'Kumandayla yazmadan medya sunucusu veya entegrasyon kurun. TV’deki kodu tarayın ve sayıları karşılaştırın.';
	@override String get pairingIntegrationHint => 'Bu ayarlar TV’niz için şifrelendi. TV’de kontrol edip kurulumu tamamlayın.';
	@override String get pairingFinishOnTv => 'Bağlantı gönderildi. Kurulumu TV’nizde tamamlayın.';
	@override String get pairingUsernameOrEmail => 'Kullanıcı adı veya e-posta';
	@override String get pairingSeerrOptional => 'Yalnızca URL göndermek için her iki oturum açma alanını boş bırakın.';
	@override String get pairingIntegrationInvalid => 'Alanları kontrol edip tekrar deneyin.';
	@override String get pairingSeerrHttpWarning => 'TV’niz Seerr parolanızı şifrelenmemiş bir bağlantı üzerinden gönderecek. Yalnızca güvendiğiniz bir ağda devam edin.';
	@override String get pairingScanInvitation => 'Telefonunuzla tarayın. Davetin süresi beş dakika içinde dolar.';
	@override String get pairingWaitForPhone => 'Telefonunuzun bağlanması bekleniyor…';
	@override String get pairingComparePhone => 'Bu kodu telefonunuzdaki kodla karşılaştırın:';
	@override String get pairingConfirmOnPhone => 'Kodlar eşleşiyorsa telefonunuzda onaylayın.';
	@override String get pairingAdultOnly => 'Eşleştirme yalnızca yetişkin profilinden kullanılabilir.';
	@override String get pairingProfileChanged => 'Profil erişimi değişti. Eşleştirme iptal edildi.';
	@override String get pairingServiceUnavailable => 'Eşleştirme hizmeti kullanılamıyor. Tekrar deneyin veya sunucuyu elle girin.';
	@override String get pairingExpired => 'Eşleştirmenin süresi doldu veya işlem kesildi. Yeniden başlayın.';
	@override String get pairingVerifyFailed => 'Sunucu ve hesap doğrulanamadı. Eşleştirmeyi yeniden başlatın.';
	@override String get pairingScanOrPaste => 'TV kodunu tarayın veya daveti yapıştırın.';
	@override String get pairingScanTv => 'TV kodunu tara';
	@override String get pairingTvInvitation => 'TV daveti';
	@override String pairingCheckTvCode({required Object code}) => 'TV\'nizin aynı kodu gösterdiğini kontrol edin: ${code}';
	@override String get pairingCodesMatch => 'Kodlar eşleşiyor';
	@override String get recoveryCodeLabel => 'Kurtarma kodu';
	@override String get recoveryCodeScan => 'Kurtarma kodunu tara';
	@override String get pairingRecoveryInstructions => 'Kayıtlı kurtarma kodunuzu tarayın veya yapıştırın. Kod TV\'niz için şifrelenecektir.';
	@override String get pairingSendTv => 'TV\'ye gönder';
	@override String get pairingServerLoginHint => 'Sunucunuzda oturum açın. Parolanız Luroka\'ya değil, bu sunucuya gönderilir.';
	@override String get recoveryCodeWarning => 'Yedeğinizi geri yüklemek veya silmek için bu kod gereklidir. Koda sahip olan herkes yedeğe erişebilir. Kodu kaybederseniz Luroka onu kurtaramaz.';
	@override String get recoveryCodePrivateFile => 'Kodu yalnızca özel bir yere kopyalayın veya kaydedin. Kaydedilen kod dosyası şifrelenmez.';
	@override String get recoveryCodePhoneInstructions => 'Bu kodun özel bir kopyasını saklayın. Telefonda geri yüklemek için Luroka\'nın bulut yedeği geri yükleme seçeneğini açıp kurtarma kodunu taramayı seçin.';
	@override String get signInWithPlex => 'Plex ile Giriş Yap';
	@override String get showQRCode => 'QR Kodunu Göster';
	@override String get authenticate => 'Doğrula';
	@override String get authenticationTimeout => 'Doğrulama zaman aşımına uğradı. Lütfen tekrar deneyin.';
	@override String get scanQRToSignIn => 'Giriş yapmak için bu QR kodunu tarayın';
	@override String get waitingForAuth => 'Doğrulama bekleniyor...\nTarayıcınızdan giriş yapın.';
	@override String get useBrowser => 'Tarayıcı kullan';
	@override String get or => 'veya';
	@override String connectToMediaBrowser({required Object product}) => '${product} ile Bağlan';
	@override String get quickConnect => 'Quick Connect';
	@override String get useQuickConnect => 'Hızlı Bağlantıyı Kullan';
	@override String get quickConnectInstructions => 'Jellyfin\'de Hızlı Bağlantı\'yı açın ve bu kodu girin.';
	@override String get quickConnectWaiting => 'Onay bekleniyor…';
	@override String get quickConnectCancel => 'İptal';
	@override String get quickConnectExpired => 'Hızlı Bağlantı süresi doldu. Tekrar deneyin.';
	@override String get localDataRecoveryRequired => 'Luroka yerel giriş ve bekleyen oynatma verilerini güvenli bir şekilde kurtaramadı. Lütfen tekrar giriş yapın.';
	@override String get pinCheckRejected => 'Plex PIN denetimi reddedildi';
}

// Path: common
class _Translations$common$tr extends Translations$common$en {
	_Translations$common$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'İptal';
	@override String get save => 'Kaydet';
	@override String get close => 'Kapat';
	@override String get clear => 'Temizle';
	@override String get reset => 'Sıfırla';
	@override String get later => 'Daha Sonra';
	@override String get submit => 'Gönder';
	@override String get confirm => 'Onayla';
	@override String get retry => 'Tekrar Dene';
	@override String get logout => 'Çıkış Yap';
	@override String get unknown => 'Bilinmiyor';
	@override String get refresh => 'Yenile';
	@override String get yes => 'Evet';
	@override String get no => 'Hayır';
	@override String get delete => 'Sil';
	@override String get edit => 'Düzenle';
	@override String get shuffle => 'Karıştır';
	@override String get addTo => 'Ekle...';
	@override String get createNew => 'Yeni Oluştur';
	@override String get connect => 'Bağlan';
	@override String get disconnect => 'Bağlantıyı Kes';
	@override String get play => 'Oynat';
	@override String get pause => 'Duraklat';
	@override String get resume => 'Devam Et';
	@override String get error => 'Hata';
	@override String get search => 'Ara';
	@override String get home => 'Ana Sayfa';
	@override String get back => 'Geri';
	@override String get settings => 'Ayarlar';
	@override String get mute => 'Sesi Kapat';
	@override String get ok => 'Tamam';
	@override String get off => 'Kapalı';
	@override String get options => 'Seçenekler';
	@override String seasonNumber({required Object number}) => 'Sezon ${number}';
	@override String episodeNumberTitle({required Object number, required Object title}) => 'Bölüm ${number} - ${title}';
	@override String chapterNumber({required Object number}) => 'Kısım ${number}';
	@override String get reconnect => 'Yeniden Bağlan';
	@override String get viewAll => 'Tümünü Gör';
	@override String get serversUnreachable => 'Sunuculara ulaşılamıyor';
	@override String get loading => 'Yükleniyor...';
	@override String get fullscreen => 'Tam Ekran';
	@override String get exitFullscreen => 'Tam Ekrandan Çık';
	@override late final _Translations$common$ratingSource$tr ratingSource = _Translations$common$ratingSource$tr._(_root);
	@override String get notAvailable => 'N/A';
	@override String get url => 'URL';
	@override String get letterKeys => 'ABC';
	@override late final _Translations$common$mediaKind$tr mediaKind = _Translations$common$mediaKind$tr._(_root);
	@override String get stay => 'Kal';
	@override String get exitApp => 'Çıkış';
	@override String get exitAppBody => 'Luroka\'dan çıkmak istediğinizden emin misiniz?';
}

// Path: tvHints
class _Translations$tvHints$tr extends Translations$tvHints$en {
	_Translations$tvHints$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get select => 'Seç';
	@override String get browse => 'Göz at';
	@override String get back => 'Geri';
}

// Path: screens
class _Translations$screens$tr extends Translations$screens$en {
	_Translations$screens$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get licenses => 'Lisanslar';
	@override String get switchProfile => 'Profil Değiştir';
	@override String get subtitleStyling => 'Altyazı Biçimlendirmesi';
	@override String get mpvConfig => 'mpv.conf';
	@override String get logs => 'Günlükler';
}

// Path: mediaExtras
class _Translations$mediaExtras$tr extends Translations$mediaExtras$en {
	_Translations$mediaExtras$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get trailers => 'Fragmanlar';
	@override String get featurettes => 'Öne Çıkanlar';
	@override String get interviews => 'Röportajlar';
	@override String get deletedScenes => 'Silinen Sahneler';
	@override String get behindTheScenes => 'Kamera Arkası';
	@override String get scenesAndClips => 'Sahneler ve Klipler';
	@override String get other => 'Diğer Ekstralar';
}

// Path: update
class _Translations$update$tr extends Translations$update$en {
	_Translations$update$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get available => 'Güncelleme Mevcut';
	@override String versionAvailable({required Object version}) => 'Sürüm ${version} kullanılabilir';
	@override String currentVersion({required Object version}) => 'Mevcut: ${version}';
	@override String get skipVersion => 'Bu Sürümü Atla';
	@override String get viewRelease => 'Sürümü Görüntüle';
	@override String get latestVersion => 'En son sürümü kullanıyorsunuz';
	@override String get checkFailed => 'Güncellemeler kontrol edilemedi';
}

// Path: supporter
class _Translations$supporter$tr extends Translations$supporter$en {
	_Translations$supporter$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Luroka Destekçisi';
	@override String get intro => 'Luroka\'nun gelişimini destekleyen ve kozmetik ekstraların kilidini açan tek seferlik bir satın alma:';
	@override String get presetThemes => 'Önceden ayarlanmış temalar';
	@override String get presetThemesDescription => 'Kor, Buzul, Orman, Erik ve Kağıt';
	@override String get customTheme => 'Özel tema';
	@override String get customThemeDescription => 'Her rengi kendin seç';
	@override String get appIcons => 'Uygulama simgeleri';
	@override String get appIconsDescription => 'Alternatif bir Luroka simgesi seçin';
	@override String buy({required Object price}) => '${price} karşılığında satın alın';
	@override String get loadingPrice => 'Fiyat yükleniyor...';
	@override String get restore => 'Satın Alınanları Geri Yükle';
	@override String get pending => 'Satın alma işleminiz ödeme veya onay bekliyor. Ekstralar mağaza tamamlanır tamamlanmaz açılır.';
	@override String get thankYouTitle => 'Luroka\'yu desteklediğiniz için teşekkür ederiz';
	@override String get thankYouBody => 'Destekçi ekstralarınızın kilidi açıldı.';
	@override String get tileSubtitle => 'Tek seferlik satın alma işlemiyle temaların ve uygulama simgelerinin kilidini açın';
	@override String get tileSubtitleThemesOnly => 'Tek seferlik satın alma işlemiyle temaların kilidini açın';
	@override String get tileUnlocked => 'Desteğiniz için teşekkür ederiz';
	@override late final _Translations$supporter$errors$tr errors = _Translations$supporter$errors$tr._(_root);
}

// Path: settings
class _Translations$settings$tr extends Translations$settings$en {
	_Translations$settings$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ayarlar';
	@override String get supportDeveloper => 'Luroka\'yi Destekleyin';
	@override String get supportDeveloperDescription => 'Geliştirmeyi fonlamak için Liberapay üzerinden bağış yapın';
	@override String get language => 'Dil';
	@override String get theme => 'Tema';
	@override String get appearance => 'Görünüm';
	@override String get videoPlayback => 'Video Oynatma';
	@override String get videoPlaybackDescription => 'Oynatma davranışını yapılandırın';
	@override String get advanced => 'Gelişmiş';
	@override String get episodePosterMode => 'Bölüm Afiş Stili';
	@override String get seriesPoster => 'Dizi Afişi';
	@override String get seasonPoster => 'Sezon Afişi';
	@override String get episodeThumbnail => 'Küçük Resim';
	@override String get homeHeroSize => 'Atlıkarınca Boyutu';
	@override String get homeHeroSizeSmall => 'Küçük';
	@override String get homeHeroSizeMedium => 'Orta';
	@override String get homeHeroSizeLarge => 'Büyük';
	@override String get secondsLabel => 'Saniye';
	@override String get minutesLabel => 'Dakika';
	@override String get secondsShort => 'sn';
	@override String get minutesShort => 'dk';
	@override String durationHint({required Object min, required Object max}) => 'Süre girin (${min}-${max})';
	@override String get systemTheme => 'Sistem';
	@override String get lightTheme => 'Kırağı';
	@override String get darkTheme => 'Grafit';
	@override String get oledTheme => 'OLED';
	@override String get libraryDensity => 'Kitaplık Yoğunluğu';
	@override String get desktopTextSize => 'Text size';
	@override String get displayScale => 'Ekran ölçeği';
	@override String get compact => 'Sıkışık';
	@override String get comfortable => 'Rahat';
	@override String get gridSpacing => 'Izgara Aralığı';
	@override String get gridSpacingTight => 'Sıkı';
	@override String get gridSpacingNormal => 'Normal';
	@override String get gridSpacingSpacious => 'Geniş';
	@override String get tvCornerSpotlightBackdrop => 'Köşe Öne Çıkan Arka Plan';
	@override String get tvCornerSpotlightBackdropDescription => 'Arka planı ekranı kaplamak yerine sağ üst köşede göster';
	@override String get viewMode => 'Görünüm Modu';
	@override String get gridView => 'Izgara';
	@override String get listView => 'Liste';
	@override String get continueWatchingAction => 'İzlemeye Devam Et Eylemi';
	@override String get continueWatchingPlay => 'Oynat';
	@override String get continueWatchingDetails => 'Detayları Aç';
	@override String get episodeAction => 'Bölüm Eylemi';
	@override String get episodePlay => 'Oynat';
	@override String get episodeDetails => 'Detayları Aç';
	@override String get useGlobalHubs => 'Ana Sayfa Düzenini Kullan';
	@override String get useGlobalHubsDescription => 'Birleştirilmiş ana sayfa bölümlerini göster. Aksi takdirde kitaplık önerilerini kullanır.';
	@override String get showServerNameOnHubs => 'Bölümlerde Sunucu Adını Göster';
	@override String get showServerNameOnHubsDescription => 'Bölüm başlıklarında her zaman sunucu adlarını göster.';
	@override String get groupLibrariesByServer => 'Kitaplıkları Sunucuya Göre Grupla';
	@override String get groupLibrariesByServerDescription => 'Yan menü kitaplıklarını her medya sunucusunun altında grupla.';
	@override String get alwaysKeepSidebarOpen => 'Yan Menüyü Her Zaman Açık Tut';
	@override String get alwaysKeepSidebarOpenDescription => 'Yan menü genişletilmiş kalır ve içerik alanı buna göre ayarlanır';
	@override String get showUnwatchedCount => 'İzlenmemiş Sayısını Göster';
	@override String get showUnwatchedCountDescription => 'Dizilerde ve sezonlarda izlenmemiş bölüm sayısını göster';
	@override String get showWatchedIndicators => 'İzlendi İşaretlerini Göster';
	@override String get showWatchedIndicatorsDescription => 'İzlenen film, dizi ve bölümlerde onay işareti göster';
	@override String get showEpisodeNumberOnCards => 'Kartlarda Bölüm Numarasını Göster';
	@override String get showEpisodeNumberOnCardsDescription => 'Bölüm kartlarında sezon ve bölüm numarasını göster';
	@override String get showSeasonPostersOnTabs => 'Sekmelerde Sezon Afişlerini Göster';
	@override String get showSeasonPostersOnTabsDescription => 'Her sezonun afişini sekmesinin üzerinde göster';
	@override String get tvFullCardLayout => 'Tam TV Kartları';
	@override String get tvFullCardLayoutDescription => 'Oyuncu isimleri üzerinde katmanlanmış yalnızca görsel içeren TV kartları kullan';
	@override String get focusGlow => 'Odak Parıltısı';
	@override String get focusGlowDescription => 'Odaklanılan kartın etrafına hafif bir parıltı çiz';
	@override String get visualEffects => 'Görsel Efektler';
	@override String get visualEffectsAuto => 'Otomatik';
	@override String get visualEffectsAutoDescription => 'Düşük güçlü cihazlarda efektleri otomatik olarak azalt';
	@override String get visualEffectsFull => 'Tam';
	@override String get visualEffectsReduced => 'Azaltılmış';
	@override String get visualEffectsReducedDescription => 'Daha az animasyon ve daha düşük çözünürlüklü görseller';
	@override String get hideSpoilers => 'İzlenmeyen Bölümler İçin Sürpriz Bozanları Gizle';
	@override String get hideSpoilersDescription => 'İzlenmeyen bölümler için küçük resimleri ve açıklamaları bulanıklaştır';
	@override String get playerBackend => 'Oynatıcı Altyapısı';
	@override String get playerBackendDescription => 'mpv daha fazla format oynatır ve daha fazla özelliği etkinleştirir; önerilir. ExoPlayer, bu cihazda oynatma başarısız olursa veya takılma olursa yardımcı olur.';
	@override String get exoPlayer => 'ExoPlayer';
	@override String get mpv => 'mpv';
	@override String get hardwareDecoding => 'Donanım Çözme';
	@override String get hardwareDecodingDescription => 'Mümkün olduğunda donanım hızlandırmasını kullan';
	@override String get playbackBuffer => 'Oynatma Tamponu';
	@override String get playbackBufferAuto => 'Otomatik (Önerilen)';
	@override String get playbackBufferLarge => 'Büyük';
	@override String get playbackBufferExtraLarge => 'Ekstra Büyük';
	@override String get playbackBufferDescription => 'Kararsız bağlantılara karşı daha fazla tamponlar. Tampon Boyutu ile de sınırlıdır.';
	@override String get defaultQualityTitle => 'Varsayılan Kalite';
	@override String get streamingQualityOriginalHint => 'Dosyayı tam olarak depolandığı gibi oynatır; en iyi kalite, en fazla bant genişliğini kullanır';
	@override String get cellularQualityTitle => 'Hücresel Veride Varsayılan Kalite';
	@override String get cellularQualitySameAsDefault => 'Varsayılan Kaliteyle Aynı';
	@override String get directPlayCoveredQuality => 'Küçük Videoları Orijinal Kalitede Oynat';
	@override String get directPlayCoveredQualityDescription => 'Kalite sınırı içindeki videoları kod dönüştürme yerine doğrudan oynat';
	@override String get videoCodecs => 'Video codec\'leri';
	@override String get videoCodecsDescription => 'İşaretlenmemiş codec\'lerin kodunu sunucu dönüştürür';
	@override String get videoCodecsAlwaysAccepted => 'Her zaman kabul edilir';
	@override String get musicQualityTitle => 'Müzik Kalitesi';
	@override String get subtitleStyling => 'Altyazı Biçimlendirmesi';
	@override String get subtitleStylingDescription => 'Altyazı görünümünü özelleştirin';
	@override String get smallSkipDuration => 'Küçük Atlama Süresi';
	@override String get largeSkipDuration => 'Büyük Atlama Süresi';
	@override String get rewindOnResume => 'Devam Ederken Geri Sar';
	@override String secondsUnit({required Object seconds}) => '${seconds} saniye';
	@override String get defaultSleepTimer => 'Varsayılan Uyku Zamanlayıcısı';
	@override String get automaticPauseScreen => 'Otomatik duraklatma ekranı';
	@override String get pauseAdaptive => 'Uyarlanabilir';
	@override String get pauseMinimal => 'Sade';
	@override String get cinematicPauseScreen => 'Sinematik duraklatma ekranı';
	@override String get cinematicPauseScreenDescription => 'TV’de duraklattıktan sonra başlık ayrıntılarını göster';
	@override String minutesUnit({required Object minutes}) => '${minutes} dakika';
	@override String get rememberTrackSelections => 'Dizi/film başına ses/altyazı seçimlerini hatırla';
	@override String get rememberTrackSelectionsDescription => 'İçerik başına ses ve altyazı tercihlerini hatırla';
	@override String get rememberTrackSelectionsBackendRule => 'Plex her seçimi dosya başına sunucuda kaydeder; Jellyfin ayrıca hesabın Seçimleri hatırla ayarını açar; Emby desteklenmez';
	@override String get followServerTrackSelections => 'Sunucunun bölüm başına parça seçimlerini kullan';
	@override String get followServerTrackSelectionsDescription => 'Bölüm değiştiğinde geçerli seçimi taşımak yerine sunucuda seçilen ses ve altyazıyı uygula';
	@override String get resumeMusicOnLaunch => 'Müzik oturumunu hatırla';
	@override String get resumeMusicOnLaunchDescription => 'Uygulama açıldığında son şarkıyı kaldığı yerde duraklatılmış olarak aç';
	@override String get showChapterMarkersOnTimeline => 'Zaman çubuğunda kısım işaretçilerini göster';
	@override String get showChapterMarkersOnTimelineDescription => 'Zaman çubuğunu kısım sınırlarına göre böl';
	@override String get specialsOrdering => 'Özel bölümler bölüm sırasına göre';
	@override String get specialsOrderingDescription => 'Özel bölümlerin dizinin izleme sırasındaki yeri';
	@override String get specialsOrderingServer => 'Sunucu sırasını izle';
	@override String get specialsOrderingAirDate => 'Yayın tarihine göre araya ekle';
	@override String get specialsOrderingLast => 'Normal sezonlardan sonra';
	@override String get clickVideoTogglesPlayback => 'Oynat/duraklat için videoya tıkla';
	@override String get clickVideoTogglesPlaybackDescription => 'Kontrolleri göstermek yerine oynatmak/duraklatmak için videoya tıkla.';
	@override String get videoPlayerControls => 'Video Oynatıcı Kontrolleri';
	@override String get keyboardShortcuts => 'Klavye Kısayolları';
	@override String get keyboardShortcutsDescription => 'Klavye kısayollarını özelleştirin';
	@override String get videoPlayerNavigation => 'Video Oynatıcı Gezinmesi';
	@override String get videoPlayerNavigationDescription => 'Video oynatıcı kontrollerinde gezinmek için yön tuşlarını kullanın';
	@override String get watchTogetherRelay => 'Birlikte İzle Aktarıcısı (Relay)';
	@override String get watchTogetherRelayDescription => 'Kendiniz ayarlamadığınız sürece Herkese Açık İzleme Partisi yayınları';
	@override String get watchTogetherRelayHint => 'https://ornek-aktarici.com';
	@override String get watchTogetherRelayInvalid => 'Geçerli bir HTTP veya HTTPS aktarıcı adresi girin.';
	@override String get crashReporting => 'Çökme Bildirimi';
	@override String get crashReportingDescription => 'Uygulamanın geliştirilmesine yardımcı olmak için çökme raporları gönder';
	@override String get debugLogging => 'Hata Ayıklama Günlüğü';
	@override String get debugLoggingDescription => 'Sorun giderme için ayrıntılı günlük kaydını etkinleştir';
	@override String get viewLogs => 'Günlükleri Görüntüle';
	@override String get viewLogsDescription => 'Uygulama günlüklerini görüntüle';
	@override String get clearImageCache => 'Görsel Önbelleğini Temizle';
	@override String get clearImageCacheDescription => 'Önbelleğe alınan görselleri ve küçük resimleri temizler. Tekrar indirilene kadar görseller daha yavaş yüklenebilir.';
	@override String get clearImageCacheSuccess => 'Görsel önbelleği başarıyla temizlendi';
	@override String get resetSettings => 'Ayarları Sıfırla';
	@override String get resetSettingsDescription => 'Varsayılan ayarları geri yükler. Bu işlem geri alınamaz.';
	@override String get resetSettingsSuccess => 'Ayarlar başarıyla sıfırlandı';
	@override String get backup => 'Yedekle';
	@override String get exportSettings => 'Ayarları Dışa Aktar';
	@override String get exportSettingsDescription => 'Tercihlerinizi bir dosyaya kaydedin';
	@override String get exportSettingsSuccess => 'Ayarlar dışa aktarıldı';
	@override String get importSettings => 'Ayarları İçe Aktar';
	@override String get importSettingsDescription => 'Tercihleri bir dosyadan geri yükleyin';
	@override String get importSettingsConfirm => 'Bu işlem mevcut ayarlarınızın üzerine yazacak. Devam edilsin mi?';
	@override String get importSettingsSuccess => 'Ayarlar içe aktarıldı';
	@override String get importSettingsInvalidFile => 'Bu dosya geçerli bir Luroka ayar dosyası değil';
	@override String get importSettingsNoUser => 'Ayarları içe aktarmadan önce giriş yapın';
	@override String get shortcutsReset => 'Kısayollar varsayılana sıfırlandı';
	@override String get resetShortcutsConfirm => 'Bu, özel kısayollarınızı varsayılanlarla değiştirecektir. Devam etmek?';
	@override String get about => 'Hakkında';
	@override String get aboutDescription => 'Uygulama bilgileri ve lisanslar';
	@override String get updates => 'Güncellemeler';
	@override String get updateAvailable => 'Güncelleme Mevcut';
	@override String get checkForUpdates => 'Güncellemeleri Kontrol Et';
	@override String get autoCheckUpdatesOnStartup => 'Açılışta güncellemeleri otomatik kontrol et';
	@override String get autoCheckUpdatesOnStartupDescription => 'Açılışta bir güncelleme olduğunda bildir';
	@override String get validationErrorEnterNumber => 'Lütfen geçerli bir sayı girin';
	@override String validationErrorDuration({required Object min, required Object max, required Object unit}) => 'Süre ${min} ile ${max} ${unit} arasında olmalıdır';
	@override String shortcutAlreadyAssigned({required Object action}) => 'Kısayol zaten ${action} eylemine atanmış';
	@override String shortcutUpdated({required Object action}) => '${action} için kısayol güncellendi';
	@override String get saveFailed => 'Değişiklikler kaydedilemedi. Tekrar deneyin.';
	@override String get autoPlayAndSkip => 'Otomatik Oynat ve Atla';
	@override String get autoPlayNextEpisode => 'Sonraki Bölümü Otomatik Oynat';
	@override String get autoPlayNextEpisodeDescription => 'Bir bölüm bittiğinde sonraki bölümü otomatik başlat';
	@override String get shuffleStartsFromBeginning => 'Karışık Oynatma Baştan Başlar';
	@override String get shuffleStartsFromBeginningDescription => 'Karışık oynatmada her bölümü devam ettirmek yerine baştan başlat';
	@override String get playNextCountdown => 'Sonraki Bölüm Geri Sayımı';
	@override String get playNextCountdownImmediate => 'Hemen oynat';
	@override String get skipIntroMode => 'Jeneriği Atla';
	@override String get skipIntroModeOffDescription => 'Jenerikleri atlama düğmesi olmadan normal şekilde oynat';
	@override String get skipIntroModeButtonDescription => 'Jenerik başladığında atlama düğmesi göster';
	@override String get skipIntroModeAutoDescription => 'Jenerikleri aşağıdaki gecikmeden sonra otomatik olarak atla';
	@override String get skipCreditsMode => 'Emeği Geçenleri Atla';
	@override String get skipCreditsModeOffDescription => 'Emeği geçenleri atlama düğmesi olmadan normal şekilde oynat';
	@override String get skipCreditsModeButtonDescription => 'Emeği geçenler başladığında atlama düğmesi göster';
	@override String get skipCreditsModeAutoDescription => 'Emeği geçenleri otomatik olarak atla ve sonraki bölümü oynat';
	@override String get skipMarkerModeOff => 'Kapalı';
	@override String get skipMarkerModeButton => 'Düğme Göster';
	@override String get skipMarkerModeAuto => 'Otomatik';
	@override String get forceSkipMarkerFallback => 'Yedek İşaretçileri Zorla';
	@override String get forceSkipMarkerFallbackDescription => 'Plex işaretçileri olsa bile kısım başlığı kalıplarını kullan';
	@override String get autoSkipDelay => 'Otomatik Atlama Gecikmesi';
	@override String autoSkipDelayDescription({required Object seconds}) => 'Otomatik atlamadan önce ${seconds} saniye bekle';
	@override String get introPattern => 'Jenerik İşaretçi Kalıbı';
	@override String get introPatternDescription => 'Kısım başlıklarındaki jenerik işaretçilerini eşleştirmek için Regex kalıbı';
	@override String get creditsPattern => 'Emeği Geçenler İşaretçi Kalıbı';
	@override String get creditsPatternDescription => 'Kısım başlıklarındaki emeği geçenler işaretçilerini eşleştirmek için Regex kalıbı';
	@override String get invalidRegex => 'Geçersiz düzenli ifade (Regex)';
	@override String get regex => 'Düzenli ifade (Regex)';
	@override String get downloads => 'İndirmeler';
	@override String get downloadLocationDescription => 'İndirilen içeriğin nerede saklanacağını seçin';
	@override String get downloadLocationDefault => 'Varsayılan (Uygulama Depolaması)';
	@override String get downloadLocationCustom => 'Özel Konum';
	@override String get selectFolder => 'Klasör Seç';
	@override String get resetToDefault => 'Varsayılana Sıfırla';
	@override String currentPath({required Object path}) => 'Mevcut: ${path}';
	@override String get downloadLocationChanged => 'İndirme konumu değiştirildi';
	@override String get downloadLocationReset => 'İndirme konumu varsayılana sıfırlandı';
	@override String get downloadLocationInvalid => 'Seçilen klasöre yazılamıyor';
	@override String get downloadLocationPickerUnavailable => 'Klasör seçimi bu cihazda kullanılamıyor';
	@override String get downloadOnWifiOnly => 'Yalnızca Wi-Fi üzerinden indir';
	@override String get downloadOnWifiOnlyDescription => 'Hücresel verideyken indirmeleri engelle';
	@override String get downloadWifiScope => 'Bu cihazdaki tüm profiller ve indirilenler için geçerlidir.';
	@override String get autoRemoveWatchedDownloads => 'İzlenen indirmeleri otomatik kaldır';
	@override String get autoRemoveWatchedDownloadsDescription => 'İzlenen indirmeleri otomatik olarak sil';
	@override String get cellularDownloadBlocked => 'Hücresel veride indirmeler engellendi. Wi-Fi kullanın veya ayarı değiştirin.';
	@override String get maxVolume => 'Maksimum Ses';
	@override String get maxVolumeDescription => 'Kısık sesli medyalar için %100\'ün üzerinde ses yükseltmeye izin ver';
	@override String maxVolumePercent({required Object percent}) => '%${percent}';
	@override String get discordRichPresence => 'Discord zengin durum bilgisi';
	@override String get discordRichPresenceDescription => 'Discord\'da ne izlediğinizi gösterin';
	@override String get services => 'Servisler';
	@override String get servicesDescription => 'Trakt, MyAnimeList, Seerr ve daha fazlasını bağlayın';
	@override String get manageLibrariesDescription => 'Kitaplıkları yeniden sıralayın ve gizleyin';
	@override String get companionRemoteServer => 'Yardımcı Uzaktan Kumanda Sunucusu';
	@override String get companionRemoteServerDescription => 'Ağınızdaki mobil cihazların bu uygulamayı kontrol etmesine izin verin';
	@override String get companionRemoteServerStartFailed => 'Yardımcı sunucu başlatılamadı';
	@override String get companionRemoteServerStopFailed => 'Yardımcı sunucu durdurulamadı';
	@override String get autoPip => 'Otomatik Pencere İçinde Pencere (PiP)';
	@override String get autoPipDescription => 'Oynatma sırasında uygulamadan çıktığınızda otomatik olarak pencere içinde pencere moduna geç';
	@override String get matchContentFrameRate => 'İçerik Kare Hızını Eşitle';
	@override String get matchContentFrameRateDescription => 'Ekran yenileme hızını video içeriğiyle eşitle';
	@override String get matchContentResolution => 'İçerik çözünürlüğüne uyarla';
	@override String get matchContentResolutionDescription => 'Ekranı videonun kendi çözünürlüğüne geçirir, böylece ölçeklendirmeyi televizyonunuz yapar. Oynatma sırasında menüler ve altyazılar da ölçeklendirilir';
	@override String get matchRefreshRate => 'Yenileme Hızını Eşitle';
	@override String get matchRefreshRateDescription => 'Tam ekranda ekran yenileme hızını eşitle';
	@override String get matchDynamicRange => 'Dinamik Aralığı Eşitle';
	@override String get matchDynamicRangeDescription => 'HDR içerik için HDR\'yi aç, ardından SDR\'ye geri dön';
	@override String get displaySwitchDelay => 'Ekran Değiştirme Gecikmesi';
	@override String get tunneledPlayback => 'Tünelli Oynatma';
	@override String get tunneledPlaybackDescription => 'Video tünellemeyi kullan. HDR oynatmada siyah ekran görünüyorsa veya hareket takılıyorsa devre dışı bırakın.';
	@override String get audioPassthrough => 'Ses Doğrudan Geçişi (Passthrough)';
	@override String get audioPassthroughDescription => 'Dolby/DTS sesleri yeniden kodlamadan alıcınıza veya TV\'nize göndererek çevreleyen sesi korur. Ses gelmiyorsa kapatın.';
	@override String get audioPassthroughDescriptionApple => 'Atmos dahil Dolby Digital Plus için Apple\'ın yerel Dolby çözücüsünü kullanın. DTS ve TrueHD yine çok kanallı PCM olarak oynatılır. Ses gelmiyorsa kapatın.';
	@override String get audioPassthroughDescriptionAppleSpatial => 'Dolby Digital Plus için Atmos da dahil olmak üzere Apple\'ın yerel Dolby kod çözücüsünü kullanın. iOS, iPadOS ve tvOS 26 veya sonraki sürümlerde TrueHD Atmos ve DTS:X, uzamsal ses olarak oynatılır. Diğer DTS ve TrueHD parçaları çok kanallı PCM olarak oynatılır. Sesiniz yoksa kapatın.';
	@override String get audioPassthroughOverriddenByNormalization => 'Ses normalleştirme açıkken kapalıdır';
	@override String get audioChannelLimit => 'Ses Kanalları';
	@override String get audioChannelLimitDescription => 'Hoparlörler, kulaklıklar veya her kanalı oynatamayan HDMI kurulumları için kodu çözülmüş sesi azaltın';
	@override String get audioChannelLimitOriginal => 'Orijinal';
	@override String get audioChannelLimitOriginalDescription => 'Parçadaki her kanalı oynat';
	@override String get audioChannelLimitSurround51 => '5,1\'e kadar';
	@override String get audioChannelLimitSurround51Description => 'Yalnızca 5,1 PCM alan TV\'ler ve alıcılar için 7,1\'i 5,1\'e karıştırın. Geçiş etkilenmez.';
	@override String get audioChannelLimitStereo => 'stereo';
	@override String get audioChannelLimitStereoDescription => 'Stereo hoparlörler veya kulaklıklar için iki kanala kadar karıştırın. Geçişi kapatır.';
	@override String get downmixCenterBoost => 'Merkez Kanal Yükseltme';
	@override String downmixCenterBoostValue({required Object db}) => '${db} dB';
	@override String get downmixCenterBoostLabel => 'Yükseltme (dB)';
	@override String get downmixCenterBoostShort => 'dB';
	@override String get audioDownmixNormalize => 'Dönüştürmede Sesi Normalleştir';
	@override String get audioDownmixNormalizeDescription => 'Ses patlamalarını önlemek için karışımı düşürün. Orijinal sesi korumak için kapatın (yüksek sesli sahnelerde bozulma yapabilir).';
	@override String get dvConversionMode => 'Dolby Vision Dönüştürme';
	@override String get dvConversionModeDescription => 'Dolby Vision Profile 7 dosyalarının nasıl işleneceğini seçin.';
	@override String get dvConversionAuto => 'Otomatik';
	@override String get dvConversionNative => 'Yerel / Devre Dışı';
	@override String get dvConversionDv81 => 'P7 → P8.1';
	@override String get dvConversionHevcStrip => 'P7 → HEVC';
	@override String get dvConversionAutoDescription => 'Cihaz yeteneği algılamasını ve normal geri çekilme davranışını kullan';
	@override String get dvConversionNativeDescription => 'Yerel DV7\'yi zorla ve DV dönüştürme yeniden denemesini engelle';
	@override String get dvConversionDv81Description => 'Dolby Vision profile 8.1\'e satır içi RPU dönüştürmeyi zorla';
	@override String get dvConversionHevcStripDescription => 'Dolby Vision RPU/EL katmanlarını soy ve düz HEVC olarak sun';
	@override String get disableDolbyVision => 'Dolby Vision\'ı Devre Dışı Bırak';
	@override String get disableDolbyVisionDescription => 'Dosyada varsa Dolby Vision yerine HDR10 veya HLG katmanını oynat';
	@override String get hdrSdrConversion => 'HDR\'den SDR\'ye Dönüştürme';
	@override String get hdrSdrConversionDescription => 'Ekran HDR gösteremediğinde HDR videoyu neyin dönüştüreceğini seçin.';
	@override String get hdrSdrConversionAuto => 'Otomatik';
	@override String get hdrSdrConversionAutoDescription => 'Android 9 ve sonrasında cihaz, eski sürümlerde oynatıcı';
	@override String get hdrSdrConversionDevice => 'Cihaz';
	@override String get hdrSdrConversionDeviceDescription => 'Dönüştürmeyi cihazın video donanımı yapar. En hızlısı, ancak renkler cihaza bağlıdır';
	@override String get hdrSdrConversionPlayer => 'Oynatıcı';
	@override String get hdrSdrConversionPlayerDescription => 'Dönüştürmeyi oynatıcı yapar. Tutarlı renkler, ancak 4K düşük donanımlı TV kutularında takılabilir';
	@override String get deinterlace => 'Deinterlacing';
	@override String get deinterlaceDescription => 'Geçmeli videolardaki taraklanma bozukluklarını giderir (yalnızca mpv oynatıcı)';
	@override String get deinterlaceOff => 'Kapalı';
	@override String get deinterlaceOffDescription => 'Taramalı videoyu kodu çözülmüş olarak göster';
	@override String get deinterlaceVideo => 'video';
	@override String get deinterlaceVideoDescription => 'Her alanı tam çerçeveye dönüştürün. Spor, haber ve konser gibi TV için çekilen videolar için';
	@override String get deinterlaceFilm => 'filmi';
	@override String get deinterlaceFilmDescription => 'NTSC DVD\'lerde yaygın olarak kullanılan, 29,97 fps hızında telesineye alınan orijinal film ve animasyon karelerini geri yükleyin. Televizyondaki takılmalar için çekilen video. Canlı TV Video kullanır';
	@override String get requireProfileSelectionOnOpen => 'Uygulama açılışında profil sor';
	@override String get requireProfileSelectionOnOpenDescription => 'Uygulama her açıldığında profil seçimini göster';
	@override String get forceTvMode => 'TV modunu zorla';
	@override String get forceTvModeKeepTitle => 'TV düzeni korunsun mu?';
	@override String forceTvModeKeepBody({required Object seconds}) => 'TV düzeni uzaktan kumandalar için tasarlanmıştır. ${seconds} s\'de normal düzene dönülüyor.';
	@override String get forceTvModeKeepConfirm => 'TV düzenini koru';
	@override String get forceTvModeReverted => 'TV düzeni geri alındı';
	@override String get forceTvModeDescription => 'TV düzenini zorla. Otomatik algılamayan cihazlar içindir. Yeniden başlatma gerektirir.';
	@override String get classicDesktopLayout => 'Klasik masaüstü düzeni';
	@override String get classicDesktopLayoutDescription => 'TV düzeni yerine kenar gezinmeli masaüstü düzenini kullanın';
	@override String get startInFullscreen => 'Tam ekranda başlat';
	@override String get startInFullscreenDescription => 'Luroka\'yi açılışta tam ekran modunda aç';
	@override String get exitFullscreenOnPlayerClose => 'Oynatıcı kapandığında tam ekrandan çık';
	@override String get exitFullscreenOnPlayerCloseDescription => 'Video oynatıcıyı kapatırken otomatik olarak tam ekrandan çık';
	@override String get autoHidePerformanceOverlay => 'Performans Katmanını Otomatik Gizle';
	@override String get autoHidePerformanceOverlayDescription => 'Performans katmanını oynatma kontrolleriyle birlikte soluklaştır';
	@override String get showNavBarLabels => 'Gezinme Çubuğu Etiketlerini Göster';
	@override String get showNavBarLabelsDescription => 'Gezinme çubuğu simgelerinin altında metin etiketlerini göster';
	@override String get startupSection => 'Başlangıç Bölümü';
	@override String get showExploreTab => 'Keşfet sekmesini göster';
	@override String get showExploreTabDescription => 'Plex Keşfet ve bağlı takip hizmetlerinden gelen içeriklerle Keşfet sekmesini göster';
	@override String get liveTvDefaultFavorites => 'Canlı TV\'de Favorileri Varsayılan Yap';
	@override String get liveTvDefaultFavoritesDescription => 'Canlı TV açıldığında yalnızca favori kanalları göster';
	@override String get general => 'Genel';
	@override String get generalDescription => 'Dil, başlangıç ve pencere davranışı';
	@override String get languageAndRegion => 'Dil ve Bölge';
	@override String get startup => 'Başlangıç';
	@override String get display => 'Ekran';
	@override String get libraryAndCards => 'Kitaplık ve Kartlar';
	@override String get homeScreen => 'Ana Ekran';
	@override String get navigation => 'Gezinme';
	@override String get window => 'Pencere';
	@override String get liveTv => 'Canlı TV';
	@override String get player => 'Oynatıcı';
	@override String get videoAndDisplay => 'Video ve Ekran';
	@override String get audio => 'Ses';
	@override String get quality => 'Kalite';
	@override String get subtitles => 'Altyazılar';
	@override String get seekAndTiming => 'Sarılma ve Zamanlama';
	@override String get behavior => 'Davranış';
	@override String get gestures => 'Hareketler';
	@override String get gestureBrightnessSwipe => 'Parlaklık Kaydırması';
	@override String get gestureBrightnessSwipeDescription => 'Parlaklığı ayarlamak için sol kenarda yukarı veya aşağı kaydırın';
	@override String get gestureVolumeSwipe => 'Ses Kaydırması';
	@override String get gestureVolumeSwipeDescription => 'Sesi ayarlamak için sağ kenarda yukarı veya aşağı kaydırın';
	@override String get gesturePinchToZoom => 'Kıstırarak Yakınlaştır';
	@override String get gesturePinchToZoomDescription => 'Yakınlaştırmak veya uzaklaştırmak için videoyu kıstırın';
	@override String get rememberBrightnessLevel => 'Parlaklık Seviyesini Hatırla';
	@override String get rememberBrightnessLevelDescription => 'Oynatmayı son kaydırmayla ayarlanan parlaklıkta başlat';
	@override String get controls => 'Kontroller';
	@override String get rememberPlayerChanges => 'Oynatıcı değişikliklerini hatırla';
	@override String get rememberPlayerChangesDescription => 'Oynatma sırasında yapılan değişikliklerin kaydedilip yeniden uygulanacağı yer';
	@override String get scopePlaybackSpeed => 'Oynatma hızı';
	@override String get scopeShaderPreset => 'Gölgelendirici ön ayarı';
	@override String get scopeAspectRatio => 'En-boy oranı';
	@override String get scopeSyncOffsets => 'Ses ve altyazı senkronizasyonu';
	@override String get playerScopeOff => 'Kaydetme';
	@override String get playerScopeGlobal => 'Her yerde';
	@override String get playerScopeLibrary => 'Kitaplık başına';
	@override String get playerScopeTitle => 'Dizi veya film başına';
	@override String get exportDialogTitle => 'Luroka ayarlarını dışa aktar';
	@override String get velvetHourTheme => 'Kadife Saat';
	@override String get backdropBrightness => 'Arka plan parlaklığı';
	@override String get backdropBrightnessDescription => 'Ana sayfa ve içerik görselleri üzerindeki gölgeyi ayarlayın. Varsayılan değer %100’dür.';
	@override String get showEarlyNextEpisode => 'Bölüm bitmeden sonraki bölümü göster';
	@override String get showEarlyNextEpisodeDescription => 'Sonraki bölümü jenerik sırasında veya son 30 saniyede göster.';
}

// Path: themeEditor
class _Translations$themeEditor$tr extends Translations$themeEditor$en {
	_Translations$themeEditor$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get builtIn => 'Yerleşik';
	@override String get presets => 'Ön ayarlar';
	@override String get custom => 'Özel';
	@override String get customEmpty => 'Henüz oluşturulmadı';
	@override String get editCustom => 'Özel temayı düzenle';
	@override String get editCustomDescription => 'Her rengi kendiniz seçin';
	@override String get locked => 'Destekçiyle Kilidini Aç';
	@override String get savedLocked => 'Kaydedildi — Destekçiyle birlikte açılır';
	@override String get title => 'Özel Tema';
	@override String get startFrom => 'Şundan başla:';
	@override String get startFromDescription => 'Başka bir temadaki tüm renkleri kopyala';
	@override String get colors => 'Renkler';
	@override String get preview => 'Önizleme';
	@override late final _Translations$themeEditor$slots$tr slots = _Translations$themeEditor$slots$tr._(_root);
	@override String get opacity => 'Opaklık';
	@override String get hexHint => '#RRGGBB veya #AARRGGBB';
	@override String get fromOtherThemes => 'Diğer temalardan';
	@override String swatchLabel({required Object theme, required Object color}) => '${theme} ${color}';
	@override late final _Translations$themeEditor$contrast$tr contrast = _Translations$themeEditor$contrast$tr._(_root);
	@override String lowContrast({required Object pair, required Object ratio, required Object minimum}) => '${pair}: ${ratio}:1, önerilen ${minimum}:1\'in altında';
	@override String get discardTitle => 'Değişiklikler silinsin mi?';
	@override String get discardMessage => 'Kaydedilmemiş renk değişiklikleriniz kaybolacak.';
	@override String get discard => 'At';
	@override String previewCardTitle({required Object number}) => 'Bölüm ${number}';
	@override String previewCardSubtitle({required Object minutes}) => '${minutes} dakika kaldı';
	@override String get previewSwitch => 'Otomatik oynatma';
	@override String get previewMutedText => 'İkincil metin şu şekilde okunur';
}

// Path: seriesBrowser
class _Translations$seriesBrowser$tr extends Translations$seriesBrowser$en {
	_Translations$seriesBrowser$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get oneEpisode => '1 bölüm';
	@override String watchedCount({required Object count}) => '${count} izledi';
	@override String episodeCount({required Object count}) => '${count} bölümleri';
	@override String episodesFor({required Object season}) => '${season} · Bölümler';
	@override String get enterHint => 'Seçin: açık sezon · ↓: bölümler';
}

// Path: titlePage
class _Translations$titlePage$tr extends Translations$titlePage$en {
	_Translations$titlePage$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get genre => 'Tür';
	@override String remaining({required Object time}) => '${time} kaldı';
	@override String continueEpisode({required Object season, required Object episode}) => 'devam et S${season} E${episode}';
	@override String get watchlist => 'İzleme listesi';
	@override String get more => 'Daha Fazla';
}

// Path: tvMenus
class _Translations$tvMenus$tr extends Translations$tvMenus$en {
	_Translations$tvMenus$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get appearanceDescription => 'Tema, ekran kenar boşlukları ve posterler';
}

// Path: lurokaPlayer
class _Translations$lurokaPlayer$tr extends Translations$lurokaPlayer$en {
	_Translations$lurokaPlayer$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Oynatıcı ayarları';
	@override String get watch => 'İzle';
	@override String get watchDescription => 'Hızı ayarlayın, yavaşlayın ve sonra ne oynanacağına karar verin.';
	@override String get picture => 'Resim ayarları';
	@override String get pictureDescription => 'Yakınlaştırma, HDR ve video işleme';
	@override String get sound => 'Ses ve altyazılar';
	@override String get audioSettings => 'Ses ayarları';
	@override String get soundDescription => 'Zamanlama, ses seviyesi ve ses çıkışı';
	@override String get chooseTracks => 'Dilleri ve altyazı parçalarını seçin';
	@override String get tools => 'Gelişmiş';
	@override String get toolsDescription => 'Oynatma bilgileri ve teşhisler';
	@override String get preferences => 'Oynatma tercihleri';
	@override String get preferencesDescription => 'Sizin sinemanız, varsayılanlarınız. Ses ve altyazılarla başlayın, ardından akışa ve ekranınıza ince ayar yapın.';
	@override String get streamPreferences => 'Akış kalitesi';
	@override String get displayPreferences => 'Ekran';
	@override String get enginePreferences => 'Gelişmiş oynatıcı seçenekleri';
	@override String get seekPreferences => 'Aranıyor';
	@override String get watchPreferences => 'Otomatik oynatma ve atlama';
	@override String get rememberPreferences => 'Tercihleri hatırla';
}

// Path: lurokaSettings
class _Translations$lurokaSettings$tr extends Translations$lurokaSettings$en {
	_Translations$lurokaSettings$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get quickSetup => 'Hızlı kurulum';
	@override String get quickSetupDescription => 'Temel bilgilerle başlayın: TV\'de daha sorunsuz gezinme, rahat ekran yerleşimi, Ana sayfa düzeniniz ve oynatma tercihleri.';
	@override String get experience => 'Deneyiminiz';
	@override String get experienceDescription => 'Luroka\'nun kendinizi iyi hissetmesini sağlayın: görünüm, diller, oynatma, kitaplıklar ve ekran süresi.';
	@override String get remoteHint => '↑ ↓ Kategorilere göz atın · → / Açık seçenekleri seçin · ← Kategorilere geri dönün';
}

// Path: playerChrome
class _Translations$playerChrome$tr extends Translations$playerChrome$en {
	_Translations$playerChrome$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get browse => 'Bölümler ve sıra';
	@override String get backToPlayback => 'Oynatmaya geri dön';
	@override String get nowPlaying => 'ŞİMDİ OYNANIYOR';
	@override String get options => 'OYUNCU SEÇENEKLERİ';
}

// Path: tvLayout
class _Translations$tvLayout$tr extends Translations$tvLayout$en {
	_Translations$tvLayout$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get screenMargins => 'TV ekranı kenar boşlukları';
	@override String get screenMarginsDescription => 'TV\'niz resmin bir kısmını kesiyorsa uygulamanın kenarlarını küçültün';
	@override String get screenMarginsDefault => '%0 (varsayılan)';
}

// Path: studios
class _Translations$studios$tr extends Translations$studios$en {
	_Translations$studios$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String exploreStudio({required Object name}) => '${name} içeriklerini keşfet';
	@override String get browseStudio => 'Stüdyoya göz at';
	@override String get checkingCopies => 'Diğer kitaplıklar kontrol ediliyor... Dilediğiniz zaman bilinen bir kopyayı seçin.';
	@override String get incompleteCopies => 'Bazı kütüphaneler kontrol edilemedi. Bilinen bir kopyayı seçin veya iptal edip yeniden deneyin.';
	@override String get partialFavorites => 'Bazı favoriler yüklenemedi. Yeniden denemek için Yenile\'yi seçin.';
	@override String get copyLookupFailedTitle => 'Tüm kopyalar kontrol edilemedi';
	@override String get copyLookupFailedMessage => 'Bazı kütüphaneler yanıt vermedi. Halihazırda bulunan kopyalardan birini açabilir veya iptal edip tekrar deneyebilirsiniz.';
	@override String get openKnownCopies => 'Bilinen kopyaları göster';
	@override String get browseAll => 'Tümüne göz at';
	@override String titleCount({required Object count}) => '${count} başlıkları';
	@override String get topRated => 'En çok oy alan';
	@override String get mostWatched => 'Kütüphanenizde en çok izlenenler';
	@override String get collection => 'STÜDYO KOLEKSİYONU';
	@override String loadedTitles({required Object count}) => '${count} başlıkları yüklendi';
	@override String get sort => 'Başlıkları sırala';
	@override String get sortTitleAscending => 'Başlık A’dan Z’ye';
	@override String get sortTitleDescending => 'Başlık Z-A';
	@override String get sortNewest => 'En yeni sürüm';
	@override String get sortOldest => 'En eski sürüm';
	@override String get sortAdded => 'Son eklenen';
	@override String get sortEpisodeAdded => 'Son eklenen bölüm';
	@override String get sortRating => 'En yüksek puan';
	@override String get title => 'Studio\'ya göre göz at';
	@override String get all => 'Hepsi';
	@override String get movies => 'Filmler';
	@override String get shows => 'TV Programları';
	@override String get loadMore => 'Daha fazla başlık yükle';
	@override String get empty => 'Şu anda görünen kitaplıklarınızda eşleşen başlık yok.';
	@override String get retry => 'Daha fazla başlık yüklenemedi; yeniden denemek için seçin';
	@override String get description => 'Kitaplıklarınızdaki bu stüdyodaki filmleri ve şovları keşfedin.';
}

// Path: dashboard
class _Translations$dashboard$tr extends Translations$dashboard$en {
	_Translations$dashboard$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get previousFeature => 'Önceki öne çıkan başlık';
	@override String get nextFeature => 'Sonraki öne çıkan başlık';
	@override String get cinemaHome => 'ANA SAYFA';
	@override String get episodeFallback => 'TV bölümü';
	@override String timeLeft({required Object minutes}) => '${minutes} dakika kaldı';
	@override String timeLeftHours({required Object hours, required Object minutes}) => '${hours} sa ${minutes} dk kaldı';
	@override String get spoilerHidden => 'Bölüm ayrıntıları spoiler tercihinize göre gizlenmiştir.';
	@override String get synopsisUnavailable => 'Bu başlık hakkında daha fazlasını görmek için Ayrıntılar\'ı açın.';
	@override String get yourSpace => 'SİZİN ALANINIZ';
	@override String get title => 'Senin sineman.';
	@override String get subtitle => 'Bir hikaye seçin veya bir sonrakini bulun.';
	@override String get featured => 'LUROKA\'NIN SEÇİMİ';
	@override String get jumpBackIn => 'İzlemeye devam et';
	@override String episodeLabel({required Object season, required Object episode}) => 'S${season} · E${episode}';
	@override String get anotherPick => 'Başka bir seçim';
	@override String get exploreSeries => 'Seriyi keşfedin';
	@override String get showFeatured => 'Ana Sayfa Gündemi';
	@override String get showFeaturedDescription => 'Öne çıkan filmleri ve programları Ana Sayfanın üst kısmında gösterin.';
}

// Path: lurokaCatalog
class _Translations$lurokaCatalog$tr extends Translations$lurokaCatalog$en {
	_Translations$lurokaCatalog$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get aboutPerson => 'mercek altında';
	@override String get biographyUnavailable => 'Bu sunucuda biyografi mevcut değil.';
	@override String get filmography => 'Kitaplıklarınızdaki filmler ve programlar';
	@override String get recommended => 'Önerilenler';
	@override String get browse => 'Tüm başlıklar';
	@override String get collections => 'Koleksiyonlar';
	@override String get browseHint => 'Kataloğunuzu keşfedin. Seçimi filtreler ve sıralamayla şekillendirin.';
	@override String get recommendedHint => 'Bir sonraki hikayenizi bulun';
	@override String get details => 'Hikayenin arkasında';
}

// Path: referenceDetails
class _Translations$referenceDetails$tr extends Translations$referenceDetails$en {
	_Translations$referenceDetails$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get oneEpisodeLeft => '1 bölüm kaldı';
	@override String get playAll => 'Tümünü oynat';
	@override String get present => 'Mevcut';
	@override String get continuing => 'Devam ediyor';
	@override String get upNext => 'Sıradaki';
	@override String episodesLeft({required Object count}) => '${count} kalan bölümler';
}

// Path: lurokaThemes
class _Translations$lurokaThemes$tr extends Translations$lurokaThemes$en {
	_Translations$lurokaThemes$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get patina => 'Patina';
	@override String get afterimage => 'Ardıl görüntü';
	@override String get letterpress => 'Tipo baskı';
	@override String get title => 'Luroka sinema paletleri';
	@override String get coral => 'Mercan';
	@override String get ocean => 'Okyanus';
	@override String get jade => 'Yeşim';
	@override String get amethyst => 'Ametist';
	@override String get silverScreen => 'Gümüş perde';
	@override String get blackCherry => 'Kara kiraz';
	@override String get darkThemes => 'Hava karardıktan sonra';
	@override String get lightThemes => 'Gün ışığı';
	@override String get moreThemes => 'Daha fazla tema';
	@override String get moreThemesDescription => 'Ek paletlere ve özel renklere göz atın';
	@override String get obsidian => 'Obsidyen';
	@override String get nocturne => 'Gece';
	@override String get burgundy => 'Burgundy';
	@override String get slate => 'Arduvaz';
	@override String get espresso => 'Espresso';
	@override String get pearl => 'İnci';
	@override String get linen => 'Keten';
	@override String get sunrise => 'Gündoğumu';
	@override String get coastal => 'Kıyı';
	@override String get latte => 'Latte';
	@override String get sage => 'Adaçayı';
	@override String get lavender => 'Lavanta';
}

// Path: customPerformance
class _Translations$customPerformance$tr extends Translations$customPerformance$en {
	_Translations$customPerformance$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Performans ve efektler';
	@override String get fireStickMode => 'Düşük güçlü cihaz modu';
	@override String get description => 'Azaltılmış efektler, statik arka planlar, 720p ile sınırlandırılmış çizimler ve 40 MiB görüntü önbelleği kullanın. Etkinleştirildiğinde bu, Görsel efektleri geçersiz kılar; bunu kapatmak Görsel efekt tercihinizi geri yükler.';
	@override String get detailsTitle => 'Performans ayrıntıları';
	@override String get details => 'Aktif efektler, görüntü önbellek sınırı ve tarama performansı ölçümleri';
	@override String get effectsTier => 'Aktif efekt katmanı';
	@override String get imageCache => 'Görüntü önbellek sınırı';
	@override String get measurement => 'Ölçüme göz atılıyor';
	@override String get measureInstructions => '20 saniyelik bir örnek başlatın, Ana Sayfa\'ya dönün ve uzaktan kumandayı kullanarak göz atın. Sonuçları görmek için buraya dönün. Karşılaştırmak için aynı işlemleri mod açık ve kapalıyken tekrarlayın. Bu, video kod çözücü performansını değil, Flutter UI çalışmasını ölçer.';
	@override String get startSample => '20 saniyelik örneği başlat';
	@override String get stopSample => 'Örneği şimdi bitir';
	@override String get sampling => 'Örnekleme — Ana sayfaya dönün ve göz atın. Sonuçlar burada tutulacaktır.';
	@override String get frames => 'Örneklenen kareler';
	@override String get slowFrames => 'Bütçeyi aşan çerçeveler';
	@override String get buildP95 => 'Kullanıcı arayüzü oluşturma süresi (95. yüzdelik dilim)';
	@override String get rasterP95 => 'Tarama süresi (95. yüzdelik dilim)';
	@override String get frameBudget => 'Kare başına bütçe';
	@override String get processMemory => 'Örnek sonunda uygulama işlem belleği';
	@override String get noFrames => 'İşlenmiş kareler yakalanmadı. Başka bir örnek başlatın ve uygulamaya göz atın.';
}

// Path: homeLayout
class _Translations$homeLayout$tr extends Translations$homeLayout$en {
	_Translations$homeLayout$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get upcomingRestoreHint => 'Diziyi daha sonra Ana Sayfayı Kişiselleştir bölümünden geri getirebilirsiniz.';
	@override String get hideUpcoming => 'Yaklaşan bölümlerden gizle';
	@override String get hiddenUpcoming => 'Yaklaşan bölümlerden gizlenen diziler';
	@override String get noHiddenUpcoming => 'Gizlenen dizi yok';
	@override String get manageStudios => 'Stüdyoları seçin ve sipariş edin';
	@override String get manageStudiosDescription => 'Bu profil için hangi stüdyoların görüneceğini seçin ve sırasını düzenleyin.';
	@override String get studioUnavailable => 'Ana Sayfa\'da yalnızca seçtiğiniz kitaplıklarda bulunan stüdyolar görünür.';
	@override String get showAllStudios => 'Tüm stüdyoları göster';
	@override String get hideAllStudios => 'Tüm stüdyoları gizle';
	@override String get reorderStudio => 'Stüdyo sırasını değiştir';
	@override String get tvSpotlightStyle => 'Vitrin stili';
	@override String get immersiveCinema => 'Sürükleyici sinema';
	@override String get livingSpotlight => 'Canlı vitrin';
	@override String get landscapeCards => 'Yatay';
	@override String get posterCards => 'Afişler';
	@override String get episodeThumbnails => 'İzlemeye Devam Et bölümündeki bölüm görüntüleri';
	@override String get episodeThumbnailsDescription => 'İzlemeye Devam Et ve Sıradaki\'de dizi veya sezon posterleri yerine bölüm görsellerini gösterin.';
	@override String get spotlightSource => 'Öne çıkan içerik kaynağı';
	@override String get spotlightSourceDescription => 'Sizin İçin seçeneği, favoriler ve kitaplık başlıklarıyla birlikte bu profilin bu cihazdaki görüntüleme etkinliğini kullanır.';
	@override String get spotlightForYou => 'Senin için';
	@override String get spotlightForYouDescription => 'Bu profilin bu cihazdaki görüntüleme etkinliğini kullanarak izlediklerinizin, favorilerinizin, yeni eklenenlerin ve trendlerin bir karışımı.';
	@override String get spotlightTrending => 'Trend olan';
	@override String get spotlightTrendingDescription => 'Kitaplıklarınızdaki popüler filmler ve programlar.';
	@override String get spotlightContinue => 'İzlemeye Devam Et';
	@override String get spotlightContinueDescription => 'Başladığınız başlıklar ve devam edebileceğiniz bölümler.';
	@override String get spotlightFavorites => 'Favorilerinizden';
	@override String get spotlightInspired => 'İzlemenizden ilham aldık';
	@override String get spotlightNextUp => 'Sonraki';
	@override String get title => 'Ana Sayfayı Kişiselleştir';
	@override String get description => 'Bu profilin satır sırasını ve görünürlüğünü seçin. Taşımak veya gizlemek için bir satırı seçin.';
	@override String get rows => 'Ana satırlar';
	@override String get progressLayout => 'İzlemeye Devam Edin ve Sıradakine Geçin';
	@override String get progressCombined => 'Tek sıra halinde birleştirildi';
	@override String get progressSeparate => 'Ayrı satırlar';
	@override String get progressDescription => 'Sunucu tarafından desteklendiğinde Sonraki Sırayı ayırın. Diğer sunucular bir arada kalır.';
	@override String get visible => 'Görünür';
	@override String get hidden => 'Gizli';
	@override String get showRow => 'Satırı göster';
	@override String get hideRow => 'Satırı gizle';
	@override String get moveUp => 'Yukarı taşı';
	@override String get moveRow => 'Satırı taşı';
	@override String get moveToTop => 'En üste taşı';
	@override String get moveToBottom => 'En alta taşı';
	@override String get undo => 'Geri al';
	@override String get serverArt => 'Sunucu görsellerini tercih et';
	@override String get minimal => 'Sade';
	@override String get addRow => 'Satır ekle';
	@override String get cardStyle => 'Kart stili';
	@override String get rowSearch => 'Satır ara';
	@override String get progressHelp => 'İzlemeye Devam Et, yarım kalan filmleri ve bölümleri gösterir. Sıradaki ise dizinin bir sonraki bölümünü gösterir. Birlikte veya iki ayrı satırda gösterin.';
	@override String windowDays({required Object count}) => '${count} gün';
	@override String get moveDown => 'Aşağı taşı';
	@override String get pinnedCollections => 'Sabitlenmiş koleksiyonlar';
	@override String get pinInstructions => 'Bir koleksiyonun menüsünü açın ve Ana Sayfaya Pin seçeneğini seçin. Kısayolunu kaldırmak için burada sabitlenmiş bir koleksiyon seçin.';
	@override String get pinCollection => 'Pin\'dan Ana Sayfaya';
	@override String get unpinCollection => 'Ana Sayfadaki sabitlemeyi kaldır';
	@override String get reset => 'Varsayılan satırları geri yükle';
	@override String get resetDescription => 'Orijinal satır sırası geri yüklensin ve bu profilin tüm satırları gösterilsin mi? Sabitlenen koleksiyonlarınız saklanacaktır.';
	@override String get saveFailed => 'Ev düzeniniz kaydedilemedi. Lütfen tekrar deneyin.';
	@override String get emptyHint => 'Satırlar gizlenmiş olabilir. Bunları tekrar göstermek için Kişiselleştir Ana Sayfası\'nı açın.';
	@override String get upcomingEpisodes => 'Yaklaşan bölümler';
	@override String get upcomingFavorites => 'Favoriler';
	@override String get upcomingWatched => 'Daha önce izlenenler';
	@override String get upcomingBoth => 'Favoriler ve daha önce izlenenler';
	@override String get upcomingWatchedFavorites => 'İzleme ilerlemesi olan favoriler';
	@override String get upcomingAll => 'Tüm diziler';
	@override String get upcomingOff => 'Kapalı';
	@override String airDate({required Object date}) => 'Yayın tarihi: ${date}';
	@override String get upcomingHint => 'Yaklaşan yayın tarihleri yalnızca bu satır etkinken arka planda kontrol edilir. Sonuçlar sınırlıdır ve sunucunuzda henüz bulunmayabilir.';
}

// Path: screenTime
class _Translations$screenTime$tr extends Translations$screenTime$en {
	_Translations$screenTime$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ekran Süresi';
	@override String get description => 'Bu profilde video izlerken harcanan süreyi görün';
	@override String get today => 'Bugün';
	@override String get thisWeek => 'Bu Hafta';
	@override String get thisMonth => 'Bu Ay';
	@override String get lessThanMinute => '< 1 dakika';
	@override String minutes({required Object count}) => '${count} dk.';
	@override String hours({required Object count}) => '${count} saat';
	@override String hoursMinutes({required Object hours, required Object minutes}) => '${hours} saat ${minutes} dk.';
}

// Path: activityStats
class _Translations$activityStats$tr extends Translations$activityStats$en {
	_Translations$activityStats$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'İstatistikleri görüntüleme';
	@override String get period => 'Dönem';
	@override String get last7Days => '7 gün';
	@override String get last30Days => '30 gün';
	@override String get last90Days => '90 gün';
	@override String get thisYear => 'Yıl';
	@override String get allTime => 'Hepsi';
	@override String get heroAllTime => 'Tüm zamanlar';
	@override String get heroDailyAverage => 'Günlük ortalama';
	@override String get consistency => 'Tutarlılık';
	@override String get currentStreak => 'Mevcut seri';
	@override String dayCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n,
		one: '${n} gün',
		other: '${n} gün',
	);
	@override String get longestStreak => 'En uzun seri';
	@override String get bestDay => 'En iyi gün';
	@override String get bestWeek => 'En iyi hafta';
	@override String get trendTitle => 'İzlenme süresi';
	@override String get trendToday => 'Bugün';
	@override String gapDetail({required Object stat, required Object range}) => '${stat}, ${range} üzerinde';
	@override String get patternsTitle => 'Desenleriniz';
	@override String mostlyKind({required Object kind}) => 'Çoğunlukla ${kind}';
	@override String get weekdayTitle => 'Hafta içi';
	@override String get hoursTitle => 'Günün saatine göre';
	@override String get amLabel => 'AM';
	@override String get pmLabel => 'PM';
	@override String get kindsTitle => 'Kategoriye göre';
	@override String get kindMovie => 'Filmler';
	@override String get kindTv => 'televizyon';
	@override String get kindLiveTv => 'Canlı TV';
	@override String get kindMusic => 'Müzik';
	@override String get kindOther => 'Diğer';
	@override String get topTitlesTitle => 'En çok izlenenler';
	@override String get sessionsTitle => 'Son oturumlar';
	@override String get recentViewingTitle => 'Son görüntüleme';
	@override String get recentViewingHint => 'Seçilen dönemde izlenen toplam süre. Tarihler en son görüntülemeyi gösterir.';
	@override String get showMore => 'Daha fazlasını göster';
	@override String get sessionNoTitle => 'Tanımlanamayan oynatma';
	@override String get emptyTitle => 'Henüz burada hiçbir şey yok';
	@override String get emptyBody => 'Bir şey izleyin ve istatistikleriniz burada artacaktır.';
	@override String get noDataInPeriod => 'Bu dönemde hiçbir oynatma kaydedilmedi.';
	@override String get patternsTab => 'İzleme alışkanlıkları';
	@override String get moviesFilter => 'Filmler';
	@override String get episodesFilter => 'Bölümler';
	@override String get datesFilter => 'Tarihler';
	@override String titlesPlayed({required Object count}) => '${count} içerik oynatıldı · bölümler ayrı sayılır';
	@override String get previousPeriod => 'Önceki dönem';
	@override String lifetimeSummary({required Object total, required Object average}) => 'Tüm zamanlar: ${total} · Günlük ortalama: ${average}';
	@override String get dailyAverage => 'Günlük ortalama';
	@override String get allKinds => 'Tümü';
	@override String get titlesPlayedLabel => 'Oynatılan içerikler';
	@override String get ledgerScope => 'Etkinlik, bu profilin yerel Luroka oynatma kayıtlarından alınır. Sunucu izleme geçmişi ve diğer uygulamalardaki oynatmalar dahil değildir.';
	@override String chartScale({required Object duration}) => 'Ölçek: 0 – ${duration}';
	@override String get gettingStarted => 'Etkinlik henüz başlıyor. İzleme alışkanlıkları birkaç etkin günün ardından görünecek.';
	@override String get history => 'Geçmiş';
	@override String get insufficientHistory => 'Yeterli geçmiş yok';
	@override String get monthlyRecap => 'Aylık özet';
	@override String get noMatches => 'Bu filtrelerle eşleşen izleme yok.';
	@override String get activeDays => 'Etkin günler';
	@override String get measurementHint => 'Süre, tamamlanan içerikleri değil kaydedilen oynatmayı yansıtır.';
	@override String get historyError => 'Geçmiş yüklenemedi. Lütfen tekrar deneyin.';
	@override String get watchedPeriod => 'Bu dönemde izlenen';
	@override String monthWatched({required Object duration}) => 'Bu ay ${duration} izlendi';
	@override String get drillDown => 'Bu tarihlerin etkinliğini görüntüle';
	@override String get searchHistory => 'İzleme geçmişinde ara';
	@override String get clearDates => 'Tarihleri temizle';
	@override String get playedHint => 'Bölümler ayrı sayılır. Oynatma süresi tamamlanma anlamına gelmez.';
	@override String get allHistory => 'Tüm geçmişi görüntüle';
	@override String get overview => 'Genel bakış';
}

// Path: search
class _Translations$search$tr extends Translations$search$en {
	_Translations$search$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get bestMatch => 'En iyi eşleşme';
	@override String get voice => 'Sesli arama';
	@override String get hint => 'Film, dizi, müzik ara...';
	@override String get tryDifferentTerm => 'Farklı bir arama terimi deneyin';
	@override String get searchYourMedia => 'Medyanızda arayın';
	@override String get enterTitleActorOrKeyword => 'Başlık, oyuncu veya anahtar kelime girin';
	@override String get people => 'İnsanlar';
	@override String get recentSearches => 'Son aramalar';
	@override String get clearHistory => 'Geçmişi temizle';
}

// Path: hotkeys
class _Translations$hotkeys$tr extends Translations$hotkeys$en {
	_Translations$hotkeys$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String setShortcutFor({required Object actionName}) => '${actionName} için Kısayol Ayarla';
	@override String get clearShortcut => 'Kısayolu temizle';
	@override String get noShortcutSet => 'Kısayol ayarlanmadı';
	@override String get currentShortcut => 'Mevcut kısayol:';
	@override String get pressToRecord => 'Kısayol kaydetmek için seçin';
	@override String get recordingShortcut => 'Şimdi kısayol tuşuna basın';
	@override late final _Translations$hotkeys$actions$tr actions = _Translations$hotkeys$actions$tr._(_root);
}

// Path: fileInfo
class _Translations$fileInfo$tr extends Translations$fileInfo$en {
	_Translations$fileInfo$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Dosya Bilgisi';
	@override String get overview => 'Genel Bakış';
	@override String get video => 'Video';
	@override String get audio => 'Ses';
	@override String get subtitles => 'Altyazılar';
	@override String get images => 'Gömülü Görseller';
	@override String get dataStreams => 'Veri Akışları';
	@override String get lyrics => 'Şarkı Sözleri';
	@override String get file => 'Dosya';
	@override String get attachments => 'Ekler';
	@override String get delivery => 'Teslimat';
	@override String versionCounter({required Object index, required Object count}) => 'Sürüm ${index} / ${count}';
	@override String fileCounter({required Object index, required Object count}) => 'Dosya ${index} / ${count}';
	@override String get noStreams => 'Sunucu bu dosya için hiçbir akış bildirmedi.';
	@override String get copyPath => 'Yolu Kopyala';
	@override String get pathCopied => 'Dosya yolu kopyalandı';
	@override String get codec => 'Kodek';
	@override String get codecTag => 'Codec Etiketi';
	@override String get resolution => 'Çözünürlük';
	@override String get codedResolution => 'Kodlanmış Çözünürlük';
	@override String get bitrate => 'Bit Hızı (Bitrate)';
	@override String get frameRate => 'Kare Hızı';
	@override String get rotation => 'Döndürme';
	@override String get comment => 'Yorum';
	@override String get audioDescription => 'Sesli Betimleme';
	@override String get headerCompression => 'Başlık Sıkıştırması';
	@override String get sidecarFile => 'Yan Dosya';
	@override String get transportTimestamp => 'İletim Zaman Damgası';
	@override String get displayOffset => 'Görüntü Ofseti';
	@override String get previewFailureCode => 'Önizleme Hata Kodu';
	@override String get previewRetries => 'Önizleme Denemeleri';
	@override String get aspectRatio => 'En Boy Oranı';
	@override String get pixelAspectRatio => 'Piksel En Boy Oranı';
	@override String get profile => 'Profil';
	@override String get level => 'Seviye';
	@override String get bitDepth => 'Bit Derinliği';
	@override String get pixelFormat => 'Piksel Biçimi';
	@override String get colorSpace => 'Renk Alanı';
	@override String get colorRange => 'Renk Aralığı';
	@override String get colorPrimaries => 'Ana Renkler';
	@override String get colorTransfer => 'Renk Aktarımı';
	@override String get chromaSubsampling => 'Renk Alt Örneklemesi';
	@override String get chromaLocation => 'Chroma Konumu';
	@override String get scanType => 'Tarama Türü';
	@override String get interlaced => 'Geçmeli';
	@override String get anamorphic => 'Anamorfik';
	@override String get referenceFrames => 'Referans Kareler';
	@override String get dynamicRange => 'Dinamik Aralık';
	@override String get dolbyVision => 'Dolby Vision';
	@override String get dolbyVisionLevel => 'Dolby Vision Seviyesi';
	@override String get dolbyVisionVersion => 'Dolby Vision Sürümü';
	@override String get dolbyVisionLayers => 'Dolby Vision Katmanları';
	@override String get baseLayerCompatibility => 'Temel Katman Uyumluluğu';
	@override String get avcBitstream => 'AVC Bit Akışı';
	@override String get nalLengthSize => 'NAL Uzunluk Boyutu';
	@override String get scalingMatrix => 'Özel Ölçekleme Matrisi';
	@override String get streamIdentifier => 'Akış Tanımlayıcısı';
	@override String get streamIndex => 'Akış Dizini';
	@override String get streamId => 'Akış Kimliği';
	@override String get language => 'Dil';
	@override String get languageCode => 'Dil Kodu';
	@override String get streamTitle => 'Parça Başlığı';
	@override String get channels => 'Kanallar';
	@override String get sampleRate => 'Örnekleme Hızı';
	@override String get spatialAudio => 'Uzamsal Ses';
	@override String get textBased => 'Metin Tabanlı';
	@override String get subtitleFormat => 'Yan Dosya Biçimi';
	@override String get provider => 'Sağlayıcı';
	@override String get matchScore => 'Eşleşme Puanı';
	@override String get externalDelivery => 'Ayrı Olarak Sunulabilir';
	@override String get sidecarPath => 'Yan Dosya Yolu';
	@override String get sourceStream => 'Kopyalandığı Yer';
	@override String get temporary => 'Geçici';
	@override String get timeBase => 'Zaman Tabanı';
	@override String get overallBitrate => 'Genel Bit Hızı';
	@override String get path => 'Yol';
	@override String get fileName => 'Dosya Adı';
	@override String get size => 'Boyut';
	@override String get totalSize => 'Toplam Boyut';
	@override String get container => 'Kapsayıcı';
	@override String get duration => 'Süre';
	@override String get previewThumbnails => 'Önizleme Küçük Resimleri';
	@override String get previewIndex => 'Önizleme Dizini';
	@override String get packetLength => 'Paket Uzunluğu';
	@override String get filePresent => 'Dosya Mevcut';
	@override String get fileReadable => 'Sunucu Tarafından Okunabilir';
	@override String get streamPath => 'Akış Yolu';
	@override String get optimizedForStreaming => 'Akış İçin Optimize Edilmiş';
	@override String get has64bitOffsets => '64-bit Ofsetler';
	@override String get protocol => 'Protokol';
	@override String get mediaType => 'Medya Türü';
	@override String get sourceKind => 'Kaynak Türü';
	@override String get optimizedVersion => 'Optimize Edilmiş Sürüm';
	@override String get optimizationTarget => 'Optimizasyon Hedefi';
	@override String get deletedAt => 'Silindi';
	@override String get remoteSource => 'Uzak Kaynak';
	@override String get infiniteStream => 'Sonsuz Akış';
	@override String get directPlay => 'Doğrudan Oynatma';
	@override String get directStream => 'Doğrudan Akış';
	@override String get transcoding => 'Kod Dönüştürme';
	@override String get etag => 'ETag';
	@override String get versionId => 'Sürüm Kimliği';
	@override String get fileId => 'Dosya Kimliği';
	@override String get defaultAudioTrack => 'Varsayılan Ses Parçası';
	@override String get defaultSubtitleTrack => 'Varsayılan Altyazı Parçası';
	@override String get subtitlesOff => 'Kapalı';
	@override String get flagDefault => 'Varsayılan';
	@override String get flagForced => 'Zorunlu';
	@override String get flagSelected => 'Seçili';
	@override String get flagExternal => 'Harici';
	@override String get flagHearingImpaired => 'İşitme Engelliler İçin';
	@override String get flagDub => 'Dublaj';
	@override String get flagOriginal => 'Orijinal';
	@override String get channelsMono => 'Mono';
	@override String dolbyVisionProfile({required Object profile}) => 'Profil ${profile}';
}

// Path: mediaMenu
class _Translations$mediaMenu$tr extends Translations$mediaMenu$en {
	_Translations$mediaMenu$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get markAsWatched => 'İzlendi Olarak İşaretle';
	@override String get markAsUnwatched => 'İzlenmedi Olarak İşaretle';
	@override String get clearProgress => 'İlerlemeyi temizle';
	@override String get removeFromContinueWatching => 'İzlemeye Devam Et\'ten Kaldır';
	@override String get viewDetails => 'Detayları görüntüle';
	@override String get goToSeries => 'Diziye git';
	@override String get shufflePlay => 'Karışık Oynat';
	@override String get shuffleNotAvailableOffline => 'Karışık oynatma çevrimdışıyken kullanılamaz';
	@override String get fileInfo => 'Dosya Bilgisi';
	@override String get deleteEpisodeFromServer => 'Bölümü sunucudan sil';
	@override String get deleteSeasonFromServer => 'Sezonu sunucudan sil';
	@override String get deleteShowFromServer => 'Diziyi sunucudan sil';
	@override String get deleteMovieFromServer => 'Filmi sunucudan sil';
	@override String get deleteEpisodeTitle => 'Bu bölüm silinsin mi?';
	@override String get deleteSeasonTitle => 'Bu sezon silinsin mi?';
	@override String get deleteShowTitle => 'Bu dizi silinsin mi?';
	@override String get deleteMovieTitle => 'Bu film silinsin mi?';
	@override String get deleteEpisodeConfirm => 'Bölümü Sil';
	@override String get deleteSeasonConfirm => 'Sezonu Sil';
	@override String get deleteShowConfirm => 'Diziyi Sil';
	@override String get deleteMovieConfirm => 'Filmi Sil';
	@override String get deleteAnyway => 'Yine de Sil';
	@override String confirmDeleteTarget({required Object title}) => '${title} sunucunuzdan kalıcı olarak silinsin mi?';
	@override String get deleteMultipleWarning => 'Bu işlem tüm bölümleri ve dosyalarını içerir.';
	@override String deleteEpisodeCountWarning({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n,
		one: 'Bu, içindeki ${n} bölümü ve dosyasını siler.',
		other: 'Bu, içindeki ${n} bölümü ve dosyalarını siler.',
	);
	@override String deleteMultiPartWarning({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n,
		one: 'Bu öge ${n} dosya olarak saklanıyor ve silinecek.',
		other: 'Bu öge ${n} dosyaya bölünmüş olarak saklanıyor ve hepsi silinecek.',
	);
	@override String deleteSharedFileHeading({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n,
		one: '${n} başka bölüm aynı dosyada saklanıyor ve o da silinecek:',
		other: '${n} başka bölüm aynı dosyada saklanıyor ve onlar da silinecek:',
	);
	@override String get deleteScopeUnverifiedProbeFailed => 'Luroka bunun hangi dosyaları sileceğini kontrol edemedi, bu yüzden yukarıda adı geçen ögeden daha fazlasını silebilir. İptal edip tekrar deneyin veya yine de silin.';
	@override String get deleteScopeUnverifiedNoFileInfo => 'Sunucunuz bu öge için dosya ayrıntıları sağlamadı, bu yüzden Luroka bunun hangi dosyaları sileceğini kontrol edemiyor. Yukarıda adı geçen ögeden daha fazlasını silebilir.';
	@override String get mediaDeletedSuccessfully => 'Medya ögesi başarıyla silindi';
	@override String get mediaFailedToDelete => 'Medya ögesi silinemedi';
	@override String get rate => 'Oyla';
	@override String get playFromBeginning => 'Baştan Oynat';
	@override String get playVersion => 'Sürümü Oynat...';
	@override String get removeFromNextUp => 'Sıradakilerden kaldır';
}

// Path: rateSheet
class _Translations$rateSheet$tr extends Translations$rateSheet$en {
	_Translations$rateSheet$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Oyla';
	@override String get server => 'Sunucu';
	@override String get favorite => 'Favori';
	@override String get favorited => 'Favorilere Eklendi';
	@override String get saved => 'Kaydedildi';
	@override String get notAvailable => 'Eşleşme bulunamadı';
	@override String get noConnectedServices => 'Orada oylamak için Ayarlar\'dan bir servis bağlayın.';
	@override String get addFavorite => 'Favorilere ekle';
	@override String get removeFavorite => 'Favorilerden çıkar';
}

// Path: accessibility
class _Translations$accessibility$tr extends Translations$accessibility$en {
	_Translations$accessibility$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String mediaCardMovie({required Object title}) => '${title}, film';
	@override String mediaCardShow({required Object title}) => '${title}, TV dizisi';
	@override String mediaCardEpisode({required Object title, required Object episodeInfo}) => '${title}, ${episodeInfo}';
	@override String mediaCardSeason({required Object title, required Object seasonInfo}) => '${title}, ${seasonInfo}';
	@override String get mediaCardWatched => 'izlendi';
	@override String mediaCardPartiallyWatched({required Object percent}) => '%${percent} izlendi';
	@override String get mediaCardUnwatched => 'izlenmedi';
	@override String get tapToPlay => 'Oynatmak için dokunun';
	@override String get decrease => 'Azalt';
	@override String get increase => 'Artır';
	@override String decreaseValue({required Object label}) => '${label} değerini azalt';
	@override String increaseValue({required Object label}) => '${label} değerini artır';
	@override String get hue => 'Renk Tonu';
	@override String get saturation => 'Doygunluk';
	@override String get brightness => 'Parlaklık';
	@override String get hexColor => 'Hex rengi';
	@override String get expandText => 'Metni genişlet';
	@override String get collapseText => 'Metni daralt';
	@override String get alphabetNavigation => 'Alfabe gezinmesi';
	@override String get alphabetScrollHint => 'Harfe göre gitmek için yukarı veya aşağı kaydırın';
	@override String rowColumnPosition({required Object row, required Object rowCount, required Object column, required Object columnCount}) => 'Satır ${row} / ${rowCount}, sütun ${column} / ${columnCount}';
	@override String rowPosition({required Object row, required Object rowCount}) => 'Satır ${row} / ${rowCount}';
	@override String get autoScrollPlay => 'Otomatik kaydırmayı başlat';
	@override String get autoScrollPause => 'Otomatik kaydırmayı duraklat';
	@override String get hueShort => 'H';
	@override String get saturationShort => 'S';
	@override String get valueShort => 'V';
}

// Path: tooltips
class _Translations$tooltips$tr extends Translations$tooltips$en {
	_Translations$tooltips$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get shufflePlay => 'Karışık oynat';
	@override String get playTrailer => 'Fragmanı oynat';
	@override String get markAsWatched => 'İzlendi olarak işaretle';
	@override String get markAsUnwatched => 'İzlenmedi olarak işaretle';
}

// Path: audioTracks
class _Translations$audioTracks$tr extends Translations$audioTracks$en {
	_Translations$audioTracks$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String track({required Object n}) => 'Ses Parçası ${n}';
}

// Path: videoControls
class _Translations$videoControls$tr extends Translations$videoControls$en {
	_Translations$videoControls$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get audioLabel => 'Ses';
	@override String get subtitlesLabel => 'Altyazı';
	@override String addTime({required Object amount, required Object unit}) => '+${amount}${unit}';
	@override String get letterbox => 'Geniş Ekran (Letterbox)';
	@override String get fillScreen => 'Ekrana Doldur';
	@override String get stretch => 'Uzat';
	@override String get lockRotation => 'Döndürmeyi kilitle';
	@override String get unlockRotation => 'Döndürme kilidini aç';
	@override String get timerActive => 'Zamanlayıcı Aktif';
	@override String playbackWillPauseIn({required Object duration}) => 'Oynatma ${duration} sonra duraklatılacak';
	@override String get sleepTimerEndOfVideo => 'Mevcut videonun sonu';
	@override String get sleepTimerStopAtHeader => 'Durma zamanı';
	@override String get sleepTimerDurationHeader => 'Zamanlayıcı';
	@override String get playbackWillPauseAtEnd => 'Oynatma bu videonun sonunda duraklatılacak';
	@override String get stillWatching => 'Hâlâ izliyor musunuz?';
	@override String pausingIn({required Object seconds}) => '${seconds}sn içinde duraklatılıyor';
	@override String get continueWatching => 'Devam Et';
	@override String get autoPlayNext => 'Sonrakini Otomatik Oynat';
	@override String get playNext => 'Sonrakini Oynat';
	@override String get playButton => 'Oynat';
	@override String get pauseButton => 'Duraklat';
	@override String get playbackPaused => 'Duraklatıldı';
	@override String get playbackResumed => 'Oynatılıyor';
	@override String get loadingVideo => 'Video yükleniyor';
	@override String get showPlaybackControls => 'Oynatma kontrollerini göster';
	@override String get hidePlaybackControls => 'Oynatma kontrollerini gizle';
	@override String seekBackwardButton({required Object seconds}) => '${seconds} saniye geri sar';
	@override String seekForwardButton({required Object seconds}) => '${seconds} saniye ileri sar';
	@override String get previousButton => 'Önceki bölüm';
	@override String get nextButton => 'Sonraki bölüm';
	@override String get previousChapterButton => 'Önceki kısım';
	@override String get nextChapterButton => 'Sonraki kısım';
	@override String get muteButton => 'Sesi Kıs';
	@override String get unmuteButton => 'Sesi Aç';
	@override String get settingsButton => 'Oynatma Ayarları';
	@override String get infoButton => 'Bilgi';
	@override String get tracksButton => 'Ses ve Altyazı';
	@override String get chaptersButton => 'Kısımlar';
	@override String get versionQualityButton => 'Sürüm ve Kalite';
	@override String get versionColumnHeader => 'Sürüm';
	@override String get qualityColumnHeader => 'Kalite';
	@override String get qualityOriginal => 'Orijinal';
	@override String qualityPresetLabel({required Object resolution, required Object bitrate}) => '${resolution}p ${bitrate} Mbps';
	@override String qualityBitrateLabel({required Object bitrate}) => '${bitrate} Mbps';
	@override String get subtitleOptions => 'Altyazı seçenekleri';
	@override String get transcodeUnavailableFallback => 'Kod dönüştürme kullanılamıyor — orijinal kalitede oynatılıyor';
	@override String get subtitleUnavailableFallback => 'Seçilen altyazı yüklenemedi — altyazısız devam ediliyor';
	@override String get pipButton => 'Pencere İçinde Pencere modu';
	@override String get aspectRatioButton => 'En boy oranı';
	@override String get ambientLighting => 'Ortam aydınlatması';
	@override String get fullscreenButton => 'Tam ekrana geç';
	@override String get exitFullscreenButton => 'Tam ekrandan çık';
	@override String get alwaysOnTopButton => 'Her zaman üstte';
	@override String get rotationLockButton => 'Döndürme kilidi';
	@override String get lockScreen => 'Ekranı kilitle';
	@override String get screenLockButton => 'Ekran kilidi';
	@override String get longPressToUnlock => 'Kilidi açmak için uzun basın';
	@override String get timelineSlider => 'Video zaman çubuğu';
	@override String get volumeSlider => 'Ses seviyesi';
	@override String endsAt({required Object time}) => 'Bitiş saati: ${time}';
	@override String get pipActive => 'Pencere İçinde Pencere modunda oynatılıyor';
	@override String get pipFailed => 'Pencere içinde pencere modu başlatılamadı';
	@override String get screenshotSaved => 'Ekran görüntüsü kaydedildi';
	@override String get screenshotFailed => 'Ekran görüntüsü alınamadı';
	@override String zoomPercent({required Object percent}) => 'Yakınlaştırma %${percent}';
	@override String volumePercent({required Object percent}) => 'Ses %${percent}';
	@override late final _Translations$videoControls$pipErrors$tr pipErrors = _Translations$videoControls$pipErrors$tr._(_root);
	@override String get chapters => 'Kısımlar';
	@override String get noChaptersAvailable => 'Kısım bulunmuyor';
	@override String get queue => 'Kuyruk';
	@override String get noQueueItems => 'Kuyrukta öge yok';
	@override String get noAudioDevicesAvailable => 'Kullanılabilir ses cihazı yok';
	@override String get searchSubtitles => 'Altyazı Ara';
	@override String get language => 'Dil';
	@override String get noSubtitlesFound => 'Altyazı bulunamadı';
	@override String get subtitleDownloaded => 'Altyazı indirildi';
	@override String get subtitleDownloadedNotApplied => 'Altyazı indirildi ancak seçilemedi';
	@override String get subtitleDownloadFailed => 'Altyazı indirilemedi';
	@override String get searchLanguages => 'Dillerde ara...';
	@override String get skipIntro => 'İntroyu atla';
	@override String get skipCredits => 'Jeneriği atla';
	@override String get nextEpisode => 'Sonraki bölüm';
	@override String subtitleTrack({required Object n}) => 'Parça ${n}';
	@override String subtitleFile({required Object name}) => 'Altyazı ${name}';
	@override String forcedTrack({required Object label}) => '${label} (Zorunlu)';
	@override String get osdSubtitlesOff => 'Altyazı: Kapalı';
	@override String osdSubtitles({required Object track}) => 'Altyazı: ${track}';
	@override String osdAudio({required Object track}) => 'Ses: ${track}';
}

// Path: messages
class _Translations$messages$tr extends Translations$messages$en {
	_Translations$messages$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get markedAsWatched => 'İzlendi olarak işaretlendi';
	@override String get markedAsUnwatched => 'İzlenmedi olarak işaretlendi';
	@override String get markedAsWatchedOffline => 'İzlendi olarak işaretlendi (çevrimiçi olunca senkronize edilecek)';
	@override String get markedAsUnwatchedOffline => 'İzlenmedi olarak işaretlendi (çevrimiçi olunca senkronize edilecek)';
	@override String autoRemovedWatchedDownload({required Object title}) => 'Otomatik kaldırıldı: ${title}';
	@override String autoRemovedWatchedDownloads({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n,
		one: 'İzlenen ${n} indirme otomatik kaldırıldı',
		other: 'İzlenen ${n} indirme otomatik kaldırıldı',
	);
	@override String get removedFromContinueWatching => 'İzlemeye Devam Et\'ten kaldırıldı';
	@override String errorLoading({required Object error}) => 'Hata: ${error}';
	@override String get searchPartialResults => 'Bazı medya sunucularında arama yapılamadı. Kullanılabilir sonuçlar gösteriliyor.';
	@override String get streamInterrupted => 'Akış kesintiye uğradı. Tekrar denemek için oynatın veya sarın.';
	@override String get liveStreamInterrupted => 'Canlı akış kesintiye uğradı. Tekrar denemek için oynatın.';
	@override String get fileInfoNotAvailable => 'Dosya bilgisi mevcut değil';
	@override String get playbackAuthenticationRequired => 'Bu ögeyi oynatmak için medya sunucusuna tekrar giriş yapın.';
	@override String get playbackServerUnavailable => 'Medya sunucusu kullanılabilir değil. Daha sonra tekrar deneyin.';
	@override String get playbackDataInvalid => 'Sunucu geçersiz oynatma bilgisi döndürdü.';
	@override String get playbackCancelled => 'Oynatma iptal edildi.';
	@override String get playbackFailed => 'Oynatma başlatılamadı.';
	@override String playbackFailedDetail({required Object error}) => 'Oynatma başlatılamadı: ${error}';
	@override String get audioOutputFailed => 'Ses çıkışı yanıt vermeyi durdurdu. TV\'nin veya alıcının ses bağlantısını kontrol edin; diğer uygulamalarda da ses yoksa cihazı yeniden başlatın.';
	@override String get mediaUnavailable => 'Bu içerik artık mevcut değil.';
	@override String errorLoadingFileInfo({required Object error}) => 'Dosya bilgisi yüklenirken hata: ${error}';
	@override String get errorLoadingSeries => 'Dizi yüklenirken hata';
	@override String get musicNotSupported => 'Müzik oynatma henüz desteklenmiyor';
	@override String get noDescriptionAvailable => 'Açıklama mevcut değil';
	@override String get noProfilesAvailable => 'Profil bulunmuyor';
	@override String get contactAdminForProfiles => 'Profil eklemek için sunucu yöneticinizle iletişime geçin';
	@override String get unableToDetermineLibrarySection => 'Bu öge için kitaplık bölümü belirlenemedi';
	@override String get logsCleared => 'Günlükler temizlendi';
	@override String get logsCopied => 'Günlükler panoya kopyalandı';
	@override String get noLogsAvailable => 'Günlük yok';
	@override String libraryScanning({required Object title}) => '"${title}" taranıyor...';
	@override String libraryScanStarted({required Object title}) => '"${title}" için kitaplık taraması başladı';
	@override String libraryScanFailed({required Object error}) => 'Kitaplık taranamadı: ${error}';
	@override String metadataRefreshing({required Object title}) => '"${title}" için meta veriler yenileniyor...';
	@override String metadataRefreshStarted({required Object title}) => '"${title}" için meta veri yenilemesi başladı';
	@override String metadataRefreshFailed({required Object error}) => 'Meta veriler yenilenemedi: ${error}';
	@override String get logoutConfirm => 'Çıkış yapmak istediğinizden emin misiniz?';
	@override String get logoutDeviceConfirm => 'Bu cihazda Luroka oturumu kapatılsın mı? Çocuk profilleri, sunucu hesapları ve indirilen medya dahil tüm profiller bu cihazdan kaldırılacak. Daha sonra tekrar oturum açabilirsiniz.';
	@override String get noSeasonsFound => 'Sezon bulunamadı';
	@override String get seasonsLoadFailed => 'Sezonlar yüklenemedi';
	@override String get noEpisodesFound => 'İlk sezonda bölüm bulunamadı';
	@override String get noEpisodesFoundGeneral => 'Bölüm bulunamadı';
	@override String get episodesLoadFailed => 'Bölümler yüklenemedi';
	@override String get noResultsFound => 'Sonuç bulunamadı';
	@override String sleepTimerSet({required Object label}) => 'Uyku zamanlayıcısı ${label} için ayarlandı';
	@override String get noItemsAvailable => 'Öge bulunmuyor';
	@override String get failedToCreatePlayQueueNoItems => 'Oynatma kuyruğu oluşturulamadı — öge yok';
	@override String failedPlayback({required Object action, required Object error}) => '${action} başarısız oldu: ${error}';
	@override String get switchingToCompatiblePlayer => 'Uyumlu oynatıcıya geçiliyor...';
	@override String get serverLimitTitle => 'Oynatma başarısız oldu';
	@override String get serverLimitBody => 'Sunucu hatası (HTTP 500). Muhtemelen bir bant genişliği/kod dönüştürme sınırı bu oturumu reddetti. Sunucu sahibinden bunu ayarlamasını isteyin.';
	@override String get mediaUnreadableTitle => 'Dosya kullanılamıyor';
	@override String get mediaUnreadableBody => 'Sunucu bu ögeyi buldu ancak dosyasını okuyamadı (HTTP 404). Dosya büyük olasılıkla taşındı, silindi veya depolama alanı çevrimdışı. Sunucu sahibinden dosyayı kontrol edip kitaplığı yeniden taramasını isteyin.';
	@override String get serverBusyTitle => 'Akış kullanılamıyor';
	@override String get serverBusyBody => 'Sunucu bu dosyayı yayınlamayı sürekli reddetti (HTTP 503). Sunucu yeniden başlatılıyor veya meşgul olabilir ya da dosyanın bulunduğu depolama birimi çevrim dışı olabilir. Kısa süre sonra tekrar deneyin — sorun devam ederse sunucu sahibinden sunucuyu ve dosyanın bulunduğu depolama birimini kontrol etmesini isteyin.';
	@override String get playbackNotAllowedTitle => 'Oynatmaya izin verilmiyor';
	@override String get playbackNotAllowedBody => 'Sunucu bu ögeyi yayınlamayı reddetti (HTTP 403). Hesabınızın bunu oynatma izni olmayabilir veya sunucu oynatmaya yalnızca kendi yerel ağında izin veriyor olabilir.';
	@override String get logsUploaded => 'Günlükler yüklendi';
	@override String get logsUploadFailed => 'Günlükler yüklenemedi';
	@override String get logId => 'Günlük Kimliği (ID)';
	@override String get burnedSubtitlesUseMenu => 'Altyazılar bu akışın görüntüsüne gömülü. Bunları altyazı menüsünden değiştirin.';
	@override String get noVideoUrl => 'Kullanılabilir video URL\'si yok';
	@override String get playbackNoMediaSources => 'Sunucu oynatılabilir medya kaynağı döndürmedi';
	@override String get playbackDataNotPrepared => 'Oynatma, veriler hazır olmadan başlatıldı';
	@override String get streamSelectionUnavailable => 'Akış seçimi bu kaynak için kullanılamıyor';
	@override String get streamSelectionFailed => 'Seçilen akışlar uygulanamadı';
	@override String get trackSelectionNotRemembered => 'Bu parça seçimi yalnızca mevcut oynatma için geçerlidir.';
	@override String get serverUnavailableForProfile => 'Etkin profil için kullanılabilir sunucu yok';
	@override String get logSupportReference => 'Destek referansı';
	@override String get copyFullLogId => 'Tam günlük kimliğini kopyala';
}

// Path: sourceLibraries
class _Translations$sourceLibraries$tr extends Translations$sourceLibraries$en {
	_Translations$sourceLibraries$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sunucularınız ve kitaplıklarınız';
	@override String get description => 'Luroka\'nun Ana Sayfa, arama, Kullanılabilirliği Keşfet ve Stüdyolar için kullandığı kitaplıkları seçin. Ana satır sırası ayrı olarak özelleştirilir.';
	@override String get partial => 'Bazı sunucular kontrol edilemedi. Bu kitaplıklar için kaydettiğiniz seçimler saklanır. Tekrar denemek için yenileyin.';
	@override String get loadFailed => 'Kitaplıklarınız yüklenemedi. Bağlantıyı kontrol edip tekrar deneyin.';
	@override String get notSelected => 'Seçtiğiniz kitaplıklarda mevcut değil.';
	@override String get checkOthers => 'Diğer bağlı kaynakları kontrol edin';
	@override String get otherSources => 'Diğer bağlı kaynaklarda mevcut';
	@override String get playOnce => 'Bir kez oyna';
	@override String get includeLibrary => 'Bu kitaplığı ekle';
	@override String get noOthers => 'Diğer bağlı kaynaklarda kopya bulunamadı.';
	@override String get chooseOne => 'Devam etmek için en az bir kitaplık seçin.';
}

// Path: subtitlingStyling
class _Translations$subtitlingStyling$tr extends Translations$subtitlingStyling$en {
	_Translations$subtitlingStyling$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get text => 'Metin';
	@override String get border => 'Kenarlık';
	@override String get background => 'Arka Plan';
	@override String get fontSize => 'Yazı Boyutu';
	@override String get textColor => 'Metin Rengi';
	@override String get borderSize => 'Kenarlık Boyutu';
	@override String get borderColor => 'Kenarlık Rengi';
	@override String get backgroundOpacity => 'Arka Plan Saydamlığı';
	@override String get backgroundColor => 'Arka Plan Rengi';
	@override String get position => 'Konum';
	@override String get assOverride => 'ASS Geçersiz Kılma';
	@override String get overrideScale => 'Ölçekle';
	@override String get overrideForce => 'Zorla';
	@override String get overrideStrip => 'Biçimlendirmeyi kaldır';
	@override String get positionTop => 'Üst';
	@override String get positionBottom => 'Alt';
	@override String get useMargins => 'Kenar boşluklarını kullan';
	@override String get useMarginsDescription => 'Metin altyazılarına videonun dışındaki alanda izin ver. Biçimlendirilmiş altyazılar orijinal konumlarını koruyabilir.';
	@override String get anchorToScreen => 'Ekrana sabitle';
	@override String get anchorToScreenDescription => 'Metin altyazılarını geniş ekran videonun altındaki siyah çubuklarda göster';
	@override String get bold => 'Kalın';
	@override String get italic => 'İtalik';
	@override String get renderResolution => 'İşleme Çözünürlüğü';
	@override String get renderResolutionScreen => 'Ekran çözünürlüğü';
	@override String get renderResolutionVideo => 'Video çözünürlüğü';
}

// Path: mpvConfig
class _Translations$mpvConfig$tr extends Translations$mpvConfig$en {
	_Translations$mpvConfig$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'mpv.conf';
	@override String get description => 'Gelişmiş video oynatıcı ayarları';
	@override String get presets => 'Önayarlar';
	@override String get noPresets => 'Kayıtlı önayar yok';
	@override String get saveAsPreset => 'Önayar Olarak Kaydet...';
	@override String get presetName => 'Önayar Adı';
	@override String get presetNameHint => 'Bu önayar için bir isim girin';
	@override String get loadPreset => 'Yükle';
	@override String get deletePreset => 'Sil';
	@override String get presetSaved => 'Önayar kaydedildi';
	@override String get presetLoaded => 'Önayar yüklendi';
	@override String get presetDeleted => 'Önayar silindi';
	@override String get confirmDeletePreset => 'Bu önayarı silmek istediğinizden emin misiniz?';
	@override String get configPlaceholder => 'gpu-api=vulkan\nhwdec=auto\n# yorum';
	@override String get lineHint => 'option=value';
	@override String get addLine => 'Satır Ekle';
	@override String get removeLine => 'Satırı Kaldır';
	@override String get embeddedVoHint => 'vo, gpu-context ve gpu-api Linux\'ta yok sayılır: gömülü video her zaman video düzleminde vo=libmpv üzerinden işlenir ve gpu-next (ArtCNN gibi compute shader\'ların ihtiyaç duyduğu) gömülü olarak çalışamaz.';
}

// Path: dialog
class _Translations$dialog$tr extends Translations$dialog$en {
	_Translations$dialog$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get confirmAction => 'Eylemi Onayla';
}

// Path: profiles
class _Translations$profiles$tr extends Translations$profiles$en {
	_Translations$profiles$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get manageProfiles => 'Profilleri yönet';
	@override String get quickAccess => 'Hızlı erişim';
	@override String get signOutDevice => 'Bu cihazdaki oturumu kapat';
	@override String get addLurokaProfile => 'Luroka profili ekle';
	@override String get switchingProfile => 'Profil değiştiriliyor…';
	@override String get deleteThisProfileTitle => 'Bu profil silinsin mi?';
	@override String deleteThisProfileMessage({required Object displayName}) => '${displayName} kişisi kaldırılacak. Bağlantılar etkilenmez.';
	@override String get active => 'Aktif';
	@override String get manage => 'Yönet';
	@override String get delete => 'Sil';
	@override String get signOut => 'Çıkış Yap';
	@override String get signOutPlexTitle => 'Plex\'ten çıkış yapılsın mı?';
	@override String signOutPlexMessage({required Object displayName}) => '${displayName} ve tüm Plex Ev kullanıcıları kaldırılsın mı? İstediğiniz zaman tekrar giriş yapabilirsiniz.';
	@override String get signOutPlexDeleteDownloads => 'İndirilenleri de sil';
	@override String get signOutPlexDeleteDownloadsDescription => 'Aksi halde bu cihazda kalırlar ve bu hesapta tekrar oturum açtığınızda geri gelirler.';
	@override String get signedOutPlex => 'Plex\'ten çıkış yapıldı.';
	@override String get signOutFailed => 'Çıkış yapılamadı.';
	@override String get sectionTitle => 'Profiller';
	@override String get summarySingle => 'Yönetilen kullanıcıları ve yerel kimlikleri karıştırmak için profiller ekleyin';
	@override String summaryMultipleWithActive({required Object count, required Object activeName}) => '${count} profil · aktif: ${activeName}';
	@override String summaryMultiple({required Object count}) => '${count} profil';
	@override String get removeConnectionTitle => 'Bağlantı kaldırılsın mı?';
	@override String removeConnectionMessage({required Object displayName, required Object connectionLabel}) => '${displayName} kullanıcısının ${connectionLabel} erişimi kaldırılacak. Diğer profiller bunu tutar.';
	@override String get deleteProfileTitle => 'Profil silinsin mi?';
	@override String deleteProfileMessage({required Object displayName}) => '${displayName} ve bağlantıları kaldırılacak. Sunucular kullanılabilir kalır.';
	@override String get profileNameLabel => 'Profil adı';
	@override String get pinProtectionLabel => 'PIN koruması';
	@override String get pinManagedByPlex => 'PIN, Plex tarafından yönetiliyor. plex.tv üzerinden düzenleyin.';
	@override String get noPinSetEditOnPlex => 'PIN ayarlanmadı. Bir tane gerekli kılmak için plex.tv\'de ev kullanıcısını düzenleyin.';
	@override String get setPin => 'PIN Ayarla';
	@override String get setPinTitle => 'PIN Ayarla';
	@override String get confirmPinTitle => 'PIN\'i Onayla';
	@override String get pinSet => 'PIN ayarlandı';
	@override String get changePin => 'Değiştir';
	@override String get removePin => 'Kaldır';
	@override String get connectionsLabel => 'Bağlantılar';
	@override String get add => 'Ekle';
	@override String get deleteProfileButton => 'Profili sil';
	@override String get noConnectionsHint => 'Bağlantı yok — bu profili kullanmak için bir tane ekleyin.';
	@override String get noConnections => 'Bağlantı yok';
	@override String get plexHomeAccount => 'Plex Ev hesabı';
	@override String plexAccountChip({required Object account}) => 'Plex hesabı: ${account}';
	@override String plexAccountUserChip({required Object account, required Object user}) => '${account} hesabı üzerinden ${user}';
	@override String get connectionDefault => 'Varsayılan';
	@override String connectionAs({required Object displayName}) => '${displayName} olarak';
	@override String get makeDefault => 'Varsayılan yap';
	@override String get removeConnection => 'Kaldır';
	@override String get profileRenamed => 'Profil yeniden adlandırıldı.';
	@override String borrowAddTo({required Object displayName}) => '${displayName} profiline ekle';
	@override String get borrowExplain => 'Başka bir profilin bağlantısını ödünç alın. PIN korumalı profiller bir PIN gerektirir.';
	@override String get borrowEmpty => 'Henüz ödünç alınacak bir şey yok.';
	@override String get borrowEmptySubtitle => 'Önce başka bir profile Plex, Jellyfin veya Emby bağlayın.';
	@override String get borrowLoadFailed => 'Mevcut bağlantılar yüklenemedi. Tekrar deneyin.';
	@override String borrowFromProfile({required Object displayName}) => '${displayName} profilinden';
	@override String get borrowConnectionBorrowed => 'Bağlantı ödünç alındı.';
	@override String get borrowFailed => 'Bağlantı ödünç alınamadı.';
	@override String get incorrectPin => 'Yanlış PIN.';
	@override String get incorrectPinTryAgain => 'Yanlış PIN. Lütfen tekrar deneyin.';
	@override String get sourceProfileMissingParentAccount => 'Kaynak profilin üst hesabı eksik.';
	@override String get failedToLoadHomeUsers => 'Plex Ev kullanıcılarınız yüklenemedi. Bağlantınızı kontrol edip tekrar deneyin.';
	@override String get failedToVerifyPin => 'PIN doğrulanamadı.';
	@override String get newProfile => 'Yeni profil';
	@override String get profileNameHint => 'ör. Misafirler, Çocuklar, Oturma Odası';
	@override String get pinProtectionOptional => 'PIN koruması (isteğe bağlı)';
	@override String get pinExplain => 'Profiller arasında geçiş yapmak için 4 haneli PIN gereklidir.';
	@override String get continueButton => 'Devam Et';
	@override String get pinsDontMatch => 'PIN\'ler eşleşmiyor';
	@override String get tokenIdentityMismatch => 'Plex profil belirtecinin beklenmeyen bir sunucuya ait olduğu belirlendi';
}

// Path: connections
class _Translations$connections$tr extends Translations$connections$en {
	_Translations$connections$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get sectionTitle => 'Bağlantılar';
	@override String get addConnection => 'Bağlantı ekle';
	@override String get addConnectionSubtitleNoProfile => 'Plex ile giriş yapın veya bir Jellyfin ya da Emby sunucusu bağlayın';
	@override String addConnectionSubtitleScoped({required Object displayName}) => '${displayName} profiline ekle: Plex, Jellyfin, Emby veya başka bir profil bağlantısı';
	@override String sessionExpiredOne({required Object name}) => '${name} için oturum süresi doldu';
	@override String sessionExpiredMany({required Object count}) => '${count} sunucu için oturum süresi doldu';
	@override String accessDeniedOne({required Object name}) => '${name} bu hesabın erişimini reddetti';
	@override String accessDeniedMany({required Object count}) => '${count} sunucu bu hesabın erişimini reddetti';
	@override String get signInAgain => 'Tekrar giriş yap';
	@override String editMediaBrowserTitle({required Object product}) => '${product} bağlantısını düzenle';
	@override String editMediaBrowserIntro({required Object serverName}) => '${serverName} için URL ekleyin veya kaldırın. Luroka, erişilebilir olan en düşük gecikmeli URL\'yi kullanacak.';
}

// Path: serversAccounts
class _Translations$serversAccounts$tr extends Translations$serversAccounts$en {
	_Translations$serversAccounts$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sunucular ve hesaplar';
	@override String get subtitle => 'Plex, Jellyfin ve Emby sunucularınız için oturum açma durumu';
	@override String get online => 'Çevrimiçi';
	@override String get offline => 'Çevrimdışı';
	@override String get unknown => 'Burada oturum açılmadı';
	@override String get usedByNone => 'Hiçbir profil tarafından kullanılmıyor';
	@override String usedByOne({required Object name}) => '${name} tarafından kullanılıyor';
	@override String usedByMany({required Object name, required Object count}) => '${name} ve ${count} tarafından kullanılır daha fazla';
	@override String serversOnline({required Object online, required Object total}) => '${online} of ${total} sunucu çevrimiçi';
	@override String get noServers => 'Henüz bağlı bir şey yok. Plex hesabınızı veya bir Jellyfin veya Emby sunucusunu ekleyin.';
	@override String get editUrls => 'Sunucu URL\'lerini düzenleyin';
}

// Path: accountPreferences
class _Translations$accountPreferences$tr extends Translations$accountPreferences$en {
	_Translations$accountPreferences$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get sectionTitle => 'Hesap tercihleri';
	@override String hubSubtitleSingle({required Object account}) => 'Ses, altyazı ve kitaplık seçenekleri ${account} hesabına kaydedildi';
	@override String hubSubtitleMultiple({required Object count}) => 'Ses, altyazı ve kitaplık seçenekleri ${count} hesaba kaydedildi';
	@override String get pickAccount => 'Her hesap kendi tercihlerini saklar. Düzenlemek için birini seçin.';
	@override String get storedOnAccount => 'Bu seçenekler sunucu hesabına kaydedilir ve diğer cihazlar da dahil olmak üzere bu hesabı kullanan her Luroka profili ve uygulaması tarafından paylaşılır.';
	@override String get noAccounts => 'Yapılandırılacak hesap yok';
	@override String get noAccountsHint => 'Plex\'e giriş yapın veya bir Jellyfin ya da Emby sunucusu bağlayın; o hesapta saklanan tercihler burada görünür.';
	@override String get unavailable => 'Bu hesaba ulaşılamıyor';
	@override String get loadFailed => 'Bu tercihler yüklenemedi';
	@override String get noPreference => 'Tercih yok';
	@override String get notSet => 'Ayarlanmadı';
	@override late final _Translations$accountPreferences$groups$tr groups = _Translations$accountPreferences$groups$tr._(_root);
	@override String get preferredAudioLanguage => 'Tercih Edilen Ses Dili';
	@override String get autoSelectAudio => 'Sesi dile göre seç';
	@override String get autoSelectAudioDescription => 'Kapalıyken dosyanın varsayılan olarak işaretlediği ses parçası kullanılır.';
	@override String get preferredSubtitleLanguage => 'Tercih Edilen Altyazı Dili';
	@override String get subtitleMode => 'Altyazıları aç';
	@override late final _Translations$accountPreferences$subtitleModes$tr subtitleModes = _Translations$accountPreferences$subtitleModes$tr._(_root);
	@override String get subtitleAccessibility => 'SDH altyazılar';
	@override late final _Translations$accountPreferences$subtitleAccessibilityOptions$tr subtitleAccessibilityOptions = _Translations$accountPreferences$subtitleAccessibilityOptions$tr._(_root);
	@override String get forcedSubtitles => 'Zorunlu altyazılar';
	@override late final _Translations$accountPreferences$forcedSubtitleOptions$tr forcedSubtitleOptions = _Translations$accountPreferences$forcedSubtitleOptions$tr._(_root);
	@override String get displayMissingEpisodes => 'Eksik bölümleri göster';
	@override String get displayMissingEpisodesDescription => 'Sunucunun bildiği ancak dosyası olmayan bölümleri listele.';
	@override String get hidePlayedInLatest => 'Son Eklenenler\'de izlenen ögeleri gizle';
	@override String get hidePlayedInLatestDescription => 'Sunucunun Son Eklenenler satırlarında daha önce izlediğiniz ögeleri gösterme.';
	@override String get displayCollectionsView => 'Koleksiyonlar görünümünü göster';
	@override String get displayCollectionsViewDescription => 'Sunucunun Koleksiyonlar görünümünü kitaplıklarınızın yanında sunun.';
	@override String get rewatchingInNextUp => 'Tekrar izlenen dizileri Sıradaki\'de tut';
	@override String get rewatchingInNextUpDescription => 'Bir diziyi bitirip tekrar başlattığınızda, Sıradaki diziyi bırakmak yerine tekrar izlemeyi takip eder.';
	@override String get watchedIndicator => 'İzlenme göstergeleri';
	@override late final _Translations$accountPreferences$watchedIndicatorOptions$tr watchedIndicatorOptions = _Translations$accountPreferences$watchedIndicatorOptions$tr._(_root);
	@override String get mediaReviewsVisibility => 'Puanlar ve yorumlar';
	@override late final _Translations$accountPreferences$mediaReviewsOptions$tr mediaReviewsOptions = _Translations$accountPreferences$mediaReviewsOptions$tr._(_root);
}

// Path: discover
class _Translations$discover$tr extends Translations$discover$en {
	_Translations$discover$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Keşfet';
	@override String get noContentAvailable => 'İçerik bulunmuyor';
	@override String get addMediaToLibraries => 'Kitaplıklarınıza biraz medya ekleyin';
	@override String get continueWatching => 'İzlemeye Devam Et';
	@override String continueWatchingIn({required Object library}) => '${library} içinde İzlemeye Devam Et';
	@override String get nextUp => 'Sıradaki';
	@override String nextUpIn({required Object library}) => '${library} içinde Sıradaki';
	@override String get recentlyAdded => 'Son Eklenenler';
	@override String recentlyAddedIn({required Object library}) => '${library} içinde Son Eklenenler';
	@override String latestAlbumsIn({required Object library}) => '${library} içinde Son Albümler';
	@override String recentlyPlayedIn({required Object library}) => '${library} içinde Son Oynatılanlar';
	@override String mostPlayedIn({required Object library}) => '${library} içinde En Çok Oynatılanlar';
	@override String playEpisode({required Object season, required Object episode}) => 'S${season}B${episode}';
	@override String get overview => 'Genel Bakış';
	@override String get cast => 'Oyuncular';
	@override String get extras => 'Fragmanlar ve Ekstralar';
	@override String get studio => 'Stüdyo';
	@override String get rating => 'Derecelendirme';
	@override String get director => 'Yönetmen';
	@override String get directors => 'Yönetmenler';
	@override String get movie => 'Film';
	@override String get tvShow => 'TV Dizisi';
	@override String minutesLeft({required Object minutes}) => '${minutes} dk kaldı';
	@override String get moreLikeThis => 'Buna Benzerler';
	@override String titleCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n,
		one: '${n} başlık',
		other: '${n} başlık',
	);
	@override late final _Translations$discover$person$tr person = _Translations$discover$person$tr._(_root);
}

// Path: errors
class _Translations$errors$tr extends Translations$errors$en {
	_Translations$errors$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String searchFailed({required Object error}) => 'Arama başarısız: ${error}';
	@override String get searchUnavailable => 'Arama hiçbir medya sunucusuna ulaşamadı.';
	@override String connectionTimeout({required Object context}) => '${context} yüklenirken bağlantı zaman aşımına uğradı';
	@override String get connectionFailed => 'Medya sunucusuna bağlanılamıyor';
	@override String unableToLoad({required Object context}) => '${context} yüklenemedi. Lütfen tekrar deneyin.';
	@override String get noClientAvailable => 'Kullanılabilir istemci yok';
	@override String get pleaseEnterToken => 'Lütfen bir belirteç (token) girin';
	@override String get invalidToken => 'Geçersiz belirteç';
	@override String failedToVerifyToken({required Object error}) => 'Belirteç doğrulanamadı: ${error}';
	@override String failedToSwitchProfile({required Object displayName}) => '${displayName} profiline geçilemedi';
	@override String failedToDeleteProfile({required Object displayName}) => '${displayName} profili silinemedi';
	@override String get failedToRate => 'Puan güncellenemedi';
	@override String get reasonTimedOut => 'bağlantı zaman aşımına uğradı';
	@override String get reasonUnreachable => 'sunucuya ulaşılamadı';
	@override String get reasonRefused => 'sunucu isteği reddetti';
	@override String get reasonNotFound => 'öğe artık sunucuda değil';
	@override String get reasonServerError => 'sunucu bir hata bildirdi';
	@override String get reasonCancelled => 'istek iptal edildi';
	@override String get reasonUnexpected => 'beklenmeyen bir hata oluştu';
}

// Path: libraries
class _Translations$libraries$tr extends Translations$libraries$en {
	_Translations$libraries$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get tvLayoutTitle => 'TV kitaplığı seçici';
	@override String get tvQuickMenu => 'Hızlı Menü';
	@override String get tvCinemaShelf => 'Sinema Rafı';
	@override String get tvPosterGallery => 'Afiş Galerisi';
	@override String get tvOpenLibrary => 'Kitaplığı aç';
	@override String tvLibraryPosition({required Object index, required Object total}) => '${index} / ${total}';
	@override String get title => 'Kitaplıklar';
	@override String get fallbackTitle => 'Kitaplık';
	@override String get scanLibraryFiles => 'Kitaplık Dosyalarını Tarayınız';
	@override String get scanLibrary => 'Kitaplığı Taramak';
	@override String get analyze => 'Analiz Et';
	@override String get analyzeLibrary => 'Kitaplığı Analiz Et';
	@override String get refreshMetadata => 'Meta Verileri Yenile';
	@override String get emptyTrash => 'Çöpü Boşalt';
	@override String emptyingTrash({required Object title}) => '"${title}" için çöp boşaltılıyor...';
	@override String trashEmptied({required Object title}) => '"${title}" için çöp boşaltıldı';
	@override String failedToEmptyTrash({required Object error}) => 'Çöp boşaltılamadı: ${error}';
	@override String analyzing({required Object title}) => '"${title}" analiz ediliyor...';
	@override String analysisStarted({required Object title}) => '"${title}" için analiz başladı';
	@override String failedToAnalyze({required Object error}) => 'Kitaplık analiz edilemedi: ${error}';
	@override String get noLibrariesFound => 'Kitaplık bulunamadı';
	@override String get allLibrariesHidden => 'Tüm kitaplıklar gizli';
	@override String hiddenLibrariesCount({required Object count}) => 'Gizli kitaplıklar (${count})';
	@override String get thisLibraryIsEmpty => 'Bu kitaplık boş';
	@override String get noItemsMatchFilters => 'Etkin filtrelerle eşleşen öge yok';
	@override String get resetFilters => 'Filtreleri sıfırla';
	@override String get all => 'Tümü';
	@override String get clearAll => 'Tümünü Temizle';
	@override String scanLibraryConfirm({required Object title}) => '"${title}" kitaplığını taramak istediğinizden emin misiniz?';
	@override String analyzeLibraryConfirm({required Object title}) => '"${title}" kitaplığını analiz etmek istediğinizden emin misiniz?';
	@override String refreshMetadataConfirm({required Object title}) => '"${title}" kitaplığı için meta verileri yenilemek istediğinizden emin misiniz?';
	@override String emptyTrashConfirm({required Object title}) => '"${title}" için çöpü boşaltmak istediğinizden emin misiniz?';
	@override String get manageLibraries => 'Kitaplıkları Yönet';
	@override String get sort => 'Sırala';
	@override String get sortBy => 'Sıralama Ölçütü';
	@override String get filters => 'Filtreler';
	@override String get confirmActionMessage => 'Bu eylemi gerçekleştirmek istediğinizden emin misiniz?';
	@override String get showLibrary => 'Kitaplığı göster';
	@override String get hideLibrary => 'Kitaplığı gizle';
	@override String get libraryOptions => 'Kitaplık seçenekleri';
	@override String get content => 'kitaplık içeriği';
	@override String get selectLibrary => 'Kitaplık seç';
	@override String filtersWithCount({required Object count}) => 'Filtreler (${count})';
	@override String get noRecommendations => 'Öneri bulunmuyor';
	@override String get noCollections => 'Bu kitaplıkta koleksiyon yok';
	@override String get noFoldersFound => 'Klasör bulunamadı';
	@override String get folders => 'klasörler';
	@override late final _Translations$libraries$tabs$tr tabs = _Translations$libraries$tabs$tr._(_root);
	@override late final _Translations$libraries$groupings$tr groupings = _Translations$libraries$groupings$tr._(_root);
	@override late final _Translations$libraries$filterCategories$tr filterCategories = _Translations$libraries$filterCategories$tr._(_root);
	@override late final _Translations$libraries$sortLabels$tr sortLabels = _Translations$libraries$sortLabels$tr._(_root);
	@override late final _Translations$libraries$advancedFilters$tr advancedFilters = _Translations$libraries$advancedFilters$tr._(_root);
}

// Path: about
class _Translations$about$tr extends Translations$about$en {
	_Translations$about$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Hakkında';
	@override String get openSourceLicenses => 'Açık Kaynak Lisansları';
	@override String versionLabel({required Object version}) => 'Sürüm ${version}';
	@override String get appDescription => 'Flutter için şık bir Plex, Jellyfin ve Emby istemcisi';
	@override String get customSource => 'Kaynak kodu';
	@override String get basedOnLuroka => 'Plezy kod tabanı üzerine kurulmuştur';
	@override String get viewLicensesDescription => 'Üçüncü taraf kütüphanelerin lisanslarını görüntüleyin';
	@override String get appSection => 'Uygulama';
	@override String get communitySection => 'Topluluk';
	@override String get creditsSection => 'Kredi';
	@override String get legalSection => 'Yasal';
	@override String versionMeta({required Object version, required Object build, required Object platform}) => 'v${version} (${build}) · ${platform}';
	@override String versionMetaNoBuild({required Object version, required Object platform}) => 'v${version} · ${platform}';
	@override String get versionUnavailable => 'Sürüm kullanılamıyor';
	@override String get versionDetails => 'Sürüm ayrıntıları';
	@override String versionDetailsTitle({required Object version, required Object build}) => 'Luroka ${version} (${build})';
	@override String platformLine({required Object platform}) => 'Platform: ${platform}';
	@override String deviceLine({required Object model}) => 'Cihaz: ${model}';
	@override String packageLine({required Object package}) => 'Paket: ${package}';
	@override String localeLine({required Object locale}) => 'Dil: ${locale}';
	@override String get copyDetails => 'Ayrıntıları kopyala';
	@override String get detailsCopied => 'Uygulama ayrıntıları kopyalandı';
	@override String get detailsCopyFailed => 'Uygulama ayrıntıları kopyalanamadı';
	@override String get checkForUpdatesDescription => 'Daha yeni bir sürüm için GitHub\'a göz atın';
	@override String get checkingForUpdates => 'Güncellemeler kontrol ediliyor…';
	@override String get whatsNew => 'Yenilikler';
	@override String get releaseNotesUnavailable => 'Sürüm notu mevcut değil.';
	@override String get sourceCodeDescription => 'GitHub\'da Luroka';
	@override String get reportIssue => 'Bir sorunu bildirin';
	@override String get reportIssueDescription => 'Neyin yanlış gittiğini bize bildirin';
	@override String get documentation => 'Dokümantasyon';
	@override String get documentationDescription => 'Kurulum, özellikler ve derleme notları';
	@override String get upstreamProjectDescription => 'Edde746 ve katkıda bulunanların hazırladığı açık kaynaklı proje';
	@override String get upstreamWebsite => 'Yukarı akış web sitesi';
	@override String get attribution => 'Veri ve ilişkilendirme';
	@override String get attributionDescription => 'Meta veriler, derecelendirmeler ve ticari markalar';
	@override String get attributionBody => 'Bu ürün TMDB API\'yu kullanır ancak TMDB tarafından onaylanmaz veya onaylanmaz. Popülerlik listeleri, meta veriler ve IMDb derecelendirmeleri Cinemeta tarafından sağlanır. Puanlar kaynak etiketlerini korur.';
	@override String get trademarkNotices => 'Plex, Jellyfin, Emby, Trakt, Simkl, MyAnimeList, AniList, TMDB ve ilgili markalar ilgili sahiplerinin ticari markalarıdır. Luroka onlara bağlı değildir veya onlar tarafından desteklenmemektedir.';
	@override String get privacyPolicy => 'Gizlilik politikası';
	@override String get privacyPolicyDescription => 'Verileriniz nasıl işlenir?';
	@override String get gplLicense => 'GNU GPL-3.0 lisansı';
	@override String get gplLicenseDescription => 'Luroka ücretsiz bir yazılımdır';
	@override String get linkOpenFailed => 'Bu bağlantı açılamadı';
	@override String get opensInBrowser => 'Tarayıcınızda açılır';
	@override String get footer => 'Luroka, GPL-3.0 kapsamındaki ücretsiz bir yazılımdır.';
	@override String copyright({required Object year}) => '© ${year} Luroka katkıda bulunanlar';
}

// Path: serverSelection
class _Translations$serverSelection$tr extends Translations$serverSelection$en {
	_Translations$serverSelection$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String noServersFoundForAccount({required Object username, required Object email}) => '${username} (${email}) için sunucu bulunamadı';
	@override String failedToLoadServers({required Object error}) => 'Sunucular yüklenemedi: ${error}';
	@override String get noValidServers => 'Bu hesapta kullanılabilir sunucu bulunamadı';
}

// Path: hubDetail
class _Translations$hubDetail$tr extends Translations$hubDetail$en {
	_Translations$hubDetail$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Başlık';
	@override String get releaseYear => 'Yayın Yılı';
	@override String get dateAdded => 'Ekleme Tarihi';
	@override String get rating => 'Puan';
	@override String get noItemsFound => 'Öge bulunamadı';
}

// Path: logs
class _Translations$logs$tr extends Translations$logs$en {
	_Translations$logs$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get previousSession => 'Önceki oturum';
	@override String get currentSession => 'Geçerli oturum';
	@override String get clearLogs => 'Günlükleri Temizle';
	@override String get copyLogs => 'Günlükleri Kopyala';
	@override String get uploadLogs => 'Günlükleri Yükle';
}

// Path: startup
class _Translations$startup$tr extends Translations$startup$en {
	_Translations$startup$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get failedTitle => 'Luroka başlatılamadı';
	@override String get failedBody => 'Başlatma sırasında bir şeyler ters gitti. Aşağıdaki ayrıntılar neyin başarısız olduğunu gösteriyor.';
	@override String get failedBodyRepairable => 'Luroka\'nin kayıtlı ayar dosyası hasarlı ve Luroka başlamadan önce yeniden oluşturulması gerekiyor. Tekrar denemek işe yaramaz — Depolama Alanını Onar\'ı seçin.';
	@override String get phaseLabel => 'Adım';
	@override String get showDetails => 'Ayrıntıları göster';
	@override String get hideDetails => 'Ayrıntıları gizle';
	@override String get copyDetails => 'Ayrıntıları kopyala';
	@override String get detailsCopied => 'Ayrıntılar panoya kopyalandı';
	@override String get uploadDetails => 'Ayrıntıları yükle';
	@override String get repairStorage => 'Depolama Alanını Onar';
	@override String get repairTitle => 'Kayıtlı veriler onarılsın mı?';
	@override String get repairBodyCommon => 'Luroka\'nin ayar dosyası hasarlı ve okunamıyor. Onarım, her ayarı varsayılanına sıfırlar.';
	@override String get repairBodyOneCredential => 'Kayıtlı bir giriş hasarlı ve okunamıyor. Onarım yalnızca onu kaldırır; diğer ayarlarınıza dokunulmaz.';
	@override String get repairBodySignInsKept => 'Sunucularınız ve profilleriniz giriş yapılı kalmalı.';
	@override String get repairBodySignInsLost => 'Kayıtlı girişlerinizi koruyan anahtar bu dosyadan kurtarılamıyor, bu yüzden her sunucuya ve profile yeniden giriş yapmanız gerekecek. Medya sunucunuzdaki hiçbir şey etkilenmez.';
	@override String get repairBodySessionsUncertain => 'Takip hizmetleri (MAL, AniList, Simkl, Trakt) ve Seerr ayrı olarak saklanır; korunup korunmayacakları belirsizdir. Luroka tam olarak neyi koruduğunu size söyleyecek.';
	@override String get repairConfirm => 'Onar';
	@override String get repairSucceeded => 'Depolama alanı onarıldı';
	@override String get repairNeedsRestart => 'Depolama alanı onarıldı — yeniden başlatma gerekli';
	@override String get restartRequiredBody => 'Verileriniz onarıldı, ancak Luroka\'nin bunları kullanabilmesi için temiz bir başlangıç yapması gerekiyor. Luroka\'yi kapatıp yeniden açın.';
	@override String get quitLuroka => 'Luroka\'den Çık';
	@override String get repairFailed => 'Onarım başarısız oldu';
	@override String get repairKeptSignIns => 'Sunucularınız ve profilleriniz hâlâ giriş yapılı.';
	@override String get repairLostSignIns => 'Kayıtlı girişlerinizi koruyan anahtar kurtarılamadı. Her sunucuya ve profile yeniden giriş yapmanız gerekecek.';
	@override String get repairLostSessions => 'En az bir takip hizmeti veya Seerr bağlantısı kayboldu ve yeniden bağlanması gerekiyor.';
	@override String get backupTitle => 'Hasarlı dosyanın bir kopyası saklandı';
	@override String get backupWarning => 'Giriş bilgilerinizi içerir. Yüklemeyin veya paylaşmayın.';
	@override String get deleteBackup => 'Kopyayı Sil';
	@override String get backupDeleted => 'Kopya silindi.';
	@override String get previousFailureTitle => 'Luroka geçen sefer başlatılamadı';
}

// Path: licenses
class _Translations$licenses$tr extends Translations$licenses$en {
	_Translations$licenses$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get relatedPackages => 'İlgili Paketler';
	@override String get license => 'Lisans';
	@override String licenseNumber({required Object number}) => 'Lisans ${number}';
	@override String licensesCount({required Object count}) => '${count} lisans';
	@override String get searchHint => 'Paketleri ara';
	@override String noResults({required Object query}) => '"${query}" ile eşleşen paket yok';
	@override String get clearSearch => 'Aramayı temizle';
}

// Path: navigation
class _Translations$navigation$tr extends Translations$navigation$en {
	_Translations$navigation$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get libraries => 'Kitaplıklar';
	@override String get downloads => 'İndirmeler';
	@override String get liveTv => 'Canlı TV';
	@override String get explore => 'Keşfet';
}

// Path: explore
class _Translations$explore$tr extends Translations$explore$en {
	_Translations$explore$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Keşfet';
	@override String get selectSource => 'Kaynak seçin';
	@override late final _Translations$explore$rows$tr rows = _Translations$explore$rows$tr._(_root);
	@override late final _Translations$explore$status$tr status = _Translations$explore$status$tr._(_root);
	@override String episodeCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n,
		one: '${n} bölüm',
		other: '${n} bölüm',
	);
	@override String get cast => 'Oyuncular';
	@override String get characters => 'Karakterler';
	@override String get addToWatchlist => 'İzleme Listesine Ekle';
	@override String get removeFromWatchlist => 'İzleme Listesinden Kaldır';
	@override String get addedToWatchlist => 'İzleme listesine eklendi';
	@override String get removedFromWatchlist => 'İzleme listesinden kaldırıldı';
	@override String get watchlistUpdateFailed => 'İzleme listesi güncellenemedi';
	@override String get watchlistNoMatch => 'Bu öğe bir izleme listesiyle eşleştirilemedi';
	@override String get notInLibrary => 'Kitaplığınızda yok';
	@override String get inTheseLibraries => 'Bu kitaplıklarda var';
	@override String get checkingLibrary => 'Kitaplığınız kontrol ediliyor...';
	@override String libraryCheckFailed({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n,
		one: '${n} sunucu kontrol edilemedi',
		other: '${n} sunucu kontrol edilemedi',
	);
	@override String get emptyTitle => 'Henüz burada bir şey yok';
	@override String emptyMessage({required Object source}) => '${source} kaynağındaki satırlar içerik bulunduğunda burada görünecektir.';
	@override String searchHint({required Object source}) => '${source} üzerinde ara';
	@override String searchEmpty({required Object query}) => '"${query}" için sonuç bulunamadı';
	@override String searchPrompt({required Object source}) => '${source} üzerinde film ve dizileri arayın.';
	@override String get searchFailed => 'Arama başarısız. Bağlantınızı kontrol edip tekrar deneyin.';
	@override late final _Translations$explore$badge$tr badge = _Translations$explore$badge$tr._(_root);
	@override late final _Translations$explore$stats$tr stats = _Translations$explore$stats$tr._(_root);
	@override late final _Translations$explore$season$tr season = _Translations$explore$season$tr._(_root);
	@override late final _Translations$explore$format$tr format = _Translations$explore$format$tr._(_root);
	@override late final _Translations$explore$sourceMaterial$tr sourceMaterial = _Translations$explore$sourceMaterial$tr._(_root);
	@override late final _Translations$explore$creditRole$tr creditRole = _Translations$explore$creditRole$tr._(_root);
	@override late final _Translations$explore$relation$tr relation = _Translations$explore$relation$tr._(_root);
	@override String broadcast({required Object day, required Object time}) => '${day} ${time} yayınlanır';
	@override String broadcastWithZone({required Object day, required Object time, required Object timezone}) => '${day} ${time} ${timezone} yayınlanır';
	@override late final _Translations$explore$detail$tr detail = _Translations$explore$detail$tr._(_root);
	@override String totalResults({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n,
		one: '${n} sonuç',
		other: '${n} sonuç',
	);
}

// Path: liveTv
class _Translations$liveTv$tr extends Translations$liveTv$en {
	_Translations$liveTv$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Canlı TV';
	@override String get guide => 'Rehber';
	@override String get noChannels => 'Kullanılabilir kanal yok';
	@override String get noDvr => 'Hiçbir sunucuda DVR yapılandırılmadı';
	@override String get serverUnavailable => 'Canlı TV sunucusu kullanılabilir değil.';
	@override String get serverNotConnected => 'Canlı TV sunucusu bağlı değil.';
	@override String get noPrograms => 'Program verisi bulunmuyor';
	@override String get liveStreamFailed => 'Canlı akış başarısız oldu';
	@override String get unknownProgram => 'Bilinmeyen Program';
	@override String get unknownHub => 'Bilinmiyor';
	@override String get unknownError => 'Bilinmeyen hata';
	@override String channelNumber({required Object number}) => 'Kanal ${number}';
	@override String get unknownChannel => 'Bilinmeyen kanal';
	@override String get live => 'CANLI';
	@override String get reloadGuide => 'Rehberi Yeniden Yükle';
	@override String get searchGuide => 'Rehberde Ara';
	@override String get searchHint => 'Kanal ve program ara';
	@override String searchNoResults({required Object query}) => '"${query}" için eşleşme bulunamadı';
	@override String get channelsSection => 'Kanallar';
	@override String get programsSection => 'Programlar';
	@override String get now => 'Şimdi';
	@override String get today => 'Bugün';
	@override String get tomorrow => 'Yarın';
	@override String get midnight => 'Gece Yarısı';
	@override String get overnight => 'Gece Boyunca';
	@override String get morning => 'Sabah';
	@override String get daytime => 'Gündüz';
	@override String get evening => 'Akşam';
	@override String get lateNight => 'Gece Geç Saatler';
	@override String get whatsOn => 'Şimdi Ne Var?';
	@override String get watchChannel => 'Kanalı İzle';
	@override String get favorites => 'Favoriler';
	@override String get reorderFavorites => 'Favorileri Yeniden Sırala';
	@override String get noFavoriteChannels => 'Favori kanal yok';
	@override String get noFavoriteChannelsHint => 'Tüm kanalları gösterin, ardından favorilerinize eklemek için bir kanalı basılı tutun.';
	@override String get showAllChannels => 'Tüm kanalları göster';
	@override String get favoritesLoadFailed => 'Favoriler yüklenemedi. Bağlantınızı kontrol edip tekrar deneyin.';
	@override String get favoritesUpdateFailed => 'Favoriler güncellenemedi. Bağlantınızı kontrol edip tekrar deneyin.';
	@override String get joinSession => 'Devam Eden Oturuma Katıl';
	@override String watchFromStart({required Object minutes}) => 'Baştan izle (${minutes} dk önce)';
	@override String get watchLive => 'Canlı İzle';
	@override String get goToLive => 'Canlıya Git';
	@override String get record => 'Kaydet';
	@override String get recordEpisode => 'Bölümü Kaydet';
	@override String get recordSeries => 'Diziyi Kaydet';
	@override String get recordOptions => 'Kayıt Seçenekleri';
	@override String get saveTo => 'Şuraya kaydet';
	@override String get recordings => 'Kayıtlar';
	@override String get scheduledRecordings => 'Planlananlar';
	@override String get recordingRules => 'Kayıt Kuralları';
	@override String get noScheduledRecordings => 'Kaydedilecek planlanmış bir şey yok';
	@override String get manageRecording => 'Kaydı yönet';
	@override String get cancelRecording => 'Kaydı iptal et';
	@override String get cancelRecordingTitle => 'Bu kayıt iptal edilsin mi?';
	@override String cancelRecordingMessage({required Object title}) => '${title} artık kaydedilmeyecek.';
	@override String get deleteRule => 'Kuralı sil';
	@override String get deleteRuleTitle => 'Kayıt kuralı silinsin mi?';
	@override String deleteRuleMessage({required Object title}) => '${title} dizisinin gelecek bölümleri kaydedilmeyecek.';
	@override String get recordingScheduled => 'Kayıt planlandı';
	@override String get alreadyScheduled => 'Bu program zaten planlanmış';
	@override String get dvrAdminRequired => 'DVR ayarları bir yönetici hesabı gerektirir';
	@override String get recordingFailed => 'Kayıt planlanamadı';
	@override String get recordingTargetMissing => 'Kayıt kitaplığı belirlenemedi';
	@override String get recordNotAvailable => 'Bu program için kayıt kullanılamıyor';
	@override String get recordingCancelled => 'Kayıt iptal edildi';
	@override String get recordingRuleDeleted => 'Kayıt kuralı silindi';
	@override String get processRecordingRules => 'Kuralları yeniden değerlendir';
	@override String get recordingInProgress => 'Şimdi kaydediliyor';
	@override String recordingsCount({required Object count}) => '${count} planlandı';
	@override String get editRule => 'Kuralı düzenle';
	@override String get editRuleAction => 'Düzenle';
	@override String get recordingRuleUpdated => 'Kayıt kuralı güncellendi';
	@override String get guideReloadRequested => 'Rehber yenilemesi istendi';
	@override String get guideReloadFailed => 'Rehber yenilenemedi';
	@override String get rulesProcessRequested => 'Kuralın yeniden değerlendirilmesi istendi';
	@override String get rulesProcessFailed => 'Kayıt kuralları yeniden değerlendirilemedi';
	@override String get recordShow => 'Programı kaydet';
	@override late final _Translations$liveTv$recordSettings$tr recordSettings = _Translations$liveTv$recordSettings$tr._(_root);
	@override String startingInMinutes({required Object minutes}) => '${minutes} dk içinde başlıyor';
	@override String dayAtTime({required Object day, required Object time}) => '${day} saat ${time}';
	@override String invalidPlaybackData({required Object product}) => '${product} geçersiz Canlı TV oynatma verileri döndürdü';
	@override String get failedToStartChannel => 'Canlı kanal başlatılamadı';
	@override String get failedToBuildStreamUrl => 'Akış URL\'si oluşturulamadı';
	@override String playbackStartFailed({required Object reason}) => 'Kanal başlatılamadı: ${reason}';
	@override String channelSwitchFailed({required Object reason}) => 'Kanal değiştirilemedi: ${reason}';
}

// Path: collections
class _Translations$collections$tr extends Translations$collections$en {
	_Translations$collections$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Koleksiyonlar';
	@override String get collection => 'Koleksiyon';
	@override String get empty => 'Koleksiyon boş';
	@override String get deleteCollection => 'Koleksiyonu Sil';
	@override String deleteConfirm({required Object title}) => '"${title}" silinsin mi? Bu işlem geri alınamaz.';
	@override String get deleted => 'Koleksiyon silindi';
	@override String get deleteFailed => 'Koleksiyon silinemedi';
	@override String deleteFailedWithError({required Object error}) => 'Koleksiyon silinemedi: ${error}';
	@override String get selectCollection => 'Koleksiyon Seç';
	@override String get collectionName => 'Koleksiyon Adı';
	@override String get enterCollectionName => 'Koleksiyon adını girin';
	@override String get addedToCollection => 'Koleksiyona eklendi';
	@override String get errorAddingToCollection => 'Koleksiyona eklenemedi';
	@override String get created => 'Koleksiyon oluşturuldu';
	@override String get removeFromCollection => 'Koleksiyondan kaldır';
	@override String removeFromCollectionConfirm({required Object title}) => '"${title}" bu koleksiyondan kaldırılsın mı?';
	@override String get removedFromCollection => 'Koleksiyondan kaldırıldı';
	@override String get removeFromCollectionFailed => 'Koleksiyondan kaldırılamadı';
	@override String removeFromCollectionError({required Object error}) => 'Koleksiyondan kaldırılırken hata: ${error}';
	@override String get searchCollections => 'Koleksiyonlarda ara...';
}

// Path: playlists
class _Translations$playlists$tr extends Translations$playlists$en {
	_Translations$playlists$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Oynatma Listeleri';
	@override String get playlist => 'Oynatma Listesi';
	@override String get noPlaylists => 'Oynatma listesi bulunamadı';
	@override String get create => 'Oynatma Listesi Oluştur';
	@override String get playlistName => 'Oynatma Listesi Adı';
	@override String get enterPlaylistName => 'Oynatma listesi adını girin';
	@override String get delete => 'Oynatma Listesini Sil';
	@override String get removeItem => 'Oynatma Listesinden Kaldır';
	@override String get smartPlaylist => 'Akıllı Oynatma Listesi';
	@override String itemCount({required Object count}) => '${count} öge';
	@override String get oneItem => '1 öge';
	@override String get emptyPlaylist => 'Bu oynatma listesi boş';
	@override String get deleteConfirm => 'Oynatma Listesi Silinsin mi?';
	@override String deleteMessage({required Object name}) => '"${name}" listesini silmek istediğinizden emin misiniz?';
	@override String get created => 'Oynatma listesi oluşturuldu';
	@override String get deleted => 'Oynatma listesi silindi';
	@override String get itemAdded => 'Oynatma listesine eklendi';
	@override String get itemRemoved => 'Oynatma listesinden kaldırıldı';
	@override String get selectPlaylist => 'Oynatma Listesi Seç';
	@override String get searchPlaylists => 'Oynatma listelerinde ara...';
	@override String get errorCreating => 'Oynatma listesi oluşturulamadı';
	@override String get errorDeleting => 'Oynatma listesi silinemedi';
	@override String get errorLoading => 'Oynatma listeleri yüklenemedi';
	@override String get errorAdding => 'Oynatma listesine eklenemedi';
	@override String get errorReordering => 'Oynatma listesi ögesi yeniden sıralanamadı';
	@override String get errorRemoving => 'Oynatma listesinden kaldırılamadı';
}

// Path: music
class _Translations$music$tr extends Translations$music$en {
	_Translations$music$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get classicView => 'Klasik';
	@override String get vinylView => 'Plak';
	@override String get goToAlbum => 'Albüme git';
	@override String get goToArtist => 'Sanatçıya git';
	@override String get instantMix => 'Anında Karışım';
	@override String get playNext => 'Sonrakini oynat';
	@override String get addToQueue => 'Kuyruğa ekle';
	@override String discNumber({required Object n}) => 'Disk ${n}';
	@override String trackCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n,
		one: '${n} parça',
		other: '${n} parça',
	);
	@override String get nowPlaying => 'Şimdi Oynatılıyor';
	@override String playingFrom({required Object title}) => '${title} kaynağından oynatılıyor';
	@override String get queue => 'Kuyruk';
	@override String get clearQueue => 'Kuyruğu temizle';
	@override String get lyrics => 'Şarkı Sözleri';
	@override String get noLyrics => 'Şarkı sözü bulunmuyor';
	@override String get sleepTimer => 'Uyku zamanlayıcısı';
	@override String get sleepTimerEndOfTrack => 'Parçanın sonu';
	@override String sleepTimerMinutes({required Object n}) => '${n} dakika';
	@override String get stopPlayback => 'Oynatmayı durdur';
	@override String get previousTrack => 'Önceki parça';
	@override String get nextTrack => 'Sonraki parça';
	@override String get repeat => 'Tekrarla';
	@override String get repeatAll => 'Tümünü tekrarla';
	@override String get repeatOne => 'Tekini tekrarla';
	@override String get instantMixNoServer => 'Anında miks için kullanılabilir sunucu yok';
	@override String get instantMixFailed => 'Anında miks yüklenemedi';
	@override String get instantMixEmpty => 'Anında miks hiç parça getirmedi';
	@override String noAudioUrl({required Object track}) => '${track} için kullanılabilir ses URL\'si yok';
	@override late final _Translations$music$discography$tr discography = _Translations$music$discography$tr._(_root);
}

// Path: watchTogether
class _Translations$watchTogether$tr extends Translations$watchTogether$en {
	_Translations$watchTogether$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Birlikte İzle';
	@override String get description => 'Arkadaşlarınızla ve ailenizle eş zamanlı içerik izleyin';
	@override String get createRoom => 'Oda Oluştur';
	@override String get creatingRoom => 'Oda oluşturuluyor...';
	@override String get joinRoom => 'Odaya Katıl';
	@override String get joiningRoom => 'Odaya bağlanılıyor...';
	@override String get connecting => 'Bağlanıyor...';
	@override String get relayPublic => 'Odalar halka açık Açık Nöbet Partisi yayınlarını kullanır.';
	@override String relayCustom({required Object url}) => 'Odalar ${url} adresindeki aktarmanızı kullanır.';
	@override String get recentRooms => 'Son Odalar';
	@override String get roomActions => 'Oda işlemleri';
	@override String get renameRoom => 'Odayı Yeniden Adlandır';
	@override String get removeRoom => 'Kaldır';
	@override String get enterRoomCode => 'Toplantı sahibinden gelen 6 karakterli kodu girin.';
	@override String get roomCode => 'Oda Kodu';
	@override String get paste => 'Yapıştır';
	@override String get noCodeInClipboard => 'Panoda oda kodu yok';
	@override String get copyCode => 'Kodu Kopyala';
	@override String get codeCopied => 'Oda kodu kopyalandı';
	@override String get shareInvite => 'Daveti Paylaş';
	@override String get qrShare => 'QR kodunu paylaşın';
	@override String get qrHint => 'Bu odaya katılmak için Luroka uygulamasıyla tarayın.';
	@override String get phasePlaying => 'Oynanıyor';
	@override String get phasePaused => 'Duraklatıldı';
	@override String get phaseWaiting => 'Herkesi bekliyorum';
	@override String get inviteCopied => 'Davet kopyalandı. Bunu bir mesaja yapıştırın.';
	@override String inviteMessage({required Object code}) => 'Luroka\'daki Watch Together odama katılın: luroka://watch?code=${code} — veya Watch Together\'ı açın ve ${code} girin.';
	@override String get openSessionControls => 'Birlikte İzle oturum kontrollerini aç';
	@override String get reconnecting => 'Yeniden bağlanılıyor...';
	@override String get reconnectingDescription => 'Bağlantı kesildi. Otomatik olarak odaya yeniden katılırsınız.';
	@override String get connected => 'Bağlı';
	@override String get disconnected => 'Bağlantı kesildi';
	@override String get youAreHost => 'Kurucu sizsiniz';
	@override String hostedBy({required Object name}) => 'Ev sahibi: ${name}';
	@override String get hostControlsPlayback => 'Oynatmayı kurucu kontrol eder';
	@override String get anyoneCanControl => 'Oynatmayı herkes kontrol edebilir';
	@override String get roomLocked => 'Oda kilitli';
	@override String get nowPlaying => 'Şimdi Oynanıyor';
	@override String get nothingPlaying => 'Hiçbir şey oynatılmıyor';
	@override String get nothingPlayingHost => 'Odayla paylaşmak için herhangi bir kütüphaneden bir şey çalın.';
	@override String get nothingPlayingGuest => 'Sunucu bir şey oynattığında burada açılır.';
	@override String get notShareable => 'Bu videonun katalog eşleşmesi yok, dolayısıyla yalnızca aynı sunucuya erişimi olan kişiler videoyu oynatabilir.';
	@override String get searching => 'Bu videoyu kütüphanelerinizde mi arıyorsunuz?';
	@override String get yourCopy => 'Kopyanız';
	@override String get sharingYourCopy => 'Kopyanızı paylaşıyorsunuz';
	@override String playingOtherLength({required Object difference}) => 'Kopyanız oynatılıyor, ${difference}';
	@override String get mismatchTitle => 'Kopyanız Farklı Uzunlukta';
	@override String mismatchDescription({required Object difference}) => 'Size en yakın kopya, odanın videosundan ${difference}\'dur. Başka bir kesim veya versiyon olabilir.';
	@override String get playAnyway => 'Yine de Oyna';
	@override String get chooseAnotherCopy => 'Başka Bir Kopya Seçin';
	@override String get dontPlay => 'Oynama';
	@override String get unavailableTitle => 'Bu videonuz yok';
	@override String get unavailableDescription => 'Luroka bunu kitaplıklarınızda bulamadı. Bir kopyasını kendiniz seçin veya tekrar arayın.';
	@override String get chooseCopy => 'Bir Kopya Seçin';
	@override String get searchAgain => 'Tekrar Ara';
	@override String get noCandidates => 'Kütüphanelerinizde kopya bulunamadı.';
	@override String get choiceFailed => 'Bu kopya oda için oynatılamadı';
	@override String lengthLonger({required Object duration}) => '${duration} daha uzun';
	@override String lengthShorter({required Object duration}) => '${duration} daha kısa';
	@override String get lengthSame => 'Aynı uzunluk';
	@override String get lengthUnknown => 'Uzunluk bilinmiyor';
	@override String get joinCurrentPlayback => 'Mevcut Oynatmaya Katıl';
	@override String get joinCurrentPlaybackDescription => 'Kurucunun şu anda izlediği şeye doğrudan atlayın';
	@override String get stopMedia => 'Herkes İçin Videoyu Durdurun';
	@override String get syncOffset => 'Senkronizasyon Ofseti';
	@override String get syncOffsetDescription => 'Videonuz odanın önünde veya arkasında çalışıyorsa kaydırın.';
	@override String offsetHint({required Object difference}) => 'Kopyanız odanın videosundan ${difference}.';
	@override String applyDifference({required Object offset}) => '${offset}\'yu kullanın';
	@override String get offsetMinusSecond => '-1 sn';
	@override String get offsetMinusTenth => '-100 ms';
	@override String get offsetPlusTenth => '+100 ms';
	@override String get offsetPlusSecond => '+1 sn';
	@override String get participants => 'Katılımcılar';
	@override String participantCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n,
		one: '${n} katılımcısı',
		other: '${n} katılımcıları',
	);
	@override String get hostBadge => 'KURUCU';
	@override String nameYou({required Object name}) => '${name} (Siz)';
	@override String get playerIdle => 'Boşta';
	@override String get playerLoading => 'Yükleniyor';
	@override String get playerReady => 'Hazır';
	@override String get playerBuffering => 'Tamponlama';
	@override String get matchSearching => 'Aranıyor';
	@override String get matchMatched => 'Videosu var';
	@override String get matchMismatched => 'Farklı uzunluk';
	@override String get matchUnavailable => 'Videosu yok';
	@override String participantOffset({required Object offset}) => 'Ofset ${offset}';
	@override String get makeHost => 'Kurucu Yap';
	@override String get makeHostQuestion => 'Kuruculuk Aktarılsın mı?';
	@override String makeHostConfirm({required Object name}) => '${name} oynatmayı kontrol edecek ve oturumu herkes için yönetecek.';
	@override String get transfer => 'Aktar';
	@override String get removeParticipant => 'Odadan Kaldır';
	@override String removeParticipantQuestion({required Object name}) => '${name} kaldırılsın mı?';
	@override String removeParticipantConfirm({required Object name}) => '${name} odadan çıkar. Odayı kilitlemediğiniz sürece kodla tekrar katılabilirler.';
	@override String get remove => 'Kaldır';
	@override String get roomSettings => 'Oda Ayarları';
	@override String get letEveryoneControl => 'Herkesin Oynatmayı Kontrol Etmesine İzin Verin';
	@override String get lockRoom => 'Kilit Odası';
	@override String get lockRoomDescription => 'Yeni kimse katılamaz';
	@override String get leaveRoom => 'Odadan Ayrıl';
	@override String get leaveRoomQuestion => 'Odadan ayrılmak mı istiyorsunuz?';
	@override String get leaveRoomConfirm => 'Oda koduyla tekrar katılabilirsiniz.';
	@override String get leave => 'Ayrıl';
	@override String get endRoom => 'Son Oda';
	@override String get endRoomQuestion => 'Bitiş Odası mı?';
	@override String get endRoomConfirm => 'Bu herkes için odanın sonunu getirir.';
	@override String get end => 'Bitir';
	@override String get playBlockedTitle => 'Oynatma başlamadı';
	@override String get playBlockedDescription => 'Odayı izlemeye başlamak için oynat tuşuna basın.';
	@override late final _Translations$watchTogether$notices$tr notices = _Translations$watchTogether$notices$tr._(_root);
	@override late final _Translations$watchTogether$ended$tr ended = _Translations$watchTogether$ended$tr._(_root);
	@override late final _Translations$watchTogether$errors$tr errors = _Translations$watchTogether$errors$tr._(_root);
	@override String untitledEpisode({required Object number}) => 'Bölüm ${number}';
}

// Path: downloads
class _Translations$downloads$tr extends Translations$downloads$en {
	_Translations$downloads$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'İndirmeler';
	@override String get manage => 'Yönet';
	@override String get tvShows => 'TV Dizileri';
	@override String get movies => 'Filmler';
	@override String get music => 'Müzik';
	@override String tracksQueued({required Object count}) => 'İndirmek için ${count} parça kuyruğa alındı';
	@override String get noDownloads => 'Henüz indirme yok';
	@override String get noDownloadsDescription => 'İndirilen içerik çevrimdışı izlemek için burada görünecektir';
	@override String get downloadNow => 'İndir';
	@override String get deleteDownload => 'İndirmeyi sil';
	@override String get retryDownload => 'İndirmeyi tekrar dene';
	@override String get downloadQueued => 'İndirme kuyruğa alındı';
	@override String get downloadResumed => 'İndirme devam ettirildi';
	@override String get serverErrorBitrate => 'Sunucu hatası: dosya uzak bit hızı sınırını aşıyor olabilir';
	@override String get storageFull => 'Kullanılabilir depolama alanını korumak için indirmeler durduruldu. Alan boşaltın veya başka bir indirme konumu seçin, ardından tekrar deneyin.';
	@override String get storageUnavailable => 'Kullanılabilir depolama alanı kontrol edilemediği için indirmeler durduruldu. İndirme konumunu kontrol edip tekrar deneyin.';
	@override String episodesQueued({required Object count}) => 'İndirmek için ${count} bölüm kuyruğa alındı';
	@override String get downloadDeleted => 'İndirme silindi';
	@override String deleteConfirm({required Object title}) => '"${title}" bu cihazdan silinsin mi?';
	@override String get deleteCollectionDownloads => 'İndirilenleri sil';
	@override String deleteCollectionDownloadsConfirm({required Object title}) => 'Bu cihazdaki "${title}" dosyasındaki tüm indirmeler silinsin mi?';
	@override String get collectionDownloadsDeleted => 'İndirilenler silindi';
	@override String get cancelledDownloadTitle => 'İptal Edilen İndirme';
	@override String get cancelledDownloadMessage => 'Bu indirme iptal edildi. Ne yapmak istersiniz?';
	@override String get allEpisodesAlreadyDownloaded => 'Tüm bölümler zaten indirildi';
	@override String get resumeDownload => 'İndirmeyi devam ettir';
	@override String get cancelledDownload => 'İptal edilen indirme';
	@override String syncingFile({required Object file, required Object status}) => '${file} (${status} eşitleniyor)';
	@override String downloadedFileClickToComplete({required Object file}) => 'İndirildi ${file} - Tamamlamak için tıklayın';
	@override String get partialDownloadClickToComplete => 'Kısmen indirildi - Tamamlamak için tıklayın';
	@override String get deleting => 'Siliniyor...';
	@override String deletingWithProgress({required Object title, required Object current, required Object total}) => '${title} siliniyor... (${current} / ${total})';
	@override String get queuedTooltip => 'Kuyrukta';
	@override String queuedFilesTooltip({required Object files}) => 'Kuyruğa alınan dosyalar: ${files}';
	@override String get downloadingTooltip => 'İndiriliyor...';
	@override String downloadingFilesTooltip({required Object files}) => 'İndirilen dosyalar: ${files}';
	@override String get noDownloadsTree => 'İndirme yok';
	@override String get pauseAll => 'Tümünü duraklat';
	@override String get resumeAll => 'Tümünü devam ettir';
	@override String get retryAll => 'Tümünü yeniden dene';
	@override String get retryFailed => 'Başarısız indirmeleri yeniden deneyin';
	@override String get deleteAll => 'Tümünü sil';
	@override String get selectVersion => 'Sürüm Seç';
	@override String get allEpisodes => 'Tüm bölümler';
	@override String get unwatchedOnly => 'Yalnızca izlenmeyenler';
	@override String nextNUnwatched({required Object count}) => 'Sonraki ${count} izlenmeyen';
	@override String get customAmount => 'Özel miktar...';
	@override String get includeSpecials => 'Özel Bölümleri Dahil Et';
	@override String get howManyEpisodes => 'Kaç bölüm?';
	@override String get invalidEpisodeCount => 'Geçerli bir bölüm sayısı girin.';
	@override String get keepSynced => 'Eşitlenmiş tut';
	@override String get downloadOnce => 'Bir kez indir';
	@override String keepNUnwatched({required Object count}) => '${count} izlenmeyen bölümü tut';
	@override String get editSyncRule => 'Eşitleme kuralını düzenle';
	@override String get removeSyncRule => 'Eşitleme kuralını kaldır';
	@override String removeSyncRuleConfirm({required Object title}) => '"${title}" eşitlemesi durdurulsun mu? İndirilen bölümler saklanacaktır.';
	@override String removeListSyncRuleConfirm({required Object title}) => '"${title}" eşitlemesi durdurulsun mu?';
	@override String get deleteSyncRuleDownloads => 'İlişkili indirmeleri de sil';
	@override String get deleteSyncRuleDownloadsDescription => 'Başka bir eşitleme kuralı veya profil tarafından kullanılan indirmeler saklanır.';
	@override String syncRuleCreated({required Object count}) => 'Eşitleme kuralı oluşturuldu — ${count} izlenmeyen bölüm saklanıyor';
	@override String get syncRuleUpdated => 'Eşitleme kuralı güncellendi';
	@override String get syncRuleRemoved => 'Eşitleme kuralı kaldırıldı';
	@override String get syncRuleAndDownloadsRemoved => 'Eşitleme kuralı ve ilişkili indirmeler kaldırıldı';
	@override String get syncRuleCleanupBusy => 'Eşitleme kuralları şu anda güncelleniyor. Birazdan tekrar deneyin.';
	@override String get syncRuleCleanupUnavailable => 'İlişkili indirmeler güvenli biçimde belirlenemedi. Sunucuya yeniden bağlanıp tekrar deneyin veya kuralı indirmeleri silmeden kaldırın.';
	@override String syncedNewEpisodes({required Object title, required Object count}) => '${title} için ${count} yeni bölüm eşitlendi';
	@override String get activeSyncRules => 'Eşitleme kuralları';
	@override String get noSyncRules => 'Eşitleme kuralı yok';
	@override String get manageSyncRule => 'Eşitlemeyi yönet';
	@override String get editEpisodeCount => 'Bölüm sayısı';
	@override String get editSyncFilter => 'Eşitleme filtresi';
	@override String get syncAllItems => 'Tüm ögeler eşitleniyor';
	@override String get syncUnwatchedItems => 'İzlenmeyen ögeler eşitleniyor';
	@override String syncRuleServerContext({required Object server, required Object status}) => 'Sunucu: ${server} • ${status}';
	@override String get syncRuleAvailable => 'Kullanılabilir';
	@override String get syncRuleOffline => 'Çevrimdışı';
	@override String get syncRuleSignInRequired => 'Giriş gerekli';
	@override String get syncRuleAccessDenied => 'Erişim reddedildi';
	@override String get syncRuleNotAvailableForProfile => 'Mevcut profil için kullanılamaz';
	@override String get syncRuleUnknownServer => 'Bilinmeyen sunucu';
	@override String get syncRuleListCreated => 'Eşitleme kuralı oluşturuldu';
	@override late final _Translations$downloads$backgroundWarning$tr backgroundWarning = _Translations$downloads$backgroundWarning$tr._(_root);
	@override String get options => 'İndirme seçenekleri';
	@override late final _Translations$downloads$groupings$tr groupings = _Translations$downloads$groupings$tr._(_root);
	@override String get unknownLibrary => 'Bilinmeyen kitaplık';
	@override String get unknownShow => 'Bilinmeyen Dizi';
	@override String get unknownSeason => 'Bilinmeyen Sezon';
	@override String get unknownAlbum => 'Bilinmeyen Albüm';
	@override String completedOfTotal({required Object completed, required Object total}) => '${completed}/${total} tamamlandı';
	@override String get errorFileNotFound => 'Dosya bulunamadı (404)';
	@override String get errorDownloadNotAllowed => 'Sunucu indirmeye izin vermiyor (403)';
	@override String get errorDownloadFailed => 'İndirme başarısız oldu';
	@override String errorDownloadFailedWithReason({required Object reason}) => 'İndirme başarısız oldu: ${reason}';
	@override String errorHttpStatus({required Object status}) => 'İndirme başarısız oldu (HTTP ${status})';
	@override String errorPostProcessing({required Object reason}) => 'Son işleme başarısız oldu: ${reason}';
	@override String get reasonFileNotSaved => 'dosya bu cihaza kaydedilemedi';
	@override String get reasonCannotResume => 'yarım kalan indirme sürdürülemedi';
	@override String get reasonDeviceStorageFull => 'bu cihazda depolama alanı kalmadı';
	@override String get notificationDownloading => 'İndiriliyor...';
	@override String get notificationComplete => 'İndirme tamamlandı';
	@override String get notificationPaused => 'İndirme duraklatıldı';
}

// Path: shaders
class _Translations$shaders$tr extends Translations$shaders$en {
	_Translations$shaders$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gölgelendiriciler';
	@override String get noShaderDescription => 'Video iyileştirmesi yok';
	@override String get nvscalerDescription => 'Daha keskin video için NVIDIA görsel ölçekleme';
	@override String get artcnnVariantNeutral => 'Nötr';
	@override String get artcnnVariantDenoise => 'Parazit Giderme';
	@override String get artcnnVariantDenoiseSharpen => 'Parazit Giderme + Keskinleştirme';
	@override String get qualityFast => 'Hızlı';
	@override String get qualityHQ => 'Yüksek Kalite';
	@override String get mode => 'Mod';
	@override String get importShader => 'Gölgelendirici İçe Aktar';
	@override String get customShaderDescription => 'Özel GLSL gölgelendirici';
	@override String get shaderImported => 'Gölgelendirici içe aktarıldı';
	@override String get shaderImportFailed => 'Gölgelendirici içe aktarılamadı';
	@override String get deleteShader => 'Gölgelendiriciyi Sil';
	@override String deleteShaderConfirm({required Object name}) => '"${name}" silinsin mi?';
}

// Path: companionRemote
class _Translations$companionRemote$tr extends Translations$companionRemote$en {
	_Translations$companionRemote$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Yardımcı Kumanda';
	@override String connectedTo({required Object name}) => '${name} cihazına bağlandı';
	@override String get unknownDevice => 'Bilinmeyen Cihaz';
	@override late final _Translations$companionRemote$session$tr session = _Translations$companionRemote$session$tr._(_root);
	@override late final _Translations$companionRemote$pairing$tr pairing = _Translations$companionRemote$pairing$tr._(_root);
	@override late final _Translations$companionRemote$remote$tr remote = _Translations$companionRemote$remote$tr._(_root);
	@override late final _Translations$companionRemote$errors$tr errors = _Translations$companionRemote$errors$tr._(_root);
	@override String get closedBeforeAuth => 'Bağlantı, kimlik doğrulamadan önce kapandı';
}

// Path: videoSettings
class _Translations$videoSettings$tr extends Translations$videoSettings$en {
	_Translations$videoSettings$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get playbackSpeed => 'Oynatma Hızı';
	@override String get normalSpeed => 'Normal';
	@override String sleepTimerActive({required Object duration}) => 'Aktif (${duration})';
	@override String get zoom => 'Yakınlaştırma';
	@override String get sleepTimer => 'Uyku Zamanlayıcısı';
	@override String get audioSync => 'Ses Senkronizasyonu';
	@override String get resyncPlayback => 'Oynatmayı yeniden eşitle';
	@override String get resyncPlaybackDescription => 'Geçerli konumda ses ve görüntüyü yenile';
	@override String get resyncPlaybackDone => 'Yeniden eşitleme istendi';
	@override String get resyncPlaybackFailed => 'Oynatma yeniden eşitlenemedi';
	@override String get subtitleSync => 'Altyazı Senkronizasyonu';
	@override String get hdr => 'HDR';
	@override String get hdrUnsupported => 'HDR burada kullanılamıyor — bu masaüstü birleştiricisi veya video çıkışı HDR\'yi taşıyamıyor.';
	@override String get hdrToneMapping => 'HDR ton eşleme';
	@override String get hdrToneMappingCompositor => 'Birleştirici';
	@override String get hdrToneMappingCompositorDescription => 'Kaynağın HDR meta verilerini olduğu gibi iletip eşlemeyi masaüstü birleştiricisine bırakın.';
	@override String get hdrToneMappingPlayer => 'Oynatıcı';
	@override String get hdrToneMappingPlayerDescription => 'Oynatıcıda ekranın en yüksek parlaklığına göre eşleyin, ardından sonucu birleştiriciye bildirin.';
	@override String get hdrToneMappingFailed => 'HDR ton eşleme değiştirilemedi — önceki mod hâlâ etkin.';
	@override String get audioOutput => 'Ses Çıkışı';
	@override String get performanceOverlay => 'Performans Katmanı';
	@override String get audioOutputDolbyAtmos => 'Dolby Atmos';
	@override String get audioOutputDolbyAudio => 'Dolby Audio';
	@override String get audioOutputSurround => 'Çevreleyen Ses';
	@override String get audioOutputSpatial => 'Uzamsal Ses';
	@override String get audioOutputStereo => 'Stereo';
	@override String get audioNormalization => 'Ses Yüksekliğini Normalleştir';
	@override String get audioNormalizationDisablesPassthrough => 'Sesi PCM\'e çözer; bu açıkken doğrudan geçiş kapalıdır';
}

// Path: performanceOverlay
class _Translations$performanceOverlay$tr extends Translations$performanceOverlay$en {
	_Translations$performanceOverlay$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get color => 'Renk';
	@override String get performance => 'Performans';
	@override String get buffer => 'Arabellek';
	@override String get app => 'Uygulama';
	@override String get decoder => 'Çözücü';
	@override String get rawDecoder => 'Ham Çözücü';
	@override String get tunneling => 'Tünelleme';
	@override String get passthrough => 'Doğrudan geçiş';
	@override String get aspect => 'Oran';
	@override String get rotation => 'Döndürme';
	@override String get dvSource => 'DV Kaynağı';
	@override String get dvPath => 'DV Yolu';
	@override String get dvRouteDecoder => 'Dolby Vision kod çözücü';
	@override String get dvRouteDecoderP81 => 'Dolby Vision kod çözücü (P7→8.1)';
	@override String get dvRouteBaseLayer => 'Temel katman';
	@override String get dvRouteBaseLayerHdr10 => 'HDR10 temel katman';
	@override String get dvRouteBaseLayerHlg => 'HLG taban katmanı';
	@override String get dvRouteBaseLayerSdr => 'SDR temel katmanı';
	@override String get dvRouteReshaped => 'RPU yeniden şekillendirildi (gpu-sonraki)';
	@override String get p7Conversion => 'P7 Dönüştürme';
	@override String get sampleRate => 'Örnekleme Hızı';
	@override String get pixelFormat => 'Piksel Biçimi';
	@override String get hwFormat => 'HW Biçimi';
	@override String get matrix => 'Matris';
	@override String get primaries => 'Ana Renkler';
	@override String get transfer => 'Aktarım';
	@override String get renderFps => 'İşleme FPS';
	@override String get displayFps => 'Ekran FPS';
	@override String get avSync => 'A/V Eşitleme';
	@override String get dropped => 'Kare Kaybı';
	@override String get dvRpus => 'DV RPU\'ları';
	@override String get dvRpuAverage => 'DV RPU Ort.';
	@override String get dvSampleAverage => 'DV Örnek Ort.';
	@override String get maxLuma => 'Maks Luma';
	@override String get minLuma => 'Min Luma';
	@override String get maxCll => 'MaxCLL';
	@override String get maxFall => 'MaxFALL';
	@override String get cacheUsed => 'Kullanılan Önbellek';
	@override String get cacheLimit => 'Önbellek Sınırı';
	@override String get speed => 'Hız';
	@override String get player => 'Oynatıcı';
	@override String get memory => 'Bellek';
	@override String get uiFps => 'Arayüz (UI) FPS';
	@override String get fps => 'FPS';
	@override String get decoderAndroidHw => 'Android Donanım';
	@override String get decoderNvidiaHw => 'NVIDIA Donanım';
	@override String get decoderQualcommHw => 'Qualcomm Donanım';
	@override String get decoderMediatekHw => 'MediaTek Donanım';
	@override String get decoderExynosHw => 'Exynos Donanım';
	@override String get decoderSoftware => 'Yazılım';
	@override String get decoderHardware => 'Donanım';
	@override String get tunnelingActive => 'Etkin';
	@override String dvRpuFailed({required Object converted, required Object failures}) => '${converted} (${failures} başarısız)';
}

// Path: externalPlayer
class _Translations$externalPlayer$tr extends Translations$externalPlayer$en {
	_Translations$externalPlayer$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Harici Oynatıcı';
	@override String get useExternalPlayer => 'Harici Oynatıcı Kullan';
	@override String get useExternalPlayerDescription => 'Videoları başka bir uygulamada açın';
	@override String get selectPlayer => 'Oynatıcı Seç';
	@override String get customPlayers => 'Özel Oynatıcılar';
	@override String get systemDefault => 'Sistem Varsayılanı';
	@override String get addCustomPlayer => 'Özel Oynatıcı Ekle';
	@override String get playerName => 'Oynatıcı Adı';
	@override String get playerNameHint => 'Oynatıcım';
	@override String get playerCommand => 'Komut';
	@override String get playerPackage => 'Paket Adı';
	@override String get playerUrlScheme => 'URL Şeması';
	@override String get off => 'Kapalı';
	@override String get launchFailed => 'Harici oynatıcı açılamadı';
	@override String appNotInstalled({required Object name}) => '${name} yüklü değil';
	@override String get playInExternalPlayer => 'Harici Oynatıcıda Oynat';
}

// Path: metadataEdit
class _Translations$metadataEdit$tr extends Translations$metadataEdit$en {
	_Translations$metadataEdit$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get editMetadata => 'Düzenle...';
	@override String get screenTitle => 'Meta Verileri Düzenle';
	@override String get basicInfo => 'Temel Bilgiler';
	@override String get artwork => 'Görseller';
	@override String get advancedSettings => 'Gelişmiş Ayarlar';
	@override String get title => 'Başlık';
	@override String get sortTitle => 'Sıralama Başlığı';
	@override String get originalTitle => 'Orijinal Başlık';
	@override String get releaseDate => 'Yayınlanma Tarihi';
	@override String get contentRating => 'İçerik Derecelendirmesi';
	@override String get studio => 'Stüdyo';
	@override String get tagline => 'Slogan';
	@override String get summary => 'Özet';
	@override String get poster => 'Afiş';
	@override String get background => 'Arka Plan';
	@override String get logo => 'Logo';
	@override String get squareArt => 'Kare Görsel';
	@override String get selectPoster => 'Afiş Seç';
	@override String get selectBackground => 'Arka Plan Seç';
	@override String get selectLogo => 'Logo Seç';
	@override String get selectSquareArt => 'Kare Görsel Seç';
	@override String get fromUrl => 'URL\'den';
	@override String get uploadFile => 'Dosya Yükle';
	@override String get enterImageUrl => 'Görsel URL\'si girin';
	@override String get imageUrl => 'Görsel URL\'si';
	@override String get metadataUpdated => 'Meta veriler güncellendi';
	@override String get metadataUpdateFailed => 'Meta veriler güncellenemedi';
	@override String get artworkUpdated => 'Görseller güncellendi';
	@override String get artworkUpdateFailed => 'Görseller güncellenemedi';
	@override String get noArtworkAvailable => 'Görsel bulunmuyor';
	@override String artworkOption({required Object index}) => 'Görsel seçeneği ${index}';
	@override String selectedArtworkOption({required Object index}) => 'Görsel seçeneği ${index}, seçildi';
	@override String get notSet => 'Ayarlanmadı';
	@override String get libraryDefault => 'Kitaplık varsayılanı';
	@override String get accountDefault => 'Hesap varsayılanı';
	@override String get seriesDefault => 'Dizi varsayılanı';
	@override String get episodeSorting => 'Bölüm Sıralaması';
	@override String get oldestFirst => 'Önce en eski';
	@override String get newestFirst => 'Önce en yeni';
	@override String get keep => 'Sakla';
	@override String get allEpisodes => 'Tüm bölümler';
	@override String latestEpisodes({required Object count}) => 'En son ${count} bölüm';
	@override String get latestEpisode => 'En son bölüm';
	@override String episodesAddedPastDays({required Object count}) => 'Son ${count} günde eklenen bölümler';
	@override String get deleteAfterPlaying => 'Oynatıldıktan Sonra Bölümleri Sil';
	@override String get never => 'Asla';
	@override String get afterADay => 'Bir gün sonra';
	@override String get afterAWeek => 'Bir hafta sonra';
	@override String get afterAMonth => 'Bir ay sonra';
	@override String get onNextRefresh => 'Sonraki yenilemede';
	@override String get seasons => 'Sezonlar';
	@override String get show => 'Göster';
	@override String get hide => 'Gizle';
	@override String get episodeOrdering => 'Bölüm Düzeni';
	@override String get tmdbAiring => 'The Movie Database (Yayınlanma)';
	@override String get tvdbAiring => 'TheTVDB (Yayınlanma)';
	@override String get tvdbAbsolute => 'TheTVDB (Mutlak)';
	@override String get metadataLanguage => 'Meta Veri Dili';
	@override String get useOriginalTitle => 'Orijinal Başlığı Kullan';
	@override String get preferredAudioLanguage => 'Tercih Edilen Ses Dili';
	@override String get preferredSubtitleLanguage => 'Tercih Edilen Altyazı Dili';
	@override String get subtitleMode => 'Otomatik Altyazı Seçim Modu';
	@override String get manuallySelected => 'Manuel seçilen';
	@override String get shownWithForeignAudio => 'Yabancı sesle gösterilen';
	@override String get alwaysEnabled => 'Her zaman etkin';
	@override String get tags => 'Etiketler';
	@override String get addTag => 'Etiket ekle';
	@override String get genre => 'Tür';
	@override String get director => 'Yönetmen';
	@override String get writer => 'Yazar';
	@override String get producer => 'Yapımcı';
	@override String get country => 'Ülke';
	@override String get collection => 'Koleksiyon';
	@override String get label => 'Etiket';
	@override String get quickTag => 'Hızlı etiket...';
}

// Path: matchScreen
class _Translations$matchScreen$tr extends Translations$matchScreen$en {
	_Translations$matchScreen$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get match => 'Eşleştir...';
	@override String get fixMatch => 'Eşleşmeyi Düzelt...';
	@override String get unmatch => 'Eşleşmeyi Kaldır';
	@override String get unmatchConfirm => 'Bu eşleşme temizlensin mi? Plex, tekrar eşleştirilene kadar bunu eşleşmemiş sayacaktır.';
	@override String get unmatchSuccess => 'Öge eşleşmesi kaldırıldı';
	@override String get unmatchFailed => 'Eşleşme kaldırılamadı';
	@override String get matchApplied => 'Eşleşme uygulandı';
	@override String get matchFailed => 'Eşleşme uygulanamadı';
	@override String get titleHint => 'Başlık';
	@override String get yearHint => 'Yıl';
	@override String get search => 'Ara';
	@override String get noMatchesFound => 'Eşleşme bulunamadı';
}

// Path: serverTasks
class _Translations$serverTasks$tr extends Translations$serverTasks$en {
	_Translations$serverTasks$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sunucu Görevleri';
	@override String get failedToLoad => 'Görevler yüklenemedi';
	@override String get noTasks => 'Çalışan görev yok';
}

// Path: trakt
class _Translations$trakt$tr extends Translations$trakt$en {
	_Translations$trakt$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Trakt';
	@override String get connected => 'Bağlandı';
	@override String connectedAs({required Object username}) => '@${username} olarak bağlandı';
	@override String get disconnectConfirm => 'Trakt hesabının bağlantısı kesilsin mi?';
	@override String get disconnectConfirmBody => 'Luroka, Trakt\'a olay göndermeyi durduracak. İstediğiniz zaman yeniden bağlanabilirsiniz.';
	@override String get scrobble => 'Gerçek zamanlı scrobble';
	@override String get scrobbleDescription => 'Oynatma sırasında Trakt\'a oynatma, duraklatma ve durdurma olayları gönderin.';
	@override String get watchedSync => 'İzleme durumunu eşitle';
	@override String get watchedSyncDescription => 'Luroka\'de ögeleri izlendi olarak işaretlediğinizde, Trakt üzerinde de izlendi olarak işaretlenir.';
}

// Path: mdblistShelves
class _Translations$mdblistShelves$tr extends Translations$mdblistShelves$en {
	_Translations$mdblistShelves$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get pasteFromPhone => 'Telefondan yapıştır';
	@override String get pasteOnPhone => 'MDBList bağlantınızı telefonunuzdaki uzaktan kumandaya yapıştırın.';
	@override String get connectFromPhone => 'Telefonunuzda uzaktan kumandayı açın ve bu TV’yi seçin. Aynı Wi-Fi ağını kullanın.';
	@override String get scanFromPhone => 'Telefonunuzda uzaktan kumandayı açın ve bu kodu tarayın. Aynı Wi-Fi ağını kullanın.';
	@override String get scanTvCode => 'TV kodunu tara';
	@override String get invalidTvCode => 'Bu bir uzaktan kumanda kodu değil. TV’de gösterilen kodu tarayın.';
	@override String get cameraUnavailable => 'Kamera kullanılamıyor. Telefon ayarlarından kamera erişimine izin verin.';
	@override String get title => 'MDBList rafları';
	@override String get addLink => 'MDBList bağlantısı ekle';
	@override String get invalidLink => 'mdblist.com adresinden bir liste bağlantısı girin.';
	@override String get loadFailed => 'Liste MDBList’ten yüklenemedi.';
	@override String get imdb => 'IMDb listesi kullan';
	@override String get imdbHelp => 'IMDb izleme listenizi özel tutmak için CSV olarak dışa aktarın ve MDBList tercihlerindeki üçüncü taraf içe aktarma bölümünden yükleyin. Düzenli güncellemeler için Listelerim → Harici listeler bölümüne herkese açık bir IMDb listesi ekleyin. Ardından bu sayfayı yenileyin.';
	@override String get importCsv => 'CSV içe aktarma kılavuzu';
	@override String get external => 'Harici listeler';
}

// Path: seerr
class _Translations$seerr$tr extends Translations$seerr$en {
	_Translations$seerr$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get yourRequest => 'İsteğiniz';
	@override String get statusApproved => 'Onaylandı';
	@override String get editSeasons => 'Sezonları düzenle';
	@override String get cancelRequest => 'İsteği iptal et';
	@override String get cancelRequestConfirm => 'Bu istek Seerr’de iptal edilsin mi?';
	@override String get retryRequest => 'İsteği yeniden dene';
	@override String get openInSeerr => 'Seerr’de aç';
	@override String get copySeerrLink => 'Bağlantıyı kopyala';
	@override String get checkLibrariesAgain => 'Kitaplıklarımı tekrar kontrol et';
	@override String get cantReachSeerr => 'Seerr’e ulaşılamıyor';
	@override String get requestDeclined => 'Reddedildi';
	@override String get requestFailedStatus => 'İstek başarısız oldu';
	@override String get requestChanged => 'İstek Seerr’de değişti. Güncel durumunu kontrol edip yeniden dene.';
	@override String get requestChangeFailed => 'İstek güncellenemedi';
	@override String get myRequests => 'İsteklerim';
	@override String get readyToWatch => 'İzlemeye hazır';
	@override String newReadyRequests({required Object count}) => '${count} yeni';
	@override String get clearReady => 'İzlemeye hazır listesini temizle';
	@override String get showCleared => 'Temizlenenleri göster';
	@override String get restoreCleared => 'Temizlenenleri geri getir';
	@override String get showArchived => 'Arşivlenenleri göster';
	@override String get archiveRequest => 'Arşivle';
	@override String get archiveCompleted => 'Sonuçlanmış istekleri arşivle';
	@override String get archiveCompletedConfirm => 'Hazır, reddedilen ve başarısız istekler arşive taşınsın mı? Bunları istediğiniz zaman geri getirebilirsiniz.';
	@override String get restoreRequest => 'Geri getir';
	@override String get awaitingApproval => 'Onay bekliyor';
	@override String get needsAttention => 'İlgilenmen gerekiyor';
	@override String get searchAndRequest => 'Seerr’de ara ve iste';
	@override String get availableInSeerr => 'Seerr’e göre mevcut';
	@override String get notInYourLibraries => 'Seerr’de mevcut görünüyor ancak kitaplıklarınızda bulunamadı. Durum güncel olmayabilir.';
	@override String get requestHistoryFailed => 'İsteklerin yüklenemedi';
	@override String get noMyRequests => 'Gösterilecek istek yok';
	@override String get readyNotifications => 'İzlemeye hazır bildirimleri';
	@override String get readyNotificationsDenied => 'Telefon ayarlarından Luroka bildirimlerine izin verin.';
	@override String get watchNow => 'Şimdi izle';
	@override String requestIsReady({required Object title}) => 'İsteğin hazır: ${title}';
	@override String get title => 'Seerr';
	@override String get connectTitle => 'Seerr Bağla';
	@override String get serverUrl => 'Sunucu URL\'si';
	@override String get serverUrlHelper => 'Seerr örneğinizin adresi';
	@override String get checkServer => 'Devam Et';
	@override String get signInWithJellyfin => 'Jellyfin ile Giriş Yap';
	@override String get signInWithEmby => 'Emby ile Giriş Yap';
	@override String get signInWithLocal => 'Yerel hesap kullan';
	@override String get email => 'E-posta';
	@override String get noSignInMethods => 'Bu Seerr örneği Luroka\'nin desteklediği bir giriş yöntemi sunmuyor.';
	@override String get instance => 'Örnek (Instance)';
	@override String get disconnectConfirm => 'Seerr bağlantısı kesilsin mi?';
	@override String get disconnectConfirmBody => 'Luroka bu Seerr örneğini unutacak. İstediğiniz zaman yeniden bağlanabilirsiniz.';
	@override String get request => 'İstek Gönder';
	@override String get request4k => '4K İstek Gönder';
	@override String get seasons => 'Sezonlar';
	@override String get allSeasons => 'Tüm sezonlar';
	@override String get chooseEpisodes => 'Bölümleri seç';
	@override String get nextEpisode => 'Sonraki eksik bölüm';
	@override String get nextFiveEpisodes => 'Sonraki 5 eksik bölüm';
	@override String episodeSelectionCount({required Object episodes}) => 'Seçilen: ${episodes}';
	@override String episodeSelectionEstimate({required Object episodes}) => 'Seçilen: yaklaşık ${episodes}';
	@override String largeEpisodeRequest({required Object limit}) => 'Bu istek ${limit} bölümden fazlasını içeriyor. Devam edebilir veya daha az bölüm seçebilirsiniz.';
	@override String episodesSelected({required Object episodes}) => 'Seçilen bölümler: ${episodes}';
	@override String get requestEpisodes => 'Bölüm iste';
	@override String get episodeListFailed => 'Bu sezonun bölümleri yüklenemedi.';
	@override String get episodeRequestsUnavailable => 'Bu sunucu tek tek bölüm istemeye izin vermiyor.';
	@override String get episodeTitleNotMatched => 'Bu dizinin TMDB kimliği yok. Seerr aramasında bulmayı deneyin.';
	@override String seasonEpisode({required Object season, required Object episode}) => '${season}. sezon, ${episode}. bölüm';
	@override String get advancedOptions => 'Gelişmiş';
	@override String get destinationServer => 'Hedef sunucu';
	@override String get qualityProfile => 'Kalite profili';
	@override String get rootFolder => 'Kök klasör';
	@override String get languageProfile => 'Dil profili';
	@override String get tags => 'Etiketler';
	@override String get noTags => 'Etiket yok';
	@override String defaultOption({required Object name}) => '${name} (Varsayılan)';
	@override String get animeNote => 'Bu dizi bir anime.';
	@override String get requestSubmitted => 'İstek gönderildi';
	@override String requestFailed({required Object error}) => 'İstek başarısız oldu: ${error}';
	@override String get requestsLoadFailed => 'İstek seçenekleri yüklenemedi';
	@override String get nothingToRequest => 'Her şey zaten mevcut veya istendi.';
	@override String get statusAvailable => 'Mevcut';
	@override String get statusPartiallyAvailable => 'Kısmen mevcut';
	@override String get notifyMe => 'Kullanılabilir olduğunda bildir';
	@override String get notificationsOn => 'Bildirimler açık';
	@override String get alreadyRequested => 'Zaten istendi';
	@override String get monitoring => 'Bu içerik takip ediliyor. Kitaplığınıza eklendiğinde Luroka içinde bildirim alacaksınız.';
	@override String get watchingAvailability => 'Kullanıma sunulması beklenenler';
	@override String get stopWatching => 'Bildirimleri kapat';
	@override String get requestMissing => 'Eksik sezonları iste';
	@override String get requestAgain => 'Tekrar iste';
	@override String get watchFailed => 'Bildirimler güncellenemedi.';
	@override String get statusRequested => 'İstendi';
	@override String get statusProcessing => 'İşleniyor';
	@override String get statusBlocklisted => 'Engelleme listesinde';
	@override String couldNotReach({required Object url, required Object error}) => '${url} adresine ulaşılamadı: ${error}';
	@override String noInstanceAtUrl({required Object url, required Object status}) => '${url} adresinde Seerr örneği bulunamadı (HTTP ${status})';
	@override String get behindAuthProxy => 'Seerr yerine kimlik doğrulayan bir ters proxy (SSO veya HTTP kimlik doğrulaması) yanıt verdi. Luroka bunun üzerinden giriş yapamaz: bu uygulama için Seerr\'in /api/v1 yolunun proxy\'yi atlamasına izin verin veya Seerr\'e doğrudan ulaşan bir adres kullanın.';
	@override String get invalidUrl => 'https://seerr.example.com gibi bir sunucu adresi girin';
	@override String get quickConnectUnsupported => 'Bu Seerr örneği Quick Connect\'i desteklemiyor. Seerr 3.4 veya daha yenisini gerektiriyor.';
	@override String get notInitialized => 'Bu Seerr örneği ilk çalıştırma kurulumunu tamamlamadı';
	@override String get noPlexTokenForReauth => 'Yeniden giriş yapmak için kullanılabilir Plex belirteci yok';
	@override String get noStoredCredentials => 'Yeniden giriş yapmak için kullanılabilir kayıtlı kimlik bilgisi yok';
	@override String get signInRejected => 'Giriş reddedildi';
	@override String get noSessionCookie => 'Seerr bir oturum çerezi oluşturmadı';
	@override String get freshCookieRejected => 'Seerr yeni oturum çerezini reddetti';
	@override String get noUserInformation => 'Seerr kullanıcı bilgilerini döndürmedi';
	@override String get sessionRejectedAfterReauth => 'Yeniden giriş yapıldıktan sonra oturum reddedildi';
	@override String get permissionDenied => 'Seerr bu eylemi reddetti: hesabınız artık gerekli izne sahip değil';
	@override String get permissionRevoked => 'Bunu isteme izniniz artık yok';
}

// Path: services
class _Translations$services$tr extends Translations$services$en {
	_Translations$services$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Servisler';
	@override String get hubSubtitle => 'İzleme ilerlemesini eşitleyin ve yeni başlıklar isteyin.';
	@override String get discoverySection => 'Keşif ve istekler';
	@override String get trackingSection => 'İzleme ve listeler';
	@override String get seerrDescription => 'Seerr sunucunuzdaki film ve dizileri bulun, istek gönderin.';
	@override String get tmdbDescription => 'Film ve dizileri, posterleri, puanları ve ayrıntıları keşfedin.';
	@override String get traktDescription => 'Film ve dizileri takip edin, izlenme durumunu eşitleyin ve izleme listenizi yönetin.';
	@override String get malDescription => 'Anime listenizi ve izleme ilerlemenizi eşitlenmiş tutun.';
	@override String get anilistDescription => 'Anime izleme listenizi tutun ve ilerlemenizi AniList ile eşitleyin.';
	@override String get simklDescription => 'Film, dizi ve animelerinizi Simkl ile takip edin.';
	@override String get mdblistDescription => 'MDBList listelerinizi ve film puanlarınızı bağlayın.';
	@override String connectionIntro({required Object service}) => '${service} hizmetini mevcut Luroka profilinize bağlayın. Bu bağlantıyı ve seçeneklerini istediğiniz zaman buradan yönetebilirsiniz.';
	@override String connectService({required Object service}) => '${service} hizmetini bağla';
	@override String get seerrConnectDescription => 'Luroka\'da film ve dizileri keşfedip istek göndermek için Seerr sunucunuzu bağlayın.';
	@override String get seerrServerStep => 'Seerr\'i açarken kullandığınız adresi girin. Sunucunuzun hangi oturum açma yöntemlerini desteklediğini kontrol edeceğiz.';
	@override String get seerrSignInStep => 'Sunucunuzun desteklediği bir oturum açma yöntemi seçin.';
	@override String get integrations => 'Entegrasyonlar';
	@override String get notConnected => 'Bağlı değil';
	@override String connectedAs({required Object username}) => '@${username} olarak bağlandı';
	@override String get scrobble => 'İlerlemeyi otomatik takip et';
	@override String get scrobbleDescription => 'Bir bölümü veya filmi bitirdiğinizde listenizi güncelleyin.';
	@override String disconnectConfirm({required Object service}) => '${service} bağlantısı kesilsin mi?';
	@override String disconnectConfirmBody({required Object service}) => 'Luroka, ${service} güncellemeyi durduracak. İstediğiniz zaman yeniden bağlanabilirsiniz.';
	@override String connectFailed({required Object service}) => '${service} ile bağlantı kurulamadı. Tekrar deneyin.';
	@override late final _Translations$services$names$tr names = _Translations$services$names$tr._(_root);
	@override late final _Translations$services$simklReconnect$tr simklReconnect = _Translations$services$simklReconnect$tr._(_root);
	@override late final _Translations$services$deviceCode$tr deviceCode = _Translations$services$deviceCode$tr._(_root);
	@override late final _Translations$services$oauthProxy$tr oauthProxy = _Translations$services$oauthProxy$tr._(_root);
	@override late final _Translations$services$pendingAuth$tr pendingAuth = _Translations$services$pendingAuth$tr._(_root);
	@override late final _Translations$services$libraryFilter$tr libraryFilter = _Translations$services$libraryFilter$tr._(_root);
}

// Path: offlineRecovery
class _Translations$offlineRecovery$tr extends Translations$offlineRecovery$en {
	_Translations$offlineRecovery$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sunucularınız çevrimdışı';
	@override String get description => 'İndirdiğiniz dosyalar hâlâ mevcut. Sunucunuz geri döndüğünde yeniden bağlanmayı deneyin veya başka bir sunucu ekleyin.';
	@override String get appleTvDescription => 'Luroka medya sunucularınıza erişemedi. Kullanılabilir olduklarında yeniden bağlanmayı deneyin veya izlemeye devam etmek için başka bir sunucu ekleyin.';
	@override String get kidsDescription => 'Medya sunucunuza ulaşamadık. Yeniden bağlanmayı deneyin veya bir ebeveynden yardım isteyin.';
	@override String get retrying => 'Bağlanıyor…';
	@override String get addServer => 'Sunucu ekle';
}

// Path: releaseUpdates
class _Translations$releaseUpdates$tr extends Translations$releaseUpdates$en {
	_Translations$releaseUpdates$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get manualInstructions => 'Sürüm arşivini GitHub adresinden indirin, APK dosyasını çıkartın ve Android cihazınıza yükleyin.';
	@override String get tvInstructions => 'Sürümü indirmek için bu adresi telefonunuzda veya bilgisayarınızda açın veya QR kodunu tarayın.';
	@override String get pressBackAgain => 'Oynatma işleminden çıkmak için tekrar Geri tuşuna basın';
}

// Path: profileIntegrations
class _Translations$profileIntegrations$tr extends Translations$profileIntegrations$en {
	_Translations$profileIntegrations$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Luroka\'yu kendinize ait yapın';
	@override String get description => 'İzlediklerinizi takip etmek ve yeni filmler ve şovlar talep etmek için favori hizmetlerinizi bağlayın. Her Luroka profilinin kendi bağlantıları vardır.';
	@override String get step => 'İsteğe bağlı entegrasyonlar';
	@override String get examples => 'Trakt · Simkl · AniList · MyAnimeList · Seerr';
	@override String get connect => 'Entegrasyonları keşfedin';
	@override String get later => 'Daha sonra kur';
	@override String get manage => 'Entegrasyonları yönet';
	@override String forProfile({required Object name}) => '${name} için bağlantılar';
}

// Path: profileSetupGuide
class _Translations$profileSetupGuide$tr extends Translations$profileSetupGuide$en {
	_Translations$profileSetupGuide$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get useDefaults => 'Varsayılanları kullan';
	@override String get tabletSpotlightStyle => 'Tablet vitrin stili';
	@override String get spotlightClassic => 'Klasik';
	@override String get spotlightMarquee => 'Marquee';
	@override String get spotlightTonight => 'Bu akşamın seçimleri';
	@override String get phoneSpotlight => 'Telefonda sinematik vitrin';
	@override String get phoneSpotlightCinematic => 'Üzerinde başlık bulunan yatay görsel';
	@override String get phoneSpotlightClassic => 'Klasik afiş kartı';
	@override String get title => 'Profil kurulumu';
	@override String get description => 'Luroka\'nun bu cihazda bu profil için nasıl görüneceğini ve nasıl hissettireceğini seçin. Her şeyi daha sonra Ayarlar\'dan değiştirebilirsiniz.';
	@override String get appearanceStep => 'Görünüm';
	@override String get homeStep => 'Ana ekranınız';
	@override String get preview => 'Önizleme';
	@override String get previewTitle => 'Eviniz';
	@override String get previewPoster => 'Poster';
	@override String get posterArtwork => 'Yalnızca sanat eseri';
	@override String get posterWithDetails => 'Poster ayrıntılarını göster';
	@override String get musicDescription => 'Bir filmin veya dizinin temasını, mümkün olduğunda ayrıntılar sayfası açıkken oynatın.';
	@override String get moreThemes => 'Daha fazla tema';
	@override String get fewerThemes => 'Daha az tema';
	@override String get spotlightHeading => 'Spotlight\'ta ne görünmeli?';
	@override String get progressHeading => 'İzlemeye Devam Edin ve Sıradakine Geçin';
	@override String get skip => 'Varsayılanları kullanın ve izlemeye başlayın';
	@override String get finish => 'İzlemeye başla';
	@override String get back => 'Geri';
	@override String get kContinue => 'Devam et';
	@override String get chooseLater => 'Kitaplıkları daha sonra seçin';
	@override String get libraryScope => 'Bu, bu profil için Luroka\'da görünenleri değiştirir; sunucu izinlerini değiştirmez.';
	@override String get createdTitle => 'Profil oluşturuldu';
	@override String get createdDescription => 'Yeni profiliniz hazır. Sahibi onu ilk açtığında kişiselleştirebiliyor.';
	@override String get switchProfile => 'Bu profile geç';
	@override String get stayHere => 'Mevcut profilde kal';
}

// Path: animeFavorites
class _Translations$animeFavorites$tr extends Translations$animeFavorites$en {
	_Translations$animeFavorites$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get filter => 'anime';
	@override String get manage => 'Animeyi yönet';
	@override String get description => 'Otomatik algılama, anime kitaplığı adlarını ve mevcut anime etiketlerini veya kimliklerini kullanır. Kitaplıkları seçin ve bireysel favorileri düzeltin. Seçimler, profiliniz için bu cihaza kaydedilir.';
	@override String get libraries => 'Anime kütüphaneleri';
	@override String get libraryHint => 'Anime adlı kütüphaneler otomatik olarak tanınır. Sınıflandırmasını değiştirmek için bir kitaplık seçin.';
	@override String get titles => 'Favori başlıklar';
	@override String get titleHint => 'Anime olarak işaretlemek veya otomatik eşleşmeyi düzeltmek için bir başlık seçin.';
	@override String get automatic => 'Otomatik';
	@override String get include => 'anime';
	@override String get exclude => 'anime değil';
	@override String get automaticIncluded => 'Otomatik · Anime';
	@override String get automaticExcluded => 'Otomatik · Anime değil';
	@override String get noLibraries => 'Bağlı kitaplık yok.';
	@override String get noTitles => 'Favori film veya şov yok.';
	@override String get empty => 'Favori anime bulunamadı. Anime kitaplıklarınızı kontrol edin veya bir başlığı anime olarak işaretleyin.';
	@override String get saveFailed => 'Anime ayarlarınız kaydedilemedi. Lütfen tekrar deneyin.';
}

// Path: addServer
class _Translations$addServer$tr extends Translations$addServer$en {
	_Translations$addServer$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String addMediaBrowserTitle({required Object product}) => '${product} sunucusu ekle';
	@override String get serverUrls => 'Sunucu URL\'leri';
	@override String get serverUrlsHelper => 'Virgülle ayrılmış birden fazla URL\'ye izin verilir.';
	@override String get findServer => 'Sunucu bul';
	@override String searchingLocalMediaBrowserServers({required Object product}) => 'Yerel ${product} sunucuları aranıyor...';
	@override String localMediaBrowserServers({required Object product}) => 'Kaydedilen ve yakındaki ${product} sunucuları';
	@override String get username => 'Kullanıcı adı';
	@override String get password => 'Şifre';
	@override String get signIn => 'Giriş Yap';
	@override String get change => 'Değiştir';
	@override String get required => 'Gerekli';
	@override String couldNotReachServer({required Object error}) => 'Sunucuya ulaşılamadı: ${error}';
	@override String signInFailed({required Object error}) => 'Giriş başarısız: ${error}';
	@override String quickConnectFailed({required Object error}) => 'Hızlı Bağlantı başarısız: ${error}';
	@override String get addPlexTitle => 'Plex ile Giriş Yap';
	@override String get pinExpired => 'Giriş yapmadan önce PIN süresi doldu. Lütfen tekrar deneyin.';
	@override String failedToRegisterAccount({required Object error}) => 'Hesap kaydı başarısız oldu: ${error}';
	@override String enterMediaBrowserUrlError({required Object product}) => '${product} sunucu URL\'nizi girin';
	@override String get addConnectionTitle => 'Bağlantı ekle';
	@override String addConnectionTitleScoped({required Object name}) => '${name} profiline ekle';
	@override String get signInWithPlexCard => 'Plex ile Giriş Yap';
	@override String get signInWithPlexCardSubtitle => 'Bu cihazı yetkilendirin. Paylaşılan sunucular eklenir.';
	@override String get signInWithPlexCardSubtitleScoped => 'Bir Plex hesabını yetkilendirin. Ev kullanıcıları profile dönüşür.';
	@override String connectToMediaBrowserCard({required Object product}) => '${product} ile Bağlan';
	@override String get connectToMediaBrowserCardSubtitle => 'Sunucu URL\'nizi, kullanıcı adınızı ve şifrenizi girin.';
	@override String connectToMediaBrowserCardSubtitleScoped({required Object product, required Object name}) => '${product} sunucunuza giriş yapın. ${name} profiline bağlanır.';
	@override String get borrowFromAnotherProfile => 'Başka bir profilden ödünç al';
	@override String get borrowFromAnotherProfileSubtitle => 'Başka bir profilin bağlantısını yeniden kullanın. PIN korumalı profiller bir PIN gerektirir.';
	@override String get invalidCredentials => 'Geçersiz kullanıcı adı veya şifre';
	@override String get authResponseNotJson => 'Kimlik doğrulama yanıtı geçerli bir JSON değildi';
	@override String get authResponseIncomplete => 'Sunucudan gelen oturum açma yanıtı eksikti';
	@override String get quickConnectRejected => 'Quick Connect sunucu tarafından reddedildi';
	@override String get quickConnectNotJson => 'Quick Connect yanıtı geçerli bir JSON değildi';
	@override String get quickConnectMissingFields => 'Quick Connect yanıtında kod veya gizli anahtar eksik';
	@override String get quickConnectPollRejected => 'Quick Connect yoklaması sunucu tarafından reddedildi';
	@override String get serverTimedOut => 'Sunucu zamanında yanıt vermedi';
	@override String get responseNotJson => 'Sunucu yanıtı geçerli bir JSON değildi';
	@override String responseMissingIdentity({required Object product}) => 'Yanıtta kimlik veya sunucu adı eksik — bu bir ${product} sunucusu mu?';
	@override String probeFailed({required Object error}) => 'Sunucuya ulaşılamadı: ${error}';
	@override String enterAtLeastOneUrl({required Object product}) => 'En az bir ${product} sunucu URL\'si girin';
	@override String noReachableServer({required Object product}) => 'Ulaşılabilir ${product} sunucusu bulunamadı';
	@override String urlsPointToDifferentServers({required Object product}) => 'Bu URL\'ler farklı ${product} sunucularını gösteriyor';
	@override String urlDoesNotMatchServer({required Object product}) => 'Bu URL, ${product} sunucusuyla eşleşmiyor';
	@override String get redirectUnsupported => 'Sunucu desteklenmeyen bir URL\'ye yönlendirdi';
	@override String redirectDifferentHost({required Object product}) => 'Sunucu farklı bir ana makineye yönlendirdi. Nihai ${product} URL\'sini doğrudan girin.';
	@override String get redirectInsecure => 'Sunucu HTTPS\'den güvenli olmayan bir URL\'ye yönlendirdi';
	@override String redirectUnsupportedEnterFinal({required Object product}) => 'Sunucu desteklenmeyen bir URL\'ye yönlendirdi. Nihai ${product} URL\'sini doğrudan girin.';
}

// Path: episodeDetails
class _Translations$episodeDetails$tr extends Translations$episodeDetails$en {
	_Translations$episodeDetails$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get previous => 'Önceki bölüm';
	@override String get next => 'Sonraki bölüm';
}

// Path: tvEdgeMenu
class _Translations$tvEdgeMenu$tr extends Translations$tvEdgeMenu$en {
	_Translations$tvEdgeMenu$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'TV gezinmesi';
	@override String get top => 'Üst çubuk';
	@override String get both => 'Üst çubuk ve yan menü';
	@override String get hint => 'Yan menüyü açmak için bir satırın ilk öğesinde sola basın. Dönmek için sağa veya Geri düğmesine basın.';
	@override String get tryMenu => 'Gezinmeyi dene';
	@override String get allLibraries => 'Tüm kitaplıklar';
	@override String get browse => 'Göz at';
	@override String get more => 'Diğer';
	@override String get closeHint => 'Kapatmak için sağa veya Geri düğmesine basın';
}

// Path: showDetailLayout
class _Translations$showDetailLayout$tr extends Translations$showDetailLayout$en {
	_Translations$showDetailLayout$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Dizi ayrıntıları düzeni';
	@override String get description => 'Dizi ve bölümlerin televizyonda nasıl gösterileceğini seçin.';
	@override String get compact => 'Kompakt bölüm listesi';
	@override String get cinematic => 'Sinematik';
	@override String get seasons => 'Bir sezon seçin';
	@override String get episodes => 'Bölümler';
	@override String get details => 'Ayrıntılar';
	@override String get cast => 'Oyuncular';
	@override String get related => 'Benzer içerikler';
}

// Path: iconStyles
class _Translations$iconStyles$tr extends Translations$iconStyles$en {
	_Translations$iconStyles$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Simge stili';
	@override String get description => 'Uygulama kontrollerinin görünümünü seçin. Değişiklikler bu profile uygulanır.';
	@override String get current => 'Luroka Bold';
	@override String get lucide => 'Lucide';
	@override String get lucideDescription => 'Kullanılamayan simgeler için Material alternatifleri içeren sade çizgi simgeleri.';
	@override String get outline => 'Material Outline';
}

// Path: kidsUi
class _Translations$kidsUi$tr extends Translations$kidsUi$en {
	_Translations$kidsUi$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get labelMoonlight => 'Ayışığı';
	@override String get labelGalaxy => 'Galaksi';
	@override String get labelRedCarpet => 'Kırmızı halı';
	@override String get labelTreehouse => 'Ağaç evi';
	@override String get labelBeach => 'Plaj';
	@override String get labelCastle => 'Kale';
	@override String get labelCamping => 'Kamp yapmak';
	@override String get labelWinter => 'Kış';
	@override String get labelUnderwater => 'Sualtı';
	@override String get labelTapYourFavourite => 'Favorinize dokunun';
	@override String get labelDecideLater => 'Daha sonra karar ver';
	@override String get labelGettingYourMovieReady => 'Filminiz hazırlanıyor…';
	@override String get labelSkipIntro => 'Girişi atla';
	@override String get labelWatchLater => 'Daha sonra izle';
	@override String get labelSavedToWatchLater => 'Daha sonra izle\'ye kaydedildi';
	@override String get labelRemovedFromWatchLater => 'Daha sonra Watch\'tan kaldırıldı';
	@override String get labelCarousel => 'Atlıkarınca';
	@override String get labelBeforeBed => 'Yatmadan önce';
	@override String get labelNewForYou => 'Sizin için yeni';
	@override String get labelLittleKids => 'Küçük çocuklar';
	@override String get labelWorlds => 'Dünyalar';
	@override String get labelExploreWorlds => 'Dünyaları keşfet';
	@override String get labelCharacters => 'Karakterler';
	@override String get labelDinosaurs => 'Dinozorlar';
	@override String get labelDinos => 'Dinozorlar';
	@override String get labelLibraryListUnavailableCheckYourServerConnection => 'Kütüphane listesi mevcut değil. Sunucu bağlantınızı kontrol edin.';
	@override String get labelServerLibraryListIncompleteCheckServerAvailability => 'Sunucu kitaplığı listesi eksik. Sunucu kullanılabilirliğini kontrol edin.';
	@override String get labelNoLibrariesReturnedByTheConnectedServers => 'Bağlı sunucular tarafından döndürülen kitaplık yok.';
	@override String get labelTravel => 'Seyahat';
	@override String get labelWatchAgain => 'Tekrar izle';
	@override String get labelChooseATitle => 'Bir başlık seçin';
	@override String get labelAllTitles => 'Tüm başlıklar';
	@override String get labelQuickWatch => 'Kısa seyir';
	@override String get labelAddedToMyFavourites => 'Favorilerime eklendi';
	@override String get labelRemovedFromMyFavourites => 'Favorilerim\'den kaldırıldı';
	@override String get labelPickAStory => 'Hikâye seç';
	@override String get labelNotTonight => 'Bu gece değil';
	@override String get labelIdWatchIt => 'Onu izlerdim';
	@override String get labelLoveIt => 'Bayıldım!';
	@override String get labelAnything => 'Herhangi bir şey';
	@override String get labelViewer => 'Görüntüleyici';
	@override String get labelNewToUs => 'Bizim için yeni';
	@override String get labelFavourites => 'Favoriler';
	@override String get labelNoTakersThisTimeTryShufflingTheMovies => 'Bu sefer alıcı yok. Filmleri karıştırmayı deneyin.';
	@override String get labelThisMovieIsNoLongerAvailableForEveryone => 'Bu film artık herkese açık değil.';
	@override String get labelOff => 'Kapalı';
	@override String get labelShuffle => 'Karıştır';
	@override String get labelGuest => 'Misafir';
	@override String get labelAddSomeone => 'Birisini ekle';
	@override String get labelMum => 'Anne';
	@override String get labelDad => 'Baba';
	@override String get labelFriend => 'Arkadaş';
	@override String get labelEnterAName => 'Bir ad girin';
	@override String get labelChooseADifferentName => 'Farklı bir ad seçin.';
	@override String get labelCancel => 'İptal';
	@override String get labelAdd => 'Ekle';
	@override String get labelFamilyNight => 'Aile gecesi';
	@override String get labelJustMe => 'Sadece ben';
	@override String get labelWatchTogether => 'Birlikte izle';
	@override String get labelPastNights => 'Geçmiş geceler';
	@override String get labelEveryoneVotesGuestsFollowTheChildrensViewingLimits => 'Herkes oy veriyor. Misafirler çocukların izleme sınırlarına uymaktadır.';
	@override String get labelContinue => 'Devam et';
	@override String get labelFunny => 'Komik';
	@override String get labelMagic => 'Büyü';
	@override String get labelAdventure => 'Macera';
	@override String get labelAnimals => 'Hayvanlar';
	@override String get labelSleepy => 'Uykulu';
	@override String get labelAnyLength => 'Herhangi bir uzunluk';
	@override String get labelUpTo30Min => '30 dakikaya kadar';
	@override String get labelUpTo1Hour => '1 saate kadar';
	@override String get labelFullMovie => 'Filmin tamamı';
	@override String get labelSkipAndSurpriseUs => 'Atlayın ve bizi şaşırtın';
	@override String get labelFindMovies => 'Film bul';
	@override String get labelPickForUs => 'Bizim için seç';
	@override String get labelAllMatchingMoviesAreAlreadyHere => 'Eşleşen tüm filmler zaten burada.';
	@override String get labelChooseAnotherMovie => 'Başka bir film seç';
	@override String get labelNoMatchesYetTryAnotherMoodOrLength => 'Henüz maç yok. Başka bir ruh hali veya uzunluk deneyin.';
	@override String get labelStartVoting => 'Oylamaya başlayın';
	@override String get labelPickForMe => 'Benim için seç';
	@override String get labelBrowseAll => 'Tümüne göz at';
	@override String get labelReplaceLast => 'Sonuncuyu değiştir';
	@override String get labelAddMovie => 'Film ekle';
	@override String get labelChooseYourMovie => 'Filminizi seçin';
	@override String get label01Or2Points => '0, 1 veya 2 puan';
	@override String get labelStillTiedARandomDrawPickedThisMovie => 'Hala bağlı! Bu film rastgele bir çekilişle seçildi.';
	@override String get labelStartMovie => 'Filmi başlat';
	@override String get labelHideResults => 'Sonuçları gizle';
	@override String get labelSeeResults => 'Sonuçları görün';
	@override String get labelVoteAgain => 'Tekrar oy verin';
	@override String get labelMoviesYouStartHereWillAppearOnThis => 'Burada başlattığınız filmler bu rafta görünecektir.';
	@override String get labelCouldNotSaveYourCinema => 'Sinemanız kaydedilemedi.';
	@override String get labelDidYouEnjoyIt => 'Hoşuna gitti mi?';
	@override String get labelLovedIt => 'Onu sevdim';
	@override String get labelItWasGood => 'Iyiydi';
	@override String get labelNotForMe => 'Benim için değil';
	@override String get labelCouldNotSaveYourRating => 'Derecelendirmeniz kaydedilemedi.';
	@override String get labelMovieNight => 'Film gecesi';
	@override String get labelWhosWatching => 'Kim izliyor?';
	@override String get labelWhatsTheMood => 'Ruh halin nasıl?';
	@override String get labelChooseAMoodAndALength => 'Bir ruh hali ve uzunluk seçin.';
	@override String get labelTonightsNominees => 'Bu gecenin adayları';
	@override String get labelChooseAMovieOrBrowseAll => 'Bir film seçin veya tümüne göz atın.';
	@override String get labelChooseAPosterToReplaceIt => 'Değiştirilecek bir poster seçin.';
	@override String get labelYourVotesArePrivate => 'Oylarınız özeldir.';
	@override String get labelReady => 'Hazır';
	@override String get labelItsATie => 'Bu bir kravat!';
	@override String get labelRateTheFinalistsAgainAnotherTieGoesTo => 'Finalistleri tekrar değerlendirin. Başka bir beraberlik rastgele bir çekilişe gidiyor.';
	@override String get labelFinalVote => 'Son oy';
	@override String get labelStillTied => 'Hala bağlı!';
	@override String get labelLetTheWheelDecide => 'Bırakın çark karar versin.';
	@override String get labelTonightsMovie => 'Bu gecenin filmi';
	@override String get labelTonightsWinner => 'Bu gecenin kazananı!';
	@override String get labelChosenByDraw => 'Çekilişle seçildi';
	@override String get labelChooseAMovieToRateIt => 'Derecelendirmek için bir film seçin.';
	@override String get labelYourCinema => 'Sizin sinemanız';
	@override String get labelRememberedForYourNextMovieNight => 'Bir sonraki film geceniz için hatırlandı.';
	@override String get labelNoIntro => 'Giriş yok';
	@override String get labelOriginal => 'Orijinal';
	@override String get labelLagoon => 'Lagün';
	@override String get labelPeach => 'Şeftali';
	@override String get labelLilac => 'Leylak';
	@override String get labelSailor => 'Denizci';
	@override String get labelExplorer => 'Kaşif';
	@override String get labelBest => 'En iyi';
	@override String get labelMovies => 'Filmler';
	@override String get labelLibraryUnavailable => 'Kütüphane kullanılamıyor';
	@override String get labelNoMorePermittedEpisodesAvailable => 'İzin verilen başka bölüm yok';
	@override String get labelWholeSeason => 'Tüm sezon';
	@override String get labelSaveSelection => 'Seçimi kaydet';
	@override String get labelCouldNotLoadEpisodesTryAgain => 'Bölümler yüklenemedi. Tekrar deneyin.';
	@override String get labelNoMoviesFitThisTripTryMoreTime => 'Bu geziye uygun film yok. Daha fazla zaman veya boş alan deneyin.';
	@override String get labelSelected => 'Seçildi';
	@override String get labelDownloaded => 'İndirildi';
	@override String get labelSmallest => 'En küçük';
	@override String get labelPackForMyTrip => 'Yolculuğum için bavulumu hazırla';
	@override String get labelPickYourTripLengthAndFilePreferencePack => 'Seyahat sürenizi ve dosya tercihinizi seçin. Seyahatim için paket, seçimi uygun filmlerle değiştirir. Kalite mevcut sürümlere bağlıdır.';
	@override String get labelSearchTitles => 'Başlıkları ara';
	@override String get labelJumpToLetter => 'Harfe atla';
	@override String get labelAll => 'Hepsi';
	@override String get labelShows => 'TV Dizileri';
	@override String get labelNoTitlesHereYet => 'Burada henüz başlık yok';
	@override String get labelCouldNotCancelDownload => 'İndirme işlemi iptal edilemedi';
	@override String get labelShow => 'TV Dizisi';
	@override String get labelContinueWatching => 'İzlemeye devam et';
	@override String get labelShortAdventures => 'Kısa maceralar';
	@override String get labelMiniMovies => 'Kısa filmler';
	@override String get labelSomethingNew => 'Yeni bir şey';
	@override String get labelFindMoreShows => 'Daha fazla gösteri bul';
	@override String get labelResume => 'Devam Et';
	@override String get labelPlay => 'Oynat';
	@override String get labelStartWatching => 'İzlemeye başla';
	@override String get labelPreviousTitle => 'Önceki başlık';
	@override String get labelNextTitle => 'Sonraki başlık';
	@override String get labelDetails => 'Ayrıntılar';
	@override String get labelRemoveFavourite => 'Favoriyi kaldır';
	@override String get labelAddFavourite => 'Favori ekle';
	@override String get labelRemoveFromWatchLater => 'Daha sonra İzle\'den kaldır';
	@override String get labelAddToWatchLater => 'Daha sonra İzlemeye Ekle';
	@override String get labelPlayAgain => 'Tekrar oyna';
	@override String get labelMoreEpisodes => 'Daha fazla bölüm';
	@override String get labelJustOneEpisode => 'Sadece bir bölüm';
	@override String get labelFinishAMovieOrEpisodeAndItWill => 'Bir filmi veya bölümü bitirdiğinizde burada görünecektir.';
	@override String get labelYourFinishedStoriesArentAvailableRightNow => 'Biten hikayeleriniz şu anda kullanılamıyor.';
	@override String get labelChooseYourFirstStoryForThisCollection => 'Bu koleksiyon için ilk hikayenizi seçin.';
	@override String get labelNoStoriesFitThisTimeTryALonger => 'Bu sefer hiçbir hikaye sığmıyor. Daha uzun bir seçim deneyin.';
	@override String get labelPickAnotherStory => 'Başka bir hikaye seç';
	@override String get labelAddTitles => 'Başlık ekle';
	@override String get labelKidsRadio => 'Çocuk Radyosu';
	@override String get labelMyFavourites => 'Favorilerim';
	@override String get labelSomeStoriesAreUnavailable => 'Bazı hikayeler kullanılamıyor';
	@override String get labelSeeAll => 'Tümünü gör';
	@override String get labelMyCollections => 'Koleksiyonlarım';
	@override String get labelEditCollections => 'Koleksiyonları düzenle';
	@override String get labelPrepareForTravelParentPin => 'Seyahate hazırlanın · Ebeveyn PIN\'i';
	@override String get labelWaitingForAnAvailableCopy => 'Kullanılabilir bir kopya bekleniyor';
	@override String get labelWaitingForTheHostToPickAMovie => 'Toplantı sahibinin film seçmesi bekleniyor';
	@override String get labelThemeColour => 'Tema rengi';
	@override String get labelDefault => 'Varsayılan';
	@override String get labelSaved => 'Kaydedildi';
	@override String get labelCouldNotPlayThisTrack => 'Bu parça çalınamadı.';
	@override String get labelNoApprovedTracksAvailableRightNow => 'Şu anda onaylanmış parça yok.';
	@override String get labelSleepTimer => 'Uyku zamanlayıcısı';
	@override String get labelMusicAndStoriesPickedByAParent => 'Bir ebeveyn tarafından seçilen müzik ve hikayeler';
	@override String get labelTravelMyDownloads => 'Seyahat • İndirdiklerim';
	@override String get labelWaitingForAParent => 'Bir ebeveyni bekliyorum';
	@override String get labelAskAParent => 'Bir ebeveyne sorun';
	@override String get labelHomeStyle => 'Ev tarzı';
	@override String get labelAuto => 'Otomatik';
	@override String get labelKids => 'Çocuklar';
	@override String get labelOlderKids => 'Daha büyük çocuklar';
	@override String get labelMyCompanion => 'Arkadaşım';
	@override String get labelReadFocusedTitlesAloud => 'Odaklanılan başlıkları yüksek sesle okuyun';
	@override String get labelHomeAvatarAccessory => 'Ev avatarı aksesuarı';
	@override String get labelOutfit => 'Kıyafet';
	@override String get labelColour => 'Renk';
	@override String get labelFamilyIntelligence => 'Aile Zekası';
	@override String get labelCheckAgeRatingsReviewTitlesAndSetContent => 'Yaş derecelendirmelerini kontrol edin, başlıkları inceleyin ve içerik sınırlarını ayarlayın';
	@override String get labelSensitiveContent => 'Hassas içerik';
	@override String get labelHidesMatchesInEnglishDescriptionsGenresAndAdvisories => 'İngilizce açıklamalarda, türlerde ve tavsiyelerde eşleşmeleri gizler. Eksik veya tamamlanmamış etiketler sahneleri kaçırabilir.';
	@override String get labelTravelDownloadAllowance => 'Seyahat indirme ödeneği';
	@override String get labelUsesReportedMediaSizesExistingDownloadsAreKept => 'Bildirilen ortam boyutlarını kullanır. Mevcut indirmeler korunur.';
	@override String get labelNoLimit => 'Sınır yok';
	@override String get labelPlayTheNextEpisodeAutomatically => 'Sonraki bölümü otomatik olarak oynat';
	@override String get labelAlwaysOffInTheLast30MinutesBefore => 'Yatmadan önceki son 30 dakika içinde daima kapalı olun.';
	@override String get labelOnlyStartMoviesThatFitBeforeBedtime => 'Yalnızca yatmadan önce uygun olan filmleri başlatın';
	@override String get labelUsesTheFullRuntimeMoviesWithoutARuntime => 'Tam çalışma zamanını kullanır. Çalışma zamanı olmayan filmlerin bunun kapatılması gerekir.';
	@override String get labelSaturdayAndSunday => 'Cumartesi ve Pazar';
	@override String get labelUseDailyLimit => 'Günlük sınırı kullan';
	@override String get labelLearningHours => 'Öğrenme saatleri';
	@override String get labelOnlyTitlesMarkedByAParentInKids => 'Bu saatlerde yalnızca Çocuk profillerinde bir ebeveyn tarafından işaretlenen oyunlar oynatılabilir. İşaretli başlıklar olmadan oynatma engellenir.';
	@override String get labelLearningStarts => 'Öğrenme başlıyor';
	@override String get labelLearningEnds => 'Öğrenme biter';
	@override String get labelLearning => 'Öğrenme';
	@override String get labelReviewOnThisDevice => 'Bu cihazda inceleme';
	@override String get labelAllowOnePlaybackStart => 'Bir oynatmanın başlatılmasına izin ver';
	@override String get labelApproveThisEpisode => 'Bu bölümü onayla';
	@override String get labelAlwaysApproveAgeAndLibraryRulesStillApply => 'Her zaman onayla • yaş ve kütüphane kuralları hâlâ geçerlidir';
	@override String get labelDeny => 'Reddet';
	@override String get labelNoLibraryTitlesOnHomeOpenAMovie => 'Ana Sayfada kütüphane başlığı yok. Bir filmi veya şovu açın ve Çocuk profilleri\'ni seçin.';
	@override String get labelAParentRatingCanFillAMissingRating => 'Ebeveyn derecelendirmesi eksik bir derecelendirmeyi doldurabilir. Daha katı yaş ve kütüphane kuralları hâlâ geçerlidir.';
	@override String get labelParentMinimumAge => 'Ebeveyn minimum yaşı';
	@override String get labelNotSet => 'Ayarlanmadı';
	@override String get labelNotAssessed => 'Değerlendirilmedi';
	@override String get labelBlockThisTitle => 'Bu başlığı engelle';
	@override String get labelConflictingTitleIdsCheckYourServerMatch => 'Çakışan başlık kimlikleri · sunucu eşleşmenizi kontrol edin';
	@override String get labelBlocked => 'Engellendi';
	@override String get labelFamilyGuide => 'Aile rehberi';
	@override String get labelMovieNightCinemaIntro => 'Film Gecesi sinema tanıtımı';
	@override String get labelShowTheTheatreWhileTheMovieLoads => 'Film yüklenirken sinema salonunu gösterin.';
	@override String get labelWorldsLibraryCheck => 'Dünyalar kütüphanesi kontrolü';
	@override String get labelAllAvailableLibrariesLoaded => 'Mevcut tüm kütüphaneler yüklendi.';
	@override String get labelCheckUsUkAndGermanCertificationsThroughTmdb => 'TMDB aracılığıyla ABD, İngiltere ve Almanya sertifikalarını kontrol edin ve Cinemeta açıklamalarında içerik ipuçlarını arayın. Alt ayrıntıları değil, paylaşım başlığı kimliklerini kontrol eder. İncelemeler bu cihaza kaydedilir.';
	@override String get labelCheckMoviesAndShowsOnHome => 'Ana Sayfa\'da filmleri ve programları kontrol edin';
	@override String get labelCheckThisTitle => 'Bu başlığı kontrol edin';
	@override String get labelOnlyVerifiedTitles => 'Yalnızca doğrulanmış başlıklar';
	@override String get labelHideUncheckedTitlesAndConflictingRatingsUntilReviewed => 'İncelenene kadar işaretlenmemiş başlıkları ve çakışan derecelendirmeleri gizleyin. Bilinen bir yaş gereklidir.';
	@override String get labelContentLimits => 'İçerik sınırları';
	@override String get labelMaximumIntensityAllowed => 'İzin verilen maksimum yoğunluk';
	@override String get labelUsesYourAssessmentsAndEnglishMetadataCluesUnlabelled => 'Değerlendirmelerinizi ve İngilizce meta veri ipuçlarını kullanır. Etiketlenmemiş sahneler kaçırılabilir.';
	@override String get labelNeedsReview => 'İncelenmesi gerekiyor';
	@override String get labelCheckedTitles => 'Kontrol edilen başlıklar';
	@override String get labelPyjamas => 'Pijama';
	@override String get labelGoodnight => 'Iyi geceler';
	@override String get labelFinishThisEpisode => 'Bu bölümü bitir';
	@override String get labelRemoveFromKidsRadio => 'Kids Radio\'dan kaldır';
	@override String get labelAddToKidsRadioRatingAndLibraryRules => 'Kids Radio\'ya Ekle • derecelendirme ve kütüphane kuralları geçerlidir';
	@override String get labelRemoveFromAskAParent => 'Ebeveyne sor\'dan kaldır';
	@override String get labelShowTitleInAskAParent => 'Ebeveyne sor bölümünde başlığı göster';
	@override String get labelRemoveFromLearningHours => 'Öğrenme saatlerinden çıkar';
	@override String get labelAllowDuringLearningHours => 'Öğrenme saatlerinde izin ver';
	@override String get labelRemoveFromParentPicks => 'Ebeveyn seçimlerinden kaldır';
	@override String get labelSendToParentPicks => 'Ebeveyn seçimlerine gönder';
	@override String get labelUnhide => 'Göster';
	@override String get labelHide => 'Gizle';
	@override String get labelRemoveApproval => 'Onayı kaldır';
	@override String get labelApprove => 'Onayla';
	@override String get labelApproveForAllLinkedKids => 'Bağlantılı tüm çocuklar için onayla';
	@override String get labelParentPicks => 'Ebeveyn seçimleri';
	@override String get labelSpace => 'Uzay';
	@override String get labelBecauseYouLove => 'Sevdiğin için…';
	@override String get labelNewAdventures => 'Yeni maceralar';
	@override String get labelCosyStories => 'Rahat hikayeler';
	@override String get labelMadeForYou => 'Senin için yapıldı';
	@override String get labelFastFun => 'Hızlı ve Eğlenceli';
	@override String get labelHeroes => 'Kahramanlar';
	@override String get labelFairyTales => 'Peri Masalları';
	@override String get labelSingAlong => 'Birlikte Şarkı Söyleyin';
	@override String get labelRobots => 'Robotlar';
	@override String get labelDragons => 'Ejderhalar';
	@override String get labelMysteries => 'Gizemler';
	@override String get labelSports => 'Spor';
	@override String get labelPirates => 'Korsanlar';
	@override String get labelBedtime => 'Yatma zamanı';
	@override String get labelTogether => 'Birlikte';
	@override String get labelCrown => 'Taç';
	@override String get labelFlower => 'Çiçek';
	@override String get labelStar => 'Yıldız';
	@override String get labelHeadphones => 'Kulaklıklar';
	@override String get labelNone => 'Yok';
	@override String get labelFox => 'Tilki';
	@override String get labelBear => 'Ayı';
	@override String get labelOwl => 'Baykuş';
	@override String get labelPanda => 'Panda';
	@override String get labelCat => 'Kedi';
	@override String get labelDog => 'Köpek';
	@override String get labelScaryScenes => 'Korkunç sahneler';
	@override String get labelViolence => 'Şiddet';
	@override String get labelStrongLanguage => 'Güçlü dil';
	@override String get labelMatureThemes => 'Yetişkin temaları';
	@override String get labelFlashingLights => 'Yanıp sönen ışıklar';
	@override String get labelIntenseScenes => 'Yoğun sahneler';
	@override String get labelSexualContent => 'Cinsel içerik';
	@override String get labelAlcoholAndDrugs => 'Alkol ve uyuşturucu';
	@override String get labelMild => 'Hafif';
	@override String get labelModerate => 'Orta';
	@override String get labelStrong => 'Güçlü';
	@override String get labelWatchRequest => 'İzleme isteği';
	@override String get labelIncludingShortEpisodes => 'Kısa bölümler dahil';
	@override String get labelSpaceUnknown => 'Uzay bilinmiyor';
	@override String get labelUnrated => 'Derecelendirilmemiş';
	@override String get labelConnectTmdbInDiscoverForCertifications => 'Sertifikalar için Discover\'da TMDB\'yi bağlayın.';
	@override String get labelMovie => 'Film';
	@override String welcomeName({required Object name}) => 'Hoş geldiniz, ${name}';
	@override String turnName({required Object name}) => '${name}\'in sırası';
	@override String passName({required Object name}) => '${name}\'e geç';
	@override String chooseDevice({required Object name}) => '${name} seçsin';
	@override String voteDevice({required Object name}) => '${name}\'e oy verin';
	@override String seatCount({required Object count}) => '8 koltuktan ${count}\'i dolu';
	@override String voterCount({required Object number, required Object total}) => 'Seçmen ${number} / ${total}';
	@override String movieCount({required Object number, required Object total}) => '${number} / ${total}';
	@override String pointTotal({required Object score}) => '${score} puan';
	@override String availableTime({required Object count}) => '${count} dakika mevcut';
	@override String minutesShort({required Object count}) => '${count} dakika';
	@override String minutesLeft({required Object count}) => '${count} dakika kaldı';
	@override String hoursShort({required Object count}) => '${count} saat';
	@override String cinemaName({required Object name}) => 'Sinema: ${name}';
	@override String becauseTitle({required Object name}) => 'Çünkü ${name}\'i izledin';
	@override String addCollection({required Object name}) => '${name}\'e ekle';
	@override String removeCollection({required Object name}) => '${name}\'den kaldır';
	@override String travelTitle({required Object count}) => 'Seçilenleri indir (${count})';
	@override String travelQueue({required Object count}) => '${count} sıraya alındı';
	@override String travelMissing({required Object count}) => '${count} sıraya alınmadı. Bağlantıyı, depolamayı ve indirme ayarlarını kontrol edin.';
	@override String spaceFree({required Object size}) => '${size} mevcut';
	@override String spaceSelected({required Object size}) => '${size} seçildi';
	@override String checkingTitles({required Object total, required Object number}) => '${total}\'nin ${number}\'i kontrol ediliyor';
	@override String checkedTitles({required Object count}) => '${count} kontrol edildi';
	@override String failedTitles({required Object count}) => '${count} kullanılamıyor';
	@override String cannotOpen({required Object name}) => '${name} açılamadı.';
	@override String serverRating({required Object name}) => 'Sunucu: ${name}';
	@override String parentRating({required Object name}) => 'Ebeveyn: ${name}';
	@override String contentClues({required Object name}) => 'Sinema ipuçları: ${name}';
	@override String titlesLoaded({required Object count}) => '${count} başlık yüklendi';
	@override String continueShow({required Object season, required Object episode}) => 'Devam S${season} E${episode}';
	@override String episodeNumber({required Object episode}) => 'E${episode}';
	@override String seasonEpisode({required Object season, required Object episode}) => 'S${season} E${episode}';
	@override String get labelEmotionalDistress => 'Duygusal sıkıntı';
	@override String get labelRooftops => 'Çatılar';
	@override String get labelMoonrise => 'Ayın Doğuşu';
	@override String get labelSunlitCoast => 'Güneşli Sahil';
	@override String get labelAfterglow => 'Akşam kızıllığı';
}

// Path: appIcon.names
class _Translations$appIcon$names$tr extends Translations$appIcon$names$en {
	_Translations$appIcon$names$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get midnight => 'Gece yarısı';
	@override String get ember => 'Kor';
	@override String get paper => 'Kağıt';
	@override String get oled => 'OLED';
	@override String get line => 'Hat';
	@override String get ocean => 'Okyanus';
	@override String get ultraviolet => 'Ultraviyole';
	@override String get matcha => 'Matcha';
	@override String get sunset => 'Gün batımı';
	@override String get gold => 'Altın';
	@override String get titanium => 'Titanyum';
	@override String get glass => 'Cam';
	@override String get crt => 'CRT';
	@override String get vhs => 'VHS';
	@override String get synthwave => 'Sentetik dalga';
	@override String get pixel => 'Piksel';
	@override String get neon => 'neon';
	@override String get sticker => 'Etiket';
	@override String get ticket => 'Bilet';
	@override String get pop => 'Pop';
	@override String get strata => 'Tabakalar';
	@override String get facet => 'Faset';
	@override String get tilde => 'yaklaşık işareti';
}

// Path: common.ratingSource
class _Translations$common$ratingSource$tr extends Translations$common$ratingSource$en {
	_Translations$common$ratingSource$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get critic => 'Eleştirmenler';
	@override String get audience => 'İzleyiciler';
	@override String get imdb => 'IMDb';
	@override String get tmdb => 'TMDB';
	@override String get rottenTomatoes => 'Rotten Tomatoes';
	@override String get simkl => 'Simkl';
	@override String get mal => 'MyAnimeList';
	@override String get anilist => 'AniList';
	@override String get trakt => 'Trakt';
	@override String get rottenTomatoesCritic => 'Rotten Tomatoes eleştirmenleri';
	@override String get rottenTomatoesAudience => 'Rotten Tomatoes izleyicileri';
	@override String get metacritic => 'Metacritic';
	@override String get letterboxd => 'Letterboxd';
}

// Path: common.mediaKind
class _Translations$common$mediaKind$tr extends Translations$common$mediaKind$en {
	_Translations$common$mediaKind$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get movie => 'Film';
	@override String get show => 'Dizi';
	@override String get season => 'Sezon';
	@override String get episode => 'Bölüm';
	@override String get artist => 'Sanatçı';
	@override String get album => 'Albüm';
	@override String get track => 'Parça';
	@override String get collection => 'Koleksiyon';
	@override String get playlist => 'Oynatma listesi';
	@override String get clip => 'Klip';
	@override String get photo => 'Fotoğraf';
	@override String get folder => 'Klasör';
}

// Path: supporter.errors
class _Translations$supporter$errors$tr extends Translations$supporter$errors$en {
	_Translations$supporter$errors$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get storeUnavailable => 'Satın alma işlemleri kullanılamıyor. Mağazada oturum açtığınızdan ve bu cihazda satın alma işlemlerine izin verildiğinden emin olun.';
	@override String get productNotFound => 'Destekçi satın alma işlemi şu anda mağazanızda mevcut değil.';
	@override String get productQueryFailed => 'Fiyat yüklenemedi. Bağlantınızı kontrol edip tekrar deneyin.';
	@override String get purchaseFailed => 'Satın alma gerçekleşmedi. Tekrar deneyin.';
	@override String get restoreFailed => 'Satın alma işleminizi geri yüklemek için mağazaya ulaşılamadı. Tekrar deneyin.';
	@override String get nothingToRestore => 'Bu mağaza hesabı için Destekçi satın alımı bulunamadı.';
}

// Path: themeEditor.slots
class _Translations$themeEditor$slots$tr extends Translations$themeEditor$slots$en {
	_Translations$themeEditor$slots$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get bg => 'Arka plan';
	@override String get surface => 'Yüzey';
	@override String get outline => 'Taslak';
	@override String get text => 'Metin';
	@override String get textMuted => 'İkincil metin';
	@override String get accent => 'Aksan';
}

// Path: themeEditor.contrast
class _Translations$themeEditor$contrast$tr extends Translations$themeEditor$contrast$en {
	_Translations$themeEditor$contrast$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get textOnBg => 'Arka plandaki metin';
	@override String get textOnSurface => 'Yüzeydeki metin';
	@override String get textMutedOnBg => 'Arka planda ikincil metin';
	@override String get textMutedOnSurface => 'Yüzeydeki ikincil metin';
	@override String get accentOnBg => 'Arka planda vurgu';
	@override String get accentOnSurface => 'Yüzeydeki vurgu';
	@override String get labelOnAccent => 'Vurgulu düğme etiketi';
}

// Path: hotkeys.actions
class _Translations$hotkeys$actions$tr extends Translations$hotkeys$actions$en {
	_Translations$hotkeys$actions$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get playPause => 'Oynat/Duraklat';
	@override String get volumeUp => 'Sesi Yükselt';
	@override String get volumeDown => 'Sesi Kıs';
	@override String seekForward({required Object seconds}) => 'İleri Sar (${seconds}s)';
	@override String seekBackward({required Object seconds}) => 'Geri Sar (${seconds}s)';
	@override String get fullscreenToggle => 'Tam Ekranı Aç/Kapat';
	@override String get muteToggle => 'Sesi Aç/Kapat';
	@override String get subtitleToggle => 'Altyazıyı Aç/Kapat';
	@override String get audioTrackNext => 'Sonraki Ses Parçası';
	@override String get subtitleTrackNext => 'Sonraki Altyazı Parçası';
	@override String get chapterNext => 'Sonraki Kısım';
	@override String get chapterPrevious => 'Önceki Kısım';
	@override String get episodeNext => 'Sonraki Bölüm';
	@override String get episodePrevious => 'Önceki Bölüm';
	@override String get speedIncrease => 'Hızı Artır';
	@override String get speedDecrease => 'Hızı Azalt';
	@override String get speedReset => 'Hızı Sıfırla';
	@override String get zoomIn => 'Yakınlaştır';
	@override String get zoomOut => 'Uzaklaştır';
	@override String get zoomReset => 'Yakınlaştırmayı Sıfırla';
	@override String get subSeekNext => 'Sonraki Altyazıya Sar';
	@override String get subSeekPrev => 'Önceki Altyazıya Sar';
	@override String get shaderToggle => 'Gölgelendiricileri Aç/Kapat';
	@override String get skipMarker => 'Jenerik/Emeği Geçenleri Atla';
	@override String get screenshot => 'Ekran Görüntüsü Al';
}

// Path: videoControls.pipErrors
class _Translations$videoControls$pipErrors$tr extends Translations$videoControls$pipErrors$en {
	_Translations$videoControls$pipErrors$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get androidVersion => 'Android 8.0 veya daha yenisini gerektirir';
	@override String get iosVersion => 'iOS 15.0 veya daha yenisini gerektirir';
	@override String get permissionDisabled => 'Pencere içinde pencere devre dışı. Sistem ayarlarından etkinleştirin.';
	@override String get notSupported => 'Cihaz pencere içinde pencere modunu desteklemiyor';
	@override String get voSwitchFailed => 'Pencere içinde pencere için video çıkışı değiştirilemedi';
	@override String get failed => 'Pencere içinde pencere başlatılamadı';
	@override String get prepareFailed => 'Pencere içinde pencere hazırlanamadı';
	@override String unknown({required Object error}) => 'Bir hata oluştu: ${error}';
}

// Path: accountPreferences.groups
class _Translations$accountPreferences$groups$tr extends Translations$accountPreferences$groups$en {
	_Translations$accountPreferences$groups$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get audioAndSubtitles => 'Ses ve altyazılar';
	@override String get libraryDisplay => 'Kitaplık';
	@override String get personalMedia => 'Kişisel medya';
}

// Path: accountPreferences.subtitleModes
class _Translations$accountPreferences$subtitleModes$tr extends Translations$accountPreferences$subtitleModes$en {
	_Translations$accountPreferences$subtitleModes$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get none => 'Elle seçilir';
	@override String get noneDescription => 'Altyazıları kendiliğinden asla açma.';
	@override String get defaultMode => 'Parça bayraklarını izle';
	@override String get defaultModeDescription => 'Her altyazı parçasında saklanan varsayılan ve zorunlu bayrakları kullan.';
	@override String get always => 'Her zaman açık';
	@override String get alwaysDescription => 'Bir altyazı parçası varsa, tercih edilen dilde her zaman aç.';
	@override String get onlyForced => 'Yalnızca zorunlu altyazılar';
	@override String get onlyForcedDescription => 'Yalnızca zorunlu olarak işaretlenen parçaları yükle.';
	@override String get smart => 'Yabancı sesle gösterilen';
	@override String get smartDescription => 'Altyazıları yalnızca ses başka bir dildeyken aç.';
}

// Path: accountPreferences.subtitleAccessibilityOptions
class _Translations$accountPreferences$subtitleAccessibilityOptions$tr extends Translations$accountPreferences$subtitleAccessibilityOptions$en {
	_Translations$accountPreferences$subtitleAccessibilityOptions$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get preferNonSdh => 'SDH olmayan altyazıları tercih et';
	@override String get preferSdh => 'SDH altyazıları tercih et';
	@override String get onlySdh => 'Yalnızca SDH altyazılar';
	@override String get onlyNonSdh => 'Yalnızca SDH olmayan altyazılar';
}

// Path: accountPreferences.forcedSubtitleOptions
class _Translations$accountPreferences$forcedSubtitleOptions$tr extends Translations$accountPreferences$forcedSubtitleOptions$en {
	_Translations$accountPreferences$forcedSubtitleOptions$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get preferNonForced => 'Zorunlu olmayan altyazıları tercih et';
	@override String get preferForced => 'Zorunlu altyazıları tercih et';
	@override String get onlyForced => 'Yalnızca zorunlu altyazılar';
	@override String get onlyNonForced => 'Yalnızca zorunlu olmayan altyazılar';
}

// Path: accountPreferences.watchedIndicatorOptions
class _Translations$accountPreferences$watchedIndicatorOptions$tr extends Translations$accountPreferences$watchedIndicatorOptions$en {
	_Translations$accountPreferences$watchedIndicatorOptions$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get none => 'Asla';
	@override String get moviesAndShows => 'Filmler ve TV dizileri';
	@override String get movies => 'Yalnızca filmler';
	@override String get shows => 'Yalnızca TV dizileri';
}

// Path: accountPreferences.mediaReviewsOptions
class _Translations$accountPreferences$mediaReviewsOptions$tr extends Translations$accountPreferences$mediaReviewsOptions$en {
	_Translations$accountPreferences$mediaReviewsOptions$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get usersAndCritics => 'Kullanıcılar ve eleştirmenler';
	@override String get usersOnly => 'Yalnızca kullanıcılar';
	@override String get criticsOnly => 'Yalnızca eleştirmenler';
	@override String get nobody => 'Gizli';
}

// Path: discover.person
class _Translations$discover$person$tr extends Translations$discover$person$en {
	_Translations$discover$person$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get born => 'Doğmuş';
	@override String get died => 'Öldü';
	@override String get birthplace => 'Doğum yeri';
	@override String dateWithAge({required Object date, required Object age}) => '${date} (yaş ${age})';
	@override String dateWithAgeAtDeath({required Object date, required Object age}) => '${date} (eski ${age})';
}

// Path: libraries.tabs
class _Translations$libraries$tabs$tr extends Translations$libraries$tabs$en {
	_Translations$libraries$tabs$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get recommended => 'Önerilenler';
	@override String get browse => 'Göz At';
	@override String get collections => 'Koleksiyonlar';
	@override String get playlists => 'Oynatma Listeleri';
}

// Path: libraries.groupings
class _Translations$libraries$groupings$tr extends Translations$libraries$groupings$en {
	_Translations$libraries$groupings$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gruplama';
	@override String get all => 'Tümü';
	@override String get movies => 'Filmler';
	@override String get shows => 'TV Dizileri';
	@override String get seasons => 'Sezonlar';
	@override String get episodes => 'Bölümler';
	@override String get artists => 'Sanatçılar';
	@override String get albums => 'Albümler';
	@override String get tracks => 'Parçalar';
	@override String get folders => 'Klasörler';
}

// Path: libraries.filterCategories
class _Translations$libraries$filterCategories$tr extends Translations$libraries$filterCategories$en {
	_Translations$libraries$filterCategories$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get genre => 'Tür';
	@override String get year => 'Yıl';
	@override String get contentRating => 'İçerik Derecelendirmesi';
	@override String get tag => 'Etiket';
	@override String get unwatched => 'İzlenmemiş';
	@override String get unplayed => 'Oynatılmamış';
	@override String get favorites => 'Favoriler';
	@override String get filePath => 'Dosya Yolu';
}

// Path: libraries.sortLabels
class _Translations$libraries$sortLabels$tr extends Translations$libraries$sortLabels$en {
	_Translations$libraries$sortLabels$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Başlık';
	@override String get dateAdded => 'Ekleme Tarihi';
	@override String get releaseDate => 'Yayınlanma Tarihi';
	@override String get rating => 'Puan';
	@override String get communityRating => 'Topluluk Puanı';
	@override String get criticRating => 'Eleştirmen Puanı';
	@override String get userRating => 'Kullanıcı Puanı';
	@override String get datePlayed => 'Oynatılma Tarihi';
	@override String get playCount => 'Oynatma Sayısı';
	@override String get productionYear => 'Yapım Yılı';
	@override String get runtime => 'Çalışma Süresi';
	@override String get officialRating => 'Resmi Puan';
	@override String get premiereDate => 'Prömiyer Tarihi';
	@override String get startDate => 'Başlangıç Tarihi';
	@override String get airTime => 'Yayın Zamanı';
	@override String get studio => 'Stüdyo';
	@override String get random => 'Rastgele';
	@override String get dateShared => 'Paylaşılma Tarihi';
	@override String get latestEpisodeAirDate => 'Son Bölüm Yayın Tarihi';
	@override String get lastEpisodeDateAdded => 'Eklenen Son Bölüm Tarihi';
	@override String get dateDownloaded => 'İndirme Tarihi';
	@override String get size => 'Boyut';
	@override String get library => 'Kitaplık';
}

// Path: libraries.advancedFilters
class _Translations$libraries$advancedFilters$tr extends Translations$libraries$advancedFilters$en {
	_Translations$libraries$advancedFilters$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get include => 'Dahil et';
	@override String get exclude => 'Hariç tut';
	@override String get any => 'Herhangi biri';
	@override String get yes => 'Evet';
	@override String get no => 'Hayır';
	@override String not({required Object value}) => '${value} değil';
	@override String valueCount({required Object count}) => '${count} seçildi';
	@override String valueCountExcluded({required Object count}) => '${count} hariç tutuldu';
	@override String get searchValues => 'Değerleri ara';
	@override String get noValues => 'Değer yok';
	@override String get matchContains => 'İçerir';
	@override String get matchNotContains => 'içermez';
	@override String get matchIs => 'öyle mi';
	@override String get matchIsNot => 'değil mi';
	@override String get matchBeginsWith => 'Şununla başlar:';
	@override String get matchEndsWith => 'Şununla biter:';
	@override String get textHint => 'Eşleşecek şekilde yazın';
	@override String get from => 'Gönderen';
	@override String get to => 'Kime';
	@override String range({required Object from, required Object to}) => '${from} - ${to}';
	@override String atLeast({required Object value}) => '${value} ve üzeri';
	@override String atMost({required Object value}) => '${value}\'ya kadar';
	@override String dateLastDays({required Object count}) => 'Son ${count} gün';
	@override String get dateLastYear => 'Geçen yıl';
	@override String dateOlderThanDays({required Object count}) => '${count} günden daha eski';
	@override String get dateOlderThanYear => 'Bir yıldan eski';
}

// Path: explore.rows
class _Translations$explore$rows$tr extends Translations$explore$rows$en {
	_Translations$explore$rows$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get watchlist => 'İzleme Listesi';
	@override String get recommendedMovies => 'Önerilen Filmler';
	@override String get recommendedShows => 'Önerilen Diziler';
	@override String get trendingMovies => 'Trend Filmler';
	@override String get trendingShows => 'Trend Diziler';
	@override String get popularMovies => 'Popüler Filmler';
	@override String get popularShows => 'Popüler Diziler';
	@override String get trendingAnime => 'Trend Animeler';
	@override String get suggestedAnime => 'Önerilen Animeler';
	@override String get airingAnime => 'En İyi Yayınlanan Animeler';
	@override String get popularAnime => 'En Popüler Animeler';
	@override String get trending => 'Trendler';
	@override String get comingSoon => 'Yakında';
	@override String get upcomingMovies => 'Gelecek Filmler';
	@override String get upcomingShows => 'Gelecek Diziler';
}

// Path: explore.status
class _Translations$explore$status$tr extends Translations$explore$status$en {
	_Translations$explore$status$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get airing => 'Yayınlanıyor';
	@override String get ended => 'Bitti';
	@override String get canceled => 'İptal Edildi';
	@override String get upcoming => 'Gelecek';
}

// Path: explore.badge
class _Translations$explore$badge$tr extends Translations$explore$badge$en {
	_Translations$explore$badge$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String rankPopular({required Object n}) => 'Popülerde #${n}';
	@override String rankAiring({required Object n}) => 'Yayında #${n}';
	@override String rankRated({required Object n}) => 'Puanlarda #${n}';
	@override String rankTrending({required Object n}) => 'Trendde #${n}';
	@override String rankSeasonal({required Object n, required Object season}) => '#${n} ${season} sezonunda';
	@override String watchingNow({required Object n}) => '${n} izliyor';
	@override String get available => 'Mevcut';
	@override String get partiallyAvailable => 'Kısmen mevcut';
	@override String get availableIn4k => '4K mevcut';
	@override String get requested => 'İstendi';
	@override String get pendingApproval => 'Onay bekliyor';
	@override String get processing => 'İşleniyor';
	@override String get declined => 'Reddedildi';
	@override String get requestFailed => 'İstek başarısız oldu';
	@override String get requested4k => '4K istendi';
	@override String seasonsAvailable({required Object available, required Object total}) => '${available}/${total} sezon';
	@override String nextEpisodeIn({required Object episode, required Object duration}) => 'Bölüm ${episode}, ${duration} içinde';
	@override String nextAiringIn({required Object duration}) => 'Sıradaki ${duration} içinde';
	@override String episodesShort({required Object n}) => '${n} blm';
	@override String minutesPerEpisode({required Object n}) => '${n} dk/blm';
	@override String get adult => '18+';
}

// Path: explore.stats
class _Translations$explore$stats$tr extends Translations$explore$stats$en {
	_Translations$explore$stats$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String listed({required Object n}) => '${n} listede';
	@override String viewersDay({required Object n}) => '${n} bugün izledi';
	@override String viewersWeek({required Object n}) => '${n} bu hafta izledi';
	@override String viewersMonth({required Object n}) => '${n} bu ay izledi';
	@override String viewersYear({required Object n}) => '${n} bu yıl izledi';
	@override String viewersAllTime({required Object n}) => '${n} izleyici';
	@override String planning({required Object n}) => '${n} izlemeyi planlıyor';
	@override String favorited({required Object n}) => '${n} favori';
	@override String dropRate({required Object percent}) => '${percent} bıraktı';
	@override String comments({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n,
		one: '${n} yorum',
		other: '${n} yorum',
	);
	@override String votes({required Object n}) => '${n} oy';
	@override String watching({required Object n}) => '${n} izliyor';
	@override String completed({required Object n}) => '${n} tamamladı';
	@override String onHold({required Object n}) => '${n} bekletiyor';
	@override String dropped({required Object n}) => '${n} bıraktı';
}

// Path: explore.season
class _Translations$explore$season$tr extends Translations$explore$season$en {
	_Translations$explore$season$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get winter => 'Kış';
	@override String get spring => 'İlkbahar';
	@override String get summer => 'Yaz';
	@override String get fall => 'Sonbahar';
	@override String withYear({required Object season, required Object year}) => '${season} ${year}';
}

// Path: explore.format
class _Translations$explore$format$tr extends Translations$explore$format$en {
	_Translations$explore$format$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get tv => 'TV';
	@override String get tvShort => 'TV Kısa';
	@override String get movie => 'Film';
	@override String get special => 'Özel';
	@override String get ova => 'OVA';
	@override String get ona => 'ONA';
	@override String get music => 'Müzik';
	@override String get other => 'Diğer';
}

// Path: explore.sourceMaterial
class _Translations$explore$sourceMaterial$tr extends Translations$explore$sourceMaterial$en {
	_Translations$explore$sourceMaterial$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get original => 'Orijinal';
	@override String get manga => 'Manga';
	@override String get lightNovel => 'Light novel';
	@override String get novel => 'Roman';
	@override String get visualNovel => 'Görsel roman';
	@override String get game => 'Oyun';
	@override String get webComic => 'Web çizgi romanı';
	@override String get musicRelease => 'Müzik';
	@override String get otherMedia => 'Diğer';
}

// Path: explore.creditRole
class _Translations$explore$creditRole$tr extends Translations$explore$creditRole$en {
	_Translations$explore$creditRole$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get actor => 'Aktör';
	@override String get director => 'Yönetmen';
	@override String get writer => 'Senarist';
	@override String get producer => 'Yapımcı';
	@override String get creator => 'Yaratıcı';
	@override String get composer => 'Besteci';
}

// Path: explore.relation
class _Translations$explore$relation$tr extends Translations$explore$relation$en {
	_Translations$explore$relation$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get prequel => 'Prequel';
	@override String get sequel => 'Sequel';
	@override String get sideStory => 'Yan hikâye';
	@override String get spinOff => 'Spin-off';
	@override String get alternativeVersion => 'Alternatif versiyon';
	@override String get summary => 'Özet';
	@override String get parentStory => 'Ana hikâye';
	@override String get adaptation => 'Uyarlama';
	@override String get other => 'İlgili';
}

// Path: explore.detail
class _Translations$explore$detail$tr extends Translations$explore$detail$en {
	_Translations$explore$detail$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get originalTitle => 'Orijinal başlık';
	@override String get alsoKnownAs => 'Ayrıca bilinen adlar';
	@override String get studios => 'Stüdyolar';
	@override String get country => 'Ülke';
	@override String get language => 'Dil';
	@override String get released => 'Yayınlanma';
	@override String get physicalRelease => 'Diskte';
	@override String get ended => 'Sona erdi';
	@override String addedOn({required Object date}) => '${date} eklendi';
	@override String get yourRating => 'Puanınız';
	@override String get budget => 'Bütçe';
	@override String get revenue => 'Gişe';
	@override String get contentAdvisory => 'Yaş sınırı';
	@override String get tags => 'Etiketler';
	@override String get revealSpoilerTags => 'Spoiler etiketlerini göster';
	@override String get links => 'Bağlantılar';
	@override String get watchOn => 'İzle';
	@override String get watchTrailer => 'Fragmanı izle';
	@override String openOn({required Object site}) => '${site}\'de aç';
	@override String get crew => 'Ekip';
	@override String get ratings => 'Puanlar';
	@override String get schedule => 'Yayın takvimi';
	@override String recommendedByUsers({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n,
		one: '${n} kullanıcı önerdi',
		other: '${n} kullanıcı önerdi',
	);
	@override String recommendedBy({required Object who}) => '${who} tarafından önerildi';
	@override String favoritedBy({required Object who}) => '${who} tarafından favorilendi';
	@override String unairedEpisodes({required Object n}) => '${n} henüz yayınlanmadı';
	@override String recommendedByPercent({required Object percent}) => 'İzleyicilerin ${percent} tarafından önerildi';
	@override String get relatedTitles => 'İlgili yapımlar';
	@override String get background => 'Arka plan';
}

// Path: liveTv.recordSettings
class _Translations$liveTv$recordSettings$tr extends Translations$liveTv$recordSettings$en {
	_Translations$liveTv$recordSettings$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get startEarly => 'Erken başlat (saniye)';
	@override String get endLate => 'Geç bitir (saniye)';
	@override String get newOnly => 'Yalnızca yeni bölümler';
	@override String get anyChannel => 'Herhangi bir kanalda kaydet';
	@override String get anyTime => 'Herhangi bir saatte kaydet';
	@override String get skipInLibrary => 'Kitaplıkta zaten bulunan bölümleri atla';
	@override String get keepUpTo => 'Saklanacak bölüm sayısı';
	@override String get keepUpToHint => '0 tüm bölümleri saklar';
}

// Path: music.discography
class _Translations$music$discography$tr extends Translations$music$discography$en {
	_Translations$music$discography$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get singlesAndEps => 'Single ve EP\'ler';
	@override String get live => 'Canlı';
	@override String get compilations => 'Derlemeler';
}

// Path: watchTogether.notices
class _Translations$watchTogether$notices$tr extends Translations$watchTogether$notices$en {
	_Translations$watchTogether$notices$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String pressedPlay({required Object name}) => '${name} oynat tuşuna basıldı';
	@override String get playbackStarted => 'Oynatma başladı';
	@override String paused({required Object name}) => '${name} duraklattı';
	@override String get playbackPaused => 'Oynatma duraklatıldı';
	@override String jumpedTo({required Object name, required Object position}) => '${name}, ${position}\'ya atladı';
	@override String roomJumpedTo({required Object position}) => '${position}\'ya atlandı';
	@override String changedSpeed({required Object name, required Object speed}) => '${name} hızı ${speed} olarak ayarladı';
	@override String speedChanged({required Object speed}) => 'Hız ${speed} olarak ayarlandı';
	@override String startedMedia({required Object name, required Object title}) => '${name} ${title}\'yu başlattı';
	@override String mediaStarted({required Object title}) => 'Şu anda ${title} oynuyorum';
	@override String stoppedMedia({required Object name}) => '${name} videoyu durdurdu';
	@override String get mediaStopped => 'Video durduruldu';
	@override String waitingFor({required Object name}) => '${name} bekleniyor...';
	@override String get waitingForSomeone => 'Birinin yetişmesini bekliyorum...';
	@override String get finished => 'Bitmiş';
	@override String hostChangedTo({required Object name}) => '${name} artık kurucu';
	@override String get youAreNowHost => 'Artık kurucu sizsiniz';
	@override String joined({required Object name}) => '${name} katıldı';
	@override String left({required Object name}) => '${name} ayrıldı';
	@override String get controlRefused => 'Yalnızca toplantı sahibi oynatmayı kontrol edebilir';
	@override String get searchFailed => 'Odanın videosu için bazı sunucular aranamadı';
	@override String get playBlocked => 'Başlamak için oynat tuşuna basın';
	@override String get shareFailed => 'Bu video odayla paylaşılamadı';
	@override String get notShared => 'İndirilen videolar odayla paylaşılmaz';
	@override String get openFailed => 'Odanın videosu açılamadı';
}

// Path: watchTogether.ended
class _Translations$watchTogether$ended$tr extends Translations$watchTogether$ended$en {
	_Translations$watchTogether$ended$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get ended => 'Ev sahibi odayı kapattı';
	@override String get kicked => 'Odadan çıkarıldınız';
	@override String get expired => 'Odanın süresi doldu';
	@override String get replaced => 'Bu odaya başka bir cihazda katıldınız';
	@override String get lost => 'Odayla bağlantı kesildi';
}

// Path: watchTogether.errors
class _Translations$watchTogether$errors$tr extends Translations$watchTogether$errors$en {
	_Translations$watchTogether$errors$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get invalidCode => 'Bu bir oda kodu değil. Kodlar 0, 1, I, L veya O olmadan 6 harf ve rakamdan oluşur.';
	@override String get roomNotFound => 'Hiçbir odada bu kod yok. Bitmiş olabilir.';
	@override String get roomFull => 'O oda dolu.';
	@override String get roomLocked => 'Ev sahibi o odayı kilitledi.';
	@override String get relayFull => 'Watch Together şu anda meşgul. Daha sonra tekrar deneyin.';
	@override String get unreachable => 'Birlikte İzle yayınına ulaşılamadı. Bağlantınızı kontrol edin.';
	@override String get rateLimited => 'Çok fazla deneme. Bir süre bekleyip tekrar deneyin.';
	@override String get clientBlocked => 'Luroka\'nun bu sürümü röleyi kullanamaz. Uygulamayı güncelleyin.';
	@override String get forbidden => 'Bunu yalnızca ev sahibi yapabilir.';
	@override String get notInRoom => 'Bir odada değilsin.';
	@override String get alreadyInRoom => 'Zaten bir odadasın.';
	@override String get resumeFailed => 'Odaya yeniden katılamadım.';
	@override String get unsupported => 'Röle bunu desteklemiyor.';
	@override String get generic => 'Bir şeyler ters gitti. Tekrar deneyin.';
}

// Path: downloads.backgroundWarning
class _Translations$downloads$backgroundWarning$tr extends Translations$downloads$backgroundWarning$en {
	_Translations$downloads$backgroundWarning$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get bannerBlocked => 'Uygulamadan çıktığınızda indirmeler duracak';
	@override String get bannerDegraded => 'Arka plan indirmeleri sınırlı olabilir';
	@override String get bannerAction => 'Detaylar';
	@override String get sheetTitle => 'Arka plan indirmeleri engellendi';
	@override String get sheetTitleDegraded => 'Arka plan indirmeleri sınırlı olabilir';
	@override String get sheetIntro => 'Android, Luroka\'nin arka planda güvenilir şekilde indirme yapmasını engelliyor.';
	@override String get sheetIntroDegraded => 'Cihazınız, Luroka\'nin arka planda ne zaman indirme yapabileceğini sınırlıyor.';
	@override String get reasonBackgroundRestricted => 'Luroka\'nin arka plan kullanımı kısıtlanmış. Pil veya arka plan kullanımını "Kısıtlanmamış" olarak ayarlayın.';
	@override String get reasonStandbyRestricted => 'Android, Luroka\'yi kısıtlı bekleme durumuna aldı. Pil kullanımını "Kısıtlanmamış" olarak ayarlayın.';
	@override String get reasonDownloadChannelBlocked => 'İndirme bildirimleri kapalı; bu nedenle ilerleme ve kontroller kullanılamayabilir.';
	@override String get reasonNotificationsDisabled => 'Bildirimler kapalı. Android 13 ve sonraki sürümlerde uzun arka plan indirmeleri için gereklidir.';
	@override String get reasonDataSaver => 'Veri Tasarrufu açık; bu, mobil veride arka plan indirmelerini engeller. Wi-Fi üzerinde indirmeler yine de çalışır.';
	@override String get reasonOemUnknown => 'Luroka arka plandayken indirmeler tekrar tekrar durdu. Luroka\'nin pil veya arka plan kullanım ayarlarını kontrol edin.';
	@override String get openSettings => 'Ayarları aç';
	@override String get stillNotWorking => 'Cihaza özel yardım';
	@override String get stillNotWorkingDescription => 'Cihazınıza yönelik adımlara bakın veya sorun sürerse Ayarlar › Günlükleri Görüntüle bölümünden bir günlük gönderin.';
	@override String get dialogTitle => 'İndirmeler tamamlanmayabilir';
	@override String get dialogDownloadAnyway => 'Yine de indir';
	@override String get dialogFixFirst => 'Önce bunu düzelt';
	@override String get statusTile => 'Arka plan indirmeleri';
	@override String get statusOk => 'Arka planda çalışmasına izin veriliyor';
	@override String get statusBlocked => 'Sistem ayarları tarafından engellendi';
	@override String get statusDegraded => 'Sistem ayarları tarafından sınırlandırıldı';
	@override String get statusUnknown => 'Henüz kontrol edilmedi';
	@override String get settingsUnavailable => 'Bu cihazda sistem ayarları açılamadı';
	@override String get linkUnavailable => 'Bu cihazda dontkillmyapp.com açılamadı';
}

// Path: downloads.groupings
class _Translations$downloads$groupings$tr extends Translations$downloads$groupings$en {
	_Translations$downloads$groupings$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get library => 'Kitaplık';
	@override String get collections => 'Koleksiyonlar';
}

// Path: companionRemote.session
class _Translations$companionRemote$session$tr extends Translations$companionRemote$session$en {
	_Translations$companionRemote$session$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get startingServer => 'Uzaktan kumanda sunucusu başlatılıyor...';
	@override String get hostAddress => 'Ana Bilgisayar Adresi';
	@override String get connected => 'Bağlandı';
	@override String get serverRunning => 'Uzaktan kumanda sunucusu aktif';
	@override String get serverStopped => 'Uzaktan kumanda sunucusu durduruldu';
	@override String get serverRunningDescription => 'Ağınızdaki mobil cihazlar bu uygulamaya bağlanabilir';
	@override String get serverStoppedDescription => 'Mobil cihazların bağlanmasına izin vermek için sunucuyu başlatın';
	@override String get usePhoneToControl => 'Bu uygulamayı kontrol etmek için mobil cihazınızı kullanın';
	@override String get startServer => 'Sunucuyu Başlat';
	@override String get stopServer => 'Sunucuyu Durdur';
	@override String get minimize => 'Küçült';
	@override String get manualAddressHint => 'Manuel bağlantı adresi:';
}

// Path: companionRemote.pairing
class _Translations$companionRemote$pairing$tr extends Translations$companionRemote$pairing$en {
	_Translations$companionRemote$pairing$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get discoveryDescription => 'Aynı Plex hesabına sahip Luroka cihazları burada görünür';
	@override String get hostAddressHint => '192.168.1.100:48632';
	@override String get connecting => 'Bağlanılıyor...';
	@override String get searchingForDevices => 'Cihazlar aranıyor...';
	@override String get noDevicesFound => 'Ağınızda cihaz bulunamadı';
	@override String get noDevicesHint => 'Masaüstünde Luroka\'yi açın ve aynı Wi-Fi ağını kullanın';
	@override String get availableDevices => 'Kullanılabilir Cihazlar';
	@override String get manualConnection => 'Manuel Bağlantı';
	@override String get cryptoInitFailed => 'Güvenli bağlantı başlatılamadı. Önce Plex\'e giriş yapın.';
	@override String get validationHostRequired => 'Lütfen ana bilgisayar adresini girin';
	@override String get validationHostFormat => 'Biçim IP:port şeklinde olmalıdır (ör. 192.168.1.100:48632)';
	@override String get connectionTimedOut => 'Bağlantı zaman aşımına uğradı. Her iki cihazda da aynı ağı kullanın.';
	@override String get sessionNotFound => 'Cihaz bulunamadı. Luroka\'nin ana bilgisayarda çalıştığından emin olun.';
	@override String get authFailed => 'Kimlik doğrulama başarısız oldu. Her iki cihazın da aynı Plex hesabına ihtiyacı var.';
	@override String failedToConnect({required Object error}) => 'Bağlantı başarısız: ${error}';
}

// Path: companionRemote.remote
class _Translations$companionRemote$remote$tr extends Translations$companionRemote$remote$en {
	_Translations$companionRemote$remote$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get disconnectConfirm => 'Uzaktan kumanda oturumundan ayrılmak istiyor musunuz?';
	@override String get reconnecting => 'Yeniden bağlanılıyor...';
	@override String attemptOf({required Object current}) => 'Deneme ${current} / 5';
	@override String get retryNow => 'Şimdi Tekrar Dene';
	@override String get tabRemote => 'Kumanda';
	@override String get tabPlay => 'Oynat';
	@override String get tabMore => 'Daha Fazla';
	@override String get menu => 'Menü';
	@override String get tabNavigation => 'Sekme Gezinmesi';
	@override String get tabDiscover => 'Keşfet';
	@override String get tabLibraries => 'Kitaplıklar';
	@override String get tabSearch => 'Ara';
	@override String get tabDownloads => 'İndirmeler';
	@override String get tabSettings => 'Ayarlar';
	@override String get previous => 'Önceki';
	@override String get playPause => 'Oynat/Duraklat';
	@override String get next => 'Sonraki';
	@override String get seekBack => 'Geri Sar';
	@override String get stop => 'Durdur';
	@override String get seekForward => 'İleri Sar';
	@override String get volume => 'Ses';
	@override String get volumeDown => 'Kıs';
	@override String get volumeUp => 'Aç';
	@override String get fullscreen => 'Tam Ekran';
	@override String get subtitles => 'Altyazılar';
	@override String get audio => 'Ses';
	@override String get searchHint => 'Masaüstünde ara...';
}

// Path: companionRemote.errors
class _Translations$companionRemote$errors$tr extends Translations$companionRemote$errors$en {
	_Translations$companionRemote$errors$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get noNetworkInterface => 'Ağ arabirimi bulunamadı';
	@override String get authenticationFailed => 'Kimlik doğrulama başarısız oldu';
	@override String serverStartFailed({required Object error}) => 'Uzaktan kumanda sunucusu başlatılamadı: ${error}';
	@override String commandFailed({required Object error}) => 'Uzaktan komut gönderilemedi: ${error}';
	@override String get joinTimedOut => 'Oturuma katılma zaman aşımına uğradı';
	@override String get failedToConnectAnyAddress => 'Hiçbir adrese bağlanılamadı';
	@override String connectionLostAfterAttempts({required Object attempts}) => '${attempts} denemeden sonra bağlantı kesildi';
	@override String get connectionLost => 'Bağlantı kesildi';
}

// Path: services.names
class _Translations$services$names$tr extends Translations$services$names$en {
	_Translations$services$names$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get mal => 'MyAnimeList';
	@override String get anilist => 'AniList';
	@override String get simkl => 'Simkl';
	@override String get seerr => 'Seerr';
	@override String get mdblist => 'MDBList';
}

// Path: services.simklReconnect
class _Translations$services$simklReconnect$tr extends Translations$services$simklReconnect$en {
	_Translations$services$simklReconnect$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Simkl\'yu yeniden bağlayın';
	@override String get subtitle => 'Simkl, bu bağlantının kullandığı oturum açma yöntemini kullanımdan kaldırıyor. Yeniden bağlanma, Luroka\'yu onaylamak için simkl.com\'u açar — Luroka şifrenizi asla görmez. İzleme geçmişiniz Simkl\'da kalır.';
}

// Path: services.deviceCode
class _Translations$services$deviceCode$tr extends Translations$services$deviceCode$en {
	_Translations$services$deviceCode$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String title({required Object service}) => 'Luroka\'yi ${service} üzerinde etkinleştirin';
	@override String get instructions => 'QR kodunu tarayın veya aşağıdaki adresi ziyaret edip bu kodu girin:';
	@override String openToActivate({required Object service}) => 'Etkinleştirmek için ${service} servisini açın';
	@override String get copyCode => 'Etkinleştirme kodunu kopyala';
	@override String get waitingForAuthorization => 'Yetkilendirme bekleniyor…';
	@override String get codeCopied => 'Kod kopyalandı';
}

// Path: services.oauthProxy
class _Translations$services$oauthProxy$tr extends Translations$services$oauthProxy$en {
	_Translations$services$oauthProxy$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String title({required Object service}) => '${service} servisine giriş yapın';
	@override String get body => 'Bu QR kodunu tarayın veya URL\'yi herhangi bir cihazda açın.';
	@override String openToSignIn({required Object service}) => 'Giriş yapmak için ${service} servisini açın';
}

// Path: services.pendingAuth
class _Translations$services$pendingAuth$tr extends Translations$services$pendingAuth$en {
	_Translations$services$pendingAuth$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get copyUrl => 'Giriş URL\'sini kopyala';
	@override String get urlCopied => 'URL kopyalandı';
}

// Path: services.libraryFilter
class _Translations$services$libraryFilter$tr extends Translations$services$libraryFilter$en {
	_Translations$services$libraryFilter$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kitaplık filtresi';
	@override String get subtitleAllSyncing => 'Tüm kitaplıklar eşitleniyor';
	@override String get subtitleNoneSyncing => 'Hiçbir şey eşitlenmiyor';
	@override String subtitleBlocked({required Object count}) => '${count} engellendi';
	@override String subtitleAllowed({required Object count}) => '${count} izin verildi';
	@override String get mode => 'Filtre modu';
	@override String get modeBlacklist => 'Kara Liste';
	@override String get modeWhitelist => 'Beyaz Liste';
	@override String get modeHintBlacklist => 'Aşağıda işaretlenenler dışındaki tüm kitaplıkları eşitle.';
	@override String get modeHintWhitelist => 'Yalnızca aşağıda işaretlenen kitaplıkları eşitle.';
	@override String get libraries => 'Kitaplıklar';
	@override String get noLibraries => 'Kitaplık bulunmuyor';
}

/// The flat map containing all translations for locale <tr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsTr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'tonight.title' => 'Bu akşam ne izleyelim?',
			'tonight.shortcut' => 'Kitaplıklarından henüz izlemediğin en fazla üç film.',
			'tonight.length' => 'Ayırabileceğin süre',
			'tonight.anyLength' => 'Süre fark etmez',
			'tonight.minutes' => ({required Object value}) => '${value} dk.',
			'tonight.upTo' => ({required Object value}) => 'En fazla ${value}',
			'tonight.genres' => 'Türler',
			'tonight.anyGenre' => 'Her tür',
			'tonight.matchAnyGenre' => 'Filmin seçilen türlerden birine uyması yeterli.',
			'tonight.noGenres' => 'Seçili kitaplıklarda tür listelenmiyor.',
			'tonight.genreFailed' => 'Türler yüklenemedi. Menüyü kapatıp tekrar dene.',
			'tonight.animation' => 'Animasyon',
			'tonight.includeAnimation' => 'Animasyon dahil',
			'tonight.noAnimation' => 'Animasyon hariç',
			'tonight.animationOnly' => 'Yalnızca animasyon',
			'tonight.shortlist' => 'Bu akşamın seçkisi',
			'tonight.more' => 'Üç tane daha göster',
			'tonight.newSample' => 'Daha fazla ara',
			'tonight.noMore' => 'Başka sonuç yok',
			'tonight.noMatches' => 'Uyan, izlenmemiş film yok. Türleri değiştir veya daha uzun süre seç.',
			'tonight.noSampleMatches' => 'Bu seçkide eşleşme yok. Filtreleri değiştir veya yeniden ara.',
			'tonight.unavailable' => 'Bu öneriler artık bu profil için kullanılamıyor.',
			'tonight.timeToSpare' => ({required Object duration}) => '${duration} boş kalır',
			'tonight.details' => 'Ayrıntılar',
			'tonight.swap' => 'Bu filmi değiştir',
			'mobileLibrary.pickerSubtitle' => 'Keşfedilecek bir koleksiyon seçin',
			'mobileLibrary.searchLibraries' => 'Kütüphanelerde ara',
			'mobileLibrary.noLibraries' => 'Eşleşen kitaplık yok',
			'mobileLibrary.ascending' => 'Artan',
			'mobileLibrary.descending' => 'Azalan',
			'mobileLibrary.sort' => 'Sırala',
			'mobileLibrary.unwatchedCount' => ({required Object count}) => '${count} izlenmeyen bölümler',
			'mobileLibrary.latestEpisode' => 'Son bölüm',
			'profileStartup.autoLogin' => 'Son kullanılan profili aç',
			'profileStartup.autoLoginHint' => 'PIN gerektirmediğinde son profili otomatik olarak aç.',
			'profileStartup.allowKidsExit' => 'Ebeveyn PIN\'i olmadan Çocuk profilinden çıkmaya izin ver',
			'profileStartup.allowKidsExitHint' => 'Çocuğun ebeveyn PIN\'i olmadan başka bir profile geçmesini sağlar. Profil PIN\'leri geçerliliğini korur.',
			'profileStartup.chooseKidsConnection' => 'Farklı bir hesap veya sunucu seçin',
			'profileStartup.chooseKidsConnectionHint' => 'Kaydettikten sonra ayrı bir hesap bağlayın veya başka bir profilden bir bağlantı seçin.',
			'subtitleUpload.fromPhone' => 'Telefondan SRT gönder (QR)',
			'subtitleUpload.deviceHint' => 'Emby için altyazılar yalnızca bu cihaza kaydedilir.',
			'subtitleUpload.deviceSaved' => 'Altyazı bu cihaza kaydedildi. Videoyu yeniden açın ve Altyazılar menüsünden seçin.',
			'subtitleUpload.phoneFile' => 'Bir SRT dosyası seçin (en fazla 5 MB).',
			'subtitleUpload.phoneReceived' => 'TV dosyayı aldı. Sonucu TV ekranından kontrol edin.',
			'subtitleUpload.phoneFailed' => 'Gönderilemedi. Dosyayı, Wi-Fi bağlantısını ve TV\'deki QR kodunu kontrol edin.',
			'subtitleUpload.chooseFile' => 'Altyazı dosyasını yükle',
			'subtitleUpload.language' => ({required Object name}) => 'Language: ${name}',
			'subtitleUpload.localFile' => 'Choose file',
			'subtitleUpload.qrInstructions' => 'Scan with your phone’s camera. Keep both devices on the same local network and choose an .srt file up to 5 MB.',
			'subtitleUpload.qrExpired' => 'This QR code has expired. Get a new code to try again.',
			'subtitleUpload.qrNetworkError' => 'Couldn’t open a transfer on this network. Check your TV’s connection and try again.',
			'subtitleUpload.newQrCode' => 'Get a new code',
			'subtitleUpload.applied' => 'Subtitle uploaded and selected.',
			'subtitleUpload.notApplied' => 'Subtitle uploaded, but couldn’t activate it yet. Check Subtitles after the server refreshes.',
			'subtitleUpload.hint' => 'Bu cihazdan: SRT, ASS, SSA veya VTT, en fazla 5 MB.',
			'subtitleUpload.success' => 'Altyazı sunucuya yüklendi. Sunucu öğeyi yenilediğinde görünecektir.',
			'subtitleUpload.failed' => 'Altyazı yüklenemedi. Dosya ve sunucu izinlerini kontrol edin.',
			'personSpotlight.inYourLibraries' => 'kütüphanelerinizde',
			'personSpotlight.libraryTitles' => ({required Object n}) => 'Kütüphanelerinizde · ${n} başlıkları',
			'personSpotlight.readBiography' => 'Biyografiyi okuyun',
			'personSpotlight.newestFirst' => 'Önce en yeni',
			'personSpotlight.oldestFirst' => 'Önce en eski',
			'personSpotlight.titleAscending' => 'Başlık A’dan Z’ye',
			'personSpotlight.sortTitles' => 'Filmografiyi sırala',
			'personSpotlight.unwatchedEpisodes' => ({required Object n}) => '${n} izlenmeyen bölümler',
			'personSpotlight.copies' => ({required Object n}) => '${n} kitaplık kopyaları',
			'personSpotlight.versions' => ({required Object n}) => '${n} dosya sürümleri',
			'personSpotlight.retryTitles' => 'Tüm başlıklar yüklenemedi. Yeniden dene',
			'detailExtras.onlineVideos' => 'Fragmanlar ve ekstralar',
			'detailExtras.reviews' => 'Yorumlar',
			'detailExtras.readReview' => 'İncelemenin tamamını okuyun',
			'detailExtras.directedBy' => ({required Object name}) => 'Daha fazlası ${name} tarafından yönetildi',
			'detailExtras.startingPlayback' => 'Oynatma başlatılıyor…',
			'detailExtras.switchingPlayer' => 'Oynatıcı değiştiriliyor…',
			'detailExtras.exitTrailer' => 'Fragmandan çıkmak istediğinizden emin misiniz?',
			'detailExtras.tryingAlternate' => 'Başka bir video deneniyor…',
			'detailExtras.previewUnavailable' => 'Bu önizleme oynatılamadı. Bunun yerine orijinal uygulamasında açabilirsiniz.',
			'detailExtras.openExternally' => 'Orijinal videoyu aç',
			'favoriteAvailability.availableCount' => ({required Object count}) => '${count} favori artık kullanılabilir',
			'favoriteAvailability.viewFavorites' => 'Favorileri görüntüle',
			'favoriteAvailability.available' => 'Bu favori artık seçili kütüphanelerinizde mevcut.',
			'favoriteAvailability.newEpisodes' => ({required Object count}) => 'Yeni kullanılabilir bölümler: ${count}',
			'mobileUi.readMore' => 'Devamını oku',
			'mobileUi.readLess' => 'Daha az göster',
			'mobileUi.playbackTools' => 'Oynatma seçenekleri',
			'mobileUi.streamingQuality' => 'Akış kalitesi',
			'mobileUi.fileVersions' => 'Dosya sürümleri',
			'mobileUi.qualityAndVersions' => 'Akış kalitesi ve dosya sürümleri',
			'mobileUi.hidePlaybackTools' => 'Oynatma araçlarını gizle',
			'mobileUi.remaining' => ({required Object time}) => '${time} sol',
			'mobileUi.endsAt' => ({required Object time}) => '${time}\'da biter',
			'mobileUi.collection' => 'Koleksiyonunuz',
			'mobileUi.nowPlaying' => 'ŞİMDİ OYNANIYOR',
			'mobileUi.popularLibrary' => 'Kitaplığınızda popüler',
			'mobileUi.weeklyLibrary' => 'Bu hafta kitaplığınızda trend olan',
			'family.title' => 'Profiller ve Aile',
			'family.yourPeople' => 'İnsanlarınız',
			'family.manageHint' => 'Bu cihazdaki kişileri, çocukların güvenliğini ve izleme etkinliğini yönetin.',
			'family.people' => 'İnsanlar',
			'family.peopleCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n, one: '${n} kişi', other: '${n} kişi', ), 
			'family.kidsCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n, one: '${n} alt çocuğu', other: '${n} çocuklar', ), 
			'family.you' => 'sen',
			'family.adult' => 'Yetişkin',
			'family.child' => 'Çocuk',
			'family.adultTeen' => 'Yetişkin veya genç',
			'family.adultHint' => 'Kendi profilleri, isteğe bağlı Profil PIN ve kendi sunucu bağlantıları.',
			'family.childHint' => 'Yaş sınırları, güvenli kütüphaneler ve çocuklara uygun bir görünüm. Ebeveyn PIN\'i bu ayarları korur.',
			'family.upToAge' => ({required Object age}) => 'Yaşa kadar ${age}',
			'family.allAges' => 'Her yaştan',
			'family.switchProfile' => 'Profili değiştir',
			'family.switchHint' => 'Kimin izlediğini seçin. Bir kişiyi yönetmek profilleri değiştirmez.',
			'family.addPerson' => 'Kişi ekle',
			'family.addChild' => 'Çocuk ekle',
			'family.addHint' => 'Bu cihazda bir yetişkin, genç veya çocuk profili oluşturun.',
			'family.emptyPeople' => 'Sizinle birlikte izleyen herkese yer açın.',
			'family.emptyKids' => 'Henüz çocuk profili yok. Yaş sınırlarını ve güvenli kütüphaneleri seçmek için bir çocuk ekleyin.',
			'family.safety' => 'Çocuklar ve güvenlik',
			'family.safetyHint' => 'Ebeveyn PIN\'i, çocuk profilleri ve yaş sınırları.',
			'family.protection' => 'Koruma',
			'family.kidsProfiles' => 'Çocuk profilleri',
			'family.backupHistory' => 'Yedekleme ve geçmiş',
			'family.parentPinOn' => 'Ebeveyn PIN\'i açık',
			'family.profilePin' => 'Profil PIN\'i',
			'family.confirmParentPin' => 'Ebeveyn PIN\'ini onayla',
			'family.parentPinOff' => 'Ebeveyn PIN\'i ayarlanmamış',
			'family.missingPin' => 'Bu ayarları korumak için ebeveyn PIN\'i ekleyin.',
			'family.hideScope' => 'Bu Luroka profilinde Çocukların İzlemeye Devam Et bölümündeki etkinliklerini gizleyin. Bu, paylaşılan sunucu izleme geçmişini değiştirmez.',
			'family.localScope' => 'Çocuk profilleri ve kısıtlamalar bu cihazda saklanır. Aynı sunucu hesabını kullanan profiller, o hesabın izleme ilerlemesini paylaşmaya devam eder.',
			'family.clearHistoryConfirm' => 'Çocukların izlediği içeriklerin İzlemeye Devam Et bölümünde tekrar görünmesine izin verilsin mi? Çocuk profilleri, kısıtlamalar, izleme süresi istatistikleri ve sunucu izleme geçmişi tutulacaktır.',
			'family.editRestrictions' => 'Çocuk kısıtlamalarını düzenleyin',
			'family.activity' => 'Etkinlik görüntüleniyor',
			'family.namedActivity' => ({required Object name}) => '${name}\'nun görüntüleme etkinliği',
			'family.thisProfile' => 'Bu profil',
			'family.activityScope' => 'Etkin profil için bu cihazda Luroka tarafından kaydedilen oynatma süresi. Bunlar istatistiktir, görüntüleme sınırları veya sunucu geçmişinin tamamı değil.',
			'family.activityUnavailable' => 'Bu profil için görüntüleme etkinliği henüz kullanılamıyor.',
			'family.finished' => 'Bitti',
			'posterDetails.showThemeMusic' => 'Tema müziği çal',
			'posterDetails.showThemeMusicDescription' => 'Sunucuda mevcut olduğunda, bir filmin veya dizinin temasını ayrıntılar sayfası açıkken oynatın.',
			'posterDetails.catalogEpisodeInfo' => 'Katalog kartlarında bölüm sayısını ve çalışma süresini göster',
			'posterDetails.catalogEpisodeInfoDescription' => 'Keşfet posterlerinde bölüm sayılarını ve ortalama süreyi gösterin.',
			'posterDetails.title' => 'Poster ayrıntıları',
			'posterDetails.description' => 'Studio, Search, Keşfet ve Libraries\'deki posterlerin altında başlığı, yılı ve IMDb derecelendirmesini gösterin. Eksik IMDb derecelendirmeleri gizli kalır. Yalnızca sanat eseri içeren posterler için kapatın.',
			'libraryPolish.compactTvNavigation' => 'Kompakt kütüphane navigasyonu',
			'libraryPolish.compactTvNavigationDescription' => 'Kitaplık bölümlerini gösterin ve kayar menüde seçeneklere göz atın, posterler için daha fazla yer bırakın.',
			'libraryPolish.openLibraryMenu' => 'Kütüphane menüsünü aç',
			'libraryPolish.posterDetails' => 'Poster ayrıntıları',
			'libraryPolish.showPosterDetails' => 'Poster ayrıntılarını göster · ad, yıl ve IMDb',
			'libraryPolish.hidePosterDetails' => 'Poster ayrıntılarını gizle',
			'libraryPolish.overview' => 'Genel Bakış',
			'libraryPolish.refreshing' => 'Kitaplık yenileniyor…',
			'libraryPolish.serverCollections' => 'Bu sunucudaki tüm koleksiyonlar',
			'libraryPolish.serverPlaylists' => 'Bu sunucudaki tüm video oynatma listeleri',
			'libraryPolish.libraryCollections' => 'Bu kütüphanedeki koleksiyonlar',
			'libraryPolish.searchCollections' => 'Koleksiyonlarda ara',
			'libraryPolish.searchPlaylists' => 'Çalma listelerinde ara',
			'libraryPolish.searchHint' => 'İsme göre ara',
			'libraryPolish.titleAscending' => 'Başlık A’dan Z’ye',
			'libraryPolish.titleDescending' => 'Başlık Z-A',
			'libraryPolish.clearFilters' => 'Filtreleri temizle',
			'libraryPolish.playlistEmptyTitle' => 'Film geceleriniz, sıranıza göre',
			'libraryPolish.playlistEmptyHint' => 'Bir başlığın Diğer menüsünü açın ve ilk çalma listenizi oluşturmak için Çalma listesine ekle\'yi seçin.',
			'libraryPolish.noMatches' => 'Eşleşen ad yok',
			'libraryPolish.indexing' => 'Kataloğun tamamı aranıyor…',
			'showSchedule.today' => 'Bugün',
			'showSchedule.tomorrow' => 'Yarın',
			'showSchedule.latestUpcoming' => 'En Yeni ve Gelecek',
			'showSchedule.latestEpisode' => 'Son bölüm',
			'showSchedule.upcoming' => 'Yaklaşan',
			'showSchedule.inLibrary' => 'Kitaplığınızda',
			'showSchedule.notInLibrary' => 'Kütüphanenizde yok',
			'showSchedule.notYetAired' => 'Henüz yayınlanmadı',
			'showSchedule.episode' => ({required Object number}) => 'Bölüm ${number}',
			'showSchedule.caughtUp' => 'Hepiniz yakalandınız',
			'showSchedule.finished' => 'Bu seriyi bitirdiniz',
			'showSchedule.nextAirs' => ({required Object date}) => 'Sonraki bölüm ${date} yayınlanıyor',
			'showSchedule.watchBeginning' => 'Baştan itibaren izle',
			'showSchedule.replay' => 'Tekrar oynat',
			'showSchedule.playNext' => 'Sıradakini oyna',
			'awardsCatalog.awards' => 'Ödüller',
			'awardsCatalog.customize' => 'Özelleştir',
			'awardsCatalog.chooseShelves' => 'Keşfet\'i özelleştirin',
			'awardsCatalog.shelvesDescription' => 'Keşfet\'te istediğiniz satırları seçin. Ödül satırları, kütüphanelerinizden kazananları gösterir. Bu profil için seçimleriniz kaydedildi.',
			'awardsCatalog.restoreShelves' => 'Varsayılanları geri yükle',
			'awardsCatalog.charts' => 'IMDb çizelgeleri',
			'awardsCatalog.generalShelves' => 'Popüler ve trend',
			'awardsCatalog.saveShelvesFailed' => 'Keşfet seçimleriniz kaydedilemedi. Lütfen tekrar deneyin.',
			'awardsCatalog.comedyActress' => 'Başrol Oyuncusu · Komedi',
			'awardsCatalog.leadDramaActor' => 'Başrol Oyuncusu · Dram',
			'awardsCatalog.leadDramaActress' => 'Başrol Oyuncu · Dram',
			'awardsCatalog.comedySupportingActor' => 'Yardımcı Erkek Oyuncu · Komedi',
			'awardsCatalog.comedySupportingActress' => 'Yardımcı Kadın Oyuncu · Komedi',
			'awardsCatalog.leadingPerformance' => 'Gümüş Ayı · En İyi Lider Performans',
			'awardsCatalog.globesComedySeries' => 'En İyi Televizyon Dizisi · Müzikal veya Komedi',
			'awardsCatalog.limitedSupportingActor' => 'Yardımcı Erkek Oyuncu · Mini Dizi veya Film',
			'awardsCatalog.limitedSupportingActress' => 'Yardımcı Kadın Oyuncu · Mini Dizi veya Film',
			'awardsCatalog.berlinDocumentary' => 'Berlinale Belgesel Ödülü',
			'awardsCatalog.title' => 'Ödüller ve festivaller',
			'awardsCatalog.chooseCategory' => 'Bir ödül kategorisi seçin',
			'awardsCatalog.winners' => 'Kazananlar',
			'awardsCatalog.nominees' => 'Adaylar',
			'awardsCatalog.releaseDecade' => 'On yıl yayın',
			'awardsCatalog.allYears' => 'Tüm yıllar',
			'awardsCatalog.loading' => 'Ödül başlıkları yükleniyor…',
			'awardsCatalog.matching' => 'Bu başlıkları kütüphanelerinizde bulmak…',
			'awardsCatalog.unavailable' => 'Ödül verileri şu anda kullanılamıyor. Tekrar deneyin.',
			'awardsCatalog.empty' => 'Görünür kütüphanelerinizde bu kategori için eşleşen başlık yok.',
			'awardsCatalog.coverage' => 'Üyelik Vikiveri\'den gelir ve eksik olabilir. Oyuncu ve yönetmen kategorileri ödül aldıkları filmleri veya dizileri gösterir. Yıllar törene değil, unvanın yayınlanmasına atıfta bulunur.',
			'awardsCatalog.picture' => 'En İyi Film',
			'awardsCatalog.film' => 'En İyi Film',
			'awardsCatalog.international' => 'En İyi Uluslararası Film',
			'awardsCatalog.internationalFilm' => 'En İyi Uluslararası Film',
			'awardsCatalog.nonEnglishFilm' => 'İngilizce Olmayan En İyi Film',
			'awardsCatalog.animated' => 'En İyi Animasyon Özelliği',
			'awardsCatalog.animatedFilm' => 'En İyi Animasyon Filmi',
			'awardsCatalog.documentary' => 'En İyi Belgesel Film',
			'awardsCatalog.director' => 'En İyi Yönetmen',
			'awardsCatalog.actor' => 'En İyi Erkek Oyuncu',
			'awardsCatalog.actress' => 'En İyi Kadın Oyuncu',
			'awardsCatalog.supportingActor' => 'En İyi Yardımcı Erkek Oyuncu',
			'awardsCatalog.supportingActress' => 'En İyi Yardımcı Kadın Oyuncu',
			'awardsCatalog.originalScreenplay' => 'En İyi Orijinal Senaryo',
			'awardsCatalog.adaptedScreenplay' => 'En İyi Uyarlama Senaryo',
			'awardsCatalog.screenplay' => 'En İyi Senaryo',
			'awardsCatalog.cinematography' => 'En İyi Sinematografi',
			'awardsCatalog.editing' => 'En İyi Kurgu',
			'awardsCatalog.score' => 'En İyi Orijinal Skor',
			'awardsCatalog.song' => 'En İyi Orijinal Şarkı',
			'awardsCatalog.sound' => 'En İyi Ses',
			'awardsCatalog.effects' => 'En İyi Görsel Efekt',
			'awardsCatalog.productionDesign' => 'En İyi Prodüksiyon Tasarımı',
			'awardsCatalog.costume' => 'En İyi Kostüm Tasarımı',
			'awardsCatalog.makeup' => 'En İyi Makyaj ve Saç Şekillendirme',
			'awardsCatalog.dramaSeries' => 'En İyi Dram Dizisi',
			'awardsCatalog.comedySeries' => 'En İyi Komedi Dizisi',
			'awardsCatalog.limitedSeries' => 'Olağanüstü Sınırlı Dizi',
			'awardsCatalog.animatedProgram' => 'Üstün Animasyon Programı',
			'awardsCatalog.comedyActor' => 'Başrol Oyuncu · Komedi',
			'awardsCatalog.limitedActor' => 'Başrol Oyuncusu · Mini Dizi veya Film',
			'awardsCatalog.limitedActress' => 'Başrol Oyuncusu · Mini Dizi veya Film',
			'awardsCatalog.limitedDirecting' => 'Yönetmenlik · Sınırlı Dizi veya Film',
			'awardsCatalog.britishFilm' => 'En İyi İngiliz Filmi',
			'awardsCatalog.goldenBear' => 'Altın Ayı',
			'awardsCatalog.grandJury' => 'Büyük Jüri Ödülü',
			'awardsCatalog.jury' => 'Jüri Ödülü',
			'awardsCatalog.teddy' => 'Oyuncak Ödülü',
			'awardsCatalog.goldenLion' => 'Altın Aslan',
			'awardsCatalog.volpiActor' => 'Volpi Kupası · En İyi Erkek Oyuncu',
			'awardsCatalog.volpiActress' => 'Volpi Kupası · En İyi Kadın Oyuncu',
			'awardsCatalog.queerLion' => 'eşcinsel aslan',
			'awardsCatalog.dramaFilm' => 'En İyi Film · Dram',
			'awardsCatalog.comedyFilm' => 'En İyi Film · Müzikal veya Komedi',
			'awardsCatalog.dramaActor' => 'En İyi Erkek Oyuncu · Dram',
			'awardsCatalog.dramaActress' => 'En İyi Kadın Oyuncu · Dram',
			'awardsCatalog.usDramatic' => 'ABD Dramatik Büyük Jüri Ödülü',
			'awardsCatalog.documentaryJury' => 'Belgesel Büyük Jüri Ödülü',
			'awardsCatalog.worldCinema' => 'Dünya Sineması Büyük Jüri Ödülü',
			'awardsCatalog.dramaticAudience' => 'ABD Dramatik Seyirci Ödülü',
			'awardsCatalog.usDirecting' => 'ABD Yönetmenlik Ödülü',
			'awardsCatalog.peopleChoice' => 'Halkın Seçimi Ödülü',
			'awardsCatalog.canadianFilm' => 'En İyi Kanada Filmi',
			'awardsCatalog.firstFeature' => 'En İyi İlk Film',
			'awardsCatalog.cassavetes' => 'John Cassavetes Ödülü',
			'awardsCatalog.scienceFiction' => 'En İyi Bilim Kurgu Filmi',
			'awardsCatalog.fantasy' => 'En İyi Fantastik Film',
			'awardsCatalog.horror' => 'En İyi Korku Filmi',
			'awardsCatalog.action' => 'En İyi Aksiyon veya Macera Filmi',
			'awardsCatalog.thriller' => 'En İyi Gerilim Filmi',
			'searchDiscovery.suggestions' => 'İzlenecek bir şey',
			'searchDiscovery.collections' => 'Ödüller ve koleksiyonlar',
			'searchDiscovery.collectionsHint' => 'Ödül kazananlar ve kütüphanelerinizden seçilmiş grafikler',
			'searchDiscovery.all' => 'Tüm keşifler',
			'searchDiscovery.awards' => 'Ödüller ve listeler',
			'lurokaPlayerDesign.seeking' => 'Önizleme ara',
			'lurokaPlayerDesign.keepWatching' => 'İzlemeye devam et',
			'lurokaPlayerDesign.upNext' => 'Sıradaki',
			'lurokaPlayerDesign.playingIn' => ({required Object seconds}) => '${seconds} s\'de oynatılıyor',
			'lurokaWorkspace.everyday' => 'Her gün',
			'lurokaWorkspace.homeDiscovery' => 'Ev ve Keşif',
			'lurokaWorkspace.librariesAccounts' => 'Kitaplıklar ve Hesaplar',
			'lurokaWorkspace.profilesFamily' => 'Profiller ve Aile',
			'lurokaWorkspace.thisDevice' => 'Bu cihaz',
			'lurokaWorkspace.thisProfile' => 'Bu profil',
			'lurokaWorkspace.searchSettings' => 'Arama ayarları',
			'lurokaWorkspace.savedAutomatically' => 'Değişiklikler otomatik olarak kaydedilir. Günlük ve Gelişmiş yalnızca hangi kontrollerin gösterileceğini değiştirir.',
			'lurokaWorkspace.audioSubtitles' => 'Ses ve Altyazı',
			'lurokaWorkspace.audioDescription' => 'Ses çıkışı, ses düzeyi ve altyazı görünümü. Tercih edilen diller, bağlanıldığında Hesap tercihleri ​​kullanılarak sunucu hesabı başına ayarlanır.',
			'lurokaWorkspace.pictureSound' => 'Resim ve Ses',
			'lurokaWorkspace.pictureDescription' => 'Bu cihaz için kare hızı eşleştirme, çözünürlük, HDR ve Dolby Vision ayarı.',
			'lurokaWorkspace.engineDescription' => 'Oynatıcı motoru, kod çözme, özel yapılandırma ve gelişmiş oynatma kuralları.',
			'lurokaWorkspace.networkStreaming' => 'Ağ ve Akış',
			'lurokaWorkspace.networkDescription' => 'Akış kalitesi, doğrudan oynatma codec tercihleri ​​ve bant genişliği seçenekleri.',
			'lurokaWorkspace.homeOptions' => 'Ev seçenekleri',
			'lurokaWorkspace.refreshHome' => 'Ana Sayfayı Yenile ve Şimdi Popüler',
			'lurokaWorkspace.customizeHome' => 'Ana Sayfayı Özelleştir',
			'lurokaWorkspace.spotlight' => 'Ana Sayfa Gündemi',
			'lurokaWorkspace.rotateSpotlight' => 'Öne çıkan başlıkları otomatik olarak döndür',
			'lurokaWorkspace.rotateDescription' => 'Ana Sayfa boştayken döndürün. Etkileşim rotasyonu duraklatır; raflara göz atmak, bir sayfayı açmak veya uygulamadan çıkmak uygulamayı tamamen duraklatır.',
			'lurokaWorkspace.rotationInterval' => 'Öne çıkan başlıklar arasındaki süre',
			'mobileFixes.connectionRecoveryHint' => 'Sunucu kullanılamıyor mu? Hesaplarınızı yönetin veya başka bir sunucuya bağlanın.',
			'downloadsRedesign.shelfSize' => 'Raf başına öğeler',
			'downloadsRedesign.shelfSizeHint' => 'İzlemeye Devam Et ve öneri raflarında 16, 32 veya 48 öğe gösterin. Sunucular daha az kullanılabilir başlık döndürebilir.',
			'downloadsRedesign.subtitle' => 'Favorileriniz yolculuğa hazır.',
			'downloadsRedesign.transfers' => 'Transferler',
			'downloadsRedesign.ready' => 'Çevrimdışı hazır',
			'downloadsRedesign.active' => 'İndiriliyor',
			'downloadsRedesign.waiting' => 'Bekliyor',
			'downloadsRedesign.downloaded' => 'İndirildi',
			'downloadsRedesign.speed' => 'İndirme hızı',
			'downloadsRedesign.notificationProgress' => '{progress} · {networkSpeed} · {timeRemaining} kaldı',
			'kidsShelf.quietScenery' => 'Sakin gece manzarası',
			'kidsShelf.movieShelf' => 'Film zamanı',
			'kidsShelf.showShelf' => 'TV Dizileri',
			'kidsShelf.aurora' => 'Aurora',
			'kidsShelf.marquee' => 'Kayan yazı',
			'kidsShelf.electric' => 'Elektrik',
			'kidsShelf.midnight' => 'Gece yarısı',
			'kidsShelf.yourShelf' => 'Film rafınız',
			'kidsShelf.all' => 'Herşey',
			'kidsShelf.pickSomething' => 'Ne izlemek istiyorsun?',
			'kidsShelf.atmosphere' => 'Ana sayfa havası',
			'kidsShelf.atmosphereHint' => 'Çocuk ana sayfasının renklerini seç. Ağaç ev aynı kalır.',
			'kidsShelf.sunshine' => 'Güneş',
			'kidsShelf.berry' => 'Böğürtlen',
			'kidsShelf.mint' => 'Nane',
			'kidsShelf.sky' => 'Gökyüzü',
			'kidsShelf.atmospherePreview' => 'Ana sayfa önizlemesi',
			'kidsHome.everything' => 'senin için',
			'kidsHome.keepWatching' => 'İzlemeye devam et',
			'kidsHome.emptyFilter' => 'Burada henüz bir şey yok. Sizin için deneyin veya yetişkininizden sevdiğiniz bir şeyi eklemesini isteyin.',
			'tvSettingsV2.watchingAppearance' => 'İzleme ve görünüm',
			'tvSettingsV2.accountsSystem' => 'Hesaplar ve sistem',
			'tvSettingsV2.audioHint' => 'Tercih edilen ses dili, ses çıkışı ve ses düzeyi',
			'tvSettingsV2.backupHint' => 'Şifreli yedek oluşturun veya geri yükleyin',
			'tvSettingsV2.downloadsHint' => 'Depolama ve indirme tercihleri',
			'tvSettingsV2.moreThemes' => 'Daha fazla tema ve özel renkler',
			'tvSettingsV2.moreThemesHint' => 'Mevcut tüm ön ayarları ve özel tema seçeneklerini açın.',
			'tvSettingsV2.previewLive' => 'Canlı önizleme',
			'tvSettingsV2.previewIllustration' => 'Önizleme örneği',
			'tvSettingsV2.previewShelfCount' => ({required Object count}) => 'Raf başına en fazla ${count} ürün',
			'tvSettingsV2.simple' => 'Basit',
			'tvSettingsV2.homeNavigation' => 'Ana Sayfa ve Navigasyon',
			'tvSettingsV2.libraryCards' => 'Kütüphane ve Kartlar',
			'tvSettingsV2.accountsLibraries' => 'Hesaplar ve Kitaplıklar',
			'tvSettingsV2.profilesFamily' => 'Profiller ve Aile',
			'tvSettingsV2.aboutSupport' => 'Hakkında ve Destek',
			'tvSettingsV2.playback' => 'Oynatma',
			'tvSettingsV2.homeHint' => 'Ana Sayfada ve navigasyonda ne görüneceğini seçin.',
			'tvSettingsV2.libraryHint' => 'Poster boyutlarını, etiketleri ve izlenen göstergeleri ayarlayın.',
			'tvSettingsV2.advancedPlayback' => 'Oyuncu motoru ve yayın akışı',
			'tvSettingsV2.advancedPlaybackHint' => 'Oynatıcı, video çıkışı, akış ve gelişmiş oynatma seçenekleri.',
			'tvSettingsV2.advancedTools' => 'Teşhis ve yedeklemeler',
			'tvSettingsV2.advancedToolsHint' => 'Günlükler, sorun giderme, ayarların yedeklenmesi ve sıfırlanması.',
			'tvSettingsV2.themePreview' => 'Tema önizlemesi',
			'tvSettingsV2.libraryPreview' => 'Kitaplık önizlemesi',
			'tvSettingsV2.homePreview' => 'Ana sayfa önizlemesi',
			'tvSettingsV2.homePreviewStyle' => 'Ana sayfa önizleme stili',
			'tvSettingsV2.subtitlePreview' => 'Altyazı önizlemesi',
			'tvSettingsV2.subtitleSample' => 'Altyazılarınız bu şekilde görünecek.',
			'tvSettingsV2.previewPlaceholder' => 'Çiziminiz burada görünür',
			'tvSettingsV2.posterSize' => 'Poster boyutu',
			'tvSettingsV2.serverRecommendations' => 'Sunucunuzdan ana sayfa önerileri',
			'tvSettingsV2.tvLayout' => 'TV düzenini kullan',
			'tvSettingsV2.hardwareDecode' => 'Donanım video kod çözmeyi kullanma',
			'tvSettingsV2.serverNames' => 'Ana satırlarda sunucu adlarını göster',
			'tvSettingsV2.settingsSaved' => 'Değişiklikler otomatik olarak kaydedilir.',
			'tvSettingsV2.morePlayback' => 'Gelişmiş oynatma',
			'tvSettingsV2.screenDisplay' => 'Resim ve Ses',
			'tvSettingsV2.engine' => 'Oyuncu motoru',
			'tvSettingsV2.network' => 'Akış ve ağ',
			'tvSettingsV2.performance' => 'Performans',
			'tvSettingsV2.simpleAudio' => 'Diller ve altyazı görünümü',
			'settingsRedesign.themeEffects' => 'Tema ve Efektler',
			'settingsRedesign.libraryLayout' => 'Kütüphane Düzeni',
			'settingsRedesign.posterInformation' => 'Poster bilgileri',
			'settingsRedesign.libraryBehavior' => 'Kütüphane davranışı',
			'settingsRedesign.appearanceHint' => 'Luroka\'nun görünümünü, düzenini ve davranışını özelleştirin.',
			'settingsRedesign.livePreview' => 'Canlı Önizleme',
			'settingsRedesign.previewHint' => 'Kitaplığınızın mevcut ayarlarla nasıl görüneceğini görün.',
			'settingsRedesign.showLiveTv' => 'Canlı TV\'yi Göster',
			'settingsRedesign.showLiveTvHint' => 'Bağlı bir sunucu desteklediğinde, navigasyonda Canlı TV\'yi gösterin. Bu sunucunuzu değiştirmez.',
			'settingsRedesign.aboutTagline' => 'Medyanız. Sizin alanınız.',
			'settingsRedesign.aboutDescription' => 'Luroka, Plex, Jellyfin ve Emby kitaplıklarınızı telefonlar, TV\'ler ve masaüstü bilgisayarlar için sinematik bir oynatıcıda bir araya getirir.',
			'settingsRedesign.aboutFeatures' => 'Kitaplıklarınıza göz atın, filmleri ve programları devam ettirin, profilleri kişiselleştirin, indirmelerin keyfini çıkarın ve birlikte izleyin. Canlı TV uyumlu bir sunucuyla kullanılabilir.',
			'settingsRedesign.services' => 'Dünyanızı bağlayın',
			'settingsRedesign.updateSource' => 'Kaynağı güncelle',
			'settingsRedesign.updateSourceHint' => 'Luroka sürüm feed\'inizin HTTPS adresi. Distribütörünüz bunu uygulamada önceden yapılandırabilir.',
			'settingsRedesign.updateNotConfigured' => 'Bu yapı için otomatik güncellemeler yapılandırılmadı.',
			'settingsRedesign.downloadInstall' => 'İndir ve yükle',
			'settingsRedesign.installUpdate' => 'Güncellemeyi yükle',
			'settingsRedesign.downloading' => 'Güncelleme indiriliyor…',
			'settingsRedesign.downloadFailed' => 'Güncelleme indirilemedi veya doğrulanamadı. Lütfen tekrar deneyin.',
			'settingsRedesign.installPermission' => 'Luroka\'nun Android ayarlarında güncellemeleri yüklemesine izin verin, ardından geri dönün ve Güncellemeyi yükle\'yi seçin.',
			'settingsRedesign.updateReady' => 'İndirme doğrulandı. Kuruluma hazır.',
			'settingsRedesign.releaseNotes' => 'Sürüm notları',
			'settingsRedesign.invalidFeed' => 'Geçerli bir HTTPS güncelleme akışı adresi girin.',
			'onboarding.privateQr' => 'Özel Luroka QR kodu',
			'onboarding.serverType' => 'Sunucu türü',
			'onboarding.signInAndSend' => 'Oturum aç ve gönder',
			'onboarding.connectionSent' => 'Bağlantı gönderildi. Kurulumu TV’nizde tamamlayın.',
			'onboarding.usePhoneServer' => 'Bu telefondaki bir sunucuyu kullan',
			'onboarding.tvSession' => 'TV için ayrı bir oturum oluşturmak üzere parolanızı girin.',
			'onboarding.chooseLibraries' => 'Kitaplıkları seç',
			'onboarding.deferAll' => 'Daha sonra seçerseniz gizlenmemiş tüm erişilebilir kitaplıklar görünür.',
			'onboarding.deferSelection' => 'Daha sonra seçerseniz yeni kitaplıklar kayıtlı seçiminize otomatik olarak eklenmez.',
			'onboarding.scanHint' => 'Telefonunuzdaki Luroka ile QR kodunu tarayın.',
			'onboarding.nearbyHint' => ({required Object product}) => 'Ağınızda ${product} sunucularını arayın.',
			'onboarding.manualHint' => 'URL veya IP adresi girin.',
			'onboarding.displaySound' => 'Görüntü ve ses',
			'onboarding.sideMenu' => 'Yan menüyü göster',
			'onboarding.progress' => ({required Object step, required Object total}) => 'Adım ${step} / ${total}',
			'onboarding.restoreBackup' => 'Yedeği geri yükle',
			'onboarding.method' => 'Nasıl bağlanmak istersiniz?',
			'onboarding.nearby' => 'Yerel sunucu bul',
			'onboarding.noNearby' => 'Yakında sunucu bulunamadı.',
			'onboarding.removeServer' => 'Sunucuyu kaldır',
			'onboarding.removeTitle' => 'Sunucu kaldırılsın mı?',
			'onboarding.removeMessage' => ({required Object server, required Object profile}) => '${server} sunucusu ${profile} profilinden kaldırılsın mı? Bu profilin sunucudan indirdiği dosyalar da silinebilir. Diğer profiller erişimlerini korur.',
			'onboarding.newServer' => 'Yeni bağlandı',
			'onboarding.connectStep' => '01 · Bağlan',
			'onboarding.connectTitle' => 'Luroka\'ya hoş geldiniz',
			'onboarding.connectHint' => 'Başlamak için bir medya sunucusu seçin.',
			'onboarding.serverAddressHint' => 'Sunucu adresinizi girin veya ağınızda bulunan bir sunucuyu seçin.',
			'onboarding.serverSignInHint' => 'Kütüphanelerinize bağlanmak için sunucu kullanıcı adınızı ve şifrenizi kullanın.',
			'onboarding.serverAddressTitle' => 'Sunucu adresi',
			'onboarding.serverAccountTitle' => 'Sunucu hesabınız',
			'onboarding.plexHomeTitle' => 'Plex Ev kullanıcınızı seçin',
			'onboarding.plexHomeHint' => 'Kitaplıklarını kullanmak istediğiniz Plex kullanıcısını seçin. Daha sonra Luroka profilinizi oluşturacaksınız.',
			'onboarding.chooseService' => 'Hizmetinizi seçin',
			'onboarding.profileStep' => '02 · Profiliniz',
			'onboarding.profileTitle' => 'Profilinizi oluşturun',
			'onboarding.profileHint' => 'Luroka profiliniz için bir ad ve avatar seçin. Bağlı hesabınız aynı kalır.',
			'onboarding.readyStep' => '03 · İzlemeye hazır',
			'onboarding.readyTitle' => 'Biraz daha sen.',
			'onboarding.readyHint' => 'Hizmetlerinizi bir araya getirin veya başka birine yer açın. Bunu daha sonra istediğiniz zaman yapabilirsiniz.',
			'onboarding.addService' => 'Başka bir hizmete bağlanın',
			'onboarding.editProfile' => 'Adınızı ve avatarınızı düzenleyin',
			'onboarding.connected' => 'Bağlı ve hazır',
			'onboarding.backToProfile' => 'Profilinize geri dönün',
			'onboarding.showOtherPlexHome' => 'Diğer Plex Ana Sayfa üyelerini göster',
			'onboarding.showOtherPlexHomeHint' => 'Varsayılan olarak kapalıdır. Kullandığınız Luroka profilleriniz ve Plex Ev üyeleriniz görünür kalır. Başka birini seçmek için açın.',
			'household.title' => 'Luroka haneniz',
			'household.welcome' => 'Luroka\'yu kendinize ait yapın',
			'household.welcomeHint' => 'İlk hesabınız bağlandı. İzlemeye başlamadan önce profilinizi kişiselleştirin veya başka birini ekleyin.',
			'household.profiles' => 'Profiller ve ev',
			'household.manageHint' => 'Kişi ekleyin, resimleri değiştirin ve her profilin bağlantılarını yönetin.',
			'household.addProfile' => 'Luroka profili ekle',
			'household.addHint' => 'Her kişi kendi Plex, Emby veya Jellyfin giriş bilgilerini bağlayabilir. Onlar için yalnızca profillerine eklenen bağlantılar görünür.',
			'household.sharedHint' => 'Başka bir profilin bağlantısının yeniden kullanılması, o sunucu kullanıcısının izleme durumunu ve oynatma ilerlemesini paylaşır. Bağımsız görüntüleme geçmişi için ayrı bir giriş seçin.',
			'household.personalise' => 'Profili kişiselleştir',
			'household.changePicture' => 'Profil resmini değiştir',
			'household.pictureHint' => 'Bir Luroka avatarı veya fotoğrafı seçin. Bu, yalnızca bu cihazdaki resmi değiştirir; sunucu hesabınıza dokunulmaz.',
			'household.serverPicture' => 'Sunucu resmini / baş harflerini kullan',
			'household.choosePhoto' => 'Bir fotoğraf seçin',
			'household.photoHint' => 'JPEG, PNG veya desteklenen başka bir resim, 10 MB\'a kadar. Fotoğraflar yeniden boyutlandırılır ve bu cihazda depolanır.',
			'household.pictureSaved' => 'Profil resmi güncellendi',
			'household.pictureFailed' => 'Profil resmi güncellenemedi. 10 MB\'a kadar desteklenen bir görüntüyü deneyin.',
			'household.saveFailed' => 'Profil ayarları kaydedilemedi. Lütfen tekrar deneyin.',
			'household.startWatching' => 'İzlemeye başla',
			'household.manageProfiles' => 'Profilleri yönetin veya değiştirin',
			'household.addLater' => 'Daha sonra Ayarlar → Profiller ve ev bölümünden daha fazla kişi ekleyebilirsiniz.',
			'household.connectionRequired' => 'Bu profilin kurulumunu tamamlamak için bir sunucu bağlantısı ekleyin.',
			'household.mountain' => 'Dağ',
			'household.orbit' => 'Kaşif',
			'household.waves' => 'Okyanus',
			'household.blossom' => 'Çiçeği',
			'household.lightning' => 'Yıldırım',
			'household.moon' => 'Ay',
			'household.avatarGallery' => 'Bir avatar seçin',
			'household.avatarIllustrationHint' => 'Orijinal resimli portreler, çocuklar ve hayvan dostları',
			'household.avatarPortraitSunrise' => 'Gündoğumu portresi',
			'household.avatarPortraitMeadow' => 'Çayır portresi',
			'household.avatarPortraitBerry' => 'Berry portresi',
			'household.avatarPortraitGolden' => 'Altın portre',
			'household.avatarPortraitIndigo' => 'Çivit rengi portre',
			'household.avatarPortraitOcean' => 'Okyanus portresi',
			'household.avatarKidArtist' => 'Küçük sanatçı',
			'household.avatarKidSkater' => 'Küçük patenci',
			'household.avatarCat' => 'Meraklı kedi',
			'household.avatarDog' => 'Mutlu köpek',
			'household.avatarPanda' => 'Panda',
			'household.avatarOwl' => 'Baykuş',
			'household.avatarFox' => 'Tilki',
			'household.avatarDinosaur' => 'Dinozor',
			'household.avatarRobot' => 'robot',
			'detailComposition.startOver' => 'Yeniden başla',
			'detailComposition.seriesCast' => 'Dizi oyuncuları',
			'detailComposition.streamingQuality' => 'Yayın kalitesi…',
			'detailComposition.trailer' => 'Fragman',
			'detailComposition.manageMedia' => 'Medyayı yönet…',
			'detailComposition.playbackOptions' => 'Oynatma seçenekleri…',
			'detailComposition.moreActions' => 'Daha fazla işlem',
			'detailComposition.watched' => 'izlendi',
			'detailComposition.unwatched' => 'izlenmedi',
			'detailComposition.endsAt' => ({required Object time}) => '${time}\'da biter',
			'detailComposition.automatic' => 'Otomatik',
			'detailComposition.usePreferences' => 'Oynatma tercihlerinizi kullanın',
			'detailComposition.mediaInformation' => 'Medya Bilgileri',
			'detailComposition.fullFileInformation' => 'Tam dosya bilgisi',
			'detailComposition.castAndCrew' => 'Oyuncular ve Ekip',
			'kids.serverAccount' => 'Sunucu ve hesap',
			'kids.serverAccountHint' => 'Bu profilin film ve dizileri nereden izleyeceğini seçin.',
			'kids.useCurrentAccount' => 'Mevcut hesabımı kullan',
			'kids.currentAccountHint' => 'İzleme ilerlemesi profilinizle paylaşılabilir.',
			'kids.differentAccountHint' => 'Sonraki adımda oturum açın veya kayıtlı bir bağlantı seçin.',
			'kids.continueToConnection' => 'Bağlantıya devam et',
			'kids.createProfile' => 'Profil oluştur',
			'kids.manageConnections' => 'Bağlantıları yönet',
			'kids.approvedOnly' => 'Yalnızca onaylı içerikler',
			'kids.approvedOnlyHint' => 'Bir film veya dizi açıp Daha fazla → Çocuklar için onayla seçeneğine dokunun. Yaş ve kitaplık kuralları geçerliliğini korur. Listelere eklenen içerikler otomatik onaylanmaz.',
			'kids.approvedTitles' => 'Onaylı içerikler',
			'kids.approveForKids' => 'Çocuklar için onayla',
			'kids.watchAgain' => 'Tekrar izle',
			_ => null,
		} ?? switch (path) {
			'kids.myFavorites' => 'Favorilerim',
			'kids.newEpisodesOfMyShows' => 'Dizilerimin yeni bölümleri',
			'kids.parentList' => 'Ebeveynin seçtiği MDBList',
			'kids.parentListHint' => 'Çocuk ana ekranı için bir liste seçin. Yalnızca bu profilin izin verdiği içerikler gösterilir.',
			'kids.allLibrariesHint' => 'Yeni film ve dizi kitaplıkları da dahil edilir. Belirli kitaplıkları seçmek için bunu kapatın.',
			'kids.appearanceSection' => 'Görünüm',
			'kids.disableParentPin' => 'Ebeveyn PIN\'ini kapat',
			'kids.disableParentPinConfirm' => 'Tüm çocuk profilleri için ebeveyn PIN\'i kapatılsın mı? Çocuklar korunmayan profillere geçebilir ve ekran süresi sınırlarını aşabilir. Profil PIN\'leri geçerli olmaya devam eder.',
			'kids.discardAction' => 'Değişiklikleri at',
			'kids.discardMessage' => 'Değişiklikleriniz kaydedilmedi.',
			'kids.discardTitle' => 'Değişiklikler atılsın mı?',
			'kids.editorTitle' => 'Çocuk profili ayarları',
			'kids.libraryCount' => ({required Object count}) => 'Seçilen kitaplıklar: ${count}',
			'kids.moreSection' => 'Daha fazla',
			'kids.pinChoice' => 'Ebeveyn PIN\'i kullan',
			'kids.pinChoiceHint' => 'Önerilir. Ebeveyn PIN\'i olmadan çocuklar korunmayan profillere geçebilir ve çocuk ayarlarını değiştirebilir. Profil değiştirerek ekran süresi sınırlarını aşabilirler.',
			'kids.pinDifference' => 'Ebeveyn PIN\'i çocuk ayarlarını korur. Profil PIN\'i tek bir profili korur. Çocuk profilinden çıkarken ebeveyn PIN\'i gerekip gerekmediği ayrıca ayarlanır.',
			'kids.pinDisabledWarning' => 'Ebeveyn PIN\'i olmadan çocuklar çocuk profilinden çıkıp korunmayan profillere erişebilir. Profil değiştirerek ekran süresi sınırlarını aşabilirler. Profil PIN\'leri geçerli olmaya devam eder.',
			'kids.profileSection' => 'Profil',
			'kids.timeLimitNoPinHint' => 'Ekran süresini yönetmek için profil değiştirin. Ebeveyn PIN\'i olmadan herkes korunmayan bir profile geçebilir.',
			'kids.watchSection' => 'İzleyebilecekleri içerikler',
			'kids.timeLimits' => 'Ekran süresi sınırları',
			'kids.dailyWatchLimit' => 'Günlük izlenme süresi',
			'kids.dailyWatchLimitHint' => 'Bu cihazda her gün video oynatmayı sınırlandırır.',
			'kids.noTimeLimit' => 'Sınır yok',
			'kids.minutesLimit' => ({required Object minutes}) => '${minutes} dakika',
			'kids.bedtime' => 'Yatma zamanı',
			'kids.bedtimeHint' => 'Bu profili bu saatlerde kullanmak için bir ebeveyn PIN gereklidir.',
			'kids.bedtimeStart' => 'Uyku vakti başlıyor',
			'kids.bedtimeEnd' => 'Yatma zamanı sona eriyor',
			'kids.timeLimitReached' => 'Bugünlük izleme süresi bitti',
			'kids.bedtimeReached' => 'Yatma vakti geldi',
			'kids.timeLimitParentHint' => 'Bu oturuma devam etmek için bir ebeveynden PIN kodunu girmesini isteyin.',
			'kids.parentUnlock' => 'Ebeveyn kilidini aç',
			'kids.backupProfile' => 'Çocuk profilini yedekle',
			'kids.backupExplain' => 'Bu profilin kayıtlı adını, karakterini, kısıtlamalarını, görünümünü ve yerel görüntüleme hariç tutmalarını yedekleyin. Ebeveyn PIN\'leri, sunucu oturum açma işlemleri, indirmeler ve sunucu oynatma ilerlemesi dahil değildir.',
			'kids.saveBackupFile' => 'Yedekleme dosyasını kaydet',
			'kids.copyBackup' => 'Yedek metni kopyala',
			'kids.backupSaved' => ({required Object path}) => 'Çocuk profili yedeği ${path}\'ya kaydedildi',
			'kids.backupCopied' => 'Çocuk profili yedeği kopyalandı',
			'kids.backupFailed' => 'Çocuk profili yedeği kaydedilemedi. Lütfen tekrar deneyin.',
			'kids.restoreProfile' => 'Çocuk profilini geri yükle',
			'kids.chooseBackupFile' => 'Yedekleme dosyasını seçin',
			'kids.pasteBackup' => 'Yedek metni yapıştır',
			'kids.backupText' => 'Çocuk profili yedekleme JSON',
			'kids.pasteFromClipboard' => 'Panodan yapıştır',
			'kids.restoreReview' => 'Geri yüklenen bu ayarları gözden geçirin ve ardından mevcut sunucu bağlantılarınızı kullanarak yeni bir çocuk profili oluşturmak için Kaydet\'e tıklayın. Mevcut profillerin üzerine yazılmaz. Kitaplık seçimleri ve görüntüleme hariç tutmaları yalnızca aynı sunucu/kitaplık kimlikleriyle eşleşir.',
			'kids.restoreInvalid' => 'Bu, geçerli bir desteklenen çocuk profili yedeği değil. Bir Luroka çocuk profili JSON yedeği seçin.',
			'kids.deleteProfile' => 'Çocuk profilini sil',
			'kids.deleteExplain' => ({required Object name}) => '${name}, Luroka\'dan silinsin mi? Yerel ayarları, indirmeleri ve görüntüleme hariç tutmaları kaldırılacak. Sunucu hesabınız ve sunucu tarafı geçmişiniz kalacaktır. Profili daha sonra geri yüklemek istiyorsanız önce bir yedek oluşturun.',
			'kids.profileDeleted' => 'Çocuk profili silindi',
			'kids.allowedLibraries' => 'İzin verilen kitaplıklar',
			'kids.unavailableLibrary' => 'Daha önce seçilen kitaplık (şu anda kullanılamıyor)',
			'kids.allLibraries' => 'Bağlı tüm film ve TV kitaplıklarına izin ver',
			'kids.librariesExplain' => 'Belirli kitaplıkları seçmek için bunu kapatın. Seçilen kitaplıklarda yaş ve animasyon kuralları hâlâ geçerlidir. Bir seçim kullanıldığında yeni kitaplıklar otomatik olarak eklenmez.',
			'kids.librariesUnavailable' => 'Hiçbir film veya TV kitaplığı yüklü değil. Sunucuya bağlanın ve Kitaplıklar\'ı açın, ardından seçim yapmak için buraya dönün.',
			'kids.noLibrariesSelected' => 'Hiçbir kütüphane seçilmedi: Bu çocuk hiçbir başlığı görmeyecek.',
			'kids.animationOnly' => 'Yalnızca animasyon',
			'kids.animationExplain' => 'Sunucunuzda yalnızca Animasyon türüyle etiketlenmiş başlıkları gösterin. Bu yaş sınırının yerine geçmez: Animasyon yetişkinlere de yönelik olabilir. Eksik tür meta verileri gizlendi.',
			'kids.allowUnrated' => 'Yaş sınırı olmayan başlıklara izin ver',
			'kids.unratedExplain' => 'Varsayılan olarak kapalıdır. Etkinleştirildiğinde, kitaplık ve animasyon kuralları izin veriyorsa eksik veya derecelendirilmemiş sınıflandırmalar görünebilir. Uygunlukları yaşa göre kontrol edilemez. Yaş sınırının üzerindeki bilinen derecelendirmeler ve tanınmayan sınıflandırmalar gizli kalır.',
			'kids.whoIsWatching' => 'Kim izliyor?',
			'kids.chooseAdventure' => 'Büyük maceralarla dolu küçük bir dünya.',
			'kids.chooseProfile' => 'Alanınızı seçin. Bunu bir film gecesi yapın.',
			'kids.welcome' => ({required Object name}) => 'Merhaba ${name}!',
			'kids.welcomeOlder' => ({required Object name}) => 'Bir sonraki harika hikayeniz ${name}.',
			'kids.homeSubtitle' => 'Büyük maceralar. Küçük keşifler. Hepsi senin için.',
			'kids.homeSubtitleOlder' => 'Yeni bir favori bulun. Kaldığınız yerden devam edin.',
			'kids.featured' => 'Bugünün büyük macerası',
			'kids.featuredOlder' => 'Spot ışığında',
			'kids.moreInfo' => 'Daha fazla bilgi',
			'kids.movies' => 'Filmler',
			'kids.shows' => 'TV Dizileri',
			'kids.profiles' => 'Profiller',
			'kids.adultBadge' => 'Yetişkinler',
			'kids.avatar' => 'Karakterinizi seçin',
			'kids.avatarExplorer' => 'Uzay kaşifi',
			'kids.avatarFox' => 'Tilki',
			'kids.avatarDinosaur' => 'Dinozor',
			'kids.avatarRobot' => 'robot',
			'kids.avatarChildArtist' => 'Küçük sanatçı',
			'kids.avatarChildSkater' => 'Küçük patenci',
			'kids.avatarSunrisePerson' => 'Gündoğumu portresi',
			'kids.avatarOceanPerson' => 'Okyanus portresi',
			'kids.avatarCat' => 'Meraklı kedi',
			'kids.avatarDog' => 'Mutlu köpek',
			'kids.avatarPanda' => 'Panda',
			'kids.avatarOwl' => 'Baykuş',
			'kids.avatarBear' => 'Ayı',
			'kids.continueAdventure' => 'Maceraya devam edin',
			'kids.freshStories' => 'Keşfedilecek yeni hikayeler',
			'kids.yourMovies' => 'Film zamanının favorileri',
			'kids.yourShows' => 'Bir bölüm daha',
			'kids.emptyHint' => 'Sunucunuzda izin verilen yaş sınıflandırmasına sahip oyunlar bulunduğunda burada yeni maceralar görünecektir.',
			'kids.title' => 'Çocuklar için Luroka',
			'kids.addProfile' => 'Çocuk profili ekle',
			'kids.parentalControls' => 'Ebeveyn denetimleri',
			'kids.parentPin' => 'Ebeveyn PIN\'i',
			'kids.setParentPin' => 'Ebeveyn PIN\'i belirle',
			'kids.changeParentPin' => 'Ebeveyn PIN\'ini değiştir',
			'kids.pinExplain' => 'Bu PIN, bu cihazdaki yetişkin profillerini ve ebeveyn denetimlerini korur.',
			'kids.name' => 'Çocuğun adı',
			'kids.ageGroup' => 'İzin verilen yaş sınıflandırması',
			'kids.allAges' => 'Her yaştan · G, TV-Y, TV-G, U',
			'kids.age7' => 'En fazla 7 · ayrıca PG, TV-PG, TV-Y7',
			'kids.age12' => '12\'ye kadar · ayrıca 12 ve 12A',
			'kids.age16' => '16\'ya kadar · ayrıca PG-13, TV-14, 15 ve 16',
			'kids.ratingExplain' => 'Yaş sınırının üzerindeki unvanlar ve tanınmayan sınıflandırmalar gizlenir. Derecelendirmesi olmayan başlıklar, aşağıda izin vermediğiniz sürece gizlenir. Derecelendirilmemiş bölümler, onaylanmış bir dizi sınıflandırmasını devralabilir. Derecelendirmeler sunucunuzun meta verilerine bağlıdır.',
			'kids.theme' => 'Çocuk görünümü',
			'kids.themeExplain' => 'Bu profil aktifken renkli bir tema kullanın.',
			'kids.sharedLogin' => 'Mevcut sunucu oturum açma bilgilerinizi kullanır. Plex/Emby ilerleme durumu ve izlenme durumu paylaşılmaya devam eder. Kısıtlamalar ve çocuk profilleri bu cihazda depolanıyor.',
			'kids.hideWatched' => 'İzlemeye Devam Et seçeneğimde çocukların izlemesini gizle',
			'kids.hideExplain' => 'Bu cihazda çocuk profillerinin oynadığı filmleri ve dizilerin tamamını gizleyin. Bu, onları kitaplığınızdan kaldırmaz veya sunucu geçmişini değiştirmez.',
			'kids.clearHistory' => 'Çocukların görüntüleme hariç tutmalarını sıfırlayın',
			'kids.historyReset' => 'Çocukların izleme hariç tutmaları sıfırlandı',
			'kids.blocked' => 'Bu başlık bu çocuk profilinde mevcut değil.',
			'kids.switchProfile' => 'Profili değiştir',
			'kids.manageFromAdult' => 'Ayarları yönetmek için yetişkin profiline geçin.',
			'kids.noConnections' => 'Çocuk profili eklemeden önce yetişkin profilinize bir sunucu bağlayın.',
			'kids.created' => 'Çocuk profili oluşturuldu',
			'kids.updated' => 'Çocuk profili güncellendi',
			'kids.saveFailed' => 'Ebeveyn denetimleri kaydedilemedi. Lütfen tekrar deneyin.',
			'kids.kidsBadge' => 'Çocuklar',
			'lurokaDiscovery.setupIntro' => 'Keşfet, hesap olmadan çalışır. Haftalık trendler için TMDb’yi bağlayın.',
			'lurokaDiscovery.enterKeyManually' => 'Anahtarı elle gir',
			'lurokaDiscovery.keyHelp' => 'themoviedb.org/settings/api adresinden bir API anahtarı veya okuma erişim belirteci kullanın. Bu cihazda saklanır.',
			'lurokaDiscovery.title' => 'Keşfet',
			'lurokaDiscovery.chooseLibraryHint' => 'Keşfedilecek bir kütüphane seçin',
			'lurokaDiscovery.chooseCopyHint' => 'Birden fazla kütüphanede mevcuttur. Tercih ettiğiniz kopyayı seçin.',
			'lurokaDiscovery.weeklyMovies' => 'Bu haftanın trend filmleri · TMDb',
			'lurokaDiscovery.weeklyShows' => 'Bu haftanın trend şovları · TMDb',
			'lurokaDiscovery.weeklyLibrary' => 'Bu haftanın trendleri · Kitaplığınızda',
			'lurokaDiscovery.popularLibrary' => 'Şu anda popüler · Kitaplığınızda · Sinemata',
			'lurokaDiscovery.publicFeedError' => 'Sinemata keşfi kullanılamıyor. Lütfen tekrar deneyin.',
			'lurokaDiscovery.oscars' => 'Oscar · En İyi Film kazananları',
			'lurokaDiscovery.imdb100' => 'IMDb En iyi 100 film · Eylül 2026 anlık görüntüsü',
			'lurokaDiscovery.imdbTv100' => 'IMDb En iyi 100 program · Eylül 2026 anlık görüntüsü',
			'lurokaDiscovery.emmyComedy' => 'Emmy Ödülleri · Komedi Dizisi kazananları · 1971–2026',
			'lurokaDiscovery.emmys' => 'Emmy Ödülleri · Drama Dizisi kazananları · 1966–2026',
			'lurokaDiscovery.bafta' => 'BAFTA · En İyi Film kazananları',
			'lurokaDiscovery.cannes' => 'Cannes · Altın Palmiye kazananları',
			'lurokaDiscovery.awardsNote' => 'Ödül koleksiyonları arasında Oscar En İyi Film geçmişi, Emmy drama/komedi kazananları ve genişletilmiş BAFTA/Cannes seçimleri yer alıyor. Tekrarlanan kazanan başlıklar bir kez görünür. Üyelik, ödül kategorisi geçmişlerini ve Vikiveri gerçeklerini kullanır. IMDb En iyi 100 film/program listesi, mmdju/imdb-top250-api\'dan Eylül 2026 grafik anlık görüntülerini korur. Yalnızca görünür çevrimiçi kitaplıklarınızdaki eşleşmeler görünür; Koleksiyonun boyutu kütüphanenin kullanılabilirliğine bağlıdır.',
			'lurokaDiscovery.attribution' => 'Genel popülerlik listeleri, meta veriler ve IMDb derecelendirmeleri Cinemeta tarafından sağlanır; Popüler listeleri haftalık görüntüleme çizelgeleri değildir. Bu ürün TMDB API\'yu kullanır ancak TMDB tarafından onaylanmaz veya onaylanmaz. İsteğe bağlı TMDb haftalık trendler, görüntüleme rakamlarını değil, TMDb ilgiyi yansıtır. Puanlar kaynak etiketlerini korur.',
			'lurokaDiscovery.tmdbSettings' => 'Keşif kaynakları',
			'lurokaDiscovery.setupDescription' => 'Cinemeta keşfi, bir hesap olmadan anında çalışır: popüler filmler ve şovlar, IMDb derecelendirmeleri ve ödül kazananlar. İsteğe bağlı olarak TMDb\'yu haftalık trendler için bir API anahtarı veya themoviedb.org/settings/api adresinden API Okuma Erişimi Simgesini kullanarak bağlayın. Kimlik bilgileriniz bu cihazda saklanıyor.',
			'lurokaDiscovery.apiKey' => 'TMDb API anahtarı / Okuma Erişim Jetonu',
			'lurokaDiscovery.connect' => 'TMDb\'yu bağlayın',
			'lurokaDiscovery.connecting' => 'Bağlanıyor…',
			'lurokaDiscovery.connected' => 'TMDb bağlı · Haftalık trendler ve ödüller etkinleştirildi',
			'lurokaDiscovery.builtInKeyNote' => 'Luroka\'nun yerleşik paylaşılan TMDb anahtarı üzerinde çalışıyor. Özel hız limitleri ve tam kontrol için aşağıya kendi ücretsiz anahtarınızı ekleyin.',
			'lurokaDiscovery.disconnect' => 'TMDb\'nun bağlantısını kesin',
			'lurokaDiscovery.invalidKey' => 'TMDb doğrulanamadı. Kimlik bilgilerinizi ve internet bağlantınızı kontrol edin.',
			'lurokaDiscovery.feedError' => 'TMDb bulma kullanılamıyor. Lütfen tekrar deneyin.',
			'lurokaDiscovery.allTitles' => 'Tüm başlıklar',
			'lurokaDiscovery.available' => 'Kitaplığınızda',
			'lurokaDiscovery.checking' => 'Kitaplıklarınız kontrol ediliyor…',
			'lurokaDiscovery.availabilityUnknown' => 'Bazı kütüphaneler kontrol edilemedi. Tazelemeyi deneyin.',
			'lurokaDiscovery.noAvailable' => 'Kontrol edilen kütüphanelerde eşleşen başlık bulunamadı.',
			'lurokaDiscovery.sourceInfo' => 'Haftalık trendler ve seçilmiş ödül sahipleri · TMDb',
			'lurokaDiscovery.configure' => 'Keşif ayarları',
			'lurokaDiscovery.filterOwned' => 'Kitaplıklarımda',
			'lurokaDiscovery.statusRetry' => 'Seerr kontrol edilemedi · Tekrar dene',
			'app.title' => 'Luroka',
			'appIcon.title' => 'Uygulama simgesi',
			'appIcon.defaultIcon' => 'Varsayılan',
			'appIcon.current' => 'Geçerli simge',
			'appIcon.locked' => 'Destekçi ayrıcalığı',
			'appIcon.lockedHint' => 'Alternatif simgeler bir Destekçi avantajıdır.',
			'appIcon.changeFailed' => 'Uygulama simgesi değiştirilemedi',
			'appIcon.launcherHint' => 'Luroka\'dan çıktığınızda ana ekranınızda yeni simge görünür.',
			'appIcon.tvLauncherHint' => 'Luroka\'dan ayrıldığınızda yeni başlık görünür. Android TV, TV yeniden başlatılana kadar eskisini göstermeye devam edebilir.',
			'appIcon.names.midnight' => 'Gece yarısı',
			'appIcon.names.ember' => 'Kor',
			'appIcon.names.paper' => 'Kağıt',
			'appIcon.names.oled' => 'OLED',
			'appIcon.names.line' => 'Hat',
			'appIcon.names.ocean' => 'Okyanus',
			'appIcon.names.ultraviolet' => 'Ultraviyole',
			'appIcon.names.matcha' => 'Matcha',
			'appIcon.names.sunset' => 'Gün batımı',
			'appIcon.names.gold' => 'Altın',
			'appIcon.names.titanium' => 'Titanyum',
			'appIcon.names.glass' => 'Cam',
			'appIcon.names.crt' => 'CRT',
			'appIcon.names.vhs' => 'VHS',
			'appIcon.names.synthwave' => 'Sentetik dalga',
			'appIcon.names.pixel' => 'Piksel',
			'appIcon.names.neon' => 'neon',
			'appIcon.names.sticker' => 'Etiket',
			'appIcon.names.ticket' => 'Bilet',
			'appIcon.names.pop' => 'Pop',
			'appIcon.names.strata' => 'Tabakalar',
			'appIcon.names.facet' => 'Faset',
			'appIcon.names.tilde' => 'yaklaşık işareti',
			'auth.plexQrSignIn' => 'QR koduyla Plex\'te oturum aç',
			'auth.setUpWithPhone' => 'Telefonla kur',
			'auth.loadingRestoredData' => 'Geri yüklenen profilleriniz ve bağlantılarınız yükleniyor…',
			'auth.loadingRestoredDataFailed' => 'Geri yüklenen veriler yüklenemedi. Tekrar deneyin veya Luroka\'yı yeniden açın.',
			'auth.connectTv' => 'TV bağla',
			'auth.restoreEncryptedBackup' => 'Şifreli yedeği geri yükle',
			'auth.restoreCloudBackup' => 'Bulut yedeğini geri yükle',
			'auth.saveEncryptedBackup' => 'Şifreli yedeği kaydet',
			'auth.backupSaved' => 'Yedek kaydedildi',
			'auth.createEncryptedBackup' => 'Şifreli yedek oluştur',
			'auth.confirmBackupPassword' => 'Parolayı doğrula',
			'auth.enterBackupPassword' => 'Bir parola girin.',
			'auth.confirmBackupPasswordError' => 'Bir parola girin ve doğrulayın.',
			'auth.restoreBackupAction' => 'Geri yükle',
			'auth.backupCreateInstructions' => 'Profilleri, sunucu giriş bilgilerini ve yerel izleme verilerini içerir. Parolayı güvenli bir yerde saklayın; geri yükleme için gereklidir.',
			'auth.backupRestoreInstructions' => 'Bu yedeği oluştururken kullanılan parolayı veya bulut kurtarma kodunu girin. Geri yükleme için profil veritabanının boş olması gerekir.',
			'auth.backupCreateFailed' => 'Şifreli yedek oluşturulamadı.',
			'auth.backupRestoreFailed' => 'Yedek geri yüklenemedi. Parolayı kontrol edin ve boş bir kurulum kullanın.',
			'auth.recoveryCodeStep' => '2/3. adım: Kurtarma kodunuzu kaydedin',
			'auth.backupNotUploaded' => 'Henüz yüklenmedi. Geri yüklemeden önce 3. adımı tamamlayın ve bulut yedeğinin oluşturulduğuna dair onayı bekleyin.',
			'auth.recoveryCodeSavedContinue' => 'Kodumu kaydettim — devam et',
			'auth.recoveryCodeSaveFile' => 'Kodu dosyaya kaydet',
			'auth.recoveryCodeShowQr' => 'QR kodunu göster',
			'auth.recoveryCodeHideQr' => 'QR kodunu gizle',
			'auth.recoveryCopied' => 'Kurtarma kodu kopyalandı. Özel bir yerde saklayın.',
			'auth.recoveryCopyFailed' => 'Kurtarma kodu kopyalanamadı.',
			'auth.recoverySaveDialog' => 'Kurtarma kodunu özel olarak kaydet',
			'auth.recoverySaved' => 'Kurtarma kodu kaydedildi. Dosyayı gizli tutun.',
			'auth.recoverySaveFailed' => 'Kurtarma kodu kaydedilemedi. Bunun yerine kopyalamayı deneyin.',
			'auth.cloudRestoreApplyFailed' => 'Yedek indirildi ancak bu cihazda geri yüklenemedi. Tekrar deneyin veya destekle iletişime geçin.',
			'auth.cloudBackupNotFound' => 'Bu kod için bulut yedeği bulunamadı. İlk cihazda 3. adımı tamamlayın ve yedeğin oluşturulduğuna dair onayı bekleyin. O yedek için kaydedilen kodu kullandığınızı kontrol edin; yedeğin süresi dolmuş veya silinmiş de olabilir.',
			'auth.cloudBackupConnectionFailed' => 'Yedekleme hizmetine bağlanılamadı. İnternet bağlantınızı kontrol edip tekrar deneyin.',
			'auth.cloudBackupInvalidFormat' => 'Kurtarma kodu veya yedek biçimi okunamadı. Kodun tamamını kontrol edip tekrar deneyin.',
			'auth.cloudClockError' => 'Yedek süresi cihazın saatiyle uyuşmuyor. Otomatik tarih ve saati kontrol edip tekrar deneyin.',
			'auth.cloudServiceResponseError' => 'Yedekleme hizmeti geçersiz yanıt verdi. Daha sonra tekrar deneyin.',
			'auth.cloudCodeInvalid' => 'Kurtarma kodu eksik veya geçersiz. lrb1- dahil kodun tamamını girin.',
			'auth.cloudContentsInvalid' => 'Yedek bulundu ancak bu Luroka sürümü okuyamıyor.',
			'auth.recoveryQrPhoto' => 'Kaydedilmiş yedek QR fotoğrafını seç',
			'auth.recoverySent' => 'Kod gönderildi. Yedeği TV\'de inceleyin.',
			'auth.recoveryUseBrowser' => 'Bu tarayıcıda geri yükle',
			'auth.cloudReview' => 'Yedeği incele',
			'auth.cloudIncludesConnections' => 'Kaydedilmiş bağlantıları içerir.',
			'auth.cloudEmptyTitle' => 'Boş kuruluma geri yükle',
			'auth.cloudEmptyBody' => 'Bulut yedekleri mevcut profiller veya bağlantılarla birleştirilemez. Boş bir kurulumda karşılama ekranından bulut yedeğini geri yüklemeyi seçin ve kurtarma kodunuzu girin.',
			'auth.cloudServiceBusy' => 'Yedekleme hizmeti meşgul. Biraz bekleyip tekrar deneyin.',
			'auth.cloudStepChoose' => 'Adım 1/3: Profilleri seçin',
			'auth.cloudStepUpload' => 'Adım 3/3: Yedeği yükleyin',
			'auth.cloudUploadUncertainTitle' => 'Yükleme durumu bilinmiyor',
			'auth.cloudUploadUncertain' => 'Yükleme doğrulanamadı; tamamlanmış olabilir. Kurtarma kodunuzu saklayın ve aynı yedeği kontrol etmek için bu ekrandan yeniden deneyin.',
			'auth.cloudUploadFailedTitle' => 'Yedek yüklenmedi',
			'auth.cloudUploadFailed' => 'Yedek yüklenmedi. Seçimi kontrol edip tekrar deneyin.',
			'auth.cloudBackupOpenFailed' => 'Yedek açılamadı. Kurtarma kodunuzu kontrol edip tekrar deneyin.',
			'auth.cloudBackupSelectProfiles' => 'Dahil edilecek profilleri seçin. Yedek yüklenmeden önce şifrelenir ve 90 gün boyunca kullanılabilir.',
			'auth.cloudBackupIncludeLogins' => 'Kayıtlı sunucu ve entegrasyon girişlerini dahil et',
			'auth.cloudBackupLoginsWarning' => 'Yeniden bağlanmayı kolaylaştırmak için bağlı Plex hesaplarını ve diğer kayıtlı girişleri içerir. Kurtarma koduna sahip herkes bunları kullanabilir.',
			'auth.cloudBackupNoLogins' => 'Kayıtlı girişler olmadan, geri yüklemeden sonra sunuculara yeniden bağlanmanız gerekir.',
			'auth.pairingHttpPhoneTitle' => 'Bu sunucu için HTTP kullanılsın mı?',
			'auth.pairingHttpPhoneWarning' => 'Sunucu giriş bilgileriniz ve medya trafiğiniz şifrelenmeyecek. Ağdaki kişiler bunları okuyabilir. HTTPS önerilir. Luroka aktarımı şifreli kalır.',
			'auth.pairingHttpTvTitle' => 'Şifrelenmemiş bir sunucu kullanılsın mı?',
			'auth.pairingHttpTvWarning' => 'Telefonunuz HTTP seçti. Bu ağdaki kişiler TV erişim belirtecinizi ve medya trafiğinizi okuyabilir. Yalnızca güvendiğiniz bir ağ kullanın. HTTPS önerilir.',
			'auth.pairingUseHttp' => 'HTTP kullan',
			'auth.pairingTvTitle' => 'Telefonunuzla Jellyfin veya Emby\'yi bağlayın',
			'auth.pairingIntegrationTitle' => ({required Object name}) => '${name} hizmetini telefonla kurun',
			'auth.pairingScanIntegration' => ({required Object section, required Object scan}) => 'Telefonunuzda Luroka Ayarları → ${section} → ${scan} yolunu açın. Kodun süresi beş dakika sonra dolar.',
			'auth.pairingPhoneIntro' => 'Kumandayla yazmadan medya sunucusu veya entegrasyon kurun. TV’deki kodu tarayın ve sayıları karşılaştırın.',
			'auth.pairingIntegrationHint' => 'Bu ayarlar TV’niz için şifrelendi. TV’de kontrol edip kurulumu tamamlayın.',
			'auth.pairingFinishOnTv' => 'Bağlantı gönderildi. Kurulumu TV’nizde tamamlayın.',
			'auth.pairingUsernameOrEmail' => 'Kullanıcı adı veya e-posta',
			'auth.pairingSeerrOptional' => 'Yalnızca URL göndermek için her iki oturum açma alanını boş bırakın.',
			'auth.pairingIntegrationInvalid' => 'Alanları kontrol edip tekrar deneyin.',
			'auth.pairingSeerrHttpWarning' => 'TV’niz Seerr parolanızı şifrelenmemiş bir bağlantı üzerinden gönderecek. Yalnızca güvendiğiniz bir ağda devam edin.',
			'auth.pairingScanInvitation' => 'Telefonunuzla tarayın. Davetin süresi beş dakika içinde dolar.',
			'auth.pairingWaitForPhone' => 'Telefonunuzun bağlanması bekleniyor…',
			'auth.pairingComparePhone' => 'Bu kodu telefonunuzdaki kodla karşılaştırın:',
			'auth.pairingConfirmOnPhone' => 'Kodlar eşleşiyorsa telefonunuzda onaylayın.',
			'auth.pairingAdultOnly' => 'Eşleştirme yalnızca yetişkin profilinden kullanılabilir.',
			'auth.pairingProfileChanged' => 'Profil erişimi değişti. Eşleştirme iptal edildi.',
			'auth.pairingServiceUnavailable' => 'Eşleştirme hizmeti kullanılamıyor. Tekrar deneyin veya sunucuyu elle girin.',
			'auth.pairingExpired' => 'Eşleştirmenin süresi doldu veya işlem kesildi. Yeniden başlayın.',
			'auth.pairingVerifyFailed' => 'Sunucu ve hesap doğrulanamadı. Eşleştirmeyi yeniden başlatın.',
			'auth.pairingScanOrPaste' => 'TV kodunu tarayın veya daveti yapıştırın.',
			'auth.pairingScanTv' => 'TV kodunu tara',
			'auth.pairingTvInvitation' => 'TV daveti',
			'auth.pairingCheckTvCode' => ({required Object code}) => 'TV\'nizin aynı kodu gösterdiğini kontrol edin: ${code}',
			'auth.pairingCodesMatch' => 'Kodlar eşleşiyor',
			'auth.recoveryCodeLabel' => 'Kurtarma kodu',
			'auth.recoveryCodeScan' => 'Kurtarma kodunu tara',
			'auth.pairingRecoveryInstructions' => 'Kayıtlı kurtarma kodunuzu tarayın veya yapıştırın. Kod TV\'niz için şifrelenecektir.',
			'auth.pairingSendTv' => 'TV\'ye gönder',
			'auth.pairingServerLoginHint' => 'Sunucunuzda oturum açın. Parolanız Luroka\'ya değil, bu sunucuya gönderilir.',
			'auth.recoveryCodeWarning' => 'Yedeğinizi geri yüklemek veya silmek için bu kod gereklidir. Koda sahip olan herkes yedeğe erişebilir. Kodu kaybederseniz Luroka onu kurtaramaz.',
			'auth.recoveryCodePrivateFile' => 'Kodu yalnızca özel bir yere kopyalayın veya kaydedin. Kaydedilen kod dosyası şifrelenmez.',
			'auth.recoveryCodePhoneInstructions' => 'Bu kodun özel bir kopyasını saklayın. Telefonda geri yüklemek için Luroka\'nın bulut yedeği geri yükleme seçeneğini açıp kurtarma kodunu taramayı seçin.',
			'auth.signInWithPlex' => 'Plex ile Giriş Yap',
			'auth.showQRCode' => 'QR Kodunu Göster',
			'auth.authenticate' => 'Doğrula',
			'auth.authenticationTimeout' => 'Doğrulama zaman aşımına uğradı. Lütfen tekrar deneyin.',
			'auth.scanQRToSignIn' => 'Giriş yapmak için bu QR kodunu tarayın',
			'auth.waitingForAuth' => 'Doğrulama bekleniyor...\nTarayıcınızdan giriş yapın.',
			'auth.useBrowser' => 'Tarayıcı kullan',
			'auth.or' => 'veya',
			'auth.connectToMediaBrowser' => ({required Object product}) => '${product} ile Bağlan',
			'auth.quickConnect' => 'Quick Connect',
			'auth.useQuickConnect' => 'Hızlı Bağlantıyı Kullan',
			'auth.quickConnectInstructions' => 'Jellyfin\'de Hızlı Bağlantı\'yı açın ve bu kodu girin.',
			'auth.quickConnectWaiting' => 'Onay bekleniyor…',
			'auth.quickConnectCancel' => 'İptal',
			'auth.quickConnectExpired' => 'Hızlı Bağlantı süresi doldu. Tekrar deneyin.',
			'auth.localDataRecoveryRequired' => 'Luroka yerel giriş ve bekleyen oynatma verilerini güvenli bir şekilde kurtaramadı. Lütfen tekrar giriş yapın.',
			'auth.pinCheckRejected' => 'Plex PIN denetimi reddedildi',
			'common.cancel' => 'İptal',
			'common.save' => 'Kaydet',
			'common.close' => 'Kapat',
			'common.clear' => 'Temizle',
			'common.reset' => 'Sıfırla',
			'common.later' => 'Daha Sonra',
			'common.submit' => 'Gönder',
			'common.confirm' => 'Onayla',
			'common.retry' => 'Tekrar Dene',
			'common.logout' => 'Çıkış Yap',
			'common.unknown' => 'Bilinmiyor',
			'common.refresh' => 'Yenile',
			'common.yes' => 'Evet',
			'common.no' => 'Hayır',
			'common.delete' => 'Sil',
			'common.edit' => 'Düzenle',
			'common.shuffle' => 'Karıştır',
			'common.addTo' => 'Ekle...',
			'common.createNew' => 'Yeni Oluştur',
			'common.connect' => 'Bağlan',
			'common.disconnect' => 'Bağlantıyı Kes',
			'common.play' => 'Oynat',
			'common.pause' => 'Duraklat',
			'common.resume' => 'Devam Et',
			'common.error' => 'Hata',
			'common.search' => 'Ara',
			'common.home' => 'Ana Sayfa',
			'common.back' => 'Geri',
			'common.settings' => 'Ayarlar',
			'common.mute' => 'Sesi Kapat',
			'common.ok' => 'Tamam',
			'common.off' => 'Kapalı',
			'common.options' => 'Seçenekler',
			'common.seasonNumber' => ({required Object number}) => 'Sezon ${number}',
			'common.episodeNumberTitle' => ({required Object number, required Object title}) => 'Bölüm ${number} - ${title}',
			'common.chapterNumber' => ({required Object number}) => 'Kısım ${number}',
			'common.reconnect' => 'Yeniden Bağlan',
			'common.viewAll' => 'Tümünü Gör',
			'common.serversUnreachable' => 'Sunuculara ulaşılamıyor',
			'common.loading' => 'Yükleniyor...',
			'common.fullscreen' => 'Tam Ekran',
			'common.exitFullscreen' => 'Tam Ekrandan Çık',
			'common.ratingSource.critic' => 'Eleştirmenler',
			'common.ratingSource.audience' => 'İzleyiciler',
			'common.ratingSource.imdb' => 'IMDb',
			'common.ratingSource.tmdb' => 'TMDB',
			'common.ratingSource.rottenTomatoes' => 'Rotten Tomatoes',
			'common.ratingSource.simkl' => 'Simkl',
			'common.ratingSource.mal' => 'MyAnimeList',
			'common.ratingSource.anilist' => 'AniList',
			'common.ratingSource.trakt' => 'Trakt',
			'common.ratingSource.rottenTomatoesCritic' => 'Rotten Tomatoes eleştirmenleri',
			'common.ratingSource.rottenTomatoesAudience' => 'Rotten Tomatoes izleyicileri',
			'common.ratingSource.metacritic' => 'Metacritic',
			'common.ratingSource.letterboxd' => 'Letterboxd',
			'common.notAvailable' => 'N/A',
			'common.url' => 'URL',
			'common.letterKeys' => 'ABC',
			'common.mediaKind.movie' => 'Film',
			'common.mediaKind.show' => 'Dizi',
			'common.mediaKind.season' => 'Sezon',
			'common.mediaKind.episode' => 'Bölüm',
			'common.mediaKind.artist' => 'Sanatçı',
			'common.mediaKind.album' => 'Albüm',
			'common.mediaKind.track' => 'Parça',
			'common.mediaKind.collection' => 'Koleksiyon',
			'common.mediaKind.playlist' => 'Oynatma listesi',
			'common.mediaKind.clip' => 'Klip',
			'common.mediaKind.photo' => 'Fotoğraf',
			'common.mediaKind.folder' => 'Klasör',
			'common.stay' => 'Kal',
			'common.exitApp' => 'Çıkış',
			'common.exitAppBody' => 'Luroka\'dan çıkmak istediğinizden emin misiniz?',
			'tvHints.select' => 'Seç',
			'tvHints.browse' => 'Göz at',
			'tvHints.back' => 'Geri',
			'screens.licenses' => 'Lisanslar',
			'screens.switchProfile' => 'Profil Değiştir',
			'screens.subtitleStyling' => 'Altyazı Biçimlendirmesi',
			'screens.mpvConfig' => 'mpv.conf',
			'screens.logs' => 'Günlükler',
			'mediaExtras.trailers' => 'Fragmanlar',
			'mediaExtras.featurettes' => 'Öne Çıkanlar',
			'mediaExtras.interviews' => 'Röportajlar',
			'mediaExtras.deletedScenes' => 'Silinen Sahneler',
			'mediaExtras.behindTheScenes' => 'Kamera Arkası',
			'mediaExtras.scenesAndClips' => 'Sahneler ve Klipler',
			'mediaExtras.other' => 'Diğer Ekstralar',
			'update.available' => 'Güncelleme Mevcut',
			'update.versionAvailable' => ({required Object version}) => 'Sürüm ${version} kullanılabilir',
			'update.currentVersion' => ({required Object version}) => 'Mevcut: ${version}',
			'update.skipVersion' => 'Bu Sürümü Atla',
			'update.viewRelease' => 'Sürümü Görüntüle',
			'update.latestVersion' => 'En son sürümü kullanıyorsunuz',
			'update.checkFailed' => 'Güncellemeler kontrol edilemedi',
			'supporter.title' => 'Luroka Destekçisi',
			'supporter.intro' => 'Luroka\'nun gelişimini destekleyen ve kozmetik ekstraların kilidini açan tek seferlik bir satın alma:',
			'supporter.presetThemes' => 'Önceden ayarlanmış temalar',
			'supporter.presetThemesDescription' => 'Kor, Buzul, Orman, Erik ve Kağıt',
			'supporter.customTheme' => 'Özel tema',
			'supporter.customThemeDescription' => 'Her rengi kendin seç',
			'supporter.appIcons' => 'Uygulama simgeleri',
			'supporter.appIconsDescription' => 'Alternatif bir Luroka simgesi seçin',
			'supporter.buy' => ({required Object price}) => '${price} karşılığında satın alın',
			'supporter.loadingPrice' => 'Fiyat yükleniyor...',
			'supporter.restore' => 'Satın Alınanları Geri Yükle',
			'supporter.pending' => 'Satın alma işleminiz ödeme veya onay bekliyor. Ekstralar mağaza tamamlanır tamamlanmaz açılır.',
			'supporter.thankYouTitle' => 'Luroka\'yu desteklediğiniz için teşekkür ederiz',
			'supporter.thankYouBody' => 'Destekçi ekstralarınızın kilidi açıldı.',
			'supporter.tileSubtitle' => 'Tek seferlik satın alma işlemiyle temaların ve uygulama simgelerinin kilidini açın',
			'supporter.tileSubtitleThemesOnly' => 'Tek seferlik satın alma işlemiyle temaların kilidini açın',
			'supporter.tileUnlocked' => 'Desteğiniz için teşekkür ederiz',
			'supporter.errors.storeUnavailable' => 'Satın alma işlemleri kullanılamıyor. Mağazada oturum açtığınızdan ve bu cihazda satın alma işlemlerine izin verildiğinden emin olun.',
			'supporter.errors.productNotFound' => 'Destekçi satın alma işlemi şu anda mağazanızda mevcut değil.',
			'supporter.errors.productQueryFailed' => 'Fiyat yüklenemedi. Bağlantınızı kontrol edip tekrar deneyin.',
			'supporter.errors.purchaseFailed' => 'Satın alma gerçekleşmedi. Tekrar deneyin.',
			'supporter.errors.restoreFailed' => 'Satın alma işleminizi geri yüklemek için mağazaya ulaşılamadı. Tekrar deneyin.',
			'supporter.errors.nothingToRestore' => 'Bu mağaza hesabı için Destekçi satın alımı bulunamadı.',
			'settings.title' => 'Ayarlar',
			'settings.supportDeveloper' => 'Luroka\'yi Destekleyin',
			'settings.supportDeveloperDescription' => 'Geliştirmeyi fonlamak için Liberapay üzerinden bağış yapın',
			'settings.language' => 'Dil',
			'settings.theme' => 'Tema',
			'settings.appearance' => 'Görünüm',
			'settings.videoPlayback' => 'Video Oynatma',
			'settings.videoPlaybackDescription' => 'Oynatma davranışını yapılandırın',
			'settings.advanced' => 'Gelişmiş',
			'settings.episodePosterMode' => 'Bölüm Afiş Stili',
			'settings.seriesPoster' => 'Dizi Afişi',
			'settings.seasonPoster' => 'Sezon Afişi',
			'settings.episodeThumbnail' => 'Küçük Resim',
			'settings.homeHeroSize' => 'Atlıkarınca Boyutu',
			'settings.homeHeroSizeSmall' => 'Küçük',
			'settings.homeHeroSizeMedium' => 'Orta',
			'settings.homeHeroSizeLarge' => 'Büyük',
			'settings.secondsLabel' => 'Saniye',
			'settings.minutesLabel' => 'Dakika',
			'settings.secondsShort' => 'sn',
			'settings.minutesShort' => 'dk',
			'settings.durationHint' => ({required Object min, required Object max}) => 'Süre girin (${min}-${max})',
			'settings.systemTheme' => 'Sistem',
			'settings.lightTheme' => 'Kırağı',
			'settings.darkTheme' => 'Grafit',
			'settings.oledTheme' => 'OLED',
			'settings.libraryDensity' => 'Kitaplık Yoğunluğu',
			'settings.desktopTextSize' => 'Text size',
			'settings.displayScale' => 'Ekran ölçeği',
			'settings.compact' => 'Sıkışık',
			'settings.comfortable' => 'Rahat',
			'settings.gridSpacing' => 'Izgara Aralığı',
			'settings.gridSpacingTight' => 'Sıkı',
			'settings.gridSpacingNormal' => 'Normal',
			'settings.gridSpacingSpacious' => 'Geniş',
			'settings.tvCornerSpotlightBackdrop' => 'Köşe Öne Çıkan Arka Plan',
			'settings.tvCornerSpotlightBackdropDescription' => 'Arka planı ekranı kaplamak yerine sağ üst köşede göster',
			'settings.viewMode' => 'Görünüm Modu',
			'settings.gridView' => 'Izgara',
			'settings.listView' => 'Liste',
			'settings.continueWatchingAction' => 'İzlemeye Devam Et Eylemi',
			'settings.continueWatchingPlay' => 'Oynat',
			'settings.continueWatchingDetails' => 'Detayları Aç',
			'settings.episodeAction' => 'Bölüm Eylemi',
			'settings.episodePlay' => 'Oynat',
			'settings.episodeDetails' => 'Detayları Aç',
			'settings.useGlobalHubs' => 'Ana Sayfa Düzenini Kullan',
			'settings.useGlobalHubsDescription' => 'Birleştirilmiş ana sayfa bölümlerini göster. Aksi takdirde kitaplık önerilerini kullanır.',
			'settings.showServerNameOnHubs' => 'Bölümlerde Sunucu Adını Göster',
			'settings.showServerNameOnHubsDescription' => 'Bölüm başlıklarında her zaman sunucu adlarını göster.',
			'settings.groupLibrariesByServer' => 'Kitaplıkları Sunucuya Göre Grupla',
			'settings.groupLibrariesByServerDescription' => 'Yan menü kitaplıklarını her medya sunucusunun altında grupla.',
			'settings.alwaysKeepSidebarOpen' => 'Yan Menüyü Her Zaman Açık Tut',
			'settings.alwaysKeepSidebarOpenDescription' => 'Yan menü genişletilmiş kalır ve içerik alanı buna göre ayarlanır',
			'settings.showUnwatchedCount' => 'İzlenmemiş Sayısını Göster',
			'settings.showUnwatchedCountDescription' => 'Dizilerde ve sezonlarda izlenmemiş bölüm sayısını göster',
			'settings.showWatchedIndicators' => 'İzlendi İşaretlerini Göster',
			'settings.showWatchedIndicatorsDescription' => 'İzlenen film, dizi ve bölümlerde onay işareti göster',
			'settings.showEpisodeNumberOnCards' => 'Kartlarda Bölüm Numarasını Göster',
			'settings.showEpisodeNumberOnCardsDescription' => 'Bölüm kartlarında sezon ve bölüm numarasını göster',
			'settings.showSeasonPostersOnTabs' => 'Sekmelerde Sezon Afişlerini Göster',
			'settings.showSeasonPostersOnTabsDescription' => 'Her sezonun afişini sekmesinin üzerinde göster',
			'settings.tvFullCardLayout' => 'Tam TV Kartları',
			'settings.tvFullCardLayoutDescription' => 'Oyuncu isimleri üzerinde katmanlanmış yalnızca görsel içeren TV kartları kullan',
			'settings.focusGlow' => 'Odak Parıltısı',
			'settings.focusGlowDescription' => 'Odaklanılan kartın etrafına hafif bir parıltı çiz',
			'settings.visualEffects' => 'Görsel Efektler',
			'settings.visualEffectsAuto' => 'Otomatik',
			'settings.visualEffectsAutoDescription' => 'Düşük güçlü cihazlarda efektleri otomatik olarak azalt',
			'settings.visualEffectsFull' => 'Tam',
			'settings.visualEffectsReduced' => 'Azaltılmış',
			'settings.visualEffectsReducedDescription' => 'Daha az animasyon ve daha düşük çözünürlüklü görseller',
			'settings.hideSpoilers' => 'İzlenmeyen Bölümler İçin Sürpriz Bozanları Gizle',
			'settings.hideSpoilersDescription' => 'İzlenmeyen bölümler için küçük resimleri ve açıklamaları bulanıklaştır',
			'settings.playerBackend' => 'Oynatıcı Altyapısı',
			'settings.playerBackendDescription' => 'mpv daha fazla format oynatır ve daha fazla özelliği etkinleştirir; önerilir. ExoPlayer, bu cihazda oynatma başarısız olursa veya takılma olursa yardımcı olur.',
			'settings.exoPlayer' => 'ExoPlayer',
			'settings.mpv' => 'mpv',
			'settings.hardwareDecoding' => 'Donanım Çözme',
			'settings.hardwareDecodingDescription' => 'Mümkün olduğunda donanım hızlandırmasını kullan',
			'settings.playbackBuffer' => 'Oynatma Tamponu',
			'settings.playbackBufferAuto' => 'Otomatik (Önerilen)',
			'settings.playbackBufferLarge' => 'Büyük',
			'settings.playbackBufferExtraLarge' => 'Ekstra Büyük',
			'settings.playbackBufferDescription' => 'Kararsız bağlantılara karşı daha fazla tamponlar. Tampon Boyutu ile de sınırlıdır.',
			'settings.defaultQualityTitle' => 'Varsayılan Kalite',
			'settings.streamingQualityOriginalHint' => 'Dosyayı tam olarak depolandığı gibi oynatır; en iyi kalite, en fazla bant genişliğini kullanır',
			'settings.cellularQualityTitle' => 'Hücresel Veride Varsayılan Kalite',
			'settings.cellularQualitySameAsDefault' => 'Varsayılan Kaliteyle Aynı',
			'settings.directPlayCoveredQuality' => 'Küçük Videoları Orijinal Kalitede Oynat',
			_ => null,
		} ?? switch (path) {
			'settings.directPlayCoveredQualityDescription' => 'Kalite sınırı içindeki videoları kod dönüştürme yerine doğrudan oynat',
			'settings.videoCodecs' => 'Video codec\'leri',
			'settings.videoCodecsDescription' => 'İşaretlenmemiş codec\'lerin kodunu sunucu dönüştürür',
			'settings.videoCodecsAlwaysAccepted' => 'Her zaman kabul edilir',
			'settings.musicQualityTitle' => 'Müzik Kalitesi',
			'settings.subtitleStyling' => 'Altyazı Biçimlendirmesi',
			'settings.subtitleStylingDescription' => 'Altyazı görünümünü özelleştirin',
			'settings.smallSkipDuration' => 'Küçük Atlama Süresi',
			'settings.largeSkipDuration' => 'Büyük Atlama Süresi',
			'settings.rewindOnResume' => 'Devam Ederken Geri Sar',
			'settings.secondsUnit' => ({required Object seconds}) => '${seconds} saniye',
			'settings.defaultSleepTimer' => 'Varsayılan Uyku Zamanlayıcısı',
			'settings.automaticPauseScreen' => 'Otomatik duraklatma ekranı',
			'settings.pauseAdaptive' => 'Uyarlanabilir',
			'settings.pauseMinimal' => 'Sade',
			'settings.cinematicPauseScreen' => 'Sinematik duraklatma ekranı',
			'settings.cinematicPauseScreenDescription' => 'TV’de duraklattıktan sonra başlık ayrıntılarını göster',
			'settings.minutesUnit' => ({required Object minutes}) => '${minutes} dakika',
			'settings.rememberTrackSelections' => 'Dizi/film başına ses/altyazı seçimlerini hatırla',
			'settings.rememberTrackSelectionsDescription' => 'İçerik başına ses ve altyazı tercihlerini hatırla',
			'settings.rememberTrackSelectionsBackendRule' => 'Plex her seçimi dosya başına sunucuda kaydeder; Jellyfin ayrıca hesabın Seçimleri hatırla ayarını açar; Emby desteklenmez',
			'settings.followServerTrackSelections' => 'Sunucunun bölüm başına parça seçimlerini kullan',
			'settings.followServerTrackSelectionsDescription' => 'Bölüm değiştiğinde geçerli seçimi taşımak yerine sunucuda seçilen ses ve altyazıyı uygula',
			'settings.resumeMusicOnLaunch' => 'Müzik oturumunu hatırla',
			'settings.resumeMusicOnLaunchDescription' => 'Uygulama açıldığında son şarkıyı kaldığı yerde duraklatılmış olarak aç',
			'settings.showChapterMarkersOnTimeline' => 'Zaman çubuğunda kısım işaretçilerini göster',
			'settings.showChapterMarkersOnTimelineDescription' => 'Zaman çubuğunu kısım sınırlarına göre böl',
			'settings.specialsOrdering' => 'Özel bölümler bölüm sırasına göre',
			'settings.specialsOrderingDescription' => 'Özel bölümlerin dizinin izleme sırasındaki yeri',
			'settings.specialsOrderingServer' => 'Sunucu sırasını izle',
			'settings.specialsOrderingAirDate' => 'Yayın tarihine göre araya ekle',
			'settings.specialsOrderingLast' => 'Normal sezonlardan sonra',
			'settings.clickVideoTogglesPlayback' => 'Oynat/duraklat için videoya tıkla',
			'settings.clickVideoTogglesPlaybackDescription' => 'Kontrolleri göstermek yerine oynatmak/duraklatmak için videoya tıkla.',
			'settings.videoPlayerControls' => 'Video Oynatıcı Kontrolleri',
			'settings.keyboardShortcuts' => 'Klavye Kısayolları',
			'settings.keyboardShortcutsDescription' => 'Klavye kısayollarını özelleştirin',
			'settings.videoPlayerNavigation' => 'Video Oynatıcı Gezinmesi',
			'settings.videoPlayerNavigationDescription' => 'Video oynatıcı kontrollerinde gezinmek için yön tuşlarını kullanın',
			'settings.watchTogetherRelay' => 'Birlikte İzle Aktarıcısı (Relay)',
			'settings.watchTogetherRelayDescription' => 'Kendiniz ayarlamadığınız sürece Herkese Açık İzleme Partisi yayınları',
			'settings.watchTogetherRelayHint' => 'https://ornek-aktarici.com',
			'settings.watchTogetherRelayInvalid' => 'Geçerli bir HTTP veya HTTPS aktarıcı adresi girin.',
			'settings.crashReporting' => 'Çökme Bildirimi',
			'settings.crashReportingDescription' => 'Uygulamanın geliştirilmesine yardımcı olmak için çökme raporları gönder',
			'settings.debugLogging' => 'Hata Ayıklama Günlüğü',
			'settings.debugLoggingDescription' => 'Sorun giderme için ayrıntılı günlük kaydını etkinleştir',
			'settings.viewLogs' => 'Günlükleri Görüntüle',
			'settings.viewLogsDescription' => 'Uygulama günlüklerini görüntüle',
			'settings.clearImageCache' => 'Görsel Önbelleğini Temizle',
			'settings.clearImageCacheDescription' => 'Önbelleğe alınan görselleri ve küçük resimleri temizler. Tekrar indirilene kadar görseller daha yavaş yüklenebilir.',
			'settings.clearImageCacheSuccess' => 'Görsel önbelleği başarıyla temizlendi',
			'settings.resetSettings' => 'Ayarları Sıfırla',
			'settings.resetSettingsDescription' => 'Varsayılan ayarları geri yükler. Bu işlem geri alınamaz.',
			'settings.resetSettingsSuccess' => 'Ayarlar başarıyla sıfırlandı',
			'settings.backup' => 'Yedekle',
			'settings.exportSettings' => 'Ayarları Dışa Aktar',
			'settings.exportSettingsDescription' => 'Tercihlerinizi bir dosyaya kaydedin',
			'settings.exportSettingsSuccess' => 'Ayarlar dışa aktarıldı',
			'settings.importSettings' => 'Ayarları İçe Aktar',
			'settings.importSettingsDescription' => 'Tercihleri bir dosyadan geri yükleyin',
			'settings.importSettingsConfirm' => 'Bu işlem mevcut ayarlarınızın üzerine yazacak. Devam edilsin mi?',
			'settings.importSettingsSuccess' => 'Ayarlar içe aktarıldı',
			'settings.importSettingsInvalidFile' => 'Bu dosya geçerli bir Luroka ayar dosyası değil',
			'settings.importSettingsNoUser' => 'Ayarları içe aktarmadan önce giriş yapın',
			'settings.shortcutsReset' => 'Kısayollar varsayılana sıfırlandı',
			'settings.resetShortcutsConfirm' => 'Bu, özel kısayollarınızı varsayılanlarla değiştirecektir. Devam etmek?',
			'settings.about' => 'Hakkında',
			'settings.aboutDescription' => 'Uygulama bilgileri ve lisanslar',
			'settings.updates' => 'Güncellemeler',
			'settings.updateAvailable' => 'Güncelleme Mevcut',
			'settings.checkForUpdates' => 'Güncellemeleri Kontrol Et',
			'settings.autoCheckUpdatesOnStartup' => 'Açılışta güncellemeleri otomatik kontrol et',
			'settings.autoCheckUpdatesOnStartupDescription' => 'Açılışta bir güncelleme olduğunda bildir',
			'settings.validationErrorEnterNumber' => 'Lütfen geçerli bir sayı girin',
			'settings.validationErrorDuration' => ({required Object min, required Object max, required Object unit}) => 'Süre ${min} ile ${max} ${unit} arasında olmalıdır',
			'settings.shortcutAlreadyAssigned' => ({required Object action}) => 'Kısayol zaten ${action} eylemine atanmış',
			'settings.shortcutUpdated' => ({required Object action}) => '${action} için kısayol güncellendi',
			'settings.saveFailed' => 'Değişiklikler kaydedilemedi. Tekrar deneyin.',
			'settings.autoPlayAndSkip' => 'Otomatik Oynat ve Atla',
			'settings.autoPlayNextEpisode' => 'Sonraki Bölümü Otomatik Oynat',
			'settings.autoPlayNextEpisodeDescription' => 'Bir bölüm bittiğinde sonraki bölümü otomatik başlat',
			'settings.shuffleStartsFromBeginning' => 'Karışık Oynatma Baştan Başlar',
			'settings.shuffleStartsFromBeginningDescription' => 'Karışık oynatmada her bölümü devam ettirmek yerine baştan başlat',
			'settings.playNextCountdown' => 'Sonraki Bölüm Geri Sayımı',
			'settings.playNextCountdownImmediate' => 'Hemen oynat',
			'settings.skipIntroMode' => 'Jeneriği Atla',
			'settings.skipIntroModeOffDescription' => 'Jenerikleri atlama düğmesi olmadan normal şekilde oynat',
			'settings.skipIntroModeButtonDescription' => 'Jenerik başladığında atlama düğmesi göster',
			'settings.skipIntroModeAutoDescription' => 'Jenerikleri aşağıdaki gecikmeden sonra otomatik olarak atla',
			'settings.skipCreditsMode' => 'Emeği Geçenleri Atla',
			'settings.skipCreditsModeOffDescription' => 'Emeği geçenleri atlama düğmesi olmadan normal şekilde oynat',
			'settings.skipCreditsModeButtonDescription' => 'Emeği geçenler başladığında atlama düğmesi göster',
			'settings.skipCreditsModeAutoDescription' => 'Emeği geçenleri otomatik olarak atla ve sonraki bölümü oynat',
			'settings.skipMarkerModeOff' => 'Kapalı',
			'settings.skipMarkerModeButton' => 'Düğme Göster',
			'settings.skipMarkerModeAuto' => 'Otomatik',
			'settings.forceSkipMarkerFallback' => 'Yedek İşaretçileri Zorla',
			'settings.forceSkipMarkerFallbackDescription' => 'Plex işaretçileri olsa bile kısım başlığı kalıplarını kullan',
			'settings.autoSkipDelay' => 'Otomatik Atlama Gecikmesi',
			'settings.autoSkipDelayDescription' => ({required Object seconds}) => 'Otomatik atlamadan önce ${seconds} saniye bekle',
			'settings.introPattern' => 'Jenerik İşaretçi Kalıbı',
			'settings.introPatternDescription' => 'Kısım başlıklarındaki jenerik işaretçilerini eşleştirmek için Regex kalıbı',
			'settings.creditsPattern' => 'Emeği Geçenler İşaretçi Kalıbı',
			'settings.creditsPatternDescription' => 'Kısım başlıklarındaki emeği geçenler işaretçilerini eşleştirmek için Regex kalıbı',
			'settings.invalidRegex' => 'Geçersiz düzenli ifade (Regex)',
			'settings.regex' => 'Düzenli ifade (Regex)',
			'settings.downloads' => 'İndirmeler',
			'settings.downloadLocationDescription' => 'İndirilen içeriğin nerede saklanacağını seçin',
			'settings.downloadLocationDefault' => 'Varsayılan (Uygulama Depolaması)',
			'settings.downloadLocationCustom' => 'Özel Konum',
			'settings.selectFolder' => 'Klasör Seç',
			'settings.resetToDefault' => 'Varsayılana Sıfırla',
			'settings.currentPath' => ({required Object path}) => 'Mevcut: ${path}',
			'settings.downloadLocationChanged' => 'İndirme konumu değiştirildi',
			'settings.downloadLocationReset' => 'İndirme konumu varsayılana sıfırlandı',
			'settings.downloadLocationInvalid' => 'Seçilen klasöre yazılamıyor',
			'settings.downloadLocationPickerUnavailable' => 'Klasör seçimi bu cihazda kullanılamıyor',
			'settings.downloadOnWifiOnly' => 'Yalnızca Wi-Fi üzerinden indir',
			'settings.downloadOnWifiOnlyDescription' => 'Hücresel verideyken indirmeleri engelle',
			'settings.downloadWifiScope' => 'Bu cihazdaki tüm profiller ve indirilenler için geçerlidir.',
			'settings.autoRemoveWatchedDownloads' => 'İzlenen indirmeleri otomatik kaldır',
			'settings.autoRemoveWatchedDownloadsDescription' => 'İzlenen indirmeleri otomatik olarak sil',
			'settings.cellularDownloadBlocked' => 'Hücresel veride indirmeler engellendi. Wi-Fi kullanın veya ayarı değiştirin.',
			'settings.maxVolume' => 'Maksimum Ses',
			'settings.maxVolumeDescription' => 'Kısık sesli medyalar için %100\'ün üzerinde ses yükseltmeye izin ver',
			'settings.maxVolumePercent' => ({required Object percent}) => '%${percent}',
			'settings.discordRichPresence' => 'Discord zengin durum bilgisi',
			'settings.discordRichPresenceDescription' => 'Discord\'da ne izlediğinizi gösterin',
			'settings.services' => 'Servisler',
			'settings.servicesDescription' => 'Trakt, MyAnimeList, Seerr ve daha fazlasını bağlayın',
			'settings.manageLibrariesDescription' => 'Kitaplıkları yeniden sıralayın ve gizleyin',
			'settings.companionRemoteServer' => 'Yardımcı Uzaktan Kumanda Sunucusu',
			'settings.companionRemoteServerDescription' => 'Ağınızdaki mobil cihazların bu uygulamayı kontrol etmesine izin verin',
			'settings.companionRemoteServerStartFailed' => 'Yardımcı sunucu başlatılamadı',
			'settings.companionRemoteServerStopFailed' => 'Yardımcı sunucu durdurulamadı',
			'settings.autoPip' => 'Otomatik Pencere İçinde Pencere (PiP)',
			'settings.autoPipDescription' => 'Oynatma sırasında uygulamadan çıktığınızda otomatik olarak pencere içinde pencere moduna geç',
			'settings.matchContentFrameRate' => 'İçerik Kare Hızını Eşitle',
			'settings.matchContentFrameRateDescription' => 'Ekran yenileme hızını video içeriğiyle eşitle',
			'settings.matchContentResolution' => 'İçerik çözünürlüğüne uyarla',
			'settings.matchContentResolutionDescription' => 'Ekranı videonun kendi çözünürlüğüne geçirir, böylece ölçeklendirmeyi televizyonunuz yapar. Oynatma sırasında menüler ve altyazılar da ölçeklendirilir',
			'settings.matchRefreshRate' => 'Yenileme Hızını Eşitle',
			'settings.matchRefreshRateDescription' => 'Tam ekranda ekran yenileme hızını eşitle',
			'settings.matchDynamicRange' => 'Dinamik Aralığı Eşitle',
			'settings.matchDynamicRangeDescription' => 'HDR içerik için HDR\'yi aç, ardından SDR\'ye geri dön',
			'settings.displaySwitchDelay' => 'Ekran Değiştirme Gecikmesi',
			'settings.tunneledPlayback' => 'Tünelli Oynatma',
			'settings.tunneledPlaybackDescription' => 'Video tünellemeyi kullan. HDR oynatmada siyah ekran görünüyorsa veya hareket takılıyorsa devre dışı bırakın.',
			'settings.audioPassthrough' => 'Ses Doğrudan Geçişi (Passthrough)',
			'settings.audioPassthroughDescription' => 'Dolby/DTS sesleri yeniden kodlamadan alıcınıza veya TV\'nize göndererek çevreleyen sesi korur. Ses gelmiyorsa kapatın.',
			'settings.audioPassthroughDescriptionApple' => 'Atmos dahil Dolby Digital Plus için Apple\'ın yerel Dolby çözücüsünü kullanın. DTS ve TrueHD yine çok kanallı PCM olarak oynatılır. Ses gelmiyorsa kapatın.',
			'settings.audioPassthroughDescriptionAppleSpatial' => 'Dolby Digital Plus için Atmos da dahil olmak üzere Apple\'ın yerel Dolby kod çözücüsünü kullanın. iOS, iPadOS ve tvOS 26 veya sonraki sürümlerde TrueHD Atmos ve DTS:X, uzamsal ses olarak oynatılır. Diğer DTS ve TrueHD parçaları çok kanallı PCM olarak oynatılır. Sesiniz yoksa kapatın.',
			'settings.audioPassthroughOverriddenByNormalization' => 'Ses normalleştirme açıkken kapalıdır',
			'settings.audioChannelLimit' => 'Ses Kanalları',
			'settings.audioChannelLimitDescription' => 'Hoparlörler, kulaklıklar veya her kanalı oynatamayan HDMI kurulumları için kodu çözülmüş sesi azaltın',
			'settings.audioChannelLimitOriginal' => 'Orijinal',
			'settings.audioChannelLimitOriginalDescription' => 'Parçadaki her kanalı oynat',
			'settings.audioChannelLimitSurround51' => '5,1\'e kadar',
			'settings.audioChannelLimitSurround51Description' => 'Yalnızca 5,1 PCM alan TV\'ler ve alıcılar için 7,1\'i 5,1\'e karıştırın. Geçiş etkilenmez.',
			'settings.audioChannelLimitStereo' => 'stereo',
			'settings.audioChannelLimitStereoDescription' => 'Stereo hoparlörler veya kulaklıklar için iki kanala kadar karıştırın. Geçişi kapatır.',
			'settings.downmixCenterBoost' => 'Merkez Kanal Yükseltme',
			'settings.downmixCenterBoostValue' => ({required Object db}) => '${db} dB',
			'settings.downmixCenterBoostLabel' => 'Yükseltme (dB)',
			'settings.downmixCenterBoostShort' => 'dB',
			'settings.audioDownmixNormalize' => 'Dönüştürmede Sesi Normalleştir',
			'settings.audioDownmixNormalizeDescription' => 'Ses patlamalarını önlemek için karışımı düşürün. Orijinal sesi korumak için kapatın (yüksek sesli sahnelerde bozulma yapabilir).',
			'settings.dvConversionMode' => 'Dolby Vision Dönüştürme',
			'settings.dvConversionModeDescription' => 'Dolby Vision Profile 7 dosyalarının nasıl işleneceğini seçin.',
			'settings.dvConversionAuto' => 'Otomatik',
			'settings.dvConversionNative' => 'Yerel / Devre Dışı',
			'settings.dvConversionDv81' => 'P7 → P8.1',
			'settings.dvConversionHevcStrip' => 'P7 → HEVC',
			'settings.dvConversionAutoDescription' => 'Cihaz yeteneği algılamasını ve normal geri çekilme davranışını kullan',
			'settings.dvConversionNativeDescription' => 'Yerel DV7\'yi zorla ve DV dönüştürme yeniden denemesini engelle',
			'settings.dvConversionDv81Description' => 'Dolby Vision profile 8.1\'e satır içi RPU dönüştürmeyi zorla',
			'settings.dvConversionHevcStripDescription' => 'Dolby Vision RPU/EL katmanlarını soy ve düz HEVC olarak sun',
			'settings.disableDolbyVision' => 'Dolby Vision\'ı Devre Dışı Bırak',
			'settings.disableDolbyVisionDescription' => 'Dosyada varsa Dolby Vision yerine HDR10 veya HLG katmanını oynat',
			'settings.hdrSdrConversion' => 'HDR\'den SDR\'ye Dönüştürme',
			'settings.hdrSdrConversionDescription' => 'Ekran HDR gösteremediğinde HDR videoyu neyin dönüştüreceğini seçin.',
			'settings.hdrSdrConversionAuto' => 'Otomatik',
			'settings.hdrSdrConversionAutoDescription' => 'Android 9 ve sonrasında cihaz, eski sürümlerde oynatıcı',
			'settings.hdrSdrConversionDevice' => 'Cihaz',
			'settings.hdrSdrConversionDeviceDescription' => 'Dönüştürmeyi cihazın video donanımı yapar. En hızlısı, ancak renkler cihaza bağlıdır',
			'settings.hdrSdrConversionPlayer' => 'Oynatıcı',
			'settings.hdrSdrConversionPlayerDescription' => 'Dönüştürmeyi oynatıcı yapar. Tutarlı renkler, ancak 4K düşük donanımlı TV kutularında takılabilir',
			'settings.deinterlace' => 'Deinterlacing',
			'settings.deinterlaceDescription' => 'Geçmeli videolardaki taraklanma bozukluklarını giderir (yalnızca mpv oynatıcı)',
			'settings.deinterlaceOff' => 'Kapalı',
			'settings.deinterlaceOffDescription' => 'Taramalı videoyu kodu çözülmüş olarak göster',
			'settings.deinterlaceVideo' => 'video',
			'settings.deinterlaceVideoDescription' => 'Her alanı tam çerçeveye dönüştürün. Spor, haber ve konser gibi TV için çekilen videolar için',
			'settings.deinterlaceFilm' => 'filmi',
			'settings.deinterlaceFilmDescription' => 'NTSC DVD\'lerde yaygın olarak kullanılan, 29,97 fps hızında telesineye alınan orijinal film ve animasyon karelerini geri yükleyin. Televizyondaki takılmalar için çekilen video. Canlı TV Video kullanır',
			'settings.requireProfileSelectionOnOpen' => 'Uygulama açılışında profil sor',
			'settings.requireProfileSelectionOnOpenDescription' => 'Uygulama her açıldığında profil seçimini göster',
			'settings.forceTvMode' => 'TV modunu zorla',
			'settings.forceTvModeKeepTitle' => 'TV düzeni korunsun mu?',
			'settings.forceTvModeKeepBody' => ({required Object seconds}) => 'TV düzeni uzaktan kumandalar için tasarlanmıştır. ${seconds} s\'de normal düzene dönülüyor.',
			'settings.forceTvModeKeepConfirm' => 'TV düzenini koru',
			'settings.forceTvModeReverted' => 'TV düzeni geri alındı',
			'settings.forceTvModeDescription' => 'TV düzenini zorla. Otomatik algılamayan cihazlar içindir. Yeniden başlatma gerektirir.',
			'settings.classicDesktopLayout' => 'Klasik masaüstü düzeni',
			'settings.classicDesktopLayoutDescription' => 'TV düzeni yerine kenar gezinmeli masaüstü düzenini kullanın',
			'settings.startInFullscreen' => 'Tam ekranda başlat',
			'settings.startInFullscreenDescription' => 'Luroka\'yi açılışta tam ekran modunda aç',
			'settings.exitFullscreenOnPlayerClose' => 'Oynatıcı kapandığında tam ekrandan çık',
			'settings.exitFullscreenOnPlayerCloseDescription' => 'Video oynatıcıyı kapatırken otomatik olarak tam ekrandan çık',
			'settings.autoHidePerformanceOverlay' => 'Performans Katmanını Otomatik Gizle',
			'settings.autoHidePerformanceOverlayDescription' => 'Performans katmanını oynatma kontrolleriyle birlikte soluklaştır',
			'settings.showNavBarLabels' => 'Gezinme Çubuğu Etiketlerini Göster',
			'settings.showNavBarLabelsDescription' => 'Gezinme çubuğu simgelerinin altında metin etiketlerini göster',
			'settings.startupSection' => 'Başlangıç Bölümü',
			'settings.showExploreTab' => 'Keşfet sekmesini göster',
			'settings.showExploreTabDescription' => 'Plex Keşfet ve bağlı takip hizmetlerinden gelen içeriklerle Keşfet sekmesini göster',
			'settings.liveTvDefaultFavorites' => 'Canlı TV\'de Favorileri Varsayılan Yap',
			'settings.liveTvDefaultFavoritesDescription' => 'Canlı TV açıldığında yalnızca favori kanalları göster',
			'settings.general' => 'Genel',
			'settings.generalDescription' => 'Dil, başlangıç ve pencere davranışı',
			'settings.languageAndRegion' => 'Dil ve Bölge',
			'settings.startup' => 'Başlangıç',
			'settings.display' => 'Ekran',
			'settings.libraryAndCards' => 'Kitaplık ve Kartlar',
			'settings.homeScreen' => 'Ana Ekran',
			'settings.navigation' => 'Gezinme',
			'settings.window' => 'Pencere',
			'settings.liveTv' => 'Canlı TV',
			'settings.player' => 'Oynatıcı',
			'settings.videoAndDisplay' => 'Video ve Ekran',
			'settings.audio' => 'Ses',
			'settings.quality' => 'Kalite',
			'settings.subtitles' => 'Altyazılar',
			'settings.seekAndTiming' => 'Sarılma ve Zamanlama',
			'settings.behavior' => 'Davranış',
			'settings.gestures' => 'Hareketler',
			'settings.gestureBrightnessSwipe' => 'Parlaklık Kaydırması',
			'settings.gestureBrightnessSwipeDescription' => 'Parlaklığı ayarlamak için sol kenarda yukarı veya aşağı kaydırın',
			'settings.gestureVolumeSwipe' => 'Ses Kaydırması',
			'settings.gestureVolumeSwipeDescription' => 'Sesi ayarlamak için sağ kenarda yukarı veya aşağı kaydırın',
			'settings.gesturePinchToZoom' => 'Kıstırarak Yakınlaştır',
			'settings.gesturePinchToZoomDescription' => 'Yakınlaştırmak veya uzaklaştırmak için videoyu kıstırın',
			'settings.rememberBrightnessLevel' => 'Parlaklık Seviyesini Hatırla',
			'settings.rememberBrightnessLevelDescription' => 'Oynatmayı son kaydırmayla ayarlanan parlaklıkta başlat',
			'settings.controls' => 'Kontroller',
			'settings.rememberPlayerChanges' => 'Oynatıcı değişikliklerini hatırla',
			'settings.rememberPlayerChangesDescription' => 'Oynatma sırasında yapılan değişikliklerin kaydedilip yeniden uygulanacağı yer',
			'settings.scopePlaybackSpeed' => 'Oynatma hızı',
			'settings.scopeShaderPreset' => 'Gölgelendirici ön ayarı',
			'settings.scopeAspectRatio' => 'En-boy oranı',
			'settings.scopeSyncOffsets' => 'Ses ve altyazı senkronizasyonu',
			'settings.playerScopeOff' => 'Kaydetme',
			'settings.playerScopeGlobal' => 'Her yerde',
			'settings.playerScopeLibrary' => 'Kitaplık başına',
			'settings.playerScopeTitle' => 'Dizi veya film başına',
			'settings.exportDialogTitle' => 'Luroka ayarlarını dışa aktar',
			'settings.velvetHourTheme' => 'Kadife Saat',
			'settings.backdropBrightness' => 'Arka plan parlaklığı',
			'settings.backdropBrightnessDescription' => 'Ana sayfa ve içerik görselleri üzerindeki gölgeyi ayarlayın. Varsayılan değer %100’dür.',
			'settings.showEarlyNextEpisode' => 'Bölüm bitmeden sonraki bölümü göster',
			'settings.showEarlyNextEpisodeDescription' => 'Sonraki bölümü jenerik sırasında veya son 30 saniyede göster.',
			'themeEditor.builtIn' => 'Yerleşik',
			'themeEditor.presets' => 'Ön ayarlar',
			'themeEditor.custom' => 'Özel',
			'themeEditor.customEmpty' => 'Henüz oluşturulmadı',
			'themeEditor.editCustom' => 'Özel temayı düzenle',
			'themeEditor.editCustomDescription' => 'Her rengi kendiniz seçin',
			'themeEditor.locked' => 'Destekçiyle Kilidini Aç',
			'themeEditor.savedLocked' => 'Kaydedildi — Destekçiyle birlikte açılır',
			'themeEditor.title' => 'Özel Tema',
			'themeEditor.startFrom' => 'Şundan başla:',
			'themeEditor.startFromDescription' => 'Başka bir temadaki tüm renkleri kopyala',
			'themeEditor.colors' => 'Renkler',
			'themeEditor.preview' => 'Önizleme',
			'themeEditor.slots.bg' => 'Arka plan',
			'themeEditor.slots.surface' => 'Yüzey',
			'themeEditor.slots.outline' => 'Taslak',
			'themeEditor.slots.text' => 'Metin',
			'themeEditor.slots.textMuted' => 'İkincil metin',
			'themeEditor.slots.accent' => 'Aksan',
			'themeEditor.opacity' => 'Opaklık',
			'themeEditor.hexHint' => '#RRGGBB veya #AARRGGBB',
			'themeEditor.fromOtherThemes' => 'Diğer temalardan',
			'themeEditor.swatchLabel' => ({required Object theme, required Object color}) => '${theme} ${color}',
			'themeEditor.contrast.textOnBg' => 'Arka plandaki metin',
			'themeEditor.contrast.textOnSurface' => 'Yüzeydeki metin',
			'themeEditor.contrast.textMutedOnBg' => 'Arka planda ikincil metin',
			'themeEditor.contrast.textMutedOnSurface' => 'Yüzeydeki ikincil metin',
			'themeEditor.contrast.accentOnBg' => 'Arka planda vurgu',
			'themeEditor.contrast.accentOnSurface' => 'Yüzeydeki vurgu',
			'themeEditor.contrast.labelOnAccent' => 'Vurgulu düğme etiketi',
			'themeEditor.lowContrast' => ({required Object pair, required Object ratio, required Object minimum}) => '${pair}: ${ratio}:1, önerilen ${minimum}:1\'in altında',
			'themeEditor.discardTitle' => 'Değişiklikler silinsin mi?',
			'themeEditor.discardMessage' => 'Kaydedilmemiş renk değişiklikleriniz kaybolacak.',
			'themeEditor.discard' => 'At',
			'themeEditor.previewCardTitle' => ({required Object number}) => 'Bölüm ${number}',
			'themeEditor.previewCardSubtitle' => ({required Object minutes}) => '${minutes} dakika kaldı',
			'themeEditor.previewSwitch' => 'Otomatik oynatma',
			'themeEditor.previewMutedText' => 'İkincil metin şu şekilde okunur',
			'seriesBrowser.oneEpisode' => '1 bölüm',
			'seriesBrowser.watchedCount' => ({required Object count}) => '${count} izledi',
			'seriesBrowser.episodeCount' => ({required Object count}) => '${count} bölümleri',
			'seriesBrowser.episodesFor' => ({required Object season}) => '${season} · Bölümler',
			'seriesBrowser.enterHint' => 'Seçin: açık sezon · ↓: bölümler',
			'titlePage.genre' => 'Tür',
			'titlePage.remaining' => ({required Object time}) => '${time} kaldı',
			'titlePage.continueEpisode' => ({required Object season, required Object episode}) => 'devam et S${season} E${episode}',
			'titlePage.watchlist' => 'İzleme listesi',
			'titlePage.more' => 'Daha Fazla',
			'tvMenus.appearanceDescription' => 'Tema, ekran kenar boşlukları ve posterler',
			'lurokaPlayer.title' => 'Oynatıcı ayarları',
			'lurokaPlayer.watch' => 'İzle',
			'lurokaPlayer.watchDescription' => 'Hızı ayarlayın, yavaşlayın ve sonra ne oynanacağına karar verin.',
			'lurokaPlayer.picture' => 'Resim ayarları',
			'lurokaPlayer.pictureDescription' => 'Yakınlaştırma, HDR ve video işleme',
			'lurokaPlayer.sound' => 'Ses ve altyazılar',
			'lurokaPlayer.audioSettings' => 'Ses ayarları',
			'lurokaPlayer.soundDescription' => 'Zamanlama, ses seviyesi ve ses çıkışı',
			'lurokaPlayer.chooseTracks' => 'Dilleri ve altyazı parçalarını seçin',
			'lurokaPlayer.tools' => 'Gelişmiş',
			'lurokaPlayer.toolsDescription' => 'Oynatma bilgileri ve teşhisler',
			'lurokaPlayer.preferences' => 'Oynatma tercihleri',
			'lurokaPlayer.preferencesDescription' => 'Sizin sinemanız, varsayılanlarınız. Ses ve altyazılarla başlayın, ardından akışa ve ekranınıza ince ayar yapın.',
			'lurokaPlayer.streamPreferences' => 'Akış kalitesi',
			'lurokaPlayer.displayPreferences' => 'Ekran',
			'lurokaPlayer.enginePreferences' => 'Gelişmiş oynatıcı seçenekleri',
			'lurokaPlayer.seekPreferences' => 'Aranıyor',
			'lurokaPlayer.watchPreferences' => 'Otomatik oynatma ve atlama',
			'lurokaPlayer.rememberPreferences' => 'Tercihleri hatırla',
			'lurokaSettings.quickSetup' => 'Hızlı kurulum',
			'lurokaSettings.quickSetupDescription' => 'Temel bilgilerle başlayın: TV\'de daha sorunsuz gezinme, rahat ekran yerleşimi, Ana sayfa düzeniniz ve oynatma tercihleri.',
			'lurokaSettings.experience' => 'Deneyiminiz',
			'lurokaSettings.experienceDescription' => 'Luroka\'nun kendinizi iyi hissetmesini sağlayın: görünüm, diller, oynatma, kitaplıklar ve ekran süresi.',
			'lurokaSettings.remoteHint' => '↑ ↓ Kategorilere göz atın · → / Açık seçenekleri seçin · ← Kategorilere geri dönün',
			'playerChrome.browse' => 'Bölümler ve sıra',
			'playerChrome.backToPlayback' => 'Oynatmaya geri dön',
			'playerChrome.nowPlaying' => 'ŞİMDİ OYNANIYOR',
			'playerChrome.options' => 'OYUNCU SEÇENEKLERİ',
			'tvLayout.screenMargins' => 'TV ekranı kenar boşlukları',
			'tvLayout.screenMarginsDescription' => 'TV\'niz resmin bir kısmını kesiyorsa uygulamanın kenarlarını küçültün',
			'tvLayout.screenMarginsDefault' => '%0 (varsayılan)',
			'studios.exploreStudio' => ({required Object name}) => '${name} içeriklerini keşfet',
			'studios.browseStudio' => 'Stüdyoya göz at',
			'studios.checkingCopies' => 'Diğer kitaplıklar kontrol ediliyor... Dilediğiniz zaman bilinen bir kopyayı seçin.',
			'studios.incompleteCopies' => 'Bazı kütüphaneler kontrol edilemedi. Bilinen bir kopyayı seçin veya iptal edip yeniden deneyin.',
			'studios.partialFavorites' => 'Bazı favoriler yüklenemedi. Yeniden denemek için Yenile\'yi seçin.',
			'studios.copyLookupFailedTitle' => 'Tüm kopyalar kontrol edilemedi',
			'studios.copyLookupFailedMessage' => 'Bazı kütüphaneler yanıt vermedi. Halihazırda bulunan kopyalardan birini açabilir veya iptal edip tekrar deneyebilirsiniz.',
			'studios.openKnownCopies' => 'Bilinen kopyaları göster',
			'studios.browseAll' => 'Tümüne göz at',
			'studios.titleCount' => ({required Object count}) => '${count} başlıkları',
			'studios.topRated' => 'En çok oy alan',
			'studios.mostWatched' => 'Kütüphanenizde en çok izlenenler',
			'studios.collection' => 'STÜDYO KOLEKSİYONU',
			'studios.loadedTitles' => ({required Object count}) => '${count} başlıkları yüklendi',
			'studios.sort' => 'Başlıkları sırala',
			'studios.sortTitleAscending' => 'Başlık A’dan Z’ye',
			'studios.sortTitleDescending' => 'Başlık Z-A',
			'studios.sortNewest' => 'En yeni sürüm',
			'studios.sortOldest' => 'En eski sürüm',
			'studios.sortAdded' => 'Son eklenen',
			'studios.sortEpisodeAdded' => 'Son eklenen bölüm',
			'studios.sortRating' => 'En yüksek puan',
			'studios.title' => 'Studio\'ya göre göz at',
			'studios.all' => 'Hepsi',
			'studios.movies' => 'Filmler',
			'studios.shows' => 'TV Programları',
			'studios.loadMore' => 'Daha fazla başlık yükle',
			'studios.empty' => 'Şu anda görünen kitaplıklarınızda eşleşen başlık yok.',
			'studios.retry' => 'Daha fazla başlık yüklenemedi; yeniden denemek için seçin',
			'studios.description' => 'Kitaplıklarınızdaki bu stüdyodaki filmleri ve şovları keşfedin.',
			'dashboard.previousFeature' => 'Önceki öne çıkan başlık',
			'dashboard.nextFeature' => 'Sonraki öne çıkan başlık',
			'dashboard.cinemaHome' => 'ANA SAYFA',
			'dashboard.episodeFallback' => 'TV bölümü',
			'dashboard.timeLeft' => ({required Object minutes}) => '${minutes} dakika kaldı',
			'dashboard.timeLeftHours' => ({required Object hours, required Object minutes}) => '${hours} sa ${minutes} dk kaldı',
			'dashboard.spoilerHidden' => 'Bölüm ayrıntıları spoiler tercihinize göre gizlenmiştir.',
			'dashboard.synopsisUnavailable' => 'Bu başlık hakkında daha fazlasını görmek için Ayrıntılar\'ı açın.',
			'dashboard.yourSpace' => 'SİZİN ALANINIZ',
			'dashboard.title' => 'Senin sineman.',
			'dashboard.subtitle' => 'Bir hikaye seçin veya bir sonrakini bulun.',
			'dashboard.featured' => 'LUROKA\'NIN SEÇİMİ',
			'dashboard.jumpBackIn' => 'İzlemeye devam et',
			'dashboard.episodeLabel' => ({required Object season, required Object episode}) => 'S${season} · E${episode}',
			'dashboard.anotherPick' => 'Başka bir seçim',
			'dashboard.exploreSeries' => 'Seriyi keşfedin',
			'dashboard.showFeatured' => 'Ana Sayfa Gündemi',
			'dashboard.showFeaturedDescription' => 'Öne çıkan filmleri ve programları Ana Sayfanın üst kısmında gösterin.',
			'lurokaCatalog.aboutPerson' => 'mercek altında',
			'lurokaCatalog.biographyUnavailable' => 'Bu sunucuda biyografi mevcut değil.',
			'lurokaCatalog.filmography' => 'Kitaplıklarınızdaki filmler ve programlar',
			'lurokaCatalog.recommended' => 'Önerilenler',
			'lurokaCatalog.browse' => 'Tüm başlıklar',
			'lurokaCatalog.collections' => 'Koleksiyonlar',
			'lurokaCatalog.browseHint' => 'Kataloğunuzu keşfedin. Seçimi filtreler ve sıralamayla şekillendirin.',
			'lurokaCatalog.recommendedHint' => 'Bir sonraki hikayenizi bulun',
			'lurokaCatalog.details' => 'Hikayenin arkasında',
			'referenceDetails.oneEpisodeLeft' => '1 bölüm kaldı',
			'referenceDetails.playAll' => 'Tümünü oynat',
			'referenceDetails.present' => 'Mevcut',
			'referenceDetails.continuing' => 'Devam ediyor',
			'referenceDetails.upNext' => 'Sıradaki',
			'referenceDetails.episodesLeft' => ({required Object count}) => '${count} kalan bölümler',
			'lurokaThemes.patina' => 'Patina',
			'lurokaThemes.afterimage' => 'Ardıl görüntü',
			'lurokaThemes.letterpress' => 'Tipo baskı',
			'lurokaThemes.title' => 'Luroka sinema paletleri',
			'lurokaThemes.coral' => 'Mercan',
			'lurokaThemes.ocean' => 'Okyanus',
			'lurokaThemes.jade' => 'Yeşim',
			'lurokaThemes.amethyst' => 'Ametist',
			'lurokaThemes.silverScreen' => 'Gümüş perde',
			'lurokaThemes.blackCherry' => 'Kara kiraz',
			'lurokaThemes.darkThemes' => 'Hava karardıktan sonra',
			'lurokaThemes.lightThemes' => 'Gün ışığı',
			'lurokaThemes.moreThemes' => 'Daha fazla tema',
			'lurokaThemes.moreThemesDescription' => 'Ek paletlere ve özel renklere göz atın',
			'lurokaThemes.obsidian' => 'Obsidyen',
			'lurokaThemes.nocturne' => 'Gece',
			'lurokaThemes.burgundy' => 'Burgundy',
			'lurokaThemes.slate' => 'Arduvaz',
			'lurokaThemes.espresso' => 'Espresso',
			'lurokaThemes.pearl' => 'İnci',
			'lurokaThemes.linen' => 'Keten',
			'lurokaThemes.sunrise' => 'Gündoğumu',
			'lurokaThemes.coastal' => 'Kıyı',
			'lurokaThemes.latte' => 'Latte',
			'lurokaThemes.sage' => 'Adaçayı',
			'lurokaThemes.lavender' => 'Lavanta',
			'customPerformance.title' => 'Performans ve efektler',
			'customPerformance.fireStickMode' => 'Düşük güçlü cihaz modu',
			'customPerformance.description' => 'Azaltılmış efektler, statik arka planlar, 720p ile sınırlandırılmış çizimler ve 40 MiB görüntü önbelleği kullanın. Etkinleştirildiğinde bu, Görsel efektleri geçersiz kılar; bunu kapatmak Görsel efekt tercihinizi geri yükler.',
			'customPerformance.detailsTitle' => 'Performans ayrıntıları',
			'customPerformance.details' => 'Aktif efektler, görüntü önbellek sınırı ve tarama performansı ölçümleri',
			'customPerformance.effectsTier' => 'Aktif efekt katmanı',
			'customPerformance.imageCache' => 'Görüntü önbellek sınırı',
			'customPerformance.measurement' => 'Ölçüme göz atılıyor',
			'customPerformance.measureInstructions' => '20 saniyelik bir örnek başlatın, Ana Sayfa\'ya dönün ve uzaktan kumandayı kullanarak göz atın. Sonuçları görmek için buraya dönün. Karşılaştırmak için aynı işlemleri mod açık ve kapalıyken tekrarlayın. Bu, video kod çözücü performansını değil, Flutter UI çalışmasını ölçer.',
			'customPerformance.startSample' => '20 saniyelik örneği başlat',
			'customPerformance.stopSample' => 'Örneği şimdi bitir',
			'customPerformance.sampling' => 'Örnekleme — Ana sayfaya dönün ve göz atın. Sonuçlar burada tutulacaktır.',
			'customPerformance.frames' => 'Örneklenen kareler',
			'customPerformance.slowFrames' => 'Bütçeyi aşan çerçeveler',
			'customPerformance.buildP95' => 'Kullanıcı arayüzü oluşturma süresi (95. yüzdelik dilim)',
			'customPerformance.rasterP95' => 'Tarama süresi (95. yüzdelik dilim)',
			'customPerformance.frameBudget' => 'Kare başına bütçe',
			'customPerformance.processMemory' => 'Örnek sonunda uygulama işlem belleği',
			'customPerformance.noFrames' => 'İşlenmiş kareler yakalanmadı. Başka bir örnek başlatın ve uygulamaya göz atın.',
			'homeLayout.upcomingRestoreHint' => 'Diziyi daha sonra Ana Sayfayı Kişiselleştir bölümünden geri getirebilirsiniz.',
			'homeLayout.hideUpcoming' => 'Yaklaşan bölümlerden gizle',
			'homeLayout.hiddenUpcoming' => 'Yaklaşan bölümlerden gizlenen diziler',
			'homeLayout.noHiddenUpcoming' => 'Gizlenen dizi yok',
			'homeLayout.manageStudios' => 'Stüdyoları seçin ve sipariş edin',
			'homeLayout.manageStudiosDescription' => 'Bu profil için hangi stüdyoların görüneceğini seçin ve sırasını düzenleyin.',
			'homeLayout.studioUnavailable' => 'Ana Sayfa\'da yalnızca seçtiğiniz kitaplıklarda bulunan stüdyolar görünür.',
			'homeLayout.showAllStudios' => 'Tüm stüdyoları göster',
			'homeLayout.hideAllStudios' => 'Tüm stüdyoları gizle',
			'homeLayout.reorderStudio' => 'Stüdyo sırasını değiştir',
			'homeLayout.tvSpotlightStyle' => 'Vitrin stili',
			'homeLayout.immersiveCinema' => 'Sürükleyici sinema',
			'homeLayout.livingSpotlight' => 'Canlı vitrin',
			'homeLayout.landscapeCards' => 'Yatay',
			'homeLayout.posterCards' => 'Afişler',
			'homeLayout.episodeThumbnails' => 'İzlemeye Devam Et bölümündeki bölüm görüntüleri',
			'homeLayout.episodeThumbnailsDescription' => 'İzlemeye Devam Et ve Sıradaki\'de dizi veya sezon posterleri yerine bölüm görsellerini gösterin.',
			'homeLayout.spotlightSource' => 'Öne çıkan içerik kaynağı',
			'homeLayout.spotlightSourceDescription' => 'Sizin İçin seçeneği, favoriler ve kitaplık başlıklarıyla birlikte bu profilin bu cihazdaki görüntüleme etkinliğini kullanır.',
			'homeLayout.spotlightForYou' => 'Senin için',
			'homeLayout.spotlightForYouDescription' => 'Bu profilin bu cihazdaki görüntüleme etkinliğini kullanarak izlediklerinizin, favorilerinizin, yeni eklenenlerin ve trendlerin bir karışımı.',
			'homeLayout.spotlightTrending' => 'Trend olan',
			'homeLayout.spotlightTrendingDescription' => 'Kitaplıklarınızdaki popüler filmler ve programlar.',
			'homeLayout.spotlightContinue' => 'İzlemeye Devam Et',
			'homeLayout.spotlightContinueDescription' => 'Başladığınız başlıklar ve devam edebileceğiniz bölümler.',
			'homeLayout.spotlightFavorites' => 'Favorilerinizden',
			'homeLayout.spotlightInspired' => 'İzlemenizden ilham aldık',
			'homeLayout.spotlightNextUp' => 'Sonraki',
			'homeLayout.title' => 'Ana Sayfayı Kişiselleştir',
			'homeLayout.description' => 'Bu profilin satır sırasını ve görünürlüğünü seçin. Taşımak veya gizlemek için bir satırı seçin.',
			'homeLayout.rows' => 'Ana satırlar',
			'homeLayout.progressLayout' => 'İzlemeye Devam Edin ve Sıradakine Geçin',
			'homeLayout.progressCombined' => 'Tek sıra halinde birleştirildi',
			'homeLayout.progressSeparate' => 'Ayrı satırlar',
			'homeLayout.progressDescription' => 'Sunucu tarafından desteklendiğinde Sonraki Sırayı ayırın. Diğer sunucular bir arada kalır.',
			'homeLayout.visible' => 'Görünür',
			'homeLayout.hidden' => 'Gizli',
			'homeLayout.showRow' => 'Satırı göster',
			'homeLayout.hideRow' => 'Satırı gizle',
			'homeLayout.moveUp' => 'Yukarı taşı',
			'homeLayout.moveRow' => 'Satırı taşı',
			'homeLayout.moveToTop' => 'En üste taşı',
			'homeLayout.moveToBottom' => 'En alta taşı',
			'homeLayout.undo' => 'Geri al',
			'homeLayout.serverArt' => 'Sunucu görsellerini tercih et',
			'homeLayout.minimal' => 'Sade',
			'homeLayout.addRow' => 'Satır ekle',
			'homeLayout.cardStyle' => 'Kart stili',
			'homeLayout.rowSearch' => 'Satır ara',
			'homeLayout.progressHelp' => 'İzlemeye Devam Et, yarım kalan filmleri ve bölümleri gösterir. Sıradaki ise dizinin bir sonraki bölümünü gösterir. Birlikte veya iki ayrı satırda gösterin.',
			'homeLayout.windowDays' => ({required Object count}) => '${count} gün',
			'homeLayout.moveDown' => 'Aşağı taşı',
			'homeLayout.pinnedCollections' => 'Sabitlenmiş koleksiyonlar',
			'homeLayout.pinInstructions' => 'Bir koleksiyonun menüsünü açın ve Ana Sayfaya Pin seçeneğini seçin. Kısayolunu kaldırmak için burada sabitlenmiş bir koleksiyon seçin.',
			'homeLayout.pinCollection' => 'Pin\'dan Ana Sayfaya',
			'homeLayout.unpinCollection' => 'Ana Sayfadaki sabitlemeyi kaldır',
			'homeLayout.reset' => 'Varsayılan satırları geri yükle',
			'homeLayout.resetDescription' => 'Orijinal satır sırası geri yüklensin ve bu profilin tüm satırları gösterilsin mi? Sabitlenen koleksiyonlarınız saklanacaktır.',
			'homeLayout.saveFailed' => 'Ev düzeniniz kaydedilemedi. Lütfen tekrar deneyin.',
			'homeLayout.emptyHint' => 'Satırlar gizlenmiş olabilir. Bunları tekrar göstermek için Kişiselleştir Ana Sayfası\'nı açın.',
			'homeLayout.upcomingEpisodes' => 'Yaklaşan bölümler',
			'homeLayout.upcomingFavorites' => 'Favoriler',
			_ => null,
		} ?? switch (path) {
			'homeLayout.upcomingWatched' => 'Daha önce izlenenler',
			'homeLayout.upcomingBoth' => 'Favoriler ve daha önce izlenenler',
			'homeLayout.upcomingWatchedFavorites' => 'İzleme ilerlemesi olan favoriler',
			'homeLayout.upcomingAll' => 'Tüm diziler',
			'homeLayout.upcomingOff' => 'Kapalı',
			'homeLayout.airDate' => ({required Object date}) => 'Yayın tarihi: ${date}',
			'homeLayout.upcomingHint' => 'Yaklaşan yayın tarihleri yalnızca bu satır etkinken arka planda kontrol edilir. Sonuçlar sınırlıdır ve sunucunuzda henüz bulunmayabilir.',
			'screenTime.title' => 'Ekran Süresi',
			'screenTime.description' => 'Bu profilde video izlerken harcanan süreyi görün',
			'screenTime.today' => 'Bugün',
			'screenTime.thisWeek' => 'Bu Hafta',
			'screenTime.thisMonth' => 'Bu Ay',
			'screenTime.lessThanMinute' => '< 1 dakika',
			'screenTime.minutes' => ({required Object count}) => '${count} dk.',
			'screenTime.hours' => ({required Object count}) => '${count} saat',
			'screenTime.hoursMinutes' => ({required Object hours, required Object minutes}) => '${hours} saat ${minutes} dk.',
			'activityStats.title' => 'İstatistikleri görüntüleme',
			'activityStats.period' => 'Dönem',
			'activityStats.last7Days' => '7 gün',
			'activityStats.last30Days' => '30 gün',
			'activityStats.last90Days' => '90 gün',
			'activityStats.thisYear' => 'Yıl',
			'activityStats.allTime' => 'Hepsi',
			'activityStats.heroAllTime' => 'Tüm zamanlar',
			'activityStats.heroDailyAverage' => 'Günlük ortalama',
			'activityStats.consistency' => 'Tutarlılık',
			'activityStats.currentStreak' => 'Mevcut seri',
			'activityStats.dayCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n, one: '${n} gün', other: '${n} gün', ), 
			'activityStats.longestStreak' => 'En uzun seri',
			'activityStats.bestDay' => 'En iyi gün',
			'activityStats.bestWeek' => 'En iyi hafta',
			'activityStats.trendTitle' => 'İzlenme süresi',
			'activityStats.trendToday' => 'Bugün',
			'activityStats.gapDetail' => ({required Object stat, required Object range}) => '${stat}, ${range} üzerinde',
			'activityStats.patternsTitle' => 'Desenleriniz',
			'activityStats.mostlyKind' => ({required Object kind}) => 'Çoğunlukla ${kind}',
			'activityStats.weekdayTitle' => 'Hafta içi',
			'activityStats.hoursTitle' => 'Günün saatine göre',
			'activityStats.amLabel' => 'AM',
			'activityStats.pmLabel' => 'PM',
			'activityStats.kindsTitle' => 'Kategoriye göre',
			'activityStats.kindMovie' => 'Filmler',
			'activityStats.kindTv' => 'televizyon',
			'activityStats.kindLiveTv' => 'Canlı TV',
			'activityStats.kindMusic' => 'Müzik',
			'activityStats.kindOther' => 'Diğer',
			'activityStats.topTitlesTitle' => 'En çok izlenenler',
			'activityStats.sessionsTitle' => 'Son oturumlar',
			'activityStats.recentViewingTitle' => 'Son görüntüleme',
			'activityStats.recentViewingHint' => 'Seçilen dönemde izlenen toplam süre. Tarihler en son görüntülemeyi gösterir.',
			'activityStats.showMore' => 'Daha fazlasını göster',
			'activityStats.sessionNoTitle' => 'Tanımlanamayan oynatma',
			'activityStats.emptyTitle' => 'Henüz burada hiçbir şey yok',
			'activityStats.emptyBody' => 'Bir şey izleyin ve istatistikleriniz burada artacaktır.',
			'activityStats.noDataInPeriod' => 'Bu dönemde hiçbir oynatma kaydedilmedi.',
			'activityStats.patternsTab' => 'İzleme alışkanlıkları',
			'activityStats.moviesFilter' => 'Filmler',
			'activityStats.episodesFilter' => 'Bölümler',
			'activityStats.datesFilter' => 'Tarihler',
			'activityStats.titlesPlayed' => ({required Object count}) => '${count} içerik oynatıldı · bölümler ayrı sayılır',
			'activityStats.previousPeriod' => 'Önceki dönem',
			'activityStats.lifetimeSummary' => ({required Object total, required Object average}) => 'Tüm zamanlar: ${total} · Günlük ortalama: ${average}',
			'activityStats.dailyAverage' => 'Günlük ortalama',
			'activityStats.allKinds' => 'Tümü',
			'activityStats.titlesPlayedLabel' => 'Oynatılan içerikler',
			'activityStats.ledgerScope' => 'Etkinlik, bu profilin yerel Luroka oynatma kayıtlarından alınır. Sunucu izleme geçmişi ve diğer uygulamalardaki oynatmalar dahil değildir.',
			'activityStats.chartScale' => ({required Object duration}) => 'Ölçek: 0 – ${duration}',
			'activityStats.gettingStarted' => 'Etkinlik henüz başlıyor. İzleme alışkanlıkları birkaç etkin günün ardından görünecek.',
			'activityStats.history' => 'Geçmiş',
			'activityStats.insufficientHistory' => 'Yeterli geçmiş yok',
			'activityStats.monthlyRecap' => 'Aylık özet',
			'activityStats.noMatches' => 'Bu filtrelerle eşleşen izleme yok.',
			'activityStats.activeDays' => 'Etkin günler',
			'activityStats.measurementHint' => 'Süre, tamamlanan içerikleri değil kaydedilen oynatmayı yansıtır.',
			'activityStats.historyError' => 'Geçmiş yüklenemedi. Lütfen tekrar deneyin.',
			'activityStats.watchedPeriod' => 'Bu dönemde izlenen',
			'activityStats.monthWatched' => ({required Object duration}) => 'Bu ay ${duration} izlendi',
			'activityStats.drillDown' => 'Bu tarihlerin etkinliğini görüntüle',
			'activityStats.searchHistory' => 'İzleme geçmişinde ara',
			'activityStats.clearDates' => 'Tarihleri temizle',
			'activityStats.playedHint' => 'Bölümler ayrı sayılır. Oynatma süresi tamamlanma anlamına gelmez.',
			'activityStats.allHistory' => 'Tüm geçmişi görüntüle',
			'activityStats.overview' => 'Genel bakış',
			'search.bestMatch' => 'En iyi eşleşme',
			'search.voice' => 'Sesli arama',
			'search.hint' => 'Film, dizi, müzik ara...',
			'search.tryDifferentTerm' => 'Farklı bir arama terimi deneyin',
			'search.searchYourMedia' => 'Medyanızda arayın',
			'search.enterTitleActorOrKeyword' => 'Başlık, oyuncu veya anahtar kelime girin',
			'search.people' => 'İnsanlar',
			'search.recentSearches' => 'Son aramalar',
			'search.clearHistory' => 'Geçmişi temizle',
			'hotkeys.setShortcutFor' => ({required Object actionName}) => '${actionName} için Kısayol Ayarla',
			'hotkeys.clearShortcut' => 'Kısayolu temizle',
			'hotkeys.noShortcutSet' => 'Kısayol ayarlanmadı',
			'hotkeys.currentShortcut' => 'Mevcut kısayol:',
			'hotkeys.pressToRecord' => 'Kısayol kaydetmek için seçin',
			'hotkeys.recordingShortcut' => 'Şimdi kısayol tuşuna basın',
			'hotkeys.actions.playPause' => 'Oynat/Duraklat',
			'hotkeys.actions.volumeUp' => 'Sesi Yükselt',
			'hotkeys.actions.volumeDown' => 'Sesi Kıs',
			'hotkeys.actions.seekForward' => ({required Object seconds}) => 'İleri Sar (${seconds}s)',
			'hotkeys.actions.seekBackward' => ({required Object seconds}) => 'Geri Sar (${seconds}s)',
			'hotkeys.actions.fullscreenToggle' => 'Tam Ekranı Aç/Kapat',
			'hotkeys.actions.muteToggle' => 'Sesi Aç/Kapat',
			'hotkeys.actions.subtitleToggle' => 'Altyazıyı Aç/Kapat',
			'hotkeys.actions.audioTrackNext' => 'Sonraki Ses Parçası',
			'hotkeys.actions.subtitleTrackNext' => 'Sonraki Altyazı Parçası',
			'hotkeys.actions.chapterNext' => 'Sonraki Kısım',
			'hotkeys.actions.chapterPrevious' => 'Önceki Kısım',
			'hotkeys.actions.episodeNext' => 'Sonraki Bölüm',
			'hotkeys.actions.episodePrevious' => 'Önceki Bölüm',
			'hotkeys.actions.speedIncrease' => 'Hızı Artır',
			'hotkeys.actions.speedDecrease' => 'Hızı Azalt',
			'hotkeys.actions.speedReset' => 'Hızı Sıfırla',
			'hotkeys.actions.zoomIn' => 'Yakınlaştır',
			'hotkeys.actions.zoomOut' => 'Uzaklaştır',
			'hotkeys.actions.zoomReset' => 'Yakınlaştırmayı Sıfırla',
			'hotkeys.actions.subSeekNext' => 'Sonraki Altyazıya Sar',
			'hotkeys.actions.subSeekPrev' => 'Önceki Altyazıya Sar',
			'hotkeys.actions.shaderToggle' => 'Gölgelendiricileri Aç/Kapat',
			'hotkeys.actions.skipMarker' => 'Jenerik/Emeği Geçenleri Atla',
			'hotkeys.actions.screenshot' => 'Ekran Görüntüsü Al',
			'fileInfo.title' => 'Dosya Bilgisi',
			'fileInfo.overview' => 'Genel Bakış',
			'fileInfo.video' => 'Video',
			'fileInfo.audio' => 'Ses',
			'fileInfo.subtitles' => 'Altyazılar',
			'fileInfo.images' => 'Gömülü Görseller',
			'fileInfo.dataStreams' => 'Veri Akışları',
			'fileInfo.lyrics' => 'Şarkı Sözleri',
			'fileInfo.file' => 'Dosya',
			'fileInfo.attachments' => 'Ekler',
			'fileInfo.delivery' => 'Teslimat',
			'fileInfo.versionCounter' => ({required Object index, required Object count}) => 'Sürüm ${index} / ${count}',
			'fileInfo.fileCounter' => ({required Object index, required Object count}) => 'Dosya ${index} / ${count}',
			'fileInfo.noStreams' => 'Sunucu bu dosya için hiçbir akış bildirmedi.',
			'fileInfo.copyPath' => 'Yolu Kopyala',
			'fileInfo.pathCopied' => 'Dosya yolu kopyalandı',
			'fileInfo.codec' => 'Kodek',
			'fileInfo.codecTag' => 'Codec Etiketi',
			'fileInfo.resolution' => 'Çözünürlük',
			'fileInfo.codedResolution' => 'Kodlanmış Çözünürlük',
			'fileInfo.bitrate' => 'Bit Hızı (Bitrate)',
			'fileInfo.frameRate' => 'Kare Hızı',
			'fileInfo.rotation' => 'Döndürme',
			'fileInfo.comment' => 'Yorum',
			'fileInfo.audioDescription' => 'Sesli Betimleme',
			'fileInfo.headerCompression' => 'Başlık Sıkıştırması',
			'fileInfo.sidecarFile' => 'Yan Dosya',
			'fileInfo.transportTimestamp' => 'İletim Zaman Damgası',
			'fileInfo.displayOffset' => 'Görüntü Ofseti',
			'fileInfo.previewFailureCode' => 'Önizleme Hata Kodu',
			'fileInfo.previewRetries' => 'Önizleme Denemeleri',
			'fileInfo.aspectRatio' => 'En Boy Oranı',
			'fileInfo.pixelAspectRatio' => 'Piksel En Boy Oranı',
			'fileInfo.profile' => 'Profil',
			'fileInfo.level' => 'Seviye',
			'fileInfo.bitDepth' => 'Bit Derinliği',
			'fileInfo.pixelFormat' => 'Piksel Biçimi',
			'fileInfo.colorSpace' => 'Renk Alanı',
			'fileInfo.colorRange' => 'Renk Aralığı',
			'fileInfo.colorPrimaries' => 'Ana Renkler',
			'fileInfo.colorTransfer' => 'Renk Aktarımı',
			'fileInfo.chromaSubsampling' => 'Renk Alt Örneklemesi',
			'fileInfo.chromaLocation' => 'Chroma Konumu',
			'fileInfo.scanType' => 'Tarama Türü',
			'fileInfo.interlaced' => 'Geçmeli',
			'fileInfo.anamorphic' => 'Anamorfik',
			'fileInfo.referenceFrames' => 'Referans Kareler',
			'fileInfo.dynamicRange' => 'Dinamik Aralık',
			'fileInfo.dolbyVision' => 'Dolby Vision',
			'fileInfo.dolbyVisionLevel' => 'Dolby Vision Seviyesi',
			'fileInfo.dolbyVisionVersion' => 'Dolby Vision Sürümü',
			'fileInfo.dolbyVisionLayers' => 'Dolby Vision Katmanları',
			'fileInfo.baseLayerCompatibility' => 'Temel Katman Uyumluluğu',
			'fileInfo.avcBitstream' => 'AVC Bit Akışı',
			'fileInfo.nalLengthSize' => 'NAL Uzunluk Boyutu',
			'fileInfo.scalingMatrix' => 'Özel Ölçekleme Matrisi',
			'fileInfo.streamIdentifier' => 'Akış Tanımlayıcısı',
			'fileInfo.streamIndex' => 'Akış Dizini',
			'fileInfo.streamId' => 'Akış Kimliği',
			'fileInfo.language' => 'Dil',
			'fileInfo.languageCode' => 'Dil Kodu',
			'fileInfo.streamTitle' => 'Parça Başlığı',
			'fileInfo.channels' => 'Kanallar',
			'fileInfo.sampleRate' => 'Örnekleme Hızı',
			'fileInfo.spatialAudio' => 'Uzamsal Ses',
			'fileInfo.textBased' => 'Metin Tabanlı',
			'fileInfo.subtitleFormat' => 'Yan Dosya Biçimi',
			'fileInfo.provider' => 'Sağlayıcı',
			'fileInfo.matchScore' => 'Eşleşme Puanı',
			'fileInfo.externalDelivery' => 'Ayrı Olarak Sunulabilir',
			'fileInfo.sidecarPath' => 'Yan Dosya Yolu',
			'fileInfo.sourceStream' => 'Kopyalandığı Yer',
			'fileInfo.temporary' => 'Geçici',
			'fileInfo.timeBase' => 'Zaman Tabanı',
			'fileInfo.overallBitrate' => 'Genel Bit Hızı',
			'fileInfo.path' => 'Yol',
			'fileInfo.fileName' => 'Dosya Adı',
			'fileInfo.size' => 'Boyut',
			'fileInfo.totalSize' => 'Toplam Boyut',
			'fileInfo.container' => 'Kapsayıcı',
			'fileInfo.duration' => 'Süre',
			'fileInfo.previewThumbnails' => 'Önizleme Küçük Resimleri',
			'fileInfo.previewIndex' => 'Önizleme Dizini',
			'fileInfo.packetLength' => 'Paket Uzunluğu',
			'fileInfo.filePresent' => 'Dosya Mevcut',
			'fileInfo.fileReadable' => 'Sunucu Tarafından Okunabilir',
			'fileInfo.streamPath' => 'Akış Yolu',
			'fileInfo.optimizedForStreaming' => 'Akış İçin Optimize Edilmiş',
			'fileInfo.has64bitOffsets' => '64-bit Ofsetler',
			'fileInfo.protocol' => 'Protokol',
			'fileInfo.mediaType' => 'Medya Türü',
			'fileInfo.sourceKind' => 'Kaynak Türü',
			'fileInfo.optimizedVersion' => 'Optimize Edilmiş Sürüm',
			'fileInfo.optimizationTarget' => 'Optimizasyon Hedefi',
			'fileInfo.deletedAt' => 'Silindi',
			'fileInfo.remoteSource' => 'Uzak Kaynak',
			'fileInfo.infiniteStream' => 'Sonsuz Akış',
			'fileInfo.directPlay' => 'Doğrudan Oynatma',
			'fileInfo.directStream' => 'Doğrudan Akış',
			'fileInfo.transcoding' => 'Kod Dönüştürme',
			'fileInfo.etag' => 'ETag',
			'fileInfo.versionId' => 'Sürüm Kimliği',
			'fileInfo.fileId' => 'Dosya Kimliği',
			'fileInfo.defaultAudioTrack' => 'Varsayılan Ses Parçası',
			'fileInfo.defaultSubtitleTrack' => 'Varsayılan Altyazı Parçası',
			'fileInfo.subtitlesOff' => 'Kapalı',
			'fileInfo.flagDefault' => 'Varsayılan',
			'fileInfo.flagForced' => 'Zorunlu',
			'fileInfo.flagSelected' => 'Seçili',
			'fileInfo.flagExternal' => 'Harici',
			'fileInfo.flagHearingImpaired' => 'İşitme Engelliler İçin',
			'fileInfo.flagDub' => 'Dublaj',
			'fileInfo.flagOriginal' => 'Orijinal',
			'fileInfo.channelsMono' => 'Mono',
			'fileInfo.dolbyVisionProfile' => ({required Object profile}) => 'Profil ${profile}',
			'mediaMenu.markAsWatched' => 'İzlendi Olarak İşaretle',
			'mediaMenu.markAsUnwatched' => 'İzlenmedi Olarak İşaretle',
			'mediaMenu.clearProgress' => 'İlerlemeyi temizle',
			'mediaMenu.removeFromContinueWatching' => 'İzlemeye Devam Et\'ten Kaldır',
			'mediaMenu.viewDetails' => 'Detayları görüntüle',
			'mediaMenu.goToSeries' => 'Diziye git',
			'mediaMenu.shufflePlay' => 'Karışık Oynat',
			'mediaMenu.shuffleNotAvailableOffline' => 'Karışık oynatma çevrimdışıyken kullanılamaz',
			'mediaMenu.fileInfo' => 'Dosya Bilgisi',
			'mediaMenu.deleteEpisodeFromServer' => 'Bölümü sunucudan sil',
			'mediaMenu.deleteSeasonFromServer' => 'Sezonu sunucudan sil',
			'mediaMenu.deleteShowFromServer' => 'Diziyi sunucudan sil',
			'mediaMenu.deleteMovieFromServer' => 'Filmi sunucudan sil',
			'mediaMenu.deleteEpisodeTitle' => 'Bu bölüm silinsin mi?',
			'mediaMenu.deleteSeasonTitle' => 'Bu sezon silinsin mi?',
			'mediaMenu.deleteShowTitle' => 'Bu dizi silinsin mi?',
			'mediaMenu.deleteMovieTitle' => 'Bu film silinsin mi?',
			'mediaMenu.deleteEpisodeConfirm' => 'Bölümü Sil',
			'mediaMenu.deleteSeasonConfirm' => 'Sezonu Sil',
			'mediaMenu.deleteShowConfirm' => 'Diziyi Sil',
			'mediaMenu.deleteMovieConfirm' => 'Filmi Sil',
			'mediaMenu.deleteAnyway' => 'Yine de Sil',
			'mediaMenu.confirmDeleteTarget' => ({required Object title}) => '${title} sunucunuzdan kalıcı olarak silinsin mi?',
			'mediaMenu.deleteMultipleWarning' => 'Bu işlem tüm bölümleri ve dosyalarını içerir.',
			'mediaMenu.deleteEpisodeCountWarning' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n, one: 'Bu, içindeki ${n} bölümü ve dosyasını siler.', other: 'Bu, içindeki ${n} bölümü ve dosyalarını siler.', ), 
			'mediaMenu.deleteMultiPartWarning' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n, one: 'Bu öge ${n} dosya olarak saklanıyor ve silinecek.', other: 'Bu öge ${n} dosyaya bölünmüş olarak saklanıyor ve hepsi silinecek.', ), 
			'mediaMenu.deleteSharedFileHeading' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n, one: '${n} başka bölüm aynı dosyada saklanıyor ve o da silinecek:', other: '${n} başka bölüm aynı dosyada saklanıyor ve onlar da silinecek:', ), 
			'mediaMenu.deleteScopeUnverifiedProbeFailed' => 'Luroka bunun hangi dosyaları sileceğini kontrol edemedi, bu yüzden yukarıda adı geçen ögeden daha fazlasını silebilir. İptal edip tekrar deneyin veya yine de silin.',
			'mediaMenu.deleteScopeUnverifiedNoFileInfo' => 'Sunucunuz bu öge için dosya ayrıntıları sağlamadı, bu yüzden Luroka bunun hangi dosyaları sileceğini kontrol edemiyor. Yukarıda adı geçen ögeden daha fazlasını silebilir.',
			'mediaMenu.mediaDeletedSuccessfully' => 'Medya ögesi başarıyla silindi',
			'mediaMenu.mediaFailedToDelete' => 'Medya ögesi silinemedi',
			'mediaMenu.rate' => 'Oyla',
			'mediaMenu.playFromBeginning' => 'Baştan Oynat',
			'mediaMenu.playVersion' => 'Sürümü Oynat...',
			'mediaMenu.removeFromNextUp' => 'Sıradakilerden kaldır',
			'rateSheet.title' => 'Oyla',
			'rateSheet.server' => 'Sunucu',
			'rateSheet.favorite' => 'Favori',
			'rateSheet.favorited' => 'Favorilere Eklendi',
			'rateSheet.saved' => 'Kaydedildi',
			'rateSheet.notAvailable' => 'Eşleşme bulunamadı',
			'rateSheet.noConnectedServices' => 'Orada oylamak için Ayarlar\'dan bir servis bağlayın.',
			'rateSheet.addFavorite' => 'Favorilere ekle',
			'rateSheet.removeFavorite' => 'Favorilerden çıkar',
			'accessibility.mediaCardMovie' => ({required Object title}) => '${title}, film',
			'accessibility.mediaCardShow' => ({required Object title}) => '${title}, TV dizisi',
			'accessibility.mediaCardEpisode' => ({required Object title, required Object episodeInfo}) => '${title}, ${episodeInfo}',
			'accessibility.mediaCardSeason' => ({required Object title, required Object seasonInfo}) => '${title}, ${seasonInfo}',
			'accessibility.mediaCardWatched' => 'izlendi',
			'accessibility.mediaCardPartiallyWatched' => ({required Object percent}) => '%${percent} izlendi',
			'accessibility.mediaCardUnwatched' => 'izlenmedi',
			'accessibility.tapToPlay' => 'Oynatmak için dokunun',
			'accessibility.decrease' => 'Azalt',
			'accessibility.increase' => 'Artır',
			'accessibility.decreaseValue' => ({required Object label}) => '${label} değerini azalt',
			'accessibility.increaseValue' => ({required Object label}) => '${label} değerini artır',
			'accessibility.hue' => 'Renk Tonu',
			'accessibility.saturation' => 'Doygunluk',
			'accessibility.brightness' => 'Parlaklık',
			'accessibility.hexColor' => 'Hex rengi',
			'accessibility.expandText' => 'Metni genişlet',
			'accessibility.collapseText' => 'Metni daralt',
			'accessibility.alphabetNavigation' => 'Alfabe gezinmesi',
			'accessibility.alphabetScrollHint' => 'Harfe göre gitmek için yukarı veya aşağı kaydırın',
			'accessibility.rowColumnPosition' => ({required Object row, required Object rowCount, required Object column, required Object columnCount}) => 'Satır ${row} / ${rowCount}, sütun ${column} / ${columnCount}',
			'accessibility.rowPosition' => ({required Object row, required Object rowCount}) => 'Satır ${row} / ${rowCount}',
			'accessibility.autoScrollPlay' => 'Otomatik kaydırmayı başlat',
			'accessibility.autoScrollPause' => 'Otomatik kaydırmayı duraklat',
			'accessibility.hueShort' => 'H',
			'accessibility.saturationShort' => 'S',
			'accessibility.valueShort' => 'V',
			'tooltips.shufflePlay' => 'Karışık oynat',
			'tooltips.playTrailer' => 'Fragmanı oynat',
			'tooltips.markAsWatched' => 'İzlendi olarak işaretle',
			'tooltips.markAsUnwatched' => 'İzlenmedi olarak işaretle',
			'audioTracks.track' => ({required Object n}) => 'Ses Parçası ${n}',
			'videoControls.audioLabel' => 'Ses',
			'videoControls.subtitlesLabel' => 'Altyazı',
			'videoControls.addTime' => ({required Object amount, required Object unit}) => '+${amount}${unit}',
			'videoControls.letterbox' => 'Geniş Ekran (Letterbox)',
			'videoControls.fillScreen' => 'Ekrana Doldur',
			'videoControls.stretch' => 'Uzat',
			'videoControls.lockRotation' => 'Döndürmeyi kilitle',
			'videoControls.unlockRotation' => 'Döndürme kilidini aç',
			'videoControls.timerActive' => 'Zamanlayıcı Aktif',
			'videoControls.playbackWillPauseIn' => ({required Object duration}) => 'Oynatma ${duration} sonra duraklatılacak',
			'videoControls.sleepTimerEndOfVideo' => 'Mevcut videonun sonu',
			'videoControls.sleepTimerStopAtHeader' => 'Durma zamanı',
			'videoControls.sleepTimerDurationHeader' => 'Zamanlayıcı',
			'videoControls.playbackWillPauseAtEnd' => 'Oynatma bu videonun sonunda duraklatılacak',
			'videoControls.stillWatching' => 'Hâlâ izliyor musunuz?',
			'videoControls.pausingIn' => ({required Object seconds}) => '${seconds}sn içinde duraklatılıyor',
			'videoControls.continueWatching' => 'Devam Et',
			'videoControls.autoPlayNext' => 'Sonrakini Otomatik Oynat',
			'videoControls.playNext' => 'Sonrakini Oynat',
			'videoControls.playButton' => 'Oynat',
			'videoControls.pauseButton' => 'Duraklat',
			'videoControls.playbackPaused' => 'Duraklatıldı',
			'videoControls.playbackResumed' => 'Oynatılıyor',
			'videoControls.loadingVideo' => 'Video yükleniyor',
			'videoControls.showPlaybackControls' => 'Oynatma kontrollerini göster',
			'videoControls.hidePlaybackControls' => 'Oynatma kontrollerini gizle',
			'videoControls.seekBackwardButton' => ({required Object seconds}) => '${seconds} saniye geri sar',
			'videoControls.seekForwardButton' => ({required Object seconds}) => '${seconds} saniye ileri sar',
			'videoControls.previousButton' => 'Önceki bölüm',
			'videoControls.nextButton' => 'Sonraki bölüm',
			'videoControls.previousChapterButton' => 'Önceki kısım',
			'videoControls.nextChapterButton' => 'Sonraki kısım',
			'videoControls.muteButton' => 'Sesi Kıs',
			'videoControls.unmuteButton' => 'Sesi Aç',
			'videoControls.settingsButton' => 'Oynatma Ayarları',
			'videoControls.infoButton' => 'Bilgi',
			'videoControls.tracksButton' => 'Ses ve Altyazı',
			'videoControls.chaptersButton' => 'Kısımlar',
			'videoControls.versionQualityButton' => 'Sürüm ve Kalite',
			'videoControls.versionColumnHeader' => 'Sürüm',
			'videoControls.qualityColumnHeader' => 'Kalite',
			'videoControls.qualityOriginal' => 'Orijinal',
			'videoControls.qualityPresetLabel' => ({required Object resolution, required Object bitrate}) => '${resolution}p ${bitrate} Mbps',
			'videoControls.qualityBitrateLabel' => ({required Object bitrate}) => '${bitrate} Mbps',
			'videoControls.subtitleOptions' => 'Altyazı seçenekleri',
			'videoControls.transcodeUnavailableFallback' => 'Kod dönüştürme kullanılamıyor — orijinal kalitede oynatılıyor',
			'videoControls.subtitleUnavailableFallback' => 'Seçilen altyazı yüklenemedi — altyazısız devam ediliyor',
			'videoControls.pipButton' => 'Pencere İçinde Pencere modu',
			'videoControls.aspectRatioButton' => 'En boy oranı',
			'videoControls.ambientLighting' => 'Ortam aydınlatması',
			'videoControls.fullscreenButton' => 'Tam ekrana geç',
			'videoControls.exitFullscreenButton' => 'Tam ekrandan çık',
			'videoControls.alwaysOnTopButton' => 'Her zaman üstte',
			'videoControls.rotationLockButton' => 'Döndürme kilidi',
			'videoControls.lockScreen' => 'Ekranı kilitle',
			'videoControls.screenLockButton' => 'Ekran kilidi',
			'videoControls.longPressToUnlock' => 'Kilidi açmak için uzun basın',
			'videoControls.timelineSlider' => 'Video zaman çubuğu',
			'videoControls.volumeSlider' => 'Ses seviyesi',
			'videoControls.endsAt' => ({required Object time}) => 'Bitiş saati: ${time}',
			'videoControls.pipActive' => 'Pencere İçinde Pencere modunda oynatılıyor',
			'videoControls.pipFailed' => 'Pencere içinde pencere modu başlatılamadı',
			'videoControls.screenshotSaved' => 'Ekran görüntüsü kaydedildi',
			'videoControls.screenshotFailed' => 'Ekran görüntüsü alınamadı',
			'videoControls.zoomPercent' => ({required Object percent}) => 'Yakınlaştırma %${percent}',
			'videoControls.volumePercent' => ({required Object percent}) => 'Ses %${percent}',
			'videoControls.pipErrors.androidVersion' => 'Android 8.0 veya daha yenisini gerektirir',
			'videoControls.pipErrors.iosVersion' => 'iOS 15.0 veya daha yenisini gerektirir',
			'videoControls.pipErrors.permissionDisabled' => 'Pencere içinde pencere devre dışı. Sistem ayarlarından etkinleştirin.',
			'videoControls.pipErrors.notSupported' => 'Cihaz pencere içinde pencere modunu desteklemiyor',
			'videoControls.pipErrors.voSwitchFailed' => 'Pencere içinde pencere için video çıkışı değiştirilemedi',
			'videoControls.pipErrors.failed' => 'Pencere içinde pencere başlatılamadı',
			'videoControls.pipErrors.prepareFailed' => 'Pencere içinde pencere hazırlanamadı',
			'videoControls.pipErrors.unknown' => ({required Object error}) => 'Bir hata oluştu: ${error}',
			'videoControls.chapters' => 'Kısımlar',
			'videoControls.noChaptersAvailable' => 'Kısım bulunmuyor',
			'videoControls.queue' => 'Kuyruk',
			'videoControls.noQueueItems' => 'Kuyrukta öge yok',
			'videoControls.noAudioDevicesAvailable' => 'Kullanılabilir ses cihazı yok',
			'videoControls.searchSubtitles' => 'Altyazı Ara',
			'videoControls.language' => 'Dil',
			'videoControls.noSubtitlesFound' => 'Altyazı bulunamadı',
			'videoControls.subtitleDownloaded' => 'Altyazı indirildi',
			'videoControls.subtitleDownloadedNotApplied' => 'Altyazı indirildi ancak seçilemedi',
			'videoControls.subtitleDownloadFailed' => 'Altyazı indirilemedi',
			'videoControls.searchLanguages' => 'Dillerde ara...',
			'videoControls.skipIntro' => 'İntroyu atla',
			'videoControls.skipCredits' => 'Jeneriği atla',
			'videoControls.nextEpisode' => 'Sonraki bölüm',
			'videoControls.subtitleTrack' => ({required Object n}) => 'Parça ${n}',
			'videoControls.subtitleFile' => ({required Object name}) => 'Altyazı ${name}',
			'videoControls.forcedTrack' => ({required Object label}) => '${label} (Zorunlu)',
			'videoControls.osdSubtitlesOff' => 'Altyazı: Kapalı',
			'videoControls.osdSubtitles' => ({required Object track}) => 'Altyazı: ${track}',
			'videoControls.osdAudio' => ({required Object track}) => 'Ses: ${track}',
			'messages.markedAsWatched' => 'İzlendi olarak işaretlendi',
			'messages.markedAsUnwatched' => 'İzlenmedi olarak işaretlendi',
			'messages.markedAsWatchedOffline' => 'İzlendi olarak işaretlendi (çevrimiçi olunca senkronize edilecek)',
			'messages.markedAsUnwatchedOffline' => 'İzlenmedi olarak işaretlendi (çevrimiçi olunca senkronize edilecek)',
			'messages.autoRemovedWatchedDownload' => ({required Object title}) => 'Otomatik kaldırıldı: ${title}',
			'messages.autoRemovedWatchedDownloads' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n, one: 'İzlenen ${n} indirme otomatik kaldırıldı', other: 'İzlenen ${n} indirme otomatik kaldırıldı', ), 
			'messages.removedFromContinueWatching' => 'İzlemeye Devam Et\'ten kaldırıldı',
			'messages.errorLoading' => ({required Object error}) => 'Hata: ${error}',
			'messages.searchPartialResults' => 'Bazı medya sunucularında arama yapılamadı. Kullanılabilir sonuçlar gösteriliyor.',
			'messages.streamInterrupted' => 'Akış kesintiye uğradı. Tekrar denemek için oynatın veya sarın.',
			'messages.liveStreamInterrupted' => 'Canlı akış kesintiye uğradı. Tekrar denemek için oynatın.',
			'messages.fileInfoNotAvailable' => 'Dosya bilgisi mevcut değil',
			'messages.playbackAuthenticationRequired' => 'Bu ögeyi oynatmak için medya sunucusuna tekrar giriş yapın.',
			'messages.playbackServerUnavailable' => 'Medya sunucusu kullanılabilir değil. Daha sonra tekrar deneyin.',
			'messages.playbackDataInvalid' => 'Sunucu geçersiz oynatma bilgisi döndürdü.',
			'messages.playbackCancelled' => 'Oynatma iptal edildi.',
			'messages.playbackFailed' => 'Oynatma başlatılamadı.',
			'messages.playbackFailedDetail' => ({required Object error}) => 'Oynatma başlatılamadı: ${error}',
			'messages.audioOutputFailed' => 'Ses çıkışı yanıt vermeyi durdurdu. TV\'nin veya alıcının ses bağlantısını kontrol edin; diğer uygulamalarda da ses yoksa cihazı yeniden başlatın.',
			'messages.mediaUnavailable' => 'Bu içerik artık mevcut değil.',
			'messages.errorLoadingFileInfo' => ({required Object error}) => 'Dosya bilgisi yüklenirken hata: ${error}',
			'messages.errorLoadingSeries' => 'Dizi yüklenirken hata',
			'messages.musicNotSupported' => 'Müzik oynatma henüz desteklenmiyor',
			'messages.noDescriptionAvailable' => 'Açıklama mevcut değil',
			'messages.noProfilesAvailable' => 'Profil bulunmuyor',
			'messages.contactAdminForProfiles' => 'Profil eklemek için sunucu yöneticinizle iletişime geçin',
			'messages.unableToDetermineLibrarySection' => 'Bu öge için kitaplık bölümü belirlenemedi',
			'messages.logsCleared' => 'Günlükler temizlendi',
			'messages.logsCopied' => 'Günlükler panoya kopyalandı',
			'messages.noLogsAvailable' => 'Günlük yok',
			'messages.libraryScanning' => ({required Object title}) => '"${title}" taranıyor...',
			'messages.libraryScanStarted' => ({required Object title}) => '"${title}" için kitaplık taraması başladı',
			'messages.libraryScanFailed' => ({required Object error}) => 'Kitaplık taranamadı: ${error}',
			'messages.metadataRefreshing' => ({required Object title}) => '"${title}" için meta veriler yenileniyor...',
			'messages.metadataRefreshStarted' => ({required Object title}) => '"${title}" için meta veri yenilemesi başladı',
			'messages.metadataRefreshFailed' => ({required Object error}) => 'Meta veriler yenilenemedi: ${error}',
			'messages.logoutConfirm' => 'Çıkış yapmak istediğinizden emin misiniz?',
			'messages.logoutDeviceConfirm' => 'Bu cihazda Luroka oturumu kapatılsın mı? Çocuk profilleri, sunucu hesapları ve indirilen medya dahil tüm profiller bu cihazdan kaldırılacak. Daha sonra tekrar oturum açabilirsiniz.',
			'messages.noSeasonsFound' => 'Sezon bulunamadı',
			'messages.seasonsLoadFailed' => 'Sezonlar yüklenemedi',
			'messages.noEpisodesFound' => 'İlk sezonda bölüm bulunamadı',
			'messages.noEpisodesFoundGeneral' => 'Bölüm bulunamadı',
			'messages.episodesLoadFailed' => 'Bölümler yüklenemedi',
			'messages.noResultsFound' => 'Sonuç bulunamadı',
			'messages.sleepTimerSet' => ({required Object label}) => 'Uyku zamanlayıcısı ${label} için ayarlandı',
			'messages.noItemsAvailable' => 'Öge bulunmuyor',
			'messages.failedToCreatePlayQueueNoItems' => 'Oynatma kuyruğu oluşturulamadı — öge yok',
			'messages.failedPlayback' => ({required Object action, required Object error}) => '${action} başarısız oldu: ${error}',
			'messages.switchingToCompatiblePlayer' => 'Uyumlu oynatıcıya geçiliyor...',
			'messages.serverLimitTitle' => 'Oynatma başarısız oldu',
			'messages.serverLimitBody' => 'Sunucu hatası (HTTP 500). Muhtemelen bir bant genişliği/kod dönüştürme sınırı bu oturumu reddetti. Sunucu sahibinden bunu ayarlamasını isteyin.',
			'messages.mediaUnreadableTitle' => 'Dosya kullanılamıyor',
			'messages.mediaUnreadableBody' => 'Sunucu bu ögeyi buldu ancak dosyasını okuyamadı (HTTP 404). Dosya büyük olasılıkla taşındı, silindi veya depolama alanı çevrimdışı. Sunucu sahibinden dosyayı kontrol edip kitaplığı yeniden taramasını isteyin.',
			'messages.serverBusyTitle' => 'Akış kullanılamıyor',
			'messages.serverBusyBody' => 'Sunucu bu dosyayı yayınlamayı sürekli reddetti (HTTP 503). Sunucu yeniden başlatılıyor veya meşgul olabilir ya da dosyanın bulunduğu depolama birimi çevrim dışı olabilir. Kısa süre sonra tekrar deneyin — sorun devam ederse sunucu sahibinden sunucuyu ve dosyanın bulunduğu depolama birimini kontrol etmesini isteyin.',
			'messages.playbackNotAllowedTitle' => 'Oynatmaya izin verilmiyor',
			'messages.playbackNotAllowedBody' => 'Sunucu bu ögeyi yayınlamayı reddetti (HTTP 403). Hesabınızın bunu oynatma izni olmayabilir veya sunucu oynatmaya yalnızca kendi yerel ağında izin veriyor olabilir.',
			'messages.logsUploaded' => 'Günlükler yüklendi',
			'messages.logsUploadFailed' => 'Günlükler yüklenemedi',
			'messages.logId' => 'Günlük Kimliği (ID)',
			'messages.burnedSubtitlesUseMenu' => 'Altyazılar bu akışın görüntüsüne gömülü. Bunları altyazı menüsünden değiştirin.',
			'messages.noVideoUrl' => 'Kullanılabilir video URL\'si yok',
			'messages.playbackNoMediaSources' => 'Sunucu oynatılabilir medya kaynağı döndürmedi',
			'messages.playbackDataNotPrepared' => 'Oynatma, veriler hazır olmadan başlatıldı',
			'messages.streamSelectionUnavailable' => 'Akış seçimi bu kaynak için kullanılamıyor',
			'messages.streamSelectionFailed' => 'Seçilen akışlar uygulanamadı',
			'messages.trackSelectionNotRemembered' => 'Bu parça seçimi yalnızca mevcut oynatma için geçerlidir.',
			'messages.serverUnavailableForProfile' => 'Etkin profil için kullanılabilir sunucu yok',
			'messages.logSupportReference' => 'Destek referansı',
			'messages.copyFullLogId' => 'Tam günlük kimliğini kopyala',
			'sourceLibraries.title' => 'Sunucularınız ve kitaplıklarınız',
			'sourceLibraries.description' => 'Luroka\'nun Ana Sayfa, arama, Kullanılabilirliği Keşfet ve Stüdyolar için kullandığı kitaplıkları seçin. Ana satır sırası ayrı olarak özelleştirilir.',
			'sourceLibraries.partial' => 'Bazı sunucular kontrol edilemedi. Bu kitaplıklar için kaydettiğiniz seçimler saklanır. Tekrar denemek için yenileyin.',
			'sourceLibraries.loadFailed' => 'Kitaplıklarınız yüklenemedi. Bağlantıyı kontrol edip tekrar deneyin.',
			'sourceLibraries.notSelected' => 'Seçtiğiniz kitaplıklarda mevcut değil.',
			'sourceLibraries.checkOthers' => 'Diğer bağlı kaynakları kontrol edin',
			'sourceLibraries.otherSources' => 'Diğer bağlı kaynaklarda mevcut',
			'sourceLibraries.playOnce' => 'Bir kez oyna',
			'sourceLibraries.includeLibrary' => 'Bu kitaplığı ekle',
			'sourceLibraries.noOthers' => 'Diğer bağlı kaynaklarda kopya bulunamadı.',
			'sourceLibraries.chooseOne' => 'Devam etmek için en az bir kitaplık seçin.',
			'subtitlingStyling.text' => 'Metin',
			'subtitlingStyling.border' => 'Kenarlık',
			'subtitlingStyling.background' => 'Arka Plan',
			'subtitlingStyling.fontSize' => 'Yazı Boyutu',
			'subtitlingStyling.textColor' => 'Metin Rengi',
			'subtitlingStyling.borderSize' => 'Kenarlık Boyutu',
			'subtitlingStyling.borderColor' => 'Kenarlık Rengi',
			'subtitlingStyling.backgroundOpacity' => 'Arka Plan Saydamlığı',
			'subtitlingStyling.backgroundColor' => 'Arka Plan Rengi',
			'subtitlingStyling.position' => 'Konum',
			'subtitlingStyling.assOverride' => 'ASS Geçersiz Kılma',
			'subtitlingStyling.overrideScale' => 'Ölçekle',
			'subtitlingStyling.overrideForce' => 'Zorla',
			'subtitlingStyling.overrideStrip' => 'Biçimlendirmeyi kaldır',
			'subtitlingStyling.positionTop' => 'Üst',
			'subtitlingStyling.positionBottom' => 'Alt',
			'subtitlingStyling.useMargins' => 'Kenar boşluklarını kullan',
			'subtitlingStyling.useMarginsDescription' => 'Metin altyazılarına videonun dışındaki alanda izin ver. Biçimlendirilmiş altyazılar orijinal konumlarını koruyabilir.',
			'subtitlingStyling.anchorToScreen' => 'Ekrana sabitle',
			'subtitlingStyling.anchorToScreenDescription' => 'Metin altyazılarını geniş ekran videonun altındaki siyah çubuklarda göster',
			'subtitlingStyling.bold' => 'Kalın',
			'subtitlingStyling.italic' => 'İtalik',
			_ => null,
		} ?? switch (path) {
			'subtitlingStyling.renderResolution' => 'İşleme Çözünürlüğü',
			'subtitlingStyling.renderResolutionScreen' => 'Ekran çözünürlüğü',
			'subtitlingStyling.renderResolutionVideo' => 'Video çözünürlüğü',
			'mpvConfig.title' => 'mpv.conf',
			'mpvConfig.description' => 'Gelişmiş video oynatıcı ayarları',
			'mpvConfig.presets' => 'Önayarlar',
			'mpvConfig.noPresets' => 'Kayıtlı önayar yok',
			'mpvConfig.saveAsPreset' => 'Önayar Olarak Kaydet...',
			'mpvConfig.presetName' => 'Önayar Adı',
			'mpvConfig.presetNameHint' => 'Bu önayar için bir isim girin',
			'mpvConfig.loadPreset' => 'Yükle',
			'mpvConfig.deletePreset' => 'Sil',
			'mpvConfig.presetSaved' => 'Önayar kaydedildi',
			'mpvConfig.presetLoaded' => 'Önayar yüklendi',
			'mpvConfig.presetDeleted' => 'Önayar silindi',
			'mpvConfig.confirmDeletePreset' => 'Bu önayarı silmek istediğinizden emin misiniz?',
			'mpvConfig.configPlaceholder' => 'gpu-api=vulkan\nhwdec=auto\n# yorum',
			'mpvConfig.lineHint' => 'option=value',
			'mpvConfig.addLine' => 'Satır Ekle',
			'mpvConfig.removeLine' => 'Satırı Kaldır',
			'mpvConfig.embeddedVoHint' => 'vo, gpu-context ve gpu-api Linux\'ta yok sayılır: gömülü video her zaman video düzleminde vo=libmpv üzerinden işlenir ve gpu-next (ArtCNN gibi compute shader\'ların ihtiyaç duyduğu) gömülü olarak çalışamaz.',
			'dialog.confirmAction' => 'Eylemi Onayla',
			'profiles.manageProfiles' => 'Profilleri yönet',
			'profiles.quickAccess' => 'Hızlı erişim',
			'profiles.signOutDevice' => 'Bu cihazdaki oturumu kapat',
			'profiles.addLurokaProfile' => 'Luroka profili ekle',
			'profiles.switchingProfile' => 'Profil değiştiriliyor…',
			'profiles.deleteThisProfileTitle' => 'Bu profil silinsin mi?',
			'profiles.deleteThisProfileMessage' => ({required Object displayName}) => '${displayName} kişisi kaldırılacak. Bağlantılar etkilenmez.',
			'profiles.active' => 'Aktif',
			'profiles.manage' => 'Yönet',
			'profiles.delete' => 'Sil',
			'profiles.signOut' => 'Çıkış Yap',
			'profiles.signOutPlexTitle' => 'Plex\'ten çıkış yapılsın mı?',
			'profiles.signOutPlexMessage' => ({required Object displayName}) => '${displayName} ve tüm Plex Ev kullanıcıları kaldırılsın mı? İstediğiniz zaman tekrar giriş yapabilirsiniz.',
			'profiles.signOutPlexDeleteDownloads' => 'İndirilenleri de sil',
			'profiles.signOutPlexDeleteDownloadsDescription' => 'Aksi halde bu cihazda kalırlar ve bu hesapta tekrar oturum açtığınızda geri gelirler.',
			'profiles.signedOutPlex' => 'Plex\'ten çıkış yapıldı.',
			'profiles.signOutFailed' => 'Çıkış yapılamadı.',
			'profiles.sectionTitle' => 'Profiller',
			'profiles.summarySingle' => 'Yönetilen kullanıcıları ve yerel kimlikleri karıştırmak için profiller ekleyin',
			'profiles.summaryMultipleWithActive' => ({required Object count, required Object activeName}) => '${count} profil · aktif: ${activeName}',
			'profiles.summaryMultiple' => ({required Object count}) => '${count} profil',
			'profiles.removeConnectionTitle' => 'Bağlantı kaldırılsın mı?',
			'profiles.removeConnectionMessage' => ({required Object displayName, required Object connectionLabel}) => '${displayName} kullanıcısının ${connectionLabel} erişimi kaldırılacak. Diğer profiller bunu tutar.',
			'profiles.deleteProfileTitle' => 'Profil silinsin mi?',
			'profiles.deleteProfileMessage' => ({required Object displayName}) => '${displayName} ve bağlantıları kaldırılacak. Sunucular kullanılabilir kalır.',
			'profiles.profileNameLabel' => 'Profil adı',
			'profiles.pinProtectionLabel' => 'PIN koruması',
			'profiles.pinManagedByPlex' => 'PIN, Plex tarafından yönetiliyor. plex.tv üzerinden düzenleyin.',
			'profiles.noPinSetEditOnPlex' => 'PIN ayarlanmadı. Bir tane gerekli kılmak için plex.tv\'de ev kullanıcısını düzenleyin.',
			'profiles.setPin' => 'PIN Ayarla',
			'profiles.setPinTitle' => 'PIN Ayarla',
			'profiles.confirmPinTitle' => 'PIN\'i Onayla',
			'profiles.pinSet' => 'PIN ayarlandı',
			'profiles.changePin' => 'Değiştir',
			'profiles.removePin' => 'Kaldır',
			'profiles.connectionsLabel' => 'Bağlantılar',
			'profiles.add' => 'Ekle',
			'profiles.deleteProfileButton' => 'Profili sil',
			'profiles.noConnectionsHint' => 'Bağlantı yok — bu profili kullanmak için bir tane ekleyin.',
			'profiles.noConnections' => 'Bağlantı yok',
			'profiles.plexHomeAccount' => 'Plex Ev hesabı',
			'profiles.plexAccountChip' => ({required Object account}) => 'Plex hesabı: ${account}',
			'profiles.plexAccountUserChip' => ({required Object account, required Object user}) => '${account} hesabı üzerinden ${user}',
			'profiles.connectionDefault' => 'Varsayılan',
			'profiles.connectionAs' => ({required Object displayName}) => '${displayName} olarak',
			'profiles.makeDefault' => 'Varsayılan yap',
			'profiles.removeConnection' => 'Kaldır',
			'profiles.profileRenamed' => 'Profil yeniden adlandırıldı.',
			'profiles.borrowAddTo' => ({required Object displayName}) => '${displayName} profiline ekle',
			'profiles.borrowExplain' => 'Başka bir profilin bağlantısını ödünç alın. PIN korumalı profiller bir PIN gerektirir.',
			'profiles.borrowEmpty' => 'Henüz ödünç alınacak bir şey yok.',
			'profiles.borrowEmptySubtitle' => 'Önce başka bir profile Plex, Jellyfin veya Emby bağlayın.',
			'profiles.borrowLoadFailed' => 'Mevcut bağlantılar yüklenemedi. Tekrar deneyin.',
			'profiles.borrowFromProfile' => ({required Object displayName}) => '${displayName} profilinden',
			'profiles.borrowConnectionBorrowed' => 'Bağlantı ödünç alındı.',
			'profiles.borrowFailed' => 'Bağlantı ödünç alınamadı.',
			'profiles.incorrectPin' => 'Yanlış PIN.',
			'profiles.incorrectPinTryAgain' => 'Yanlış PIN. Lütfen tekrar deneyin.',
			'profiles.sourceProfileMissingParentAccount' => 'Kaynak profilin üst hesabı eksik.',
			'profiles.failedToLoadHomeUsers' => 'Plex Ev kullanıcılarınız yüklenemedi. Bağlantınızı kontrol edip tekrar deneyin.',
			'profiles.failedToVerifyPin' => 'PIN doğrulanamadı.',
			'profiles.newProfile' => 'Yeni profil',
			'profiles.profileNameHint' => 'ör. Misafirler, Çocuklar, Oturma Odası',
			'profiles.pinProtectionOptional' => 'PIN koruması (isteğe bağlı)',
			'profiles.pinExplain' => 'Profiller arasında geçiş yapmak için 4 haneli PIN gereklidir.',
			'profiles.continueButton' => 'Devam Et',
			'profiles.pinsDontMatch' => 'PIN\'ler eşleşmiyor',
			'profiles.tokenIdentityMismatch' => 'Plex profil belirtecinin beklenmeyen bir sunucuya ait olduğu belirlendi',
			'connections.sectionTitle' => 'Bağlantılar',
			'connections.addConnection' => 'Bağlantı ekle',
			'connections.addConnectionSubtitleNoProfile' => 'Plex ile giriş yapın veya bir Jellyfin ya da Emby sunucusu bağlayın',
			'connections.addConnectionSubtitleScoped' => ({required Object displayName}) => '${displayName} profiline ekle: Plex, Jellyfin, Emby veya başka bir profil bağlantısı',
			'connections.sessionExpiredOne' => ({required Object name}) => '${name} için oturum süresi doldu',
			'connections.sessionExpiredMany' => ({required Object count}) => '${count} sunucu için oturum süresi doldu',
			'connections.accessDeniedOne' => ({required Object name}) => '${name} bu hesabın erişimini reddetti',
			'connections.accessDeniedMany' => ({required Object count}) => '${count} sunucu bu hesabın erişimini reddetti',
			'connections.signInAgain' => 'Tekrar giriş yap',
			'connections.editMediaBrowserTitle' => ({required Object product}) => '${product} bağlantısını düzenle',
			'connections.editMediaBrowserIntro' => ({required Object serverName}) => '${serverName} için URL ekleyin veya kaldırın. Luroka, erişilebilir olan en düşük gecikmeli URL\'yi kullanacak.',
			'serversAccounts.title' => 'Sunucular ve hesaplar',
			'serversAccounts.subtitle' => 'Plex, Jellyfin ve Emby sunucularınız için oturum açma durumu',
			'serversAccounts.online' => 'Çevrimiçi',
			'serversAccounts.offline' => 'Çevrimdışı',
			'serversAccounts.unknown' => 'Burada oturum açılmadı',
			'serversAccounts.usedByNone' => 'Hiçbir profil tarafından kullanılmıyor',
			'serversAccounts.usedByOne' => ({required Object name}) => '${name} tarafından kullanılıyor',
			'serversAccounts.usedByMany' => ({required Object name, required Object count}) => '${name} ve ${count} tarafından kullanılır daha fazla',
			'serversAccounts.serversOnline' => ({required Object online, required Object total}) => '${online} of ${total} sunucu çevrimiçi',
			'serversAccounts.noServers' => 'Henüz bağlı bir şey yok. Plex hesabınızı veya bir Jellyfin veya Emby sunucusunu ekleyin.',
			'serversAccounts.editUrls' => 'Sunucu URL\'lerini düzenleyin',
			'accountPreferences.sectionTitle' => 'Hesap tercihleri',
			'accountPreferences.hubSubtitleSingle' => ({required Object account}) => 'Ses, altyazı ve kitaplık seçenekleri ${account} hesabına kaydedildi',
			'accountPreferences.hubSubtitleMultiple' => ({required Object count}) => 'Ses, altyazı ve kitaplık seçenekleri ${count} hesaba kaydedildi',
			'accountPreferences.pickAccount' => 'Her hesap kendi tercihlerini saklar. Düzenlemek için birini seçin.',
			'accountPreferences.storedOnAccount' => 'Bu seçenekler sunucu hesabına kaydedilir ve diğer cihazlar da dahil olmak üzere bu hesabı kullanan her Luroka profili ve uygulaması tarafından paylaşılır.',
			'accountPreferences.noAccounts' => 'Yapılandırılacak hesap yok',
			'accountPreferences.noAccountsHint' => 'Plex\'e giriş yapın veya bir Jellyfin ya da Emby sunucusu bağlayın; o hesapta saklanan tercihler burada görünür.',
			'accountPreferences.unavailable' => 'Bu hesaba ulaşılamıyor',
			'accountPreferences.loadFailed' => 'Bu tercihler yüklenemedi',
			'accountPreferences.noPreference' => 'Tercih yok',
			'accountPreferences.notSet' => 'Ayarlanmadı',
			'accountPreferences.groups.audioAndSubtitles' => 'Ses ve altyazılar',
			'accountPreferences.groups.libraryDisplay' => 'Kitaplık',
			'accountPreferences.groups.personalMedia' => 'Kişisel medya',
			'accountPreferences.preferredAudioLanguage' => 'Tercih Edilen Ses Dili',
			'accountPreferences.autoSelectAudio' => 'Sesi dile göre seç',
			'accountPreferences.autoSelectAudioDescription' => 'Kapalıyken dosyanın varsayılan olarak işaretlediği ses parçası kullanılır.',
			'accountPreferences.preferredSubtitleLanguage' => 'Tercih Edilen Altyazı Dili',
			'accountPreferences.subtitleMode' => 'Altyazıları aç',
			'accountPreferences.subtitleModes.none' => 'Elle seçilir',
			'accountPreferences.subtitleModes.noneDescription' => 'Altyazıları kendiliğinden asla açma.',
			'accountPreferences.subtitleModes.defaultMode' => 'Parça bayraklarını izle',
			'accountPreferences.subtitleModes.defaultModeDescription' => 'Her altyazı parçasında saklanan varsayılan ve zorunlu bayrakları kullan.',
			'accountPreferences.subtitleModes.always' => 'Her zaman açık',
			'accountPreferences.subtitleModes.alwaysDescription' => 'Bir altyazı parçası varsa, tercih edilen dilde her zaman aç.',
			'accountPreferences.subtitleModes.onlyForced' => 'Yalnızca zorunlu altyazılar',
			'accountPreferences.subtitleModes.onlyForcedDescription' => 'Yalnızca zorunlu olarak işaretlenen parçaları yükle.',
			'accountPreferences.subtitleModes.smart' => 'Yabancı sesle gösterilen',
			'accountPreferences.subtitleModes.smartDescription' => 'Altyazıları yalnızca ses başka bir dildeyken aç.',
			'accountPreferences.subtitleAccessibility' => 'SDH altyazılar',
			'accountPreferences.subtitleAccessibilityOptions.preferNonSdh' => 'SDH olmayan altyazıları tercih et',
			'accountPreferences.subtitleAccessibilityOptions.preferSdh' => 'SDH altyazıları tercih et',
			'accountPreferences.subtitleAccessibilityOptions.onlySdh' => 'Yalnızca SDH altyazılar',
			'accountPreferences.subtitleAccessibilityOptions.onlyNonSdh' => 'Yalnızca SDH olmayan altyazılar',
			'accountPreferences.forcedSubtitles' => 'Zorunlu altyazılar',
			'accountPreferences.forcedSubtitleOptions.preferNonForced' => 'Zorunlu olmayan altyazıları tercih et',
			'accountPreferences.forcedSubtitleOptions.preferForced' => 'Zorunlu altyazıları tercih et',
			'accountPreferences.forcedSubtitleOptions.onlyForced' => 'Yalnızca zorunlu altyazılar',
			'accountPreferences.forcedSubtitleOptions.onlyNonForced' => 'Yalnızca zorunlu olmayan altyazılar',
			'accountPreferences.displayMissingEpisodes' => 'Eksik bölümleri göster',
			'accountPreferences.displayMissingEpisodesDescription' => 'Sunucunun bildiği ancak dosyası olmayan bölümleri listele.',
			'accountPreferences.hidePlayedInLatest' => 'Son Eklenenler\'de izlenen ögeleri gizle',
			'accountPreferences.hidePlayedInLatestDescription' => 'Sunucunun Son Eklenenler satırlarında daha önce izlediğiniz ögeleri gösterme.',
			'accountPreferences.displayCollectionsView' => 'Koleksiyonlar görünümünü göster',
			'accountPreferences.displayCollectionsViewDescription' => 'Sunucunun Koleksiyonlar görünümünü kitaplıklarınızın yanında sunun.',
			'accountPreferences.rewatchingInNextUp' => 'Tekrar izlenen dizileri Sıradaki\'de tut',
			'accountPreferences.rewatchingInNextUpDescription' => 'Bir diziyi bitirip tekrar başlattığınızda, Sıradaki diziyi bırakmak yerine tekrar izlemeyi takip eder.',
			'accountPreferences.watchedIndicator' => 'İzlenme göstergeleri',
			'accountPreferences.watchedIndicatorOptions.none' => 'Asla',
			'accountPreferences.watchedIndicatorOptions.moviesAndShows' => 'Filmler ve TV dizileri',
			'accountPreferences.watchedIndicatorOptions.movies' => 'Yalnızca filmler',
			'accountPreferences.watchedIndicatorOptions.shows' => 'Yalnızca TV dizileri',
			'accountPreferences.mediaReviewsVisibility' => 'Puanlar ve yorumlar',
			'accountPreferences.mediaReviewsOptions.usersAndCritics' => 'Kullanıcılar ve eleştirmenler',
			'accountPreferences.mediaReviewsOptions.usersOnly' => 'Yalnızca kullanıcılar',
			'accountPreferences.mediaReviewsOptions.criticsOnly' => 'Yalnızca eleştirmenler',
			'accountPreferences.mediaReviewsOptions.nobody' => 'Gizli',
			'discover.title' => 'Keşfet',
			'discover.noContentAvailable' => 'İçerik bulunmuyor',
			'discover.addMediaToLibraries' => 'Kitaplıklarınıza biraz medya ekleyin',
			'discover.continueWatching' => 'İzlemeye Devam Et',
			'discover.continueWatchingIn' => ({required Object library}) => '${library} içinde İzlemeye Devam Et',
			'discover.nextUp' => 'Sıradaki',
			'discover.nextUpIn' => ({required Object library}) => '${library} içinde Sıradaki',
			'discover.recentlyAdded' => 'Son Eklenenler',
			'discover.recentlyAddedIn' => ({required Object library}) => '${library} içinde Son Eklenenler',
			'discover.latestAlbumsIn' => ({required Object library}) => '${library} içinde Son Albümler',
			'discover.recentlyPlayedIn' => ({required Object library}) => '${library} içinde Son Oynatılanlar',
			'discover.mostPlayedIn' => ({required Object library}) => '${library} içinde En Çok Oynatılanlar',
			'discover.playEpisode' => ({required Object season, required Object episode}) => 'S${season}B${episode}',
			'discover.overview' => 'Genel Bakış',
			'discover.cast' => 'Oyuncular',
			'discover.extras' => 'Fragmanlar ve Ekstralar',
			'discover.studio' => 'Stüdyo',
			'discover.rating' => 'Derecelendirme',
			'discover.director' => 'Yönetmen',
			'discover.directors' => 'Yönetmenler',
			'discover.movie' => 'Film',
			'discover.tvShow' => 'TV Dizisi',
			'discover.minutesLeft' => ({required Object minutes}) => '${minutes} dk kaldı',
			'discover.moreLikeThis' => 'Buna Benzerler',
			'discover.titleCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n, one: '${n} başlık', other: '${n} başlık', ), 
			'discover.person.born' => 'Doğmuş',
			'discover.person.died' => 'Öldü',
			'discover.person.birthplace' => 'Doğum yeri',
			'discover.person.dateWithAge' => ({required Object date, required Object age}) => '${date} (yaş ${age})',
			'discover.person.dateWithAgeAtDeath' => ({required Object date, required Object age}) => '${date} (eski ${age})',
			'errors.searchFailed' => ({required Object error}) => 'Arama başarısız: ${error}',
			'errors.searchUnavailable' => 'Arama hiçbir medya sunucusuna ulaşamadı.',
			'errors.connectionTimeout' => ({required Object context}) => '${context} yüklenirken bağlantı zaman aşımına uğradı',
			'errors.connectionFailed' => 'Medya sunucusuna bağlanılamıyor',
			'errors.unableToLoad' => ({required Object context}) => '${context} yüklenemedi. Lütfen tekrar deneyin.',
			'errors.noClientAvailable' => 'Kullanılabilir istemci yok',
			'errors.pleaseEnterToken' => 'Lütfen bir belirteç (token) girin',
			'errors.invalidToken' => 'Geçersiz belirteç',
			'errors.failedToVerifyToken' => ({required Object error}) => 'Belirteç doğrulanamadı: ${error}',
			'errors.failedToSwitchProfile' => ({required Object displayName}) => '${displayName} profiline geçilemedi',
			'errors.failedToDeleteProfile' => ({required Object displayName}) => '${displayName} profili silinemedi',
			'errors.failedToRate' => 'Puan güncellenemedi',
			'errors.reasonTimedOut' => 'bağlantı zaman aşımına uğradı',
			'errors.reasonUnreachable' => 'sunucuya ulaşılamadı',
			'errors.reasonRefused' => 'sunucu isteği reddetti',
			'errors.reasonNotFound' => 'öğe artık sunucuda değil',
			'errors.reasonServerError' => 'sunucu bir hata bildirdi',
			'errors.reasonCancelled' => 'istek iptal edildi',
			'errors.reasonUnexpected' => 'beklenmeyen bir hata oluştu',
			'libraries.tvLayoutTitle' => 'TV kitaplığı seçici',
			'libraries.tvQuickMenu' => 'Hızlı Menü',
			'libraries.tvCinemaShelf' => 'Sinema Rafı',
			'libraries.tvPosterGallery' => 'Afiş Galerisi',
			'libraries.tvOpenLibrary' => 'Kitaplığı aç',
			'libraries.tvLibraryPosition' => ({required Object index, required Object total}) => '${index} / ${total}',
			'libraries.title' => 'Kitaplıklar',
			'libraries.fallbackTitle' => 'Kitaplık',
			'libraries.scanLibraryFiles' => 'Kitaplık Dosyalarını Tarayınız',
			'libraries.scanLibrary' => 'Kitaplığı Taramak',
			'libraries.analyze' => 'Analiz Et',
			'libraries.analyzeLibrary' => 'Kitaplığı Analiz Et',
			'libraries.refreshMetadata' => 'Meta Verileri Yenile',
			'libraries.emptyTrash' => 'Çöpü Boşalt',
			'libraries.emptyingTrash' => ({required Object title}) => '"${title}" için çöp boşaltılıyor...',
			'libraries.trashEmptied' => ({required Object title}) => '"${title}" için çöp boşaltıldı',
			'libraries.failedToEmptyTrash' => ({required Object error}) => 'Çöp boşaltılamadı: ${error}',
			'libraries.analyzing' => ({required Object title}) => '"${title}" analiz ediliyor...',
			'libraries.analysisStarted' => ({required Object title}) => '"${title}" için analiz başladı',
			'libraries.failedToAnalyze' => ({required Object error}) => 'Kitaplık analiz edilemedi: ${error}',
			'libraries.noLibrariesFound' => 'Kitaplık bulunamadı',
			'libraries.allLibrariesHidden' => 'Tüm kitaplıklar gizli',
			'libraries.hiddenLibrariesCount' => ({required Object count}) => 'Gizli kitaplıklar (${count})',
			'libraries.thisLibraryIsEmpty' => 'Bu kitaplık boş',
			'libraries.noItemsMatchFilters' => 'Etkin filtrelerle eşleşen öge yok',
			'libraries.resetFilters' => 'Filtreleri sıfırla',
			'libraries.all' => 'Tümü',
			'libraries.clearAll' => 'Tümünü Temizle',
			'libraries.scanLibraryConfirm' => ({required Object title}) => '"${title}" kitaplığını taramak istediğinizden emin misiniz?',
			'libraries.analyzeLibraryConfirm' => ({required Object title}) => '"${title}" kitaplığını analiz etmek istediğinizden emin misiniz?',
			'libraries.refreshMetadataConfirm' => ({required Object title}) => '"${title}" kitaplığı için meta verileri yenilemek istediğinizden emin misiniz?',
			'libraries.emptyTrashConfirm' => ({required Object title}) => '"${title}" için çöpü boşaltmak istediğinizden emin misiniz?',
			'libraries.manageLibraries' => 'Kitaplıkları Yönet',
			'libraries.sort' => 'Sırala',
			'libraries.sortBy' => 'Sıralama Ölçütü',
			'libraries.filters' => 'Filtreler',
			'libraries.confirmActionMessage' => 'Bu eylemi gerçekleştirmek istediğinizden emin misiniz?',
			'libraries.showLibrary' => 'Kitaplığı göster',
			'libraries.hideLibrary' => 'Kitaplığı gizle',
			'libraries.libraryOptions' => 'Kitaplık seçenekleri',
			'libraries.content' => 'kitaplık içeriği',
			'libraries.selectLibrary' => 'Kitaplık seç',
			'libraries.filtersWithCount' => ({required Object count}) => 'Filtreler (${count})',
			'libraries.noRecommendations' => 'Öneri bulunmuyor',
			'libraries.noCollections' => 'Bu kitaplıkta koleksiyon yok',
			'libraries.noFoldersFound' => 'Klasör bulunamadı',
			'libraries.folders' => 'klasörler',
			'libraries.tabs.recommended' => 'Önerilenler',
			'libraries.tabs.browse' => 'Göz At',
			'libraries.tabs.collections' => 'Koleksiyonlar',
			'libraries.tabs.playlists' => 'Oynatma Listeleri',
			'libraries.groupings.title' => 'Gruplama',
			'libraries.groupings.all' => 'Tümü',
			'libraries.groupings.movies' => 'Filmler',
			'libraries.groupings.shows' => 'TV Dizileri',
			'libraries.groupings.seasons' => 'Sezonlar',
			'libraries.groupings.episodes' => 'Bölümler',
			'libraries.groupings.artists' => 'Sanatçılar',
			'libraries.groupings.albums' => 'Albümler',
			'libraries.groupings.tracks' => 'Parçalar',
			'libraries.groupings.folders' => 'Klasörler',
			'libraries.filterCategories.genre' => 'Tür',
			'libraries.filterCategories.year' => 'Yıl',
			'libraries.filterCategories.contentRating' => 'İçerik Derecelendirmesi',
			'libraries.filterCategories.tag' => 'Etiket',
			'libraries.filterCategories.unwatched' => 'İzlenmemiş',
			'libraries.filterCategories.unplayed' => 'Oynatılmamış',
			'libraries.filterCategories.favorites' => 'Favoriler',
			'libraries.filterCategories.filePath' => 'Dosya Yolu',
			'libraries.sortLabels.title' => 'Başlık',
			'libraries.sortLabels.dateAdded' => 'Ekleme Tarihi',
			'libraries.sortLabels.releaseDate' => 'Yayınlanma Tarihi',
			'libraries.sortLabels.rating' => 'Puan',
			'libraries.sortLabels.communityRating' => 'Topluluk Puanı',
			'libraries.sortLabels.criticRating' => 'Eleştirmen Puanı',
			'libraries.sortLabels.userRating' => 'Kullanıcı Puanı',
			'libraries.sortLabels.datePlayed' => 'Oynatılma Tarihi',
			'libraries.sortLabels.playCount' => 'Oynatma Sayısı',
			'libraries.sortLabels.productionYear' => 'Yapım Yılı',
			'libraries.sortLabels.runtime' => 'Çalışma Süresi',
			'libraries.sortLabels.officialRating' => 'Resmi Puan',
			'libraries.sortLabels.premiereDate' => 'Prömiyer Tarihi',
			'libraries.sortLabels.startDate' => 'Başlangıç Tarihi',
			'libraries.sortLabels.airTime' => 'Yayın Zamanı',
			'libraries.sortLabels.studio' => 'Stüdyo',
			'libraries.sortLabels.random' => 'Rastgele',
			'libraries.sortLabels.dateShared' => 'Paylaşılma Tarihi',
			'libraries.sortLabels.latestEpisodeAirDate' => 'Son Bölüm Yayın Tarihi',
			'libraries.sortLabels.lastEpisodeDateAdded' => 'Eklenen Son Bölüm Tarihi',
			'libraries.sortLabels.dateDownloaded' => 'İndirme Tarihi',
			'libraries.sortLabels.size' => 'Boyut',
			'libraries.sortLabels.library' => 'Kitaplık',
			'libraries.advancedFilters.include' => 'Dahil et',
			'libraries.advancedFilters.exclude' => 'Hariç tut',
			'libraries.advancedFilters.any' => 'Herhangi biri',
			'libraries.advancedFilters.yes' => 'Evet',
			'libraries.advancedFilters.no' => 'Hayır',
			'libraries.advancedFilters.not' => ({required Object value}) => '${value} değil',
			'libraries.advancedFilters.valueCount' => ({required Object count}) => '${count} seçildi',
			'libraries.advancedFilters.valueCountExcluded' => ({required Object count}) => '${count} hariç tutuldu',
			'libraries.advancedFilters.searchValues' => 'Değerleri ara',
			'libraries.advancedFilters.noValues' => 'Değer yok',
			'libraries.advancedFilters.matchContains' => 'İçerir',
			'libraries.advancedFilters.matchNotContains' => 'içermez',
			'libraries.advancedFilters.matchIs' => 'öyle mi',
			'libraries.advancedFilters.matchIsNot' => 'değil mi',
			'libraries.advancedFilters.matchBeginsWith' => 'Şununla başlar:',
			'libraries.advancedFilters.matchEndsWith' => 'Şununla biter:',
			'libraries.advancedFilters.textHint' => 'Eşleşecek şekilde yazın',
			'libraries.advancedFilters.from' => 'Gönderen',
			'libraries.advancedFilters.to' => 'Kime',
			'libraries.advancedFilters.range' => ({required Object from, required Object to}) => '${from} - ${to}',
			'libraries.advancedFilters.atLeast' => ({required Object value}) => '${value} ve üzeri',
			'libraries.advancedFilters.atMost' => ({required Object value}) => '${value}\'ya kadar',
			'libraries.advancedFilters.dateLastDays' => ({required Object count}) => 'Son ${count} gün',
			'libraries.advancedFilters.dateLastYear' => 'Geçen yıl',
			'libraries.advancedFilters.dateOlderThanDays' => ({required Object count}) => '${count} günden daha eski',
			'libraries.advancedFilters.dateOlderThanYear' => 'Bir yıldan eski',
			'about.title' => 'Hakkında',
			'about.openSourceLicenses' => 'Açık Kaynak Lisansları',
			'about.versionLabel' => ({required Object version}) => 'Sürüm ${version}',
			'about.appDescription' => 'Flutter için şık bir Plex, Jellyfin ve Emby istemcisi',
			'about.customSource' => 'Kaynak kodu',
			'about.basedOnLuroka' => 'Plezy kod tabanı üzerine kurulmuştur',
			'about.viewLicensesDescription' => 'Üçüncü taraf kütüphanelerin lisanslarını görüntüleyin',
			'about.appSection' => 'Uygulama',
			'about.communitySection' => 'Topluluk',
			'about.creditsSection' => 'Kredi',
			'about.legalSection' => 'Yasal',
			'about.versionMeta' => ({required Object version, required Object build, required Object platform}) => 'v${version} (${build}) · ${platform}',
			'about.versionMetaNoBuild' => ({required Object version, required Object platform}) => 'v${version} · ${platform}',
			'about.versionUnavailable' => 'Sürüm kullanılamıyor',
			'about.versionDetails' => 'Sürüm ayrıntıları',
			'about.versionDetailsTitle' => ({required Object version, required Object build}) => 'Luroka ${version} (${build})',
			'about.platformLine' => ({required Object platform}) => 'Platform: ${platform}',
			'about.deviceLine' => ({required Object model}) => 'Cihaz: ${model}',
			'about.packageLine' => ({required Object package}) => 'Paket: ${package}',
			'about.localeLine' => ({required Object locale}) => 'Dil: ${locale}',
			'about.copyDetails' => 'Ayrıntıları kopyala',
			'about.detailsCopied' => 'Uygulama ayrıntıları kopyalandı',
			'about.detailsCopyFailed' => 'Uygulama ayrıntıları kopyalanamadı',
			'about.checkForUpdatesDescription' => 'Daha yeni bir sürüm için GitHub\'a göz atın',
			'about.checkingForUpdates' => 'Güncellemeler kontrol ediliyor…',
			'about.whatsNew' => 'Yenilikler',
			'about.releaseNotesUnavailable' => 'Sürüm notu mevcut değil.',
			'about.sourceCodeDescription' => 'GitHub\'da Luroka',
			'about.reportIssue' => 'Bir sorunu bildirin',
			'about.reportIssueDescription' => 'Neyin yanlış gittiğini bize bildirin',
			'about.documentation' => 'Dokümantasyon',
			'about.documentationDescription' => 'Kurulum, özellikler ve derleme notları',
			'about.upstreamProjectDescription' => 'Edde746 ve katkıda bulunanların hazırladığı açık kaynaklı proje',
			'about.upstreamWebsite' => 'Yukarı akış web sitesi',
			'about.attribution' => 'Veri ve ilişkilendirme',
			'about.attributionDescription' => 'Meta veriler, derecelendirmeler ve ticari markalar',
			'about.attributionBody' => 'Bu ürün TMDB API\'yu kullanır ancak TMDB tarafından onaylanmaz veya onaylanmaz. Popülerlik listeleri, meta veriler ve IMDb derecelendirmeleri Cinemeta tarafından sağlanır. Puanlar kaynak etiketlerini korur.',
			'about.trademarkNotices' => 'Plex, Jellyfin, Emby, Trakt, Simkl, MyAnimeList, AniList, TMDB ve ilgili markalar ilgili sahiplerinin ticari markalarıdır. Luroka onlara bağlı değildir veya onlar tarafından desteklenmemektedir.',
			'about.privacyPolicy' => 'Gizlilik politikası',
			'about.privacyPolicyDescription' => 'Verileriniz nasıl işlenir?',
			'about.gplLicense' => 'GNU GPL-3.0 lisansı',
			'about.gplLicenseDescription' => 'Luroka ücretsiz bir yazılımdır',
			'about.linkOpenFailed' => 'Bu bağlantı açılamadı',
			'about.opensInBrowser' => 'Tarayıcınızda açılır',
			'about.footer' => 'Luroka, GPL-3.0 kapsamındaki ücretsiz bir yazılımdır.',
			'about.copyright' => ({required Object year}) => '© ${year} Luroka katkıda bulunanlar',
			'serverSelection.noServersFoundForAccount' => ({required Object username, required Object email}) => '${username} (${email}) için sunucu bulunamadı',
			'serverSelection.failedToLoadServers' => ({required Object error}) => 'Sunucular yüklenemedi: ${error}',
			'serverSelection.noValidServers' => 'Bu hesapta kullanılabilir sunucu bulunamadı',
			'hubDetail.title' => 'Başlık',
			'hubDetail.releaseYear' => 'Yayın Yılı',
			'hubDetail.dateAdded' => 'Ekleme Tarihi',
			'hubDetail.rating' => 'Puan',
			'hubDetail.noItemsFound' => 'Öge bulunamadı',
			'logs.previousSession' => 'Önceki oturum',
			'logs.currentSession' => 'Geçerli oturum',
			'logs.clearLogs' => 'Günlükleri Temizle',
			'logs.copyLogs' => 'Günlükleri Kopyala',
			'logs.uploadLogs' => 'Günlükleri Yükle',
			'startup.failedTitle' => 'Luroka başlatılamadı',
			'startup.failedBody' => 'Başlatma sırasında bir şeyler ters gitti. Aşağıdaki ayrıntılar neyin başarısız olduğunu gösteriyor.',
			'startup.failedBodyRepairable' => 'Luroka\'nin kayıtlı ayar dosyası hasarlı ve Luroka başlamadan önce yeniden oluşturulması gerekiyor. Tekrar denemek işe yaramaz — Depolama Alanını Onar\'ı seçin.',
			'startup.phaseLabel' => 'Adım',
			'startup.showDetails' => 'Ayrıntıları göster',
			'startup.hideDetails' => 'Ayrıntıları gizle',
			'startup.copyDetails' => 'Ayrıntıları kopyala',
			'startup.detailsCopied' => 'Ayrıntılar panoya kopyalandı',
			'startup.uploadDetails' => 'Ayrıntıları yükle',
			'startup.repairStorage' => 'Depolama Alanını Onar',
			'startup.repairTitle' => 'Kayıtlı veriler onarılsın mı?',
			'startup.repairBodyCommon' => 'Luroka\'nin ayar dosyası hasarlı ve okunamıyor. Onarım, her ayarı varsayılanına sıfırlar.',
			'startup.repairBodyOneCredential' => 'Kayıtlı bir giriş hasarlı ve okunamıyor. Onarım yalnızca onu kaldırır; diğer ayarlarınıza dokunulmaz.',
			'startup.repairBodySignInsKept' => 'Sunucularınız ve profilleriniz giriş yapılı kalmalı.',
			'startup.repairBodySignInsLost' => 'Kayıtlı girişlerinizi koruyan anahtar bu dosyadan kurtarılamıyor, bu yüzden her sunucuya ve profile yeniden giriş yapmanız gerekecek. Medya sunucunuzdaki hiçbir şey etkilenmez.',
			'startup.repairBodySessionsUncertain' => 'Takip hizmetleri (MAL, AniList, Simkl, Trakt) ve Seerr ayrı olarak saklanır; korunup korunmayacakları belirsizdir. Luroka tam olarak neyi koruduğunu size söyleyecek.',
			'startup.repairConfirm' => 'Onar',
			'startup.repairSucceeded' => 'Depolama alanı onarıldı',
			'startup.repairNeedsRestart' => 'Depolama alanı onarıldı — yeniden başlatma gerekli',
			'startup.restartRequiredBody' => 'Verileriniz onarıldı, ancak Luroka\'nin bunları kullanabilmesi için temiz bir başlangıç yapması gerekiyor. Luroka\'yi kapatıp yeniden açın.',
			'startup.quitLuroka' => 'Luroka\'den Çık',
			'startup.repairFailed' => 'Onarım başarısız oldu',
			'startup.repairKeptSignIns' => 'Sunucularınız ve profilleriniz hâlâ giriş yapılı.',
			'startup.repairLostSignIns' => 'Kayıtlı girişlerinizi koruyan anahtar kurtarılamadı. Her sunucuya ve profile yeniden giriş yapmanız gerekecek.',
			'startup.repairLostSessions' => 'En az bir takip hizmeti veya Seerr bağlantısı kayboldu ve yeniden bağlanması gerekiyor.',
			'startup.backupTitle' => 'Hasarlı dosyanın bir kopyası saklandı',
			'startup.backupWarning' => 'Giriş bilgilerinizi içerir. Yüklemeyin veya paylaşmayın.',
			'startup.deleteBackup' => 'Kopyayı Sil',
			'startup.backupDeleted' => 'Kopya silindi.',
			'startup.previousFailureTitle' => 'Luroka geçen sefer başlatılamadı',
			'licenses.relatedPackages' => 'İlgili Paketler',
			'licenses.license' => 'Lisans',
			'licenses.licenseNumber' => ({required Object number}) => 'Lisans ${number}',
			'licenses.licensesCount' => ({required Object count}) => '${count} lisans',
			'licenses.searchHint' => 'Paketleri ara',
			'licenses.noResults' => ({required Object query}) => '"${query}" ile eşleşen paket yok',
			'licenses.clearSearch' => 'Aramayı temizle',
			'navigation.libraries' => 'Kitaplıklar',
			'navigation.downloads' => 'İndirmeler',
			'navigation.liveTv' => 'Canlı TV',
			'navigation.explore' => 'Keşfet',
			'explore.title' => 'Keşfet',
			'explore.selectSource' => 'Kaynak seçin',
			'explore.rows.watchlist' => 'İzleme Listesi',
			'explore.rows.recommendedMovies' => 'Önerilen Filmler',
			'explore.rows.recommendedShows' => 'Önerilen Diziler',
			'explore.rows.trendingMovies' => 'Trend Filmler',
			'explore.rows.trendingShows' => 'Trend Diziler',
			'explore.rows.popularMovies' => 'Popüler Filmler',
			'explore.rows.popularShows' => 'Popüler Diziler',
			'explore.rows.trendingAnime' => 'Trend Animeler',
			'explore.rows.suggestedAnime' => 'Önerilen Animeler',
			'explore.rows.airingAnime' => 'En İyi Yayınlanan Animeler',
			'explore.rows.popularAnime' => 'En Popüler Animeler',
			'explore.rows.trending' => 'Trendler',
			'explore.rows.comingSoon' => 'Yakında',
			'explore.rows.upcomingMovies' => 'Gelecek Filmler',
			'explore.rows.upcomingShows' => 'Gelecek Diziler',
			'explore.status.airing' => 'Yayınlanıyor',
			'explore.status.ended' => 'Bitti',
			'explore.status.canceled' => 'İptal Edildi',
			'explore.status.upcoming' => 'Gelecek',
			'explore.episodeCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n, one: '${n} bölüm', other: '${n} bölüm', ), 
			'explore.cast' => 'Oyuncular',
			'explore.characters' => 'Karakterler',
			'explore.addToWatchlist' => 'İzleme Listesine Ekle',
			'explore.removeFromWatchlist' => 'İzleme Listesinden Kaldır',
			'explore.addedToWatchlist' => 'İzleme listesine eklendi',
			'explore.removedFromWatchlist' => 'İzleme listesinden kaldırıldı',
			'explore.watchlistUpdateFailed' => 'İzleme listesi güncellenemedi',
			'explore.watchlistNoMatch' => 'Bu öğe bir izleme listesiyle eşleştirilemedi',
			'explore.notInLibrary' => 'Kitaplığınızda yok',
			'explore.inTheseLibraries' => 'Bu kitaplıklarda var',
			'explore.checkingLibrary' => 'Kitaplığınız kontrol ediliyor...',
			'explore.libraryCheckFailed' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n, one: '${n} sunucu kontrol edilemedi', other: '${n} sunucu kontrol edilemedi', ), 
			'explore.emptyTitle' => 'Henüz burada bir şey yok',
			'explore.emptyMessage' => ({required Object source}) => '${source} kaynağındaki satırlar içerik bulunduğunda burada görünecektir.',
			'explore.searchHint' => ({required Object source}) => '${source} üzerinde ara',
			'explore.searchEmpty' => ({required Object query}) => '"${query}" için sonuç bulunamadı',
			'explore.searchPrompt' => ({required Object source}) => '${source} üzerinde film ve dizileri arayın.',
			'explore.searchFailed' => 'Arama başarısız. Bağlantınızı kontrol edip tekrar deneyin.',
			'explore.badge.rankPopular' => ({required Object n}) => 'Popülerde #${n}',
			'explore.badge.rankAiring' => ({required Object n}) => 'Yayında #${n}',
			'explore.badge.rankRated' => ({required Object n}) => 'Puanlarda #${n}',
			'explore.badge.rankTrending' => ({required Object n}) => 'Trendde #${n}',
			'explore.badge.rankSeasonal' => ({required Object n, required Object season}) => '#${n} ${season} sezonunda',
			'explore.badge.watchingNow' => ({required Object n}) => '${n} izliyor',
			'explore.badge.available' => 'Mevcut',
			'explore.badge.partiallyAvailable' => 'Kısmen mevcut',
			'explore.badge.availableIn4k' => '4K mevcut',
			'explore.badge.requested' => 'İstendi',
			'explore.badge.pendingApproval' => 'Onay bekliyor',
			'explore.badge.processing' => 'İşleniyor',
			'explore.badge.declined' => 'Reddedildi',
			'explore.badge.requestFailed' => 'İstek başarısız oldu',
			'explore.badge.requested4k' => '4K istendi',
			'explore.badge.seasonsAvailable' => ({required Object available, required Object total}) => '${available}/${total} sezon',
			'explore.badge.nextEpisodeIn' => ({required Object episode, required Object duration}) => 'Bölüm ${episode}, ${duration} içinde',
			'explore.badge.nextAiringIn' => ({required Object duration}) => 'Sıradaki ${duration} içinde',
			'explore.badge.episodesShort' => ({required Object n}) => '${n} blm',
			'explore.badge.minutesPerEpisode' => ({required Object n}) => '${n} dk/blm',
			'explore.badge.adult' => '18+',
			'explore.stats.listed' => ({required Object n}) => '${n} listede',
			'explore.stats.viewersDay' => ({required Object n}) => '${n} bugün izledi',
			'explore.stats.viewersWeek' => ({required Object n}) => '${n} bu hafta izledi',
			'explore.stats.viewersMonth' => ({required Object n}) => '${n} bu ay izledi',
			'explore.stats.viewersYear' => ({required Object n}) => '${n} bu yıl izledi',
			'explore.stats.viewersAllTime' => ({required Object n}) => '${n} izleyici',
			'explore.stats.planning' => ({required Object n}) => '${n} izlemeyi planlıyor',
			'explore.stats.favorited' => ({required Object n}) => '${n} favori',
			'explore.stats.dropRate' => ({required Object percent}) => '${percent} bıraktı',
			'explore.stats.comments' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n, one: '${n} yorum', other: '${n} yorum', ), 
			'explore.stats.votes' => ({required Object n}) => '${n} oy',
			'explore.stats.watching' => ({required Object n}) => '${n} izliyor',
			'explore.stats.completed' => ({required Object n}) => '${n} tamamladı',
			'explore.stats.onHold' => ({required Object n}) => '${n} bekletiyor',
			'explore.stats.dropped' => ({required Object n}) => '${n} bıraktı',
			_ => null,
		} ?? switch (path) {
			'explore.season.winter' => 'Kış',
			'explore.season.spring' => 'İlkbahar',
			'explore.season.summer' => 'Yaz',
			'explore.season.fall' => 'Sonbahar',
			'explore.season.withYear' => ({required Object season, required Object year}) => '${season} ${year}',
			'explore.format.tv' => 'TV',
			'explore.format.tvShort' => 'TV Kısa',
			'explore.format.movie' => 'Film',
			'explore.format.special' => 'Özel',
			'explore.format.ova' => 'OVA',
			'explore.format.ona' => 'ONA',
			'explore.format.music' => 'Müzik',
			'explore.format.other' => 'Diğer',
			'explore.sourceMaterial.original' => 'Orijinal',
			'explore.sourceMaterial.manga' => 'Manga',
			'explore.sourceMaterial.lightNovel' => 'Light novel',
			'explore.sourceMaterial.novel' => 'Roman',
			'explore.sourceMaterial.visualNovel' => 'Görsel roman',
			'explore.sourceMaterial.game' => 'Oyun',
			'explore.sourceMaterial.webComic' => 'Web çizgi romanı',
			'explore.sourceMaterial.musicRelease' => 'Müzik',
			'explore.sourceMaterial.otherMedia' => 'Diğer',
			'explore.creditRole.actor' => 'Aktör',
			'explore.creditRole.director' => 'Yönetmen',
			'explore.creditRole.writer' => 'Senarist',
			'explore.creditRole.producer' => 'Yapımcı',
			'explore.creditRole.creator' => 'Yaratıcı',
			'explore.creditRole.composer' => 'Besteci',
			'explore.relation.prequel' => 'Prequel',
			'explore.relation.sequel' => 'Sequel',
			'explore.relation.sideStory' => 'Yan hikâye',
			'explore.relation.spinOff' => 'Spin-off',
			'explore.relation.alternativeVersion' => 'Alternatif versiyon',
			'explore.relation.summary' => 'Özet',
			'explore.relation.parentStory' => 'Ana hikâye',
			'explore.relation.adaptation' => 'Uyarlama',
			'explore.relation.other' => 'İlgili',
			'explore.broadcast' => ({required Object day, required Object time}) => '${day} ${time} yayınlanır',
			'explore.broadcastWithZone' => ({required Object day, required Object time, required Object timezone}) => '${day} ${time} ${timezone} yayınlanır',
			'explore.detail.originalTitle' => 'Orijinal başlık',
			'explore.detail.alsoKnownAs' => 'Ayrıca bilinen adlar',
			'explore.detail.studios' => 'Stüdyolar',
			'explore.detail.country' => 'Ülke',
			'explore.detail.language' => 'Dil',
			'explore.detail.released' => 'Yayınlanma',
			'explore.detail.physicalRelease' => 'Diskte',
			'explore.detail.ended' => 'Sona erdi',
			'explore.detail.addedOn' => ({required Object date}) => '${date} eklendi',
			'explore.detail.yourRating' => 'Puanınız',
			'explore.detail.budget' => 'Bütçe',
			'explore.detail.revenue' => 'Gişe',
			'explore.detail.contentAdvisory' => 'Yaş sınırı',
			'explore.detail.tags' => 'Etiketler',
			'explore.detail.revealSpoilerTags' => 'Spoiler etiketlerini göster',
			'explore.detail.links' => 'Bağlantılar',
			'explore.detail.watchOn' => 'İzle',
			'explore.detail.watchTrailer' => 'Fragmanı izle',
			'explore.detail.openOn' => ({required Object site}) => '${site}\'de aç',
			'explore.detail.crew' => 'Ekip',
			'explore.detail.ratings' => 'Puanlar',
			'explore.detail.schedule' => 'Yayın takvimi',
			'explore.detail.recommendedByUsers' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n, one: '${n} kullanıcı önerdi', other: '${n} kullanıcı önerdi', ), 
			'explore.detail.recommendedBy' => ({required Object who}) => '${who} tarafından önerildi',
			'explore.detail.favoritedBy' => ({required Object who}) => '${who} tarafından favorilendi',
			'explore.detail.unairedEpisodes' => ({required Object n}) => '${n} henüz yayınlanmadı',
			'explore.detail.recommendedByPercent' => ({required Object percent}) => 'İzleyicilerin ${percent} tarafından önerildi',
			'explore.detail.relatedTitles' => 'İlgili yapımlar',
			'explore.detail.background' => 'Arka plan',
			'explore.totalResults' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n, one: '${n} sonuç', other: '${n} sonuç', ), 
			'liveTv.title' => 'Canlı TV',
			'liveTv.guide' => 'Rehber',
			'liveTv.noChannels' => 'Kullanılabilir kanal yok',
			'liveTv.noDvr' => 'Hiçbir sunucuda DVR yapılandırılmadı',
			'liveTv.serverUnavailable' => 'Canlı TV sunucusu kullanılabilir değil.',
			'liveTv.serverNotConnected' => 'Canlı TV sunucusu bağlı değil.',
			'liveTv.noPrograms' => 'Program verisi bulunmuyor',
			'liveTv.liveStreamFailed' => 'Canlı akış başarısız oldu',
			'liveTv.unknownProgram' => 'Bilinmeyen Program',
			'liveTv.unknownHub' => 'Bilinmiyor',
			'liveTv.unknownError' => 'Bilinmeyen hata',
			'liveTv.channelNumber' => ({required Object number}) => 'Kanal ${number}',
			'liveTv.unknownChannel' => 'Bilinmeyen kanal',
			'liveTv.live' => 'CANLI',
			'liveTv.reloadGuide' => 'Rehberi Yeniden Yükle',
			'liveTv.searchGuide' => 'Rehberde Ara',
			'liveTv.searchHint' => 'Kanal ve program ara',
			'liveTv.searchNoResults' => ({required Object query}) => '"${query}" için eşleşme bulunamadı',
			'liveTv.channelsSection' => 'Kanallar',
			'liveTv.programsSection' => 'Programlar',
			'liveTv.now' => 'Şimdi',
			'liveTv.today' => 'Bugün',
			'liveTv.tomorrow' => 'Yarın',
			'liveTv.midnight' => 'Gece Yarısı',
			'liveTv.overnight' => 'Gece Boyunca',
			'liveTv.morning' => 'Sabah',
			'liveTv.daytime' => 'Gündüz',
			'liveTv.evening' => 'Akşam',
			'liveTv.lateNight' => 'Gece Geç Saatler',
			'liveTv.whatsOn' => 'Şimdi Ne Var?',
			'liveTv.watchChannel' => 'Kanalı İzle',
			'liveTv.favorites' => 'Favoriler',
			'liveTv.reorderFavorites' => 'Favorileri Yeniden Sırala',
			'liveTv.noFavoriteChannels' => 'Favori kanal yok',
			'liveTv.noFavoriteChannelsHint' => 'Tüm kanalları gösterin, ardından favorilerinize eklemek için bir kanalı basılı tutun.',
			'liveTv.showAllChannels' => 'Tüm kanalları göster',
			'liveTv.favoritesLoadFailed' => 'Favoriler yüklenemedi. Bağlantınızı kontrol edip tekrar deneyin.',
			'liveTv.favoritesUpdateFailed' => 'Favoriler güncellenemedi. Bağlantınızı kontrol edip tekrar deneyin.',
			'liveTv.joinSession' => 'Devam Eden Oturuma Katıl',
			'liveTv.watchFromStart' => ({required Object minutes}) => 'Baştan izle (${minutes} dk önce)',
			'liveTv.watchLive' => 'Canlı İzle',
			'liveTv.goToLive' => 'Canlıya Git',
			'liveTv.record' => 'Kaydet',
			'liveTv.recordEpisode' => 'Bölümü Kaydet',
			'liveTv.recordSeries' => 'Diziyi Kaydet',
			'liveTv.recordOptions' => 'Kayıt Seçenekleri',
			'liveTv.saveTo' => 'Şuraya kaydet',
			'liveTv.recordings' => 'Kayıtlar',
			'liveTv.scheduledRecordings' => 'Planlananlar',
			'liveTv.recordingRules' => 'Kayıt Kuralları',
			'liveTv.noScheduledRecordings' => 'Kaydedilecek planlanmış bir şey yok',
			'liveTv.manageRecording' => 'Kaydı yönet',
			'liveTv.cancelRecording' => 'Kaydı iptal et',
			'liveTv.cancelRecordingTitle' => 'Bu kayıt iptal edilsin mi?',
			'liveTv.cancelRecordingMessage' => ({required Object title}) => '${title} artık kaydedilmeyecek.',
			'liveTv.deleteRule' => 'Kuralı sil',
			'liveTv.deleteRuleTitle' => 'Kayıt kuralı silinsin mi?',
			'liveTv.deleteRuleMessage' => ({required Object title}) => '${title} dizisinin gelecek bölümleri kaydedilmeyecek.',
			'liveTv.recordingScheduled' => 'Kayıt planlandı',
			'liveTv.alreadyScheduled' => 'Bu program zaten planlanmış',
			'liveTv.dvrAdminRequired' => 'DVR ayarları bir yönetici hesabı gerektirir',
			'liveTv.recordingFailed' => 'Kayıt planlanamadı',
			'liveTv.recordingTargetMissing' => 'Kayıt kitaplığı belirlenemedi',
			'liveTv.recordNotAvailable' => 'Bu program için kayıt kullanılamıyor',
			'liveTv.recordingCancelled' => 'Kayıt iptal edildi',
			'liveTv.recordingRuleDeleted' => 'Kayıt kuralı silindi',
			'liveTv.processRecordingRules' => 'Kuralları yeniden değerlendir',
			'liveTv.recordingInProgress' => 'Şimdi kaydediliyor',
			'liveTv.recordingsCount' => ({required Object count}) => '${count} planlandı',
			'liveTv.editRule' => 'Kuralı düzenle',
			'liveTv.editRuleAction' => 'Düzenle',
			'liveTv.recordingRuleUpdated' => 'Kayıt kuralı güncellendi',
			'liveTv.guideReloadRequested' => 'Rehber yenilemesi istendi',
			'liveTv.guideReloadFailed' => 'Rehber yenilenemedi',
			'liveTv.rulesProcessRequested' => 'Kuralın yeniden değerlendirilmesi istendi',
			'liveTv.rulesProcessFailed' => 'Kayıt kuralları yeniden değerlendirilemedi',
			'liveTv.recordShow' => 'Programı kaydet',
			'liveTv.recordSettings.startEarly' => 'Erken başlat (saniye)',
			'liveTv.recordSettings.endLate' => 'Geç bitir (saniye)',
			'liveTv.recordSettings.newOnly' => 'Yalnızca yeni bölümler',
			'liveTv.recordSettings.anyChannel' => 'Herhangi bir kanalda kaydet',
			'liveTv.recordSettings.anyTime' => 'Herhangi bir saatte kaydet',
			'liveTv.recordSettings.skipInLibrary' => 'Kitaplıkta zaten bulunan bölümleri atla',
			'liveTv.recordSettings.keepUpTo' => 'Saklanacak bölüm sayısı',
			'liveTv.recordSettings.keepUpToHint' => '0 tüm bölümleri saklar',
			'liveTv.startingInMinutes' => ({required Object minutes}) => '${minutes} dk içinde başlıyor',
			'liveTv.dayAtTime' => ({required Object day, required Object time}) => '${day} saat ${time}',
			'liveTv.invalidPlaybackData' => ({required Object product}) => '${product} geçersiz Canlı TV oynatma verileri döndürdü',
			'liveTv.failedToStartChannel' => 'Canlı kanal başlatılamadı',
			'liveTv.failedToBuildStreamUrl' => 'Akış URL\'si oluşturulamadı',
			'liveTv.playbackStartFailed' => ({required Object reason}) => 'Kanal başlatılamadı: ${reason}',
			'liveTv.channelSwitchFailed' => ({required Object reason}) => 'Kanal değiştirilemedi: ${reason}',
			'collections.title' => 'Koleksiyonlar',
			'collections.collection' => 'Koleksiyon',
			'collections.empty' => 'Koleksiyon boş',
			'collections.deleteCollection' => 'Koleksiyonu Sil',
			'collections.deleteConfirm' => ({required Object title}) => '"${title}" silinsin mi? Bu işlem geri alınamaz.',
			'collections.deleted' => 'Koleksiyon silindi',
			'collections.deleteFailed' => 'Koleksiyon silinemedi',
			'collections.deleteFailedWithError' => ({required Object error}) => 'Koleksiyon silinemedi: ${error}',
			'collections.selectCollection' => 'Koleksiyon Seç',
			'collections.collectionName' => 'Koleksiyon Adı',
			'collections.enterCollectionName' => 'Koleksiyon adını girin',
			'collections.addedToCollection' => 'Koleksiyona eklendi',
			'collections.errorAddingToCollection' => 'Koleksiyona eklenemedi',
			'collections.created' => 'Koleksiyon oluşturuldu',
			'collections.removeFromCollection' => 'Koleksiyondan kaldır',
			'collections.removeFromCollectionConfirm' => ({required Object title}) => '"${title}" bu koleksiyondan kaldırılsın mı?',
			'collections.removedFromCollection' => 'Koleksiyondan kaldırıldı',
			'collections.removeFromCollectionFailed' => 'Koleksiyondan kaldırılamadı',
			'collections.removeFromCollectionError' => ({required Object error}) => 'Koleksiyondan kaldırılırken hata: ${error}',
			'collections.searchCollections' => 'Koleksiyonlarda ara...',
			'playlists.title' => 'Oynatma Listeleri',
			'playlists.playlist' => 'Oynatma Listesi',
			'playlists.noPlaylists' => 'Oynatma listesi bulunamadı',
			'playlists.create' => 'Oynatma Listesi Oluştur',
			'playlists.playlistName' => 'Oynatma Listesi Adı',
			'playlists.enterPlaylistName' => 'Oynatma listesi adını girin',
			'playlists.delete' => 'Oynatma Listesini Sil',
			'playlists.removeItem' => 'Oynatma Listesinden Kaldır',
			'playlists.smartPlaylist' => 'Akıllı Oynatma Listesi',
			'playlists.itemCount' => ({required Object count}) => '${count} öge',
			'playlists.oneItem' => '1 öge',
			'playlists.emptyPlaylist' => 'Bu oynatma listesi boş',
			'playlists.deleteConfirm' => 'Oynatma Listesi Silinsin mi?',
			'playlists.deleteMessage' => ({required Object name}) => '"${name}" listesini silmek istediğinizden emin misiniz?',
			'playlists.created' => 'Oynatma listesi oluşturuldu',
			'playlists.deleted' => 'Oynatma listesi silindi',
			'playlists.itemAdded' => 'Oynatma listesine eklendi',
			'playlists.itemRemoved' => 'Oynatma listesinden kaldırıldı',
			'playlists.selectPlaylist' => 'Oynatma Listesi Seç',
			'playlists.searchPlaylists' => 'Oynatma listelerinde ara...',
			'playlists.errorCreating' => 'Oynatma listesi oluşturulamadı',
			'playlists.errorDeleting' => 'Oynatma listesi silinemedi',
			'playlists.errorLoading' => 'Oynatma listeleri yüklenemedi',
			'playlists.errorAdding' => 'Oynatma listesine eklenemedi',
			'playlists.errorReordering' => 'Oynatma listesi ögesi yeniden sıralanamadı',
			'playlists.errorRemoving' => 'Oynatma listesinden kaldırılamadı',
			'music.classicView' => 'Klasik',
			'music.vinylView' => 'Plak',
			'music.goToAlbum' => 'Albüme git',
			'music.goToArtist' => 'Sanatçıya git',
			'music.instantMix' => 'Anında Karışım',
			'music.playNext' => 'Sonrakini oynat',
			'music.addToQueue' => 'Kuyruğa ekle',
			'music.discNumber' => ({required Object n}) => 'Disk ${n}',
			'music.trackCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n, one: '${n} parça', other: '${n} parça', ), 
			'music.nowPlaying' => 'Şimdi Oynatılıyor',
			'music.playingFrom' => ({required Object title}) => '${title} kaynağından oynatılıyor',
			'music.queue' => 'Kuyruk',
			'music.clearQueue' => 'Kuyruğu temizle',
			'music.lyrics' => 'Şarkı Sözleri',
			'music.noLyrics' => 'Şarkı sözü bulunmuyor',
			'music.sleepTimer' => 'Uyku zamanlayıcısı',
			'music.sleepTimerEndOfTrack' => 'Parçanın sonu',
			'music.sleepTimerMinutes' => ({required Object n}) => '${n} dakika',
			'music.stopPlayback' => 'Oynatmayı durdur',
			'music.previousTrack' => 'Önceki parça',
			'music.nextTrack' => 'Sonraki parça',
			'music.repeat' => 'Tekrarla',
			'music.repeatAll' => 'Tümünü tekrarla',
			'music.repeatOne' => 'Tekini tekrarla',
			'music.instantMixNoServer' => 'Anında miks için kullanılabilir sunucu yok',
			'music.instantMixFailed' => 'Anında miks yüklenemedi',
			'music.instantMixEmpty' => 'Anında miks hiç parça getirmedi',
			'music.noAudioUrl' => ({required Object track}) => '${track} için kullanılabilir ses URL\'si yok',
			'music.discography.singlesAndEps' => 'Single ve EP\'ler',
			'music.discography.live' => 'Canlı',
			'music.discography.compilations' => 'Derlemeler',
			'watchTogether.title' => 'Birlikte İzle',
			'watchTogether.description' => 'Arkadaşlarınızla ve ailenizle eş zamanlı içerik izleyin',
			'watchTogether.createRoom' => 'Oda Oluştur',
			'watchTogether.creatingRoom' => 'Oda oluşturuluyor...',
			'watchTogether.joinRoom' => 'Odaya Katıl',
			'watchTogether.joiningRoom' => 'Odaya bağlanılıyor...',
			'watchTogether.connecting' => 'Bağlanıyor...',
			'watchTogether.relayPublic' => 'Odalar halka açık Açık Nöbet Partisi yayınlarını kullanır.',
			'watchTogether.relayCustom' => ({required Object url}) => 'Odalar ${url} adresindeki aktarmanızı kullanır.',
			'watchTogether.recentRooms' => 'Son Odalar',
			'watchTogether.roomActions' => 'Oda işlemleri',
			'watchTogether.renameRoom' => 'Odayı Yeniden Adlandır',
			'watchTogether.removeRoom' => 'Kaldır',
			'watchTogether.enterRoomCode' => 'Toplantı sahibinden gelen 6 karakterli kodu girin.',
			'watchTogether.roomCode' => 'Oda Kodu',
			'watchTogether.paste' => 'Yapıştır',
			'watchTogether.noCodeInClipboard' => 'Panoda oda kodu yok',
			'watchTogether.copyCode' => 'Kodu Kopyala',
			'watchTogether.codeCopied' => 'Oda kodu kopyalandı',
			'watchTogether.shareInvite' => 'Daveti Paylaş',
			'watchTogether.qrShare' => 'QR kodunu paylaşın',
			'watchTogether.qrHint' => 'Bu odaya katılmak için Luroka uygulamasıyla tarayın.',
			'watchTogether.phasePlaying' => 'Oynanıyor',
			'watchTogether.phasePaused' => 'Duraklatıldı',
			'watchTogether.phaseWaiting' => 'Herkesi bekliyorum',
			'watchTogether.inviteCopied' => 'Davet kopyalandı. Bunu bir mesaja yapıştırın.',
			'watchTogether.inviteMessage' => ({required Object code}) => 'Luroka\'daki Watch Together odama katılın: luroka://watch?code=${code} — veya Watch Together\'ı açın ve ${code} girin.',
			'watchTogether.openSessionControls' => 'Birlikte İzle oturum kontrollerini aç',
			'watchTogether.reconnecting' => 'Yeniden bağlanılıyor...',
			'watchTogether.reconnectingDescription' => 'Bağlantı kesildi. Otomatik olarak odaya yeniden katılırsınız.',
			'watchTogether.connected' => 'Bağlı',
			'watchTogether.disconnected' => 'Bağlantı kesildi',
			'watchTogether.youAreHost' => 'Kurucu sizsiniz',
			'watchTogether.hostedBy' => ({required Object name}) => 'Ev sahibi: ${name}',
			'watchTogether.hostControlsPlayback' => 'Oynatmayı kurucu kontrol eder',
			'watchTogether.anyoneCanControl' => 'Oynatmayı herkes kontrol edebilir',
			'watchTogether.roomLocked' => 'Oda kilitli',
			'watchTogether.nowPlaying' => 'Şimdi Oynanıyor',
			'watchTogether.nothingPlaying' => 'Hiçbir şey oynatılmıyor',
			'watchTogether.nothingPlayingHost' => 'Odayla paylaşmak için herhangi bir kütüphaneden bir şey çalın.',
			'watchTogether.nothingPlayingGuest' => 'Sunucu bir şey oynattığında burada açılır.',
			'watchTogether.notShareable' => 'Bu videonun katalog eşleşmesi yok, dolayısıyla yalnızca aynı sunucuya erişimi olan kişiler videoyu oynatabilir.',
			'watchTogether.searching' => 'Bu videoyu kütüphanelerinizde mi arıyorsunuz?',
			'watchTogether.yourCopy' => 'Kopyanız',
			'watchTogether.sharingYourCopy' => 'Kopyanızı paylaşıyorsunuz',
			'watchTogether.playingOtherLength' => ({required Object difference}) => 'Kopyanız oynatılıyor, ${difference}',
			'watchTogether.mismatchTitle' => 'Kopyanız Farklı Uzunlukta',
			'watchTogether.mismatchDescription' => ({required Object difference}) => 'Size en yakın kopya, odanın videosundan ${difference}\'dur. Başka bir kesim veya versiyon olabilir.',
			'watchTogether.playAnyway' => 'Yine de Oyna',
			'watchTogether.chooseAnotherCopy' => 'Başka Bir Kopya Seçin',
			'watchTogether.dontPlay' => 'Oynama',
			'watchTogether.unavailableTitle' => 'Bu videonuz yok',
			'watchTogether.unavailableDescription' => 'Luroka bunu kitaplıklarınızda bulamadı. Bir kopyasını kendiniz seçin veya tekrar arayın.',
			'watchTogether.chooseCopy' => 'Bir Kopya Seçin',
			'watchTogether.searchAgain' => 'Tekrar Ara',
			'watchTogether.noCandidates' => 'Kütüphanelerinizde kopya bulunamadı.',
			'watchTogether.choiceFailed' => 'Bu kopya oda için oynatılamadı',
			'watchTogether.lengthLonger' => ({required Object duration}) => '${duration} daha uzun',
			'watchTogether.lengthShorter' => ({required Object duration}) => '${duration} daha kısa',
			'watchTogether.lengthSame' => 'Aynı uzunluk',
			'watchTogether.lengthUnknown' => 'Uzunluk bilinmiyor',
			'watchTogether.joinCurrentPlayback' => 'Mevcut Oynatmaya Katıl',
			'watchTogether.joinCurrentPlaybackDescription' => 'Kurucunun şu anda izlediği şeye doğrudan atlayın',
			'watchTogether.stopMedia' => 'Herkes İçin Videoyu Durdurun',
			'watchTogether.syncOffset' => 'Senkronizasyon Ofseti',
			'watchTogether.syncOffsetDescription' => 'Videonuz odanın önünde veya arkasında çalışıyorsa kaydırın.',
			'watchTogether.offsetHint' => ({required Object difference}) => 'Kopyanız odanın videosundan ${difference}.',
			'watchTogether.applyDifference' => ({required Object offset}) => '${offset}\'yu kullanın',
			'watchTogether.offsetMinusSecond' => '-1 sn',
			'watchTogether.offsetMinusTenth' => '-100 ms',
			'watchTogether.offsetPlusTenth' => '+100 ms',
			'watchTogether.offsetPlusSecond' => '+1 sn',
			'watchTogether.participants' => 'Katılımcılar',
			'watchTogether.participantCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(n, one: '${n} katılımcısı', other: '${n} katılımcıları', ), 
			'watchTogether.hostBadge' => 'KURUCU',
			'watchTogether.nameYou' => ({required Object name}) => '${name} (Siz)',
			'watchTogether.playerIdle' => 'Boşta',
			'watchTogether.playerLoading' => 'Yükleniyor',
			'watchTogether.playerReady' => 'Hazır',
			'watchTogether.playerBuffering' => 'Tamponlama',
			'watchTogether.matchSearching' => 'Aranıyor',
			'watchTogether.matchMatched' => 'Videosu var',
			'watchTogether.matchMismatched' => 'Farklı uzunluk',
			'watchTogether.matchUnavailable' => 'Videosu yok',
			'watchTogether.participantOffset' => ({required Object offset}) => 'Ofset ${offset}',
			'watchTogether.makeHost' => 'Kurucu Yap',
			'watchTogether.makeHostQuestion' => 'Kuruculuk Aktarılsın mı?',
			'watchTogether.makeHostConfirm' => ({required Object name}) => '${name} oynatmayı kontrol edecek ve oturumu herkes için yönetecek.',
			'watchTogether.transfer' => 'Aktar',
			'watchTogether.removeParticipant' => 'Odadan Kaldır',
			'watchTogether.removeParticipantQuestion' => ({required Object name}) => '${name} kaldırılsın mı?',
			'watchTogether.removeParticipantConfirm' => ({required Object name}) => '${name} odadan çıkar. Odayı kilitlemediğiniz sürece kodla tekrar katılabilirler.',
			'watchTogether.remove' => 'Kaldır',
			'watchTogether.roomSettings' => 'Oda Ayarları',
			'watchTogether.letEveryoneControl' => 'Herkesin Oynatmayı Kontrol Etmesine İzin Verin',
			'watchTogether.lockRoom' => 'Kilit Odası',
			'watchTogether.lockRoomDescription' => 'Yeni kimse katılamaz',
			'watchTogether.leaveRoom' => 'Odadan Ayrıl',
			'watchTogether.leaveRoomQuestion' => 'Odadan ayrılmak mı istiyorsunuz?',
			'watchTogether.leaveRoomConfirm' => 'Oda koduyla tekrar katılabilirsiniz.',
			'watchTogether.leave' => 'Ayrıl',
			'watchTogether.endRoom' => 'Son Oda',
			'watchTogether.endRoomQuestion' => 'Bitiş Odası mı?',
			'watchTogether.endRoomConfirm' => 'Bu herkes için odanın sonunu getirir.',
			'watchTogether.end' => 'Bitir',
			'watchTogether.playBlockedTitle' => 'Oynatma başlamadı',
			'watchTogether.playBlockedDescription' => 'Odayı izlemeye başlamak için oynat tuşuna basın.',
			'watchTogether.notices.pressedPlay' => ({required Object name}) => '${name} oynat tuşuna basıldı',
			'watchTogether.notices.playbackStarted' => 'Oynatma başladı',
			'watchTogether.notices.paused' => ({required Object name}) => '${name} duraklattı',
			'watchTogether.notices.playbackPaused' => 'Oynatma duraklatıldı',
			'watchTogether.notices.jumpedTo' => ({required Object name, required Object position}) => '${name}, ${position}\'ya atladı',
			'watchTogether.notices.roomJumpedTo' => ({required Object position}) => '${position}\'ya atlandı',
			'watchTogether.notices.changedSpeed' => ({required Object name, required Object speed}) => '${name} hızı ${speed} olarak ayarladı',
			'watchTogether.notices.speedChanged' => ({required Object speed}) => 'Hız ${speed} olarak ayarlandı',
			'watchTogether.notices.startedMedia' => ({required Object name, required Object title}) => '${name} ${title}\'yu başlattı',
			'watchTogether.notices.mediaStarted' => ({required Object title}) => 'Şu anda ${title} oynuyorum',
			'watchTogether.notices.stoppedMedia' => ({required Object name}) => '${name} videoyu durdurdu',
			'watchTogether.notices.mediaStopped' => 'Video durduruldu',
			'watchTogether.notices.waitingFor' => ({required Object name}) => '${name} bekleniyor...',
			'watchTogether.notices.waitingForSomeone' => 'Birinin yetişmesini bekliyorum...',
			'watchTogether.notices.finished' => 'Bitmiş',
			'watchTogether.notices.hostChangedTo' => ({required Object name}) => '${name} artık kurucu',
			'watchTogether.notices.youAreNowHost' => 'Artık kurucu sizsiniz',
			'watchTogether.notices.joined' => ({required Object name}) => '${name} katıldı',
			'watchTogether.notices.left' => ({required Object name}) => '${name} ayrıldı',
			'watchTogether.notices.controlRefused' => 'Yalnızca toplantı sahibi oynatmayı kontrol edebilir',
			'watchTogether.notices.searchFailed' => 'Odanın videosu için bazı sunucular aranamadı',
			'watchTogether.notices.playBlocked' => 'Başlamak için oynat tuşuna basın',
			'watchTogether.notices.shareFailed' => 'Bu video odayla paylaşılamadı',
			'watchTogether.notices.notShared' => 'İndirilen videolar odayla paylaşılmaz',
			'watchTogether.notices.openFailed' => 'Odanın videosu açılamadı',
			'watchTogether.ended.ended' => 'Ev sahibi odayı kapattı',
			'watchTogether.ended.kicked' => 'Odadan çıkarıldınız',
			'watchTogether.ended.expired' => 'Odanın süresi doldu',
			'watchTogether.ended.replaced' => 'Bu odaya başka bir cihazda katıldınız',
			'watchTogether.ended.lost' => 'Odayla bağlantı kesildi',
			'watchTogether.errors.invalidCode' => 'Bu bir oda kodu değil. Kodlar 0, 1, I, L veya O olmadan 6 harf ve rakamdan oluşur.',
			'watchTogether.errors.roomNotFound' => 'Hiçbir odada bu kod yok. Bitmiş olabilir.',
			'watchTogether.errors.roomFull' => 'O oda dolu.',
			'watchTogether.errors.roomLocked' => 'Ev sahibi o odayı kilitledi.',
			'watchTogether.errors.relayFull' => 'Watch Together şu anda meşgul. Daha sonra tekrar deneyin.',
			'watchTogether.errors.unreachable' => 'Birlikte İzle yayınına ulaşılamadı. Bağlantınızı kontrol edin.',
			'watchTogether.errors.rateLimited' => 'Çok fazla deneme. Bir süre bekleyip tekrar deneyin.',
			'watchTogether.errors.clientBlocked' => 'Luroka\'nun bu sürümü röleyi kullanamaz. Uygulamayı güncelleyin.',
			'watchTogether.errors.forbidden' => 'Bunu yalnızca ev sahibi yapabilir.',
			'watchTogether.errors.notInRoom' => 'Bir odada değilsin.',
			'watchTogether.errors.alreadyInRoom' => 'Zaten bir odadasın.',
			'watchTogether.errors.resumeFailed' => 'Odaya yeniden katılamadım.',
			'watchTogether.errors.unsupported' => 'Röle bunu desteklemiyor.',
			'watchTogether.errors.generic' => 'Bir şeyler ters gitti. Tekrar deneyin.',
			'watchTogether.untitledEpisode' => ({required Object number}) => 'Bölüm ${number}',
			'downloads.title' => 'İndirmeler',
			'downloads.manage' => 'Yönet',
			'downloads.tvShows' => 'TV Dizileri',
			'downloads.movies' => 'Filmler',
			'downloads.music' => 'Müzik',
			'downloads.tracksQueued' => ({required Object count}) => 'İndirmek için ${count} parça kuyruğa alındı',
			'downloads.noDownloads' => 'Henüz indirme yok',
			'downloads.noDownloadsDescription' => 'İndirilen içerik çevrimdışı izlemek için burada görünecektir',
			'downloads.downloadNow' => 'İndir',
			'downloads.deleteDownload' => 'İndirmeyi sil',
			'downloads.retryDownload' => 'İndirmeyi tekrar dene',
			'downloads.downloadQueued' => 'İndirme kuyruğa alındı',
			'downloads.downloadResumed' => 'İndirme devam ettirildi',
			'downloads.serverErrorBitrate' => 'Sunucu hatası: dosya uzak bit hızı sınırını aşıyor olabilir',
			'downloads.storageFull' => 'Kullanılabilir depolama alanını korumak için indirmeler durduruldu. Alan boşaltın veya başka bir indirme konumu seçin, ardından tekrar deneyin.',
			'downloads.storageUnavailable' => 'Kullanılabilir depolama alanı kontrol edilemediği için indirmeler durduruldu. İndirme konumunu kontrol edip tekrar deneyin.',
			'downloads.episodesQueued' => ({required Object count}) => 'İndirmek için ${count} bölüm kuyruğa alındı',
			'downloads.downloadDeleted' => 'İndirme silindi',
			'downloads.deleteConfirm' => ({required Object title}) => '"${title}" bu cihazdan silinsin mi?',
			'downloads.deleteCollectionDownloads' => 'İndirilenleri sil',
			'downloads.deleteCollectionDownloadsConfirm' => ({required Object title}) => 'Bu cihazdaki "${title}" dosyasındaki tüm indirmeler silinsin mi?',
			'downloads.collectionDownloadsDeleted' => 'İndirilenler silindi',
			'downloads.cancelledDownloadTitle' => 'İptal Edilen İndirme',
			'downloads.cancelledDownloadMessage' => 'Bu indirme iptal edildi. Ne yapmak istersiniz?',
			'downloads.allEpisodesAlreadyDownloaded' => 'Tüm bölümler zaten indirildi',
			'downloads.resumeDownload' => 'İndirmeyi devam ettir',
			'downloads.cancelledDownload' => 'İptal edilen indirme',
			'downloads.syncingFile' => ({required Object file, required Object status}) => '${file} (${status} eşitleniyor)',
			'downloads.downloadedFileClickToComplete' => ({required Object file}) => 'İndirildi ${file} - Tamamlamak için tıklayın',
			'downloads.partialDownloadClickToComplete' => 'Kısmen indirildi - Tamamlamak için tıklayın',
			'downloads.deleting' => 'Siliniyor...',
			'downloads.deletingWithProgress' => ({required Object title, required Object current, required Object total}) => '${title} siliniyor... (${current} / ${total})',
			'downloads.queuedTooltip' => 'Kuyrukta',
			'downloads.queuedFilesTooltip' => ({required Object files}) => 'Kuyruğa alınan dosyalar: ${files}',
			'downloads.downloadingTooltip' => 'İndiriliyor...',
			'downloads.downloadingFilesTooltip' => ({required Object files}) => 'İndirilen dosyalar: ${files}',
			'downloads.noDownloadsTree' => 'İndirme yok',
			'downloads.pauseAll' => 'Tümünü duraklat',
			'downloads.resumeAll' => 'Tümünü devam ettir',
			'downloads.retryAll' => 'Tümünü yeniden dene',
			'downloads.retryFailed' => 'Başarısız indirmeleri yeniden deneyin',
			'downloads.deleteAll' => 'Tümünü sil',
			'downloads.selectVersion' => 'Sürüm Seç',
			'downloads.allEpisodes' => 'Tüm bölümler',
			'downloads.unwatchedOnly' => 'Yalnızca izlenmeyenler',
			'downloads.nextNUnwatched' => ({required Object count}) => 'Sonraki ${count} izlenmeyen',
			'downloads.customAmount' => 'Özel miktar...',
			'downloads.includeSpecials' => 'Özel Bölümleri Dahil Et',
			'downloads.howManyEpisodes' => 'Kaç bölüm?',
			'downloads.invalidEpisodeCount' => 'Geçerli bir bölüm sayısı girin.',
			'downloads.keepSynced' => 'Eşitlenmiş tut',
			'downloads.downloadOnce' => 'Bir kez indir',
			'downloads.keepNUnwatched' => ({required Object count}) => '${count} izlenmeyen bölümü tut',
			'downloads.editSyncRule' => 'Eşitleme kuralını düzenle',
			'downloads.removeSyncRule' => 'Eşitleme kuralını kaldır',
			'downloads.removeSyncRuleConfirm' => ({required Object title}) => '"${title}" eşitlemesi durdurulsun mu? İndirilen bölümler saklanacaktır.',
			'downloads.removeListSyncRuleConfirm' => ({required Object title}) => '"${title}" eşitlemesi durdurulsun mu?',
			'downloads.deleteSyncRuleDownloads' => 'İlişkili indirmeleri de sil',
			'downloads.deleteSyncRuleDownloadsDescription' => 'Başka bir eşitleme kuralı veya profil tarafından kullanılan indirmeler saklanır.',
			'downloads.syncRuleCreated' => ({required Object count}) => 'Eşitleme kuralı oluşturuldu — ${count} izlenmeyen bölüm saklanıyor',
			'downloads.syncRuleUpdated' => 'Eşitleme kuralı güncellendi',
			'downloads.syncRuleRemoved' => 'Eşitleme kuralı kaldırıldı',
			'downloads.syncRuleAndDownloadsRemoved' => 'Eşitleme kuralı ve ilişkili indirmeler kaldırıldı',
			'downloads.syncRuleCleanupBusy' => 'Eşitleme kuralları şu anda güncelleniyor. Birazdan tekrar deneyin.',
			'downloads.syncRuleCleanupUnavailable' => 'İlişkili indirmeler güvenli biçimde belirlenemedi. Sunucuya yeniden bağlanıp tekrar deneyin veya kuralı indirmeleri silmeden kaldırın.',
			'downloads.syncedNewEpisodes' => ({required Object title, required Object count}) => '${title} için ${count} yeni bölüm eşitlendi',
			'downloads.activeSyncRules' => 'Eşitleme kuralları',
			'downloads.noSyncRules' => 'Eşitleme kuralı yok',
			'downloads.manageSyncRule' => 'Eşitlemeyi yönet',
			'downloads.editEpisodeCount' => 'Bölüm sayısı',
			'downloads.editSyncFilter' => 'Eşitleme filtresi',
			'downloads.syncAllItems' => 'Tüm ögeler eşitleniyor',
			'downloads.syncUnwatchedItems' => 'İzlenmeyen ögeler eşitleniyor',
			'downloads.syncRuleServerContext' => ({required Object server, required Object status}) => 'Sunucu: ${server} • ${status}',
			'downloads.syncRuleAvailable' => 'Kullanılabilir',
			'downloads.syncRuleOffline' => 'Çevrimdışı',
			'downloads.syncRuleSignInRequired' => 'Giriş gerekli',
			'downloads.syncRuleAccessDenied' => 'Erişim reddedildi',
			'downloads.syncRuleNotAvailableForProfile' => 'Mevcut profil için kullanılamaz',
			'downloads.syncRuleUnknownServer' => 'Bilinmeyen sunucu',
			'downloads.syncRuleListCreated' => 'Eşitleme kuralı oluşturuldu',
			'downloads.backgroundWarning.bannerBlocked' => 'Uygulamadan çıktığınızda indirmeler duracak',
			'downloads.backgroundWarning.bannerDegraded' => 'Arka plan indirmeleri sınırlı olabilir',
			'downloads.backgroundWarning.bannerAction' => 'Detaylar',
			'downloads.backgroundWarning.sheetTitle' => 'Arka plan indirmeleri engellendi',
			'downloads.backgroundWarning.sheetTitleDegraded' => 'Arka plan indirmeleri sınırlı olabilir',
			'downloads.backgroundWarning.sheetIntro' => 'Android, Luroka\'nin arka planda güvenilir şekilde indirme yapmasını engelliyor.',
			'downloads.backgroundWarning.sheetIntroDegraded' => 'Cihazınız, Luroka\'nin arka planda ne zaman indirme yapabileceğini sınırlıyor.',
			'downloads.backgroundWarning.reasonBackgroundRestricted' => 'Luroka\'nin arka plan kullanımı kısıtlanmış. Pil veya arka plan kullanımını "Kısıtlanmamış" olarak ayarlayın.',
			'downloads.backgroundWarning.reasonStandbyRestricted' => 'Android, Luroka\'yi kısıtlı bekleme durumuna aldı. Pil kullanımını "Kısıtlanmamış" olarak ayarlayın.',
			'downloads.backgroundWarning.reasonDownloadChannelBlocked' => 'İndirme bildirimleri kapalı; bu nedenle ilerleme ve kontroller kullanılamayabilir.',
			'downloads.backgroundWarning.reasonNotificationsDisabled' => 'Bildirimler kapalı. Android 13 ve sonraki sürümlerde uzun arka plan indirmeleri için gereklidir.',
			'downloads.backgroundWarning.reasonDataSaver' => 'Veri Tasarrufu açık; bu, mobil veride arka plan indirmelerini engeller. Wi-Fi üzerinde indirmeler yine de çalışır.',
			'downloads.backgroundWarning.reasonOemUnknown' => 'Luroka arka plandayken indirmeler tekrar tekrar durdu. Luroka\'nin pil veya arka plan kullanım ayarlarını kontrol edin.',
			'downloads.backgroundWarning.openSettings' => 'Ayarları aç',
			'downloads.backgroundWarning.stillNotWorking' => 'Cihaza özel yardım',
			'downloads.backgroundWarning.stillNotWorkingDescription' => 'Cihazınıza yönelik adımlara bakın veya sorun sürerse Ayarlar › Günlükleri Görüntüle bölümünden bir günlük gönderin.',
			'downloads.backgroundWarning.dialogTitle' => 'İndirmeler tamamlanmayabilir',
			'downloads.backgroundWarning.dialogDownloadAnyway' => 'Yine de indir',
			'downloads.backgroundWarning.dialogFixFirst' => 'Önce bunu düzelt',
			'downloads.backgroundWarning.statusTile' => 'Arka plan indirmeleri',
			'downloads.backgroundWarning.statusOk' => 'Arka planda çalışmasına izin veriliyor',
			'downloads.backgroundWarning.statusBlocked' => 'Sistem ayarları tarafından engellendi',
			'downloads.backgroundWarning.statusDegraded' => 'Sistem ayarları tarafından sınırlandırıldı',
			'downloads.backgroundWarning.statusUnknown' => 'Henüz kontrol edilmedi',
			'downloads.backgroundWarning.settingsUnavailable' => 'Bu cihazda sistem ayarları açılamadı',
			'downloads.backgroundWarning.linkUnavailable' => 'Bu cihazda dontkillmyapp.com açılamadı',
			'downloads.options' => 'İndirme seçenekleri',
			'downloads.groupings.library' => 'Kitaplık',
			'downloads.groupings.collections' => 'Koleksiyonlar',
			'downloads.unknownLibrary' => 'Bilinmeyen kitaplık',
			'downloads.unknownShow' => 'Bilinmeyen Dizi',
			'downloads.unknownSeason' => 'Bilinmeyen Sezon',
			'downloads.unknownAlbum' => 'Bilinmeyen Albüm',
			'downloads.completedOfTotal' => ({required Object completed, required Object total}) => '${completed}/${total} tamamlandı',
			'downloads.errorFileNotFound' => 'Dosya bulunamadı (404)',
			'downloads.errorDownloadNotAllowed' => 'Sunucu indirmeye izin vermiyor (403)',
			'downloads.errorDownloadFailed' => 'İndirme başarısız oldu',
			'downloads.errorDownloadFailedWithReason' => ({required Object reason}) => 'İndirme başarısız oldu: ${reason}',
			'downloads.errorHttpStatus' => ({required Object status}) => 'İndirme başarısız oldu (HTTP ${status})',
			'downloads.errorPostProcessing' => ({required Object reason}) => 'Son işleme başarısız oldu: ${reason}',
			'downloads.reasonFileNotSaved' => 'dosya bu cihaza kaydedilemedi',
			_ => null,
		} ?? switch (path) {
			'downloads.reasonCannotResume' => 'yarım kalan indirme sürdürülemedi',
			'downloads.reasonDeviceStorageFull' => 'bu cihazda depolama alanı kalmadı',
			'downloads.notificationDownloading' => 'İndiriliyor...',
			'downloads.notificationComplete' => 'İndirme tamamlandı',
			'downloads.notificationPaused' => 'İndirme duraklatıldı',
			'shaders.title' => 'Gölgelendiriciler',
			'shaders.noShaderDescription' => 'Video iyileştirmesi yok',
			'shaders.nvscalerDescription' => 'Daha keskin video için NVIDIA görsel ölçekleme',
			'shaders.artcnnVariantNeutral' => 'Nötr',
			'shaders.artcnnVariantDenoise' => 'Parazit Giderme',
			'shaders.artcnnVariantDenoiseSharpen' => 'Parazit Giderme + Keskinleştirme',
			'shaders.qualityFast' => 'Hızlı',
			'shaders.qualityHQ' => 'Yüksek Kalite',
			'shaders.mode' => 'Mod',
			'shaders.importShader' => 'Gölgelendirici İçe Aktar',
			'shaders.customShaderDescription' => 'Özel GLSL gölgelendirici',
			'shaders.shaderImported' => 'Gölgelendirici içe aktarıldı',
			'shaders.shaderImportFailed' => 'Gölgelendirici içe aktarılamadı',
			'shaders.deleteShader' => 'Gölgelendiriciyi Sil',
			'shaders.deleteShaderConfirm' => ({required Object name}) => '"${name}" silinsin mi?',
			'companionRemote.title' => 'Yardımcı Kumanda',
			'companionRemote.connectedTo' => ({required Object name}) => '${name} cihazına bağlandı',
			'companionRemote.unknownDevice' => 'Bilinmeyen Cihaz',
			'companionRemote.session.startingServer' => 'Uzaktan kumanda sunucusu başlatılıyor...',
			'companionRemote.session.hostAddress' => 'Ana Bilgisayar Adresi',
			'companionRemote.session.connected' => 'Bağlandı',
			'companionRemote.session.serverRunning' => 'Uzaktan kumanda sunucusu aktif',
			'companionRemote.session.serverStopped' => 'Uzaktan kumanda sunucusu durduruldu',
			'companionRemote.session.serverRunningDescription' => 'Ağınızdaki mobil cihazlar bu uygulamaya bağlanabilir',
			'companionRemote.session.serverStoppedDescription' => 'Mobil cihazların bağlanmasına izin vermek için sunucuyu başlatın',
			'companionRemote.session.usePhoneToControl' => 'Bu uygulamayı kontrol etmek için mobil cihazınızı kullanın',
			'companionRemote.session.startServer' => 'Sunucuyu Başlat',
			'companionRemote.session.stopServer' => 'Sunucuyu Durdur',
			'companionRemote.session.minimize' => 'Küçült',
			'companionRemote.session.manualAddressHint' => 'Manuel bağlantı adresi:',
			'companionRemote.pairing.discoveryDescription' => 'Aynı Plex hesabına sahip Luroka cihazları burada görünür',
			'companionRemote.pairing.hostAddressHint' => '192.168.1.100:48632',
			'companionRemote.pairing.connecting' => 'Bağlanılıyor...',
			'companionRemote.pairing.searchingForDevices' => 'Cihazlar aranıyor...',
			'companionRemote.pairing.noDevicesFound' => 'Ağınızda cihaz bulunamadı',
			'companionRemote.pairing.noDevicesHint' => 'Masaüstünde Luroka\'yi açın ve aynı Wi-Fi ağını kullanın',
			'companionRemote.pairing.availableDevices' => 'Kullanılabilir Cihazlar',
			'companionRemote.pairing.manualConnection' => 'Manuel Bağlantı',
			'companionRemote.pairing.cryptoInitFailed' => 'Güvenli bağlantı başlatılamadı. Önce Plex\'e giriş yapın.',
			'companionRemote.pairing.validationHostRequired' => 'Lütfen ana bilgisayar adresini girin',
			'companionRemote.pairing.validationHostFormat' => 'Biçim IP:port şeklinde olmalıdır (ör. 192.168.1.100:48632)',
			'companionRemote.pairing.connectionTimedOut' => 'Bağlantı zaman aşımına uğradı. Her iki cihazda da aynı ağı kullanın.',
			'companionRemote.pairing.sessionNotFound' => 'Cihaz bulunamadı. Luroka\'nin ana bilgisayarda çalıştığından emin olun.',
			'companionRemote.pairing.authFailed' => 'Kimlik doğrulama başarısız oldu. Her iki cihazın da aynı Plex hesabına ihtiyacı var.',
			'companionRemote.pairing.failedToConnect' => ({required Object error}) => 'Bağlantı başarısız: ${error}',
			'companionRemote.remote.disconnectConfirm' => 'Uzaktan kumanda oturumundan ayrılmak istiyor musunuz?',
			'companionRemote.remote.reconnecting' => 'Yeniden bağlanılıyor...',
			'companionRemote.remote.attemptOf' => ({required Object current}) => 'Deneme ${current} / 5',
			'companionRemote.remote.retryNow' => 'Şimdi Tekrar Dene',
			'companionRemote.remote.tabRemote' => 'Kumanda',
			'companionRemote.remote.tabPlay' => 'Oynat',
			'companionRemote.remote.tabMore' => 'Daha Fazla',
			'companionRemote.remote.menu' => 'Menü',
			'companionRemote.remote.tabNavigation' => 'Sekme Gezinmesi',
			'companionRemote.remote.tabDiscover' => 'Keşfet',
			'companionRemote.remote.tabLibraries' => 'Kitaplıklar',
			'companionRemote.remote.tabSearch' => 'Ara',
			'companionRemote.remote.tabDownloads' => 'İndirmeler',
			'companionRemote.remote.tabSettings' => 'Ayarlar',
			'companionRemote.remote.previous' => 'Önceki',
			'companionRemote.remote.playPause' => 'Oynat/Duraklat',
			'companionRemote.remote.next' => 'Sonraki',
			'companionRemote.remote.seekBack' => 'Geri Sar',
			'companionRemote.remote.stop' => 'Durdur',
			'companionRemote.remote.seekForward' => 'İleri Sar',
			'companionRemote.remote.volume' => 'Ses',
			'companionRemote.remote.volumeDown' => 'Kıs',
			'companionRemote.remote.volumeUp' => 'Aç',
			'companionRemote.remote.fullscreen' => 'Tam Ekran',
			'companionRemote.remote.subtitles' => 'Altyazılar',
			'companionRemote.remote.audio' => 'Ses',
			'companionRemote.remote.searchHint' => 'Masaüstünde ara...',
			'companionRemote.errors.noNetworkInterface' => 'Ağ arabirimi bulunamadı',
			'companionRemote.errors.authenticationFailed' => 'Kimlik doğrulama başarısız oldu',
			'companionRemote.errors.serverStartFailed' => ({required Object error}) => 'Uzaktan kumanda sunucusu başlatılamadı: ${error}',
			'companionRemote.errors.commandFailed' => ({required Object error}) => 'Uzaktan komut gönderilemedi: ${error}',
			'companionRemote.errors.joinTimedOut' => 'Oturuma katılma zaman aşımına uğradı',
			'companionRemote.errors.failedToConnectAnyAddress' => 'Hiçbir adrese bağlanılamadı',
			'companionRemote.errors.connectionLostAfterAttempts' => ({required Object attempts}) => '${attempts} denemeden sonra bağlantı kesildi',
			'companionRemote.errors.connectionLost' => 'Bağlantı kesildi',
			'companionRemote.closedBeforeAuth' => 'Bağlantı, kimlik doğrulamadan önce kapandı',
			'videoSettings.playbackSpeed' => 'Oynatma Hızı',
			'videoSettings.normalSpeed' => 'Normal',
			'videoSettings.sleepTimerActive' => ({required Object duration}) => 'Aktif (${duration})',
			'videoSettings.zoom' => 'Yakınlaştırma',
			'videoSettings.sleepTimer' => 'Uyku Zamanlayıcısı',
			'videoSettings.audioSync' => 'Ses Senkronizasyonu',
			'videoSettings.resyncPlayback' => 'Oynatmayı yeniden eşitle',
			'videoSettings.resyncPlaybackDescription' => 'Geçerli konumda ses ve görüntüyü yenile',
			'videoSettings.resyncPlaybackDone' => 'Yeniden eşitleme istendi',
			'videoSettings.resyncPlaybackFailed' => 'Oynatma yeniden eşitlenemedi',
			'videoSettings.subtitleSync' => 'Altyazı Senkronizasyonu',
			'videoSettings.hdr' => 'HDR',
			'videoSettings.hdrUnsupported' => 'HDR burada kullanılamıyor — bu masaüstü birleştiricisi veya video çıkışı HDR\'yi taşıyamıyor.',
			'videoSettings.hdrToneMapping' => 'HDR ton eşleme',
			'videoSettings.hdrToneMappingCompositor' => 'Birleştirici',
			'videoSettings.hdrToneMappingCompositorDescription' => 'Kaynağın HDR meta verilerini olduğu gibi iletip eşlemeyi masaüstü birleştiricisine bırakın.',
			'videoSettings.hdrToneMappingPlayer' => 'Oynatıcı',
			'videoSettings.hdrToneMappingPlayerDescription' => 'Oynatıcıda ekranın en yüksek parlaklığına göre eşleyin, ardından sonucu birleştiriciye bildirin.',
			'videoSettings.hdrToneMappingFailed' => 'HDR ton eşleme değiştirilemedi — önceki mod hâlâ etkin.',
			'videoSettings.audioOutput' => 'Ses Çıkışı',
			'videoSettings.performanceOverlay' => 'Performans Katmanı',
			'videoSettings.audioOutputDolbyAtmos' => 'Dolby Atmos',
			'videoSettings.audioOutputDolbyAudio' => 'Dolby Audio',
			'videoSettings.audioOutputSurround' => 'Çevreleyen Ses',
			'videoSettings.audioOutputSpatial' => 'Uzamsal Ses',
			'videoSettings.audioOutputStereo' => 'Stereo',
			'videoSettings.audioNormalization' => 'Ses Yüksekliğini Normalleştir',
			'videoSettings.audioNormalizationDisablesPassthrough' => 'Sesi PCM\'e çözer; bu açıkken doğrudan geçiş kapalıdır',
			'performanceOverlay.color' => 'Renk',
			'performanceOverlay.performance' => 'Performans',
			'performanceOverlay.buffer' => 'Arabellek',
			'performanceOverlay.app' => 'Uygulama',
			'performanceOverlay.decoder' => 'Çözücü',
			'performanceOverlay.rawDecoder' => 'Ham Çözücü',
			'performanceOverlay.tunneling' => 'Tünelleme',
			'performanceOverlay.passthrough' => 'Doğrudan geçiş',
			'performanceOverlay.aspect' => 'Oran',
			'performanceOverlay.rotation' => 'Döndürme',
			'performanceOverlay.dvSource' => 'DV Kaynağı',
			'performanceOverlay.dvPath' => 'DV Yolu',
			'performanceOverlay.dvRouteDecoder' => 'Dolby Vision kod çözücü',
			'performanceOverlay.dvRouteDecoderP81' => 'Dolby Vision kod çözücü (P7→8.1)',
			'performanceOverlay.dvRouteBaseLayer' => 'Temel katman',
			'performanceOverlay.dvRouteBaseLayerHdr10' => 'HDR10 temel katman',
			'performanceOverlay.dvRouteBaseLayerHlg' => 'HLG taban katmanı',
			'performanceOverlay.dvRouteBaseLayerSdr' => 'SDR temel katmanı',
			'performanceOverlay.dvRouteReshaped' => 'RPU yeniden şekillendirildi (gpu-sonraki)',
			'performanceOverlay.p7Conversion' => 'P7 Dönüştürme',
			'performanceOverlay.sampleRate' => 'Örnekleme Hızı',
			'performanceOverlay.pixelFormat' => 'Piksel Biçimi',
			'performanceOverlay.hwFormat' => 'HW Biçimi',
			'performanceOverlay.matrix' => 'Matris',
			'performanceOverlay.primaries' => 'Ana Renkler',
			'performanceOverlay.transfer' => 'Aktarım',
			'performanceOverlay.renderFps' => 'İşleme FPS',
			'performanceOverlay.displayFps' => 'Ekran FPS',
			'performanceOverlay.avSync' => 'A/V Eşitleme',
			'performanceOverlay.dropped' => 'Kare Kaybı',
			'performanceOverlay.dvRpus' => 'DV RPU\'ları',
			'performanceOverlay.dvRpuAverage' => 'DV RPU Ort.',
			'performanceOverlay.dvSampleAverage' => 'DV Örnek Ort.',
			'performanceOverlay.maxLuma' => 'Maks Luma',
			'performanceOverlay.minLuma' => 'Min Luma',
			'performanceOverlay.maxCll' => 'MaxCLL',
			'performanceOverlay.maxFall' => 'MaxFALL',
			'performanceOverlay.cacheUsed' => 'Kullanılan Önbellek',
			'performanceOverlay.cacheLimit' => 'Önbellek Sınırı',
			'performanceOverlay.speed' => 'Hız',
			'performanceOverlay.player' => 'Oynatıcı',
			'performanceOverlay.memory' => 'Bellek',
			'performanceOverlay.uiFps' => 'Arayüz (UI) FPS',
			'performanceOverlay.fps' => 'FPS',
			'performanceOverlay.decoderAndroidHw' => 'Android Donanım',
			'performanceOverlay.decoderNvidiaHw' => 'NVIDIA Donanım',
			'performanceOverlay.decoderQualcommHw' => 'Qualcomm Donanım',
			'performanceOverlay.decoderMediatekHw' => 'MediaTek Donanım',
			'performanceOverlay.decoderExynosHw' => 'Exynos Donanım',
			'performanceOverlay.decoderSoftware' => 'Yazılım',
			'performanceOverlay.decoderHardware' => 'Donanım',
			'performanceOverlay.tunnelingActive' => 'Etkin',
			'performanceOverlay.dvRpuFailed' => ({required Object converted, required Object failures}) => '${converted} (${failures} başarısız)',
			'externalPlayer.title' => 'Harici Oynatıcı',
			'externalPlayer.useExternalPlayer' => 'Harici Oynatıcı Kullan',
			'externalPlayer.useExternalPlayerDescription' => 'Videoları başka bir uygulamada açın',
			'externalPlayer.selectPlayer' => 'Oynatıcı Seç',
			'externalPlayer.customPlayers' => 'Özel Oynatıcılar',
			'externalPlayer.systemDefault' => 'Sistem Varsayılanı',
			'externalPlayer.addCustomPlayer' => 'Özel Oynatıcı Ekle',
			'externalPlayer.playerName' => 'Oynatıcı Adı',
			'externalPlayer.playerNameHint' => 'Oynatıcım',
			'externalPlayer.playerCommand' => 'Komut',
			'externalPlayer.playerPackage' => 'Paket Adı',
			'externalPlayer.playerUrlScheme' => 'URL Şeması',
			'externalPlayer.off' => 'Kapalı',
			'externalPlayer.launchFailed' => 'Harici oynatıcı açılamadı',
			'externalPlayer.appNotInstalled' => ({required Object name}) => '${name} yüklü değil',
			'externalPlayer.playInExternalPlayer' => 'Harici Oynatıcıda Oynat',
			'metadataEdit.editMetadata' => 'Düzenle...',
			'metadataEdit.screenTitle' => 'Meta Verileri Düzenle',
			'metadataEdit.basicInfo' => 'Temel Bilgiler',
			'metadataEdit.artwork' => 'Görseller',
			'metadataEdit.advancedSettings' => 'Gelişmiş Ayarlar',
			'metadataEdit.title' => 'Başlık',
			'metadataEdit.sortTitle' => 'Sıralama Başlığı',
			'metadataEdit.originalTitle' => 'Orijinal Başlık',
			'metadataEdit.releaseDate' => 'Yayınlanma Tarihi',
			'metadataEdit.contentRating' => 'İçerik Derecelendirmesi',
			'metadataEdit.studio' => 'Stüdyo',
			'metadataEdit.tagline' => 'Slogan',
			'metadataEdit.summary' => 'Özet',
			'metadataEdit.poster' => 'Afiş',
			'metadataEdit.background' => 'Arka Plan',
			'metadataEdit.logo' => 'Logo',
			'metadataEdit.squareArt' => 'Kare Görsel',
			'metadataEdit.selectPoster' => 'Afiş Seç',
			'metadataEdit.selectBackground' => 'Arka Plan Seç',
			'metadataEdit.selectLogo' => 'Logo Seç',
			'metadataEdit.selectSquareArt' => 'Kare Görsel Seç',
			'metadataEdit.fromUrl' => 'URL\'den',
			'metadataEdit.uploadFile' => 'Dosya Yükle',
			'metadataEdit.enterImageUrl' => 'Görsel URL\'si girin',
			'metadataEdit.imageUrl' => 'Görsel URL\'si',
			'metadataEdit.metadataUpdated' => 'Meta veriler güncellendi',
			'metadataEdit.metadataUpdateFailed' => 'Meta veriler güncellenemedi',
			'metadataEdit.artworkUpdated' => 'Görseller güncellendi',
			'metadataEdit.artworkUpdateFailed' => 'Görseller güncellenemedi',
			'metadataEdit.noArtworkAvailable' => 'Görsel bulunmuyor',
			'metadataEdit.artworkOption' => ({required Object index}) => 'Görsel seçeneği ${index}',
			'metadataEdit.selectedArtworkOption' => ({required Object index}) => 'Görsel seçeneği ${index}, seçildi',
			'metadataEdit.notSet' => 'Ayarlanmadı',
			'metadataEdit.libraryDefault' => 'Kitaplık varsayılanı',
			'metadataEdit.accountDefault' => 'Hesap varsayılanı',
			'metadataEdit.seriesDefault' => 'Dizi varsayılanı',
			'metadataEdit.episodeSorting' => 'Bölüm Sıralaması',
			'metadataEdit.oldestFirst' => 'Önce en eski',
			'metadataEdit.newestFirst' => 'Önce en yeni',
			'metadataEdit.keep' => 'Sakla',
			'metadataEdit.allEpisodes' => 'Tüm bölümler',
			'metadataEdit.latestEpisodes' => ({required Object count}) => 'En son ${count} bölüm',
			'metadataEdit.latestEpisode' => 'En son bölüm',
			'metadataEdit.episodesAddedPastDays' => ({required Object count}) => 'Son ${count} günde eklenen bölümler',
			'metadataEdit.deleteAfterPlaying' => 'Oynatıldıktan Sonra Bölümleri Sil',
			'metadataEdit.never' => 'Asla',
			'metadataEdit.afterADay' => 'Bir gün sonra',
			'metadataEdit.afterAWeek' => 'Bir hafta sonra',
			'metadataEdit.afterAMonth' => 'Bir ay sonra',
			'metadataEdit.onNextRefresh' => 'Sonraki yenilemede',
			'metadataEdit.seasons' => 'Sezonlar',
			'metadataEdit.show' => 'Göster',
			'metadataEdit.hide' => 'Gizle',
			'metadataEdit.episodeOrdering' => 'Bölüm Düzeni',
			'metadataEdit.tmdbAiring' => 'The Movie Database (Yayınlanma)',
			'metadataEdit.tvdbAiring' => 'TheTVDB (Yayınlanma)',
			'metadataEdit.tvdbAbsolute' => 'TheTVDB (Mutlak)',
			'metadataEdit.metadataLanguage' => 'Meta Veri Dili',
			'metadataEdit.useOriginalTitle' => 'Orijinal Başlığı Kullan',
			'metadataEdit.preferredAudioLanguage' => 'Tercih Edilen Ses Dili',
			'metadataEdit.preferredSubtitleLanguage' => 'Tercih Edilen Altyazı Dili',
			'metadataEdit.subtitleMode' => 'Otomatik Altyazı Seçim Modu',
			'metadataEdit.manuallySelected' => 'Manuel seçilen',
			'metadataEdit.shownWithForeignAudio' => 'Yabancı sesle gösterilen',
			'metadataEdit.alwaysEnabled' => 'Her zaman etkin',
			'metadataEdit.tags' => 'Etiketler',
			'metadataEdit.addTag' => 'Etiket ekle',
			'metadataEdit.genre' => 'Tür',
			'metadataEdit.director' => 'Yönetmen',
			'metadataEdit.writer' => 'Yazar',
			'metadataEdit.producer' => 'Yapımcı',
			'metadataEdit.country' => 'Ülke',
			'metadataEdit.collection' => 'Koleksiyon',
			'metadataEdit.label' => 'Etiket',
			'metadataEdit.quickTag' => 'Hızlı etiket...',
			'matchScreen.match' => 'Eşleştir...',
			'matchScreen.fixMatch' => 'Eşleşmeyi Düzelt...',
			'matchScreen.unmatch' => 'Eşleşmeyi Kaldır',
			'matchScreen.unmatchConfirm' => 'Bu eşleşme temizlensin mi? Plex, tekrar eşleştirilene kadar bunu eşleşmemiş sayacaktır.',
			'matchScreen.unmatchSuccess' => 'Öge eşleşmesi kaldırıldı',
			'matchScreen.unmatchFailed' => 'Eşleşme kaldırılamadı',
			'matchScreen.matchApplied' => 'Eşleşme uygulandı',
			'matchScreen.matchFailed' => 'Eşleşme uygulanamadı',
			'matchScreen.titleHint' => 'Başlık',
			'matchScreen.yearHint' => 'Yıl',
			'matchScreen.search' => 'Ara',
			'matchScreen.noMatchesFound' => 'Eşleşme bulunamadı',
			'serverTasks.title' => 'Sunucu Görevleri',
			'serverTasks.failedToLoad' => 'Görevler yüklenemedi',
			'serverTasks.noTasks' => 'Çalışan görev yok',
			'trakt.title' => 'Trakt',
			'trakt.connected' => 'Bağlandı',
			'trakt.connectedAs' => ({required Object username}) => '@${username} olarak bağlandı',
			'trakt.disconnectConfirm' => 'Trakt hesabının bağlantısı kesilsin mi?',
			'trakt.disconnectConfirmBody' => 'Luroka, Trakt\'a olay göndermeyi durduracak. İstediğiniz zaman yeniden bağlanabilirsiniz.',
			'trakt.scrobble' => 'Gerçek zamanlı scrobble',
			'trakt.scrobbleDescription' => 'Oynatma sırasında Trakt\'a oynatma, duraklatma ve durdurma olayları gönderin.',
			'trakt.watchedSync' => 'İzleme durumunu eşitle',
			'trakt.watchedSyncDescription' => 'Luroka\'de ögeleri izlendi olarak işaretlediğinizde, Trakt üzerinde de izlendi olarak işaretlenir.',
			'mdblistShelves.pasteFromPhone' => 'Telefondan yapıştır',
			'mdblistShelves.pasteOnPhone' => 'MDBList bağlantınızı telefonunuzdaki uzaktan kumandaya yapıştırın.',
			'mdblistShelves.connectFromPhone' => 'Telefonunuzda uzaktan kumandayı açın ve bu TV’yi seçin. Aynı Wi-Fi ağını kullanın.',
			'mdblistShelves.scanFromPhone' => 'Telefonunuzda uzaktan kumandayı açın ve bu kodu tarayın. Aynı Wi-Fi ağını kullanın.',
			'mdblistShelves.scanTvCode' => 'TV kodunu tara',
			'mdblistShelves.invalidTvCode' => 'Bu bir uzaktan kumanda kodu değil. TV’de gösterilen kodu tarayın.',
			'mdblistShelves.cameraUnavailable' => 'Kamera kullanılamıyor. Telefon ayarlarından kamera erişimine izin verin.',
			'mdblistShelves.title' => 'MDBList rafları',
			'mdblistShelves.addLink' => 'MDBList bağlantısı ekle',
			'mdblistShelves.invalidLink' => 'mdblist.com adresinden bir liste bağlantısı girin.',
			'mdblistShelves.loadFailed' => 'Liste MDBList’ten yüklenemedi.',
			'mdblistShelves.imdb' => 'IMDb listesi kullan',
			'mdblistShelves.imdbHelp' => 'IMDb izleme listenizi özel tutmak için CSV olarak dışa aktarın ve MDBList tercihlerindeki üçüncü taraf içe aktarma bölümünden yükleyin. Düzenli güncellemeler için Listelerim → Harici listeler bölümüne herkese açık bir IMDb listesi ekleyin. Ardından bu sayfayı yenileyin.',
			'mdblistShelves.importCsv' => 'CSV içe aktarma kılavuzu',
			'mdblistShelves.external' => 'Harici listeler',
			'seerr.yourRequest' => 'İsteğiniz',
			'seerr.statusApproved' => 'Onaylandı',
			'seerr.editSeasons' => 'Sezonları düzenle',
			'seerr.cancelRequest' => 'İsteği iptal et',
			'seerr.cancelRequestConfirm' => 'Bu istek Seerr’de iptal edilsin mi?',
			'seerr.retryRequest' => 'İsteği yeniden dene',
			'seerr.openInSeerr' => 'Seerr’de aç',
			'seerr.copySeerrLink' => 'Bağlantıyı kopyala',
			'seerr.checkLibrariesAgain' => 'Kitaplıklarımı tekrar kontrol et',
			'seerr.cantReachSeerr' => 'Seerr’e ulaşılamıyor',
			'seerr.requestDeclined' => 'Reddedildi',
			'seerr.requestFailedStatus' => 'İstek başarısız oldu',
			'seerr.requestChanged' => 'İstek Seerr’de değişti. Güncel durumunu kontrol edip yeniden dene.',
			'seerr.requestChangeFailed' => 'İstek güncellenemedi',
			'seerr.myRequests' => 'İsteklerim',
			'seerr.readyToWatch' => 'İzlemeye hazır',
			'seerr.newReadyRequests' => ({required Object count}) => '${count} yeni',
			'seerr.clearReady' => 'İzlemeye hazır listesini temizle',
			'seerr.showCleared' => 'Temizlenenleri göster',
			'seerr.restoreCleared' => 'Temizlenenleri geri getir',
			'seerr.showArchived' => 'Arşivlenenleri göster',
			'seerr.archiveRequest' => 'Arşivle',
			'seerr.archiveCompleted' => 'Sonuçlanmış istekleri arşivle',
			'seerr.archiveCompletedConfirm' => 'Hazır, reddedilen ve başarısız istekler arşive taşınsın mı? Bunları istediğiniz zaman geri getirebilirsiniz.',
			'seerr.restoreRequest' => 'Geri getir',
			'seerr.awaitingApproval' => 'Onay bekliyor',
			'seerr.needsAttention' => 'İlgilenmen gerekiyor',
			'seerr.searchAndRequest' => 'Seerr’de ara ve iste',
			'seerr.availableInSeerr' => 'Seerr’e göre mevcut',
			'seerr.notInYourLibraries' => 'Seerr’de mevcut görünüyor ancak kitaplıklarınızda bulunamadı. Durum güncel olmayabilir.',
			'seerr.requestHistoryFailed' => 'İsteklerin yüklenemedi',
			'seerr.noMyRequests' => 'Gösterilecek istek yok',
			'seerr.readyNotifications' => 'İzlemeye hazır bildirimleri',
			'seerr.readyNotificationsDenied' => 'Telefon ayarlarından Luroka bildirimlerine izin verin.',
			'seerr.watchNow' => 'Şimdi izle',
			'seerr.requestIsReady' => ({required Object title}) => 'İsteğin hazır: ${title}',
			'seerr.title' => 'Seerr',
			'seerr.connectTitle' => 'Seerr Bağla',
			'seerr.serverUrl' => 'Sunucu URL\'si',
			'seerr.serverUrlHelper' => 'Seerr örneğinizin adresi',
			'seerr.checkServer' => 'Devam Et',
			'seerr.signInWithJellyfin' => 'Jellyfin ile Giriş Yap',
			'seerr.signInWithEmby' => 'Emby ile Giriş Yap',
			'seerr.signInWithLocal' => 'Yerel hesap kullan',
			'seerr.email' => 'E-posta',
			'seerr.noSignInMethods' => 'Bu Seerr örneği Luroka\'nin desteklediği bir giriş yöntemi sunmuyor.',
			'seerr.instance' => 'Örnek (Instance)',
			'seerr.disconnectConfirm' => 'Seerr bağlantısı kesilsin mi?',
			'seerr.disconnectConfirmBody' => 'Luroka bu Seerr örneğini unutacak. İstediğiniz zaman yeniden bağlanabilirsiniz.',
			'seerr.request' => 'İstek Gönder',
			'seerr.request4k' => '4K İstek Gönder',
			'seerr.seasons' => 'Sezonlar',
			'seerr.allSeasons' => 'Tüm sezonlar',
			'seerr.chooseEpisodes' => 'Bölümleri seç',
			'seerr.nextEpisode' => 'Sonraki eksik bölüm',
			'seerr.nextFiveEpisodes' => 'Sonraki 5 eksik bölüm',
			'seerr.episodeSelectionCount' => ({required Object episodes}) => 'Seçilen: ${episodes}',
			'seerr.episodeSelectionEstimate' => ({required Object episodes}) => 'Seçilen: yaklaşık ${episodes}',
			'seerr.largeEpisodeRequest' => ({required Object limit}) => 'Bu istek ${limit} bölümden fazlasını içeriyor. Devam edebilir veya daha az bölüm seçebilirsiniz.',
			'seerr.episodesSelected' => ({required Object episodes}) => 'Seçilen bölümler: ${episodes}',
			'seerr.requestEpisodes' => 'Bölüm iste',
			'seerr.episodeListFailed' => 'Bu sezonun bölümleri yüklenemedi.',
			'seerr.episodeRequestsUnavailable' => 'Bu sunucu tek tek bölüm istemeye izin vermiyor.',
			'seerr.episodeTitleNotMatched' => 'Bu dizinin TMDB kimliği yok. Seerr aramasında bulmayı deneyin.',
			'seerr.seasonEpisode' => ({required Object season, required Object episode}) => '${season}. sezon, ${episode}. bölüm',
			'seerr.advancedOptions' => 'Gelişmiş',
			'seerr.destinationServer' => 'Hedef sunucu',
			'seerr.qualityProfile' => 'Kalite profili',
			'seerr.rootFolder' => 'Kök klasör',
			'seerr.languageProfile' => 'Dil profili',
			'seerr.tags' => 'Etiketler',
			'seerr.noTags' => 'Etiket yok',
			'seerr.defaultOption' => ({required Object name}) => '${name} (Varsayılan)',
			'seerr.animeNote' => 'Bu dizi bir anime.',
			'seerr.requestSubmitted' => 'İstek gönderildi',
			'seerr.requestFailed' => ({required Object error}) => 'İstek başarısız oldu: ${error}',
			'seerr.requestsLoadFailed' => 'İstek seçenekleri yüklenemedi',
			'seerr.nothingToRequest' => 'Her şey zaten mevcut veya istendi.',
			'seerr.statusAvailable' => 'Mevcut',
			'seerr.statusPartiallyAvailable' => 'Kısmen mevcut',
			'seerr.notifyMe' => 'Kullanılabilir olduğunda bildir',
			'seerr.notificationsOn' => 'Bildirimler açık',
			'seerr.alreadyRequested' => 'Zaten istendi',
			'seerr.monitoring' => 'Bu içerik takip ediliyor. Kitaplığınıza eklendiğinde Luroka içinde bildirim alacaksınız.',
			'seerr.watchingAvailability' => 'Kullanıma sunulması beklenenler',
			'seerr.stopWatching' => 'Bildirimleri kapat',
			'seerr.requestMissing' => 'Eksik sezonları iste',
			'seerr.requestAgain' => 'Tekrar iste',
			'seerr.watchFailed' => 'Bildirimler güncellenemedi.',
			'seerr.statusRequested' => 'İstendi',
			'seerr.statusProcessing' => 'İşleniyor',
			'seerr.statusBlocklisted' => 'Engelleme listesinde',
			'seerr.couldNotReach' => ({required Object url, required Object error}) => '${url} adresine ulaşılamadı: ${error}',
			'seerr.noInstanceAtUrl' => ({required Object url, required Object status}) => '${url} adresinde Seerr örneği bulunamadı (HTTP ${status})',
			'seerr.behindAuthProxy' => 'Seerr yerine kimlik doğrulayan bir ters proxy (SSO veya HTTP kimlik doğrulaması) yanıt verdi. Luroka bunun üzerinden giriş yapamaz: bu uygulama için Seerr\'in /api/v1 yolunun proxy\'yi atlamasına izin verin veya Seerr\'e doğrudan ulaşan bir adres kullanın.',
			'seerr.invalidUrl' => 'https://seerr.example.com gibi bir sunucu adresi girin',
			'seerr.quickConnectUnsupported' => 'Bu Seerr örneği Quick Connect\'i desteklemiyor. Seerr 3.4 veya daha yenisini gerektiriyor.',
			'seerr.notInitialized' => 'Bu Seerr örneği ilk çalıştırma kurulumunu tamamlamadı',
			'seerr.noPlexTokenForReauth' => 'Yeniden giriş yapmak için kullanılabilir Plex belirteci yok',
			'seerr.noStoredCredentials' => 'Yeniden giriş yapmak için kullanılabilir kayıtlı kimlik bilgisi yok',
			'seerr.signInRejected' => 'Giriş reddedildi',
			'seerr.noSessionCookie' => 'Seerr bir oturum çerezi oluşturmadı',
			'seerr.freshCookieRejected' => 'Seerr yeni oturum çerezini reddetti',
			'seerr.noUserInformation' => 'Seerr kullanıcı bilgilerini döndürmedi',
			'seerr.sessionRejectedAfterReauth' => 'Yeniden giriş yapıldıktan sonra oturum reddedildi',
			'seerr.permissionDenied' => 'Seerr bu eylemi reddetti: hesabınız artık gerekli izne sahip değil',
			'seerr.permissionRevoked' => 'Bunu isteme izniniz artık yok',
			'services.title' => 'Servisler',
			'services.hubSubtitle' => 'İzleme ilerlemesini eşitleyin ve yeni başlıklar isteyin.',
			'services.discoverySection' => 'Keşif ve istekler',
			'services.trackingSection' => 'İzleme ve listeler',
			'services.seerrDescription' => 'Seerr sunucunuzdaki film ve dizileri bulun, istek gönderin.',
			'services.tmdbDescription' => 'Film ve dizileri, posterleri, puanları ve ayrıntıları keşfedin.',
			'services.traktDescription' => 'Film ve dizileri takip edin, izlenme durumunu eşitleyin ve izleme listenizi yönetin.',
			'services.malDescription' => 'Anime listenizi ve izleme ilerlemenizi eşitlenmiş tutun.',
			'services.anilistDescription' => 'Anime izleme listenizi tutun ve ilerlemenizi AniList ile eşitleyin.',
			'services.simklDescription' => 'Film, dizi ve animelerinizi Simkl ile takip edin.',
			'services.mdblistDescription' => 'MDBList listelerinizi ve film puanlarınızı bağlayın.',
			'services.connectionIntro' => ({required Object service}) => '${service} hizmetini mevcut Luroka profilinize bağlayın. Bu bağlantıyı ve seçeneklerini istediğiniz zaman buradan yönetebilirsiniz.',
			'services.connectService' => ({required Object service}) => '${service} hizmetini bağla',
			'services.seerrConnectDescription' => 'Luroka\'da film ve dizileri keşfedip istek göndermek için Seerr sunucunuzu bağlayın.',
			'services.seerrServerStep' => 'Seerr\'i açarken kullandığınız adresi girin. Sunucunuzun hangi oturum açma yöntemlerini desteklediğini kontrol edeceğiz.',
			'services.seerrSignInStep' => 'Sunucunuzun desteklediği bir oturum açma yöntemi seçin.',
			'services.integrations' => 'Entegrasyonlar',
			'services.notConnected' => 'Bağlı değil',
			'services.connectedAs' => ({required Object username}) => '@${username} olarak bağlandı',
			'services.scrobble' => 'İlerlemeyi otomatik takip et',
			'services.scrobbleDescription' => 'Bir bölümü veya filmi bitirdiğinizde listenizi güncelleyin.',
			'services.disconnectConfirm' => ({required Object service}) => '${service} bağlantısı kesilsin mi?',
			'services.disconnectConfirmBody' => ({required Object service}) => 'Luroka, ${service} güncellemeyi durduracak. İstediğiniz zaman yeniden bağlanabilirsiniz.',
			'services.connectFailed' => ({required Object service}) => '${service} ile bağlantı kurulamadı. Tekrar deneyin.',
			'services.names.mal' => 'MyAnimeList',
			'services.names.anilist' => 'AniList',
			'services.names.simkl' => 'Simkl',
			'services.names.seerr' => 'Seerr',
			'services.names.mdblist' => 'MDBList',
			'services.simklReconnect.title' => 'Simkl\'yu yeniden bağlayın',
			'services.simklReconnect.subtitle' => 'Simkl, bu bağlantının kullandığı oturum açma yöntemini kullanımdan kaldırıyor. Yeniden bağlanma, Luroka\'yu onaylamak için simkl.com\'u açar — Luroka şifrenizi asla görmez. İzleme geçmişiniz Simkl\'da kalır.',
			'services.deviceCode.title' => ({required Object service}) => 'Luroka\'yi ${service} üzerinde etkinleştirin',
			'services.deviceCode.instructions' => 'QR kodunu tarayın veya aşağıdaki adresi ziyaret edip bu kodu girin:',
			'services.deviceCode.openToActivate' => ({required Object service}) => 'Etkinleştirmek için ${service} servisini açın',
			'services.deviceCode.copyCode' => 'Etkinleştirme kodunu kopyala',
			'services.deviceCode.waitingForAuthorization' => 'Yetkilendirme bekleniyor…',
			'services.deviceCode.codeCopied' => 'Kod kopyalandı',
			'services.oauthProxy.title' => ({required Object service}) => '${service} servisine giriş yapın',
			'services.oauthProxy.body' => 'Bu QR kodunu tarayın veya URL\'yi herhangi bir cihazda açın.',
			'services.oauthProxy.openToSignIn' => ({required Object service}) => 'Giriş yapmak için ${service} servisini açın',
			'services.pendingAuth.copyUrl' => 'Giriş URL\'sini kopyala',
			'services.pendingAuth.urlCopied' => 'URL kopyalandı',
			'services.libraryFilter.title' => 'Kitaplık filtresi',
			'services.libraryFilter.subtitleAllSyncing' => 'Tüm kitaplıklar eşitleniyor',
			'services.libraryFilter.subtitleNoneSyncing' => 'Hiçbir şey eşitlenmiyor',
			'services.libraryFilter.subtitleBlocked' => ({required Object count}) => '${count} engellendi',
			'services.libraryFilter.subtitleAllowed' => ({required Object count}) => '${count} izin verildi',
			'services.libraryFilter.mode' => 'Filtre modu',
			'services.libraryFilter.modeBlacklist' => 'Kara Liste',
			'services.libraryFilter.modeWhitelist' => 'Beyaz Liste',
			'services.libraryFilter.modeHintBlacklist' => 'Aşağıda işaretlenenler dışındaki tüm kitaplıkları eşitle.',
			'services.libraryFilter.modeHintWhitelist' => 'Yalnızca aşağıda işaretlenen kitaplıkları eşitle.',
			'services.libraryFilter.libraries' => 'Kitaplıklar',
			'services.libraryFilter.noLibraries' => 'Kitaplık bulunmuyor',
			'offlineRecovery.title' => 'Sunucularınız çevrimdışı',
			'offlineRecovery.description' => 'İndirdiğiniz dosyalar hâlâ mevcut. Sunucunuz geri döndüğünde yeniden bağlanmayı deneyin veya başka bir sunucu ekleyin.',
			'offlineRecovery.appleTvDescription' => 'Luroka medya sunucularınıza erişemedi. Kullanılabilir olduklarında yeniden bağlanmayı deneyin veya izlemeye devam etmek için başka bir sunucu ekleyin.',
			'offlineRecovery.kidsDescription' => 'Medya sunucunuza ulaşamadık. Yeniden bağlanmayı deneyin veya bir ebeveynden yardım isteyin.',
			'offlineRecovery.retrying' => 'Bağlanıyor…',
			'offlineRecovery.addServer' => 'Sunucu ekle',
			'releaseUpdates.manualInstructions' => 'Sürüm arşivini GitHub adresinden indirin, APK dosyasını çıkartın ve Android cihazınıza yükleyin.',
			'releaseUpdates.tvInstructions' => 'Sürümü indirmek için bu adresi telefonunuzda veya bilgisayarınızda açın veya QR kodunu tarayın.',
			'releaseUpdates.pressBackAgain' => 'Oynatma işleminden çıkmak için tekrar Geri tuşuna basın',
			'profileIntegrations.title' => 'Luroka\'yu kendinize ait yapın',
			'profileIntegrations.description' => 'İzlediklerinizi takip etmek ve yeni filmler ve şovlar talep etmek için favori hizmetlerinizi bağlayın. Her Luroka profilinin kendi bağlantıları vardır.',
			'profileIntegrations.step' => 'İsteğe bağlı entegrasyonlar',
			'profileIntegrations.examples' => 'Trakt · Simkl · AniList · MyAnimeList · Seerr',
			'profileIntegrations.connect' => 'Entegrasyonları keşfedin',
			'profileIntegrations.later' => 'Daha sonra kur',
			'profileIntegrations.manage' => 'Entegrasyonları yönet',
			'profileIntegrations.forProfile' => ({required Object name}) => '${name} için bağlantılar',
			'profileSetupGuide.useDefaults' => 'Varsayılanları kullan',
			'profileSetupGuide.tabletSpotlightStyle' => 'Tablet vitrin stili',
			'profileSetupGuide.spotlightClassic' => 'Klasik',
			'profileSetupGuide.spotlightMarquee' => 'Marquee',
			'profileSetupGuide.spotlightTonight' => 'Bu akşamın seçimleri',
			'profileSetupGuide.phoneSpotlight' => 'Telefonda sinematik vitrin',
			'profileSetupGuide.phoneSpotlightCinematic' => 'Üzerinde başlık bulunan yatay görsel',
			'profileSetupGuide.phoneSpotlightClassic' => 'Klasik afiş kartı',
			'profileSetupGuide.title' => 'Profil kurulumu',
			'profileSetupGuide.description' => 'Luroka\'nun bu cihazda bu profil için nasıl görüneceğini ve nasıl hissettireceğini seçin. Her şeyi daha sonra Ayarlar\'dan değiştirebilirsiniz.',
			'profileSetupGuide.appearanceStep' => 'Görünüm',
			'profileSetupGuide.homeStep' => 'Ana ekranınız',
			'profileSetupGuide.preview' => 'Önizleme',
			'profileSetupGuide.previewTitle' => 'Eviniz',
			'profileSetupGuide.previewPoster' => 'Poster',
			'profileSetupGuide.posterArtwork' => 'Yalnızca sanat eseri',
			'profileSetupGuide.posterWithDetails' => 'Poster ayrıntılarını göster',
			'profileSetupGuide.musicDescription' => 'Bir filmin veya dizinin temasını, mümkün olduğunda ayrıntılar sayfası açıkken oynatın.',
			'profileSetupGuide.moreThemes' => 'Daha fazla tema',
			'profileSetupGuide.fewerThemes' => 'Daha az tema',
			'profileSetupGuide.spotlightHeading' => 'Spotlight\'ta ne görünmeli?',
			'profileSetupGuide.progressHeading' => 'İzlemeye Devam Edin ve Sıradakine Geçin',
			'profileSetupGuide.skip' => 'Varsayılanları kullanın ve izlemeye başlayın',
			'profileSetupGuide.finish' => 'İzlemeye başla',
			'profileSetupGuide.back' => 'Geri',
			'profileSetupGuide.kContinue' => 'Devam et',
			'profileSetupGuide.chooseLater' => 'Kitaplıkları daha sonra seçin',
			'profileSetupGuide.libraryScope' => 'Bu, bu profil için Luroka\'da görünenleri değiştirir; sunucu izinlerini değiştirmez.',
			'profileSetupGuide.createdTitle' => 'Profil oluşturuldu',
			'profileSetupGuide.createdDescription' => 'Yeni profiliniz hazır. Sahibi onu ilk açtığında kişiselleştirebiliyor.',
			'profileSetupGuide.switchProfile' => 'Bu profile geç',
			'profileSetupGuide.stayHere' => 'Mevcut profilde kal',
			'animeFavorites.filter' => 'anime',
			'animeFavorites.manage' => 'Animeyi yönet',
			'animeFavorites.description' => 'Otomatik algılama, anime kitaplığı adlarını ve mevcut anime etiketlerini veya kimliklerini kullanır. Kitaplıkları seçin ve bireysel favorileri düzeltin. Seçimler, profiliniz için bu cihaza kaydedilir.',
			'animeFavorites.libraries' => 'Anime kütüphaneleri',
			'animeFavorites.libraryHint' => 'Anime adlı kütüphaneler otomatik olarak tanınır. Sınıflandırmasını değiştirmek için bir kitaplık seçin.',
			_ => null,
		} ?? switch (path) {
			'animeFavorites.titles' => 'Favori başlıklar',
			'animeFavorites.titleHint' => 'Anime olarak işaretlemek veya otomatik eşleşmeyi düzeltmek için bir başlık seçin.',
			'animeFavorites.automatic' => 'Otomatik',
			'animeFavorites.include' => 'anime',
			'animeFavorites.exclude' => 'anime değil',
			'animeFavorites.automaticIncluded' => 'Otomatik · Anime',
			'animeFavorites.automaticExcluded' => 'Otomatik · Anime değil',
			'animeFavorites.noLibraries' => 'Bağlı kitaplık yok.',
			'animeFavorites.noTitles' => 'Favori film veya şov yok.',
			'animeFavorites.empty' => 'Favori anime bulunamadı. Anime kitaplıklarınızı kontrol edin veya bir başlığı anime olarak işaretleyin.',
			'animeFavorites.saveFailed' => 'Anime ayarlarınız kaydedilemedi. Lütfen tekrar deneyin.',
			'addServer.addMediaBrowserTitle' => ({required Object product}) => '${product} sunucusu ekle',
			'addServer.serverUrls' => 'Sunucu URL\'leri',
			'addServer.serverUrlsHelper' => 'Virgülle ayrılmış birden fazla URL\'ye izin verilir.',
			'addServer.findServer' => 'Sunucu bul',
			'addServer.searchingLocalMediaBrowserServers' => ({required Object product}) => 'Yerel ${product} sunucuları aranıyor...',
			'addServer.localMediaBrowserServers' => ({required Object product}) => 'Kaydedilen ve yakındaki ${product} sunucuları',
			'addServer.username' => 'Kullanıcı adı',
			'addServer.password' => 'Şifre',
			'addServer.signIn' => 'Giriş Yap',
			'addServer.change' => 'Değiştir',
			'addServer.required' => 'Gerekli',
			'addServer.couldNotReachServer' => ({required Object error}) => 'Sunucuya ulaşılamadı: ${error}',
			'addServer.signInFailed' => ({required Object error}) => 'Giriş başarısız: ${error}',
			'addServer.quickConnectFailed' => ({required Object error}) => 'Hızlı Bağlantı başarısız: ${error}',
			'addServer.addPlexTitle' => 'Plex ile Giriş Yap',
			'addServer.pinExpired' => 'Giriş yapmadan önce PIN süresi doldu. Lütfen tekrar deneyin.',
			'addServer.failedToRegisterAccount' => ({required Object error}) => 'Hesap kaydı başarısız oldu: ${error}',
			'addServer.enterMediaBrowserUrlError' => ({required Object product}) => '${product} sunucu URL\'nizi girin',
			'addServer.addConnectionTitle' => 'Bağlantı ekle',
			'addServer.addConnectionTitleScoped' => ({required Object name}) => '${name} profiline ekle',
			'addServer.signInWithPlexCard' => 'Plex ile Giriş Yap',
			'addServer.signInWithPlexCardSubtitle' => 'Bu cihazı yetkilendirin. Paylaşılan sunucular eklenir.',
			'addServer.signInWithPlexCardSubtitleScoped' => 'Bir Plex hesabını yetkilendirin. Ev kullanıcıları profile dönüşür.',
			'addServer.connectToMediaBrowserCard' => ({required Object product}) => '${product} ile Bağlan',
			'addServer.connectToMediaBrowserCardSubtitle' => 'Sunucu URL\'nizi, kullanıcı adınızı ve şifrenizi girin.',
			'addServer.connectToMediaBrowserCardSubtitleScoped' => ({required Object product, required Object name}) => '${product} sunucunuza giriş yapın. ${name} profiline bağlanır.',
			'addServer.borrowFromAnotherProfile' => 'Başka bir profilden ödünç al',
			'addServer.borrowFromAnotherProfileSubtitle' => 'Başka bir profilin bağlantısını yeniden kullanın. PIN korumalı profiller bir PIN gerektirir.',
			'addServer.invalidCredentials' => 'Geçersiz kullanıcı adı veya şifre',
			'addServer.authResponseNotJson' => 'Kimlik doğrulama yanıtı geçerli bir JSON değildi',
			'addServer.authResponseIncomplete' => 'Sunucudan gelen oturum açma yanıtı eksikti',
			'addServer.quickConnectRejected' => 'Quick Connect sunucu tarafından reddedildi',
			'addServer.quickConnectNotJson' => 'Quick Connect yanıtı geçerli bir JSON değildi',
			'addServer.quickConnectMissingFields' => 'Quick Connect yanıtında kod veya gizli anahtar eksik',
			'addServer.quickConnectPollRejected' => 'Quick Connect yoklaması sunucu tarafından reddedildi',
			'addServer.serverTimedOut' => 'Sunucu zamanında yanıt vermedi',
			'addServer.responseNotJson' => 'Sunucu yanıtı geçerli bir JSON değildi',
			'addServer.responseMissingIdentity' => ({required Object product}) => 'Yanıtta kimlik veya sunucu adı eksik — bu bir ${product} sunucusu mu?',
			'addServer.probeFailed' => ({required Object error}) => 'Sunucuya ulaşılamadı: ${error}',
			'addServer.enterAtLeastOneUrl' => ({required Object product}) => 'En az bir ${product} sunucu URL\'si girin',
			'addServer.noReachableServer' => ({required Object product}) => 'Ulaşılabilir ${product} sunucusu bulunamadı',
			'addServer.urlsPointToDifferentServers' => ({required Object product}) => 'Bu URL\'ler farklı ${product} sunucularını gösteriyor',
			'addServer.urlDoesNotMatchServer' => ({required Object product}) => 'Bu URL, ${product} sunucusuyla eşleşmiyor',
			'addServer.redirectUnsupported' => 'Sunucu desteklenmeyen bir URL\'ye yönlendirdi',
			'addServer.redirectDifferentHost' => ({required Object product}) => 'Sunucu farklı bir ana makineye yönlendirdi. Nihai ${product} URL\'sini doğrudan girin.',
			'addServer.redirectInsecure' => 'Sunucu HTTPS\'den güvenli olmayan bir URL\'ye yönlendirdi',
			'addServer.redirectUnsupportedEnterFinal' => ({required Object product}) => 'Sunucu desteklenmeyen bir URL\'ye yönlendirdi. Nihai ${product} URL\'sini doğrudan girin.',
			'episodeDetails.previous' => 'Önceki bölüm',
			'episodeDetails.next' => 'Sonraki bölüm',
			'tvEdgeMenu.title' => 'TV gezinmesi',
			'tvEdgeMenu.top' => 'Üst çubuk',
			'tvEdgeMenu.both' => 'Üst çubuk ve yan menü',
			'tvEdgeMenu.hint' => 'Yan menüyü açmak için bir satırın ilk öğesinde sola basın. Dönmek için sağa veya Geri düğmesine basın.',
			'tvEdgeMenu.tryMenu' => 'Gezinmeyi dene',
			'tvEdgeMenu.allLibraries' => 'Tüm kitaplıklar',
			'tvEdgeMenu.browse' => 'Göz at',
			'tvEdgeMenu.more' => 'Diğer',
			'tvEdgeMenu.closeHint' => 'Kapatmak için sağa veya Geri düğmesine basın',
			'showDetailLayout.title' => 'Dizi ayrıntıları düzeni',
			'showDetailLayout.description' => 'Dizi ve bölümlerin televizyonda nasıl gösterileceğini seçin.',
			'showDetailLayout.compact' => 'Kompakt bölüm listesi',
			'showDetailLayout.cinematic' => 'Sinematik',
			'showDetailLayout.seasons' => 'Bir sezon seçin',
			'showDetailLayout.episodes' => 'Bölümler',
			'showDetailLayout.details' => 'Ayrıntılar',
			'showDetailLayout.cast' => 'Oyuncular',
			'showDetailLayout.related' => 'Benzer içerikler',
			'iconStyles.title' => 'Simge stili',
			'iconStyles.description' => 'Uygulama kontrollerinin görünümünü seçin. Değişiklikler bu profile uygulanır.',
			'iconStyles.current' => 'Luroka Bold',
			'iconStyles.lucide' => 'Lucide',
			'iconStyles.lucideDescription' => 'Kullanılamayan simgeler için Material alternatifleri içeren sade çizgi simgeleri.',
			'iconStyles.outline' => 'Material Outline',
			'kidsUi.labelMoonlight' => 'Ayışığı',
			'kidsUi.labelGalaxy' => 'Galaksi',
			'kidsUi.labelRedCarpet' => 'Kırmızı halı',
			'kidsUi.labelTreehouse' => 'Ağaç evi',
			'kidsUi.labelBeach' => 'Plaj',
			'kidsUi.labelCastle' => 'Kale',
			'kidsUi.labelCamping' => 'Kamp yapmak',
			'kidsUi.labelWinter' => 'Kış',
			'kidsUi.labelUnderwater' => 'Sualtı',
			'kidsUi.labelTapYourFavourite' => 'Favorinize dokunun',
			'kidsUi.labelDecideLater' => 'Daha sonra karar ver',
			'kidsUi.labelGettingYourMovieReady' => 'Filminiz hazırlanıyor…',
			'kidsUi.labelSkipIntro' => 'Girişi atla',
			'kidsUi.labelWatchLater' => 'Daha sonra izle',
			'kidsUi.labelSavedToWatchLater' => 'Daha sonra izle\'ye kaydedildi',
			'kidsUi.labelRemovedFromWatchLater' => 'Daha sonra Watch\'tan kaldırıldı',
			'kidsUi.labelCarousel' => 'Atlıkarınca',
			'kidsUi.labelBeforeBed' => 'Yatmadan önce',
			'kidsUi.labelNewForYou' => 'Sizin için yeni',
			'kidsUi.labelLittleKids' => 'Küçük çocuklar',
			'kidsUi.labelWorlds' => 'Dünyalar',
			'kidsUi.labelExploreWorlds' => 'Dünyaları keşfet',
			'kidsUi.labelCharacters' => 'Karakterler',
			'kidsUi.labelDinosaurs' => 'Dinozorlar',
			'kidsUi.labelDinos' => 'Dinozorlar',
			'kidsUi.labelLibraryListUnavailableCheckYourServerConnection' => 'Kütüphane listesi mevcut değil. Sunucu bağlantınızı kontrol edin.',
			'kidsUi.labelServerLibraryListIncompleteCheckServerAvailability' => 'Sunucu kitaplığı listesi eksik. Sunucu kullanılabilirliğini kontrol edin.',
			'kidsUi.labelNoLibrariesReturnedByTheConnectedServers' => 'Bağlı sunucular tarafından döndürülen kitaplık yok.',
			'kidsUi.labelTravel' => 'Seyahat',
			'kidsUi.labelWatchAgain' => 'Tekrar izle',
			'kidsUi.labelChooseATitle' => 'Bir başlık seçin',
			'kidsUi.labelAllTitles' => 'Tüm başlıklar',
			'kidsUi.labelQuickWatch' => 'Kısa seyir',
			'kidsUi.labelAddedToMyFavourites' => 'Favorilerime eklendi',
			'kidsUi.labelRemovedFromMyFavourites' => 'Favorilerim\'den kaldırıldı',
			'kidsUi.labelPickAStory' => 'Hikâye seç',
			'kidsUi.labelNotTonight' => 'Bu gece değil',
			'kidsUi.labelIdWatchIt' => 'Onu izlerdim',
			'kidsUi.labelLoveIt' => 'Bayıldım!',
			'kidsUi.labelAnything' => 'Herhangi bir şey',
			'kidsUi.labelViewer' => 'Görüntüleyici',
			'kidsUi.labelNewToUs' => 'Bizim için yeni',
			'kidsUi.labelFavourites' => 'Favoriler',
			'kidsUi.labelNoTakersThisTimeTryShufflingTheMovies' => 'Bu sefer alıcı yok. Filmleri karıştırmayı deneyin.',
			'kidsUi.labelThisMovieIsNoLongerAvailableForEveryone' => 'Bu film artık herkese açık değil.',
			'kidsUi.labelOff' => 'Kapalı',
			'kidsUi.labelShuffle' => 'Karıştır',
			'kidsUi.labelGuest' => 'Misafir',
			'kidsUi.labelAddSomeone' => 'Birisini ekle',
			'kidsUi.labelMum' => 'Anne',
			'kidsUi.labelDad' => 'Baba',
			'kidsUi.labelFriend' => 'Arkadaş',
			'kidsUi.labelEnterAName' => 'Bir ad girin',
			'kidsUi.labelChooseADifferentName' => 'Farklı bir ad seçin.',
			'kidsUi.labelCancel' => 'İptal',
			'kidsUi.labelAdd' => 'Ekle',
			'kidsUi.labelFamilyNight' => 'Aile gecesi',
			'kidsUi.labelJustMe' => 'Sadece ben',
			'kidsUi.labelWatchTogether' => 'Birlikte izle',
			'kidsUi.labelPastNights' => 'Geçmiş geceler',
			'kidsUi.labelEveryoneVotesGuestsFollowTheChildrensViewingLimits' => 'Herkes oy veriyor. Misafirler çocukların izleme sınırlarına uymaktadır.',
			'kidsUi.labelContinue' => 'Devam et',
			'kidsUi.labelFunny' => 'Komik',
			'kidsUi.labelMagic' => 'Büyü',
			'kidsUi.labelAdventure' => 'Macera',
			'kidsUi.labelAnimals' => 'Hayvanlar',
			'kidsUi.labelSleepy' => 'Uykulu',
			'kidsUi.labelAnyLength' => 'Herhangi bir uzunluk',
			'kidsUi.labelUpTo30Min' => '30 dakikaya kadar',
			'kidsUi.labelUpTo1Hour' => '1 saate kadar',
			'kidsUi.labelFullMovie' => 'Filmin tamamı',
			'kidsUi.labelSkipAndSurpriseUs' => 'Atlayın ve bizi şaşırtın',
			'kidsUi.labelFindMovies' => 'Film bul',
			'kidsUi.labelPickForUs' => 'Bizim için seç',
			'kidsUi.labelAllMatchingMoviesAreAlreadyHere' => 'Eşleşen tüm filmler zaten burada.',
			'kidsUi.labelChooseAnotherMovie' => 'Başka bir film seç',
			'kidsUi.labelNoMatchesYetTryAnotherMoodOrLength' => 'Henüz maç yok. Başka bir ruh hali veya uzunluk deneyin.',
			'kidsUi.labelStartVoting' => 'Oylamaya başlayın',
			'kidsUi.labelPickForMe' => 'Benim için seç',
			'kidsUi.labelBrowseAll' => 'Tümüne göz at',
			'kidsUi.labelReplaceLast' => 'Sonuncuyu değiştir',
			'kidsUi.labelAddMovie' => 'Film ekle',
			'kidsUi.labelChooseYourMovie' => 'Filminizi seçin',
			'kidsUi.label01Or2Points' => '0, 1 veya 2 puan',
			'kidsUi.labelStillTiedARandomDrawPickedThisMovie' => 'Hala bağlı! Bu film rastgele bir çekilişle seçildi.',
			'kidsUi.labelStartMovie' => 'Filmi başlat',
			'kidsUi.labelHideResults' => 'Sonuçları gizle',
			'kidsUi.labelSeeResults' => 'Sonuçları görün',
			'kidsUi.labelVoteAgain' => 'Tekrar oy verin',
			'kidsUi.labelMoviesYouStartHereWillAppearOnThis' => 'Burada başlattığınız filmler bu rafta görünecektir.',
			'kidsUi.labelCouldNotSaveYourCinema' => 'Sinemanız kaydedilemedi.',
			'kidsUi.labelDidYouEnjoyIt' => 'Hoşuna gitti mi?',
			'kidsUi.labelLovedIt' => 'Onu sevdim',
			'kidsUi.labelItWasGood' => 'Iyiydi',
			'kidsUi.labelNotForMe' => 'Benim için değil',
			'kidsUi.labelCouldNotSaveYourRating' => 'Derecelendirmeniz kaydedilemedi.',
			'kidsUi.labelMovieNight' => 'Film gecesi',
			'kidsUi.labelWhosWatching' => 'Kim izliyor?',
			'kidsUi.labelWhatsTheMood' => 'Ruh halin nasıl?',
			'kidsUi.labelChooseAMoodAndALength' => 'Bir ruh hali ve uzunluk seçin.',
			'kidsUi.labelTonightsNominees' => 'Bu gecenin adayları',
			'kidsUi.labelChooseAMovieOrBrowseAll' => 'Bir film seçin veya tümüne göz atın.',
			'kidsUi.labelChooseAPosterToReplaceIt' => 'Değiştirilecek bir poster seçin.',
			'kidsUi.labelYourVotesArePrivate' => 'Oylarınız özeldir.',
			'kidsUi.labelReady' => 'Hazır',
			'kidsUi.labelItsATie' => 'Bu bir kravat!',
			'kidsUi.labelRateTheFinalistsAgainAnotherTieGoesTo' => 'Finalistleri tekrar değerlendirin. Başka bir beraberlik rastgele bir çekilişe gidiyor.',
			'kidsUi.labelFinalVote' => 'Son oy',
			'kidsUi.labelStillTied' => 'Hala bağlı!',
			'kidsUi.labelLetTheWheelDecide' => 'Bırakın çark karar versin.',
			'kidsUi.labelTonightsMovie' => 'Bu gecenin filmi',
			'kidsUi.labelTonightsWinner' => 'Bu gecenin kazananı!',
			'kidsUi.labelChosenByDraw' => 'Çekilişle seçildi',
			'kidsUi.labelChooseAMovieToRateIt' => 'Derecelendirmek için bir film seçin.',
			'kidsUi.labelYourCinema' => 'Sizin sinemanız',
			'kidsUi.labelRememberedForYourNextMovieNight' => 'Bir sonraki film geceniz için hatırlandı.',
			'kidsUi.labelNoIntro' => 'Giriş yok',
			'kidsUi.labelOriginal' => 'Orijinal',
			'kidsUi.labelLagoon' => 'Lagün',
			'kidsUi.labelPeach' => 'Şeftali',
			'kidsUi.labelLilac' => 'Leylak',
			'kidsUi.labelSailor' => 'Denizci',
			'kidsUi.labelExplorer' => 'Kaşif',
			'kidsUi.labelBest' => 'En iyi',
			'kidsUi.labelMovies' => 'Filmler',
			'kidsUi.labelLibraryUnavailable' => 'Kütüphane kullanılamıyor',
			'kidsUi.labelNoMorePermittedEpisodesAvailable' => 'İzin verilen başka bölüm yok',
			'kidsUi.labelWholeSeason' => 'Tüm sezon',
			'kidsUi.labelSaveSelection' => 'Seçimi kaydet',
			'kidsUi.labelCouldNotLoadEpisodesTryAgain' => 'Bölümler yüklenemedi. Tekrar deneyin.',
			'kidsUi.labelNoMoviesFitThisTripTryMoreTime' => 'Bu geziye uygun film yok. Daha fazla zaman veya boş alan deneyin.',
			'kidsUi.labelSelected' => 'Seçildi',
			'kidsUi.labelDownloaded' => 'İndirildi',
			'kidsUi.labelSmallest' => 'En küçük',
			'kidsUi.labelPackForMyTrip' => 'Yolculuğum için bavulumu hazırla',
			'kidsUi.labelPickYourTripLengthAndFilePreferencePack' => 'Seyahat sürenizi ve dosya tercihinizi seçin. Seyahatim için paket, seçimi uygun filmlerle değiştirir. Kalite mevcut sürümlere bağlıdır.',
			'kidsUi.labelSearchTitles' => 'Başlıkları ara',
			'kidsUi.labelJumpToLetter' => 'Harfe atla',
			'kidsUi.labelAll' => 'Hepsi',
			'kidsUi.labelShows' => 'TV Dizileri',
			'kidsUi.labelNoTitlesHereYet' => 'Burada henüz başlık yok',
			'kidsUi.labelCouldNotCancelDownload' => 'İndirme işlemi iptal edilemedi',
			'kidsUi.labelShow' => 'TV Dizisi',
			'kidsUi.labelContinueWatching' => 'İzlemeye devam et',
			'kidsUi.labelShortAdventures' => 'Kısa maceralar',
			'kidsUi.labelMiniMovies' => 'Kısa filmler',
			'kidsUi.labelSomethingNew' => 'Yeni bir şey',
			'kidsUi.labelFindMoreShows' => 'Daha fazla gösteri bul',
			'kidsUi.labelResume' => 'Devam Et',
			'kidsUi.labelPlay' => 'Oynat',
			'kidsUi.labelStartWatching' => 'İzlemeye başla',
			'kidsUi.labelPreviousTitle' => 'Önceki başlık',
			'kidsUi.labelNextTitle' => 'Sonraki başlık',
			'kidsUi.labelDetails' => 'Ayrıntılar',
			'kidsUi.labelRemoveFavourite' => 'Favoriyi kaldır',
			'kidsUi.labelAddFavourite' => 'Favori ekle',
			'kidsUi.labelRemoveFromWatchLater' => 'Daha sonra İzle\'den kaldır',
			'kidsUi.labelAddToWatchLater' => 'Daha sonra İzlemeye Ekle',
			'kidsUi.labelPlayAgain' => 'Tekrar oyna',
			'kidsUi.labelMoreEpisodes' => 'Daha fazla bölüm',
			'kidsUi.labelJustOneEpisode' => 'Sadece bir bölüm',
			'kidsUi.labelFinishAMovieOrEpisodeAndItWill' => 'Bir filmi veya bölümü bitirdiğinizde burada görünecektir.',
			'kidsUi.labelYourFinishedStoriesArentAvailableRightNow' => 'Biten hikayeleriniz şu anda kullanılamıyor.',
			'kidsUi.labelChooseYourFirstStoryForThisCollection' => 'Bu koleksiyon için ilk hikayenizi seçin.',
			'kidsUi.labelNoStoriesFitThisTimeTryALonger' => 'Bu sefer hiçbir hikaye sığmıyor. Daha uzun bir seçim deneyin.',
			'kidsUi.labelPickAnotherStory' => 'Başka bir hikaye seç',
			'kidsUi.labelAddTitles' => 'Başlık ekle',
			'kidsUi.labelKidsRadio' => 'Çocuk Radyosu',
			'kidsUi.labelMyFavourites' => 'Favorilerim',
			'kidsUi.labelSomeStoriesAreUnavailable' => 'Bazı hikayeler kullanılamıyor',
			'kidsUi.labelSeeAll' => 'Tümünü gör',
			'kidsUi.labelMyCollections' => 'Koleksiyonlarım',
			'kidsUi.labelEditCollections' => 'Koleksiyonları düzenle',
			'kidsUi.labelPrepareForTravelParentPin' => 'Seyahate hazırlanın · Ebeveyn PIN\'i',
			'kidsUi.labelWaitingForAnAvailableCopy' => 'Kullanılabilir bir kopya bekleniyor',
			'kidsUi.labelWaitingForTheHostToPickAMovie' => 'Toplantı sahibinin film seçmesi bekleniyor',
			'kidsUi.labelThemeColour' => 'Tema rengi',
			'kidsUi.labelDefault' => 'Varsayılan',
			'kidsUi.labelSaved' => 'Kaydedildi',
			'kidsUi.labelCouldNotPlayThisTrack' => 'Bu parça çalınamadı.',
			'kidsUi.labelNoApprovedTracksAvailableRightNow' => 'Şu anda onaylanmış parça yok.',
			'kidsUi.labelSleepTimer' => 'Uyku zamanlayıcısı',
			'kidsUi.labelMusicAndStoriesPickedByAParent' => 'Bir ebeveyn tarafından seçilen müzik ve hikayeler',
			'kidsUi.labelTravelMyDownloads' => 'Seyahat • İndirdiklerim',
			'kidsUi.labelWaitingForAParent' => 'Bir ebeveyni bekliyorum',
			'kidsUi.labelAskAParent' => 'Bir ebeveyne sorun',
			'kidsUi.labelHomeStyle' => 'Ev tarzı',
			'kidsUi.labelAuto' => 'Otomatik',
			'kidsUi.labelKids' => 'Çocuklar',
			'kidsUi.labelOlderKids' => 'Daha büyük çocuklar',
			'kidsUi.labelMyCompanion' => 'Arkadaşım',
			'kidsUi.labelReadFocusedTitlesAloud' => 'Odaklanılan başlıkları yüksek sesle okuyun',
			'kidsUi.labelHomeAvatarAccessory' => 'Ev avatarı aksesuarı',
			'kidsUi.labelOutfit' => 'Kıyafet',
			'kidsUi.labelColour' => 'Renk',
			'kidsUi.labelFamilyIntelligence' => 'Aile Zekası',
			'kidsUi.labelCheckAgeRatingsReviewTitlesAndSetContent' => 'Yaş derecelendirmelerini kontrol edin, başlıkları inceleyin ve içerik sınırlarını ayarlayın',
			'kidsUi.labelSensitiveContent' => 'Hassas içerik',
			'kidsUi.labelHidesMatchesInEnglishDescriptionsGenresAndAdvisories' => 'İngilizce açıklamalarda, türlerde ve tavsiyelerde eşleşmeleri gizler. Eksik veya tamamlanmamış etiketler sahneleri kaçırabilir.',
			'kidsUi.labelTravelDownloadAllowance' => 'Seyahat indirme ödeneği',
			'kidsUi.labelUsesReportedMediaSizesExistingDownloadsAreKept' => 'Bildirilen ortam boyutlarını kullanır. Mevcut indirmeler korunur.',
			'kidsUi.labelNoLimit' => 'Sınır yok',
			'kidsUi.labelPlayTheNextEpisodeAutomatically' => 'Sonraki bölümü otomatik olarak oynat',
			'kidsUi.labelAlwaysOffInTheLast30MinutesBefore' => 'Yatmadan önceki son 30 dakika içinde daima kapalı olun.',
			'kidsUi.labelOnlyStartMoviesThatFitBeforeBedtime' => 'Yalnızca yatmadan önce uygun olan filmleri başlatın',
			'kidsUi.labelUsesTheFullRuntimeMoviesWithoutARuntime' => 'Tam çalışma zamanını kullanır. Çalışma zamanı olmayan filmlerin bunun kapatılması gerekir.',
			'kidsUi.labelSaturdayAndSunday' => 'Cumartesi ve Pazar',
			'kidsUi.labelUseDailyLimit' => 'Günlük sınırı kullan',
			'kidsUi.labelLearningHours' => 'Öğrenme saatleri',
			'kidsUi.labelOnlyTitlesMarkedByAParentInKids' => 'Bu saatlerde yalnızca Çocuk profillerinde bir ebeveyn tarafından işaretlenen oyunlar oynatılabilir. İşaretli başlıklar olmadan oynatma engellenir.',
			'kidsUi.labelLearningStarts' => 'Öğrenme başlıyor',
			'kidsUi.labelLearningEnds' => 'Öğrenme biter',
			'kidsUi.labelLearning' => 'Öğrenme',
			'kidsUi.labelReviewOnThisDevice' => 'Bu cihazda inceleme',
			'kidsUi.labelAllowOnePlaybackStart' => 'Bir oynatmanın başlatılmasına izin ver',
			'kidsUi.labelApproveThisEpisode' => 'Bu bölümü onayla',
			'kidsUi.labelAlwaysApproveAgeAndLibraryRulesStillApply' => 'Her zaman onayla • yaş ve kütüphane kuralları hâlâ geçerlidir',
			'kidsUi.labelDeny' => 'Reddet',
			'kidsUi.labelNoLibraryTitlesOnHomeOpenAMovie' => 'Ana Sayfada kütüphane başlığı yok. Bir filmi veya şovu açın ve Çocuk profilleri\'ni seçin.',
			'kidsUi.labelAParentRatingCanFillAMissingRating' => 'Ebeveyn derecelendirmesi eksik bir derecelendirmeyi doldurabilir. Daha katı yaş ve kütüphane kuralları hâlâ geçerlidir.',
			'kidsUi.labelParentMinimumAge' => 'Ebeveyn minimum yaşı',
			'kidsUi.labelNotSet' => 'Ayarlanmadı',
			'kidsUi.labelNotAssessed' => 'Değerlendirilmedi',
			'kidsUi.labelBlockThisTitle' => 'Bu başlığı engelle',
			'kidsUi.labelConflictingTitleIdsCheckYourServerMatch' => 'Çakışan başlık kimlikleri · sunucu eşleşmenizi kontrol edin',
			'kidsUi.labelBlocked' => 'Engellendi',
			'kidsUi.labelFamilyGuide' => 'Aile rehberi',
			'kidsUi.labelMovieNightCinemaIntro' => 'Film Gecesi sinema tanıtımı',
			'kidsUi.labelShowTheTheatreWhileTheMovieLoads' => 'Film yüklenirken sinema salonunu gösterin.',
			'kidsUi.labelWorldsLibraryCheck' => 'Dünyalar kütüphanesi kontrolü',
			'kidsUi.labelAllAvailableLibrariesLoaded' => 'Mevcut tüm kütüphaneler yüklendi.',
			'kidsUi.labelCheckUsUkAndGermanCertificationsThroughTmdb' => 'TMDB aracılığıyla ABD, İngiltere ve Almanya sertifikalarını kontrol edin ve Cinemeta açıklamalarında içerik ipuçlarını arayın. Alt ayrıntıları değil, paylaşım başlığı kimliklerini kontrol eder. İncelemeler bu cihaza kaydedilir.',
			'kidsUi.labelCheckMoviesAndShowsOnHome' => 'Ana Sayfa\'da filmleri ve programları kontrol edin',
			'kidsUi.labelCheckThisTitle' => 'Bu başlığı kontrol edin',
			'kidsUi.labelOnlyVerifiedTitles' => 'Yalnızca doğrulanmış başlıklar',
			'kidsUi.labelHideUncheckedTitlesAndConflictingRatingsUntilReviewed' => 'İncelenene kadar işaretlenmemiş başlıkları ve çakışan derecelendirmeleri gizleyin. Bilinen bir yaş gereklidir.',
			'kidsUi.labelContentLimits' => 'İçerik sınırları',
			'kidsUi.labelMaximumIntensityAllowed' => 'İzin verilen maksimum yoğunluk',
			'kidsUi.labelUsesYourAssessmentsAndEnglishMetadataCluesUnlabelled' => 'Değerlendirmelerinizi ve İngilizce meta veri ipuçlarını kullanır. Etiketlenmemiş sahneler kaçırılabilir.',
			'kidsUi.labelNeedsReview' => 'İncelenmesi gerekiyor',
			'kidsUi.labelCheckedTitles' => 'Kontrol edilen başlıklar',
			'kidsUi.labelPyjamas' => 'Pijama',
			'kidsUi.labelGoodnight' => 'Iyi geceler',
			'kidsUi.labelFinishThisEpisode' => 'Bu bölümü bitir',
			'kidsUi.labelRemoveFromKidsRadio' => 'Kids Radio\'dan kaldır',
			'kidsUi.labelAddToKidsRadioRatingAndLibraryRules' => 'Kids Radio\'ya Ekle • derecelendirme ve kütüphane kuralları geçerlidir',
			'kidsUi.labelRemoveFromAskAParent' => 'Ebeveyne sor\'dan kaldır',
			'kidsUi.labelShowTitleInAskAParent' => 'Ebeveyne sor bölümünde başlığı göster',
			'kidsUi.labelRemoveFromLearningHours' => 'Öğrenme saatlerinden çıkar',
			'kidsUi.labelAllowDuringLearningHours' => 'Öğrenme saatlerinde izin ver',
			'kidsUi.labelRemoveFromParentPicks' => 'Ebeveyn seçimlerinden kaldır',
			'kidsUi.labelSendToParentPicks' => 'Ebeveyn seçimlerine gönder',
			'kidsUi.labelUnhide' => 'Göster',
			'kidsUi.labelHide' => 'Gizle',
			'kidsUi.labelRemoveApproval' => 'Onayı kaldır',
			'kidsUi.labelApprove' => 'Onayla',
			'kidsUi.labelApproveForAllLinkedKids' => 'Bağlantılı tüm çocuklar için onayla',
			'kidsUi.labelParentPicks' => 'Ebeveyn seçimleri',
			'kidsUi.labelSpace' => 'Uzay',
			'kidsUi.labelBecauseYouLove' => 'Sevdiğin için…',
			'kidsUi.labelNewAdventures' => 'Yeni maceralar',
			'kidsUi.labelCosyStories' => 'Rahat hikayeler',
			'kidsUi.labelMadeForYou' => 'Senin için yapıldı',
			'kidsUi.labelFastFun' => 'Hızlı ve Eğlenceli',
			'kidsUi.labelHeroes' => 'Kahramanlar',
			'kidsUi.labelFairyTales' => 'Peri Masalları',
			'kidsUi.labelSingAlong' => 'Birlikte Şarkı Söyleyin',
			'kidsUi.labelRobots' => 'Robotlar',
			'kidsUi.labelDragons' => 'Ejderhalar',
			'kidsUi.labelMysteries' => 'Gizemler',
			'kidsUi.labelSports' => 'Spor',
			'kidsUi.labelPirates' => 'Korsanlar',
			'kidsUi.labelBedtime' => 'Yatma zamanı',
			'kidsUi.labelTogether' => 'Birlikte',
			'kidsUi.labelCrown' => 'Taç',
			'kidsUi.labelFlower' => 'Çiçek',
			'kidsUi.labelStar' => 'Yıldız',
			'kidsUi.labelHeadphones' => 'Kulaklıklar',
			'kidsUi.labelNone' => 'Yok',
			'kidsUi.labelFox' => 'Tilki',
			'kidsUi.labelBear' => 'Ayı',
			'kidsUi.labelOwl' => 'Baykuş',
			'kidsUi.labelPanda' => 'Panda',
			'kidsUi.labelCat' => 'Kedi',
			'kidsUi.labelDog' => 'Köpek',
			'kidsUi.labelScaryScenes' => 'Korkunç sahneler',
			'kidsUi.labelViolence' => 'Şiddet',
			'kidsUi.labelStrongLanguage' => 'Güçlü dil',
			'kidsUi.labelMatureThemes' => 'Yetişkin temaları',
			'kidsUi.labelFlashingLights' => 'Yanıp sönen ışıklar',
			'kidsUi.labelIntenseScenes' => 'Yoğun sahneler',
			'kidsUi.labelSexualContent' => 'Cinsel içerik',
			'kidsUi.labelAlcoholAndDrugs' => 'Alkol ve uyuşturucu',
			'kidsUi.labelMild' => 'Hafif',
			'kidsUi.labelModerate' => 'Orta',
			'kidsUi.labelStrong' => 'Güçlü',
			'kidsUi.labelWatchRequest' => 'İzleme isteği',
			'kidsUi.labelIncludingShortEpisodes' => 'Kısa bölümler dahil',
			'kidsUi.labelSpaceUnknown' => 'Uzay bilinmiyor',
			'kidsUi.labelUnrated' => 'Derecelendirilmemiş',
			'kidsUi.labelConnectTmdbInDiscoverForCertifications' => 'Sertifikalar için Discover\'da TMDB\'yi bağlayın.',
			'kidsUi.labelMovie' => 'Film',
			'kidsUi.welcomeName' => ({required Object name}) => 'Hoş geldiniz, ${name}',
			'kidsUi.turnName' => ({required Object name}) => '${name}\'in sırası',
			'kidsUi.passName' => ({required Object name}) => '${name}\'e geç',
			'kidsUi.chooseDevice' => ({required Object name}) => '${name} seçsin',
			'kidsUi.voteDevice' => ({required Object name}) => '${name}\'e oy verin',
			'kidsUi.seatCount' => ({required Object count}) => '8 koltuktan ${count}\'i dolu',
			'kidsUi.voterCount' => ({required Object number, required Object total}) => 'Seçmen ${number} / ${total}',
			'kidsUi.movieCount' => ({required Object number, required Object total}) => '${number} / ${total}',
			'kidsUi.pointTotal' => ({required Object score}) => '${score} puan',
			'kidsUi.availableTime' => ({required Object count}) => '${count} dakika mevcut',
			'kidsUi.minutesShort' => ({required Object count}) => '${count} dakika',
			'kidsUi.minutesLeft' => ({required Object count}) => '${count} dakika kaldı',
			'kidsUi.hoursShort' => ({required Object count}) => '${count} saat',
			'kidsUi.cinemaName' => ({required Object name}) => 'Sinema: ${name}',
			'kidsUi.becauseTitle' => ({required Object name}) => 'Çünkü ${name}\'i izledin',
			'kidsUi.addCollection' => ({required Object name}) => '${name}\'e ekle',
			'kidsUi.removeCollection' => ({required Object name}) => '${name}\'den kaldır',
			'kidsUi.travelTitle' => ({required Object count}) => 'Seçilenleri indir (${count})',
			'kidsUi.travelQueue' => ({required Object count}) => '${count} sıraya alındı',
			'kidsUi.travelMissing' => ({required Object count}) => '${count} sıraya alınmadı. Bağlantıyı, depolamayı ve indirme ayarlarını kontrol edin.',
			'kidsUi.spaceFree' => ({required Object size}) => '${size} mevcut',
			'kidsUi.spaceSelected' => ({required Object size}) => '${size} seçildi',
			'kidsUi.checkingTitles' => ({required Object total, required Object number}) => '${total}\'nin ${number}\'i kontrol ediliyor',
			'kidsUi.checkedTitles' => ({required Object count}) => '${count} kontrol edildi',
			'kidsUi.failedTitles' => ({required Object count}) => '${count} kullanılamıyor',
			'kidsUi.cannotOpen' => ({required Object name}) => '${name} açılamadı.',
			'kidsUi.serverRating' => ({required Object name}) => 'Sunucu: ${name}',
			'kidsUi.parentRating' => ({required Object name}) => 'Ebeveyn: ${name}',
			'kidsUi.contentClues' => ({required Object name}) => 'Sinema ipuçları: ${name}',
			'kidsUi.titlesLoaded' => ({required Object count}) => '${count} başlık yüklendi',
			'kidsUi.continueShow' => ({required Object season, required Object episode}) => 'Devam S${season} E${episode}',
			'kidsUi.episodeNumber' => ({required Object episode}) => 'E${episode}',
			'kidsUi.seasonEpisode' => ({required Object season, required Object episode}) => 'S${season} E${episode}',
			'kidsUi.labelEmotionalDistress' => 'Duygusal sıkıntı',
			'kidsUi.labelRooftops' => 'Çatılar',
			'kidsUi.labelMoonrise' => 'Ayın Doğuşu',
			'kidsUi.labelSunlitCoast' => 'Güneşli Sahil',
			'kidsUi.labelAfterglow' => 'Akşam kızıllığı',
			_ => null,
		};
	}
}
