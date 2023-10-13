import 'dart:convert';

import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_output.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:autlog_erp_front/app/ti/data/perfil_acessos_repository.dart';
import 'package:autlog_erp_front/app/ti/data/perfil_usuario_repository_api.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/perfil.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/perfil_usuario.dart';
import 'package:autlog_erp_front/app/ti/domain/errors/perfil_usuario_errors.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockPerfilAcessosRepository extends Mock
    implements PerfilAcessosRepository {}

class MockHttpService extends Mock implements HttpService {}

void main() {
  late MockPerfilAcessosRepository mockPerfilAcessosRepository;
  late MockHttpService mockHttpService;
  late PerfilUsuarioRepositoryAPI repository;

  group('Perfil Usuário Repository Adicionar |', () {
    setUp(() {
      mockPerfilAcessosRepository = MockPerfilAcessosRepository();
      mockHttpService = MockHttpService();
      const url = 'perfil_usuario/adicionar';
      final data200 = jsonEncode({"id_usuario": "user.test", "id_perfil": 1});
      final data404 =
          jsonEncode({"id_usuario": "user.invalido1", "id_perfil": 1});
      final data500 =
          jsonEncode({"id_usuario": "user.invalido2", "id_perfil": 1});
      final output200 = HttpOutput(data: {"msg": "Sucesso"}, statusCode: 200);
      final output404 = HttpOutput(data: {"msg": "Erro"}, statusCode: 404);
      when(() => mockHttpService.post(url, data200, null))
          .thenAnswer((_) async => output200);
      when(() => mockHttpService.post(url, data404, null))
          .thenAnswer((_) async => output404);
      when(() => mockHttpService.post(url, data500, null))
          .thenThrow(RequestError());
      repository = PerfilUsuarioRepositoryAPI(
          mockHttpService, mockPerfilAcessosRepository);
    });

    test('Deve executar o método adicionar para statuscode 200 ', () {
      expect(repository.adicionar('user.test', 1), completion(isA<void>()));
    });

    test('Deve executar o método adicionar e lançar erro para statuscode 404',
        () {
      expect(repository.adicionar('user.invalido1', 1),
          throwsA(isA<PerfilUsuarioAdicionarError>()));
    });

    test(
        'Deve executar o método adicionar e lançar erro para erro de servidor (500)',
        () {
      expect(repository.adicionar('user.invalido2', 1),
          throwsA(isA<PerfilUsuarioAdicionarError>()));
    });
  });

  group('Perfil Usuário Repository Remover |', () {
    setUp(() {
      mockPerfilAcessosRepository = MockPerfilAcessosRepository();
      mockHttpService = MockHttpService();
      const url = 'perfil_usuario/remover';
      final data200 = jsonEncode({"id_usuario": "user.test", "id_perfil": 1});
      final output200 = HttpOutput(data: {"msg": ''}, statusCode: 200);
      final data404 =
          jsonEncode({"id_usuario": "user.invalido", "id_perfil": 1});
      final data500 =
          jsonEncode({"id_usuario": "user.invalido2", "id_perfil": 1});
      when(() => mockHttpService.post(url, data200, null))
          .thenAnswer((_) async => output200);
      when(() => mockHttpService.post(url, data404, null))
          .thenThrow(PerfilUsuarioRemoverError(''));
      when(() => mockHttpService.post(url, data500, null))
          .thenThrow(RequestError());
      repository = PerfilUsuarioRepositoryAPI(
          mockHttpService, mockPerfilAcessosRepository);
    });

    test('Deve executar o método remover para statuscode 200', () {
      expect(repository.remover('user.test', 1), completion(isA<void>()));
    });

    test('Deve executar o método remover e lançar erro para statuscode 404',
        () {
      expect(repository.remover('user.invalido', 1),
          throwsA(isA<PerfilUsuarioRemoverError>()));
    });

    test(
        'Deve executar o método remover e lançar erro para erro de servidor (500)',
        () {
      expect(repository.remover('user.invalido2', 1),
          throwsA(isA<PerfilUsuarioRemoverError>()));
    });
  });

  group('Perfil Usuário Repository Consultar |', () {
    setUp(() {
      mockPerfilAcessosRepository = MockPerfilAcessosRepository();
      mockHttpService = MockHttpService();
      const url = 'perfil_usuario/consultar';
      final data200 = jsonEncode({"id_usuario": "user.test"});
      final output200 = HttpOutput(data: {
        "id_usuario": "user.test",
        "perfis_usuario": [
          {"id": 1, "nome": "Perfil 1"},
          {"id": 2, "nome": "Perfil 2"}
        ]
      }, statusCode: 200);
      final data404 = jsonEncode({"id_usuario": "user.test2"});
      final output404 = HttpOutput(data: {"msg": ''}, statusCode: 404);
      final data400 = jsonEncode({"id_usuario": "user.invalido"});
      final data500 = jsonEncode({"id_usuario": "user.invalido2"});
      when(() => mockPerfilAcessosRepository.consultarVarios())
          .thenAnswer((_) async => [Perfil.empty(), Perfil.empty()]);
      when(() => mockHttpService.post(url, data200, null))
          .thenAnswer((_) async => output200);
      when(() => mockHttpService.post(url, data404, null))
          .thenAnswer((_) async => output404);
      repository = PerfilUsuarioRepositoryAPI(
          mockHttpService, mockPerfilAcessosRepository);
      when(() => mockHttpService.post(url, data400, null))
          .thenThrow(PerfilUsuarioConsultarError(''));
      when(() => mockHttpService.post(url, data500, null))
          .thenThrow(RequestError());
    });

    test('Deve executar o método consultar para statuscode 200', () {
      expect(
          repository.consultar('user.test'), completion(isA<PerfilUsuario>()));
    });

    test('Deve executar o método consultar para statuscode 404', () {
      expect(
          repository.consultar('user.test2'), completion(isA<PerfilUsuario>()));
    });

    test('Deve executar o método consultar e lançar erro para statuscode 400',
        () {
      expect(repository.consultar('user.invalido'),
          throwsA(isA<PerfilUsuarioConsultarError>()));
    });

    test(
        'Deve executar o método consultar e lancar erro para erro de servidor (500)',
        () {
      expect(repository.consultar('user.invalido2'),
          throwsA(isA<PerfilUsuarioConsultarError>()));
    });
  });
}
