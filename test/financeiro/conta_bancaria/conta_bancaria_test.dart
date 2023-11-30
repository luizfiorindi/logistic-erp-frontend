import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/entities/conta_bancaria.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Deve criar uma conta bancária e validar os campos', () {
    final contaBancaria = ContaBancaria.empty();
    contaBancaria.setIdBanco(1);
    contaBancaria.setAtivo(false);
    contaBancaria.setDescricao('Conta de teste');
    contaBancaria.setConta('0123-0');
    expect(contaBancaria.ativo, false);
    expect(contaBancaria.idBanco, 1);
    expect(contaBancaria.id, -1);
    expect(contaBancaria.descricao.toString(), 'Conta de teste');
    expect(contaBancaria.conta.toString(), '0123-0');
    expect(contaBancaria.descricao.validator(), null);
    expect(contaBancaria.conta.validator(), null);
  });

  test(
    'Não deve validar conta bancária com decrição e conta vazios',
    () {
      final contaBancaria = ContaBancaria.empty();
      expect(contaBancaria.descricao.validator(), 'Descrição é obrigatória');
      expect(contaBancaria.conta.validator(), 'Conta é obrigatória');
    },
  );

  test('Não deve validar conta bancária com decrição e conta inválidos', () {
    final contaBancaria = ContaBancaria.empty();
    contaBancaria.setDescricao(
        'daskjdaskjdçalskjdçaslkjdçaslkjdçlaskjdçlkasjdçlaskjdçlaskjdçlldkjasçlkjdaçslkjdçaslkjdçaslkjdkjslakJSLkajslkAJLSKJ');
    contaBancaria.setConta('31321351351351351515303505135013511');
    expect(contaBancaria.descricao.validator(),
        'Descrição só pode ter até 100 caracteres');
    expect(
        contaBancaria.conta.validator(), 'Conta só pode ter até 20 caracteres');
  });

  test('Deve criar uma conta bancária de um json', () {
    const json = {
      'id': 1,
      'id_banco': 1,
      'descricao': 'conta de teste',
      'conta': '0123-0',
      'ativo': true,
    };
    final contaBancaria = ContaBancaria.fromJson(json);
    expect(contaBancaria.id, 1);
    expect(contaBancaria.idBanco, 1);
    expect(contaBancaria.descricao.toString(), 'conta de teste');
    expect(contaBancaria.conta.toString(), '0123-0');
    expect(contaBancaria.ativo, true);
  });

  test('Deve exportar uma conta bancária para json', () {
    final contaBancaria = ContaBancaria(
      id: 1,
      idBanco: 1,
      ativo: true,
      descricao: 'conta de teste',
      conta: '0123-0',
    );
    final json = contaBancaria.toJson();
    expect(json['id'], 1);
    expect(json['id_banco'], 1);
    expect(json['ativo'], true);
    expect(json['descricao'], 'conta de teste');
    expect(json['conta'], '0123-0');
  });
}
