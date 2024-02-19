import 'dart:math';
import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/data/genero_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/atoms/genero_atoms.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/errors/genero_errors.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/states/genero_states.dart';

class GeneroReducer extends Reducer {
  final GeneroRepository _repository;

  GeneroReducer(this._repository) {
    on(() => [salvarGenero], _salvarGenero);
    on(() => [alterarGenero], _alterarGenero);
    on(() => [excluirGenero], _excluirGenero);
    on(() => [consultarGenero], _consultarGenero);
    on(() => [consultarVariosGenero], _consultarVariosGenero);
  }

  _salvarGenero() async {
    generoDetalhesState.value = GeneroLoadingState();
    final genero = salvarGenero.value;
    try {
      await _repository.salvar(genero);
      generoDetalhesState.value =
          GeneroSuccessState('Gênero salvo com sucesso');
    } on GeneroSalvarError catch (e) {
      generoDetalhesState.value = GeneroFailureState(e.toString());
    }
  }

  _alterarGenero() async {
    generoDetalhesState.value = GeneroLoadingState();
    final genero = alterarGenero.value;
    try {
      await _repository.alterar(genero);
      generoDetalhesState.value =
          GeneroSuccessState('Gênero alterado com sucesso');
    } on GeneroAlterarError catch (e) {
      generoDetalhesState.value = GeneroFailureState(e.toString());
    }
  }

  _excluirGenero() async {
    generoState.value = GeneroLoadingState();
    final id = excluirGenero.value;
    try {
      await _repository.excluir(id);
      generoState.value = GeneroSuccessState('Gênero excluído com sucesso');
    } on GeneroExcluirError catch (e) {
      generoState.value = GeneroFailureState(e.toString());
    }
  }

  _consultarGenero() async {
    generoState.value = GeneroLoadingState();
    final (:id, :desc) = consultarGenero.value;
    try {
      final genero = await _repository.consultar(id, desc);
      generoState.value = GeneroConsultarSuccessState(genero);
      _setFiltros(genero.descricao.toString(), genero.ativo);
    } on GeneroConsultarError catch (e) {
      generoState.value = GeneroFailureState(e.toString());
    }
  }

  _consultarVariosGenero() async {
    generoState.value = GeneroLoadingState();
    final (:ativos, :desc) = consultarVariosGenero.value;
    try {
      final generos = await _repository.consultarVarios();
      generos.removeWhere((e) => e.ativo != ativos);
      if (desc.isNotEmpty) {
        generos.removeWhere(
            (e) => !e.descricao.toString().contains(desc.toUpperCase()));
      }
      generoState.value = GeneroConsultarVariosSuccessState(generos);
      _setFiltros(desc, ativos);
    } on GeneroConsultarVariosError catch (e) {
      generoState.value = GeneroFailureState(e.toString());
    }
  }

  void _setFiltros(String? desc, bool ativos) {
    filtroDescGenero.value = desc;
    filtroAtivoGenero.value = ativos;
    descKeyGenero.value = Random().nextInt(1000);
  }

  @override
  void dispose() {
    generoState.value = GeneroInitialState();
    generoDetalhesState.value = GeneroInitialState();
    _setFiltros(null, true);
    super.dispose();
  }
}
