import 'dart:math';

import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/ti/data/usuario_repository.dart';
import 'package:autlog_erp_front/app/ti/domain/atoms/usuario_atoms.dart';
import 'package:autlog_erp_front/app/ti/domain/errors/usuario_errors.dart';
import 'package:autlog_erp_front/app/ti/domain/states/usuario_states.dart';

class UsuarioReducer extends Reducer {
  final UsuarioRepository repository;

  UsuarioReducer(this.repository) {
    on(() => [usuarioConsultar], _usuarioConsultar);
    on(() => [usuarioConsultarVarios], _usuarioConsultarVarios);
    on(() => [usuarioSalvar], _usuarioSalvar);
    on(() => [usuarioAlterar], _usuarioAlterar);
    on(() => [usuarioExcluir], _usuarioExcluir);
    on(() => [usuarioAlterarSenha], _usuarioAlterarSenha);
  }

  _usuarioConsultar() async {
    usuarioState.value = UsuarioLoading();
    final idUsuario = usuarioConsultar.value;
    try {
      final usuario = await repository.consultar(idUsuario);
      usuarioAtivosState.setValue(usuario.ativo);
      usuarioInativosState.setValue(!usuario.ativo);
      usuarioTextState.setValue(usuario.id.toString().toLowerCase());
      usuarioState.value = UsuarioConsultarSuccess(usuario);
      usuarioKey.setValue(Random().nextInt(1000));
    } on UsuarioConsultarError catch (e) {
      usuarioState.value = UsuarioError(e.toString());
    }
  }

  _usuarioConsultarVarios() async {
    usuarioState.value = UsuarioLoading();
    final (:ativos, :inativos, :text) = usuarioConsultarVarios.value;
    usuarioAtivosState.setValue(ativos);
    usuarioInativosState.setValue(inativos);
    usuarioTextState.setValue(text);
    usuarioKey.setValue(Random().nextInt(1000));
    try {
      final usuarios = await repository.consultarVarios();
      if (!inativos) {
        usuarios.removeWhere((element) => element.ativo == false);
      }
      if (!ativos) {
        usuarios.removeWhere((element) => element.ativo);
      }
      if (text != null) {
        usuarios.removeWhere((element) {
          bool matchNome = element.nome
              .toString()
              .toLowerCase()
              .contains(text.toLowerCase());
          bool mathId =
              element.id.toString().toLowerCase().contains(text.toLowerCase());
          if (!matchNome && !mathId) {
            return true;
          } else {
            return false;
          }
        });
      }
      if (usuarios.isEmpty) {
        usuarioState.value = UsuarioError('Dados não encontrados');
      } else {
        usuarioState.value = UsuarioConsultarVariosSuccess(usuarios);
      }
    } on UsuarioConsultarError catch (e) {
      usuarioState.value = UsuarioError(e.toString());
    }
  }

  _usuarioSalvar() async {
    usuarioDetalhesState.value = UsuarioLoading();
    final usuario = usuarioSalvar.value;
    try {
      await repository.salvar(usuario);
      usuarioDetalhesState.value = UsuarioSuccess('Usuário salvo com sucesso');
    } on UsuarioSalvarError catch (e) {
      usuarioDetalhesState.value = UsuarioError(e.toString());
    }
  }

  _usuarioAlterar() async {
    usuarioDetalhesState.value = UsuarioLoading();
    final usuario = usuarioAlterar.value;
    try {
      await repository.alterar(usuario);
      usuarioDetalhesState.value =
          UsuarioSuccess('Usuário alterado com sucesso');
    } on UsuarioAlterarError catch (e) {
      usuarioDetalhesState.value = UsuarioError(e.toString());
    }
  }

  _usuarioExcluir() async {
    usuarioDetalhesState.value = UsuarioLoading();
    final usuario = usuarioExcluir.value;
    try {
      await repository.excluir(usuario);
      usuarioDetalhesState.value =
          UsuarioExcluirSuccess('Usuário excluído com sucesso');
    } on UsuarioExcluirError catch (e) {
      usuarioDetalhesState.value = UsuarioError(e.toString());
    }
  }

  _usuarioAlterarSenha() async {
    usuarioDetalhesState.value = UsuarioLoading();
    final (:idUsuario, :novaSenha) = usuarioAlterarSenha.value;
    try {
      await repository.alterarSenha(idUsuario, novaSenha);
      usuarioDetalhesState.value = UsuarioSuccess('Senha alterada com sucesso');
    } on UsuarioAlterarSenhaError catch (e) {
      usuarioDetalhesState.value = UsuarioError(e.toString());
    }
  }

  @override
  void dispose() {
    usuarioState.value = UsuarioInitial();
    usuarioDetalhesState.value = UsuarioInitial();
    usuarioAtivosState.value = true;
    usuarioInativosState.value = false;
    usuarioTextState.value = null;
    super.dispose();
  }
}
