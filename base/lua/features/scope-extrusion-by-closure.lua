local function make_adder(offset)
  local captured = offset
  return function(value)
    return value + captured
  end
end

local add_seven = make_adder(7)
local add_ten = make_adder(10)

print(add_seven(5))
print(add_ten(5))
