import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/data/colaborador_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/data/colaborador_repository_api.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/entities/colaborador.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/errors/colaborador_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_output.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockHttpService extends Mock implements HttpService {}

void main() {
  late HttpService httpService;
  late ColaboradorRepository repository;
  const baseURL = 'gente_e_gestao/colaborador';

  setUp(() {
    httpService = MockHttpService();
    repository = ColaboradorRepositoryAPI(httpService);
  });

  group('Colaborador Repository salvar |', () {
    const url = '$baseURL/salvar';
    test('Deve salvar um colaborador', () {
      final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      final colaborador = Colaborador.empty();
      expect(repository.salvar(colaborador), completion(isA<void>()));
    });

    test('Não deve salvar um colaborador para statuscode diferente de 200', () {
      final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 400);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      final colaborador = Colaborador.empty();
      expect(
        repository.salvar(colaborador),
        throwsA(isA<ColaboradorSalvarError>()),
      );
    });

    test('Não deve salvar um colaborador para erro de servidor (500)', () {
      when(
        () => httpService.post(url, any(), null),
      ).thenThrow(RequestError());
      final colaborador = Colaborador.empty();
      expect(
        repository.salvar(colaborador),
        throwsA(isA<ColaboradorSalvarError>()),
      );
    });
  });

  group('Colaborador Repository alterar |', () {
    const url = '$baseURL/alterar';
    test('Deve alterar um colaborador', () {
      final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 200);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      final colaborador = Colaborador.empty();
      expect(repository.alterar(colaborador), completion(isA<void>()));
    });

    test('Não deve alterar um colaborador com statuscode diferente de 200', () {
      final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 400);
      when(
        () => httpService.post(url, any(), null),
      ).thenAnswer((_) async => httpOutput);
      final colaborador = Colaborador.empty();
      expect(
        repository.alterar(colaborador),
        throwsA(isA<ColaboradorAlterarError>()),
      );
    });

    test('Não deve alterar um colaborador com erro de servidor (500)', () {
      when(
        () => httpService.post(url, any(), null),
      ).thenThrow(RequestError());
      final colaborador = Colaborador.empty();
      expect(
        repository.alterar(colaborador),
        throwsA(isA<ColaboradorAlterarError>()),
      );
    });
  });

  group('Colaborador Repository consultar |', () {
    const url = '$baseURL/consultar';
    test('Deve consultar um colaborador', () async {
      final colaborador = Colaborador(id: 1, nome: '', cpf: '');
      final json = colaborador.toJson();
      const input = {'id': 1};
      const id = 1;
      final httpOutput = HttpOutput(data: json, statusCode: 200);
      when(
        () => httpService.post(url, input, null),
      ).thenAnswer((_) async => httpOutput);
      final output = await repository.consultar(id);
      expect(output, isA<Colaborador>());
      expect(output.id, 1);
    });

    test(
      'Não deve consultar um colaborador com statuscode diferente de 200',
      () {
        const input = {'id': 1};
        const id = 1;
        final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 404);
        when(
          () => httpService.post(url, input, null),
        ).thenAnswer((_) async => httpOutput);
        expect(
          repository.consultar(id),
          throwsA(isA<ColaboradorConsultarError>()),
        );
      },
    );

    test(
      'Não deve consultar um colaborador com erro de servidor (500)',
      () {
        const input = {'id': 1};
        const id = 1;
        when(
          () => httpService.post(url, input, null),
        ).thenThrow(RequestError());
        expect(
          repository.consultar(id),
          throwsA(isA<ColaboradorConsultarError>()),
        );
      },
    );
  });

  group('Colaborador Repository consultarVarios |', () {
    const url = '$baseURL/consultar_varios';
    test('Deve consultar vários colaboradores', () async {
      final colaboradores = [
        Colaborador(id: 1, nome: '', cpf: '').toJson(),
        Colaborador(id: 2, nome: '', cpf: '').toJson(),
        Colaborador(id: 3, nome: '', cpf: '').toJson(),
      ];
      final httpOutput = HttpOutput(
        data: {'colaboradores': colaboradores},
        statusCode: 200,
      );
      final (:nome, :cpf, :idStatus) = (nome: '', cpf: '', idStatus: 1);
      final input = {'cpf': cpf, 'nome': nome, 'id_status': idStatus};
      when(
        () => httpService.post(url, input, null),
      ).thenAnswer((_) async => httpOutput);
      final output = await repository.consultarVarios(nome, cpf, idStatus);
      expect(output.length, 3);
      expect(output[0].id, greaterThanOrEqualTo(1));
      expect(output[1].id, greaterThanOrEqualTo(1));
      expect(output[2].id, greaterThanOrEqualTo(1));
    });

    test(
      'Não deve consultar vários colaboradores com statuscode diferente de 200',
      () {
        final httpOutput = HttpOutput(data: {'msg': ''}, statusCode: 404);
        final (:nome, :cpf, :idStatus) = (nome: '', cpf: '', idStatus: 1);
        final input = {'cpf': cpf, 'nome': nome, 'id_status': idStatus};
        when(
          () => httpService.post(url, input, null),
        ).thenAnswer((_) async => httpOutput);
        expect(
          repository.consultarVarios(nome, cpf, idStatus),
          throwsA(isA<ColaboradorConsultarVariosError>()),
        );
      },
    );

    test(
      'Não deve consultar vários colaboradores com erro de servidor 500',
      () {
        final (:nome, :cpf, :idStatus) = (nome: '', cpf: '', idStatus: 1);
        final input = {'cpf': cpf, 'nome': nome, 'id_status': idStatus};
        when(
          () => httpService.post(url, input, null),
        ).thenThrow(RequestError());
        expect(
          repository.consultarVarios(nome, cpf, idStatus),
          throwsA(isA<ColaboradorConsultarVariosError>()),
        );
      },
    );
  });
}
