import 'dart:convert';

class GoogleUser {
  final String id;
  final String email;
  final String name;
  final String? photoUrl;
  final String? idToken;
  final String? accessToken;
  final String? serverAuthCode;

  /// Scopes actually granted by the authorization step, which may be narrower
  /// than the ones requested.
  final List<String> grantedScopes;
  
  String? userId;

  GoogleUser({
    required this.id,
    required this.email,
    required this.name,
    this.photoUrl,
    this.idToken,
    this.serverAuthCode,
    this.accessToken,
    this.grantedScopes = const <String>[],
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'email': email,
      'name': name,
      'photoUrl': photoUrl,
      'idToken': idToken,
      'accessToken': accessToken,
      'serverAuthCode': serverAuthCode,
      'grantedScopes': grantedScopes,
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
      'provider': 'google',
      'idProvider': id,
      'email': email,
      'accessTokenProvider': accessToken,
      'deviceId': deviceId,
    };
  }
}
