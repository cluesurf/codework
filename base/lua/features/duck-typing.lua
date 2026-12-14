local function make_dog()
  return {
    speak = function()
      return "woof"
    end,
  }
end

local function make_robot()
  return {
    speak = function()
      return "beep"
    end,
  }
end

local function announce(speaker)
  return speaker:speak()
end

print(announce(make_dog()))
print(announce(make_robot()))
