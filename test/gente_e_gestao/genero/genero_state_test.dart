import 'package:autlog_erp_front/app/gente_e_gestao/genero/data/genero_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/atoms/genero_atoms.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/entities/genero.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/errors/genero_errors.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/reducers/genero_reducer.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/states/genero_states.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGeneroRepository extends Mock implements GeneroRepository {}

void main() {
  final repository = MockGeneroRepository();
  final reducer = GeneroReducer(repository);

  tearDown(() => reset(repository));
  tearDownAll(() => reducer.dispose());

  group('Genero State _salvarGenero |', () {
    test('Deve salvar um genero', () {
      final genero = Genero.empty();
      when(() => repository.salvar(genero)).thenAnswer((_) async => {});
      final state = generoDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<GeneroLoadingState>(),
          isA<GeneroSuccessState>(),
        ]),
      );
      salvarGenero.setValue(genero);
    });

    test('Não deve salvar um gênero com erro de repository', () {
      final genero = Genero.empty();
      when(() => repository.salvar(genero)).thenThrow(GeneroSalvarError(''));
      final state = generoDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<GeneroLoadingState>(),
          isA<GeneroFailureState>(),
        ]),
      );
      salvarGenero.setValue(genero);
    });
  });

  group('Genero State _alterarGenero |', () {
    test('Deve alterar um gênero', () {
      final genero = Genero.empty();
      when(() => repository.alterar(genero)).thenAnswer((_) async => {});
      final state = generoDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<GeneroLoadingState>(),
          isA<GeneroSuccessState>(),
        ]),
      );
      alterarGenero.setValue(genero);
    });

    test('Não deve alterar um gênero com erro de repository', () {
      final genero = Genero.empty();
      when(() => repository.alterar(genero)).thenThrow(GeneroAlterarError(''));
      final state = generoDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<GeneroLoadingState>(),
          isA<GeneroFailureState>(),
        ]),
      );
      alterarGenero.setValue(genero);
    });
  });

  group('Genero State _excluirGenero |', () {
    test('Deve excluir um gênero', () {
      when(() => repository.excluir(1)).thenAnswer((_) async => {});
      final state = generoState;
      expect(
        state.buffer(2),
        completion([
          isA<GeneroLoadingState>(),
          isA<GeneroSuccessState>(),
        ]),
      );
      excluirGenero.setValue(1);
    });

    test('Não deve excluir um gênero com erro de repository', () {
      when(() => repository.excluir(1)).thenThrow(GeneroExcluirError(''));
      final state = generoState;
      expect(
        state.buffer(2),
        completion([
          isA<GeneroLoadingState>(),
          isA<GeneroFailureState>(),
        ]),
      );
      excluirGenero.setValue(1);
    });
  });

  group('Genero State _consultarGenero |', () {
    test('Deve consultar um gênero', () {
      final genero = Genero.empty();
      when(() => repository.consultar(1, '')).thenAnswer((_) async => genero);
      final state = generoState;
      expectLater(
        state.buffer(2),
        completion([
          isA<GeneroLoadingState>(),
          isA<GeneroConsultarSuccessState>(),
        ]),
      ).then((_) {
        final state = generoState.value;
        if (state is GeneroConsultarSuccessState) {
          expect(state.genero.id, -1);
          expect(state.genero.descricao.toString(), '');
          expect(state.genero.ativo, true);
        }
      });
      consultarGenero.setValue((id: 1, desc: ''));
    });

    test('Não deve consultar um gênero com erro de repository', () {
      when(
        () => repository.consultar(1, ''),
      ).thenThrow(GeneroConsultarError(''));
      final state = generoState;
      expect(
        state.buffer(2),
        completion([
          isA<GeneroLoadingState>(),
          isA<GeneroFailureState>(),
        ]),
      );
      consultarGenero.setValue((id: 1, desc: ''));
    });
  });

  group('Genero State _consultarVariosGenero |', () {
    test('Deve consultar vários gêneros somente ativos', () {
      final generos = [
        Genero(id: 1, descricao: 'Teste1', ativo: true),
        Genero(id: 2, descricao: 'Teste2', ativo: true),
        Genero(id: 3, descricao: 'Teste3', ativo: false),
      ];
      when(() => repository.consultarVarios()).thenAnswer((_) async => generos);
      final state = generoState;
      expectLater(
        state.buffer(2),
        completion([
          isA<GeneroLoadingState>(),
          isA<GeneroConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final state = generoState.value;
        if (state is GeneroConsultarVariosSuccessState) {
          final generos = state.generos;
          expect(generos.length, 2);
        }
      });
      consultarVariosGenero.setValue((ativos: true, desc: ''));
    });

    test('Deve consultar vários gêneros somente inativos', () {
      final generos = [
        Genero(id: 1, descricao: 'Teste1', ativo: true),
        Genero(id: 2, descricao: 'Teste2', ativo: true),
        Genero(id: 3, descricao: 'Teste3', ativo: false),
      ];
      when(() => repository.consultarVarios()).thenAnswer((_) async => generos);
      final state = generoState;
      expectLater(
        state.buffer(2),
        completion([
          isA<GeneroLoadingState>(),
          isA<GeneroConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final state = generoState.value;
        if (state is GeneroConsultarVariosSuccessState) {
          final generos = state.generos;
          expect(generos.length, 1);
        }
      });
      consultarVariosGenero.setValue((ativos: false, desc: ''));
    });

    test('Deve consultar vários gêneros por descrição', () {
      final generos = [
        Genero(id: 1, descricao: 'Teste 1', ativo: true),
        Genero(id: 2, descricao: 'Teste 2', ativo: true),
        Genero(id: 3, descricao: 'Não filtrar', ativo: true),
      ];
      when(() => repository.consultarVarios()).thenAnswer((_) async => generos);
      final state = generoState;
      expectLater(
        state.buffer(2),
        completion([
          isA<GeneroLoadingState>(),
          isA<GeneroConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final state = generoState.value;
        if (state is GeneroConsultarVariosSuccessState) {
          final generos = state.generos;
          expect(generos.length, 2);
        }
      });
      consultarVariosGenero.setValue((ativos: true, desc: 'teste'));
    });

    test('Não deve consultar vários gêneros com erro de repository', () {
      when(
        () => repository.consultarVarios(),
      ).thenThrow(GeneroConsultarVariosError(''));
      final state = generoState;
      expect(
        state.buffer(2),
        completion([
          isA<GeneroLoadingState>(),
          isA<GeneroFailureState>(),
        ]),
      );
      consultarVariosGenero.setValue((ativos: true, desc: ''));
    });
  });
}
