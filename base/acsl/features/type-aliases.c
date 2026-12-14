#include <math.h>
typedef double Point2D[2];
/*@ requires \valid_read(p + (0 .. 1));
  @ assigns \nothing;
  @ ensures \result >= 0.0;
  @*/
double manhattan(Point2D p) {
  return fabs(p[0]) + fabs(p[1]);
}
