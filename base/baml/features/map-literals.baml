function lookupPort(scheme: string) -> int? {
  let ports: map<string, int> = {
    "http": 80,
    "https": 443,
    "ssh": 22,
  };
  ports[scheme]
}

function main() -> void {
  log.info(lookupPort("https"));
  log.info(lookupPort("ssh"));
}
