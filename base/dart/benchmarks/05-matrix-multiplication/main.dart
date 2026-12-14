import 'dart:io';
import 'dart:typed_data';

final class TokenReader {
  final Uint8List bytes;
  int pos = 0;

  TokenReader(this.bytes);

  String? nextToken() {
    final len = bytes.length;
    while (pos < len) {
      final c = bytes[pos];
      if (c != 32 && c != 9 && c != 10 && c != 13) break;
      pos++;
    }
    if (pos >= len) return null;
    final start = pos;
    while (pos < len) {
      final c = bytes[pos];
      if (c == 32 || c == 9 || c == 10 || c == 13) break;
      pos++;
    }
    return String.fromCharCodes(bytes, start, pos);
  }
}

String fmt(double value) {
  final normalized = value.abs() < 1e-12 ? 0.0 : value;
  return normalized.toStringAsFixed(6);
}

void main(List<String> args) {
  if (args.isEmpty) {
    stderr.writeln('Usage: main.dart <input_file>');
    exit(1);
  }

  final reader = TokenReader(File(args[0]).readAsBytesSync());
  final nTok = reader.nextToken();
  if (nTok == null) exit(1);
  final n = int.parse(nTok);
  final count = n * n;

  final a = Float64List(count);
  final b = Float64List(count);
  for (var i = 0; i < count; i++) {
    final tok = reader.nextToken();
    if (tok == null) exit(1);
    a[i] = double.parse(tok);
  }
  for (var i = 0; i < count; i++) {
    final tok = reader.nextToken();
    if (tok == null) exit(1);
    b[i] = double.parse(tok);
  }

  final c = Float64List(count);
  for (var i = 0; i < n; i++) {
    final iRow = i * n;
    for (var k = 0; k < n; k++) {
      final aik = a[iRow + k];
      final kRow = k * n;
      for (var j = 0; j < n; j++) {
        c[iRow + j] += aik * b[kRow + j];
      }
    }
  }

  var trace = 0.0;
  for (var i = 0; i < n; i++) {
    trace += c[i * n + i];
  }
  var sum = 0.0;
  for (var i = 0; i < count; i++) {
    sum += c[i];
  }
  final mid = n ~/ 2;

  print('size $n');
  print('trace ${fmt(trace)}');
  print('sum ${fmt(sum)}');
  print('corners ${fmt(c[0])} ${fmt(c[mid * n + mid])} ${fmt(c[count - 1])}');
}
