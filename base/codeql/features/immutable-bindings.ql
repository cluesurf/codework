// Binding port to 8080 cannot be mutated; adding port = 9090 yields no rows.
from int port, int nextPort
where
  port = 8080 and
  nextPort = port + 1
select port, nextPort
