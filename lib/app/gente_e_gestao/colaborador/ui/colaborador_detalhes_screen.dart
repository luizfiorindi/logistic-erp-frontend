import 'dart:math';

import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/cnpj_input_formatter.dart';
import 'package:autlog_erp_front/app/components/cpf_input_formatter.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/components/date_input_formatter.dart';
import 'package:autlog_erp_front/app/components/numbers_only_input_formatter.dart';
import 'package:autlog_erp_front/app/components/upper_case_input_formatter.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/atoms/colaborador_atoms.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/entities/colaborador.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/routes/colaborador_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/states/colaborador_states.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/routes/gente_e_gestao_routes.dart';
import 'package:flutter/material.dart';

class ColaboradorDetalhesScreen extends StatefulWidget {
  final Colaborador? colaborador;
  const ColaboradorDetalhesScreen({super.key, this.colaborador});

  @override
  State<ColaboradorDetalhesScreen> createState() =>
      _ColaboradorDetalhesScreenState();
}

class _ColaboradorDetalhesScreenState extends State<ColaboradorDetalhesScreen> {
  late Colaborador colaborador;
  final defaultSizedBox = const SizedBox(height: 20);
  final _formKey = GlobalKey<FormState>();
  final dateInputFormatter = DateInputFormatter();
  final detalhesRoute =
      '${GenteEGestaoRoutes.main}${ColaboradorRoutes.main}${ColaboradorRoutes.detalhes}';
  int _keyCnpjPj = 0;

  void _onContaPJChanged(bool value) {
    setState(() {
      colaborador.setContaPJ(value);
      if (!value) {
        colaborador.setCnpjPJ(null);
      }
      _keyCnpjPj = Random().nextInt(1000);
    });
  }

  void _onPressed() {
    final validated = _formKey.currentState!.validate();
    if (validated) {
      if (colaborador.id > 0) {
        alterarColaborador.setValue(colaborador);
      } else {
        salvarColaborador.setValue(colaborador);
      }
    }
  }

  @override
  void initState() {
    super.initState();
    colaborador = widget.colaborador ?? Colaborador.empty();
    Future(() {
      colaboradorGetGenero();
      colaboradorGetStatus();
      colaboradorGetTipoSalario();
      colaboradorGetTipoContrato();
      colaboradorGetTipoConta();
      colaboradorGetBanco();
    });
  }

