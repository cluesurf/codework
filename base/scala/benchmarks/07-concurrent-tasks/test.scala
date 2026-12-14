import java.nio.charset.StandardCharsets
import java.nio.file.{Files, Path}
import scala.collection.mutable.ArrayBuffer

object Test {
  def main(args: Array[String]): Unit = {
    if (args.length < 3) {
      System.err.println("Usage: Test <base_url> <jobs_file> <concurrency>")
      System.exit(1)
    }

    val baseUrl = args(0).replaceAll("/+$", "")
    val jobsPath = Path.of(args(1))
    val concurrency = math.max(1, args(2).toInt)

    val jobs = ArrayBuffer.empty[Code.JobInput]
    val rawLines = Files.readAllLines(jobsPath, StandardCharsets.UTF_8)
    val iter = rawLines.iterator()
    while (iter.hasNext) {
      val line = iter.next().trim
      if (line.nonEmpty && !line.startsWith("#")) {
        val parts = line.split("\\s+")
        if (parts.length >= 2) {
          jobs += Code.JobInput(parts(0), parts(1).toLong)
        }
      }
    }

    println(Code.runConcurrentJobs(baseUrl, jobs.toVector, concurrency))
  }
}
