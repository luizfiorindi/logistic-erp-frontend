import 'package:autlog_erp_front/app/gente_e_gestao/value_objects/descricao_tipo_salario.dart';

class TipoSalario {
  int _id;
  DescricaoTipoSalario _descricao;
  bool _ativo;

  TipoSalario({
    required int id,
    required String descricao,
    required bool ativo,
  })  : _id = id,
        _descricao = DescricaoTipoSalario(descricao),
        _ativo = ativo;

  int get id => _id;

  DescricaoTipoSalario get descricao => _descricao;
  void setDescricao(String? value) =>
      _descricao = DescricaoTipoSalario(value ?? '');

  bool get ativo => _ativo;
  void setAtivo(bool? value) => _ativo = value ?? false;

  factory TipoSalario.empty() {
    return TipoSalario(
      id: -1,
      descricao: '',
      ativo: true,
    );
  }

  factory TipoSalario.fromJson(Map<String, dynamic> json) {
    if (json
        case {
          'id': int id,
          'descricao': String descricao,
          'ativo': bool ativo
        }) {
      return TipoSalario(
        id: id,
        descricao: descricao,
        ativo: ativo,
      );
    } else {
      return TipoSalario.empty();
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
