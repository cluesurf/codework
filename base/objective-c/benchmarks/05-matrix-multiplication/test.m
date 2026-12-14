#import "code.m"
#include <stdio.h>

#if defined(__has_feature) && __has_feature(objc_arc)
#define OBJC_POOL_BEGIN @autoreleasepool {
#define OBJC_POOL_END }
#else
#define OBJC_POOL_BEGIN { NSAutoreleasePool *_objc_pool = [[NSAutoreleasePool alloc] init];
#define OBJC_POOL_END [_objc_pool drain]; }
#endif

int main(int argc, const char *argv[]) {
    OBJC_POOL_BEGIN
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
        if (!a || !b) {
            free(a);
            free(b);
            fclose(fp);
            fprintf(stderr, "Allocation failed\n");
            return 1;
        }

        for (size_t i = 0; i < count; i++) {
            if (fscanf(fp, "%lf", &a[i]) != 1) {
                free(a);
                free(b);
                fclose(fp);
                return 1;
            }
        }
        for (size_t i = 0; i < count; i++) {
            if (fscanf(fp, "%lf", &b[i]) != 1) {
                free(a);
                free(b);
                fclose(fp);
                return 1;
            }
        }
        fclose(fp);

        MatrixSummary summary = multiplyMatrices(n, a, b);
        free(a);
        free(b);
        if (!summary.ok) {
            fprintf(stderr, "Allocation failed\n");
            return 1;
        }

        printf("size %zu\n", summary.size);
        printf("trace %.6f\n", summary.trace);
        printf("sum %.6f\n", summary.sum);
        printf("corners %.6f %.6f %.6f\n", summary.c00, summary.cmid, summary.clast);
    OBJC_POOL_END
    return 0;
}
