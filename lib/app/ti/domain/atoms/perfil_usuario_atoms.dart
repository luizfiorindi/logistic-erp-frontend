import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/ti/domain/states/perfil_usuario_states.dart';

//Atoms
final perfilUsuarioState =
    Atom<PerfilUsuarioStates>(PerfilUsuarioInitialState());

//Actions
final perfilUsuarioAdicionar =
    Atom<({String idUsuario, int idPerfil})>((idUsuario: '', idPerfil: 0));

final perfilUsuarioRemover =
    Atom<({String idUsuario, int idPerfil})>((idUsuario: '', idPerfil: 0));

final perfilUsuarioConsultar = Atom<({String idUsuario})>((idUsuario: ''));
