#Requires AutoHotkey v2.0

RecordSign(n, log) {
    if n > 0 {
        log.Push("pos")
    } else if n = 0 {
        log.Push("zero")
    } else {
        log.Push("neg")
    }
}

entries := []
RecordSign(-3, entries)
RecordSign(0, entries)
RecordSign(7, entries)
