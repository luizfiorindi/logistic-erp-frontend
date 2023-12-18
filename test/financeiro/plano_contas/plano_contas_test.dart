import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/entities/plano_contas.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Deve criar um plano de contas validado', () {
    final planoContas = PlanoContas.empty();
    planoContas.setIdCentroCusto(1);
    planoContas.setDescricao('Plano teste');
    planoContas.setAtivo(false);
    expect(planoContas.descricao.validator(), null);
    expect(planoContas.idCentroCusto, 1);
    expect(planoContas.descricao.toString(), 'Plano teste');
    expect(planoContas.ativo, false);
  });

  test('Não deve criar um plano de contas com descrição vazia', () {
    final planoContas = PlanoContas.empty();
    expect(planoContas.descricao.validator(), 'Descrição é obrigatória');
  });

  test(
    'Não deve criar um plano de contas com descrição maior de 50 caracteres',
    () {
      final planoContas = PlanoContas.empty();
      planoContas
          .setDescricao('sdlfjslfjsdlfjsdlfjsdlkjflsdjflsdjflsdjflsddddddddj');
      expect(planoContas.descricao.validator(),
          'Descrição só pode ter até 50 caracteres');
    },
  );

  test('Deve criar um plano de contas de um json', () {
    const json = {
      'id': 1,
      'id_centro_custo': 1,
      'descricao': 'Plano teste',
      'ativo': true,
    };
    final planoContas = PlanoContas.fromJson(json);
    expect(planoContas.id, 1);
    expect(planoContas.idCentroCusto, 1);
    expect(planoContas.descricao.toString(), 'Plano teste');
    expect(planoContas.ativo, true);
  });

  test('Deve criar um plano de contas para um json', () {
    final planoContas = PlanoContas(
      id: 1,
      idCentroCusto: 1,
      descricao: 'Plano teste',
      ativo: true,
    );
    final json = planoContas.toJson();
    expect(json['id'], 1);
    expect(json['id_centro_custo'], 1);
    expect(json['descricao'], 'Plano teste');
    expect(json['ativo'], true);
  });
}
