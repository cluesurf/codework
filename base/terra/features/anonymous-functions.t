local function makeAdder(step)
    return terra(x : int) : int
        return x + step
    end
end

local addFive = makeAdder(5)
print(addFive(7))
