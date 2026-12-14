# Explicit fixed-width integers backed by C99 types in native/Wasm engines.
small = int8(127)
port = uint16(65535)
counter = int64(1000000000000)

print([small, sizeof(small)])
print([port, sizeof(port)])
print([counter, sizeof(counter)])
