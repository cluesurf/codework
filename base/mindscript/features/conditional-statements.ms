let record_sign = fun(n: Int, log: [Str]) -> [Str] do
  if n > 0 then
    push(log, "pos")
  elif n == 0 then
    push(log, "zero")
  else
    push(log, "neg")
  end
  return(log)
end

let entries: [Str] = []
record_sign(7, entries)
record_sign(0, entries)
record_sign(-4, entries)
print(entries)
