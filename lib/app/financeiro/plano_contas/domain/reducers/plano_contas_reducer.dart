import 'dart:math';

import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/data/centro_custo_repository.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/errors/centro_custo_errors.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/data/plano_contas_repository.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/atoms/plano_contas_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/errors/plano_contas_errors.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/states/plano_contas_states.dart';

class PlanoContasReducer extends Reducer {
  final PlanoContasRepository repository;
  final CentroCustoRepository ccRepository;

  PlanoContasReducer(this.repository, this.ccRepository) {
    on(() => [planoContasSalvar], _planoContasSalvar);
    on(() => [planoContasAlterar], _planoContasAlterar);
    on(() => [planoContasConsultar], _planoContasConsultar);
    on(() => [planoContasConsultarVarios], _planoContasConsultarVarios);
    on(() => [planoContasConsultarCentrosCustos],
        _planoContasConsultarCentrosCustos);
  }

  _planoContasSalvar() async {
    final planoContas = planoContasSalvar.value;
    planoContasDetalhesState.value = PlanoContasLoadingState();
    try {
      await repository.salvar(planoContas);
      const msg = 'Plano de contas salvo com sucesso';
      planoContasDetalhesState.value = PlanoContasSuccessState(msg);
    } on PlanoContasSalvarError catch (e) {
      planoContasDetalhesState.value = PlanoContasFailureState(e.toString());
    }
  }

  _planoContasAlterar() async {
    final planoContas = planoContasAlterar.value;
    planoContasDetalhesState.value = PlanoContasLoadingState();
    try {
      await repository.alterar(planoContas);
      const msg = 'Plano de contas alterado com sucesso';
      planoContasDetalhesState.value = PlanoContasSuccessState(msg);
    } on PlanoContasAlterarError catch (e) {
      planoContasDetalhesState.value = PlanoContasFailureState(e.toString());
    }
  }

  _planoContasConsultar() async {
    final id = planoContasConsultar.value;
    planoContasState.value = PlanoContasLoadingState();
    try {
      final planoContas = await repository.consultar(id);
      planoContasState.value = PlanoContasConsultarSuccessState(planoContas);
      planoContasDescricaoFilter.value = planoContas.descricao.toString();
      planoContasAtivosFilter.value = planoContas.ativo;
      planoContasDescricaoKey.value = Random().nextInt(1000);
    } on PlanoContasConsultarError catch (e) {
      planoContasState.value = PlanoContasConsultarFailureState(e.toString());
    }
  }

  _planoContasConsultarVarios() async {
    final (:descricao, :ativos) = planoContasConsultarVarios.value;
    planoContasState.value = PlanoContasLoadingState();
    try {
      final planosContas = await repository.consultarVarios();
      planosContas.removeWhere((pl) => pl.ativo != ativos);
      if (descricao != null) {
        planosContas.removeWhere((pl) => !pl.descricao
            .toString()
            .toLowerCase()
            .contains(descricao.toLowerCase()));
      }
      planoContasState.value =
          PlanoContasConsultarVariosSuccessState(planosContas);
      planoContasDescricaoFilter.value = descricao;
      planoContasAtivosFilter.value = ativos;
      planoContasDescricaoKey.value = Random().nextInt(1000);
    } on PlanoContasConsultarVariosError catch (e) {
      planoContasState.value = PlanoContasConsultarFailureState(e.toString());
    }
  }

  _planoContasConsultarCentrosCustos() async {
    planoContasDetalhesState.value = PlanoContasLoadingState();
    try {
      final centrosCustos = await ccRepository.consultarVarios();
      planoContasDetalhesState.value = PlanoContasInitialState();
      centrosCustos.removeWhere((cc) => cc.ativo == false);
      planoContasCentroCustos.value = centrosCustos;
    } on CentroCustoConsultarVariosError catch (e) {
      planoContasCentroCustos.value = [];
      planoContasDetalhesState.value =
          PlanoContasConsultarCentroCustoFailureState(e.toString());
    }
  }

  @override
  void dispose() {
    planoContasState.value = PlanoContasInitialState();
    planoContasDetalhesState.value = PlanoContasInitialState();
    planoContasDescricaoFilter.value = null;
    planoContasAtivosFilter.value = true;
    planoContasDescricaoKey.value = 0;
    planoContasCentroCustos.value = [];
    super.dispose();
  }
}
