let ports: [String: Int] = [
    "http": 80,
    "https": 443,
    "ssh": 22
]

func lookupPort(_ service: String) -> Int? {
    ports[service]
}

print(lookupPort("https") ?? -1)
print(lookupPort("ssh") ?? -1)
