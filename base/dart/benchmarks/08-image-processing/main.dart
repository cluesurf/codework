import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

int clampInt(int value, int lo, int hi) {
  if (value < lo) return lo;
  if (value > hi) return hi;
  return value;
}

final class P6Header {
  final int width;
  final int height;
  final int offset;

  const P6Header(this.width, this.height, this.offset);
}

P6Header parseP6Header(Uint8List raw) {
  var index = 0;
  final len = raw.length;
  final tokens = <String>[];

  while (tokens.length < 4 && index < len) {
    while (index < len) {
      final b = raw[index];
      if (b != 32 && b != 9 && b != 10 && b != 13) break;
      index++;
    }
    if (index < len && raw[index] == 35) {
      while (index < len && raw[index] != 10) {
        index++;
      }
      continue;
    }
    final start = index;
    while (index < len) {
      final b = raw[index];
      if (b == 32 || b == 9 || b == 10 || b == 13 || b == 35) break;
      index++;
    }
    if (index > start) {
      tokens.add(String.fromCharCodes(raw, start, index));
    }
  }

  if (tokens.length < 4 || tokens[0] != 'P6' || int.parse(tokens[3]) != 255) {
    throw const FormatException('Expected binary P6 PPM with maxval 255');
  }
  return P6Header(int.parse(tokens[1]), int.parse(tokens[2]), index + 1);
}

void main(List<String> args) {
  if (args.length < 4) {
    stderr.writeln('Usage: main.dart <input_ppm> <output_pgm> <out_width> <out_height> [workers]');
    exit(1);
  }

  final inputPath = args[0];
  final outputPath = args[1];
  final outW = int.parse(args[2]);
  final outH = int.parse(args[3]);

  final raw = File(inputPath).readAsBytesSync();
  final header = parseP6Header(raw);
  final inW = header.width;
  final inH = header.height;
  final offset = header.offset;

  final inCount = inW * inH;
  final gray = Float64List(inCount);
  for (var i = 0; i < inCount; i++) {
    final p = offset + i * 3;
    gray[i] = 0.299 * raw[p] + 0.587 * raw[p + 1] + 0.114 * raw[p + 2];
  }

  final outCount = outW * outH;
  final resized = Float64List(outCount);
  for (var dy = 0; dy < outH; dy++) {
    final sy = outH > 1 ? dy * (inH - 1) / (outH - 1) : 0.0;
    final y0 = sy.floor();
    final y1 = math.min(y0 + 1, inH - 1);
    final fy = sy - y0;
    final oneMinusFy = 1.0 - fy;
    final rowY0 = y0 * inW;
    final rowY1 = y1 * inW;
    final outRow = dy * outW;
    for (var dx = 0; dx < outW; dx++) {
      final sx = outW > 1 ? dx * (inW - 1) / (outW - 1) : 0.0;
      final x0 = sx.floor();
      final x1 = math.min(x0 + 1, inW - 1);
      final fx = sx - x0;
      final oneMinusFx = 1.0 - fx;
      resized[outRow + dx] =
          oneMinusFx * oneMinusFy * gray[rowY0 + x0] +
          fx * oneMinusFy * gray[rowY0 + x1] +
          oneMinusFx * fy * gray[rowY1 + x0] +
          fx * fy * gray[rowY1 + x1];
    }
  }

  const weights = [1.0, 4.0, 6.0, 4.0, 1.0];
  final blurred = Float64List(outCount);
  for (var y = 0; y < outH; y++) {
    final outRow = y * outW;
    for (var x = 0; x < outW; x++) {
      var acc = 0.0;
      for (var ky = -2; ky <= 2; ky++) {
        final sy = clampInt(y + ky, 0, outH - 1) * outW;
        final wy = weights[ky + 2];
        for (var kx = -2; kx <= 2; kx++) {
          final sx = clampInt(x + kx, 0, outW - 1);
          acc += resized[sy + sx] * wy * weights[kx + 2];
        }
      }
      blurred[outRow + x] = acc / 256.0;
    }
  }

  final edges = Float64List(outCount);
  var minVal = double.infinity;
  var maxVal = double.negativeInfinity;
  for (var y = 0; y < outH; y++) {
    final ym1 = clampInt(y - 1, 0, outH - 1) * outW;
    final y0 = y * outW;
    final yp1 = clampInt(y + 1, 0, outH - 1) * outW;
    for (var x = 0; x < outW; x++) {
      final xm1 = clampInt(x - 1, 0, outW - 1);
      final xp1 = clampInt(x + 1, 0, outW - 1);
      final gx =
          -blurred[ym1 + xm1] + blurred[ym1 + xp1] -
          2.0 * blurred[y0 + xm1] + 2.0 * blurred[y0 + xp1] -
          blurred[yp1 + xm1] + blurred[yp1 + xp1];
      final gy =
          -blurred[ym1 + xm1] - 2.0 * blurred[ym1 + x] - blurred[ym1 + xp1] +
          blurred[yp1 + xm1] + 2.0 * blurred[yp1 + x] + blurred[yp1 + xp1];
      final mag = math.sqrt(gx * gx + gy * gy);
      edges[y0 + x] = mag;
      if (mag < minVal) minVal = mag;
      if (mag > maxVal) maxVal = mag;
    }
  }

  final headerBytes = ascii.encode('P5\n$outW $outH\n255\n');
  final outBytes = Uint8List(headerBytes.length + outCount);
  outBytes.setRange(0, headerBytes.length, headerBytes);

  final span = maxVal - minVal;
  var minByte = 255;
  var maxByte = 0;
  var pixelSum = 0;

  for (var i = 0; i < outCount; i++) {
    final value = span < 1e-12
        ? 0
        : clampInt(((edges[i] - minVal) * 255.0 / span + 0.5).floor(), 0, 255);
    outBytes[headerBytes.length + i] = value;
    if (value < minByte) minByte = value;
    if (value > maxByte) maxByte = value;
    pixelSum += value;
  }

  File(outputPath).writeAsBytesSync(outBytes);

  final mean = pixelSum / outCount;
  print('dimensions ${outW}x$outH min $minByte max $maxByte mean ${mean.toStringAsFixed(4)} sum $pixelSum');
}
