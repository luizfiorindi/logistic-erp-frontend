import 'package:autlog_erp_front/app/ti/domain/entities/perfil_usuario.dart';

abstract interface class PerfilUsuarioRepository {
  Future<void> adicionar(String idUsuario, int idPerfil);

  Future<void> remover(String idUsuario, int idPerfil);

  Future<PerfilUsuario> consultar(String idUsuario);
}
