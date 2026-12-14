#include <cstdio>
#include <string>

template <typename T = std::string>
struct Container {
    T value;
};

int main() {
    Container<> textBox{"ready"};
    Container<int> numberBox{42};
    std::printf("%s %d\n", textBox.value.c_str(), numberBox.value);
}
