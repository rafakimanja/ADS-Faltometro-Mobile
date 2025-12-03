import 'package:flutter/material.dart';

import '../widgets/custom_appbar.dart';
import '../dao/disciplina_dao.dart';
import '../models/disciplina.dart';

class FormDisciplinasPage extends StatefulWidget {
  const FormDisciplinasPage({super.key});

  @override
  State<FormDisciplinasPage> createState() => _DisciplinasPageState();
}

class _DisciplinasPageState extends State<FormDisciplinasPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _siglaController = TextEditingController();

  String? aulas = "20";
  String? periodos = "4";

  final DisciplinaDao _dao = DisciplinaDao();

  void salvarDisciplina() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final disciplina = Disciplina(
      titulo: _nomeController.text.trim(),
      sigla: _siglaController.text.trim(),
      creditos: int.tryParse(periodos!) ?? 0,
      aulas: int.tryParse(aulas!) ?? 0,
    );

    await _dao.insert(disciplina);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Disciplina salva com sucesso!"),
        ),
      );

      Navigator.pop(context, true); // voltar para lista
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "Faltômetro"),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              const SizedBox(height: 10),

              const Center(
                child: Text(
                  "Adicionar Disciplina",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              /// Nome
              const Text("Nome"),
              const SizedBox(height: 6),

              TextFormField(
                controller: _nomeController,
                decoration: const InputDecoration(
                  hintText: "Nome da disciplina",
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return "Informe o nome";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              /// Sigla
              const Text("Sigla"),
              const SizedBox(height: 6),

              TextFormField(
                controller: _siglaController,
                decoration: const InputDecoration(
                  hintText: "Informe uma sigla",
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return "Informe a sigla";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              /// Aulas
              const Text("Aulas"),
              DropdownButtonFormField(
                decoration: const InputDecoration(border: OutlineInputBorder()),
                value: aulas,
                items: ["10", "20", "30", "40"]
                    .map((e) => DropdownMenuItem(
                  value: e,
                  child: Text(e),
                ))
                    .toList(),
                onChanged: (v) => setState(() => aulas = v),
              ),

              const SizedBox(height: 10),
              const Text("Quantidade total de aulas do semestre"),

              const SizedBox(height: 20),

              /// Períodos
              const Text("Períodos"),
              DropdownButtonFormField(
                decoration: const InputDecoration(border: OutlineInputBorder()),
                value: periodos,
                items: ["2", "4", "6", "8"]
                    .map((e) => DropdownMenuItem(
                  value: e,
                  child: Text(e),
                ))
                    .toList(),
                onChanged: (v) => setState(() => periodos = v),
              ),

              const SizedBox(height: 10),
              const Text("Quantidade de períodos da disciplina"),

              const SizedBox(height: 30),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightBlue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: salvarDisciplina,
                child: const Text(
                  "Salvar",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
