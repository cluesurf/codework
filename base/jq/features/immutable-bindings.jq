8080 as $port
| ($port + 1) as $nextPort
| {
    port: $port,
    nextPort: $nextPort,
    # Inner binding shadows $port without mutating the outer binding
    innerPort: (9090 as $port | $port),
    outerPort: $port
  }
