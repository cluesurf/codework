% IEEE-754 double precision handles standard floats, Inf, and NaN
area = circleArea(2.5);
posInf = 1.0 / 0.0;
notANumber = 0.0 / 0.0;

assert(abs(area - 19.634954084936208) < 1e-12);
assert(isinf(posInf) && posInf > 0);
assert(isnan(notANumber) && (notANumber ~= notANumber));

function result = circleArea(radius)
    result = 3.141592653589793 * radius * radius;
end
