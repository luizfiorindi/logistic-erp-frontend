import 'package:autlog_erp_front/app/auth/data/models/auth_user.dart';
import 'package:autlog_erp_front/app/auth/data/models/user_access.dart';

abstract interface class AuthRepository {
  Future<AuthUser> getLogin(String user, String pass);
  Future<UserAccess> getAcessos(String user, String accessToken);
}
