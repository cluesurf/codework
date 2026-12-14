var ports = {
  "http" -> 80,
  "https" -> 443,
  "ssh" -> 22
}

function lookupPort(service : String) : Integer {
  return ports[service]
}

print(lookupPort("https"))
print(lookupPort("ssh"))
