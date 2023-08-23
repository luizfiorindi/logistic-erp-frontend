import 'package:autlog_erp_front/app/auth/data/models/auth_user.dart';

sealed class LoginState {}

final class LoginInitial extends LoginState {}

final class LoginLoading extends LoginState {}

final class LoginSuccess extends LoginState {
  final AuthUser authUser;

  LoginSuccess(this.authUser);
}

final class LoginFailure extends LoginState {
  final String message;
  LoginFailure(this.message);
}
