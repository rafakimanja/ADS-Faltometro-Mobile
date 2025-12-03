import 'package:flutter/material.dart';

import '../widgets/custom_appbar.dart';
import '../dao/disciplina_dao.dart';
import '../dao/falta_dao.dart';
import '../models/disciplina.dart';
import '../models/falta.dart';

class FormFaltasPage extends StatefulWidget {
  const FormFaltasPage({super.key});

  @override
  State<FormFaltasPage> createState() => _FaltasPageState();
}

class _FaltasPageState extends State<FormFaltasPage> {
  DateTime? selectedDate;
  int? disciplinaID;
  int? periodos = 1;

  final DisciplinaDao _disciplinaDao = DisciplinaDao();
  final FaltaDao _faltaDao = FaltaDao();

  List<Disciplina> disciplinas = [];

  @override
  void initState() {
    super.initState();
    carregarDisciplinas();
  }

  Future<void> carregarDisciplinas() async {
    final lista = await _disciplinaDao.getAll();
    setState(() => disciplinas = lista);
  }

  void salvarFalta() async {
    if (selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Selecione a data!")),
      );
      return;
    }

    if (disciplinaID == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Selecione a disciplina!")),
      );
      return;
    }

    final falta = Falta(
      data: selectedDate!,
      periodosFaltados: periodos!,
      disciplinaID: disciplinaID!,
    );

    await _faltaDao.insert(falta);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Falta registrada com sucesso!")),
    );

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "Faltômetro"),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const SizedBox(height: 10),

            const Center(
              child: Text(
                "Adicionar Falta",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 25),

            // DATA
            const Text("Data"),
            const SizedBox(height: 6),

            TextFormField(
              readOnly: true,
              decoration: InputDecoration(
                hintText: selectedDate == null
                    ? "dd/mm/AAAA"
                    : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                suffixIcon: IconButton(
                  icon: const Icon(Icons.calendar_month),
                  onPressed: () async {
                    final date = await showDatePicker(
                      context: context,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2030),
                    );
                    if (date != null) {
                      setState(() => selectedDate = date);
                    }
                  },
                ),
                border: const OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),
            const Text("Selecione a data da falta"),
            const SizedBox(height: 20),

            // DISCIPLINA
            const Text("Disciplina"),

            DropdownButtonFormField<int>(
              decoration: const InputDecoration(border: OutlineInputBorder()),
              value: disciplinaID,
              items: disciplinas
                  .map(
                    (d) => DropdownMenuItem(
                  value: d.id,
                  child: Text("${d.sigla} - ${d.titulo}"),
                ),
              )
                  .toList(),
              onChanged: (v) => setState(() => disciplinaID = v),
            ),

            const SizedBox(height: 10),
            const Text("Selecione a disciplina"),
            const SizedBox(height: 20),

            // PERÍODOS
            const Text("Períodos"),

            DropdownButtonFormField<int>(
              value: periodos,
              decoration: const InputDecoration(border: OutlineInputBorder()),
              items: [1, 2, 3, 4]
                  .map(
                    (e) => DropdownMenuItem(
                  value: e,
                  child: Text("$e períodos"),
                ),
              )
                  .toList(),
              onChanged: (v) => setState(() => periodos = v),
            ),

            const SizedBox(height: 10),
            const Text("Quantidade de períodos da falta"),
            const SizedBox(height: 30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightBlue,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: salvarFalta,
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
    );
  }
}
