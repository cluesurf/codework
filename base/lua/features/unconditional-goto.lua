local function process(ok1, ok2)
  local status = "ok"
  if not ok1 then
    status = "err1"
    goto cleanup
  end
  if not ok2 then
    status = "err2"
    goto cleanup
  end
  ::cleanup::
  return status .. "+cleaned"
end

print(process(true, true))
print(process(false, true))
