#include <coroutine>
#include <iostream>
#include <utility>

template <typename T>
struct Generator {
    struct promise_type {
        T current{};
        Generator get_return_object() { return {std::coroutine_handle<promise_type>::from_promise(*this)}; }
        std::suspend_always initial_suspend() noexcept { return {}; }
        std::suspend_always final_suspend() noexcept { return {}; }
        std::suspend_always yield_value(T value) noexcept { current = value; return {}; }
        void return_void() noexcept {}
        void unhandled_exception() { std::terminate(); }
    };
    std::coroutine_handle<promise_type> handle;
    ~Generator() { if (handle) handle.destroy(); }
    T next() { handle.resume(); return handle.promise().current; }
};

Generator<int> fibonacci() {
    for (int a = 0, b = 1; ; a = std::exchange(b, a + b)) {
        co_yield a;
    }
}

int main() {
    Generator<int> sequence = fibonacci();
    for (int i = 0; i < 6; ++i) std::cout << sequence.next() << ' ';
    std::cout << '\n';
}
