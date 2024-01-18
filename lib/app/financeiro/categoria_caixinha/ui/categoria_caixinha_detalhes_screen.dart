import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/components/upper_case_input_formatter.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/atoms/categoria_caixinha_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/entities/categoria_caixinha.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/routes/categoria_caixinha_routes.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/states/categoria_caixinha_states.dart';
import 'package:autlog_erp_front/app/financeiro/routes/financeiro_routes.dart';
import 'package:flutter/material.dart';

class CategoriaCaixinhaDetalhesScreen extends StatefulWidget {
  final CategoriaCaixinha? categoria;

  const CategoriaCaixinhaDetalhesScreen({super.key, this.categoria});

  @override
  State<CategoriaCaixinhaDetalhesScreen> createState() =>
      _CategoriaCaixinhaDetalhesScreenState();
}

class _CategoriaCaixinhaDetalhesScreenState
    extends State<CategoriaCaixinhaDetalhesScreen> {
  late CategoriaCaixinha categoria;
  final _formKey = GlobalKey<FormState>();
  final detalhesRoute =
      '${FinanceiroRoutes.main}${CategoriaCaixinhaRoutes.main}${CategoriaCaixinhaRoutes.categoriaCaixinhaDetalhes}';

  void _onSubmit() {
    final validate = _formKey.currentState!.validate();
    if (!validate) return;
    if (categoria.id > 0) {
      alterarCategoriaCaixinha.setValue(categoria);
    } else {
      salvarCategoriaCaixinha.setValue(categoria);
    }
  }

  @override
  void initState() {
    super.initState();
    categoria = widget.categoria ?? CategoriaCaixinha.empty();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(
          title: 'Categoria Caixinha Detalhes',
        ),
        actions: [
          IconButton(
            onPressed: () =>
                Navigator.of(context).popAndPushNamed(detalhesRoute),
            icon: const Icon(Icons.add),
            tooltip: 'Nova categoria',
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
                      const Text('Ativo:'),
                      Checkbox(
                        value: categoria.ativo,
                        onChanged: (value) => setState(() {
                          categoria.setAtivo(value);
                        }),
                      )
                    ],
                  ),
                  CustomTextFormField(
                    labelText: 'Descrição',
                    initialValue: categoria.descricao,
                    validator: (_) => categoria.validar(),
                    inputFormatters: [UpperCaseInputFormatter()],
                    onChanged: (value) => categoria.setDescricao(value),
                  ),
                  const SizedBox(height: 20),
                  RxCallback(
                    effects: [
                      rxObserver(
                        () => categoriaCaixinhaDetalhesState.value,
                        effect: (state) {
                          if (state is CategoriaCaixinhaSuccessState) {
                            ScaffoldMessenger.of(context).showSnackBar(
                                customSnackBarSuccess(context, state.message));
                            if (categoria.id > 0) {
                              consultarCategoriaCaixinha.setValue(categoria.id);
                            } else {
                              consultarVariosCategoriaCaixinha
                                  .setValue((desc: '', ativo: categoria.ativo));
                            }
                          }
                          if (state is CategoriaCaixinhaErrorState) {
                            ScaffoldMessenger.of(context).showSnackBar(
                                customSnackBarError(context, state.message));
                          }
                        },
                      ),
                    ],
                    child: RxBuilder(
                      builder: (_) {
                        final state = categoriaCaixinhaDetalhesState.value;
                        if (state is CategoriaCaixinhaLoadingState) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        return SizedBox(
                          width: 100,
                          height: 40,
                          child: ElevatedButton(
                            child: const Text('Salvar'),
                            onPressed: () => _onSubmit(),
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
