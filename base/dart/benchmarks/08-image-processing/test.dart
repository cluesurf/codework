import 'dart:io';

import 'code.dart';

void main(List<String> args) {
  if (args.length < 4) {
    stderr.writeln('Usage: test.dart <input_ppm> <output_pgm> <out_width> <out_height> [workers]');
    exit(1);
  }

  final inputPath = args[0];
  final outputPath = args[1];
  final outW = int.parse(args[2]);
  final outH = int.parse(args[3]);

  final raw = File(inputPath).readAsBytesSync();
  final result = processImage(raw, outW, outH);
  File(outputPath).writeAsBytesSync(result.pgmBytes);

  print(
    'dimensions ${result.width}x${result.height} min ${result.minByte} max ${result.maxByte} mean ${result.mean.toStringAsFixed(4)} sum ${result.sum}',
  );
}
