#include <coroutine>
#include <iostream>
#include <string>

template <typename T>
struct Task {
    struct promise_type {
        T value{};
        Task get_return_object() { return {std::coroutine_handle<promise_type>::from_promise(*this)}; }
        std::suspend_never initial_suspend() noexcept { return {}; }
        std::suspend_always final_suspend() noexcept { return {}; }
        void return_value(T result) { value = std::move(result); }
        void unhandled_exception() { std::terminate(); }
    };
    std::coroutine_handle<promise_type> handle;
    ~Task() { if (handle) handle.destroy(); }
    bool await_ready() const noexcept { return true; }
    void await_suspend(std::coroutine_handle<>) const noexcept {}
    T await_resume() const { return handle.promise().value; }
};

Task<std::string> loadName(std::string name) { co_return name; }

Task<std::string> fetchGreeting(std::string name) {
    co_return "Hello, " + co_await loadName(std::move(name)) + "!";
}

int main() {
    std::cout << fetchGreeting("Ada").handle.promise().value << '\n';
}
