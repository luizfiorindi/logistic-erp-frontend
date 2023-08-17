import 'package:autlog_erp_front/app/ti/data/usuario_repository.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/usuario.dart';
import 'package:autlog_erp_front/app/ti/domain/errors/usuario_errors.dart';
import 'package:autlog_erp_front/app/ti/domain/events/usuario_events.dart';
import 'package:autlog_erp_front/app/ti/domain/states/usuario_states.dart';
import 'package:autlog_erp_front/app/ti/domain/stores/usuario_detalhes_store.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockRepository extends Mock implements UsuarioRepository {}

void main() {
  group('Usuario detalhes Store', () {
    final mockRepository = MockRepository();
    final usuario = Usuario.empty();
    late UsuarioDetalhesStore store;

    setUp(() {
      store = UsuarioDetalhesStore(mockRepository);
    });

    blocTest(
      'Deve enviar o evento salvar e retornar estado de sucesso',
      setUp: () {
        when(() => mockRepository.salvar(usuario)).thenAnswer((_) async {});
      },
      build: () => store,
      act: (bloc) => bloc.add(UsuarioSalvar(usuario)),
      skip: 1,
      expect: () => [isA<UsuarioSuccess>()],
    );

    blocTest(
      'Deve enviar o evento salvar e retornar estado de erro',
      setUp: () {
        when(() => mockRepository.salvar(usuario))
            .thenThrow(UsuarioSalvarError(''));
      },
      build: () => store,
      act: (bloc) => bloc.add(UsuarioSalvar(usuario)),
      skip: 1,
      expect: () => [isA<UsuarioError>()],
    );

    blocTest(
      'Deve enviar o evento alterar e retornar estado de sucesso',
      setUp: () {
        when(() => mockRepository.alterar(usuario)).thenAnswer((_) async {});
      },
      build: () => store,
      act: (bloc) => bloc.add(UsuarioAlterar(usuario)),
      skip: 1,
      expect: () => [isA<UsuarioSuccess>()],
    );

    blocTest(
      'Deve enviar o evento alterar e retornar estado de erro',
      setUp: () {
        when(() => mockRepository.alterar(usuario))
            .thenThrow(UsuarioAlterarError(''));
      },
      build: () => store,
      act: (bloc) => bloc.add(UsuarioAlterar(usuario)),
      skip: 1,
      expect: () => [isA<UsuarioError>()],
    );

    blocTest(
      'Deve enviar o evento excluir e retornar estado de sucesso',
      setUp: () {
        when(() => mockRepository.excluir(usuario)).thenAnswer((_) async {});
      },
      build: () => store,
      act: (bloc) => bloc.add(UsuarioExcluir(usuario)),
      skip: 1,
      expect: () => [isA<UsuarioExcluirSuccess>()],
    );

    blocTest(
      'Deve enviar o evento excluir e retornar estado de erro',
      setUp: () {
        when(() => mockRepository.excluir(usuario))
            .thenThrow(UsuarioExcluirError(''));
      },
      build: () => store,
      act: (bloc) => bloc.add(UsuarioExcluir(usuario)),
      skip: 1,
      expect: () => [isA<UsuarioError>()],
    );

    blocTest(
      'Deve enviar o evento alterar senha e retornar estado de sucesso',
      setUp: () {
        when(() => mockRepository.alterarSenha('user.test', '123567890'))
            .thenAnswer((_) async {});
      },
      build: () => store,
      act: (bloc) => bloc.add(
          UsuarioAlterarSenha(idUsuario: 'user.test', novaSenha: '123567890')),
      skip: 1,
      expect: () => [isA<UsuarioSuccess>()],
    );

    blocTest(
      'Deve enviar o evento alterar senha e retornar estado de erro',
      setUp: () {
        when(() => mockRepository.alterarSenha('user.test', '123567890'))
            .thenThrow(UsuarioAlterarSenhaError(''));
      },
      build: () => store,
      act: (bloc) => bloc.add(
          UsuarioAlterarSenha(idUsuario: 'user.test', novaSenha: '123567890')),
      skip: 1,
      expect: () => [isA<UsuarioError>()],
    );

    tearDown(() => store.close());
  });
}
