local vehicle = {
  wheels = 4,
  describe = function(self)
    return self.wheels .. " wheels"
  end,
}

local bike = setmetatable({ wheels = 2 }, { __index = vehicle })

print(bike:describe())
print(vehicle:describe())
