import 'dart:math';

import 'package:autlog_erp_front/app/ti/data/usuario_repository.dart';
import 'package:autlog_erp_front/app/ti/domain/atoms/usuario_atoms.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/usuario.dart';
import 'package:autlog_erp_front/app/ti/domain/errors/usuario_errors.dart';
import 'package:autlog_erp_front/app/ti/domain/reducers/usuario_reducer.dart';
import 'package:autlog_erp_front/app/ti/domain/states/usuario_states.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockRepository extends Mock implements UsuarioRepository {}

void main() {
  final mockRepository = MockRepository();
  UsuarioReducer(mockRepository);

  group('Usuário detalhes state sucesso', () {
    final usuario = Usuario.empty();
    setUp(() {
      when(() => mockRepository.salvar(usuario)).thenAnswer((_) async {});
      when(() => mockRepository.alterar(usuario)).thenAnswer((_) async {});
      when(() => mockRepository.excluir(usuario)).thenAnswer((_) async {});
      when(() => mockRepository.alterarSenha('user.test', '123567890'))
          .thenAnswer((_) async {});
    });

    test('Deve enviar o evento salvar e retornar estado de sucesso', () {
      final state = usuarioDetalhesState;
      expect(
          state.buffer(2),
          completion([
            isA<UsuarioLoading>(),
            isA<UsuarioSuccess>(),
          ]));
      usuarioSalvar.setValue(usuario);
    });

    test('Deve enviar o evento alterar e retornar estado de sucesso', () {
      final state = usuarioDetalhesState;
      expect(
          state.buffer(2),
          completion([
            isA<UsuarioLoading>(),
            isA<UsuarioSuccess>(),
          ]));
      usuarioAlterar.setValue(usuario);
    });

    test('Deve enviar o evento excluir e retornar estado de sucesso', () {
      final state = usuarioDetalhesState;
      expect(
          state.buffer(2),
          completion([
            isA<UsuarioLoading>(),
            isA<UsuarioExcluirSuccess>(),
          ]));
      usuarioExcluir.setValue(usuario);
    });

    test('Deve enviar o evento alterar senha e retornar estado de sucesso', () {
      final state = usuarioDetalhesState;
      expect(
          state.buffer(2),
          completion([
            isA<UsuarioLoading>(),
            isA<UsuarioSuccess>(),
          ]));
      usuarioAlterarSenha
          .setValue((idUsuario: 'user.test', novaSenha: '123567890'));
    });
  });

  group('Usuário detalhes state erro', () {
    final usuario = Usuario.empty();
    setUp(() {
      when(() => mockRepository.salvar(usuario))
          .thenThrow(UsuarioSalvarError(''));
      when(() => mockRepository.alterar(usuario))
          .thenThrow(UsuarioAlterarError(''));
      when(() => mockRepository.excluir(usuario))
          .thenThrow(UsuarioExcluirError(''));
      when(() => mockRepository.alterarSenha('user.test', '123567890'))
          .thenThrow(UsuarioAlterarSenhaError(''));
    });

    test('Deve enviar o evento salvar e retornar estado de erro', () {
      final state = usuarioDetalhesState;
      expect(
          state.buffer(2),
          completion([
            isA<UsuarioLoading>(),
            isA<UsuarioError>(),
          ]));
      usuarioSalvar.setValue(usuario);
    });

    test('Deve enviar o evento alterar e retornar estado de erro', () {
      final state = usuarioDetalhesState;
      expect(
          state.buffer(2),
          completion([
            isA<UsuarioLoading>(),
            isA<UsuarioError>(),
          ]));
      usuarioAlterar.setValue(usuario);
    });

    test('Deve enviar o evento excluir e retornar estado de erro', () {
      final state = usuarioDetalhesState;
      expect(
          state.buffer(2),
          completion([
            isA<UsuarioLoading>(),
            isA<UsuarioError>(),
          ]));
      usuarioExcluir.setValue(usuario);
    });

    test('Deve enviar o evento alterar senha e retornar estado de erro', () {
      final state = usuarioDetalhesState;
      expect(
          state.buffer(2),
          completion([
            isA<UsuarioLoading>(),
            isA<UsuarioError>(),
          ]));
      usuarioAlterarSenha
          .setValue((idUsuario: 'user.test', novaSenha: '123567890'));
    });
  });
}
