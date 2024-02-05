import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/data/caixinha_repository.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/atoms/caixinha_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/entities/caixinha.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/errors/caixinha_errors.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/states/caixinha_states.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/data/categoria_caixinha_repository.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/errors/categoria_caixinha_error.dart';

class CaixinhaReducer extends Reducer {
  final CaixinhaRepository _repository;
  final CategoriaCaixinhaRepository _categoriaRepository;

  CaixinhaReducer(this._repository, this._categoriaRepository) {
    on(() => [salvarCaixinha], _salvarCaixinha);
    on(() => [alterarCaixinha], _alterarCaixinha);
    on(() => [excluirCaixinha], _excluirCaixinha);
    on(() => [consultarCaixinha], _consultarCaixinha);
    on(() => [consultarCaixinhaCategorias], _consultarCaixinhaCategorias);
    on(() => [exportarXLSCreditosCaixinha], _exportarXLSCreditosCaixinha);
    on(() => [exportarXLSDebitosCaixinha], _exportarXLSDebitosCaixinha);
    on(() => [exportarXLSGeralCaixinha], _exportarXLSGeralCaixinha);
  }

  _salvarCaixinha() async {
    caixinhaLancamentoState.value = CaixinhaLoadingState();
    final caixinha = salvarCaixinha.value;
    try {
      await _repository.salvar(caixinha);
      caixinhaLancamentoState.value =
          CaixinhaSuccessState('Lançamento salvo com sucesso');
    } on CaixinhaSalvarError catch (e) {
      caixinhaLancamentoState.value = CaixinhaErrorState(e.toString());
    }
  }

  _alterarCaixinha() async {
    caixinhaLancamentoState.value = CaixinhaLoadingState();
    final caixinha = alterarCaixinha.value;
    try {
      await _repository.alterar(caixinha);
      caixinhaLancamentoState.value =
          CaixinhaSuccessState('Lançamento alterado com sucesso');
    } on CaixinhaAlterarError catch (e) {
      caixinhaLancamentoState.value = CaixinhaErrorState(e.toString());
    }
  }

  _excluirCaixinha() async {
    caixinhaState.value = CaixinhaLoadingState();
    final id = excluirCaixinha.value;
    try {
      await _repository.excluir(id);
      caixinhaState.value =
          CaixinhaExcluirSuccessState('Lançamento excluído com sucesso');
    } on CaixinhaExcluirError catch (e) {
      caixinhaState.value = CaixinhaErrorState(e.toString());
    }
  }

  _consultarCaixinha() async {
    caixinhaState.value = CaixinhaLoadingState();
    caixinhaExportarCreditosState.value = CaixinhaInitialState();
    caixinhaExportarDebitosState.value = CaixinhaInitialState();
    caixinhaExportarGeralState.value = CaixinhaInitialState();
    final filtros = consultarCaixinha.value;
    final validado = filtros.validator();
    if (validado != null) {
      caixinhaState.value = CaixinhaErrorState(validado);
      caixinhaCreditos.value = [];
      caixinhaDebitos.value = [];
      caixinhaSaldo.value = 0;
      caixinhaCreditosTotal.value = 0;
      caixinhaDebitosTotal.value = 0;
      caixinhaDescCategoria.value = '';
      return;
    }
    try {
      final (:creditos, :debitos, :saldo) =
          await _repository.consultar(filtros);
      final categoria =
          await _categoriaRepository.consultar(filtros.idCategoria);
      caixinhaState.value = CaixinhaSuccessState('');
      caixinhaSaldo.value = saldo;
      double creditoTotal = 0;
      double debitoTotal = 0;
      caixinhaDescCategoria.value = categoria.descricao;
      for (var credito in creditos) {
        creditoTotal += credito.valor.value;
        final index = creditos.indexOf(credito);
        creditos[index].setDescCategoria(categoria.descricao);
      }
      for (var debito in debitos) {
        debitoTotal += debito.valor.value;
        final index = debitos.indexOf(debito);
        debitos[index].setDescCategoria(categoria.descricao);
      }
      caixinhaCreditos.value = creditos;
      caixinhaDebitos.value = debitos;
      caixinhaCreditosTotal.value = creditoTotal;
      caixinhaDebitosTotal.value = debitoTotal;
    } on CaixinhaConsultarError catch (e) {
      caixinhaState.value = CaixinhaErrorState(e.toString());
      caixinhaCreditos.value = [];
      caixinhaDebitos.value = [];
      caixinhaSaldo.value = 0;
      caixinhaCreditosTotal.value = 0;
      caixinhaDebitosTotal.value = 0;
      caixinhaDescCategoria.value = '';
    }
  }

