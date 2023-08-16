import 'dart:js_interop';

class UserAccess {
  UserAccess({
    required this.alteraAgendamento,
    required this.alteraCobertura,
    required this.alteraDadosRastreamento,
    required this.alteraDataProducao,
    required this.alteraMedidas,
    required this.alteraScoreCard,
    required this.atendimento,
    required this.cadastroPrazo,
    required this.cadastroCep,
    required this.cadastroMaterial,
    required this.cadastroOcorrencia,
    required this.cadastroTransp,
    required this.comercial,
    required this.compras,
    required this.coordenadorAtendimento,
    required this.coordenadorOperacional,
    required this.diretoria,
    required this.emiteNf,
    required this.excluiNfEmbarque,
    required this.finalizacaoCheckList,
    required this.financeiro,
    required this.fiscal,
    required this.gestaoDeParceiros,
    required this.importaComprovante,
    required this.importaPlanilhaCustoRodo,
    required this.imprimeEtiquetaVolume,
    required this.menuAtendimento,
    required this.menuCadastro,
    required this.menuEmbarque,
    required this.menuExpedicao,
    required this.menuFerramentas,
    required this.menuFinanceiro,
    required this.menuFiscal,
    required this.menuGestaoDeParceiros,
    required this.menuInventario,
    required this.menuOm,
    required this.menuOperacional,
    required this.menuOs,
    required this.menuPortaria,
    required this.menuProjetoTi,
    required this.menuQualidade,
    required this.menuRecebimento,
    required this.menuRelatorios,
    required this.menuRh,
    required this.menuTi,
    required this.menuTransporte,
    required this.operacional,
    required this.permissaoCheckList,
    required this.permissaoFaturamentoNf,
    required this.permissaoInventario,
    required this.permissaoNfEntrada,
    required this.permissaoOperacional,
    required this.permiteIncluirGuia,
    required this.portaria,
    required this.qualidade,
    required this.recepcao,
    required this.rh,
    required this.senhaCadastro,
    required this.senhaCobertura,
    required this.senhaOperacional,
    required this.ti,
    required this.transporte,
    required this.valorClientePlanejamento,
    this.codPontoPadrao,
  });

