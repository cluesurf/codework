effect Choice
  cell pick() -> Int
end

cell compute() -> Int / {Choice}
  return 10 + perform Choice.pick()
end

cell main() -> list[Int]
  let mut results: list[Int] = []
  handle compute() with
    Choice.pick() ->
      results = append(results, resume(3))
      results = append(results, resume(5))
  end
  return results
end
