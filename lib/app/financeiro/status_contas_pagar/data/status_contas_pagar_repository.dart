import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/entities/status_contas_pagar.dart';

abstract interface class StatusContasPagarRepository {
  Future<void> salvar(StatusContasPagar statusContasPagar);

  Future<void> alterar(StatusContasPagar statusContasPagar);

  Future<void> excluir(int id);

  Future<StatusContasPagar> consultar(int id, String descricao);

  Future<List<StatusContasPagar>> consultarVarios();
}
