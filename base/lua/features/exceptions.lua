local function parse_positive(text)
  local number = tonumber(text)
  if not number or number <= 0 then
    error("expected a positive number, got: " .. tostring(text))
  end
  return number
end

local function safe_positive(text)
  local ok, value = pcall(parse_positive, text)
  if not ok then
    return 0
  end
  return value
end

print(safe_positive("12"))
print(safe_positive("-4"))
