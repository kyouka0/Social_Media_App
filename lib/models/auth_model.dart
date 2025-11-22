class AuthModel {
  final String message;
  final bool status;
  final int id;
  final String email;
  final String userName;
  final String bio;
  

  AuthModel({
    required this.message,
    required this.status,
    required this.id,
    required this.email,
    required this.userName,
    required this.bio,
  });

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    final user = json["user"];
    return AuthModel(
      message: json["message"],
      status: json["status"],
      id: user["id"],
      email: user["email"],
      userName: user["userName"],
      bio: user["bio"],
    );
  }
}
