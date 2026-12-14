import java.net.URI
import java.net.URLEncoder
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.http.HttpResponse
import java.nio.charset.StandardCharsets
import java.nio.file.Files
import java.nio.file.Path
import java.time.Duration
import java.util.concurrent.Callable
import java.util.concurrent.Executors
import java.util.concurrent.atomic.AtomicInteger
import kotlin.system.exitProcess

data class JobInput(val id: String, val timeoutMs: Long)

sealed interface JobOutcome {
    data class Ok(val value: Long) : JobOutcome
    data class HttpError(val status: Int) : JobOutcome
    data object Timeout : JobOutcome
}

data class JobResult(val id: String, val outcome: JobOutcome)

fun runJob(client: HttpClient, baseUrl: String, job: JobInput): JobResult {
    val encodedId = URLEncoder.encode(job.id, StandardCharsets.UTF_8).replace("+", "%20")
    val request = HttpRequest.newBuilder()
        .uri(URI.create("$baseUrl/job/$encodedId"))
        .timeout(Duration.ofMillis(maxOf(1L, job.timeoutMs)))
        .GET()
        .build()

    return try {
        val response = client.send(request, HttpResponse.BodyHandlers.ofString(StandardCharsets.UTF_8))
        val status = response.statusCode()
        if (status != 200) {
            JobResult(job.id, JobOutcome.HttpError(status))
        } else {
            val value = response.body().trim().toLong()
            JobResult(job.id, JobOutcome.Ok(value))
        }
    } catch (_: Exception) {
        try {
            Thread.sleep(5)
        } catch (_: InterruptedException) {
            Thread.currentThread().interrupt()
        }
        JobResult(job.id, JobOutcome.Timeout)
    }
}

fun main(args: Array<String>) {
    if (args.size < 3) {
        System.err.println("Usage: main <base_url> <jobs_file> <concurrency>")
        exitProcess(1)
    }

    val baseUrl = args[0].trimEnd('/')
    val jobsPath = Path.of(args[1])
    val concurrency = maxOf(1, args[2].toIntOrNull() ?: 4)

    val jobs = ArrayList<JobInput>()
    for (raw in Files.readAllLines(jobsPath, StandardCharsets.UTF_8)) {
        val line = raw.trim()
        if (line.isEmpty() || line.startsWith("#")) continue
        val parts = line.split(Regex("\\s+"))
        if (parts.size >= 2) {
            val timeoutMs = parts[1].toLongOrNull() ?: continue
            jobs.add(JobInput(parts[0], timeoutMs))
        }
    }

    val results = arrayOfNulls<JobResult>(jobs.size)
    val nextIndex = AtomicInteger(0)
    val workerCount = minOf(concurrency, maxOf(1, jobs.size))
    val client = HttpClient.newBuilder()
        .connectTimeout(Duration.ofSeconds(5))
        .build()
    val executor = Executors.newFixedThreadPool(workerCount)

    try {
        val tasks = List(workerCount) {
            Callable {
                while (true) {
                    val idx = nextIndex.getAndIncrement()
                    if (idx >= jobs.size) break
                    results[idx] = runJob(client, baseUrl, jobs[idx])
                }
            }
        }
        for (future in executor.invokeAll(tasks)) {
            future.get()
        }
    } finally {
        executor.shutdown()
        client.close()
    }

    val sorted = results.filterNotNull().sortedBy { it.id }
    var okCount = 0
    var failCount = 0
    var checksum = 0L
    val sb = StringBuilder()

    for (res in sorted) {
        when (val outcome = res.outcome) {
            is JobOutcome.Ok -> {
                okCount++
                checksum += outcome.value
                sb.append(res.id).append(" ok ").append(outcome.value).append('\n')
            }
            is JobOutcome.HttpError -> {
                failCount++
                sb.append(res.id).append(" http_error ").append(outcome.status).append('\n')
            }
            JobOutcome.Timeout -> {
                failCount++
                sb.append(res.id).append(" timeout\n")
            }
        }
    }

    sb.append("completed ").append(okCount)
        .append(" failed ").append(failCount)
        .append(" checksum ").append(checksum)
    println(sb.toString())
}
