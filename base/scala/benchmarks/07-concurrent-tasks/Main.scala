import java.net.{URI, URLEncoder}
import java.net.http.{HttpClient, HttpRequest, HttpResponse}
import java.nio.charset.StandardCharsets
import java.nio.file.{Files, Path}
import java.time.Duration
import java.util.concurrent.{Callable, Executors, Future}
import java.util.concurrent.atomic.AtomicInteger
import scala.collection.mutable.ArrayBuffer

object Main {
  private final case class JobInput(id: String, timeoutMs: Long)

  private sealed trait JobOutcome
  private final case class OkOutcome(value: Long) extends JobOutcome
  private final case class HttpErrorOutcome(status: Int) extends JobOutcome
  private case object TimeoutOutcome extends JobOutcome

  private final case class JobResult(id: String, outcome: JobOutcome)

  private def runJob(client: HttpClient, baseUrl: String, job: JobInput): JobResult = {
    val encodedId = URLEncoder.encode(job.id, StandardCharsets.UTF_8).replace("+", "%20")
    val request = HttpRequest.newBuilder()
      .uri(URI.create(s"$baseUrl/job/$encodedId"))
      .timeout(Duration.ofMillis(math.max(1L, job.timeoutMs)))
      .GET()
      .build()

    try {
      val response = client.send(request, HttpResponse.BodyHandlers.ofString(StandardCharsets.UTF_8))
      val status = response.statusCode()
      if (status != 200) {
        JobResult(job.id, HttpErrorOutcome(status))
      } else {
        val value = response.body().trim.toLong
        JobResult(job.id, OkOutcome(value))
      }
    } catch {
      case _: Exception =>
        try {
          Thread.sleep(5)
        } catch {
          case _: InterruptedException =>
            Thread.currentThread().interrupt()
        }
        JobResult(job.id, TimeoutOutcome)
    }
  }

  def main(args: Array[String]): Unit = {
    if (args.length < 3) {
      System.err.println("Usage: Main <base_url> <jobs_file> <concurrency>")
      System.exit(1)
    }

    val baseUrl = args(0).replaceAll("/+$", "")
    val jobsPath = Path.of(args(1))
    val concurrency = math.max(1, args(2).toInt)

    val jobs = ArrayBuffer.empty[JobInput]
    val rawLines = Files.readAllLines(jobsPath, StandardCharsets.UTF_8)
    val iter = rawLines.iterator()
    while (iter.hasNext) {
      val line = iter.next().trim
      if (line.nonEmpty && !line.startsWith("#")) {
        val parts = line.split("\\s+")
        if (parts.length >= 2) {
          jobs += JobInput(parts(0), parts(1).toLong)
        }
      }
    }

    val results = new Array[JobResult](jobs.length)
    val nextIndex = new AtomicInteger(0)
    val workerCount = math.min(concurrency, math.max(1, jobs.length))

    val client = HttpClient.newBuilder()
      .connectTimeout(Duration.ofSeconds(5))
      .build()
    val executor = Executors.newFixedThreadPool(workerCount)

    try {
      val tasks = new java.util.ArrayList[Callable[Unit]](workerCount)
      var w = 0
      while (w < workerCount) {
        tasks.add(new Callable[Unit] {
          override def call(): Unit = {
            while (true) {
              val idx = nextIndex.getAndIncrement()
              if (idx >= jobs.length) return
              results(idx) = runJob(client, baseUrl, jobs(idx))
            }
          }
        })
        w += 1
      }
      val futures = executor.invokeAll(tasks)
      val fIter = futures.iterator()
      while (fIter.hasNext) {
        fIter.next().get()
      }
    } finally {
      executor.shutdown()
    }

    val sorted = results.sortBy(_.id)

    var okCount = 0
    var failCount = 0
    var checksum = 0L
    val sb = new java.lang.StringBuilder()

    for (res <- sorted) {
      res.outcome match {
        case OkOutcome(value) =>
          okCount += 1
          checksum += value
          sb.append(res.id).append(" ok ").append(value).append('\n')
        case HttpErrorOutcome(status) =>
          failCount += 1
          sb.append(res.id).append(" http_error ").append(status).append('\n')
        case TimeoutOutcome =>
          failCount += 1
          sb.append(res.id).append(" timeout\n")
      }
    }

    sb.append("completed ").append(okCount)
      .append(" failed ").append(failCount)
      .append(" checksum ").append(checksum)
    println(sb.toString)
  }
}
