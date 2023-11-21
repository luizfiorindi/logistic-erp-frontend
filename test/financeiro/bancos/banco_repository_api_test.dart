import 'package:autlog_erp_front/app/financeiro/bancos/data/banco_repository.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/data/banco_repository_api.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/entities/banco.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/errors/banco_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_output.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockHttpService extends Mock implements HttpService {}

void main() {
  late HttpService httpService;
  late BancoRepository repository;

  setUp(() {
    httpService = MockHttpService();
    repository = BancoRepositoryAPI(httpService);
  });

  group('Banco Repository Salvar |', () {
    const url = 'financeiro/banco/salvar';
    test('Deve salvar um banco', () {
      final output = HttpOutput(data: {'msg': ''}, statusCode: 200);
      const data = {'id': 1, 'nome': 'Teste', 'ativo': true};
      when(() => httpService.post(url, data, null))
          .thenAnswer((_) async => output);
      final banco = Banco(id: '1', nome: 'Teste', ativo: true);
      expect(repository.salvar(banco), completion(isA<void>()));
    });

    test('Não deve salvar um banco para status code diferente de 200', () {
      final output = HttpOutput(data: {'msg': ''}, statusCode: 400);
      const data = {'id': 1, 'nome': 'Teste', 'ativo': true};
      when(() => httpService.post(url, data, null))
          .thenAnswer((_) async => output);
      final banco = Banco(id: '1', nome: 'Teste', ativo: true);
      expect(repository.salvar(banco), throwsA(isA<SalvarBancoError>()));
    });

    test('Não deve salvar um banco para erro de sevidor (500)', () {
      const data = {'id': 1, 'nome': 'Teste', 'ativo': true};
      when(() => httpService.post(url, data, null)).thenThrow(RequestError());
      final banco = Banco(id: '1', nome: 'Teste', ativo: true);
      expect(repository.salvar(banco), throwsA(isA<SalvarBancoError>()));
    });
  });

  group('Banco Repository Alterar |', () {
    const url = 'financeiro/banco/alterar';
    test('Deve alterar um banco', () {
      const data = {'id': 1, 'nome': 'Teste', 'ativo': true};
      final output = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(() => httpService.post(url, data, null))
          .thenAnswer((_) async => output);
      final banco = Banco(id: '1', nome: 'Teste', ativo: true);
      expect(repository.alterar(banco), completion(isA<void>()));
    });

    test('Não deve alterar um banco com status code diferente de 200', () {
      const data = {'id': 1, 'nome': 'Teste', 'ativo': true};
      final output = HttpOutput(data: {'msg': ''}, statusCode: 400);
      when(() => httpService.post(url, data, null))
          .thenAnswer((_) async => output);
      final banco = Banco(id: '1', nome: 'Teste', ativo: true);
      expect(repository.alterar(banco), throwsA(isA<AlterarBancoError>()));
    });

    test('Não deve alterar um banco com erro de servidor (500)', () {
      const data = {'id': 1, 'nome': 'Teste', 'ativo': true};
      when(() => httpService.post(url, data, null)).thenThrow(RequestError());
      final banco = Banco(id: '1', nome: 'Teste', ativo: true);
      expect(repository.alterar(banco), throwsA(isA<AlterarBancoError>()));
    });
  });

  group('Banco Repository Consultar |', () {
    const url = 'financeiro/banco/consultar';
    test('Deve consultar um banco', () {
      const data = {'id': 1};
      final output = HttpOutput(
          data: {'id': 1, 'nome': 'Teste', 'ativo': true}, statusCode: 200);
      when(() => httpService.post(url, data, null))
          .thenAnswer((_) async => output);
      expect(repository.consultar(1), completion(isA<Banco>()));
    });

    test('Não deve consultar um banco com status code diferente de 200', () {
      const data = {'id': 0};
      final output = HttpOutput(data: {'msg': ''}, statusCode: 404);
      when(() => httpService.post(url, data, null))
          .thenAnswer((_) async => output);
      expect(repository.consultar(0), throwsA(isA<ConsultarBancoError>()));
    });

    test('Não deve consultar um banco com erro de servidor (500)', () {
      const data = {'id': 0};
      when(() => httpService.post(url, data, null)).thenThrow(RequestError());
      expect(repository.consultar(0), throwsA(isA<ConsultarBancoError>()));
    });
  });

  group('Banco Repository Consultar Vários |', () {
    const url = 'financeiro/banco/consultar_varios';
    test('Deve consultar vários bancos', () async {
      const dataOut = {
        'bancos': [
          {'id': 1, 'nome': 'Teste 1', 'ativo': true},
          {'id': 2, 'nome': 'Teste 2', 'ativo': true},
          {'id': 3, 'nome': 'Teste 3', 'ativo': true},
        ]
      };
      final output = HttpOutput(data: dataOut, statusCode: 200);
      when(() => httpService.post(url, {}, null))
          .thenAnswer((_) async => output);
      final bancos = await repository.consultarVarios();
      expect(bancos, isA<List<Banco>>());
      expect(bancos.length, 3);
    });

    test(
      'Não deve consultar vários bancos com status code diferente de 200',
      () {
        final output = HttpOutput(data: {'msg': ''}, statusCode: 404);
        when(() => httpService.post(url, {}, null))
            .thenAnswer((_) async => output);
        expect(repository.consultarVarios(),
            throwsA(isA<ConsultarVariosBancoError>()));
      },
    );

    test(
      'Não deve consultar vários bancos com erro de servidor (500)',
      () {
        when(() => httpService.post(url, {}, null)).thenThrow(RequestError());
        expect(repository.consultarVarios(),
            throwsA(isA<ConsultarVariosBancoError>()));
      },
    );
  });
}
