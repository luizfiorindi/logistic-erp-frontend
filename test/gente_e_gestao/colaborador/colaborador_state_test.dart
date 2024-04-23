import 'package:autlog_erp_front/app/financeiro/bancos/data/banco_repository.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/entities/banco.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/errors/banco_errors.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/data/colaborador_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/atoms/colaborador_atoms.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/entities/colaborador.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/errors/colaborador_errors.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/reducers/colaborador_reducer.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/states/colaborador_states.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/data/genero_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/entities/genero.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/errors/genero_errors.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/data/status_colaborador_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/entities/status_colaborador.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/errors/status_colaborador_errors.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/data/tipo_conta_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/entities/tipo_conta.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/errors/tipo_conta_errors.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/data/tipo_contrato_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/entities/tipo_contrato.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/errors/tipo_contrato_errors.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/data/tipo_salario_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/entities/tipo_salario.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/errors/tipo_salario_errors.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockColaboradorRepository extends Mock implements ColaboradorRepository {}

class MockGeneroRepository extends Mock implements GeneroRepository {}

class MockStatusColaboradorRepository extends Mock
    implements StatusColaboradorRepository {}

class MockTipoSalarioRepository extends Mock implements TipoSalarioRepository {}

class MockTipoContaRepository extends Mock implements TipoContaRepository {}

class MockBancoRepository extends Mock implements BancoRepository {}

class MockTipoContratoRepository extends Mock
    implements TipoContratoRepository {}

