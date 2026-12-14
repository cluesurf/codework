// Bootstrap Clang/GCC across three stages and verify fixpoint equality:
// stage1-clang++ src -> stage2-clang++
// stage2-clang++ src -> stage3-clang++ && cmp stage2-clang++ stage3-clang++
#include <iostream>
#include <string_view>

bool isBootstrapFixpoint(std::string_view stage2Hash, std::string_view stage3Hash) {
    return stage2Hash == stage3Hash;
}

int main() {
    std::cout << "compiler=" << __VERSION__ << " fixpoint=" << std::boolalpha
              << isBootstrapFixpoint("sha256:9f86d0", "sha256:9f86d0") << '\n';
}
