import 'dart:math';

import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/data/centro_custo_repository.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/atoms/centro_custo_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/errors/centro_custo_errors.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/states/centro_custo_states.dart';

class CentroCustoReducer extends Reducer {
  final CentroCustoRepository repository;

  CentroCustoReducer(this.repository) {
    on(() => [centroCustoSalvar], _centroCustoSalvar);
    on(() => [centroCustoAlterar], _centroCustoAlterar);
    on(() => [centroCustoConsultar], _centroCustoConsultar);
    on(() => [centroCustoConsultarVarios], _centroCustoConsultarVarios);
  }

  _centroCustoSalvar() async {
    final centroCusto = centroCustoSalvar.value;
    centroCustoDetalhesState.value = CentroCustoLoadingState();
    try {
      await repository.salvar(centroCusto);
      const msg = 'Centro de custo salvo com sucesso';
      centroCustoDetalhesState.value = CentroCustoSuccessState(msg);
    } on CentroCustoSalvarError catch (e) {
      centroCustoDetalhesState.value = CentroCustoFailureState(e.toString());
    }
  }

  _centroCustoAlterar() async {
    final centroCusto = centroCustoAlterar.value;
    centroCustoDetalhesState.value = CentroCustoLoadingState();
    try {
      await repository.alterar(centroCusto);
      const msg = 'Centro de custo alterado com sucesso';
      centroCustoDetalhesState.value = CentroCustoSuccessState(msg);
    } on CentroCustoAlterarError catch (e) {
      centroCustoDetalhesState.value = CentroCustoFailureState(e.toString());
    }
  }

  _centroCustoConsultar() async {
    final id = centroCustoConsultar.value;
    centroCustoState.value = CentroCustoLoadingState();
    try {
      final centroCusto = await repository.consultar(id);
      centroCustoDescricaoFilter.value = centroCusto.descricao.toString();
      centroCustoAtivoFilter.value = centroCusto.ativo;
      centroCustoDescricaoKey.value = Random().nextInt(1000);
      centroCustoState.value = CentroCustoConsultarSuccessState(centroCusto);
    } on CentroCustoConsultarError catch (e) {
      centroCustoState.value = CentroCustoConsultarFailureState(e.toString());
    }
  }

  _centroCustoConsultarVarios() async {
    final (:ativo, :descricao) = centroCustoConsultarVarios.value;
    centroCustoState.value = CentroCustoLoadingState();
    try {
      final centroCustos = await repository.consultarVarios();
      centroCustos.removeWhere((cc) => cc.ativo != ativo);
      if (descricao != null) {
        centroCustos.removeWhere((cc) => !cc.descricao
            .toString()
            .toLowerCase()
            .contains(descricao.toLowerCase()));
      }
      centroCustoDescricaoFilter.value = descricao;
      centroCustoAtivoFilter.value = ativo;
      centroCustoDescricaoKey.value = Random().nextInt(1000);
      centroCustoState.value =
          CentroCustoConsultarVariosSuccessState(centroCustos);
    } on CentroCustoConsultarVariosError catch (e) {
      centroCustoState.value = CentroCustoConsultarFailureState(e.toString());
    }
  }

  @override
  void dispose() {
    centroCustoDetalhesState.value = CentroCustoInitialState();
    centroCustoState.value = CentroCustoInitialState();
    centroCustoDescricaoFilter.value = null;
    centroCustoDescricaoKey.value = 0;
    centroCustoAtivoFilter.value = true;
    super.dispose();
  }
}
