import 'dart:convert';

class User{
  final String id;
  final String fullname;
  final String email;
  final String city;
  final String state;
  final String locality;
  final String password;
  final String token;

  User({required this.id, required this.fullname, required this.email, required this.city, required this.state, required this.locality, required this.password, required this.token});

  // Serialization:Convert user object to a map
  // Map: A map is a collection of key-value pairs
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'fullname': fullname,
      'email': email,
      'city': city,
      'state': state,
      'locality': locality,
      'password': password,
      'token': token, 
    };
  }
  String toJson() => json.encode(toMap()); 

  // Deserialization: Convert a map to a user object
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] as String? ?? '',
      fullname: map['fullname'] as String? ?? '',
      email: map['email'] as String? ?? '',
      city: map['city'] as String? ?? '',
      state: map['state'] as String? ?? '',
      locality: map['locality'] as String? ?? '',
      password: map['password'] as String? ?? '',
      token: map['token'] as String? ?? '', 
    );
  }

  factory User.fromJson(String source) => 
  User.fromMap(json.decode(source) as Map<String, dynamic>);
}
