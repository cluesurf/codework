local function make_adder(step)
  return function(value)
    return value + step
  end
end

local add_five = make_adder(5)
print(add_five(7))
