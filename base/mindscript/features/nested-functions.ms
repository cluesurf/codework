let hypotenuse = fun(width: Num, height: Num) -> Num do
  let square = fun(value: Num) -> Num do
    return(value * value)
  end
  return(sqrt(square(width) + square(height)))
end

print(hypotenuse(3.0, 4.0))
