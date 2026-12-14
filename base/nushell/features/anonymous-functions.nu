def make-adder [step: int]: nothing -> closure {
  {|value: int| $value + $step }
}

let add_five = (make-adder 5)
let add_ten = (make-adder 10)

print (do $add_five 7)
print (do $add_ten 3)
