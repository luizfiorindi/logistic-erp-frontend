import 'dart:math';

import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/data/tipo_salario_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/atoms/tipo_salario_atoms.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/errors/tipo_salario_errors.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/states/tipo_salario_states.dart';

class TipoSalarioReducer extends Reducer {
  final TipoSalarioRepository _repository;

  TipoSalarioReducer(this._repository) {
    on(() => [salvarTipoSalario], _salvarTipoSalario);
    on(() => [alterarTipoSalario], _alterarTipoSalario);
    on(() => [excluirTipoSalario], _excluirTipoSalario);
    on(() => [consultarTipoSalario], _consultarTipoSalario);
    on(() => [consultarVariosTipoSalario], _consultarVariosTipoSalario);
  }

  _salvarTipoSalario() async {
    tipoSalarioDetalhesState.value = TipoSalarioLoadingState();
    final tipoSalario = salvarTipoSalario.value;
    try {
      await _repository.salvar(tipoSalario);
      tipoSalarioDetalhesState.value =
          TipoSalarioSuccessState('Tipo de salário salvo com sucesso');
    } on TipoSalarioSalvarError catch (e) {
      tipoSalarioDetalhesState.value = TipoSalarioFailureState(e.toString());
    }
  }

  _alterarTipoSalario() async {
    tipoSalarioDetalhesState.value = TipoSalarioLoadingState();
    final tipoSalario = alterarTipoSalario.value;
    try {
      await _repository.alterar(tipoSalario);
      tipoSalarioDetalhesState.value =
          TipoSalarioSuccessState('Tipo de salário alterado com sucesso');
    } on TipoSalarioAlterarError catch (e) {
      tipoSalarioDetalhesState.value = TipoSalarioFailureState(e.toString());
    }
  }

  _excluirTipoSalario() async {
    tipoSalarioState.value = TipoSalarioLoadingState();
    final id = excluirTipoSalario.value;
    try {
      await _repository.excluir(id);
      tipoSalarioState.value =
          TipoSalarioSuccessState('Tipo de salário excluído com sucesso');
    } on TipoSalarioExcluirError catch (e) {
      tipoSalarioState.value = TipoSalarioFailureState(e.toString());
    }
  }

  _consultarTipoSalario() async {
    tipoSalarioState.value = TipoSalarioLoadingState();
    final (:id, :desc) = consultarTipoSalario.value;
    try {
      final tipoSalario = await _repository.consultar(id, desc);
      tipoSalarioState.value = TipoSalarioConsultarSuccessState(tipoSalario);
      _setFiltros(tipoSalario.ativo, tipoSalario.descricao.toString());
    } on TipoSalarioConsultarError catch (e) {
      tipoSalarioState.value = TipoSalarioFailureState(e.toString());
    }
  }

  _consultarVariosTipoSalario() async {
    tipoSalarioState.value = TipoSalarioLoadingState();
    final (:ativos, :desc) = consultarVariosTipoSalario.value;
    try {
      final tipoSalarioList = await _repository.consultarVarios();
      tipoSalarioList.removeWhere((e) => e.ativo != ativos);
      if (desc != null && desc.isNotEmpty) {
        tipoSalarioList.removeWhere(
            (e) => !e.descricao.toString().contains(desc.toUpperCase()));
      }
      tipoSalarioState.value =
          TipoSalarioConsultarVariosSuccessState(tipoSalarioList);
      _setFiltros(ativos, desc);
    } on TipoSalarioConsultarVariosError catch (e) {
      tipoSalarioState.value = TipoSalarioFailureState(e.toString());
    }
  }

  _setFiltros(bool ativos, String? desc) {
    descFiltroTipoSalario.value = desc;
    ativoFiltroTipoSalario.value = ativos;
    keyDescFiltroTipoSalario.value = Random().nextInt(1000);
  }

  @override
  void dispose() {
    tipoSalarioState.value = TipoSalarioInitialState();
    tipoSalarioDetalhesState.value = TipoSalarioInitialState();
    _setFiltros(true, '');
    super.dispose();
  }
}
