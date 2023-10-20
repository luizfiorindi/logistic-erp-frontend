import 'dart:convert';

import 'package:autlog_erp_front/app/auth/data/auth_repository.dart';
import 'package:autlog_erp_front/app/auth/data/auth_repository_api.dart';
import 'package:autlog_erp_front/app/auth/data/models/auth_user.dart';
import 'package:autlog_erp_front/app/auth/data/models/user_access.dart';
import 'package:autlog_erp_front/app/auth/domain/entities/altera_senha.dart';
import 'package:autlog_erp_front/app/auth/domain/entities/login.dart';
import 'package:autlog_erp_front/app/auth/domain/entities/recupera_senha.dart';
import 'package:autlog_erp_front/app/auth/domain/errors/auth_errors.dart';
import 'package:autlog_erp_front/app/services/errors/http_errors.dart';
import 'package:autlog_erp_front/app/services/http_output.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockHttpService extends Mock implements HttpService {}

void main() {
  late HttpService httpService;
  late AuthRepository repository;
  group('Auth Repository getAcessos |', () {
    setUp(() {
      final acessos = {
        'cALTERA_AGENDAMENTO_PA': '1',
        'cALTERA_COBERTURA_PA': '1',
        'cALTERA_DADOS_RASTREAMENTO_PA': '1',
        'cALTERA_DATA_PRODUCAO_PA': '1',
        'cALTERA_MEDIDAS_PA': '1',
        'cALTERA_SCORE_CARD_PA': '1',
        'cATENDIMENTO_PA': '1',
        'cCADASTROPRAZO_PA': '1',
        'cCADASTRO_CEP_PA': '1',
        'cCADASTRO_MATERIAL_PA': '1',
        'cCADASTRO_OCORRENCIA_PA': '1',
        'cCADASTRO_TRANSP_PA': '1',
        'cCOMERCIAL_PA': '1',
        'cCOMPRAS_PA': '1',
        'cCOORDENADOR_ATENDIMENTO_PA': '1',
        'cCOORDENADOR_OPERACIONAL_PA': '1',
        'cDIRETORIA_PA': '1',
        'cEMITE_NF_PA': '1',
        'cEXCLUI_NF_EMBARQUE_PA': '1',
        'cFINALIZACAO_CHECK_LIST_PA': '1',
        'cFINANCEIRO_PA': '1',
        'cFISCAL_PA': '1',
        'cGESTAO_DE_PARCEIROS_PA': '1',
        'cIMPORTA_COMPROVANTE_PA': '1',
        'cIMPORTA_PLANILHA_CUSTO_RODO_PA': '1',
        'cIMPRIME_ETIQUETA_VOLUME_PA': '1',
        'cMENU_ATENDIMENTO_PA': '1',
        'cMENU_CADASTRO_PA': '1',
        'cMENU_EMBARQUE_PA': '1',
        'cMENU_EXPEDICAO_PA': '1',
        'cMENU_FERRAMENTAS_PA': '1',
        'cMENU_FINANCEIRO_PA': '1',
        'cMENU_FISCAL_PA': '1',
        'cMENU_GESTAO_DE_PARCEIROS_PA': '1',
        'cMENU_INVENTARIO_PA': '1',
        'cMENU_OM_PA': '1',
        'cMENU_OPERACIONAL_PA': '1',
        'cMENU_OS_PA': '1',
        'cMENU_PORTARIA_PA': '1',
        'cMENU_PROJETO_TI_PA': '1',
        'cMENU_QUALIDADE_PA': '1',
        'cMENU_RECEBIMENTO_PA': '1',
        'cMENU_RELATORIOS_PA': '1',
        'cMENU_RH_PA': '1',
        'cMENU_TI_PA': '1',
        'cMENU_TRANSPORTE_PA': '1',
        'cOPERACIONAL_PA': '1',
        'cPERMISSAO_CHECK_LIST_PA': '1',
        'cPERMISSAO_FATURAMENTO_NF_PA': '1',
        'cPERMISSAO_INVENTARIO_PA': '1',
        'cPERMISSAO_NF_ENTRADA_PA': '1',
        'cPERMISSAO_OPERACIONAL_PA': '1',
        'cPERMITE_INCLUIR_GUIA_PA': '1',
        'cPORTARIA_PA': '1',
        'cQUALIDADE_PA': '1',
        'cRECEPCAO_PA': '1',
        'cRH_PA': '1',
        'cSENHA_CADASTRO_PA': '1',
        'cSENHA_COBERTURA_PA': '1',
        'cSENHA_OPERACIONAL_PA': '1',
        'cTI_PA': '1',
        'cTRANSPORTE_PA': '1',
        'cVALOR_CLIENTE_PLANEJAMENTO_PA': '1',
        'nCOD_PONTO_PADRAO_US': null
      };
      httpService = MockHttpService();
      const url = 'usuario_acessos';
      final data200 = jsonEncode({"id_usuario": "user.test"});
      final header = {"Authorization": 'Bearer 1234'};
      final output200 = HttpOutput(data: {"acessos": acessos}, statusCode: 200);
      final data400 = jsonEncode({"id_usuario": "user.invalido"});
      final output400 = HttpOutput(data: {"msg": ''}, statusCode: 400);
      final data500 = jsonEncode({"id_usuario": "user.invalido2"});
      when(() => httpService.post(url, data200, header))
          .thenAnswer((_) async => output200);
      when(() => httpService.post(url, data400, header))
          .thenAnswer((_) async => output400);
      repository = AuthRepositoryAPI(httpService);
      when(() => httpService.post(url, data500, header))
          .thenThrow(RequestError());
    });

    test('Deve executar o método getAcessos para status code 200', () {
      expect(repository.getAcessos('user.test', '1234'),
          completion(isA<UserAccess>()));
    });

    test('Deve executar o método getAcessos e lançar erro para statuscode 400',
        () {
      expect(repository.getAcessos('user.invalido', '1234'),
          throwsA(isA<LoginError>()));
    });

    test(
        'Deve executar o método getAcessos e lançar erro para erro de servidor (500)',
        () {
      expect(repository.getAcessos('user.invalido2', '1234'),
          throwsA(isA<LoginError>()));
    });
  });

  group('Auth Repository getLogin |', () {
    final login200 = Login(
        idUsuario: 'user.test',
        senha: '1234',
        id: 1,
        accessToken: '',
        refreshToken: '');
    final login400 = Login(
        idUsuario: 'user.invalido',
        senha: '',
        id: 2,
        accessToken: '',
        refreshToken: '');
    final login500 = Login.empty();
    setUp(() {
      httpService = MockHttpService();
      const url = 'login';
      final output200 = HttpOutput(
          data: {"access_token": "1234", "refresh_token": "4321"},
          statusCode: 200);
      final output400 = HttpOutput(data: {"msg": ''}, statusCode: 400);
      when(() => httpService.post(url, login200.toJson(), null))
          .thenAnswer((_) async => output200);
      when(() => httpService.post(url, login400.toJson(), null))
          .thenAnswer((_) async => output400);
      when(() => httpService.post(url, login500.toJson(), null))
          .thenThrow(RequestError());
      repository = AuthRepositoryAPI(httpService);
    });

    test('Deve executar o método getLogin para statuscode 200', () {
      expect(repository.getLogin(login200), completion(isA<AuthUser>()));
    });

    test('Deve executar o método getLogin e lançar erro para statuscode 400',
        () {
      expect(repository.getLogin(login400), throwsA(isA<LoginError>()));
    });

    test(
        'Deve executar o método getLogin e lançar erro para erro de servidor (500)',
        () {
      expect(repository.getLogin(login500), throwsA(isA<LoginError>()));
    });
  });

  group('Auth Repository alterarSenha |', () {
    final data200 = AlteraSenha(
        id: 1,
        idUsuario: 'user.test',
        senha: '123',
        novaSenha: '432',
        rdNovaSenha: '567');
    final data400 = AlteraSenha(
        id: 2,
        idUsuario: 'user.invalido',
        senha: '',
        novaSenha: '',
        rdNovaSenha: '');
    final data500 = AlteraSenha.empty();
    setUp(() {
      httpService = MockHttpService();
      const url = 'altera_senha';
      final output200 = HttpOutput(data: {}, statusCode: 200);
      final output400 = HttpOutput(data: {"msg": ''}, statusCode: 400);
      when(() => httpService.post(url, data200.toJson(), null))
          .thenAnswer((_) async => output200);
      when(() => httpService.post(url, data400.toJson(), null))
          .thenAnswer((_) async => output400);
      repository = AuthRepositoryAPI(httpService);
      when(() => httpService.post(url, data500.toJson(), null))
          .thenThrow(RequestError());
    });

    test('Deve executar o método alterarSenha para statuscode 200', () {
      expect(repository.alterarSenha(data200), completion(isA<void>()));
    });

    test(
        'Deve executar o método alterarSenha e lançar erro para statuscode 400',
        () {
      expect(
          repository.alterarSenha(data400), throwsA(isA<AlteraSenhaError>()));
    });

    test(
        'Deve executar o método alterarSenha e lançar erro para erro de servidor (500)',
        () {
      expect(
          repository.alterarSenha(data500), throwsA(isA<AlteraSenhaError>()));
    });
  });

  group('Auth Repository atualizaToken |', () {
    setUp(() {
      httpService = MockHttpService();
      const url = 'refresh_access';
      final header200 = {'Authorization': 'Bearer 123'};
      final header400 = {'Authorization': 'Bearer 432'};
      final header500 = {'Authorization': 'Bearer 555'};
      final output200 = HttpOutput(
          data: {"access_token": "", "refresh_token": ""}, statusCode: 200);
      final output400 = HttpOutput(data: {"msg": ''}, statusCode: 400);
      when(() => httpService.post(url, {}, header200))
          .thenAnswer((_) async => output200);
      when(() => httpService.post(url, {}, header400))
          .thenAnswer((_) async => output400);
      when(() => httpService.post(url, {}, header500))
          .thenThrow(RequestError(message: 'Erro 234'));
      repository = AuthRepositoryAPI(httpService);
    });

    test('Deve excutar o método atualizaToken para statuscode 200', () {
      final data200 =
          AuthUser(usuario: 'user.test', accessToken: '', refreshToken: '123');
      expect(repository.atualizaToken(data200), completion(isA<AuthUser>()));
    });

    test(
        'Deve executar o método atualizaToken e lançar erro para statuscode 400',
        () {
      final data400 = AuthUser(
          usuario: 'user.invalid', accessToken: '', refreshToken: '432');
      expect(repository.atualizaToken(data400),
          throwsA(isA<AtualizaTokenError>()));
    });

    test(
        'Deve executar o método atualizaToken e lançar erro para erro de servidor (500)',
        () {
      final data500 = AuthUser(
          usuario: 'user.invalid2', accessToken: '', refreshToken: '555');
      expect(repository.atualizaToken(data500),
          throwsA(isA<AtualizaTokenError>()));
    });
  });

  group('Auth Repository solicitaTokenSenha |', () {
    setUp(() {
      httpService = MockHttpService();
      const url = 'recupera_senha_token';
      final data200 = {"id_usuario": "user.test"};
      final data400 = {"id_usuario": "user.invalido"};
      final data500 = {"id_usuario": "user.invalido2"};
      final output200 = HttpOutput(data: {"msg": ''}, statusCode: 200);
      final output400 = HttpOutput(data: {"msg": ''}, statusCode: 400);
      when(() => httpService.post(url, data200, null))
          .thenAnswer((_) async => output200);
      when(() => httpService.post(url, data400, null))
          .thenAnswer((_) async => output400);
      when(() => httpService.post(url, data500, null))
          .thenThrow(RequestError());
      repository = AuthRepositoryAPI(httpService);
    });

    test('Deve executar o método solicitaTokenSenha para statuscode 200', () {
      final rSenha = RecuperaSenha.empty();
      rSenha.setIdUsuario('user.test');
      expect(repository.solicitaTokenSenha(rSenha), completion(isA<String>()));
    });

    test(
        'Deve executar o método solicitaTokenSenha e lançar erro para statuscode 400',
        () {
      final rSenha = RecuperaSenha.empty();
      rSenha.setIdUsuario('user.invalido');
      expect(repository.solicitaTokenSenha(rSenha),
          throwsA(isA<SolicitaTokenSenhaError>()));
    });

    test(
        'Deve executar o método solicitaTokenSenha e lançar erro para erro de servidor (500)',
        () {
      final rSenha = RecuperaSenha.empty();
      rSenha.setIdUsuario('user.invalido2');
      expect(repository.solicitaTokenSenha(rSenha),
          throwsA(isA<SolicitaTokenSenhaError>()));
    });
  });

  group('Auth Repository alteraSenhaToken |', () {
    setUp(() {
      httpService = MockHttpService();
      repository = AuthRepositoryAPI(httpService);
    });

    test('Deve executar o método alteraSenhaToken para statuscode 200', () {
      const url1 = "valida_token_senha";
      const url2 = "altera_senha_token";
      final output1 = HttpOutput(data: {"msg": ""}, statusCode: 200);
      final output2 = HttpOutput(data: {"msg": ""}, statusCode: 200);
      when(() => httpService.post(url1, any(), null))
          .thenAnswer((_) async => output1);
      when(() => httpService.post(url2, any(), null))
          .thenAnswer((_) async => output2);
      final rSenha = RecuperaSenha.empty();
      expect(repository.alteraSenhaToken(rSenha), completion(isA<void>()));
    });

    test(
        'Deve executar o método alteraSenhaToken e lançar erro para status code 400',
        () {
      const url1 = "valida_token_senha";
      const url2 = "altera_senha_token";
      final output1 = HttpOutput(data: {"msg": ""}, statusCode: 400);
      final output2 = HttpOutput(data: {"msg": ""}, statusCode: 200);
      when(() => httpService.post(url1, any(), null))
          .thenAnswer((_) async => output1);
      when(() => httpService.post(url2, any(), null))
          .thenAnswer((_) async => output2);
      final rSenha = RecuperaSenha.empty();
      expect(repository.alteraSenhaToken(rSenha),
          throwsA(isA<AlteraSenhaTokenError>()));
    });

    test(
        'Deve executar o método alteraSenhaToken e lançar erro para status code 400 parte 2',
        () {
      const url1 = "valida_token_senha";
      const url2 = "altera_senha_token";
      final output1 = HttpOutput(data: {"msg": ""}, statusCode: 200);
      final output2 = HttpOutput(data: {"msg": ""}, statusCode: 400);
      when(() => httpService.post(url1, any(), null))
          .thenAnswer((_) async => output1);
      when(() => httpService.post(url2, any(), null))
          .thenAnswer((_) async => output2);
      final rSenha = RecuperaSenha.empty();
      expect(repository.alteraSenhaToken(rSenha),
          throwsA(isA<AlteraSenhaTokenError>()));
    });

    test(
        'Deve executar o método alteraSenhaToken e lançar erro para erro de servidor (500)',
        () {
      const url1 = "valida_token_senha";
      const url2 = "altera_senha_token";
      when(() => httpService.post(url1, any(), null)).thenThrow(RequestError());
      when(() => httpService.post(url2, any(), null)).thenThrow(RequestError());
      final rSenha = RecuperaSenha.empty();
      expect(repository.alteraSenhaToken(rSenha),
          throwsA(isA<AlteraSenhaTokenError>()));
    });
  });
}
