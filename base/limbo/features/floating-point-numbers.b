include "math.m";
math: Math;

circleArea(radius: real): real {
    return 3.141592653589793 * radius * radius;
}

checkFloat(): (real, real, int) {
    math->FPcontrol(0, Math->ZDIV | Math->INVAL);
    area := circleArea(2.5);
    inf := 1.0 / 0.0;
    nan := 0.0 / 0.0;
    return (area, inf, nan != nan);
}
