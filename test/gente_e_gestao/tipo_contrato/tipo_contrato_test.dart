import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/entities/tipo_contrato.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Deve criar um tipo de contrato validado', () {
    final tipoContrato = TipoContrato(id: 1, descricao: 'teste', ativo: true);
    expect(tipoContrato.descricao.validator(), null);
    expect(tipoContrato.id, 1);
    expect(tipoContrato.descricao.toString(), 'TESTE');
    expect(tipoContrato.ativo, true);
  });

  test('Deve criar um tipo de contrato e alterar seus atributos', () {
    final tipoContrato = TipoContrato(id: 1, descricao: 'teste', ativo: true);
    tipoContrato.setAtivo(false);
    tipoContrato.setDescricao('teste2');
    expect(tipoContrato.ativo, false);
    expect(tipoContrato.descricao.toString(), 'TESTE2');
  });

  test('Não deve criar um tipo de contrato com descrição vazia', () {
    final tipoContrato = TipoContrato.empty();
    expect(tipoContrato.descricao.validator(), 'Descrição é obrigatória');
  });

  test(
    'Não deve criar um tipo de contrato com descrição maior que 30 caracteres',
    () {
      final tipoContrato = TipoContrato.empty();
      tipoContrato.setDescricao('fjkfkfjfkfjdkfjfkdjfkdjfkdjfkdjfkdjfkdjfkdj');
      expect(tipoContrato.descricao.validator(),
          'Descrição só pode ter até 30 caracteres');
    },
  );

  test('Deve criar um tipo de contrato de um Json', () {
    const json = {'id': 1, 'descricao': 'teste', 'ativo': true};
    final tipoContrato = TipoContrato.fromJson(json);
    expect(tipoContrato.id, 1);
    expect(tipoContrato.descricao.toString(), 'TESTE');
    expect(tipoContrato.ativo, true);
  });

  test('Não deve criar um tipo de contrato de um Json inválido', () {
    const json = {'descricao': false, 'ativo': true};
    final tipoContrato = TipoContrato.fromJson(json);
    expect(tipoContrato.id, -1);
    expect(tipoContrato.descricao.toString(), '');
    expect(tipoContrato.ativo, true);
  });

  test('Deve criar um tipo de contrato para um json', () {
    final tipoContrato = TipoContrato(id: 1, descricao: 'teste', ativo: true);
    final json = tipoContrato.toJson();
    expect(json['id'], 1);
    expect(json['descricao'], 'TESTE');
    expect(json['ativo'], true);
  });
}
