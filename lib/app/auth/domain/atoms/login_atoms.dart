import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/auth/domain/entities/login.dart';
import 'package:autlog_erp_front/app/auth/domain/states/login_state.dart';

//Atoms
final loginState = Atom<LoginState>(LoginInitial());

//Actions
final setLogin = Atom<Login?>(null);
