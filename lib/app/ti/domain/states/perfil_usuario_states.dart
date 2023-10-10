import 'package:autlog_erp_front/app/ti/domain/entities/perfil_usuario.dart';

sealed class PerfilUsuarioStates {}

final class PerfilUsuarioInitialState extends PerfilUsuarioStates {}

final class PerfilUsuarioLoadingState extends PerfilUsuarioStates {}

final class PerfilUsuarioSuccessState extends PerfilUsuarioStates {
  final String message;

  PerfilUsuarioSuccessState(this.message);
}

final class PerfilUsuarioErrorState extends PerfilUsuarioStates {
  final String message;

  PerfilUsuarioErrorState(this.message);
}

final class PerfilUsuarioConsultarSuccessState extends PerfilUsuarioStates {
  final PerfilUsuario perfilUsuario;

  PerfilUsuarioConsultarSuccessState(this.perfilUsuario);
}
