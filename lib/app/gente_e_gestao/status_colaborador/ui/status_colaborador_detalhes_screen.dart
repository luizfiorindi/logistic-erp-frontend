import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/components/upper_case_input_formatter.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/routes/gente_e_gestao_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/atoms/status_colaborador_atoms.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/entities/status_colaborador.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/routes/status_colaborador_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/states/status_colaborador_states.dart';
import 'package:flutter/material.dart';

class StatusColaboradorDetalhesScreen extends StatefulWidget {
  final StatusColaborador? statusColaborador;
  const StatusColaboradorDetalhesScreen({super.key, this.statusColaborador});

  @override
  State<StatusColaboradorDetalhesScreen> createState() =>
      _StatusColaboradorDetalhesScreenState();
}

class _StatusColaboradorDetalhesScreenState
    extends State<StatusColaboradorDetalhesScreen> {
  late StatusColaborador statusColaborador;
  final _formKey = GlobalKey<FormState>();
  final detalhesRoute = GenteEGestaoRoutes.main +
      StatusColaboradorRoutes.main +
      StatusColaboradorRoutes.statusColaboradorDetalhes;

  void _onPressed() {
    final validado = _formKey.currentState!.validate();
    if (validado) {
      if (statusColaborador.id > 0) {
        alterarStatusColaborador.setValue(statusColaborador);
      } else {
        salvarStatusColaborador.setValue(statusColaborador);
      }
    }
  }

  @override
  void initState() {
    super.initState();
    statusColaborador = widget.statusColaborador ?? StatusColaborador.empty();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(
          title: 'Status Colaborador Detalhes',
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
          child: RxCallback(
            effects: [
              rxObserver(
                () => statusColaboradorDetalhesState.value,
                effect: (state) {
                  if (state is StatusColaboradorSuccessState) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      customSnackBarSuccess(context, state.message),
                    );
                    consultarStatusColaborador.setValue(
                      (desc: statusColaborador.descricao.toString(), id: -1),
                    );
                  }
                  if (state is StatusColaboradorFailureState) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      customSnackBarError(context, state.message),
                    );
                  }
                },
              )
            ],
            child: RxBuilder(
              builder: (_) {
                final state = statusColaboradorDetalhesState.value;
                if (state is StatusColaboradorLoadingState) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                return Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Text('Ativo:'),
                          Checkbox(
                            value: statusColaborador.ativo,
                            onChanged: (value) => setState(() {
                              statusColaborador.setAtivo(value);
                            }),
                          )
                        ],
                      ),
                      Row(
                        children: [
                          const Text('Recebe Salário:'),
                          Checkbox(
                            value: statusColaborador.recebeSalario,
                            onChanged: (value) => setState(() {
                              statusColaborador.setRecebeSalario(value);
                            }),
                          )
                        ],
                      ),
                      const SizedBox(height: 5),
                      CustomTextFormField(
                        labelText: 'Descrição',
                        initialValue: statusColaborador.descricao.toString(),
                        validator: (_) =>
                            statusColaborador.descricao.validator(),
                        inputFormatters: [UpperCaseInputFormatter()],
                        readOnly: statusColaborador.id > 0,
                        onChanged: (value) =>
                            statusColaborador.setDescricao(value),
                      ),
                      const SizedBox(height: 25),
                      SizedBox(
                        height: 40,
                        width: 100,
                        child: ElevatedButton(
                          onPressed: () => _onPressed(),
                          child: const Text('Salvar'),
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
