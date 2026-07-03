import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Telainicial extends StatelessWidget {
  Telainicial({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Jokenpo',
          style: TextStyle(color: Color.fromARGB(255, 48, 202, 140)),
        ),
        backgroundColor: Colors.red,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Jogo do Jokenpo',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                context.go('telaSelecao');
              },
              child: const Text('Vamos jogar'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 48, 202, 140),
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                textStyle: TextStyle(fontSize: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
