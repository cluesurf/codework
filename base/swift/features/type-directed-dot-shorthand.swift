enum Status {
    case ready
    case busy
}

func describe(_ status: Status) -> String {
    switch status {
    case .ready: "ready"
    case .busy: "busy"
    }
}

print(describe(.ready))
