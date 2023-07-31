import 'package:autlog_erp_front/app/app_module.dart';
import 'package:autlog_erp_front/app/auth/auth_mudule.dart';
import 'package:autlog_erp_front/app/auth/data/auth_repository.dart';
import 'package:autlog_erp_front/app/auth/data/models/auth_user.dart';
import 'package:autlog_erp_front/app/auth/data/models/user_access.dart';
import 'package:autlog_erp_front/app/auth/domain/entities/login.dart';
import 'package:autlog_erp_front/app/auth/domain/errors/auth_errors.dart';
import 'package:autlog_erp_front/app/auth/domain/states/login_state.dart';
import 'package:autlog_erp_front/app/auth/domain/stores/auth_store.dart';
import 'package:autlog_erp_front/app/auth/domain/stores/login_store.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:modular_test/modular_test.dart';

class MockRepository extends Mock implements AuthRepository {}

const accessJson = {
  "CODIGO_US": "LUIZ.FIORINDI",
  "cALTERA_AGENDAMENTO_PA": "1",
  "cALTERA_COBERTURA_PA": "1",
  "cALTERA_DADOS_RASTREAMENTO_PA": "1",
  "cALTERA_DATA_PRODUCAO_PA": "1",
  "cALTERA_MEDIDAS_PA": "1",
  "cALTERA_SCORE_CARD_PA": "1",
  "cATENDIMENTO_PA": "0",
  "cCADASTROPRAZO_PA": "1",
  "cCADASTRO_CEP_PA": "1",
  "cCADASTRO_MATERIAL_PA": "1",
  "cCADASTRO_OCORRENCIA_PA": "1",
  "cCADASTRO_TRANSP_PA": "1",
  "cCOMERCIAL_PA": "0",
  "cCOMPRAS_PA": "0",
  "cCOORDENADOR_ATENDIMENTO_PA": "1",
  "cCOORDENADOR_OPERACIONAL_PA": "1",
  "cDIRETORIA_PA": "0",
  "cEMITE_NF_PA": "1",
  "cEXCLUI_NF_EMBARQUE_PA": "1",
  "cFINALIZACAO_CHECK_LIST_PA": "1",
  "cFINANCEIRO_PA": "1",
  "cFISCAL_PA": "0",
  "cGESTAO_DE_PARCEIROS_PA": "0",
  "cIMPORTA_COMPROVANTE_PA": "1",
  "cIMPORTA_PLANILHA_CUSTO_RODO_PA": "1",
  "cIMPRIME_ETIQUETA_VOLUME_PA": "1",
  "cMENU_ATENDIMENTO_PA": "1",
  "cMENU_CADASTRO_PA": "1",
  "cMENU_EMBARQUE_PA": "1",
  "cMENU_EXPEDICAO_PA": "1",
  "cMENU_FERRAMENTAS_PA": "1",
  "cMENU_FINANCEIRO_PA": "1",
  "cMENU_FISCAL_PA": "1",
  "cMENU_GESTAO_DE_PARCEIROS_PA": "1",
  "cMENU_INVENTARIO_PA": "1",
  "cMENU_OM_PA": "1",
  "cMENU_OPERACIONAL_PA": "1",
  "cMENU_OS_PA": "1",
  "cMENU_PORTARIA_PA": "1",
  "cMENU_PROJETO_TI_PA": "1",
  "cMENU_QUALIDADE_PA": "1",
  "cMENU_RECEBIMENTO_PA": "1",
  "cMENU_RELATORIOS_PA": "1",
  "cMENU_RH_PA": "1",
  "cMENU_TI_PA": "1",
  "cMENU_TRANSPORTE_PA": "1",
  "cOPERACIONAL_PA": "0",
  "cPERMISSAO_CHECK_LIST_PA": "1",
  "cPERMISSAO_FATURAMENTO_NF_PA": "1",
  "cPERMISSAO_INVENTARIO_PA": "1",
  "cPERMISSAO_NF_ENTRADA_PA": "1",
  "cPERMISSAO_OPERACIONAL_PA": "1",
  "cPERMITE_INCLUIR_GUIA_PA": "1",
  "cPORTARIA_PA": "0",
  "cQUALIDADE_PA": "0",
  "cRECEPCAO_PA": "0",
  "cRH_PA": "0",
  "cSENHA_CADASTRO_PA": "1",
  "cSENHA_COBERTURA_PA": "1",
  "cSENHA_OPERACIONAL_PA": "1",
  "cTI_PA": "1",
  "cTRANSPORTE_PA": "0",
  "cVALOR_CLIENTE_PLANEJAMENTO_PA": "1",
  "nCOD_PONTO_PADRAO_US": 2
};

void main() {
  final authRepositoryMock = MockRepository();

  final loginValid = Login(
      idUsuario: 'user.teste',
      senha: '1234',
      id: -1,
      accessToken: '',
      refreshToken: '');

  final loginInValid = Login(
      idUsuario: 'invalid.teste',
      senha: '0000',
      id: -1,
      accessToken: '',
      refreshToken: '');

  setUpAll(() {
    initModules([
      AppModule(),
      AuthModule(),
    ], replaceBinds: [
      Bind.factory<AuthRepository>((i) => authRepositoryMock),
    ]);
    when(
      () => authRepositoryMock.getLogin(loginValid),
    ).thenAnswer((_) async => AuthUser(
          usuario: 'user.teste',
          accessToken: 'djfhdgfhdj',
          refreshToken: 'jdjfuejdb',
        ));
    when(
      () => authRepositoryMock.getLogin(loginInValid),
    ).thenThrow(LoginError('Usuário e ou senha inválidos'));

    when(
      () => authRepositoryMock.getAcessos('user.teste', 'djfhdgfhdj'),
    ).thenAnswer((_) async => UserAccess.fromJson(accessJson));
  });

  test('Deve fazer o login com usuário válido', () async {
    LoginStore loginAuth = Modular.get<LoginStore>();
    AuthStore authStore = Modular.get<AuthStore>();
    await loginAuth.setLogin(loginValid);
    expect(loginAuth.state, isInstanceOf<LoginSuccess>());
    expect(authStore.user, isNotNull);
  });

  test('Não deve fazer um login com usuário inválido', () async {
    LoginStore loginAuth = Modular.get<LoginStore>();
    await loginAuth.setLogin(loginInValid);
    expect(loginAuth.state, isInstanceOf<LoginFailure>());
  });
}
