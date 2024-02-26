import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/data/tipo_conta_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/data/tipo_conta_repository_api.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/entities/tipo_conta.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/errors/tipo_conta_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_output.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockHttpService extends Mock implements HttpService {}

void main() {
  late HttpService httpService;
  late TipoContaRepository repository;
  const baseURL = 'gente_e_gestao/tipo_conta';

  setUp(() {
    httpService = MockHttpService();
    repository = TipoContaRepositoryAPI(httpService);
  });

  group('TipoConta Repository salvar |', () {
    const url = '$baseURL/salvar';
    test('Deve salvar um tipo de conta', () {
      final output = HttpOutput(data: {'msg': ''}, statusCode: 200);
      final tipoConta = TipoConta.empty();
      when(
        () => httpService.post(url, tipoConta.toJson(), null),
      ).thenAnswer((_) async => output);
      expect(repository.salvar(tipoConta), completion(isA<void>()));
    });

    test(
      'Não deve salvar um tipo de conta com statuscode diferente de 200',
      () {
        final output = HttpOutput(data: {'msg': ''}, statusCode: 400);
        final tipoConta = TipoConta.empty();
        when(
          () => httpService.post(url, tipoConta.toJson(), null),
        ).thenAnswer((_) async => output);
        expect(
          repository.salvar(tipoConta),
          throwsA(isA<TipoContaSalvarError>()),
        );
      },
    );

    test(
      'Não deve salvar um tipo de conta com erro de servidor (500)',
      () {
        final tipoConta = TipoConta.empty();
        when(
          () => httpService.post(url, tipoConta.toJson(), null),
        ).thenThrow(RequestError());
        expect(
          repository.salvar(tipoConta),
          throwsA(isA<TipoContaSalvarError>()),
        );
      },
    );
  });

  group('TipoConta Repository alterar |', () {
    const url = '$baseURL/alterar';
    test('Deve alterar um tipo de conta', () {
      final output = HttpOutput(data: {'msg': ''}, statusCode: 200);
      final tipoConta = TipoConta.empty();
      when(
        () => httpService.post(url, tipoConta.toJson(), null),
      ).thenAnswer((_) async => output);
      expect(repository.alterar(tipoConta), completion(isA<void>()));
    });

    test(
      'Não deve alterar um tipo de conta com statuscode  diferente de 200',
      () {
        final output = HttpOutput(data: {'msg': ''}, statusCode: 400);
        final tipoConta = TipoConta.empty();
        when(
          () => httpService.post(url, tipoConta.toJson(), null),
        ).thenAnswer((_) async => output);
        expect(
          repository.alterar(tipoConta),
          throwsA(isA<TipoContaAlterarError>()),
        );
      },
    );

    test(
      'Não deve alterar um tipo de conta para erro de servidor (500)',
      () {
        final tipoConta = TipoConta.empty();
        when(
          () => httpService.post(url, tipoConta.toJson(), null),
        ).thenThrow(RequestError());
        expect(
          repository.alterar(tipoConta),
          throwsA(isA<TipoContaAlterarError>()),
        );
      },
    );
  });

  group('TipoConta Repository excluir |', () {
    const url = '$baseURL/excluir';
    test('Deve excluir um tipo de conta', () {
      final output = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, {'id': 1}, null),
      ).thenAnswer((_) async => output);
      expect(repository.excluir(1), completion(isA<void>()));
    });

    test(
      'Não deve excluir um tipo de conta com statuscode diferente de 200',
      () {
        final output = HttpOutput(data: {'msg': ''}, statusCode: 400);
        when(
          () => httpService.post(url, {'id': 1}, null),
        ).thenAnswer((_) async => output);
        expect(repository.excluir(1), throwsA(isA<TipoContaExcluirError>()));
      },
    );

    test(
      'Não deve excluir um tipo de conta para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, {'id': 1}, null),
        ).thenThrow(RequestError());
        expect(repository.excluir(1), throwsA(isA<TipoContaExcluirError>()));
      },
    );
  });

  group('TipoConta Repository consultar |', () {
    const url = '$baseURL/consultar';
    test('Deve consultar um tipo de conta', () {
      final data = {'id': 1, 'descricao': 'TESTE', 'ativo': true};
      final output = HttpOutput(data: data, statusCode: 200);
      when(
        () => httpService.post(url, {'id': 1, 'descricao': ''}, null),
      ).thenAnswer((_) async => output);
      expect(repository.consultar(1, ''), completion(isA<TipoConta>()));
    });

    test('Não deve consultar um tipo de conta com statuscode diferente de 200',
        () {
      final output = HttpOutput(data: {'msg': ''}, statusCode: 404);
      when(
        () => httpService.post(url, {'id': 1, 'descricao': ''}, null),
      ).thenAnswer((_) async => output);
      expect(
        repository.consultar(1, ''),
        throwsA(isA<TipoContaConsultarError>()),
      );
    });

    test('Não deve consultar um tipo de conta para erro de servidor (500)', () {
      when(
        () => httpService.post(url, {'id': 1, 'descricao': ''}, null),
      ).thenThrow(RequestError());
      expect(
        repository.consultar(1, ''),
        throwsA(isA<TipoContaConsultarError>()),
      );
    });
  });

  group('TipoConta Repository consultarVarios |', () {
    const url = '$baseURL/consultar_varios';
    test('Deve consultar vários tipos de conta', () async {
      final data = {
        'tipos_conta': [
          {'id': 1, 'descricao': 'teste1', 'ativo': true},
          {'id': 2, 'descricao': 'teste2', 'ativo': true},
          {'id': 3, 'descricao': 'teste3', 'ativo': true},
        ]
      };
      final output = HttpOutput(data: data, statusCode: 200);
      when(
        () => httpService.post(url, {}, null),
      ).thenAnswer((_) async => output);
      final newTiposConta = await repository.consultarVarios();
      expect(newTiposConta, isA<List>());
      expect(newTiposConta.length, 3);
    });

    test(
      'Não deve consultar vários tipos de conta com statuscode diferente de 200',
      () {
        final output = HttpOutput(data: {'msg': ''}, statusCode: 404);
        when(
          () => httpService.post(url, {}, null),
        ).thenAnswer((_) async => output);
        expect(
          repository.consultarVarios(),
          throwsA(isA<TipoContaConsultarVariosError>()),
        );
      },
    );

    test(
      'Não deve consultar vários tipos de conta para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, {}, null),
        ).thenThrow(RequestError());
        expect(
          repository.consultarVarios(),
          throwsA(isA<TipoContaConsultarVariosError>()),
        );
      },
    );
  });
}
