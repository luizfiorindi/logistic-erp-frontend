import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/components/date_input_formatter.dart';
import 'package:autlog_erp_front/app/components/monetary_input_formatter.dart';
import 'package:autlog_erp_front/app/components/upper_case_input_formatter.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/atoms/caixinha_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/entities/caixinha.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/models/caixinha_consultar_filtros.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/routes/caixinha_routes.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/states/caixinha_states.dart';
import 'package:autlog_erp_front/app/financeiro/routes/financeiro_routes.dart';
import 'package:autlog_erp_front/app/financeiro/value_objects/tipo_caixinha.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CaixinhaLancamentoScreen extends StatefulWidget {
  const CaixinhaLancamentoScreen({super.key, this.data});
  final ({Caixinha caixinha, CaixinhaConsultarFiltros filtros})? data;

  @override
  State<CaixinhaLancamentoScreen> createState() =>
      _CaixinhaLancamentoScreenState();
}

class _CaixinhaLancamentoScreenState extends State<CaixinhaLancamentoScreen> {
  final _formKey = GlobalKey<FormState>();
  final dateInputFormatter = DateInputFormatter();
  final lancamentoRoute =
      '${FinanceiroRoutes.main}${CaixinhaRoutes.main}${CaixinhaRoutes.lancamentoCaixinha}';
  final consultaRoute =
      '${FinanceiroRoutes.main}${CaixinhaRoutes.main}${CaixinhaRoutes.consultaCaixinha}';
  late Caixinha caixinha;
  late CaixinhaConsultarFiltros filtros;

  void _onChangedValor(String? value) {
    String? newValue;
    if (value != null) {
      newValue = value.replaceAll('.', '').replaceAll(',', '.');
    }
    caixinha.setValor(newValue);
  }

  void _onPressed() {
    final validado = _formKey.currentState!.validate();
    if (validado) {
      if (caixinha.id > 0) {
        alterarCaixinha.setValue(caixinha);
      } else {
        salvarCaixinha.setValue(caixinha);
      }
    }
  }

  String? _dateInitialValue(Caixinha caixinha) {
    if (caixinha.data.value == null) return null;
    final day = caixinha.data.value!.day.toString();
    final month = caixinha.data.value!.month.toString();
    final year = caixinha.data.value!.year.toString();
    final data =
        '${day.padLeft(2, '0')}/${month.padLeft(2, '0')}/${year.padLeft(2, '0')}';
    return data;
  }

  @override
  void initState() {
    super.initState();
    if (widget.data != null) {
      caixinha = widget.data!.caixinha;
      filtros = widget.data!.filtros;
    } else {
      caixinha = Caixinha.empty();
      filtros = CaixinhaConsultarFiltros.empty();
    }
    Future(() => consultarCaixinhaCategorias());
  }

  @override
  Widget build(BuildContext context) {
    final categorias = context.select(() => caixinhaCategorias.value);

    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(title: 'Lançamento Caixinha'),
        actions: [
          IconButton(
            onPressed: caixinha.id > 0
                ? null
                : () => Navigator.of(context).popAndPushNamed(consultaRoute),
            icon: const Icon(Icons.search),
            tooltip: 'Consultar caixinha',
          ),
          IconButton(
            onPressed: () =>
                Navigator.of(context).popAndPushNamed(lancamentoRoute),
            icon: const Icon(Icons.add),
            tooltip: 'Novo lançamento',
          ),
        ],
      ),
      body: Align(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: RxCallback(
            effects: [
              rxObserver(
                () => caixinhaLancamentoState.value,
                effect: (state) {
                  if (state is CaixinhaSuccessState &&
                      state.message.isNotEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      customSnackBarSuccess(context, state.message),
                    );
                    if (caixinha.id > 0) {
                      consultarCaixinha.setValue(filtros);
                    }
                  }
                  if (state is CaixinhaErrorState) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      customSnackBarError(context, state.message),
                    );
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
              )
            ],
            child: RxBuilder(
              builder: (_) {
                final state = caixinhaLancamentoState.value;
                final consultarCategoriaState =
                    caixinhaConsultarCategoriaState.value;
                if (state is CaixinhaLoadingState ||
                    consultarCategoriaState is CaixinhaLoadingState) {
                  return const CircularProgressIndicator();
                }

                return Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 600,
                        child: DropdownButtonFormField<int>(
                          hint: const Text('Selecione uma categoria'),
                          value: caixinha.idCategoria.value > 0
                              ? caixinha.idCategoria.value
                              : null,
                          validator: (_) => caixinha.idCategoria.validator(),
                          items: categorias
                              .map(
                                (e) => DropdownMenuItem(
                                  value: e.id,
                                  child: Text(e.descricao),
                                ),
                              )
                              .toList(),
                          onChanged: caixinha.id > 0
                              ? null
                              : (value) =>
                                  caixinha.setIdCategoria(value.toString()),
                        ),
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        width: 300,
                        child: DropdownButtonFormField<TipoCaixinhaValores>(
                          hint: const Text('Selecione o tipo'),
                          value: caixinha.tipo.typeValue,
                          validator: (_) => caixinha.tipo.validator(),
                          items: const [
                            DropdownMenuItem(
                              value: TipoCaixinhaValores.geral,
                              child: Text(''),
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
                          onChanged: (value) => caixinha.setTipo(value),
                        ),
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        width: 600,
                        child: CustomTextFormField(
                          labelText: 'Descrição',
                          initialValue: caixinha.descricao.toString(),
                          inputFormatters: [UpperCaseInputFormatter()],
                          validator: (_) => caixinha.descricao.validator(),
                          onChanged: (value) => caixinha.setDescricao(value),
                        ),
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        width: 200,
                        child: CustomTextFormField(
                          labelText: 'Valor',
                          initialValue: caixinha.valor.value.toString(),
                          validator: (_) => caixinha.valor.validator(),
                          prefixIcon: const Padding(
                            padding: EdgeInsets.only(left: 5, top: 10),
                            child: Text('R\$'),
                          ),
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            MonetaryInputFormatter(maxDigits: 10),
                          ],
                          onChanged: (value) => _onChangedValor(value),
                        ),
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        width: 200,
                        child: CustomTextFormField(
                          labelText: 'Data',
                          initialValue: _dateInitialValue(caixinha),
                          inputFormatters: [dateInputFormatter.getFormatter()],
                          validator: (_) => caixinha.data.validator(),
                          hintText: 'DD/MM/AAAA',
                          onChanged: (value) {
                            caixinha.setData(
                                dateInputFormatter.getValueFormatter(value));
                          },
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: 100,
                        height: 40,
                        child: ElevatedButton(
                          onPressed: () => _onPressed(),
                          child: const Text('Salvar'),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
