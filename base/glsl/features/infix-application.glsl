#version 460 core

bool divides(int a, int b) {
    return (b % a) == 0;
}

void main() {
    // Built-in infix operators combine operands directly
    bool infixCheck = (12 % 3) == 0;
    bool fnCheck = divides(3, 12);
    bool matched = infixCheck && fnCheck; // true
}
