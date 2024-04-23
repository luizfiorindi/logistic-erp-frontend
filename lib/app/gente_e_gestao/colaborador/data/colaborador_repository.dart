import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/entities/colaborador.dart';

abstract interface class ColaboradorRepository {
  Future<void> salvar(Colaborador colaborador);

  Future<void> alterar(Colaborador colaborador);

  Future<Colaborador> consultar(int id);

  Future<List<Colaborador>> consultarVarios(
    String? nome,
    String? cpf,
    int? idStatus,
  );
}
