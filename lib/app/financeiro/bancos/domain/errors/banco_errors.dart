class SalvarBancoError implements Exception {
  final String message;

  SalvarBancoError(this.message);

  @override
  String toString() => message;
}

class AlterarBancoError implements Exception {
  final String message;

  AlterarBancoError(this.message);

  @override
  String toString() => message;
}

class ConsultarBancoError implements Exception {
  final String message;

  ConsultarBancoError(this.message);

  @override
  String toString() => message;
}

class ConsultarVariosBancoError implements Exception {
  final String message;

  ConsultarVariosBancoError(this.message);

  @override
  String toString() => message;
}
