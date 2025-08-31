class UserSignUpModel {
  final String userName;
  final String email;
   final String password;
    final String cPassword;
  final String phone;
  final String address;
  UserSignUpModel({
    required this.userName,
    required this.email,
    required this.phone,
    required this.address,
    required this.password,
    required this.cPassword,
  });

  factory UserSignUpModel.fromJson(Map<String, dynamic> json) {
    return UserSignUpModel(
      userName: json['userName'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
       cPassword: json['cPassword']?.toString() ?? '',
      phone: json['phone'] as String,
      address: json['address'] as String,
      
     
    );
  }
}

class UserSignUpResponse {
  final String message;
  final UserSignUpModel user;


  UserSignUpResponse({required this.message, required this.user});
  factory UserSignUpResponse.fromJson(Map<String, dynamic> json) {
    return UserSignUpResponse(
      message: json['message'] as String,
      user: UserSignUpModel.fromJson(json['user'] as Map<String, dynamic>),
      
    );
  }
}
