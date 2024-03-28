import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/entities/tipo_salario.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Deve criar um tipo de salário validado', () {
    final tipoSalario = TipoSalario(
      id: 1,
      descricao: 'teste',
      ativo: true,
    );
    expect(tipoSalario.descricao.validator(), null);
    expect(tipoSalario.id, 1);
    expect(tipoSalario.descricao.toString(), 'TESTE');
    expect(tipoSalario.ativo, true);
  });

  test('Não deve criar um tipo de salário com descrição vazia', () {
    final tipoSalario = TipoSalario.empty();
    expect(tipoSalario.descricao.validator(), 'Descrição é obrigatória');
  });

  test(
    'Não deve criar um tipo de salário com descrição maior que 30 caracteres',
    () {
      final tipoSalario = TipoSalario(
        ativo: true,
        id: 1,
        descricao: 'fjfkfjfhdjfkghfjdkfjgkfjgkfjgkjk',
      );
      expect(tipoSalario.descricao.validator(),
          'Descrição só pode ter até 30 caracteres');
    },
  );

  test('Deve criar um tipo de salário e alterar seus atributos', () {
    final tipoSalario = TipoSalario.empty();
    tipoSalario.setAtivo(false);
    tipoSalario.setDescricao('teste');
    expect(tipoSalario.ativo, false);
    expect(tipoSalario.descricao.toString(), 'TESTE');
  });

  test('Deve criar um tipo salário de um json válido', () {
    const json = {
      'id': 1,
      'descricao': 'teste',
      'ativo': true,
    };
    final tipoSalario = TipoSalario.fromJson(json);
    expect(tipoSalario.id, 1);
    expect(tipoSalario.descricao.toString(), 'TESTE');
    expect(tipoSalario.ativo, true);
  });

  test('Deve criar um tipo de salário vazio de um json inválido', () {
    const json = {
      'id': 1,
      'ativo': true,
    };
    final tipoSalario = TipoSalario.fromJson(json);
    expect(tipoSalario.id, -1);
    expect(tipoSalario.descricao.toString(), '');
    expect(tipoSalario.ativo, true);
  });

  test('Deve criar um tipo de salário para um json', () {
    final tipoSalario = TipoSalario(
      id: 1,
      descricao: 'teste',
      ativo: true,
    );
    final json = tipoSalario.toJson();
    expect(json['id'], 1);
    expect(json['descricao'], 'TESTE');
    expect(json['ativo'], true);
  });
}
