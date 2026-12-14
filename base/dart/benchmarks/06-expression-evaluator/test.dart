import 'dart:io';

import 'code.dart';

void main(List<String> args) {
  if (args.isEmpty) {
    stderr.writeln('Usage: test.dart <input_file>');
    exit(1);
  }

  final lines = File(args[0]).readAsLinesSync();
  final output = evaluateLines(lines);
  print(output.join('\n'));
}
