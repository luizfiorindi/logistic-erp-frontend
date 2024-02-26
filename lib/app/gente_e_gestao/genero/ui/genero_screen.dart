import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/atoms/genero_atoms.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/routes/genero_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/states/genero_states.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/ui/custom_listtile_genero.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/routes/gente_e_gestao_routes.dart';
import 'package:flutter/material.dart';

class GeneroScreen extends StatefulWidget {
  const GeneroScreen({super.key});

  @override
  State<GeneroScreen> createState() => _GeneroScreenState();
}

class _GeneroScreenState extends State<GeneroScreen> {
  final detalhesRoute =
      '${GenteEGestaoRoutes.main}${GeneroRoutes.main}${GeneroRoutes.generoDetalhes}';

  void _onPressed() {
    final ativos = filtroAtivoGenero.value;
    final desc = filtroDescGenero.value ?? '';
    consultarVariosGenero.setValue((ativos: ativos, desc: desc));
  }

  void _onDelete(BuildContext context, int id, String desc) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Excluir: $desc'),
        content: const Text('Confirma a exclusão desse gênero?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              excluirGenero.setValue(id);
              Navigator.of(context).pop();
            },
            child: const Text('Confirmar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    context.select(() => [
          filtroDescGenero,
          descKeyGenero,
          filtroAtivoGenero,
          generoState,
        ]);
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(
          title: 'Gênero',
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.of(context).pushNamed(detalhesRoute),
            icon: const Icon(Icons.add),
            tooltip: 'Novo gênero',
          ),
        ],
      ),
      body: Align(
        alignment: Alignment.center,
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.all(10),
          width: 600,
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
                            key: Key(descKeyGenero.value.toString()),
                            labelText: 'Descrição',
                            hintText: 'filtrar pela descrição',
                            initialValue: filtroDescGenero.value,
                            onChanged: (value) =>
                                filtroDescGenero.setValue(value),
                          )),
                          const SizedBox(width: 5),
                          const Text('Ativos:'),
                          Checkbox(
                            value: filtroAtivoGenero.value,
                            onChanged: (value) => setState(() {
                              filtroAtivoGenero.setValue(value ?? false);
                            }),
                          )
                        ],
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: 100,
                        height: 40,
                        child: ElevatedButton(
                          onPressed: generoState.value is GeneroLoadingState
                              ? null
                              : () => _onPressed(),
                          child: const Text('Consultar'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),
              RxCallback(
                effects: [
                  rxObserver(
                    () => generoState.value,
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
                        final ativos = filtroAtivoGenero.value;
                        final desc = filtroDescGenero.value ?? '';
                        consultarVariosGenero.setValue(
                          (desc: desc, ativos: ativos),
                        );
                      }
                    },
                  )
                ],
                child: RxBuilder(
                  builder: (_) {
                    final state = generoState.value;
                    if (state is GeneroLoadingState) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }
                    if (state is GeneroConsultarVariosSuccessState) {
                      final generos = state.generos;
                      return Expanded(
                        child: ListView.separated(
                            itemBuilder: (_, index) {
                              final genero = generos[index];
                              return CustomListTileGenero(
                                title: genero.descricao.toString(),
                                subtitle: '',
                                status: genero.ativo,
                                onTap: () => Navigator.of(context).pushNamed(
                                  detalhesRoute,
                                  arguments: genero,
                                ),
                                onDelete: () => _onDelete(context, genero.id,
                                    genero.descricao.toString()),
                              );
                            },
                            separatorBuilder: (context, index) =>
                                const SizedBox(height: 8),
                            itemCount: generos.length),
                      );
                    }
                    if (state is GeneroConsultarSuccessState) {
                      final genero = state.genero;
                      return Expanded(
                        child: ListView.separated(
                            itemBuilder: (_, index) {
                              return CustomListTileGenero(
                                title: genero.descricao.toString(),
                                subtitle: '',
                                status: genero.ativo,
                                onTap: () => Navigator.of(context).pushNamed(
                                  detalhesRoute,
                                  arguments: genero,
                                ),
                                onDelete: () => _onDelete(context, genero.id,
                                    genero.descricao.toString()),
                              );
                            },
                            separatorBuilder: (context, index) =>
                                const SizedBox(height: 8),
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
