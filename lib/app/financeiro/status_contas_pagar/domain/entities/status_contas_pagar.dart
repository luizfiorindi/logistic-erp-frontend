import 'package:autlog_erp_front/app/financeiro/value_objects/descricao_status_contas_pagar.dart';

class StatusContasPagar {
  int _id;
  DescricaoStatusContasPagar _descricao;
  bool _ativo;

  StatusContasPagar({
    required int id,
    required String descricao,
    required bool ativo,
  })  : _id = id,
        _descricao = DescricaoStatusContasPagar(descricao),
        _ativo = ativo;

  int get id => _id;

  DescricaoStatusContasPagar get descricao => _descricao;
  void setDescricao(String? value) =>
      _descricao = DescricaoStatusContasPagar(value ?? '');

  bool get ativo => _ativo;
  void setAtivo(bool? value) => _ativo = value ?? false;

  factory StatusContasPagar.empty() {
    return StatusContasPagar(
      id: -1,
      descricao: '',
      ativo: true,
    );
  }

  factory StatusContasPagar.fromJson(Map<String, dynamic> json) {
    if (json
        case {
          'id': int id,
          'descricao': String descricao,
          'ativo': bool ativo,
        }) {
      return StatusContasPagar(
        id: id,
        descricao: descricao,
        ativo: ativo,
      );
    } else {
      return StatusContasPagar.empty();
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
