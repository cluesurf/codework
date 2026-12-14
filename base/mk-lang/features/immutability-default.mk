StepCounter(): (next: int, counter: int) {
    base := 10
    next := base + 5
    var counter := 0
    counter += 1
    counter += 1
    return (next, counter)
}

export Main(sys: &System): WriteError!void {
    (next, counter) := StepCounter()
    try sys.Print("{next} {counter}\n", (next, counter))
}
