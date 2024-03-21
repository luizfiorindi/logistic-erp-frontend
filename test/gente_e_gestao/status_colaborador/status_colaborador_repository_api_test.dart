import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/data/status_colaborador_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/data/status_colaborador_repository_api.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/entities/status_colaborador.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/errors/status_colaborador_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_output.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockHttpService extends Mock implements HttpService {}

void main() {
  late HttpService httpService;
  late StatusColaboradorRepository repository;
  const baseURL = 'gente_e_gestao/status_colaborador';

  setUp(() {
    httpService = MockHttpService();
    repository = StatusColaboradorRepositoryAPI(httpService);
  });

  group('Status Colaborador Repository salvar |', () {
    const url = '$baseURL/salvar';
    test('Deve salvar um status colaborador', () {
      final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      final statusColaborador = StatusColaborador.empty();
      expect(repository.salvar(statusColaborador), completion(isA<void>()));
    });

    test(
      'Não deve salvar um status colaborador para statuscode diferente de 200',
      () {
        final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 400);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => httpOutput);
        final statusColaborador = StatusColaborador.empty();
        expect(
          repository.salvar(statusColaborador),
          throwsA(isA<StatusColaboradorSalvarError>()),
        );
      },
    );

    test(
      'Não deve salvar um status colaborador para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        final statusColaborador = StatusColaborador.empty();
        expect(
          repository.salvar(statusColaborador),
          throwsA(isA<StatusColaboradorSalvarError>()),
        );
      },
    );
  });

  group('Status Colaborador Repository alterar |', () {
    const url = '$baseURL/alterar';
    test('Deve alterar um status colaborador', () {
      final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      final statusColaborador = StatusColaborador.empty();
      expect(repository.alterar(statusColaborador), completion(isA<void>()));
    });

    test(
        'Não deve alterar um status colaborador para statuscode diferente de 200',
        () {
      final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 400);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      final statusColaborador = StatusColaborador.empty();
      expect(
        repository.alterar(statusColaborador),
        throwsA(isA<StatusColaboradorAlterarError>()),
      );
    });

    test('Não deve alterar um status colaborador para erro de servidor (500)',
        () {
      when(
        () => httpService.post(url, any(), null),
      ).thenThrow(RequestError());
      final statusColaborador = StatusColaborador.empty();
      expect(
        repository.alterar(statusColaborador),
        throwsA(isA<StatusColaboradorAlterarError>()),
      );
    });
  });

  group('Status Colaborador Repository excluir |', () {
    const url = '$baseURL/excluir';
    test('Deve excluir um status colaborador', () {
      final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      const id = 1;
      expect(repository.excluir(id), completion(isA<void>()));
    });

    test(
        'Não deve excluir um status colaborador para statuscode diferente de 200',
        () {
      final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 400);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      const id = 1;
      expect(
        repository.excluir(id),
        throwsA(isA<StatusColaboradorExcluirError>()),
      );
    });

    test('Não deve excluir um status colaborador para erro de servidor (500)',
        () {
      when(
        () => httpService.post(url, any(), null),
      ).thenThrow(RequestError());
      const id = 1;
      expect(
        repository.excluir(id),
        throwsA(isA<StatusColaboradorExcluirError>()),
      );
    });
  });

  group('Status Colaborador Repository consultar |', () {
    const url = '$baseURL/consultar';
    test('Deve consultar um status colaborador', () {
      final statusColaborador = StatusColaborador.empty();
      final json = statusColaborador.toJson();
      final httpOutput = HttpOutput(data: json, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      expect(
        repository.consultar(1, ''),
        completion(isA<StatusColaborador>()),
      );
    });

    test(
      'Não deve consultar um status colaborador para statuscode diferente de 200',
      () {
        final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 404);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => httpOutput);
        expect(
          repository.consultar(1, ''),
          throwsA(isA<StatusColaboradorConsultarError>()),
        );
      },
    );

    test(
      'Não deve consultar um status colaborador para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        expect(
          repository.consultar(1, ''),
          throwsA(isA<StatusColaboradorConsultarError>()),
        );
      },
    );
  });

  group('Status Colaborador Repository consultarVarios |', () {
    const url = '$baseURL/consultar_varios';
    test('Deve consultar vários status colaborador', () async {
      final statusColaborador = StatusColaborador.empty();
      final jsonList = [
        statusColaborador.toJson(),
        statusColaborador.toJson(),
        statusColaborador.toJson(),
      ];
      final httpOutput = HttpOutput(
        data: {'status_colaborador_list': jsonList},
        statusCode: 200,
      );
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      final output = await repository.consultarVarios();
      expect(output, isA<List<StatusColaborador>>());
      expect(output.length, 3);
    });

    test(
      'Não deve consultar vários status colaborador para statuscode diferente de 200',
      () {
        final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 404);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => httpOutput);
        expect(
          repository.consultarVarios(),
          throwsA(isA<StatusColaboradorConsultarVariosError>()),
        );
      },
    );

    test(
      'Não deve consultar vários status colaborador para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        expect(
          repository.consultarVarios(),
          throwsA(isA<StatusColaboradorConsultarVariosError>()),
        );
      },
    );
  });
}
