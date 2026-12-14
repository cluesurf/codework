syntax "run " term:max " times " "do " doSeq : doElem
macro_rules
  | `(doElem| run $count times do $body) =>
    `(doElem| for _ in [0:$count] do $body)

def repeatThree : Nat := Id.run do
  let mut total := 0
  run 3 times do
    total := total + 1
  return total

def repeatZero : Nat := Id.run do
  let mut total := 0
  run 0 times do
    total := total + 1
  return total

#guard repeatThree == 3 && repeatZero == 0
