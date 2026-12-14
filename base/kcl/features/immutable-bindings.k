port: int = 8080
nextPort: int = port + 1
# port = 9090  # compile error: immutable binding cannot be reassigned

assert port == 8080
assert nextPort == 8081
