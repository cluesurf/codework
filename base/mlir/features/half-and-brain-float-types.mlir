// Native 16-bit f16 (binary16) and bf16 (bfloat16) 2-byte floating-point types
module {
  func.func @half_precision() -> (f16, f16, bf16) {
    %a = arith.constant 1.5 : f16
    %b = arith.constant 2.25 : f16
    %sum = arith.addf %a, %b : f16
    %quantized = arith.constant 1000.5 : f16
    %brain = arith.constant 3.75 : bf16
    return %sum, %quantized, %brain : f16, f16, bf16
  }
}
