import Darwin
import Flutter
import GoogleCast
import UIKit

final class CastSender: NSObject, FlutterPlugin {
  private let status: FlutterMethodChannel
  private let connection: FlutterMethodChannel
  private var controller: CastControls?
  private var picker: CastReceiverPicker?
  private var initialized = false

  private init(messenger: FlutterBinaryMessenger) {
    status = FlutterMethodChannel(name: "com.luroka/cast_status", binaryMessenger: messenger)
    connection = FlutterMethodChannel(name: "com.luroka/cast_connection", binaryMessenger: messenger)
  }

  static func register(with registrar: FlutterPluginRegistrar) {
    let messenger = registrar.messenger()
    let sender = CastSender(messenger: messenger)
    registrar.addMethodCallDelegate(
      sender, channel: FlutterMethodChannel(name: "com.luroka/cast_sender", binaryMessenger: messenger))
  }

  func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getCastWifiAddress":
      result(wifiAddress())
    case "closeCastPlayback":
      picker?.finish(connected: false)
      controller?.finish()
      result(nil)
    case "openCastTest", "openCastPlayback", "pickCastReceiver":
      guard controller == nil, picker == nil,
        let window = UIApplication.shared.connectedScenes.compactMap({ ($0 as? UIWindowScene)?.keyWindow }).first,
        var host = window.rootViewController,
        let arguments = call.arguments as? [String: Any]
      else {
        result(FlutterError(code: "unavailable", message: nil, details: nil))
        return
      }
      while let presented = host.presentedViewController { host = presented }
      if !initialized {
        let criteria = GCKDiscoveryCriteria(applicationID: kGCKDefaultMediaReceiverApplicationID)
        GCKCastContext.setSharedInstanceWith(GCKCastOptions(discoveryCriteria: criteria))
        initialized = true
        NotificationCenter.default.addObserver(
          self, selector: #selector(castStateChanged(_:)),
          name: .gckCastStateDidChange, object: nil)
      }
      publishConnectionState()
      if call.method == "pickCastReceiver" {
        if GCKCastContext.sharedInstance().sessionManager.currentCastSession?.remoteMediaClient != nil {
          result(["connected": true])
          return
        }
        let picker = CastReceiverPicker(labels: arguments) { [weak self] connected in
          self?.picker = nil
          result(connected ? ["connected": true] : nil)
        }
        self.picker = picker
        let navigation = UINavigationController(rootViewController: picker)
        if host.traitCollection.userInterfaceIdiom == .pad {
          navigation.modalPresentationStyle = .popover
          navigation.preferredContentSize = CGSize(width: 360, height: 300)
          let popover = navigation.popoverPresentationController
          popover?.sourceView = host.view
          popover?.permittedArrowDirections = []
          popover?.delegate = picker
        } else {
          navigation.modalPresentationStyle = .pageSheet
          navigation.sheetPresentationController?.detents = [.medium(), .large()]
          navigation.presentationController?.delegate = picker
        }
        host.present(navigation, animated: true)
        return
      }
      let isTest = call.method == "openCastTest"
      let controls = CastControls(arguments: arguments, status: status) { [weak self] value in
        self?.controller = nil
        if !isTest { result(value) }
      }
      controller = controls
      let navigation = UINavigationController(rootViewController: controls)
      if host.traitCollection.userInterfaceIdiom == .pad {
        navigation.modalPresentationStyle = .formSheet
        navigation.preferredContentSize = CGSize(width: 540, height: arguments["isMusic"] as? Bool == true ? 580 : 390)
        navigation.isModalInPresentation = true
      } else {
        navigation.modalPresentationStyle = .fullScreen
      }
      host.present(navigation, animated: true)
      if isTest { result(true) }
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  @objc private func castStateChanged(_ notification: Notification) {
    publishConnectionState()
  }

  private func publishConnectionState() {
    let context = GCKCastContext.sharedInstance()
    let device = context.castState == .connected
      ? context.sessionManager.currentCastSession?.device.friendlyName ?? ""
      : nil
    connection.invokeMethod("changed", arguments: device)
  }

