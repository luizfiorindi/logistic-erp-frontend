import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/entities/categoria_caixinha.dart';

abstract interface class CategoriaCaixinhaRepository {
  Future<void> salvar(CategoriaCaixinha categoria);

  Future<void> alterar(CategoriaCaixinha categoria);

  Future<CategoriaCaixinha> consultar(int id);

  Future<List<CategoriaCaixinha>> consultarVarios();
}
