module BigFloats

import util::Math;

real highPrecisionSum() {
    real oneSeventh = divide(1.0, 7.0, 50);
    real rootTwo = nroot(precision(2.0, 50), 2);
    return oneSeventh + rootTwo;
}
