double circleArea(double radius) {
  return 3.141592653589793d * radius * radius;
}

void setup() {
  double area = circleArea(2.5d);
  double inf = 1.0d / 0.0d;
  double nan = 0.0d / 0.0d;
  println(area + " " + inf + " " + (nan != nan));
  exit();
}
