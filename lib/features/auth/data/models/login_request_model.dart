class LoginRequestModel {
  final String login;
  final String password;
  final String fcmToken;

  LoginRequestModel({required this.login, required this.password, required this.fcmToken});

  Map<String, dynamic> toJson() => {
        'login': login,
        'password': password,
        'fcmToken': fcmToken,
      };
}
