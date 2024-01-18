import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/entities/categoria_caixinha.dart';

sealed class CategoriaCaixinhaStates {}

final class CategoriaCaixinhaInitialState extends CategoriaCaixinhaStates {}

final class CategoriaCaixinhaLoadingState extends CategoriaCaixinhaStates {}

final class CategoriaCaixinhaSuccessState extends CategoriaCaixinhaStates {
  final String _message;

  CategoriaCaixinhaSuccessState(this._message);

  String get message => _message;
}

final class CategoriaCaixinhaErrorState extends CategoriaCaixinhaStates {
  final String _message;

  CategoriaCaixinhaErrorState(this._message);

  String get message => _message;
}

final class CategoriaCaixinhaConsultarSuccessState
    extends CategoriaCaixinhaStates {
  final CategoriaCaixinha _categoria;

  CategoriaCaixinhaConsultarSuccessState(this._categoria);

  CategoriaCaixinha get categoria => _categoria;
}

final class CategoriaCaixinhaConsultarVariosSuccessState
    extends CategoriaCaixinhaStates {
  final List<CategoriaCaixinha> _categorias;

  CategoriaCaixinhaConsultarVariosSuccessState(this._categorias);

  List<CategoriaCaixinha> get categorias => _categorias;
}

final class CategoriaCaixinhaConsultarErrorState
    extends CategoriaCaixinhaStates {
  final String _message;

  CategoriaCaixinhaConsultarErrorState(this._message);

  String get message => _message;
}
