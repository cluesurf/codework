def recordSign (n : Int) (log : Array String) : Array String := Id.run do
  let mut out := log
  if n > 0 then
    out := out.push "pos"
  else if n == 0 then
    out := out.push "zero"
  else
    out := out.push "neg"
  return out

#eval recordSign (-4) (recordSign 0 (recordSign 7 #[]))
