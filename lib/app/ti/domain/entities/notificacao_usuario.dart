class NotificacaoUsuario {
  final int _id;
  final String _nome;
  final String _descricao;
  final int? _idCadEmail;

  NotificacaoUsuario(
    this._id,
    this._nome,
    this._descricao,
    this._idCadEmail,
  );

  int get id => _id;
  String get nome => _nome;
  String get descricao => _descricao;
  int get idCadEmail => _idCadEmail ?? 0;

  factory NotificacaoUsuario.fromJson(dynamic data) {
    return NotificacaoUsuario(
      data['id'],
      data['nome'],
      data['descricao'],
      data['id_cad_email'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': _id,
      'nome': _nome,
      'descricao': _descricao,
      'id_cad_email': _idCadEmail ?? 0,
    };
  }
}
