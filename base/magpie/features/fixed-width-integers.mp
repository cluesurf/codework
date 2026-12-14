module numbers.widths
exports { @byte_sizes }
imports { }
digest "0000000000000000"

struct TSizes { s8: i64, s16: i64, s64: i64 }

fn @byte_sizes() -> TSizes {
bb0:
  %small: i8 = const.i8 127
  %port: u16 = const.u16 65535
  %counter: i64 = const.i64 1000000000000
  %b1: i64 = size_of<i8>
  %b2: i64 = size_of<u16>
  %b8: i64 = size_of<i64>
  ret new TSizes { s8=%b1, s16=%b2, s64=%b8 }
}
