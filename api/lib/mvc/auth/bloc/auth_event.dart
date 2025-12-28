import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

/// Saat aplikasi pertama kali dijalankan
class AuthCheckRequested extends AuthEvent {
  const AuthCheckRequested();
}

/// Saat user login
class AuthLoginRequested extends AuthEvent {
  final String email;
  final String password;

  const AuthLoginRequested({
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [email, password];
}

/// Saat user register
class AuthRegisterRequested extends AuthEvent {
  final String name;
  final String email;
  final String password;
  final String passwordConfirmation;

  const AuthRegisterRequested({
    required this.name,
    required this.email,
    required this.password,
    required this.passwordConfirmation,
  });

  @override
  List<Object?> get props =>
      [name, email, password, passwordConfirmation];
}

/// Saat user logout
class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}
