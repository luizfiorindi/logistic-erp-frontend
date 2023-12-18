import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/entities/plano_contas.dart';

sealed class PlanoContasStates {}

final class PlanoContasInitialState extends PlanoContasStates {}

final class PlanoContasLoadingState extends PlanoContasStates {}

final class PlanoContasSuccessState extends PlanoContasStates {
  final String _message;

  PlanoContasSuccessState(this._message);

  String get message => _message;
}

final class PlanoContasFailureState extends PlanoContasStates {
  final String _message;

  PlanoContasFailureState(this._message);

  String get message => _message;
}

final class PlanoContasConsultarSuccessState extends PlanoContasStates {
  final PlanoContas _planoContas;

  PlanoContasConsultarSuccessState(this._planoContas);

  PlanoContas get planoContas => _planoContas;
}

final class PlanoContasConsultarFailureState extends PlanoContasStates {
  final String _message;

  PlanoContasConsultarFailureState(this._message);

  String get message => _message;
}

final class PlanoContasConsultarVariosSuccessState extends PlanoContasStates {
  final List<PlanoContas> _planosContas;

  PlanoContasConsultarVariosSuccessState(this._planosContas);

  List<PlanoContas> get planosContas => _planosContas;
}

final class PlanoContasConsultarCentroCustoFailureState
    extends PlanoContasStates {
  final String _message;

  PlanoContasConsultarCentroCustoFailureState(this._message);

  String get message => _message;
}
