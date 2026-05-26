import 'package:flutter/material.dart';
import 'package:sos_cidade/domain/models/chamado.dart';

extension CategoriaChamadoLabel on CategoriaChamado {
  String get label => switch (this) {
        CategoriaChamado.transito => 'Trânsito',
        CategoriaChamado.iluminacao => 'Iluminação',
        CategoriaChamado.saneamento => 'Saneamento',
        CategoriaChamado.seguranca => 'Segurança',
        CategoriaChamado.limpezaUrbana => 'Limpeza urbana',
        CategoriaChamado.desastreNatural => 'Desastre natural',
      };

  IconData get icon => switch (this) {
        CategoriaChamado.transito => Icons.traffic,
        CategoriaChamado.iluminacao => Icons.lightbulb_outline,
        CategoriaChamado.saneamento => Icons.water_drop_outlined,
        CategoriaChamado.seguranca => Icons.security,
        CategoriaChamado.limpezaUrbana => Icons.delete_outline,
        CategoriaChamado.desastreNatural => Icons.flood,
      };
}

extension PrioridadeChamadoLabel on PrioridadeChamado {
  String get label => switch (this) {
        PrioridadeChamado.baixa => 'Baixa',
        PrioridadeChamado.media => 'Média',
        PrioridadeChamado.alta => 'Alta',
        PrioridadeChamado.critica => 'Crítica',
      };

  Color get color => switch (this) {
        PrioridadeChamado.baixa => Colors.grey,
        PrioridadeChamado.media => Colors.amber,
        PrioridadeChamado.alta => Colors.deepOrange,
        PrioridadeChamado.critica => Colors.red,
      };

  int get peso => switch (this) {
        PrioridadeChamado.baixa => 1,
        PrioridadeChamado.media => 2,
        PrioridadeChamado.alta => 3,
        PrioridadeChamado.critica => 4,
      };
}

extension StatusChamadoLabel on StatusChamado {
  String get label => switch (this) {
        StatusChamado.aberto => 'Aberto',
        StatusChamado.emAndamento => 'Em andamento',
        StatusChamado.concluido => 'Concluído',
      };

  IconData get icon => switch (this) {
        StatusChamado.aberto => Icons.schedule,
        StatusChamado.emAndamento => Icons.engineering,
        StatusChamado.concluido => Icons.check_circle_outline,
      };

  Color get color => switch (this) {
        StatusChamado.aberto => const Color(0xFF2196F3),
        StatusChamado.emAndamento => const Color(0xFFFF9800),
        StatusChamado.concluido => const Color(0xFF4CAF50),
      };
}
