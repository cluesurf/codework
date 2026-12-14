let port = 8080 in
let next_port = port + 1 in
# Nickel bindings are immutable; reassigning `port = 9090` is not valid syntax.
{
  port = port,
  next_port = next_port,
}
