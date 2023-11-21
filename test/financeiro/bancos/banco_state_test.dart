import 'package:autlog_erp_front/app/financeiro/bancos/data/banco_repository.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/atoms/banco_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/entities/banco.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/errors/banco_errors.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/reducers/banco_reducer.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/states/banco_states.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockBancoRepository extends Mock implements BancoRepository {}

void main() {
  final repository = MockBancoRepository();
  final reducer = BancoReducer(repository);

  tearDown(() => reset(repository));
  tearDownAll(() => reducer.dispose());

  group('Banco State Salvar |', () {
    test('Deve salvar um banco', () {
      final banco = Banco(id: '1', nome: 'Teste', ativo: true);
      when(() => repository.salvar(banco)).thenAnswer((_) async {});
      final state = bancoDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<BancoLoadingState>(),
          isA<BancoSuccessState>(),
        ]),
      );
      salvarBanco.setValue(banco);
    });

    test('Não deve salvar um banco ao lançar erro', () {
      final banco = Banco.empty();
      when(() => repository.salvar(banco)).thenThrow(SalvarBancoError(''));
      final state = bancoDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<BancoLoadingState>(),
          isA<BancoErrorState>(),
        ]),
      );
      salvarBanco.setValue(banco);
    });
  });

  group('Banco State Alterar |', () {
    test('Deve alterar um banco', () {
      final banco = Banco.empty();
      when(() => repository.alterar(banco)).thenAnswer((_) async {});
      final state = bancoDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<BancoLoadingState>(),
          isA<BancoSuccessState>(),
        ]),
      );
      alterarBanco.setValue(banco);
    });

    test('Não deve alterar um banco ao lançar erro', () {
      final banco = Banco.empty();
      when(() => repository.alterar(banco)).thenThrow(AlterarBancoError(''));
      final state = bancoDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<BancoLoadingState>(),
          isA<BancoErrorState>(),
        ]),
      );
      alterarBanco.setValue(banco);
    });
  });

  group('Banco State Consultar |', () {
    test('Deve consultar um banco', () {
      const id = 1;
      when(() => repository.consultar(id))
          .thenAnswer((_) async => Banco.empty());
      final state = bancoState;
      expect(
        state.buffer(2),
        completion([
          isA<BancoLoadingState>(),
          isA<BancoConsultarSuccessState>(),
        ]),
      );
      consultarBanco.setValue(id);
    });

    test('Não deve consultar um banco ao lançar erro', () {
      const id = -1;
      when(() => repository.consultar(id)).thenThrow(ConsultarBancoError(''));
      final state = bancoState;
      expect(
        state.buffer(2),
        completion([
          isA<BancoLoadingState>(),
          isA<BancoConsultarErrorState>(),
        ]),
      );
      consultarBanco.setValue(id);
    });
  });

  group('Banco State Consultar Vários |', () {
    test('Deve consultar vários bancos', () {
      final bancos = [
        Banco(id: '1', nome: 'Banco 1', ativo: true),
        Banco(id: '2', nome: 'Banco 2', ativo: true),
        Banco(id: '3', nome: 'Banco 3', ativo: true),
      ];
      when(() => repository.consultarVarios()).thenAnswer((_) async => bancos);
      final state = bancoState;
      expectLater(
        state.buffer(2),
        completion([
          isA<BancoLoadingState>(),
          isA<BancoConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final newValue = state.value;
        if (newValue is BancoConsultarVariosSuccessState) {
          final bancos = newValue.bancos;
          expect(bancos.length, 3);
        }
      });
      consultarVariosBanco.setValue((
        ativo: true,
        id: '',
        nome: '',
        sort: Ordenacao.id,
      ));
    });

    test('Não deve consultar vários bancos ao lançar erro', () {
      when(() => repository.consultarVarios())
          .thenThrow(ConsultarVariosBancoError(''));
      final state = bancoState;
      expect(
        state.buffer(2),
        completion([
          isA<BancoLoadingState>(),
          isA<BancoConsultarErrorState>(),
        ]),
      );
      consultarVariosBanco.setValue((
        ativo: true,
        id: '',
        nome: '',
        sort: Ordenacao.id,
      ));
    });

    test('Deve consultar vários bancos e filtrar por id', () {
      final bancos = [
        Banco(id: '3', nome: 'Banco 1', ativo: true),
        Banco(id: '1', nome: 'Banco 2', ativo: true),
        Banco(id: '2', nome: 'Banco 3', ativo: true),
      ];
      when(() => repository.consultarVarios()).thenAnswer((_) async => bancos);
      final state = bancoState;
      expectLater(
        state.buffer(2),
        completion([
          isA<BancoLoadingState>(),
          isA<BancoConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final newState = state.value;
        if (newState is BancoConsultarVariosSuccessState) {
          final bancos = newState.bancos;
          expect(bancos.length, 1);
        }
      });
      consultarVariosBanco.setValue((
        id: '2',
        nome: '',
        ativo: true,
        sort: Ordenacao.id,
      ));
    });

    test('Deve consultar vários bancos e filtrar por nome', () {
      final bancos = [
        Banco(id: '3', nome: 'Banco 1', ativo: true),
        Banco(id: '1', nome: 'Banco 2', ativo: true),
        Banco(id: '2', nome: 'Banco 3', ativo: true),
      ];
      when(() => repository.consultarVarios()).thenAnswer((_) async => bancos);
      final state = bancoState;
      expectLater(
        state.buffer(2),
        completion([
          isA<BancoLoadingState>(),
          isA<BancoConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final newState = state.value;
        if (newState is BancoConsultarVariosSuccessState) {
          final bancos = newState.bancos;
          expect(bancos.length, 1);
        }
      });
      consultarVariosBanco.setValue((
        id: '',
        nome: 'Banco 3',
        ativo: true,
        sort: Ordenacao.id,
      ));
    });

    test('Deve consultar vários bancos e filtrar por ativo', () {
      final bancos = [
        Banco(id: '3', nome: 'Banco 1', ativo: true),
        Banco(id: '1', nome: 'Banco 2', ativo: true),
        Banco(id: '2', nome: 'Banco 3', ativo: false),
      ];
      when(() => repository.consultarVarios()).thenAnswer((_) async => bancos);
      final state = bancoState;
      expectLater(
        state.buffer(2),
        completion([
          isA<BancoLoadingState>(),
          isA<BancoConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final newState = state.value;
        if (newState is BancoConsultarVariosSuccessState) {
          final bancos = newState.bancos;
          expect(bancos.length, 2);
        }
      });
      consultarVariosBanco.setValue((
        id: '',
        nome: '',
        ativo: true,
        sort: Ordenacao.id,
      ));
    });

    test('Deve consultar vários bancos e filtrar por inativo', () {
      final bancos = [
        Banco(id: '3', nome: 'Banco 1', ativo: true),
        Banco(id: '1', nome: 'Banco 2', ativo: true),
        Banco(id: '2', nome: 'Banco 3', ativo: false),
      ];
      when(() => repository.consultarVarios()).thenAnswer((_) async => bancos);
      final state = bancoState;
      expectLater(
        state.buffer(2),
        completion([
          isA<BancoLoadingState>(),
          isA<BancoConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final newState = state.value;
        if (newState is BancoConsultarVariosSuccessState) {
          final bancos = newState.bancos;
          expect(bancos.length, 1);
        }
      });
      consultarVariosBanco.setValue((
        id: '',
        nome: '',
        ativo: false,
        sort: Ordenacao.id,
      ));
    });

    test('Deve consultar vários bancos e ordenar por id', () {
      final bancos = [
        Banco(id: '3', nome: 'Banco 1', ativo: true),
        Banco(id: '1', nome: 'Banco 2', ativo: true),
        Banco(id: '2', nome: 'Banco 3', ativo: true),
      ];
      when(() => repository.consultarVarios()).thenAnswer((_) async => bancos);
      final state = bancoState;
      expectLater(
        state.buffer(2),
        completion([
          isA<BancoLoadingState>(),
          isA<BancoConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final newState = state.value;
        if (newState is BancoConsultarVariosSuccessState) {
          final bancos = newState.bancos;
          expect(bancos[0].id.value, 1);
          expect(bancos[1].id.value, 2);
          expect(bancos[2].id.value, 3);
        }
      });
      consultarVariosBanco.setValue((
        id: '',
        nome: '',
        ativo: true,
        sort: Ordenacao.id,
      ));
    });

    test('Deve consultar vários bancos e ordenar por nome', () {
      final bancos = [
        Banco(id: '3', nome: 'Itau', ativo: true),
        Banco(id: '1', nome: 'Santander', ativo: true),
        Banco(id: '2', nome: 'Nubank', ativo: true),
      ];
      when(() => repository.consultarVarios()).thenAnswer((_) async => bancos);
      final state = bancoState;
      expectLater(
        state.buffer(2),
        completion([
          isA<BancoLoadingState>(),
          isA<BancoConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final newState = state.value;
        if (newState is BancoConsultarVariosSuccessState) {
          final bancos = newState.bancos;
          expect(bancos[0].nome.toString(), 'Itau');
          expect(bancos[1].nome.toString(), 'Nubank');
          expect(bancos[2].nome.toString(), 'Santander');
        }
      });
      consultarVariosBanco.setValue((
        id: '',
        nome: '',
        ativo: true,
        sort: Ordenacao.nome,
      ));
    });
  });
}
