import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/ti/domain/atoms/perfil_usuario_atoms.dart';
import 'package:autlog_erp_front/app/ti/domain/states/perfil_usuario_states.dart';
import 'package:flutter/material.dart';

class PerfilUsuarioScreen extends StatefulWidget {
  const PerfilUsuarioScreen({super.key, required this.idUsuario});
  final String idUsuario;
  @override
  State<PerfilUsuarioScreen> createState() => _PerfilUsuarioScreenState();
}

class _PerfilUsuarioScreenState extends State<PerfilUsuarioScreen> {
  int? perfilSelected;
  String? perfilError;

  @override
  void initState() {
    super.initState();
    Future(
        () => perfilUsuarioConsultar.setValue((idUsuario: widget.idUsuario)));
  }

  void addPerfil(int? idPerfil, String idUsuario) {
    setState(
        () => perfilError = idPerfil == null ? 'Selecione um perfil' : null);
    if (idPerfil != null) {
      perfilUsuarioAdicionar
          .setValue((idPerfil: idPerfil, idUsuario: idUsuario));
      perfilSelected = null;
    }
  }

  void removePerfil(int idPerfil, String idUsuario) {
    perfilUsuarioRemover.setValue((idPerfil: idPerfil, idUsuario: idUsuario));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(
          title: 'Perfil Usuário',
        ),
      ),
      body: Align(
        alignment: Alignment.center,
        child: SizedBox(
          width: 600,
          child: RxCallback(
            effects: [
              rxObserver(
                () => perfilUsuarioState.value,
                effect: (value) {
                  if (value is PerfilUsuarioErrorState) {
                    ScaffoldMessenger.of(context).showSnackBar(
                        customSnackBarError(context, value.message));
                  }
                  if (value is PerfilUsuarioSuccessState) {
                    ScaffoldMessenger.of(context).showSnackBar(
                        customSnackBarSuccess(context, value.message));
                  }
                },
              ),
            ],
            child: RxBuilder(
              builder: (_) {
                final state = perfilUsuarioState.value;
                if (state is PerfilUsuarioLoadingState) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                if (state is PerfilUsuarioSuccessState ||
                    state is PerfilUsuarioErrorState) {
                  perfilUsuarioConsultar
                      .setValue((idUsuario: widget.idUsuario));
                }
                if (state is PerfilUsuarioConsultarSuccessState) {
                  final perfilUsuario = state.perfilUsuario;
                  return Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Text(
                              'Usuário:',
                              style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: Color(Theme.of(context)
                                      .colorScheme
                                      .outline
                                      .value)),
                            ),
                            const SizedBox(width: 5),
                            Text(perfilUsuario.idUsuario),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            DropdownMenu(
                              label: const Text('Perfis disponíveis'),
                              menuHeight:
                                  MediaQuery.sizeOf(context).height * 0.5,
                              enableFilter: true,
                              errorText: perfilError,
                              dropdownMenuEntries: perfilUsuario.perfis
                                  .map(
                                    (e) => DropdownMenuEntry(
                                        value: e.id, label: e.nome),
                                  )
                                  .toList(),
                              onSelected: (value) => perfilSelected = value,
                            ),
                            IconButton(
                              onPressed: () => addPerfil(
                                  perfilSelected, perfilUsuario.idUsuario),
                              icon: const Icon(Icons.add),
                            ),
                          ],
                        ),
                        const SizedBox(height: 50),
                        Text(
                          'Perfis Adicionados',
                          style: TextStyle(
                              color: Color(
                                Theme.of(context).colorScheme.outline.value,
                              ),
                              fontWeight: FontWeight.w700),
                        ),
                        const Divider(),
                        Expanded(
                          child: ListView.builder(
                              itemCount: perfilUsuario.perfisUsuario.length,
                              itemBuilder: (_, index) {
                                final perfil =
                                    perfilUsuario.perfisUsuario[index];
                                return ListTile(
                                  title: Text(perfil['nome']),
                                  trailing: IconButton(
                                    icon:
                                        const Icon(Icons.remove_circle_outline),
                                    tooltip: 'Remover',
                                    onPressed: () => removePerfil(
                                        perfil['id'], perfilUsuario.idUsuario),
                                  ),
                                );
                              }),
                        ),
                      ],
                    ),
                  );
                }
                return const Center(
                  child: CircularProgressIndicator(),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
