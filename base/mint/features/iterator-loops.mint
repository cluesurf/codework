module Iteration {
  fun totalWordLength : Number {
    let words = ["ant", "bear", "cat"]
    let lengths =
      for (word of words) {
        String.size(word)
      }

    Array.sum(lengths)
  }
}
