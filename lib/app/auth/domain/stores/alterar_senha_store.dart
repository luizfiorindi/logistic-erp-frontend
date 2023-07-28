import 'package:autlog_erp_front/app/auth/data/auth_repository.dart';
import 'package:autlog_erp_front/app/auth/domain/errors/auth_errors.dart';
import 'package:autlog_erp_front/app/auth/domain/events/alterar_senha_event.dart';
import 'package:autlog_erp_front/app/auth/domain/states/alterar_senha_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AlterarSenhaStore extends Bloc<AlterarSenhaEvent, AlterarSenhaState> {
  final AuthRepository repository;

  AlterarSenhaStore(this.repository) : super(AlterarSenhaInitial()) {
    on<AlterarSenhaSubmit>((event, emit) async {
      emit(AlterarSenhaLoading());
      try {
        await repository.alterarSenha(event.data);
        emit(AlterarSenhaSuccess());
      } on AlteraSenhaError catch (e) {
        emit(AlterarSenhaFailure(e.toString()));
      }
    });
  }
}
