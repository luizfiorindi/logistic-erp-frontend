import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/atoms/conta_bancaria_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/entities/conta_bancaria.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/routes/conta_bancaria_routes.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/states/conta_bancaria_states.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/ui/custom_listtile_conta_bancaria.dart';
import 'package:autlog_erp_front/app/financeiro/routes/financeiro_routes.dart';
import 'package:flutter/material.dart';

class ContaBancariaScreen extends StatefulWidget {
  const ContaBancariaScreen({super.key});

  @override
  State<ContaBancariaScreen> createState() => _ContaBancariaScreenState();
}

class _ContaBancariaScreenState extends State<ContaBancariaScreen> {
  _consultar({required ativos, String? descricao}) {
    contaBancariaConsultarVarios.setValue((
      ativo: ativos,
      descricao: descricao ?? '',
    ));
  }

  _detalhesNavigation(BuildContext context, ContaBancaria? contaBancaria) {
    final detalhesRoute =
        '${FinanceiroRoutes.main}${ContaBancariaRoutes.main}${ContaBancariaRoutes.contaBancariaDetalhes}';
    Navigator.of(context).pushNamed(detalhesRoute, arguments: contaBancaria);
  }

  @override
  Widget build(BuildContext context) {
    context.select(() => [
          contaBancariaFiltroDescricao,
          contaBancariaFiltroAtivos,
          contaBancariaKeyDescricao,
          contaBancariaState,
        ]);
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(title: 'Contas Bancárias'),
        actions: [
          IconButton(
            onPressed: () => _detalhesNavigation(context, null),
            icon: const Icon(Icons.add),
            tooltip: 'Nova conta',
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
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: CustomTextFormField(
                                  key: Key(contaBancariaKeyDescricao.value
                                      .toString()),
                                  labelText: 'Descrição',
                                  hintText: 'Filtrar por descrição',
                                  initialValue:
                                      contaBancariaFiltroDescricao.value,
                                  onChanged: (value) =>
                                      contaBancariaFiltroDescricao.value =
                                          value,
                                ),
                              ),
                              const SizedBox(width: 5),
                              const Text('Ativos'),
                              Checkbox(
                                value: contaBancariaFiltroAtivos.value,
                                onChanged: (value) => setState(() =>
                                    contaBancariaFiltroAtivos.value =
                                        value ?? false),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: 100,
                            height: 40,
                            child: ElevatedButton(
                              onPressed: contaBancariaState.value
                                      is ContaBancariaLoadingState
                                  ? null
                                  : () => _consultar(
                                      ativos: contaBancariaFiltroAtivos.value,
                                      descricao:
                                          contaBancariaFiltroDescricao.value),
                              child: const Text('Consultar'),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                RxCallback(
                  effects: [
                    rxObserver(
                      () => contaBancariaState.value,
                      effect: (state) {
                        if (state is ContaBancariaConsultarErrorState) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            customSnackBarError(context, state.message),
                          );
                        }
                      },
                    )
                  ],
                  child: RxBuilder(
                    builder: (_) {
                      final state = contaBancariaState.value;
                      if (state is ContaBancariaConsultarVariosSuccessState) {
                        final contasBancaria = state.contasBancaria;
                        return Expanded(
                          child: ListView.separated(
                            padding: const EdgeInsets.symmetric(horizontal: 3),
                            itemCount: contasBancaria.length,
                            itemBuilder: (_, index) {
                              final conta = contasBancaria[index];
                              return CustomListTileContaBancaria(
                                title: conta.conta.toString(),
                                subtitle: conta.descricao.toString(),
                                status: conta.ativo,
                                onTap: () =>
                                    _detalhesNavigation(context, conta),
                              );
                            },
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 10),
                          ),
                        );
                      }
                      if (state is ContaBancariaConsultarSuccessState) {
                        final conta = state.contaBancaria;
                        return Expanded(
                          child: ListView.separated(
                            padding: const EdgeInsets.symmetric(horizontal: 3),
                            itemCount: 1,
                            itemBuilder: (_, index) {
                              return CustomListTileContaBancaria(
                                title: conta.conta.toString(),
                                subtitle: conta.descricao.toString(),
                                status: conta.ativo,
                                onTap: () =>
                                    _detalhesNavigation(context, conta),
                              );
                            },
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 10),
                          ),
                        );
                      }
                      if (state is ContaBancariaLoadingState) {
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
