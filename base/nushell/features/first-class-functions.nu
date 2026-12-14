def apply-all [steps: list<closure>, initial: int]: nothing -> int {
  $steps | reduce --fold $initial {|step, accumulator| do $step $accumulator }
}

let add_one = {|x: int| $x + 1 }
let square = {|x: int| $x * $x }
let operations = [$add_one, $square]

print (apply-all $operations 3)
