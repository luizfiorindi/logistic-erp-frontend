import 'package:autlog_erp_front/app/financeiro/caixinha/domain/atoms/caixinha_atoms.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/entities/caixinha.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/models/caixinha_consultar_filtros.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/routes/caixinha_routes.dart';
import 'package:autlog_erp_front/app/financeiro/routes/financeiro_routes.dart';
import 'package:flutter/material.dart';

class CustomTableLancamentosCaixinha extends StatelessWidget {
  CustomTableLancamentosCaixinha(
      {super.key, required this.data, required this.filtros});
  final List<Caixinha> data;
  final CaixinhaConsultarFiltros filtros;
  final lancamentoRoute =
      '${FinanceiroRoutes.main}${CaixinhaRoutes.main}${CaixinhaRoutes.lancamentoCaixinha}';
  final _textStyle = TextStyle(
    color: Color(Colors.black87.value),
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );

  void _excluirCaixinha(BuildContext context, int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir lançamento'),
        content: const Text('Confirmar a exclusão desse lançamento?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              excluirCaixinha.setValue(id);
            },
            child: const Text('Confirmar'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<TableRow> rows = [
      TableRow(
        decoration: const BoxDecoration(
          color: Color.fromARGB(155, 207, 206, 205),
        ),
        children: [
          TableCell(
            child: Padding(
              padding: const EdgeInsets.all(3),
              child: Text('Data', style: _textStyle),
            ),
          ),
          TableCell(
            child: Padding(
              padding: const EdgeInsets.all(3),
              child: Text('Descrição', style: _textStyle),
            ),
          ),
          TableCell(
            child: Padding(
              padding: const EdgeInsets.all(3),
              child: Text('Valor', style: _textStyle),
            ),
          ),
          TableCell(
            child: Padding(
              padding: const EdgeInsets.all(3),
              child: Text('Ações', style: _textStyle),
            ),
          ),
        ],
      )
    ];
    for (var d in data) {
      final dataLancamento = d.data.value == null
          ? ''
          : '${d.data.value!.day.toString().padLeft(2, '0')}/${d.data.value!.month.toString().padLeft(2, '0')}/${d.data.value!.year.toString()}';
      rows.add(
        TableRow(children: [
          TableCell(
              child: Padding(
            padding: const EdgeInsets.only(left: 3),
            child: Text(dataLancamento),
          )),
          TableCell(
              child: Padding(
            padding: const EdgeInsets.only(left: 3),
            child: Text(d.descricao.toString()),
          )),
          TableCell(
              child: Padding(
            padding: const EdgeInsets.only(left: 3),
            child: Text(d.valor.toString()),
          )),
          TableCell(
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                      onPressed: () {
                        Navigator.of(context).pushNamed(lancamentoRoute,
                            arguments: (caixinha: d, filtros: filtros));
                      },
                      icon: const Icon(
                        Icons.edit,
                        color: Colors.blue,
                      ),
                      tooltip: 'Alterar'),
                  IconButton(
                    onPressed: () => _excluirCaixinha(context, d.id),
                    icon: const Icon(
                      Icons.delete,
                      color: Colors.red,
                    ),
                    tooltip: 'Excluir',
                  ),
                ]),
          ),
        ]),
      );
    }
    return Table(
      border: TableBorder.all(
        borderRadius: BorderRadius.circular(3),
        color: Colors.black45,
        width: 0.8,
      ),
      columnWidths: const {
        0: FlexColumnWidth(1),
        1: FlexColumnWidth(2),
        2: FlexColumnWidth(1),
        3: FlexColumnWidth(0.5),
      },
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: rows,
    );
  }
}
