import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/entities/status_contas_pagar.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/states/status_contas_pagar_states.dart';

//Atoms
final statusContasPagarState =
    Atom<StatusContasPagarStates>(StatusContasPagarInitialState());

final statusContasPagarDetalhesState =
    Atom<StatusContasPagarStates>(StatusContasPagarInitialState());

final descFiltroStatusContasPagar = Atom<String?>(null);

final ativosFiltroStatusContasPagar = Atom<bool>(true);

final keyDescFiltroStatusContasPagar = Atom<int>(0);

//Actions
final salvarStatusContasPagar =
    Atom<StatusContasPagar>(StatusContasPagar.empty());

final alterarStatusContasPagar =
    Atom<StatusContasPagar>(StatusContasPagar.empty());

final excluirStatusContasPagar = Atom<int>(-1);

final consultarStatusContasPagar =
    Atom<({int id, String descricao})>((id: -1, descricao: ''));

final consultarVariosStatusContasPagar =
    Atom<({bool ativos, String descricao})>((ativos: true, descricao: ''));