void main() {
  final repository = MockColaboradorRepository();
  final bancoRepository = MockBancoRepository();
  final generoRepository = MockGeneroRepository();
  final statusColaboradorRepository = MockStatusColaboradorRepository();
  final tipoContaRepository = MockTipoContaRepository();
  final tipoContratoRepository = MockTipoContratoRepository();
  final tipoSalarioRepository = MockTipoSalarioRepository();
  final reducer = ColaboradorReducer(
    repository,
    bancoRepository,
    generoRepository,
    statusColaboradorRepository,
    tipoContaRepository,
    tipoContratoRepository,
    tipoSalarioRepository,
  );
  tearDown(() {
    reset(repository);
    reset(bancoRepository);
    reset(generoRepository);
    reset(statusColaboradorRepository);
    reset(tipoContaRepository);
    reset(tipoContratoRepository);
    reset(tipoSalarioRepository);
  });
  tearDownAll(() => reducer.dispose());

  group('Colaborador State _salvarColaborador |', () {
    test('Deve salvar um colaborador', () {
      final colaborador = Colaborador.empty();
      when(() => repository.salvar(colaborador)).thenAnswer((_) async => {});
      final state = colaboradorDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<ColaboradorLoadingState>(),
          isA<ColaboradorSuccessState>(),
        ]),
      );
      salvarColaborador.setValue(colaborador);
    });

    test('Não deve salvar um colaborador com erro do repository', () {
      final colaborador = Colaborador.empty();
      when(
        () => repository.salvar(colaborador),
      ).thenThrow(ColaboradorSalvarError(''));
      final state = colaboradorDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<ColaboradorLoadingState>(),
          isA<ColaboradorFailureState>(),
        ]),
      );
      salvarColaborador.setValue(colaborador);
    });
  });

  group('Colaborador State _alterarColaborador |', () {
    test('Deve alterar um colaborador', () {
      final colaborador = Colaborador.empty();
      when(() => repository.alterar(colaborador)).thenAnswer((_) async => {});
      final state = colaboradorDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<ColaboradorLoadingState>(),
          isA<ColaboradorSuccessState>(),
        ]),
      );
      alterarColaborador.setValue(colaborador);
    });

    test('Não deve alterar um colaborador com erro do repository', () {
      final colaborador = Colaborador.empty();
      when(
        () => repository.alterar(colaborador),
      ).thenThrow(ColaboradorAlterarError(''));
      final state = colaboradorDetalhesState;
      expect(
        state.buffer(2),
        completion([
          isA<ColaboradorLoadingState>(),
          isA<ColaboradorFailureState>(),
        ]),
      );
      alterarColaborador.setValue(colaborador);
    });
  });

  group('Colaborador State _consultarColaborador |', () {
    test('Deve consultar um colaborador', () {
      final colaborador = Colaborador.empty();
      const id = -1;
      when(
        () => repository.consultar(id),
      ).thenAnswer((_) async => colaborador);
      final state = colaboradorState;
      expect(
        state.buffer(2),
        completion([
          isA<ColaboradorLoadingState>(),
          isA<ColaboradorConsultarSuccessState>(),
        ]),
      );
      consultarColaborador.setValue(id);
    });

    test('Não deve consultar um colaborador com erro do repository', () {
      const id = -1;
      when(
        () => repository.consultar(id),
      ).thenThrow(ColaboradorConsultarError(''));
      final state = colaboradorState;
      expect(
        state.buffer(2),
        completion([
          isA<ColaboradorLoadingState>(),
          isA<ColaboradorFailureState>(),
        ]),
      );
      consultarColaborador.setValue(id);
    });
  });

  group('Colaborador State _consultarVariosColaborador |', () {
    test('Deve consultar vários colaboradores', () {
      final colaboradores = [
        Colaborador(id: 1, nome: 'teste1', cpf: '', idStatus: 1),
        Colaborador(id: 2, nome: 'teste2', cpf: '', idStatus: 2),
        Colaborador(id: 3, nome: 'teste3', cpf: '', idStatus: 1),
        Colaborador(id: 4, nome: 'teste4', cpf: '', idStatus: 2),
      ];
      const nome = 'teste';
      const cpf = '';
      const idStatus = -1;
      when(
        () => repository.consultarVarios(nome, cpf, idStatus),
      ).thenAnswer((_) async => colaboradores);
      final state = colaboradorState;
      expectLater(
        state.buffer(2),
        completion([
          isA<ColaboradorLoadingState>(),
          isA<ColaboradorConsultarVariosSuccessState>(),
        ]),
      ).then((_) {
        final newState = colaboradorState.value;
        if (newState is ColaboradorConsultarVariosSuccessState) {
          final colaboradores = newState.colaboradores;
          expect(colaboradores.length, 4);
        }
      });
      consultarVariosColaborador.setValue(
        (nome: nome, cpf: cpf, idStatus: idStatus),
      );
    });

    test('Não deve consultar vários colaboradores com erro do repository', () {
      const nome = 'teste';
      const cpf = '';
      const idStatus = -1;
      when(
        () => repository.consultarVarios(nome, cpf, idStatus),
      ).thenThrow(ColaboradorConsultarVariosError(''));
      final state = colaboradorState;
      expect(
        state.buffer(2),
        completion([
          isA<ColaboradorLoadingState>(),
          isA<ColaboradorFailureState>(),
        ]),
      );
      consultarVariosColaborador.setValue(
        (nome: nome, cpf: cpf, idStatus: idStatus),
      );
    });
  });

  group('Colaborador State _colaboradorGetGenero |', () {
    test('Deve consultar vários gêneros somente ativos', () {
      final generos = [
        Genero(id: 1, descricao: 'genero1', ativo: true),
        Genero(id: 2, descricao: 'genero2', ativo: true),
        Genero(id: 3, descricao: 'genero3', ativo: false),
      ];
      when(
        () => generoRepository.consultarVarios(),
      ).thenAnswer((_) async => generos);
      final state = colaboradorConsultasState;
      expectLater(
        state.buffer(2),
        completion([
          isA<ColaboradorLoadingState>(),
          isA<ColaboradorSuccessState>(),
        ]),
      ).then((_) {
        final generos = colaboradorGenero.value;
        expect(generos.length, 2);
      });
      colaboradorGetGenero();
    });

    test('Não deve consultar vários gêneros com erro no repository', () {
      when(
        () => generoRepository.consultarVarios(),
      ).thenThrow(GeneroConsultarVariosError(''));
      final state = colaboradorConsultasState;
      expectLater(
        state.buffer(2),
        completion([
          isA<ColaboradorLoadingState>(),
          isA<ColaboradorFailureState>(),
        ]),
      ).then((_) {
        final generos = colaboradorGenero.value;
        expect(generos.length, 0);
      });
      colaboradorGetGenero();
    });
  });

  group('Colaborador State _colaboradorGetStatus |', () {
    test('Deve consultar vários status colaborador somente ativos', () {
      final status = [
        StatusColaborador(
          id: 1,
          descricao: 'status1',
          ativo: true,
          recebeSalario: true,
        ),
        StatusColaborador(
          id: 2,
          descricao: 'status2',
          ativo: true,
          recebeSalario: true,
        ),
        StatusColaborador(
          id: 3,
          descricao: 'status3',
          ativo: false,
          recebeSalario: true,
        ),
      ];
      when(
        () => statusColaboradorRepository.consultarVarios(),
      ).thenAnswer((_) async => status);
      final state = colaboradorConsultasState;
      expectLater(
        state.buffer(2),
        completion([
          isA<ColaboradorLoadingState>(),
          isA<ColaboradorSuccessState>(),
        ]),
      ).then((_) {
        final status = colaboradorStatus.value;
        expect(status.length, 2);
      });
      colaboradorGetStatus();
    });

    test(
      'Não deve consultar vários status colaborador com erro do repository',
      () {
        when(
          () => statusColaboradorRepository.consultarVarios(),
        ).thenThrow(StatusColaboradorConsultarVariosError(''));
        final state = colaboradorConsultasState;
        expectLater(
          state.buffer(2),
          completion([
            isA<ColaboradorLoadingState>(),
            isA<ColaboradorFailureState>(),
          ]),
        ).then((_) {
          final status = colaboradorStatus.value;
          expect(status.length, 0);
        });
        colaboradorGetStatus();
      },
    );
  });

  group('Colaborador State _colaboradorGetTipoSalario |', () {
    test('Deve consultar vários tipos de salário somente ativos', () {
      final tipoSalarios = [
        TipoSalario(id: 1, descricao: 'salario1', ativo: true),
        TipoSalario(id: 2, descricao: 'salario2', ativo: true),
        TipoSalario(id: 3, descricao: 'salario3', ativo: false),
      ];
      when(
        () => tipoSalarioRepository.consultarVarios(),
      ).thenAnswer((_) async => tipoSalarios);
      final state = colaboradorConsultasState;
      expectLater(
        state.buffer(2),
        completion([
          isA<ColaboradorLoadingState>(),
          isA<ColaboradorSuccessState>(),
        ]),
      ).then((_) {
        final tipoSalarios = colaboradorTipoSalario.value;
        expect(tipoSalarios.length, 2);
      });
      colaboradorGetTipoSalario();
    });

    test(
      'Não deve consultar vários tipos de salário com erro no repository',
      () {
        when(
          () => tipoSalarioRepository.consultarVarios(),
        ).thenThrow(TipoSalarioConsultarVariosError(''));
        final state = colaboradorConsultasState;
        expectLater(
          state.buffer(2),
          completion([
            isA<ColaboradorLoadingState>(),
            isA<ColaboradorFailureState>(),
          ]),
        ).then((_) {
          final tipoSalarios = colaboradorTipoSalario.value;
          expect(tipoSalarios.length, 0);
        });
        colaboradorGetTipoSalario();
      },
    );
  });

  group('Colaborador State _colaboradorGetTipoConta |', () {
    test('Deve consultar vários tipos de conta somente ativos', () {
      final tiposConta = [
        TipoConta(id: 1, descricao: 'conta1', ativo: true),
        TipoConta(id: 2, descricao: 'conta2', ativo: true),
        TipoConta(id: 3, descricao: 'conta3', ativo: false),
      ];
      when(
        () => tipoContaRepository.consultarVarios(),
      ).thenAnswer((_) async => tiposConta);
      final state = colaboradorConsultasState;
      expectLater(
        state.buffer(2),
        completion([
          isA<ColaboradorLoadingState>(),
          isA<ColaboradorSuccessState>(),
        ]),
      ).then((_) {
        final tiposConta = colaboradorTipoConta.value;
        expect(tiposConta.length, 2);
      });
      colaboradorGetTipoConta();
    });

    test('Não deve consultar vários tipos de conta com erro do repository', () {
      when(
        () => tipoContaRepository.consultarVarios(),
      ).thenThrow(TipoContaConsultarVariosError(''));
      final state = colaboradorConsultasState;
      expectLater(
        state.buffer(2),
        completion([
          isA<ColaboradorLoadingState>(),
          isA<ColaboradorFailureState>(),
        ]),
      ).then((_) {
        final tiposConta = colaboradorTipoConta.value;
        expect(tiposConta.length, 0);
      });
      colaboradorGetTipoConta();
    });
  });

  group('Colaborador State _colaboradorGetBanco |', () {
    test('Deve consultar vários bancos somente ativos', () {
      final bancos = [
        Banco(id: '1', nome: 'banco1', ativo: true),
        Banco(id: '2', nome: 'banco2', ativo: true),
        Banco(id: '3', nome: 'banco3', ativo: false),
      ];
      when(
        () => bancoRepository.consultarVarios(),
      ).thenAnswer((_) async => bancos);
      final state = colaboradorConsultasState;
      expectLater(
        state.buffer(2),
        completion([
          isA<ColaboradorLoadingState>(),
          isA<ColaboradorSuccessState>(),
        ]),
      ).then((_) {
        final bancos = colaboradorBanco.value;
        expect(bancos.length, 2);
      });
      colaboradorGetBanco();
    });

    test('Não deve consultar vários bancos com erro do repository', () {
      when(
        () => bancoRepository.consultarVarios(),
      ).thenThrow(ConsultarVariosBancoError(''));
      final state = colaboradorConsultasState;
      expectLater(
        state.buffer(2),
        completion([
          isA<ColaboradorLoadingState>(),
          isA<ColaboradorFailureState>(),
        ]),
      ).then((_) {
        final bancos = colaboradorBanco.value;
        expect(bancos.length, 0);
      });
      colaboradorGetBanco();
    });
  });

  group('Colaborador State _colaboradorGetTipoContrato |', () {
    test('Deve consultar vários tipos de contrato somente ativos', () {
      final tiposContrato = [
        TipoContrato(id: 1, descricao: 'contrato1', ativo: true),
        TipoContrato(id: 2, descricao: 'contrato2', ativo: true),
        TipoContrato(id: 3, descricao: 'contrato3', ativo: false),
      ];
      when(
        () => tipoContratoRepository.consultarVarios(),
      ).thenAnswer((_) async => tiposContrato);
      final state = colaboradorConsultasState;
      expectLater(
        state.buffer(2),
        completion([
          isA<ColaboradorLoadingState>(),
          isA<ColaboradorSuccessState>(),
        ]),
      ).then((_) {
        final tiposContrato = colaboradorTipoContrato.value;
        expect(tiposContrato.length, 2);
      });
      colaboradorGetTipoContrato();
    });

    test(
      'Não deve consultar vários tipos de contrato com erro no repository',
      () {
        when(
          () => tipoContratoRepository.consultarVarios(),
        ).thenThrow(TipoContratoConsultarVariosError(''));
        final state = colaboradorConsultasState;
        expectLater(
          state.buffer(2),
          completion([
            isA<ColaboradorLoadingState>(),
            isA<ColaboradorFailureState>(),
          ]),
        ).then((_) {
          final tiposContrato = colaboradorTipoContrato.value;
          expect(tiposContrato.length, 0);
        });
        colaboradorGetTipoContrato();
      },
    );
  });
}
