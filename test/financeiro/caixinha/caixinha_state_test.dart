import 'package:autlog_erp_front/app/financeiro/caixinha/data/caixinha_repository.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/atoms/caixinha_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/entities/caixinha.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/errors/caixinha_errors.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/models/caixinha_consultar_filtros.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/reducers/caixinha_reducer.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/states/caixinha_states.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/data/categoria_caixinha_repository.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/entities/categoria_caixinha.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/errors/categoria_caixinha_error.dart';
import 'package:autlog_erp_front/app/financeiro/value_objects/tipo_caixinha.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockCaixinhaRepository extends Mock implements CaixinhaRepository {}

class MockCategoriaCaixinhaRepository extends Mock
    implements CategoriaCaixinhaRepository {}

void main() {
  dotenv.testLoad(fileInput: '''TEMP_DIR=TEST''');
  final repository = MockCaixinhaRepository();
  final categoriaRepository = MockCategoriaCaixinhaRepository();
  final reducer = CaixinhaReducer(repository, categoriaRepository);

  tearDown(() {
    reset(repository);
    reset(categoriaRepository);
  });

  tearDownAll(() => reducer.dispose());

  group('Caixinha State _salvarCaixinha |', () {
    test('Deve salvar um caixinha', () {
      final caixinha = Caixinha.empty();
      when(() => repository.salvar(caixinha)).thenAnswer((_) async {});
      final state = caixinhaLancamentoState;
      expect(
        state.buffer(2),
        completion([
          isA<CaixinhaLoadingState>(),
          isA<CaixinhaSuccessState>(),
        ]),
      );
      salvarCaixinha.setValue(caixinha);
    });

    test('Não deve salvar um caixinha ao lançar erro', () {
      final caixinha = Caixinha.empty();
      when(
        () => repository.salvar(caixinha),
      ).thenThrow(CaixinhaSalvarError(''));
      final state = caixinhaLancamentoState;
      expect(
        state.buffer(2),
        completion([
          isA<CaixinhaLoadingState>(),
          isA<CaixinhaErrorState>(),
        ]),
      );
      salvarCaixinha.setValue(caixinha);
    });
  });

  group('Caixinha State _alterarCaixinha |', () {
    test('Deve alterar um caixinha', () {
      final caixinha = Caixinha.empty();
      when(() => repository.alterar(caixinha)).thenAnswer((_) async {});
      final state = caixinhaLancamentoState;
      expect(
        state.buffer(2),
        completion([
          isA<CaixinhaLoadingState>(),
          isA<CaixinhaSuccessState>(),
        ]),
      );
      alterarCaixinha.setValue(caixinha);
    });

    test('Não deve alterar um caixinha ao lançar erro', () {
      final caixinha = Caixinha.empty();
      when(
        () => repository.alterar(caixinha),
      ).thenThrow(CaixinhaAlterarError(''));
      final state = caixinhaLancamentoState;
      expect(
        state.buffer(2),
        completion([
          isA<CaixinhaLoadingState>(),
          isA<CaixinhaErrorState>(),
        ]),
      );
      alterarCaixinha.setValue(caixinha);
    });
  });

  group('Caixinha State _excluirCaixinha |', () {
    test('Deve excluir um caixinha', () {
      when(() => repository.excluir(1)).thenAnswer((_) async {});
      final state = caixinhaState;
      expect(
        state.buffer(2),
        completion([
          isA<CaixinhaLoadingState>(),
          isA<CaixinhaExcluirSuccessState>(),
        ]),
      );
      excluirCaixinha.setValue(1);
    });

    test('Não deve excluir um caixinha ao lançar erro', () {
      when(() => repository.excluir(1)).thenThrow(CaixinhaExcluirError(''));
      final state = caixinhaState;
      expect(
        state.buffer(2),
        completion([
          isA<CaixinhaLoadingState>(),
          isA<CaixinhaErrorState>(),
        ]),
      );
      excluirCaixinha.setValue(1);
    });
  });

  group('Caixinha State _consultarCaixinha |', () {
    test('Deve consultar caixinhas', () {
      final caixinha1 = Caixinha.empty();
      caixinha1.setValor('10.50');
      final caixinha2 = Caixinha.empty();
      caixinha2.setValor('11.50');
      final caixinha3 = Caixinha.empty();
      caixinha3.setValor('12.50');
      const saldo = 15.0;
      final creditos = [
        caixinha1,
        caixinha2,
        caixinha3,
      ];
      final debitos = [
        caixinha1,
        caixinha2,
        caixinha3,
      ];
      final filtros = CaixinhaConsultarFiltros(
        idCategoria: 1,
        tipo: TipoCaixinhaValores.geral,
        dataIni: '2024-01-22',
        dataFim: '2024-01-22',
        descricao: '',
      );
      final categorias = CategoriaCaixinha.empty();
      when(
        () => categoriaRepository.consultar(any()),
      ).thenAnswer((_) async => categorias);
      when(
        () => repository.consultar(filtros),
      ).thenAnswer(
          (_) async => (creditos: creditos, debitos: debitos, saldo: saldo));
      final state = caixinhaState;
      expectLater(
        state.buffer(2),
        completion([
          isA<CaixinhaLoadingState>(),
          isA<CaixinhaSuccessState>(),
        ]),
      ).then((_) {
        expect(caixinhaCreditos.value.length, 3);
        expect(caixinhaDebitos.value.length, 3);
        expect(caixinhaSaldo.value, 15.0);
        expect(caixinhaCreditosTotal.value, 34.50);
        expect(caixinhaDebitosTotal.value, 34.50);
      });
      consultarCaixinha.setValue(filtros);
    });

    test('Não deve consultar caixinhas ao lançar erro', () {
      final filtros = CaixinhaConsultarFiltros(
        idCategoria: 1,
        tipo: TipoCaixinhaValores.geral,
        dataIni: '2024-01-22',
        dataFim: '2024-01-22',
        descricao: '',
      );
      when(
        () => repository.consultar(filtros),
      ).thenThrow(CaixinhaConsultarError(''));
      final state = caixinhaState;
      expectLater(
        state.buffer(2),
        completion([
          isA<CaixinhaLoadingState>(),
          isA<CaixinhaErrorState>(),
        ]),
      ).then((_) {
        expect(caixinhaCreditos.value.length, 0);
        expect(caixinhaDebitos.value.length, 0);
        expect(caixinhaSaldo.value, 0);
        expect(caixinhaCreditosTotal.value, 0);
        expect(caixinhaDebitosTotal.value, 0);
      });
      consultarCaixinha.setValue(filtros);
    });

    test('Não deve consultar caixinhas com filtros inválidos', () {
      final filtros = CaixinhaConsultarFiltros.empty();
      final creditos = [Caixinha.empty()];
      final debitos = [Caixinha.empty()];
      when(() => repository.consultar(filtros)).thenAnswer(
        (_) async => (creditos: creditos, debitos: debitos, saldo: 0.0),
      );
      final state = caixinhaState;
      expectLater(
        state.buffer(2),
        completion([
          isA<CaixinhaLoadingState>(),
          isA<CaixinhaErrorState>(),
        ]),
      ).then((_) {
        expect(caixinhaCreditos.value.length, 0);
        expect(caixinhaDebitos.value.length, 0);
        expect(caixinhaSaldo.value, 0);
        expect(caixinhaCreditosTotal.value, 0);
        expect(caixinhaDebitosTotal.value, 0);
      });
      consultarCaixinha.setValue(filtros);
    });
  });

  group('Caixinha State _consultarCaixinhaCategorias |', () {
    test('Deve consultar categorias caixinha somente ativas', () {
      final categoriaFalse = CategoriaCaixinha(
        id: -1,
        descricao: '',
        ativo: false,
      );
      final categorias = [
        CategoriaCaixinha.empty(),
        CategoriaCaixinha.empty(),
        categoriaFalse,
        CategoriaCaixinha.empty(),
      ];
      when(
        () => categoriaRepository.consultarVarios(),
      ).thenAnswer((_) async => categorias);
      final state = caixinhaConsultarCategoriaState;
      expectLater(
        state.buffer(2),
        completion([
          isA<CaixinhaLoadingState>(),
          isA<CaixinhaSuccessState>(),
        ]),
      ).then((_) {
        expect(caixinhaCategorias.value.length, 3);
      });
      consultarCaixinhaCategorias();
    });

    test('Não deve consultar categorias caixinha ao lançar erro', () {
      when(
        () => categoriaRepository.consultarVarios(),
      ).thenThrow(CategoriaCaixinhaConsultarVariosError(''));
      final state = caixinhaConsultarCategoriaState;
      expectLater(
        state.buffer(2),
        completion([
          isA<CaixinhaLoadingState>(),
          isA<CaixinhaErrorState>(),
        ]),
      ).then((_) {
        expect(caixinhaCategorias.value.length, 0);
      });
      consultarCaixinhaCategorias();
    });
  });

  group('Caixinha State _exportarXLSCreditosCaixinha |', () {
    test('Deve exportar um xls de uma lista de caixinhas', () {
      final caixinhas = [
        Caixinha.empty(),
        Caixinha.empty(),
        Caixinha.empty(),
      ];
      when(
        () => repository.exportarXLS(caixinhas),
      ).thenAnswer((_) async => (link: 'link/link'));
      final state = caixinhaExportarCreditosState;
      expect(
        state.buffer(2),
        completion([
          isA<CaixinhaLoadingState>(),
          isA<CaixinhaSuccessState>(),
        ]),
      );
      exportarXLSCreditosCaixinha.setValue(caixinhas);
    });

    test(
      'Não deve exportar um xls de uma lista de caixinhas ao lançar erro',
      () {
        final caixinhas = [
          Caixinha.empty(),
        ];
        when(
          () => repository.exportarXLS(caixinhas),
        ).thenThrow(CaixinhaExportarXLSError(''));
        final state = caixinhaExportarCreditosState;
        expect(
          state.buffer(2),
          completion([
            isA<CaixinhaLoadingState>(),
            isA<CaixinhaErrorState>(),
          ]),
        );
        exportarXLSCreditosCaixinha.setValue(caixinhas);
      },
    );
  });

  group('Caixinha State _exportarXLSDebitosCaixinha |', () {
    test('Deve exportar um xls de uma lista de caixinhas', () {
      final caixinhas = [
        Caixinha.empty(),
        Caixinha.empty(),
        Caixinha.empty(),
      ];
      when(
        () => repository.exportarXLS(caixinhas),
      ).thenAnswer((_) async => (link: 'link/link'));
      final state = caixinhaExportarDebitosState;
      expect(
        state.buffer(2),
        completion([
          isA<CaixinhaLoadingState>(),
          isA<CaixinhaSuccessState>(),
        ]),
      );
      exportarXLSDebitosCaixinha.setValue(caixinhas);
    });

    test(
      'Não deve exportar um xls de uma lista de caixinhas ao lançar erro',
      () {
        final caixinhas = [
          Caixinha.empty(),
        ];
        when(
          () => repository.exportarXLS(caixinhas),
        ).thenThrow(CaixinhaExportarXLSError(''));
        final state = caixinhaExportarDebitosState;
        expect(
          state.buffer(2),
          completion([
            isA<CaixinhaLoadingState>(),
            isA<CaixinhaErrorState>(),
          ]),
        );
        exportarXLSDebitosCaixinha.setValue(caixinhas);
      },
    );
  });

  group('Caixinha State _exportarXLSGeralCaixinha', () {
    test(
      'Deve exportar um xls de uma lista de caixinhas',
      () {
        final caixinhas = [
          Caixinha(
            id: 1,
            descricao: 'teste1',
            valor: 1.5,
            tipo: TipoCaixinhaValores.credito,
            data: '2024-01-01',
            idCategoria: 1,
            descCategoria: 'teste1',
          ),
          Caixinha(
            id: 1,
            descricao: 'teste2',
            valor: 1.5,
            tipo: TipoCaixinhaValores.credito,
            data: '2024-01-03',
            idCategoria: 1,
            descCategoria: 'teste1',
          ),
          Caixinha(
            id: 1,
            descricao: 'teste3',
            valor: 1.5,
            tipo: TipoCaixinhaValores.debito,
            data: '2024-01-02',
            idCategoria: 1,
            descCategoria: 'teste1',
          ),
          Caixinha(
            id: 1,
            descricao: 'teste4',
            valor: 1.5,
            tipo: TipoCaixinhaValores.debito,
            data: '2024-01-04',
            idCategoria: 1,
            descCategoria: 'teste1',
          ),
        ];
        when(
          () => repository.exportarXLS(any()),
        ).thenAnswer((_) async => (link: 'link/link'));
        final state = caixinhaExportarGeralState;
        expect(
          state.buffer(2),
          completion([
            isA<CaixinhaLoadingState>(),
            isA<CaixinhaSuccessState>(),
          ]),
        );
        exportarXLSGeralCaixinha
            .setValue((creditos: caixinhas, debitos: caixinhas));
      },
    );

    test(
      'Não deve exportar um xls de uma lista de caixinhas ao lançar erro',
      () {
        when(
          () => repository.exportarXLS(any()),
        ).thenThrow(CaixinhaExportarXLSError(''));
        final state = caixinhaExportarGeralState;
        expect(
          state.buffer(2),
          completion([
            isA<CaixinhaLoadingState>(),
            isA<CaixinhaErrorState>(),
          ]),
        );
        final caixinhas = [
          Caixinha(
            id: 1,
            descricao: 'teste2',
            valor: 1.5,
            tipo: TipoCaixinhaValores.credito,
            data: '2024-01-03',
            idCategoria: 1,
            descCategoria: 'teste1',
          ),
          Caixinha(
            id: 1,
            descricao: 'teste3',
            valor: 1.5,
            tipo: TipoCaixinhaValores.debito,
            data: '2024-01-02',
            idCategoria: 1,
            descCategoria: 'teste1',
          ),
        ];
        exportarXLSGeralCaixinha
            .setValue((creditos: caixinhas, debitos: caixinhas));
      },
    );
  });
}
