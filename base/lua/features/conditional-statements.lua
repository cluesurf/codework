local function record_sign(n, log)
  if n > 0 then
    log[#log + 1] = "pos"
  elseif n == 0 then
    log[#log + 1] = "zero"
  else
    log[#log + 1] = "neg"
  end
end

local log = {}
record_sign(4, log)
record_sign(0, log)
record_sign(-9, log)
print(table.concat(log, ", "))
