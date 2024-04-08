import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/entities/tipo_contrato.dart';

sealed class TipoContratoState {}

final class TipoContratoInitialState extends TipoContratoState {}

final class TipoContratoLoadingState extends TipoContratoState {}

final class TipoContratoSuccessState extends TipoContratoState {
  final String _message;

  TipoContratoSuccessState(this._message);

  String get message => _message;
}

final class TipoContratoFailureState extends TipoContratoState {
  final String _message;

  TipoContratoFailureState(this._message);

  String get message => _message;
}

final class TipoContratoConsultarSuccessState extends TipoContratoState {
  final TipoContrato _tipoContrato;

  TipoContratoConsultarSuccessState(this._tipoContrato);

  TipoContrato get tipoContrato => _tipoContrato;
}

final class TipoContratoConsultarVariosSuccessState extends TipoContratoState {
  final List<TipoContrato> _tipoContratoList;

  TipoContratoConsultarVariosSuccessState(this._tipoContratoList);

  List<TipoContrato> get tipoContratoList => _tipoContratoList;
}
