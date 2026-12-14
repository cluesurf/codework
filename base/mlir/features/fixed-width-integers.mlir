// Fixed-width i8 (1 byte), i16 (2 bytes), and i64 (8 bytes) constants
module {
  func.func @fixed_widths() -> (i8, i16, i64, index, index, index) {
    %small = arith.constant 127 : i8
    %port = arith.constant 65535 : i16
    %counter = arith.constant 1000000000000 : i64
    %bytes_i8 = arith.constant 1 : index
    %bytes_i16 = arith.constant 2 : index
    %bytes_i64 = arith.constant 8 : index
    return %small, %port, %counter, %bytes_i8, %bytes_i16, %bytes_i64
      : i8, i16, i64, index, index, index
  }
}
