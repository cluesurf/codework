local function make_sandbox(permissions)
  local environment = {
    read = function(path)
      if not permissions.allow_read[path] then
        error("PermissionDenied: read " .. path)
      end
      return '{"mode":"sandbox"}'
    end,
    fetch = function(url)
      if not permissions.allow_net then
        error("PermissionDenied: net " .. url)
      end
      return "200 OK"
    end,
  }
  return function(source)
    local chunk = assert(load(source, "sandbox", "t", environment))
    return pcall(chunk)
  end
end

local run = make_sandbox({ allow_read = { ["./config.json"] = true }, allow_net = false })
local read_ok, configuration_text = run('return read("./config.json")')
local net_ok, net_error = run('return fetch("https://example.com")')

print("read:", read_ok, configuration_text)
print("net:", net_ok, net_error)
