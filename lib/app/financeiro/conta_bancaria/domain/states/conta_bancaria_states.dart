import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/entities/conta_bancaria.dart';

sealed class ContaBancariaStates {}

final class ContaBancariaInitialState extends ContaBancariaStates {}

final class ContaBancariaLoadingState extends ContaBancariaStates {}

final class ContaBancariaSuccessState extends ContaBancariaStates {
  final String _message;

  ContaBancariaSuccessState(this._message);

  String get message => _message;
}

final class ContaBancariaErrorState extends ContaBancariaStates {
  final String _message;

  ContaBancariaErrorState(this._message);

  String get message => _message;
}

final class ContaBancariaConsultarErrorState extends ContaBancariaStates {
  final String _message;

  ContaBancariaConsultarErrorState(this._message);

  String get message => _message;
}

final class ContaBancariaConsultarSuccessState extends ContaBancariaStates {
  final ContaBancaria _contaBancaria;

  ContaBancariaConsultarSuccessState(this._contaBancaria);

  ContaBancaria get contaBancaria => _contaBancaria;
}

final class ContaBancariaConsultarVariosSuccessState
    extends ContaBancariaStates {
  final List<ContaBancaria> _contasBancaria;

  ContaBancariaConsultarVariosSuccessState(this._contasBancaria);

  List<ContaBancaria> get contasBancaria => _contasBancaria;
}

final class ContaBancariaConsultarBancosError extends ContaBancariaStates {
  final String _message;

  ContaBancariaConsultarBancosError(this._message);

  String get message => _message;
}
