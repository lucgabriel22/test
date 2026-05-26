import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sos_cidade/core/utils/date_utils.dart';
import 'package:sos_cidade/core/utils/enum_labels.dart';
import 'package:sos_cidade/domain/models/chamado.dart';
import 'package:sos_cidade/presentation/providers/chamado_provider.dart';

class ChamadoFormScreen extends StatefulWidget {
  const ChamadoFormScreen({super.key, this.chamado});

  final Chamado? chamado;

  bool get isEdicao => chamado != null;

  @override
  State<ChamadoFormScreen> createState() => _ChamadoFormScreenState();
}

class _ChamadoFormScreenState extends State<ChamadoFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _tituloController;
  late final TextEditingController _descricaoController;
  late final TextEditingController _bairroController;
  late final TextEditingController _responsavelController;

  late CategoriaChamado _categoria;
  late PrioridadeChamado _prioridade;
  late StatusChamado _status;
  late DateTime _data;
  bool _salvando = false;

  bool get _bloqueadoEdicao =>
      widget.isEdicao && widget.chamado!.status == StatusChamado.concluido;

  @override
  void initState() {
    super.initState();
    final c = widget.chamado;
    _tituloController = TextEditingController(text: c?.titulo ?? '');
    _descricaoController = TextEditingController(text: c?.descricao ?? '');
    _bairroController = TextEditingController(text: c?.bairro ?? '');
    _responsavelController = TextEditingController(text: c?.responsavel ?? '');
    _categoria = c?.categoria ?? CategoriaChamado.transito;
    _prioridade = c?.prioridade ?? PrioridadeChamado.media;
    _status = c?.status ?? StatusChamado.aberto;
    _data = c?.dataAbertura ?? DateTime.now();
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _descricaoController.dispose();
    _bairroController.dispose();
    _responsavelController.dispose();
    super.dispose();
  }

  Future<void> _salvar() async {
    if (_bloqueadoEdicao) {
      _mostrarErro('Chamados concluídos não podem ser editados');
      return;
    }
    if (!_formKey.currentState!.validate()) return;

    setState(() => _salvando = true);
    final provider = context.read<ChamadoProvider>();

    try {
      if (widget.isEdicao) {
        await provider.atualizarChamado(
          widget.chamado!,
          titulo: _tituloController.text,
          descricao: _descricaoController.text,
          categoria: _categoria,
          prioridade: _prioridade,
          bairro: _bairroController.text,
          responsavel: _responsavelController.text,
          status: _status,
        );
      } else {
        await provider.criarChamado(
          titulo: _tituloController.text,
          descricao: _descricaoController.text,
          categoria: _categoria,
          prioridade: _prioridade,
          bairro: _bairroController.text,
          responsavel: _responsavelController.text,
          data: _data,
          status: _status,
        );
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.isEdicao
                ? 'Chamado atualizado com sucesso'
                : 'Chamado registrado com sucesso',
          ),
        ),
      );
      Navigator.pop(context, true);
    } on ChamadoValidationException catch (e) {
      _mostrarErro(e.message);
    } catch (e) {
      _mostrarErro('Erro ao salvar: $e');
    } finally {
      if (mounted) setState(() => _salvando = false);
    }
  }

  void _mostrarErro(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: Colors.red),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEdicao ? 'Editar chamado' : 'Novo chamado'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (_bloqueadoEdicao)
              Card(
                color: Colors.orange.shade50,
                child: const ListTile(
                  leading: Icon(Icons.lock, color: Colors.orange),
                  title: Text('Este chamado está concluído e não pode ser editado'),
                ),
              ),
            TextFormField(
              controller: _tituloController,
              enabled: !_bloqueadoEdicao,
              decoration: const InputDecoration(
                labelText: 'Título *',
                border: OutlineInputBorder(),
              ),
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Informe o título';
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _descricaoController,
              enabled: !_bloqueadoEdicao,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Descrição *',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
              validator: (v) {
                if (v == null || v.trim().isEmpty) {
                  return 'A descrição não pode ficar vazia';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            _dropdown<CategoriaChamado>(
              label: 'Categoria *',
              value: _categoria,
              items: CategoriaChamado.values,
              itemLabel: (c) => c.label,
              onChanged: _bloqueadoEdicao
                  ? null
                  : (v) => setState(() => _categoria = v!),
            ),
            const SizedBox(height: 12),
            _dropdown<PrioridadeChamado>(
              label: 'Prioridade *',
              value: _prioridade,
              items: PrioridadeChamado.values,
              itemLabel: (p) => p.label,
              onChanged: _bloqueadoEdicao
                  ? null
                  : (v) => setState(() => _prioridade = v!),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _bairroController,
              enabled: !_bloqueadoEdicao,
              decoration: const InputDecoration(
                labelText: 'Bairro *',
                border: OutlineInputBorder(),
              ),
              validator: (v) {
                if (v == null || v.trim().isEmpty) {
                  return 'O bairro não pode ficar vazio';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _responsavelController,
              enabled: !_bloqueadoEdicao,
              decoration: const InputDecoration(
                labelText: 'Responsável *',
                border: OutlineInputBorder(),
              ),
              validator: (v) {
                if (v == null || v.trim().isEmpty) {
                  return 'Informe o responsável';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            InputDecorator(
              decoration: const InputDecoration(
                labelText: 'Data de abertura',
                border: OutlineInputBorder(),
              ),
              child: Text(formatDateTime(_data)),
            ),
            const SizedBox(height: 12),
            _dropdown<StatusChamado>(
              label: 'Status *',
              value: _status,
              items: StatusChamado.values,
              itemLabel: (s) => s.label,
              onChanged: _bloqueadoEdicao
                  ? null
                  : (v) => setState(() => _status = v!),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _bloqueadoEdicao || _salvando ? null : _salvar,
              icon: _salvando
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save),
              label: Text(_salvando ? 'Salvando...' : 'Salvar'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dropdown<T>({
    required String label,
    required T value,
    required List<T> items,
    required String Function(T) itemLabel,
    required void Function(T?)? onChanged,
  }) {
    return DropdownButtonFormField<T>(
      value: value,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      items: items
          .map(
            (e) => DropdownMenuItem(value: e, child: Text(itemLabel(e))),
          )
          .toList(),
      onChanged: onChanged,
    );
  }
}
