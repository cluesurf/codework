var log: [String] = []

final class TrackedBuffer {
    let label: String
    init(_ label: String) { self.label = label }
    deinit { log.append("deinit:\(label)") }
}

var first: TrackedBuffer? = TrackedBuffer("alpha")
var second = first
first = nil
print(log)
second = nil
print(log)
