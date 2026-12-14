#import <Foundation/Foundation.h>
#include <stdlib.h>

typedef struct {
    size_t size;
    double trace;
    double sum;
    double c00;
    double cmid;
    double clast;
    BOOL ok;
} MatrixSummary;

static void matmul(size_t n, const double *restrict a, const double *restrict b, double *restrict c) {
    for (size_t i = 0; i < n; i++) {
        double *restrict cRow = c + i * n;
        const double *restrict aRow = a + i * n;
        for (size_t k = 0; k < n; k++) {
            double aik = aRow[k];
            const double *restrict bRow = b + k * n;
            for (size_t j = 0; j < n; j++) {
                cRow[j] += aik * bRow[j];
            }
        }
    }
}

static MatrixSummary multiplyMatrices(size_t n, const double *a, const double *b) {
    MatrixSummary summary = {n, 0.0, 0.0, 0.0, 0.0, 0.0, NO};
    size_t count = n * n;
    double *c = (double *)calloc(count, sizeof(double));
    if (!c) {
        return summary;
    }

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
    summary.trace = trace;
    summary.sum = sum;
    summary.c00 = c[0];
    summary.cmid = c[mid * n + mid];
    summary.clast = c[count - 1];
    summary.ok = YES;

    free(c);
    return summary;
}
