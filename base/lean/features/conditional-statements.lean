def recordSign (n : Int) (log : Array String) : Array String := Id.run do
  let mut entries := log
  if n > 0 then
    entries := entries.push "pos"
  else if n == 0 then
    entries := entries.push "zero"
  else
    entries := entries.push "neg"
  return entries

def posLog : Array String := recordSign 4 #[]
def zeroLog : Array String := recordSign 0 #[]
def negLog : Array String := recordSign (-9) #[]
