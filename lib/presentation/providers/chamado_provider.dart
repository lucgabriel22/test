import 'package:flutter/foundation.dart';
import 'package:sos_cidade/core/constants/app_constants.dart';
import 'package:sos_cidade/core/utils/enum_labels.dart';
import 'package:sos_cidade/data/repositories/chamado_repository.dart';
import 'package:sos_cidade/data/seed/seed_data.dart';
import 'package:sos_cidade/domain/models/chamado.dart';

class ChamadoValidationException implements Exception {
  ChamadoValidationException(this.message);
  final String message;

  @override
  String toString() => message;
}

class ChamadoProvider extends ChangeNotifier {
  ChamadoProvider(this._repository);

  final ChamadoRepository _repository;

  List<Chamado> _chamados = [];
  bool _loading = false;
  String? _error;

  List<Chamado> get chamados => _chamados;
  bool get loading => _loading;
  String? get error => _error;

  int get totalChamados => _chamados.length;

  int get abertos =>
      _chamados.where((c) => c.status == StatusChamado.aberto).length;

  int get emAndamento =>
      _chamados.where((c) => c.status == StatusChamado.emAndamento).length;

  int get concluidos =>
      _chamados.where((c) => c.status == StatusChamado.concluido).length;

  int get criticos =>
      _chamados.where((c) => c.prioridade == PrioridadeChamado.critica).length;

  bool get exibirAlertaCriticos =>
      criticos > AppConstants.alertaCriticosLimite;

  List<Chamado> get listaOrdenada {
    final copia = List<Chamado>.from(_chamados);
    copia.sort((a, b) {
      final pesoA = a.prioridade.peso;
      final pesoB = b.prioridade.peso;
      if (pesoA != pesoB) return pesoB.compareTo(pesoA);
      return b.dataAbertura.compareTo(a.dataAbertura);
    });
    return copia;
  }

  Future<void> loadChamados() async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final count = await _repository.count();
      if (count == 0) {
        for (final seed in getSeedChamados()) {
          await _repository.insert(seed);
        }
      }
      _chamados = await _repository.getAll();
    } catch (e) {
      _error = 'Erro ao carregar chamados: $e';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<String?> validar({
    required String titulo,
    required String descricao,
    required String bairro,
    required String responsavel,
    int? excludeId,
  }) async {
    if (titulo.trim().isEmpty) return 'Informe o título';
    if (descricao.trim().isEmpty) return 'A descrição não pode ficar vazia';
    if (bairro.trim().isEmpty) return 'O bairro não pode ficar vazio';
    if (responsavel.trim().isEmpty) return 'Informe o responsável';

    final tituloDuplicado =
        await _repository.tituloExists(titulo, excludeId: excludeId);
    if (tituloDuplicado) return 'Já existe um chamado com este título';

    return null;
  }

  Future<bool> criarChamado({
    required String titulo,
    required String descricao,
    required CategoriaChamado categoria,
    required PrioridadeChamado prioridade,
    required String bairro,
    required String responsavel,
    required DateTime data,
    required StatusChamado status,
  }) async {
    final erro = await validar(
      titulo: titulo,
      descricao: descricao,
      bairro: bairro,
      responsavel: responsavel,
    );
    if (erro != null) throw ChamadoValidationException(erro);

    final chamado = Chamado(
      titulo: titulo.trim(),
      descricao: descricao.trim(),
      categoria: categoria,
      prioridade: prioridade,
      bairro: bairro.trim(),
      responsavel: responsavel.trim(),
      dataAbertura: data,
      status: status,
    );

    await _repository.insert(chamado);
    await loadChamados();
    return true;
  }

  Future<bool> atualizarChamado(Chamado original, {
    required String titulo,
    required String descricao,
    required CategoriaChamado categoria,
    required PrioridadeChamado prioridade,
    required String bairro,
    required String responsavel,
    required StatusChamado status,
  }) async {
    if (!original.isEditavel) {
      throw ChamadoValidationException(
        'Chamados concluídos não podem ser editados',
      );
    }

    final erro = await validar(
      titulo: titulo,
      descricao: descricao,
      bairro: bairro,
      responsavel: responsavel,
      excludeId: original.id,
    );
    if (erro != null) throw ChamadoValidationException(erro);

    final atualizado = original.copyWith(
      titulo: titulo.trim(),
      descricao: descricao.trim(),
      categoria: categoria,
      prioridade: prioridade,
      bairro: bairro.trim(),
      responsavel: responsavel.trim(),
      status: status,
    );

    await _repository.update(atualizado);
    await loadChamados();
    return true;
  }
}
