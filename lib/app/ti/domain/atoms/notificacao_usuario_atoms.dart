import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/notificacao_usuario.dart';
import 'package:autlog_erp_front/app/ti/domain/states/notificacao_usuario_state.dart';

//Atoms
final notificacaoUsuarioState =
    Atom<NotificacaoUsuarioStates>(NotificacaoUsuarioInitialState());

final notificacaoUsuarioDisponiveis = Atom<List<NotificacaoUsuario>>([]);

final notificacaoUsuarioAtribuidas = Atom<List<NotificacaoUsuario>>([]);

//Actions
final notificacaoUsuarioConsultarDisponiveis =
    Atom<({String? idUsuario})>((idUsuario: null));

final notificacaoUsuarioConsultarAtribuidas =
    Atom<({String? idUsuario})>((idUsuario: null));

final notificacaoUsuarioAdicionar =
    Atom<({NotificacaoUsuario? notificacao, String? idUsuario})>(
        (notificacao: null, idUsuario: null));

final notificacaoUsuarioRemover = Atom<NotificacaoUsuario?>(null);
