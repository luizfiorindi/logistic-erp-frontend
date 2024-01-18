import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/entities/categoria_caixinha.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/states/categoria_caixinha_states.dart';

//Atoms
final categoriaCaixinhaState =
    Atom<CategoriaCaixinhaStates>(CategoriaCaixinhaInitialState());

final categoriaCaixinhaDetalhesState =
    Atom<CategoriaCaixinhaStates>(CategoriaCaixinhaInitialState());

final descFilterCategoriaCaixinha = Atom<String?>(null);

final ativoFilterCategoriaCaixinha = Atom<bool>(true);

final descKeyCategoriaCaixinha = Atom<int>(0);

//Actions
final salvarCategoriaCaixinha =
    Atom<CategoriaCaixinha>(CategoriaCaixinha.empty());

final alterarCategoriaCaixinha =
    Atom<CategoriaCaixinha>(CategoriaCaixinha.empty());

final consultarCategoriaCaixinha = Atom<int>(-1);

final consultarVariosCategoriaCaixinha =
    Atom<({String desc, bool ativo})>((desc: '', ativo: true));
