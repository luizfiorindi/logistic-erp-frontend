import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/atoms/centro_custo_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/routes/centro_custo_routes.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/states/centro_custo_states.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/ui/custom_listtile_centro_custo.dart';
import 'package:autlog_erp_front/app/financeiro/routes/financeiro_routes.dart';
import 'package:flutter/material.dart';

class CentroCustoScreen extends StatefulWidget {
  const CentroCustoScreen({super.key});

  @override
  State<CentroCustoScreen> createState() => _CentroCustoScreenState();
}

class _CentroCustoScreenState extends State<CentroCustoScreen> {
  final detalhesRoute =
      '${FinanceiroRoutes.main}${CentroCustoRoutes.main}${CentroCustoRoutes.centroCustoDetalhes}';
  void _consultar() {
    final descricao = centroCustoDescricaoFilter.value;
    final ativos = centroCustoAtivoFilter.value;
    centroCustoConsultarVarios.setValue((ativo: ativos, descricao: descricao));
  }

  @override
  Widget build(BuildContext context) {
    context.select(() => [
          centroCustoDescricaoFilter,
          centroCustoDescricaoKey,
          centroCustoAtivoFilter,
          centroCustoState,
        ]);
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(title: 'Centro de Custo'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).pushNamed(detalhesRoute);
            },
            icon: const Icon(Icons.add),
            tooltip: 'Novo centro de custo',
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
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: CustomTextFormField(
                                  key: Key(
                                      centroCustoDescricaoKey.value.toString()),
                                  labelText: 'Descrição',
                                  hintText: 'Filtrar por descrição',
                                  initialValue:
                                      centroCustoDescricaoFilter.value,
                                  onChanged: (value) =>
                                      centroCustoDescricaoFilter.value = value,
                                ),
                              ),
                              const SizedBox(width: 5),
                              const Text('Ativos '),
                              Checkbox(
                                value: centroCustoAtivoFilter.value,
                                onChanged: (value) {
                                  setState(() {
                                    centroCustoAtivoFilter.value =
                                        value ?? false;
                                  });
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: 100,
                            height: 40,
                            child: ElevatedButton(
                              onPressed: centroCustoState.value
                                      is CentroCustoLoadingState
                                  ? null
                                  : () => _consultar(),
                              child: const Text('Consultar'),
                            ),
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
                      () => centroCustoState.value,
                      effect: (state) {
                        if (state is CentroCustoConsultarFailureState) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            customSnackBarError(context, state.message),
                          );
                        }
                      },
                    ),
                  ],
                  child: RxBuilder(
                    builder: (_) {
                      final state = centroCustoState.value;
                      if (state is CentroCustoConsultarVariosSuccessState) {
                        final centrosCusto = state.centroCustos;
                        return Expanded(
                          child: ListView.separated(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 3,
                                vertical: 3,
                              ),
                              itemBuilder: (_, index) {
                                final cc = centrosCusto[index];
                                return CustomListTileCentroCusto(
                                  title: cc.descricao.toString(),
                                  subtitle: '',
                                  status: cc.ativo,
                                  onTap: () => Navigator.of(context).pushNamed(
                                    detalhesRoute,
                                    arguments: cc,
                                  ),
                                );
                              },
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 16),
                              itemCount: centrosCusto.length),
                        );
                      }
                      if (state is CentroCustoConsultarSuccessState) {
                        final cc = state.centroCusto;
                        return Expanded(
                          child: ListView.separated(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 3),
                              itemBuilder: (_, index) {
                                return CustomListTileCentroCusto(
                                  title: cc.descricao.toString(),
                                  subtitle: '',
                                  status: cc.ativo,
                                  onTap: () => Navigator.of(context).pushNamed(
                                    detalhesRoute,
                                    arguments: cc,
                                  ),
                                );
                              },
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 16),
                              itemCount: 1),
                        );
                      }
                      if (state is CentroCustoLoadingState) {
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
