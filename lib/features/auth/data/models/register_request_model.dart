class RegisterRequestModel {
  final String fullName;
  final String email;
  final String phone;
  final String password;
  final String fcmToken;

  RegisterRequestModel({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.password,
    required this.fcmToken,
  });

  Map<String, dynamic> toJson() => {
        'fullName': fullName,
        'email': email,
        'phone': phone,
        'password': password,
        'fcmToken': fcmToken,
      };
}
