--!strict
local function formatStatus(name: string, unreadCount: number): string
  return `Hello, {name} ({unreadCount} unread)`
end

local status = formatStatus("Ada", 3)
assert(status == "Hello, Ada (3 unread)")
print(status)
