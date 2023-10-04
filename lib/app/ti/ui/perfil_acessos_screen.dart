import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_listtile_perfil.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/ti/domain/atoms/perfil_acessos_atoms.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/perfil_acessos_routes.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/ti_routes.dart';
import 'package:autlog_erp_front/app/ti/domain/states/perfil_acessos_states.dart';
import 'package:flutter/material.dart';

class PerfilAcessosScreen extends StatelessWidget {
  const PerfilAcessosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.select(() => [perfilAcessosTextState]);
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(title: 'Perfil Acessos'),
        actions: [
          IconButton(
            onPressed: () => Navigator.of(context).pushNamed(
                '${TiRoutes.main}${PerfilAcessosRoutes.main}${PerfilAcessosRoutes.perfilDetalhes}'),
            icon: const Icon(Icons.add),
            tooltip: 'Novo Perfil',
          )
        ],
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: SizedBox(
          width: 1000,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: 100,
                width: 600,
                child: Card(
                  margin: const EdgeInsets.symmetric(vertical: 15),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomTextFormField(
                            key: Key(perfilAcessosKeyState.value.toString()),
                            labelText: 'Nome perfil',
                            hintText: 'pesquisar pelo nome ou deixe em branco',
                            initialValue: perfilAcessosTextState.value,
                            onChanged: (value) =>
                                perfilAcessosTextState.setValue(value),
                          ),
                        ),
                        IconButton(
                            onPressed: () => perfilAcessosConsultarVarios
                                .setValue(perfilAcessosTextState.value ?? ''),
                            icon: const Icon(Icons.search)),
                      ],
                    ),
                  ),
                ),
              ),
              RxCallback(
                effects: [
                  rxObserver(
                    () => perfilAcessosState.value,
                    effect: (value) {
                      if (value is PerfilAcessosErrorState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            customSnackBarError(context, value.message));
                      }
                    },
                  ),
                ],
                child: RxBuilder(
                  builder: (_) {
                    final state = perfilAcessosState.value;
                    if (state is PerfilAcessosConsultarVariosSuccessState) {
                      final perfis = state.perfis;
                      return Expanded(
                        child: ListView.builder(
                          itemCount: perfis.length,
                          itemBuilder: (_, index) {
                            final perfil = perfis[index];
                            return Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 8.0),
                              child: CustomListTilePerfil(
                                title: perfil.nome,
                                status: perfil.ativo,
                                onTap: () => Navigator.of(context).pushNamed(
                                    '${TiRoutes.main}${PerfilAcessosRoutes.main}${PerfilAcessosRoutes.perfilDetalhes}',
                                    arguments: perfil),
                              ),
                            );
                          },
                        ),
                      );
                    }
                    if (state is PerfilAcessosConsultarSuccessState) {
                      final perfil = state.perfil;
                      return Expanded(
                        child: ListView(children: [
                          CustomListTilePerfil(
                            title: perfil.nome,
                            status: perfil.ativo,
                            onTap: () => Navigator.of(context).pushNamed(
                                '${TiRoutes.main}${PerfilAcessosRoutes.main}${PerfilAcessosRoutes.perfilDetalhes}',
                                arguments: perfil),
                          ),
                        ]),
                      );
                    }
                    if (state is PerfilAcessosLoadingState) {
                      return const Center(
                        child: LinearProgressIndicator(),
                      );
                    }
                    return Container();
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
