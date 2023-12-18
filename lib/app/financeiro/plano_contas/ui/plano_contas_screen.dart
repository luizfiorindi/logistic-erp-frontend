import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/atoms/plano_contas_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/routes/plano_contas_routes.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/states/plano_contas_states.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/ui/custom_listtile_plano_contas.dart';
import 'package:autlog_erp_front/app/financeiro/routes/financeiro_routes.dart';
import 'package:flutter/material.dart';

class PlanoContasScreen extends StatefulWidget {
  const PlanoContasScreen({super.key});

  @override
  State<PlanoContasScreen> createState() => _PlanoContasScreenState();
}

class _PlanoContasScreenState extends State<PlanoContasScreen> {
  @override
  Widget build(BuildContext context) {
    context.select(() => [
          planoContasDescricaoFilter,
          planoContasAtivosFilter,
          planoContasDescricaoKey,
          planoContasState,
        ]);
    final planocontasDetalhesURL =
        '${FinanceiroRoutes.main}${PlanoContasRoutes.main}${PlanoContasRoutes.planoContasDetalhes}';
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(
          title: 'Plano de Contas',
        ),
        actions: [
          IconButton(
            onPressed: () =>
                Navigator.of(context).pushNamed(planocontasDetalhesURL),
            icon: const Icon(Icons.add),
            tooltip: 'Novo Plano de Contas',
          ),
        ],
      ),
      body: Align(
        alignment: Alignment.center,
        child: Padding(
          padding: const EdgeInsets.only(top: 10),
          child: SizedBox(
            width: 800,
            child: Column(
              children: [
                SizedBox(
                  height: 150,
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: CustomTextFormField(
                                  key: Key(
                                      planoContasDescricaoKey.value.toString()),
                                  labelText: 'Descrição',
                                  hintText: 'Filtrar por descrição',
                                  initialValue:
                                      planoContasDescricaoFilter.value,
                                  onChanged: (value) =>
                                      planoContasDescricaoFilter.value = value,
                                ),
                              ),
                              const SizedBox(width: 5),
                              const Text('Ativos'),
                              Checkbox(
                                value: planoContasAtivosFilter.value,
                                onChanged: (value) => setState(() {
                                  planoContasAtivosFilter.value =
                                      value ?? false;
                                }),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            height: 40,
                            width: 100,
                            child: ElevatedButton(
                                onPressed: planoContasState.value
                                        is PlanoContasLoadingState
                                    ? null
                                    : () {
                                        planoContasConsultarVarios.setValue((
                                          ativos: planoContasAtivosFilter.value,
                                          descricao:
                                              planoContasDescricaoFilter.value
                                        ));
                                      },
                                child: const Text('Consultar')),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                RxCallback(
                  effects: [
                    rxObserver(
                      () => planoContasState.value,
                      effect: (state) {
                        if (state is PlanoContasConsultarFailureState) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            customSnackBarError(context, state.message),
                          );
                        }
                      },
                    )
                  ],
                  child: RxBuilder(
                    builder: (_) {
                      final state = planoContasState.value;
                      if (state is PlanoContasConsultarVariosSuccessState) {
                        final planosContas = state.planosContas;
                        return Expanded(
                          child: ListView.separated(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 3,
                                vertical: 5,
                              ),
                              itemBuilder: (_, index) {
                                final planoContas = planosContas[index];
                                return CustomListTilePlanoContas(
                                  title: planoContas.descricao.toString(),
                                  subtitle: '',
                                  status: planoContas.ativo,
                                  onTap: () => Navigator.of(context).pushNamed(
                                      planocontasDetalhesURL,
                                      arguments: planoContas),
                                );
                              },
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 10),
                              itemCount: planosContas.length),
                        );
                      }
                      if (state is PlanoContasConsultarSuccessState) {
                        return Expanded(
                          child: ListView.separated(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 3,
                                vertical: 5,
                              ),
                              itemBuilder: (_, index) {
                                final planoContas = state.planoContas;
                                return CustomListTilePlanoContas(
                                  title: planoContas.descricao.toString(),
                                  subtitle: '',
                                  status: planoContas.ativo,
                                  onTap: () => Navigator.of(context).pushNamed(
                                      planocontasDetalhesURL,
                                      arguments: planoContas),
                                );
                              },
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 10),
                              itemCount: 1),
                        );
                      }
                      if (state is PlanoContasLoadingState) {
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
