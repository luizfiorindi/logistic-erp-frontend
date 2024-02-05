import 'package:autlog_erp_front/app/financeiro/value_objects/tipo_caixinha.dart';

class CaixinhaConsultarFiltros {
  int _idCategoria;
  TipoCaixinhaValores _tipo;
  String _dataIni;
  String _dataFim;
  String _descricao;

  CaixinhaConsultarFiltros({
    required int idCategoria,
    required TipoCaixinhaValores tipo,
    required String dataIni,
    required String dataFim,
    required String descricao,
  })  : _idCategoria = idCategoria,
        _tipo = tipo,
        _dataIni = dataIni,
        _dataFim = dataFim,
        _descricao = descricao;

  factory CaixinhaConsultarFiltros.empty() {
    return CaixinhaConsultarFiltros(
      idCategoria: -1,
      tipo: TipoCaixinhaValores.geral,
      dataIni: '',
      dataFim: '',
      descricao: '',
    );
  }

  int get idCategoria => _idCategoria;
  void setIdCategoria(int? value) => _idCategoria = value ?? -1;

  String get tipo => _tipo.flag;
  void setTipo(TipoCaixinhaValores? value) =>
      _tipo = value ?? TipoCaixinhaValores.geral;

  String get dataIni => _dataIni;
  void setDataIni(String? value) => _dataIni = value ?? '';

  String get dataFim => _dataFim;
  void setDataFim(String? value) => _dataFim = value ?? '';

  String get descricao => _descricao;
  void setDescricao(String? value) => _descricao = value ?? '';

  String? validator() {
    if (_idCategoria <= 0) return 'Categoria é obrigatória';
    if (_dataIni.isEmpty) return 'Data Inicial é obrigatória';
    if (_dataFim.isEmpty) return 'Data Final é obrigatória';
    if (_dataIni.length < 10) return 'Data Inicial inválida';
    if (_dataFim.length < 10) return 'Data Final inválida';
    return null;
  }

  String? validaCategoria() {
    if (_idCategoria <= 0) return 'Categoria é obrigatória';
    return null;
  }

  String? validaDataIni() {
    if (_dataIni.isEmpty) return 'Data Inicial é obrigatória';
    if (_dataIni.length < 10) return 'Data Inicial inválida';
    return null;
  }

  String? validaDataFim() {
    if (_dataFim.isEmpty) return 'Data Final é obrigatória';
    if (_dataFim.length < 10) return 'Data Final inválida';
    return null;
  }

  Map<String, dynamic> toJson() {
    return {
      'id_categoria': _idCategoria,
      'tipo': _tipo.flag,
      'data_ini': _dataIni,
      'data_fim': _dataFim,
      'descricao': _descricao,
    };
  }
}
