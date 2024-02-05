import 'package:autlog_erp_front/app/financeiro/caixinha/domain/entities/caixinha.dart';
import 'package:autlog_erp_front/app/financeiro/value_objects/tipo_caixinha.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Caixinha Validado |', () {
    test('Deve criar um caixinha validado', () {
      final caixinha = Caixinha(
        id: 1,
        descricao: 'Caixinha teste',
        valor: 10.50,
        tipo: TipoCaixinhaValores.credito,
        data: '2024-01-19',
        idCategoria: 1,
        descCategoria: 'categoria teste',
      );
      expect(caixinha.descricao.validator(), null);
      expect(caixinha.valor.validator(), null);
      expect(caixinha.tipo.validator(), null);
      expect(caixinha.data.validator(), null);
      expect(caixinha.idCategoria.validator(), null);
    });

    test('Deve criar um caixinha e verificar suas propriedades', () {
      final caixinha = Caixinha.empty();
      caixinha.setDescricao('Caixinha teste');
      caixinha.setValor('10.555');
      caixinha.setTipo(TipoCaixinhaValores.credito);
      caixinha.setData('2024-01-19');
      caixinha.setIdCategoria('1');
      caixinha.setDescCategoria('categoria teste');
      expect(caixinha.descricao.toString(), 'CAIXINHA TESTE');
      expect(caixinha.valor.value, 10.555);
      expect(caixinha.valor.toString().replaceRange(2, 3, ' '), 'R\$ 10,55');
      expect(caixinha.tipo.value, 'C');
      expect(caixinha.tipo.toString(), 'Crédito');
      expect(caixinha.data.value, DateTime(2024, 1, 19));
      expect(caixinha.idCategoria.value, 1);
      expect(caixinha.descCategoria, 'categoria teste');
    });

    test('Deve criar um caixinha de um json', () {
      const json = {
        'id': 1,
        'descricao': 'caixinha teste',
        'valor': 10.56,
        'tipo': 'D',
        'data': '2024-01-19',
        'id_categoria': 1,
      };
      final caixinha = Caixinha.fromJson(json);
      expect(caixinha.id, 1);
      expect(caixinha.descricao.toString(), 'CAIXINHA TESTE');
      expect(caixinha.valor.value, 10.56);
      expect(caixinha.tipo.value, 'D');
      expect(caixinha.data.toString(), '2024-01-19');
      expect(caixinha.idCategoria.value, 1);
    });

    test('Deve criar um caixinha para um json', () {
      final caixinha = Caixinha(
        id: 1,
        descricao: 'Caixinha teste',
        valor: 10.50,
        tipo: TipoCaixinhaValores.credito,
        data: '2024-01-19',
        idCategoria: 1,
        descCategoria: 'categoria teste',
      );
      final json = caixinha.toJson();
      expect(json['id'], 1);
      expect(json['descricao'], 'CAIXINHA TESTE');
      expect(json['valor'], 10.50);
      expect(json['tipo'], 'C');
      expect(json['data'], '2024-01-19T00:00:00.000');
      expect(json['id_categoria'], 1);
    });

    test('Deve criar um caixinha para um jsonexport', () {
      final caixinha = Caixinha(
        id: 1,
        descricao: 'Caixinha teste',
        valor: 10.50,
        tipo: TipoCaixinhaValores.credito,
        data: '2024-01-19',
        idCategoria: 1,
        descCategoria: 'categoria teste',
      );
      final json = caixinha.toJsonExport();
      expect(json['descricao'], 'CAIXINHA TESTE');
      expect(json['valor'], 10.50);
      expect(json['tipo'], 'Crédito');
      expect(json['data'], '2024-01-19T00:00:00.000');
      expect(json['categoria'], 'categoria teste');
    });
  });

  group('Caixinha Validar Descrição |', () {
    test('Não deve validar descrição vazia', () {
      final caixinha = Caixinha.empty();
      expect(caixinha.descricao.validator(), 'Descrição é obrigatória');
    });
    test('Não deve validar descrição maior de 50 caracteres', () {
      final caixinha = Caixinha.empty();
      caixinha.setDescricao(
          'djaçlkdjaçlksjdçalskjdçlaksjdçlkajsdçlkajdakjdlakjdçakj');
      expect(caixinha.descricao.validator(),
          'Descrição só pode ter até 50 caracteres');
    });
  });

  group('Caixinha Validar Valor |', () {
    test('Não deve validar um valor menor que 0', () {
      final caixinha = Caixinha.empty();
      caixinha.setValor('-2');
      expect(caixinha.valor.validator(), 'Valor deve ser maior que 0');
    });
    test('Não deve validar um valor igual a 0', () {
      final caixinha = Caixinha.empty();
      caixinha.setValor('0');
      expect(caixinha.valor.validator(), 'Valor deve ser maior que 0');
    });
  });

  group('Caixinha Validar Tipo |', () {
    test('Não deve validar um tipo vazio', () {
      final caixinha = Caixinha.empty();
      expect(caixinha.tipo.validator(), 'Tipo é obrigatório');
    });
  });

  group('Caixinha Validar Data |', () {
    test('Não deve validar uma data vazia', () {
      final caixinha = Caixinha.empty();
      expect(caixinha.data.validator(), 'Data é obrigatória');
    });
    test('Não deve validar uma data inválida', () {
      final caixinha = Caixinha.empty();
      caixinha.setData('2024-');
      expect(caixinha.data.validator(), 'Data inválida');
    });
  });

  group('Caixinha Validar IdCategoria |', () {
    test('Não deve validar um idCategoria menor que 0', () {
      final caixinha = Caixinha.empty();
      caixinha.setIdCategoria('-1');
      expect(caixinha.idCategoria.validator(), 'Categoria é obrigatória');
    });

    test('Não deve validar um idCategoria igual a 0', () {
      final caixinha = Caixinha.empty();
      caixinha.setIdCategoria('0');
      expect(caixinha.idCategoria.validator(), 'Categoria é obrigatória');
    });
  });
}
