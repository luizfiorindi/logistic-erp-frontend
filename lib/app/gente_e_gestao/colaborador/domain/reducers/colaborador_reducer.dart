import 'dart:math';

import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/data/banco_repository.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/errors/banco_errors.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/data/colaborador_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/atoms/colaborador_atoms.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/errors/colaborador_errors.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/states/colaborador_states.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/data/genero_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/errors/genero_errors.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/data/status_colaborador_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/errors/status_colaborador_errors.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/data/tipo_conta_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/errors/tipo_conta_errors.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/data/tipo_contrato_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/errors/tipo_contrato_errors.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/data/tipo_salario_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/errors/tipo_salario_errors.dart';

class ColaboradorReducer extends Reducer {
  final ColaboradorRepository _repository;
  final GeneroRepository _generoRepository;
  final StatusColaboradorRepository _statusColaboradorRepository;
  final TipoSalarioRepository _tipoSalarioRepository;
  final TipoContaRepository _tipoContaRepository;
  final BancoRepository _bancoRepository;
  final TipoContratoRepository _tipoContratoRepository;

  ColaboradorReducer(
    this._repository,
    this._bancoRepository,
    this._generoRepository,
    this._statusColaboradorRepository,
    this._tipoContaRepository,
    this._tipoContratoRepository,
    this._tipoSalarioRepository,
  ) {
    on(() => [salvarColaborador], _salvarColaborador);
    on(() => [alterarColaborador], _alterarColaborador);
    on(() => [consultarColaborador], _consultarColaborador);
    on(() => [consultarVariosColaborador], _consultarVariosColaborador);
    on(() => [colaboradorGetGenero], _colaboradorGetGenero);
    on(() => [colaboradorGetStatus], _colaboradorGetStatus);
    on(() => [colaboradorGetTipoSalario], _colaboradorGetTipoSalario);
    on(() => [colaboradorGetTipoConta], _colaboradorGetTipoConta);
    on(() => [colaboradorGetBanco], _colaboradorGetBanco);
    on(() => [colaboradorGetTipoContrato], _colaboradorGetTipoContrato);
  }

  _salvarColaborador() async {
    colaboradorDetalhesState.value = ColaboradorLoadingState();
    final colaborador = salvarColaborador.value;
    try {
      await _repository.salvar(colaborador);
      colaboradorDetalhesState.value =
          ColaboradorSuccessState('Colaborador salvo com sucesso');
    } on ColaboradorSalvarError catch (e) {
      colaboradorDetalhesState.value = ColaboradorFailureState(e.toString());
    }
  }

  _alterarColaborador() async {
    colaboradorDetalhesState.value = ColaboradorLoadingState();
    final colaborador = alterarColaborador.value;
    try {
      await _repository.alterar(colaborador);
      colaboradorDetalhesState.value =
          ColaboradorSuccessState('Colaborador alterado com sucesso');
    } on ColaboradorAlterarError catch (e) {
      colaboradorDetalhesState.value = ColaboradorFailureState(e.toString());
    }
  }

  _consultarColaborador() async {
    colaboradorState.value = ColaboradorLoadingState();
    final id = consultarColaborador.value;
    try {
      final colaborador = await _repository.consultar(id);
      colaboradorState.value = ColaboradorConsultarSuccessState(colaborador);
      _setFiltros(
        colaborador.nome.toString(),
        colaborador.cpf.toString(),
        colaborador.idStatus,
      );
    } on ColaboradorConsultarError catch (e) {
      colaboradorState.value = ColaboradorFailureState(e.toString());
    }
  }

  _consultarVariosColaborador() async {
    colaboradorState.value = ColaboradorLoadingState();
    final (:nome, :cpf, :idStatus) = consultarVariosColaborador.value;
    try {
      final colaboradores = await _repository.consultarVarios(
        nome,
        cpf,
        idStatus,
      );
      colaboradorState.value =
          ColaboradorConsultarVariosSuccessState(colaboradores);
      _setFiltros(nome, cpf, idStatus);
    } on ColaboradorConsultarVariosError catch (e) {
      colaboradorState.value = ColaboradorFailureState(e.toString());
    }
  }

