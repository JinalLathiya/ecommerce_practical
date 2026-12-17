
class UserModel {
  final int? id;
  final String email;
  final String username;
  final String firstName;
  final String lastName;
  final String? token;

  const UserModel({
    this.id,
    required this.email,
    required this.username,
    required this.firstName,
    required this.lastName,
    this.token,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      email: json['email'] ?? '',
      username: json['username'] ?? '',
      firstName: json['name']?['firstname'] ?? '',
      lastName: json['name']?['lastname'] ?? '',
      token: json['token'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'username': username,
      'name': {
        'firstname': firstName,
        'lastname': lastName,
      },
      'token': token,
    };
  }

  String get fullName => '$firstName $lastName'.trim();
}
