import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'telas/telaInicial.dart';
import 'telas/telaSelecao.dart';
import 'telas/telaResultado.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  MainApp({super.key});

  final GoRouter _router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => Telainicial()),
      GoRoute(
        path: '/telaSelecao',
        builder: (context, state) {
          return TelaSelecao();
        },
      ),
      GoRoute(
        path: '/telaSelecao/telaResultado/:escolhaUsuario',

        builder: (context, state) {
          final escolhaUsuario = state.pathParameters['escolhaUsuario'];
          return telaResultado(escolhaUsuario: escolhaUsuario!);
        },
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Navegação com GoRouter',
      routerConfig: _router,
    );
  }
}
