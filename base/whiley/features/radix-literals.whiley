function checkRadices() -> (bool ok):
    int fromBinary = 0b101010
    int fromOctal = 0o52
    int fromHex = 0x2A
    return fromBinary == 42 && fromOctal == 42 && fromHex == 42

public export method test():
    assume checkRadices()
