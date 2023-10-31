import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/ti/domain/atoms/notificacao_usuario_atoms.dart';
import 'package:autlog_erp_front/app/ti/domain/states/notificacao_usuario_state.dart';
import 'package:autlog_erp_front/app/ti/ui/shimmer_notificacao_usuario.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class NotificacaoUsuarioScreen extends StatefulWidget {
  final String idUsuario;
  const NotificacaoUsuarioScreen({required this.idUsuario, super.key});

  @override
  State<NotificacaoUsuarioScreen> createState() =>
      _NotificacaoUsuarioScreenState();
}

class _NotificacaoUsuarioScreenState extends State<NotificacaoUsuarioScreen> {
  @override
  void initState() {
    super.initState();
    Future(() {
      notificacaoUsuarioConsultarDisponiveis
          .setValue((idUsuario: widget.idUsuario));
      notificacaoUsuarioConsultarAtribuidas
          .setValue((idUsuario: widget.idUsuario));
    });
  }

  @override
  Widget build(BuildContext context) {
    final idUsuario = widget.idUsuario;
    final disponiveis =
        context.select(() => notificacaoUsuarioDisponiveis.value);
    final atribuidas = context.select(() => notificacaoUsuarioAtribuidas.value);
    return Scaffold(
      appBar:
          AppBar(title: const CustomAppBarTitle(title: 'Notificações Usuário')),
      body: RxCallback(
        effects: [
          rxObserver(
            () => notificacaoUsuarioState.value,
            effect: (state) {
              if (state is NotificacaoUsuarioErrorState) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(customSnackBarError(context, state.message));
              }
              if (state is NotificacaoUsuarioSuccessState) {
                notificacaoUsuarioConsultarDisponiveis
                    .setValue((idUsuario: idUsuario));
                notificacaoUsuarioConsultarAtribuidas
                    .setValue((idUsuario: idUsuario));
              }
            },
          )
        ],
        child: Align(
            alignment: Alignment.center,
            child: SizedBox(
              width: 800,
              child: Padding(
                padding: const EdgeInsets.only(top: 20, left: 10, right: 10),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          'Usuário:',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: Color(
                                Theme.of(context).colorScheme.outline.value),
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(idUsuario),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Notificações Disponíveis',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: Color(
                                  Theme.of(context).colorScheme.outline.value),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Notificações Atribuídas',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: Color(
                                  Theme.of(context).colorScheme.outline.value),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 500,
                            child: Card(
                              margin: EdgeInsets.zero,
                              child: RxBuilder(
                                builder: (context) {
                                  final state = notificacaoUsuarioState.value;
                                  if (state is NotificacaoUsuarioLoadingState) {
                                    return Shimmer.fromColors(
                                      baseColor: Colors.grey,
                                      highlightColor: Colors.white,
                                      child: const ShimmerNotificacaoUsuario(),
                                    );
                                  }
                                  if (disponiveis.isNotEmpty) {
                                    return ListView.builder(
                                      itemCount: disponiveis.length,
                                      itemBuilder: (_, index) {
                                        final notificacao = disponiveis[index];
                                        return Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 5),
                                          child: ListTile(
                                            dense: true,
                                            title: Text(notificacao.nome),
                                            subtitle:
                                                Text(notificacao.descricao),
                                            trailing: IconButton(
                                                onPressed: () =>
                                                    notificacaoUsuarioAdicionar
                                                        .setValue((
                                                      idUsuario: idUsuario,
                                                      notificacao: notificacao
                                                    )),
                                                icon: const Icon(Icons.add),
                                                tooltip: 'Adicionar'),
                                            shape: const RoundedRectangleBorder(
                                              side: BorderSide(width: 0.1),
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(2)),
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  }
                                  return const Center(
                                    child:
                                        Text('Nenhuma notificação diponível'),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: SizedBox(
                            height: 500,
                            child: Card(
                              margin: EdgeInsets.zero,
                              child: RxBuilder(
                                builder: (context) {
                                  final state = notificacaoUsuarioState.value;
                                  if (state is NotificacaoUsuarioLoadingState) {
                                    return Shimmer.fromColors(
                                      baseColor: Colors.grey,
                                      highlightColor: Colors.white,
                                      child: const ShimmerNotificacaoUsuario(),
                                    );
                                  }
                                  if (atribuidas.isNotEmpty) {
                                    return ListView.builder(
                                      itemCount: atribuidas.length,
                                      itemBuilder: (_, index) {
                                        final notificacao = atribuidas[index];
                                        return Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 5),
                                          child: ListTile(
                                            dense: true,
                                            title: Text(notificacao.nome),
                                            subtitle:
                                                Text(notificacao.descricao),
                                            trailing: IconButton(
                                                onPressed: () =>
                                                    notificacaoUsuarioRemover
                                                        .setValue(notificacao),
                                                icon: const Icon(Icons.remove),
                                                tooltip: 'Remover'),
                                            shape: const RoundedRectangleBorder(
                                              side: BorderSide(width: 0.1),
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(2)),
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  }
                                  return const Center(
                                    child:
                                        Text('Nenhuma notificação atribuída'),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            )),
      ),
    );
  }
}
