import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_output.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:autlog_erp_front/app/ti/data/notificacao_usuario_repository.dart';
import 'package:autlog_erp_front/app/ti/data/notificacao_usuario_repository_api.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/notificacao_usuario.dart';
import 'package:autlog_erp_front/app/ti/domain/errors/notificacao_usuario_errors.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockHttpService extends Mock implements HttpService {}

void main() {
  late HttpService httpService;
  late NotificacaoUsuarioRepository repository;
  group('Notificação Usuário Repository Consultar Notificações |', () {
    const url = 'notificacoes_usuario/consultar';
    setUp(() {
      httpService = MockHttpService();
      repository = NotificacaoUsuarioRepositoryAPI(httpService);
    });
    test('Deve consultar notificações com status code 200', () {
      const data = {'id_usuario': 'user.teste'};
      const dataOut = {
        'notificacoes': [
          {'id': 1, 'nome': 'Teste', 'descricao': 'Teste'}
        ]
      };
      final output = HttpOutput(data: dataOut, statusCode: 200);
      when(() => httpService.post(url, data, null))
          .thenAnswer((_) async => output);
      expect(repository.consultarNotificacoes('user.teste'),
          completion(isA<List<NotificacaoUsuario>>()));
    });

    test('Não deve consultar notificações com status code 404', () {
      const data = {'id_usuario': 'user.teste'};
      const dataOut = {'msg': 'Teste'};
      final output = HttpOutput(data: dataOut, statusCode: 404);
      when(() => httpService.post(url, data, null))
          .thenAnswer((_) async => output);
      expect(repository.consultarNotificacoes('user.teste'),
          throwsA(isA<ConsultarNotificacaoError>()));
    });

    test('Não deve consultar notificações para erro de servidor (500)', () {
      const data = {'id_usuario': 'user.teste'};
      when(() => httpService.post(url, data, null)).thenThrow(RequestError());
      expect(repository.consultarNotificacoes('user.teste'),
          throwsA(isA<ConsultarNotificacaoError>()));
    });
  });

  group('Notificação Usuário Repository Consultar Notificações Usuário |', () {
    const url = 'notificacoes_usuario/consultar_usuario';
    setUp(() {
      httpService = MockHttpService();
      repository = NotificacaoUsuarioRepositoryAPI(httpService);
    });

    test('Deve consultar notificações com status code 200', () {
      const data = {'id_usuario': 'user.teste'};
      const dataOut = {
        'notificacoes': [
          {'id': 1, 'nome': 'Teste', 'descricao': 'Teste', 'id_cad_email': 2}
        ]
      };
      final output = HttpOutput(data: dataOut, statusCode: 200);
      when(() => httpService.post(url, data, null))
          .thenAnswer((_) async => output);
      expect(repository.consultarNotificacoesUsuario('user.teste'),
          completion(isA<List<NotificacaoUsuario>>()));
    });

    test('Não deve consultar notificações com status code 404', () {
      const data = {'id_usuario': 'user.teste'};
      const dataOut = {'msg': ''};
      final output = HttpOutput(data: dataOut, statusCode: 404);
      when(() => httpService.post(url, data, null))
          .thenAnswer((_) async => output);
      expect(repository.consultarNotificacoesUsuario('user.teste'),
          throwsA(isA<ConsultarNotificacaoUsuarioError>()));
    });

    test('Não deve consultar notificações para erro de servidor (500)', () {
      const data = {'id_usuario': 'user.teste'};
      when(() => httpService.post(url, data, null)).thenThrow(RequestError());
      expect(repository.consultarNotificacoesUsuario('user.teste'),
          throwsA(isA<ConsultarNotificacaoUsuarioError>()));
    });
  });

  group('Notificação Usuário Repository Adicionar Notificação |', () {
    const url = 'notificacoes_usuario/adicionar';
    setUp(() {
      httpService = MockHttpService();
      repository = NotificacaoUsuarioRepositoryAPI(httpService);
    });

    test('Deve adicionar uma notificação com status code 200', () {
      const data = {'id_notificacao': 1, 'id_usuario': 'user.teste'};
      const dataOut = {'msg': ''};
      final output = HttpOutput(data: dataOut, statusCode: 200);
      when(() => httpService.post(url, data, null))
          .thenAnswer((_) async => output);
      final notificacao = NotificacaoUsuario(1, 'Teste', 'Teste', null);
      expect(repository.adicionarNotificacao(notificacao, 'user.teste'),
          completion(isA<void>()));
    });

    test('Não deve adicionar uma notificação com status code 400', () {
      const data = {'id_notificacao': 1, 'id_usuario': 'user.teste'};
      const dataOut = {'msg': ''};
      final output = HttpOutput(data: dataOut, statusCode: 400);
      when(() => httpService.post(url, data, null))
          .thenAnswer((_) async => output);
      final notificacao = NotificacaoUsuario(1, 'Teste', 'Teste', null);
      expect(repository.adicionarNotificacao(notificacao, 'user.teste'),
          throwsA(isA<AdicionarNotificacaoError>()));
    });

    test('Não deve adicionar uma notificação com erro de servidor (500)', () {
      const data = {'id_notificacao': 1, 'id_usuario': 'user.teste'};
      when(() => httpService.post(url, data, null)).thenThrow(RequestError());
      final notificacao = NotificacaoUsuario(1, 'Teste', 'Teste', null);
      expect(repository.adicionarNotificacao(notificacao, 'user.teste'),
          throwsA(isA<AdicionarNotificacaoError>()));
    });
  });

  group('Notificação Usuário Repository Remover Notificação |', () {
    const url = 'notificacoes_usuario/remover';
    setUp(() {
      httpService = MockHttpService();
      repository = NotificacaoUsuarioRepositoryAPI(httpService);
    });

    test('Deve remover uma notificação com status code 200', () {
      const data = {'id_cad_email': 2};
      const dataOut = {'msg': ''};
      final output = HttpOutput(data: dataOut, statusCode: 200);
      when(() => httpService.post(url, data, null))
          .thenAnswer((_) async => output);
      final notificacao = NotificacaoUsuario(1, 'Teste', 'Teste', 2);
      expect(
          repository.removerNotificacao(notificacao), completion(isA<void>()));
    });

    test('Não deve remover uma notificação com status code 400', () {
      const data = {'id_cad_email': 2};
      const dataOut = {'msg': ''};
      final output = HttpOutput(data: dataOut, statusCode: 400);
      when(() => httpService.post(url, data, null))
          .thenAnswer((_) async => output);
      final notificacao = NotificacaoUsuario(1, 'Teste', 'Teste', 2);
      expect(repository.removerNotificacao(notificacao),
          throwsA(isA<RemoverNotificacaoError>()));
    });

    test('Não deve remover uma notificação com erro de servidor (500)', () {
      const data = {'id_cad_email': 2};
      when(() => httpService.post(url, data, null)).thenThrow(RequestError());
      final notificacao = NotificacaoUsuario(1, 'Teste', 'Teste', 2);
      expect(repository.removerNotificacao(notificacao),
          throwsA(isA<RemoverNotificacaoError>()));
    });
  });
}
