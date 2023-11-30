import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/entities/banco.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/entities/conta_bancaria.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/states/conta_bancaria_states.dart';

//Atoms
final contaBancariaState =
    Atom<ContaBancariaStates>(ContaBancariaInitialState());

final contaBancariaDetalhesState =
    Atom<ContaBancariaStates>(ContaBancariaInitialState());

final contaBancariaFiltroDescricao = Atom<String?>(null);

final contaBancariaKeyDescricao = Atom<int>(0);

final contaBancariaFiltroAtivos = Atom<bool>(true);

final contaBancariaBancos = Atom<List<Banco>>([]);

//Actions
final contaBancariaSalvar = Atom<ContaBancaria>(ContaBancaria.empty());

final contaBancariaAlterar = Atom<ContaBancaria>(ContaBancaria.empty());

final contaBancariaConsultar = Atom<int>(-1);

final contaBancariaConsultarVarios =
    Atom<({String descricao, bool ativo})>((ativo: true, descricao: ''));

final contaBancariaConsultarBancos = Atom.action();
