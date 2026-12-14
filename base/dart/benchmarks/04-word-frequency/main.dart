import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

void main(List<String> args) {
  if (args.isEmpty) {
    stderr.writeln('Usage: main.dart <input_file> [top_n]');
    exit(1);
  }

  final data = File(args[0]).readAsBytesSync();
  final topN = args.length >= 2 ? int.parse(args[1]) : 10;

  final counts = <String, int>{};
  var wordBuf = Uint8List(64);
  var wordLen = 0;
  var total = 0;

  void flushWord() {
    if (wordLen == 0) return;
    final word = String.fromCharCodes(wordBuf, 0, wordLen);
    counts[word] = (counts[word] ?? 0) + 1;
    total++;
    wordLen = 0;
  }

  for (var i = 0; i < data.length; i++) {
    var b = data[i];
    if ((b >= 65 && b <= 90) || (b >= 97 && b <= 122)) {
      if (b <= 90) b += 32;
      if (wordLen == wordBuf.length) {
        final next = Uint8List(wordBuf.length * 2);
        next.setRange(0, wordLen, wordBuf);
        wordBuf = next;
      }
      wordBuf[wordLen++] = b;
    } else {
      flushWord();
    }
  }
  flushWord();

  final entries = counts.entries.toList()
    ..sort((a, b) {
      final cmp = b.value.compareTo(a.value);
      return cmp != 0 ? cmp : a.key.compareTo(b.key);
    });

  final limit = math.max(0, math.min(topN, entries.length));
  final sb = StringBuffer();
  for (var i = 0; i < limit; i++) {
    final e = entries[i];
    sb.writeln('${e.key} ${e.value}');
  }
  sb.write('total $total unique ${counts.length}');
  print(sb.toString());
}
