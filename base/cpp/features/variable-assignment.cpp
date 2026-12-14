#include <iostream>

int updateScore() {
    int score = 10;
    score = score + 15;
    score = 40;
    return score;
}

int main() {
    std::cout << updateScore() << '\n';
}
