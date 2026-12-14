function float circleArea(float radius) {
  3.141592653589793 * radius * radius
}

area = circleArea(2.5);
infinityValue = 1.0 / 0.0;
nanValue = 0.0 / 0.0;
isNan = nanValue != nanValue;

println("area={area}");
println("infinity={infinityValue}, isNaN={isNan}");
