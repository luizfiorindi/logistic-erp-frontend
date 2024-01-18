import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/atoms/categoria_caixinha_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/routes/categoria_caixinha_routes.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/states/categoria_caixinha_states.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/ui/custom_listtile_categoria_caixinha.dart';
import 'package:autlog_erp_front/app/financeiro/routes/financeiro_routes.dart';
import 'package:flutter/material.dart';

class CategoriaCaixinhaScreen extends StatefulWidget {
  const CategoriaCaixinhaScreen({super.key});

  @override
  State<CategoriaCaixinhaScreen> createState() =>
      _CategoriaCaixinhaScreenState();
}

class _CategoriaCaixinhaScreenState extends State<CategoriaCaixinhaScreen> {
  final detalhesRoute =
      '${FinanceiroRoutes.main}${CategoriaCaixinhaRoutes.main}${CategoriaCaixinhaRoutes.categoriaCaixinhaDetalhes}';

  void _onPressed() {
    final desc = descFilterCategoriaCaixinha.value ?? '';
    final ativo = ativoFilterCategoriaCaixinha.value;
    consultarVariosCategoriaCaixinha.setValue((desc: desc, ativo: ativo));
  }

  @override
  Widget build(BuildContext context) {
    context.select(
      () => [
        categoriaCaixinhaState,
        descFilterCategoriaCaixinha,
        ativoFilterCategoriaCaixinha,
        descKeyCategoriaCaixinha,
      ],
    );
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(title: 'Categoria Caixinha'),
        actions: [
          IconButton(
            onPressed: () => Navigator.of(context).pushNamed(detalhesRoute),
            icon: const Icon(Icons.add),
            tooltip: 'Nova categoria',
          ),
        ],
      ),
      body: Align(
        alignment: Alignment.center,
        child: Padding(
          padding: const EdgeInsets.only(top: 12),
          child: SizedBox(
            width: 800,
            child: Column(
              children: [
                SizedBox(
                  height: 150,
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(children: [
                        Row(
                          children: [
                            Expanded(
                              child: CustomTextFormField(
                                key: Key(
                                  descKeyCategoriaCaixinha.value.toString(),
                                ),
                                labelText: 'Descrição',
                                hintText: 'Pesquisar por descrição',
                                initialValue: descFilterCategoriaCaixinha.value,
                                onChanged: (value) =>
                                    descFilterCategoriaCaixinha.value = value,
                              ),
                            ),
                            const SizedBox(width: 5),
                            const Text('Ativos:'),
                            Checkbox(
                              value: ativoFilterCategoriaCaixinha.value,
                              onChanged: (value) => setState(
                                () {
                                  ativoFilterCategoriaCaixinha.value =
                                      value ?? false;
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: 100,
                          height: 40,
                          child: ElevatedButton(
                            onPressed: categoriaCaixinhaState.value
                                    is CategoriaCaixinhaLoadingState
                                ? null
                                : () => _onPressed(),
                            child: const Text('Consultar'),
                          ),
                        ),
                      ]),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                RxCallback(
                  effects: [
                    rxObserver(
                      () => categoriaCaixinhaState.value,
                      effect: (state) {
                        if (state is CategoriaCaixinhaConsultarErrorState) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            customSnackBarError(context, state.message),
                          );
                        }
                      },
                    ),
                  ],
                  child: RxBuilder(
                    builder: (_) {
                      final state = categoriaCaixinhaState.value;
                      if (state
                          is CategoriaCaixinhaConsultarVariosSuccessState) {
                        final categorias = state.categorias;
                        return Expanded(
                          child: ListView.separated(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 3,
                              ),
                              itemBuilder: (_, index) {
                                final categoria = categorias[index];
                                return CustomListTileCategoriaCaixinha(
                                  title: categoria.descricao,
                                  subtitle: '',
                                  status: categoria.ativo,
                                  onTap: () => Navigator.of(context).pushNamed(
                                    detalhesRoute,
                                    arguments: categoria,
                                  ),
                                );
                              },
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 8),
                              itemCount: categorias.length),
                        );
                      }
                      if (state is CategoriaCaixinhaConsultarSuccessState) {
                        final categoria = state.categoria;
                        return Expanded(
                          child: ListView.separated(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 3,
                              ),
                              itemBuilder: (_, index) {
                                return CustomListTileCategoriaCaixinha(
                                  title: categoria.descricao,
                                  subtitle: '',
                                  status: categoria.ativo,
                                  onTap: () => Navigator.of(context).pushNamed(
                                    detalhesRoute,
                                    arguments: categoria,
                                  ),
                                );
                              },
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 8),
                              itemCount: 1),
                        );
                      }
                      if (state is CategoriaCaixinhaLoadingState) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }
                      return Container();
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
