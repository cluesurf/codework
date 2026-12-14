import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

final class JobInput {
  final String id;
  final int timeoutMs;

  const JobInput(this.id, this.timeoutMs);
}

final class JobResult {
  final String id;
  final String status;
  final int detail;

  const JobResult(this.id, this.status, this.detail);
}

Future<JobResult> runJob(HttpClient client, String baseUrl, JobInput job) async {
  HttpClientRequest? activeRequest;
  var timedOut = false;

  Future<JobResult> execute() async {
    try {
      final uri = Uri.parse('$baseUrl/job/${Uri.encodeComponent(job.id)}');
      final request = await client.getUrl(uri);
      if (timedOut) {
        request.abort();
        return JobResult(job.id, 'timeout', 0);
      }
      activeRequest = request;
      final response = await request.close();
      if (response.statusCode != 200) {
        await response.drain<void>();
        return JobResult(job.id, 'http_error', response.statusCode);
      }
      final body = await response.transform(utf8.decoder).join();
      final value = int.parse(body.trim());
      return JobResult(job.id, 'ok', value);
    } catch (_) {
      return JobResult(job.id, 'timeout', 0);
    }
  }

  return execute().timeout(
    Duration(milliseconds: math.max(1, job.timeoutMs)),
    onTimeout: () {
      timedOut = true;
      activeRequest?.abort();
      return JobResult(job.id, 'timeout', 0);
    },
  );
}

Future<void> main(List<String> args) async {
  if (args.length < 3) {
    stderr.writeln('Usage: main.dart <base_url> <jobs_file> <concurrency>');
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

  final results = List<JobResult?>.filled(jobs.length, null);
  var nextIndex = 0;
  final workerCount = math.min(concurrency, math.max(1, jobs.length));

  final client = HttpClient()..connectionTimeout = const Duration(seconds: 5);

  try {
    Future<void> worker() async {
      while (true) {
        final idx = nextIndex++;
        if (idx >= jobs.length) return;
        results[idx] = await runJob(client, baseUrl, jobs[idx]);
      }
    }

    await Future.wait([for (var w = 0; w < workerCount; w++) worker()]);
  } finally {
    client.close(force: true);
  }

  final completed = results.cast<JobResult>()
    ..sort((a, b) => a.id.compareTo(b.id));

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
