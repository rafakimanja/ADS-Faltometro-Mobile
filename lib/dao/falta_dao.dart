// lib/dao/falta_dao.dart
import 'package:sqflite/sqflite.dart';
import '../database/app_database.dart';
import '../models/falta.dart';

class FaltaDao {

  Future<int> insert(Falta f) async {
    final db = await AppDatabase.instance.database;
    return await db.insert('faltas', f.toMap());
  }

  Future<List<Falta>> getAll() async {
    final db = await AppDatabase.instance.database;
    final result = await db.query('faltas', orderBy: 'data DESC');
    return result.map((e) => Falta.fromMap(e)).toList();
  }

  Future<List<Falta>> getByDisciplina(int disciplinaID) async {
    final db = await AppDatabase.instance.database;
    final result = await db.query(
      'faltas',
      where: 'disciplinaID = ?',
      whereArgs: [disciplinaID],
      orderBy: 'data DESC',
    );
    return result.map((e) => Falta.fromMap(e)).toList();
  }

  Future<Falta?> getById(int id) async {
    final db = await AppDatabase.instance.database;
    final res = await db.query(
      'faltas',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (res.isEmpty) return null;
    return Falta.fromMap(res.first);
  }

  Future<int> update(Falta f) async {
    final db = await AppDatabase.instance.database;
    if (f.id == null) throw ArgumentError('Falta.id is null for update');
    return await db.update(
      'faltas',
      f.toMap(),
      where: 'id = ?',
      whereArgs: [f.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await AppDatabase.instance.database;
    return await db.delete(
      'faltas',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> sumPeriodosByDisciplina(int disciplinaID) async {
    final db = await AppDatabase.instance.database;
    final result = await db.rawQuery(
      'SELECT SUM(periodosFaltados) as total FROM faltas WHERE disciplinaID = ?',
      [disciplinaID],
    );

    if (result.isEmpty) return 0;
    final total = result.first['total'];
    if (total == null) return 0;
    return (total is int) ? total : int.tryParse(total.toString()) ?? 0;
  }
}
