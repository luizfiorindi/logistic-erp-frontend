import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/routes/gente_e_gestao_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/atoms/tipo_conta_atoms.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/routes/tipo_conta_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/states/tipo_conta_states.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/ui/custom_listtile_tipo_conta.dart';
import 'package:flutter/material.dart';

class TipoContaScreen extends StatefulWidget {
  const TipoContaScreen({super.key});

  @override
  State<TipoContaScreen> createState() => _TipoContaScreenState();
}

class _TipoContaScreenState extends State<TipoContaScreen> {
  final detalhesRoute =
      '${GenteEGestaoRoutes.main}${TipoContaRoutes.main}${TipoContaRoutes.tipoContaDetalhes}';

  void _onPressed(bool ativos, String desc) {
    consultarVariosTipoConta.setValue((ativos: ativos, desc: desc));
  }

  void _onDelete(BuildContext context, int id, String desc) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Excluir: $desc'),
          content: const Text('Confirma a exclusão desse tipo de conta?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                excluirTipoConta.setValue(id);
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
        filtroDescricaoTipoConta,
        filtroAtivosTipoConta,
        keyDescricaoTipoConta,
      ],
    );
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(
          title: 'Tipo de Conta',
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.of(context).pushNamed(detalhesRoute),
            icon: const Icon(Icons.add),
            tooltip: 'Novo tipo de conta',
          ),
        ],
      ),
      body: Align(
        alignment: Alignment.center,
        child: Container(
          padding: const EdgeInsets.all(10),
          width: 600,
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
                              key: Key(keyDescricaoTipoConta.value.toString()),
                              labelText: 'Descrição',
                              initialValue: filtroDescricaoTipoConta.value,
                              onChanged: (value) =>
                                  filtroDescricaoTipoConta.value = value ?? '',
                            ),
                          ),
                          Checkbox(
                            value: filtroAtivosTipoConta.value,
                            onChanged: (value) => setState(() {
                              filtroAtivosTipoConta.value = value ?? false;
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
                          onPressed:
                              tipoContaState.value is TipoContaLoadingState
                                  ? null
                                  : () => _onPressed(
                                        filtroAtivosTipoConta.value,
                                        filtroDescricaoTipoConta.value,
                                      ),
                          child: const Text('Consultar'),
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
                    () => tipoContaState.value,
                    effect: (state) {
                      if (state is TipoContaFailureState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          customSnackBarError(context, state.message),
                        );
                      }
                      if (state is TipoContaSuccessState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          customSnackBarSuccess(context, state.message),
                        );
                        consultarVariosTipoConta.setValue(
                          (
                            ativos: filtroAtivosTipoConta.value,
                            desc: filtroDescricaoTipoConta.value
                          ),
                        );
                      }
                    },
                  ),
                ],
                child: RxBuilder(
                  builder: (_) {
                    final state = tipoContaState.value;
                    if (state is TipoContaConsultarVariosSuccessState) {
                      final tiposConta = state.tiposConta;
                      return Expanded(
                        child: ListView.separated(
                          itemBuilder: (_, index) {
                            final tipoConta = tiposConta[index];
                            return CustomListTileTipoConta(
                              status: tipoConta.ativo,
                              title: tipoConta.descricao.toString(),
                              subtitle: '',
                              onDelete: () => _onDelete(context, tipoConta.id,
                                  tipoConta.descricao.toString()),
                              onTap: () => Navigator.of(context).pushNamed(
                                  detalhesRoute,
                                  arguments: tipoConta),
                            );
                          },
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 8),
                          itemCount: tiposConta.length,
                        ),
                      );
                    }
                    if (state is TipoContaConsultarSuccessState) {
                      final tipoConta = state.tipoConta;
                      return Expanded(
                        child: ListView.separated(
                          itemBuilder: (_, index) {
                            return CustomListTileTipoConta(
                              status: tipoConta.ativo,
                              title: tipoConta.descricao.toString(),
                              subtitle: '',
                              onDelete: () => _onDelete(context, tipoConta.id,
                                  tipoConta.descricao.toString()),
                              onTap: () => Navigator.of(context).pushNamed(
                                  detalhesRoute,
                                  arguments: tipoConta),
                            );
                          },
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 8),
                          itemCount: 1,
                        ),
                      );
                    }
                    if (state is TipoContaLoadingState) {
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
