/// Tipo sellado para devolver resultados controlados entre Domain/Data y ViewModels sin lanzar excepciones a la UI.
sealed class Result<T> {
  const Result();
}

final class Success<T> extends Result<T> {
  const Success(this.data);
  final T data;
}

final class Failure<T> extends Result<T> {
  const Failure(this.message, {this.code});
  final String message;
  final String? code;
}
