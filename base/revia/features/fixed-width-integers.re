re 0.1 compact
unit @widths

fn @integer_sizes() -> (int, int, int) {
  %small: int8 = 127
  %port: uint16 = 65535
  %counter: int64 = 1000000000000
  return (size_of(%small), size_of(%port), size_of(%counter))
}
