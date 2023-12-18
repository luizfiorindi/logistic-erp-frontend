import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/entities/plano_contas.dart';

abstract interface class PlanoContasRepository {
  Future<void> salvar(PlanoContas planoContas);

  Future<void> alterar(PlanoContas planoContas);

  Future<PlanoContas> consultar(int id);

  Future<List<PlanoContas>> consultarVarios();
}