  _consultarCaixinhaCategorias() async {
    caixinhaConsultarCategoriaState.value = CaixinhaLoadingState();
    try {
      final categorias = await _categoriaRepository.consultarVarios();
      categorias.removeWhere((ct) => ct.ativo == false);
      caixinhaCategorias.value = categorias;
      caixinhaConsultarCategoriaState.value = CaixinhaSuccessState('');
    } on CategoriaCaixinhaConsultarVariosError catch (e) {
      caixinhaCategorias.value = [];
      caixinhaConsultarCategoriaState.value = CaixinhaErrorState(e.toString());
    }
  }

  _exportarXLSCreditosCaixinha() async {
    caixinhaExportarCreditosState.value = CaixinhaLoadingState();
    final caixinhas = exportarXLSCreditosCaixinha.value;
    try {
      final (:link) = await _repository.exportarXLS(caixinhas);
      caixinhaExportarCreditosState.value = CaixinhaSuccessState(link);
    } on CaixinhaExportarXLSError catch (e) {
      caixinhaExportarCreditosState.value = CaixinhaErrorState(e.toString());
    }
  }

  _exportarXLSDebitosCaixinha() async {
    caixinhaExportarDebitosState.value = CaixinhaLoadingState();
    final caixinhas = exportarXLSDebitosCaixinha.value;
    try {
      final (:link) = await _repository.exportarXLS(caixinhas);
      caixinhaExportarDebitosState.value = CaixinhaSuccessState(link);
    } on CaixinhaExportarXLSError catch (e) {
      caixinhaExportarDebitosState.value = CaixinhaErrorState(e.toString());
    }
  }

  _exportarXLSGeralCaixinha() async {
    caixinhaExportarGeralState.value = CaixinhaLoadingState();
    final (:creditos, :debitos) = exportarXLSGeralCaixinha.value;
    final List<Caixinha> caixinhas = [];
    try {
      caixinhas.addAll(creditos);
      caixinhas.addAll(debitos);
      caixinhas.sort(
        (a, b) => a.data.value!.compareTo(b.data.value!),
      );
      final (:link) = await _repository.exportarXLS(caixinhas);
      caixinhaExportarGeralState.value = CaixinhaSuccessState(link);
    } on CaixinhaExportarXLSError catch (e) {
      caixinhaExportarGeralState.value = CaixinhaErrorState(e.toString());
    }
  }

  _resetCaixinhaStates() {
    caixinhaState.value = CaixinhaInitialState();
    caixinhaLancamentoState.value = CaixinhaInitialState();
    caixinhaExportarCreditosState.value = CaixinhaInitialState();
    caixinhaConsultarCategoriaState.value = CaixinhaInitialState();
    caixinhaExportarDebitosState.value = CaixinhaInitialState();
    caixinhaExportarGeralState.value = CaixinhaInitialState();
    caixinhaSaldo.value = 0;
    caixinhaCreditos.value = [];
    caixinhaDebitos.value = [];
    caixinhaCreditosTotal.value = 0;
    caixinhaDebitosTotal.value = 0;
    caixinhaCategorias.value = [];
    caixinhaDescCategoria.value = '';
  }

  @override
  void dispose() {
    _resetCaixinhaStates();
    super.dispose();
  }
}
