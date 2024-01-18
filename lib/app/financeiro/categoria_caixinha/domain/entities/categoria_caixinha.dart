class CategoriaCaixinha {
  int _id;
  String _descricao;
  bool _ativo;

  CategoriaCaixinha({
    required int id,
    required String descricao,
    required bool ativo,
  })  : _id = id,
        _descricao = descricao.toUpperCase(),
        _ativo = ativo;

  factory CategoriaCaixinha.empty() {
    return CategoriaCaixinha(
      id: -1,
      descricao: '',
      ativo: true,
    );
  }

  factory CategoriaCaixinha.fromJson(dynamic data) {
    return CategoriaCaixinha(
      id: data['id'],
      descricao: data['descricao'],
      ativo: data['ativo'],
    );
  }

  int get id => _id;

  String get descricao => _descricao;
  void setDescricao(String? value) => _descricao = value ?? '';

  bool get ativo => _ativo;
  void setAtivo(bool? value) => _ativo = value ?? false;

  String? validar() {
    if (_descricao.isEmpty) {
      return 'Descrição é obrigatória';
    }
    if (_descricao.length > 50) {
      return 'Descrição só pode ter até 50 caracteres';
    }
    return null;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': _id,
      'descricao': _descricao,
      'ativo': _ativo,
    };
  }
}
