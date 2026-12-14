ports = {
    "http": 80,
    "https": 443,
    "ssh": 22,
}


def lookup_port(service):
    return ports[service]


assert lookup_port("https") == 443
assert lookup_port("ssh") == 22
print(lookup_port("https"), lookup_port("ssh"))
