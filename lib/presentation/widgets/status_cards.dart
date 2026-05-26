import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sos_cidade/core/constants/app_constants.dart';
import 'package:sos_cidade/presentation/providers/chamado_provider.dart';

class StatusCards extends StatelessWidget {
  const StatusCards({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ChamadoProvider>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.6,
        children: [
          _StatusCard(
            label: 'Abertos',
            value: provider.abertos,
            color: AppConstants.corAberto,
            icon: Icons.inbox_outlined,
          ),
          _StatusCard(
            label: 'Em andamento',
            value: provider.emAndamento,
            color: AppConstants.corEmAndamento,
            icon: Icons.pending_actions,
          ),
          _StatusCard(
            label: 'Concluídos',
            value: provider.concluidos,
            color: AppConstants.corConcluido,
            icon: Icons.task_alt,
          ),
          _StatusCard(
            label: 'Críticos',
            value: provider.criticos,
            color: AppConstants.corCritico,
            icon: Icons.warning_amber_rounded,
          ),
        ],
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  final String label;
  final int value;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color.withValues(alpha: 0.15),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '$value',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                  Text(
                    label,
                    style: Theme.of(context).textTheme.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
