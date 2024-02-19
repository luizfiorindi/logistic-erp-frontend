import 'package:autlog_erp_front/app/gente_e_gestao/genero/data/genero_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/entities/genero.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/errors/genero_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';

class GeneroRepositoryAPI implements GeneroRepository {
  final HttpService _httpService;

  GeneroRepositoryAPI(this._httpService);

  @override
  Future<void> salvar(Genero genero) async {
    const url = 'gente_e_gestao/genero/salvar';
    final data = genero.toJson();
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw GeneroSalvarError(message);
      }
    } on RequestError catch (e) {
      throw GeneroSalvarError(e.toString());
    }
  }

  @override
  Future<void> alterar(Genero genero) async {
    const url = 'gente_e_gestao/genero/alterar';
    final data = genero.toJson();
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw GeneroAlterarError(message);
      }
    } on RequestError catch (e) {
      throw GeneroAlterarError(e.toString());
    }
  }

  @override
  Future<void> excluir(int id) async {
    const url = 'gente_e_gestao/genero/excluir';
    final data = {'id': id};
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw GeneroExcluirError(message);
      }
    } on RequestError catch (e) {
      throw GeneroExcluirError(e.toString());
    }
  }

  @override
  Future<Genero> consultar(int id, String descricao) async {
    const url = 'gente_e_gestao/genero/consultar';
    final data = {'id': id, 'descricao': descricao};
    try {
      final output = await _httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw GeneroConsultarError(message);
      }
      final genero = Genero.fromJson(output.data);
      return genero;
    } on RequestError catch (e) {
      throw GeneroConsultarError(e.toString());
    }
  }

  @override
  Future<List<Genero>> consultarVarios() async {
    const url = 'gente_e_gestao/genero/consultar_varios';
    try {
      final output = await _httpService.post(url, {}, null);
      if (output.statusCode != 200) {
        final message = output.data['msg'].toString();
        throw GeneroConsultarVariosError(message);
      }
      final json = output.data['generos'];
      final List<Genero> generos = [];
      for (final j in json) {
        final genero = Genero.fromJson(j);
        generos.add(genero);
      }
      return generos;
    } on RequestError catch (e) {
      throw GeneroConsultarVariosError(e.toString());
    }
  }
}
