module [add_pair, int_sum, float_sum]

# Roc monomorphizes `add_pair` into specialized I32 (4-byte) and F64 (8-byte) code.
add_pair : Num a, Num a -> Num a
add_pair = |left, right|
    left + right

int_sum : I32
int_sum = add_pair(4i32, 7i32)

float_sum : F64
float_sum = add_pair(1.5f64, 3.0f64)

expect int_sum == 11i32
expect float_sum == 4.5f64
