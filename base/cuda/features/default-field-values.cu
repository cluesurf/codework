#include <cstdio>

struct ServerOptions {
    const char* host = "localhost";
    int port = 8080;
    bool tls = false;
};

int main() {
    ServerOptions options{.port = 9000};
    std::printf("host=%s port=%d tls=%d\n", options.host, options.port, options.tls);
}
