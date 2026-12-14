#version 460 core

double circleArea(double radius) {
    return 3.141592653589793lf * radius * radius;
}

void inspectFloats() {
    double area = circleArea(2.5lf); // ~19.634954084936208
    float posInf = 1.0 / 0.0;
    float notANum = 0.0 / 0.0;
    bool checks = isinf(posInf) && isnan(notANum) && (notANum != notANum);
}
