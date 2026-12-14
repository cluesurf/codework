#include <stddef.h>

static void matmul(size_t n, const double *restrict a, const double *restrict b, double *restrict c) {
    for (size_t i = 0; i < n; i++) {
        double *restrict c_row = c + i * n;
        const double *restrict a_row = a + i * n;
        for (size_t k = 0; k < n; k++) {
            double aik = a_row[k];
            const double *restrict b_row = b + k * n;
            for (size_t j = 0; j < n; j++) {
                c_row[j] += aik * b_row[j];
            }
        }
    }
}
