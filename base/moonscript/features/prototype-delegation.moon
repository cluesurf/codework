vehicle = {
  wheels: 4
  describe: => "#{@wheels} wheels"
}

bike = setmetatable {wheels: 2}, {__index: vehicle}
print vehicle\describe!, bike\describe!
