let port = 8080
let next_port = $port + 1

# Attempting `$port = 9090` fails at parse time with:
# nu::parser::assignment_requires_mutable_variable
print { port: $port, next_port: $next_port }
