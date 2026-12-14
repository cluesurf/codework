from std.sys.intrinsics import llvm_intrinsic


fn add_four_f32(
    left: SIMD[DType.float32, 4],
    right: SIMD[DType.float32, 4],
) -> SIMD[DType.float32, 4]:
    var ones = SIMD[DType.float32, 4](1.0)
    return llvm_intrinsic["llvm.fma", SIMD[DType.float32, 4]](left, ones, right)


fn main():
    var a = SIMD[DType.float32, 4](1.0, 2.0, 3.0, 4.0)
    var b = SIMD[DType.float32, 4](10.0, 20.0, 30.0, 40.0)
    print(add_four_f32(a, b))
