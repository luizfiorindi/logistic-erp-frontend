import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/data/status_colaborador_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/atoms/status_colaborador_atoms.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/entities/status_colaborador.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/errors/status_colaborador_errors.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/reducers/status_colaborador_reducer.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/states/status_colaborador_states.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockStatusColaboradorRepository extends Mock
    implements StatusColaboradorRepository {}

void main() {
  final repository = MockStatusColaboradorRepository();
  final reducer = StatusColaboradorReducer(repository);

  tearDown(() => reset(repository));
  tearDownAll(() => reducer.dispose());

  group('Status Colaborador State _salvarStatusColaborador |', () {
    test('Deve salvar um status colaborador', () {
      final statusColaborador = StatusColaborador.empty();
      when(
        () => repository.salvar(statusColaborador),
      ).thenAnswer((_) async => {});
      final state = statusColaboradorDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<StatusColaboradorLoadingState>(),
          isA<StatusColaboradorSuccessState>(),
        ]),
      );
      salvarStatusColaborador.setValue(statusColaborador);
    });

    test('Não deve salvar um status colaborador para erro do repository', () {
      final statusColaborador = StatusColaborador.empty();
      when(
        () => repository.salvar(statusColaborador),
      ).thenThrow(StatusColaboradorSalvarError(''));
      final state = statusColaboradorDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<StatusColaboradorLoadingState>(),
          isA<StatusColaboradorFailureState>(),
        ]),
      );
      salvarStatusColaborador.setValue(statusColaborador);
    });
  });

  group('Status Colaborador State _alterarStatusColaborador |', () {
    test('Deve alterar um status colaborador', () {
      final statusColaborador = StatusColaborador.empty();
      when(
        () => repository.alterar(statusColaborador),
      ).thenAnswer((_) async => {});
      final state = statusColaboradorDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<StatusColaboradorLoadingState>(),
          isA<StatusColaboradorSuccessState>(),
        ]),
      );
      alterarStatusColaborador.setValue(statusColaborador);
    });

    test(
      'Não deve alterar um status colaborador para erro do repository',
      () {
        final statusColaborador = StatusColaborador.empty();
        when(
          () => repository.alterar(statusColaborador),
        ).thenThrow(StatusColaboradorAlterarError(''));
        final state = statusColaboradorDetalhesState;
        expect(
          state.buffer(2),
          completion([
            isA<StatusColaboradorLoadingState>(),
            isA<StatusColaboradorFailureState>(),
          ]),
        );
        alterarStatusColaborador.setValue(statusColaborador);
      },
    );
  });

  group('Status Colaborador State _excluirStatusColaborador |', () {
    test('Deve escluir um status colaborador', () {
      const id = 1;
      when(
        () => repository.excluir(id),
      ).thenAnswer((_) async => {});
      final state = statusColaboradorState;
      expect(
        state.buffer(2),
        completion([
          isA<StatusColaboradorLoadingState>(),
          isA<StatusColaboradorSuccessState>(),
        ]),
      );
      excluirStatusColaborador.setValue(id);
    });

    test(
      'Não deve excluir um status colaborador para erro do repository',
      () {
        const id = 1;
        when(
          () => repository.excluir(id),
        ).thenThrow(StatusColaboradorExcluirError(''));
        final state = statusColaboradorState;
        expect(
          state.buffer(2),
          completion([
            isA<StatusColaboradorLoadingState>(),
            isA<StatusColaboradorFailureState>(),
          ]),
        );
        excluirStatusColaborador.setValue(id);
      },
    );
  });

  group('Status Colaborador State _consultarStatusColaborador |', () {
    test('Deve consultar um status colaborador', () {
      const id = 1;
      const desc = '';
      final statusColaborador = StatusColaborador.empty();
      when(
        () => repository.consultar(id, desc),
      ).thenAnswer((_) async => statusColaborador);
      final state = statusColaboradorState;
      expect(
        state.buffer(2),
        completion([
          isA<StatusColaboradorLoadingState>(),
          isA<StatusColaboradorConsultarSuccessState>(),
        ]),
      );
      consultarStatusColaborador.setValue((id: id, desc: desc));
    });

    test(
      'Não deve consultar um status colaborador para erro de repository',
      () {
        const id = 1;
        const desc = '';
        when(
          () => repository.consultar(id, desc),
        ).thenThrow(StatusColaboradorConsultarError(''));
        final state = statusColaboradorState;
        expect(
          state.buffer(2),
          completion([
            isA<StatusColaboradorLoadingState>(),
            isA<StatusColaboradorFailureState>(),
          ]),
        );
        consultarStatusColaborador.setValue((id: id, desc: desc));
      },
    );
  });

  group('Status Colaborador State _consultarVariosStatusColaborador |', () {
    late List<StatusColaborador> statusColaboradorList;
    setUp(() {
      statusColaboradorList = [
        StatusColaborador(
            id: 1, descricao: 'Ativo', ativo: true, recebeSalario: true),
        StatusColaborador(
            id: 2, descricao: 'Demitido', ativo: true, recebeSalario: true),
        StatusColaborador(
            id: 3, descricao: 'Afastado', ativo: false, recebeSalario: true),
      ];
    });
    test('Deve consultar vários status colaborador somente ativos', () {
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => statusColaboradorList);
      final state = statusColaboradorState;
      expectLater(
        state.buffer(2),
        completion([
          isA<StatusColaboradorLoadingState>(),
          isA<StatusColaboradorConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final newState = statusColaboradorState.value;
        if (newState is StatusColaboradorConsultarVariosSuccessState) {
          final statusList = newState.statusColaboradorList;
          expect(statusList.length, 2);
        }
      });
      consultarVariosStatusColaborador.setValue((ativos: true, desc: ''));
    });

    test('Deve consultar vários status colaborador somente inativos', () {
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => statusColaboradorList);
      final state = statusColaboradorState;
      expectLater(
        state.buffer(2),
        completion([
          isA<StatusColaboradorLoadingState>(),
          isA<StatusColaboradorConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final newState = statusColaboradorState.value;
        if (newState is StatusColaboradorConsultarVariosSuccessState) {
          final statusList = newState.statusColaboradorList;
          expect(statusList.length, 1);
        }
      });
      consultarVariosStatusColaborador.setValue((ativos: false, desc: ''));
    });

    test('Deve consultar vários status colaborador por descrição', () {
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => statusColaboradorList);
      final state = statusColaboradorState;
      expectLater(
        state.buffer(2),
        completion([
          isA<StatusColaboradorLoadingState>(),
          isA<StatusColaboradorConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final newState = statusColaboradorState.value;
        if (newState is StatusColaboradorConsultarVariosSuccessState) {
          final statusList = newState.statusColaboradorList;
          expect(statusList.length, 1);
        }
      });
      consultarVariosStatusColaborador.setValue((ativos: true, desc: 'ativo'));
    });

    test(
        'Não deve consultar vários status colaborador por descrição não existente',
        () {
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => statusColaboradorList);
      final state = statusColaboradorState;
      expectLater(
        state.buffer(2),
        completion([
          isA<StatusColaboradorLoadingState>(),
          isA<StatusColaboradorConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final newState = statusColaboradorState.value;
        if (newState is StatusColaboradorConsultarVariosSuccessState) {
          final statusList = newState.statusColaboradorList;
          expect(statusList.length, 0);
        }
      });
      consultarVariosStatusColaborador
          .setValue((ativos: true, desc: 'inválido'));
    });

    test(
      'Não deve consultar vários status colaborador para erro do repository',
      () {
        when(
          () => repository.consultarVarios(),
        ).thenThrow(StatusColaboradorConsultarVariosError(''));
        final status = statusColaboradorState;
        expect(
          status.buffer(2),
          completion([
            isA<StatusColaboradorLoadingState>(),
            isA<StatusColaboradorFailureState>(),
          ]),
        );
        consultarVariosStatusColaborador.setValue((ativos: true, desc: ''));
      },
    );
  });
}
