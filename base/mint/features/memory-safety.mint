module SafeMemory {
  fun sumThenAppend : Tuple(Number, Array(Number)) {
    let values = [10, 20, 30]
    let sliceSum = Array.slice(values, 0, 3) |> Array.sum()
    let updated = Array.push(values, 40)
    {sliceSum, updated}
  }
}