  _colaboradorGetGenero() async {
    colaboradorConsultasState.value = ColaboradorLoadingState();
    try {
      final generos = await _generoRepository.consultarVarios();
      generos.removeWhere((e) => e.ativo == false);
      colaboradorGenero.value = generos;
      colaboradorConsultasState.value = ColaboradorSuccessState('');
    } on GeneroConsultarVariosError catch (e) {
      colaboradorGenero.value = [];
      colaboradorConsultasState.value = ColaboradorFailureState(e.toString());
    }
  }

  _colaboradorGetStatus() async {
    colaboradorConsultasState.value = ColaboradorLoadingState();
    try {
      final status = await _statusColaboradorRepository.consultarVarios();
      status.removeWhere((e) => e.ativo == false);
      colaboradorStatus.value = status;
      colaboradorConsultasState.value = ColaboradorSuccessState('');
    } on StatusColaboradorConsultarVariosError catch (e) {
      colaboradorStatus.value = [];
      colaboradorConsultasState.value = ColaboradorFailureState(e.toString());
    }
  }

  _colaboradorGetTipoSalario() async {
    colaboradorConsultasState.value = ColaboradorLoadingState();
    try {
      final tipoSalarios = await _tipoSalarioRepository.consultarVarios();
      tipoSalarios.removeWhere((e) => e.ativo == false);
      colaboradorTipoSalario.value = tipoSalarios;
      colaboradorConsultasState.value = ColaboradorSuccessState('');
    } on TipoSalarioConsultarVariosError catch (e) {
      colaboradorTipoSalario.value = [];
      colaboradorConsultasState.value = ColaboradorFailureState(e.toString());
    }
  }

  _colaboradorGetTipoConta() async {
    colaboradorConsultasState.value = ColaboradorLoadingState();
    try {
      final tiposConta = await _tipoContaRepository.consultarVarios();
      tiposConta.removeWhere((e) => e.ativo == false);
      colaboradorTipoConta.value = tiposConta;
      colaboradorConsultasState.value = ColaboradorSuccessState('');
    } on TipoContaConsultarVariosError catch (e) {
      colaboradorTipoConta.value = [];
      colaboradorConsultasState.value = ColaboradorFailureState(e.toString());
    }
  }

  _colaboradorGetBanco() async {
    colaboradorConsultasState.value = ColaboradorLoadingState();
    try {
      final bancos = await _bancoRepository.consultarVarios();
      bancos.removeWhere((e) => e.ativo == false);
      colaboradorBanco.value = bancos;
      colaboradorConsultasState.value = ColaboradorSuccessState('');
    } on ConsultarVariosBancoError catch (e) {
      colaboradorBanco.value = [];
      colaboradorConsultasState.value = ColaboradorFailureState(e.toString());
    }
  }

  _colaboradorGetTipoContrato() async {
    colaboradorConsultasState.value = ColaboradorLoadingState();
    try {
      final tiposContrato = await _tipoContratoRepository.consultarVarios();
      tiposContrato.removeWhere((e) => e.ativo == false);
      colaboradorTipoContrato.value = tiposContrato;
      colaboradorConsultasState.value = ColaboradorSuccessState('');
    } on TipoContratoConsultarVariosError catch (e) {
      colaboradorTipoContrato.value = [];
      colaboradorConsultasState.value = ColaboradorFailureState(e.toString());
    }
  }

  void _setFiltros(String? nome, String? cpf, int? status) {
    filtroColaboradorNome.value = nome;
    filtroColaboradorCpf.value = cpf;
    filtroColaboradorStatus.value = status;
    keyColaboradorNome.value = Random().nextInt(1000);
    keyColaboradorCpf.value = Random().nextInt(1000);
  }

  @override
  void dispose() {
    colaboradorState.value = ColaboradorInitialState();
    colaboradorDetalhesState.value = ColaboradorInitialState();
    colaboradorConsultasState.value = ColaboradorInitialState();
    colaboradorGenero.value = [];
    colaboradorStatus.value = [];
    colaboradorTipoSalario.value = [];
    colaboradorTipoConta.value = [];
    colaboradorBanco.value = [];
    colaboradorTipoContrato.value = [];
    _setFiltros(null, null, null);
    super.dispose();
  }
}
