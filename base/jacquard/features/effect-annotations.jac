effect RaisesDivZero where {
  div-zero : () -> a
}

divideSafe : (Int, Int) ->{RaisesDivZero} Int
divideSafe(a, b) = if b == 0 then div-zero() else a / b

addExact : (Int, Int) ->{} Int
addExact(a, b) = a + b
-- Calling divideSafe inside addExact without handling RaisesDivZero is rejected
