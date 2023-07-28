import 'package:autlog_erp_front/app/auth/domain/entities/altera_senha.dart';

sealed class AlterarSenhaEvent {}

final class AlterarSenhaSubmit extends AlterarSenhaEvent {
  AlterarSenhaSubmit(this.data);
  final AlteraSenha data;
}
