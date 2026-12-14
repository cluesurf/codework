let greet = fun(name: Str, punctuation: Str?) -> Str do
  let mark = if punctuation == null then "!" else punctuation end
  return("Hello, " + name + mark)
end

print(greet("Ada", null))
print(greet("Ada", "?"))
