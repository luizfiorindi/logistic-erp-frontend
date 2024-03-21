import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/entities/status_colaborador.dart';

sealed class StatusColaboradorStates {}

final class StatusColaboradorInitialState extends StatusColaboradorStates {}

final class StatusColaboradorLoadingState extends StatusColaboradorStates {}

final class StatusColaboradorSuccessState extends StatusColaboradorStates {
  final String _message;

  StatusColaboradorSuccessState(this._message);

  String get message => _message;
}

final class StatusColaboradorFailureState extends StatusColaboradorStates {
  final String _message;

  StatusColaboradorFailureState(this._message);

  String get message => _message;
}

final class StatusColaboradorConsultarSuccessState
    extends StatusColaboradorStates {
  final StatusColaborador _statusColaborador;

  StatusColaboradorConsultarSuccessState(this._statusColaborador);

  StatusColaborador get statusColaborador => _statusColaborador;
}

final class StatusColaboradorConsultarVariosSuccessState
    extends StatusColaboradorStates {
  final List<StatusColaborador> _statusColaboradorList;

  StatusColaboradorConsultarVariosSuccessState(this._statusColaboradorList);

  List<StatusColaborador> get statusColaboradorList => _statusColaboradorList;
}
