RunWithTrace(log: mut List[str]): OutOfMemory!void {
    try log.Push("open")
    defer {
        log.Push("close") else {}
    }
    try log.Push("work")
}

export Main(sys: &System): OutOfMemory|WriteError!void {
    var log := List[str].New(sys.arena)
    try RunWithTrace(mut log)
    try sys.Print("{log}\n", (log: &log))
}
