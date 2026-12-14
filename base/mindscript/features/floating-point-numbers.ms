let circleArea = fun(radius: Num) -> Num do
  return(3.141592653589793 * radius * radius)
end

let area = circleArea(2.5)
let posInf = 1.0 / 0.0
let notANum = 0.0 / 0.0
print([area, posInf, notANum != notANum])
