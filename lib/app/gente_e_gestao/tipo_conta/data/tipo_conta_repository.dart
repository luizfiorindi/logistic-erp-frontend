import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/entities/tipo_conta.dart';

abstract interface class TipoContaRepository {
  Future<void> salvar(TipoConta tipoConta);

  Future<void> alterar(TipoConta tipoConta);

  Future<void> excluir(int id);

  Future<TipoConta> consultar(int id, String? descricao);

  Future<List<TipoConta>> consultarVarios();
}
