import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/components/custom_url_launcher.dart';
import 'package:autlog_erp_front/app/components/date_input_formatter.dart';
import 'package:autlog_erp_front/app/components/monetary_convert_formatter.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/atoms/caixinha_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/entities/caixinha.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/models/caixinha_consultar_filtros.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/routes/caixinha_routes.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/states/caixinha_states.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/ui/custom_table_lancamentos_caixinha.dart';
import 'package:autlog_erp_front/app/financeiro/routes/financeiro_routes.dart';
import 'package:autlog_erp_front/app/financeiro/value_objects/tipo_caixinha.dart';
import 'package:flutter/material.dart';

class CaixinhaScreen extends StatefulWidget {
  const CaixinhaScreen({super.key});

  @override
  State<CaixinhaScreen> createState() => _CaixinhaScreenState();
}

class _CaixinhaScreenState extends State<CaixinhaScreen> {
  final filtros = CaixinhaConsultarFiltros.empty();
  final _formKey = GlobalKey<FormState>();
  final dateInputFormatter = DateInputFormatter();
  final urlLauncher = CustomURLLauncher();
  final _textLabelStyle = TextStyle(
    color: Color(Colors.black87.value),
    fontSize: 20,
    fontWeight: FontWeight.w700,
  );
  final _textValueStyle = TextStyle(
    color: Color(Colors.black.value),
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );
  final _textTotalLabelStyle = TextStyle(
    color: Color(Colors.black87.value),
    fontSize: 15,
    fontWeight: FontWeight.w700,
  );

  final _textTotalValueStyle = TextStyle(
    color: Color(Colors.black.value),
    fontSize: 15,
    fontWeight: FontWeight.w600,
  );

  final lancamentoRoute =
      '${FinanceiroRoutes.main}${CaixinhaRoutes.main}${CaixinhaRoutes.lancamentoCaixinha}';

  void _onPressed() {
    final validado = _formKey.currentState!.validate();
    if (validado) {
      consultarCaixinha.setValue(filtros);
    }
  }

  void _exportXLS(List<Caixinha> creditos, List<Caixinha> debitos,
      TipoCaixinhaValores tipo) {
    if (creditos.isEmpty && debitos.isEmpty) return;

    switch (tipo) {
      case TipoCaixinhaValores.credito:
        exportarXLSCreditosCaixinha.setValue(creditos);
        break;
      case TipoCaixinhaValores.debito:
        exportarXLSDebitosCaixinha.setValue(debitos);
        break;
      case TipoCaixinhaValores.geral:
        exportarXLSGeralCaixinha
            .setValue((creditos: creditos, debitos: debitos));
        break;
    }
  }

  @override
  void initState() {
    super.initState();
    Future(() => consultarCaixinhaCategorias());
  }

