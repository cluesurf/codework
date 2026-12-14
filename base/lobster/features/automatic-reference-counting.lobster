// Deterministic reference counting keeps shared objects alive until last drop
class TrackedBuffer:
    label: string
    refs: int

def drop_ref(buf: TrackedBuffer?, log: [string]) -> TrackedBuffer?:
    if buf:
        buf.refs--
        if buf.refs == 0:
            log.push(buf.label)
    return nil

let log: [string] = []
var first: TrackedBuffer? = TrackedBuffer { "alpha", 2 }
var second: TrackedBuffer? = first
first = drop_ref(first, log)
assert log.length == 0
second = drop_ref(second, log)
assert log.length == 1 and log[0] == "alpha"
