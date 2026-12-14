terra applyTwice(fn : {int} -> int, value : int) : int
    return fn(fn(value))
end

local addThree = terra(x : int) : int return x + 3 end
print(applyTwice(addThree, 4))
