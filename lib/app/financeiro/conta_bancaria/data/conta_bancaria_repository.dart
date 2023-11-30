import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/entities/conta_bancaria.dart';

abstract interface class ContaBancariaRepository {
  Future<void> salvar(ContaBancaria contaBancaria);

  Future<void> alterar(ContaBancaria contaBancaria);

  Future<ContaBancaria> consultar(int id);

  Future<List<ContaBancaria>> consultarVarios();
}
