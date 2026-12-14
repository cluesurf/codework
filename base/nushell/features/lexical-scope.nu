let base = 10
let add_base = {|x: int| $x + $base }

def call-with-shadow [operation: closure]: nothing -> int {
  let base = 100
  let _ = $base
  do $operation 5
}

print (call-with-shadow $add_base)
