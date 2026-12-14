from std.sys import size_of


fn add_pair[dtype: DType](left: Scalar[dtype], right: Scalar[dtype]) -> Scalar[dtype]:
    return left + right


fn main():
    var int_sum = add_pair[DType.int32](4, 7)
    var float_sum = add_pair[DType.float64](1.5, 3.0)
    print(int_sum, size_of[Int32]())
    print(float_sum, size_of[Float64]())
