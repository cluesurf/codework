fn findCity(code: u8[:]) -> u8[:]? {
    if code == "BKY" {
        return "Berkeley";
    }
    return null;
}

fn resolveCity(code: u8[:]) -> u8[:] {
    let found = findCity(code);
    if found != null {
        return found;
    }
    return "unknown";
}

fn main() {
    print(resolveCity("BKY"), " ", resolveCity("ZZZ")); // Berkeley unknown
}
