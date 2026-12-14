local ffi = require("ffi")

local M = {}

function M.multiply_matrices(n, a, b)
  local count = n * n
  local c = ffi.new("double[?]", count)

  for i = 0, n - 1 do
    local i_row = i * n
    for k = 0, n - 1 do
      local aik = a[i_row + k]
      if aik ~= 0.0 then
        local k_row = k * n
        for j = 0, n - 1 do
          c[i_row + j] = c[i_row + j] + aik * b[k_row + j]
        end
      end
    end
  end

  local trace = 0.0
  for i = 0, n - 1 do
    trace = trace + c[i * n + i]
  end

  local total = 0.0
  for i = 0, count - 1 do
    total = total + c[i]
  end

  local mid = math.floor(n / 2)
  return {
    size = n,
    trace = trace,
    sum = total,
    c00 = c[0],
    cmid = c[mid * n + mid],
    clast = c[count - 1],
  }
end

return M
