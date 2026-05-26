import 'package:intl/intl.dart';

final _dateFormat = DateFormat('dd/MM/yyyy HH:mm');
final _clockFormat = DateFormat('dd/MM/yyyy HH:mm:ss');

String formatDateTime(DateTime date) => _dateFormat.format(date);

String formatClock(DateTime date) => _clockFormat.format(date);

String formatTempoDesdeAbertura(Duration duration) {
  if (duration.inMinutes < 1) return 'Aberto há menos de 1 minuto';
  if (duration.inHours < 1) {
    final m = duration.inMinutes;
    return 'Aberto há $m ${m == 1 ? 'minuto' : 'minutos'}';
  }
  if (duration.inDays < 1) {
    final h = duration.inHours;
    final m = duration.inMinutes % 60;
    if (m == 0) return 'Aberto há $h ${h == 1 ? 'hora' : 'horas'}';
    return 'Aberto há ${h}h ${m}min';
  }
  final d = duration.inDays;
  return 'Aberto há $d ${d == 1 ? 'dia' : 'dias'}';
}
