multi effect Yield where {
  yield-val : () -> Int
}

run-prompt() =
  handle 10 + yield-val() {
    | return v -> [v]
    | yield-val() resume k -> list.concat(k(3), k(5))
  }
