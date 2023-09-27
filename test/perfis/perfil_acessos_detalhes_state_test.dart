import 'package:autlog_erp_front/app/ti/data/perfil_acessos_repository.dart';
import 'package:autlog_erp_front/app/ti/domain/atoms/perfil_acessos_atoms.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/perfil.dart';
import 'package:autlog_erp_front/app/ti/domain/errors/perfil_acessos_errors.dart';
import 'package:autlog_erp_front/app/ti/domain/reducers/perfil_acessos_reducer.dart';
import 'package:autlog_erp_front/app/ti/domain/states/perfil_acessos_states.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockRepository extends Mock implements PerfilAcessosRepository {}

void main() {
  final repository = MockRepository();
  PerfilAcessosReducer(repository);

  group('Perfil Acessos detalhes state sucesso |', () {
    final perfil = Perfil.empty();
    setUp(() {
      when(() => repository.salvar(perfil)).thenAnswer((_) async {});
      when(() => repository.alterar(perfil)).thenAnswer((_) async {});
    });

    test('Deve enviar o evento salvar perfil e retornar estado de sucesso', () {
      final state = perfilAcessosDetalhesState;
      expect(
          state.buffer(2),
          completion([
            isA<PerfilAcessosLoadingState>(),
            isA<PerfilAcessosSuccessState>(),
          ]));
      perfilAcessosSalvar.setValue(perfil);
    });

    test('Deve enviar o evento alterar perfil e retornar estado de sucesso',
        () {
      final state = perfilAcessosDetalhesState;
      expect(
          state.buffer(2),
          completion([
            isA<PerfilAcessosLoadingState>(),
            isA<PerfilAcessosSuccessState>(),
          ]));
      perfilAcessosAlterar.setValue(perfil);
    });
  });

  group('Perfil Acessos detalhes state erro |', () {
    final perfil = Perfil.empty();
    setUp(() {
      when(() => repository.salvar(perfil))
          .thenThrow(PerfilAcessosSalvarError(''));
      when(() => repository.alterar(perfil))
          .thenThrow(PerfilAcessosAlterarError(''));
    });

    test('Deve enviar o evento de salvar perfil e retornar estado de erro', () {
      final state = perfilAcessosDetalhesState;
      expect(
          state.buffer(2),
          completion([
            isA<PerfilAcessosLoadingState>(),
            isA<PerfilAcessosErrorState>(),
          ]));
      perfilAcessosSalvar.setValue(perfil);
    });

    test('Deve enviar o evento alterar e retornar estado de erro', () {
      final state = perfilAcessosDetalhesState;
      expect(
          state.buffer(2),
          completion([
            isA<PerfilAcessosLoadingState>(),
            isA<PerfilAcessosErrorState>(),
          ]));
      perfilAcessosAlterar.setValue(perfil);
    });
  });
}
