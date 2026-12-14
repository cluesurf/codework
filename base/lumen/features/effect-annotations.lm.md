effect RaisesDivZero
  cell fail(message: String) -> Int
end

cell divideSafe(a: Int, b: Int) -> Int / {RaisesDivZero}
  if b == 0
    return perform RaisesDivZero.fail("division by zero")
  end
  return a / b
end

cell addExact(a: Int, b: Int) -> Int / {}
  return a + b
end
