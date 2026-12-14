import java.net.URI;
import java.net.URLEncoder;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.Duration;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.List;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.atomic.AtomicInteger;

public class Main {
    private record JobInput(String id, long timeoutMs) {}

    private sealed interface JobOutcome permits OkOutcome, HttpErrorOutcome, TimeoutOutcome {}
    private record OkOutcome(long value) implements JobOutcome {}
    private record HttpErrorOutcome(int status) implements JobOutcome {}
    private record TimeoutOutcome() implements JobOutcome {}

    private record JobResult(String id, JobOutcome outcome) {}

    private static JobResult runJob(HttpClient client, String baseUrl, JobInput job) {
        String encodedId = URLEncoder.encode(job.id(), StandardCharsets.UTF_8).replace("+", "%20");
        HttpRequest request = HttpRequest.newBuilder()
            .uri(URI.create(baseUrl + "/job/" + encodedId))
            .timeout(Duration.ofMillis(Math.max(1L, job.timeoutMs())))
            .GET()
            .build();

        try {
            HttpResponse<String> response = client.send(request, HttpResponse.BodyHandlers.ofString(StandardCharsets.UTF_8));
            int status = response.statusCode();
            if (status != 200) {
                return new JobResult(job.id(), new HttpErrorOutcome(status));
            }
            long value = Long.parseLong(response.body().trim());
            return new JobResult(job.id(), new OkOutcome(value));
        } catch (Exception e) {
            try {
                Thread.sleep(5);
            } catch (InterruptedException ie) {
                Thread.currentThread().interrupt();
            }
            return new JobResult(job.id(), new TimeoutOutcome());
        }
    }

    public static void main(String[] args) throws Exception {
        if (args.length < 3) {
            System.err.println("Usage: java Main <base_url> <jobs_file> <concurrency>");
            System.exit(1);
        }

        String baseUrl = args[0].replaceAll("/+$", "");
        Path jobsPath = Path.of(args[1]);
        int concurrency = Math.max(1, Integer.parseInt(args[2]));

        List<JobInput> jobs = new ArrayList<>();
        for (String raw : Files.readAllLines(jobsPath, StandardCharsets.UTF_8)) {
            String line = raw.trim();
            if (line.isEmpty() || line.startsWith("#")) continue;
            String[] parts = line.split("\\s+");
            if (parts.length >= 2) {
                jobs.add(new JobInput(parts[0], Long.parseLong(parts[1])));
            }
        }

        JobResult[] results = new JobResult[jobs.size()];
        AtomicInteger nextIndex = new AtomicInteger(0);
        int workerCount = Math.min(concurrency, Math.max(1, jobs.size()));

        HttpClient client = HttpClient.newBuilder()
            .connectTimeout(Duration.ofSeconds(5))
            .build();
        ExecutorService executor = Executors.newFixedThreadPool(workerCount);

        try {
            List<Callable<Void>> tasks = new ArrayList<>(workerCount);
            for (int w = 0; w < workerCount; w++) {
                tasks.add(() -> {
                    while (true) {
                        int idx = nextIndex.getAndIncrement();
                        if (idx >= jobs.size()) break;
                        results[idx] = runJob(client, baseUrl, jobs.get(idx));
                    }
                    return null;
                });
            }
            for (Future<Void> f : executor.invokeAll(tasks)) {
                f.get();
            }
        } finally {
            executor.shutdown();
            client.close();
        }

        Arrays.sort(results, Comparator.comparing(JobResult::id));

        int okCount = 0;
        int failCount = 0;
        long checksum = 0L;
        StringBuilder sb = new StringBuilder();

        for (JobResult res : results) {
            JobOutcome outcome = res.outcome();
            if (outcome instanceof OkOutcome ok) {
                okCount++;
                checksum += ok.value();
                sb.append(res.id()).append(" ok ").append(ok.value()).append('\n');
            } else if (outcome instanceof HttpErrorOutcome err) {
                failCount++;
                sb.append(res.id()).append(" http_error ").append(err.status()).append('\n');
            } else {
                failCount++;
                sb.append(res.id()).append(" timeout\n");
            }
        }

        sb.append("completed ").append(okCount)
          .append(" failed ").append(failCount)
          .append(" checksum ").append(checksum);
        System.out.println(sb.toString());
    }
}
