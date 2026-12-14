local function acquire_lock(log)
  log[#log + 1] = "acquired"
  return setmetatable({}, {
    __close = function()
      log[#log + 1] = "released"
    end,
  })
end

local function run_with_lock(log, should_fail)
  local _lock <close> = acquire_lock(log)
  if should_fail then
    error("aborted")
  end
  log[#log + 1] = "work"
end

local normal_log = {}
run_with_lock(normal_log, false)
print(table.concat(normal_log, ", "))

local error_log = {}
pcall(run_with_lock, error_log, true)
print(table.concat(error_log, ", "))
