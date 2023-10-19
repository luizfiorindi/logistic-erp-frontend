import 'package:autlog_erp_front/app/ti/domain/entities/perfil.dart';

class PerfilUsuario {
  PerfilUsuario({
    required String idUsuario,
    List<Perfil>? perfis,
    List<Map<String, dynamic>>? perfisUsuario,
  })  : _idUsuario = idUsuario,
        _perfis = perfis ?? [],
        _perfisUsuario = perfisUsuario ?? [];

  final String _idUsuario;
  List<Perfil> _perfis;
  List<Map<String, dynamic>> _perfisUsuario;

  String get idUsuario => _idUsuario;

  List<Perfil> get perfis => _perfis;
  void setPerfis(List<Perfil> perfis) {
    perfis.removeWhere((element) => element.ativo == false);
    perfis.sort((a, b) => a.nome.compareTo(b.nome));
    _perfis = perfis;
  }

  List<Map<String, dynamic>> get perfisUsuario => _perfisUsuario;
  void setPerfisUsuario(List<Map<String, dynamic>> perfis) =>
      _perfisUsuario = perfis;
}
