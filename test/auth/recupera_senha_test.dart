import 'package:autlog_erp_front/app/auth/domain/entities/recupera_senha.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Deve criar um objeto recupera senha vazio', () {
    final rSenha = RecuperaSenha.empty();
    expect(rSenha.id, -1);
    expect(rSenha.idUsuario.toString(), '');
    expect(rSenha.novaSenha.toString(), '');
    expect(rSenha.rdNovaSenha.toString(), '');
    expect(rSenha.token, '');
  });

  test('Deve criar um objeto recupera senha', () {
    final rSenha = RecuperaSenha(
        id: 1,
        idUsuario: 'teste',
        token: '123',
        novaSenha: '1234',
        rdNovaSenha: '1234');
    expect(rSenha.id, 1);
    expect(rSenha.idUsuario.toString(), 'teste');
    expect(rSenha.novaSenha.toString(), '1234');
    expect(rSenha.rdNovaSenha.toString(), '1234');
    expect(rSenha.token, '123');
  });

  test('Deve criar um objeto recupera senha vazio e alterar suas propriedades',
      () {
    final rSenha = RecuperaSenha.empty();
    rSenha.setIdUsuario('teste');
    rSenha.setNovaSenha('1234');
    rSenha.setrdNovaSenha('1234');
    rSenha.setToken('123');
    expect(rSenha.idUsuario.toString(), 'teste');
    expect(rSenha.novaSenha.toString(), '1234');
    expect(rSenha.rdNovaSenha.toString(), '1234');
    expect(rSenha.token, '123');
  });

  test('Deve validar uma nova senha e rdNova senha', () {
    final rSenha = RecuperaSenha.empty();
    rSenha.setNovaSenha('@Teste123');
    rSenha.setrdNovaSenha('@Teste123');
    expect(rSenha.validaRedigiteNovaSenha(), null);
  });

  test('Não Deve validar uma nova senha com rdNova senha diferente', () {
    final rSenha = RecuperaSenha.empty();
    rSenha.setNovaSenha('@Teste123');
    rSenha.setrdNovaSenha('@Teste121');
    expect(rSenha.validaRedigiteNovaSenha(), isA<String>());
  });
}
