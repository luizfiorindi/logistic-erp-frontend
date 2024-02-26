import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/data/tipo_conta_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/atoms/tipo_conta_atoms.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/entities/tipo_conta.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/errors/tipo_conta_errors.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/reducers/tipo_conta_reducer.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/states/tipo_conta_states.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockTipoContaRepository extends Mock implements TipoContaRepository {}

void main() {
  final repository = MockTipoContaRepository();
  final reducer = TipoContaReducer(repository);
  tearDown(() => reset(repository));
  tearDownAll(() => reducer.dispose());

  group('TipoConta State _salvarTipoConta |', () {
    test('Deve salvar um tipo de conta', () {
      final tipoConta = TipoConta.empty();
      when(() => repository.salvar(tipoConta)).thenAnswer((_) async => {});
      final state = tipoContaDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<TipoContaLoadingState>(),
          isA<TipoContaSuccessState>(),
        ]),
      );
      salvarTipoConta.setValue(tipoConta);
    });

    test('Não deve salvar um tipo de conta para erro do repository', () {
      final tipoConta = TipoConta.empty();
      when(
        () => repository.salvar(tipoConta),
      ).thenThrow(TipoContaSalvarError(''));
      final state = tipoContaDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<TipoContaLoadingState>(),
          isA<TipoContaFailureState>(),
        ]),
      );
      salvarTipoConta.setValue(tipoConta);
    });
  });

  group('TipoConta State _alterarTipoConta |', () {
    test('Deve alterar um tipo de conta', () {
      final tipoConta = TipoConta.empty();
      when(() => repository.alterar(tipoConta)).thenAnswer((_) async => {});
      final state = tipoContaDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<TipoContaLoadingState>(),
          isA<TipoContaSuccessState>(),
        ]),
      );
      alterarTipoConta.setValue(tipoConta);
    });

    test('Não deve alterar um tipo de conta para erro do repository', () {
      final tipoConta = TipoConta.empty();
      when(
        () => repository.alterar(tipoConta),
      ).thenThrow(TipoContaAlterarError(''));
      final state = tipoContaDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<TipoContaLoadingState>(),
          isA<TipoContaFailureState>(),
        ]),
      );
      alterarTipoConta.setValue(tipoConta);
    });
  });

  group('TipoConta State _excluirTipoConta |', () {
    test('Deve excluir um tipo de conta', () {
      const id = 1;
      when(() => repository.excluir(id)).thenAnswer((_) async => {});
      final state = tipoContaState;
      expect(
        state.buffer(2),
        completion([
          isA<TipoContaLoadingState>(),
          isA<TipoContaSuccessState>(),
        ]),
      );
      excluirTipoConta.setValue(id);
    });

    test('Não deve excluir um tipo de conta para erro do repository', () {
      const id = 1;
      when(() => repository.excluir(id)).thenThrow(TipoContaExcluirError(''));
      final state = tipoContaState;
      expect(
        state.buffer(2),
        completion([
          isA<TipoContaLoadingState>(),
          isA<TipoContaFailureState>(),
        ]),
      );
      excluirTipoConta.setValue(id);
    });
  });

  group('TipoConta State _consultarTipoConta |', () {
    test('Deve consultar um tipo de conta', () {
      final tipoConta = TipoConta.empty();
      const id = 1;
      const desc = null;
      when(
        () => repository.consultar(id, desc),
      ).thenAnswer((_) async => tipoConta);
      final state = tipoContaState;
      expectLater(
        state.buffer(2),
        completion([
          isA<TipoContaLoadingState>(),
          isA<TipoContaConsultarSuccessState>(),
        ]),
      ).then((_) {
        expect(filtroDescricaoTipoConta.value, '');
        expect(filtroAtivosTipoConta.value, true);
      });
      consultarTipoConta.setValue((id: id, desc: desc));
    });

    test('Não Deve consultar um tipo de conta para erro do repository', () {
      const id = 1;
      const desc = null;
      when(
        () => repository.consultar(id, desc),
      ).thenThrow(TipoContaConsultarError(''));
      final state = tipoContaState;
      expect(
        state.buffer(2),
        completion([
          isA<TipoContaLoadingState>(),
          isA<TipoContaFailureState>(),
        ]),
      );
      consultarTipoConta.setValue((id: id, desc: desc));
    });
  });

  group('TipoConta State _consultarVariosTipoConta |', () {
    late List<TipoConta> tiposConta;
    setUp(() {
      tiposConta = [
        TipoConta(id: 1, descricao: 'teste1', ativo: true),
        TipoConta(id: 2, descricao: 'teste2', ativo: true),
        TipoConta(id: 3, descricao: 'teste3', ativo: true),
        TipoConta(id: 4, descricao: 'teste4', ativo: false),
      ];
    });
    test('Deve consultar vários tipos de conta ativos', () {
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => tiposConta);
      final state = tipoContaState;
      expectLater(
        state.buffer(2),
        completion([
          isA<TipoContaLoadingState>(),
          isA<TipoContaConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final newState = tipoContaState.value;
        if (newState is TipoContaConsultarVariosSuccessState) {
          final data = newState.tiposConta;
          expect(data.length, 3);
          expect(filtroDescricaoTipoConta.value, '');
          expect(filtroAtivosTipoConta.value, true);
        }
      });
      consultarVariosTipoConta.setValue((ativos: true, desc: ''));
    });

    test('Deve consultar vários tipos de conta inativos', () {
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => tiposConta);
      final state = tipoContaState;
      expectLater(
        state.buffer(2),
        completion([
          isA<TipoContaLoadingState>(),
          isA<TipoContaConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final newState = tipoContaState.value;
        if (newState is TipoContaConsultarVariosSuccessState) {
          final data = newState.tiposConta;
          expect(data.length, 1);
          expect(filtroDescricaoTipoConta.value, '');
          expect(filtroAtivosTipoConta.value, false);
        }
      });
      consultarVariosTipoConta.setValue((ativos: false, desc: ''));
    });

    test('Deve consultar vários tipos de conta por descrição', () {
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => tiposConta);
      final state = tipoContaState;
      expectLater(
        state.buffer(2),
        completion([
          isA<TipoContaLoadingState>(),
          isA<TipoContaConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final newState = tipoContaState.value;
        if (newState is TipoContaConsultarVariosSuccessState) {
          final data = newState.tiposConta;
          expect(data.length, 1);
          expect(filtroDescricaoTipoConta.value, 'teste2');
          expect(filtroAtivosTipoConta.value, true);
        }
      });
      consultarVariosTipoConta.setValue((ativos: true, desc: 'teste2'));
    });

    test(
      'Não deve consultar vários tipos de conta para erro do repository',
      () {
        when(
          () => repository.consultarVarios(),
        ).thenThrow(TipoContaConsultarVariosError(''));
        final state = tipoContaState;
        expect(
          state.buffer(2),
          completion([
            isA<TipoContaLoadingState>(),
            isA<TipoContaFailureState>(),
          ]),
        );
        consultarVariosTipoConta.setValue((ativos: true, desc: ''));
      },
    );
  });
}
