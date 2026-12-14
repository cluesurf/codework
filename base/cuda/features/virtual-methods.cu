#include <array>
#include <cstdio>

struct Animal {
    virtual ~Animal() = default;
    virtual const char* sound() const { return "..."; }
};

struct Dog : Animal {
    const char* sound() const override { return "woof"; }
};

struct Cat : Animal {
    const char* sound() const override { return "meow"; }
};

int main() {
    Dog dog{};
    Cat cat{};
    std::array<const Animal*, 2> animals{&dog, &cat};
    std::printf("%s %s\n", animals[0]->sound(), animals[1]->sound());
}
