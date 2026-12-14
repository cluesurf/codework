#include <cstdint>

#ifdef _WIN32
#define EXPORT_SYMBOL __declspec(dllexport)
#else
#define EXPORT_SYMBOL __attribute__((visibility("default")))
#endif

// Build: nvcc -shared -Xcompiler -fPIC dynamic-shared-library-export.cu -o libmul.so
extern "C" EXPORT_SYMBOL std::int32_t multiplyValues(std::int32_t a, std::int32_t b) {
    return a * b;
}
