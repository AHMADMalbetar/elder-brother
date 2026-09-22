import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    ScreenSecurityCoordinator.shared.start()
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    ScreenSecurityCoordinator.shared.configure(
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )
    AppIconCoordinator.shared.configure(
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )
  }
}

private final class AppIconCoordinator {
  static let shared = AppIconCoordinator()

  private var channel: FlutterMethodChannel?

  private init() {}

  func configure(binaryMessenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(
      name: "elder_brother/app_icon",
      binaryMessenger: binaryMessenger
    )
    self.channel = channel
    channel.setMethodCallHandler { [weak self] call, result in
      self?.handle(call: call, result: result)
    }
  }

  private func handle(call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "isSupported":
      if #available(iOS 10.3, *) {
        result(UIApplication.shared.supportsAlternateIcons)
      } else {
        result(false)
      }
    case "getCurrentIcon":
      if #available(iOS 10.3, *) {
        result(UIApplication.shared.alternateIconName ?? "default")
      } else {
        result("default")
      }
    case "setIcon":
      let arguments = call.arguments as? [String: Any]
      let iconName = arguments?["iosIconName"] as? String
      setIcon(named: iconName, result: result)
    case "resetIcon":
      setIcon(named: nil, result: result)
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func setIcon(named iconName: String?, result: @escaping FlutterResult) {
    guard #available(iOS 10.3, *), UIApplication.shared.supportsAlternateIcons else {
      result(false)
      return
    }
    DispatchQueue.main.async {
      UIApplication.shared.setAlternateIconName(iconName) { error in
        if let error {
          result(
            FlutterError(
              code: "ICON_SWITCH_FAILED",
              message: error.localizedDescription,
              details: nil
            )
          )
        } else {
          result(true)
        }
      }
    }
  }
}

private final class ScreenSecurityCoordinator {
  static let shared = ScreenSecurityCoordinator()

  private let coverTag = 0x45425343
  private var channel: FlutterMethodChannel?
  private var deviceChannel: FlutterMethodChannel?
  private var secureContentActive = false
  private var applicationActive = true
  private var captureActive = UIScreen.main.isCaptured
  private var started = false

  private init() {}

  func start() {
    guard !started else { return }
    started = true
    let center = NotificationCenter.default
    center.addObserver(
      self,
      selector: #selector(willResignActive),
      name: UIApplication.willResignActiveNotification,
      object: nil
    )
    center.addObserver(
      self,
      selector: #selector(didBecomeActive),
      name: UIApplication.didBecomeActiveNotification,
      object: nil
    )
    center.addObserver(
      self,
      selector: #selector(captureStateChanged),
      name: UIScreen.capturedDidChangeNotification,
      object: nil
    )
    center.addObserver(
      self,
      selector: #selector(screenshotTaken),
      name: UIApplication.userDidTakeScreenshotNotification,
      object: nil
    )
  }

  func configure(binaryMessenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(
      name: "elder_brother/screen_security",
      binaryMessenger: binaryMessenger
    )
    self.channel = channel
    channel.setMethodCallHandler { [weak self] call, result in
      guard let self else {
        result(nil)
        return
      }
      switch call.method {
      case "enableSecureScreen":
        self.secureContentActive = true
        self.captureActive = UIScreen.main.isCaptured
        self.updatePrivacyCovers()
        result(nil)
      case "disableSecureScreen":
        self.secureContentActive = false
        self.updatePrivacyCovers()
        result(nil)
      case "isScreenCaptured":
        self.captureActive = UIScreen.main.isCaptured
        result(self.captureActive)
      default:
        result(FlutterMethodNotImplemented)
      }
    }

    let deviceChannel = FlutterMethodChannel(
      name: "elder_brother/device_security",
      binaryMessenger: binaryMessenger
    )
    self.deviceChannel = deviceChannel
    deviceChannel.setMethodCallHandler { call, result in
      guard call.method == "assessDevice" else {
        result(FlutterMethodNotImplemented)
        return
      }
      result(DeviceSecurityAssessment.current())
    }
  }

