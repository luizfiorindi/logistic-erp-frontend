import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/components/upper_case_input_formatter.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/atoms/plano_contas_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/entities/plano_contas.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/routes/plano_contas_routes.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/states/plano_contas_states.dart';
import 'package:autlog_erp_front/app/financeiro/routes/financeiro_routes.dart';
import 'package:flutter/material.dart';

class PlanoContasDetalhesScreen extends StatefulWidget {
  final PlanoContas? planoContas;

  const PlanoContasDetalhesScreen({super.key, this.planoContas});

  @override
  State<PlanoContasDetalhesScreen> createState() =>
      _PlanoContasDetalhesScreenState();
}

class _PlanoContasDetalhesScreenState extends State<PlanoContasDetalhesScreen> {
  final _formKey = GlobalKey<FormState>();
  final planocontasDetalhesURL =
      '${FinanceiroRoutes.main}${PlanoContasRoutes.main}${PlanoContasRoutes.planoContasDetalhes}';
  late PlanoContas planoContas;
  String? errorText;

  void _onSelected(int? value) {
    if (value == null) {
      setState(() => errorText = 'Centro de Custo é obrigatório');
    } else {
      setState(() {
        errorText = null;
        planoContas.setIdCentroCusto(value);
      });
    }
  }

  void _onPressed() {
    bool formValidated = _formKey.currentState!.validate();
    if (planoContas.idCentroCusto < 1) {
      formValidated = false;
      _onSelected(null);
    }
    if (formValidated) {
      if (planoContas.id > 0) {
        planoContasAlterar.setValue(planoContas);
      } else {
        planoContasSalvar.setValue(planoContas);
      }
    }
  }

  @override
  void initState() {
    super.initState();
    planoContas = widget.planoContas ?? PlanoContas.empty();
    Future(() => planoContasConsultarCentrosCustos());
  }

  @override
  Widget build(BuildContext context) {
    final centrosCustos = context.select(() => planoContasCentroCustos.value);
    final enabledCentroCusto = planoContas.id < 1;
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(title: 'Plano de Contas Detalhes'),
        actions: [
          IconButton(
            onPressed: () =>
                Navigator.of(context).popAndPushNamed(planocontasDetalhesURL),
            icon: const Icon(Icons.add),
            tooltip: 'Novo Plano de Contas',
          ),
        ],
      ),
      body: Align(
        alignment: Alignment.center,
        child: Padding(
          padding: const EdgeInsets.only(top: 10),
          child: SizedBox(
            width: 700,
            child: RxCallback(
              effects: [
                rxObserver(
                  () => planoContasDetalhesState.value,
                  effect: (state) {
                    if (state is PlanoContasFailureState) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        customSnackBarError(context, state.message),
                      );
                    }
                    if (state is PlanoContasConsultarCentroCustoFailureState) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        customSnackBarError(context, state.message),
                      );
                    }
                    if (state is PlanoContasSuccessState) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        customSnackBarSuccess(context, state.message),
                      );
                      if (planoContas.id > 0) {
                        planoContasConsultar.setValue(planoContas.id);
                      } else {
                        planoContasConsultarVarios.setValue(
                          (descricao: null, ativos: true),
                        );
                      }
                    }
                  },
                ),
              ],
              child: RxBuilder(
                builder: (_) {
                  final state = planoContasDetalhesState.value;
                  if (state is PlanoContasLoadingState) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return Form(
                    key: _formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Text('Ativo'),
                            Checkbox(
                              value: planoContas.ativo,
                              onChanged: (value) => setState(() {
                                planoContas.setAtivo(value);
                              }),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        DropdownMenu<int>(
                          label: const Text('Centro de Custo'),
                          enableFilter: true,
                          width: 700,
                          menuHeight: MediaQuery.sizeOf(context).height * 0.5,
                          errorText: errorText,
                          onSelected: (value) => _onSelected(value),
                          enabled: enabledCentroCusto,
                          initialSelection: planoContas.idCentroCusto,
                          dropdownMenuEntries: centrosCustos
                              .map((e) => DropdownMenuEntry(
                                    value: e.id,
                                    label: e.descricao.toString(),
                                  ))
                              .toList(),
                        ),
                        const SizedBox(height: 8),
                        CustomTextFormField(
                          labelText: 'Descrição',
                          initialValue: planoContas.descricao.toString(),
                          inputFormatters: [UpperCaseInputFormatter()],
                          validator: (_) => planoContas.descricao.validator(),
                          onChanged: (value) => planoContas.setDescricao(value),
                        ),
                        const SizedBox(height: 25),
                        Center(
                          child: SizedBox(
                            height: 40,
                            width: 100,
                            child: ElevatedButton(
                              child: const Text('Salvar'),
                              onPressed: () => _onPressed(),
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
      ),
    );
  }
}
