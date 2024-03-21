import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/routes/gente_e_gestao_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/atoms/status_colaborador_atoms.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/routes/status_colaborador_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/states/status_colaborador_states.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/ui/custom_listtile_status_colaborador.dart';
import 'package:flutter/material.dart';

class StatusColaboradorScreen extends StatefulWidget {
  const StatusColaboradorScreen({super.key});

  @override
  State<StatusColaboradorScreen> createState() =>
      _StatusColaboradorScreenState();
}

class _StatusColaboradorScreenState extends State<StatusColaboradorScreen> {
  final detalhesRoute = GenteEGestaoRoutes.main +
      StatusColaboradorRoutes.main +
      StatusColaboradorRoutes.statusColaboradorDetalhes;

  void _onPressed() {
    final ativos = ativoFiltroStatusColaborador.value;
    final desc = descricaoFiltroStatusColaborador.value ?? '';
    consultarVariosStatusColaborador.setValue((ativos: ativos, desc: desc));
  }

  void _onDelete(BuildContext context, int id, String desc) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Excluir: $desc'),
          content: const Text('Confirma a exclusão desse status?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                excluirStatusColaborador.setValue(id);
              },
              child: const Text('Confirmar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    context.select(
      () => [
        descricaoFiltroStatusColaborador,
        ativoFiltroStatusColaborador,
        keyDescricaoStatusColaborador,
        statusColaboradorState,
      ],
    );
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(
          title: 'Status Colaborador',
        ),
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
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              Card(
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: CustomTextFormField(
                              key: Key(keyDescricaoStatusColaborador.value
                                  .toString()),
                              labelText: 'Descrição',
                              initialValue:
                                  descricaoFiltroStatusColaborador.value,
                              onChanged: (value) =>
                                  descricaoFiltroStatusColaborador
                                      .setValue(value),
                            ),
                          ),
                          Checkbox(
                            value: ativoFiltroStatusColaborador.value,
                            onChanged: (value) => setState(() {
                              ativoFiltroStatusColaborador
                                  .setValue(value ?? false);
                            }),
                          ),
                          const Text('Ativos'),
                        ],
                      ),
                      const SizedBox(height: 25),
                      SizedBox(
                        height: 40,
                        width: 100,
                        child: ElevatedButton(
                          child: const Text('Consultar'),
                          onPressed: () => statusColaboradorState.value
                                  is StatusColaboradorLoadingState
                              ? null
                              : _onPressed(),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 25),
              RxCallback(
                effects: [
                  rxObserver(
                    () => statusColaboradorState.value,
                    effect: (state) {
                      if (state is StatusColaboradorSuccessState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          customSnackBarSuccess(context, state.message),
                        );
                        _onPressed();
                      }
                      if (state is StatusColaboradorFailureState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          customSnackBarError(context, state.message),
                        );
                      }
                    },
                  )
                ],
                child: RxBuilder(
                  builder: (context) {
                    final state = statusColaboradorState.value;
                    if (state is StatusColaboradorConsultarVariosSuccessState) {
                      final statusColaboradorList = state.statusColaboradorList;
                      return Expanded(
                        child: ListView.separated(
                          itemCount: statusColaboradorList.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 8),
                          itemBuilder: (_, index) {
                            final statusColaborador =
                                statusColaboradorList[index];
                            return CustomListTileStatusColaborador(
                              title: statusColaborador.descricao.toString(),
                              subtitle: '',
                              status: statusColaborador.ativo,
                              onTap: () => Navigator.of(context).pushNamed(
                                detalhesRoute,
                                arguments: statusColaborador,
                              ),
                              onDelete: () => _onDelete(
                                context,
                                statusColaborador.id,
                                statusColaborador.descricao.toString(),
                              ),
                            );
                          },
                        ),
                      );
                    }
                    if (state is StatusColaboradorConsultarSuccessState) {
                      final statusColaborador = state.statusColaborador;
                      return Expanded(
                        child: ListView.separated(
                          itemCount: 1,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 8),
                          itemBuilder: (_, index) {
                            return CustomListTileStatusColaborador(
                              title: statusColaborador.descricao.toString(),
                              subtitle: '',
                              status: statusColaborador.ativo,
                              onTap: () => Navigator.of(context).pushNamed(
                                detalhesRoute,
                                arguments: statusColaborador,
                              ),
                              onDelete: () => _onDelete(
                                context,
                                statusColaborador.id,
                                statusColaborador.descricao.toString(),
                              ),
                            );
                          },
                        ),
                      );
                    }
                    if (state is StatusColaboradorLoadingState) {
                      return const CircularProgressIndicator();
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
