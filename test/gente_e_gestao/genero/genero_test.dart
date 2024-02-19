import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/entities/genero.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Deve criar um gênero validado', () {
    final genero = Genero(
      id: 1,
      descricao: 'teste',
      ativo: true,
    );
    expect(genero.descricao.validator(), null);
    expect(genero.id, 1);
    expect(genero.ativo, true);
    expect(genero.descricao.toString(), 'TESTE');
  });

  test('Deve criar um gênero e alterar seus atributos', () {
    final genero = Genero.empty();
    genero.setAtivo(false);
    genero.setDescricao('teste');
    expect(genero.ativo, false);
    expect(genero.descricao.toString(), 'TESTE');
  });

  test('Não deve criar um gênero com descrição vazia', () {
    final genero = Genero.empty();
    expect(genero.descricao.validator(), 'Descrição é obrigatória');
  });

  test(
    'Não deve criar um gênero com descrição com mais de 30 caracteres',
    () {
      final genero = Genero(
        id: 1,
        descricao: 'djaldjalkdjalsjdlajdalsjdlaksjdlajdlajdaljdaldsalj',
        ativo: true,
      );
      expect(genero.descricao.validator(),
          'Descrição só pode ter até 30 caracteres');
    },
  );

  test('Deve criar um gênero vazio', () {
    final genero = Genero.empty();
    expect(genero.id, -1);
    expect(genero.descricao.toString(), '');
    expect(genero.ativo, true);
  });

  test('Deve criar um gênero de um json', () {
    const json = {
      'id': 1,
      'descricao': 'teste',
      'ativo': true,
    };
    final genero = Genero.fromJson(json);
    expect(genero.id, 1);
    expect(genero.descricao.toString(), 'TESTE');
    expect(genero.ativo, true);
  });

  test('Deve criar um gênero para um json', () {
    final genero = Genero(
      id: 1,
      descricao: 'Teste',
      ativo: true,
    );
    final json = genero.toJson();
    expect(json['id'], 1);
    expect(json['descricao'], 'TESTE');
    expect(json['ativo'], true);
  });
}
