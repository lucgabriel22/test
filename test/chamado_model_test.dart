import 'package:flutter_test/flutter_test.dart';
import 'package:sos_cidade/domain/models/chamado.dart';

void main() {
  test('chamado concluído não é editável', () {
    final chamado = Chamado(
      titulo: 'X',
      descricao: 'd',
      categoria: CategoriaChamado.transito,
      prioridade: PrioridadeChamado.media,
      bairro: 'A',
      responsavel: 'R',
      dataAbertura: DateTime(2024),
      status: StatusChamado.concluido,
    );
    expect(chamado.isEditavel, false);
  });
}
