import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/data/categoria_caixinha_repository.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/atoms/categoria_caixinha_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/entities/categoria_caixinha.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/errors/categoria_caixinha_error.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/reducers/categoria_caixinha_reducer.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/states/categoria_caixinha_states.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockCategoriaCaixinhaRepository extends Mock
    implements CategoriaCaixinhaRepository {}

void main() {
  final repository = MockCategoriaCaixinhaRepository();
  final reducer = CategoriaCaixinhaReducer(repository);

  tearDown(() => reset(repository));
  tearDownAll(() => reducer.dispose());

  group('Categoria Caixinha State _salvarCategoriaCaixinha |', () {
    test('Deve salvar uma categoria', () {
      final categoria = CategoriaCaixinha.empty();
      when(() => repository.salvar(categoria)).thenAnswer((_) async => {});
      final state = categoriaCaixinhaDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<CategoriaCaixinhaLoadingState>(),
          isA<CategoriaCaixinhaSuccessState>(),
        ]),
      );
      salvarCategoriaCaixinha.setValue(categoria);
    });

    test('Não deve salvar uma categoria ao lançar erro', () {
      final categoria = CategoriaCaixinha.empty();
      when(
        () => repository.salvar(categoria),
      ).thenThrow(CategoriaCaixinhaSalvarError(''));
      final state = categoriaCaixinhaDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<CategoriaCaixinhaLoadingState>(),
          isA<CategoriaCaixinhaErrorState>(),
        ]),
      );
      salvarCategoriaCaixinha.setValue(categoria);
    });
  });

  group('Categoria Caixinha State _alterarCategoriaCaixinha |', () {
    test('Deve alterar uma categoria caixinha', () {
      final categoria = CategoriaCaixinha.empty();
      when(() => repository.alterar(categoria)).thenAnswer((_) async => {});
      final state = categoriaCaixinhaDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<CategoriaCaixinhaLoadingState>(),
          isA<CategoriaCaixinhaSuccessState>(),
        ]),
      );
      alterarCategoriaCaixinha.setValue(categoria);
    });

    test('Não deve alterar uma categoria caixinha ao lançar erro', () {
      final categoria = CategoriaCaixinha.empty();
      when(
        () => repository.alterar(categoria),
      ).thenThrow(CategoriaCaixinhaAlterarError(''));
      final state = categoriaCaixinhaDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<CategoriaCaixinhaLoadingState>(),
          isA<CategoriaCaixinhaErrorState>(),
        ]),
      );
      alterarCategoriaCaixinha.setValue(categoria);
    });
  });

  group('Categoria Caixinha State _consultarCategoriaCaixinha |', () {
    test('Deve consultar uma categoria caixinha', () {
      final categoria = CategoriaCaixinha.empty();
      when(() => repository.consultar(1)).thenAnswer((_) async => categoria);
      final state = categoriaCaixinhaState;
      expect(
        state.buffer(2),
        completion([
          isA<CategoriaCaixinhaLoadingState>(),
          isA<CategoriaCaixinhaConsultarSuccessState>(),
        ]),
      );
      consultarCategoriaCaixinha.setValue(1);
    });

    test('Não deve consultar uma categoria caixinha ao lançar erro', () {
      when(
        () => repository.consultar(1),
      ).thenThrow(CategoriaCaixinhaConsultarError(''));
      final state = categoriaCaixinhaState;
      expect(
        state.buffer(2),
        completion([
          isA<CategoriaCaixinhaLoadingState>(),
          isA<CategoriaCaixinhaConsultarErrorState>(),
        ]),
      );
      consultarCategoriaCaixinha.setValue(1);
    });
  });

  group('Categoria Caixinha State _consultarVariosCategoriaCaixinha |', () {
    test('Deve consultar várias categorias caixinha', () {
      final categorias = [
        CategoriaCaixinha.empty(),
        CategoriaCaixinha.empty(),
      ];
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => categorias);
      final state = categoriaCaixinhaState;
      expect(
        state.buffer(2),
        completion([
          isA<CategoriaCaixinhaLoadingState>(),
          isA<CategoriaCaixinhaConsultarVariosSuccessState>(),
        ]),
      );
      consultarVariosCategoriaCaixinha.setValue((desc: '', ativo: true));
    });

    test('Não deve consultar várias categorias caixinha ao lançar erro', () {
      when(
        () => repository.consultarVarios(),
      ).thenThrow(CategoriaCaixinhaConsultarVariosError(''));
      final state = categoriaCaixinhaState;
      expect(
        state.buffer(2),
        completion([
          isA<CategoriaCaixinhaLoadingState>(),
          isA<CategoriaCaixinhaConsultarErrorState>(),
        ]),
      );
      consultarVariosCategoriaCaixinha.setValue((desc: '', ativo: true));
    });

    test('Deve consultar várias categorias caixinha somente ativas', () {
      final categorias = [
        CategoriaCaixinha.empty(),
        CategoriaCaixinha.empty(),
        CategoriaCaixinha(id: 1, descricao: '', ativo: false),
        CategoriaCaixinha(id: 2, descricao: '', ativo: false),
      ];
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => categorias);
      final state = categoriaCaixinhaState;
      expectLater(
        state.buffer(2),
        completion([
          isA<CategoriaCaixinhaLoadingState>(),
          isA<CategoriaCaixinhaConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final newState = state.value;
        if (newState is CategoriaCaixinhaConsultarVariosSuccessState) {
          final categorias = newState.categorias;
          expect(categorias.length, 2);
        }
      });
      consultarVariosCategoriaCaixinha.setValue((desc: '', ativo: true));
    });

    test('Deve consultar várias categorias caixinha somente inativas', () {
      final categorias = [
        CategoriaCaixinha.empty(),
        CategoriaCaixinha.empty(),
        CategoriaCaixinha(id: 1, descricao: '', ativo: false),
      ];
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => categorias);
      final state = categoriaCaixinhaState;
      expectLater(
        state.buffer(2),
        completion([
          isA<CategoriaCaixinhaLoadingState>(),
          isA<CategoriaCaixinhaConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final newState = state.value;
        if (newState is CategoriaCaixinhaConsultarVariosSuccessState) {
          final categorias = newState.categorias;
          expect(categorias.length, 1);
        }
      });
      consultarVariosCategoriaCaixinha.setValue((desc: '', ativo: false));
    });

    test('Deve consultar várias categorias caixinha por descrição', () {
      final categorias = [
        CategoriaCaixinha(id: 1, descricao: 'categoria teste', ativo: true),
        CategoriaCaixinha(
            id: 2, descricao: 'categoria dois teste', ativo: true),
        CategoriaCaixinha(id: 3, descricao: 'categoria 1', ativo: true),
        CategoriaCaixinha(
            id: 4, descricao: 'categoria três teste', ativo: true),
      ];
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => categorias);
      final state = categoriaCaixinhaState;
      expectLater(
        state.buffer(2),
        completion([
          isA<CategoriaCaixinhaLoadingState>(),
          isA<CategoriaCaixinhaConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final newState = state.value;
        if (newState is CategoriaCaixinhaConsultarVariosSuccessState) {
          final categorias = newState.categorias;
          expect(categorias.length, 3);
        }
      });
      consultarVariosCategoriaCaixinha.setValue((desc: 'teste', ativo: true));
    });
  });
}
