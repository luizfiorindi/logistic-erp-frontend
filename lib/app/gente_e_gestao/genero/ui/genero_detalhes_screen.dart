import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/components/upper_case_input_formatter.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/atoms/genero_atoms.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/entities/genero.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/routes/genero_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/states/genero_states.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/routes/gente_e_gestao_routes.dart';
import 'package:flutter/material.dart';

class GeneroDetalhesScreen extends StatefulWidget {
  const GeneroDetalhesScreen({super.key, this.genero});

  final Genero? genero;

  @override
  State<GeneroDetalhesScreen> createState() => _GeneroDetalhesScreenState();
}

class _GeneroDetalhesScreenState extends State<GeneroDetalhesScreen> {
  final detalhesRoute =
      '${GenteEGestaoRoutes.main}${GeneroRoutes.main}${GeneroRoutes.generoDetalhes}';
  final _formKey = GlobalKey<FormState>();
  late Genero genero;

  void _onPressed() {
    final validado = _formKey.currentState!.validate();
    if (validado) {
      if (genero.id > 0) {
        alterarGenero.setValue(genero);
      } else {
        salvarGenero.setValue(genero);
      }
    }
  }

  @override
  void initState() {
    genero = widget.genero ?? Genero.empty();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(
          title: 'Gênero Detalhes',
        ),
        actions: [
          IconButton(
            onPressed: () =>
                Navigator.of(context).popAndPushNamed(detalhesRoute),
            icon: const Icon(Icons.add),
            tooltip: 'Novo gênero',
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
                () => generoDetalhesState.value,
                effect: (state) {
                  if (state is GeneroFailureState) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      customSnackBarError(context, state.message),
                    );
                  }
                  if (state is GeneroSuccessState) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      customSnackBarSuccess(context, state.message),
                    );
                    consultarGenero.setValue(
                      (id: genero.id, desc: genero.descricao.toString()),
                    );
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
                      const Text('Ativo:'),
                      Checkbox(
                        value: genero.ativo,
                        onChanged: (value) => setState(() {
                          genero.setAtivo(value);
                        }),
                      )
                    ],
                  ),
                  const SizedBox(height: 10),
                  CustomTextFormField(
                    labelText: 'Descrição',
                    initialValue: genero.descricao.toString(),
                    readOnly: genero.id > 0,
                    inputFormatters: [UpperCaseInputFormatter()],
                    validator: (_) => genero.descricao.validator(),
                    onChanged: (value) => genero.setDescricao(value),
                  ),
                  const SizedBox(height: 20),
                  RxBuilder(
                    builder: (context) {
                      final state = generoDetalhesState.value;
                      if (state is GeneroLoadingState) {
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