  private func wifiAddress() -> String? {
    var addresses: UnsafeMutablePointer<ifaddrs>?
    guard getifaddrs(&addresses) == 0 else { return nil }
    defer { freeifaddrs(addresses) }
    var entry = addresses
    while let interface = entry?.pointee {
      entry = interface.ifa_next
      guard String(cString: interface.ifa_name) == "en0",
        let address = interface.ifa_addr, address.pointee.sa_family == UInt8(AF_INET)
      else { continue }
      var buffer = [CChar](repeating: 0, count: Int(NI_MAXHOST))
      if getnameinfo(address, socklen_t(address.pointee.sa_len), &buffer, socklen_t(buffer.count),
                     nil, 0, NI_NUMERICHOST) == 0 {
        let ip = String(cString: buffer)
        let octets = ip.split(separator: ".").compactMap { Int($0) }
        if octets.count == 4 && (octets[0] == 10 ||
          (octets[0] == 192 && octets[1] == 168) ||
          (octets[0] == 172 && (16...31).contains(octets[1]))) { return ip }
      }
    }
    return nil
  }
}

private final class CastReceiverPicker: UITableViewController, GCKDiscoveryManagerListener, GCKSessionManagerListener,
  UIPopoverPresentationControllerDelegate {
  private let labels: [String: Any]
  private let result: (Bool) -> Void
  private let cast = GCKCastContext.sharedInstance()
  private var connecting = false
  private var finished = false

  init(labels: [String: Any], result: @escaping (Bool) -> Void) {
    self.labels = labels
    self.result = result
    super.init(style: .insetGrouped)
  }

  required init?(coder: NSCoder) { nil }

  override func viewDidLoad() {
    super.viewDidLoad()
    title = "Chromecast"
    navigationItem.leftBarButtonItem = UIBarButtonItem(
      barButtonSystemItem: .cancel, target: self, action: #selector(cancel))
    updateStatus()
    cast.sessionManager.add(self)
    cast.discoveryManager.add(self)
    cast.discoveryManager.startDiscovery()
  }

  private func updateStatus(_ message: String? = nil) {
    let placeholder = UILabel()
    placeholder.textAlignment = .center
    placeholder.numberOfLines = 0
    placeholder.textColor = .secondaryLabel
    placeholder.text = message ?? labels["searchingLabel"] as? String
    tableView.backgroundView = placeholder
    placeholder.isHidden = message == nil && cast.discoveryManager.deviceCount > 0
    tableView.isUserInteractionEnabled = !connecting
    tableView.reloadData()
  }

  func didUpdateDeviceList() {
    if !finished && !connecting { updateStatus() }
  }

  override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
    connecting ? 0 : Int(cast.discoveryManager.deviceCount)
  }

  override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
    let cell = tableView.dequeueReusableCell(withIdentifier: "receiver") ??
      UITableViewCell(style: .default, reuseIdentifier: "receiver")
    let device = cast.discoveryManager.device(at: UInt(indexPath.row))
    cell.textLabel?.text = device.friendlyName ?? labels["unknownDeviceLabel"] as? String
    cell.accessoryType = .disclosureIndicator
    return cell
  }

  override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
    guard !connecting, UInt(indexPath.row) < cast.discoveryManager.deviceCount else { return }
    let device = cast.discoveryManager.device(at: UInt(indexPath.row))
    connecting = true
    updateStatus(labels["connectingLabel"] as? String)
    if !cast.sessionManager.startSession(with: device) { connectionFailed() }
  }

  func sessionManager(_ sessionManager: GCKSessionManager, didStart session: GCKCastSession) {
    finish(connected: true)
  }

  func sessionManager(_ sessionManager: GCKSessionManager, didFailToStart session: GCKCastSession, withError error: Error) {
    connectionFailed()
  }

  private func connectionFailed() {
    guard !finished else { return }
    connecting = false
    updateStatus()
    let alert = UIAlertController(title: nil, message: labels["setupError"] as? String, preferredStyle: .alert)
    alert.addAction(UIAlertAction(title: labels["okLabel"] as? String, style: .default))
    present(alert, animated: true)
  }

  @objc private func cancel() { finish(connected: false) }

  func presentationControllerDidDismiss(_ presentationController: UIPresentationController) {
    finish(connected: false, alreadyDismissed: true)
  }

  func popoverPresentationControllerDidDismissPopover(_ popoverPresentationController: UIPopoverPresentationController) {
    finish(connected: false, alreadyDismissed: true)
  }

  func finish(connected: Bool, alreadyDismissed: Bool = false) {
    guard !finished else { return }
    finished = true
    cast.sessionManager.remove(self)
    cast.discoveryManager.remove(self)
    cast.discoveryManager.stopDiscovery()
    if !connected && connecting { cast.sessionManager.endSessionAndStopCasting(false) }
    if !alreadyDismissed, let navigationController, navigationController.presentingViewController != nil {
      navigationController.dismiss(animated: true) { self.result(connected) }
    } else {
      result(connected)
    }
  }
}

