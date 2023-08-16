import 'package:autlog_erp_front/app/auth/data/auth_repository.dart';
import 'package:autlog_erp_front/app/auth/domain/errors/auth_errors.dart';
import 'package:autlog_erp_front/app/auth/domain/stores/auth_store.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_output.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter_modular/flutter_modular.dart';

class DioHttpService implements HttpService {
  DioHttpService() : dio = Dio() {
    dio.options.baseUrl = 'http://localhost:5000/';
    dio.options.connectTimeout = const Duration(seconds: 5);
    dio.options.receiveTimeout = const Duration(seconds: 5);
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        final authStore = Modular.get<AuthStore>();
        if (authStore.user != null &&
            options.headers['Authorization'] == null) {
          options.headers['Authorization'] =
              'Bearer ${authStore.user!.accessToken}';
        }
        return handler.next(options);
      },
      onError: (e, handler) async {
        if (e.response?.statusCode == 401) {
          final authRepository = Modular.get<AuthRepository>();
          final authStore = Modular.get<AuthStore>();
          final authUser = authStore.user;
          if (authUser != null) {
            try {
              final newAuthUser = await authRepository.atualizaToken(authUser);
              final userAccess = await authRepository.getAcessos(
                  newAuthUser.usuario, newAuthUser.accessToken);
              newAuthUser.acessos = userAccess;
              authStore.setLogin(newAuthUser);
              e.requestOptions.headers['Authorization'] =
                  'Bearer ${newAuthUser.accessToken}';
              handler.resolve(await dio.fetch(e.requestOptions));
            } on AtualizaTokenError catch (error) {
              authStore.setLogout();
              return handler.reject(DioException(
                  error: error.toString(), requestOptions: e.requestOptions));
            }
          }
        }
        return handler.next(e);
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
      if (e.response != null) {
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
      if (e.response != null) {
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
