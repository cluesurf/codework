// First-class complex<f64> arithmetic in MLIR's complex dialect
module {
  func.func @complex_ops() -> (complex<f64>, complex<f64>, f64) {
    %r1 = arith.constant 3.0 : f64
    %i1 = arith.constant 4.0 : f64
    %r2 = arith.constant 1.0 : f64
    %i2 = arith.constant -2.0 : f64
    %first = complex.create %r1, %i1 : complex<f64>
    %second = complex.create %r2, %i2 : complex<f64>
    %sum = complex.add %first, %second : complex<f64>
    %prod = complex.mul %first, %second : complex<f64>
    %mag = complex.abs %first : complex<f64>
    return %sum, %prod, %mag : complex<f64>, complex<f64>, f64
  }
}
