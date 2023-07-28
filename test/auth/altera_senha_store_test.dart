import 'package:autlog_erp_front/app/auth/data/auth_repository.dart';
import 'package:autlog_erp_front/app/auth/domain/entities/altera_senha.dart';
import 'package:autlog_erp_front/app/auth/domain/errors/auth_errors.dart';
import 'package:autlog_erp_front/app/auth/domain/events/alterar_senha_event.dart';
import 'package:autlog_erp_front/app/auth/domain/states/alterar_senha_state.dart';
import 'package:autlog_erp_front/app/auth/domain/stores/alterar_senha_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:bloc_test/bloc_test.dart';

class MockRepository extends Mock implements AuthRepository {}

final alteraSenhaMock1 = AlteraSenha(
  id: -1,
  idUsuario: 'user.valid',
  senha: '12345',
  novaSenha: '54321',
  rdNovaSenha: '54321',
);
final alteraSenhaMock2 = AlteraSenha(
  id: -1,
  idUsuario: 'user.invalid',
  senha: '12345',
  novaSenha: '54321',
  rdNovaSenha: '54321',
);
void main() {
  group('AlteraSenhaStore', () {
    final mockRepository = MockRepository();
    late AlterarSenhaStore alteraSenhaStore;

    setUp(() {
      when(
        () => mockRepository.alterarSenha(alteraSenhaMock1),
      ).thenAnswer((_) async {});

      when(
        () => mockRepository.alterarSenha(alteraSenhaMock2),
      ).thenThrow(AlteraSenhaError('Usuário inválido'));

      alteraSenhaStore = AlterarSenhaStore(mockRepository);
    });

    blocTest(
      'Deve retornar estado de sucesso',
      build: () => alteraSenhaStore,
      act: (bloc) => bloc.add(
        AlterarSenhaSubmit(alteraSenhaMock1),
      ),
      expect: () => [
        isInstanceOf<AlterarSenhaLoading>(),
        isInstanceOf<AlterarSenhaSuccess>(),
      ],
    );

    blocTest(
      'Deve retornar um estado de falha',
      build: () => alteraSenhaStore,
      act: (bloc) => bloc.add(
        AlterarSenhaSubmit(alteraSenhaMock2),
      ),
      expect: () => [
        isInstanceOf<AlterarSenhaLoading>(),
        isInstanceOf<AlterarSenhaFailure>()
      ],
    );

    tearDown(() => alteraSenhaStore.close());
  });
}
