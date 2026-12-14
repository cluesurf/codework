export Main(sys: &System): WriteError!void {
    // Mk represents lightweight heterogeneous tuples as structural records.
    entry := (name: "Ada", year: 1843)
    (name, year) := entry
    try sys.Print("{name} {year}\n", (name, year))
}
