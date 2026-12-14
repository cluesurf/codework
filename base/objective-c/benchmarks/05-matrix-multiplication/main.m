#import <Foundation/Foundation.h>
#include <stdio.h>
#include <stdlib.h>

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

int main(int argc, const char *argv[]) {
    @autoreleasepool {
        if (argc < 2) {
            fprintf(stderr, "Usage: program <input_file>\n");
            return 1;
        }

        FILE *fp = fopen(argv[1], "r");
        if (!fp) {
            fprintf(stderr, "Failed to open %s\n", argv[1]);
            return 1;
        }

        size_t n = 0;
        if (fscanf(fp, "%zu", &n) != 1 || n == 0) {
            fclose(fp);
            fprintf(stderr, "Invalid matrix size\n");
            return 1;
        }

        size_t count = n * n;
        double *a = (double *)malloc(count * sizeof(double));
        double *b = (double *)malloc(count * sizeof(double));
        double *c = (double *)calloc(count, sizeof(double));
        if (!a || !b || !c) {
            free(a);
            free(b);
            free(c);
            fclose(fp);
            fprintf(stderr, "Allocation failed\n");
            return 1;
        }

        for (size_t i = 0; i < count; i++) {
            if (fscanf(fp, "%lf", &a[i]) != 1) {
                free(a);
                free(b);
                free(c);
                fclose(fp);
                return 1;
            }
        }
        for (size_t i = 0; i < count; i++) {
            if (fscanf(fp, "%lf", &b[i]) != 1) {
                free(a);
                free(b);
                free(c);
                fclose(fp);
                return 1;
            }
        }
        fclose(fp);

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
        printf("size %zu\n", n);
        printf("trace %.6f\n", trace);
        printf("sum %.6f\n", sum);
        printf("corners %.6f %.6f %.6f\n", c[0], c[mid * n + mid], c[count - 1]);

        free(a);
        free(b);
        free(c);
    }
    return 0;
}
