import 'dart:convert';

import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:autlog_erp_front/app/ti/data/perfil_acessos_repository.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/perfil.dart';
import 'package:autlog_erp_front/app/ti/domain/errors/perfil_acessos_errors.dart';

class PerfilAcessosRepositoryAPI implements PerfilAcessosRepository {
  PerfilAcessosRepositoryAPI(this.httpService);

  final HttpService httpService;

  @override
  Future<void> salvar(Perfil perfil) async {
    final data = perfil.toJson();
    try {
      final output =
          await httpService.post('perfil_acessos/salvar', data, null);
      if (output.statusCode != 200) {
        throw PerfilAcessosSalvarError(output.data['msg'].toString());
      }
    } on RequestError catch (e) {
      throw PerfilAcessosSalvarError(e.toString());
    }
  }

  @override
  Future<void> alterar(Perfil perfil) async {
    final data = perfil.toJson();
    try {
      final output =
          await httpService.post('perfil_acessos/alterar', data, null);
      if (output.statusCode != 200) {
        throw PerfilAcessosAlterarError(output.data['msg'].toString());
      }
    } on RequestError catch (e) {
      throw PerfilAcessosAlterarError(e.toString());
    }
  }

  @override
  Future<Perfil> consultar(int id) async {
    final data = jsonEncode({'id': id});
    try {
      final output =
          await httpService.post('perfil_acessos/consultar', data, null);
      if (output.statusCode != 200) {
        throw PerfilAcessosConsultarError(output.data['msg'].toString());
      }
      final json = output.data;
      return Perfil.fromJson(json);
    } on RequestError catch (e) {
      throw PerfilAcessosConsultarError(e.toString());
    }
  }

  @override
  Future<List<Perfil>> consultarVarios() async {
    final data = jsonEncode({});
    try {
      final output =
          await httpService.post('perfil_acessos/consultar_varios', data, null);
      if (output.statusCode != 200) {
        throw PerfilAcessosConsultarVariosError(output.data['msg'].toString());
      }
      final jperfis = output.data['perfis'];
      final List<Perfil> perfis = [];
      for (var perfil in jperfis) {
        perfis.add(Perfil.fromJson(perfil));
      }
      return perfis;
    } on RequestError catch (e) {
      throw PerfilAcessosConsultarVariosError(e.toString());
    }
  }
}
