--!strict
local function prepend<Head, Tail...>(head: Head, ...: Tail...): (Head, Tail...)
  return head, ...
end

local first: number, second: string, third: boolean = prepend(1, "a", true)
assert(first == 1 and second == "a" and third == true)
print(first, second, third)
