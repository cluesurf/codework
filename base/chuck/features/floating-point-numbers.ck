fun float circleArea(float radius) {
    return 3.141592653589793 * radius * radius;
}

circleArea(2.5) => float area;
1.0 / 0.0 => float posInf;
0.0 / 0.0 => float notNum;
<<< area, posInf, (notNum != notNum) >>>;
