import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/data/tipo_salario_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/data/tipo_salario_repository_api.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/entities/tipo_salario.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/errors/tipo_salario_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_output.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockHttpService extends Mock implements HttpService {}

void main() {
  late HttpService httpService;
  late TipoSalarioRepository repository;
  final tipoSalario = TipoSalario.empty();
  const baseURL = 'gente_e_gestao/tipo_salario';
  setUp(() {
    httpService = MockHttpService();
    repository = TipoSalarioRepositoryAPI(httpService);
  });
  group('Tipo Salário Repository salvar |', () {
    const url = '$baseURL/salvar';
    test('Deve salvar um tipo de salário', () {
      final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      expect(repository.salvar(tipoSalario), completion(isA<void>()));
    });

    test(
      'Não deve salvar um tipo de salário para statuscode diferente de 200',
      () {
        final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 400);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => httpOutput);
        expect(
          repository.salvar(tipoSalario),
          throwsA(isA<TipoSalarioSalvarError>()),
        );
      },
    );

    test('Não deve salvar um tipo de salário para erro de servidor (500)', () {
      when(
        () => httpService.post(url, any(), null),
      ).thenThrow(RequestError());
      expect(
        repository.salvar(tipoSalario),
        throwsA(isA<TipoSalarioSalvarError>()),
      );
    });
  });

  group('Tipo Salário Repository alterar |', () {
    const url = '$baseURL/alterar';
    test('Deve alterar um tipo de salário', () {
      final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      expect(repository.alterar(tipoSalario), completion(isA<void>()));
    });

    test(
      'Não deve alterar um tipo de salário para statuscode diferente de 200',
      () {
        final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 400);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => httpOutput);
        expect(
          repository.alterar(tipoSalario),
          throwsA(isA<TipoSalarioAlterarError>()),
        );
      },
    );

    test(
      'Não deve alterar um tipo de salário para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        expect(
          repository.alterar(tipoSalario),
          throwsA(isA<TipoSalarioAlterarError>()),
        );
      },
    );
  });

  group('Tipo Salário Repository excluir |', () {
    const url = '$baseURL/excluir';
    test('Deve excluir um tipo de salário', () {
      final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      expect(repository.excluir(1), completion(isA<void>()));
    });

    test(
      'Não deve excluir um tipo de salário para statuscode diferente de 200',
      () {
        final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 400);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => httpOutput);
        expect(repository.excluir(1), throwsA(isA<TipoSalarioExcluirError>()));
      },
    );
    test(
      'Não deve excluir um tipo de salário para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        expect(repository.excluir(1), throwsA(isA<TipoSalarioExcluirError>()));
      },
    );
  });

  group('Tipo Salário Repository consultar |', () {
    const url = '$baseURL/consultar';
    test('Deve consultar um tipo de salário', () {
      final json = tipoSalario.toJson();
      final httpOutput = HttpOutput(data: json, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      expect(repository.consultar(1, null), completion(isA<TipoSalario>()));
    });

    test(
      'Não deve consultar um tipo de salário para statuscode diferente de 200',
      () {
        final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 404);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => httpOutput);
        expect(
          repository.consultar(1, null),
          throwsA(isA<TipoSalarioConsultarError>()),
        );
      },
    );

    test(
      'Não deve consultar um tipo de salário para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        expect(
          repository.consultar(1, null),
          throwsA(isA<TipoSalarioConsultarError>()),
        );
      },
    );
  });

  group('Tipo Salário Repository consultarVarios |', () {
    const url = '$baseURL/consultar_varios';
    test('Deve consultar vários tipo salário', () async {
      final jsonList = [
        tipoSalario.toJson(),
        tipoSalario.toJson(),
        tipoSalario.toJson(),
      ];
      final httpOutput = HttpOutput(
        data: {'tipo_salario_list': jsonList},
        statusCode: 200,
      );
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      final output = await repository.consultarVarios();
      expect(output.length, 3);
      expect(output[0].id, -1);
      expect(output[0].descricao.toString(), '');
      expect(output[0].ativo, true);
    });

    test(
      'Não deve consultar vários tipo salário para statuscode diferente de 200',
      () {
        final htpOutput = HttpOutput(data: {'msg': ''}, statusCode: 404);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => htpOutput);
        expect(
          repository.consultarVarios(),
          throwsA(isA<TipoSalarioConsultarVariosError>()),
        );
      },
    );

    test(
      'Não deve consultar vários tipo salário para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        expect(
          repository.consultarVarios(),
          throwsA(isA<TipoSalarioConsultarVariosError>()),
        );
      },
    );
  });
}
