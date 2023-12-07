import 'package:autlog_erp_front/app/financeiro/centro_custo/data/centro_custo_repository.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/data/centro_custo_repository_api.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/entities/centro_custo.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/errors/centro_custo_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_output.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockHttpService extends Mock implements HttpService {}

void main() {
  late HttpService httpService;
  late CentroCustoRepository repository;
  setUp(() {
    httpService = MockHttpService();
    repository = CentroCustoRepositoryAPI(httpService);
  });

  group('Centro de Custo Repository salvar |', () {
    const url = 'financeiro/centro_custo/salvar';

    test('Deve salvar um centro de custo', () {
      final output = HttpOutput(data: {'msg': ''}, statusCode: 200);
      const data = {'id': -1, 'descricao': 'Centro teste', 'ativo': true};
      when(
        () => httpService.post(url, data, null),
      ).thenAnswer((_) async => output);
      final centroCusto = CentroCusto(
        id: -1,
        descricao: 'Centro teste',
        ativo: true,
      );
      expect(repository.salvar(centroCusto), completion(isA<void>()));
    });

    test(
      'Não deve salvar um centro de custo para statuscode diferente de 200',
      () {
        final output = HttpOutput(data: {'msg': ''}, statusCode: 400);
        const data = {'id': -1, 'descricao': 'Centro teste', 'ativo': true};
        when(
          () => httpService.post(url, data, null),
        ).thenAnswer((_) async => output);
        final centroCusto = CentroCusto(
          id: -1,
          descricao: 'Centro teste',
          ativo: true,
        );
        expect(
          repository.salvar(centroCusto),
          throwsA(isA<CentroCustoSalvarError>()),
        );
      },
    );

    test(
      'Não deve salvar um centro de custo para erro de servidor (500)',
      () {
        const data = {'id': -1, 'descricao': 'Centro teste', 'ativo': true};
        when(
          () => httpService.post(url, data, null),
        ).thenThrow(RequestError());
        final centroCusto = CentroCusto(
          id: -1,
          descricao: 'Centro teste',
          ativo: true,
        );
        expect(
          repository.salvar(centroCusto),
          throwsA(isA<CentroCustoSalvarError>()),
        );
      },
    );
  });

  group('Centro de Custo Repository alterar |', () {
    const url = 'financeiro/centro_custo/alterar';

    test('Deve alterar um centro de custo', () {
      final data = {'id': -1, 'descricao': 'Centro teste', 'ativo': true};
      final output = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, data, null),
      ).thenAnswer((_) async => output);
      final centroCusto = CentroCusto(
        id: -1,
        descricao: 'Centro teste',
        ativo: true,
      );
      expect(repository.alterar(centroCusto), completion(isA<void>()));
    });

    test(
      'Não deve alterar um centro de custo com statuscode diferente de 200',
      () {
        final data = {'id': -1, 'descricao': 'Centro teste', 'ativo': true};
        final output = HttpOutput(data: {'msg': ''}, statusCode: 400);
        when(
          () => httpService.post(url, data, null),
        ).thenAnswer((_) async => output);
        final centroCusto = CentroCusto(
          id: -1,
          descricao: 'Centro teste',
          ativo: true,
        );
        expect(
          repository.alterar(centroCusto),
          throwsA(isA<CentroCustoAlterarError>()),
        );
      },
    );

    test(
      'Não deve alterar um centro de custo com erro de servidor (500)',
      () {
        final data = {'id': -1, 'descricao': 'Centro teste', 'ativo': true};
        when(() => httpService.post(url, data, null)).thenThrow(RequestError());
        final centroCusto = CentroCusto(
          id: -1,
          descricao: 'Centro teste',
          ativo: true,
        );
        expect(
          repository.alterar(centroCusto),
          throwsA(isA<CentroCustoAlterarError>()),
        );
      },
    );
  });

  group('Centro de Custo Repository consultar |', () {
    const url = 'financeiro/centro_custo/consultar';

    test('Deve consultar um centro de custo', () {
      final data = {'id': 1};
      final dataOutput = {'id': 1, 'descricao': 'Centro teste', 'ativo': true};
      final output = HttpOutput(data: dataOutput, statusCode: 200);
      when(
        () => httpService.post(url, data, null),
      ).thenAnswer((_) async => output);
      expect(repository.consultar(1), completion(isA<CentroCusto>()));
    });

    test(
      'Não deve consultar um centro de custo com statuscode diferente de 200',
      () {
        final data = {'id': 1};
        final dataOutput = {
          'id': 1,
          'descricao': 'Centro teste',
          'ativo': true
        };
        final output = HttpOutput(data: dataOutput, statusCode: 404);
        when(
          () => httpService.post(url, data, null),
        ).thenAnswer((_) async => output);
        expect(
          repository.consultar(1),
          throwsA(isA<CentroCustoConsultarError>()),
        );
      },
    );

    test(
      'Não deve consultar um centro de custo para erro de servidor (500)',
      () {
        final data = {'id': 1};
        when(
          () => httpService.post(url, data, null),
        ).thenThrow(RequestError());
        expect(
          repository.consultar(1),
          throwsA(isA<CentroCustoConsultarError>()),
        );
      },
    );
  });

  group('Centro de Custo Repository consultarVarios |', () {
    const url = 'financeiro/centro_custo/consultar_varios';

    test('Deve consultar vários centros de custo', () async {
      final dataOutput = {
        'centros_custo': [
          {'id': 1, 'descricao': 'Centro teste', 'ativo': true},
          {'id': 2, 'descricao': 'Centro teste', 'ativo': true},
          {'id': 3, 'descricao': 'Centro teste', 'ativo': true},
        ]
      };
      final output = HttpOutput(data: dataOutput, statusCode: 200);
      when(
        () => httpService.post(url, {}, null),
      ).thenAnswer((_) async => output);
      final centrosCustos = await repository.consultarVarios();
      expect(centrosCustos, isA<List<CentroCusto>>());
      expect(centrosCustos.length, 3);
    });

    test(
      'Não deve consultar vários centros de custo com statuscode diferente de 200',
      () {
        final output = HttpOutput(data: {'msg': ''}, statusCode: 404);
        when(
          () => httpService.post(url, {}, null),
        ).thenAnswer((_) async => output);
        expect(
          repository.consultarVarios(),
          throwsA(isA<CentroCustoConsultarVariosError>()),
        );
      },
    );
  });
}
