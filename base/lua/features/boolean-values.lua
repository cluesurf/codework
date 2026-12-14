local is_ready = true
local has_error = false

local can_proceed = is_ready and not has_error
local blocked = (not is_ready) or has_error
local comparison = false or (3 > 5)

print(can_proceed)
print(blocked)
print(comparison)
print(type(true) == "boolean")
print(type(1) == "boolean")
