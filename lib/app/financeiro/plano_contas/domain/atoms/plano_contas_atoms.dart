import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/entities/centro_custo.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/entities/plano_contas.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/states/plano_contas_states.dart';

//Atoms
final planoContasState = Atom<PlanoContasStates>(PlanoContasInitialState());
final planoContasDetalhesState =
    Atom<PlanoContasStates>(PlanoContasInitialState());
final planoContasDescricaoFilter = Atom<String?>(null);
final planoContasAtivosFilter = Atom<bool>(true);
final planoContasDescricaoKey = Atom<int>(0);
final planoContasCentroCustos = Atom<List<CentroCusto>>([]);

//Actions
final planoContasSalvar = Atom<PlanoContas>(PlanoContas.empty());
final planoContasAlterar = Atom<PlanoContas>(PlanoContas.empty());
final planoContasConsultar = Atom<int>(-1);
final planoContasConsultarVarios =
    Atom<({String? descricao, bool ativos})>((descricao: null, ativos: true));
final planoContasConsultarCentrosCustos = Atom.action();
