import 'dart:async';

import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/cpf_input_formatter.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/atoms/colaborador_atoms.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/routes/colaborador_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/states/colaborador_states.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/ui/custom_listtile_colaborador.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/routes/gente_e_gestao_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/entities/status_colaborador.dart';
import 'package:flutter/material.dart';

class ColaboradorScreen extends StatefulWidget {
  const ColaboradorScreen({super.key});

  @override
  State<ColaboradorScreen> createState() => _ColaboradorScreenState();
}

class _ColaboradorScreenState extends State<ColaboradorScreen> {
  final detalhesRoute =
      '${GenteEGestaoRoutes.main}${ColaboradorRoutes.main}${ColaboradorRoutes.detalhes}';
  List<DropdownMenuItem> _getStatus(List<StatusColaborador> status) {
    final List<DropdownMenuItem> list = [];
    list.add(
      const DropdownMenuItem(
        value: null,
        child: Text('Status'),
      ),
    );
    for (final e in status) {
      final item = DropdownMenuItem(
        value: e.id,
        child: Text(e.descricao.toString()),
      );
      list.add(item);
    }
    return list;
  }

  void _onPressed(BuildContext context) {
    final cpf = filtroColaboradorCpf.value.toString().isEmpty
        ? null
        : filtroColaboradorCpf.value;
    final nome = filtroColaboradorNome.value.toString().isEmpty
        ? null
        : filtroColaboradorNome.value;
    final status = filtroColaboradorStatus.value;
    if (cpf == null && nome == null && status == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        customSnackBarError(
            context, 'Selecione um ou mais filtros para consulta'),
      );
    } else {
      consultarVariosColaborador.setValue(
        (cpf: cpf, nome: nome, idStatus: status),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    Future(() => colaboradorGetStatus());
  }

  @override
  Widget build(BuildContext context) {
    context.select(() => [
          filtroColaboradorCpf,
          filtroColaboradorNome,
          filtroColaboradorStatus,
          keyColaboradorCpf,
          keyColaboradorNome,
          colaboradorState,
        ]);
    final status = context.select(() => colaboradorStatus.value);
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(
          title: 'Colaborador',
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.of(context).pushNamed(detalhesRoute),
            icon: const Icon(Icons.add),
            tooltip: 'Novo colaborador',
          )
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
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Center(
                        child:
                            Text('Preencha um ou mais filtros para consulta'),
                      ),
                      RxBuilder(
                        builder: (_) {
                          final state = colaboradorConsultasState.value;
                          if (state is ColaboradorLoadingState) {
                            return const CircularProgressIndicator();
                          }
                          return DropdownButton(
                            items: _getStatus(status),
                            value: filtroColaboradorStatus.value,
                            onChanged: (value) =>
                                filtroColaboradorStatus.setValue(value),
                          );
                        },
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: 150,
                        child: CustomTextFormField(
                          key: Key(keyColaboradorCpf.value.toString()),
                          labelText: 'CPF',
                          initialValue: filtroColaboradorCpf.value,
                          inputFormatters: [CPFInputFormatter.getFormatter()],
                          onChanged: (value) {
                            final newValue =
                                CPFInputFormatter.getUnformatter(value);
                            filtroColaboradorCpf
                                .setValueWithoutReaction(newValue);
                          },
                        ),
                      ),
                      const SizedBox(height: 10),
                      CustomTextFormField(
                        labelText: 'Nome',
                        initialValue: filtroColaboradorNome.value,
                        onChanged: (value) =>
                            filtroColaboradorNome.setValue(value),
                      ),
                      const SizedBox(height: 20),
                      Center(
                        child: SizedBox(
                          height: 40,
                          width: 100,
                          child: ElevatedButton(
                            onPressed: colaboradorState.value
                                    is ColaboradorLoadingState
                                ? null
                                : () => _onPressed(context),
                            child: const Text('Consultar'),
                          ),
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
                    () => colaboradorState.value,
                    effect: (state) {
                      if (state is ColaboradorFailureState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          customSnackBarError(context, state.message),
                        );
                      }
                    },
                  ),
                  rxObserver(
                    () => colaboradorConsultasState.value,
                    effect: (state) {
                      if (state is ColaboradorFailureState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          customSnackBarError(context, state.message),
                        );
                      }
                    },
                  )
                ],
                child: RxBuilder(
                  builder: (_) {
                    final state = colaboradorState.value;
                    if (state is ColaboradorLoadingState) {
                      return const CircularProgressIndicator();
                    }
                    if (state is ColaboradorConsultarVariosSuccessState) {
                      final colaboradores = state.colaboradores;
                      return Expanded(
                        child: ListView.separated(
                            itemBuilder: (_, index) {
                              final colaborador = colaboradores[index];
                              return CustomListTileColaborador(
                                title: colaborador.nome.toString(),
                                subtitle: colaborador.cpf.formattedValue,
                                onTap: () => Navigator.of(context).pushNamed(
                                  detalhesRoute,
                                  arguments: colaborador,
                                ),
                              );
                            },
                            separatorBuilder: (context, index) =>
                                const SizedBox(height: 5),
                            itemCount: colaboradores.length),
                      );
                    }
                    if (state is ColaboradorConsultarSuccessState) {
                      final colaborador = state.colaborador;
                      return Expanded(
                        child: ListView.separated(
                            itemBuilder: (_, __) {
                              return CustomListTileColaborador(
                                title: colaborador.nome.toString(),
                                subtitle: colaborador.cpf.formattedValue,
                                onTap: () => Navigator.of(context).pushNamed(
                                  detalhesRoute,
                                  arguments: colaborador,
                                ),
                              );
                            },
                            separatorBuilder: (context, index) =>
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
