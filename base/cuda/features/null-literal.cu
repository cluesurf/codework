#include <cstdio>

__host__ __device__ const char* displayName(const char* nickname) {
    return nickname != nullptr ? nickname : "guest";
}

int main() {
    const char* nickname = nullptr;
    std::printf("%s %s\n", displayName(nickname), displayName("Ada"));
}
