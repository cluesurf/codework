#include <iostream>
#include <string_view>

struct ServerOptions {
    std::string_view host = "localhost";
    int port = 8080;
    bool tls = false;
};

int main() {
    ServerOptions options{.port = 9000};
    std::cout << options.host << ':' << options.port << " tls=" << std::boolalpha << options.tls << '\n';
}
