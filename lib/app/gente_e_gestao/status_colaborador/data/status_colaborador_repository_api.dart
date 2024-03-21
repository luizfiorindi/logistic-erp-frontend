import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/data/status_colaborador_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/entities/status_colaborador.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/errors/status_colaborador_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';

class StatusColaboradorRepositoryAPI implements StatusColaboradorRepository {
  final HttpService _httpService;
  final baseURL = 'gente_e_gestao/status_colaborador';

  StatusColaboradorRepositoryAPI(this._httpService);

  @override
  Future<void> salvar(StatusColaborador statusColaborador) async {
    final url = '$baseURL/salvar';
    final data = statusColaborador.toJson();
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw StatusColaboradorSalvarError(message);
      }
    } on RequestError catch (e) {
      throw StatusColaboradorSalvarError(e.toString());
    }
  }

  @override
  Future<void> alterar(StatusColaborador statusColaborador) async {
    final url = '$baseURL/alterar';
    final data = statusColaborador.toJson();
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw StatusColaboradorAlterarError(message);
      }
    } on RequestError catch (e) {
      throw StatusColaboradorAlterarError(e.toString());
    }
  }

  @override
  Future<void> excluir(int id) async {
    final url = '$baseURL/excluir';
    final data = {'id': id};
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw StatusColaboradorExcluirError(message);
      }
    } on RequestError catch (e) {
      throw StatusColaboradorExcluirError(e.toString());
    }
  }

  @override
  Future<StatusColaborador> consultar(int id, String? desc) async {
    final url = '$baseURL/consultar';
    final data = {'id': id, 'descricao': desc};
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw StatusColaboradorConsultarError(message);
      }
      final statusColaborador = StatusColaborador.fromJson(output.data);
      return statusColaborador;
    } on RequestError catch (e) {
      throw StatusColaboradorConsultarError(e.toString());
    }
  }

  @override
  Future<List<StatusColaborador>> consultarVarios() async {
    final url = '$baseURL/consultar_varios';
    try {
      final output = await _httpService.post(url, {}, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw StatusColaboradorConsultarVariosError(message);
      }
      final List<StatusColaborador> statusColaboradorList = [];
      final jsonList = output.data['status_colaborador_list'];
      for (final json in jsonList) {
        final statusColaborador = StatusColaborador.fromJson(json);
        statusColaboradorList.add(statusColaborador);
      }
      return statusColaboradorList;
    } on RequestError catch (e) {
      throw StatusColaboradorConsultarVariosError(e.toString());
    }
  }
}
