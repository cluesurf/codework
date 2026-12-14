let classifySign = fun(n: Int) -> Str do
  if n > 0 then
    return("positive")
  elif n < 0 then
    return("negative")
  else
    return("zero")
  end
end

print([classifySign(5), classifySign(-3), classifySign(0)])
