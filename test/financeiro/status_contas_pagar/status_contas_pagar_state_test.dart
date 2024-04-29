import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/data/status_contas_pagar_repository.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/atoms/status_contas_pagar_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/entities/status_contas_pagar.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/errors/status_contas_pagar_errors.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/reducers/status_contas_pagar_reducer.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/states/status_contas_pagar_states.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockStatusContasPagarRepository extends Mock
    implements StatusContasPagarRepository {}

void main() {
  final repository = MockStatusContasPagarRepository();
  final reducer = StatusContasPagarReducer(repository);

  tearDown(() => reset(repository));
  tearDownAll(() => reducer.dispose());

  group('Status Contas a Pagar State _salvarStatusContasPagar |', () {
    test('Deve salvar um status contas a pagar', () {
      final statusContasPagar = StatusContasPagar.empty();
      when(
        () => repository.salvar(statusContasPagar),
      ).thenAnswer((_) async => {});
      final state = statusContasPagarDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<StatusContasPagarLoadingState>(),
          isA<StatusContasPagarSuccessState>(),
        ]),
      );
      salvarStatusContasPagar.setValue(statusContasPagar);
    });

    test('Não deve salvar um status contas a pagar com erro do repository', () {
      final statusContasPagar = StatusContasPagar.empty();
      when(
        () => repository.salvar(statusContasPagar),
      ).thenThrow(StatusContasPagarSalvarError(''));
      final state = statusContasPagarDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<StatusContasPagarLoadingState>(),
          isA<StatusContasPagarFailureState>(),
        ]),
      );
      salvarStatusContasPagar.setValue(statusContasPagar);
    });
  });

  group('Status Contas a Pagar State _alterarStatusContasPagar |', () {
    test('Deve alterar um status contas a pagar', () {
      final statusContasPagar = StatusContasPagar.empty();
      when(
        () => repository.alterar(statusContasPagar),
      ).thenAnswer((_) async => {});
      final state = statusContasPagarDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<StatusContasPagarLoadingState>(),
          isA<StatusContasPagarSuccessState>(),
        ]),
      );
      alterarStatusContasPagar.setValue(statusContasPagar);
    });

    test(
      'Não deve alterar um status contas a pagar com erro do repository',
      () {
        final statusContasPagar = StatusContasPagar.empty();
        when(
          () => repository.alterar(statusContasPagar),
        ).thenThrow(StatusContasPagarAlterarError(''));
        final state = statusContasPagarDetalhesState;
        expect(
          state.buffer(2),
          completion([
            isA<StatusContasPagarLoadingState>(),
            isA<StatusContasPagarFailureState>(),
          ]),
        );
        alterarStatusContasPagar.setValue(statusContasPagar);
      },
    );
  });

  group('Status Contas a Pagar State _excluirStatusContasPagar |', () {
    test('Deve excluir um status contas a pagar', () {
      const id = 1;
      when(
        () => repository.excluir(id),
      ).thenAnswer((invocation) async => {});
      final state = statusContasPagarState;
      expect(
        state.buffer(2),
        completion([
          isA<StatusContasPagarLoadingState>(),
          isA<StatusContasPagarSuccessState>(),
        ]),
      );
      excluirStatusContasPagar.setValue(id);
    });

    test(
      'Não deve excluir um status contas a pagar com erro do repository',
      () {
        const id = 1;
        when(
          () => repository.excluir(id),
        ).thenThrow(StatusContasPagarExcluirError(''));
        final state = statusContasPagarState;
        expect(
          state.buffer(2),
          completion([
            isA<StatusContasPagarLoadingState>(),
            isA<StatusContasPagarFailureState>(),
          ]),
        );
        excluirStatusContasPagar.setValue(id);
      },
    );
  });

  group('Status Contas a Pagar State _consultarStatusContasPagar |', () {
    test('Deve consultar um status contas a pagar', () {
      final (id, descricao) = (1, '');
      final statusContasPagar = StatusContasPagar.empty();
      when(
        () => repository.consultar(id, descricao),
      ).thenAnswer((_) async => statusContasPagar);
      final state = statusContasPagarState;
      expect(
        state.buffer(2),
        completion([
          isA<StatusContasPagarLoadingState>(),
          isA<StatusContasPagarConsultarSuccessState>(),
        ]),
      );
      consultarStatusContasPagar.setValue((id: id, descricao: descricao));
    });

    test(
      'Não deve consultar um status contas a pagar com erro do repository',
      () {
        final (id, descricao) = (1, '');
        when(
          () => repository.consultar(id, descricao),
        ).thenThrow(StatusContasPagarConsultarError(''));
        final state = statusContasPagarState;
        expect(
          state.buffer(2),
          completion([
            isA<StatusContasPagarLoadingState>(),
            isA<StatusContasPagarFailureState>(),
          ]),
        );
        consultarStatusContasPagar.setValue((id: id, descricao: descricao));
      },
    );
  });

  group(
    'Status Contas a Pagar State _consultarVariosStatusContasPagar |',
    () {
      test('Deve consultar vários status contas a pagar somente ativos', () {
        final statusContasPagarList = [
          StatusContasPagar(id: 1, descricao: 'teste1', ativo: true),
          StatusContasPagar(id: 2, descricao: 'teste2', ativo: true),
          StatusContasPagar(id: 3, descricao: 'teste3', ativo: false),
        ];
        final (ativos, descricao) = (true, '');
        when(
          () => repository.consultarVarios(),
        ).thenAnswer((_) async => statusContasPagarList);
        final state = statusContasPagarState;
        expectLater(
          state.buffer(2),
          completion([
            isA<StatusContasPagarLoadingState>(),
            isA<StatusContasPagarConsultarVariosSuccessState>(),
          ]),
        ).then((value) {
          final newState = statusContasPagarState.value;
          if (newState is StatusContasPagarConsultarVariosSuccessState) {
            final statusContasPagarList = newState.statusContasPagarList;
            expect(statusContasPagarList.length, 2);
          }
        });
        consultarVariosStatusContasPagar.setValue(
          (ativos: ativos, descricao: descricao),
        );
      });

      test('Deve consultar vários status contas a pagar somente inativos', () {
        final statusContasPagarList = [
          StatusContasPagar(id: 1, descricao: 'teste1', ativo: true),
          StatusContasPagar(id: 2, descricao: 'teste2', ativo: true),
          StatusContasPagar(id: 3, descricao: 'teste3', ativo: false),
        ];
        final (ativos, descricao) = (false, '');
        when(
          () => repository.consultarVarios(),
        ).thenAnswer((_) async => statusContasPagarList);
        final state = statusContasPagarState;
        expectLater(
          state.buffer(2),
          completion([
            isA<StatusContasPagarLoadingState>(),
            isA<StatusContasPagarConsultarVariosSuccessState>(),
          ]),
        ).then((value) {
          final newState = statusContasPagarState.value;
          if (newState is StatusContasPagarConsultarVariosSuccessState) {
            final statusContasPagarList = newState.statusContasPagarList;
            expect(statusContasPagarList.length, 1);
          }
        });
        consultarVariosStatusContasPagar.setValue(
          (ativos: ativos, descricao: descricao),
        );
      });

      test('Deve consultar vários status contas a pagar por descrição', () {
        final statusContasPagarList = [
          StatusContasPagar(id: 1, descricao: 'teste1', ativo: true),
          StatusContasPagar(id: 2, descricao: 'teste2', ativo: true),
          StatusContasPagar(id: 3, descricao: 'teste3', ativo: false),
        ];
        final (ativos, descricao) = (true, 'teste2');
        when(
          () => repository.consultarVarios(),
        ).thenAnswer((_) async => statusContasPagarList);
        final state = statusContasPagarState;
        expectLater(
          state.buffer(2),
          completion([
            isA<StatusContasPagarLoadingState>(),
            isA<StatusContasPagarConsultarVariosSuccessState>(),
          ]),
        ).then((value) {
          final newState = statusContasPagarState.value;
          if (newState is StatusContasPagarConsultarVariosSuccessState) {
            final statusContasPagarList = newState.statusContasPagarList;
            expect(statusContasPagarList.length, 1);
          }
        });
        consultarVariosStatusContasPagar.setValue(
          (ativos: ativos, descricao: descricao),
        );
      });

      test(
        'Não deve consultar vários status contas a pagar com erro do repository',
        () {
          final (ativos, descricao) = (true, '');
          when(
            () => repository.consultarVarios(),
          ).thenThrow(StatusContasPagarConsultarVariosError(''));
          final state = statusContasPagarState;
          expect(
            state.buffer(2),
            completion([
              isA<StatusContasPagarLoadingState>(),
              isA<StatusContasPagarFailureState>(),
            ]),
          );
          consultarVariosStatusContasPagar.setValue(
            (ativos: ativos, descricao: descricao),
          );
        },
      );
    },
  );
}
