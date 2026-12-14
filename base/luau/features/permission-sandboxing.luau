--!strict
-- Luau omits filesystem and network globals by default (luaL_sandbox),
-- so host runtimes inject only explicitly granted capability tables.
type SandboxCapabilities = {
  read: (path: string) -> string,
  fetch: (url: string) -> string,
}

local function makeSandbox(allowRead: { [string]: boolean }, allowNet: boolean): SandboxCapabilities
  return table.freeze({
    read = function(path: string): string
      if not allowRead[path] then error(`PermissionDenied: read {path}`) end
      return '{"mode":"sandbox"}'
    end,
    fetch = function(url: string): string
      if not allowNet then error(`PermissionDenied: net {url}`) end
      return "200 OK"
    end,
  })
end

local sandbox = makeSandbox({ ["./config.json"] = true }, false)
local readOk, configurationText = pcall(sandbox.read, "./config.json")
local netOk, netError = pcall(sandbox.fetch, "https://example.com")
print(readOk, configurationText)
print(netOk, netError)
