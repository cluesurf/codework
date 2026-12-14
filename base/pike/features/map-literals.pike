int lookup_port(string service) {
    mapping(string:int) ports = ([
        "http": 80,
        "https": 443,
        "ssh": 22,
    ]);
    return ports[service];
}

int main() {
    write("%d %d\n", lookup_port("https"), lookup_port("ssh"));
    return 0;
}
