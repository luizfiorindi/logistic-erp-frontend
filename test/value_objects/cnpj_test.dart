import 'package:autlog_erp_front/app/value_objects/cnpj.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Deve validar um CNPJ', () {
    const cnpjNumber = '49.543.167/0001-98';
    const cnpjNumber2 = '42829237000120';
    final cnpj = CNPJ(cnpjNumber);
    final cnpj2 = CNPJ(cnpjNumber2);
    expect(cnpj.validator(), null);
    expect(cnpj2.validator(), null);
    expect(cnpj.toString(), '49543167000198');
    expect(cnpj2.toString(), '42829237000120');
  });

  test('Não deve validar um CNPJ inválido', () {
    const cnpjNumber = '49.543.167/0001-00';
    const cnpjNumber2 = '42829237000111';
    const cnpjNumber3 = 'abcdefghijklmn';
    const cnpjNumber4 = 'abcdefghijklmnop';
    const cnpjNumber5 = '';
    final cnpj = CNPJ(cnpjNumber);
    final cnpj2 = CNPJ(cnpjNumber2);
    final cnpj3 = CNPJ(cnpjNumber3);
    final cnpj4 = CNPJ(cnpjNumber4);
    final cnpj5 = CNPJ(cnpjNumber5);
    expect(cnpj.validator(), 'CNPJ inválido');
    expect(cnpj2.validator(), 'CNPJ inválido');
    expect(cnpj3.validator(), 'CNPJ inválido');
    expect(cnpj4.validator(), 'CNPJ inválido');
    expect(cnpj5.validator(), 'CNPJ inválido');
  });

  test('Deve formatar um CNPJ', () {
    const cnpjNumber = '42829237000111';
    final cnpj = CNPJ(cnpjNumber);
    expect(cnpj.formattedValue, '42.829.237/0001-11');
  });
}
