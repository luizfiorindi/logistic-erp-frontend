import 'dart:convert';

import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_output.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:autlog_erp_front/app/ti/data/usuario_repository.dart';
import 'package:autlog_erp_front/app/ti/data/usuario_repository_api.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/usuario.dart';
import 'package:autlog_erp_front/app/ti/domain/errors/usuario_errors.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockHttpService extends Mock implements HttpService {}

void main() {
  late HttpService httpService;
  late UsuarioRepository repository;

  group('Usuário Repository Alterar |', () {
    final usuario200 = Usuario.empty();
    usuario200.setID('user.test200');
    final usuario400 = Usuario.empty();
    usuario400.setID('user.test400');
    final usuario500 = Usuario.empty();
    setUp(() {
      httpService = MockHttpService();
      repository = UsuarioRepositoryApi(httpService);
      const url = 'usuarios/alterar';
      final output200 = HttpOutput(data: {"status": true}, statusCode: 200);
      final output400 =
          HttpOutput(data: {"status": false, "msg": ""}, statusCode: 400);
      when(() => httpService.post(url, usuario200.toJson(), null))
          .thenAnswer((_) async => output200);
      when(() => httpService.post(url, usuario400.toJson(), null))
          .thenAnswer((_) async => output400);
      when(() => httpService.post(url, usuario500.toJson(), null))
          .thenThrow(RequestError());
    });

    test('Deve executar o método alterar para statuscode 200', () {
      expect(repository.alterar(usuario200), completion(isA<void>()));
    });

    test('Deve executar o método alterar e lançar erro para statuscode 400',
        () {
      expect(
          repository.alterar(usuario400), throwsA(isA<UsuarioAlterarError>()));
    });

    test(
        'Deve executar o método alterar e lançar erro para erro de servidor (500)',
        () {
      expect(
          repository.alterar(usuario500), throwsA(isA<UsuarioAlterarError>()));
    });
  });

  group('Usuário Repository alterarSenha |', () {
    setUp(() {
      httpService = MockHttpService();
      repository = UsuarioRepositoryApi(httpService);
      const url = 'usuarios/alterar_senha';
      final data200 =
          jsonEncode({"id_usuario": "user.test", "nova_senha": "123"});
      final data400 =
          jsonEncode({"id_usuario": "user.invalido", "nova_senha": ""});
      final data500 =
          jsonEncode({"id_usuario": "user.invalido500", "nova_senha": ""});
      final output200 = HttpOutput(data: {"status": true}, statusCode: 200);
      final output400 =
          HttpOutput(data: {"status": false, "msg": ""}, statusCode: 400);
      when(() => httpService.post(url, data200, null))
          .thenAnswer((_) async => output200);
      when(() => httpService.post(url, data400, null))
          .thenAnswer((_) async => output400);
      when(() => httpService.post(url, data500, null))
          .thenThrow(RequestError());
    });

    test('Deve executar o método alterarSenha para statuscode 200', () {
      expect(
          repository.alterarSenha('user.test', '123'), completion(isA<void>()));
    });

    test(
        'Deve executar o método alterarSenha e lançar erro para statuscode  400',
        () {
      expect(repository.alterarSenha('user.invalido', ''),
          throwsA(isA<UsuarioAlterarSenhaError>()));
    });

    test(
        'Deve executar o método alterarSenha e lançar erro para erro de servidor (500)',
        () {
      expect(repository.alterarSenha('user.invalido500', ''),
          throwsA(isA<UsuarioAlterarSenhaError>()));
    });
  });

  group('Usuário Repository Consultar |', () {
    setUp(() {
      httpService = MockHttpService();
      repository = UsuarioRepositoryApi(httpService);
      const url = 'usuarios/consultar';
      final data200 = jsonEncode({"id_usuario": "user.test"});
      final dataOutput = {"usuario": Usuario.empty().toJson()};
      final data400 = jsonEncode({"id_usuario": "user.test400"});
      final data500 = jsonEncode({"id_usuario": "user.test500"});
      dataOutput["usuario"]!["data_altera_senha"] = '';
      final output200 = HttpOutput(data: dataOutput, statusCode: 200);
      final output400 = HttpOutput(data: {"msg": ''}, statusCode: 400);
      when(() => httpService.post(url, data200, null))
          .thenAnswer((_) async => output200);
      when(() => httpService.post(url, data400, null))
          .thenAnswer((_) async => output400);
      when(() => httpService.post(url, data500, null))
          .thenThrow(RequestError());
    });

    test('Deve executar o método consultar para statuscode 200', () {
      expect(repository.consultar('user.test'), completion(isA<Usuario>()));
    });

    test('Deve executar o método consultar e lançar erro para statuscode 400',
        () {
      expect(repository.consultar('user.test400'),
          throwsA(isA<UsuarioConsultarError>()));
    });

    test(
        'Deve executar o método consultar e lançar erro para erro de servidor (500)',
        () {
      expect(repository.consultar('user.test500'),
          throwsA(isA<UsuarioConsultarError>()));
    });
  });

  group('Usuário Repository Excluir |', () {
    setUp(() {
      httpService = MockHttpService();
      repository = UsuarioRepositoryApi(httpService);
      const url = 'usuarios/excluir';
      final data200 = jsonEncode({'id_usuario': 'USER.TEST'});
      final data400 = jsonEncode({'id_usuario': 'USER.TEST400'});
      final data500 = jsonEncode({'id_usuario': 'USER.TEST500'});
      final output200 = HttpOutput(data: {"status": true}, statusCode: 200);
      final output400 = HttpOutput(data: {"status": false}, statusCode: 400);
      when(() => httpService.post(url, data200, null))
          .thenAnswer((_) async => output200);
      when(() => httpService.post(url, data400, null))
          .thenAnswer((_) async => output400);
      when(() => httpService.post(url, data500, null))
          .thenThrow(RequestError());
    });

    test('Deve executar o método excluir para statuscode 200', () {
      final usuario = Usuario.empty();
      usuario.setID('user.test');
      expect(repository.excluir(usuario), completion(isA<void>()));
    });

    test('Deve executar o método excluir e lançar erro para statuscode 400',
        () {
      final usuario = Usuario.empty();
      usuario.setID('user.test400');
      expect(repository.excluir(usuario), throwsA(isA<UsuarioExcluirError>()));
    });

    test(
        'Deve executar o método excluir e lançar erro para erro de servidor (500)',
        () {
      final usuario = Usuario.empty();
      usuario.setID('user.test500');
      expect(repository.excluir(usuario), throwsA(isA<UsuarioExcluirError>()));
    });
  });

  group('Usuário Repository Salvar |', () {
    final usuario200 = Usuario.empty();
    usuario200.setID('user.test');
    final usuario400 = Usuario.empty();
    usuario200.setID('user.test400');
    final usuario500 = Usuario.empty();
    usuario200.setID('user.test500');
    setUp(() {
      httpService = MockHttpService();
      repository = UsuarioRepositoryApi(httpService);
      const url = 'usuarios/salvar';
      final data200 = usuario200.toJson();
      final data400 = usuario400.toJson();
      final data500 = usuario500.toJson();
      final output200 = HttpOutput(data: {"status": true}, statusCode: 200);
      final output400 =
          HttpOutput(data: {"status": false, "msg": ""}, statusCode: 400);
      when(() => httpService.post(url, data200, null))
          .thenAnswer((_) async => output200);
      when(() => httpService.post(url, data400, null))
          .thenAnswer((_) async => output400);
      when(() => httpService.post(url, data500, null))
          .thenThrow(RequestError());
    });

    test('Deve executar o método salvar para statuscode 200', () {
      expect(repository.salvar(usuario200), completion(isA<void>()));
    });

    test('Deve executar o método salvar e lançar erro para statuscode 400', () {
      expect(repository.salvar(usuario400), throwsA(isA<UsuarioSalvarError>()));
    });

    test(
        'Deve executar o método salvar e lançar erro para erro de servidor (500)',
        () {
      expect(repository.salvar(usuario500), throwsA(isA<UsuarioSalvarError>()));
    });
  });

  group('Usuário Repository Consultar Varios |', () {
    const url = 'usuarios/consultar_varios';
    setUp(() {
      httpService = MockHttpService();
      repository = UsuarioRepositoryApi(httpService);
    });

    test('Deve executar o método consultarVarios para statuscode 200', () {
      final usuario1 = Usuario.empty().toJson();
      usuario1['data_altera_senha'] = '';
      final usuario2 = Usuario.empty().toJson();
      usuario2['data_altera_senha'] = '';
      final usuarios = HttpOutput(data: {
        'usuarios': [usuario1, usuario2]
      }, statusCode: 200);
      when(() => httpService.post(url, jsonEncode({}), null))
          .thenAnswer((_) async => usuarios);
      expect(repository.consultarVarios(), completion(isA<List<Usuario>>()));
    });

    test(
        'Deve executar o método consultarVarios e lançar erro para statuscode 400',
        () {
      final output = HttpOutput(data: {"msg": ""}, statusCode: 400);
      when(() => httpService.post(url, jsonEncode({}), null))
          .thenAnswer((_) async => output);
      expect(
          repository.consultarVarios(), throwsA(isA<UsuarioConsultarError>()));
    });

    test(
        'Deve executar o método consultarVarios e lançar erro para erro de servidor (500)',
        () {
      when(() => httpService.post(url, jsonEncode({}), null))
          .thenThrow(RequestError());
      expect(
          repository.consultarVarios(), throwsA(isA<UsuarioConsultarError>()));
    });
  });
}
