import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/auth/domain/entities/altera_senha.dart';
import 'package:autlog_erp_front/app/auth/domain/states/alterar_senha_state.dart';

//Atoms
final alteraSenhaState = Atom<AlterarSenhaState>(AlterarSenhaInitial());

//Actions
final alteraSenhaSubmit = Atom<AlteraSenha>(AlteraSenha.empty());
