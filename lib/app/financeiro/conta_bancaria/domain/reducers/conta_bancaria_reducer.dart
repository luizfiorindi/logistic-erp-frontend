import 'dart:math';

import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/data/banco_repository.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/errors/banco_errors.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/data/conta_bancaria_repository.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/atoms/conta_bancaria_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/errors/conta_bancaria_errors.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/states/conta_bancaria_states.dart';

class ContaBancariaReducer extends Reducer {
  final ContaBancariaRepository repository;
  final BancoRepository bancoRepository;

  ContaBancariaReducer(this.repository, this.bancoRepository) {
    on(() => [contaBancariaSalvar], _contaBancariaSalvar);
    on(() => [contaBancariaAlterar], _contaBancariaAlterar);
    on(() => [contaBancariaConsultar], _contaBancariaConsultar);
    on(() => [contaBancariaConsultarVarios], _contaBancariaConsultarVarios);
    on(() => [contaBancariaConsultarBancos], _contaBancariaConsultarBancos);
  }

  _contaBancariaSalvar() async {
    final contaBancaria = contaBancariaSalvar.value;
    contaBancariaDetalhesState.value = ContaBancariaLoadingState();
    try {
      await repository.salvar(contaBancaria);
      contaBancariaDetalhesState.value =
          ContaBancariaSuccessState('Conta bancária salva com sucesso');
    } on ContaBancariaSalvarError catch (e) {
      contaBancariaDetalhesState.value = ContaBancariaErrorState(e.toString());
    }
  }

  _contaBancariaAlterar() async {
    final contaBancaria = contaBancariaAlterar.value;
    contaBancariaDetalhesState.value = ContaBancariaLoadingState();
    try {
      await repository.alterar(contaBancaria);
      contaBancariaDetalhesState.value =
          ContaBancariaSuccessState('Conta bancária alterada com sucesso');
    } on ContaBancariaAlterarError catch (e) {
      contaBancariaDetalhesState.value = ContaBancariaErrorState(e.toString());
    }
  }

  _contaBancariaConsultar() async {
    final id = contaBancariaConsultar.value;
    contaBancariaState.value = ContaBancariaLoadingState();
    try {
      final contaBancaria = await repository.consultar(id);
      contaBancariaState.value =
          ContaBancariaConsultarSuccessState(contaBancaria);
      contaBancariaFiltroDescricao.value = contaBancaria.descricao.toString();
      contaBancariaFiltroAtivos.value = contaBancaria.ativo;
      contaBancariaKeyDescricao.value = Random().nextInt(1000);
    } on ContaBancariaConsultarError catch (e) {
      contaBancariaState.value = ContaBancariaConsultarErrorState(e.toString());
    }
  }

  _contaBancariaConsultarVarios() async {
    final (:ativo, :descricao) = contaBancariaConsultarVarios.value;
    contaBancariaState.value = ContaBancariaLoadingState();
    try {
      final contasBancaria = await repository.consultarVarios();
      contasBancaria.removeWhere((conta) => conta.ativo != ativo);
      if (descricao.isNotEmpty) {
        contasBancaria.removeWhere((conta) => !conta.descricao
            .toString()
            .toLowerCase()
            .contains(descricao.toLowerCase()));
      }
      contaBancariaState.value =
          ContaBancariaConsultarVariosSuccessState(contasBancaria);
      contaBancariaFiltroDescricao.value = descricao;
      contaBancariaFiltroAtivos.value = ativo;
      contaBancariaKeyDescricao.value = Random().nextInt(1000);
    } on ContaBancariaConsultarVariosError catch (e) {
      contaBancariaState.value = ContaBancariaConsultarErrorState(e.toString());
    }
  }

  _contaBancariaConsultarBancos() async {
    contaBancariaDetalhesState.value = ContaBancariaLoadingState();
    try {
      final bancos = await bancoRepository.consultarVarios();
      bancos.removeWhere((banco) => !banco.ativo);
      bancos.sort((a, b) => a.nome.toString().compareTo(b.nome.toString()));
      contaBancariaBancos.value = bancos;
      contaBancariaDetalhesState.value = ContaBancariaInitialState();
    } on ConsultarVariosBancoError catch (e) {
      contaBancariaBancos.value = [];
      contaBancariaDetalhesState.value = ContaBancariaConsultarBancosError(
        e.toString(),
      );
    }
  }

  @override
  void dispose() {
    contaBancariaState.value = ContaBancariaInitialState();
    contaBancariaDetalhesState.value = ContaBancariaInitialState();
    contaBancariaFiltroDescricao.value = null;
    contaBancariaFiltroAtivos.value = true;
    contaBancariaKeyDescricao.value = 0;
    contaBancariaBancos.value = [];
    super.dispose();
  }
}
