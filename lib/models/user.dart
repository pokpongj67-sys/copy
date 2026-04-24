class User {
  final int id;
  final String fname;
  final String lname;
  final String username;
  final String avatar;

  User({required this.id, required this.fname, required this.lname, required this.username, required this.avatar});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      fname: json['fname'] ?? '',
      lname: json['lname'] ?? '',
      username: json['username'] ?? '',
      avatar: json['avatar'] ?? 'https://www.w3schools.com/howto/img_avatar.png',
    );
  }
}