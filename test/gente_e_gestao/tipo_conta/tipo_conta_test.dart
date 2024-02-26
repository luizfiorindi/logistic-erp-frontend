import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/entities/tipo_conta.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Deve criar um tipo de conta validado', () {
    final tipoConta = TipoConta(
      id: 1,
      descricao: 'teste',
      ativo: true,
    );
    expect(tipoConta.descricao.validator(), null);
    expect(tipoConta.id, 1);
    expect(tipoConta.descricao.toString(), 'TESTE');
    expect(tipoConta.ativo, true);
  });

  test('Deve criar um tipo de conta vazio e alterar seus atributos', () {
    final tipoConta = TipoConta.empty();
    tipoConta.setDescricao('Teste');
    tipoConta.setAtivo(false);
    expect(tipoConta.descricao.toString(), 'TESTE');
    expect(tipoConta.ativo, false);
  });

  test('Não deve criar um tipo de conta com descrição vazia', () {
    final tipoConta = TipoConta.empty();
    expect(tipoConta.descricao.validator(), 'Descrição é obrigatória');
  });

  test(
    'Não deve criar um tipo de conta com descrição maior que 30 caracteres',
    () {
      final tipoConta = TipoConta.empty();
      tipoConta.setDescricao('dkdhdgfhdkfjdhfgdjfkdhfjkdhfjghh');
      expect(
        tipoConta.descricao.validator(),
        'Descrição só pode ter até 30 caracteres',
      );
    },
  );

  test('Deve criar um tipo de conta para um json', () {
    final tipoConta = TipoConta(
      id: 1,
      descricao: 'teste',
      ativo: true,
    );
    final json = tipoConta.toJson();
    expect(json['id'], 1);
    expect(json['descricao'], 'TESTE');
    expect(json['ativo'], true);
  });

  test('Deve criar um tipo de conta de um json', () {
    const json = {
      'id': 1,
      'descricao': 'teste',
      'ativo': true,
    };
    final tipoConta = TipoConta.fromJson(json);
    expect(tipoConta.id, 1);
    expect(tipoConta.descricao.toString(), 'TESTE');
    expect(tipoConta.ativo, true);
  });
}
