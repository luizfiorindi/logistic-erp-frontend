import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/components/upper_case_input_formatter.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/routes/gente_e_gestao_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/atoms/tipo_salario_atoms.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/entities/tipo_salario.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/routes/tipo_salario_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/states/tipo_salario_states.dart';
import 'package:flutter/material.dart';

class TipoSalarioDetalhesScreen extends StatefulWidget {
  const TipoSalarioDetalhesScreen({super.key, this.tipoSalario});
  final TipoSalario? tipoSalario;

  @override
  State<TipoSalarioDetalhesScreen> createState() =>
      _TipoSalarioDetalhesScreenState();
}

class _TipoSalarioDetalhesScreenState extends State<TipoSalarioDetalhesScreen> {
  late TipoSalario tipoSalario;
  final _formKey = GlobalKey<FormState>();
  final detalhesRoute =
      '${GenteEGestaoRoutes.main}${TipoSalarioRoutes.main}${TipoSalarioRoutes.tipoSalarioDetalhes}';

  void _onPressed() {
    final validated = _formKey.currentState!.validate();
    if (validated) {
      if (tipoSalario.id > 0) {
        alterarTipoSalario.setValue(tipoSalario);
      } else {
        salvarTipoSalario.setValue(tipoSalario);
      }
    }
  }

  @override
  void initState() {
    super.initState();
    tipoSalario = widget.tipoSalario ?? TipoSalario.empty();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(
          title: 'Tipo Salário Detalhes',
        ),
        actions: [
          IconButton(
            onPressed: () =>
                Navigator.of(context).popAndPushNamed(detalhesRoute),
            icon: const Icon(Icons.add),
            tooltip: 'Novo tipo de salário',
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
                () => tipoSalarioDetalhesState.value,
                effect: (state) {
                  if (state is TipoSalarioSuccessState) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      customSnackBarSuccess(context, state.message),
                    );
                    final id = tipoSalario.id;
                    final desc = id > 0 ? '' : tipoSalario.descricao.toString();
                    consultarTipoSalario.setValue((id: id, desc: desc));
                  }
                  if (state is TipoSalarioFailureState) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      customSnackBarError(context, state.message),
                    );
                  }
                },
              ),
            ],
            child: RxBuilder(
              builder: (context) {
                final state = tipoSalarioDetalhesState.value;
                if (state is TipoSalarioLoadingState) {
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
                            value: tipoSalario.ativo,
                            onChanged: (value) => setState(() {
                              tipoSalario.setAtivo(value);
                            }),
                          )
                        ],
                      ),
                      const SizedBox(height: 10),
                      CustomTextFormField(
                        labelText: 'Descrição',
                        initialValue: tipoSalario.descricao.toString(),
                        validator: (_) => tipoSalario.descricao.validator(),
                        inputFormatters: [UpperCaseInputFormatter()],
                        readOnly: tipoSalario.id > 0,
                        onChanged: (value) => tipoSalario.setDescricao(value),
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
