--!strict
local isReady: boolean = true
local hasError: boolean = false

local canProceed = isReady and not hasError
local failed = not isReady or hasError
local comparison = false or (3 > 5)

assert(canProceed == true)
assert(failed == false)
assert(comparison == false)
assert(typeof(isReady) == "boolean")
-- local strictFlag: boolean = 1 -- Type error: number cannot be assigned to boolean
print(canProceed, failed, typeof(isReady))
