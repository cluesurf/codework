def middle [triple: list<any>]: nothing -> any {
  match $triple {
    [_, $y, _] => $y
    _ => null
  }
}

print (middle [1, 42, 9])
print (middle ["a", "b", "c"])
