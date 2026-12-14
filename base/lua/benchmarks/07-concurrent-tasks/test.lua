local dir = (arg[0] or ""):match("^(.*[/\\])") or ""
local code = dofile(dir .. "code.lua")

local base_url = arg[1]
local jobs_path = arg[2]
local concurrency = tonumber(arg[3])
if not base_url or not jobs_path or not concurrency then
  io.stderr:write("Usage: main.lua <base_url> <jobs_file> <concurrency>\n")
  os.exit(1)
end
if concurrency < 1 then concurrency = 1 end

local jobs = {}
local handle, err = io.open(jobs_path, "r")
if not handle then
  io.stderr:write("Failed to open jobs file: " .. tostring(err) .. "\n")
  os.exit(1)
end
for raw in handle:lines() do
  local line = raw:match("^%s*(.-)%s*$")
  if #line > 0 and line:sub(1, 1) ~= "#" then
    local id, tms = line:match("^(%S+)%s+(%d+)")
    if id and tms then
      jobs[#jobs + 1] = { id = id, timeout_ms = tonumber(tms) }
    end
  end
end
handle:close()

local results, run_err = code.run_jobs(base_url, jobs, concurrency)
if not results then
  io.stderr:write(tostring(run_err) .. "\n")
  os.exit(1)
end

local completed = 0
local failed = 0
local checksum = 0
local lines = {}

for i = 1, #results do
  local r = results[i]
  if r.status == "ok" then
    completed = completed + 1
    checksum = checksum + r.detail
    lines[#lines + 1] = string.format("%s ok %d", r.id, r.detail)
  elseif r.status == "http_error" then
    failed = failed + 1
    lines[#lines + 1] = string.format("%s http_error %d", r.id, r.detail)
  else
    failed = failed + 1
    lines[#lines + 1] = string.format("%s timeout", r.id)
  end
end

lines[#lines + 1] = string.format("completed %d failed %d checksum %d", completed, failed, checksum)
io.stdout:write(table.concat(lines, "\n") .. "\n")
