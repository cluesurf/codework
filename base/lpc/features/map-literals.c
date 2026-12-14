int lookup_https_port() {
  mapping ports = ([
    "http": 80,
    "https": 443,
    "ssh": 22,
  ]);
  return ports["https"];
}
