access(all) resource FileHandle {
    access(all) let fd: Int

    init(_ fd: Int) {
        self.fd = fd
    }
}

access(all) fun close(_ handle: @FileHandle): Int {
    let fd = handle.fd
    destroy handle
    return fd
}

access(all) fun main(): Int {
    let handle1 <- create FileHandle(42)
    let handle2 <- handle1
    // Passing `handle1` again after the move is a compile-time use-after-move error.
    return close(<-handle2)
}
