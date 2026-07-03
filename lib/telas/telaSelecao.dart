import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TelaSelecao extends StatelessWidget {
  const TelaSelecao({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tela de Seleção',
          style: TextStyle(color: Color.fromARGB(255, 48, 202, 140)),
        ),
        backgroundColor: Colors.red,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Escolha uma opção para jogar:',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Row(
              children: [
                InkWell(
                  onTap: () {
                    context.go('/telaSelecao/telaResultado/pedra');
                  },
                  child: Image.asset('img/pedra.png', width: 170, height: 170),
                ),
                InkWell(
                  onTap: () {
                    context.go('/telaSelecao/telaResultado/papel');
                  },
                  child: Image.asset('img/papel.png', width: 170, height: 170),
                ),
                InkWell(
                  onTap: () {
                    context.go('/telaSelecao/telaResultado/tesoura');
                  },
                  child: Image.asset(
                    'img/tesoura.png',
                    width: 170,
                    height: 170,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
