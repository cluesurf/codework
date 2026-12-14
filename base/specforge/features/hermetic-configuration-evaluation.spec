spec "hermetic-service-config" {
  version "0.1.0"
}

type service_config "Deterministic config: host api.local, port 8080, workers 4" {
  status verified
}

invariant deterministic_config "Evaluates strictly from static inputs with zero clock or network I/O" {
  status   verified
  rule     "host == \"api.local\" && port == 8080 && workers == 4"

  verify unit "produces identical entity graph hash across machines"
}
