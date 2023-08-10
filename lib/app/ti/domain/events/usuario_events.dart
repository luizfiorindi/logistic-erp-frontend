import 'package:autlog_erp_front/app/ti/domain/entities/usuario.dart';

sealed class UsuarioEvents {}

final class UsuarioSalvar extends UsuarioEvents {
  UsuarioSalvar(this.usuario);
  final Usuario usuario;
}

final class UsuarioAlterar extends UsuarioEvents {
  UsuarioAlterar(this.usuario);
  final Usuario usuario;
}

final class UsuarioExcluir extends UsuarioEvents {
  UsuarioExcluir(this.usuario);
  final Usuario usuario;
}

final class UsuarioAlterarSenha extends UsuarioEvents {
  UsuarioAlterarSenha({
    required this.idUsuario,
    required this.novaSenha,
  });

  final String idUsuario;
  final String novaSenha;
}

final class UsusarioConsultar extends UsuarioEvents {
  UsusarioConsultar(this.idUsuario);
  final String idUsuario;
}

final class UsuarioConsultarVarios extends UsuarioEvents {
  UsuarioConsultarVarios({
    required this.ativos,
    required this.inativos,
    this.text,
  });

  final bool inativos;
  final bool ativos;
  final String? text;
}
