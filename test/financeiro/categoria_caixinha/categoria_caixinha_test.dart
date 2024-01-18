import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/entities/categoria_caixinha.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Deve criar uma categoria caixinha validada', () {
    final categoria = CategoriaCaixinha(
      ativo: true,
      descricao: 'categoria teste',
      id: 1,
    );
    expect(categoria.validar(), null);
  });

  test('Deve criar uma categoria caixinha de um Json', () {
    const json = {
      'id': 1,
      'descricao': 'categoria teste',
      'ativo': true,
    };
    final categoria = CategoriaCaixinha.fromJson(json);
    expect(categoria.validar(), null);
    expect(categoria.ativo, true);
    expect(categoria.id, 1);
    expect(categoria.descricao, 'CATEGORIA TESTE');
  });

  test('Não deve criar uma categoria com descrição vazia', () {
    final categoria = CategoriaCaixinha.empty();
    expect(categoria.validar(), 'Descrição é obrigatória');
  });

  test(
    'Não deve criar uma categoria com descrição maior que 50 caracteres',
    () {
      final categoria = CategoriaCaixinha.empty();
      const descricao = 'djaksdjçalksdjçalksdjaklsjdçlakjsdkasjdkajdsadasdasd';
      categoria.setDescricao(descricao);
      expect(categoria.validar(), 'Descrição só pode ter até 50 caracteres');
    },
  );

  test('Deve criar uma categoria para json', () {
    final categoria = CategoriaCaixinha(
      id: 1,
      descricao: 'categoria teste',
      ativo: true,
    );
    final json = categoria.toJson();
    expect(json['id'], 1);
    expect(json['descricao'], 'CATEGORIA TESTE');
    expect(json['ativo'], true);
  });
}
