import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/ti/data/perfil_usuario_repository.dart';
import 'package:autlog_erp_front/app/ti/domain/atoms/perfil_usuario_atoms.dart';
import 'package:autlog_erp_front/app/ti/domain/errors/perfil_usuario_errors.dart';
import 'package:autlog_erp_front/app/ti/domain/states/perfil_usuario_states.dart';

class PerfilUsuarioReducer extends Reducer {
  final PerfilUsuarioRepository repository;

  PerfilUsuarioReducer(this.repository) {
    on(() => [perfilUsuarioAdicionar], _perfilUsuarioAdicionar);
    on(() => [perfilUsuarioRemover], _perfilUsuarioRemover);
    on(() => [perfilUsuarioConsultar], _perfilUsuarioConsultar);
  }

  void _perfilUsuarioAdicionar() async {
    perfilUsuarioState.value = PerfilUsuarioLoadingState();
    final (:idUsuario, :idPerfil) = perfilUsuarioAdicionar.value;
    try {
      await repository.adicionar(idUsuario, idPerfil);
      perfilUsuarioState.value =
          PerfilUsuarioSuccessState('Perfil adicionado com sucesso');
    } on PerfilUsuarioAdicionarError catch (e) {
      perfilUsuarioState.value = PerfilUsuarioErrorState(e.toString());
    }
  }

  void _perfilUsuarioRemover() async {
    perfilUsuarioState.value = PerfilUsuarioLoadingState();
    final (:idUsuario, :idPerfil) = perfilUsuarioRemover.value;
    try {
      await repository.remover(idUsuario, idPerfil);
      perfilUsuarioState.value =
          PerfilUsuarioSuccessState('Perfil removido com sucesso');
    } on PerfilUsuarioRemoverError catch (e) {
      perfilUsuarioState.value = PerfilUsuarioErrorState(e.toString());
    }
  }

  void _perfilUsuarioConsultar() async {
    perfilUsuarioState.value = PerfilUsuarioLoadingState();
    final (:idUsuario) = perfilUsuarioConsultar.value;
    try {
      final perfilUsuario = await repository.consultar(idUsuario);
      perfilUsuarioState.value =
          PerfilUsuarioConsultarSuccessState(perfilUsuario);
    } on PerfilUsuarioConsultarError catch (e) {
      perfilUsuarioState.value = PerfilUsuarioErrorState(e.toString());
    }
  }
}
