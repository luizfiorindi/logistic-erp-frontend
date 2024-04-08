import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/data/tipo_contrato_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/data/tipo_contrato_repository_api.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/entities/tipo_contrato.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/errors/tipo_contrato_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_output.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockHttpService extends Mock implements HttpService {}

void main() {
  late HttpService httpService;
  late TipoContratoRepository repository;
  const baseURL = 'gente_e_gestao/tipo_contrato';

  setUp(() {
    httpService = MockHttpService();
    repository = TipoContratoRepositoryAPI(httpService);
  });

  group('TipoContrato Repository salvar |', () {
    const url = '$baseURL/salvar';
    test('Deve salvar um tipo de contrato', () {
      final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      final tipoContrato = TipoContrato.empty();
      expect(repository.salvar(tipoContrato), completion(isA<void>()));
    });

    test(
      'Não deve salvar um tipo de contrato para statuscode diferente de 200',
      () {
        final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 400);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => httpOutput);
        final tipoContrato = TipoContrato.empty();
        expect(
          repository.salvar(tipoContrato),
          throwsA(isA<TipoContratoSalvarError>()),
        );
      },
    );

    test('Não deve salvar um tipo de contrato para erro de servidor (500)', () {
      when(
        () => httpService.post(url, any(), null),
      ).thenThrow(RequestError());
      final tipoContrato = TipoContrato.empty();
      expect(
        repository.salvar(tipoContrato),
        throwsA(isA<TipoContratoSalvarError>()),
      );
    });
  });

  group('TipoContrato Repository alterar |', () {
    const url = '$baseURL/alterar';
    test('Deve alterar um tipo de contrato', () {
      final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      final tipoContrato = TipoContrato.empty();
      expect(repository.alterar(tipoContrato), completion(isA<void>()));
    });

    test(
      'Não deve alterar um tipo de contrato para statuscode diferente de 200',
      () {
        final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 400);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => httpOutput);
        final tipoContrato = TipoContrato.empty();
        expect(
          repository.alterar(tipoContrato),
          throwsA(isA<TipoContratoaAlterarError>()),
        );
      },
    );

    test(
      'Não deve alterar um tipo de contrato para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        final tipoContrato = TipoContrato.empty();
        expect(
          repository.alterar(tipoContrato),
          throwsA(isA<TipoContratoaAlterarError>()),
        );
      },
    );
  });

  group('TipoContrato Repository excluir |', () {
    const url = '$baseURL/excluir';
    test('Deve excluir um tipo de contrato', () {
      final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      const id = 1;
      expect(repository.excluir(id), completion(isA<void>()));
    });

    test(
      'Não deve excluir um tipo de contrato para statuscode diferente de 200',
      () {
        final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 400);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => httpOutput);
        const id = 1;
        expect(
          repository.excluir(id),
          throwsA(isA<TipoContratoaExcluirError>()),
        );
      },
    );

    test(
      'Não deve excluir um tipo de contrato para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        const id = 1;
        expect(
          repository.excluir(id),
          throwsA(isA<TipoContratoaExcluirError>()),
        );
      },
    );
  });

  group('TipoContrato Repository consultar |', () {
    const url = '$baseURL/consultar';
    test('Deve consultar um tipo de contrato', () {
      final tipoContrato = TipoContrato.empty();
      final json = tipoContrato.toJson();
      final httpOutput = HttpOutput(data: json, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      final (int id, String desc) = (1, '');

      expect(repository.consultar(id, desc), completion(isA<TipoContrato>()));
    });

    test(
      'Não deve consultar um tipo de contrato para statuscode diferente de 200',
      () {
        final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 404);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => httpOutput);
        final (int id, String desc) = (1, '');
        expect(
          repository.consultar(id, desc),
          throwsA(isA<TipoContratoConsultarError>()),
        );
      },
    );

    test(
      'Não deve consultar um tipo de contrato para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        final (int id, String desc) = (1, '');
        expect(
          repository.consultar(id, desc),
          throwsA(isA<TipoContratoConsultarError>()),
        );
      },
    );
  });

  group('TipoContrato Repository consultarVarios |', () {
    const url = '$baseURL/consultar_varios';
    test('Deve consultar vários tipo de contrato', () async {
      final tipoContrato = TipoContrato.empty();
      final tipoContratoList = [
        tipoContrato.toJson(),
        tipoContrato.toJson(),
        tipoContrato.toJson(),
      ];
      final httpOutput = HttpOutput(
        data: {'tipo_contrato_list': tipoContratoList},
        statusCode: 200,
      );
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      final output = await repository.consultarVarios();
      expect(output, isA<List<TipoContrato>>());
      expect(output.length, 3);
    });

    test(
      'Não deve consultar vários tipo de contrato para statuscode diferente de 200',
      () {
        final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 404);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => httpOutput);
        expect(
          repository.consultarVarios(),
          throwsA(isA<TipoContratoConsultarVariosError>()),
        );
      },
    );

    test(
      'Não deve consultar vários tipo de contrato para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        expect(
          repository.consultarVarios(),
          throwsA(isA<TipoContratoConsultarVariosError>()),
        );
      },
    );
  });
}
