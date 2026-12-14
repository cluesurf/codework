def apply-twice [operation: closure, value: int]: nothing -> int {
  do $operation (do $operation $value)
}

print (apply-twice {|x| $x + 3 } 4)
print (apply-twice {|x| $x * 2 } 3)
