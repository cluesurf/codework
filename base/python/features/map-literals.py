ports = {
    "http": 80,
    "https": 443,
    "ssh": 22,
}


def lookup_port(name: str) -> int:
    return ports[name]


print(lookup_port("https"))
print(lookup_port("ssh"))
