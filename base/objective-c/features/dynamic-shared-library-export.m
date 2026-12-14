// Build shared library: clang -shared -fPIC -O2 -fobjc-arc dynamic-shared-library-export.m -o libmath.dylib
#import <Foundation/Foundation.h>
#include <stdint.h>

#if defined(_WIN32)
#define EXPORT_SYMBOL __declspec(dllexport)
#else
#define EXPORT_SYMBOL __attribute__((visibility("default")))
#endif

EXPORT_SYMBOL int32_t multiplyValues(int32_t left, int32_t right) {
    return left * right;
}
