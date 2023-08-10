import 'dart:convert';

import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:autlog_erp_front/app/ti/data/usuario_repository.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/usuario.dart';
import 'package:autlog_erp_front/app/ti/domain/errors/usuario_errors.dart';

class UsuarioRepositoryApi implements UsuarioRepository {
  UsuarioRepositoryApi(this.httpService);

  final HttpService httpService;

  @override
  Future<void> alterar(Usuario usuario) async {
    final data = usuario.toJson();
    try {
      final output = await httpService.post('usuarios/alterar', data, null);
      if (output.statusCode != 200 || output.data['status'] == false) {
        throw UsuarioAlterarError(output.data['msg'].toString());
      }
    } on RequestError catch (e) {
      throw UsuarioAlterarError(e.toString());
    }
  }

  @override
  Future<void> alterarSenha(String idUsuario, String novaSenha) async {
    final data = jsonEncode({'id_usuario': idUsuario, 'nova_senha': novaSenha});
    try {
      final output =
          await httpService.post('usuarios/alterar_senha', data, null);
      if (output.statusCode != 200 || output.data['status'] == false) {
        throw UsuarioAlterarSenhaError(output.data['msg'].toString());
      }
    } on RequestError catch (e) {
      throw UsuarioAlterarSenhaError(e.toString());
    }
  }

  @override
  Future<Usuario> consultar(String idUsuario) async {
    final data = jsonEncode({'id_usuario': idUsuario});
    try {
      final output = await httpService.post('usuarios/consultar', data, null);
      if (output.statusCode == 200) {
        return Usuario.fromJson(output.data['usuario']);
      } else {
        throw UsuarioConsultarError(output.data['msg'].toString());
      }
    } on RequestError catch (e) {
      throw UsuarioConsultarError(e.toString());
    }
  }

  @override
  Future<void> excluir(Usuario usuario) async {
    final data = jsonEncode({'id_usuario': usuario.id.toString()});
    try {
      final output = await httpService.post('usuarios/excluir', data, null);
      if (output.statusCode != 200 || output.data['status'] == false) {
        throw UsuarioExcluirError(output.data['msg'].toString());
      }
    } on RequestError catch (e) {
      throw UsuarioExcluirError(e.toString());
    }
  }

  @override
  Future<void> salvar(Usuario usuario) async {
    final data = usuario.toJson();
    try {
      final output = await httpService.post('usuarios/salvar', data, null);
      if (output.statusCode != 200 || output.data['status'] == false) {
        throw UsuarioSalvarError(output.data['msg'].toString());
      }
    } on RequestError catch (e) {
      throw UsuarioSalvarError(e.toString());
    }
  }

  @override
  Future<List<Usuario>> consultarVarios() async {
    try {
      final output = await httpService.post(
          'usuarios/consultar_varios', jsonEncode({}), null);
      if (output.statusCode == 200) {
        final List<Usuario> usuarios = [];
        for (var user in output.data['usuarios']) {
          usuarios.add(Usuario.fromJson(user));
        }
        return usuarios;
      } else {
        throw UsuarioConsultarError(output.data['msg'].toString());
      }
    } on RequestError catch (e) {
      throw UsuarioConsultarError(e.toString());
    }
  }
}
