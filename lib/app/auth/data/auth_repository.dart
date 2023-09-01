import 'package:autlog_erp_front/app/auth/data/models/auth_user.dart';
import 'package:autlog_erp_front/app/auth/data/models/user_access.dart';
import 'package:autlog_erp_front/app/auth/domain/entities/altera_senha.dart';
import 'package:autlog_erp_front/app/auth/domain/entities/recupera_senha.dart';

import '../domain/entities/login.dart';

abstract interface class AuthRepository {
  Future<AuthUser> getLogin(Login login);
  Future<UserAccess> getAcessos(String user, String accessToken);
  Future<void> alterarSenha(AlteraSenha data);
  Future<AuthUser> atualizaToken(AuthUser authUser);
  Future<String> solicitaTokenSenha(RecuperaSenha rSenha);
  Future<void> alteraSenhaToken(RecuperaSenha rSenha);
}
