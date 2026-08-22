import UIKit
import Flutter

@main
@objc class AppDelegate: FlutterAppDelegate {
    var screenRecordingDetector: ScreenRecordingDetector?

    // 🔄 Add this line to allow orientation locking
    var orientationLock: UIInterfaceOrientationMask = .all

    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        let controller: FlutterViewController = window?.rootViewController as! FlutterViewController
        screenRecordingDetector = ScreenRecordingDetector(messenger: controller.binaryMessenger)

        GeneratedPluginRegistrant.register(with: self)
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }

    // ✅ This allows Flutter to change orientation dynamically
    override func application(_ application: UIApplication, supportedInterfaceOrientationsFor window: UIWindow?) -> UIInterfaceOrientationMask {
        return self.orientationLock
    }
}
