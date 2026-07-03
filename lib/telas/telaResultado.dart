import 'dart:math';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class telaResultado extends StatelessWidget {
  final String escolhaUsuario;

  telaResultado({super.key, required this.escolhaUsuario});

  String verificarResultado(String escolhaComputador) {
    if (escolhaUsuario == escolhaComputador) {
      return 'Empate';
    } else if ((escolhaUsuario == 'pedra' && escolhaComputador == 'tesoura') ||
        (escolhaUsuario == 'papel' && escolhaComputador == 'pedra') ||
        (escolhaUsuario == 'tesoura' && escolhaComputador == 'papel')) {
      return 'Você venceu!';
    } else {
      return 'Você perdeu!';
    }
  }

  String escolherComputador() {
    final opcoes = ['pedra', 'papel', 'tesoura'];
    final random = Random();
    return opcoes[random.nextInt(opcoes.length)];
  }

  @override
  Widget build(BuildContext context) {
    final escolhaComputador = escolherComputador();
    final resultado = verificarResultado(escolhaComputador);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resultado do Jogo'),
        backgroundColor: Colors.red,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              resultado,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    const Text(
                      'Sua Escolha:',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Image.asset(
                      'img/$escolhaUsuario.png',
                      width: 200,
                      height: 100,
                    ),
                  ],
                ),

                const SizedBox(width: 50),

                Column(
                  children: [
                    const Text(
                      'Computador:',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Image.asset(
                      'img/$escolhaComputador.png',
                      width: 200,
                      height: 100,
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                context.go('/telaSelecao');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 48, 202, 140),
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
                textStyle: const TextStyle(fontSize: 20),
              ),
              child: const Text('Jogar Novamente'),
            ),
          ],
        ),
      ),
    );
  }
}
