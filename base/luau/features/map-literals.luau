--!strict
local ports: { [string]: number } = {
  http = 80,
  https = 443,
  ssh = 22,
}

local function lookupPort(service: string): number?
  return ports[service]
end

assert(lookupPort("https") == 443 and lookupPort("ssh") == 22)
print(lookupPort("https"), lookupPort("ssh"))
