// Run randomized simulation fuzzing for 100 steps: spin -u100 fuzz.pml
inline parsePort(raw, ok, port) {
  if
  :: raw >= 1 && raw <= 65535 -> ok = true; port = raw
  :: else -> ok = false; port = 0
  fi
}

init {
  int i; int raw; bool ok; int port;
  for (i : 1 .. 100) {
    select (raw : 0 .. 70000);
    parsePort(raw, ok, port);
    assert(!ok || (port >= 1 && port <= 65535))
  }
}
