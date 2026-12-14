-- Bundle Lua for WebAssembly via Emscripten/WASI (wasmoon or lua-wasm)
-- and export module functions to the host: wasm.exports.add(20, 22) -> 42
local module = {}

function module.add(a, b)
  return a + b
end

print(module.add(20, 22))
return module
