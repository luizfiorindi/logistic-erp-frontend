import 'package:autlog_erp_front/app/ti/domain/entities/perfil_acessos.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final json = {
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
    "cVALOR_CLIENTE_PLANEJAMENTO_PA": "1"
  };

  test('Deve gerar um novo perfil acessos default e alterar uma propriedade',
      () {
    final novoPerfilAcessos = PerfilAcessos();
    novoPerfilAcessos.alteraAgendamento = true;
    expect(novoPerfilAcessos.menuTi, false);
    expect(novoPerfilAcessos.alteraAgendamento, true);
  });

  test('Deve gerar um novo perfil acessos e exportar para json', () {
    final novoPerfilAcessos = PerfilAcessos();
    novoPerfilAcessos.alteraAgendamento = true;
    final perfilJson = novoPerfilAcessos.toJson();
    expect(perfilJson['cALTERA_AGENDAMENTO_PA'], '1');
    expect(perfilJson['cTI_PA'], '0');
  });

  test('Deve gerar um novo perfil acessos de um json', () {
    final fromJson = PerfilAcessos.fromJson(json);
    expect(fromJson.menuTi, true);
    expect(fromJson.ti, true);
  });
}
