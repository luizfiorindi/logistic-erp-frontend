import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/entities/status_colaborador.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Deve criar um status colaborador validado', () {
    final statusColaborador = StatusColaborador(
      id: 1,
      descricao: 'teste',
      ativo: true,
      recebeSalario: true,
    );
    expect(statusColaborador.descricao.validator(), null);
    expect(statusColaborador.id, 1);
    expect(statusColaborador.descricao.toString(), 'TESTE');
    expect(statusColaborador.ativo, true);
    expect(statusColaborador.recebeSalario, true);
  });

  test('Não deve criar um status colaborador com descrição vazia', () {
    final statusColaborador = StatusColaborador.empty();
    expect(statusColaborador.descricao.validator(), 'Descrição é obrigatória');
  });

  test(
    'Não deve criar um status colaborador com descrição maior que 30 caracteres',
    () {
      final statusColaborador = StatusColaborador.empty();
      statusColaborador.setDescricao('dkfjfhdkfjghfkdjfhdkfjdhfkdjfhd');
      expect(
        statusColaborador.descricao.validator(),
        'Descrição só pode ter até 30 caracteres',
      );
    },
  );

  test('Deve criar um status colaborador e alterar as propriedades', () {
    final statusColaborador = StatusColaborador.empty();
    statusColaborador.setAtivo(false);
    statusColaborador.setDescricao('teste');
    statusColaborador.setRecebeSalario(false);
    expect(statusColaborador.ativo, false);
    expect(statusColaborador.descricao.toString(), 'TESTE');
    expect(statusColaborador.recebeSalario, false);
  });

  test('Deve criar um status colaborador para um json', () {
    final statusColaborador = StatusColaborador(
      id: 1,
      descricao: 'teste',
      ativo: true,
      recebeSalario: true,
    );
    final json = statusColaborador.toJson();
    expect(json['id'], 1);
    expect(json['descricao'], 'TESTE');
    expect(json['ativo'], true);
    expect(json['recebe_salario'], true);
  });

  test('Deve criar um status colaborador de um json', () {
    const json = {
      'id': 1,
      'descricao': 'teste',
      'ativo': true,
      'recebe_salario': true,
    };
    final statusColaborador = StatusColaborador.fromJson(json);
    expect(statusColaborador.id, 1);
    expect(statusColaborador.descricao.toString(), 'TESTE');
    expect(statusColaborador.ativo, true);
    expect(statusColaborador.recebeSalario, true);
  });
}
