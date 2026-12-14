#Requires AutoHotkey v2.0

class TrackedBuffer {
    __New(label, log) {
        this.label := label
        this.log := log
    }

    __Delete() {
        this.log.Push(this.label)
    }
}

log := []
first := TrackedBuffer("alpha", log)
second := first
first := ""  ; still alive via second
second := "" ; refcount reaches 0, __Delete appends "alpha"
