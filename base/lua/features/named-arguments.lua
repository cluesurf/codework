-- Idiomatic Lua named arguments pass a single table (parentheses optional)
local function connect(options)
  local scheme = options.tls and "https" or "http"
  return scheme .. "://" .. options.host .. ":" .. options.port
end

local url = connect {
  tls = true,
  port = 443,
  host = "example.com",
}

print(url)
