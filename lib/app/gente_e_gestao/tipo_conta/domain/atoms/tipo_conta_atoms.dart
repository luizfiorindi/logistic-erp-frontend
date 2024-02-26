import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/entities/tipo_conta.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/states/tipo_conta_states.dart';

//Atoms
final tipoContaState = Atom<TipoContaStates>(TipoContaInitialState());
final tipoContaDetalhesState = Atom<TipoContaStates>(TipoContaInitialState());
final filtroDescricaoTipoConta = Atom<String>('');
final filtroAtivosTipoConta = Atom<bool>(true);
final keyDescricaoTipoConta = Atom<int>(0);

//Actions
final salvarTipoConta = Atom<TipoConta>(TipoConta.empty());
final alterarTipoConta = Atom<TipoConta>(TipoConta.empty());
final excluirTipoConta = Atom<int>(-1);
final consultarTipoConta = Atom<({int id, String? desc})>((id: -1, desc: null));
final consultarVariosTipoConta =
    Atom<({bool ativos, String desc})>((ativos: true, desc: ''));
