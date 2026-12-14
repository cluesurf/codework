local M = terralib.includec("math.h")

terra distance() : double
    return M.hypot(3.0, 4.0)
end

print(distance())
