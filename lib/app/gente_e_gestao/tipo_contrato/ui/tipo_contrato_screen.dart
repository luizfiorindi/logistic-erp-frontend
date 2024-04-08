import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/routes/gente_e_gestao_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/atoms/tipo_contrato_atoms.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/routes/tipo_contrato_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/states/tipo_contrato_states.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/ui/custom_listtile_tipo_contrato.dart';
import 'package:flutter/material.dart';

class TipoContratoScreen extends StatefulWidget {
  const TipoContratoScreen({super.key});

  @override
  State<TipoContratoScreen> createState() => _TipoContratoScreenState();
}

class _TipoContratoScreenState extends State<TipoContratoScreen> {
  final detalhesRoute =
      '${GenteEGestaoRoutes.main}${TipoContratoRoutes.main}${TipoContratoRoutes.tipoContratoDetalhes}';

  void _onPressed() {
    final desc = descFiltroTipoContrato.value;
    final ativos = ativosFitroTipoContrato.value;
    consultarVariosTipoContrato.setValue((ativos: ativos, desc: desc));
  }

  void _onDelete(BuildContext context, int id, String desc) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Excluir $desc'),
          content: const Text('Confirma a exclusão desse tipo de contrato?'),
          actions: [
            TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Cancelar')),
            TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  excluirTipoContrato.setValue(id);
                },
                child: const Text('Confirmar')),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    context.select(
      () => [
        descFiltroTipoContrato,
        ativosFitroTipoContrato,
        keyDescTipoContrato,
        tipoContratoState,
      ],
    );
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(title: 'Tipo de Contrato'),
        actions: [
          IconButton(
            onPressed: () => Navigator.of(context).pushNamed(detalhesRoute),
            icon: const Icon(Icons.add),
            tooltip: 'Novo tipo de contrato',
          ),
        ],
      ),
      body: RxCallback(
        effects: [
          rxObserver(
            () => tipoContratoState.value,
            effect: (state) {
              if (state is TipoContratoFailureState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  customSnackBarError(context, state.message),
                );
              }
              if (state is TipoContratoSuccessState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  customSnackBarSuccess(context, state.message),
                );
                final ativos = ativosFitroTipoContrato.value;
                final desc = descFiltroTipoContrato.value;
                consultarVariosTipoContrato.setValue(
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
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: CustomTextFormField(
                                key: Key(keyDescTipoContrato.value.toString()),
                                labelText: 'Descrição',
                                initialValue: descFiltroTipoContrato.value,
                                onChanged: (value) => descFiltroTipoContrato
                                    .setValue(value ?? ''),
                              ),
                            ),
                            Checkbox(
                              value: ativosFitroTipoContrato.value,
                              onChanged: (value) => setState(() {
                                ativosFitroTipoContrato
                                    .setValue(value ?? false);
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
                            onPressed: tipoContratoState.value
                                    is TipoContratoLoadingState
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
                RxBuilder(
                  builder: (_) {
                    final state = tipoContratoState.value;
                    if (state is TipoContratoConsultarVariosSuccessState) {
                      final tipoContratoList = state.tipoContratoList;
                      return Expanded(
                        child: ListView.separated(
                            itemBuilder: (_, index) {
                              final tipoContrato = tipoContratoList[index];
                              return CustomListTileTipoContrato(
                                title: tipoContrato.descricao.toString(),
                                subtitle: '',
                                status: tipoContrato.ativo,
                                onTap: () => Navigator.of(context).pushNamed(
                                  detalhesRoute,
                                  arguments: tipoContrato,
                                ),
                                onDelete: () => _onDelete(
                                  context,
                                  tipoContrato.id,
                                  tipoContrato.descricao.toString(),
                                ),
                              );
                            },
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 8),
                            itemCount: tipoContratoList.length),
                      );
                    }
                    if (state is TipoContratoConsultarSuccessState) {
                      final tipoContrato = state.tipoContrato;
                      return Expanded(
                        child: ListView.separated(
                            itemBuilder: (_, index) {
                              return CustomListTileTipoContrato(
                                title: tipoContrato.descricao.toString(),
                                subtitle: '',
                                status: tipoContrato.ativo,
                                onTap: () => Navigator.of(context).pushNamed(
                                  detalhesRoute,
                                  arguments: tipoContrato,
                                ),
                                onDelete: () => _onDelete(
                                    context,
                                    tipoContrato.id,
                                    tipoContrato.descricao.toString()),
                              );
                            },
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 8),
                            itemCount: 1),
                      );
                    }
                    if (state is TipoContratoLoadingState) {
                      return const CircularProgressIndicator();
                    }
                    return Container();
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
