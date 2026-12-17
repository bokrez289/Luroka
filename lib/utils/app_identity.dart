/// Fork identity kept separate from translated upstream product copy.
abstract final class AppIdentity {
  static const name = 'Luroka';
  static const logoAsset = 'assets/luroka.png';
  static const markAsset = 'assets/luroka-mark.svg';
  static const dashboardIconUrl = 'https://luroka.app/assets/luroka-mark.svg';
  static const sourceUrl = 'https://github.com/bokrez289/luroka';
  static const androidUpdateFeedUrl = '';
  static const upstreamUrl = 'https://github.com/edde746/plezy';
  static const upstreamWebsiteUrl = 'https://github.com/edde746/plezy';
  static const privacyUrl = 'https://luroka.app/privacy.html';
  static const licenseUrl = 'https://www.gnu.org/licenses/gpl-3.0.html';

  static String get issuesUrl => '$sourceUrl/issues';
  static String get documentationUrl => '$sourceUrl#readme';
}
