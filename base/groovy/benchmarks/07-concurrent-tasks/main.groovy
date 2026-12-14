import groovy.transform.CompileStatic
import java.net.URI
import java.net.URLEncoder
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.http.HttpResponse
import java.nio.charset.StandardCharsets
import java.nio.file.Files
import java.nio.file.Paths
import java.time.Duration
import java.util.concurrent.Callable
import java.util.concurrent.ExecutorService
import java.util.concurrent.Executors
import java.util.concurrent.Future
import java.util.concurrent.atomic.AtomicInteger

@CompileStatic
class JobInput {
    final String id
    final long timeoutMs

    JobInput(String id, long timeoutMs) {
        this.id = id
        this.timeoutMs = timeoutMs
    }
}

@CompileStatic
class JobResult {
    static final int KIND_OK = 0
    static final int KIND_HTTP_ERROR = 1
    static final int KIND_TIMEOUT = 2

    final String id
    final int kind
    final long detail

    JobResult(String id, int kind, long detail) {
        this.id = id
        this.kind = kind
        this.detail = detail
    }
}

@CompileStatic
JobResult runJob(HttpClient client, String baseUrl, JobInput job) {
    String encodedId = URLEncoder.encode(job.id, StandardCharsets.UTF_8).replace("+", "%20")
    HttpRequest request = HttpRequest.newBuilder()
        .uri(URI.create(baseUrl + "/job/" + encodedId))
        .timeout(Duration.ofMillis(Math.max(1L, job.timeoutMs)))
        .GET()
        .build()

    try {
        HttpResponse<String> response = client.send(
            request,
            HttpResponse.BodyHandlers.ofString(StandardCharsets.UTF_8)
        )
        int status = response.statusCode()
        if (status != 200) {
            return new JobResult(job.id, JobResult.KIND_HTTP_ERROR, (long) status)
        }
        long value = Long.parseLong(response.body().trim())
        return new JobResult(job.id, JobResult.KIND_OK, value)
    } catch (Exception ignored) {
        return new JobResult(job.id, JobResult.KIND_TIMEOUT, 0L)
    }
}

@CompileStatic
void runConcurrentTasks(String rawBaseUrl, String jobsPath, int concurrency) {
    String baseUrl = rawBaseUrl.replaceAll("/+\$", "")
    List<JobInput> jobs = new ArrayList<>()

    for (String raw : Files.readAllLines(Paths.get(jobsPath), StandardCharsets.UTF_8)) {
        String line = raw.trim()
        if (line.isEmpty() || line.startsWith("#")) {
            continue
        }
        String[] parts = line.split("\\s+")
        if (parts.length >= 2) {
            jobs.add(new JobInput(parts[0], Long.parseLong(parts[1])))
        }
    }

    JobResult[] results = new JobResult[jobs.size()]
    if (!jobs.isEmpty()) {
        AtomicInteger nextIndex = new AtomicInteger(0)
        int workerCount = Math.min(concurrency, jobs.size())
        HttpClient client = HttpClient.newBuilder()
            .connectTimeout(Duration.ofSeconds(5))
            .build()
        ExecutorService executor = Executors.newFixedThreadPool(workerCount)

        try {
            List<Callable<Void>> tasks = new ArrayList<>(workerCount)
            for (int w = 0; w < workerCount; w++) {
                tasks.add({ ->
                    while (true) {
                        int idx = nextIndex.getAndIncrement()
                        if (idx >= jobs.size()) {
                            break
                        }
                        results[idx] = runJob(client, baseUrl, jobs.get(idx))
                    }
                    return null
                } as Callable<Void>)
            }
            for (Future<Void> f : executor.invokeAll(tasks)) {
                f.get()
            }
        } finally {
            executor.shutdown()
        }

        Arrays.sort(results, { JobResult a, JobResult b -> a.id.compareTo(b.id) } as Comparator<JobResult>)
    }

    int okCount = 0
    int failCount = 0
    long checksum = 0L
    StringBuilder sb = new StringBuilder()

    for (JobResult res : results) {
        if (res.kind == JobResult.KIND_OK) {
            okCount++
            checksum += res.detail
            sb.append(res.id).append(" ok ").append(res.detail).append('\n')
        } else if (res.kind == JobResult.KIND_HTTP_ERROR) {
            failCount++
            sb.append(res.id).append(" http_error ").append(res.detail).append('\n')
        } else {
            failCount++
            sb.append(res.id).append(" timeout\n")
        }
    }

    sb.append("completed ").append(okCount)
      .append(" failed ").append(failCount)
      .append(" checksum ").append(checksum).append('\n')
    print sb.toString()
}

if (args.length < 3) {
    System.err.println "Usage: main.groovy <base_url> <jobs_file> <concurrency>"
    System.exit(1)
}

runConcurrentTasks(args[0], args[1], Math.max(1, Integer.parseInt(args[2])))
