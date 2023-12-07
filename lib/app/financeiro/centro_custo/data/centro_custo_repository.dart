import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/entities/centro_custo.dart';

abstract interface class CentroCustoRepository {
  Future<void> salvar(CentroCusto centroCusto);

  Future<void> alterar(CentroCusto centroCusto);

  Future<CentroCusto> consultar(int id);

  Future<List<CentroCusto>> consultarVarios();
}
