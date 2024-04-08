import 'package:autlog_erp_front/app/gente_e_gestao/value_objects/descricao_tipo_contrato.dart';

class TipoContrato {
  int _id;
  DescricaoTipoContrato _descricao;
  bool _ativo;

  TipoContrato({
    required int id,
    required String descricao,
    required bool ativo,
  })  : _id = id,
        _descricao = DescricaoTipoContrato(descricao),
        _ativo = ativo;

  int get id => _id;

  DescricaoTipoContrato get descricao => _descricao;
  void setDescricao(String? value) =>
      _descricao = DescricaoTipoContrato(value ?? '');

  bool get ativo => _ativo;
  void setAtivo(bool? value) => _ativo = value ?? false;

  factory TipoContrato.empty() {
    return TipoContrato(
      id: -1,
      descricao: '',
      ativo: true,
    );
  }

  factory TipoContrato.fromJson(Map<String, dynamic> json) {
    if (json
        case {
          'id': int id,
          'descricao': String descricao,
          'ativo': bool ativo,
        }) {
      return TipoContrato(
        id: id,
        descricao: descricao,
        ativo: ativo,
      );
    } else {
      return TipoContrato.empty();
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': _id,
      'descricao': _descricao.toString(),
      'ativo': _ativo,
    };
  }
}
