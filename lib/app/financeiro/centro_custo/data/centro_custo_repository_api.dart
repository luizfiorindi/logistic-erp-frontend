import 'package:autlog_erp_front/app/financeiro/centro_custo/data/centro_custo_repository.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/entities/centro_custo.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/errors/centro_custo_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';

class CentroCustoRepositoryAPI implements CentroCustoRepository {
  final HttpService httpService;

  CentroCustoRepositoryAPI(this.httpService);

  @override
  Future<void> alterar(CentroCusto centroCusto) async {
    const url = 'financeiro/centro_custo/alterar';
    final data = centroCusto.toJson();
    try {
      final output = await httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final msg = output.data['msg'].toString();
        throw CentroCustoAlterarError(msg);
      }
    } on RequestError catch (e) {
      throw CentroCustoAlterarError(e.toString());
    }
  }

  @override
  Future<CentroCusto> consultar(int id) async {
    const url = 'financeiro/centro_custo/consultar';
    final data = {'id': id};
    try {
      final output = await httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final msg = output.data['msg'].toString();
        throw CentroCustoConsultarError(msg);
      }
      final centroCusto = CentroCusto.fromJson(output.data);
      return centroCusto;
    } on RequestError catch (e) {
      throw CentroCustoConsultarError(e.toString());
    }
  }

  @override
  Future<List<CentroCusto>> consultarVarios() async {
    const url = 'financeiro/centro_custo/consultar_varios';
    try {
      final output = await httpService.post(url, {}, null);
      if (output.statusCode != 200) {
        final msg = output.data['msg'].toString();
        throw CentroCustoConsultarVariosError(msg);
      }
      final data = output.data['centros_custo'];
      final List<CentroCusto> centrosCusto = [];
      for (var e in data) {
        final cc = CentroCusto.fromJson(e);
        centrosCusto.add(cc);
      }
      return centrosCusto;
    } on RequestError catch (e) {
      throw CentroCustoConsultarVariosError(e.toString());
    }
  }

  @override
  Future<void> salvar(CentroCusto centroCusto) async {
    const url = 'financeiro/centro_custo/salvar';
    final data = centroCusto.toJson();
    try {
      final output = await httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final msg = output.data['msg'].toString();
        throw CentroCustoSalvarError(msg);
      }
    } on RequestError catch (e) {
      throw CentroCustoSalvarError(e.toString());
    }
  }
}
