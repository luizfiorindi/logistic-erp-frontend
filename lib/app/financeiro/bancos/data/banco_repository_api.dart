import 'package:autlog_erp_front/app/financeiro/bancos/data/banco_repository.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/entities/banco.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/errors/banco_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';

class BancoRepositoryAPI implements BancoRepository {
  final HttpService httpService;

  BancoRepositoryAPI(this.httpService);

  @override
  Future<void> salvar(Banco banco) async {
    const url = 'financeiro/banco/salvar';
    final data = banco.toJson();
    try {
      final output = await httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final msg = output.data['msg'].toString();
        throw SalvarBancoError(msg);
      }
    } on RequestError catch (e) {
      throw SalvarBancoError(e.toString());
    }
  }

  @override
  Future<void> alterar(Banco banco) async {
    const url = 'financeiro/banco/alterar';
    final data = banco.toJson();
    try {
      final output = await httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final msg = output.data['msg'].toString();
        throw AlterarBancoError(msg);
      }
    } on RequestError catch (e) {
      throw AlterarBancoError(e.toString());
    }
  }

  @override
  Future<Banco> consultar(int id) async {
    const url = 'financeiro/banco/consultar';
    final data = {'id': id};
    try {
      final output = await httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final msg = output.data['msg'].toString();
        throw ConsultarBancoError(msg);
      }
      final banco = Banco.fromJson(output.data);
      return banco;
    } on RequestError catch (e) {
      throw ConsultarBancoError(e.toString());
    }
  }

  @override
  Future<List<Banco>> consultarVarios() async {
    const url = 'financeiro/banco/consultar_varios';
    try {
      final output = await httpService.post(url, {}, null);
      if (output.statusCode != 200) {
        final msg = output.data['msg'].toString();
        throw ConsultarVariosBancoError(msg);
      }
      final data = output.data['bancos'];
      final List<Banco> bancos = [];
      for (var json in data) {
        final banco = Banco.fromJson(json);
        bancos.add(banco);
      }
      return bancos;
    } on RequestError catch (e) {
      throw ConsultarVariosBancoError(e.toString());
    }
  }
}
