import 'package:autlog_erp_front/app/ti/domain/entities/notificacao_usuario.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Deve criar uma notificação usuário de um Json sem id_cad_email', () {
    const json = {
      'id': 1,
      'nome': 'Teste',
      'descricao': 'Teste',
    };
    final notificacao = NotificacaoUsuario.fromJson(json);
    expect(notificacao.id, 1);
    expect(notificacao.nome, 'Teste');
    expect(notificacao.descricao, 'Teste');
    expect(notificacao.idCadEmail, 0);
  });

  test('Deve criar uma notificação usuário de um Json com id_cad_email', () {
    const json = {
      'id': 1,
      'nome': 'Teste',
      'descricao': 'Teste',
      'id_cad_email': 2,
    };
    final notificacao = NotificacaoUsuario.fromJson(json);
    expect(notificacao.id, 1);
    expect(notificacao.nome, 'Teste');
    expect(notificacao.descricao, 'Teste');
    expect(notificacao.idCadEmail, 2);
  });

  test('Deve criar uma notificação usuário para um Json sem id_cad_email', () {
    final notificacao = NotificacaoUsuario(
      1,
      'Teste',
      'Teste',
      null,
    );
    final json = notificacao.toJson();
    expect(json['id'], 1);
    expect(json['nome'], 'Teste');
    expect(json['descricao'], 'Teste');
    expect(json['id_cad_email'], 0);
  });

  test('Deve criar uma notificação usuário para um Json com id_cad_email', () {
    final notificacao = NotificacaoUsuario(
      1,
      'Teste',
      'Teste',
      2,
    );
    final json = notificacao.toJson();
    expect(json['id'], 1);
    expect(json['nome'], 'Teste');
    expect(json['descricao'], 'Teste');
    expect(json['id_cad_email'], 2);
  });
}
