import 'package:autlog_erp_front/app/auth/data/auth_repository.dart';
import 'package:autlog_erp_front/app/auth/domain/entities/altera_senha.dart';
import 'package:autlog_erp_front/app/auth/domain/errors/auth_errors.dart';
import 'package:autlog_erp_front/app/auth/domain/reducers/altera_senha_reducer.dart';
import 'package:autlog_erp_front/app/auth/domain/states/alterar_senha_state.dart';
import 'package:autlog_erp_front/app/auth/domain/atoms/altera_senha_atoms.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockRepository extends Mock implements AuthRepository {}

void main() {
  final repository = MockRepository();
  AlteraSenhaReducer(repository);
  final alteraSenha = AlteraSenha.empty();
  group('Alterar senha sucesso', () {
    setUp(() => when(() => repository.alterarSenha(alteraSenha))
        .thenAnswer((_) async {}));

    test('Deve retornar estado de sucesso', () {
      final state = alteraSenhaState;
      expect(
        state.buffer(2),
        completion([
          isA<AlterarSenhaLoading>(),
          isA<AlterarSenhaSuccess>(),
        ]),
      );
      alteraSenhaSubmit.setValue(alteraSenha);
    });
  });

  group('Alterar senha erro', () {
    setUp(() => when(
          () => repository.alterarSenha(alteraSenha),
        ).thenThrow(AlteraSenhaError('Usuário inválido')));

    test('Deve retornar um estado de falha', () {
      final state = alteraSenhaState;
      expect(
        state.buffer(2),
        completion([
          isA<AlterarSenhaLoading>(),
          isA<AlterarSenhaFailure>(),
        ]),
      );
      alteraSenhaSubmit.setValue(alteraSenha);
    });
  });
}
