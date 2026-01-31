// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class SignUp extends AuthEvent {
  final Completer? completer;
  final String email;
  final String password;

  SignUp({required this.email, required this.password, this.completer});

  @override
  List<Object?> get props => [completer, email, password];
}

class CreateUser extends AuthEvent {
  final String id;
  final String email;

  CreateUser({required this.id, required this.email});
}

class SignIn extends AuthEvent {
  final Completer? completer;
  final String email;
  final String password;

  SignIn({required this.email, required this.password, this.completer});

  @override
  List<Object?> get props => [completer, email, password];
}

class SignInViaGoogle extends AuthEvent {
  final Completer? completer;

  SignInViaGoogle({this.completer});

  @override
  List<Object?> get props => [completer];
}

class SignUpViaGoogle extends AuthEvent {}

class UpdateUser extends AuthEvent {
  final UserEntity user;
  final String? language;
  final String? languageLevel;

  UpdateUser({required this.user, this.language, this.languageLevel});

  @override
  List<Object?> get props => [];
}

class SignOutEvent extends AuthEvent {}

class InitNotifications extends AuthEvent {
  final String userID;

  InitNotifications({required this.userID});
}

class SendPasswordResetEmail extends AuthEvent {
  final String email;

  SendPasswordResetEmail({required this.email});
}

class SendVerificationEmail extends AuthEvent {}

class CheckEmailVerification extends AuthEvent {}

class ReloadCurrentUser extends AuthEvent {}
