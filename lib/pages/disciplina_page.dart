import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../dao/disciplina_dao.dart';
import '../dao/falta_dao.dart';
import '../models/disciplina.dart';
import '../models/falta.dart';

class DisciplinaPage extends StatefulWidget {
  final int id;

  const DisciplinaPage({super.key, required this.id});

  @override
  State<DisciplinaPage> createState() => _DisciplinaPageState();
}

class _DisciplinaPageState extends State<DisciplinaPage> {
  final disciplinaDao = DisciplinaDao();
  final faltaDao = FaltaDao();

  Disciplina? disciplina;
  List<Falta> faltas = [];

  @override
  void initState() {
    super.initState();
    carregarDados();
  }

  Future<void> carregarDados() async {
    disciplina = await disciplinaDao.getById(widget.id);
    faltas = await faltaDao.getByDisciplina(widget.id);
    setState(() {});
  }

  // ------------------------------------------------------
  // EXCLUIR DISCIPLINA
  // ------------------------------------------------------
  void abrirDialogExcluirDisciplina() {
    if (disciplina == null) return;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Excluir Disciplina"),
        content: const Text(
            "Tem certeza que deseja excluir esta disciplina e todas as faltas relacionadas?"),
        actions: [
          TextButton(
            onPressed: () async {
              // Exclui todas as faltas relacionadas
              for (var f in faltas) {
                await faltaDao.delete(f.id!);
              }

              // Exclui a disciplina
              await disciplinaDao.delete(disciplina!.id!);

              // Fecha diálogo e retorna para HomePage
              Navigator.pop(context); // fecha diálogo
              Navigator.pop(context, true); // volta para HomePage
            },
            child: const Text("Confirmar", style: TextStyle(color: Colors.red)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancelar"),
          )
        ],
      ),
    );
  }

  // ------------------------------------------------------
  // EDITAR DISCIPLINA
  // ------------------------------------------------------
  void abrirDialogEditarDisciplina() {
    if (disciplina == null) return;

    TextEditingController nomeController =
    TextEditingController(text: disciplina!.titulo);
    TextEditingController siglaController =
    TextEditingController(text: disciplina!.sigla);

    int aulas = disciplina!.aulas;
    int periodos = disciplina!.creditos;

    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: StatefulBuilder(
            builder: (context, setModalState) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("Editar Disciplina",
                    style:
                    TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                TextField(
                  controller: nomeController,
                  decoration: InputDecoration(
                    labelText: "Nome",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: siglaController,
                  decoration: InputDecoration(
                    labelText: "Sigla",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Text("Qtd. Aulas"),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: () {
                        if (aulas > 1) setModalState(() => aulas--);
                      },
                      icon: const Icon(Icons.remove, color: Colors.purple),
                    ),
                    Text("$aulas", style: const TextStyle(fontSize: 22)),
                    IconButton(
                      onPressed: () => setModalState(() => aulas++),
                      icon: const Icon(Icons.add, color: Colors.purple),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Text("Qtd. Períodos"),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: () {
                        if (periodos > 1) setModalState(() => periodos--);
                      },
                      icon: const Icon(Icons.remove, color: Colors.purple),
                    ),
                    Text("$periodos", style: const TextStyle(fontSize: 22)),
                    IconButton(
                      onPressed: () => setModalState(() => periodos++),
                      icon: const Icon(Icons.add, color: Colors.purple),
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Cancelar")),
                    TextButton(
                        onPressed: () async {
                          disciplina = disciplina!.copyWith(
                            titulo: nomeController.text,
                            sigla: siglaController.text,
                            aulas: aulas,
                            creditos: periodos,
                          );

                          await disciplinaDao.update(disciplina!);
                          await carregarDados();
                          Navigator.pop(context);
                        },
                        child:
                        const Text("Salvar", style: TextStyle(color: Colors.blue))),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ------------------------------------------------------
  // EDITAR FALTA
  // ------------------------------------------------------
  void abrirDialogEditarFalta(Falta f) {
    TextEditingController dataController =
    TextEditingController(text: DateFormat("dd/MM/yy").format(f.data));

    int periodos = f.periodosFaltados;

    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: StatefulBuilder(
            builder: (context, setModalState) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("Atualizar Falta",
                    style:
                    TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 15),
                TextField(
                  controller: dataController,
                  decoration: InputDecoration(
                    labelText: "Data",
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.event),
                      onPressed: () async {
                        DateTime? d = await showDatePicker(
                          context: context,
                          initialDate: f.data,
                          firstDate: DateTime(2020),
                          lastDate: DateTime(2035),
                        );
                        if (d != null) {
                          dataController.text =
                              DateFormat("dd/MM/yy").format(d);
                        }
                      },
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Text("Períodos"),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: () {
                        if (periodos > 1) setModalState(() => periodos--);
                      },
                      icon: const Icon(Icons.remove, color: Colors.purple),
                    ),
                    Text("$periodos", style: const TextStyle(fontSize: 22)),
                    IconButton(
                      onPressed: () => setModalState(() => periodos++),
                      icon: const Icon(Icons.add, color: Colors.purple),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Cancelar")),
                    TextButton(
                        onPressed: () async {
                          DateTime novaData =
                          DateFormat("dd/MM/yy").parse(dataController.text);

                          Falta atualizada = f.copyWith(
                            data: novaData,
                            periodosFaltados: periodos,
                          );

                          await faltaDao.update(atualizada);
                          await carregarDados();
                          Navigator.pop(context);
                        },
                        child:
                        const Text("Salvar", style: TextStyle(color: Colors.blue))),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ------------------------------------------------------
  // EXCLUIR FALTA
  // ------------------------------------------------------
  void abrirDialogExcluir(Falta f) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Excluir Falta"),
        content: const Text("Tem certeza que deseja excluir esta falta?"),
        actions: [
          TextButton(
            onPressed: () async {
              await faltaDao.delete(f.id!);
              await carregarDados();
              Navigator.pop(context);
            },
            child: const Text("Confirmar", style: TextStyle(color: Colors.red)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancelar"),
          )
        ],
      ),
    );
  }

  // ------------------------------------------------------
  // WIDGET CLICÁVEL
  // ------------------------------------------------------
  Widget buildField(String label, String value) {
    return InkWell(
      onTap: abrirDialogEditarDisciplina,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.black26)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 18)),
            Text(value, style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }

  // ------------------------------------------------------
  // TELA PRINCIPAL
  // ------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    if (disciplina == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(disciplina!.titulo),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: abrirDialogExcluirDisciplina,
          ),
        ],
      ),
      body: Column(
        children: [
          buildField("Nome", disciplina!.titulo),
          buildField("Sigla", disciplina!.sigla),
          buildField("Qtd. Aulas", disciplina!.aulas.toString()),
          buildField("Qtd. Períodos", disciplina!.creditos.toString()),
          const SizedBox(height: 10),
          //-----------------------------------------------
          // TÍTULO LISTA DE FALTAS
          //-----------------------------------------------
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            color: Colors.black12,
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Períodos",
                    style:
                    TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text("Data",
                    style:
                    TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(width: 90),
              ],
            ),
          ),
          //-----------------------------------------------
          // LISTA DE FALTAS
          //-----------------------------------------------
          Expanded(
            child: ListView.builder(
              itemCount: faltas.length,
              itemBuilder: (_, i) {
                final f = faltas[i];

                return Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  decoration: const BoxDecoration(
                    border: Border(bottom: BorderSide(color: Colors.black12)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("${f.periodosFaltados}",
                          style: const TextStyle(fontSize: 18)),
                      Text(DateFormat("dd/MM/yy").format(f.data),
                          style: const TextStyle(fontSize: 18)),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.purple),
                            onPressed: () => abrirDialogEditarFalta(f),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => abrirDialogExcluir(f),
                          ),
                        ],
                      )
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
