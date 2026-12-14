import java.nio.charset.StandardCharsets
import java.nio.file.Files
import java.nio.file.Path
import kotlin.system.exitProcess

fun main(args: Array<String>) {
    if (args.size < 3) {
        System.err.println("Usage: test <base_url> <jobs_file> <concurrency>")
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

    println(runConcurrentJobs(baseUrl, jobs, concurrency))
}
