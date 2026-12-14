# Top-level bindings freeze once module loading finishes, and struct values are immutable.
PORT = 8080
NEXT_PORT = PORT + 1
SERVER = struct(port = PORT)

# Attempting `SERVER.port = 9090` or reassigning a frozen global fails at runtime.
print(SERVER.port, NEXT_PORT)  # 8080 8081
