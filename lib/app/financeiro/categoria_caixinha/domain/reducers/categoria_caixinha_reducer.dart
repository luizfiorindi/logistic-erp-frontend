import 'dart:math';
import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/data/categoria_caixinha_repository.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/atoms/categoria_caixinha_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/errors/categoria_caixinha_error.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/states/categoria_caixinha_states.dart';

class CategoriaCaixinhaReducer extends Reducer {
  final CategoriaCaixinhaRepository _repository;

  CategoriaCaixinhaReducer(this._repository) {
    on(() => [salvarCategoriaCaixinha], _salvarCategoriaCaixinha);
    on(() => [alterarCategoriaCaixinha], _alterarCategoriaCaixinha);
    on(() => [consultarCategoriaCaixinha], _consultarCategoriaCaixinha);
    on(
      () => [consultarVariosCategoriaCaixinha],
      _consultarVariosCategoriaCaixinha,
    );
  }

  _salvarCategoriaCaixinha() async {
    categoriaCaixinhaDetalhesState.value = CategoriaCaixinhaLoadingState();
    final categoria = salvarCategoriaCaixinha.value;
    try {
      await _repository.salvar(categoria);
      categoriaCaixinhaDetalhesState.value =
          CategoriaCaixinhaSuccessState('Categoria salva com sucesso');
    } on CategoriaCaixinhaSalvarError catch (e) {
      categoriaCaixinhaDetalhesState.value =
          CategoriaCaixinhaErrorState(e.toString());
    }
  }

  _alterarCategoriaCaixinha() async {
    categoriaCaixinhaDetalhesState.value = CategoriaCaixinhaLoadingState();
    final categoria = alterarCategoriaCaixinha.value;
    try {
      await _repository.alterar(categoria);
      categoriaCaixinhaDetalhesState.value =
          CategoriaCaixinhaSuccessState('Categoria alterada com sucesso');
    } on CategoriaCaixinhaAlterarError catch (e) {
      categoriaCaixinhaDetalhesState.value =
          CategoriaCaixinhaErrorState(e.toString());
    }
  }

  _consultarCategoriaCaixinha() async {
    categoriaCaixinhaState.value = CategoriaCaixinhaLoadingState();
    final id = consultarCategoriaCaixinha.value;
    try {
      final categoria = await _repository.consultar(id);
      descFilterCategoriaCaixinha.value = categoria.descricao;
      ativoFilterCategoriaCaixinha.value = categoria.ativo;
      descKeyCategoriaCaixinha.value = Random().nextInt(1000);
      categoriaCaixinhaState.value =
          CategoriaCaixinhaConsultarSuccessState(categoria);
    } on CategoriaCaixinhaConsultarError catch (e) {
      categoriaCaixinhaState.value =
          CategoriaCaixinhaConsultarErrorState(e.toString());
    }
  }

  _consultarVariosCategoriaCaixinha() async {
    categoriaCaixinhaState.value = CategoriaCaixinhaLoadingState();
    final (:desc, :ativo) = consultarVariosCategoriaCaixinha.value;
    try {
      final categorias = await _repository.consultarVarios();
      categorias.removeWhere((ct) => ct.ativo != ativo);
      if (desc.isNotEmpty) {
        categorias.removeWhere(
            (ct) => !ct.descricao.toUpperCase().contains(desc.toUpperCase()));
      }
      descFilterCategoriaCaixinha.value = desc;
      ativoFilterCategoriaCaixinha.value = ativo;
      descKeyCategoriaCaixinha.value = Random().nextInt(1000);
      categoriaCaixinhaState.value =
          CategoriaCaixinhaConsultarVariosSuccessState(categorias);
    } on CategoriaCaixinhaConsultarVariosError catch (e) {
      categoriaCaixinhaState.value =
          CategoriaCaixinhaConsultarErrorState(e.toString());
    }
  }

  @override
  void dispose() {
    categoriaCaixinhaDetalhesState.value = CategoriaCaixinhaInitialState();
    categoriaCaixinhaState.value = CategoriaCaixinhaInitialState();
    descFilterCategoriaCaixinha.value = null;
    ativoFilterCategoriaCaixinha.value = true;
    descKeyCategoriaCaixinha.value = 0;
    super.dispose();
  }
}
