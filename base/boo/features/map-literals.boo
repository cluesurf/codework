def lookupPort(service as string) as int:
    ports = {"http": 80, "https": 443, "ssh": 22}
    return cast(int, ports[service])

print(lookupPort("https"))  # 443
print(lookupPort("ssh"))    # 22