  @objc private func willResignActive() {
    applicationActive = false
    updatePrivacyCovers()
  }

  @objc private func didBecomeActive() {
    applicationActive = true
    captureActive = UIScreen.main.isCaptured
    updatePrivacyCovers()
    channel?.invokeMethod("captureStateChanged", arguments: captureActive)
  }

  @objc private func captureStateChanged() {
    captureActive = UIScreen.main.isCaptured
    updatePrivacyCovers()
    channel?.invokeMethod("captureStateChanged", arguments: captureActive)
  }

  @objc private func screenshotTaken() {
    channel?.invokeMethod("screenshotTaken", arguments: nil)
  }

  private func updatePrivacyCovers() {
    DispatchQueue.main.async { [weak self] in
      guard let self else { return }
      let shouldCover = self.secureContentActive &&
        (!self.applicationActive || self.captureActive)
      for window in self.applicationWindows() {
        if shouldCover {
          self.installCover(on: window, showCaptureMessage: self.captureActive)
        } else {
          window.viewWithTag(self.coverTag)?.removeFromSuperview()
        }
      }
    }
  }

  private func installCover(on window: UIWindow, showCaptureMessage: Bool) {
    let existing = window.viewWithTag(coverTag)
    let cover: UIView
    if let existing {
      cover = existing
    } else {
      cover = UIView(frame: window.bounds)
      cover.tag = coverTag
      cover.autoresizingMask = [.flexibleWidth, .flexibleHeight]
      cover.backgroundColor = UIColor(
        red: 13.0 / 255.0,
        green: 12.0 / 255.0,
        blue: 13.0 / 255.0,
        alpha: 1
      )
      window.addSubview(cover)
    }

    cover.subviews.forEach { $0.removeFromSuperview() }
    if showCaptureMessage {
      let label = UILabel()
      label.translatesAutoresizingMaskIntoConstraints = false
      label.numberOfLines = 0
      label.textAlignment = .center
      label.textColor = .white
      label.font = UIFont.preferredFont(forTextStyle: .headline)
      label.text = Self.captureMessage
      cover.addSubview(label)
      NSLayoutConstraint.activate([
        label.leadingAnchor.constraint(equalTo: cover.leadingAnchor, constant: 32),
        label.trailingAnchor.constraint(equalTo: cover.trailingAnchor, constant: -32),
        label.centerYAnchor.constraint(equalTo: cover.centerYAnchor)
      ])
    }
    window.bringSubviewToFront(cover)
  }

  private func applicationWindows() -> [UIWindow] {
    UIApplication.shared.connectedScenes
      .compactMap { $0 as? UIWindowScene }
      .flatMap { $0.windows }
  }

  private static var captureMessage: String {
    let language = Locale.preferredLanguages.first ?? "ar"
    if language.hasPrefix("ar") {
      return "لا يمكن عرض المحتوى أثناء تسجيل الشاشة."
    }
    return "Protected content cannot be displayed while the screen is being recorded."
  }
}

private enum DeviceSecurityAssessment {
  static func current() -> [String: Bool] {
#if targetEnvironment(simulator)
    let simulator = true
#else
    let simulator = false
#endif
    return [
      "isRooted": false,
      "isJailbroken": simulator ? false : isProbablyJailbroken(),
      "isEmulator": simulator
    ]
  }

  private static func isProbablyJailbroken() -> Bool {
    let suspiciousPaths = [
      "/Applications/Cydia.app",
      "/Applications/Sileo.app",
      "/Applications/Zebra.app",
      "/Library/MobileSubstrate/MobileSubstrate.dylib",
      "/bin/bash",
      "/usr/sbin/sshd",
      "/etc/apt",
      "/private/var/lib/apt"
    ]
    if suspiciousPaths.contains(where: {
      FileManager.default.fileExists(atPath: $0)
    }) {
      return true
    }

    let probe = "/private/elder_brother_security_\(UUID().uuidString)"
    do {
      try Data([0]).write(to: URL(fileURLWithPath: probe))
      try? FileManager.default.removeItem(atPath: probe)
      return true
    } catch {
      return false
    }
  }
}