  factory UserAccess.fromJson(Map<String, dynamic> json) => UserAccess(
        alteraAgendamento: json['cALTERA_AGENDAMENTO_PA'] == '1',
        alteraCobertura: json['cALTERA_COBERTURA_PA'] == '1',
        alteraDadosRastreamento: json['cALTERA_DADOS_RASTREAMENTO_PA'] == '1',
        alteraDataProducao: json['cALTERA_DATA_PRODUCAO_PA'] == '1',
        alteraMedidas: json['cALTERA_MEDIDAS_PA'] == '1',
        alteraScoreCard: json['cALTERA_SCORE_CARD_PA'] == '1',
        atendimento: json['cATENDIMENTO_PA'] == '1',
        cadastroPrazo: json['cCADASTROPRAZO_PA'] == '1',
        cadastroCep: json['cCADASTRO_CEP_PA'] == '1',
        cadastroMaterial: json['cCADASTRO_MATERIAL_PA'] == '1',
        cadastroOcorrencia: json['cCADASTRO_OCORRENCIA_PA'] == '1',
        cadastroTransp: json['cCADASTRO_TRANSP_PA'] == '1',
        comercial: json['cCOMERCIAL_PA'] == '1',
        compras: json['cCOMPRAS_PA'] == '1',
        coordenadorAtendimento: json['cCOORDENADOR_ATENDIMENTO_PA'] == '1',
        coordenadorOperacional: json['cCOORDENADOR_OPERACIONAL_PA'] == '1',
        diretoria: json['cDIRETORIA_PA'] == '1',
        emiteNf: json['cEMITE_NF_PA'] == '1',
        excluiNfEmbarque: json['cEXCLUI_NF_EMBARQUE_PA'] == '1',
        finalizacaoCheckList: json['cFINALIZACAO_CHECK_LIST_PA'] == '1',
        financeiro: json['cFINANCEIRO_PA'] == '1',
        fiscal: json['cFISCAL_PA'] == '1',
        gestaoDeParceiros: json['cGESTAO_DE_PARCEIROS_PA'] == '1',
        importaComprovante: json['cIMPORTA_COMPROVANTE_PA'] == '1',
        importaPlanilhaCustoRodo:
            json['cIMPORTA_PLANILHA_CUSTO_RODO_PA'] == '1',
        imprimeEtiquetaVolume: json['cIMPRIME_ETIQUETA_VOLUME_PA'] == '1',
        menuAtendimento: json['cMENU_ATENDIMENTO_PA'] == '1',
        menuCadastro: json['cMENU_CADASTRO_PA'] == '1',
        menuEmbarque: json['cMENU_EMBARQUE_PA'] == '1',
        menuExpedicao: json['cMENU_EXPEDICAO_PA'] == '1',
        menuFerramentas: json['cMENU_FERRAMENTAS_PA'] == '1',
        menuFinanceiro: json['cMENU_FINANCEIRO_PA'] == '1',
        menuFiscal: json['cMENU_FISCAL_PA'] == '1',
        menuGestaoDeParceiros: json['cMENU_GESTAO_DE_PARCEIROS_PA'] == '1',
        menuInventario: json['cMENU_INVENTARIO_PA'] == '1',
        menuOm: json['cMENU_OM_PA'] == '1',
        menuOperacional: json['cMENU_OPERACIONAL_PA'] == '1',
        menuOs: json['cMENU_OS_PA'] == '1',
        menuPortaria: json['cMENU_PORTARIA_PA'] == '1',
        menuProjetoTi: json['cMENU_PROJETO_TI_PA'] == '1',
        menuQualidade: json['cMENU_QUALIDADE_PA'] == '1',
        menuRecebimento: json['cMENU_RECEBIMENTO_PA'] == '1',
        menuRelatorios: json['cMENU_RELATORIOS_PA'] == '1',
        menuRh: json['cMENU_RH_PA'] == '1',
        menuTi: json['cMENU_TI_PA'] == '1',
        menuTransporte: json['cMENU_TRANSPORTE_PA'] == '1',
        operacional: json['cOPERACIONAL_PA'] == '1',
        permissaoCheckList: json['cPERMISSAO_CHECK_LIST_PA'] == '1',
        permissaoFaturamentoNf: json['cPERMISSAO_FATURAMENTO_NF_PA'] == '1',
        permissaoInventario: json['cPERMISSAO_INVENTARIO_PA'] == '1',
        permissaoNfEntrada: json['cPERMISSAO_NF_ENTRADA_PA'] == '1',
        permissaoOperacional: json['cPERMISSAO_OPERACIONAL_PA'] == '1',
        permiteIncluirGuia: json['cPERMITE_INCLUIR_GUIA_PA'] == '1',
        portaria: json['cPORTARIA_PA'] == '1',
        qualidade: json['cQUALIDADE_PA'] == '1',
        recepcao: json['cRECEPCAO_PA'] == '1',
        rh: json['cRH_PA'] == '1',
        senhaCadastro: json['cSENHA_CADASTRO_PA'] == '1',
        senhaCobertura: json['cSENHA_COBERTURA_PA'] == '1',
        senhaOperacional: json['cSENHA_OPERACIONAL_PA'] == '1',
        ti: json['cTI_PA'] == '1',
        transporte: json['cTRANSPORTE_PA'] == '1',
        valorClientePlanejamento: json['cVALOR_CLIENTE_PLANEJAMENTO_PA'] == '1',
        codPontoPadrao: json['nCOD_PONTO_PADRAO_US'] == null
            ? null
            : int.tryParse(json['nCOD_PONTO_PADRAO_US']),
      );

  bool alteraAgendamento;
  bool alteraCobertura;
  bool alteraDadosRastreamento;
  bool alteraDataProducao;
  bool alteraMedidas;
  bool alteraScoreCard;
  bool atendimento;
  bool cadastroPrazo;
  bool cadastroCep;
  bool cadastroMaterial;
  bool cadastroOcorrencia;
  bool cadastroTransp;
  bool comercial;
  bool compras;
  bool coordenadorAtendimento;
  bool coordenadorOperacional;
  bool diretoria;
  bool emiteNf;
  bool excluiNfEmbarque;
  bool finalizacaoCheckList;
  bool financeiro;
  bool fiscal;
  bool gestaoDeParceiros;
  bool importaComprovante;
  bool importaPlanilhaCustoRodo;
  bool imprimeEtiquetaVolume;
  bool menuAtendimento;
  bool menuCadastro;
  bool menuEmbarque;
  bool menuExpedicao;
  bool menuFerramentas;
  bool menuFinanceiro;
  bool menuFiscal;
  bool menuGestaoDeParceiros;
  bool menuInventario;
  bool menuOm;
  bool menuOperacional;
  bool menuOs;
  bool menuPortaria;
  bool menuProjetoTi;
  bool menuQualidade;
  bool menuRecebimento;
  bool menuRelatorios;
  bool menuRh;
  bool menuTi;
  bool menuTransporte;
  bool operacional;
  bool permissaoCheckList;
  bool permissaoFaturamentoNf;
  bool permissaoInventario;
  bool permissaoNfEntrada;
  bool permissaoOperacional;
  bool permiteIncluirGuia;
  bool portaria;
  bool qualidade;
  bool recepcao;
  bool rh;
  bool senhaCadastro;
  bool senhaCobertura;
  bool senhaOperacional;
  bool ti;
  bool transporte;
  bool valorClientePlanejamento;
  int? codPontoPadrao;
}
