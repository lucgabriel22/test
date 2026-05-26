import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sos_cidade/core/constants/app_constants.dart';
import 'package:sos_cidade/presentation/providers/chamado_provider.dart';

class CriticalAlertBanner extends StatelessWidget {
  const CriticalAlertBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ChamadoProvider>();
    if (!provider.exibirAlertaCriticos) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Material(
        color: AppConstants.corCritico.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppConstants.corCritico),
          ),
          child: Row(
            children: [
              const Icon(Icons.error_outline, color: AppConstants.corCritico),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Atenção: mais de ${AppConstants.alertaCriticosLimite} '
                  'chamados críticos abertos (${provider.criticos})!',
                  style: TextStyle(
                    color: AppConstants.corCritico,
                    fontWeight: FontWeight.w600,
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
