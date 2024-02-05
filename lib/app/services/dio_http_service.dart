import 'package:autlog_erp_front/app/auth/data/auth_repository.dart';
import 'package:autlog_erp_front/app/auth/domain/atoms/auth_atoms.dart';
import 'package:autlog_erp_front/app/auth/domain/errors/auth_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_output.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:dio/dio.dart';
import 'package:flutter_modular/flutter_modular.dart';

class DioHttpService implements HttpService {
  final baseURL = dotenv.get('BASE_URL_API');
  DioHttpService() : dio = Dio() {
    dio.options.baseUrl = baseURL;
    dio.options.receiveTimeout = const Duration(seconds: 120);
    dio.options.headers['Content-Type'] = 'application/json';
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        final authUser = user.value;
        if (authUser != null && options.headers['Authorization'] == null) {
          options.headers['Authorization'] = 'Bearer ${authUser.accessToken}';
        }
        return handler.next(options);
      },
      onError: (e, handler) async {
        if (e.response?.statusCode == 401) {
          final authRepository = Modular.get<AuthRepository>();
          final authUser = user.value;
          if (authUser != null) {
            try {
              final newAuthUser = await authRepository.atualizaToken(authUser);
              final userAccess = await authRepository.getAcessos(
                  newAuthUser.usuario, newAuthUser.accessToken);
              newAuthUser.acessos = userAccess;
              setUser.setValue(newAuthUser);
              e.requestOptions.headers['Authorization'] =
                  'Bearer ${newAuthUser.accessToken}';
              handler.resolve(await dio.fetch(e.requestOptions));
            } on AtualizaTokenError catch (error) {
              setLogout();
              return handler.reject(DioException(
                  error: error.toString(), requestOptions: e.requestOptions));
            }
          }
        }
        return handler.reject(e);
      },
    ));
  }

  final Dio dio;

  @override
  Future<HttpOutput> get(String url) async {
    try {
      final response = await dio.get(url);
      return HttpOutput(
        data: response.data,
        headers: response.headers.toString(),
        statusCode: response.statusCode,
        statusMessage: response.statusMessage,
      );
    } on DioException catch (e) {
      if (e.response != null && e.response!.statusCode != 500) {
        return HttpOutput(
          data: e.response!.data,
          headers: e.response!.headers.toString(),
          statusCode: e.response!.statusCode,
          statusMessage: e.response!.statusMessage,
        );
      } else {
        throw RequestError();
      }
    }
  }

  @override
  Future<HttpOutput> post(
      String url, Object data, Map<String, dynamic>? header) async {
    try {
      final response =
          await dio.post(url, data: data, options: Options(headers: header));
      return HttpOutput(
        data: response.data,
        headers: response.headers.toString(),
        statusCode: response.statusCode,
        statusMessage: response.statusMessage,
      );
    } on DioException catch (e) {
      if (e.response != null && e.response!.statusCode != 500) {
        return HttpOutput(
          data: e.response!.data,
          headers: e.response!.headers.toString(),
          statusCode: e.response!.statusCode,
          statusMessage: e.response!.statusMessage,
        );
      } else {
        throw RequestError();
      }
    }
  }

  @override
  Future<HttpOutput> download(String url, String path) async {
    try {
      final response = await dio.download(url, path);
      return HttpOutput(
        data: response.data,
        headers: response.headers.toString(),
        statusCode: response.statusCode,
        statusMessage: response.statusMessage,
      );
    } on DioException catch (e) {
      if (e.response != null && e.response!.statusCode != 500) {
        return HttpOutput(
          data: e.response!.data,
          headers: e.response!.headers.toString(),
          statusCode: e.response!.statusCode,
          statusMessage: e.response!.statusMessage,
        );
      } else {
        throw RequestError();
      }
    }
  }
}
