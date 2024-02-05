import 'package:autlog_erp_front/app/financeiro/caixinha/data/caixinha_repository.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/data/caixinha_repository_api.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/entities/caixinha.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/errors/caixinha_errors.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/models/caixinha_consultar_filtros.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_output.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockHttpService extends Mock implements HttpService {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late HttpService httpService;
  late CaixinhaRepository repository;

  setUp(() {
    httpService = MockHttpService();
    repository = CaixinhaRepositoryAPI(httpService);
  });

  group('Caixinha Repository salvar |', () {
    const url = 'financeiro/caixinha/salvar';
    test('Deve salvar um caixinha', () {
      final output = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => output);
      final caixinha = Caixinha.empty();
      caixinha.setData('2024-01-23');
      expect(
        repository.salvar(caixinha),
        completion(isA<void>()),
      );
    });

    test('Não deve salvar um caixinha para statuscode diferente de 200', () {
      final output = HttpOutput(data: {'msg': ''}, statusCode: 400);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => output);
      final caixinha = Caixinha.empty();
      caixinha.setData('2024-01-23');
      expect(
        repository.salvar(caixinha),
        throwsA(isA<CaixinhaSalvarError>()),
      );
    });

    test('Não deve salvar um caixinha para erro de servidor (500)', () {
      when(
        () => httpService.post(url, any(), null),
      ).thenThrow(RequestError());
      final caixinha = Caixinha.empty();
      caixinha.setData('2024-01-23');
      expect(
        repository.salvar(caixinha),
        throwsA(isA<CaixinhaSalvarError>()),
      );
    });
  });

  group('Caixinha Repository alterar |', () {
    const url = 'financeiro/caixinha/alterar';
    test('Deve alterar um caixinha', () {
      final output = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => output);
      final caixinha = Caixinha.empty();
      caixinha.setData('2024-01-23');
      expect(
        repository.alterar(caixinha),
        completion(isA<void>()),
      );
    });

    test('Não deve alterar um caixinha para statuscode diferente de 200', () {
      final output = HttpOutput(data: {'msg': ''}, statusCode: 400);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => output);
      final caixinha = Caixinha.empty();
      caixinha.setData('2024-01-23');
      expect(
        repository.alterar(caixinha),
        throwsA(isA<CaixinhaAlterarError>()),
      );
    });

    test('Não deve alterar um caixinha para erro de servidor (500)', () {
      when(
        () => httpService.post(url, any(), null),
      ).thenThrow(RequestError());
      final caixinha = Caixinha.empty();
      caixinha.setData('2024-01-23');
      expect(
        repository.alterar(caixinha),
        throwsA(isA<CaixinhaAlterarError>()),
      );
    });
  });

  group('Caixinha Repository excluir |', () {
    const url = 'financeiro/caixinha/excluir';
    test('Deve excluir um caixinha', () {
      final output = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => output);
      expect(
        repository.excluir(1),
        completion(isA<void>()),
      );
    });

    test('Não deve excluir um caixinha para statuscode diferente de 200', () {
      final output = HttpOutput(data: {'msg': ''}, statusCode: 400);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => output);
      expect(
        repository.excluir(1),
        throwsA(isA<CaixinhaExcluirError>()),
      );
    });

    test('Não deve excluir um caixinha para erro de servidor (500)', () {
      when(
        () => httpService.post(url, any(), null),
      ).thenThrow(RequestError());
      expect(
        repository.excluir(1),
        throwsA(isA<CaixinhaExcluirError>()),
      );
    });
  });

  group('Caixinha Repository consultar |', () {
    const url = 'financeiro/caixinha/consultar';
    test('Deve consultar caixinhas', () async {
      final caixinhasJson = {
        'id': 1,
        'descricao': '',
        'valor': 0,
        'tipo': '',
        'data': '',
        'id_categoria': 0,
      };
      final data = {
        'creditos': [caixinhasJson, caixinhasJson],
        'debitos': [caixinhasJson, caixinhasJson],
        'saldo': 0,
      };
      final output = HttpOutput(data: data, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => output);
      final filtros = CaixinhaConsultarFiltros.empty();
      final response = await repository.consultar(filtros);
      expect(response.creditos, isA<List<Caixinha>>());
      expect(response.debitos, isA<List<Caixinha>>());
      expect(response.saldo, isA<double>());
      expect(response.creditos.length, 2);
      expect(response.debitos.length, 2);
      expect(response.saldo, 0.0);
    });

    test('Não deve consultar caixinhas para statuscode diferente de 200', () {
      final output = HttpOutput(data: {'msg': ''}, statusCode: 404);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => output);
      final filtros = CaixinhaConsultarFiltros.empty();
      expect(
        repository.consultar(filtros),
        throwsA(isA<CaixinhaConsultarError>()),
      );
    });

    test('Não deve consultar caixinhas para erro de servidor (500)', () {
      when(
        () => httpService.post(url, any(), null),
      ).thenThrow(RequestError());
      final filtros = CaixinhaConsultarFiltros.empty();
      expect(
        repository.consultar(filtros),
        throwsA(isA<CaixinhaConsultarError>()),
      );
    });
  });

  group('Caixinha Repository exportarXLS |', () {
    const url = 'financeiro/caixinha/exportar_xls';
    test('Deve exportar um caixinha para xls', () {
      final output1 = HttpOutput(data: {'link': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => output1);
      final caixinha = Caixinha.empty();
      caixinha.setData('2024-01-23');
      final caixinhas = [caixinha];
      expect(
        repository.exportarXLS(caixinhas),
        completion(isA<({String link})>()),
      );
    });

    test(
      'Não deve exportar uma caixinha para xls para statuscode diferente de 200 no post',
      () {
        final output = HttpOutput(data: {'msg': ''}, statusCode: 400);
        when(
          () => httpService.post(url, any(), null),
        ).thenAnswer((_) async => output);
        final caixinha = Caixinha.empty();
        caixinha.setData('2024-01-23');
        final caixinhas = [caixinha];
        expect(
          repository.exportarXLS(caixinhas),
          throwsA(isA<CaixinhaExportarXLSError>()),
        );
      },
    );

    test(
      'Não deve exportar uma caixinha para xls para erro de servidor (500)',
      () {
        when(
          () => httpService.post(url, any(), null),
        ).thenThrow(RequestError());
        final caixinha = Caixinha.empty();
        caixinha.setData('2024-01-23');
        final caixinhas = [caixinha];
        expect(
          repository.exportarXLS(caixinhas),
          throwsA(isA<CaixinhaExportarXLSError>()),
        );
      },
    );
  });
}
