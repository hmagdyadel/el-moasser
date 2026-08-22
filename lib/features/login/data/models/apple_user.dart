import 'dart:convert';

class AppleUser {
  /// Apple's stable user identifier for this app. Unlike Google/Facebook this
  /// is the only field guaranteed on every sign-in.
  final String id;

  /// Apple only returns the email on the *first* sign-in for an account, and
  /// it may be a private relay address when the user hides their real one.
  final String? email;

  /// Assembled from the given/family name, which — like [email] — is only
  /// provided on the first sign-in. Empty on subsequent logins.
  final String name;

  final String? givenName;
  final String? familyName;

  /// JWT to be verified by the backend; the equivalent of Google's idToken.
  final String? identityToken;

  /// Single-use code the backend exchanges with Apple for refresh tokens.
  final String? authorizationCode;

  /// Raw nonce sent with the request, kept so the backend can verify it
  /// against the (hashed) one embedded in [identityToken].
  final String? nonce;

  String? userId;

  AppleUser({
    required this.id,
    required this.name,
    this.email,
    this.givenName,
    this.familyName,
    this.identityToken,
    this.authorizationCode,
    this.nonce,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'email': email,
      'name': name,
      'givenName': givenName,
      'familyName': familyName,
      'identityToken': identityToken,
      'authorizationCode': authorizationCode,
      'nonce': nonce,
    };
  }

  /// Pretty-printed JSON, for logging.
  String toPrettyJson() =>
      const JsonEncoder.withIndent('  ').convert(toJson());

  @override
  String toString() => toPrettyJson();

  /// Payload to send to your backend.
  Map<String, dynamic> toBackendJson({
    required String deviceId,
  }) {
    return <String, dynamic>{
      'provider': 'apple',
      'idProvider': id,
      'email': email,
      'accessTokenProvider': identityToken,
      'deviceId': deviceId,
    };
  }
}
