// No System or Io parameter means zero access to clocks, files, or environment.
export noalloc nosuspend NormalizeName(s: str): str {
    return s.Trim()
}

export Main(sys: &System): WriteError!void {
    clean := NormalizeName(" Ada ")
    try sys.Print("{clean}\n", (clean))
}
