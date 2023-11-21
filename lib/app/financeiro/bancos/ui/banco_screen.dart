import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/atoms/banco_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/routes/banco_routes.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/states/banco_states.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/ui/custom_listtile_banco.dart';
import 'package:autlog_erp_front/app/financeiro/routes/financeiro_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BancoScreen extends StatefulWidget {
  const BancoScreen({super.key});

  @override
  State<BancoScreen> createState() => _BancoScreenState();
}

class _BancoScreenState extends State<BancoScreen> {
  Ordenacao? ordenar = Ordenacao.id;
  final detalhesRoute =
      '${FinanceiroRoutes.main}${BancoRoutes.main}${BancoRoutes.bancosDetalhes}';

  void _consultar({required ativos, String? id, String? nome}) {
    consultarVariosBanco.setValue((
      ativo: ativos,
      id: id ?? '',
      nome: nome ?? '',
      sort: ordenar ?? Ordenacao.id
    ));
  }

  @override
  Widget build(BuildContext context) {
    context.select(() => [
          bancoState,
          filterAtivo,
          filterID,
          filterNome,
          keyNome,
          keyID,
        ]);
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(title: 'Bancos'),
        actions: [
          IconButton(
              onPressed: () => Navigator.of(context).pushNamed(detalhesRoute),
              icon: const Icon(Icons.add),
              tooltip: 'Novo banco'),
        ],
      ),
      body: Align(
        alignment: Alignment.center,
        child: SizedBox(
          width: 800,
          child: Column(
            children: [
              SizedBox(
                height: 200,
                child: Card(
                  margin: const EdgeInsets.only(top: 15),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: RadioListTile(
                                title: const Text('Ordernar por código'),
                                value: Ordenacao.id,
                                groupValue: ordenar,
                                onChanged: (value) {
                                  setState(() {
                                    ordenar = value;
                                  });
                                },
                              ),
                            ),
                            Expanded(
                              child: RadioListTile(
                                title: const Text('Ordenar por Nome'),
                                value: Ordenacao.nome,
                                groupValue: ordenar,
                                onChanged: (value) {
                                  setState(() => ordenar = value);
                                },
                              ),
                            ),
                            const Text('Ativos'),
                            Checkbox(
                                value: filterAtivo.value,
                                onChanged: (value) {
                                  setState(() =>
                                      filterAtivo.setValue(value ?? false));
                                }),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            SizedBox(
                              width: 200,
                              child: CustomTextFormField(
                                key: Key(keyID.value.toString()),
                                labelText: 'Código',
                                hintText: 'Filtrar por código',
                                initialValue: filterID.value,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly
                                ],
                                onChanged: (value) => filterID.setValue(value),
                              ),
                            ),
                            const SizedBox(width: 5),
                            Expanded(
                              child: CustomTextFormField(
                                key: Key(keyNome.value.toString()),
                                labelText: 'Nome',
                                hintText: 'Filtrar por nome',
                                initialValue: filterNome.value,
                                onChanged: (value) =>
                                    filterNome.setValue(value),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),
                        Center(
                          child: SizedBox(
                            height: 35,
                            child: ElevatedButton(
                                onPressed: bancoState.value is BancoLoadingState
                                    ? null
                                    : () => _consultar(
                                        ativos: filterAtivo.value,
                                        id: filterID.value,
                                        nome: filterNome.value),
                                child: const Text('Consultar')),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              RxCallback(
                effects: [
                  rxObserver(
                    () => bancoState.value,
                    effect: (state) {
                      if (state is BancoConsultarErrorState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            customSnackBarError(context, state.message));
                      }
                    },
                  )
                ],
                child: RxBuilder(
                  builder: (context) {
                    final state = bancoState.value;
                    if (state is BancoConsultarVariosSuccessState) {
                      final bancos = state.bancos;
                      return Expanded(
                        child: ListView.builder(
                            padding: const EdgeInsets.symmetric(vertical: 25),
                            itemCount: bancos.length,
                            itemBuilder: (_, index) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: CustomListTileBanco(
                                  title: bancos[index].id.toString(),
                                  subtitle: bancos[index].nome.toString(),
                                  status: bancos[index].ativo,
                                  onTap: () => Navigator.of(context).pushNamed(
                                      detalhesRoute,
                                      arguments: bancos[index]),
                                ),
                              );
                            }),
                      );
                    }
                    if (state is BancoConsultarSuccessState) {
                      final banco = state.banco;
                      return Expanded(
                        child: ListView(
                          padding: const EdgeInsets.symmetric(vertical: 25),
                          children: [
                            CustomListTileBanco(
                              title: banco.id.toString(),
                              subtitle: banco.nome.toString(),
                              status: banco.ativo,
                              onTap: () => Navigator.of(context)
                                  .pushNamed(detalhesRoute, arguments: banco),
                            ),
                          ],
                        ),
                      );
                    }
                    if (state is BancoLoadingState) {
                      return const Padding(
                        padding: EdgeInsets.only(top: 35),
                        child: Center(
                          child: CircularProgressIndicator(),
                        ),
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
