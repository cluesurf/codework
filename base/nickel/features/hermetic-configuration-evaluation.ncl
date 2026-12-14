# Nickel forbids ambient clock, network, and environment reads during evaluation.
let service_config = {
  host = "api.local",
  port = 8080,
  workers = 4,
}
in
service_config
