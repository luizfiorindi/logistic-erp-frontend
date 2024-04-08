import 'dart:math';

import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/data/tipo_contrato_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/atoms/tipo_contrato_atoms.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/errors/tipo_contrato_errors.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/states/tipo_contrato_states.dart';

class TipoContratoReducer extends Reducer {
  final TipoContratoRepository _repository;

  TipoContratoReducer(this._repository) {
    on(() => [salvarTipoContrato], _salvarTipoContrato);
    on(() => [alterarTipoContrato], _alterarTipoContrato);
    on(() => [excluirTipoContrato], _excluirTipoContrato);
    on(() => [consultarTipoContrato], _consultarTipoContrato);
    on(() => [consultarVariosTipoContrato], _consultarVariosTipoContrato);
  }

  _salvarTipoContrato() async {
    tipoContratoDetalhesState.value = TipoContratoLoadingState();
    final tipoContrato = salvarTipoContrato.value;
    try {
      await _repository.salvar(tipoContrato);
      tipoContratoDetalhesState.value =
          TipoContratoSuccessState('Tipo de contrato salvo com sucesso');
    } on TipoContratoSalvarError catch (e) {
      tipoContratoDetalhesState.value = TipoContratoFailureState(e.toString());
    }
  }

  _alterarTipoContrato() async {
    tipoContratoDetalhesState.value = TipoContratoLoadingState();
    final tipoContrato = alterarTipoContrato.value;
    try {
      await _repository.alterar(tipoContrato);
      tipoContratoDetalhesState.value =
          TipoContratoSuccessState('Tipo de contrato alterado com sucesso');
    } on TipoContratoaAlterarError catch (e) {
      tipoContratoDetalhesState.value = TipoContratoFailureState(e.toString());
    }
  }

  _excluirTipoContrato() async {
    tipoContratoState.value = TipoContratoLoadingState();
    final id = excluirTipoContrato.value;
    try {
      await _repository.excluir(id);
      tipoContratoState.value =
          TipoContratoSuccessState('Tipo de contrato excluído com sucesso');
    } on TipoContratoaExcluirError catch (e) {
      tipoContratoState.value = TipoContratoFailureState(e.toString());
    }
  }

  _consultarTipoContrato() async {
    tipoContratoState.value = TipoContratoLoadingState();
    final (:desc, :id) = consultarTipoContrato.value;
    try {
      final tipoContrato = await _repository.consultar(id, desc);
      tipoContratoState.value = TipoContratoConsultarSuccessState(tipoContrato);
      _setFiltros(tipoContrato.ativo, tipoContrato.descricao.toString());
    } on TipoContratoConsultarError catch (e) {
      tipoContratoState.value = TipoContratoFailureState(e.toString());
    }
  }

  _consultarVariosTipoContrato() async {
    tipoContratoState.value = TipoContratoLoadingState();
    final (:ativos, :desc) = consultarVariosTipoContrato.value;
    try {
      final tipoContratoList = await _repository.consultarVarios();
      tipoContratoList.removeWhere((e) => e.ativo != ativos);
      if (desc.isNotEmpty) {
        tipoContratoList.removeWhere(
            (e) => !e.descricao.toString().contains(desc.toUpperCase()));
      }
      tipoContratoState.value =
          TipoContratoConsultarVariosSuccessState(tipoContratoList);
      _setFiltros(ativos, desc);
    } on TipoContratoConsultarVariosError catch (e) {
      tipoContratoState.value = TipoContratoFailureState(e.toString());
    }
  }

  void _setFiltros(bool ativos, String desc) {
    descFiltroTipoContrato.value = desc;
    ativosFitroTipoContrato.value = ativos;
    keyDescTipoContrato.value = Random().nextInt(1000);
  }

  @override
  void dispose() {
    tipoContratoState.value = TipoContratoInitialState();
    tipoContratoDetalhesState.value = TipoContratoInitialState();
    _setFiltros(true, '');
    super.dispose();
  }
}
