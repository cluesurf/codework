import java.nio.file.Files;
import java.nio.file.Path;

public class Test {
    public static void main(String[] args) throws Exception {
        if (args.length < 2) {
            System.err.println("Usage: java Test <input_file> <top_n>");
            System.exit(1);
        }

        byte[] data = Files.readAllBytes(Path.of(args[0]));
        int topN = Integer.parseInt(args[1]);
        System.out.println(Code.wordFrequency(data, topN));
    }
}
