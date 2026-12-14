import 'dart:io';
import 'dart:math' as math;

import 'code.dart';

Future<void> main(List<String> args) async {
  if (args.length < 3) {
    stderr.writeln('Usage: test.dart <base_url> <jobs_file> <concurrency>');
    exit(1);
  }

  final baseUrl = args[0].replaceAll(RegExp(r'/+$'), '');
  final jobsPath = args[1];
  final concurrency = math.max(1, int.parse(args[2]));

  final jobs = <JobInput>[];
  for (final raw in File(jobsPath).readAsLinesSync()) {
    final line = raw.trim();
    if (line.isEmpty || line.startsWith('#')) continue;
    final parts = line.split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      jobs.add(JobInput(parts[0], int.parse(parts[1])));
    }
  }

  final completed = await runAllJobs(baseUrl, jobs, concurrency);

  var okCount = 0;
  var failCount = 0;
  var checksum = 0;
  final sb = StringBuffer();

  for (final res in completed) {
    if (res.status == 'ok') {
      okCount++;
      checksum += res.detail;
      sb.writeln('${res.id} ok ${res.detail}');
    } else if (res.status == 'http_error') {
      failCount++;
      sb.writeln('${res.id} http_error ${res.detail}');
    } else {
      failCount++;
      sb.writeln('${res.id} timeout');
    }
  }

  sb.write('completed $okCount failed $failCount checksum $checksum');
  print(sb.toString());
}
