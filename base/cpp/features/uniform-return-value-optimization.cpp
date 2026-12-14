#include <iostream>
#include <string_view>

struct TrackedBuffer {
    inline static int copy_count = 0;
    std::string_view tag;

    explicit TrackedBuffer(std::string_view label) : tag(label) {}
    TrackedBuffer(const TrackedBuffer& other) : tag(other.tag) { ++copy_count; }
};

TrackedBuffer make_buffer(std::string_view tag) {
    return TrackedBuffer{tag};
}

int main() {
    TrackedBuffer item = make_buffer("alpha");
    std::cout << item.tag << " copies=" << TrackedBuffer::copy_count << '\n';
}
