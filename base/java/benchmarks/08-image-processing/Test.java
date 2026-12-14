import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Locale;

public class Test {
    public static void main(String[] args) throws Exception {
        if (args.length < 4) {
            System.err.println("Usage: java Test <input_ppm> <output_pgm> <out_width> <out_height> [workers]");
            System.exit(1);
        }

        Path inputPath = Path.of(args[0]);
        Path outputPath = Path.of(args[1]);
        int outW = Integer.parseInt(args[2]);
        int outH = Integer.parseInt(args[3]);
        int workers = args.length >= 5 ? Math.max(1, Integer.parseInt(args[4])) : 1;

        byte[] raw = Files.readAllBytes(inputPath);
        Code.ImageOutput out = Code.processImage(raw, outW, outH, workers);
        Files.write(outputPath, out.pgmBytes());

        System.out.println(
            "dimensions " + outW + "x" + outH +
            " min " + out.minByte() +
            " max " + out.maxByte() +
            " mean " + String.format(Locale.US, "%.4f", out.mean()) +
            " sum " + out.pixelSum()
        );
    }
}
