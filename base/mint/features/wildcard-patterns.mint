module Triples {
  fun middle (triple : Tuple(a, b, c)) : b {
    case triple {
      {_, y, _} => y
    }
  }
}
