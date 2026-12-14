#include <cstdio>
#include <cstring>

int main() {
    const char* greeting = "Hello, \"world\"\n";
    std::printf("%s", greeting);
    std::printf("length=%zu\n", std::strlen(greeting));
}
