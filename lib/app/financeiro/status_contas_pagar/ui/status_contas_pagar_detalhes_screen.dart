import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/components/upper_case_input_formatter.dart';
import 'package:autlog_erp_front/app/financeiro/routes/financeiro_routes.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/atoms/status_contas_pagar_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/entities/status_contas_pagar.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/routes/status_contas_pagar_routes.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/states/status_contas_pagar_states.dart';
import 'package:flutter/material.dart';

class StatusContasPagarDetalhesScreen extends StatefulWidget {
  final StatusContasPagar? statusContasPagar;

  const StatusContasPagarDetalhesScreen({super.key, this.statusContasPagar});

  @override
  State<StatusContasPagarDetalhesScreen> createState() =>
      _StatusContasPagarDetalhesScreenState();
}

class _StatusContasPagarDetalhesScreenState
    extends State<StatusContasPagarDetalhesScreen> {
  late StatusContasPagar statusContasPagar;
  final _formKey = GlobalKey<FormState>();
  final detalhesRoute =
      '${FinanceiroRoutes.main}${StatusContasPagarRoutes.main}${StatusContasPagarRoutes.detalhes}';

  void _onSuccess() {
    if (statusContasPagar.id > 0) {
      final id = statusContasPagar.id;
      consultarStatusContasPagar.setValue((id: id, descricao: ''));
    } else {
      final descricao = statusContasPagar.descricao.toString();
      consultarStatusContasPagar.setValue((id: -1, descricao: descricao));
    }
  }

  void _onPressed() {
    final validate = _formKey.currentState!.validate();
    if (validate) {
      if (statusContasPagar.id > 0) {
        alterarStatusContasPagar.setValue(statusContasPagar);
      } else {
        salvarStatusContasPagar.setValue(statusContasPagar);
      }
    }
  }

  @override
  void initState() {
    super.initState();
    statusContasPagar = widget.statusContasPagar ?? StatusContasPagar.empty();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(
          title: 'Status Contas a Pagar Detalhes',
        ),
        actions: [
          IconButton(
            onPressed: () =>
                Navigator.of(context).popAndPushNamed(detalhesRoute),
            icon: const Icon(Icons.add),
            tooltip: 'Novo status',
          ),
        ],
      ),
      body: Align(
        alignment: Alignment.center,
        child: Container(
          width: 600,
          padding: const EdgeInsets.all(10),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: RxCallback(
              effects: [
                rxObserver(
                  () => statusContasPagarDetalhesState.value,
                  effect: (state) {
                    if (state is StatusContasPagarFailureState) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        customSnackBarError(context, state.message),
                      );
                    }
                    if (state is StatusContasPagarSuccessState) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        customSnackBarSuccess(context, state.message),
                      );
                      _onSuccess();
                    }
                  },
                )
              ],
              child: RxBuilder(
                builder: (_) {
                  final state = statusContasPagarDetalhesState.value;
                  if (state is StatusContasPagarLoadingState) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return Column(
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            value: statusContasPagar.ativo,
                            onChanged: (value) => setState(() {
                              statusContasPagar.setAtivo(value);
                            }),
                          ),
                          const Text('Ativo'),
                        ],
                      ),
                      const SizedBox(height: 5),
                      CustomTextFormField(
                        labelText: 'Descrição',
                        initialValue: statusContasPagar.descricao.toString(),
                        inputFormatters: [UpperCaseInputFormatter()],
                        validator: (_) =>
                            statusContasPagar.descricao.validator(),
                        onChanged: (value) =>
                            statusContasPagar.setDescricao(value),
                      ),
                      const SizedBox(height: 25),
                      SizedBox(
                        width: 100,
                        height: 40,
                        child: ElevatedButton(
                          onPressed: _onPressed,
                          child: const Text('Salvar'),
                        ),
                      )
                    ],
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
