let safeDivide = fun(numerator: Num, divisor: Num) -> Num? do
  if divisor == 0.0 then
    return(noteSet("#DIV/0!", null))
  end
  return(numerator / divisor)
end

let evaluate = fun(divisor: Num) -> Num? do
  let quotient = safeDivide(10.0, divisor)
  if quotient == null then
    return(quotient)
  end
  return(quotient + 5.0)
end

let ok = evaluate(5.0)
let err = evaluate(0.0)
print([ok, err, noteGet(err)])
