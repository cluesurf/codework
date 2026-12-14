using System.Globalization;

readonly record struct MatrixSummary(int Size, double Trace, double Sum, double First, double Middle, double Last);

static class Code
{
    public static string Fmt(double v)
    {
        double normalized = Math.Abs(v) < 1e-12 ? 0.0 : v;
        return normalized.ToString("F6", CultureInfo.InvariantCulture);
    }

    public static double[] Multiply(int n, double[] a, double[] b)
    {
        int count = n * n;
        var c = new double[count];
        for (int i = 0; i < n; i++)
        {
            int iRow = i * n;
            for (int k = 0; k < n; k++)
            {
                double aik = a[iRow + k];
                int kRow = k * n;
                for (int j = 0; j < n; j++)
                {
                    c[iRow + j] += aik * b[kRow + j];
                }
            }
        }
        return c;
    }

    public static MatrixSummary Summarize(int n, double[] c)
    {
        int count = n * n;
        double trace = 0.0;
        for (int i = 0; i < n; i++) trace += c[i * n + i];
        double sum = 0.0;
        for (int i = 0; i < count; i++) sum += c[i];
        int mid = n / 2;
        return new MatrixSummary(n, trace, sum, c[0], c[mid * n + mid], c[count - 1]);
    }
}
