fun hypotenuse(width :: Number, height :: Number) -> Number:
  fun square(value :: Number) -> Number:
    value * value
  end
  num-sqrt(square(width) + square(height))
where:
  hypotenuse(3, 4) is 5
end
