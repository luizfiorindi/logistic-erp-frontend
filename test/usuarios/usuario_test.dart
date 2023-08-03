import 'package:autlog_erp_front/app/ti/domain/entities/usuario.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late Usuario usuario;

  setUp(() {
    usuario = Usuario.empty();
    usuario.setID('usuario.teste');
    usuario.setNome('Usuario Teste');
    usuario.setSenha('@Teste123');
    usuario.setEmail('teste@email.com');
  });

  test('Deve criar um novo usuário e validar os campos', () {
    final validaId = usuario.id.validator();
    final validaNome = usuario.nome.validator();
    final validaSenha = usuario.validarSenha();
    final validaEmail = usuario.email.validator();
    usuario.setSenha('');
    final validaSenha2 = usuario.validarSenha();
    expect(validaId, null);
    expect(validaNome, null);
    expect(validaSenha, null);
    expect(validaEmail, null);
    expect(validaSenha2, null);
  });

  test('Deve criar um novo usuário e não validar os campos inválidos', () {
    usuario.setID('');
    usuario.setNome('');
    usuario.setEmail('invalid.email');
    usuario.setSenha('senha');
    final validaId = usuario.id.validator();
    final validaNome = usuario.nome.validator();
    final validaSenha = usuario.validarSenha();
    final validaEmail = usuario.email.validator();
    usuario.setID('teste.usuario.muito.grande');
    usuario.setNome('Teste Nome muito grande ddhdjd djdjdjhd djdjdh ssddff');
    usuario.setEmail('testeemailmuitograndeddhdjddjdjdjhddjdjdh@teste.com');
    final validaId2 = usuario.id.validator();
    final validaNome2 = usuario.nome.validator();
    final validaEmail2 = usuario.email.validator();
    expect(validaId, 'Usuário obrigatório');
    expect(validaNome, 'Nome é obrigatório');
    expect(validaSenha, 'Nova senha inválida');
    expect(validaEmail, 'Email inválido');
    expect(validaId2, 'Usuário deve ter no máximo 20 caracteres');
    expect(validaNome2, 'Nome deve ter no máximo 50 caracteres');
    expect(validaEmail2, 'Email deve ter no máximo 50 caracteres');
  });

  test('Deve criar um novo usuário e exportar para json', () {
    final usuarioJson = usuario.toJson();
    expect(usuarioJson['id'], 'usuario.teste');
    expect(usuarioJson['nome'], 'Usuario Teste');
    expect(usuarioJson['email'], 'teste@email.com');
    expect(usuarioJson['senha'], '@Teste123');
    expect(usuarioJson['altera_senha'], true);
    expect(usuarioJson['ponto_padrao'], null);
    expect(usuarioJson['separador'], false);
    expect(usuarioJson['conferente'], false);
    expect(usuarioJson['ativo'], true);
  });

  test('Deve criar um novo usuário de um json', () {
    const usuarioJson = {
      'usuario': {
        'id': 'usuario.teste',
        'nome': 'Usuario Teste',
        'email': 'teste@email.com',
        'altera_senha': false,
        'separador': false,
        'conferente': false,
        'ativo': true,
        'data_altera_senha': '2023-07-31T09:38:32.863000',
        'ponto_padrao': 2,
      }
    };
    final novoUsuario = Usuario.fromJson(usuarioJson);
    expect(novoUsuario.id.toString(), 'usuario.teste');
    expect(novoUsuario.nome.toString(), 'Usuario Teste');
    expect(novoUsuario.email.toString(), 'teste@email.com');
    expect(novoUsuario.alteraSenha, false);
    expect(novoUsuario.separador, false);
    expect(novoUsuario.conferente, false);
    expect(novoUsuario.ativo, true);
    expect(novoUsuario.dataAlteraSenha.toString(), '2023-07-31 09:38:32.863');
    expect(novoUsuario.pontoPadrao, 2);
  });
}
