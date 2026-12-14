module ConstructorPatterns

import util::Math;

data Shape = circle(real r) | rect(real w, real h);

real area(Shape s) {
    switch (s) {
        case circle(real r): return PI() * r * r;
        case rect(real w, real h): return w * h;
    }
    return 0.0;
}
