import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/perfil.dart';
import 'package:autlog_erp_front/app/ti/domain/states/perfil_acessos_states.dart';

//Atoms
final perfilAcessosState =
    Atom<PerfilAcessosStates>(PerfilAcessosInitialState());
final perfilAcessosDetalhesState =
    Atom<PerfilAcessosStates>(PerfilAcessosInitialState());
final perfilAcessosTextState = Atom<String?>(null);
final perfilAcessosKeyState = Atom<int>(0);

//Actions
final perfilAcessosSalvar = Atom<Perfil>(Perfil.empty());
final perfilAcessosAlterar = Atom<Perfil>(Perfil.empty());
final perfilAcessosConsultar = Atom<int>(0);
final perfilAcessosConsultarVarios = Atom<String>('');
