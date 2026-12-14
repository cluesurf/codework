let value = "42"

let doubled = do
  let value = int(value)
  do
    let value = value * 2
    value
  end
end

print(doubled)
