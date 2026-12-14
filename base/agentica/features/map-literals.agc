def https_port() -> Int
  ports: Map[String, Int] = {
    "http": 80,
    "https": 443,
    "ssh": 22
  }
  ports["https"]
end

def main() -> Void
  puts(https_port())
end
