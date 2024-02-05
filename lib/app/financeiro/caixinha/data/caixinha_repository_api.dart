import 'package:autlog_erp_front/app/financeiro/caixinha/data/caixinha_repository.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/entities/caixinha.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/errors/caixinha_errors.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/models/caixinha_consultar_filtros.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';

class CaixinhaRepositoryAPI implements CaixinhaRepository {
  final HttpService _httpService;

  CaixinhaRepositoryAPI(this._httpService);

  @override
  Future<void> salvar(Caixinha caixinha) async {
    const url = 'financeiro/caixinha/salvar';
    final data = caixinha.toJson();
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw CaixinhaSalvarError(message);
      }
    } on RequestError catch (e) {
      throw CaixinhaSalvarError(e.toString());
    }
  }

  @override
  Future<void> alterar(Caixinha caixinha) async {
    const url = 'financeiro/caixinha/alterar';
    final data = caixinha.toJson();
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw CaixinhaAlterarError(message);
      }
    } on RequestError catch (e) {
      throw CaixinhaAlterarError(e.toString());
    }
  }

  @override
  Future<void> excluir(int id) async {
    const url = 'financeiro/caixinha/excluir';
    final data = {'id': id};
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw CaixinhaExcluirError(message);
      }
    } on RequestError catch (e) {
      throw CaixinhaExcluirError(e.toString());
    }
  }

  @override
  Future<({List<Caixinha> creditos, List<Caixinha> debitos, double saldo})>
      consultar(CaixinhaConsultarFiltros filtros) async {
    const url = 'financeiro/caixinha/consultar';
    final data = filtros.toJson();
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw CaixinhaConsultarError(message);
      }
      final List<Caixinha> creditos = [];
      final List<Caixinha> debitos = [];
      final double saldo =
          double.tryParse(output.data['saldo'].toString()) ?? 0.0;
      final jsonCreditos = output.data['creditos'];
      final jsonDebitos = output.data['debitos'];
      for (var data in jsonCreditos) {
        final caixinha = Caixinha.fromJson(data);
        creditos.add(caixinha);
      }
      for (var data in jsonDebitos) {
        final caixinha = Caixinha.fromJson(data);
        debitos.add(caixinha);
      }
      return (creditos: creditos, debitos: debitos, saldo: saldo);
    } on RequestError catch (e) {
      throw CaixinhaConsultarError(e.toString());
    }
  }

  @override
  Future<({String link})> exportarXLS(List<Caixinha> dados) async {
    const url = 'financeiro/caixinha/exportar_xls';
    final caixinhas = [];
    for (var d in dados) {
      final cx = d.toJsonExport();
      caixinhas.add(cx);
    }
    final data = {'caixinhas': caixinhas};
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw CaixinhaExportarXLSError(message);
      }
      final link = output.data['link'].toString();
      return (link: link);
    } on RequestError catch (e) {
      throw CaixinhaExportarXLSError(e.toString());
    }
  }
}
