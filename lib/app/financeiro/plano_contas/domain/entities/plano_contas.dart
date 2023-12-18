import 'package:autlog_erp_front/app/financeiro/value_objects/descricao_plano_contas.dart';

class PlanoContas {
  final int _id;
  int _idCentroCusto;
  DescricaoPlanoContas _descricao;
  bool _ativo;

  PlanoContas({
    required int id,
    required int idCentroCusto,
    required String descricao,
    required bool ativo,
  })  : _id = id,
        _idCentroCusto = idCentroCusto,
        _descricao = DescricaoPlanoContas(descricao),
        _ativo = ativo;

  int get id => _id;

  int get idCentroCusto => _idCentroCusto;
  void setIdCentroCusto(int value) => _idCentroCusto = value;

  DescricaoPlanoContas get descricao => _descricao;
  void setDescricao(String? value) =>
      _descricao = DescricaoPlanoContas(value ?? '');

  bool get ativo => _ativo;
  void setAtivo(bool? value) => _ativo = value ?? false;

  factory PlanoContas.empty() => PlanoContas(
        id: -1,
        idCentroCusto: -1,
        descricao: '',
        ativo: true,
      );

  factory PlanoContas.fromJson(dynamic data) => PlanoContas(
        id: data['id'],
        idCentroCusto: data['id_centro_custo'],
        descricao: data['descricao'],
        ativo: data['ativo'],
      );

  Map<String, dynamic> toJson() => {
        'id': _id,
        'id_centro_custo': _idCentroCusto,
        'descricao': _descricao.toString(),
        'ativo': _ativo,
      };
}
