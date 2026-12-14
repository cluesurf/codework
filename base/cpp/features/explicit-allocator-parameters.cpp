#include <cstddef>
#include <expected>
#include <iostream>
#include <memory_resource>
#include <string_view>
#include <vector>

std::expected<std::pmr::vector<char>, std::string_view> join_with_dash(
    std::pmr::memory_resource* mr, std::string_view left, std::string_view right) {
    try {
        std::pmr::vector<char> out(mr);
        out.reserve(left.size() + right.size() + 1);
        for (std::string_view part : {left, std::string_view{"-"}, right})
            out.insert(out.end(), part.begin(), part.end());
        return out;
    } catch (const std::bad_alloc&) { return std::unexpected("OutOfMemory"); }
}

int main() {
    std::byte big[64]{}, tiny[2]{};
    std::pmr::monotonic_buffer_resource a(big, sizeof(big), std::pmr::null_memory_resource());
    std::pmr::monotonic_buffer_resource b(tiny, sizeof(tiny), std::pmr::null_memory_resource());
    auto ok = join_with_dash(&a, "foo", "bar").value();
    std::cout << std::string_view(ok.data(), ok.size()) << ' ' << join_with_dash(&b, "foo", "bar").error() << '\n';
}
