// 64-bit IEEE-754 double precision constants and RPC signature
const double PI = 3.141592653589793
const double SAMPLE_RADIUS = 2.5

service CircleService {
  double circleArea(1: required double radius),
}
