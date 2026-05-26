import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sos_cidade/app.dart';
import 'package:sos_cidade/core/database/database_helper.dart';
import 'package:sos_cidade/data/repositories/chamado_repository.dart';
import 'package:sos_cidade/presentation/providers/chamado_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final db = await DatabaseHelper.instance.database;
  final repository = ChamadoRepository(db);

  runApp(
    ChangeNotifierProvider(
      create: (_) => ChamadoProvider(repository)..loadChamados(),
      child: const SosCidadeApp(),
    ),
  );
}
