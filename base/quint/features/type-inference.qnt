module type_inference {
  pure val numbers = [1, 2, 3]
  pure val doubled = numbers.foldl([], (acc, n) => acc.append(n * 2))
  pure val total = doubled.foldl(0, (acc, n) => acc + n)

  run typeInferenceTest = assert(total == 12)
}
