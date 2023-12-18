import 'package:autlog_erp_front/app/financeiro/plano_contas/data/plano_contas_repository.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/entities/plano_contas.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/errors/plano_contas_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';

class PlanoContasRepositoryAPI implements PlanoContasRepository {
  final HttpService httpService;

  PlanoContasRepositoryAPI(this.httpService);

  @override
  Future<void> salvar(PlanoContas planoContas) async {
    const url = 'financeiro/plano_contas/salvar';
    final data = planoContas.toJson();
    try {
      final output = await httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final msg = output.data['msg'].toString();
        throw PlanoContasSalvarError(msg);
      }
    } on RequestError catch (e) {
      throw PlanoContasSalvarError(e.toString());
    }
  }

  @override
  Future<void> alterar(PlanoContas planoContas) async {
    const url = 'financeiro/plano_contas/alterar';
    final data = planoContas.toJson();
    try {
      final output = await httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final msg = output.data['msg'].toString();
        throw PlanoContasAlterarError(msg);
      }
    } on RequestError catch (e) {
      throw PlanoContasAlterarError(e.toString());
    }
  }

  @override
  Future<PlanoContas> consultar(int id) async {
    const url = 'financeiro/plano_contas/consultar';
    final data = {'id': id};
    try {
      final output = await httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final msg = output.data['msg'].toString();
        throw PlanoContasConsultarError(msg);
      }
      final json = output.data;
      final planoContas = PlanoContas.fromJson(json);
      return planoContas;
    } on RequestError catch (e) {
      throw PlanoContasConsultarError(e.toString());
    }
  }

  @override
  Future<List<PlanoContas>> consultarVarios() async {
    const url = 'financeiro/plano_contas/consultar_varios';
    try {
      final output = await httpService.post(url, {}, null);
      if (output.statusCode != 200) {
        final msg = output.data['msg'].toString();
        throw PlanoContasConsultarVariosError(msg);
      }
      final data = output.data['planos_contas'];
      final List<PlanoContas> planosContas = [];
      for (var e in data) {
        final planoContas = PlanoContas.fromJson(e);
        planosContas.add(planoContas);
      }
      return planosContas;
    } on RequestError catch (e) {
      throw PlanoContasConsultarVariosError(e.toString());
    }
  }
}
