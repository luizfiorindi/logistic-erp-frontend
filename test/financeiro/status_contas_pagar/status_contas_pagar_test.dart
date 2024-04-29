import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/entities/status_contas_pagar.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Deve criar um status contas a pagar validado', () {
    final statusCP = StatusContasPagar(
      id: 1,
      descricao: 'teste',
      ativo: true,
    );
    expect(statusCP.descricao.validator(), null);
    expect(statusCP.descricao.toString(), 'TESTE');
    expect(statusCP.id, 1);
    expect(statusCP.ativo, true);
  });

  test('Não deve criar um status contas a pagar com descricão vazia', () {
    final statusCP = StatusContasPagar(
      id: 1,
      descricao: '',
      ativo: true,
    );
    expect(statusCP.descricao.validator(), 'Descrição é obrigatória');
  });

  test(
    'Não deve criar um status contas a pagar com descricão maior que 50 caracteres',
    () {
      final statusCP = StatusContasPagar(
        id: 1,
        descricao:
            'sldjaldjaljdakjdaajdjjdakjdajdakjdklajddasdkjhdjhdhkdhhdkhdka',
        ativo: true,
      );
      expect(
        statusCP.descricao.validator(),
        'Descrição só pode ter até 50 caracteres',
      );
    },
  );

  test('Deve criar um status contas a pagar e alterar as propriedades', () {
    final statusCP = StatusContasPagar.empty();
    statusCP.setDescricao('teste');
    statusCP.setAtivo(false);
    expect(statusCP.descricao.toString(), 'TESTE');
    expect(statusCP.ativo, false);
  });

  test('Deve criar um status contas a pagar de um json', () {
    const json = {
      'id': 1,
      'descricao': 'teste',
      'ativo': false,
    };
    final statusCP = StatusContasPagar.fromJson(json);
    expect(statusCP.id, 1);
    expect(statusCP.descricao.toString(), 'TESTE');
    expect(statusCP.ativo, false);
  });

  test('Não deve criar um status contas a pagar de um json inválido', () {
    const json = {
      'id': 1,
      'ativo': false,
    };
    final statusCP = StatusContasPagar.fromJson(json);
    expect(statusCP.id, -1);
    expect(statusCP.descricao.toString(), '');
    expect(statusCP.ativo, true);
  });

  test('Deve criar um status contas a pagar para um json', () {
    final statusCP = StatusContasPagar(
      id: 1,
      descricao: 'teste',
      ativo: true,
    );
    final json = statusCP.toJson();
    expect(json['id'], 1);
    expect(json['descricao'], 'TESTE');
    expect(json['ativo'], true);
  });
}
