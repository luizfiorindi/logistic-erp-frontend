import 'package:autlog_erp_front/app/ti/domain/entities/perfil.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/perfil_acessos.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/perfil_usuario.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final List<Perfil> perfis = [];
  perfis.add(
      Perfil(id: 1, nome: 'Perfil 1', ativo: true, acessos: PerfilAcessos()));
  perfis.add(
      Perfil(id: 2, nome: 'Perfil 2', ativo: true, acessos: PerfilAcessos()));
  perfis.add(
      Perfil(id: 3, nome: 'Perfil 3', ativo: true, acessos: PerfilAcessos()));

  test('Deve criar um perfil usuário sem perfis e perfis usuário', () {
    final perfilUsuario = PerfilUsuario(idUsuario: 'usuario.teste');
    expect(perfilUsuario.idUsuario, 'usuario.teste');
    expect(perfilUsuario.perfisUsuario.length, 0);
    expect(perfilUsuario.perfis.length, 0);
  });

  test('Deve criar um perfil usuario com perfis e perfis usuário', () {
    final perfisUsuario = [
      {'id': 1, 'nome': 'Perfil 1'},
      {'id': 2, 'nome': 'Perfil 2'},
    ];
    final perfilUsuario = PerfilUsuario(
        idUsuario: 'usuario.teste',
        perfis: perfis,
        perfisUsuario: perfisUsuario);
    expect(perfilUsuario.perfisUsuario.length, 2);
  });

  test(
      'Deve criar um perfil usuário sem perfis e perfis usuário e adicionar os perfis e perfis usuário',
      () {
    final perfilUsuario = PerfilUsuario(idUsuario: 'usuario.teste');
    final perfisUsuario = [
      {'id': 1, 'nome': 'Perfil 1'},
      {'id': 2, 'nome': 'Perfil 2'},
    ];
    perfilUsuario.setPerfis(perfis);
    perfilUsuario.setPerfisUsuario(perfisUsuario);
    expect(perfilUsuario.perfis.length, 3);
    expect(perfilUsuario.perfisUsuario.length, 2);
  });

  test('Não deve adicionar perfis inativos em um novo perfil usuário', () {
    final perfilUsuario = PerfilUsuario(idUsuario: 'usuario.teste');
    final List<Perfil> perfis2 = [
      Perfil(id: 1, nome: 'Perfil 1', ativo: true, acessos: PerfilAcessos()),
      Perfil(id: 2, nome: 'Perfil 2', ativo: true, acessos: PerfilAcessos()),
      Perfil(id: 3, nome: 'Perfil 3', ativo: true, acessos: PerfilAcessos()),
      Perfil(id: 4, nome: 'Perfil 4', ativo: false, acessos: PerfilAcessos()),
    ];
    expect(perfis2.length, 4);
    perfilUsuario.setPerfis(perfis2);
    expect(perfilUsuario.perfis.length, 3);
  });
}
