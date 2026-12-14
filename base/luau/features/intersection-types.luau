--!strict
type Named = {
  name: string,
}

type Aged = {
  age: number,
}

local function badge(person: Named & Aged): string
  return `{person.name} ({person.age})`
end

local text = badge({ name = "Ada", age = 36 })
assert(text == "Ada (36)")
-- badge({ name = "Ada" }) -- Type error: missing required property 'age'
print(text)
