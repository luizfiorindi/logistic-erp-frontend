import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/entities/banco.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/states/banco_states.dart';

enum Ordenacao { id, nome }

//Atoms
final bancoState = Atom<BancoStates>(BancoInitialState());

final bancoDetalhesState = Atom<BancoStates>(BancoInitialState());

final filterID = Atom<String?>(null);

final filterNome = Atom<String?>(null);

final filterAtivo = Atom<bool>(true);

final keyNome = Atom<int>(0);

final keyID = Atom<int>(0);

//Actions
final salvarBanco = Atom<Banco>(Banco.empty());

final alterarBanco = Atom<Banco>(Banco.empty());

final consultarBanco = Atom<int>(-1);

final consultarVariosBanco = Atom<
    ({
      bool ativo,
      String nome,
      String id,
      Ordenacao sort,
    })>((
  ativo: true,
  nome: '',
  id: '',
  sort: Ordenacao.id,
));
