import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/entities/caixinha.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/models/caixinha_consultar_filtros.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/states/caixinha_states.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/entities/categoria_caixinha.dart';

//Atoms
final caixinhaState = Atom<CaixinhaStates>(CaixinhaInitialState());

final caixinhaLancamentoState = Atom<CaixinhaStates>(CaixinhaInitialState());

final caixinhaExportarCreditosState =
    Atom<CaixinhaStates>(CaixinhaInitialState());

final caixinhaExportarDebitosState =
    Atom<CaixinhaStates>(CaixinhaInitialState());

final caixinhaExportarGeralState = Atom<CaixinhaStates>(CaixinhaInitialState());

final caixinhaConsultarCategoriaState =
    Atom<CaixinhaStates>(CaixinhaInitialState());

final caixinhaSaldo = Atom<double>(0);

final caixinhaCreditos = Atom<List<Caixinha>>([]);

final caixinhaDebitos = Atom<List<Caixinha>>([]);

final caixinhaCreditosTotal = Atom<double>(0);

final caixinhaDebitosTotal = Atom<double>(0);

final caixinhaCategorias = Atom<List<CategoriaCaixinha>>([]);

final caixinhaDescCategoria = Atom<String>('');

//Actions
final salvarCaixinha = Atom<Caixinha>(Caixinha.empty());

final alterarCaixinha = Atom<Caixinha>(Caixinha.empty());

final excluirCaixinha = Atom<int>(0);

final consultarCaixinha =
    Atom<CaixinhaConsultarFiltros>(CaixinhaConsultarFiltros.empty());

final consultarCaixinhaCategorias = Atom.action();

final exportarXLSCreditosCaixinha = Atom<List<Caixinha>>([]);

final exportarXLSDebitosCaixinha = Atom<List<Caixinha>>([]);

final exportarXLSGeralCaixinha =
    Atom<({List<Caixinha> creditos, List<Caixinha> debitos})>(
        (creditos: [], debitos: []));
