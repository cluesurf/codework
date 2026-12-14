// Build shared library: cc -shared -fPIC -O2 dynamic-shared-library-export.c -o libmath.so
#include <stdint.h>

#if defined(_WIN32)
#define EXPORT_SYMBOL __declspec(dllexport)
#else
#define EXPORT_SYMBOL __attribute__((visibility("default")))
#endif

EXPORT_SYMBOL int32_t multiply_values(int32_t a, int32_t b) {
    return a * b;
}
