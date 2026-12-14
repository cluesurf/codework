effect Flip
  cell coin() -> Bool
end

cell chooseSum() -> Int / {Flip}
  let first = if perform Flip.coin() 10 else 1 end
  let second = if perform Flip.coin() 10 else 1 end
  return first + second
end

cell main() -> list[Int]
  return handle [chooseSum()] with
    Flip.coin() -> concat(resume(true), resume(false))
  end
end
