import 'package:flutter/material.dart';
import '../widgets/custom_appbar.dart';
import '../dao/disciplina_dao.dart';
import '../dao/falta_dao.dart';
import '../models/disciplina.dart';
import 'disciplina_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with WidgetsBindingObserver {
  final DisciplinaDao _disciplinaDao = DisciplinaDao();
  final FaltaDao _faltaDao = FaltaDao();

  List<Disciplina> disciplinas = [];
  Map<int, int> faltasPorDisciplina = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    carregarDados();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Recarrega quando o app volta a ficar ativo
    if (state == AppLifecycleState.resumed) {
      carregarDados();
    }
  }

  void refresh() => carregarDados();

  Future<void> carregarDados() async {
    final lista = await _disciplinaDao.getAll();
    final faltas = await _faltaDao.getAll();

    final Map<int, int> mapa = {};
    for (var f in faltas) {
      mapa[f.disciplinaID] = (mapa[f.disciplinaID] ?? 0) + f.periodosFaltados;
    }

    if (mounted) {
      setState(() {
        disciplinas = lista;
        faltasPorDisciplina = mapa;
      });
    }
  }

  String calcularPorcentagem(Disciplina d) {
    final totalFaltas = faltasPorDisciplina[d.id ?? 0] ?? 0;

    final totalPeriodos = d.aulas * d.creditos;
    if (totalPeriodos == 0) return "0%";

    final periodosValidos = totalPeriodos - totalFaltas;
    final presenca = (periodosValidos / totalPeriodos).clamp(0, 1);

    return "${(presenca * 100).toStringAsFixed(0)}%";
  }

  Widget buildCard(Disciplina d, String porcentagem, VoidCallback onTap) {
    final int pct = int.tryParse(porcentagem.replaceAll('%', '')) ?? 0;

    final Color cor = (pct >= 91)
        ? Colors.blue
        : (pct >= 81)
        ? Colors.orange
        : (pct >= 75)
        ? Colors.red
        : Colors.red.shade700;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
        decoration: BoxDecoration(
          color: cor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              porcentagem,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              d.sigla,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "Faltômetro"),
      body: RefreshIndicator(
        onRefresh: carregarDados,
        child: disciplinas.isEmpty
            ? ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: const [
            SizedBox(height: 250),
            Center(
              child: Text(
                "Nenhuma disciplina cadastrada",
                style: TextStyle(fontSize: 20),
              ),
            ),
          ],
        )
            : ListView(
          children: disciplinas.map((d) {
            final porcentagem = calcularPorcentagem(d);
            return buildCard(d, porcentagem, () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DisciplinaPage(id: d.id!),
                ),
              );
              carregarDados();
            });
          }).toList(),
        ),
      ),
    );
  }
}