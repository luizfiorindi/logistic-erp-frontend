class PerfilAcessos {
  PerfilAcessos();

  bool alteraAgendamento = false;
  bool alteraCobertura = false;
  bool alteraDadosRastreamento = false;
  bool alteraDataProducao = false;
  bool alteraMedidas = false;
  bool alteraScoreCard = false;
  bool atendimento = false;
  bool cadastroPrazo = false;
  bool cadastroCep = false;
  bool cadastroMaterial = false;
  bool cadastroOcorrencia = false;
  bool cadastroTransp = false;
  bool comercial = false;
  bool compras = false;
  bool coordenadorAtendimento = false;
  bool coordenadorOperacional = false;
  bool diretoria = false;
  bool emiteNf = false;
  bool excluiNfEmbarque = false;
  bool finalizacaoCheckList = false;
  bool financeiro = false;
  bool fiscal = false;
  bool gestaoDeParceiros = false;
  bool importaComprovante = false;
  bool importaPlanilhaCustoRodo = false;
  bool imprimeEtiquetaVolume = false;
  bool menuAtendimento = false;
  bool menuCadastro = false;
  bool menuEmbarque = false;
  bool menuExpedicao = false;
  bool menuFerramentas = false;
  bool menuFinanceiro = false;
  bool menuFiscal = false;
  bool menuGestaoDeParceiros = false;
  bool menuInventario = false;
  bool menuOm = false;
  bool menuOperacional = false;
  bool menuOs = false;
  bool menuPortaria = false;
  bool menuProjetoTi = false;
  bool menuQualidade = false;
  bool menuRecebimento = false;
  bool menuRelatorios = false;
  bool menuRh = false;
  bool menuTi = false;
  bool menuTransporte = false;
  bool operacional = false;
  bool permissaoCheckList = false;
  bool permissaoFaturamentoNf = false;
  bool permissaoInventario = false;
  bool permissaoNfEntrada = false;
  bool permissaoOperacional = false;
  bool permiteIncluirGuia = false;
  bool portaria = false;
  bool qualidade = false;
  bool recepcao = false;
  bool rh = false;
  bool senhaCadastro = false;
  bool senhaCobertura = false;
  bool senhaOperacional = false;
  bool ti = false;
  bool transporte = false;
  bool valorClientePlanejamento = false;

  factory PerfilAcessos.fromJson(Map<String, dynamic> json) {
    final novoPerfil = PerfilAcessos();
    novoPerfil.alteraAgendamento = json['cALTERA_AGENDAMENTO_PA'] == '1';
    novoPerfil.alteraCobertura = json['cALTERA_COBERTURA_PA'] == '1';
    novoPerfil.alteraDadosRastreamento =
        json['cALTERA_DADOS_RASTREAMENTO_PA'] == '1';
    novoPerfil.alteraDataProducao = json['cALTERA_DATA_PRODUCAO_PA'] == '1';
    novoPerfil.alteraMedidas = json['cALTERA_MEDIDAS_PA'] == '1';
    novoPerfil.alteraScoreCard = json['cALTERA_SCORE_CARD_PA'] == '1';
    novoPerfil.atendimento = json['cATENDIMENTO_PA'] == '1';
    novoPerfil.cadastroPrazo = json['cCADASTROPRAZO_PA'] == '1';
    novoPerfil.cadastroCep = json['cCADASTRO_CEP_PA'] == '1';
    novoPerfil.cadastroMaterial = json['cCADASTRO_MATERIAL_PA'] == '1';
    novoPerfil.cadastroOcorrencia = json['cCADASTRO_OCORRENCIA_PA'] == '1';
    novoPerfil.cadastroTransp = json['cCADASTRO_TRANSP_PA'] == '1';
    novoPerfil.comercial = json['cCOMERCIAL_PA'] == '1';
    novoPerfil.compras = json['cCOMPRAS_PA'] == '1';
    novoPerfil.coordenadorAtendimento =
        json['cCOORDENADOR_ATENDIMENTO_PA'] == '1';
    novoPerfil.coordenadorOperacional =
        json['cCOORDENADOR_OPERACIONAL_PA'] == '1';
    novoPerfil.diretoria = json['cDIRETORIA_PA'] == '1';
    novoPerfil.emiteNf = json['cEMITE_NF_PA'] == '1';
    novoPerfil.excluiNfEmbarque = json['cEXCLUI_NF_EMBARQUE_PA'] == '1';
    novoPerfil.finalizacaoCheckList = json['cFINALIZACAO_CHECK_LIST_PA'] == '1';
    novoPerfil.financeiro = json['cFINANCEIRO_PA'] == '1';
    novoPerfil.fiscal = json['cFISCAL_PA'] == '1';
    novoPerfil.gestaoDeParceiros = json['cGESTAO_DE_PARCEIROS_PA'] == '1';
    novoPerfil.importaComprovante = json['cIMPORTA_COMPROVANTE_PA'] == '1';
    novoPerfil.importaPlanilhaCustoRodo =
        json['cIMPORTA_PLANILHA_CUSTO_RODO_PA'] == '1';
    novoPerfil.imprimeEtiquetaVolume =
        json['cIMPRIME_ETIQUETA_VOLUME_PA'] == '1';
    novoPerfil.menuAtendimento = json['cMENU_ATENDIMENTO_PA'] == '1';
    novoPerfil.menuCadastro = json['cMENU_CADASTRO_PA'] == '1';
    novoPerfil.menuEmbarque = json['cMENU_EMBARQUE_PA'] == '1';
    novoPerfil.menuExpedicao = json['cMENU_EXPEDICAO_PA'] == '1';
    novoPerfil.menuFerramentas = json['cMENU_FERRAMENTAS_PA'] == '1';
    novoPerfil.menuFinanceiro = json['cMENU_FINANCEIRO_PA'] == '1';
    novoPerfil.menuFiscal = json['cMENU_FISCAL_PA'] == '1';
    novoPerfil.menuGestaoDeParceiros =
        json['cMENU_GESTAO_DE_PARCEIROS_PA'] == '1';
    novoPerfil.menuInventario = json['cMENU_INVENTARIO_PA'] == '1';
    novoPerfil.menuOm = json['cMENU_OM_PA'] == '1';
    novoPerfil.menuOperacional = json['cMENU_OPERACIONAL_PA'] == '1';
    novoPerfil.menuOs = json['cMENU_OS_PA'] == '1';
    novoPerfil.menuPortaria = json['cMENU_PORTARIA_PA'] == '1';
    novoPerfil.menuProjetoTi = json['cMENU_PROJETO_TI_PA'] == '1';
    novoPerfil.menuQualidade = json['cMENU_QUALIDADE_PA'] == '1';
    novoPerfil.menuRecebimento = json['cMENU_RECEBIMENTO_PA'] == '1';
    novoPerfil.menuRelatorios = json['cMENU_RELATORIOS_PA'] == '1';
    novoPerfil.menuRh = json['cMENU_RH_PA'] == '1';
    novoPerfil.menuTi = json['cMENU_TI_PA'] == '1';
    novoPerfil.menuTransporte = json['cMENU_TRANSPORTE_PA'] == '1';
    novoPerfil.operacional = json['cOPERACIONAL_PA'] == '1';
    novoPerfil.permissaoCheckList = json['cPERMISSAO_CHECK_LIST_PA'] == '1';
    novoPerfil.permissaoFaturamentoNf =
        json['cPERMISSAO_FATURAMENTO_NF_PA'] == '1';
    novoPerfil.permissaoInventario = json['cPERMISSAO_INVENTARIO_PA'] == '1';
    novoPerfil.permissaoNfEntrada = json['cPERMISSAO_NF_ENTRADA_PA'] == '1';
    novoPerfil.permissaoOperacional = json['cPERMISSAO_OPERACIONAL_PA'] == '1';
    novoPerfil.permiteIncluirGuia = json['cPERMITE_INCLUIR_GUIA_PA'] == '1';
    novoPerfil.portaria = json['cPORTARIA_PA'] == '1';
    novoPerfil.qualidade = json['cQUALIDADE_PA'] == '1';
    novoPerfil.recepcao = json['cRECEPCAO_PA'] == '1';
    novoPerfil.rh = json['cRH_PA'] == '1';
    novoPerfil.senhaCadastro = json['cSENHA_CADASTRO_PA'] == '1';
    novoPerfil.senhaCobertura = json['cSENHA_COBERTURA_PA'] == '1';
    novoPerfil.senhaOperacional = json['cSENHA_OPERACIONAL_PA'] == '1';
    novoPerfil.ti = json['cTI_PA'] == '1';
    novoPerfil.transporte = json['cTRANSPORTE_PA'] == '1';
    novoPerfil.valorClientePlanejamento =
        json['cVALOR_CLIENTE_PLANEJAMENTO_PA'] == '1';
    return novoPerfil;
  }

  Map<String, String> toJson() {
    return {
      'cALTERA_AGENDAMENTO_PA': alteraAgendamento ? '1' : '0',
      'cALTERA_COBERTURA_PA': alteraCobertura ? '1' : '0',
      'cALTERA_DADOS_RASTREAMENTO_PA': alteraDadosRastreamento ? '1' : '0',
      'cALTERA_DATA_PRODUCAO_PA': alteraDataProducao ? '1' : '0',
      'cALTERA_MEDIDAS_PA': alteraMedidas ? '1' : '0',
      'cALTERA_SCORE_CARD_PA': alteraScoreCard ? '1' : '0',
      'cATENDIMENTO_PA': atendimento ? '1' : '0',
      'cCADASTROPRAZO_PA': cadastroPrazo ? '1' : '0',
      'cCADASTRO_CEP_PA': cadastroCep ? '1' : '0',
      'cCADASTRO_MATERIAL_PA': cadastroMaterial ? '1' : '0',
      'cCADASTRO_OCORRENCIA_PA': cadastroOcorrencia ? '1' : '0',
      'cCADASTRO_TRANSP_PA': cadastroTransp ? '1' : '0',
      'cCOMERCIAL_PA': comercial ? '1' : '0',
      'cCOMPRAS_PA': compras ? '1' : '0',
      'cCOORDENADOR_ATENDIMENTO_PA': coordenadorAtendimento ? '1' : '0',
      'cCOORDENADOR_OPERACIONAL_PA': coordenadorOperacional ? '1' : '0',
      'cDIRETORIA_PA': diretoria ? '1' : '0',
      'cEMITE_NF_PA': emiteNf ? '1' : '0',
      'cEXCLUI_NF_EMBARQUE_PA': excluiNfEmbarque ? '1' : '0',
      'cFINALIZACAO_CHECK_LIST_PA': finalizacaoCheckList ? '1' : '0',
      'cFINANCEIRO_PA': financeiro ? '1' : '0',
      'cFISCAL_PA': fiscal ? '1' : '0',
      'cGESTAO_DE_PARCEIROS_PA': gestaoDeParceiros ? '1' : '0',
      'cIMPORTA_COMPROVANTE_PA': importaComprovante ? '1' : '0',
      'cIMPORTA_PLANILHA_CUSTO_RODO_PA': importaPlanilhaCustoRodo ? '1' : '0',
      'cIMPRIME_ETIQUETA_VOLUME_PA': imprimeEtiquetaVolume ? '1' : '0',
      'cMENU_ATENDIMENTO_PA': menuAtendimento ? '1' : '0',
      'cMENU_CADASTRO_PA': menuCadastro ? '1' : '0',
      'cMENU_EMBARQUE_PA': menuEmbarque ? '1' : '0',
      'cMENU_EXPEDICAO_PA': menuExpedicao ? '1' : '0',
      'cMENU_FERRAMENTAS_PA': menuFerramentas ? '1' : '0',
      'cMENU_FINANCEIRO_PA': menuFinanceiro ? '1' : '0',
      'cMENU_FISCAL_PA': menuFiscal ? '1' : '0',
      'cMENU_GESTAO_DE_PARCEIROS_PA': menuGestaoDeParceiros ? '1' : '0',
      'cMENU_INVENTARIO_PA': menuInventario ? '1' : '0',
      'cMENU_OM_PA': menuOm ? '1' : '0',
      'cMENU_OPERACIONAL_PA': menuOperacional ? '1' : '0',
      'cMENU_OS_PA': menuOs ? '1' : '0',
      'cMENU_PORTARIA_PA': menuPortaria ? '1' : '0',
      'cMENU_PROJETO_TI_PA': menuProjetoTi ? '1' : '0',
      'cMENU_QUALIDADE_PA': menuQualidade ? '1' : '0',
      'cMENU_RECEBIMENTO_PA': menuRecebimento ? '1' : '0',
      'cMENU_RELATORIOS_PA': menuRelatorios ? '1' : '0',
      'cMENU_RH_PA': menuRh ? '1' : '0',
      'cMENU_TI_PA': menuTi ? '1' : '0',
      'cMENU_TRANSPORTE_PA': menuTransporte ? '1' : '0',
      'cOPERACIONAL_PA': operacional ? '1' : '0',
      'cPERMISSAO_CHECK_LIST_PA': permissaoCheckList ? '1' : '0',
      'cPERMISSAO_FATURAMENTO_NF_PA': permissaoFaturamentoNf ? '1' : '0',
      'cPERMISSAO_INVENTARIO_PA': permissaoInventario ? '1' : '0',
      'cPERMISSAO_NF_ENTRADA_PA': permissaoNfEntrada ? '1' : '0',
      'cPERMISSAO_OPERACIONAL_PA': permissaoOperacional ? '1' : '0',
      'cPERMITE_INCLUIR_GUIA_PA': permiteIncluirGuia ? '1' : '0',
      'cPORTARIA_PA': portaria ? '1' : '0',
      'cQUALIDADE_PA': qualidade ? '1' : '0',
      'cRECEPCAO_PA': recepcao ? '1' : '0',
      'cRH_PA': rh ? '1' : '0',
      'cSENHA_CADASTRO_PA': senhaCadastro ? '1' : '0',
      'cSENHA_COBERTURA_PA': senhaCobertura ? '1' : '0',
      'cSENHA_OPERACIONAL_PA': senhaOperacional ? '1' : '0',
      'cTI_PA': ti ? '1' : '0',
      'cTRANSPORTE_PA': transporte ? '1' : '0',
      'cVALOR_CLIENTE_PLANEJAMENTO_PA': valorClientePlanejamento ? '1' : '0',
    };
  }
}
