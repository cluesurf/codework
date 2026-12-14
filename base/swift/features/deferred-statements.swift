func runWithTrace() -> [String] {
    var trace: [String] = []
    func body() {
        trace.append("open")
        defer {
            trace.append("close")
        }
        trace.append("work")
    }
    body()
    return trace
}

print(runWithTrace())
