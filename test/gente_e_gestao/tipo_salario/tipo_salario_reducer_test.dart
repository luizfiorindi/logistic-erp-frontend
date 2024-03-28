import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/data/tipo_salario_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/atoms/tipo_salario_atoms.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/entities/tipo_salario.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/errors/tipo_salario_errors.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/reducers/tipo_salario_reducer.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/states/tipo_salario_states.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockTipoSalarioRepository extends Mock implements TipoSalarioRepository {}

void main() {
  final repository = MockTipoSalarioRepository();
  final reducer = TipoSalarioReducer(repository);
  final tipoSalario = TipoSalario.empty();
  tearDown(() => reset(repository));
  tearDownAll(() => reducer.dispose());

  group('Tipo Salário Repository _salvarTipoSalario |', () {
    test('Deve salvar um tipo de salário', () {
      when(() => repository.salvar(tipoSalario)).thenAnswer((_) async => {});
      final state = tipoSalarioDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<TipoSalarioLoadingState>(),
          isA<TipoSalarioSuccessState>(),
        ]),
      );
      salvarTipoSalario.setValue(tipoSalario);
    });

    test('Não deve salvar um tipo de salário para erro do repository', () {
      when(
        () => repository.salvar(tipoSalario),
      ).thenThrow(TipoSalarioSalvarError(''));
      final state = tipoSalarioDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<TipoSalarioLoadingState>(),
          isA<TipoSalarioFailureState>(),
        ]),
      );
      salvarTipoSalario.setValue(tipoSalario);
    });
  });

  group('Tipo Salário Repository _alterarTipoSalario |', () {
    test('Deve alterar um tipo de salário', () {
      when(() => repository.alterar(tipoSalario)).thenAnswer((_) async => {});
      final state = tipoSalarioDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<TipoSalarioLoadingState>(),
          isA<TipoSalarioSuccessState>(),
        ]),
      );
      alterarTipoSalario.setValue(tipoSalario);
    });

    test('Não deve alterar um tipo de salário para erro no repository', () {
      when(
        () => repository.alterar(tipoSalario),
      ).thenThrow(TipoSalarioAlterarError(''));
      final state = tipoSalarioDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<TipoSalarioLoadingState>(),
          isA<TipoSalarioFailureState>(),
        ]),
      );
      alterarTipoSalario.setValue(tipoSalario);
    });
  });

  group('Tipo Salário Repository _excluirTipoSalario |', () {
    test('Deve excluir um tipo de salário', () {
      const id = 1;
      when(() => repository.excluir(id)).thenAnswer((_) async => {});
      final state = tipoSalarioState;
      expect(
        state.buffer(2),
        completion([
          isA<TipoSalarioLoadingState>(),
          isA<TipoSalarioSuccessState>(),
        ]),
      );
      excluirTipoSalario.setValue(id);
    });

    test('Não deve excluir um tipo de salário para erro no repository', () {
      const id = 1;
      when(() => repository.excluir(id)).thenThrow(TipoSalarioExcluirError(''));
      final state = tipoSalarioState;
      expect(
        state.buffer(2),
        completion([
          isA<TipoSalarioLoadingState>(),
          isA<TipoSalarioFailureState>(),
        ]),
      );
      excluirTipoSalario.setValue(id);
    });
  });

  group('Tipo Salário Repository _consultarTipoSalario |', () {
    test('Deve consultar um tipo de salário', () {
      const id = 1;
      final tipoSalario = TipoSalario(id: 1, descricao: 'teste', ativo: true);
      when(
        () => repository.consultar(id, null),
      ).thenAnswer((_) async => tipoSalario);
      final state = tipoSalarioState;
      expectLater(
        state.buffer(2),
        completion([
          isA<TipoSalarioLoadingState>(),
          isA<TipoSalarioConsultarSuccessState>(),
        ]),
      ).then((_) {
        final state = tipoSalarioState.value;
        if (state is TipoSalarioConsultarSuccessState) {
          final tipoSalario = state.tipoSalario;
          expect(tipoSalario.id, 1);
          expect(tipoSalario.descricao.toString(), 'TESTE');
          expect(tipoSalario.ativo, true);
          expect(descFiltroTipoSalario.value, 'TESTE');
          expect(ativoFiltroTipoSalario.value, true);
        }
      });
      consultarTipoSalario.setValue((id: id, desc: null));
    });

    test(
      'Não deve consultar um tipo de salário para erro no repository',
      () {
        const id = 1;
        when(
          () => repository.consultar(id, null),
        ).thenThrow(TipoSalarioConsultarError(''));
        final state = tipoSalarioState;
        expect(
          state.buffer(2),
          completion([
            isA<TipoSalarioLoadingState>(),
            isA<TipoSalarioFailureState>(),
          ]),
        );
        consultarTipoSalario.setValue((id: id, desc: null));
      },
    );
  });

  group('Tipo Salário Repository _consultarVariosTipoSalario |', () {
    late List<TipoSalario> tipoSalarioList;
    setUp(() {
      tipoSalarioList = [
        TipoSalario(id: 1, descricao: 'teste1', ativo: true),
        TipoSalario(id: 2, descricao: 'teste2', ativo: true),
        TipoSalario(id: 3, descricao: 'teste3', ativo: false),
      ];
    });
    test('Deve consultar vários tipos de salário somente ativos', () {
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => tipoSalarioList);
      final state = tipoSalarioState;
      expectLater(
        state.buffer(2),
        completion([
          isA<TipoSalarioLoadingState>(),
          isA<TipoSalarioConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final state = tipoSalarioState.value;
        if (state is TipoSalarioConsultarVariosSuccessState) {
          final tsList = state.tipoSalarioList;
          expect(tsList.length, 2);
          expect(descFiltroTipoSalario.value, null);
          expect(ativoFiltroTipoSalario.value, true);
        }
      });
      consultarVariosTipoSalario.setValue((ativos: true, desc: null));
    });

    test('Deve consultar vários tipos de salário somente inativos', () {
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => tipoSalarioList);
      final state = tipoSalarioState;
      expectLater(
        state.buffer(2),
        completion([
          isA<TipoSalarioLoadingState>(),
          isA<TipoSalarioConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final state = tipoSalarioState.value;
        if (state is TipoSalarioConsultarVariosSuccessState) {
          final tsList = state.tipoSalarioList;
          expect(tsList.length, 1);
          expect(descFiltroTipoSalario.value, null);
          expect(ativoFiltroTipoSalario.value, false);
        }
      });
      consultarVariosTipoSalario.setValue((ativos: false, desc: null));
    });

    test('Deve consultar vários tipos de salário por descrição', () {
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => tipoSalarioList);
      final state = tipoSalarioState;
      expectLater(
        state.buffer(2),
        completion([
          isA<TipoSalarioLoadingState>(),
          isA<TipoSalarioConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final state = tipoSalarioState.value;
        if (state is TipoSalarioConsultarVariosSuccessState) {
          final tsList = state.tipoSalarioList;
          expect(tsList.length, 1);
          expect(descFiltroTipoSalario.value, 'teste1');
          expect(ativoFiltroTipoSalario.value, true);
        }
      });
      consultarVariosTipoSalario.setValue((ativos: true, desc: 'teste1'));
    });

    test('Não deve consultar vários tipos de salário para erro no repository',
        () {
      when(
        () => repository.consultarVarios(),
      ).thenThrow(TipoSalarioConsultarVariosError(''));
      final state = tipoSalarioState;
      expect(
        state.buffer(2),
        completion([
          isA<TipoSalarioLoadingState>(),
          isA<TipoSalarioFailureState>(),
        ]),
      );
      consultarVariosTipoSalario.setValue((ativos: true, desc: null));
    });
  });
}
