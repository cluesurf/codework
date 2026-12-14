// Transparent typedef aliases underlying Thrift types
typedef list<double> Point2D

const Point2D SAMPLE_POINT = [3.0, 4.0]

service GridService {
  double manhattan(1: required Point2D point),
}
