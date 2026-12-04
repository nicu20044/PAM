import 'error/failures.dart';

/// Rezultatul unei operatii: fie Ok(valoare), fie Err(eroare).
sealed class Result<T> {
  const Result();
}

class Ok<T> extends Result<T> {
  final T value;
  const Ok(this.value);
}

class Err<T> extends Result<T> {
  final Failure failure;
  const Err(this.failure);
}