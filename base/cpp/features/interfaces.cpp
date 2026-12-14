#include <iostream>
#include <string>
#include <string_view>

struct Greeter {
    virtual ~Greeter() = default;
    virtual std::string greet(std::string_view name) const = 0;
};

struct FriendlyGreeter final : Greeter {
    std::string greet(std::string_view name) const override {
        return "Hello, " + std::string{name} + "!";
    }
};

std::string invoke(const Greeter& greeter, std::string_view name) {
    return greeter.greet(name);
}

int main() {
    FriendlyGreeter greeter;
    std::cout << invoke(greeter, "Ada") << '\n';
}
