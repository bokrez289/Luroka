import Flutter
import UIKit
import AVFoundation
import MediaPlayer
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var deviceAdjustmentChannel: FlutterMethodChannel?
  private var originalBrightness: CGFloat?
  private var volumeView: MPVolumeView?
  private weak var volumeSlider: UISlider?
  private var foregroundDownloadBanners = Set<String>()
  private let readyNotificationID = "luroka.ready_to_watch"
  private let favoriteReadyNotificationID = "luroka.favorite_ready"
  private var readyNotificationChannel: FlutterMethodChannel?
  private var pendingReadyOpen: [String: String]?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Configure the non-mixing session; activate it only when playback starts.
    do {
      let session = AVAudioSession.sharedInstance()
      try session.setCategory(.playback, mode: .default)
    } catch {
      MpvLog.error("Failed to configure audio session: \(error)")
    }
    // Declares that playback can carry 5.1/7.1 and Dolby content, so the
    // system offers multichannel Spatial Audio on AirPods (#2264). mpv's
    // AVFoundation output only declares it for sources above stereo, and only
    // in builds that compiled the call in; declaring it here does not depend
    // on either.
    do {
      try AVAudioSession.sharedInstance().setSupportsMultichannelContent(true)
    } catch {
      MpvLog.error("Failed to declare multichannel audio content: \(error)")
    }

    application.beginReceivingRemoteControlEvents()
    // Forward local notification presentation and taps to registered plugins,
    // including background_downloader's download notification callbacks.
    UNUserNotificationCenter.current().delegate = self

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "CastSender") {
      CastSender.register(with: registrar)
    }

    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "MpvPlayerPlugin") {
      MpvPlayerPlugin.register(with: registrar)
    }

    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "MpvAudioPlayerPlugin") {
      MpvAudioPlayerPlugin.register(with: registrar)
    }

    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "VideoDecodeCapabilitiesPlugin") {
      VideoDecodeCapabilitiesPlugin.register(with: registrar)
    }

    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "DeviceAdjustmentChannel") {
      registerDeviceAdjustmentChannel(messenger: registrar.messenger())
    }

    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "AppIconPlugin") {
      AppIconPlugin.register(with: registrar)
    }

    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "PairingLinkPlugin") {
      PairingLinkPlugin.register(with: registrar)
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "ReadyToWatchNotifications") {
      let channel = FlutterMethodChannel(
        name: "com.luroka/ready_to_watch_notifications", binaryMessenger: registrar.messenger()
      )
      readyNotificationChannel = channel
      channel.setMethodCallHandler { [weak self] call, result in
        self?.handleReadyNotification(call, result: result)
      }
    }
  }

  private func handleReadyNotification(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    let center = UNUserNotificationCenter.current()
    switch call.method {
    case "allowed":
      center.getNotificationSettings { settings in
        let allowed = settings.authorizationStatus == .authorized ||
          settings.authorizationStatus == .provisional
        DispatchQueue.main.async { result(allowed) }
      }
    case "show":
      guard let args = call.arguments as? [String: Any],
            let profile = args["profile"] as? String, let title = args["title"] as? String else {
        result(false)
        return
      }
      let destination = args["destination"] as? String ?? "requests"
      let id = destination == "favorites" ? favoriteReadyNotificationID : readyNotificationID
      center.getNotificationSettings { settings in
        guard settings.authorizationStatus == .authorized || settings.authorizationStatus == .provisional else {
          DispatchQueue.main.async { result(false) }
          return
        }
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = args["body"] as? String ?? ""
        var target = ["profile": profile, "destination": destination]
        target["favoriteKey"] = args["favoriteKey"] as? String
        target["requestKey"] = args["requestKey"] as? String
        content.userInfo = target
        content.sound = .default
        center.add(UNNotificationRequest(identifier: id, content: content, trigger: nil)) { error in
          DispatchQueue.main.async { result(error == nil) }
        }
      }
    case "clear":
      let ids = [readyNotificationID, favoriteReadyNotificationID]
      center.removePendingNotificationRequests(withIdentifiers: ids)
      center.removeDeliveredNotifications(withIdentifiers: ids)
      pendingReadyOpen = nil
      result(nil)
    case "takeOpenedNotification":
      result(pendingReadyOpen)
      pendingReadyOpen = nil
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  override func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    didReceive response: UNNotificationResponse,
    withCompletionHandler completionHandler: @escaping () -> Void
  ) {
    let request = response.notification.request
    if request.identifier == readyNotificationID || request.identifier == favoriteReadyNotificationID {
      if response.actionIdentifier == UNNotificationDefaultActionIdentifier {
        let profile = request.content.userInfo["profile"] as? String
        let favoriteKey = request.content.userInfo["favoriteKey"] as? String
        let requestKey = request.content.userInfo["requestKey"] as? String
        let destination = request.identifier == favoriteReadyNotificationID ? "favorites" : "requests"
        DispatchQueue.main.async {
          if let profile {
            var target = ["profile": profile, "destination": destination]
            target["favoriteKey"] = favoriteKey
            target["requestKey"] = requestKey
            self.pendingReadyOpen = target
            self.readyNotificationChannel?.invokeMethod("opened", arguments: nil)
          }
          completionHandler()
        }
      } else {
        completionHandler()
      }
      return
    }
    super.userNotificationCenter(center, didReceive: response, withCompletionHandler: completionHandler)
  }

  override func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    willPresent notification: UNNotification,
    withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void
  ) {
    let content = notification.request.content
    let category = content.categoryIdentifier
    let id = notification.request.identifier
    if id == readyNotificationID || id == favoriteReadyNotificationID {
      completionHandler([.banner, .list, .sound])
      return
    }
    let isDownload = content.userInfo["task"] != nil || id.hasPrefix("groupNotification:")
    if isDownload && (category == "running_with_pause" || category == "running_without_pause") {
      // Progress replaces the same notification repeatedly. Show one banner at
      // start, then keep later updates in Notification Center without spam.
      if foregroundDownloadBanners.count >= 128 && !foregroundDownloadBanners.contains(id) {
        foregroundDownloadBanners.removeAll()
      }
      let first = foregroundDownloadBanners.insert(id).inserted
      completionHandler(first ? [.banner, .list] : [.list])
      return
    }
    if isDownload && (category == "complete" || category == "error" || category == "paused") {
      foregroundDownloadBanners.remove(id)
      completionHandler([.banner, .list])
      return
    }
    super.userNotificationCenter(center, willPresent: notification, withCompletionHandler: completionHandler)
  }

  private func registerDeviceAdjustmentChannel(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "com.luroka/device_adjustment", binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self] call, result in
      DispatchQueue.main.async {
        self?.handleDeviceAdjustmentCall(call, result: result)
      }
    }
    deviceAdjustmentChannel = channel
  }

  private func handleDeviceAdjustmentCall(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getBrightness":
      result(Double(UIScreen.main.brightness))
    case "setBrightness":
      guard let value = normalizedArgument(call.arguments, result: result) else { return }
      if originalBrightness == nil {
        originalBrightness = UIScreen.main.brightness
      }
      UIScreen.main.brightness = CGFloat(value)
      result(nil)
    case "restoreBrightness":
      if let originalBrightness = originalBrightness {
        UIScreen.main.brightness = originalBrightness
        self.originalBrightness = nil
      }
      result(nil)
    case "getMediaVolume":
      result(Double(AVAudioSession.sharedInstance().outputVolume))
    case "setMediaVolume":
      guard let value = normalizedArgument(call.arguments, result: result) else { return }
      if setMediaVolume(value) {
        result(nil)
      } else {
        result(
          FlutterError(code: "DEVICE_ADJUSTMENT_UNAVAILABLE", message: "System volume slider unavailable", details: nil)
        )
      }
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func normalizedArgument(_ arguments: Any?, result: @escaping FlutterResult) -> Double? {
    guard let value = arguments as? NSNumber else {
      result(FlutterError(code: "INVALID_ARGUMENT", message: "Expected a numeric value", details: nil))
      return nil
    }
    let doubleValue = value.doubleValue
    guard doubleValue.isFinite else {
      result(FlutterError(code: "INVALID_ARGUMENT", message: "Expected a finite numeric value", details: nil))
      return nil
    }
    return min(1.0, max(0.0, doubleValue))
  }

  private func setMediaVolume(_ value: Double) -> Bool {
    guard let slider = ensureVolumeSlider() else { return false }
    slider.setValue(Float(value), animated: false)
    slider.sendActions(for: .valueChanged)
    slider.sendActions(for: .touchUpInside)
    return true
  }

  private func ensureVolumeSlider() -> UISlider? {
    if let volumeSlider = volumeSlider { return volumeSlider }

    let volumeView = self.volumeView ?? MPVolumeView(frame: CGRect(x: -1000, y: -1000, width: 1, height: 1))
    volumeView.showsRouteButton = false
    volumeView.showsVolumeSlider = true
    volumeView.alpha = 0.01
    volumeView.isUserInteractionEnabled = false

    if volumeView.superview == nil {
      activeWindow?.addSubview(volumeView)
    }
    volumeView.layoutIfNeeded()

    self.volumeView = volumeView
    let slider = findVolumeSlider(in: volumeView)
    volumeSlider = slider
    return slider
  }

  private func findVolumeSlider(in view: UIView) -> UISlider? {
    if let slider = view as? UISlider { return slider }
    for subview in view.subviews {
      if let slider = findVolumeSlider(in: subview) { return slider }
    }
    return nil
  }

  private var activeWindow: UIWindow? {
    if #available(iOS 13.0, *) {
      for scene in UIApplication.shared.connectedScenes {
        guard let windowScene = scene as? UIWindowScene else { continue }
        if let keyWindow = windowScene.windows.first(where: { $0.isKeyWindow }) {
          return keyWindow
        }
      }
      for scene in UIApplication.shared.connectedScenes {
        guard let windowScene = scene as? UIWindowScene, let window = windowScene.windows.first else { continue }
        return window
      }
      return nil
    }

    return UIApplication.shared.windows.first(where: { $0.isKeyWindow }) ?? UIApplication.shared.windows.first
  }
}

