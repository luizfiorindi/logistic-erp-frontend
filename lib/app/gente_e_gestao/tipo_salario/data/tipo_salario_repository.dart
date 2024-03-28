import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/entities/tipo_salario.dart';

abstract interface class TipoSalarioRepository {
  Future<void> salvar(TipoSalario tipoSalario);

  Future<void> alterar(TipoSalario tipoSalario);

  Future<void> excluir(int id);

  Future<TipoSalario> consultar(int id, String? desc);

  Future<List<TipoSalario>> consultarVarios();
}
