local nickname = nil

local function display_name(name)
  if name == nil then
    return "guest"
  end
  return name
end

print(display_name(nickname))
print(display_name("Ada"))
print(display_name("") == "")
