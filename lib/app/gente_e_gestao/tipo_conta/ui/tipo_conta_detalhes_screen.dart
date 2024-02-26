import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/components/upper_case_input_formatter.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/routes/gente_e_gestao_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/atoms/tipo_conta_atoms.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/entities/tipo_conta.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/routes/tipo_conta_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/states/tipo_conta_states.dart';
import 'package:flutter/material.dart';

class TipoContaDetalhesScreen extends StatefulWidget {
  const TipoContaDetalhesScreen({super.key, this.tipoConta});
  final TipoConta? tipoConta;

  @override
  State<TipoContaDetalhesScreen> createState() =>
      _TipoContaDetalhesScreenState();
}

class _TipoContaDetalhesScreenState extends State<TipoContaDetalhesScreen> {
  late TipoConta tipoConta;
  final _formKey = GlobalKey<FormState>();
  final detalhesRoute =
      '${GenteEGestaoRoutes.main}${TipoContaRoutes.main}${TipoContaRoutes.tipoContaDetalhes}';

  void _onPressed() {
    final validado = _formKey.currentState!.validate();
    if (validado) {
      if (tipoConta.id > 0) {
        alterarTipoConta.setValue(tipoConta);
      } else {
        salvarTipoConta.setValue(tipoConta);
      }
    }
  }

  @override
  void initState() {
    super.initState();
    tipoConta = widget.tipoConta ?? TipoConta.empty();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(
          title: 'Tipo de Conta Detalhes',
        ),
        actions: [
          IconButton(
            onPressed: () =>
                Navigator.of(context).popAndPushNamed(detalhesRoute),
            icon: const Icon(Icons.add),
            tooltip: 'Novo tipo de conta',
          ),
        ],
      ),
      body: Align(
        alignment: Alignment.center,
        child: Container(
          padding: const EdgeInsets.all(10),
          width: 600,
          child: RxCallback(
            effects: [
              rxObserver(
                () => tipoContaDetalhesState.value,
                effect: (state) {
                  if (state is TipoContaFailureState) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      customSnackBarError(context, state.message),
                    );
                  }
                  if (state is TipoContaSuccessState) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      customSnackBarSuccess(context, state.message),
                    );
                    final id = tipoConta.id > 0 ? tipoConta.id : -1;
                    final desc = tipoConta.descricao.toString();
                    consultarTipoConta.setValue((id: id, desc: desc));
                  }
                },
              )
            ],
            child: Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                children: [
                  Row(
                    children: [
                      const Text('Ativo'),
                      Checkbox(
                        value: tipoConta.ativo,
                        onChanged: (value) => setState(() {
                          tipoConta.setAtivo(value);
                        }),
                      )
                    ],
                  ),
                  const SizedBox(height: 5),
                  CustomTextFormField(
                    labelText: 'Descrição',
                    initialValue: tipoConta.descricao.toString(),
                    validator: (_) => tipoConta.descricao.validator(),
                    readOnly: tipoConta.id > 0,
                    inputFormatters: [UpperCaseInputFormatter()],
                    onChanged: (value) => tipoConta.setDescricao(value),
                  ),
                  const SizedBox(
                    height: 25,
                  ),
                  RxBuilder(
                    builder: (context) {
                      final state = tipoContaDetalhesState.value;
                      if (state is TipoContaLoadingState) {
                        return const CircularProgressIndicator();
                      }
                      return SizedBox(
                        width: 100,
                        height: 40,
                        child: ElevatedButton(
                          onPressed: () => _onPressed(),
                          child: const Text('Salvar'),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
