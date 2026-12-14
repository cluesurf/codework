#include <iostream>
#include <utility>

std::pair<int, int> blockScopeDemo() {
    int total = 10;
    int innerTotal = 0;
    {
        int total = 25;
        innerTotal = total;
    }
    return {innerTotal, total};
}

int main() {
    auto [innerTotal, outerTotal] = blockScopeDemo();
    std::cout << '(' << innerTotal << ", " << outerTotal << ")\n";
}
