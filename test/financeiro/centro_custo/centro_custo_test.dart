import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/entities/centro_custo.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Deve criar um centro de custo', () {
    final cc = CentroCusto(
      id: 1,
      descricao: 'Centro teste',
      ativo: true,
    );
    expect(cc.descricao.validator(), null);
    expect(cc.descricao.toString(), 'Centro teste');
    expect(cc.id, 1);
    expect(cc.ativo, true);
  });

  test('Deve criar um centro de custo e alterar suas propriedades', () {
    final cc = CentroCusto(
      id: 1,
      descricao: 'Centro teste',
      ativo: true,
    );
    cc.setAtivo(false);
    cc.setDescricao('Centro');
    expect(cc.ativo, false);
    expect(cc.descricao.toString(), 'Centro');
    expect(cc.descricao.validator(), null);
  });

  test('Não deve criar um centro de custo com dados inválidos', () {
    final cc = CentroCusto.empty();
    expect(cc.descricao.validator(), 'Descrição é obrigatória');
    cc.setDescricao('jlskdjlkjdalskjdçasjkdçalskdjaslkdjaçlkdkjakdjçakjdkj');
    expect(cc.descricao.validator(), 'Descrição só pode ter até 50 caracteres');
  });

  test('Deve criar um centro de custo de um json', () {
    const data = {
      'id': 1,
      'descricao': 'Centro teste',
      'ativo': true,
    };
    final cc = CentroCusto.fromJson(data);
    expect(cc.id, 1);
    expect(cc.descricao.toString(), 'Centro teste');
    expect(cc.ativo, true);
  });

  test('Deve criar um centro de custo para um json', () {
    final cc = CentroCusto(
      id: 1,
      descricao: 'Centro teste',
      ativo: true,
    );
    final json = cc.toJson();
    expect(json['id'], 1);
    expect(json['descricao'], 'Centro teste');
    expect(json['ativo'], true);
  });
}
