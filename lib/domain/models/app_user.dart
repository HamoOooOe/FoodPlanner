import 'package:equatable/equatable.dart';

class AppUser extends Equatable {
  const AppUser({required this.uid, this.displayName = '', this.email = ''});

  final String uid;
  final String displayName;
  final String email;

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'displayName': displayName,
    'email': email,
  };

  factory AppUser.fromJson(Map<String, dynamic> json) => AppUser(
    uid: json['uid'] as String,
    displayName: (json['displayName'] ?? '') as String,
    email: (json['email'] ?? '') as String,
  );

  @override
  List<Object?> get props => [uid, displayName, email];
}
