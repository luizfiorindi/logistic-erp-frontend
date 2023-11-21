import 'package:autlog_erp_front/app/financeiro/bancos/domain/entities/banco.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Deve criar um banco e alterar suas propriedades', () {
    final banco = Banco.empty();
    banco.setId('1');
    banco.setNome('Teste alterado');
    banco.setAtivo(true);
    expect(banco.id.value, 1);
    expect(banco.id.toString(), '1');
    expect(banco.nome.toString(), 'Teste alterado');
    expect(banco.ativo, true);
  });

  test('Deve validar as propriedades de um banco', () {
    final banco = Banco(id: '1', nome: 'Teste', ativo: false);
    expect(banco.id.validator(), null);
    expect(banco.nome.validator(), null);
  });

  test('Não deve validar as propriedades de um banco', () {
    final banco1 = Banco.empty();
    final banco2 = Banco(
      id: 'id',
      nome:
          'dajsldkjasldkjaslkdjalkdjaskljdlaskdjlaksdjlakdjlaskdjlaskjdlkajdlakjdlakjdlaskjdlkasjdlkajdlakjdlkasdjlakjdalskjl',
      ativo: false,
    );
    expect(banco1.id.validator(), 'Código é obrigatório');
    expect(banco1.nome.validator(), 'Nome é obrigatório');
    expect(banco2.id.validator(), 'Código inválido');
    expect(banco2.nome.validator(), 'Nome só pode ter até 100 caracteres');
  });

  test('Deve criar um banco de um json', () {
    const json = {'id': 1, 'nome': 'Teste', 'ativo': true};
    final banco = Banco.fromJson(json);
    expect(banco.id.value, 1);
    expect(banco.id.toString(), '1');
    expect(banco.nome.toString(), 'Teste');
    expect(banco.ativo, true);
  });

  test('Deve exportar um banco para json', () {
    final banco = Banco(id: '1', nome: 'Teste', ativo: true);
    final json = banco.toJson();
    expect(json['id'], 1);
    expect(json['nome'], 'Teste');
    expect(json['ativo'], true);
  });
}
