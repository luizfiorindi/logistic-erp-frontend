import 'package:autlog_erp_front/app/ti/domain/entities/perfil.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/perfil_acessos.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Deve criar um perfil vazio e alterar suas propriedades', () {
    final novoPerfil = Perfil.empty();
    novoPerfil.setNome('Teste de TI');
    novoPerfil.setAtivo(false);
    novoPerfil.acessos.alteraDataProducao = true;
    expect(novoPerfil.nome, 'Teste de TI');
    expect(novoPerfil.ativo, false);
    expect(novoPerfil.acessos.alteraDataProducao, true);
    expect(novoPerfil.acessos.alteraAgendamento, false);
  });

  test('Deve criar um perfil e passar uma estancia de acessos', () {
    final novoPerfil = Perfil.empty();
    final acessos = PerfilAcessos();
    acessos.alteraAgendamento = true;
    novoPerfil.setAcessos(acessos);
    expect(novoPerfil.acessos.alteraAgendamento, true);
  });

  test('Deve criar um perfil e validar um nome com 100 caracteres', () {
    final novoPerfil = Perfil.empty();
    novoPerfil.setNome(
        'djdkdkdjdkdjdkdjdkdkdjdkdjdkdjdkdkdkjdkdkjdkdkdjdkdkjdkdkjdkjdkdkjdkjdlkdjlkjdlkjdkjdkjdlkjdlkjdlkdr');
    expect(novoPerfil.validateNome(), null);
  });
  test('Deve criar um perfil e não validar um nome com mais de 100 caracteres',
      () {
    final novoPerfil = Perfil.empty();
    novoPerfil.setNome(
        'djdkdkdjdkdjdkdjdkdkdjdkdjdkdjdkdkdkjdkdkjdkdkdjdkdkjdkdkjdkjdkdkjdkjdlkdjlkjdlkjdkjdkjdlkjdlkjdlkddf');
    expect(novoPerfil.validateNome(), 'Nome só pode ter até 100 caracteres');
  });

  test('Deve criar um perfil e não validar um nome vazio', () {
    final novoPerfil = Perfil.empty();
    expect(novoPerfil.validateNome(), 'Nome não pode ser vazio');
  });

  test('Deve criar um novo perfil e exportar para json', () {
    final novoPerfil = Perfil(
      id: 1,
      nome: 'Teste de TI',
      ativo: true,
      acessos: PerfilAcessos(),
    );
    final perfilJson = novoPerfil.toJson();
    expect(perfilJson['id'], 1);
    expect(perfilJson['nome'], 'Teste de TI');
    expect(perfilJson['ativo'], true);
    expect(perfilJson['acessos']['cTI_PA'], '0');
  });
}
