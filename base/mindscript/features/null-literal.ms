let nickname: Str? = null

let display_name = fun(name: Str?) -> Str do
  if name == null then
    return("guest")
  end
  return(name)
end

print(display_name(nickname))
print(display_name("Ada"))
