#include <cstdio>
#include <string_view>
#include <tuple>

template <typename T>
struct Box {
    T value;
};

template <typename... Ts>
auto wrapEach(Ts... values) {
    return std::tuple<Box<Ts>...>{Box<Ts>{values}...};
}

int main() {
    auto wrapped = wrapEach(1, std::string_view{"two"}, true);
    std::printf(
        "%d %.*s %d\n",
        std::get<0>(wrapped).value,
        static_cast<int>(std::get<1>(wrapped).value.size()),
        std::get<1>(wrapped).value.data(),
        std::get<2>(wrapped).value
    );
}
