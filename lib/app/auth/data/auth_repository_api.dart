import 'dart:convert';

import 'package:autlog_erp_front/app/auth/data/auth_repository.dart';
import 'package:autlog_erp_front/app/auth/data/models/auth_user.dart';
import 'package:autlog_erp_front/app/auth/data/models/user_access.dart';
import 'package:autlog_erp_front/app/auth/domain/entities/altera_senha.dart';
import 'package:autlog_erp_front/app/auth/domain/errors/auth_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:flutter_modular/flutter_modular.dart';

class AuthRepositoryAPI implements AuthRepository {
  final httpService = Modular.get<HttpService>();

  @override
  Future<UserAccess> getAcessos(String user, String accessToken) async {
    final data = jsonEncode({'id_usuario': user});
    final header = {'Authorization': 'Bearer $accessToken'};
    try {
      final output = await httpService.post('/usuario_acessos', data, header);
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
  Future<AuthUser> getLogin(String user, String pass) async {
    final data = jsonEncode({'id_usuario': user, 'senha': pass});
    try {
      final output = await httpService.post('/login', data, null);

      if (output.statusCode == 200) {
        return AuthUser(
          usuario: user.toUpperCase(),
          accessToken: output.data['access_token'],
          refreshToken: output.data['refresh_token'],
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
}
