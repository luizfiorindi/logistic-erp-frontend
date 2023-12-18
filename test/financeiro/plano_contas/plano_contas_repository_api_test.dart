import 'package:autlog_erp_front/app/financeiro/plano_contas/data/plano_contas_repository.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/data/plano_contas_repository_api.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/entities/plano_contas.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/errors/plano_contas_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_output.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockHttpService extends Mock implements HttpService {}

void main() {
  late HttpService httpService;
  late PlanoContasRepository repository;
  setUp(() {
    httpService = MockHttpService();
    repository = PlanoContasRepositoryAPI(httpService);
  });

  group('Plano de Contas Repository salvar |', () {
    const url = 'financeiro/plano_contas/salvar';
    test('Deve salvar um plano de contas', () {
      final output = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => output);
      final planoContas = PlanoContas.empty();
      expect(repository.salvar(planoContas), completion(isA<void>()));
    });

    test(
      'Não deve salvar um plano de contas para statuscode diferente de 200',
      () {
        final output = HttpOutput(data: {'msg': ''}, statusCode: 400);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => output);
        final planoContas = PlanoContas.empty();
        expect(
          repository.salvar(planoContas),
          throwsA(isA<PlanoContasSalvarError>()),
        );
      },
    );

    test(
      'Não deve salvar um plano de contas para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        final planoContas = PlanoContas.empty();
        expect(
          repository.salvar(planoContas),
          throwsA(isA<PlanoContasSalvarError>()),
        );
      },
    );
  });

  group('Plano de Contas Repository alterar |', () {
    const url = 'financeiro/plano_contas/alterar';
    test('Deve alterar um plano de contas', () {
      final output = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => output);
      final planoContas = PlanoContas.empty();
      expect(repository.alterar(planoContas), completion(isA<void>()));
    });

    test(
      'Não deve alterar um plano de contas para statuscode diferente de 200',
      () {
        final output = HttpOutput(data: {'msg': ''}, statusCode: 400);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => output);
        final planoContas = PlanoContas.empty();
        expect(
          repository.alterar(planoContas),
          throwsA(isA<PlanoContasAlterarError>()),
        );
      },
    );

    test(
      'Não deve alterar um plano de contas para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        final planoContas = PlanoContas.empty();
        expect(
          repository.alterar(planoContas),
          throwsA(isA<PlanoContasAlterarError>()),
        );
      },
    );
  });

  group('Plano de Contas Repository consultar |', () {
    const url = 'financeiro/plano_contas/consultar';
    test('Deve consultar um plano de contas', () {
      final json = PlanoContas.empty().toJson();
      final output = HttpOutput(data: json, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => output);
      expect(repository.consultar(1), completion(isA<PlanoContas>()));
    });

    test(
      'Não deve consultar um plano de contas para statuscode diferente de 200',
      () {
        final output = HttpOutput(data: {'msg': ''}, statusCode: 404);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => output);
        expect(
          repository.consultar(1),
          throwsA(isA<PlanoContasConsultarError>()),
        );
      },
    );

    test(
      'Não deve consultar um plano de contas para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        expect(
          repository.consultar(1),
          throwsA(isA<PlanoContasConsultarError>()),
        );
      },
    );
  });

  group('Plano de Contas Repository consultarVarios |', () {
    const url = 'financeiro/plano_contas/consultar_varios';
    test('Deve consultar vários planos de contas', () async {
      final json = [
        PlanoContas.empty().toJson(),
        PlanoContas.empty().toJson(),
        PlanoContas.empty().toJson(),
      ];
      final output = HttpOutput(
        data: {'planos_contas': json},
        statusCode: 200,
      );
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => output);
      final planosContas = await repository.consultarVarios();
      expect(planosContas.length, 3);
    });

    test(
      'Não deve consultar vários planos de contas para statuscode diferente de 200',
      () {
        final output = HttpOutput(data: {'msg': ''}, statusCode: 404);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => output);
        expect(
          repository.consultarVarios(),
          throwsA(isA<PlanoContasConsultarVariosError>()),
        );
      },
    );

    test(
      'Não deve consultar vários planos de contas para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        expect(
          repository.consultarVarios(),
          throwsA(isA<PlanoContasConsultarVariosError>()),
        );
      },
    );
  });
}