private final class CastControls: UIViewController, GCKRequestDelegate {
  private let arguments: [String: Any]
  private let status: FlutterMethodChannel
  private let result: ([String: Any]?) -> Void
  private let contentId = UUID().uuidString
  private let playButton = UIButton(type: .system)
  private let seekBackButton = UIButton(type: .system)
  private let seekForwardButton = UIButton(type: .system)
  private let receiverVolume = UISlider()
  private let previousTrackButton = UIButton(type: .system)
  private let nextTrackButton = UIButton(type: .system)
  private let stopButton = UIButton(type: .system)
  private let subtitlesButton = UIButton(type: .system)
  private let audioButton = UIButton(type: .system)
  private let seekBar = UISlider()
  private let receiverLabel = UILabel()
  private var artworkTask: URLSessionDataTask?
  private var timer: Timer?
  private var request: GCKRequest?
  private var autoplay: Bool
  private var played = false
  private var completed = false
  private var finishing = false
  private var pendingStop = false
  private var position: TimeInterval = 0
  private var duration: TimeInterval = 0
  private var lastPaused: Bool?
  private var lastReport: TimeInterval = 0
  private var skipSeconds: Int { Int(label("skipSeconds") ?? "") ?? 10 }
  private var isMusic: Bool { arguments["isMusic"] as? Bool == true }
  private var isTablet: Bool { traitCollection.userInterfaceIdiom == .pad }
  private var client: GCKRemoteMediaClient? { GCKCastContext.sharedInstance().sessionManager.currentCastSession?.remoteMediaClient }
  private var ownsMedia: Bool {
    guard let media = client?.mediaStatus?.mediaInformation else { return false }
    if media.contentID == contentId { return true }
    guard let url = label("mediaUrl") else { return false }
    return media.contentURL?.absoluteString == url || media.contentID == url
  }
  private var captions: [[String: Any]] { arguments["subtitles"] as? [[String: Any]] ?? [] }
  private var audio: [[String: Any]] { arguments["audioTracks"] as? [[String: Any]] ?? [] }

  init(arguments: [String: Any], status: FlutterMethodChannel, result: @escaping ([String: Any]?) -> Void) {
    self.arguments = arguments
    self.status = status
    self.result = result
    autoplay = arguments["autoplay"] as? Bool == true
    duration = max(0, ((arguments["durationMs"] as? NSNumber)?.doubleValue ?? 0) / 1000)
    super.init(nibName: nil, bundle: nil)
  }

  required init?(coder: NSCoder) { nil }

