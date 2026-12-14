#version 460 core

#define MAX_VALUE(a, b) (((a) > (b)) ? (a) : (b))

ivec2 evaluateMacros() {
    int first = MAX_VALUE(10, 25);    // 25
    int second = MAX_VALUE(3 + 4, 6); // 7
    return ivec2(first, second);
}
