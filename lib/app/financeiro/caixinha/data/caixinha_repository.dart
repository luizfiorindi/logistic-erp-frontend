import 'package:autlog_erp_front/app/financeiro/caixinha/domain/entities/caixinha.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/models/caixinha_consultar_filtros.dart';

abstract interface class CaixinhaRepository {
  Future<void> salvar(Caixinha caixinha);

  Future<void> alterar(Caixinha caixinha);

  Future<void> excluir(int id);

  Future<({double saldo, List<Caixinha> creditos, List<Caixinha> debitos})>
      consultar(CaixinhaConsultarFiltros filtros);

  Future<({String link})> exportarXLS(List<Caixinha> dados);
}
