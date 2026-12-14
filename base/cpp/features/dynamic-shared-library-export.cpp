// Build shared library: clang++ -std=c++20 -shared -fPIC multiply.cpp -o libmultiply.so
#include <cstdint>

#ifdef _WIN32
#define EXPORT_API __declspec(dllexport)
#else
#define EXPORT_API __attribute__((visibility("default")))
#endif

extern "C" EXPORT_API std::int32_t multiplyValues(std::int32_t a, std::int32_t b) {
    return a * b;
}
