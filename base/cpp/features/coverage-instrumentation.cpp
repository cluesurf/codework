// clang++ -std=c++20 -fprofile-instr-generate -fcoverage-mapping classify.cpp -o classify
// ./classify && llvm-profdata merge -sparse default.profraw -o default.profdata
// llvm-cov show ./classify -instr-profile=default.profdata
#include <iostream>
#include <string_view>

std::string_view classify(int n) {
    if (n > 0) return "positive";
    return "non-positive";
}

int main() {
    std::cout << classify(5) << '\n';
}
