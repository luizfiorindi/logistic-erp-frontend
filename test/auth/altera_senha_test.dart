import 'package:autlog_erp_front/app/auth/domain/entities/altera_senha.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AlteraSenha alteraSenha;
  setUp(() => alteraSenha = AlteraSenha.empty());

  test('Deve validar o campo usuário', () {
    alteraSenha.setIdUsuario('usuario.teste');
    final validaUsuario = alteraSenha.idUsuario.validator();
    expect(validaUsuario, null);
  });

  test('Não deve validar o campo usuário vazio', () {
    final validaUsuario = alteraSenha.idUsuario.validator();
    alteraSenha.setIdUsuario(null);
    final validaUsuario2 = alteraSenha.idUsuario.validator();
    expect(validaUsuario, 'Usuário obrigatório');
    expect(validaUsuario2, 'Usuário obrigatório');
  });

  test('Deve validar o campo senha', () {
    alteraSenha.setSenha('senha123');
    final validaSenha = alteraSenha.senha.validator();
    expect(validaSenha, null);
  });

  test('Não deve validar o campo senha vazio', () {
    final validaSenha = alteraSenha.senha.validator();
    alteraSenha.setSenha(null);
    final validaSenha2 = alteraSenha.senha.validator();
    expect(validaSenha, 'Senha obrigatória');
    expect(validaSenha2, 'Senha obrigatória');
  });

  test('Deve validar o campo Nova senha', () {
    alteraSenha.setNovaSenha('teste123');
    final validaNovaSenha = alteraSenha.novaSenha.validator();
    expect(validaNovaSenha, null);
  });

  test('Não deve validar o campo Nova senha vazio', () {
    final validaNovaSenha = alteraSenha.novaSenha.validator();
    alteraSenha.setNovaSenha(null);
    final validaNovaSenha2 = alteraSenha.novaSenha.validator();
    expect(validaNovaSenha, 'Nova Senha obrigatória');
    expect(validaNovaSenha2, 'Nova Senha obrigatória');
  });

  test('Não deve validar o campo Nova senha com uma senha inválida', () {
    alteraSenha.setNovaSenha('teste');
    final validaNovaSenha = alteraSenha.novaSenha.validator();
    expect(validaNovaSenha, 'Nova senha inválida');
  });

  test('Deve validar o campo Redigite nova senha', () {
    alteraSenha.setrdNovaSenha('teste123');
    alteraSenha.setNovaSenha('teste123');
    final validaReNovaSenha = alteraSenha.validaRedigiteNovaSenha();
    expect(validaReNovaSenha, null);
  });

  test('Não deve validar o campo Redigite nova senha com senhas diferentes',
      () {
    alteraSenha.setrdNovaSenha('teste123');
    alteraSenha.setNovaSenha('teste1234');
    final validaReNovaSenha = alteraSenha.validaRedigiteNovaSenha();
    expect(
        validaReNovaSenha, 'Redigite Nova Senha deve ser igual à Nova Senha');
  });

  test('Deve converter Altera Senha para Json', () {
    alteraSenha.setIdUsuario('user.test');
    alteraSenha.setSenha('12345');
    alteraSenha.setNovaSenha('54321');
    final alteraSenhaJson = alteraSenha.toJson();
    expect(alteraSenhaJson['id_usuario'], 'user.test');
    expect(alteraSenhaJson['senha'], '12345');
    expect(alteraSenhaJson['nova_senha'], '54321');
  });
}
