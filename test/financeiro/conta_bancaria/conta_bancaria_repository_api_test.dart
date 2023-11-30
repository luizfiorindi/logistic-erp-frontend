import 'package:autlog_erp_front/app/financeiro/conta_bancaria/data/conta_bancaria_repository.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/data/conta_bancaria_repository_api.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/entities/conta_bancaria.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/errors/conta_bancaria_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_output.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockHttpService extends Mock implements HttpService {}

void main() {
  late HttpService httpService;
  late ContaBancariaRepository repository;

  setUp(() {
    httpService = MockHttpService();
    repository = ContaBancariaRepositoryAPI(httpService);
  });

  group('Conta Bancaria Repository salvar |', () {
    const url = 'financeiro/contas_bancaria/salvar';
    test('Deve salvar uma conta bancária', () {
      final output = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => output);
      final contaBancaria = ContaBancaria.empty();
      expect(repository.salvar(contaBancaria), completion(isA<void>()));
    });

    test(
      'Não deve salvar uma conta bancária para statuscode diferente de 200',
      () {
        final output = HttpOutput(data: {'msg': ''}, statusCode: 400);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => output);
        final contaBancaria = ContaBancaria.empty();
        expect(
          repository.salvar(contaBancaria),
          throwsA(isA<ContaBancariaSalvarError>()),
        );
      },
    );

    test(
      'Não deve salvar uma conta bancária para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        final contaBancaria = ContaBancaria.empty();
        expect(
          repository.salvar(contaBancaria),
          throwsA(isA<ContaBancariaSalvarError>()),
        );
      },
    );
  });

  group('Conta Bancaria Repository alterar |', () {
    const url = 'financeiro/contas_bancaria/alterar';
    test('Deve alterar uma conta bancária', () {
      final output = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => output);
      final contaBancaria = ContaBancaria.empty();
      expect(repository.alterar(contaBancaria), completion(isA<void>()));
    });

    test(
      'Não deve alterar uma conta bancária com statuscode diferente de 200',
      () {
        final output = HttpOutput(data: {'msg': ''}, statusCode: 400);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => output);
        final contaBancaria = ContaBancaria.empty();
        expect(
          repository.alterar(contaBancaria),
          throwsA(isA<ContaBancariaAlterarError>()),
        );
      },
    );

    test(
      'Não deve alterar uma conta bancária para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        final contaBancaria = ContaBancaria.empty();
        expect(
          repository.alterar(contaBancaria),
          throwsA(isA<ContaBancariaAlterarError>()),
        );
      },
    );
  });

  group('Conta Bancaria Repository consultar |', () {
    const url = 'financeiro/contas_bancaria/consultar';
    test('Deve consultar uma conta bancaria', () {
      final contaBancaria = ContaBancaria.empty();
      final data = {'conta_bancaria': contaBancaria.toJson()};
      final output = HttpOutput(data: data, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => output);
      expect(repository.consultar(1), completion(isA<ContaBancaria>()));
    });
    test(
      'Não deve consultar uma conta bancária com statuscode diferente de 200',
      () {
        final output = HttpOutput(data: {'msg': ''}, statusCode: 404);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => output);
        expect(
          repository.consultar(1),
          throwsA(isA<ContaBancariaConsultarError>()),
        );
      },
    );
    test(
      'Não deve consultar uma conta bancária para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        expect(
          repository.consultar(1),
          throwsA(isA<ContaBancariaConsultarError>()),
        );
      },
    );
  });

  group('Conta Bancaria Repository consultarVarios |', () {
    const url = 'financeiro/contas_bancaria/consultar_varios';
    test('Deve consultar várias contas bancária', () async {
      final json = {
        'contas_bancaria': [
          ContaBancaria.empty().toJson(),
          ContaBancaria.empty().toJson(),
          ContaBancaria.empty().toJson(),
        ]
      };
      final output = HttpOutput(data: json, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => output);
      final contasBancaria = await repository.consultarVarios();
      expect(contasBancaria.length, 3);
    });
    test(
      'Não deve consultar várias contas bancária com statuscode diferente de 200',
      () {
        final output = HttpOutput(data: {'msg': ''}, statusCode: 404);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => output);
        expect(
          repository.consultarVarios(),
          throwsA(isA<ContaBancariaConsultarVariosError>()),
        );
      },
    );
    test(
      'Não deve consultar várias contas bancária para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        expect(
          repository.consultarVarios(),
          throwsA(isA<ContaBancariaConsultarVariosError>()),
        );
      },
    );
  });
}
