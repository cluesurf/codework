#version 460 core

float walkDistance(float meters) {
    return meters;
}

double widenDistance(double meters) {
    return meters;
}

void main() {
    float d1 = walkDistance(5);   // implicit int -> float conversion (5.0)
    double d2 = widenDistance(5); // implicit int -> double conversion (5.0)
}
