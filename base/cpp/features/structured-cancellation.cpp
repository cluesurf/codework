#include <atomic>
#include <chrono>
#include <iostream>
#include <stop_token>
#include <thread>

bool run_scope(bool fail_fast) {
    std::stop_source scope;
    std::atomic<bool> slowCancelled{false};
    std::jthread slowWorker([&](std::stop_token token) {
        while (!token.stop_requested()) {
            std::this_thread::sleep_for(std::chrono::milliseconds(1));
        }
        slowCancelled = true;
    });
    std::stop_callback forward(scope.get_token(), [&] { slowWorker.request_stop(); });
    std::jthread fastFail([&] {
        if (fail_fast) scope.request_stop();
    });
    fastFail.join();
    if (!fail_fast) scope.request_stop();
    slowWorker.join();
    return slowCancelled.load();
}

int main() {
    std::cout << std::boolalpha << run_scope(true) << '\n';
}
