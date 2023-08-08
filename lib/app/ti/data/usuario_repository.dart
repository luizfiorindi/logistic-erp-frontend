import 'package:autlog_erp_front/app/ti/domain/entities/usuario.dart';

abstract interface class UsuarioRepository {
  Future<void> salvar(Usuario usuario);

  Future<void> excluir(Usuario usuario);

  Future<Usuario> consultar(String idUsuario);

  Future<void> alterar(Usuario usuario);

  Future<void> alterarSenha(String idUsuario, String novaSenha);

  Future<List<Usuario>> consultarVarios();
}
