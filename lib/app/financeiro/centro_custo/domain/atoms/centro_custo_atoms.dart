import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/entities/centro_custo.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/states/centro_custo_states.dart';

//Atoms
final centroCustoState = Atom<CentroCustoStates>(CentroCustoInitialState());
final centroCustoDetalhesState =
    Atom<CentroCustoStates>(CentroCustoInitialState());
final centroCustoDescricaoFilter = Atom<String?>(null);
final centroCustoAtivoFilter = Atom<bool>(true);
final centroCustoDescricaoKey = Atom<int>(0);

//Actions
final centroCustoSalvar = Atom<CentroCusto>(CentroCusto.empty());
final centroCustoAlterar = Atom<CentroCusto>(CentroCusto.empty());
final centroCustoConsultar = Atom<int>(-1);
final centroCustoConsultarVarios =
    Atom<({String? descricao, bool ativo})>((descricao: null, ativo: true));
