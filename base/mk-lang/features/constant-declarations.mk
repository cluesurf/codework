const MaxRetries = 3

TotalAttempts(extra: int): int {
    return MaxRetries + extra
}

export Main(sys: &System): WriteError!void {
    attempts := TotalAttempts(2)
    try sys.Print("{attempts}\n", (attempts))
}
