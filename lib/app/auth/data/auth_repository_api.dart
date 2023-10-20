import 'dart:convert';

import 'package:autlog_erp_front/app/auth/data/auth_repository.dart';
import 'package:autlog_erp_front/app/auth/data/models/auth_user.dart';
import 'package:autlog_erp_front/app/auth/data/models/user_access.dart';
import 'package:autlog_erp_front/app/auth/domain/entities/altera_senha.dart';
import 'package:autlog_erp_front/app/auth/domain/entities/recupera_senha.dart';
import 'package:autlog_erp_front/app/auth/domain/errors/auth_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';

import '../domain/entities/login.dart';

class AuthRepositoryAPI implements AuthRepository {
  final HttpService httpService;

  AuthRepositoryAPI(this.httpService);

  @override
  Future<UserAccess> getAcessos(String user, String accessToken) async {
    final data = jsonEncode({'id_usuario': user});
    final header = {'Authorization': 'Bearer $accessToken'};
    try {
      final output = await httpService.post('usuario_acessos', data, header);
      if (output.statusCode == 200) {
        final acessos = UserAccess.fromJson(output.data['acessos']);
        return acessos;
      } else {
        throw LoginError(output.data['msg'].toString());
      }
    } on RequestError catch (e) {
      throw LoginError(e.toString());
    }
  }

  @override
  Future<AuthUser> getLogin(Login login) async {
    final data = login.toJson();
    try {
      final output = await httpService.post('login', data, null);

      if (output.statusCode == 200) {
        final loginData = Login.fromJson(output.data);
        return AuthUser(
          usuario: login.idUsuario.toString().toUpperCase(),
          accessToken: loginData.accessToken,
          refreshToken: loginData.refreshToken,
        );
      } else {
        throw LoginError(output.data['msg'].toString());
      }
    } on RequestError catch (e) {
      throw LoginError(e.toString());
    }
  }

  @override
  Future<void> alterarSenha(AlteraSenha data) async {
    final jdata = data.toJson();
    try {
      final output = await httpService.post('altera_senha', jdata, null);
      if (output.statusCode != 200) {
        throw AlteraSenhaError(output.data['msg'].toString());
      }
    } on RequestError catch (e) {
      throw AlteraSenhaError(e.toString());
    }
  }

  @override
  Future<AuthUser> atualizaToken(AuthUser authUser) async {
    final header = {'Authorization': 'Bearer ${authUser.refreshToken}'};
    try {
      final output = await httpService.post('refresh_access', {}, header);
      if (output.statusCode == 200) {
        return AuthUser(
            usuario: authUser.usuario,
            accessToken: output.data['access_token'],
            refreshToken: output.data['refresh_token']);
      } else {
        throw AtualizaTokenError(output.data['msg'].toString());
      }
    } on RequestError catch (e) {
      throw AtualizaTokenError(e.toString());
    }
  }

  @override
  Future<String> solicitaTokenSenha(RecuperaSenha rSenha) async {
    final data = {"id_usuario": rSenha.idUsuario.toString()};
    try {
      final output = await httpService.post('recupera_senha_token', data, null);
      if (output.statusCode == 200) {
        return output.data['msg'].toString();
      } else {
        throw SolicitaTokenSenhaError(output.data['msg'].toString());
      }
    } on RequestError catch (e) {
      throw SolicitaTokenSenhaError(e.toString());
    }
  }

  @override
  Future<void> alteraSenhaToken(RecuperaSenha rSenha) async {
    final data1 = {
      "id_usuario": rSenha.idUsuario.toString(),
      "token": rSenha.token
    };
    final data2 = {
      "id_usuario": rSenha.idUsuario.toString(),
      "nova_senha": rSenha.novaSenha.toString()
    };
    const url1 = "valida_token_senha";
    const url2 = "altera_senha_token";
    try {
      final output1 = await httpService.post(url1, data1, null);
      if (output1.statusCode != 200) {
        final msg = output1.data['msg'].toString();
        throw AlteraSenhaTokenError(msg);
      }
      final output2 = await httpService.post(url2, data2, null);
      if (output2.statusCode != 200) {
        final msg = output2.data['msg'].toString();
        throw AlteraSenhaTokenError(msg);
      }
    } on RequestError catch (e) {
      throw AlteraSenhaTokenError(e.message.toString());
    }
  }
}
