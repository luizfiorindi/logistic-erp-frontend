import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/ti/data/notificacao_usuario_repository.dart';
import 'package:autlog_erp_front/app/ti/domain/atoms/notificacao_usuario_atoms.dart';
import 'package:autlog_erp_front/app/ti/domain/errors/notificacao_usuario_errors.dart';
import 'package:autlog_erp_front/app/ti/domain/states/notificacao_usuario_state.dart';

class NotificacaoUsuarioReducer extends Reducer {
  final NotificacaoUsuarioRepository repository;

  NotificacaoUsuarioReducer(this.repository) {
    on(() => [notificacaoUsuarioConsultarDisponiveis],
        _notificacaoUsuarioConsultarPermitidas);
    on(() => [notificacaoUsuarioConsultarAtribuidas],
        _notificacaoUsuarioConsultarAtribuidas);
    on(() => [notificacaoUsuarioAdicionar], _notificacaoUsuarioAdicionar);
    on(() => [notificacaoUsuarioRemover], _notificacaoUsuarioRemover);
  }

  _notificacaoUsuarioConsultarPermitidas() async {
    final (:idUsuario) = notificacaoUsuarioConsultarDisponiveis.value;
    if (idUsuario == null) {
      return;
    }
    notificacaoUsuarioState.value = NotificacaoUsuarioLoadingState();
    try {
      final notificacoes = await repository.consultarNotificacoes(idUsuario);
      notificacaoUsuarioDisponiveis.value = notificacoes;
      notificacaoUsuarioState.value = NotificacaoUsuarioInitialState();
    } on ConsultarNotificacaoError catch (e) {
      notificacaoUsuarioState.value =
          NotificacaoUsuarioErrorState(e.toString());
      notificacaoUsuarioDisponiveis.value = [];
    }
  }

  _notificacaoUsuarioConsultarAtribuidas() async {
    final (:idUsuario) = notificacaoUsuarioConsultarAtribuidas.value;
    if (idUsuario == null) {
      return;
    }
    notificacaoUsuarioState.value = NotificacaoUsuarioLoadingState();
    try {
      final notificacoes =
          await repository.consultarNotificacoesUsuario(idUsuario);
      notificacaoUsuarioAtribuidas.value = notificacoes;
      notificacaoUsuarioState.value = NotificacaoUsuarioInitialState();
    } on ConsultarNotificacaoUsuarioError catch (e) {
      notificacaoUsuarioState.value =
          NotificacaoUsuarioErrorState(e.toString());
      notificacaoUsuarioAtribuidas.value = [];
    }
  }

  _notificacaoUsuarioAdicionar() async {
    final (:notificacao, :idUsuario) = notificacaoUsuarioAdicionar.value;
    if (notificacao == null || idUsuario == null) {
      return;
    }
    notificacaoUsuarioState.value = NotificacaoUsuarioLoadingState();
    try {
      await repository.adicionarNotificacao(notificacao, idUsuario);
      notificacaoUsuarioState.value =
          NotificacaoUsuarioSuccessState('Notificação adicionada com sucesso');
    } on AdicionarNotificacaoError catch (e) {
      notificacaoUsuarioState.value =
          NotificacaoUsuarioErrorState(e.toString());
    }
  }

  _notificacaoUsuarioRemover() async {
    final notificacao = notificacaoUsuarioRemover.value;
    if (notificacao == null) {
      return;
    }
    notificacaoUsuarioState.value = NotificacaoUsuarioLoadingState();
    try {
      await repository.removerNotificacao(notificacao);
      notificacaoUsuarioState.value =
          NotificacaoUsuarioSuccessState('Notificação removida com sucesso');
    } on RemoverNotificacaoError catch (e) {
      notificacaoUsuarioState.value =
          NotificacaoUsuarioErrorState(e.toString());
    }
  }

  @override
  void dispose() {
    notificacaoUsuarioState.value = NotificacaoUsuarioInitialState();
    notificacaoUsuarioDisponiveis.value = [];
    notificacaoUsuarioAtribuidas.value = [];
    super.dispose();
  }
}
