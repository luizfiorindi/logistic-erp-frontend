import 'dart:math';

import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/data/tipo_conta_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/atoms/tipo_conta_atoms.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/errors/tipo_conta_errors.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/states/tipo_conta_states.dart';

class TipoContaReducer extends Reducer {
  final TipoContaRepository _repository;

  TipoContaReducer(this._repository) {
    on(() => [salvarTipoConta], _salvarTipoConta);
    on(() => [alterarTipoConta], _alterarTipoConta);
    on(() => [excluirTipoConta], _excluirTipoConta);
    on(() => [consultarTipoConta], _consultarTipoConta);
    on(() => [consultarVariosTipoConta], _consultarVariosTipoConta);
  }

  _salvarTipoConta() async {
    tipoContaDetalhesState.value = TipoContaLoadingState();
    final tipoConta = salvarTipoConta.value;
    try {
      await _repository.salvar(tipoConta);
      tipoContaDetalhesState.value =
          TipoContaSuccessState('Tipo de conta salvo com sucesso');
    } on TipoContaSalvarError catch (e) {
      tipoContaDetalhesState.value = TipoContaFailureState(e.toString());
    }
  }

  _alterarTipoConta() async {
    tipoContaDetalhesState.value = TipoContaLoadingState();
    final tipoConta = alterarTipoConta.value;
    try {
      await _repository.alterar(tipoConta);
      tipoContaDetalhesState.value =
          TipoContaSuccessState('Tipo de conta alterado com sucesso');
    } on TipoContaAlterarError catch (e) {
      tipoContaDetalhesState.value = TipoContaFailureState(e.toString());
    }
  }

  _excluirTipoConta() async {
    tipoContaState.value = TipoContaLoadingState();
    final id = excluirTipoConta.value;
    try {
      await _repository.excluir(id);
      tipoContaState.value =
          TipoContaSuccessState('Tipo de conta excluído com sucesso');
    } on TipoContaExcluirError catch (e) {
      tipoContaState.value = TipoContaFailureState(e.toString());
    }
  }

  _consultarTipoConta() async {
    tipoContaState.value = TipoContaLoadingState();
    final (:id, :desc) = consultarTipoConta.value;
    try {
      final tipoConta = await _repository.consultar(id, desc);
      tipoContaState.value = TipoContaConsultarSuccessState(tipoConta);
      _setFiltros(tipoConta.ativo, tipoConta.descricao.toString());
    } on TipoContaConsultarError catch (e) {
      tipoContaState.value = TipoContaFailureState(e.toString());
    }
  }

  _consultarVariosTipoConta() async {
    tipoContaState.value = TipoContaLoadingState();
    final (:ativos, :desc) = consultarVariosTipoConta.value;
    try {
      final tiposConta = await _repository.consultarVarios();
      tiposConta.removeWhere((e) => e.ativo != ativos);
      if (desc.isNotEmpty) {
        tiposConta.removeWhere(
          (e) => !e.descricao.toString().contains(desc.toUpperCase()),
        );
      }
      tipoContaState.value = TipoContaConsultarVariosSuccessState(tiposConta);
      _setFiltros(ativos, desc);
    } on TipoContaConsultarVariosError catch (e) {
      tipoContaState.value = TipoContaFailureState(e.toString());
    }
  }

  void _setFiltros(bool ativos, String desc) {
    filtroDescricaoTipoConta.value = desc;
    filtroAtivosTipoConta.value = ativos;
    keyDescricaoTipoConta.value = Random().nextInt(1000);
  }

  @override
  void dispose() {
    tipoContaState.value = TipoContaInitialState();
    tipoContaDetalhesState.value = TipoContaInitialState();
    _setFiltros(true, '');
    super.dispose();
  }
}
