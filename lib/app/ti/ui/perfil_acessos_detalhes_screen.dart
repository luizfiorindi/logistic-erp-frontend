import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_checkbox_listtile.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/ti/domain/atoms/perfil_acessos_atoms.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/perfil.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/perfil_acessos_routes.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/ti_routes.dart';
import 'package:autlog_erp_front/app/ti/domain/states/perfil_acessos_states.dart';
import 'package:flutter/material.dart';

class PerfilAcessosDetalhesScreen extends StatefulWidget {
  PerfilAcessosDetalhesScreen({Perfil? perfil, super.key})
      : _perfil = perfil ?? Perfil.empty();

  final Perfil _perfil;

  @override
  State<PerfilAcessosDetalhesScreen> createState() =>
      _PerfilAcessosDetalhesScreenState();
}

class _PerfilAcessosDetalhesScreenState
    extends State<PerfilAcessosDetalhesScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(title: 'Perfil Acessos Detalhes'),
        actions: [
          IconButton(
              onPressed: () {
                final perfil = widget._perfil;
                if (_formKey.currentState!.validate()) {
                  if (perfil.id > 0) {
                    perfilAcessosAlterar.setValue(perfil);
                  } else {
                    perfilAcessosSalvar.setValue(perfil);
                  }
                }
              },
              icon: const Icon(Icons.save),
              tooltip: 'Salvar'),
          IconButton(
            onPressed: () => Navigator.of(context).popAndPushNamed(
                '${TiRoutes.main}${PerfilAcessosRoutes.main}${PerfilAcessosRoutes.perfilDetalhes}'),
            icon: const Icon(Icons.add),
            tooltip: 'Novo',
          )
        ],
      ),
      body: Align(
          alignment: Alignment.topCenter,
          child: SizedBox(
            width: 1000,
            child: RxCallback(
              effects: [
                rxObserver(
                  () => perfilAcessosDetalhesState.value,
                  effect: (value) {
                    final perfil = widget._perfil;
                    if (value is PerfilAcessosErrorState) {
                      ScaffoldMessenger.of(context).showSnackBar(
                          customSnackBarError(context, value.message));
                    }
                    if (value is PerfilAcessosSuccessState) {
                      if (perfil.id > 0) {
                        perfilAcessosConsultar.setValue(perfil.id);
                      } else {
                        perfilAcessosConsultarVarios.setValue(perfil.nome);
                        Navigator.of(context).pop();
                      }
                      ScaffoldMessenger.of(context).showSnackBar(
                          customSnackBarSuccess(context, value.message));
                    }
                  },
                ),
              ],
              child: RxBuilder(
                builder: (_) {
                  final state = perfilAcessosDetalhesState.value;
                  if (state is PerfilAcessosLoadingState) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  return Form(
                      key: _formKey,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      child: ListView(
                        padding: const EdgeInsets.only(top: 15),
                        children: [
                          CustomCheckboxListTile(
                            title: 'Ativo',
                            value: widget._perfil.ativo,
                            onChanged: (value) {
                              setState(() => widget._perfil.setAtivo(value));
                            },
                          ),
                          CustomTextFormField(
                            labelText: 'Nome',
                            initialValue: widget._perfil.nome,
                            onChanged: (value) => widget._perfil.setNome(value),
                            validator: (_) => widget._perfil.validateNome(),
                          ),
                          const SizedBox(height: 40),
                          const Center(
                            child: Text('Acessos',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey)),
                          ),
                          const Divider(thickness: 3),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Altera Agendamento',
                                  value:
                                      widget._perfil.acessos.alteraAgendamento,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .alteraAgendamento = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Altera Cobertura',
                                  value: widget._perfil.acessos.alteraCobertura,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .alteraCobertura = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Altera Dados Rastreamento',
                                  value: widget
                                      ._perfil.acessos.alteraDadosRastreamento,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                            .alteraDadosRastreamento =
                                        value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Altera Data Produção',
                                  value:
                                      widget._perfil.acessos.alteraDataProducao,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .alteraDataProducao = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Altera Medidas',
                                  value: widget._perfil.acessos.alteraMedidas,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .alteraMedidas = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Altera ScoreCard',
                                  value: widget._perfil.acessos.alteraScoreCard,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .alteraScoreCard = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Atendimento',
                                  value: widget._perfil.acessos.atendimento,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .atendimento = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Cadastro Prazo',
                                  value: widget._perfil.acessos.cadastroPrazo,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .cadastroPrazo = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Cadastro Cep',
                                  value: widget._perfil.acessos.cadastroCep,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .cadastroCep = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Cadastro Material',
                                  value:
                                      widget._perfil.acessos.cadastroMaterial,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .cadastroMaterial = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Cadastro Ocorrência',
                                  value:
                                      widget._perfil.acessos.cadastroOcorrencia,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .cadastroOcorrencia = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Cadastro Transportadora',
                                  value: widget._perfil.acessos.cadastroTransp,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .cadastroTransp = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Comercial',
                                  value: widget._perfil.acessos.comercial,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .comercial = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Compras',
                                  value: widget._perfil.acessos.compras,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .compras = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Coordenador Atendimento',
                                  value: widget
                                      ._perfil.acessos.coordenadorAtendimento,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                            .coordenadorAtendimento =
                                        value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Coordenador Operacional',
                                  value: widget
                                      ._perfil.acessos.coordenadorOperacional,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                            .coordenadorOperacional =
                                        value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Diretoria',
                                  value: widget._perfil.acessos.diretoria,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .diretoria = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Emite NF',
                                  value: widget._perfil.acessos.emiteNf,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .emiteNf = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Exclui NF Embarque',
                                  value:
                                      widget._perfil.acessos.excluiNfEmbarque,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .excluiNfEmbarque = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Finalização CheckList',
                                  value: widget
                                      ._perfil.acessos.finalizacaoCheckList,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .finalizacaoCheckList = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Financeiro',
                                  value: widget._perfil.acessos.financeiro,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .financeiro = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Fiscal',
                                  value: widget._perfil.acessos.fiscal,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .fiscal = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Gestão de Parceiros',
                                  value:
                                      widget._perfil.acessos.gestaoDeParceiros,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .gestaoDeParceiros = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Importa Comprovante',
                                  value:
                                      widget._perfil.acessos.importaComprovante,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .importaComprovante = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Importa Planilha Custo Rodo',
                                  value: widget
                                      ._perfil.acessos.importaPlanilhaCustoRodo,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                            .importaPlanilhaCustoRodo =
                                        value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Imprime Etiqueta Volume',
                                  value: widget
                                      ._perfil.acessos.imprimeEtiquetaVolume,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                            .imprimeEtiquetaVolume =
                                        value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Menu Atendimento',
                                  value: widget._perfil.acessos.menuAtendimento,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .menuAtendimento = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Menu Cadastro',
                                  value: widget._perfil.acessos.menuCadastro,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .menuCadastro = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Menu Embarque',
                                  value: widget._perfil.acessos.menuEmbarque,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .menuEmbarque = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Menu Expedição',
                                  value: widget._perfil.acessos.menuExpedicao,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .menuExpedicao = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Menu Ferramentas',
                                  value: widget._perfil.acessos.menuFerramentas,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .menuFerramentas = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Menu Financeiro',
                                  value: widget._perfil.acessos.menuFinanceiro,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .menuFinanceiro = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Menu Fiscal',
                                  value: widget._perfil.acessos.menuFiscal,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .menuFiscal = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Menu Gestão de Parceiros',
                                  value: widget
                                      ._perfil.acessos.menuGestaoDeParceiros,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                            .menuGestaoDeParceiros =
                                        value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Menu Inventário',
                                  value: widget._perfil.acessos.menuInventario,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .menuInventario = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Menu OM',
                                  value: widget._perfil.acessos.menuOm,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .menuOm = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Menu Operacional',
                                  value: widget._perfil.acessos.menuOperacional,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .menuOperacional = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Menu OS',
                                  value: widget._perfil.acessos.menuOs,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .menuOs = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Menu Portaria',
                                  value: widget._perfil.acessos.menuPortaria,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .menuPortaria = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Menu Projeto TI',
                                  value: widget._perfil.acessos.menuProjetoTi,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .menuProjetoTi = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Menu Qualidade',
                                  value: widget._perfil.acessos.menuQualidade,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .menuQualidade = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Menu Recebimento',
                                  value: widget._perfil.acessos.menuRecebimento,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .menuRecebimento = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Menu Relatórios',
                                  value: widget._perfil.acessos.menuRelatorios,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .menuRelatorios = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Menu RH',
                                  value: widget._perfil.acessos.menuRh,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .menuRh = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Menu TI',
                                  value: widget._perfil.acessos.menuTi,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .menuTi = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Menu Transporte',
                                  value: widget._perfil.acessos.menuTransporte,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .menuTransporte = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Operacional',
                                  value: widget._perfil.acessos.operacional,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .operacional = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Permissão CheckList',
                                  value:
                                      widget._perfil.acessos.permissaoCheckList,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .permissaoCheckList = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Permissão Faturamento NF',
                                  value: widget
                                      ._perfil.acessos.permissaoFaturamentoNf,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                            .permissaoFaturamentoNf =
                                        value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Permissão Inventário',
                                  value: widget
                                      ._perfil.acessos.permissaoInventario,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .permissaoInventario = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Permissão NF Entrada',
                                  value:
                                      widget._perfil.acessos.permissaoNfEntrada,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .permissaoNfEntrada = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Permissão Operacional',
                                  value: widget
                                      ._perfil.acessos.permissaoOperacional,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .permissaoOperacional = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Permite Incluir Guia',
                                  value:
                                      widget._perfil.acessos.permiteIncluirGuia,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .permiteIncluirGuia = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Portaria',
                                  value: widget._perfil.acessos.portaria,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .portaria = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Qualidade',
                                  value: widget._perfil.acessos.qualidade,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .qualidade = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Recepção',
                                  value: widget._perfil.acessos.recepcao,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .recepcao = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'RH',
                                  value: widget._perfil.acessos.rh,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos.rh =
                                        value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Senha Cadastro',
                                  value: widget._perfil.acessos.senhaCadastro,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .senhaCadastro = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Senha Cobertura',
                                  value: widget._perfil.acessos.senhaCobertura,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .senhaCobertura = value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Senha Operacional',
                                  value:
                                      widget._perfil.acessos.senhaOperacional,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .senhaOperacional = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'TI',
                                  value: widget._perfil.acessos.ti,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos.ti =
                                        value ?? false);
                                  },
                                ),
                              ),
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Transporte',
                                  value: widget._perfil.acessos.transporte,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                        .transporte = value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomCheckboxListTile(
                                  title: 'Valor Cliente Planejamento',
                                  value: widget
                                      ._perfil.acessos.valorClientePlanejamento,
                                  onChanged: (value) {
                                    setState(() => widget._perfil.acessos
                                            .valorClientePlanejamento =
                                        value ?? false);
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ));
                },
              ),
            ),
          )),
    );
  }
}
