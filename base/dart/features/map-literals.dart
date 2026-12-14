int? lookupPort(String service) {
  const ports = {
    'http': 80,
    'https': 443,
    'ssh': 22,
  };
  return ports[service];
}

void main() {
  print(lookupPort('https'));
  print(lookupPort('ssh'));
}
