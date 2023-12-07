import 'package:autlog_erp_front/app/financeiro/value_objects/descricao_centro_custo.dart';

class CentroCusto {
  final int _id;
  DescricaoCentroCusto _descricao;
  bool _ativo;

  CentroCusto({
    required int id,
    required String descricao,
    required bool ativo,
  })  : _id = id,
        _descricao = DescricaoCentroCusto(descricao),
        _ativo = ativo;

  int get id => _id;

  DescricaoCentroCusto get descricao => _descricao;
  void setDescricao(String? value) =>
      _descricao = DescricaoCentroCusto(value ?? '');

  bool get ativo => _ativo;
  void setAtivo(bool? value) => _ativo = value ?? false;

  factory CentroCusto.empty() => CentroCusto(
        id: -1,
        descricao: '',
        ativo: true,
      );

  factory CentroCusto.fromJson(dynamic data) => CentroCusto(
        id: data['id'],
        descricao: data['descricao'],
        ativo: data['ativo'],
      );

  Map<String, dynamic> toJson() => {
        'id': _id,
        'descricao': _descricao.toString(),
        'ativo': _ativo,
      };
}
