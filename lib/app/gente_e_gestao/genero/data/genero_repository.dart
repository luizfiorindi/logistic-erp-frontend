import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/entities/genero.dart';

abstract interface class GeneroRepository {
  Future<void> salvar(Genero genero);

  Future<void> alterar(Genero genero);

  Future<void> excluir(int id);

  Future<Genero> consultar(int id, String descricao);

  Future<List<Genero>> consultarVarios();
}
