import 'package:autlog_erp_front/app/ti/domain/entities/notificacao_usuario.dart';

abstract interface class NotificacaoUsuarioRepository {
  Future<List<NotificacaoUsuario>> consultarNotificacoes(String idUsuario);

  Future<List<NotificacaoUsuario>> consultarNotificacoesUsuario(
      String idUsuario);

  Future<void> adicionarNotificacao(
      NotificacaoUsuario notificacao, String idUsuario);

  Future<void> removerNotificacao(NotificacaoUsuario notificacao);
}
