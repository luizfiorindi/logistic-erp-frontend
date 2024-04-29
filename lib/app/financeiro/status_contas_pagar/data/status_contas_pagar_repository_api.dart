import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/data/status_contas_pagar_repository.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/entities/status_contas_pagar.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/errors/status_contas_pagar_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';

class StatusContasPagarRepositoryAPI implements StatusContasPagarRepository {
  final HttpService _httpService;
  final baseURL = 'financeiro/status_contas_pagar';

  StatusContasPagarRepositoryAPI(this._httpService);

  @override
  Future<void> salvar(StatusContasPagar statusContasPagar) async {
    final url = '$baseURL/salvar';
    final data = statusContasPagar.toJson();
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw StatusContasPagarSalvarError(message);
      }
    } on RequestError catch (e) {
      throw StatusContasPagarSalvarError(e.toString());
    }
  }

  @override
  Future<void> alterar(StatusContasPagar statusContasPagar) async {
    final url = '$baseURL/alterar';
    final data = statusContasPagar.toJson();
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw StatusContasPagarAlterarError(message);
      }
    } on RequestError catch (e) {
      throw StatusContasPagarAlterarError(e.toString());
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
        throw StatusContasPagarExcluirError(message);
      }
    } on RequestError catch (e) {
      throw StatusContasPagarExcluirError(e.toString());
    }
  }

  @override
  Future<StatusContasPagar> consultar(int id, String descricao) async {
    final url = '$baseURL/consultar';
    final data = {'id': id, 'descricao': descricao};
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw StatusContasPagarConsultarError(message);
      }
      final statusContasPagar = StatusContasPagar.fromJson(output.data);
      return statusContasPagar;
    } on RequestError catch (e) {
      throw StatusContasPagarConsultarError(e.toString());
    }
  }

  @override
  Future<List<StatusContasPagar>> consultarVarios() async {
    final url = '$baseURL/consultar_varios';
    try {
      final output = await _httpService.post(url, {}, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw StatusContasPagarConsultarVariosError(message);
      }
      final List<StatusContasPagar> statusContasPagarList = [];
      final jsonList = output.data['status_cp_list'];
      for (final json in jsonList) {
        final statusCP = StatusContasPagar.fromJson(json);
        statusContasPagarList.add(statusCP);
      }
      return statusContasPagarList;
    } on RequestError catch (e) {
      throw StatusContasPagarConsultarVariosError(e.toString());
    }
  }
}
