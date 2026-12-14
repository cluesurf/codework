import 'dart:io';

import 'code.dart';

void main(List<String> args) {
  if (args.isEmpty) {
    stderr.writeln('Usage: test.dart <input_file> [top_n]');
    exit(1);
  }

  final data = File(args[0]).readAsBytesSync();
  final topN = args.length >= 2 ? int.parse(args[1]) : 10;

  final result = countWordFrequencies(data, topN);
  final sb = StringBuffer();
  for (final e in result.topEntries) {
    sb.writeln('${e.key} ${e.value}');
  }
  sb.write('total ${result.total} unique ${result.unique}');
  print(sb.toString());
}
