import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/entities/genero.dart';

sealed class GeneroStates {}

final class GeneroInitialState extends GeneroStates {}

final class GeneroLoadingState extends GeneroStates {}

final class GeneroSuccessState extends GeneroStates {
  final String _message;

  GeneroSuccessState(this._message);

  String get message => _message;
}

final class GeneroFailureState extends GeneroStates {
  final String _message;

  GeneroFailureState(this._message);

  String get message => _message;
}

final class GeneroConsultarSuccessState extends GeneroStates {
  final Genero _genero;

  GeneroConsultarSuccessState(this._genero);

  Genero get genero => _genero;
}

final class GeneroConsultarVariosSuccessState extends GeneroStates {
  final List<Genero> _generos;

  GeneroConsultarVariosSuccessState(this._generos);

  List<Genero> get generos => _generos;
}
