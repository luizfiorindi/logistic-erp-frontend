import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/entities/centro_custo.dart';

sealed class CentroCustoStates {}

final class CentroCustoInitialState extends CentroCustoStates {}

final class CentroCustoLoadingState extends CentroCustoStates {}

final class CentroCustoSuccessState extends CentroCustoStates {
  final String _message;

  CentroCustoSuccessState(this._message);

  String get message => _message;
}

final class CentroCustoFailureState extends CentroCustoStates {
  final String _message;

  CentroCustoFailureState(this._message);

  String get message => _message;
}

final class CentroCustoConsultarFailureState extends CentroCustoStates {
  final String _message;

  CentroCustoConsultarFailureState(this._message);

  String get message => _message;
}

final class CentroCustoConsultarSuccessState extends CentroCustoStates {
  final CentroCusto _centroCusto;

  CentroCustoConsultarSuccessState(this._centroCusto);

  CentroCusto get centroCusto => _centroCusto;
}

final class CentroCustoConsultarVariosSuccessState extends CentroCustoStates {
  final List<CentroCusto> _centroCustos;

  CentroCustoConsultarVariosSuccessState(this._centroCustos);

  List<CentroCusto> get centroCustos => _centroCustos;
}
