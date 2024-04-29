import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/financeiro/routes/financeiro_routes.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/atoms/status_contas_pagar_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/routes/status_contas_pagar_routes.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/states/status_contas_pagar_states.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/ui/custom_listtile_status_contas_pagar.dart';
import 'package:flutter/material.dart';

class StatusContasPagarScreen extends StatefulWidget {
  const StatusContasPagarScreen({super.key});

  @override
  State<StatusContasPagarScreen> createState() =>
      _StatusContasPagarScreenState();
}

class _StatusContasPagarScreenState extends State<StatusContasPagarScreen> {
  final detalhesRoute =
      '${FinanceiroRoutes.main}${StatusContasPagarRoutes.main}${StatusContasPagarRoutes.detalhes}';

  void _onPressed() {
    final ativos = ativosFiltroStatusContasPagar.value;
    final descricao = descFiltroStatusContasPagar.value ?? '';
    consultarVariosStatusContasPagar.setValue(
      (ativos: ativos, descricao: descricao),
    );
  }

  void _onDeleted(BuildContext context, int id, String desc) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Excluir $desc'),
        content: const Text('Confirma a exclusão desse status?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              excluirStatusContasPagar.setValue(id);
            },
            child: const Text('Confirmar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    context.select(
      () => [
        descFiltroStatusContasPagar,
        ativosFiltroStatusContasPagar,
        keyDescFiltroStatusContasPagar,
        statusContasPagarState,
      ],
    );

    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(title: 'Status Contas a Pagar'),
        actions: [
          IconButton(
            onPressed: () => Navigator.of(context).pushNamed(detalhesRoute),
            icon: const Icon(Icons.add),
            tooltip: 'Novo status',
          ),
        ],
      ),
      body: Align(
        alignment: Alignment.center,
        child: Container(
          width: 600,
          padding: const EdgeInsetsDirectional.all(10),
          child: Column(
            children: [
              Card(
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsetsDirectional.all(8),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: CustomTextFormField(
                              key: Key(
                                keyDescFiltroStatusContasPagar.value.toString(),
                              ),
                              labelText: 'Descrição',
                              initialValue: descFiltroStatusContasPagar.value,
                              onChanged: (value) =>
                                  descFiltroStatusContasPagar.setValue(value),
                            ),
                          ),
                          const SizedBox(width: 5),
                          const Text('Ativos:'),
                          Checkbox(
                            value: ativosFiltroStatusContasPagar.value,
                            onChanged: (value) => ativosFiltroStatusContasPagar
                                .setValue(value ?? false),
                          ),
                        ],
                      ),
                      const SizedBox(height: 25),
                      SizedBox(
                        width: 100,
                        height: 40,
                        child: ElevatedButton(
                          onPressed: statusContasPagarState.value
                                  is StatusContasPagarLoadingState
                              ? null
                              : () => _onPressed(),
                          child: const Text('Consultar'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 25),
              RxCallback(
                effects: [
                  rxObserver(
                    () => statusContasPagarState.value,
                    effect: (state) {
                      if (state is StatusContasPagarFailureState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          customSnackBarError(context, state.message),
                        );
                      }
                      if (state is StatusContasPagarSuccessState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          customSnackBarSuccess(context, state.message),
                        );
                        _onPressed();
                      }
                    },
                  )
                ],
                child: RxBuilder(
                  builder: (_) {
                    final state = statusContasPagarState.value;
                    if (state is StatusContasPagarLoadingState) {
                      return const CircularProgressIndicator();
                    }
                    if (state is StatusContasPagarConsultarVariosSuccessState) {
                      final statusContasPagarList = state.statusContasPagarList;
                      return Expanded(
                        child: ListView.separated(
                            itemBuilder: (_, index) {
                              final statusContasPagar =
                                  statusContasPagarList[index];
                              return CustomListTileStatusContasPagar(
                                title: statusContasPagar.descricao.toString(),
                                subtitle: '',
                                status: statusContasPagar.ativo,
                                onTap: () => Navigator.of(context).pushNamed(
                                  detalhesRoute,
                                  arguments: statusContasPagar,
                                ),
                                onDelete: () => _onDeleted(
                                  context,
                                  statusContasPagar.id,
                                  statusContasPagar.descricao.toString(),
                                ),
                              );
                            },
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 5),
                            itemCount: statusContasPagarList.length),
                      );
                    }
                    if (state is StatusContasPagarConsultarSuccessState) {
                      final statusContasPagar = state.statusContasPagar;
                      return Expanded(
                        child: ListView.separated(
                            itemBuilder: (_, __) {
                              return CustomListTileStatusContasPagar(
                                title: statusContasPagar.descricao.toString(),
                                subtitle: '',
                                status: statusContasPagar.ativo,
                                onTap: () => Navigator.of(context).pushNamed(
                                  detalhesRoute,
                                  arguments: statusContasPagar,
                                ),
                                onDelete: () => _onDeleted(
                                  context,
                                  statusContasPagar.id,
                                  statusContasPagar.descricao.toString(),
                                ),
                              );
                            },
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 5),
                            itemCount: 1),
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
    );
  }
}
