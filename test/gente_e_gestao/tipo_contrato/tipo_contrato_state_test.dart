import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/data/tipo_contrato_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/atoms/tipo_contrato_atoms.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/entities/tipo_contrato.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/errors/tipo_contrato_errors.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/reducers/tipo_contrato_reducer.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/states/tipo_contrato_states.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockTipoContratoRepository extends Mock
    implements TipoContratoRepository {}

void main() {
  final repository = MockTipoContratoRepository();
  final reducer = TipoContratoReducer(repository);
  tearDown(() => reset(repository));
  tearDownAll(() => reducer.dispose());

  group('TipoContrato State _salvarTipoContrato |', () {
    test('Deve salvar um tipo de contrato', () {
      final tipoContrato = TipoContrato.empty();
      when(() => repository.salvar(tipoContrato)).thenAnswer((_) async => {});
      final state = tipoContratoDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<TipoContratoLoadingState>(),
          isA<TipoContratoSuccessState>(),
        ]),
      );
      salvarTipoContrato.setValue(tipoContrato);
    });

    test('Não deve salvar um tipo de contrato com erro no repository', () {
      final tipoContrato = TipoContrato.empty();
      when(
        () => repository.salvar(tipoContrato),
      ).thenThrow(TipoContratoSalvarError(''));
      final state = tipoContratoDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<TipoContratoLoadingState>(),
          isA<TipoContratoFailureState>(),
        ]),
      );
      salvarTipoContrato.setValue(tipoContrato);
    });
  });

  group('TipoContrato State _alterarTipoContrato |', () {
    test('Deve alterar um tipo de contrato', () {
      final tipoContrato = TipoContrato.empty();
      when(() => repository.alterar(tipoContrato)).thenAnswer((_) async => {});
      final state = tipoContratoDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<TipoContratoLoadingState>(),
          isA<TipoContratoSuccessState>(),
        ]),
      );
      alterarTipoContrato.setValue(tipoContrato);
    });

    test('Não deve alterar um tipo de contrato com erro no repository', () {
      final tipoContrato = TipoContrato.empty();
      when(
        () => repository.alterar(tipoContrato),
      ).thenThrow(TipoContratoaAlterarError(''));
      final state = tipoContratoDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<TipoContratoLoadingState>(),
          isA<TipoContratoFailureState>(),
        ]),
      );
      alterarTipoContrato.setValue(tipoContrato);
    });
  });

  group('TipoContrato State _excluirTipoContrato |', () {
    test('Deve excluir um tipo de contrato', () {
      const id = 1;
      when(() => repository.excluir(id)).thenAnswer((_) async => {});
      final state = tipoContratoState;
      expect(
        state.buffer(2),
        completion([
          isA<TipoContratoLoadingState>(),
          isA<TipoContratoSuccessState>(),
        ]),
      );
      excluirTipoContrato.setValue(id);
    });

    test('Não deve excluir um tipo de contrato com erro no repository', () {
      const id = 1;
      when(
        () => repository.excluir(id),
      ).thenThrow(TipoContratoaExcluirError(''));
      final state = tipoContratoState;
      expect(
        state.buffer(2),
        completion([
          isA<TipoContratoLoadingState>(),
          isA<TipoContratoFailureState>(),
        ]),
      );
      excluirTipoContrato.setValue(id);
    });
  });

  group('TipoContrato State _consultarTipoContrato |', () {
    test('Deve consultar um tipo de contrato', () {
      final tipoContrato = TipoContrato.empty();
      const id = 1;
      const desc = '';
      when(
        () => repository.consultar(id, desc),
      ).thenAnswer((_) async => tipoContrato);
      final state = tipoContratoState;
      expect(
        state.buffer(2),
        completion([
          isA<TipoContratoLoadingState>(),
          isA<TipoContratoConsultarSuccessState>(),
        ]),
      );
      consultarTipoContrato.setValue((id: id, desc: desc));
    });

    test('Não deve consultar um tipo de contrato com erro no repository', () {
      const id = 1;
      const desc = '';
      when(
        () => repository.consultar(id, desc),
      ).thenThrow(TipoContratoConsultarError(''));
      final state = tipoContratoState;
      expect(
        state.buffer(2),
        completion([
          isA<TipoContratoLoadingState>(),
          isA<TipoContratoFailureState>(),
        ]),
      );
      consultarTipoContrato.setValue((id: id, desc: desc));
    });
  });

  group('TipoContrato State _consultarVariosTipoContrato |', () {
    late List<TipoContrato> tipoContratoList;
    setUp(
      () => tipoContratoList = [
        TipoContrato(id: 1, descricao: 'teste1', ativo: true),
        TipoContrato(id: 2, descricao: 'teste2', ativo: true),
        TipoContrato(id: 3, descricao: 'teste3', ativo: false),
      ],
    );
    test('Deve consultar vários tipo de contrato somente ativos', () {
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => tipoContratoList);
      final state = tipoContratoState;
      expectLater(
        state.buffer(2),
        completion([
          isA<TipoContratoLoadingState>(),
          isA<TipoContratoConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final newState = tipoContratoState.value;
        if (newState is TipoContratoConsultarVariosSuccessState) {
          final tcList = newState.tipoContratoList;
          expect(tcList.length, 2);
        }
      });
      consultarVariosTipoContrato.setValue((ativos: true, desc: ''));
    });

    test('Deve consultar vários tipo de contrato somente inativos', () {
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => tipoContratoList);
      final state = tipoContratoState;
      expectLater(
        state.buffer(2),
        completion([
          isA<TipoContratoLoadingState>(),
          isA<TipoContratoConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final newState = tipoContratoState.value;
        if (newState is TipoContratoConsultarVariosSuccessState) {
          final tcList = newState.tipoContratoList;
          expect(tcList.length, 1);
        }
      });
      consultarVariosTipoContrato.setValue((ativos: false, desc: ''));
    });

    test('Deve consultar vários tipo de contrato por descrição', () {
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => tipoContratoList);
      final state = tipoContratoState;
      expectLater(
        state.buffer(2),
        completion([
          isA<TipoContratoLoadingState>(),
          isA<TipoContratoConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final newState = tipoContratoState.value;
        if (newState is TipoContratoConsultarVariosSuccessState) {
          final tcList = newState.tipoContratoList;
          expect(tcList.length, 1);
        }
      });
      consultarVariosTipoContrato.setValue((ativos: true, desc: 'teste2'));
    });

    test(
      'Não deve consultar vários tipo de contrato com erro no repository',
      () {
        when(
          () => repository.consultarVarios(),
        ).thenThrow(TipoContratoConsultarVariosError(''));
        final state = tipoContratoState;
        expectLater(
          state.buffer(2),
          completion([
            isA<TipoContratoLoadingState>(),
            isA<TipoContratoFailureState>(),
          ]),
        );
        consultarVariosTipoContrato.setValue((ativos: true, desc: ''));
      },
    );
  });
}
