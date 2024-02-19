import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/entities/genero.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/states/genero_states.dart';

//Atoms
final generoState = Atom<GeneroStates>(GeneroInitialState());

final generoDetalhesState = Atom<GeneroStates>(GeneroInitialState());

final filtroDescGenero = Atom<String?>(null);

final filtroAtivoGenero = Atom<bool>(true);

final descKeyGenero = Atom<int>(0);

//Actions
final salvarGenero = Atom<Genero>(Genero.empty());

final alterarGenero = Atom<Genero>(Genero.empty());

final excluirGenero = Atom<int>(-1);

final consultarGenero = Atom<({int id, String desc})>((id: -1, desc: ''));

final consultarVariosGenero =
    Atom<({bool ativos, String desc})>((ativos: true, desc: ''));