  @override
  Widget build(BuildContext context) {
    final categorias = context.select(() => caixinhaCategorias.value);
    final descCategoria = context.select(() => caixinhaDescCategoria.value);
    final saldo = context.select(() => caixinhaSaldo.value);
    final creditos = context.select(() => caixinhaCreditos.value);
    final debitos = context.select(() => caixinhaDebitos.value);
    final totalCreditos = context.select(() => caixinhaCreditosTotal.value);
    final totalDebitos = context.select(() => caixinhaDebitosTotal.value);

    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(title: 'Consulta Caixinha'),
        actions: [
          IconButton(
            onPressed: () =>
                Navigator.of(context).popAndPushNamed(lancamentoRoute),
            icon: const Icon(Icons.add),
            tooltip: 'Novo lançamento',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: ListView(
          children: [
            Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: RxCallback(
                  effects: [
                    rxObserver(
                      () => caixinhaState.value,
                      effect: (state) {
                        if (state is CaixinhaErrorState) {
                          ScaffoldMessenger.of(context).showSnackBar(
                              customSnackBarError(context, state.message));
                        }
                        if (state is CaixinhaExcluirSuccessState) {
                          ScaffoldMessenger.of(context).showSnackBar(
                              customSnackBarSuccess(context, state.message));
                          consultarCaixinha.setValue(filtros);
                        }
                      },
                    ),
                    rxObserver(
                      () => caixinhaExportarCreditosState.value,
                      effect: (state) {
                        if (state is CaixinhaErrorState) {
                          ScaffoldMessenger.of(context).showSnackBar(
                              customSnackBarError(context, state.message));
                        }
                      },
                    ),
                    rxObserver(
                      () => caixinhaExportarDebitosState.value,
                      effect: (state) {
                        if (state is CaixinhaErrorState) {
                          ScaffoldMessenger.of(context).showSnackBar(
                              customSnackBarError(context, state.message));
                        }
                      },
                    ),
                    rxObserver(
                      () => caixinhaExportarGeralState.value,
                      effect: (state) {
                        if (state is CaixinhaErrorState) {
                          ScaffoldMessenger.of(context).showSnackBar(
                              customSnackBarError(context, state.message));
                        }
                      },
                    ),
                    rxObserver(
                      () => caixinhaConsultarCategoriaState.value,
                      effect: (state) {
                        if (state is CaixinhaErrorState) {
                          ScaffoldMessenger.of(context).showSnackBar(
                              customSnackBarError(context, state.message));
                        }
                      },
                    ),
                  ],
                  child: Form(
                    key: _formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Categoria:'),
                        const SizedBox(height: 5),
                        SizedBox(
                          width: 600,
                          child: DropdownButtonFormField(
                            validator: (_) => filtros.validaCategoria(),
                            items: categorias
                                .map((e) => DropdownMenuItem(
                                      value: e.id,
                                      child: Text(e.descricao),
                                    ))
                                .toList(),
                            onChanged: (value) => filtros.setIdCategoria(value),
                          ),
                        ),
                        const SizedBox(height: 15),
                        const Text('Tipo:'),
                        const SizedBox(width: 5),
                        SizedBox(
                          width: 300,
                          child: DropdownButtonFormField<TipoCaixinhaValores>(
                            value: TipoCaixinhaValores.geral,
                            items: const [
                              DropdownMenuItem(
                                value: TipoCaixinhaValores.geral,
                                child: Text('Geral'),
                              ),
                              DropdownMenuItem(
                                value: TipoCaixinhaValores.credito,
                                child: Text('Crédito'),
                              ),
                              DropdownMenuItem(
                                value: TipoCaixinhaValores.debito,
                                child: Text('Débito'),
                              ),
                            ],
                            onChanged: (value) => filtros.setTipo(value),
                          ),
                        ),
                        const SizedBox(height: 15),
                        const Text('Período:'),
                        const SizedBox(height: 5),
                        SizedBox(
                          width: 600,
                          child: Row(
                            children: [
                              Expanded(
                                child: CustomTextFormField(
                                  labelText: 'Data Inicial',
                                  hintText: 'DD/MM/AAAA',
                                  validator: (_) => filtros.validaDataIni(),
                                  inputFormatters: [
                                    dateInputFormatter.getFormatter()
                                  ],
                                  onChanged: (value) {
                                    filtros.setDataIni(dateInputFormatter
                                        .getValueFormatter(value));
                                  },
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: CustomTextFormField(
                                  labelText: 'Data Final',
                                  hintText: 'DD/MM/AAAA',
                                  validator: (_) => filtros.validaDataFim(),
                                  inputFormatters: [
                                    dateInputFormatter.getFormatter()
                                  ],
                                  onChanged: (value) {
                                    filtros.setDataFim(dateInputFormatter
                                        .getValueFormatter(value));
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 15),
                        const Text('Descrição:'),
                        const SizedBox(height: 5),
                        SizedBox(
                          width: 600,
                          child: CustomTextFormField(
                            hintText:
                                'Consultar pela descrição de um lançamento',
                            onChanged: (value) => filtros.setDescricao(value),
                          ),
                        ),
                        const SizedBox(height: 20),
                        RxBuilder(
                          builder: (_) {
                            final state = caixinhaState.value;
                            final caixinhaCategoriaState =
                                caixinhaConsultarCategoriaState.value;
                            if (state is CaixinhaLoadingState ||
                                caixinhaCategoriaState
                                    is CaixinhaLoadingState) {
                              return const SizedBox(
                                width: 100,
                                height: 30,
                                child:
                                    Center(child: CircularProgressIndicator()),
                              );
                            }
                            return SizedBox(
                              width: 100,
                              height: 40,
                              child: ElevatedButton(
                                onPressed: () => _onPressed(),
                                child: const Text('Consultar'),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            Center(child: Text(descCategoria, style: _textLabelStyle)),
            const SizedBox(height: 10),
            Row(
              children: [
                Text('Saldo Atual: ', style: _textLabelStyle),
                Expanded(
                  child: Text(
                    MonetaryConvertFormatter.getConvertedValue(saldo),
                    style: _textValueStyle,
                  ),
                ),
                RxBuilder(
                  builder: (_) {
                    final state = caixinhaExportarGeralState.value;
                    if (state is CaixinhaSuccessState) {
                      return IconButton(
                        onPressed: () => urlLauncher.execute(state.message),
                        icon: const Icon(Icons.download),
                        tooltip: 'Baixar arquivo',
                      );
                    }
                    if (state is CaixinhaLoadingState) {
                      return const SizedBox(
                          height: 25,
                          width: 25,
                          child: CircularProgressIndicator());
                    }
                    return IconButton(
                      onPressed: () => state is CaixinhaLoadingState
                          ? null
                          : _exportXLS(
                              creditos, debitos, TipoCaixinhaValores.geral),
                      icon: const Icon(
                        Icons.grid_on,
                        color: Colors.green,
                      ),
                      tooltip: 'Exportar XLS',
                    );
                  },
                )
              ],
            ),
            const Divider(),
            const SizedBox(height: 15),
            Text('Créditos:', style: _textLabelStyle),
            const SizedBox(height: 5),
            CustomTableLancamentosCaixinha(
              data: creditos,
              filtros: filtros,
            ),
            const SizedBox(height: 5),
            Row(
              children: [
                Text('Total créditos: ', style: _textTotalLabelStyle),
                Text(
                  MonetaryConvertFormatter.getConvertedValue(totalCreditos),
                  style: _textTotalValueStyle,
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text('Débitos:', style: _textLabelStyle),
            const SizedBox(height: 5),
            CustomTableLancamentosCaixinha(
              data: debitos,
              filtros: filtros,
            ),
            const SizedBox(height: 5),
            Row(
              children: [
                Text('Total débitos: ', style: _textTotalLabelStyle),
                Text(
                  MonetaryConvertFormatter.getConvertedValue(totalDebitos),
                  style: _textTotalValueStyle,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
