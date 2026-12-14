let Point2D = type [Num]

let manhattan = fun(p: Point2D) -> Num do
  return(abs(p[0]) + abs(p[1]))
end

let offset = [3.0, 4.0]
print(manhattan(offset))
