import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_output.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:dio/dio.dart';

class DioHttpService implements HttpService {
  DioHttpService() : dio = Dio() {
    dio.options.baseUrl = '';
    dio.options.connectTimeout = const Duration(seconds: 5);
    dio.options.receiveTimeout = const Duration(seconds: 5);
  }

  final Dio dio;

  @override
  Future<HttpOutput> get(String url) async {
    try {
      final response = await dio.get(url);
      final output = HttpOutput(
        data: response.data,
        headers: response.headers.toString(),
        statusCode: response.statusCode,
        statusMessage: response.statusMessage,
      );
      return output;
    } on DioException {
      throw RequestError();
    }
  }

  @override
  Future<HttpOutput> post(
      String url, Object data, Map<String, dynamic>? header) async {
    try {
      final response =
          await dio.post(url, data: data, options: Options(headers: header));
      final output = HttpOutput(
        data: response.data,
        headers: response.headers.toString(),
        statusCode: response.statusCode,
        statusMessage: response.statusMessage,
      );
      return output;
    } on DioException {
      throw RequestError();
    }
  }
}
