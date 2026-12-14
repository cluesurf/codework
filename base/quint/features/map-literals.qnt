module map_literals {
  pure val ports: str -> int = Map(
    "http" -> 80,
    "https" -> 443,
    "ssh" -> 22,
  )

  pure def lookupPort(protocol: str): int =
    ports.get(protocol)

  run mapLiteralTest = {
    assert(lookupPort("https") == 443 and lookupPort("ssh") == 22)
  }
}
