import 'package:autlog_erp_front/app/ti/domain/entities/perfil_acessos.dart';

class Perfil {
  Perfil({
    required int id,
    required String nome,
    required bool ativo,
    required PerfilAcessos acessos,
  })  : _id = id,
        _nome = nome,
        _ativo = ativo,
        _acessos = acessos;

  factory Perfil.empty() => Perfil(
        id: 0,
        nome: '',
        ativo: true,
        acessos: PerfilAcessos(),
      );

  factory Perfil.fromJson(Map<String, dynamic> json) => Perfil(
        id: json['id'],
        nome: json['nome'],
        ativo: json['ativo'],
        acessos: PerfilAcessos.fromJson(json['acessos']),
      );

  final int _id;
  String _nome;
  bool _ativo;
  PerfilAcessos _acessos;

  int get id => _id;

  String get nome => _nome;
  void setNome(String? value) => _nome = value ?? '';

  bool get ativo => _ativo;
  void setAtivo(bool? value) => _ativo = value ?? false;

  PerfilAcessos get acessos => _acessos;
  void setAcessos(PerfilAcessos value) => _acessos = value;

  Map<String, dynamic> toJson() => {
        'id': _id,
        'nome': _nome,
        'ativo': _ativo,
        'acessos': _acessos.toJson(),
      };

  String? validateNome() {
    if (_nome.isEmpty) {
      return 'Nome não pode ser vazio';
    }
    if (_nome.length > 100) {
      return 'Nome só pode ter até 100 caracteres';
    }
    return null;
  }
}
