import 'package:autlog_erp_front/app/services/http_output.dart';

abstract interface class HttpService {
  Future<HttpOutput> get(String url);

  Future<HttpOutput> post(
    String url,
    Object data,
    Map<String, dynamic>? header,
  );

  Future<HttpOutput> download(String url, String path);
}
