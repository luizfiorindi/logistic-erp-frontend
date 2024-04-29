import 'dart:math';

import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/data/status_contas_pagar_repository.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/atoms/status_contas_pagar_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/errors/status_contas_pagar_errors.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/states/status_contas_pagar_states.dart';

class StatusContasPagarReducer extends Reducer {
  final StatusContasPagarRepository _repository;

  StatusContasPagarReducer(this._repository) {
    on(() => [salvarStatusContasPagar], _salvarStatusContasPagar);
    on(() => [alterarStatusContasPagar], _alterarStatusContasPagar);
    on(() => [excluirStatusContasPagar], _excluirStatusContasPagar);
    on(() => [consultarStatusContasPagar], _consultarStatusContasPagar);
    on(
      () => [consultarVariosStatusContasPagar],
      _consultarVariosStatusContasPagar,
    );
  }

  _salvarStatusContasPagar() async {
    statusContasPagarDetalhesState.value = StatusContasPagarLoadingState();
    final statusContasPagar = salvarStatusContasPagar.value;
    try {
      await _repository.salvar(statusContasPagar);
      statusContasPagarDetalhesState.value = StatusContasPagarSuccessState(
          'Status contas a pagar salvo com sucesso');
    } on StatusContasPagarSalvarError catch (e) {
      statusContasPagarDetalhesState.value =
          StatusContasPagarFailureState(e.toString());
    }
  }

  _alterarStatusContasPagar() async {
    statusContasPagarDetalhesState.value = StatusContasPagarLoadingState();
    final statusContasPagar = alterarStatusContasPagar.value;
    try {
      await _repository.alterar(statusContasPagar);
      statusContasPagarDetalhesState.value = StatusContasPagarSuccessState(
          'Status contas a pagar alterado com sucesso');
    } on StatusContasPagarAlterarError catch (e) {
      statusContasPagarDetalhesState.value =
          StatusContasPagarFailureState(e.toString());
    }
  }

  _excluirStatusContasPagar() async {
    statusContasPagarState.value = StatusContasPagarLoadingState();
    final id = excluirStatusContasPagar.value;
    try {
      await _repository.excluir(id);
      statusContasPagarState.value = StatusContasPagarSuccessState(
          'Status contas a pagar excluído com sucesso');
    } on StatusContasPagarExcluirError catch (e) {
      statusContasPagarState.value =
          StatusContasPagarFailureState(e.toString());
    }
  }

  _consultarStatusContasPagar() async {
    statusContasPagarState.value = StatusContasPagarLoadingState();
    final (:id, :descricao) = consultarStatusContasPagar.value;
    try {
      final statusContasPagar = await _repository.consultar(id, descricao);
      statusContasPagarState.value =
          StatusContasPagarConsultarSuccessState(statusContasPagar);
      _setFiltros(
          statusContasPagar.ativo, statusContasPagar.descricao.toString());
    } on StatusContasPagarConsultarError catch (e) {
      statusContasPagarState.value =
          StatusContasPagarFailureState(e.toString());
    }
  }

  _consultarVariosStatusContasPagar() async {
    statusContasPagarState.value = StatusContasPagarLoadingState();
    final (:ativos, :descricao) = consultarVariosStatusContasPagar.value;
    try {
      final statusContasPagarList = await _repository.consultarVarios();
      statusContasPagarList.removeWhere((e) => e.ativo != ativos);
      if (descricao.isNotEmpty) {
        statusContasPagarList.removeWhere(
          (e) => !e.descricao.toString().contains(
                descricao.toUpperCase(),
              ),
        );
      }
      statusContasPagarState.value =
          StatusContasPagarConsultarVariosSuccessState(statusContasPagarList);
      _setFiltros(ativos, descricao);
    } on StatusContasPagarConsultarVariosError catch (e) {
      statusContasPagarState.value =
          StatusContasPagarFailureState(e.toString());
    }
  }

  void _setFiltros(bool ativos, String descricao) {
    descFiltroStatusContasPagar.value = descricao;
    ativosFiltroStatusContasPagar.value = ativos;
    keyDescFiltroStatusContasPagar.value = Random().nextInt(1000);
  }

  @override
  void dispose() {
    _setFiltros(true, '');
    statusContasPagarState.value = StatusContasPagarInitialState();
    statusContasPagarDetalhesState.value = StatusContasPagarInitialState();
    super.dispose();
  }
}
