def second-value [pair: list<any>]: nothing -> any {
  match $pair {
    [_, $second] => $second
    _ => null
  }
}

print (second-value [10, 42])
print (second-value ["skip", "keep"])
