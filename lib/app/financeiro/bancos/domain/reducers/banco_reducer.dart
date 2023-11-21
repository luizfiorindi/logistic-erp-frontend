import 'dart:math';

import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/data/banco_repository.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/atoms/banco_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/errors/banco_errors.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/states/banco_states.dart';

class BancoReducer extends Reducer {
  final BancoRepository repository;

  BancoReducer(this.repository) {
    on(() => [salvarBanco], _salvarBanco);
    on(() => [alterarBanco], _alterarBanco);
    on(() => [consultarBanco], _consultarBanco);
    on(() => [consultarVariosBanco], _consultarVariosBanco);
  }

  _salvarBanco() async {
    final banco = salvarBanco.value;
    bancoDetalhesState.value = BancoLoadingState();
    try {
      await repository.salvar(banco);
      bancoDetalhesState.value = BancoSuccessState('Banco salvo com sucesso');
    } on SalvarBancoError catch (e) {
      bancoDetalhesState.value = BancoErrorState(e.toString());
    }
  }

  _alterarBanco() async {
    final banco = alterarBanco.value;
    bancoDetalhesState.value = BancoLoadingState();
    try {
      await repository.alterar(banco);
      bancoDetalhesState.value =
          BancoSuccessState('Banco alterado com sucesso');
    } on AlterarBancoError catch (e) {
      bancoDetalhesState.value = BancoErrorState(e.toString());
    }
  }

  _consultarBanco() async {
    final id = consultarBanco.value;
    bancoState.value = BancoLoadingState();
    try {
      final banco = await repository.consultar(id);
      bancoState.value = BancoConsultarSuccessState(banco);
      filterAtivo.value = banco.ativo;
      filterID.value = banco.id.toString();
      filterNome.value = null;
      keyID.value = Random().nextInt(1000);
      keyNome.value = Random().nextInt(1000);
    } on ConsultarBancoError catch (e) {
      bancoState.value = BancoConsultarErrorState(e.toString());
    }
  }

  _consultarVariosBanco() async {
    final (:id, :nome, :ativo, :sort) = consultarVariosBanco.value;
    bancoState.value = BancoLoadingState();
    try {
      final bancos = await repository.consultarVarios();
      bancoState.value = BancoConsultarVariosSuccessState(bancos);
      bancos.removeWhere((banco) => banco.ativo != ativo);
      if (id.isNotEmpty) {
        bancos.removeWhere((banco) => banco.id.toString() != id);
      }
      if (nome.isNotEmpty) {
        bancos.removeWhere((banco) =>
            !banco.nome.toString().toLowerCase().contains(nome.toLowerCase()));
      }
      if (sort == Ordenacao.id) {
        bancos.sort((a, b) => a.id.value.compareTo(b.id.value));
      }
      if (sort == Ordenacao.nome) {
        bancos.sort((a, b) => a.nome.toString().compareTo(b.nome.toString()));
      }
    } on ConsultarVariosBancoError catch (e) {
      bancoState.value = BancoConsultarErrorState(e.toString());
    }
  }

  @override
  void dispose() {
    bancoState.value = BancoInitialState();
    bancoDetalhesState.value = BancoInitialState();
    filterAtivo.value = true;
    filterID.value = null;
    filterNome.value = null;
    keyID.value = 0;
    keyNome.value = 0;
    super.dispose();
  }
}
