def sumPositive (items : List Int) : Int := Id.run do
  let mut total : Int := 0
  for item in items do
    if item < 0 then
      continue
    total := total + item
  return total

def mixedSum : Int := sumPositive [3, -1, 4, -2, 5]
def allNegSum : Int := sumPositive [-5, -1]
