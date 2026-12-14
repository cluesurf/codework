module Inference {
  fun sumDoubled : Number {
    let numbers = [1, 2, 3]
    let doubled = Array.map(numbers, (n : Number) { n * 2 })
    Array.sum(doubled)
  }
}
