import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/data/colaborador_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/entities/colaborador.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/errors/colaborador_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';

class ColaboradorRepositoryAPI implements ColaboradorRepository {
  final HttpService _httpService;
  final baseURL = 'gente_e_gestao/colaborador';

  const ColaboradorRepositoryAPI(this._httpService);

  @override
  Future<void> salvar(Colaborador colaborador) async {
    final url = '$baseURL/salvar';
    final data = colaborador.toJson();
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw ColaboradorSalvarError(message);
      }
    } on RequestError catch (e) {
      throw ColaboradorSalvarError(e.toString());
    }
  }

  @override
  Future<void> alterar(Colaborador colaborador) async {
    final url = '$baseURL/alterar';
    final data = colaborador.toJson();
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw ColaboradorAlterarError(message);
      }
    } on RequestError catch (e) {
      throw ColaboradorAlterarError(e.toString());
    }
  }

  @override
  Future<Colaborador> consultar(int id) async {
    final url = '$baseURL/consultar';
    final data = {'id': id};
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw ColaboradorConsultarError(message);
      }
      final colaborador = Colaborador.fromJson(output.data);
      return colaborador;
    } on RequestError catch (e) {
      throw ColaboradorConsultarError(e.toString());
    }
  }

  @override
  Future<List<Colaborador>> consultarVarios(
      String? nome, String? cpf, int? idStatus) async {
    final url = '$baseURL/consultar_varios';
    final data = {'nome': nome, 'cpf': cpf, 'id_status': idStatus};
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw ColaboradorConsultarVariosError(message);
      }
      final jsonList = output.data['colaboradores'];
      final List<Colaborador> colaboradores = [];
      for (final json in jsonList) {
        final colaborador = Colaborador.fromJson(json);
        colaboradores.add(colaborador);
      }
      return colaboradores;
    } on RequestError catch (e) {
      throw ColaboradorConsultarVariosError(e.toString());
    }
  }
}
