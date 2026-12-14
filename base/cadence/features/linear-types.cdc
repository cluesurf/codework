access(all) resource FileHandle {
    access(all) let descriptor: Int

    init(_ descriptor: Int) {
        self.descriptor = descriptor
    }
}

access(all) fun openHandle(_ descriptor: Int): @FileHandle {
    return <- create FileHandle(descriptor)
}

access(all) fun closeHandle(_ handle: @FileHandle): Int {
    let descriptor = handle.descriptor
    destroy handle
    return descriptor
}

access(all) fun main(): Int {
    let handle <- openHandle(7)
    // Omitting closeHandle or calling it twice is rejected statically by Cadence.
    return closeHandle(<-handle)
}
