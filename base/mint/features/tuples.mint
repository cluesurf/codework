module Pioneers {
  fun pairInfo : Tuple(String, Number) {
    let pioneer : Tuple(String, Number) = {"Ada", 1843}
    let {name, year} = pioneer
    {name, year}
  }
}
