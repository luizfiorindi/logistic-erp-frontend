import 'dart:math';

import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/ti/data/perfil_acessos_repository.dart';
import 'package:autlog_erp_front/app/ti/domain/atoms/perfil_acessos_atoms.dart';
import 'package:autlog_erp_front/app/ti/domain/errors/perfil_acessos_errors.dart';
import 'package:autlog_erp_front/app/ti/domain/states/perfil_acessos_states.dart';

class PerfilAcessosReducer extends Reducer {
  final PerfilAcessosRepository repository;

  PerfilAcessosReducer(this.repository) {
    on(() => [perfilAcessosSalvar], _perfilAcessosSalvar);
    on(() => [perfilAcessosAlterar], _perfilAcessosAlterar);
    on(() => [perfilAcessosConsultar], _perfilAcessosConsultar);
    on(() => [perfilAcessosConsultarVarios], _perfilAcessosConsultarVarios);
  }

  _perfilAcessosSalvar() async {
    perfilAcessosDetalhesState.value = PerfilAcessosLoadingState();
    final perfil = perfilAcessosSalvar.value;
    try {
      await repository.salvar(perfil);
      perfilAcessosDetalhesState.value =
          PerfilAcessosSuccessState('Perfil salvo com sucesso');
    } on PerfilAcessosSalvarError catch (e) {
      perfilAcessosDetalhesState.value = PerfilAcessosErrorState(e.toString());
    }
  }

  _perfilAcessosAlterar() async {
    perfilAcessosDetalhesState.value = PerfilAcessosLoadingState();
    final perfil = perfilAcessosAlterar.value;
    try {
      await repository.alterar(perfil);
      perfilAcessosDetalhesState.value =
          PerfilAcessosSuccessState('Perfil alterado com sucesso');
    } on PerfilAcessosAlterarError catch (e) {
      perfilAcessosDetalhesState.value = PerfilAcessosErrorState(e.toString());
    }
  }

  _perfilAcessosConsultar() async {
    perfilAcessosState.value = PerfilAcessosLoadingState();
    final id = perfilAcessosConsultar.value;
    try {
      final perfil = await repository.consultar(id);
      perfilAcessosState.value = PerfilAcessosConsultarSuccessState(perfil);
      perfilAcessosTextState.setValue(perfil.nome);
      perfilAcessosKeyState.setValue(Random().nextInt(1000));
    } on PerfilAcessosConsultarError catch (e) {
      perfilAcessosState.value = PerfilAcessosErrorState(e.toString());
    }
  }

  _perfilAcessosConsultarVarios() async {
    perfilAcessosState.value = PerfilAcessosLoadingState();
    final text = perfilAcessosConsultarVarios.value;
    try {
      final perfis = await repository.consultarVarios();
      perfis.sort((a, b) => a.nome.compareTo(b.nome));
      perfilAcessosTextState.setValue(text);
      perfilAcessosKeyState.setValue(Random().nextInt(1000));
      if (text.isNotEmpty) {
        perfis.removeWhere((element) =>
            !element.nome.toLowerCase().contains(text.toLowerCase()));
      }
      perfilAcessosState.value =
          PerfilAcessosConsultarVariosSuccessState(perfis);
    } on PerfilAcessosConsultarVariosError catch (e) {
      perfilAcessosState.value = PerfilAcessosErrorState(e.toString());
    }
  }

  @override
  void dispose() {
    perfilAcessosState.value = PerfilAcessosInitialState();
    perfilAcessosDetalhesState.value = PerfilAcessosInitialState();
    perfilAcessosTextState.value = null;
    super.dispose();
  }
}
