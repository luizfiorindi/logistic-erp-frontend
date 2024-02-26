import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/data/tipo_conta_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/entities/tipo_conta.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/errors/tipo_conta_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';

class TipoContaRepositoryAPI implements TipoContaRepository {
  final HttpService _httpService;
  final baseURL = 'gente_e_gestao/tipo_conta';

  TipoContaRepositoryAPI(this._httpService);

  @override
  Future<void> alterar(TipoConta tipoConta) async {
    final url = '$baseURL/alterar';
    final data = tipoConta.toJson();
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw TipoContaAlterarError(message);
      }
    } on RequestError catch (e) {
      throw TipoContaAlterarError(e.toString());
    }
  }

  @override
  Future<TipoConta> consultar(int id, String? descricao) async {
    final url = '$baseURL/consultar';
    final data = {'id': id, 'descricao': descricao};
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw TipoContaConsultarError(message);
      }
      final tipoConta = TipoConta.fromJson(output.data);
      return tipoConta;
    } on RequestError catch (e) {
      throw TipoContaConsultarError(e.toString());
    }
  }

  @override
  Future<List<TipoConta>> consultarVarios() async {
    final url = '$baseURL/consultar_varios';
    try {
      final output = await _httpService.post(url, {}, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw TipoContaConsultarVariosError(message);
      }
      final List<TipoConta> tiposConta = [];
      final jsonList = output.data['tipos_conta'];
      for (final json in jsonList) {
        final tipoConta = TipoConta.fromJson(json);
        tiposConta.add(tipoConta);
      }
      return tiposConta;
    } on RequestError catch (e) {
      throw TipoContaConsultarVariosError(e.toString());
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
        throw TipoContaExcluirError(message);
      }
    } on RequestError catch (e) {
      throw TipoContaExcluirError(e.toString());
    }
  }

  @override
  Future<void> salvar(TipoConta tipoConta) async {
    final url = '$baseURL/salvar';
    final data = tipoConta.toJson();
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw TipoContaSalvarError(message);
      }
    } on RequestError catch (e) {
      throw TipoContaSalvarError(e.toString());
    }
  }
}
