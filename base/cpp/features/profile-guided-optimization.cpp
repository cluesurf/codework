// Step 1: clang++ -O2 -fprofile-generate classify.cpp -o classify && ./classify
// Step 2: llvm-profdata merge -o default.profdata default_*.profraw
// Step 3: clang++ -O2 -fprofile-use=default.profdata classify.cpp -o classify
#include <iostream>
#include <string_view>

std::string_view classify(int x) {
    return x < 99 ? "fast" : "slow";
}

int main() {
    int fast_hits = 0;
    for (int i = 0; i < 1000; ++i) {
        if (classify(i % 100) == "fast") ++fast_hits;
    }
    std::cout << classify(1) << " (" << fast_hits << ")\n";
}
