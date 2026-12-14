port = 8080
next-port = port + 1
# port := 9090 is rejected because plain bindings are immutable

check:
  port is 8080
  next-port is 8081
end
