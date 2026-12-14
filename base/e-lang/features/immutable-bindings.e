def port := 8080
def nextPort := port + 1

# Attempting `port := 9090` is a compile-time error: final variable cannot be assigned.
println([port, nextPort])
