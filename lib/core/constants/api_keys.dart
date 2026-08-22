/// Build-time API keys, injected with `--dart-define` (or a `--dart-define-from-file`
/// JSON) rather than committed as literals.
///
/// ## What this does and does not protect
///
/// This keeps the values out of the source tree and out of git. It does **not**
/// make them secret from an attacker holding the app: `--dart-define` values are
/// compiled into the binary and can be recovered with `strings` on the APK/IPA,
/// exactly like a hardcoded constant. There is no way to ship a secret in a
/// client app that a determined reverse engineer cannot extract — the key has to
/// be on their device for the app to use it.
///
/// So treat every value here as **public**. Anything that must stay private has
/// to live behind the backend: see the notes on [videoServiceKey].
abstract final class ApiKeys {
  /// `x-api-key` for the chatbot service.
  ///
  /// Lower risk than the video keys: the chat endpoints also require a per-user
  /// `Authorization` token, so this key alone does not grant access.
  static const String chat = String.fromEnvironment('X_API_KEY_CHAT');

  /// `x-service-key` for the video streaming service.
  ///
  /// ⚠️ The video requests send *only* this key and [videoApiKey] — no user
  /// token — so possession of these two is sufficient to stream content. Once
  /// extracted from the binary they can be replayed from anywhere. The durable
  /// fix is short-lived signed playback URLs minted per request by the backend,
  /// not a longer key here.
  static const String videoServiceKey =
      String.fromEnvironment('X_SERVICE_KEY_VIDEOS');

  /// `x-api-key` for the video streaming service. See [videoServiceKey].
  static const String videoApiKey = String.fromEnvironment('X_API_KEY_VIDEOS');

  /// Names of any keys missing from the current build, for a fail-fast check.
  ///
  /// A missing `--dart-define` silently becomes an empty string, which surfaces
  /// as a confusing 401 at runtime; this turns it into an obvious startup error.
  static List<String> get missing => {
        'X_API_KEY_CHAT': chat,
        'X_SERVICE_KEY_VIDEOS': videoServiceKey,
        'X_API_KEY_VIDEOS': videoApiKey,
      }.entries.where((e) => e.value.isEmpty).map((e) => e.key).toList();
}
