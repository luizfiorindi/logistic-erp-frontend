import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/entities/status_contas_pagar.dart';

sealed class StatusContasPagarStates {}

final class StatusContasPagarInitialState extends StatusContasPagarStates {}

final class StatusContasPagarLoadingState extends StatusContasPagarStates {}

final class StatusContasPagarSuccessState extends StatusContasPagarStates {
  final String _message;

  StatusContasPagarSuccessState(this._message);

  String get message => _message;
}

final class StatusContasPagarFailureState extends StatusContasPagarStates {
  final String _message;

  StatusContasPagarFailureState(this._message);

  String get message => _message;
}

final class StatusContasPagarConsultarSuccessState
    extends StatusContasPagarStates {
  final StatusContasPagar _statusContasPagar;

  StatusContasPagarConsultarSuccessState(this._statusContasPagar);

  StatusContasPagar get statusContasPagar => _statusContasPagar;
}

final class StatusContasPagarConsultarVariosSuccessState
    extends StatusContasPagarStates {
  final List<StatusContasPagar> _statusContasPagarList;

  StatusContasPagarConsultarVariosSuccessState(this._statusContasPagarList);

  List<StatusContasPagar> get statusContasPagarList => _statusContasPagarList;
}
