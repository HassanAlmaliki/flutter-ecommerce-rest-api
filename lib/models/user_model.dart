
class User {
  final int id;
  final String name;
  final String email;

  User({
    required this.id,
    required this.name,
    required this.email,
  });


  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
    );
  }
}


class AuthResponse {
  final User? user;
  final String? token;
  final String? message; // لرسائل النجاح أو الخطأ

  AuthResponse({this.user, this.token, this.message});

  factory AuthResponse.fromJson(Map<String, dynamic> json) {

    final userData = json['data'] as Map<String, dynamic>?;

    return AuthResponse(
      token: json['token'] as String?,
      user: userData != null
          ? User.fromJson(userData)
          : null,
      message: json['message'] as String?,
    );
  }
}