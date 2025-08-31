class UserLoginModel {
  final String userName;
  final String email;
  final String phone;
  final String address;
  UserLoginModel({
    required this.userName,
    required this.email,
    required this.phone,
    required this.address,
  });

  factory UserLoginModel.fromJson(Map<String, dynamic> json) {
    return UserLoginModel(
      userName: json['userName'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      address: json['address'] as String,
    );
  }
}

class UserLoginResponse {
  final String message;
  final UserLoginModel user;
  final String token;

  UserLoginResponse({required this.message, required this.user, required this.token});
  factory UserLoginResponse.fromJson(Map<String, dynamic> json) {
    return UserLoginResponse(
      message: json['message'] as String,
      user: UserLoginModel.fromJson(json['user'] as Map<String, dynamic>),
      token: json['token'] as String,
    );
  }
}
