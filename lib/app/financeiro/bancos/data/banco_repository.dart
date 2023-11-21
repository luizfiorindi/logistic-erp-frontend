import 'package:autlog_erp_front/app/financeiro/bancos/domain/entities/banco.dart';

abstract interface class BancoRepository {
  Future<void> salvar(Banco banco);

  Future<void> alterar(Banco banco);

  Future<Banco> consultar(int id);

  Future<List<Banco>> consultarVarios();
}
