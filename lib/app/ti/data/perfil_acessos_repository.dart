import 'package:autlog_erp_front/app/ti/domain/entities/perfil.dart';

abstract interface class PerfilAcessosRepository {
  Future<void> salvar(Perfil perfil);

  Future<void> alterar(Perfil perfil);

  Future<Perfil> consultar(int id);

  Future<List<Perfil>> consultarVarios();
}
