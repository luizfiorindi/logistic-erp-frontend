import 'package:autlog_erp_front/app/ti/data/perfil_acessos_repository.dart';
import 'package:autlog_erp_front/app/ti/domain/atoms/perfil_acessos_atoms.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/perfil.dart';
import 'package:autlog_erp_front/app/ti/domain/errors/perfil_acessos_errors.dart';
import 'package:autlog_erp_front/app/ti/domain/reducers/perfil_acessos_reducer.dart';
import 'package:autlog_erp_front/app/ti/domain/states/perfil_acessos_states.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockRepository extends Mock implements PerfilAcessosRepository {}

void main() {
  final repository = MockRepository();
  PerfilAcessosReducer(repository);

  group('Perfil Acessos state sucesso |', () {
    setUp(() {
      when(() => repository.consultar(0))
          .thenAnswer((_) async => Perfil.empty());
      when(() => repository.consultarVarios())
          .thenAnswer((_) async => [Perfil.empty(), Perfil.empty()]);
    });

    test(
        'Deve enviar o evento de consultar perfil e retornar estado de sucesso',
        () {
      final state = perfilAcessosState;
      expect(
          state.buffer(2),
          completion([
            isA<PerfilAcessosLoadingState>(),
            isA<PerfilAcessosConsultarSuccessState>(),
          ]));
      perfilAcessosConsultar.setValue(0);
    });

    test(
        'Deve enviar o evento de consultar varios perfis e retornar estado de sucesso',
        () {
      final state = perfilAcessosState;
      expect(
          state.buffer(2),
          completion([
            isA<PerfilAcessosLoadingState>(),
            isA<PerfilAcessosConsultarVariosSuccessState>(),
          ]));
      perfilAcessosConsultarVarios.setValue('');
    });
  });

  group('Perfil Acessos state erro |', () {
    setUp(() {
      when(() => repository.consultar(0))
          .thenThrow(PerfilAcessosConsultarError(''));
      when(() => repository.consultarVarios())
          .thenThrow(PerfilAcessosConsultarVariosError(''));
    });

    test('Deve enviar o evento de consultar perfil e retornar estado de erro',
        () {
      final state = perfilAcessosState;
      expect(
          state.buffer(2),
          completion([
            isA<PerfilAcessosLoadingState>(),
            isA<PerfilAcessosErrorState>(),
          ]));
      perfilAcessosConsultar.setValue(0);
    });

    test(
        'Deve enviar o evento de consultar varios perfis e retornar estado de erro',
        () {
      final state = perfilAcessosState;
      expect(
          state.buffer(2),
          completion([
            isA<PerfilAcessosLoadingState>(),
            isA<PerfilAcessosErrorState>(),
          ]));
      perfilAcessosConsultarVarios.setValue('');
    });
  });
}
