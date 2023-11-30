import 'package:autlog_erp_front/app/financeiro/conta_bancaria/data/conta_bancaria_repository.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/entities/conta_bancaria.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/errors/conta_bancaria_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';

class ContaBancariaRepositoryAPI implements ContaBancariaRepository {
  final HttpService httpService;

  ContaBancariaRepositoryAPI(this.httpService);

  @override
  Future<void> alterar(ContaBancaria contaBancaria) async {
    const url = 'financeiro/contas_bancaria/alterar';
    final data = contaBancaria.toJson();
    try {
      final output = await httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final msg = output.data['msg'].toString();
        throw ContaBancariaAlterarError(msg);
      }
    } on RequestError catch (e) {
      throw ContaBancariaAlterarError(e.toString());
    }
  }

  @override
  Future<ContaBancaria> consultar(int id) async {
    const url = 'financeiro/contas_bancaria/consultar';
    try {
      final data = {'id': id};
      final output = await httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final msg = output.data['msg'];
        throw ContaBancariaConsultarError(msg);
      }
      final json = output.data['conta_bancaria'];
      final contaBancaria = ContaBancaria.fromJson(json);
      return contaBancaria;
    } on RequestError catch (e) {
      throw ContaBancariaConsultarError(e.toString());
    }
  }

  @override
  Future<List<ContaBancaria>> consultarVarios() async {
    const url = 'financeiro/contas_bancaria/consultar_varios';
    try {
      final output = await httpService.post(url, {}, null);
      if (output.statusCode != 200) {
        final msg = output.data['msg'].toString();
        throw ContaBancariaConsultarVariosError(msg);
      }
      final json = output.data['contas_bancaria'];
      final List<ContaBancaria> contasBancaria = [];
      for (var value in json) {
        final contaBancaria = ContaBancaria.fromJson(value);
        contasBancaria.add(contaBancaria);
      }
      return contasBancaria;
    } on RequestError catch (e) {
      throw ContaBancariaConsultarVariosError(e.toString());
    }
  }

  @override
  Future<void> salvar(ContaBancaria contaBancaria) async {
    const url = 'financeiro/contas_bancaria/salvar';
    final data = contaBancaria.toJson();
    try {
      final output = await httpService.post(url, data, null);
      if (output.statusCode != 200) {
        final msg = output.data['msg'].toString();
        throw ContaBancariaSalvarError(msg);
      }
    } on RequestError catch (e) {
      throw ContaBancariaSalvarError(e.toString());
    }
  }
}
