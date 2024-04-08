import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/components/upper_case_input_formatter.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/routes/gente_e_gestao_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/atoms/tipo_contrato_atoms.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/entities/tipo_contrato.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/routes/tipo_contrato_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/states/tipo_contrato_states.dart';
import 'package:flutter/material.dart';

class TipoContratoDetalhesScreen extends StatefulWidget {
  final TipoContrato? tipoContrato;

  const TipoContratoDetalhesScreen({super.key, this.tipoContrato});

  @override
  State<TipoContratoDetalhesScreen> createState() =>
      _TipoContratoDetalhesScreenState();
}

class _TipoContratoDetalhesScreenState
    extends State<TipoContratoDetalhesScreen> {
  final _formKey = GlobalKey<FormState>();
  final detalhesRoute =
      '${GenteEGestaoRoutes.main}${TipoContratoRoutes.main}${TipoContratoRoutes.tipoContratoDetalhes}';
  late TipoContrato tipoContrato;

  void _onpressed() {
    final validated = _formKey.currentState!.validate();
    if (validated) {
      if (tipoContrato.id > 0) {
        alterarTipoContrato.setValue(tipoContrato);
      } else {
        salvarTipoContrato.setValue(tipoContrato);
      }
    }
  }

  @override
  void initState() {
    super.initState();
    tipoContrato = widget.tipoContrato ?? TipoContrato.empty();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(
          title: 'Tipo de Contrato Detalhes',
        ),
        actions: [
          IconButton(
            onPressed: () =>
                Navigator.of(context).popAndPushNamed(detalhesRoute),
            icon: const Icon(Icons.add),
            tooltip: 'Novo tipo de contrato',
          ),
        ],
      ),
      body: RxCallback(
        effects: [
          rxObserver(
            () => tipoContratoDetalhesState.value,
            effect: (state) {
              if (state is TipoContratoSuccessState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  customSnackBarSuccess(context, state.message),
                );
                final id = tipoContrato.id;
                final desc = tipoContrato.descricao.toString();
                consultarTipoContrato.setValue((id: id, desc: desc));
              }
              if (state is TipoContratoFailureState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  customSnackBarError(context, state.message),
                );
              }
            },
          )
        ],
        child: Align(
          alignment: Alignment.center,
          child: Container(
            width: 600,
            padding: const EdgeInsets.all(10),
            child: Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                children: [
                  Row(
                    children: [
                      const Text('Ativo:'),
                      Checkbox(
                        value: tipoContrato.ativo,
                        onChanged: (value) => setState(() {
                          tipoContrato.setAtivo(value);
                        }),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  CustomTextFormField(
                    labelText: 'Descrição',
                    initialValue: tipoContrato.descricao.toString(),
                    validator: (_) => tipoContrato.descricao.validator(),
                    inputFormatters: [UpperCaseInputFormatter()],
                    readOnly: tipoContrato.id > 0,
                    onChanged: (value) => tipoContrato.setDescricao(value),
                  ),
                  const SizedBox(height: 25),
                  RxBuilder(
                    builder: (_) {
                      final state = tipoContratoDetalhesState.value;
                      if (state is TipoContratoLoadingState) {
                        return const CircularProgressIndicator();
                      }
                      return SizedBox(
                        width: 100,
                        height: 40,
                        child: ElevatedButton(
                          onPressed: () => _onpressed(),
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
