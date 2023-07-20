class RequestError implements Exception {
  RequestError({this.message = 'Erro de chamada na API'});

  final String message;

  @override
  String toString() {
    return message;
  }
}
