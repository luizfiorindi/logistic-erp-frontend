import 'package:autlog_erp_front/app/gente_e_gestao/value_objects/chave_pix_colaborador.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/value_objects/data_colaborador.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/value_objects/nome_colaborador.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/value_objects/rg_colaborador.dart';
import 'package:autlog_erp_front/app/value_objects/cnpj.dart';
import 'package:autlog_erp_front/app/value_objects/cpf.dart';

class Colaborador {
  int _id;
  NomeColaborador _nome;
  CPF _cpf;
  RGColaborador _rg;
  int? _idGenero;
  DataColaborador _dataNascimento;
  int? _idStatus;
  int? _idTipoSalario;
  int? _agencia;
  int? _digAgencia;
  int? _conta;
  int? _digConta;
  int? _idTipoConta;
  int? _idBanco;
  bool _adiantamento;
  int? _idTipoContrato;
  bool _contaPJ;
  CNPJ _cnpjPJ;
  ChavePixColaborador _chavePix;
  DataColaborador _dataIniFerias;
  DataColaborador _dataFimFerias;

  Colaborador({
    required int id,
    required String nome,
    required String cpf,
    String? rg,
    int? idGenero,
    String? dataNascimento,
    int? idStatus,
    int? idTipoSalario,
    int? agencia,
    int? digAgencia,
    int? conta,
    int? digConta,
    int? idTipoConta,
    int? idBanco,
    bool? adiantamento,
    int? idTipoContrato,
    bool? contaPJ,
    String? cnpjPJ,
    String? chavePix,
    String? dataIniFerias,
    String? dataFimFerias,
  })  : _id = id,
        _nome = NomeColaborador(nome),
        _cpf = CPF(cpf),
        _rg = RGColaborador(rg ?? ''),
        _idGenero = idGenero,
        _dataNascimento = DataColaborador(dataNascimento ?? ''),
        _idStatus = idStatus,
        _idTipoSalario = idTipoSalario,
        _agencia = agencia,
        _digAgencia = digAgencia,
        _conta = conta,
        _digConta = digConta,
        _idTipoConta = idTipoConta,
        _idBanco = idBanco,
        _adiantamento = adiantamento ?? false,
        _idTipoContrato = idTipoContrato,
        _contaPJ = contaPJ ?? false,
        _cnpjPJ = CNPJ(cnpjPJ ?? ''),
        _chavePix = ChavePixColaborador(chavePix ?? ''),
        _dataIniFerias = DataColaborador(dataIniFerias ?? ''),
        _dataFimFerias = DataColaborador(dataFimFerias ?? '');

  factory Colaborador.empty() {
    return Colaborador(
      id: -1,
      nome: '',
      cpf: '',
    );
  }

  factory Colaborador.fromJson(Map<String, dynamic> json) {
    if (json
        case {
          'id': int id,
          'nome': String nome,
          'cpf': String cpf,
          'cnpj_pj': String? cnpjPj,
          'rg': String? rg,
          'data_nascimento': String? dataNascimento,
          'data_ini_ferias': String? dataIniFerias,
          'data_fim_ferias': String? dataFimFerias,
          'adiantamento': bool? adiantamento,
          'agencia': int? agencia,
          'chave_pix': String? chavePix,
          'conta': int? conta,
          'conta_pj': bool? contaPJ,
          'digito_agencia': int? digAgencia,
          'digito_conta': int? digConta,
          'id_banco': int? idBanco,
          'id_genero': int? idGenero,
          'id_status': int? idStatus,
          'id_tipo_conta': int? idTipoConta,
          'id_tipo_contrato': int? idTipoContrato,
          'id_tipo_salario': int? idTipoSalario,
        }) {
      return Colaborador(
          id: id,
          nome: nome,
          cpf: cpf,
          adiantamento: adiantamento,
          agencia: agencia,
          chavePix: chavePix,
          cnpjPJ: cnpjPj,
          conta: conta,
          contaPJ: contaPJ,
          dataFimFerias: dataFimFerias,
          dataIniFerias: dataIniFerias,
          dataNascimento: dataNascimento,
          digAgencia: digAgencia,
          digConta: digConta,
          idBanco: idBanco,
          idGenero: idGenero,
          idStatus: idStatus,
          idTipoConta: idTipoConta,
          idTipoContrato: idTipoContrato,
          idTipoSalario: idTipoSalario,
          rg: rg);
    } else {
      return Colaborador.empty();
    }
  }

