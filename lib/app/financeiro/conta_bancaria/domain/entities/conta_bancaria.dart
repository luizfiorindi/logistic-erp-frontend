import 'package:autlog_erp_front/app/financeiro/value_objects/descricao_conta_bancaria.dart';
import 'package:autlog_erp_front/app/financeiro/value_objects/numero_conta_bancaria.dart';

class ContaBancaria {
  final int _id;
  int _idBanco;
  bool _ativo;
  DescricaoContaBancaria _descricao;
  NumeroContaBancaria _conta;

  ContaBancaria({
    required int id,
    required int idBanco,
    required bool ativo,
    required String descricao,
    required String conta,
  })  : _id = id,
        _idBanco = idBanco,
        _ativo = ativo,
        _descricao = DescricaoContaBancaria(descricao),
        _conta = NumeroContaBancaria(conta);

  factory ContaBancaria.empty() => ContaBancaria(
        id: -1,
        idBanco: -1,
        ativo: true,
        descricao: '',
        conta: '',
      );

  factory ContaBancaria.fromJson(dynamic data) => ContaBancaria(
        id: data['id'],
        idBanco: data['id_banco'],
        ativo: data['ativo'],
        descricao: data['descricao'],
        conta: data['conta'],
      );

  int get id => _id;

  int get idBanco => _idBanco;
  void setIdBanco(int? value) => _idBanco = value ?? -1;

  bool get ativo => _ativo;
  void setAtivo(bool? value) => _ativo = value ?? false;

  DescricaoContaBancaria get descricao => _descricao;
  void setDescricao(String? value) =>
      _descricao = DescricaoContaBancaria(value ?? '');

  NumeroContaBancaria get conta => _conta;
  void setConta(String? value) => _conta = NumeroContaBancaria(value ?? '');

  Map<String, dynamic> toJson() => {
        'id': _id,
        'id_banco': _idBanco,
        'ativo': _ativo,
        'descricao': _descricao.toString(),
        'conta': _conta.toString(),
      };
}
