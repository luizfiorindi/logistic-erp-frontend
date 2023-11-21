import 'package:autlog_erp_front/app/financeiro/value_objects/id_banco.dart';
import 'package:autlog_erp_front/app/financeiro/value_objects/nome_banco.dart';

class Banco {
  IDBanco _id;
  NomeBanco _nome;
  bool _ativo;

  Banco({
    required String id,
    required String nome,
    required bool ativo,
  })  : _id = IDBanco(id),
        _nome = NomeBanco(nome),
        _ativo = ativo;

  factory Banco.fromJson(dynamic data) => Banco(
        id: data['id'].toString(),
        nome: data['nome'],
        ativo: data['ativo'],
      );

  factory Banco.empty() => Banco(
        id: '',
        nome: '',
        ativo: true,
      );

  IDBanco get id => _id;
  void setId(String? value) => _id = IDBanco(value ?? '');

  NomeBanco get nome => _nome;
  void setNome(String? value) => _nome = NomeBanco(value ?? '');

  bool get ativo => _ativo;
  void setAtivo(bool value) => _ativo = value;

  Map<String, dynamic> toJson() => {
        "id": id.value,
        "nome": nome.toString(),
        "ativo": ativo,
      };
}
