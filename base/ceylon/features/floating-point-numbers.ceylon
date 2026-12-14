Float circleArea(Float radius) => 3.141592653589793 * radius * radius;

shared void run() {
    Float area = circleArea(2.5);
    Float positiveInfinity = 1.0 / 0.0;
    Float notANumber = 0.0 / 0.0;
    print(area);
    print("infinite=``positiveInfinity.infinite``");
    print("nan=``notANumber.undefined`` notSelfEqual=``notANumber != notANumber``");
}
