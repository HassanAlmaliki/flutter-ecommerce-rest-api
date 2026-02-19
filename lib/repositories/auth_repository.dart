import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:ecommerce/models/user_model.dart';

class AuthRepository {
  static const String _baseUrl = '';

  // 1. دالة التسجيل (Registration)
  Future<AuthResponse> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    final url = Uri.parse('$_baseUrl/register');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        "name": name,
        "email": email,
        "password": password,
        "password_confirmation": passwordConfirmation,
      }),
    );

    final responseData = json.decode(response.body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return AuthResponse.fromJson(responseData);
    } else {
      String errorMessage = 'فشل التسجيل. يرجى المحاولة مرة أخرى.';
      if (responseData['message'] != null) {
        errorMessage = responseData['message'];
      } else if (responseData['errors'] != null) {
        errorMessage = 'يوجد خطأ في البيانات المدخلة. تحقق من بريدك الإلكتروني أو كلمة المرور.';
      }
      return AuthResponse(message: errorMessage);
    }
  }


  Future<AuthResponse> login({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse('$_baseUrl/login');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        "email": email,
        "password": password,
      }),
    );

    final responseData = json.decode(response.body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return AuthResponse.fromJson(responseData);
    } else {
      String errorMessage = 'فشل تسجيل الدخول. تأكد من صحة البريد الإلكتروني وكلمة المرور.';
      if (responseData['message'] != null) {
        errorMessage = responseData['message'];
      }
      return AuthResponse(message: errorMessage);
    }
  }
}