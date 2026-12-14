re 0.1 compact
unit @lexical

const @base: int = 10

fn @add_base(%x: int) -> int {
  return %x + @base
}

fn @caller() -> int {
  // Local %base = 100 does not affect @add_base's lexical binding.
  %base = 100
  %unused = %base
  return @add_base(5)
}
