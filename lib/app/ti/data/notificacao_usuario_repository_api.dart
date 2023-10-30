import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:autlog_erp_front/app/ti/data/notificacao_usuario_repository.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/notificacao_usuario.dart';
import 'package:autlog_erp_front/app/ti/domain/errors/notificacao_usuario_errors.dart';

class NotificacaoUsuarioRepositoryAPI implements NotificacaoUsuarioRepository {
  final HttpService httpService;

  NotificacaoUsuarioRepositoryAPI(this.httpService);

  @override
  Future<List<NotificacaoUsuario>> consultarNotificacoes(
      String idUsuario) async {
    const url = 'notificacoes_usuario/consultar';
    final data = {'id_usuario': idUsuario};
    try {
      final output = await httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final msg = output.data['msg'].toString();
        throw ConsultarNotificacaoError(msg);
      }
      final List<NotificacaoUsuario> notificacoes = [];
      final json = output.data['notificacoes'];
      for (var value in json) {
        final notificacao = NotificacaoUsuario.fromJson(value);
        notificacoes.add(notificacao);
      }
      return notificacoes;
    } on RequestError catch (e) {
      throw ConsultarNotificacaoError(e.toString());
    }
  }

  @override
  Future<List<NotificacaoUsuario>> consultarNotificacoesUsuario(
      String idUsuario) async {
    const url = 'notificacoes_usuario/consultar_usuario';
    final data = {'id_usuario': idUsuario};
    try {
      final output = await httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final msg = output.data['msg'].toString();
        throw ConsultarNotificacaoUsuarioError(msg);
      }
      final List<NotificacaoUsuario> notificacoes = [];
      final json = output.data['notificacoes'];
      for (var value in json) {
        final notificacao = NotificacaoUsuario.fromJson(value);
        notificacoes.add(notificacao);
      }
      return notificacoes;
    } on RequestError catch (e) {
      throw ConsultarNotificacaoUsuarioError(e.toString());
    }
  }

  @override
  Future<void> adicionarNotificacao(
      NotificacaoUsuario notificacao, String idUsuario) async {
    const url = 'notificacoes_usuario/adicionar';
    final data = {'id_notificacao': notificacao.id, 'id_usuario': idUsuario};
    try {
      final output = await httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final msg = output.data['msg'].toString();
        throw AdicionarNotificacaoError(msg);
      }
    } on RequestError catch (e) {
      throw AdicionarNotificacaoError(e.toString());
    }
  }

  @override
  Future<void> removerNotificacao(NotificacaoUsuario notificacao) async {
    const url = 'notificacoes_usuario/remover';
    final data = {'id_cad_email': notificacao.idCadEmail};
    try {
      final output = await httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final msg = output.data['msg'].toString();
        throw RemoverNotificacaoError(msg);
      }
    } on RequestError catch (e) {
      throw RemoverNotificacaoError(e.toString());
    }
  }
}
