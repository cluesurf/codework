#include <stdchecked.h>
#include <stdio.h>

int final_score(void) _Checked {
    int score = 10;
    score = score + 15;
    score = 40;
    return score;
}

int main(void) {
    printf("%d\n", final_score());
    return 0;
}
