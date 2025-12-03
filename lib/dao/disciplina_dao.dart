import 'package:sqflite/sqflite.dart';
import '../database/app_database.dart';
import '/models/disciplina.dart';

class DisciplinaDao {
  Future<int> insert(Disciplina d) async {
    final db = await AppDatabase.instance.database;
    return await db.insert('disciplinas', d.toMap());
  }

  Future<List<Disciplina>> getAll() async {
    final db = await AppDatabase.instance.database;

    final result = await db.query(
      'disciplinas',
      orderBy: 'titulo ASC',
    );

    return result.map((e) => Disciplina.fromMap(e)).toList();
  }

  Future<Disciplina?> getById(int id) async {
    final db = await AppDatabase.instance.database;

    final res = await db.query(
      'disciplinas',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (res.isEmpty) return null;

    return Disciplina.fromMap(res.first);
  }

  Future<int> update(Disciplina d) async {
    final db = await AppDatabase.instance.database;

    return await db.update(
      'disciplinas',
      d.toMap(),
      where: 'id = ?',
      whereArgs: [d.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await AppDatabase.instance.database;
    return await db.delete(
      'disciplinas',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Conta quantas disciplinas existem
  Future<int> count() async {
    final db = await AppDatabase.instance.database;

    final res = await db.rawQuery("SELECT COUNT(*) as total FROM disciplinas");
    return Sqflite.firstIntValue(res) ?? 0;
  }

  /// Busca disciplinas que contenham um texto (para filtros e buscas)
  Future<List<Disciplina>> search(String text) async {
    final db = await AppDatabase.instance.database;

    final result = await db.query(
      'disciplinas',
      where: 'titulo LIKE ? OR sigla LIKE ?',
      whereArgs: ['%$text%', '%$text%'],
      orderBy: 'titulo ASC',
    );

    return result.map((e) => Disciplina.fromMap(e)).toList();
  }
}
