class CircleMath extends Object;

function float CircleArea(float Radius) {
    return 3.141592653589793 * Radius * Radius;
}

function Run() {
    local float Area, InfVal, NanVal;
    local bool bNanNotEqual;
    Area = CircleArea(2.5);
    InfVal = 1.0 / 0.0;
    NanVal = 0.0 / 0.0;
    bNanNotEqual = (NanVal != NanVal);
}
