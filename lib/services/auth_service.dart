import 'dart:convert';
import '../models/login_response.dart';
import '../models/user.dart';

class AuthService {
  // จำลองการ Login (Mock Auth)
  Future<LoginResponse> login(String username, String password) async {
    await Future.delayed(const Duration(seconds: 2)); // จำลองรอเน็ต

    if (username == 'Pokpong' && password == 'Jairak') {
      return LoginResponse(
        status: 'ok',
        message: 'Login Success',
        accessToken: 'mock_token_123',
        user: User(
          id: 6705525,
          fname: 'Pokpong',
          lname: 'Jairak',
          username: 'Pokpong',
          avatar: 'https://i.postimg.cc/9fpKT54w/S-19464217.jpg',
        ),
      );
    } else {
      return LoginResponse(status: 'error', message: 'ชื่อผู้ใช้หรือรหัสผ่านไม่ถูกต้อง');
    }
  }
}