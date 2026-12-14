let formatId = fun(id: Any) -> Str? do
  if isType(id, type Int) then
    return(sprintf("#%d", [id]))
  elif isType(id, type Str) then
    return(sprintf("@%s", [id]))
  else
    return(noteSet("expected Int or Str", null))
  end
end

print([formatId(42), formatId("ada")])
