import 'package:autlog_erp_front/app/gente_e_gestao/genero/data/genero_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/data/genero_repository_api.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/entities/genero.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/errors/genero_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_output.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockHttpService extends Mock implements HttpService {}

void main() {
  late HttpService httpService;
  late GeneroRepository repository;

  setUp(() {
    httpService = MockHttpService();
    repository = GeneroRepositoryAPI(httpService);
  });

  group('Genero Repository salvar |', () {
    const url = 'gente_e_gestao/genero/salvar';
    test('Deve salvar um gênero', () {
      final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((invocation) async => httpOutput);
      final genero = Genero.empty();
      expect(repository.salvar(genero), completion(isA<void>()));
    });

    test('Não deve salvar um gênero com statuscode diferente de 200', () {
      final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 400);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((invocation) async => httpOutput);
      final genero = Genero.empty();
      expect(repository.salvar(genero), throwsA(isA<GeneroSalvarError>()));
    });

    test('Não deve salvar um gênero para erro de servidor (500)', () {
      when(
        () => httpService.post(url, any(), null),
      ).thenThrow(RequestError());
      final genero = Genero.empty();
      expect(repository.salvar(genero), throwsA(isA<GeneroSalvarError>()));
    });
  });

  group('Genero Repository alterar |', () {
    const url = 'gente_e_gestao/genero/alterar';
    test('Deve alterar um gênero', () {
      final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      final genero = Genero.empty();
      expect(repository.alterar(genero), completion(isA<void>()));
    });

    test('Não deve alterar um gênero para statuscode diferente de 200', () {
      final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 400);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      final genero = Genero.empty();
      expect(repository.alterar(genero), throwsA(isA<GeneroAlterarError>()));
    });

    test('Não deve alterar um gênero para erro de servidor (500)', () {
      when(
        () => httpService.post(url, any(), null),
      ).thenThrow(RequestError());
      final genero = Genero.empty();
      expect(repository.alterar(genero), throwsA(isA<GeneroAlterarError>()));
    });
  });

  group('Genero Repository excluir |', () {
    const url = 'gente_e_gestao/genero/excluir';
    test('Deve excluir um gênero', () {
      final output = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => output);
      expect(repository.excluir(1), completion(isA<void>()));
    });

    test('Não deve excluir um gênero para status code diferente de 200', () {
      final output = HttpOutput(data: {'msg': ''}, statusCode: 400);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => output);
      expect(repository.excluir(1), throwsA(isA<GeneroExcluirError>()));
    });

    test('Não deve excluir um gênero para erro de servidor (500)', () {
      when(
        () => httpService.post(url, any(), null),
      ).thenThrow(RequestError());
      expect(repository.excluir(1), throwsA(isA<GeneroExcluirError>()));
    });
  });

  group('Genero Repository consultar |', () {
    const url = 'gente_e_gestao/genero/consultar';
    test('Deve consultar um gênero', () async {
      final data = {'id': 1, 'descricao': 'teste', 'ativo': true};
      final httpOutput = HttpOutput(data: data, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      final output = await repository.consultar(1, '');
      expect(output.ativo, true);
      expect(output.descricao.toString(), 'TESTE');
      expect(output.id, 1);
    });

    test('Não deve consultar um gênero para statuscode diferente de 200', () {
      final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 404);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      expect(repository.consultar(1, ''), throwsA(isA<GeneroConsultarError>()));
    });

    test('Não deve consultar um gênero para erro de servidor (500)', () {
      when(
        () => httpService.post(url, any(), null),
      ).thenThrow(RequestError());
      expect(repository.consultar(1, ''), throwsA(isA<GeneroConsultarError>()));
    });
  });

  group('Genero Repository consultarVarios |', () {
    const url = 'gente_e_gestao/genero/consultar_varios';
    test('Deve consultar vários gêneros', () async {
      final data = [
        {'id': 1, 'descricao': 'teste1', 'ativo': true},
        {'id': 1, 'descricao': 'teste1', 'ativo': true},
        {'id': 1, 'descricao': 'teste1', 'ativo': true},
      ];
      final httpOutput = HttpOutput(data: {'generos': data}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      final output = await repository.consultarVarios();
      expect(output.length, 3);
      expect(output[0].id, 1);
      expect(output[1].id, 1);
      expect(output[2].id, 1);
      expect(output[0].ativo, true);
      expect(output[1].ativo, true);
      expect(output[2].ativo, true);
      expect(output[0].descricao.toString(), 'TESTE1');
      expect(output[1].descricao.toString(), 'TESTE1');
      expect(output[2].descricao.toString(), 'TESTE1');
    });

    test(
      'Não deve consultar vários gêneros para statuscode diferente de 200',
      () {
        final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 404);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => httpOutput);
        expect(
          repository.consultarVarios(),
          throwsA(isA<GeneroConsultarVariosError>()),
        );
      },
    );

    test(
      'Não deve consultar vários gêneros para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        expect(
          repository.consultarVarios(),
          throwsA(isA<GeneroConsultarVariosError>()),
        );
      },
    );
  });
}
