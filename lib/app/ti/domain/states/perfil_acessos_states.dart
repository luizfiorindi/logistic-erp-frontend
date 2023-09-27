import 'package:autlog_erp_front/app/ti/domain/entities/perfil.dart';

sealed class PerfilAcessosStates {}

final class PerfilAcessosInitialState extends PerfilAcessosStates {}

final class PerfilAcessosLoadingState extends PerfilAcessosStates {}

final class PerfilAcessosSuccessState extends PerfilAcessosStates {
  PerfilAcessosSuccessState(this.message);
  final String message;
}

final class PerfilAcessosErrorState extends PerfilAcessosStates {
  PerfilAcessosErrorState(this.message);
  final String message;
}

final class PerfilAcessosConsultarSuccessState extends PerfilAcessosStates {
  PerfilAcessosConsultarSuccessState(this.perfil);
  final Perfil perfil;
}

final class PerfilAcessosConsultarVariosSuccessState
    extends PerfilAcessosStates {
  PerfilAcessosConsultarVariosSuccessState(this.perfis);
  final List<Perfil> perfis;
}