  @override
  Widget build(BuildContext context) {
    final generos = context.select(() => colaboradorGenero.value);
    final status = context.select(() => colaboradorStatus.value);
    final tipoSalarios = context.select(() => colaboradorTipoSalario.value);
    final tipoContratos = context.select(() => colaboradorTipoContrato.value);
    final tipoContas = context.select(() => colaboradorTipoConta.value);
    final bancos = context.select(() => colaboradorBanco.value);

    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(
          title: 'Colaborador Detalhes',
        ),
        actions: [
          IconButton(
            onPressed: () =>
                Navigator.of(context).popAndPushNamed(detalhesRoute),
            icon: const Icon(Icons.add),
            tooltip: 'Novo colaborador',
          )
        ],
      ),
      body: Align(
        alignment: Alignment.center,
        child: Container(
          width: 600,
          padding: const EdgeInsets.all(12),
          child: RxCallback(
            effects: [
              rxObserver(
                () => colaboradorDetalhesState.value,
                effect: (state) {
                  if (state is ColaboradorFailureState) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      customSnackBarError(context, state.message),
                    );
                  }
                  if (state is ColaboradorSuccessState) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      customSnackBarSuccess(context, state.message),
                    );
                    if (colaborador.id > 0) {
                      consultarColaborador.setValue(colaborador.id);
                    } else {
                      consultarVariosColaborador.setValue((
                        cpf: colaborador.cpf.toString(),
                        idStatus: null,
                        nome: null
                      ));
                    }
                  }
                },
              ),
            ],
            child: RxBuilder(
              builder: (_) {
                final state = colaboradorDetalhesState.value;
                final state2 = colaboradorConsultasState.value;
                if (state is ColaboradorLoadingState ||
                    state2 is ColaboradorLoadingState) {
                  return const Center(child: CircularProgressIndicator());
                }
                return Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: ListView(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: 180,
                            child: CustomTextFormField(
                              labelText: 'CPF',
                              initialValue: colaborador.cpf.formattedValue,
                              validator: (_) => colaborador.cpf.validator(),
                              inputFormatters: [
                                CPFInputFormatter.getFormatter()
                              ],
                              onChanged: (value) => colaborador.setCpf(value),
                            ),
                          ),
                          SizedBox(
                            width: 180,
                            child: CustomTextFormField(
                              labelText: 'RG',
                              initialValue: colaborador.rg.toString(),
                              validator: (_) => colaborador.rg.validator(),
                              onChanged: (value) => colaborador.setRg(value),
                            ),
                          ),
                          SizedBox(
                            width: 180,
                            child: CustomTextFormField(
                              labelText: 'Data Nascimento',
                              initialValue: dateInputFormatter
                                  .getBRValue(colaborador.dataNascimento.value),
                              hintText: 'DD/MM/AAAA',
                              validator: (_) =>
                                  colaborador.dataNascimento.validator(),
                              inputFormatters: [
                                dateInputFormatter.getFormatter()
                              ],
                              onChanged: (value) => colaborador
                                  .setDataNascimento(dateInputFormatter
                                      .getValueFormatter(value)),
                            ),
                          ),
                        ],
                      ),
                      defaultSizedBox,
                      SizedBox(
                        width: 600,
                        child: CustomTextFormField(
                          labelText: 'Nome',
                          initialValue: colaborador.nome.toString(),
                          validator: (_) => colaborador.nome.validator(),
                          inputFormatters: [UpperCaseInputFormatter()],
                          onChanged: (value) => colaborador.setNome(value),
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(width: 280, child: Text('Gênero:')),
                          SizedBox(width: 280, child: Text('Status:')),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: 280,
                            child: DropdownButtonFormField(
                              items: generos
                                  .map((e) => DropdownMenuItem(
                                      value: e.id,
                                      child: Text(e.descricao.toString())))
                                  .toList(),
                              value: colaborador.idGenero,
                              onChanged: (value) =>
                                  colaborador.setIdGenero(value),
                            ),
                          ),
                          SizedBox(
                            width: 280,
                            child: DropdownButtonFormField(
                              items: status
                                  .map((e) => DropdownMenuItem(
                                      value: e.id,
                                      child: Text(e.descricao.toString())))
                                  .toList(),
                              value: colaborador.idStatus,
                              onChanged: (value) =>
                                  colaborador.setIdStatus(value),
                            ),
                          )
                        ],
                      ),
                      defaultSizedBox,
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(width: 280, child: Text('Tipo de Salário:')),
                          SizedBox(
                              width: 280, child: Text('Tipo de Contrato:')),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: 280,
                            child: DropdownButtonFormField(
                              items: tipoSalarios
                                  .map((e) => DropdownMenuItem(
                                      value: e.id,
                                      child: Text(e.descricao.toString())))
                                  .toList(),
                              value: colaborador.idTipoSalario,
                              onChanged: (value) =>
                                  colaborador.setIdTipoSalario(value),
                            ),
                          ),
                          SizedBox(
                            width: 280,
                            child: DropdownButtonFormField(
                              items: tipoContratos
                                  .map((e) => DropdownMenuItem(
                                      value: e.id,
                                      child: Text(e.descricao.toString())))
                                  .toList(),
                              value: colaborador.idTipoContrato,
                              onChanged: (value) =>
                                  colaborador.setIdTipoContrato(value),
                            ),
                          )
                        ],
                      ),
                      defaultSizedBox,
                      Row(
                        children: [
                          const Text('Conta PJ?'),
                          Switch(
                            value: colaborador.contaPJ,
                            onChanged: (value) => _onContaPJChanged(value),
                          ),
                          SizedBox(
                            width: 180,
                            child: CustomTextFormField(
                              key: Key(_keyCnpjPj.toString()),
                              labelText: 'CNPJ',
                              initialValue: colaborador.cnpjPJ.formattedValue,
                              validator: !colaborador.contaPJ
                                  ? null
                                  : (_) => colaborador.cnpjPJ.validator(),
                              readOnly: !colaborador.contaPJ,
                              inputFormatters: [
                                CPNJInputFormatter.getFormatter()
                              ],
                              onChanged: (value) =>
                                  colaborador.setCnpjPJ(value),
                            ),
                          ),
                          const SizedBox(width: 25),
                          const Text('Recebe Adiantamento?'),
                          Switch(
                            value: colaborador.adiantamento,
                            onChanged: (value) => setState(() {
                              colaborador.setAdiantamento(value);
                            }),
                          ),
                        ],
                      ),
                      const Divider(height: 40),
                      CustomTextFormField(
                        labelText: 'Chave Pix',
                        initialValue: colaborador.chavePix.toString(),
                        validator: (_) => colaborador.chavePix.validator(),
                        onChanged: (value) => colaborador.setChavePix(value),
                      ),
                      defaultSizedBox,
                      const Text('Tipo de Conta:'),
                      DropdownButtonFormField(
                        items: tipoContas
                            .map((e) => DropdownMenuItem(
                                value: e.id,
                                child: Text(e.descricao.toString())))
                            .toList(),
                        value: colaborador.idTipoConta,
                        onChanged: (value) => colaborador.setIdTipoConta(value),
                      ),
                      defaultSizedBox,
                      const Text('Banco:'),
                      DropdownButtonFormField(
                        items: bancos
                            .map((e) => DropdownMenuItem(
                                value: e.id.value,
                                child: SizedBox(
                                  width: 550,
                                  child: Text(
                                    '${e.id.toString()} - ${e.nome.toString()}',
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                )))
                            .toList(),
                        value: colaborador.idBanco,
                        onChanged: (value) => colaborador.setIdBanco(value),
                      ),
                      defaultSizedBox,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                              width: 280,
                              child: CustomTextFormField(
                                labelText: 'Agência',
                                initialValue: colaborador.agencia == null
                                    ? ''
                                    : colaborador.agencia.toString(),
                                inputFormatters: [NumbersOnlyInputFormatter()],
                                onChanged: (value) => colaborador
                                    .setAgencia(int.tryParse(value ?? '')),
                              )),
                          SizedBox(
                              width: 280,
                              child: CustomTextFormField(
                                labelText: 'Dígito Agência',
                                initialValue: colaborador.digAgencia == null
                                    ? ''
                                    : colaborador.digAgencia.toString(),
                                inputFormatters: [NumbersOnlyInputFormatter()],
                                onChanged: (value) => colaborador
                                    .setDigAgencia(int.tryParse(value ?? '')),
                              )),
                        ],
                      ),
                      defaultSizedBox,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                              width: 280,
                              child: CustomTextFormField(
                                labelText: 'Conta',
                                initialValue: colaborador.conta == null
                                    ? ''
                                    : colaborador.conta.toString(),
                                inputFormatters: [NumbersOnlyInputFormatter()],
                                onChanged: (value) => colaborador
                                    .setConta(int.tryParse(value ?? '')),
                              )),
                          SizedBox(
                              width: 280,
                              child: CustomTextFormField(
                                labelText: 'Dígito Conta',
                                initialValue: colaborador.digConta == null
                                    ? ''
                                    : colaborador.digConta.toString(),
                                inputFormatters: [NumbersOnlyInputFormatter()],
                                onChanged: (value) => colaborador
                                    .setDigConta(int.tryParse(value ?? '')),
                              )),
                        ],
                      ),
                      defaultSizedBox,
                      Center(
                        child: SizedBox(
                          width: 150,
                          height: 40,
                          child: ElevatedButton(
                            onPressed: () => _onPressed(),
                            child: const Text('Salvar'),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
