import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;

public class Test {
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

    public static void main(String[] args) throws Exception {
        if (args.length < 1) {
            System.err.println("Usage: java Test <input_file>");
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

        double[] c = Code.multiply(n, a, b);
        Code.MatrixSummary s = Code.summarize(n, c);

        System.out.println("size " + s.size());
        System.out.println("trace " + Code.fmt(s.trace()));
        System.out.println("sum " + Code.fmt(s.sum()));
        System.out.println("corners " + Code.fmt(s.first()) + " " + Code.fmt(s.middle()) + " " + Code.fmt(s.last()));
    }
}
