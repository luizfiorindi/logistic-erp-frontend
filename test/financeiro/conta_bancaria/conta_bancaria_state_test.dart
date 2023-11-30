import 'package:autlog_erp_front/app/financeiro/bancos/data/banco_repository.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/entities/banco.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/errors/banco_errors.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/data/conta_bancaria_repository.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/atoms/conta_bancaria_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/entities/conta_bancaria.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/errors/conta_bancaria_errors.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/reducers/conta_bancaria_reducer.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/states/conta_bancaria_states.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockContaBancariaRepository extends Mock
    implements ContaBancariaRepository {}

class MockBancoRepository extends Mock implements BancoRepository {}

void main() {
  final repository = MockContaBancariaRepository();
  final bancoRepository = MockBancoRepository();
  final reducer = ContaBancariaReducer(repository, bancoRepository);

  tearDown(() {
    reset(repository);
    reset(bancoRepository);
  });
  tearDownAll(() => reducer.dispose());

  group('Conta Bancária Reducer _contaBancariaSalvar |', () {
    test('Deve salvar uma conta bancária', () {
      final contaBancaria = ContaBancaria.empty();
      when(() => repository.salvar(contaBancaria)).thenAnswer((_) async {});
      final state = contaBancariaDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<ContaBancariaLoadingState>(),
          isA<ContaBancariaSuccessState>(),
        ]),
      );
      contaBancariaSalvar.setValue(contaBancaria);
    });

    test('Não deve salvar uma conta bancária ao lançar erro', () {
      final contaBancaria = ContaBancaria.empty();
      when(
        () => repository.salvar(contaBancaria),
      ).thenThrow(ContaBancariaSalvarError(''));
      final state = contaBancariaDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<ContaBancariaLoadingState>(),
          isA<ContaBancariaErrorState>(),
        ]),
      );
      contaBancariaSalvar.setValue(contaBancaria);
    });
  });

  group('Conta Bancária Reducer _contaBancariaAlterar |', () {
    test('Deve alterar uma conta bancária', () {
      final contaBancaria = ContaBancaria.empty();
      when(() => repository.alterar(contaBancaria)).thenAnswer((_) async {});
      final state = contaBancariaDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<ContaBancariaLoadingState>(),
          isA<ContaBancariaSuccessState>(),
        ]),
      );
      contaBancariaAlterar.setValue(contaBancaria);
    });

    test('Não deve alterar uma conta bancária ao lançar erro', () {
      final contaBancaria = ContaBancaria.empty();
      when(
        () => repository.alterar(contaBancaria),
      ).thenThrow(ContaBancariaAlterarError(''));
      final state = contaBancariaDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<ContaBancariaLoadingState>(),
          isA<ContaBancariaErrorState>(),
        ]),
      );
      contaBancariaAlterar.setValue(contaBancaria);
    });
  });

  group('Conta Bancária Reducer _contaBancariaConsultar |', () {
    test('Deve consultar uma conta bancária', () {
      final contaBancaria = ContaBancaria(
          id: 1,
          idBanco: 1,
          ativo: true,
          descricao: 'conta teste',
          conta: '0123-0');
      when(
        () => repository.consultar(1),
      ).thenAnswer((_) async => contaBancaria);
      final state = contaBancariaState;
      expectLater(
        state.buffer(2),
        completion([
          isA<ContaBancariaLoadingState>(),
          isA<ContaBancariaConsultarSuccessState>(),
        ]),
      ).then((_) {
        final state = contaBancariaState.value;
        if (state is ContaBancariaConsultarSuccessState) {
          expect(state.contaBancaria.ativo, true);
          expect(state.contaBancaria.conta.toString(), '0123-0');
          expect(state.contaBancaria.descricao.toString(), 'conta teste');
          expect(state.contaBancaria.id, 1);
          expect(state.contaBancaria.idBanco, 1);
        }
      });
      contaBancariaConsultar.setValue(1);
    });

    test('Não deve consultar uma conta bancária não cadastrada', () {
      when(
        () => repository.consultar(-1),
      ).thenThrow(ContaBancariaConsultarError('Conta bancária não cadastrada'));
      final state = contaBancariaState;
      expectLater(
        state.buffer(2),
        completion([
          isA<ContaBancariaLoadingState>(),
          isA<ContaBancariaConsultarErrorState>(),
        ]),
      ).then((_) {
        final state = contaBancariaState.value;
        if (state is ContaBancariaConsultarErrorState) {
          expect(state.message, 'Conta bancária não cadastrada');
        }
      });
      contaBancariaConsultar.setValue(-1);
    });
  });

  group('Conta Bancária Reducer _contaBancariaConsultarVarios |', () {
    test('Deve consultar várias contas bancária', () {
      final contasBancaria = [
        ContaBancaria.empty(),
        ContaBancaria.empty(),
        ContaBancaria.empty(),
      ];
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => contasBancaria);
      final state = contaBancariaState;
      expectLater(
        state.buffer(2),
        completion([
          isA<ContaBancariaLoadingState>(),
          isA<ContaBancariaConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final state = contaBancariaState.value;
        if (state is ContaBancariaConsultarVariosSuccessState) {
          expect(state.contasBancaria.length, 3);
        }
      });
      contaBancariaConsultarVarios.setValue((ativo: true, descricao: ''));
    });

    test('Deve consultar várias contas bancária somente ativas', () {
      final contasBancaria = [
        ContaBancaria(
            id: 1,
            idBanco: 1,
            descricao: 'conta 1',
            conta: '0111-0',
            ativo: true),
        ContaBancaria(
            id: 2,
            idBanco: 1,
            descricao: 'conta 2',
            conta: '0222-0',
            ativo: false),
        ContaBancaria(
            id: 3,
            idBanco: 1,
            descricao: 'conta 3',
            conta: '0333-0',
            ativo: true),
      ];
      when(
        () => repository.consultarVarios(),
      ).thenAnswer((_) async => contasBancaria);
      final state = contaBancariaState;
      expectLater(
        state.buffer(2),
        completion([
          isA<ContaBancariaLoadingState>(),
          isA<ContaBancariaConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final state = contaBancariaState.value;
        if (state is ContaBancariaConsultarVariosSuccessState) {
          expect(state.contasBancaria.length, 2);
        }
      });
      contaBancariaConsultarVarios.setValue((ativo: true, descricao: ''));
    });
    test(
      'Deve consultar várias contas bancária e filtrar por descrição',
      () {
        final contasBancaria = [
          ContaBancaria(
              id: 1,
              idBanco: 1,
              descricao: 'conta 1',
              conta: '0111-0',
              ativo: true),
          ContaBancaria(
              id: 2,
              idBanco: 1,
              descricao: 'conta 2',
              conta: '0222-0',
              ativo: false),
          ContaBancaria(
              id: 3,
              idBanco: 1,
              descricao: 'conta 3',
              conta: '0333-0',
              ativo: true),
        ];
        when(
          () => repository.consultarVarios(),
        ).thenAnswer((_) async => contasBancaria);
        final state = contaBancariaState;
        expectLater(
          state.buffer(2),
          completion([
            isA<ContaBancariaLoadingState>(),
            isA<ContaBancariaConsultarVariosSuccessState>(),
          ]),
        ).then((_) {
          final state = contaBancariaState.value;
          if (state is ContaBancariaConsultarVariosSuccessState) {
            expect(state.contasBancaria.length, 1);
          }
        });
        contaBancariaConsultarVarios.setValue((ativo: true, descricao: '3'));
      },
    );

    test(
      'Não deve consultar várias contas bancaria sem contas cadastradas',
      () {
        when(
          () => repository.consultarVarios(),
        ).thenThrow(
          ContaBancariaConsultarVariosError('Nenhuma conta cadastrada'),
        );
        final state = contaBancariaState;
        expectLater(
          state.buffer(2),
          completion([
            isA<ContaBancariaLoadingState>(),
            isA<ContaBancariaConsultarErrorState>(),
          ]),
        ).then((_) {
          final state = contaBancariaState.value;
          if (state is ContaBancariaConsultarErrorState) {
            expect(state.message, 'Nenhuma conta cadastrada');
          }
        });
        contaBancariaConsultarVarios.setValue((ativo: true, descricao: ''));
      },
    );
  });

  group('Conta Bancária Reducer _contaBancariaConsultarBancos |', () {
    test('Deve consultar varios bancos', () {
      final bancos = [
        Banco(id: '1', nome: 'Itaú', ativo: true),
        Banco(id: '2', nome: 'Santander', ativo: true),
        Banco(id: '3', nome: 'Bradesco', ativo: true),
      ];
      when(
        () => bancoRepository.consultarVarios(),
      ).thenAnswer((_) async => bancos);
      final state = contaBancariaDetalhesState;
      expectLater(
        state.buffer(2),
        completion([
          isA<ContaBancariaLoadingState>(),
          isA<ContaBancariaInitialState>(),
        ]),
      ).then((_) {
        final listaBancos = contaBancariaBancos.value;
        expect(listaBancos.length, 3);
      });
      contaBancariaConsultarBancos();
    });

    test(
      'Deve consultar varios bancos, filtrar por ativos e ordernar por nome',
      () {
        final bancos = [
          Banco(id: '1', nome: 'Itaú', ativo: true),
          Banco(id: '2', nome: 'Santander', ativo: false),
          Banco(id: '3', nome: 'Bradesco', ativo: true),
        ];
        when(
          () => bancoRepository.consultarVarios(),
        ).thenAnswer((_) async => bancos);
        final state = contaBancariaDetalhesState;
        expectLater(
          state.buffer(2),
          completion([
            isA<ContaBancariaLoadingState>(),
            isA<ContaBancariaInitialState>(),
          ]),
        ).then((_) {
          final listaBancos = contaBancariaBancos.value;
          expect(listaBancos.length, 2);
          expect(listaBancos[0].nome.toString(), 'Bradesco');
        });
        contaBancariaConsultarBancos();
      },
    );

    test('Não deve consultar vários bancos sem bancos cadastrados', () {
      when(
        () => bancoRepository.consultarVarios(),
      ).thenThrow(ConsultarVariosBancoError('Nenhum banco cadastrado'));
      final state = contaBancariaDetalhesState;
      expectLater(
        state.buffer(2),
        completion([
          isA<ContaBancariaLoadingState>(),
          isA<ContaBancariaConsultarBancosError>(),
        ]),
      ).then((_) {
        final status = contaBancariaDetalhesState.value;
        final listaBancos = contaBancariaBancos.value;
        if (status is ContaBancariaConsultarBancosError) {
          expect(status.message, 'Nenhum banco cadastrado');
        }
        expect(listaBancos, []);
      });
      contaBancariaConsultarBancos();
    });
  });
}
