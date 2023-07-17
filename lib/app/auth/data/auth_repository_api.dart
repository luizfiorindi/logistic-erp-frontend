import 'package:autlog_erp_front/app/auth/data/auth_repository.dart';
import 'package:autlog_erp_front/app/auth/domain/auth_user.dart';
import 'package:autlog_erp_front/app/auth/domain/errors/auth_errors.dart';

class AuthRepositoryAPI implements AuthRepository {
  @override
  Future<Map<String, bool>> getAcessos(String user, String accessToken) async {
    return {'not implemented': false};
  }

  @override
  Future<AuthUser> getLogin(String user, String pass) async {
    if (user == 'user.test') {
      await Future.delayed(const Duration(seconds: 2));
      return AuthUser(
          usuario: 'not', accessToken: '123', refreshToken: '123', acessos: {});
    } else {
      throw LoginError('Usuário e ou senha inválidos');
    }
  }
}
