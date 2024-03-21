import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/entities/status_colaborador.dart';

abstract interface class StatusColaboradorRepository {
  Future<void> salvar(StatusColaborador statusColaborador);

  Future<void> alterar(StatusColaborador statusColaborador);

  Future<void> excluir(int id);

  Future<StatusColaborador> consultar(int id, String? desc);

  Future<List<StatusColaborador>> consultarVarios();
}
