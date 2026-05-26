import 'package:flutter_test/flutter_test.dart';
import 'package:sos_cidade/core/utils/date_utils.dart';

void main() {
  test('formatTempoDesdeAbertura exibe horas e minutos', () {
    final texto = formatTempoDesdeAbertura(const Duration(hours: 2, minutes: 15));
    expect(texto, contains('2'));
    expect(texto, contains('15'));
  });
}
