import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sos_cidade/domain/models/chamado.dart';
import 'package:sos_cidade/presentation/providers/chamado_provider.dart';
import 'package:sos_cidade/presentation/screens/chamado_form_screen.dart';
import 'package:sos_cidade/presentation/widgets/chamado_list_item.dart';
import 'package:sos_cidade/presentation/widgets/critical_alert_banner.dart';
import 'package:sos_cidade/presentation/widgets/dashboard_header.dart';
import 'package:sos_cidade/presentation/widgets/status_cards.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  Timer? _refreshTimer;

  @override
  void initState() {
    super.initState();
    _refreshTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  Future<void> _abrirNovoChamado() async {
    await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const ChamadoFormScreen()),
    );
  }

  Future<void> _abrirEdicao(Chamado chamado) async {
    await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => ChamadoFormScreen(chamado: chamado),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ChamadoProvider>();

    return Scaffold(
      body: provider.loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: provider.loadChamados,
              child: CustomScrollView(
                slivers: [
                  const SliverToBoxAdapter(child: DashboardHeader()),
                  const SliverToBoxAdapter(child: SizedBox(height: 16)),
                  const SliverToBoxAdapter(child: StatusCards()),
                  const SliverToBoxAdapter(child: CriticalAlertBanner()),
                  if (provider.error != null)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          provider.error!,
                          style: const TextStyle(color: Colors.red),
                        ),
                      ),
                    ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
                      child: Text(
                        'Chamados',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                  ),
                  if (provider.listaOrdenada.isEmpty)
                    const SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: Text('Nenhum chamado registrado.'),
                      ),
                    )
                  else
                    SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final chamado = provider.listaOrdenada[index];
                          return ChamadoListItem(
                            chamado: chamado,
                            onTap: () => _abrirEdicao(chamado),
                          );
                        },
                        childCount: provider.listaOrdenada.length,
                      ),
                    ),
                  const SliverToBoxAdapter(child: SizedBox(height: 80)),
                ],
              ),
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _abrirNovoChamado,
        icon: const Icon(Icons.add),
        label: const Text('Novo chamado'),
      ),
    );
  }
}
