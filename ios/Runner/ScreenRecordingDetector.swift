import Flutter
import UIKit

class ScreenRecordingDetector {
    private var eventChannel: FlutterMethodChannel
    private var observer: NSObjectProtocol?

    init(messenger: FlutterBinaryMessenger) {
        eventChannel = FlutterMethodChannel(name: "screen_recording_detector", binaryMessenger: messenger)

        eventChannel.setMethodCallHandler { [weak self] (call, result) in
            guard let self = self else { return }

            if call.method == "isCaptured" {
                result(UIScreen.main.isCaptured)
            }
        }

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(screenCaptureDidChange),
            name: UIScreen.capturedDidChangeNotification,
            object: nil
        )
    }

    @objc private func screenCaptureDidChange() {
        let isCaptured = UIScreen.main.isCaptured
        eventChannel.invokeMethod("onCaptureChanged", arguments: isCaptured)
    }
}
