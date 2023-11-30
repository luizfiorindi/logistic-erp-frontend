import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/entities/banco.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/atoms/conta_bancaria_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/entities/conta_bancaria.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/routes/conta_bancaria_routes.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/states/conta_bancaria_states.dart';
import 'package:autlog_erp_front/app/financeiro/routes/financeiro_routes.dart';
import 'package:flutter/material.dart';

class ContaBancariaDetalhesScreen extends StatefulWidget {
  final ContaBancaria? contaBancaria;
  const ContaBancariaDetalhesScreen({super.key, this.contaBancaria});

  @override
  State<ContaBancariaDetalhesScreen> createState() =>
      _ContaBancariaDetalhesScreenState();
}

class _ContaBancariaDetalhesScreenState
    extends State<ContaBancariaDetalhesScreen> {
  final _formKey = GlobalKey<FormState>();
  late ContaBancaria contaBancaria;
  bool novaConta = true;
  String? errorText;
  final detalhesRoute =
      '${FinanceiroRoutes.main}${ContaBancariaRoutes.main}${ContaBancariaRoutes.contaBancariaDetalhes}';

  @override
  void initState() {
    super.initState();
    if (widget.contaBancaria == null) {
      contaBancaria = ContaBancaria.empty();
    } else {
      contaBancaria = widget.contaBancaria!;
      novaConta = false;
    }
    Future(() => contaBancariaConsultarBancos());
  }

  void _onSelected(int? value) {
    if (value == null) {
      setState(() => errorText = 'Banco é obrigatório');
    } else {
      setState(() {
        errorText = null;
        contaBancaria.setIdBanco(value);
      });
    }
  }

  void _onPressed() {
    bool formValidate = _formKey.currentState!.validate();
    if (contaBancaria.idBanco < 1) {
      formValidate = false;
      _onSelected(null);
    }
    if (formValidate) {
      if (novaConta) {
        contaBancariaSalvar.setValue(contaBancaria);
      } else {
        contaBancariaAlterar.setValue(contaBancaria);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bancos = context.select(() => contaBancariaBancos.value);
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(title: 'Conta Bancária Detalhes'),
        actions: [
          IconButton(
            onPressed: () =>
                Navigator.of(context).popAndPushNamed(detalhesRoute),
            icon: const Icon(Icons.add),
            tooltip: 'Nova Conta',
          )
        ],
      ),
      body: Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: SizedBox(
                    width: 800,
                    child: RxCallback(
                      effects: [
                        rxObserver(
                          () => contaBancariaDetalhesState.value,
                          effect: (state) {
                            if (state is ContaBancariaErrorState) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                  customSnackBarError(context, state.message));
                            }
                            if (state is ContaBancariaConsultarBancosError) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                  customSnackBarError(context, state.message));
                            }
                            if (state is ContaBancariaSuccessState) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                  customSnackBarSuccess(
                                      context, state.message));
                              if (novaConta) {
                                contaBancariaConsultarVarios
                                    .setValue((ativo: true, descricao: ''));
                              } else {
                                contaBancariaConsultar
                                    .setValue(contaBancaria.id);
                              }
                            }
                          },
                        )
                      ],
                      child: RxBuilder(
                        builder: (context) {
                          final state = contaBancariaDetalhesState.value;
                          if (state is ContaBancariaLoadingState) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Text('Ativo'),
                                  Checkbox(
                                    value: contaBancaria.ativo,
                                    onChanged: (value) => setState(
                                        () => contaBancaria.setAtivo(value)),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              DropdownMenu<int>(
                                label: const Text('Banco'),
                                menuHeight:
                                    MediaQuery.sizeOf(context).height * 0.5,
                                enableFilter: true,
                                errorText: errorText,
                                onSelected: (value) => _onSelected(value),
                                width: 700,
                                initialSelection: contaBancaria.idBanco,
                                dropdownMenuEntries: bancos
                                    .map<DropdownMenuEntry<int>>(
                                      (Banco e) => DropdownMenuEntry(
                                        value: e.id.value,
                                        label:
                                            '${e.id.toString()} - ${e.nome.toString()}',
                                      ),
                                    )
                                    .toList(),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Expanded(
                                    child: CustomTextFormField(
                                      labelText: 'Conta',
                                      initialValue:
                                          contaBancaria.conta.toString(),
                                      validator: (_) =>
                                          contaBancaria.conta.validator(),
                                      onChanged: (value) =>
                                          contaBancaria.setConta(value),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    flex: 2,
                                    child: CustomTextFormField(
                                      labelText: 'Descrição',
                                      initialValue:
                                          contaBancaria.descricao.toString(),
                                      validator: (_) =>
                                          contaBancaria.descricao.validator(),
                                      onChanged: (value) =>
                                          contaBancaria.setDescricao(value),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              Center(
                                child: SizedBox(
                                  height: 40,
                                  width: 100,
                                  child: ElevatedButton(
                                    onPressed: () => _onPressed(),
                                    child: const Text('Salvar'),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ))),
          )),
    );
  }
}
