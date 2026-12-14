import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Locale;

public class Main {
    private static byte[] bytes;
    private static int pos;

    private static String nextToken() {
        int len = bytes.length;
        while (pos < len) {
            int c = bytes[pos] & 0xFF;
            if (c != 32 && c != 9 && c != 10 && c != 13) break;
            pos++;
        }
        if (pos >= len) return null;
        int start = pos;
        while (pos < len) {
            int c = bytes[pos] & 0xFF;
            if (c == 32 || c == 9 || c == 10 || c == 13) break;
            pos++;
        }
        return new String(bytes, start, pos - start, StandardCharsets.US_ASCII);
    }

    private static String fmt(double v) {
        double normalized = Math.abs(v) < 1e-12 ? 0.0 : v;
        return String.format(Locale.US, "%.6f", normalized);
    }

    public static void main(String[] args) throws Exception {
        if (args.length < 1) {
            System.err.println("Usage: java Main <input_file>");
            System.exit(1);
        }

        bytes = Files.readAllBytes(Path.of(args[0]));
        pos = 0;

        String nTok = nextToken();
        if (nTok == null) System.exit(1);
        int n = Integer.parseInt(nTok);
        int count = n * n;

        double[] a = new double[count];
        double[] b = new double[count];
        for (int i = 0; i < count; i++) {
            String tok = nextToken();
            if (tok == null) System.exit(1);
            a[i] = Double.parseDouble(tok);
        }
        for (int i = 0; i < count; i++) {
            String tok = nextToken();
            if (tok == null) System.exit(1);
            b[i] = Double.parseDouble(tok);
        }

        double[] c = new double[count];
        for (int i = 0; i < n; i++) {
            int iRow = i * n;
            for (int k = 0; k < n; k++) {
                double aik = a[iRow + k];
                int kRow = k * n;
                for (int j = 0; j < n; j++) {
                    c[iRow + j] += aik * b[kRow + j];
                }
            }
        }

        double trace = 0.0;
        for (int i = 0; i < n; i++) {
            trace += c[i * n + i];
        }
        double sum = 0.0;
        for (int i = 0; i < count; i++) {
            sum += c[i];
        }
        int mid = n / 2;

        System.out.println("size " + n);
        System.out.println("trace " + fmt(trace));
        System.out.println("sum " + fmt(sum));
        System.out.println("corners " + fmt(c[0]) + " " + fmt(c[mid * n + mid]) + " " + fmt(c[count - 1]));
    }
}
