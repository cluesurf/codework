#include <stdio.h>

int main(void) {
    int items[] = {1, 2, 3};
    auto sum = 0;
    for (auto i = 0; i < 3; i++) {
        auto doubled = items[i] * 2;
        sum += doubled;
    }
    printf("%d\n", sum);
    return 0;
}
