module [circle_area]

circle_area : F64 -> F64
circle_area = |radius|
    3.141592653589793f64 * radius * radius

expect Num.abs(circle_area(2.5f64) - 19.634954084936208f64) < 1.0e-12f64
expect Num.is_infinite(1.0f64 / 0.0f64) == Bool.true
expect Num.is_nan(0.0f64 / 0.0f64) == Bool.true
