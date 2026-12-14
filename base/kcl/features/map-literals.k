ports: {str:int} = {
    "http": 80,
    "https": 443,
    "ssh": 22,
}

lookupPort = lambda service: str -> int {
    ports[service]
}

assert lookupPort("https") == 443
assert lookupPort("ssh") == 22
