class RegisterResponseModel {
  final String userId;
  final String fullName;
  final String email;
  final String phone;
  final String accessToken;
  final String refreshToken;
  final List<String> roles;

  RegisterResponseModel({
    required this.userId,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.accessToken,
    required this.refreshToken,
    required this.roles,
  });

  factory RegisterResponseModel.fromJson(Map<String, dynamic> json) =>
      RegisterResponseModel(
        userId: json['userId'],
        fullName: json['fullName'],
        email: json['email'],
        phone: json['phone'],
        accessToken: json['accessToken'],
        refreshToken: json['refreshToken'],
        roles: List<String>.from(json['roles'].map((x) => x)),
      );
}
