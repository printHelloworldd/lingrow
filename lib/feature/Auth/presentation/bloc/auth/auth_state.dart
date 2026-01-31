// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'auth_bloc.dart';

abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class Authenticating extends AuthState {}

class Authenticated extends AuthState {
  final String userId;
  final String userEmail;

  Authenticated({required this.userId, required this.userEmail});
}

class AuthenticatingFailure extends AuthState {
  final Object? exception;

  AuthenticatingFailure({required this.exception});

  @override
  List<Object?> get props => [exception];
}

class CreatingUser extends AuthState {}

class CreatedUser extends AuthState {
  final String id;

  CreatedUser({required this.id});
}

class CreatingUserFailure extends AuthState {}

class UpdatingUser extends AuthState {}

class UpdatingUserFailure extends AuthState {
  final Object? exception;

  UpdatingUserFailure(this.exception);
}

class UpdatedUser extends AuthState {
  final UserEntity updatedUser;

  UpdatedUser({required this.updatedUser});
}

class EmailVerified extends AuthState {}

class SigningOut extends AuthState {}

class SigningOutFailure extends AuthState {
  final Object? exception;

  SigningOutFailure(this.exception);
}
