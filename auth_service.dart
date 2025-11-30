import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class AuthService {
  static const String baseUrl = 'https://your-api-url.com/api'; // بعداً تغییر می‌دهی

  // شبیه‌سازی لاگین - بعداً با API واقعی جایگزین می‌شود
  static Future<User?> login(String phone, String password) async {
    await Future.delayed(const Duration(seconds: 2)); // شبیه‌سازی تاخیر شبکه
  
    // همیشه لاگین موفق
    return User(
      id: '1',
      phone: phone,
      name: 'کاربر تست',
      walletBalance: 150000.0,
    );
  }

  // شبیه‌سازی ثبت‌نام
  static Future<bool> register(String phone, String password, String name) async {
    await Future.delayed(const Duration(seconds: 2));
    return true;
  }

  // شبیه‌سازی لاگاوت
  static Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }
}