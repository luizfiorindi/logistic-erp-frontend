import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/auth/domain/entities/recupera_senha.dart';
import 'package:autlog_erp_front/app/auth/domain/states/recupera_senha_state.dart';

//Atoms
final recuperaSenhaState = Atom<RecuperaSenhaState>(RsInitial());

//Actions
final rsSolicitaToken = Atom<RecuperaSenha>(RecuperaSenha.empty());
final rsAlteraSenhaToken = Atom<RecuperaSenha>(RecuperaSenha.empty());
