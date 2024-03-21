import 'package:autlog_erp_front/app/gente_e_gestao/value_objects/descricao_status_colaborador.dart';

class StatusColaborador {
  int _id;
  DescricaoStatusColaborador _descricao;
  bool _ativo;
  bool _recebeSalario;

  StatusColaborador({
    required int id,
    required String descricao,
    required bool ativo,
    required recebeSalario,
  })  : _id = id,
        _descricao = DescricaoStatusColaborador(descricao),
        _ativo = ativo,
        _recebeSalario = recebeSalario;

  int get id => _id;

  DescricaoStatusColaborador get descricao => _descricao;
  void setDescricao(String? value) =>
      _descricao = DescricaoStatusColaborador(value ?? '');

  bool get ativo => _ativo;
  void setAtivo(bool? value) => _ativo = value ?? false;

  bool get recebeSalario => _recebeSalario;
  void setRecebeSalario(bool? value) => _recebeSalario = value ?? false;

  factory StatusColaborador.empty() {
    return StatusColaborador(
      id: -1,
      descricao: '',
      ativo: true,
      recebeSalario: true,
    );
  }

  factory StatusColaborador.fromJson(Map<String, dynamic> json) {
    return StatusColaborador(
      id: json['id'],
      descricao: json['descricao'],
      ativo: json['ativo'],
      recebeSalario: json['recebe_salario'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': _id,
      'descricao': _descricao.toString(),
      'ativo': _ativo,
      'recebe_salario': _recebeSalario,
    };
  }
}
