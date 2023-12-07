import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/components/upper_case_input_formatter.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/atoms/centro_custo_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/entities/centro_custo.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/routes/centro_custo_routes.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/states/centro_custo_states.dart';
import 'package:autlog_erp_front/app/financeiro/routes/financeiro_routes.dart';
import 'package:flutter/material.dart';

class CentroCustoDetalhesScreen extends StatefulWidget {
  final CentroCusto? centroCusto;
  const CentroCustoDetalhesScreen({super.key, this.centroCusto});

  @override
  State<CentroCustoDetalhesScreen> createState() =>
      _CentroCustoDetalhesScreenState();
}

class _CentroCustoDetalhesScreenState extends State<CentroCustoDetalhesScreen> {
  final _formKey = GlobalKey<FormState>();
  late CentroCusto centroCusto;
  final detalhesRoute =
      '${FinanceiroRoutes.main}${CentroCustoRoutes.main}${CentroCustoRoutes.centroCustoDetalhes}';

  void _salvar() {
    final formValidated = _formKey.currentState!.validate();
    if (formValidated) {
      if (centroCusto.id > 0) {
        centroCustoAlterar.setValue(centroCusto);
      } else {
        centroCustoSalvar.setValue(centroCusto);
      }
    }
  }

  @override
  void initState() {
    super.initState();
    if (widget.centroCusto == null) {
      centroCusto = CentroCusto.empty();
    } else {
      centroCusto = widget.centroCusto!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(title: 'Centro de Custo Detalhes'),
        actions: [
          IconButton(
            onPressed: () =>
                Navigator.of(context).popAndPushNamed(detalhesRoute),
            icon: const Icon(Icons.add),
            tooltip: 'Novo centro de custo',
          ),
        ],
      ),
      body: Align(
        alignment: Alignment.center,
        child: Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: SizedBox(
              width: 600,
              child: Column(
                children: [
                  Row(
                    children: [
                      const Text('Ativo'),
                      Checkbox(
                        value: centroCusto.ativo,
                        onChanged: (value) => setState(() {
                          centroCusto.setAtivo(value);
                        }),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  CustomTextFormField(
                    labelText: 'Descrição',
                    initialValue: centroCusto.descricao.toString(),
                    validator: (_) => centroCusto.descricao.validator(),
                    inputFormatters: [UpperCaseInputFormatter()],
                    onChanged: (value) => centroCusto.setDescricao(value),
                  ),
                  const SizedBox(height: 25),
                  RxCallback(
                    effects: [
                      rxObserver(
                        () => centroCustoDetalhesState.value,
                        effect: (state) {
                          if (state is CentroCustoFailureState) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              customSnackBarError(context, state.message),
                            );
                          }
                          if (state is CentroCustoSuccessState) {
                            ScaffoldMessenger.of(context).showSnackBar(
                                customSnackBarSuccess(context, state.message));
                            if (centroCusto.id > 0) {
                              centroCustoConsultar.setValue(centroCusto.id);
                            } else {
                              centroCustoConsultarVarios
                                  .setValue((ativo: true, descricao: null));
                            }
                          }
                        },
                      ),
                    ],
                    child: RxBuilder(
                      builder: (_) {
                        final state = centroCustoDetalhesState.value;
                        if (state is CentroCustoLoadingState) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        return SizedBox(
                          width: 100,
                          height: 40,
                          child: ElevatedButton(
                            child: const Text('Salvar'),
                            onPressed: () => _salvar(),
                          ),
                        );
                      },
                    ),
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
