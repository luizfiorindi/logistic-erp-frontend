import 'dart:js_interop';

import 'package:autlog_erp_front/app/value_objects/email.dart';
import 'package:autlog_erp_front/app/value_objects/id_usuario.dart';
import 'package:autlog_erp_front/app/value_objects/nome.dart';
import 'package:autlog_erp_front/app/value_objects/nova_senha.dart';

class Usuario {
  Usuario({
    required String id,
    required String nome,
    required String email,
    required String senha,
    required bool alteraSenha,
    int? pontoPadrao,
    required bool separador,
    required bool conferente,
    required bool ativo,
    DateTime? dataAlteraSenha,
  })  : _id = IdUsuario(id),
        _nome = Nome(nome),
        _email = Email(email),
        _senha = NovaSenha(senha),
        _alteraSenha = alteraSenha,
        _pontoPadrao = pontoPadrao,
        _separador = separador,
        _conferente = conferente,
        _ativo = ativo,
        _dataAlteraSenha = dataAlteraSenha;

  factory Usuario.empty() => Usuario(
        id: '',
        nome: '',
        email: '',
        senha: '',
        alteraSenha: true,
        pontoPadrao: null,
        separador: false,
        conferente: false,
        ativo: true,
        dataAlteraSenha: null,
      );

  factory Usuario.fromJson(dynamic data) => Usuario(
        id: data['id'],
        nome: data['nome'],
        email: data['email'] ?? '',
        senha: '',
        alteraSenha: data['altera_senha'],
        separador: data['separador'],
        conferente: data['conferente'],
        ativo: data['ativo'],
        dataAlteraSenha: DateTime.tryParse(data['data_altera_senha']),
        pontoPadrao: data['ponto_padrao'],
      );

  IdUsuario _id;
  Nome _nome;
  Email _email;
  NovaSenha _senha;
  bool _alteraSenha;
  int? _pontoPadrao;
  bool _separador;
  bool _conferente;
  bool _ativo;
  DateTime? _dataAlteraSenha;

  IdUsuario get id => _id;
  void setID(String? value) =>
      _id = IdUsuario(value == null ? '' : value.toUpperCase());

  Nome get nome => _nome;
  void setNome(String? value) => _nome = Nome(value ?? '');

  Email get email => _email;
  void setEmail(String? value) => _email = Email(value ?? '');

  NovaSenha get senha => _senha;
  void setSenha(String? value) => _senha = NovaSenha(value ?? '');

  bool get alteraSenha => _alteraSenha;
  void setalteraSenha(bool value) => _alteraSenha = value;

  int? get pontoPadrao => _pontoPadrao;
  void setpontoPadrao(int? value) => _pontoPadrao = value;

  bool get separador => _separador;
  void setseparador(bool value) => _separador = value;

  bool get conferente => _conferente;
  void setconferente(bool value) => _conferente = value;

  bool get ativo => _ativo;
  void setativo(bool value) => _ativo = value;

  String? get dataAlteraSenha => _dataAlteraSenha.isNull
      ? null
      : '${_dataAlteraSenha!.day}-${_dataAlteraSenha!.month}-${_dataAlteraSenha!.year} ${_dataAlteraSenha!.hour}:${_dataAlteraSenha!.minute}:${_dataAlteraSenha!.second}';

  String? validarSenha() {
    if (_senha.toString().isNotEmpty) {
      return _senha.validator();
    }
    return null;
  }

  Map<String, dynamic> toJson() => {
        'id': _id.toString(),
        'nome': _nome.toString(),
        'email': _email.toString(),
        'senha': _senha.toString(),
        'altera_senha': _alteraSenha,
        'ponto_padrao': _pontoPadrao,
        'separador': _separador,
        'conferente': _conferente,
        'ativo': _ativo
      };
}
