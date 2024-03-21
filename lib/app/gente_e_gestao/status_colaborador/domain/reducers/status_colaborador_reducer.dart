import 'dart:math';
import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/data/status_colaborador_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/atoms/status_colaborador_atoms.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/errors/status_colaborador_errors.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/states/status_colaborador_states.dart';

class StatusColaboradorReducer extends Reducer {
  final StatusColaboradorRepository _repository;

  StatusColaboradorReducer(this._repository) {
    on(() => [salvarStatusColaborador], _salvarStatusColaborador);
    on(() => [alterarStatusColaborador], _alterarStatusColaborador);
    on(() => [excluirStatusColaborador], _excluirStatusColaborador);
    on(() => [consultarStatusColaborador], _consultarStatusColaborador);
    on(
      () => [consultarVariosStatusColaborador],
      _consultarVariosStatusColaborador,
    );
  }

  _salvarStatusColaborador() async {
    statusColaboradorDetalhesState.value = StatusColaboradorLoadingState();
    final statusColaborador = salvarStatusColaborador.value;
    try {
      await _repository.salvar(statusColaborador);
      statusColaboradorDetalhesState.value =
          StatusColaboradorSuccessState('Status colaborador salvo com sucesso');
    } on StatusColaboradorSalvarError catch (e) {
      statusColaboradorDetalhesState.value =
          StatusColaboradorFailureState(e.toString());
    }
  }

  _alterarStatusColaborador() async {
    statusColaboradorDetalhesState.value = StatusColaboradorLoadingState();
    final statusColaborador = alterarStatusColaborador.value;
    try {
      await _repository.alterar(statusColaborador);
      statusColaboradorDetalhesState.value = StatusColaboradorSuccessState(
          'Status Colaborador alterado com sucesso');
    } on StatusColaboradorAlterarError catch (e) {
      statusColaboradorDetalhesState.value =
          StatusColaboradorFailureState(e.toString());
    }
  }

  _excluirStatusColaborador() async {
    statusColaboradorState.value = StatusColaboradorLoadingState();
    final id = excluirStatusColaborador.value;
    try {
      await _repository.excluir(id);
      statusColaboradorState.value = StatusColaboradorSuccessState(
          'Status Colaborador excluído com sucesso');
    } on StatusColaboradorExcluirError catch (e) {
      statusColaboradorState.value =
          StatusColaboradorFailureState(e.toString());
    }
  }

  _consultarStatusColaborador() async {
    statusColaboradorState.value = StatusColaboradorLoadingState();
    final (:id, :desc) = consultarStatusColaborador.value;
    try {
      final statusColaborador = await _repository.consultar(id, desc);
      statusColaboradorState.value =
          StatusColaboradorConsultarSuccessState(statusColaborador);
      _setFiltros(
          statusColaborador.ativo, statusColaborador.descricao.toString());
    } on StatusColaboradorConsultarError catch (e) {
      statusColaboradorState.value =
          StatusColaboradorFailureState(e.toString());
    }
  }

  _consultarVariosStatusColaborador() async {
    statusColaboradorState.value = StatusColaboradorLoadingState();
    final (:ativos, :desc) = consultarVariosStatusColaborador.value;
    try {
      final statusColaboradorList = await _repository.consultarVarios();
      statusColaboradorList.removeWhere((e) => e.ativo != ativos);
      if (desc.isNotEmpty) {
        statusColaboradorList.removeWhere((e) =>
            !e.descricao.toString().toLowerCase().contains(desc.toLowerCase()));
      }
      statusColaboradorState.value =
          StatusColaboradorConsultarVariosSuccessState(statusColaboradorList);
      _setFiltros(ativos, desc);
    } on StatusColaboradorConsultarVariosError catch (e) {
      statusColaboradorState.value =
          StatusColaboradorFailureState(e.toString());
    }
  }

  void _setFiltros(bool ativos, String desc) {
    descricaoFiltroStatusColaborador.value = desc;
    ativoFiltroStatusColaborador.value = ativos;
    keyDescricaoStatusColaborador.value = Random().nextInt(1000);
  }

  @override
  void dispose() {
    statusColaboradorState.value = StatusColaboradorInitialState();
    statusColaboradorDetalhesState.value = StatusColaboradorInitialState();
    _setFiltros(true, '');
    super.dispose();
  }
}
