local M = terralib.includec("math.h")

terra computeRoot() : double
    return M.sqrt(81.0)
end

print(computeRoot())
