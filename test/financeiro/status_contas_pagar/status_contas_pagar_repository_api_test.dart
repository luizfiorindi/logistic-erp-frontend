import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/data/status_contas_pagar_repository.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/data/status_contas_pagar_repository_api.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/entities/status_contas_pagar.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/errors/status_contas_pagar_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_output.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockHttpService extends Mock implements HttpService {}

void main() {
  late HttpService httpService;
  late StatusContasPagarRepository repository;
  const baseURL = 'financeiro/status_contas_pagar';

  setUp(() {
    httpService = MockHttpService();
    repository = StatusContasPagarRepositoryAPI(httpService);
  });

  group('Status Contas a Pagar Repository salvar |', () {
    const url = '$baseURL/salvar';
    test('Deve salvar um status contas a pagar', () {
      final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      final statusContasPagar = StatusContasPagar.empty();
      expect(repository.salvar(statusContasPagar), completion(isA<void>()));
    });

    test(
      'Não deve salvar um status contas a pagar com statuscode diferente de 200',
      () {
        final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 400);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => httpOutput);
        final statusContasPagar = StatusContasPagar.empty();
        expect(
          repository.salvar(statusContasPagar),
          throwsA(isA<StatusContasPagarSalvarError>()),
        );
      },
    );

    test(
      'Não deve salvar um status contas a pagar com erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        final statusContasPagar = StatusContasPagar.empty();
        expect(
          repository.salvar(statusContasPagar),
          throwsA(isA<StatusContasPagarSalvarError>()),
        );
      },
    );
  });

  group('Status Contas a Pagar Repository alterar |', () {
    const url = '$baseURL/alterar';
    test('Deve alterar um status contas a pagar', () {
      final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      final statusContasPagar = StatusContasPagar.empty();
      expect(repository.alterar(statusContasPagar), completion(isA<void>()));
    });

    test(
      'Não deve alterar um status contas a pagar com statuscode diferente de 200',
      () {
        final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 400);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => httpOutput);
        final statusContasPagar = StatusContasPagar.empty();
        expect(
          repository.alterar(statusContasPagar),
          throwsA(isA<StatusContasPagarAlterarError>()),
        );
      },
    );

    test(
      'Não deve alterar um status contas a pagar com erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        final statusContasPagar = StatusContasPagar.empty();
        expect(
          repository.alterar(statusContasPagar),
          throwsA(isA<StatusContasPagarAlterarError>()),
        );
      },
    );
  });

  group('Status Contas a Pagar Repository excluir |', () {
    const url = '$baseURL/excluir';
    test('Deve excluir um status contas a pagar', () {
      final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 200);
      const id = 1;
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      expect(repository.excluir(id), completion(isA<void>()));
    });

    test(
      'Não deve excluir um status contas a pagar com statuscode diferente de 200',
      () {
        final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 400);
        const id = 1;
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => httpOutput);
        expect(
          repository.excluir(id),
          throwsA(isA<StatusContasPagarExcluirError>()),
        );
      },
    );

    test(
      'Não deve excluir um status contas a pagar com erro de servidor (500)',
      () {
        const id = 1;
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        expect(
          repository.excluir(id),
          throwsA(isA<StatusContasPagarExcluirError>()),
        );
      },
    );
  });

  group('Status Contas a Pagar Repository consultar |', () {
    const url = '$baseURL/consultar';
    test('Deve consultar um status contas a pagar', () async {
      final statusContasPagar = StatusContasPagar(
        id: 1,
        descricao: 'teste',
        ativo: false,
      );
      final httpOutput =
          HttpOutput(data: statusContasPagar.toJson(), statusCode: 200);
      final (id, descricao) = (1, '');
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);

      final output = await repository.consultar(id, descricao);
      expect(output.id, 1);
      expect(output.descricao.toString(), 'TESTE');
      expect(output.ativo, false);
    });

    test(
      'Não deve consultar um status contas a pagar com statuscode diferente de 200',
      () {
        final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 404);
        final (id, descricao) = (1, '');
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => httpOutput);

        expect(
          repository.consultar(id, descricao),
          throwsA(isA<StatusContasPagarConsultarError>()),
        );
      },
    );

    test(
      'Não deve consultar um status contas a pagar com erro de servidor (500)',
      () {
        final (id, descricao) = (1, '');
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());

        expect(
          repository.consultar(id, descricao),
          throwsA(isA<StatusContasPagarConsultarError>()),
        );
      },
    );
  });

  group('Status Contas a Pagar Repository consultarVarios |', () {
    const url = '$baseURL/consultar_varios';
    test('Deve consultar vários status contas a pagar', () async {
      final data = [
        StatusContasPagar(id: 1, descricao: 'teste', ativo: false).toJson(),
        StatusContasPagar(id: 1, descricao: 'teste', ativo: false).toJson(),
        StatusContasPagar(id: 1, descricao: 'teste', ativo: false).toJson()
      ];
      final httpOutput = HttpOutput(
        data: {'status_cp_list': data},
        statusCode: 200,
      );
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      final output = await repository.consultarVarios();
      expect(output.length, 3);
      expect(output[0].id, 1);
      expect(output[0].descricao.toString(), 'TESTE');
      expect(output[0].ativo, false);
    });

    test(
      'Não deve consultar vários status contas a pagar com statuscode diferente de 200',
      () {
        final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 404);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => httpOutput);
        expect(
          repository.consultarVarios(),
          throwsA(isA<StatusContasPagarConsultarVariosError>()),
        );
      },
    );

    test(
      'Não deve consultar vários status contas a pagar com erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        expect(
          repository.consultarVarios(),
          throwsA(isA<StatusContasPagarConsultarVariosError>()),
        );
      },
    );
  });
}
