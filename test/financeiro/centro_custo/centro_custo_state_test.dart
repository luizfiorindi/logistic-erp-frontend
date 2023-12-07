import 'package:autlog_erp_front/app/financeiro/centro_custo/data/centro_custo_repository.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/atoms/centro_custo_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/entities/centro_custo.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/errors/centro_custo_errors.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/reducers/centro_custo_reducer.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/states/centro_custo_states.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockCentroCustoRepository extends Mock implements CentroCustoRepository {}

void main() {
  final repository = MockCentroCustoRepository();
  final reducer = CentroCustoReducer(repository);
  tearDown(() => reset(repository));
  tearDownAll(() => reducer.dispose());

  group('Centro de Custo Reducer _centroCustoSalvar |', () {
    setUpAll(() {
      registerFallbackValue(CentroCusto.empty());
    });
    test('Deve salvar um centro de custo', () {
      when(() => repository.salvar(any())).thenAnswer((_) async {});
      final state = centroCustoDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<CentroCustoLoadingState>(),
          isA<CentroCustoSuccessState>(),
        ]),
      );
      centroCustoSalvar.setValue(CentroCusto.empty());
    });

    test('Não deve salvar um centro de custo ao lançar erro', () {
      when(() => repository.salvar(any())).thenThrow(
        CentroCustoSalvarError(''),
      );
      final state = centroCustoDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<CentroCustoLoadingState>(),
          isA<CentroCustoFailureState>(),
        ]),
      );
      centroCustoSalvar.setValue(CentroCusto.empty());
    });
  });

  group('Centro de Custo Reducer _centroCustoAlterar |', () {
    setUpAll(() {
      registerFallbackValue(CentroCusto.empty());
    });

    test('Deve alterar um centro de custo', () {
      when(() => repository.alterar(any())).thenAnswer((_) async {});
      final state = centroCustoDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<CentroCustoLoadingState>(),
          isA<CentroCustoSuccessState>(),
        ]),
      );
      centroCustoAlterar.setValue(CentroCusto.empty());
    });

    test('Não deve alterar um centro de custo ao lançar erro', () {
      when(() => repository.alterar(any())).thenThrow(
        CentroCustoAlterarError(''),
      );
      final state = centroCustoDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<CentroCustoLoadingState>(),
          isA<CentroCustoFailureState>(),
        ]),
      );
      centroCustoAlterar.setValue(CentroCusto.empty());
    });
  });

  group('Centro de Custo Reducer _centroCustoConsultar |', () {
    test('Deve consultar um centro de custo', () {
      when(() => repository.consultar(-1)).thenAnswer(
        (_) async => CentroCusto.empty(),
      );
      final state = centroCustoState;
      expect(
        state.buffer(2),
        completion([
          isA<CentroCustoLoadingState>(),
          isA<CentroCustoConsultarSuccessState>(),
        ]),
      );
      centroCustoConsultar.setValue(-1);
    });

    test('Não deve consultar um centro de custo ao lançar erro', () {
      when(() => repository.consultar(-1)).thenThrow(
        CentroCustoConsultarError(''),
      );
      final state = centroCustoState;
      expect(
        state.buffer(2),
        completion([
          isA<CentroCustoLoadingState>(),
          isA<CentroCustoConsultarFailureState>(),
        ]),
      );
      centroCustoConsultar.setValue(-1);
    });
  });

  group('Centro Custo Reducer _centroCustoConsultarVarios |', () {
    test('Deve consultar vários centros de custo', () {
      final centroCustos = [
        CentroCusto.empty(),
        CentroCusto.empty(),
      ];
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => centroCustos);
      final state = centroCustoState;
      expect(
        state.buffer(2),
        completion([
          isA<CentroCustoLoadingState>(),
          isA<CentroCustoConsultarVariosSuccessState>(),
        ]),
      );
      centroCustoConsultarVarios.setValue((ativo: true, descricao: null));
    });

    test('Não deve consultar vários centros de custo ao lançar erro', () {
      when(() => repository.consultarVarios()).thenThrow(
        CentroCustoConsultarVariosError(''),
      );
      final state = centroCustoState;
      expect(
        state.buffer(2),
        completion([
          isA<CentroCustoLoadingState>(),
          isA<CentroCustoConsultarFailureState>()
        ]),
      );
      centroCustoConsultarVarios.setValue((ativo: true, descricao: null));
    });

    test('Deve consultar vários centros de custo ativos', () {
      final centroCustos = [
        CentroCusto.empty(),
        CentroCusto.empty(),
      ];
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => centroCustos);
      final state = centroCustoState;
      expectLater(
        state.buffer(2),
        completion([
          isA<CentroCustoLoadingState>(),
          isA<CentroCustoConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final state = centroCustoState.value;
        if (state is CentroCustoConsultarVariosSuccessState) {
          final centroCustos = state.centroCustos;
          expect(centroCustos.length, 2);
        }
      });
      centroCustoConsultarVarios.setValue((ativo: true, descricao: null));
    });

    test('Deve consultar vários centros de custo inativos', () {
      final centroCustos = [
        CentroCusto.empty(),
        CentroCusto.empty(),
        CentroCusto(
          id: 1,
          descricao: '',
          ativo: false,
        ),
      ];
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => centroCustos);
      final state = centroCustoState;
      expectLater(
        state.buffer(2),
        completion([
          isA<CentroCustoLoadingState>(),
          isA<CentroCustoConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final state = centroCustoState.value;
        if (state is CentroCustoConsultarVariosSuccessState) {
          final centroCustos = state.centroCustos;
          expect(centroCustos.length, 1);
        }
      });
      centroCustoConsultarVarios.setValue((ativo: false, descricao: null));
    });

    test('Deve consultar vários centros de custo filtrando pela descrição', () {
      final centroCustos = [
        CentroCusto(
          id: 2,
          descricao: 'financeiro teste',
          ativo: true,
        ),
        CentroCusto(
          id: 1,
          descricao: 'operacional teste',
          ativo: true,
        ),
      ];
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => centroCustos);
      final state = centroCustoState;
      expectLater(
        state.buffer(2),
        completion([
          isA<CentroCustoLoadingState>(),
          isA<CentroCustoConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final state = centroCustoState.value;
        if (state is CentroCustoConsultarVariosSuccessState) {
          final centroCustos = state.centroCustos;
          expect(centroCustos.length, 1);
        }
      });
      centroCustoConsultarVarios
          .setValue((ativo: true, descricao: 'financeiro'));
    });
  });
}
