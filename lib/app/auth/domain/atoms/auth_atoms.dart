import 'package:autlog_erp_front/app/auth/data/models/auth_user.dart';
import 'package:autlog_erp_front/app/auth/domain/states/auth_state.dart';
import 'package:asp/asp.dart';

//Atoms
final user = Atom<AuthUser?>(null);

final userState = Atom<AuthState>(LoggedOut());

//Actions
final setLogin = Atom<AuthUser?>(null);

final setLogout = Atom.action();
