open util/integer

one sig Server {
  port: one Int
}

fact {
  Server.port = 8080
}

fun nextPort: Int {
  add[Server.port, 1]
}

// Non-var fields are immutable across all states
assert portStaysFixed {
  always (Server.port = 8080 and nextPort = 8081)
}

check portStaysFixed for 15 Int
