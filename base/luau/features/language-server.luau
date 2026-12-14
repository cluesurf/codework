--!strict
-- luau-lsp (backed by Luau.Analysis) reports hover signature:
-- local function greet(name: string): string
-- and resolves go-to-definition directly to greet below.
local function greet(name: string): string
  return `Hello, {name}!`
end

print(greet("Ada"))
