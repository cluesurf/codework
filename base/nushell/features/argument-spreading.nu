def sum-three [...terms: int]: nothing -> int {
  let first = ($terms | get 0)
  let second = ($terms | get 1)
  let third = ($terms | get 2)
  $first + $second + $third
}

let numbers = [4, 5, 6]
let mixed = [10, -3, 2]

print (sum-three ...$numbers)
print (sum-three ...$mixed)
