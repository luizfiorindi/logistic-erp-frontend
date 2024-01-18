import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/data/categoria_caixinha_repository.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/entities/categoria_caixinha.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/errors/categoria_caixinha_error.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';

class CategoriaCaixinhaRepositoryAPI implements CategoriaCaixinhaRepository {
  final HttpService _httpService;

  CategoriaCaixinhaRepositoryAPI(this._httpService);

  @override
  Future<void> salvar(CategoriaCaixinha categoria) async {
    const url = 'financeiro/categoria_caixinha/salvar';
    try {
      final data = categoria.toJson();
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw CategoriaCaixinhaSalvarError(message);
      }
    } on RequestError catch (e) {
      throw CategoriaCaixinhaSalvarError(e.toString());
    }
  }

  @override
  Future<void> alterar(CategoriaCaixinha categoria) async {
    const url = 'financeiro/categoria_caixinha/alterar';
    try {
      final data = categoria.toJson();
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw CategoriaCaixinhaAlterarError(message);
      }
    } on RequestError catch (e) {
      throw CategoriaCaixinhaAlterarError(e.toString());
    }
  }

  @override
  Future<CategoriaCaixinha> consultar(int id) async {
    const url = 'financeiro/categoria_caixinha/consultar';
    try {
      final data = {'id': id};
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw CategoriaCaixinhaConsultarError(message);
      }
      final categoria = CategoriaCaixinha.fromJson(output.data);
      return categoria;
    } on RequestError catch (e) {
      throw CategoriaCaixinhaConsultarError(e.toString());
    }
  }

  @override
  Future<List<CategoriaCaixinha>> consultarVarios() async {
    const url = 'financeiro/categoria_caixinha/consultar_varios';
    try {
      final output = await _httpService.post(url, {}, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw CategoriaCaixinhaConsultarVariosError(message);
      }
      final data = output.data['categorias'];
      final List<CategoriaCaixinha> categorias = [];
      for (var el in data) {
        final categoria = CategoriaCaixinha.fromJson(el);
        categorias.add(categoria);
      }
      return categorias;
    } on RequestError catch (e) {
      throw CategoriaCaixinhaConsultarVariosError(e.toString());
    }
  }
}
