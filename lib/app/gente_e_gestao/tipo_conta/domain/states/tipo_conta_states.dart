import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/entities/tipo_conta.dart';

sealed class TipoContaStates {}

final class TipoContaInitialState extends TipoContaStates {}

final class TipoContaLoadingState extends TipoContaStates {}

final class TipoContaSuccessState extends TipoContaStates {
  final String _message;

  TipoContaSuccessState(this._message);

  String get message => _message;
}

final class TipoContaFailureState extends TipoContaStates {
  final String _message;

  TipoContaFailureState(this._message);

  String get message => _message;
}

final class TipoContaConsultarSuccessState extends TipoContaStates {
  final TipoConta _tipoConta;

  TipoContaConsultarSuccessState(this._tipoConta);

  TipoConta get tipoConta => _tipoConta;
}

final class TipoContaConsultarVariosSuccessState extends TipoContaStates {
  final List<TipoConta> _tiposConta;

  TipoContaConsultarVariosSuccessState(this._tiposConta);

  List<TipoConta> get tiposConta => _tiposConta;
}
