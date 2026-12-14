final class EventLog {
    var entries: [String] = []
}

final class TrackedBuffer {
    let label: String
    let log: EventLog
    init(_ label: String, log: EventLog) {
        self.label = label
        self.log = log
    }
    deinit { log.entries.append("deinit:\(label)") }
}

let log = EventLog()
var first: TrackedBuffer? = TrackedBuffer("alpha", log: log)
var second = first
first = nil
print(log.entries)
second = nil
print(log.entries)
