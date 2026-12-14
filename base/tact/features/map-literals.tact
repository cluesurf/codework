fun lookupHttpsPort(): Int {
    let ports: map<Int, Int> = emptyMap();
    ports.set(sha256("http"), 80);
    ports.set(sha256("https"), 443);
    ports.set(sha256("ssh"), 22);
    return ports.get(sha256("https"))!!;
}
