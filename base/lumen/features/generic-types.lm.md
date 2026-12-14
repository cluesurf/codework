cell firstOrDefault[T](items: list[T], fallback: T) -> T
  if length(items) == 0
    return fallback
  end
  return items[0]
end

cell main() -> (Int, String)
  let firstNum = firstOrDefault([10, 20], 0)
  let firstWord = firstOrDefault([], "none")
  return (firstNum, firstWord)
end
