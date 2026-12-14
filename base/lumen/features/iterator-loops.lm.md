cell main() -> Int
  let words = ["ant", "bear", "cat"]
  let mut total = 0
  for word in words
    total = total + length(word)
  end
  return total
end
