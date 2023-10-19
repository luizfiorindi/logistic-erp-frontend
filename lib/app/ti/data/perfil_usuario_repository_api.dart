import 'dart:convert';

import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:autlog_erp_front/app/ti/data/perfil_acessos_repository.dart';
import 'package:autlog_erp_front/app/ti/data/perfil_usuario_repository.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/perfil_usuario.dart';
import 'package:autlog_erp_front/app/ti/domain/errors/perfil_usuario_errors.dart';

class PerfilUsuarioRepositoryAPI implements PerfilUsuarioRepository {
  final HttpService httpService;
  final PerfilAcessosRepository perfilAcessosRepository;

  PerfilUsuarioRepositoryAPI(this.httpService, this.perfilAcessosRepository);

  @override
  Future<void> adicionar(String idUsuario, int idPerfil) async {
    const url = 'perfil_usuario/adicionar';
    final data = jsonEncode({"id_usuario": idUsuario, "id_perfil": idPerfil});
    try {
      final output = await httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final msg = output.data['msg'].toString();
        throw PerfilUsuarioAdicionarError(msg);
      }
    } on RequestError catch (e) {
      throw PerfilUsuarioAdicionarError(e.toString());
    }
  }

  @override
  Future<void> remover(String idUsuario, int idPerfil) async {
    const url = 'perfil_usuario/remover';
    final data = jsonEncode({"id_usuario": idUsuario, "id_perfil": idPerfil});
    try {
      final output = await httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final msg = output.data['msg'].toString();
        throw PerfilUsuarioRemoverError(msg);
      }
    } on RequestError catch (e) {
      throw PerfilUsuarioRemoverError(e.toString());
    }
  }

  @override
  Future<PerfilUsuario> consultar(String idUsuario) async {
    const url = 'perfil_usuario/consultar';
    final data = jsonEncode({"id_usuario": idUsuario});
    try {
      final output = await httpService.post(url, data, null);
      final perfis = await perfilAcessosRepository.consultarVarios();
      final perfilUsuario = PerfilUsuario(idUsuario: idUsuario);
      perfilUsuario.setPerfis(perfis);
      switch (output.statusCode) {
        case 200:
          final data = output.data['perfis_usuario'];
          final List<Map<String, dynamic>> perfisUsuario = [];
          for (var perfil in data) {
            perfisUsuario.add({'id': perfil['id'], 'nome': perfil['nome']});
          }
          perfilUsuario.setPerfisUsuario(perfisUsuario);
          break;
        case 404:
          break;
        default:
          final msg = output.data['msg'].toString();
          throw PerfilUsuarioConsultarError(msg);
      }
      return perfilUsuario;
    } on RequestError catch (e) {
      throw PerfilUsuarioConsultarError(e.toString());
    }
  }
}
