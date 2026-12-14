module SumTypes

import util::Math;

data Shape = circle(real radius) | rectangle(real width, real height);

real area(circle(real r)) = PI() * r * r;
real area(rectangle(real w, real h)) = w * h;

tuple[real, real] demoAreas() = <area(circle(2.0)), area(rectangle(3.0, 4.0))>;
