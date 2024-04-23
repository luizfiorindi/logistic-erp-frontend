import 'package:autlog_erp_front/app/value_objects/cpf.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Deve validar um CPF', () {
    const cpfNumber = '821.942.610-10';
    const cpfNumber2 = '53551000077';
    final cpf = CPF(cpfNumber);
    final cpf2 = CPF(cpfNumber2);
    expect(cpf.validator(), null);
    expect(cpf2.validator(), null);
    expect(cpf.toString(), '82194261010');
    expect(cpf2.toString(), '53551000077');
  });

  test('Não deve validar um CPF inválido', () {
    const cpfNumber = '821.942.610-09';
    const cpfNumber2 = '53551000000';
    const cpfNumber3 = 'abcdefghijk';
    const cpfNumber4 = 'abcdefghijklm';
    const cpfNumber5 = '';
    final cpf = CPF(cpfNumber);
    final cpf2 = CPF(cpfNumber2);
    final cpf3 = CPF(cpfNumber3);
    final cpf4 = CPF(cpfNumber4);
    final cpf5 = CPF(cpfNumber5);
    expect(cpf.validator(), 'CPF inválido');
    expect(cpf2.validator(), 'CPF inválido');
    expect(cpf3.validator(), 'CPF inválido');
    expect(cpf4.validator(), 'CPF inválido');
    expect(cpf5.validator(), 'CPF inválido');
  });

  test('Deve formatar um cpf', () {
    const cpfNumber = '82194261010';
    final cpf = CPF(cpfNumber);
    expect(cpf.formattedValue, '821.942.610-10');
  });
}
