import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/entities/status_colaborador.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/states/status_colaborador_states.dart';

//Atoms
final statusColaboradorState =
    Atom<StatusColaboradorStates>(StatusColaboradorInitialState());
final statusColaboradorDetalhesState =
    Atom<StatusColaboradorStates>(StatusColaboradorInitialState());
final descricaoFiltroStatusColaborador = Atom<String?>(null);
final ativoFiltroStatusColaborador = Atom<bool>(true);
final keyDescricaoStatusColaborador = Atom<int>(0);

//Actions
final salvarStatusColaborador =
    Atom<StatusColaborador>(StatusColaborador.empty());
final alterarStatusColaborador =
    Atom<StatusColaborador>(StatusColaborador.empty());
final excluirStatusColaborador = Atom<int>(-1);
final consultarStatusColaborador =
    Atom<({int id, String? desc})>((id: -1, desc: null));
final consultarVariosStatusColaborador =
    Atom<({String desc, bool ativos})>((desc: '', ativos: true));
