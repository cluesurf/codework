#include <iostream>
#include <memory>
#include <string_view>
#include <vector>

struct Animal {
    virtual ~Animal() = default;
    virtual std::string_view sound() const { return "silent"; }
};

struct Dog : Animal {
    std::string_view sound() const override { return "woof"; }
};

struct Cat : Animal {
    std::string_view sound() const override { return "meow"; }
};

int main() {
    std::vector<std::unique_ptr<Animal>> animals;
    animals.push_back(std::make_unique<Dog>());
    animals.push_back(std::make_unique<Cat>());
    for (const auto& animal : animals) std::cout << animal->sound() << '\n';
}
