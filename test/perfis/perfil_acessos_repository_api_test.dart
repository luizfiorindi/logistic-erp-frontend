import 'dart:convert';

import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_output.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:autlog_erp_front/app/ti/data/perfil_acessos_repository.dart';
import 'package:autlog_erp_front/app/ti/data/perfil_acessos_repository_api.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/perfil.dart';
import 'package:autlog_erp_front/app/ti/domain/errors/perfil_acessos_errors.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockHttpService extends Mock implements HttpService {}

void main() {
  late HttpService httpService;
  late PerfilAcessosRepository repository;
  group('Perfil Acessos Repository Salvar |', () {
    const url = 'perfil_acessos/salvar';
    setUp(() {
      httpService = MockHttpService();
      repository = PerfilAcessosRepositoryAPI(httpService);
    });

    test('Deve executar o método salvar para statuscode 200', () {
      final perfil = Perfil.empty();
      final output = HttpOutput(data: {}, statusCode: 200);
      when(() => httpService.post(url, perfil.toJson(), null))
          .thenAnswer((_) async => output);
      expect(repository.salvar(perfil), completion(isA<void>()));
    });

    test('Deve executar o método salvar e lançar erro para statuscode 400', () {
      final perfil = Perfil.empty();
      final output = HttpOutput(data: {"msg": ""}, statusCode: 400);
      when(() => httpService.post(url, perfil.toJson(), null))
          .thenAnswer((_) async => output);
      expect(
          repository.salvar(perfil), throwsA(isA<PerfilAcessosSalvarError>()));
    });

    test(
        'Deve executar o método salvar e lançar erro para erro de servidor (500)',
        () {
      final perfil = Perfil.empty();
      when(() => httpService.post(url, perfil.toJson(), null))
          .thenThrow(RequestError());
      expect(
          repository.salvar(perfil), throwsA(isA<PerfilAcessosSalvarError>()));
    });
  });

  group('Perfil Acessos Repository Alterar |', () {
    const url = 'perfil_acessos/alterar';
    setUp(() {
      httpService = MockHttpService();
      repository = PerfilAcessosRepositoryAPI(httpService);
    });

    test('Deve executar o método alterar para statuscode 200', () {
      final perfil = Perfil.empty();
      final output = HttpOutput(data: {}, statusCode: 200);
      when(() => httpService.post(url, perfil.toJson(), null))
          .thenAnswer((_) async => output);
      expect(repository.alterar(perfil), completion(isA<void>()));
    });

    test('Deve executar o método alterar e lançar erro para statuscode 400',
        () {
      final perfil = Perfil.empty();
      final output = HttpOutput(data: {"msg": ""}, statusCode: 400);
      when(() => httpService.post(url, perfil.toJson(), null))
          .thenAnswer((_) async => output);
      expect(repository.alterar(perfil),
          throwsA(isA<PerfilAcessosAlterarError>()));
    });

    test(
        'Deve executar o método alterar e lançar erro para erro de servidor (500)',
        () {
      final perfil = Perfil.empty();
      when(() => httpService.post(url, perfil.toJson(), null))
          .thenThrow(RequestError());
      expect(repository.alterar(perfil),
          throwsA(isA<PerfilAcessosAlterarError>()));
    });
  });

  group('Perfil Acessos Repository Consultar |', () {
    const url = 'perfil_acessos/consultar';
    setUp(() {
      httpService = MockHttpService();
      repository = PerfilAcessosRepositoryAPI(httpService);
    });

    test('Deve executar o método consultar para statuscode 200', () {
      final data = jsonEncode({"id": 1});
      final dataoutput = Perfil.empty().toJson();
      final output = HttpOutput(data: dataoutput, statusCode: 200);
      when(() => httpService.post(url, data, null))
          .thenAnswer((_) async => output);
      expect(repository.consultar(1), completion(isA<Perfil>()));
    });

    test('Deve executar o método consultar e lançar erro para statuscode 400',
        () {
      final data = jsonEncode({"id": 1});
      final output = HttpOutput(data: {"msg": ""}, statusCode: 400);
      when(() => httpService.post(url, data, null))
          .thenAnswer((_) async => output);
      expect(
          repository.consultar(1), throwsA(isA<PerfilAcessosConsultarError>()));
    });

    test(
        'Deve executar o método consultar e lançar erro para erro de servidor (500)',
        () {
      when(() => httpService.post(url, any(), null)).thenThrow(RequestError());
      expect(
          repository.consultar(1), throwsA(isA<PerfilAcessosConsultarError>()));
    });
  });

  group('Perfil Acessos Repository Consultar Varios |', () {
    const url = 'perfil_acessos/consultar_varios';
    setUp(() {
      httpService = MockHttpService();
      repository = PerfilAcessosRepositoryAPI(httpService);
    });

    test('Deve executar o método consultarVarios para statuscode 200', () {
      final perfis = [Perfil.empty().toJson(), Perfil.empty().toJson()];
      final output = HttpOutput(data: {"perfis": perfis}, statusCode: 200);
      when(() => httpService.post(url, any(), null))
          .thenAnswer((_) async => output);
      expect(repository.consultarVarios(), completion(isA<List<Perfil>>()));
    });

    test(
        'Deve executar o método consultarVarios e lançar erro para statuscode 400',
        () {
      final output = HttpOutput(data: {"msg": ""}, statusCode: 400);
      when(() => httpService.post(url, any(), null))
          .thenAnswer((_) async => output);
      expect(repository.consultarVarios(),
          throwsA(isA<PerfilAcessosConsultarVariosError>()));
    });

    test(
        'Deve executar o método consultarVarios e lançar erro para erro de servidor (500)',
        () {
      when(() => httpService.post(url, any(), null)).thenThrow(RequestError());
      expect(repository.consultarVarios(),
          throwsA(isA<PerfilAcessosConsultarVariosError>()));
    });
  });
}
