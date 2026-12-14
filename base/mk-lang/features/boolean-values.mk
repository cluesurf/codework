export Main(sys: &System): WriteError!void {
    is_ready := true
    has_error := false
    can_run := is_ready && !has_error
    blocked := !is_ready || has_error
    // Using an integer directly in `if 1 { ... }` fails compilation (E0301).
    try sys.Print("{can_run} {blocked}\n", (can_run, blocked))
}
