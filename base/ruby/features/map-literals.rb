PORTS = {
  "http" => 80,
  "https" => 443,
  "ssh" => 22
}

def lookup_port(service)
  PORTS[service]
end

puts lookup_port("https")
puts lookup_port("ssh")
