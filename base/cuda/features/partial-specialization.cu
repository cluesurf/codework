#include <cstdio>

template <typename T>
struct TypeLabel {
    static constexpr const char* name = "value";
};

template <typename T>
struct TypeLabel<T*> {
    static constexpr const char* name = "pointer";
};

int main() {
    std::printf("%s %s\n", TypeLabel<int>::name, TypeLabel<int*>::name);
}
