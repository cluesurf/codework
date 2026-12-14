import java.util.Locale;

public class Code {
    public record MatrixSummary(int size, double trace, double sum, double first, double middle, double last) {}

    public static String fmt(double v) {
        double normalized = Math.abs(v) < 1e-12 ? 0.0 : v;
        return String.format(Locale.US, "%.6f", normalized);
    }

    public static double[] multiply(int n, double[] a, double[] b) {
        int count = n * n;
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
        return c;
    }

    public static MatrixSummary summarize(int n, double[] c) {
        int count = n * n;
        double trace = 0.0;
        for (int i = 0; i < n; i++) {
            trace += c[i * n + i];
        }
        double sum = 0.0;
        for (int i = 0; i < count; i++) {
            sum += c[i];
        }
        int mid = n / 2;
        return new MatrixSummary(n, trace, sum, c[0], c[mid * n + mid], c[count - 1]);
    }
}
