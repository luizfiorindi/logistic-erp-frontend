import 'package:autlog_erp_front/app/financeiro/centro_custo/data/centro_custo_repository.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/entities/centro_custo.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/errors/centro_custo_errors.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/data/plano_contas_repository.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/atoms/plano_contas_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/entities/plano_contas.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/errors/plano_contas_errors.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/reducers/plano_contas_reducer.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/states/plano_contas_states.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockPlanoContasRepository extends Mock implements PlanoContasRepository {}

class MockCentroCustoRepository extends Mock implements CentroCustoRepository {}

void main() {
  final repository = MockPlanoContasRepository();
  final ccRepository = MockCentroCustoRepository();
  final reducer = PlanoContasReducer(repository, ccRepository);

  tearDown(() {
    reset(repository);
    reset(ccRepository);
  });

  tearDownAll(() => reducer.dispose());

  group('Plano de Contas Reducer _planoContasSalvar |', () {
    test('Deve salvar um plano de contas', () {
      final planoContas = PlanoContas.empty();
      when(() => repository.salvar(planoContas)).thenAnswer((_) async {});
      final state = planoContasDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<PlanoContasLoadingState>(),
          isA<PlanoContasSuccessState>(),
        ]),
      );
      planoContasSalvar.setValue(planoContas);
    });

    test('Não deve salvar um plano de contas ao lançar erro', () {
      final planoContas = PlanoContas.empty();
      when(
        () => repository.salvar(planoContas),
      ).thenThrow(PlanoContasSalvarError(''));
      final state = planoContasDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<PlanoContasLoadingState>(),
          isA<PlanoContasFailureState>(),
        ]),
      );
      planoContasSalvar.setValue(planoContas);
    });
  });

  group('Plano de Contas Reducer _planoContasAlterar |', () {
    test('Deve alterar um plano de contas', () {
      final planoContas = PlanoContas.empty();
      when(() => repository.alterar(planoContas)).thenAnswer((_) async {});
      final state = planoContasDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<PlanoContasLoadingState>(),
          isA<PlanoContasSuccessState>(),
        ]),
      );
      planoContasAlterar.setValue(planoContas);
    });

    test('Não deve alterar um plano de contas ao lançar erro', () {
      final planoContas = PlanoContas.empty();
      when(
        () => repository.alterar(planoContas),
      ).thenThrow(PlanoContasAlterarError(''));
      final state = planoContasDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<PlanoContasLoadingState>(),
          isA<PlanoContasFailureState>(),
        ]),
      );
      planoContasAlterar.setValue(planoContas);
    });
  });

  group('Plano de Contas Reducer _planoContasConsultar |', () {
    test('Deve consultar um plano de contas', () {
      final planoContas = PlanoContas.empty();
      when(() => repository.consultar(1)).thenAnswer((_) async => planoContas);
      final state = planoContasState;
      expectLater(
        state.buffer(2),
        completion([
          isA<PlanoContasLoadingState>(),
          isA<PlanoContasConsultarSuccessState>(),
        ]),
      );
      planoContasConsultar.setValue(1);
    });

    test('Não deve consultar um plano de contas ao lançar erro', () {
      when(
        () => repository.consultar(1),
      ).thenThrow(PlanoContasConsultarError(''));
      final state = planoContasState;
      expect(
        state.buffer(2),
        completion([
          isA<PlanoContasLoadingState>(),
          isA<PlanoContasConsultarFailureState>(),
        ]),
      );
      planoContasConsultar.setValue(1);
    });
  });

  group('Plano de Contas Reducer _planoContasConsultarVarios |', () {
    test('Deve consultar vários planos de contas', () {
      final planosContas = [
        PlanoContas.empty(),
        PlanoContas.empty(),
      ];
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => planosContas);
      final state = planoContasState;
      expect(
        state.buffer(2),
        completion([
          isA<PlanoContasLoadingState>(),
          isA<PlanoContasConsultarVariosSuccessState>(),
        ]),
      );
      planoContasConsultarVarios.setValue((descricao: null, ativos: true));
    });

    test('Não deve consultar vários planos de contas ao lançar erro', () {
      when(
        () => repository.consultarVarios(),
      ).thenThrow(PlanoContasConsultarVariosError(''));
      final state = planoContasState;
      expect(
        state.buffer(2),
        completion([
          isA<PlanoContasLoadingState>(),
          isA<PlanoContasConsultarFailureState>(),
        ]),
      );
      planoContasConsultarVarios.setValue((descricao: null, ativos: true));
    });

    test('Deve consultar vários planos de contas e filtrar por ativos', () {
      final planosContas = [
        PlanoContas(
            id: 1, idCentroCusto: 1, descricao: 'Plano um', ativo: true),
        PlanoContas(
            id: 1, idCentroCusto: 1, descricao: 'Plano dois', ativo: true),
        PlanoContas(
            id: 1, idCentroCusto: 1, descricao: 'Plano três', ativo: false),
      ];
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => planosContas);
      final state = planoContasState;
      expectLater(
        state.buffer(2),
        completion([
          isA<PlanoContasLoadingState>(),
          isA<PlanoContasConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final state = planoContasState.value;
        if (state is PlanoContasConsultarVariosSuccessState) {
          final planosContas = state.planosContas;
          expect(planosContas.length, 2);
        }
      });
      planoContasConsultarVarios.setValue((descricao: null, ativos: true));
    });

    test('Deve consultar vários planos de contas e filtrar por inativos', () {
      final planosContas = [
        PlanoContas(
            id: 1, idCentroCusto: 1, descricao: 'Plano um', ativo: true),
        PlanoContas(
            id: 1, idCentroCusto: 1, descricao: 'Plano dois', ativo: true),
        PlanoContas(
            id: 1, idCentroCusto: 1, descricao: 'Plano três', ativo: false),
      ];
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => planosContas);
      final state = planoContasState;
      expectLater(
        state.buffer(2),
        completion([
          isA<PlanoContasLoadingState>(),
          isA<PlanoContasConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final state = planoContasState.value;
        if (state is PlanoContasConsultarVariosSuccessState) {
          final planosContas = state.planosContas;
          expect(planosContas.length, 1);
        }
      });
      planoContasConsultarVarios.setValue((descricao: null, ativos: false));
    });

    test('Deve consultar vários planos de contas e filtrar por descrição', () {
      final planosContas = [
        PlanoContas(
            id: 1, idCentroCusto: 1, descricao: 'Plano um', ativo: true),
        PlanoContas(
            id: 1, idCentroCusto: 1, descricao: 'Plano dois', ativo: true),
        PlanoContas(
            id: 1, idCentroCusto: 1, descricao: 'Plano três', ativo: false),
      ];
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => planosContas);
      final state = planoContasState;
      expectLater(
        state.buffer(2),
        completion([
          isA<PlanoContasLoadingState>(),
          isA<PlanoContasConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final state = planoContasState.value;
        if (state is PlanoContasConsultarVariosSuccessState) {
          final planosContas = state.planosContas;
          expect(planosContas.length, 1);
        }
      });
      planoContasConsultarVarios.setValue((descricao: 'dois', ativos: true));
    });
  });

  group('Plano de Contas Reducer _planoContasConsultarCentrosCustos |', () {
    test('Deve consultar vários centros de custos', () {
      final centrosCustos = [
        CentroCusto.empty(),
        CentroCusto.empty(),
      ];
      when(
        () => ccRepository.consultarVarios(),
      ).thenAnswer((_) async => centrosCustos);
      final state = planoContasDetalhesState;
      expectLater(
        state.buffer(2),
        completion([
          isA<PlanoContasLoadingState>(),
          isA<PlanoContasInitialState>(),
        ]),
      ).then((_) {
        final centrosCustos = planoContasCentroCustos.value;
        expect(centrosCustos.length, 2);
      });
      planoContasConsultarCentrosCustos();
    });

    test('Não deve consultar varios centros de custos ao lançar erro', () {
      when(
        () => ccRepository.consultarVarios(),
      ).thenThrow(CentroCustoConsultarVariosError(''));
      final state = planoContasDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<PlanoContasLoadingState>(),
          isA<PlanoContasConsultarCentroCustoFailureState>(),
        ]),
      );
      planoContasConsultarCentrosCustos();
    });

    test('Deve consultar vários centros de custos somente ativos', () {
      final centrosCustos = [
        CentroCusto(id: 1, descricao: '', ativo: true),
        CentroCusto(id: 2, descricao: '', ativo: true),
        CentroCusto(id: 3, descricao: '', ativo: false),
      ];
      when(
        () => ccRepository.consultarVarios(),
      ).thenAnswer((_) async => centrosCustos);
      final state = planoContasDetalhesState;
      expectLater(
        state.buffer(2),
        completion([
          isA<PlanoContasLoadingState>(),
          isA<PlanoContasInitialState>(),
        ]),
      ).then((_) {
        final centrosCustos = planoContasCentroCustos.value;
        expect(centrosCustos.length, 2);
      });
      planoContasConsultarCentrosCustos();
    });
  });
}
