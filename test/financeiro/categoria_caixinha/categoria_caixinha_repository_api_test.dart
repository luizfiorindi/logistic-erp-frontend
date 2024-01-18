import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/data/categoria_caixinha_repository.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/data/categoria_caixinha_repository_api.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/entities/categoria_caixinha.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/errors/categoria_caixinha_error.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_output.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockHttpService extends Mock implements HttpService {}

void main() {
  late HttpService httpService;
  late CategoriaCaixinhaRepository repository;

  setUp(() {
    httpService = MockHttpService();
    repository = CategoriaCaixinhaRepositoryAPI(httpService);
  });

  group('Categoria Caixinha Repository salvar |', () {
    const url = 'financeiro/categoria_caixinha/salvar';

    test('Deve salvar uma categoria caixinha', () {
      final output = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => output);
      final categoria = CategoriaCaixinha.empty();
      expect(
        repository.salvar(categoria),
        completion(isA<void>()),
      );
    });

    test(
      'Não deve salvar uma categoria caixinha para statuscode diferente de 200',
      () {
        final output = HttpOutput(data: {'msg': ''}, statusCode: 400);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => output);
        final categoria = CategoriaCaixinha.empty();
        expect(
          repository.salvar(categoria),
          throwsA(isA<CategoriaCaixinhaSalvarError>()),
        );
      },
    );

    test(
      'Não deve salvar uma categoria caixinha para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        final categoria = CategoriaCaixinha.empty();
        expect(
          repository.salvar(categoria),
          throwsA(isA<CategoriaCaixinhaSalvarError>()),
        );
      },
    );
  });

  group('Categoria Caixinha Repository alterar |', () {
    const url = 'financeiro/categoria_caixinha/alterar';

    test('Deve alterar uma categoria caixinha', () {
      final output = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => output);
      final categoria = CategoriaCaixinha.empty();
      expect(
        repository.alterar(categoria),
        completion(isA<void>()),
      );
    });

    test(
      'Não deve alterar uma categoria caixinha para statuscode diferente de 200',
      () {
        final output = HttpOutput(data: {'msg': ''}, statusCode: 400);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => output);
        final categoria = CategoriaCaixinha.empty();
        expect(
          repository.alterar(categoria),
          throwsA(isA<CategoriaCaixinhaAlterarError>()),
        );
      },
    );

    test(
      'Não deve alterar uma categoria caixinha para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        final categoria = CategoriaCaixinha.empty();
        expect(
          repository.alterar(categoria),
          throwsA(isA<CategoriaCaixinhaAlterarError>()),
        );
      },
    );
  });

  group('Categoria Caixinha Repository consultar |', () {
    const url = 'financeiro/categoria_caixinha/consultar';

    test('Deve consultar uma categoria caixinha', () {
      final categoria = CategoriaCaixinha.empty();
      final output = HttpOutput(data: categoria.toJson(), statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => output);
      expect(
        repository.consultar(1),
        completion(isA<CategoriaCaixinha>()),
      );
    });

    test(
      'Não deve consultar uma categoria caixinha para statuscode diferente de 200',
      () {
        final output = HttpOutput(data: {'msg': ''}, statusCode: 400);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => output);
        expect(
          repository.consultar(1),
          throwsA(isA<CategoriaCaixinhaConsultarError>()),
        );
      },
    );

    test(
      'Não deve consultar uma categoria caixinha para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        expect(
          repository.consultar(1),
          throwsA(isA<CategoriaCaixinhaConsultarError>()),
        );
      },
    );
  });

  group('Categoria Caixinha Repository consultar_varios', () {
    const url = 'financeiro/categoria_caixinha/consultar_varios';

    test('Deve consultar várias categorias caixinha', () async {
      final categoria = CategoriaCaixinha.empty();
      final data = {
        'categorias': [
          categoria.toJson(),
          categoria.toJson(),
          categoria.toJson(),
        ]
      };
      final output = HttpOutput(data: data, statusCode: 200);
      when(
        () => httpService.post(url, {}, null),
      ).thenAnswer((_) async => output);
      final newOutput = await repository.consultarVarios();
      expect(
        newOutput,
        isA<List<CategoriaCaixinha>>(),
      );
      expect(newOutput.length, 3);
    });

    test(
      'Não deve consultar várias categorias caixinha para statuscode diferente de 200',
      () {
        final output = HttpOutput(data: {'msg': ''}, statusCode: 404);
        when(
          () => httpService.post(url, {}, null),
        ).thenAnswer((_) async => output);
        expect(
          repository.consultarVarios(),
          throwsA(isA<CategoriaCaixinhaConsultarVariosError>()),
        );
      },
    );

    test(
      'Não deve consultar várias categorias caixinha para erro de servidor (500)',
      () {
        when(() => httpService.post(url, {}, null)).thenThrow(RequestError());
        expect(
          repository.consultarVarios(),
          throwsA(isA<CategoriaCaixinhaConsultarVariosError>()),
        );
      },
    );
  });
}
