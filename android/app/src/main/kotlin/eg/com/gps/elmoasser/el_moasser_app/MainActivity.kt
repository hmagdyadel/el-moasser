package eg.com.gps.elmoasser.el_moasser_app

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import android.os.Bundle

class MainActivity : FlutterActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        // IMPORTANT: Do NOT self-restart here when savedInstanceState != null.
        //
        // Android recreates activities after process death / low-memory
        // reclaims / OEM quirks. Restarting via startActivity + finish()
        // WITHOUT calling super.onCreate() breaks the Flutter engine's
        // lifecycle, and on budget devices (e.g. ALI NX1) this made
        // `flutter run --start-paused` hang forever on the native launch
        // logo: the debugger never attached because the engine was killed
        // and recreated in a state the VM service could not reach.
        //
        // FlutterActivity already restores state correctly — just
        // delegate to super and let the engine/Flutter side handle it.
        super.onCreate(savedInstanceState)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val route = this.intent?.getStringExtra("route") ?: "/"
        flutterEngine.navigationChannel.setInitialRoute(route)
    }
}
