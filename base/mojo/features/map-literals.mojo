from std.collections import Dict


fn lookup_port(service: String) raises -> Int:
    var ports = {"http": 80, "https": 443, "ssh": 22}
    return ports[service]


fn main() raises:
    print(lookup_port("https"))
    print(lookup_port("ssh"))
