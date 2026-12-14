--!strict
--!native
-- Compile and execute native x86-64 / ARM64 machine code with Luau codegen:
-- luau --codegen native-compilation.luau
-- luau-compile --codegen native-compilation.luau
@native
local function hello(): string
  return "Hello, Ada!"
end

print(hello())
