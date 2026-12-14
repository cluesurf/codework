#version 460 core

float clampValue(float value, float low, float high) {
    if (value < low) {
        return low;
    } else if (value > high) {
        return high;
    } else {
        return value;
    }
}

void main() {
    float bounded = clampValue(15.0, 0.0, 10.0); // 10.0
}
