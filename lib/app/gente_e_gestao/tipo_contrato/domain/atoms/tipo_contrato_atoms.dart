import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/entities/tipo_contrato.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/states/tipo_contrato_states.dart';

//Atoms
final tipoContratoState = Atom<TipoContratoState>(TipoContratoInitialState());

final tipoContratoDetalhesState =
    Atom<TipoContratoState>(TipoContratoInitialState());

final descFiltroTipoContrato = Atom<String>('');

final ativosFitroTipoContrato = Atom<bool>(true);

final keyDescTipoContrato = Atom<int>(0);

//Actions
final salvarTipoContrato = Atom<TipoContrato>(TipoContrato.empty());

final alterarTipoContrato = Atom<TipoContrato>(TipoContrato.empty());

final excluirTipoContrato = Atom<int>(-1);

final consultarTipoContrato = Atom<({int id, String desc})>((id: -1, desc: ''));

final consultarVariosTipoContrato =
    Atom<({bool ativos, String desc})>((ativos: true, desc: ''));
