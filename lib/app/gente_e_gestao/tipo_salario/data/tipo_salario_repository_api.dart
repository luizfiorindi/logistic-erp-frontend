import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/data/tipo_salario_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/entities/tipo_salario.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/errors/tipo_salario_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';

class TipoSalarioRepositoryAPI implements TipoSalarioRepository {
  final HttpService _httpService;
  final baseURL = 'gente_e_gestao/tipo_salario';

  TipoSalarioRepositoryAPI(this._httpService);

  @override
  Future<void> salvar(TipoSalario tipoSalario) async {
    final url = '$baseURL/salvar';
    final data = tipoSalario.toJson();
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw TipoSalarioSalvarError(message);
      }
    } on RequestError catch (e) {
      throw TipoSalarioSalvarError(e.toString());
    }
  }

  @override
  Future<void> alterar(TipoSalario tipoSalario) async {
    final url = '$baseURL/alterar';
    final data = tipoSalario.toJson();
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw TipoSalarioAlterarError(message);
      }
    } on RequestError catch (e) {
      throw TipoSalarioAlterarError(e.toString());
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
        throw TipoSalarioExcluirError(message);
      }
    } on RequestError catch (e) {
      throw TipoSalarioExcluirError(e.toString());
    }
  }

  @override
  Future<TipoSalario> consultar(int id, String? desc) async {
    final url = '$baseURL/consultar';
    final data = {'id': id, 'descricao': desc};
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw TipoSalarioConsultarError(message);
      }
      final json = output.data;
      final tipoSalario = TipoSalario.fromJson(json);
      return tipoSalario;
    } on RequestError catch (e) {
      throw TipoSalarioConsultarError(e.toString());
    }
  }

  @override
  Future<List<TipoSalario>> consultarVarios() async {
    final url = '$baseURL/consultar_varios';
    final data = {};
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw TipoSalarioConsultarVariosError(message);
      }
      final jsonList = output.data['tipo_salario_list'];
      final List<TipoSalario> tipoSalarioList = [];
      for (final json in jsonList) {
        final tipoSalario = TipoSalario.fromJson(json);
        tipoSalarioList.add(tipoSalario);
      }
      return tipoSalarioList;
    } on RequestError catch (e) {
      throw TipoSalarioConsultarVariosError(e.toString());
    }
  }
}
