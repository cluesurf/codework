; IEEE-754 double-precision area and special values
define double @circleArea(double %radius) {
entry:
  %r2 = fmul double %radius, %radius
  %area = fmul double 0x400921FB54442D18, %r2
  ret double %area
}

define { double, double, i1 } @inspectFloat() {
entry:
  %area = call double @circleArea(double 2.5)
  %inf = fdiv double 1.0, 0.0
  %nan = fdiv double 0.0, 0.0
  %nan_ne = fcmp une double %nan, %nan
  %r0 = insertvalue { double, double, i1 } undef, double %area, 0
  %r1 = insertvalue { double, double, i1 } %r0, double %inf, 1
  %r2 = insertvalue { double, double, i1 } %r1, i1 %nan_ne, 2
  ret { double, double, i1 } %r2
}
