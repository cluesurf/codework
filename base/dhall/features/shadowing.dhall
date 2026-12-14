-- Sequential let bindings shadow earlier names cleanly, even with new types.
let result
    : Natural
    = let value = "42"
      let value = 42
      let value = value * 2
      in  value

let _ = assert : result === 84

in  result
