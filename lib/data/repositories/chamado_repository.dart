import 'package:sqflite/sqflite.dart';
import 'package:sos_cidade/domain/models/chamado.dart';

class ChamadoRepository {
  ChamadoRepository(this._db);

  final Database _db;
  static const _table = 'chamados';

  Future<List<Chamado>> getAll() async {
    final maps = await _db.query(_table, orderBy: 'data_abertura DESC');
    return maps.map(Chamado.fromMap).toList();
  }

  Future<int> count() async {
    final result =
        await _db.rawQuery('SELECT COUNT(*) as total FROM $_table');
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<bool> tituloExists(String titulo, {int? excludeId}) async {
    final normalized = titulo.trim().toLowerCase();
    final maps = await _db.query(_table, columns: ['id', 'titulo']);
    for (final map in maps) {
      final id = map['id'] as int;
      final existing = (map['titulo'] as String).trim().toLowerCase();
      if (existing == normalized && id != excludeId) return true;
    }
    return false;
  }

  Future<Chamado> insert(Chamado chamado) async {
    final id = await _db.insert(_table, chamado.toMap());
    return chamado.copyWith(id: id);
  }

  Future<void> update(Chamado chamado) async {
    if (chamado.id == null) {
      throw ArgumentError('Chamado sem id não pode ser atualizado');
    }
    await _db.update(
      _table,
      chamado.toMap(),
      where: 'id = ?',
      whereArgs: [chamado.id],
    );
  }

  Future<void> delete(int id) async {
    await _db.delete(_table, where: 'id = ?', whereArgs: [id]);
  }
}
