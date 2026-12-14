import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;

public class Test {
    public static void main(String[] args) throws Exception {
        if (args.length < 3) {
            System.err.println("Usage: java Test <base_url> <jobs_file> <concurrency>");
            System.exit(1);
        }

        String baseUrl = args[0].replaceAll("/+$", "");
        Path jobsPath = Path.of(args[1]);
        int concurrency = Math.max(1, Integer.parseInt(args[2]));

        List<Code.JobInput> jobs = new ArrayList<>();
        for (String raw : Files.readAllLines(jobsPath, StandardCharsets.UTF_8)) {
            String line = raw.trim();
            if (line.isEmpty() || line.startsWith("#")) continue;
            String[] parts = line.split("\\s+");
            if (parts.length >= 2) {
                jobs.add(new Code.JobInput(parts[0], Long.parseLong(parts[1])));
            }
        }

        System.out.println(Code.runConcurrentJobs(baseUrl, jobs, concurrency));
    }
}
