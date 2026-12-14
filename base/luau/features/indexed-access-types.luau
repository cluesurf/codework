--!strict
type User = {
  id: number,
  name: string,
}

type UserName = index<User, "name">

local function greetName(name: UserName): string
  return `Hi {name}`
end

assert(greetName("Ada") == "Hi Ada")
-- greetName(42) -- Type error: Type 'number' could not be converted into 'string'
print(greetName("Ada"))
