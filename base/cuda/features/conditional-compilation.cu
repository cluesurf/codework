#include <cstdio>

__host__ __device__ constexpr const char* platformSep() {
#ifdef _WIN32
    return "\\";
#else
    return "/";
#endif
}

int main() {
    std::printf("%s\n", platformSep());
}
