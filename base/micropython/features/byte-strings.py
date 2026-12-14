magic = b"PNG\x0a"
octets = list(magic)

assert len(magic) == 4
assert octets == [80, 78, 71, 10]
print(len(magic), octets)
