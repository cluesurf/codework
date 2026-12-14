module code;

struct MatrixSummary {
    size_t size;
    double trace;
    double sum;
    double first;
    double center;
    double last;
}

void matmul(size_t n, const double[] a, const double[] b, double[] c) {
    for (size_t i = 0; i < n; i++) {
        size_t iRow = i * n;
        for (size_t k = 0; k < n; k++) {
            double aik = a[iRow + k];
            size_t kRow = k * n;
            for (size_t j = 0; j < n; j++) {
                c[iRow + j] += aik * b[kRow + j];
            }
        }
    }
}

MatrixSummary multiplyMatrices(size_t n, const double[] a, const double[] b) {
    size_t count = n * n;
    double[] c = new double[count];
    c[] = 0.0;

    matmul(n, a, b, c);

    double trace = 0.0;
    for (size_t i = 0; i < n; i++) {
        trace += c[i * n + i];
    }
    double sum = 0.0;
    for (size_t i = 0; i < count; i++) {
        sum += c[i];
    }

    size_t mid = n / 2;
    return MatrixSummary(n, trace, sum, c[0], c[mid * n + mid], c[count - 1]);
}
