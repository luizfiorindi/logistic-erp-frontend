import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/usuario.dart';
import 'package:autlog_erp_front/app/ti/domain/states/usuario_states.dart';

//Atoms
final usuarioState = Atom<UsuarioStates>(UsuarioInitial());
final usuarioDetalhesState = Atom<UsuarioStates>(UsuarioInitial());
final usuarioAtivosState = Atom<bool>(true);
final usuarioInativosState = Atom<bool>(false);
final usuarioTextState = Atom<String?>(null);
final usuarioKey = Atom<int>(0);

//Actions
final usuarioConsultar = Atom<String>('');
final usuarioConsultarVarios =
    Atom<({bool ativos, bool inativos, String? text})>(
        (ativos: true, inativos: false, text: null));
final usuarioSalvar = Atom<Usuario>(Usuario.empty());
final usuarioAlterar = Atom<Usuario>(Usuario.empty());
final usuarioExcluir = Atom<Usuario>(Usuario.empty());
final usuarioAlterarSenha = Atom<({String idUsuario, String novaSenha})>(
    (idUsuario: '', novaSenha: ''));
