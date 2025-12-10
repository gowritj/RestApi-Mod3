class UserModel {
  String name;
  String email;
  String phone;
  String username;
  String password;

  UserModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.username,
    required this.password,
  });

  Map<String, dynamic> toMap() => {
    'name': name,
    'email': email,
    'phone': phone,
    'username': username,
    'password': password,
  };

  factory UserModel.fromMap(Map<dynamic, dynamic> map) => UserModel(
    name: map['name'] ?? '',
    email: map['email'] ?? '',
    phone: map['phone'] ?? '',
    username: map['username'] ?? '',
    password: map['password'] ?? '',
  );
}
