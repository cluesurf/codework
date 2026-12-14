effect Log
  cell info(message: String) -> Unit
end

cell applyTwice[e](callback: fn(Int) -> Int / {e}, x: Int) -> Int / {e}
  return callback(callback(x))
end

cell main() -> Int / {Log}
  let pureVal = applyTwice(fn(n: Int) -> Int => n + 1, 5)
  return applyTwice(fn(n: Int) -> Int / {Log} =>
    perform Log.info("step {n}")
    n + 1
  , pureVal)
end
