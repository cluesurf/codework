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

Future<List<JobResult>> runAllJobs(
  String baseUrl,
  List<JobInput> jobs,
  int concurrency,
) async {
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

  return results.cast<JobResult>()..sort((a, b) => a.id.compareTo(b.id));
}
