import 'package:flutter/material.dart';
import 'form_faltas.dart';

class FaltasPage extends StatelessWidget {
  const FaltasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Faltas'),
      ),

      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const FormFaltasPage(),
              ),
            );
          },
          child: const Text("Adicionar nova falta"),
        ),
      ),
    );
  }
}
