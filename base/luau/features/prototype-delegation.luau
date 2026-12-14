--!strict
local vehicle = {
  wheels = 4,
  describe = function(self: { read wheels: number }): string
    return `{self.wheels} wheels`
  end,
}

local bike = setmetatable({ wheels = 2 }, { __index = vehicle })

assert(bike:describe() == "2 wheels")
assert(vehicle:describe() == "4 wheels")
print(bike:describe())
print(vehicle:describe())
