import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/data/tipo_contrato_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/entities/tipo_contrato.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/errors/tipo_contrato_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';

class TipoContratoRepositoryAPI implements TipoContratoRepository {
  final HttpService _httpService;
  final baseURL = 'gente_e_gestao/tipo_contrato';

  TipoContratoRepositoryAPI(this._httpService);

  @override
  Future<void> salvar(TipoContrato tipoContrato) async {
    final url = '$baseURL/salvar';
    final data = tipoContrato.toJson();
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw TipoContratoSalvarError(message);
      }
    } on RequestError catch (e) {
      throw TipoContratoSalvarError(e.toString());
    }
  }

  @override
  Future<void> alterar(TipoContrato tipoContrato) async {
    final url = '$baseURL/alterar';
    final data = tipoContrato.toJson();
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw TipoContratoaAlterarError(message);
      }
    } on RequestError catch (e) {
      throw TipoContratoaAlterarError(e.toString());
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
        throw TipoContratoaExcluirError(message);
      }
    } on RequestError catch (e) {
      throw TipoContratoaExcluirError(e.toString());
    }
  }

  @override
  Future<TipoContrato> consultar(int id, String desc) async {
    final url = '$baseURL/consultar';
    final data = {'id': id, 'descricao': desc};
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw TipoContratoConsultarError(message);
      }
      final json = output.data;
      final tipoContrato = TipoContrato.fromJson(json);
      return tipoContrato;
    } on RequestError catch (e) {
      throw TipoContratoConsultarError(e.toString());
    }
  }

  @override
  Future<List<TipoContrato>> consultarVarios() async {
    final url = '$baseURL/consultar_varios';
    try {
      final output = await _httpService.post(url, {}, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw TipoContratoConsultarVariosError(message);
      }
      final jsonList = output.data['tipo_contrato_list'];
      final List<TipoContrato> tipoContratoList = [];
      for (final json in jsonList) {
        final tipoContrato = TipoContrato.fromJson(json);
        tipoContratoList.add(tipoContrato);
      }
      return tipoContratoList;
    } on RequestError catch (e) {
      throw TipoContratoConsultarVariosError(e.toString());
    }
  }
}
