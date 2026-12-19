import Flutter
import UIKit
import YouTubeKit

/// Hands playback to another tvOS app on `com.luroka/external_player`.
///
/// The tvOS Runner carries no url_launcher implementation, so external player
/// handoff asks these two questions here. `openUrl` deliberately skips
/// `canOpenURL`: that answers false for any scheme missing from
/// LSApplicationQueriesSchemes, which would refuse every custom player. The
/// open completion reports a missing handler instead.
class ExternalPlayerPlugin: NSObject, FlutterPlugin {
  static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(
      name: "com.luroka/external_player",
      binaryMessenger: registrar.messenger()
    )
    registrar.addMethodCallDelegate(ExternalPlayerPlugin(), channel: channel)
    let trailers = FlutterMethodChannel(name: "com.luroka/trailers", binaryMessenger: registrar.messenger())
    trailers.setMethodCallHandler { call, result in
      guard call.method == "resolve",
            let args = call.arguments as? [String: Any],
            let key = args["key"] as? String,
            key.utf8.count == 11, key.range(of: "^[A-Za-z0-9_-]+$", options: .regularExpression) != nil
      else { return result(FlutterMethodNotImplemented) }
      Task { @MainActor in
        let video = YouTube(videoID: key, methods: [.local])
        var url = try? await video.livestreams.first?.url
        if url == nil {
          url = try? await video.streams.filter { $0.isProgressive && $0.isNativelyPlayable }
            .max { ($0.videoResolution ?? 0) < ($1.videoResolution ?? 0) }?.url
        }
        guard let url, url.scheme == "https", url.host?.hasSuffix(".googlevideo.com") == true else {
          return result(FlutterError(code: "unavailable", message: nil, details: nil))
        }
        result(["url": url.absoluteString])
      }
    }
  }

  func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "canOpenUrl":
      guard let url = Self.url(from: call) else {
        result(Self.invalidUrlError())
        return
      }
      result(UIApplication.shared.canOpenURL(url))

    case "openUrl":
      guard let url = Self.url(from: call) else {
        result(Self.invalidUrlError())
        return
      }
      UIApplication.shared.open(url, options: [:]) { opened in
        result(opened)
      }

    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private static func url(from call: FlutterMethodCall) -> URL? {
    guard let args = call.arguments as? [String: Any],
      let value = args["url"] as? String
    else { return nil }
    return URL(string: value)
  }

  private static func invalidUrlError() -> FlutterError {
    FlutterError(code: "INVALID_ARGUMENTS", message: "url must be a valid URL", details: nil)
  }
}
