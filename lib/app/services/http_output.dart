class HttpOutput {
  HttpOutput({
    this.data,
    this.headers,
    this.statusCode,
    this.statusMessage,
  });

  final int? statusCode;
  final String? statusMessage;
  final dynamic data;
  final String? headers;
}
