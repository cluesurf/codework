#version 460 core

int describe(int value) {
    return value + 100;
}

int describe(float value) {
    return int(value * 10.0);
}

int describe(int first, int second) {
    return first + second;
}

ivec3 callOverloads() {
    return ivec3(describe(7), describe(2.5), describe(3, 4));
}
