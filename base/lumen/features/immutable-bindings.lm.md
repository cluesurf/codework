cell main() -> Int
  let port: Int = 8080
  let nextPort: Int = port + 1
  # Reassigning `port = 9090` is rejected because `port` is immutable
  return nextPort
end
