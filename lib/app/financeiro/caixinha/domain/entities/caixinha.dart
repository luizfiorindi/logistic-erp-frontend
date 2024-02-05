import 'package:autlog_erp_front/app/financeiro/value_objects/data_caixinha.dart';
import 'package:autlog_erp_front/app/financeiro/value_objects/descricao_caixinha.dart';
import 'package:autlog_erp_front/app/financeiro/value_objects/id_categoria_caixinha.dart';
import 'package:autlog_erp_front/app/financeiro/value_objects/tipo_caixinha.dart';
import 'package:autlog_erp_front/app/financeiro/value_objects/valor.dart';

class Caixinha {
  int _id;
  DescricaoCaixinha _descricao;
  Valor _valor;
  TipoCaixinha _tipo;
  DataCaixinha _data;
  IDCategoriaCaixinha _idCategoria;
  String _descCategoria;

  Caixinha({
    required int id,
    required String descricao,
    required double valor,
    required TipoCaixinhaValores tipo,
    required String data,
    required int idCategoria,
    required String descCategoria,
  })  : _id = id,
        _descricao = DescricaoCaixinha(descricao),
        _valor = Valor(valor),
        _tipo = TipoCaixinha(tipo),
        _data = DataCaixinha(data),
        _idCategoria = IDCategoriaCaixinha(idCategoria),
        _descCategoria = descCategoria;

  factory Caixinha.empty() {
    return Caixinha(
      id: -1,
      descricao: '',
      valor: 0,
      tipo: TipoCaixinhaValores.geral,
      data: '',
      idCategoria: -1,
      descCategoria: '',
    );
  }

  factory Caixinha.fromJson(dynamic data) {
    return Caixinha(
      id: data['id'],
      descricao: data['descricao'],
      valor: double.tryParse(data['valor'].toString()) ?? 0.0,
      tipo: data['tipo'] == 'C'
          ? TipoCaixinhaValores.credito
          : TipoCaixinhaValores.debito,
      data: data['data'],
      idCategoria: data['id_categoria'],
      descCategoria: '',
    );
  }

  int get id => _id;

  DescricaoCaixinha get descricao => _descricao;
  void setDescricao(String? value) =>
      _descricao = DescricaoCaixinha(value ?? '');

  Valor get valor => _valor;
  void setValor(String? value) =>
      _valor = Valor(double.tryParse(value ?? '0') ?? 0);

  TipoCaixinha get tipo => _tipo;
  void setTipo(TipoCaixinhaValores? value) =>
      _tipo = TipoCaixinha(value ?? TipoCaixinhaValores.geral);

  DataCaixinha get data => _data;
  void setData(String? value) => _data = DataCaixinha(value ?? '');

  IDCategoriaCaixinha get idCategoria => _idCategoria;
  void setIdCategoria(String? value) =>
      _idCategoria = IDCategoriaCaixinha(int.tryParse(value ?? '0') ?? 0);

  String get descCategoria => _descCategoria;
  void setDescCategoria(String? value) => _descCategoria = value ?? '';

  Map<String, dynamic> toJson() {
    return {
      'id': _id,
      'descricao': _descricao.toString(),
      'valor': _valor.value,
      'tipo': _tipo.value,
      'data': _data.value != null ? _data.value!.toIso8601String() : '',
      'id_categoria': _idCategoria.value,
      'categoria': _descCategoria
    };
  }

  Map<String, dynamic> toJsonExport() {
    return {
      'descricao': _descricao.toString(),
      'valor': _valor.value,
      'tipo': _tipo.toString(),
      'data': _data.value != null ? _data.value!.toIso8601String() : '',
      'categoria': _descCategoria
    };
  }
}
