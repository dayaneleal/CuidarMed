abstract class Failure {
  const Failure(this.message);

  final String message;
}

class PersistenceFailure extends Failure {
  const PersistenceFailure(super.message);
}

class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}
