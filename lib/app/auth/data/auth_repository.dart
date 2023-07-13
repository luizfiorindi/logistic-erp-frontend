import 'package:autlog_erp_front/app/auth/domain/auth_user.dart';

abstract interface class AuthRepository {
  Future<AuthUser> getLogin(String user, String pass);
  Future<Map<String, bool>> getAcessos(String user, String accessToken);
}
