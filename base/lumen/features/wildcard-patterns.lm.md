cell middle(triple: (Int, Int, Int)) -> Int
  match triple
    (_, y, _) -> return y
  end
end

cell main() -> Int
  return middle((10, 20, 30))
end
