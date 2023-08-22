import 'package:autlog_erp_front/app/ti/data/usuario_repository.dart';
import 'package:autlog_erp_front/app/ti/domain/atoms/usuario_atoms.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/usuario.dart';
import 'package:autlog_erp_front/app/ti/domain/errors/usuario_errors.dart';
import 'package:autlog_erp_front/app/ti/domain/reducers/usuario_reducer.dart';
import 'package:autlog_erp_front/app/ti/domain/states/usuario_states.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockRepository extends Mock implements UsuarioRepository {}

void main() {
  final mockRepository = MockRepository();
  UsuarioReducer(mockRepository);
  group('Usuário state sucesso', () {
    setUp(() {
      when(() => mockRepository.consultar('user.test'))
          .thenAnswer((_) async => Usuario.empty());
      when(() => mockRepository.consultarVarios()).thenAnswer((_) async {
        return [Usuario.empty(), Usuario.empty()];
      });
    });

    test('Deve enviar o evento de consultar e retornar estado de sucesso', () {
      final state = usuarioState;
      expect(
          state.buffer(2),
          completion([
            isA<UsuarioLoading>(),
            isA<UsuarioConsultarSuccess>(),
          ]));

      usuarioConsultar.setValue('user.test');
    });
    test(
        'Deve enviar o evento de consultar varios e retornar estado de sucesso',
        () {
      final state = usuarioState;
      expect(
          state.buffer(2),
          completion([
            isA<UsuarioLoading>(),
            isA<UsuarioConsultarVariosSuccess>(),
          ]));
      usuarioConsultarVarios
          .setValue((ativos: true, inativos: false, text: null));
    });
  });

  group('Usuário state erros', () {
    setUp(() {
      when(() => mockRepository.consultar('user.error'))
          .thenThrow(UsuarioConsultarError(''));
      when(() => mockRepository.consultarVarios())
          .thenThrow(UsuarioConsultarError(''));
    });
    test('Deve enviar o evento de consultar e retornar estado de erro', () {
      final state = usuarioState;
      expect(
          state.buffer(2),
          completion([
            isA<UsuarioLoading>(),
            isA<UsuarioError>(),
          ]));
      usuarioConsultar.setValue('user.error');
    });

    test('Deve enviar o evento de consultar varios e retornar estado de erro',
        () {
      final state = usuarioState;
      expect(
          state.buffer(2),
          completion([
            isA<UsuarioLoading>(),
            isA<UsuarioError>(),
          ]));
      usuarioConsultarVarios
          .setValue((ativos: true, inativos: false, text: null));
    });
  });
}
