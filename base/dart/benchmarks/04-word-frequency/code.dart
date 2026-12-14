import 'dart:math' as math;
import 'dart:typed_data';

final class WordFrequencyResult {
  final List<MapEntry<String, int>> topEntries;
  final int total;
  final int unique;

  const WordFrequencyResult(this.topEntries, this.total, this.unique);
}

WordFrequencyResult countWordFrequencies(Uint8List data, int topN) {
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
  return WordFrequencyResult(entries.sublist(0, limit), total, counts.length);
}
