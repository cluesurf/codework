import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;

public class Test {
    public static void main(String[] args) throws Exception {
        if (args.length < 1) {
            System.err.println("Usage: java Test <input_file>");
            System.exit(1);
        }

        List<String> lines = Files.readAllLines(Path.of(args[0]), StandardCharsets.UTF_8);
        StringBuilder sb = new StringBuilder();
        boolean first = true;

        for (String raw : lines) {
            String line = raw.trim();
            if (line.isEmpty() || line.startsWith("#")) continue;
            if (!first) sb.append('\n');
            first = false;
            sb.append(Code.evaluateLine(line));
        }

        System.out.println(sb.toString());
    }
}
