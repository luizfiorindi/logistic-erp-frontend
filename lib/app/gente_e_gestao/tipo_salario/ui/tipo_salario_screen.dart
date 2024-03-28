import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/routes/gente_e_gestao_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/atoms/tipo_salario_atoms.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/routes/tipo_salario_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/states/tipo_salario_states.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/ui/custom_listtile_tipo_salario.dart';
import 'package:flutter/material.dart';

class TipoSalarioScreen extends StatefulWidget {
  const TipoSalarioScreen({super.key});

  @override
  State<TipoSalarioScreen> createState() => _TipoSalarioScreenState();
}

class _TipoSalarioScreenState extends State<TipoSalarioScreen> {
  final detalhesRoute =
      '${GenteEGestaoRoutes.main}${TipoSalarioRoutes.main}${TipoSalarioRoutes.tipoSalarioDetalhes}';

  void _onPressed(bool? ativos, String? desc) {
    consultarVariosTipoSalario.setValue(
      (desc: desc, ativos: ativos ?? false),
    );
  }

  void _onDelete(BuildContext context, int id, String desc) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Excluir: $desc'),
          content: const Text('Confirma a exclusão desse tipo de salário?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                excluirTipoSalario.setValue(id);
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
        tipoSalarioState,
        descFiltroTipoSalario,
        ativoFiltroTipoSalario,
        keyDescFiltroTipoSalario,
      ],
    );
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(
          title: 'Tipo de Salário',
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.of(context).pushNamed(detalhesRoute),
            icon: const Icon(Icons.add),
            tooltip: 'Novo tipo de salário',
          )
        ],
      ),
      body: RxCallback(
        effects: [
          rxObserver(
            () => tipoSalarioState.value,
            effect: (state) {
              if (state is TipoSalarioFailureState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  customSnackBarError(context, state.message),
                );
              }
              if (state is TipoSalarioSuccessState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  customSnackBarSuccess(context, state.message),
                );
                final desc = descFiltroTipoSalario.value;
                final ativos = ativoFiltroTipoSalario.value ?? false;
                consultarVariosTipoSalario.setValue(
                  (ativos: ativos, desc: desc),
                );
              }
            },
          )
        ],
        child: Align(
          alignment: Alignment.center,
          child: Container(
            width: 600,
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                Card(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: CustomTextFormField(
                                key: Key(
                                  keyDescFiltroTipoSalario.value.toString(),
                                ),
                                labelText: 'Descrição',
                                initialValue: descFiltroTipoSalario.value,
                                onChanged: (value) =>
                                    descFiltroTipoSalario.setValue(value),
                              ),
                            ),
                            Checkbox(
                              value: ativoFiltroTipoSalario.value,
                              onChanged: (value) => setState(() {
                                ativoFiltroTipoSalario.setValue(value);
                              }),
                            ),
                            const Text('Ativos'),
                          ],
                        ),
                        const SizedBox(height: 25),
                        SizedBox(
                          width: 100,
                          height: 40,
                          child: ElevatedButton(
                            onPressed: tipoSalarioState.value
                                    is TipoSalarioLoadingState
                                ? null
                                : () => _onPressed(
                                      ativoFiltroTipoSalario.value,
                                      descFiltroTipoSalario.value,
                                    ),
                            child: const Text('Consultar'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                RxBuilder(
                  builder: (_) {
                    final state = tipoSalarioState.value;
                    if (state is TipoSalarioConsultarVariosSuccessState) {
                      final tipoSalarioList = state.tipoSalarioList;
                      return Expanded(
                        child: ListView.separated(
                            itemBuilder: (_, index) {
                              final tipoSalario = tipoSalarioList[index];
                              return CustomListTileTipoSalario(
                                title: tipoSalario.descricao.toString(),
                                subtitle: '',
                                status: tipoSalario.ativo,
                                onTap: () => Navigator.of(context).pushNamed(
                                  detalhesRoute,
                                  arguments: tipoSalario,
                                ),
                                onDelete: () => _onDelete(
                                  context,
                                  tipoSalario.id,
                                  tipoSalario.descricao.toString(),
                                ),
                              );
                            },
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 8),
                            itemCount: tipoSalarioList.length),
                      );
                    }
                    if (state is TipoSalarioConsultarSuccessState) {
                      return Expanded(
                        child: ListView.separated(
                            itemBuilder: (_, __) {
                              final tipoSalario = state.tipoSalario;
                              return CustomListTileTipoSalario(
                                title: tipoSalario.descricao.toString(),
                                subtitle: '',
                                status: tipoSalario.ativo,
                                onTap: () => Navigator.of(context).pushNamed(
                                  detalhesRoute,
                                  arguments: tipoSalario,
                                ),
                                onDelete: () => _onDelete(
                                  context,
                                  tipoSalario.id,
                                  tipoSalario.descricao.toString(),
                                ),
                              );
                            },
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 8),
                            itemCount: 1),
                      );
                    }
                    if (state is TipoSalarioLoadingState) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }
                    return Container();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
