import 'package:autlog_erp_front/app/gente_e_gestao/value_objects/descricao_tipo_conta.dart';

class TipoConta {
  int _id;
  DescricaoTipoConta _descricao;
  bool _ativo;

  TipoConta({
    required int id,
    required String descricao,
    required bool ativo,
  })  : _id = id,
        _descricao = DescricaoTipoConta(descricao),
        _ativo = ativo;

  factory TipoConta.empty() {
    return TipoConta(
      id: -1,
      descricao: '',
      ativo: true,
    );
  }

  factory TipoConta.fromJson(Map<String, dynamic> json) {
    return TipoConta(
      id: json['id'],
      descricao: json['descricao'],
      ativo: json['ativo'],
    );
  }

  int get id => _id;

  DescricaoTipoConta get descricao => _descricao;
  void setDescricao(String? value) =>
      _descricao = DescricaoTipoConta(value ?? '');

  bool get ativo => _ativo;
  void setAtivo(bool? value) => _ativo = value ?? false;

  Map<String, dynamic> toJson() {
    return {
      'id': _id,
      'descricao': _descricao.toString(),
      'ativo': _ativo,
    };
  }
}
