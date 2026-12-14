import groovy.transform.CompileStatic

@CompileStatic
double[] multiply(int n, double[] a, double[] b) {
    int count = n * n
    double[] c = new double[count]
    for (int i = 0; i < n; i++) {
        int iRow = i * n
        for (int k = 0; k < n; k++) {
            double aik = a[iRow + k]
            if (aik == 0.0d) {
                continue
            }
            int kRow = k * n
            for (int j = 0; j < n; j++) {
                c[iRow + j] += aik * b[kRow + j]
            }
        }
    }
    return c
}

@CompileStatic
String summarize(int n, double[] c) {
    int count = n * n
    double trace = 0.0d
    for (int i = 0; i < n; i++) {
        trace += c[i * n + i]
    }
    double total = 0.0d
    for (int i = 0; i < count; i++) {
        total += c[i]
    }

    int mid = n >> 1
    StringBuilder sb = new StringBuilder()
    sb.append('size ').append(n).append('\n')
    sb.append(String.format(Locale.ROOT, 'trace %.6f%n', trace))
    sb.append(String.format(Locale.ROOT, 'sum %.6f%n', total))
    sb.append(String.format(Locale.ROOT, 'corners %.6f %.6f %.6f%n', c[0], c[mid * n + mid], c[count - 1]))
    return sb.toString()
}
