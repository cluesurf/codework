let findNick = fun(id: Int) -> Str? do
  if id == 1 then
    return("ada")
  end
  return(null)
end

let nickLength = fun(id: Int) -> Int do
  let nick = findNick(id)
  if nick == null then
    return(0)
  end
  return(len(nick))
end

print([nickLength(1), nickLength(9)])
