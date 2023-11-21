import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/atoms/banco_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/entities/banco.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/routes/banco_routes.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/states/banco_states.dart';
import 'package:autlog_erp_front/app/financeiro/routes/financeiro_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BancoDetalhesScreen extends StatefulWidget {
  const BancoDetalhesScreen({super.key, this.banco});

  final Banco? banco;

  @override
  State<BancoDetalhesScreen> createState() => _BancoDetalhesScreenState();
}

class _BancoDetalhesScreenState extends State<BancoDetalhesScreen> {
  late Banco banco;
  bool novoBanco = true;

  void _salvar(GlobalKey<FormState> formKey) {
    if (!formKey.currentState!.validate()) {
      return;
    }
    if (novoBanco) {
      salvarBanco.setValue(banco);
    } else {
      alterarBanco.setValue(banco);
    }
  }

  @override
  void initState() {
    super.initState();
    if (widget.banco == null) {
      banco = Banco.empty();
    } else {
      banco = widget.banco!;
      novoBanco = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(
          title: 'Banco Detalhes',
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.of(context).popAndPushNamed(
                '${FinanceiroRoutes.main}${BancoRoutes.main}${BancoRoutes.bancosDetalhes}'),
            icon: const Icon(Icons.add),
            tooltip: 'Novo banco',
          )
        ],
      ),
      body: RxCallback(
        effects: [
          rxObserver(
            () => bancoDetalhesState.value,
            effect: (state) {
              if (state is BancoSuccessState) {
                novoBanco = false;
                consultarBanco.setValue(banco.id.value);
                ScaffoldMessenger.of(context).showSnackBar(
                  customSnackBarSuccess(context, state.message),
                );
              }
              if (state is BancoErrorState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  customSnackBarError(context, state.message),
                );
              }
            },
          )
        ],
        child: Form(
          key: formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Align(
            alignment: Alignment.center,
            child: SizedBox(
              width: 800,
              child: ListView(
                padding: const EdgeInsets.only(top: 25),
                children: [
                  Row(
                    children: [
                      Text(
                        'Ativo:',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Color(
                              Theme.of(context).colorScheme.outline.value),
                        ),
                      ),
                      Checkbox(
                        value: banco.ativo,
                        onChanged: (value) {
                          setState(() => banco.setAtivo(value ?? false));
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      SizedBox(
                        width: 150,
                        child: CustomTextFormField(
                          labelText: 'Código',
                          initialValue: banco.id.toString(),
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          validator: (_) => banco.id.validator(),
                          onChanged: (value) => banco.setId(value),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  CustomTextFormField(
                    labelText: 'Nome',
                    initialValue: banco.nome.toString(),
                    validator: (_) => banco.nome.validator(),
                    onChanged: (value) => banco.setNome(value),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: SizedBox(
                      width: 150,
                      height: 40,
                      child: RxBuilder(
                        builder: (_) {
                          final state = bancoDetalhesState.value;
                          return ElevatedButton(
                            onPressed: state is BancoLoadingState
                                ? null
                                : () => _salvar(formKey),
                            child: state is BancoLoadingState
                                ? const SizedBox(
                                    height: 25,
                                    width: 25,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 3,
                                    ),
                                  )
                                : const Text('Salvar'),
                          );
                        },
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
