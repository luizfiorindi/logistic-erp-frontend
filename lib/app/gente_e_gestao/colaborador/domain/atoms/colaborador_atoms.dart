import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/entities/banco.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/entities/colaborador.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/states/colaborador_states.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/entities/genero.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/entities/status_colaborador.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/entities/tipo_conta.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/entities/tipo_contrato.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/entities/tipo_salario.dart';

//Atoms
final colaboradorState = Atom<ColaboradorStates>(ColaboradorInitialState());
final colaboradorDetalhesState =
    Atom<ColaboradorStates>(ColaboradorInitialState());
final colaboradorConsultasState =
    Atom<ColaboradorStates>(ColaboradorInitialState());
final filtroColaboradorNome = Atom<String?>(null);
final filtroColaboradorCpf = Atom<String?>(null);
final filtroColaboradorStatus = Atom<int?>(null);
final keyColaboradorNome = Atom<int>(0);
final keyColaboradorCpf = Atom<int>(0);
final colaboradorGenero = Atom<List<Genero>>([]);
final colaboradorStatus = Atom<List<StatusColaborador>>([]);
final colaboradorTipoSalario = Atom<List<TipoSalario>>([]);
final colaboradorTipoConta = Atom<List<TipoConta>>([]);
final colaboradorBanco = Atom<List<Banco>>([]);
final colaboradorTipoContrato = Atom<List<TipoContrato>>([]);

//Actions
final salvarColaborador = Atom<Colaborador>(Colaborador.empty());
final alterarColaborador = Atom<Colaborador>(Colaborador.empty());
final consultarColaborador = Atom<int>(-1);
final consultarVariosColaborador =
    Atom<({String? nome, String? cpf, int? idStatus})>(
  (nome: null, cpf: null, idStatus: null),
);
final colaboradorGetGenero = Atom.action();
final colaboradorGetStatus = Atom.action();
final colaboradorGetTipoSalario = Atom.action();
final colaboradorGetTipoConta = Atom.action();
final colaboradorGetBanco = Atom.action();
final colaboradorGetTipoContrato = Atom.action();
