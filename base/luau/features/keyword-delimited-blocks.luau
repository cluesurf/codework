--!strict
local function classifySign(n: number): string
  if n > 0 then
    return "positive"
  elseif n < 0 then
    return "negative"
  else
    return "zero"
  end
end

print(classifySign(5))
print(classifySign(-2))
print(classifySign(0))
