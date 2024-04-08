import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/entities/tipo_contrato.dart';

abstract interface class TipoContratoRepository {
  Future<void> salvar(TipoContrato tipoContrato);

  Future<void> alterar(TipoContrato tipoContrato);

  Future<void> excluir(int id);

  Future<TipoContrato> consultar(int id, String desc);

  Future<List<TipoContrato>> consultarVarios();
}
