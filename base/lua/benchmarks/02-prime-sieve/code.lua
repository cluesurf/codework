local ffi = require("ffi")

local M = {}

function M.sieve(limit)
  if limit < 2 then
    return 0, 0, ffi.new("uint64_t", 0)
  end

  -- 0 = prime, 1 = composite (zero-initialized by LuaJIT FFI)
  local comp = ffi.new("uint8_t[?]", limit + 1)
  local root = math.floor(math.sqrt(limit))

  for p = 2, root do
    if comp[p] == 0 then
      for m = p * p, limit, p do
        comp[m] = 1
      end
    end
  end

  local count = 0
  local last_prime = 0
  local total = ffi.new("uint64_t", 0)

  for i = 2, limit do
    if comp[i] == 0 then
      count = count + 1
      last_prime = i
      total = total + i
    end
  end

  return count, last_prime, total
end

return M
