#include <chrono>
#include <iostream>

int main() {
    using namespace std::chrono;
    auto timeout = 2min + 30s;
    auto millis = duration_cast<milliseconds>(timeout).count();
    auto secs = duration_cast<seconds>(timeout).count();
    std::cout << millis << "ms (" << secs << "s)\n";
}
