import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/entities/colaborador.dart';

sealed class ColaboradorStates {}

final class ColaboradorInitialState extends ColaboradorStates {}

final class ColaboradorLoadingState extends ColaboradorStates {}

final class ColaboradorSuccessState extends ColaboradorStates {
  final String _message;

  ColaboradorSuccessState(this._message);

  String get message => _message;
}

final class ColaboradorFailureState extends ColaboradorStates {
  final String _message;

  ColaboradorFailureState(this._message);

  String get message => _message;
}

final class ColaboradorConsultarSuccessState extends ColaboradorStates {
  final Colaborador _colaborador;

  ColaboradorConsultarSuccessState(this._colaborador);

  Colaborador get colaborador => _colaborador;
}

final class ColaboradorConsultarVariosSuccessState extends ColaboradorStates {
  final List<Colaborador> _colaboradores;

  ColaboradorConsultarVariosSuccessState(this._colaboradores);

  List<Colaborador> get colaboradores => _colaboradores;
}
