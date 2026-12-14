local ports = {
  ["http"] = 80,
  ["https"] = 443,
  ["ssh"] = 22,
}

local function lookup_port(service)
  return ports[service]
end

print(lookup_port("https"))
print(lookup_port("ssh"))
