macro "unless! " "(" cond:term ", " action:doSeq ")" : doElem =>
  `(doElem| if !($cond) then $action)

def unlessDemo : Nat := Id.run do
  let mut total := 0
  unless! (false, total := 99)
  unless! (true, total := 0)
  return total

#guard unlessDemo == 99
