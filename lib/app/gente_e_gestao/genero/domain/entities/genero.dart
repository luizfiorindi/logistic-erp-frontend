import 'package:autlog_erp_front/app/gente_e_gestao/value_objects/descricao_genero.dart';

class Genero {
  int _id;
  DescricaoGenero _descricao;
  bool _ativo;

  Genero({
    required int id,
    required String descricao,
    required bool ativo,
  })  : _id = id,
        _descricao = DescricaoGenero(descricao),
        _ativo = ativo;

  int get id => _id;

  DescricaoGenero get descricao => _descricao;
  void setDescricao(String? value) => _descricao = DescricaoGenero(value ?? '');

  bool get ativo => _ativo;
  void setAtivo(bool? value) => _ativo = value ?? false;

  factory Genero.empty() {
    return Genero(
      id: -1,
      descricao: '',
      ativo: true,
    );
  }

  factory Genero.fromJson(dynamic data) {
    return Genero(
      id: data['id'],
      descricao: data['descricao'],
      ativo: data['ativo'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': _id,
      'descricao': _descricao.toString(),
      'ativo': _ativo,
    };
  }
}
