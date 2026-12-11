import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';

class AuthUser extends Equatable {
  const AuthUser({
    required this.uid,
    required this.email,
    required this.displayName,
    required this.photoUrl,
  });

  final String uid;
  final Option<String> email;
  final Option<String> displayName;
  final Option<String> photoUrl;

  @override
  List<Object?> get props => [uid, email, displayName, photoUrl];
}
