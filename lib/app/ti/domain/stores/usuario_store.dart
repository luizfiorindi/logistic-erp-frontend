import 'package:autlog_erp_front/app/ti/data/usuario_repository.dart';
import 'package:autlog_erp_front/app/ti/domain/events/usuario_events.dart';
import 'package:autlog_erp_front/app/ti/domain/states/usuario_states.dart';
import 'package:autlog_erp_front/app/ti/domain/errors/usuario_errors.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UsuarioStore extends Bloc<UsuarioEvents, UsuarioStates> {
  final UsuarioRepository repository;

  UsuarioStore(this.repository) : super(UsuarioInitial()) {
    on<UsuarioSalvar>((event, emit) async {
      emit(UsuarioLoading());
      try {
        await repository.salvar(event.usuario);
        emit(UsuarioSuccess('Usuário salvo com sucesso'));
      } on UsuarioSalvarError catch (e) {
        emit(UsuarioError(e.toString()));
      }
    });

    on<UsuarioAlterar>((event, emit) async {
      emit(UsuarioLoading());
      try {
        await repository.alterar(event.usuario);
        emit(UsuarioSuccess('Usuário alterado com sucesso'));
      } on UsuarioAlterarError catch (e) {
        emit(UsuarioError(e.toString()));
      }
    });

    on<UsuarioAlterarSenha>((event, emit) async {
      emit(UsuarioLoading());
      try {
        await repository.alterarSenha(event.idUsuario, event.novaSenha);
        emit(UsuarioSuccess('Senha alterada com sucesso'));
      } on UsuarioAlterarSenhaError catch (e) {
        emit(UsuarioError(e.toString()));
      }
    });

    on<UsuarioExcluir>((event, emit) async {
      emit(UsuarioLoading());
      try {
        await repository.excluir(event.usuario);
        emit(UsuarioExcluirSuccess('Usuário excluído com sucesso'));
      } on UsuarioExcluirError catch (e) {
        emit(UsuarioError(e.toString()));
      }
    });

    on<UsuarioConsultar>((event, emit) async {
      emit(UsuarioLoading());
      try {
        final usuario = await repository.consultar(event.idUsuario);
        emit(UsuarioConsultarSuccess(usuario));
      } on UsuarioConsultarError catch (e) {
        emit(UsuarioError(e.toString()));
      }
    });

    on<UsuarioConsultarVarios>((event, emit) async {
      emit(UsuarioLoading());
      try {
        final usuarios = await repository.consultarVarios();
        if (!event.inativos) {
          usuarios.removeWhere((element) => element.ativo == false);
        }
        if (!event.ativos) {
          usuarios.removeWhere((element) => element.ativo);
        }
        if (event.text != null) {
          usuarios.removeWhere((element) {
            bool matchNome = element.nome
                .toString()
                .toLowerCase()
                .contains(event.text!.toLowerCase());
            bool mathId = element.id
                .toString()
                .toLowerCase()
                .contains(event.text!.toLowerCase());
            if (!matchNome && !mathId) {
              return true;
            } else {
              return false;
            }
          });
        }
        if (usuarios.isEmpty) {
          emit(UsuarioError('Dados não encontrados'));
        } else {
          emit(UsuarioConsultarVariosSuccess(usuarios));
        }
      } on UsuarioConsultarError catch (e) {
        emit(UsuarioError(e.toString()));
      }
    });
  }
}
