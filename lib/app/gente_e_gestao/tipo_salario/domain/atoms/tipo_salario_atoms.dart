import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/entities/tipo_salario.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/states/tipo_salario_states.dart';

//Atoms
final tipoSalarioState = Atom<TipoSalarioStates>(TipoSalarioInitialState());

final tipoSalarioDetalhesState =
    Atom<TipoSalarioStates>(TipoSalarioInitialState());

final descFiltroTipoSalario = Atom<String?>(null);

final ativoFiltroTipoSalario = Atom<bool?>(true);

final keyDescFiltroTipoSalario = Atom<int>(0);

//Actions
final salvarTipoSalario = Atom<TipoSalario>(TipoSalario.empty());

final alterarTipoSalario = Atom<TipoSalario>(TipoSalario.empty());

final excluirTipoSalario = Atom<int>(-1);

final consultarTipoSalario =
    Atom<({int id, String? desc})>((id: -1, desc: null));

final consultarVariosTipoSalario =
    Atom<({bool ativos, String? desc})>((ativos: true, desc: null));
