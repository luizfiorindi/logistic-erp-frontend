import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/entities/tipo_salario.dart';

sealed class TipoSalarioStates {}

final class TipoSalarioInitialState extends TipoSalarioStates {}

final class TipoSalarioLoadingState extends TipoSalarioStates {}

final class TipoSalarioSuccessState extends TipoSalarioStates {
  final String _message;

  TipoSalarioSuccessState(this._message);

  String get message => _message;
}

final class TipoSalarioFailureState extends TipoSalarioStates {
  final String _message;

  TipoSalarioFailureState(this._message);

  String get message => _message;
}

final class TipoSalarioConsultarSuccessState extends TipoSalarioStates {
  final TipoSalario _tipoSalario;

  TipoSalarioConsultarSuccessState(this._tipoSalario);

  TipoSalario get tipoSalario => _tipoSalario;
}

final class TipoSalarioConsultarVariosSuccessState extends TipoSalarioStates {
  final List<TipoSalario> _tipoSalarioList;

  TipoSalarioConsultarVariosSuccessState(this._tipoSalarioList);

  List<TipoSalario> get tipoSalarioList => _tipoSalarioList;
}
