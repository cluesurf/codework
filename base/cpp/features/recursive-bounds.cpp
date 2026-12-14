#include <concepts>
#include <iostream>

template <typename Self>
concept Comparable = requires(const Self& first, const Self& second) {
    { first.compareTo(second) } -> std::convertible_to<int>;
};

struct Version {
    int major;
    int minor;
    int compareTo(const Version& other) const {
        if (major != other.major) return major < other.major ? -1 : 1;
        return minor < other.minor ? -1 : (minor > other.minor ? 1 : 0);
    }
};

template <Comparable T>
T maximum(const T& first, const T& second) {
    return first.compareTo(second) >= 0 ? first : second;
}

int main() {
    Version newer = maximum(Version{1, 9}, Version{2, 1});
    Version tied = maximum(Version{3, 0}, Version{3, 0});
    std::cout << newer.major << '.' << newer.minor << ' '
              << tied.major << '.' << tied.minor << '\n';
}
