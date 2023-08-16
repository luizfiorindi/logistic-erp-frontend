import '../entities/usuario.dart';

sealed class UsuarioStates {}

final class UsuarioInitial extends UsuarioStates {}

final class UsuarioLoading extends UsuarioStates {}

final class UsuarioSuccess extends UsuarioStates {
  UsuarioSuccess(this.message);
  final String message;
}

final class UsuarioError extends UsuarioStates {
  UsuarioError(this.message);
  final String message;
}

final class UsuarioConsultarSuccess extends UsuarioStates {
  UsuarioConsultarSuccess(this.usuario);
  final Usuario usuario;
}

final class UsuarioConsultarVariosSuccess extends UsuarioStates {
  UsuarioConsultarVariosSuccess(this.usuarios);
  final List<Usuario> usuarios;
}

final class UsuarioExcluirSuccess extends UsuarioStates {
  UsuarioExcluirSuccess(this.message);
  final String message;
}
