def lookup_port(service : String) : Int32
  ports = {
    "http"  => 80,
    "https" => 443,
    "ssh"   => 22,
  }
  ports[service]
end

puts lookup_port("https")
puts lookup_port("ssh")
