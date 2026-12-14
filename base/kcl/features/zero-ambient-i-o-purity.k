# Pure KCL modules have no primitives to read the clock, filesystem, or network.
normalizeName = lambda text: str -> str {
    text.strip().lower()
}

assert normalizeName(" Ada ") == "ada"
