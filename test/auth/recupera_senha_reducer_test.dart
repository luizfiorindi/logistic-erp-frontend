import 'package:autlog_erp_front/app/auth/data/auth_repository.dart';
import 'package:autlog_erp_front/app/auth/domain/atoms/recupera_senha_atoms.dart';
import 'package:autlog_erp_front/app/auth/domain/entities/recupera_senha.dart';
import 'package:autlog_erp_front/app/auth/domain/errors/auth_errors.dart';
import 'package:autlog_erp_front/app/auth/domain/reducers/recupera_senha_reducer.dart';
import 'package:autlog_erp_front/app/auth/domain/states/recupera_senha_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockRepository extends Mock implements AuthRepository {}

void main() {
  final rSenha = RecuperaSenha.empty();
  final repository = MockRepository();
  final reducer = RecuperaSenhaReducer(repository);
  group('Recupera Senha sucesso | ', () {
    test('Deve solicitar um token e retornar sucesso', () {
      final state = recuperaSenhaState;
      when(() => repository.solicitaTokenSenha(rSenha))
          .thenAnswer((_) async => 'Sucesso');
      expect(
          state.buffer(2),
          completion([
            isA<RsLoading>(),
            isA<RsSolicitaTokenSuccess>(),
          ]));
      rsSolicitaToken.setValue(rSenha);
    });

    test('Deve alterar senha com token e retornar sucesso', () {
      final state = recuperaSenhaState;
      when(() => repository.alteraSenhaToken(rSenha)).thenAnswer((_) async {});
      expect(
          state.buffer(2),
          completion([
            isA<RsLoading>(),
            isA<RsAlteraSenhaTokenSuccess>(),
          ]));
      rsAlteraSenhaToken.setValue(rSenha);
    });
  });

  group('Recupera senha falha | ', () {
    test('Deve solicitar um token e retornar falha', () {
      final state = recuperaSenhaState;
      when(() => repository.solicitaTokenSenha(rSenha))
          .thenThrow(SolicitaTokenSenhaError('Falhou'));
      expect(
          state.buffer(2),
          completion([
            isA<RsLoading>(),
            isA<RsSolicitaTokenFailure>(),
          ]));
      rsSolicitaToken.setValue(rSenha);
    });

    test('Deve tentar alterar senha com token e retornar falha', () {
      final state = recuperaSenhaState;
      when(() => repository.alteraSenhaToken(rSenha))
          .thenThrow(AlteraSenhaTokenError('Falha'));
      expect(
          state.buffer(2),
          completion([
            isA<RsLoading>(),
            isA<RsAlteraSenhaTokenFailure>(),
          ]));
      rsAlteraSenhaToken.setValue(rSenha);
    });
  });
  tearDown(() => reset(repository));
  tearDownAll(() => reducer.dispose());
}
