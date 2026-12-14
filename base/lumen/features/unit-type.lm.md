cell recordPing() -> Unit
  return unit
end

cell main() -> Bool
  let done: Unit = recordPing()
  return done == unit
end
