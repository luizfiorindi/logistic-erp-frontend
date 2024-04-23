import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/entities/colaborador.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Deve criar um colaborador validado', () {
    final colaborador = Colaborador(
        id: 1,
        nome: 'teste',
        cpf: '53551000077',
        cnpjPJ: '42829237000120',
        rg: '12345',
        dataNascimento: '1980-10-11',
        dataIniFerias: '2024-10-12',
        dataFimFerias: '2025-01-13',
        chavePix: 'sdlaksjdlakjs');
    expect(colaborador.cpf.validator(), null);
    expect(colaborador.nome.validator(), null);
    expect(colaborador.cnpjPJ.validator(), null);
    expect(colaborador.rg.validator(), null);
    expect(colaborador.dataNascimento.validator(), null);
    expect(colaborador.dataIniFerias.validator(), null);
    expect(colaborador.dataFimFerias.validator(), null);
    expect(colaborador.chavePix.validator(), null);
  });

  test(
    'Deve criar um colaborador e validar os dados retornados das propriedades',
    () {
      final colaborador = Colaborador(
        id: 1,
        nome: 'teste',
        cpf: '53551000077',
        cnpjPJ: '42829237000120',
        rg: '12345',
        dataNascimento: '1980-10-11',
        dataIniFerias: '2024-10-12',
        dataFimFerias: '2025-01-13',
        adiantamento: true,
        agencia: 123,
        chavePix: 'djdh@ddk',
        conta: 111,
        contaPJ: true,
        digAgencia: 1,
        digConta: 0,
        idBanco: 1,
        idGenero: 1,
        idStatus: 1,
        idTipoConta: 1,
        idTipoContrato: 1,
        idTipoSalario: 1,
      );
      expect(colaborador.id, 1);
      expect(colaborador.nome.toString(), 'TESTE');
      expect(colaborador.cpf.toString(), '53551000077');
      expect(colaborador.cnpjPJ.toString(), '42829237000120');
      expect(colaborador.rg.toString(), '12345');
      expect(colaborador.dataNascimento.toString(), '1980-10-11');
      expect(colaborador.dataNascimento.value, DateTime(1980, 10, 11));
      expect(colaborador.dataIniFerias.toString(), '2024-10-12');
      expect(colaborador.dataIniFerias.value, DateTime(2024, 10, 12));
      expect(colaborador.dataFimFerias.toString(), '2025-01-13');
      expect(colaborador.dataFimFerias.value, DateTime(2025, 1, 13));
      expect(colaborador.adiantamento, true);
      expect(colaborador.agencia, 123);
      expect(colaborador.chavePix.toString(), 'djdh@ddk');
      expect(colaborador.conta, 111);
      expect(colaborador.contaPJ, true);
      expect(colaborador.digAgencia, 1);
      expect(colaborador.digConta, 0);
      expect(colaborador.idBanco, 1);
      expect(colaborador.idGenero, 1);
      expect(colaborador.idStatus, 1);
      expect(colaborador.idTipoConta, 1);
      expect(colaborador.idTipoContrato, 1);
      expect(colaborador.idTipoSalario, 1);
    },
  );

  test('Não deve criar um colaborador com dados inválidos', () {
    final colaborador = Colaborador(
      id: 1,
      nome: '',
      cpf: '5355100007',
      cnpjPJ: '4282937000120',
      rg: '1234567890123456789',
      dataNascimento: '1980',
      dataIniFerias: '2024',
      dataFimFerias: '2025',
      chavePix:
          'sdlaksjdlakjskdjasçkldjsdkljasdkljdkjasdkjasçkdljasçkdjaskdjaskdjassakjdçalksjdçlakjdalkjdakjdaçlkjdaskldj',
    );
    final colaborador2 = Colaborador(
      id: 1,
      nome:
          'sadlkjsdlkjaslkdjalskjdlkasjdkaljdlkjdksjdkjdkjdkdjalksjdakjdkjdlkajdlkajdkjdaslkjdsadldkjldkjlskajdksjdsaljdldj',
      cpf: '',
    );
    expect(colaborador.cpf.validator(), isA<String>());
    expect(colaborador.cnpjPJ.validator(), isA<String>());
    expect(colaborador.rg.validator(), isA<String>());
    expect(colaborador.dataNascimento.validator(), isA<String>());
    expect(colaborador.dataIniFerias.validator(), isA<String>());
    expect(colaborador.dataFimFerias.validator(), isA<String>());
    expect(colaborador.chavePix.validator(), isA<String>());
    expect(colaborador.nome.validator(), 'Nome é obrigatório');
    expect(
        colaborador2.nome.validator(), 'Nome só pode ter até 100 caracteres');
  });

  test('Deve criar um colaborador de um json', () {
    const json = {
      'id': 1,
      'nome': 'teste',
      'cpf': '53551000077',
      'cnpj_pj': '42829237000120',
      'rg': '12345',
      'data_nascimento': '1980-10-11',
      'data_ini_ferias': '2024-10-12',
      'data_fim_ferias': '2025-01-13',
      'adiantamento': true,
      'agencia': 123,
      'chave_pix': 'djdh@ddk',
      'conta': 111,
      'conta_pj': true,
      'digito_agencia': 1,
      'digito_conta': 0,
      'id_banco': 1,
      'id_genero': 1,
      'id_status': 1,
      'id_tipo_conta': 1,
      'id_tipo_contrato': 1,
      'id_tipo_salario': 1,
    };
    final colaborador = Colaborador.fromJson(json);
    expect(colaborador.id, 1);
    expect(colaborador.nome.toString(), 'TESTE');
    expect(colaborador.cpf.toString(), '53551000077');
    expect(colaborador.cnpjPJ.toString(), '42829237000120');
    expect(colaborador.rg.toString(), '12345');
    expect(colaborador.dataNascimento.toString(), '1980-10-11');
    expect(colaborador.dataNascimento.value, DateTime(1980, 10, 11));
    expect(colaborador.dataIniFerias.toString(), '2024-10-12');
    expect(colaborador.dataIniFerias.value, DateTime(2024, 10, 12));
    expect(colaborador.dataFimFerias.toString(), '2025-01-13');
    expect(colaborador.dataFimFerias.value, DateTime(2025, 1, 13));
    expect(colaborador.adiantamento, true);
    expect(colaborador.agencia, 123);
    expect(colaborador.chavePix.toString(), 'djdh@ddk');
    expect(colaborador.conta, 111);
    expect(colaborador.contaPJ, true);
    expect(colaborador.digAgencia, 1);
    expect(colaborador.digConta, 0);
    expect(colaborador.idBanco, 1);
    expect(colaborador.idGenero, 1);
    expect(colaborador.idStatus, 1);
    expect(colaborador.idTipoConta, 1);
    expect(colaborador.idTipoContrato, 1);
    expect(colaborador.idTipoSalario, 1);
  });

  test(
    'Deve criar um colaborador de um json somente com dados obrigatórios',
    () {
      const json = {
        'id': 1,
        'nome': 'teste',
        'cpf': '53551000077',
        'cnpj_pj': null,
        'rg': null,
        'data_nascimento': null,
        'data_ini_ferias': null,
        'data_fim_ferias': null,
        'adiantamento': null,
        'agencia': null,
        'chave_pix': null,
        'conta': null,
        'conta_pj': null,
        'digito_agencia': null,
        'digito_conta': null,
        'id_banco': null,
        'id_genero': null,
        'id_status': null,
        'id_tipo_conta': null,
        'id_tipo_contrato': null,
        'id_tipo_salario': null,
      };
      final colaborador = Colaborador.fromJson(json);
      expect(colaborador.id, 1);
      expect(colaborador.nome.toString(), 'TESTE');
      expect(colaborador.cpf.toString(), '53551000077');
    },
  );

  test('Não deve criar um colaborador de um json inválido', () {
    const json = {'id': 1, 'nome': 'teste'};
    final colaborador = Colaborador.fromJson(json);
    expect(colaborador.nome.toString(), '');
    expect(colaborador.id, -1);
    expect(colaborador.cpf.toString(), '');
  });

  test('Deve criar um colaborador para um json', () {
    final colaborador = Colaborador(
      id: 1,
      nome: 'teste',
      cpf: '53551000077',
      cnpjPJ: '42829237000120',
      rg: '12345',
      dataNascimento: '1980-10-11',
      dataIniFerias: '2024-10-12',
      dataFimFerias: '2025-01-13',
      adiantamento: true,
      agencia: 123,
      chavePix: 'djdh@ddk',
      conta: 111,
      contaPJ: true,
      digAgencia: 1,
      digConta: 0,
      idBanco: 1,
      idGenero: 1,
      idStatus: 1,
      idTipoConta: 1,
      idTipoContrato: 1,
      idTipoSalario: 1,
    );

    final json = colaborador.toJson();
    expect(json['id'], 1);
    expect(json['id_tipo_salario'], 1);
    expect(json['id_tipo_contrato'], 1);
    expect(json['id_tipo_conta'], 1);
    expect(json['id_status'], 1);
    expect(json['id_genero'], 1);
    expect(json['id_banco'], 1);
    expect(json['digito_conta'], 0);
    expect(json['digito_agencia'], 1);
    expect(json['conta_pj'], true);
    expect(json['conta'], 111);
    expect(json['chave_pix'], 'djdh@ddk');
    expect(json['agencia'], 123);
    expect(json['adiantamento'], true);
    expect(json['data_fim_ferias'], '2025-01-13');
    expect(json['data_ini_ferias'], '2024-10-12');
    expect(json['data_nascimento'], '1980-10-11');
    expect(json['rg'], '12345');
    expect(json['cnpj_pj'], '42829237000120');
    expect(json['cpf'], '53551000077');
    expect(json['nome'], 'TESTE');
  });

  test('Deve criar um colaborador para um json somente com dados obrigatórios',
      () {
    final colaborador = Colaborador(
      id: 1,
      nome: 'teste',
      cpf: '53551000077',
    );

    final json = colaborador.toJson();
    expect(json['id'], 1);
    expect(json['id_tipo_salario'], null);
    expect(json['id_tipo_contrato'], null);
    expect(json['id_tipo_conta'], null);
    expect(json['id_status'], null);
    expect(json['id_genero'], null);
    expect(json['id_banco'], null);
    expect(json['digito_conta'], null);
    expect(json['digito_agencia'], null);
    expect(json['conta_pj'], false);
    expect(json['conta'], null);
    expect(json['chave_pix'], null);
    expect(json['agencia'], null);
    expect(json['adiantamento'], false);
    expect(json['data_fim_ferias'], null);
    expect(json['data_ini_ferias'], null);
    expect(json['data_nascimento'], null);
    expect(json['rg'], null);
    expect(json['cnpj_pj'], null);
    expect(json['cpf'], '53551000077');
    expect(json['nome'], 'TESTE');
  });
}
