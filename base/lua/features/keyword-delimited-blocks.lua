local function classify_sign(n)
  if n > 0 then
    return "positive"
  elseif n < 0 then
    return "negative"
  else
    return "zero"
  end
end

print(classify_sign(5))
print(classify_sign(-2))
print(classify_sign(0))