  override func viewDidLoad() {
    super.viewDidLoad()
    view.backgroundColor = .systemBackground
    title = "Chromecast"
    navigationItem.leftBarButtonItem = UIBarButtonItem(
      barButtonSystemItem: .close, target: self, action: #selector(close))
    navigationItem.rightBarButtonItem = UIBarButtonItem(customView: GCKUICastButton(frame: CGRect(x: 0, y: 0, width: 44, height: 44)))
    bind(playButton, "playLabel", #selector(playPause))
    bind(seekBackButton, "backLabel", #selector(seekBack))
    bind(seekForwardButton, "forwardLabel", #selector(seekForward))
    seekBackButton.setTitle("↶ \(skipSeconds)", for: .normal)
    seekBackButton.accessibilityLabel = label("backLabel")
    seekForwardButton.setTitle("\(skipSeconds) ↷", for: .normal)
    seekForwardButton.accessibilityLabel = label("forwardLabel")
    bind(stopButton, "stopLabel", #selector(close))
    bind(subtitlesButton, "subtitlesLabel", #selector(chooseSubtitles))
    bind(audioButton, "audioLabel", #selector(chooseAudio))
    seekBar.accessibilityLabel = label("seekLabel")
    seekBar.isContinuous = false
    seekBar.addTarget(self, action: #selector(seekFromSlider), for: .valueChanged)
    let artwork = UIImageView(image: UIImage(systemName: isMusic ? "music.note" : "play.rectangle"))
    artwork.contentMode = .scaleAspectFit
    artwork.backgroundColor = .secondarySystemBackground
    artwork.layer.cornerRadius = 16
    artwork.clipsToBounds = true
    artwork.heightAnchor.constraint(equalToConstant: isTablet ? (isMusic ? 104 : 84) : 170).isActive = true
    artwork.isAccessibilityElement = false
    if let url = label("artworkUrl").flatMap(URL.init(string:)) {
      artworkTask = URLSession.shared.dataTask(with: url) { data, _, _ in
        guard let data, let image = UIImage(data: data) else { return }
        DispatchQueue.main.async {
          artwork.contentMode = .scaleAspectFill
          artwork.image = image
        }
      }
      artworkTask?.resume()
    }
    let mediaTitle = UILabel()
    mediaTitle.font = .preferredFont(forTextStyle: isTablet ? .title2 : .title1)
    mediaTitle.adjustsFontForContentSizeCategory = true
    mediaTitle.numberOfLines = 0
    mediaTitle.text = label("title") ?? "Big Buck Bunny"
    receiverLabel.font = .preferredFont(forTextStyle: .subheadline)
    receiverLabel.adjustsFontForContentSizeCategory = true
    receiverLabel.textColor = .secondaryLabel
    receiverLabel.numberOfLines = 0
    bind(previousTrackButton, "previousLabel", #selector(previousTrack))
    bind(nextTrackButton, "nextLabel", #selector(nextTrack))
    if isMusic {
      previousTrackButton.setTitle(nil, for: .normal)
      previousTrackButton.setImage(UIImage(systemName: "backward.end.fill"), for: .normal)
      previousTrackButton.accessibilityLabel = label("previousLabel")
      nextTrackButton.setTitle(nil, for: .normal)
      nextTrackButton.setImage(UIImage(systemName: "forward.end.fill"), for: .normal)
      nextTrackButton.accessibilityLabel = label("nextLabel")
    }
    let transport = UIStackView(arrangedSubviews: [
      isMusic ? previousTrackButton : seekBackButton, playButton, isMusic ? nextTrackButton : seekForwardButton,
    ])
    transport.distribution = .fillEqually
    if isTablet {
      let config = UIImage.SymbolConfiguration(pointSize: 28, weight: .semibold)
      playButton.setPreferredSymbolConfiguration(config, forImageIn: .normal)
      playButton.heightAnchor.constraint(greaterThanOrEqualToConstant: 56).isActive = true
    }
    let options = UIStackView()
    options.distribution = .fillEqually
    if audio.count > 1 { options.addArrangedSubview(audioButton) }
    if !captions.isEmpty { options.addArrangedSubview(subtitlesButton) }
    options.addArrangedSubview(stopButton)
    let stack = UIStackView()
    if isTablet {
      let metadata = UIStackView(arrangedSubviews: [mediaTitle, receiverLabel])
      metadata.axis = .vertical
      metadata.spacing = 4
      let header = UIStackView(arrangedSubviews: [artwork, metadata])
      header.alignment = .center
      header.spacing = 16
      artwork.widthAnchor.constraint(equalToConstant: isMusic ? 104 : 148).isActive = true
      stack.addArrangedSubview(header)
      stack.setCustomSpacing(16, after: header)
    } else {
      [artwork, mediaTitle, receiverLabel].forEach(stack.addArrangedSubview)
    }
    [seekBar, transport, options].forEach(stack.addArrangedSubview)
    if isMusic {
      let volumeLabel = UILabel()
      volumeLabel.text = label("volumeLabel")
      volumeLabel.font = .preferredFont(forTextStyle: .subheadline)
      stack.addArrangedSubview(volumeLabel)
      receiverVolume.accessibilityLabel = label("volumeLabel")
      receiverVolume.isContinuous = false
      receiverVolume.addTarget(self, action: #selector(changeVolume), for: .valueChanged)
      stack.addArrangedSubview(receiverVolume)

      let tracks = arguments["upcoming"] as? [[String: Any]] ?? []
      if !tracks.isEmpty {
        let queueLabel = UILabel()
        queueLabel.text = label("upNextLabel")
        queueLabel.font = .preferredFont(forTextStyle: .headline)
        stack.addArrangedSubview(queueLabel)
        for (index, track) in tracks.prefix(5).enumerated() {
          let button = UIButton(type: .system)
          let title = [track["title"] as? String, track["artist"] as? String].compactMap { $0 }.joined(separator: " · ")
          button.setTitle(title, for: .normal)
          button.contentHorizontalAlignment = .leading
          button.titleLabel?.numberOfLines = 2
          button.heightAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true
          button.addAction(UIAction { [weak self] _ in self?.jumpTrack(index + 1) }, for: .touchUpInside)
          stack.addArrangedSubview(button)
        }
      }
    }
    stack.axis = .vertical
    stack.spacing = 8
    let scroll = UIScrollView()
    scroll.translatesAutoresizingMaskIntoConstraints = false
    stack.translatesAutoresizingMaskIntoConstraints = false
    view.addSubview(scroll)
    scroll.addSubview(stack)
    NSLayoutConstraint.activate([
      scroll.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
      scroll.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
      scroll.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
      scroll.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
      stack.topAnchor.constraint(equalTo: scroll.contentLayoutGuide.topAnchor, constant: 16),
      stack.bottomAnchor.constraint(equalTo: scroll.contentLayoutGuide.bottomAnchor, constant: -20),
      stack.leadingAnchor.constraint(equalTo: scroll.contentLayoutGuide.leadingAnchor, constant: 24),
      stack.trailingAnchor.constraint(equalTo: scroll.contentLayoutGuide.trailingAnchor, constant: -24),
      stack.widthAnchor.constraint(equalTo: scroll.frameLayoutGuide.widthAnchor, constant: -48),
    ])
    let timer = Timer(timeInterval: 0.5, repeats: true) { [weak self] _ in self?.refresh() }
    self.timer = timer
    RunLoop.main.add(timer, forMode: .common)
    refresh()
  }

  private func label(_ key: String) -> String? { arguments[key] as? String }

  private func bind(_ button: UIButton, _ key: String, _ action: Selector) {
    button.setTitle(label(key), for: .normal)
    button.heightAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true
    button.addTarget(self, action: action, for: .touchUpInside)
  }

  private func refresh() {
    guard !finishing else { return }
    let remote = client
    if autoplay, let remote {
      autoplay = false
      load(remote)
    }
    if ownsMedia, let remote, let media = remote.mediaStatus {
      let total = media.mediaInformation?.streamDuration ?? 0
      if total.isFinite && total > 0 { duration = total }
      switch media.playerState {
      case .playing, .paused:
        played = true
        position = max(0, remote.approximateStreamPosition())
        let paused = media.playerState == .paused
        let now = ProcessInfo.processInfo.systemUptime
        if lastPaused != paused || now - lastReport >= 10 {
          lastPaused = paused
          lastReport = now
          status.invokeMethod("status", arguments: [
            "positionMs": milliseconds(position), "durationMs": milliseconds(duration), "paused": paused,
          ])
        }
      case .idle where media.idleReason == .finished:
        completed = true
        if duration > 0 { position = duration }
        if isMusic { finish(); return }
      default: break
      }
    }
    let playing = ownsMedia && remote?.mediaStatus?.playerState == .playing
    let cast = GCKCastContext.sharedInstance()
    let device = cast.sessionManager.currentCastSession?.device.friendlyName
    receiverLabel.text = request != nil ? label("loadingLabel")
      : cast.castState == .connecting ? label("connectingLabel")
      : remote != nil ? label("connectedLabel")?.replacingOccurrences(
        of: "%s", with: device ?? label("unknownDeviceLabel") ?? "")
      : label("connectLabel")
    let playLabel = label(playing ? "pauseLabel" : "playLabel")
    if isTablet {
      playButton.setTitle(nil, for: .normal)
      playButton.setImage(UIImage(systemName: playing ? "pause.circle.fill" : "play.circle.fill"), for: .normal)
      playButton.accessibilityLabel = playLabel
    } else {
      playButton.setTitle(playLabel, for: .normal)
    }
    playButton.isEnabled = remote != nil && request == nil
    stopButton.isEnabled = played || ownsMedia || request != nil
    subtitlesButton.isEnabled = ownsMedia && !completed
    audioButton.isEnabled = ownsMedia && !completed
    seekBar.isEnabled = ownsMedia && !completed && duration > 0
    seekBackButton.isEnabled = seekBar.isEnabled
    seekForwardButton.isEnabled = seekBar.isEnabled
    previousTrackButton.isEnabled = remote != nil && arguments["previous"] as? Bool == true
    nextTrackButton.isEnabled = remote != nil && arguments["next"] as? Bool == true
    receiverVolume.isEnabled = remote != nil
    if !receiverVolume.isTracking, let session = cast.sessionManager.currentCastSession {
      receiverVolume.value = session.currentDeviceVolume
    }
    if !seekBar.isTracking, duration > 0 { seekBar.value = Float(min(1, position / duration)) }
  }

  private func milliseconds(_ seconds: TimeInterval) -> Int64 {
    seconds.isFinite && seconds >= 0 && seconds < 1_000_000_000 ? Int64(seconds * 1000) : 0
  }

  @objc private func playPause() {
    guard let remote = client else { return }
    if !ownsMedia || completed || remote.mediaStatus?.playerState == .idle {
      load(remote)
    } else if remote.mediaStatus?.playerState == .playing {
      remote.pause()
    } else {
      remote.play()
    }
  }

  private func load(_ remote: GCKRemoteMediaClient) {
    guard let url = URL(string: label("mediaUrl") ?? "https://media.w3.org/2010/05/bunny/trailer.mp4") else { return }
    let series = label("seriesTitle")
    let metadata = GCKMediaMetadata(metadataType: isMusic ? .musicTrack : series == nil ? .movie : .tvShow)
    metadata.setString(label("title") ?? "Big Buck Bunny", forKey: kGCKMetadataKeyTitle)
    if let series { metadata.setString(series, forKey: kGCKMetadataKeySeriesTitle) }
    if let artist = label("artist") { metadata.setString(artist, forKey: kGCKMetadataKeyArtist) }
    if let album = label("album") { metadata.setString(album, forKey: kGCKMetadataKeyAlbumTitle) }
    if let artwork = label("artworkUrl").flatMap(URL.init(string:)) {
      metadata.addImage(GCKImage(url: artwork, width: 0, height: 0))
    }
    let info = GCKMediaInformationBuilder(contentURL: url)
    info.contentID = contentId
    info.streamType = .buffered
    if duration > 0 { info.streamDuration = duration }
    info.contentType = label("contentType") ?? "video/mp4"
    info.metadata = metadata
    info.mediaTracks = captions.enumerated().compactMap { index, track in
      GCKMediaTrack(identifier: index + 1, contentIdentifier: track["url"] as? String,
                    contentType: "text/vtt", type: .text, textSubtype: .subtitles,
                    name: track["name"] as? String, languageCode: track["language"] as? String, customData: nil)
    }
    let load = GCKMediaLoadRequestDataBuilder()
    load.mediaInformation = info.build()
    load.autoplay = NSNumber(value: true)
    let start = (arguments["positionMs"] as? NSNumber)?.doubleValue ?? 0
    load.startTime = completed ? 0 : (played ? position : start / 1000)
    completed = false
    request = remote.loadMedia(with: load.build())
    request?.delegate = self
  }

  func requestDidComplete(_ request: GCKRequest) {
    self.request = nil
    if pendingStop && ownsMedia { client?.stop() }
  }

  func request(_ request: GCKRequest, didFailWithError error: GCKError) {
    self.request = nil
    guard !finishing else { return }
    let alert = UIAlertController(title: nil, message: label("playError"), preferredStyle: .alert)
    alert.addAction(UIAlertAction(title: label("okLabel"), style: .default))
    if presentedViewController == nil { present(alert, animated: true) }
  }

  @objc private func seekFromSlider() {
    seek(to: Double(seekBar.value) * duration)
  }

  @objc private func seekBack() { skip(by: -skipSeconds) }
  @objc private func seekForward() { skip(by: skipSeconds) }

  private func skip(by seconds: Int) {
    guard let remote = client else { return }
    seek(to: remote.approximateStreamPosition() + Double(seconds))
  }

  private func seek(to position: TimeInterval) {
    guard ownsMedia, duration > 0, !completed else { return }
    let options = GCKMediaSeekOptions()
    options.interval = min(duration, max(0, position))
    client?.seek(with: options)
  }

  @objc private func chooseSubtitles() {
    choose(title: label("subtitlesLabel"), options: [label("offLabel") ?? ""] + captions.map { $0["name"] as? String ?? "" }) { [weak self] index in
      guard let self, self.ownsMedia else { return }
      self.client?.setActiveTrackIDs(index == 0 ? [] : [NSNumber(value: index)])
    }
  }

  @objc private func chooseAudio() {
    choose(title: label("audioLabel"), options: audio.map { $0["name"] as? String ?? "" }) { [weak self] index in
      guard let self, self.ownsMedia, let id = self.audio[index]["id"] as? Int else { return }
      self.finish(extra: ["audioId": id])
    }
  }

  private func choose(title: String?, options: [String], selected: @escaping (Int) -> Void) {
    let alert = UIAlertController(title: title, message: nil, preferredStyle: .alert)
    for (index, option) in options.enumerated() {
      alert.addAction(UIAlertAction(title: option, style: .default) { _ in selected(index) })
    }
    alert.addAction(UIAlertAction(title: label("cancelLabel"), style: .cancel))
    present(alert, animated: true)
  }

  @objc private func close() { finish() }
  @objc private func previousTrack() { jumpTrack(-1) }
  @objc private func nextTrack() { jumpTrack(1) }
  @objc private func changeVolume() {
    GCKCastContext.sharedInstance().sessionManager.currentCastSession?.setDeviceVolume(receiverVolume.value)
  }
  private func jumpTrack(_ step: Int) {
    guard client != nil else { return }
    finish(extra: ["queueStep": step])
  }

  func finish(extra: [String: Any] = [:]) {
    guard !finishing else { return }
    finishing = true
    timer?.invalidate()
    artworkTask?.cancel()
    if ownsMedia {
      if !completed { position = client?.approximateStreamPosition() ?? position }
      client?.stop()
    }
    pendingStop = request != nil
    var value = extra
    if played || completed || !extra.isEmpty {
      value["positionMs"] = milliseconds(position)
      value["durationMs"] = milliseconds(duration)
      value["played"] = played
      value["completed"] = completed
    }
    dismiss(animated: true) { self.result(value.isEmpty ? nil : value) }
  }
}
