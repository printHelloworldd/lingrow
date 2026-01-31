abstract class Failure {
  final String? message;

  Failure(this.message);
}

class CommonFailure extends Failure {
  CommonFailure(super.message);
}

class EmptyCardFailure extends Failure {
  EmptyCardFailure(super.message);
}

class FirebaseAuthFailure extends Failure {
  FirebaseAuthFailure(super.message);
}

enum LocalFailureType { read, write, delete, parse }

class LocalStorageFailure extends Failure {
  final LocalFailureType type;

  LocalStorageFailure(this.type, String message) : super(message);
}
