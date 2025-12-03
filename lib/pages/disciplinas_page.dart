import 'package:flutter/material.dart';
import 'form_disciplinas.dart';

class DisciplinasPage extends StatelessWidget {
  const DisciplinasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Disciplinas'),
      ),

      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const FormDisciplinasPage(),
              ),
            );
          },
          child: const Text("Adicionar nova disciplina"),
        ),
      ),
    );
  }
}
