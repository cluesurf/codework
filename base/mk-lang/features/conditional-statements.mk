RecordSign(n: int, log: mut List[str]): OutOfMemory!void {
    if n > 0 {
        try log.Push("pos")
    } else if n == 0 {
        try log.Push("zero")
    } else {
        try log.Push("neg")
    }
}

export Main(sys: &System): OutOfMemory|WriteError!void {
    var log := List[str].New(sys.arena)
    try RecordSign(5, mut log)
    try RecordSign(0, mut log)
    try RecordSign(-3, mut log)
    try sys.Print("{log}\n", (log: &log))
}
