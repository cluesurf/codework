class MapLiterals {
  static Int? lookupPort(Str service) {
    ports := ["http": 80, "https": 443, "ssh": 22]
    return ports[service]
  }

  static Void main() {
    echo(lookupPort("https"))
    echo(lookupPort("ssh"))
  }
}
