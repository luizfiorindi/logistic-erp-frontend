import 'package:autlog_erp_front/app/financeiro/bancos/domain/entities/banco.dart';

sealed class BancoStates {}

final class BancoInitialState extends BancoStates {}

final class BancoLoadingState extends BancoStates {}

final class BancoSuccessState extends BancoStates {
  final String _message;

  BancoSuccessState(this._message);

  String get message => _message;
}

final class BancoErrorState extends BancoStates {
  final String _message;

  BancoErrorState(this._message);

  String get message => _message;
}

final class BancoConsultarSuccessState extends BancoStates {
  final Banco _banco;

  BancoConsultarSuccessState(this._banco);

  Banco get banco => _banco;
}

final class BancoConsultarVariosSuccessState extends BancoStates {
  final List<Banco> _bancos;

  BancoConsultarVariosSuccessState(this._bancos);

  List<Banco> get bancos => _bancos;
}

final class BancoConsultarErrorState extends BancoStates {
  final String _message;

  BancoConsultarErrorState(this._message);

  String get message => _message;
}
