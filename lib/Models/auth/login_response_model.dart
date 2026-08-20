class LoginResponseModel {
  const LoginResponseModel({
    required this.userId,
    required this.email,
    required this.companyId,
    required this.companyName,
    required this.accessToken,
    required this.refreshToken,
    required this.sessionId,
    required this.roles,
    required this.permissions,
  });

  final String userId;
  final String email;
  final String companyId;
  final String companyName;
  final String accessToken;
  final String refreshToken;
  final String sessionId;
  final List<String> roles;
  final List<String> permissions;

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      userId: json['user_id']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      companyId: json['company_id']?.toString() ?? '',
      companyName: json['company_name']?.toString() ?? '',
      accessToken: json['access_token']?.toString() ?? '',
      refreshToken: json['refresh_token']?.toString() ?? '',
      sessionId: json['session_id']?.toString() ?? '',
      roles: _stringList(json['roles'] ?? json['role']),
      permissions: _stringList(json['permissions']),
    );
  }

  static List<String> _stringList(dynamic value) {
    if (value is! List) return const [];
    return value.map((item) => item.toString()).toList(growable: false);
  }
}
