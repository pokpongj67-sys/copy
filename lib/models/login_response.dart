import 'user.dart';

class LoginResponse {
  final String status;
  final String message;
  final String? accessToken;
  final User? user;

  LoginResponse({required this.status, required this.message, this.accessToken, this.user});

  bool get isValid => status == 'ok';

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      status: json['status'] ?? 'error',
      message: json['message'] ?? '',
      accessToken: json['accessToken'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }
}