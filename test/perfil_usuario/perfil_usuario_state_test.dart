import 'package:autlog_erp_front/app/ti/data/perfil_usuario_repository.dart';
import 'package:autlog_erp_front/app/ti/domain/atoms/perfil_usuario_atoms.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/perfil_usuario.dart';
import 'package:autlog_erp_front/app/ti/domain/errors/perfil_usuario_errors.dart';
import 'package:autlog_erp_front/app/ti/domain/reducers/perfil_usuario_reducer.dart';
import 'package:autlog_erp_front/app/ti/domain/states/perfil_usuario_states.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockRepository extends Mock implements PerfilUsuarioRepository {}

void main() {
  final repository = MockRepository();
  PerfilUsuarioReducer(repository);

  group('Perfil Usuário state success |', () {
    setUp(() {
      when(() => repository.adicionar('user.test', 1)).thenAnswer((_) async {});
      when(() => repository.remover('user.test', 1)).thenAnswer((_) async {});
      when(() => repository.consultar('user.test'))
          .thenAnswer((_) async => PerfilUsuario(idUsuario: 'user.test'));
    });

    test('Deve enviar uma ação de adicionar e retornar estado de sucesso', () {
      final state = perfilUsuarioState;
      expect(
          state.buffer(2),
          completion([
            isA<PerfilUsuarioLoadingState>(),
            isA<PerfilUsuarioSuccessState>(),
          ]));
      perfilUsuarioAdicionar.setValue((idUsuario: 'user.test', idPerfil: 1));
    });

    test('Deve enviar uma ação de remover e retornar estado de sucesso', () {
      final state = perfilUsuarioState;
      expect(
          state.buffer(2),
          completion([
            isA<PerfilUsuarioLoadingState>(),
            isA<PerfilUsuarioSuccessState>(),
          ]));
      perfilUsuarioRemover.setValue((idUsuario: 'user.test', idPerfil: 1));
    });

    test('Deve enviar uma ação de consultar e retornar estado de sucesso', () {
      final state = perfilUsuarioState;
      expect(
          state.buffer(2),
          completion([
            isA<PerfilUsuarioLoadingState>(),
            isA<PerfilUsuarioConsultarSuccessState>(),
          ]));
      perfilUsuarioConsultar.setValue((idUsuario: 'user.test'));
    });
  });

  group('Perfil Usuário state error |', () {
    setUp(() {
      when(() => repository.adicionar('user.test', 1))
          .thenThrow(PerfilUsuarioAdicionarError(''));
      when(() => repository.remover('user.test', 1))
          .thenThrow(PerfilUsuarioRemoverError(''));
      when(() => repository.consultar('user.test'))
          .thenThrow(PerfilUsuarioConsultarError(''));
    });

    test('Deve enviar uma ação de adicionar e retornar estado de erro', () {
      final state = perfilUsuarioState;
      expect(
          state.buffer(2),
          completion([
            isA<PerfilUsuarioLoadingState>(),
            isA<PerfilUsuarioErrorState>(),
          ]));
      perfilUsuarioAdicionar.setValue((idUsuario: 'user.test', idPerfil: 1));
    });

    test('Deve enviar uma ação de remover e retornar estado de erro', () {
      final state = perfilUsuarioState;
      expect(
          state.buffer(2),
          completion([
            isA<PerfilUsuarioLoadingState>(),
            isA<PerfilUsuarioErrorState>(),
          ]));
      perfilUsuarioRemover.setValue((idUsuario: 'user.test', idPerfil: 1));
    });

    test('Deve enviar uma ação de consultar e retornar o estado de erro', () {
      final state = perfilUsuarioState;
      expect(
          state.buffer(2),
          completion([
            isA<PerfilUsuarioLoadingState>(),
            isA<PerfilUsuarioErrorState>(),
          ]));
      perfilUsuarioConsultar.setValue((idUsuario: 'user.test'));
    });
  });
}