  int get id => _id;

  NomeColaborador get nome => _nome;
  void setNome(String? value) => _nome = NomeColaborador(value ?? '');

  CPF get cpf => _cpf;
  void setCpf(String? value) => _cpf = CPF(value ?? '');

  RGColaborador get rg => _rg;
  void setRg(String? value) => _rg = RGColaborador(value ?? '');

  int? get idGenero => _idGenero;
  void setIdGenero(int? value) => _idGenero = value;

  DataColaborador get dataNascimento => _dataNascimento;
  void setDataNascimento(String? value) =>
      _dataNascimento = DataColaborador(value ?? '');

  int? get idStatus => _idStatus;
  void setIdStatus(int? value) => _idStatus = value;

  int? get idTipoSalario => _idTipoSalario;
  void setIdTipoSalario(int? value) => _idTipoSalario = value;

  int? get agencia => _agencia;
  void setAgencia(int? value) => _agencia = value;

  int? get digAgencia => _digAgencia;
  void setDigAgencia(int? value) => _digAgencia = value;

  int? get conta => _conta;
  void setConta(int? value) => _conta = value;

  int? get digConta => _digConta;
  void setDigConta(int? value) => _digConta = value;

  int? get idTipoConta => _idTipoConta;
  void setIdTipoConta(int? value) => _idTipoConta = value;

  int? get idBanco => _idBanco;
  void setIdBanco(int? value) => _idBanco = value;

  bool get adiantamento => _adiantamento;
  void setAdiantamento(bool? value) => _adiantamento = value ?? false;

  int? get idTipoContrato => _idTipoContrato;
  void setIdTipoContrato(int? value) => _idTipoContrato = value;

  bool get contaPJ => _contaPJ;
  void setContaPJ(bool? value) => _contaPJ = value ?? false;

  CNPJ get cnpjPJ => _cnpjPJ;
  void setCnpjPJ(String? value) => _cnpjPJ = CNPJ(value ?? '');

  ChavePixColaborador get chavePix => _chavePix;
  void setChavePix(String? value) =>
      _chavePix = ChavePixColaborador(value ?? '');

  DataColaborador get dataIniFerias => _dataIniFerias;
  void setDataIniFerias(String? value) =>
      _dataIniFerias = DataColaborador(value ?? '');

  DataColaborador get dataFimFerias => _dataFimFerias;
  void setDataFimFerias(String? value) =>
      _dataFimFerias = DataColaborador(value ?? '');

  Map<String, dynamic> toJson() {
    return {
      'id': _id,
      'nome': _nome.toString(),
      'cpf': _cpf.toString(),
      'cnpj_pj': _cnpjPJ.toString().isEmpty ? null : _cnpjPJ.toString(),
      'rg': _rg.toString().isEmpty ? null : _rg.toString(),
      'data_nascimento':
          _dataNascimento.value?.toIso8601String().substring(0, 10),
      'data_ini_ferias':
          _dataIniFerias.value?.toIso8601String().substring(0, 10),
      'data_fim_ferias':
          _dataFimFerias.value?.toIso8601String().substring(0, 10),
      'adiantamento': _adiantamento,
      'agencia': _agencia,
      'chave_pix': _chavePix.toString().isEmpty ? null : _chavePix.toString(),
      'conta': _conta,
      'conta_pj': _contaPJ,
      'digito_agencia': _digAgencia,
      'digito_conta': _digConta,
      'id_banco': _idBanco,
      'id_genero': _idGenero,
      'id_status': _idStatus,
      'id_tipo_conta': _idTipoConta,
      'id_tipo_contrato': _idTipoContrato,
      'id_tipo_salario': _idTipoSalario,
    };
  }
}