/// Receives only ephemeral pairing invitations. Values stay in memory and are
/// never logged. Dart validates the invitation again before presenting setup.
private final class PairingLinkPlugin: NSObject, FlutterPlugin, FlutterSceneLifeCycleDelegate {
  private static var channel: FlutterMethodChannel?
  private static var pending: String?

  static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "com.luroka/pairing_links", binaryMessenger: registrar.messenger())
    let instance = PairingLinkPlugin()
    Self.channel = channel
    registrar.addMethodCallDelegate(instance, channel: channel)
    registrar.addSceneDelegate(instance)
    registrar.addApplicationDelegate(instance)
  }

  func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    guard call.method == "takeInitialInvitation" else {
      result(FlutterMethodNotImplemented)
      return
    }
    let value = Self.pending
    Self.pending = nil
    result(value)
  }

  private static func receive(_ url: URL) -> Bool {
    guard let parts = URLComponents(url: url, resolvingAgainstBaseURL: false) else { return false }
    let appLink = parts.scheme == "luroka" && parts.host == "pair" && parts.path.isEmpty
    let webLink = parts.scheme == "https" && parts.host == "connect.luroka.app" && parts.path == "/pair"
    guard appLink || webLink,
          parts.user == nil, parts.password == nil, parts.port == nil, parts.query == nil,
          let fragment = parts.fragment,
          fragment.range(of: #"^(?:v[12]\.[A-Za-z0-9_-]{43}\.[A-Za-z0-9_-]{43}|v3\.[rset]\.[A-Za-z0-9_-]{43}\.[A-Za-z0-9_-]{43}\.[A-Za-z0-9_-]{43})$"#,
                         options: .regularExpression) != nil else { return false }
    let value = url.absoluteString
    pending = value
    channel?.invokeMethod("onInvitation", arguments: value) { response in
      if let accepted = response as? Bool, accepted, pending == value { pending = nil }
    }
    return true
  }

  private static func receive(_ activity: NSUserActivity) -> Bool {
    guard activity.activityType == NSUserActivityTypeBrowsingWeb, let url = activity.webpageURL else { return false }
    return receive(url)
  }

  func scene(_ scene: UIScene, willConnectTo session: UISceneSession,
             options connectionOptions: UIScene.ConnectionOptions?) -> Bool {
    guard let connectionOptions else { return false }
    return connectionOptions.urlContexts.contains { Self.receive($0.url) } ||
      connectionOptions.userActivities.contains { Self.receive($0) }
  }

  func scene(_ scene: UIScene, openURLContexts contexts: Set<UIOpenURLContext>) -> Bool {
    contexts.contains { Self.receive($0.url) }
  }

  func scene(_ scene: UIScene, continue userActivity: NSUserActivity) -> Bool {
    Self.receive(userActivity)
  }

  func application(_ application: UIApplication, open url: URL,
                   options: [UIApplication.OpenURLOptionsKey: Any] = [:]) -> Bool {
    Self.receive(url)
  }

  func application(_ application: UIApplication, continue userActivity: NSUserActivity,
                   restorationHandler: @escaping ([UIUserActivityRestoring]?) -> Void) -> Bool {
    Self.receive(userActivity)
  }
}
