Map<String, Integer> ports = map {
    "http" -> 80,
    "https" -> 443,
    "ssh" -> 22
};

Integer? lookupPort(String service) => ports[service];

shared void run() {
    print(lookupPort("https") else -1);
    print(lookupPort("ssh") else -1);
}
