import 'package:autlog_erp_front/app/ti/data/notificacao_usuario_repository.dart';
import 'package:autlog_erp_front/app/ti/domain/atoms/notificacao_usuario_atoms.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/notificacao_usuario.dart';
import 'package:autlog_erp_front/app/ti/domain/errors/notificacao_usuario_errors.dart';
import 'package:autlog_erp_front/app/ti/domain/reducers/notificacao_usuario_reducer.dart';
import 'package:autlog_erp_front/app/ti/domain/states/notificacao_usuario_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockRepository extends Mock implements NotificacaoUsuarioRepository {}

void main() {
  final repository = MockRepository();
  NotificacaoUsuarioReducer(repository);
  group('Notificação Usuário Consultar Disponíveis |', () {
    test('Deve fazer uma consulta de notificações', () {
      when(() => repository.consultarNotificacoes('user.teste'))
          .thenAnswer((_) async => []);
      final state = notificacaoUsuarioState;
      expect(
          state.buffer(2),
          completion([
            isA<NotificacaoUsuarioLoadingState>(),
            isA<NotificacaoUsuarioInitialState>(),
          ]));
      notificacaoUsuarioConsultarDisponiveis
          .setValue((idUsuario: 'user.teste'));
    });

    test('Não deve fazer uma consulta de notificaçoes e retornar erro', () {
      when(() => repository.consultarNotificacoes('user.teste'))
          .thenThrow(ConsultarNotificacaoError(''));
      final state = notificacaoUsuarioState;
      expect(
          state.buffer(2),
          completion([
            isA<NotificacaoUsuarioLoadingState>(),
            isA<NotificacaoUsuarioErrorState>(),
          ]));
      notificacaoUsuarioConsultarDisponiveis
          .setValue((idUsuario: 'user.teste'));
    });
  });

  group('Notificação Usuário Consultar Atribuídas |', () {
    test('Deve fazer uma consulta de notificações', () {
      when(() => repository.consultarNotificacoesUsuario('user.teste'))
          .thenAnswer((_) async => []);
      final state = notificacaoUsuarioState;
      expect(
          state.buffer(2),
          completion([
            isA<NotificacaoUsuarioLoadingState>(),
            isA<NotificacaoUsuarioInitialState>(),
          ]));
      notificacaoUsuarioConsultarAtribuidas.setValue((idUsuario: 'user.teste'));
    });

    test('Não deve fazer uma consulta de notificações e retornar erro', () {
      when(() => repository.consultarNotificacoesUsuario('user.teste'))
          .thenThrow(ConsultarNotificacaoUsuarioError(''));
      final state = notificacaoUsuarioState;
      expect(
          state.buffer(2),
          completion([
            isA<NotificacaoUsuarioLoadingState>(),
            isA<NotificacaoUsuarioErrorState>(),
          ]));
      notificacaoUsuarioConsultarAtribuidas.setValue((idUsuario: 'user.teste'));
    });
  });

  group('Notificação Usuário Adicionar |', () {
    test('Deve adicionar uma notificação', () {
      final notificacao = NotificacaoUsuario(1, 'Teste', 'Teste', null);
      when(() => repository.adicionarNotificacao(notificacao, 'user.teste'))
          .thenAnswer((_) async {});
      final state = notificacaoUsuarioState;
      expect(
          state.buffer(2),
          completion([
            isA<NotificacaoUsuarioLoadingState>(),
            isA<NotificacaoUsuarioSuccessState>(),
          ]));
      notificacaoUsuarioAdicionar
          .setValue((notificacao: notificacao, idUsuario: 'user.teste'));
    });

    test('Não deve adicionar uma notificação e retornar erro', () {
      final notificacao = NotificacaoUsuario(1, 'Teste', 'Teste', null);
      when(() => repository.adicionarNotificacao(notificacao, 'user.teste'))
          .thenThrow(AdicionarNotificacaoError(''));
      final state = notificacaoUsuarioState;
      expect(
          state.buffer(2),
          completion([
            isA<NotificacaoUsuarioLoadingState>(),
            isA<NotificacaoUsuarioErrorState>(),
          ]));
      notificacaoUsuarioAdicionar
          .setValue((notificacao: notificacao, idUsuario: 'user.teste'));
    });
  });

  group('Notificação Usuário Remover |', () {
    test('Deve remover uma notificação', () {
      final notificacao = NotificacaoUsuario(1, 'Teste', 'Teste', 2);
      when(() => repository.removerNotificacao(notificacao))
          .thenAnswer((_) async {});
      final state = notificacaoUsuarioState;
      expect(
          state.buffer(2),
          completion([
            isA<NotificacaoUsuarioLoadingState>(),
            isA<NotificacaoUsuarioSuccessState>(),
          ]));
      notificacaoUsuarioRemover.setValue(notificacao);
    });

    test('Não deve remover uma notificação e retornar erro', () {
      final notificacao = NotificacaoUsuario(1, 'Teste', 'Teste', 2);
      when(() => repository.removerNotificacao(notificacao))
          .thenThrow(RemoverNotificacaoError(''));
      final state = notificacaoUsuarioState;
      expect(
          state.buffer(2),
          completion([
            isA<NotificacaoUsuarioLoadingState>(),
            isA<NotificacaoUsuarioErrorState>(),
          ]));
      notificacaoUsuarioRemover.setValue(notificacao);
    });
  });
}
